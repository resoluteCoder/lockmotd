<p align="center">
  <img src="assets/logo.png" alt="LockMOTD logo" width="128">
</p>

# LockMOTD

A random funny/uplifting message on your Mac's login screen every time you log in — basically a `/etc/motd` for macOS.

## What it does

On every login, a small script picks a random line from `messages.txt` and sets it as your Mac's login screen message (the `LoginwindowText` system preference). This also shows up on your lock screen, since it displays the same text — but it only refreshes on login, so locking your screen mid-session won't pick a new message until you log in again.

## Requirements

- macOS (uses `defaults`, `launchctl`, `bash`)

## Install

1. Clone this repo wherever you'd like it to live permanently (the install points your login agent at this exact folder):

   ```bash
   git clone <repo-url> ~/lockmotd
   cd ~/lockmotd
   ```

2. Run the installer:

   ```bash
   ./install.sh
   ```

   This copies a LaunchAgent into `~/Library/LaunchAgents` and loads it, so the script runs on every future login (and once immediately, as a test).

3. One manual step: setting the login screen message normally requires `sudo`. To let the script run that one command without prompting for a password at login, add a scoped rule with `visudo`:

   ```bash
   sudo visudo -f /etc/sudoers.d/lockmotd
   ```

   Add this single line (the installer prints it with your username filled in):

   ```
   <you> ALL=(root) NOPASSWD: /usr/bin/defaults write /Library/Preferences/com.apple.loginwindow LoginwindowText *
   ```

   This rule only ever allows setting that one preference key to a text string — nothing else.

4. Test it:

   ```bash
   ./test.sh
   ```

   Then log out and back in to confirm it fires on login and the message appears on your login/lock screen.

## Customizing messages

Edit `messages.txt` — one message per line. Lines starting with `#` are ignored, so you can use them for comments or examples. Add, remove, or edit lines freely; changes take effect on the next login (or run `./lockmotd.sh` manually to apply immediately).

## Logs

Each run appends a line to `~/Library/Logs/lockmotd.log` with the timestamp and message chosen.

## Uninstall

```bash
./uninstall.sh
```

This removes the LaunchAgent. It prints two optional follow-up commands if you also want to remove the sudoers rule and clear the current login screen message.
