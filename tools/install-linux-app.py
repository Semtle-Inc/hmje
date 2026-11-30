#!/usr/bin/env python3
"""Install a built Linux HMJE GUI app and its manifest URL handlers per user."""
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys


def main() -> int:
    if len(sys.argv) == 2 and sys.argv[1] in ("-h", "--help"):
        print("usage: hmje-install-linux-app EXECUTABLE PREFIX")
        print("Install a built Linux HMJE app and its URL handlers for this user.")
        return 0
    if len(sys.argv) != 3:
        print("usage: hmje-install-linux-app EXECUTABLE PREFIX", file=sys.stderr)
        return 2
    source = Path(sys.argv[1]).resolve(strict=True)
    prefix = Path(sys.argv[2]).expanduser().resolve()
    if not source.is_file() or not os.access(source, os.X_OK):
        print("hmje-install-linux-app: executable required", file=sys.stderr)
        return 2
    sidecar = Path(str(source) + ".url-schemes")
    schemes = sidecar.read_text(encoding="utf-8").splitlines() if sidecar.exists() else []
    if len(schemes) != len(set(schemes)) or any(
        not re.fullmatch(r"[a-z][a-z0-9+.-]{0,63}", scheme) for scheme in schemes
    ):
        print("hmje-install-linux-app: invalid URL scheme metadata", file=sys.stderr)
        return 2
    target_dir = prefix / "libexec" / "hmje-apps"
    target_dir.mkdir(parents=True, exist_ok=True)
    target = target_dir / source.name
    shutil.copy2(source, target)
    target_sidecar = Path(str(target) + ".url-schemes")
    if sidecar.exists():
        shutil.copy2(sidecar, target_sidecar)
        target_sidecar.chmod(0o644)
    elif target_sidecar.exists():
        target_sidecar.unlink()
    assets = Path(str(source) + ".assets")
    if assets.is_dir():
        shutil.copytree(assets, Path(str(target) + ".assets"), dirs_exist_ok=True)
    data_home = Path(os.environ.get("XDG_DATA_HOME", str(Path.home() / ".local/share")))
    applications = data_home / "applications"
    applications.mkdir(parents=True, exist_ok=True)
    identity = schemes[0] if schemes else re.sub(r"[^a-z0-9.-]", "-", source.name.lower())
    desktop_name = f"hmje-{identity}.desktop"
    desktop = applications / desktop_name
    escaped = str(target).replace("\\", "\\\\").replace('"', '\\"').replace("%", "%%")
    name = source.name.replace("\\", "\\\\").replace("\n", "\\n")
    lines = ["[Desktop Entry]", "Type=Application", f"Name={name}",
             f'Exec="{escaped}"' + (" %u" if schemes else ""), "Terminal=false"]
    if schemes:
        lines.append("MimeType=" + "".join(f"x-scheme-handler/{scheme};" for scheme in schemes))
    temporary = applications / (desktop_name + f".tmp-{os.getpid()}")
    temporary.write_text("\n".join(lines) + "\n", encoding="utf-8")
    temporary.replace(desktop)
    if schemes and os.environ.get("HMJE_LINUX_URL_REGISTER", "1") != "0":
        xdg_mime = shutil.which("xdg-mime")
        if xdg_mime:
            for scheme in schemes:
                subprocess.run([xdg_mime, "default", desktop_name,
                                f"x-scheme-handler/{scheme}"], check=True)
        else:
            print("hmje-install-linux-app: xdg-mime unavailable; desktop file installed, set defaults manually", file=sys.stderr)
    print(f"Installed {target} and {desktop}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
