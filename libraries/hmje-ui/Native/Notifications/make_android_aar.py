#!/usr/bin/env python3
"""알림의 Android manifest 조각(android/AndroidManifest.xml)을 AAR과 체크섬 잠금으로 만든다.

툴체인의 Android 패키저는 외부 구현이 manifest를 더하는 길로 AAR 잠금(*.android.lock.json)만 받는다.
POST_NOTIFICATIONS 권한과 클릭 활동 선언이 담긴 이 AAR은 manifest 한 파일뿐이며 바이트가 고정되도록
시각을 고정해 만든다. `--check`는 저장소의 AAR·잠금이 manifest 원본과 일치하는지만 확인한다."""
import hashlib, json, sys, zipfile
from pathlib import Path
HERE = Path(__file__).resolve().parent
MANIFEST = HERE / 'android/AndroidManifest.xml'
AAR = HERE / 'hmje-notifications.aar'
LOCK = HERE / 'notifications.android.lock.json'
COORDINATE = 'net.semtle.hmje:ui-notifications:1.0'

def build_aar() -> bytes:
    import io
    out = io.BytesIO()
    with zipfile.ZipFile(out, 'w', zipfile.ZIP_DEFLATED) as z:
        info = zipfile.ZipInfo('AndroidManifest.xml', date_time=(2026, 1, 1, 0, 0, 0))
        info.compress_type = zipfile.ZIP_DEFLATED
        info.external_attr = 0o644 << 16
        z.writestr(info, MANIFEST.read_bytes())
    return out.getvalue()

def lock_text(aar: bytes) -> str:
    return json.dumps({'version': 1, 'roots': [COORDINATE], 'artifacts': [{
        'id': COORDINATE, 'type': 'aar', 'path': AAR.name,
        'sha256': hashlib.sha256(aar).hexdigest(), 'dependencies': []}]}, indent=2) + '\n'

if __name__ == '__main__':
    aar = build_aar()
    if '--check' in sys.argv:
        assert AAR.read_bytes() == aar, 'hmje-notifications.aar가 manifest 원본과 다르다: make_android_aar.py를 실행한다'
        assert LOCK.read_text() == lock_text(aar), 'notifications.android.lock.json이 AAR과 다르다'
        print('notifications android aar: PASS')
    else:
        AAR.write_bytes(aar)
        LOCK.write_text(lock_text(aar))
