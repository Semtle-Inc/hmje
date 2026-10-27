package net.semtle.hmje.ui;

import android.app.Activity;
import android.app.Fragment;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.os.ParcelFileDescriptor;

/* Fragment owns its own result callback; no MainActivity template hook needed.
 * Intentionally transient: no takePersistableUriPermission and no path lookup. */
public final class HmjeFilePicker extends Fragment {
    private static HmjeFilePicker active;
    private static HmjeFilePicker pendingUI;
    private static long sequence;
    private java.lang.ref.WeakReference<Activity> owner;
    private long token;
    private int status = 2;
    private int action;
    private Uri uri;
    private ParcelFileDescriptor descriptor;
    private boolean launched;
    public static synchronized long start(Activity activity, int action) {
        if (action != 1 && action != 2) return -1;
        if (active != null || pendingUI != null) return -6;
        if (activity == null || activity.isFinishing() || sequence == Long.MAX_VALUE) return -2;
        HmjeFilePicker f = new HmjeFilePicker();
        f.token = ++sequence; f.action = action; f.owner = new java.lang.ref.WeakReference<>(activity); active = f;
        activity.runOnUiThread(() -> {
            synchronized (HmjeFilePicker.class) {
                if (active != f) return;
                try { activity.getFragmentManager().beginTransaction().add(f, "hmje-file-picker").commit(); }
                catch (RuntimeException e) { f.status = -2; }
            }
        });
        return f.token;
    }
    @Override public void onCreate(Bundle saved) {
        super.onCreate(saved);
        // Survive rotation in-process; process death invalidates all native tokens.
        setRetainInstance(true);
    }
    @Override public void onResume() {
        super.onResume();
        synchronized (HmjeFilePicker.class) {
            if (active != this || launched) return;
            launched = true; pendingUI = this;
            Intent intent = new Intent(action == 1 ? Intent.ACTION_OPEN_DOCUMENT : Intent.ACTION_CREATE_DOCUMENT);
            intent.addCategory(Intent.CATEGORY_OPENABLE); intent.setType("*/*");
            intent.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION | Intent.FLAG_GRANT_WRITE_URI_PERMISSION);
            if (action == 2) intent.putExtra(Intent.EXTRA_TITLE, "Untitled.txt");
            try { startActivityForResult(intent, 49149); }
            catch (RuntimeException e) { pendingUI = null; status = -2; }
        }
    }
    @Override public void onActivityResult(int code, int result, Intent data) {
        super.onActivityResult(code, result, data);
        synchronized (HmjeFilePicker.class) {
            if (code != 49149) return;
            if (pendingUI == this) pendingUI = null;
            if (active != this) { removeSelf(); return; }
            if (status != 2) return;
            if (result == Activity.RESULT_CANCELED) { status = 0; return; }
            if (result != Activity.RESULT_OK || data == null || data.getData() == null) { status = -2; return; }
            uri = data.getData();
            if (!"content".equals(uri.getScheme())) { status = -2; return; }
            try {
                try { descriptor = getActivity().getContentResolver().openFileDescriptor(uri, "rw"); }
                catch (java.io.FileNotFoundException | SecurityException e) {
                    if (action == 2) throw e;
                    descriptor = getActivity().getContentResolver().openFileDescriptor(uri, "r");
                }
                status = descriptor != null ? 1 : -2;
            } catch (Exception e) { status = -2; }
        }
    }
    private static boolean valid(long token) { return active != null && token == active.token; }
    public static synchronized int status(long token) { return valid(token) ? active.status : -1; }
    public static synchronized byte[] locator(long token) {
        return valid(token) && active.status == 1 ? active.uri.toString().getBytes(java.nio.charset.StandardCharsets.UTF_8) : null;
    }
    public static synchronized int fd(long token) { return valid(token) && active.status == 1 ? active.descriptor.getFd() : -1; }
    public static synchronized int release(long token) {
        if (!valid(token)) return -1;
        HmjeFilePicker f = active; active = null;
        if (f.descriptor != null) try { f.descriptor.close(); } catch (java.io.IOException ignored) {}
        f.descriptor = null;
        // SAF belongs to another Activity. A public Fragment API cannot force
        // it closed: keep its callback until the user cancels/selects, discard
        // that result, and reject new starts until this UI has drained.
        if (pendingUI != f) f.removeSelf();
        f.uri = null;
        return 0;
    }
    private void removeSelf() {
        Activity attached = getActivity();
        final Activity activity = attached != null ? attached : owner.get();
        if (activity != null) activity.runOnUiThread(() ->
            activity.getFragmentManager().beginTransaction().remove(this).commitAllowingStateLoss());
    }
    @Override public void onDestroy() {
        synchronized (HmjeFilePicker.class) {
            if (pendingUI == this) pendingUI = null;
            if (active == this) {
                if (descriptor != null) try { descriptor.close(); } catch (java.io.IOException ignored) {}
                descriptor = null; status = -2;
            }
        }
        super.onDestroy();
    }
}
