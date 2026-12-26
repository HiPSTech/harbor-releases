# Harbor

A Mac-style desktop for the Raspberry Pi: glass dock and menu bar, Files, Search, Mission Control, System Settings and Harbor Drop.
This is a hobby project. It isn't made by or connected to Apple or Raspberry Pi.

**You need** a Raspberry Pi 5 (or a Pi 4 with 4 GB or more, not tested) with the 64-bit Raspberry Pi OS 13 "trixie" and its desktop.

## Install

Open Terminal on the Pi, paste this line, and press Return:

```
curl -fsSL https://raw.githubusercontent.com/HiPSTech/harbor-releases/main/install.sh -o harbor.sh && sudo sh harbor.sh
```

It asks for your password because it installs software for the whole Pi. Then restart.

[Rastion](source/), a private chat between two Raspberry Pis, is installed along with it. To remove only Rastion: `sudo apt remove rastion`

## Updates

Harbor looks here every 30 minutes while the Pi is on. New versions show up in System Settings, General, Software Update.
Every version is signed, and your Pi refuses anything without that signature.

## Go back to the normal desktop

```
sudo apt remove harbor-desktop
```

Then restart. Your files and apps stay.

## Licenses

The window program is a changed version of [labwc](https://github.com/labwc/labwc) (GPL-2.0) and uses a changed [SceneFX](https://github.com/wlrfx/scenefx) (MIT).
The full source for each version is in the `source` folder. Photo credits are in `/usr/share/doc/harbor-desktop/photo-credits.txt`.
