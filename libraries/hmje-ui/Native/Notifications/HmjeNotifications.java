package net.semtle.hmje.ui;

import android.app.Activity;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import java.nio.charset.StandardCharsets;
import java.util.ArrayDeque;

/* 알림의 Android 경계. 정책(오류 번호, 기능 비트, 식별자 규약)은 HMJE 쪽 계약이 소유하고,
 * 여기는 NotificationManager·권한·클릭 전달만 맡는다. 반환값은 양수 성공, 음수는 -errno(Linux 번호).
 * 클릭은 HmjeNotificationClick 활동을 거쳐 이 대기열에 들어온다. 프로세스가 죽어 있어도
 * 알림을 눌러 앱이 새로 뜨면 활동이 먼저 클릭을 기록하므로 버려지지 않는다. */
public final class HmjeNotifications {
    static final String EXTRA_IDENTIFIER = "net.semtle.hmje.ui.notification.identifier";
    private static final String CHANNEL = "hmje-default";
    private static final String PERMISSION = "android.permission.POST_NOTIFICATIONS";
    private static final int CLICK_LIMIT = 256;
    private static final ArrayDeque<byte[]> clicks = new ArrayDeque<>();
    private HmjeNotifications() {}

    /* 1 허용됨, 0 막혀 있음(33 이상이면 요청할 수 있다), 음수 오류. */
    public static int permissionState(Context context) {
        if (context == null) return -22;
        try {
            if (Build.VERSION.SDK_INT >= 33 && context.checkSelfPermission(PERMISSION) != PackageManager.PERMISSION_GRANTED) return 0;
            NotificationManager manager = context.getSystemService(NotificationManager.class);
            if (manager == null) return -19;
            return manager.areNotificationsEnabled() ? 1 : 0;
        } catch (SecurityException e) { return -13; } catch (RuntimeException e) { return -5; }
    }

    /* 허용 요청 창이 필요한가: 33 이상이고 아직 허용되지 않았을 때만. */
    public static boolean canPrompt(Context context) {
        return Build.VERSION.SDK_INT >= 33 && context != null && context.checkSelfPermission(PERMISSION) != PackageManager.PERMISSION_GRANTED;
    }

    public static int post(Context context, byte[] title, byte[] body, byte[] identifier) {
        if (context == null || title == null || body == null || identifier == null || identifier.length == 0) return -22;
        try {
            int state = permissionState(context);
            if (state < 0) return state;
            if (state == 0) return -13;
            NotificationManager manager = context.getSystemService(NotificationManager.class);
            String id = new String(identifier, StandardCharsets.UTF_8);
            String text = new String(body, StandardCharsets.UTF_8);
            Notification.Builder builder;
            if (Build.VERSION.SDK_INT >= 26) {
                CharSequence label = context.getPackageManager().getApplicationLabel(context.getApplicationInfo());
                manager.createNotificationChannel(new NotificationChannel(CHANNEL, label, NotificationManager.IMPORTANCE_DEFAULT));
                builder = new Notification.Builder(context, CHANNEL);
            } else {
                builder = new Notification.Builder(context);
            }
            int icon = context.getApplicationInfo().icon;
            Intent click = new Intent().setClassName(context, HmjeNotificationClick.class.getName())
                .putExtra(EXTRA_IDENTIFIER, identifier)
                // 같은 intent로 취급(filterEquals)되지 않게 식별자마다 다른 data를 둔다.
                .setData(Uri.fromParts("hmje-notification", id, null))
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            int flags = PendingIntent.FLAG_UPDATE_CURRENT | (Build.VERSION.SDK_INT >= 23 ? PendingIntent.FLAG_IMMUTABLE : 0);
            builder.setSmallIcon(icon != 0 ? icon : android.R.drawable.ic_dialog_info)
                .setContentTitle(new String(title, StandardCharsets.UTF_8))
                .setContentText(text)
                .setStyle(new Notification.BigTextStyle().bigText(text))
                .setAutoCancel(true)
                .setContentIntent(PendingIntent.getActivity(context, 0, click, flags));
            // 태그가 식별자이므로 같은 식별자는 이전 알림을 그대로 갱신한다.
            manager.notify(id, 0, builder.build());
            return 1;
        } catch (SecurityException e) { return -13; } catch (RuntimeException e) { return -5; }
    }

    /* HmjeNotificationClick이 부른다. */
    static void recordClick(byte[] identifier) {
        if (identifier == null) return;
        synchronized (clicks) {
            if (clicks.size() == CLICK_LIMIT) clicks.removeFirst();
            clicks.addLast(identifier);
            clicks.notifyAll();
        }
    }

    /* 맨 앞 클릭을 지우지 않고 본다. 없으면 null. 호출자가 버퍼를 확인한 뒤 dropClick으로 꺼낸다. */
    public static byte[] peekClick() {
        synchronized (clicks) { return clicks.peekFirst(); }
    }

    public static void dropClick() {
        synchronized (clicks) { clicks.pollFirst(); }
    }

    /* 클릭이 있을 때까지 막는다. 1 클릭 있음. 대기 중 인터럽트는 -4. */
    public static int awaitClick() {
        synchronized (clicks) {
            while (clicks.isEmpty()) {
                try { clicks.wait(); } catch (InterruptedException e) { return -4; }
            }
            return 1;
        }
    }

    /* 요청 창을 띄우는 조각을 시작한다. 토큰 > 0 또는 음수 오류. */
    public static long startPermissionRequest(Activity activity) { return HmjeNotificationPermission.start(activity); }
}
