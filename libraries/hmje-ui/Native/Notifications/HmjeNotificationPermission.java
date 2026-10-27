package net.semtle.hmje.ui;

import android.app.Activity;
import android.app.Fragment;
import android.content.pm.PackageManager;
import android.os.Bundle;

/* POST_NOTIFICATIONS(Android 13 이상) 요청 창을 여는 조각. 활동 템플릿에 후크를 두지 않으려고
 * 조각이 자기 결과 콜백을 가진다(HmjeFilePicker와 같은 방식). 한 번에 하나만 허용한다. */
public final class HmjeNotificationPermission extends Fragment {
    private static final int REQUEST_CODE = 49150;
    private static HmjeNotificationPermission active;
    private static long sequence;
    private long token;
    private int status = 2; // 2 대기, 1 허용, 0 거절, 음수 오류
    private boolean asked;

    public static synchronized long start(Activity activity) {
        if (active != null) return -16;
        if (activity == null || activity.isFinishing() || sequence == Long.MAX_VALUE) return -22;
        HmjeNotificationPermission fragment = new HmjeNotificationPermission();
        fragment.token = ++sequence;
        active = fragment;
        activity.runOnUiThread(() -> {
            synchronized (HmjeNotificationPermission.class) {
                if (active != fragment) return;
                try { activity.getFragmentManager().beginTransaction().add(fragment, "hmje-notification-permission").commit(); }
                catch (RuntimeException e) { fragment.finish(-5); }
            }
        });
        return fragment.token;
    }

    /* 결과가 날 때까지 막고, 한 번 읽으면 요청은 끝난다. */
    public static int await(long token) {
        synchronized (HmjeNotificationPermission.class) {
            while (active != null && active.token == token && active.status == 2) {
                try { HmjeNotificationPermission.class.wait(); } catch (InterruptedException e) { return -4; }
            }
            if (active == null || active.token != token) return -22;
            int result = active.status;
            HmjeNotificationPermission fragment = active;
            active = null;
            fragment.removeSelf();
            return result;
        }
    }

    private void finish(int value) {
        synchronized (HmjeNotificationPermission.class) {
            if (status == 2) status = value;
            HmjeNotificationPermission.class.notifyAll();
        }
    }

    @Override public void onCreate(Bundle saved) { super.onCreate(saved); setRetainInstance(true); }

    @Override public void onResume() {
        super.onResume();
        synchronized (HmjeNotificationPermission.class) {
            if (active != this || asked) return;
            asked = true;
            try { requestPermissions(new String[] {"android.permission.POST_NOTIFICATIONS"}, REQUEST_CODE); }
            catch (RuntimeException e) { finish(-5); }
        }
    }

    @Override public void onRequestPermissionsResult(int code, String[] permissions, int[] results) {
        if (code != REQUEST_CODE) return;
        finish(results.length > 0 && results[0] == PackageManager.PERMISSION_GRANTED ? 1 : 0);
    }

    @Override public void onDestroy() {
        // 활동이 사라지면 아직 기다리는 요청은 오류로 끝낸다.
        synchronized (HmjeNotificationPermission.class) {
            if (active == this && status == 2) { status = -2; HmjeNotificationPermission.class.notifyAll(); }
        }
        super.onDestroy();
    }

    private void removeSelf() {
        Activity attached = getActivity();
        if (attached != null) attached.runOnUiThread(() ->
            attached.getFragmentManager().beginTransaction().remove(this).commitAllowingStateLoss());
    }
}
