# Harbor

Harbor is a desktop for the Raspberry Pi 5 that looks and works a lot like a Mac: a glass dock and menu bar, windows with round corners, Search, Mission Control and its own apps. It runs on top of Raspberry Pi OS, so the Pi's own programs keep working.

This is a hobby project. It isn't made by, connected to or approved by Apple, Raspberry Pi or Anthropic.

## What you need

- A Raspberry Pi 5. A Pi 4 with 4 GB or more might work, but nobody has tested it.
- The 64-bit Raspberry Pi OS 13 "trixie" with its desktop.
- About 600 MB of free space.

## Get Harbor

### On a Pi you already use

Open Terminal on the Pi, paste this line, and press Return:

```
curl -fsSL https://raw.githubusercontent.com/HiPSTech/harbor-releases/main/install.sh -o harbor.sh && sudo sh harbor.sh
```

Then restart. Your files and apps stay. Two things to know:

- After this, the Pi asks for your password when it starts, if every account on it has one.
- [Rastion](source/), a private chat between two Raspberry Pis, is installed too. To remove only Rastion: `sudo apt remove rastion`

**Already have Harbor?** Open System Settings, General, Software Update. The line above works too.

### On a new card: Harbor OS (coming with 2.0)

Harbor OS will be Raspberry Pi OS with Harbor already in it, ready to put on an SD card. **It can't be downloaded yet.** Putting it on a card erases that card, so save your files somewhere else first.

## What's in it

- **Desktop:** dock, menu bar, Control Center, notifications, Search, Mission Control, more than one desktop, window tiling, light and dark mode.
- **Files:** tabs, and Quick Look for pictures, text, video, sound and PDFs.
- **Notes, Calendar, Photos and Music:** notes are plain text files in Documents/Notes. Photos and Music show what's in your Pictures and Music folders. There is no syncing with iCloud or other accounts.
- **Weather and widgets:** the next hours and ten days for your cities, and widgets on the desktop. You type in your city; Harbor never looks up where you are.
- **Harbor Drop:** send photos, files and text between a phone and the Pi. The phone can also be a trackpad and keyboard.
- **Screen Mirroring:** show an iPhone, iPad or Mac on the Pi's screen.
- **iPhone notifications:** they show up on the Pi over Bluetooth.
- **Ask Claude:** answers questions, and can do things on the Pi if you let it.
- **System Settings** for all of it.

Harbor Drop, Screen Mirroring, iPhone notifications and Claude are off until you set them up.

Not yet proven on many real devices: iPhone notifications, the phone trackpad, mirroring a Mac, and Claude. New in 2.2, tested on a copy of Raspberry Pi OS but not yet on a real Pi: the speed changes, Weather, widgets, and keeping Claude and Chrome ready. If something goes wrong, System Settings can put the last version back.

**Claude and Chrome open faster** because a fresh one waits in the background if you used it lately and there's enough free memory. You can turn that off in System Settings, Performance.

## What leaves your Pi

Harbor has no account, no ads and no tracking.

**These stay at home**

- Your notes, calendar, photos and music stay on the Pi, unless you ask Claude about them.
- Harbor Drop and Screen Mirroring use your home network. Harbor Drop isn't encrypted, so only use it on a network you trust.
- iPhone notifications come over Bluetooth and aren't saved to a file.

**These use the internet**

- **Updates:** Harbor asks GitHub for a new version every 30 minutes while the Pi is on. GitHub sees your internet address, as with any website. Every version is signed, and the updater refuses one without the right signature.
- **Claude, only if you add a key:** it uses your own Anthropic API key. That's separate from a Claude subscription, and Anthropic charges you for what you use. Your messages go to Anthropic. So does what Claude looks at to help you: files it reads, what commands print, and pictures of your screen. Your account name, the Pi's model and the date go along too.
- **Weather, only if you add a city:** Harbor asks [Open-Meteo](https://open-meteo.com) for the forecast of that city. Open-Meteo sees the city's position and your internet address. Weather data by Open-Meteo.com, CC BY 4.0.
- **Search:** picking the web row opens DuckDuckGo in your browser.
- **Rastion:** when you use it, it connects the two Pis over the internet, encrypted.

### More about Claude

You choose what it may do: ask before each change (how it starts), do things by itself, or only answer questions. "By itself" means it can run any command your account can run, and it can make mistakes. Keep a copy of files that matter.

The key is saved in a file only your account can read. Harbor stops at a monthly limit you set, $10 at first. That's Harbor's own estimate; your real bill is on Anthropic's website. System Settings, Claude has a list of what Claude did.

## Go back to the normal desktop

```
sudo apt remove harbor-desktop
```

Then restart. Your files stay, and the Pi's own desktop comes back. The Pi still asks for a password when it starts. You can change that in the Pi's own settings.

## Remove everything

Removing Harbor leaves your calendar, photo albums, Claude chats and Claude key in your home folder, in case you come back. To delete those too, first remove Harbor as above, then run this. **It can't be undone:**

```
rm -rf ~/.config/harbor ~/.local/share/harbor ~/.cache/harbor
```

Notes, photos and music are normal files in your own folders, so they stay. If you added a Claude key, also delete it on Anthropic's website.

## Credits and licenses

- The window program is a changed [labwc](https://github.com/labwc/labwc) (GPL-2.0) with a changed [SceneFX](https://github.com/wlrfx/scenefx) (MIT).
- Screen Mirroring uses a changed [UxPlay](https://github.com/FDH2/UxPlay) (GPL-3.0).
- It's built on [Raspberry Pi OS](https://www.raspberrypi.com/software/) and installs the Inter font, Papirus icons and Bibata cursors with it.
- The wallpapers are by photographers on Unsplash. Their names are in `/usr/share/doc/harbor-desktop/photo-credits.txt`.

The source is in the [source](source/) folder.

Mac, iPhone, iPad and iCloud are trademarks of Apple Inc. Raspberry Pi is a trademark of Raspberry Pi Ltd. Claude is made by Anthropic.
