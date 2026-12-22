#!/usr/bin/python
import json
import subprocess
import sys

from gi.repository import Gio

with open("f.txt", "w") as f:
    f.write("tzzzzz from open-app.py file :)))")


def run(*cmd):
    return subprocess.run(cmd, capture_output=True, text=True).stdout


nid = int(sys.argv[1])
note = next(n for n in json.loads(run("makoctl", "list", "-j")) if n["id"] == nid)
names = {(note.get(k) or "").lower() for k in ("desktop_entry", "app_name")} - {""}

# find the matching .desktop file
app = None
for info in Gio.AppInfo.get_all():
    app_id = info.get_id().lower().removesuffix(".desktop")
    if names & {app_id, info.get_name().lower()}:
        app = info
        names |= {app_id, (info.get_startup_wm_class() or app_id).lower()}
        break

# focus it if open, otherwise launch it
for win in json.loads(run("hyprctl", "clients", "-j")):
    if win["class"].lower() in names:
        run("hyprctl", "dispatch", "focuswindow", f"address:{win['address']}")
        # Lua config, use this instead:
        # run("hyprctl", "dispatch", f'hl.dsp.focus({{ window = "address:{win["address"]}" }})')
        break
else:
    if app:
        app.launch([], None)

run("makoctl", "dismiss", "-n", str(nid))
