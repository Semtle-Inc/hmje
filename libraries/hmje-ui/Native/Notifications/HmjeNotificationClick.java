package net.semtle.hmje.ui;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;

/* 알림 본문을 누르면 이 화면 없는 활동이 먼저 열려 클릭을 기록하고, 앱의 시작 활동을 앞으로 가져온다.
 * 알림이 서비스나 수신기를 거쳐 활동을 여는 방식(Android 12 이상에서 막힘)을 쓰지 않으려는 구조다. */
public final class HmjeNotificationClick extends Activity {
    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        HmjeNotifications.recordClick(getIntent().getByteArrayExtra(HmjeNotifications.EXTRA_IDENTIFIER));
        Intent launch = getPackageManager().getLaunchIntentForPackage(getPackageName());
        if (launch != null) {
            launch.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            try { startActivity(launch); } catch (RuntimeException ignored) {}
        }
        finish();
    }
}
