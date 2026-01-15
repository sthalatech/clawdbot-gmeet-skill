# google-meet

Clawdbot skill for joining and controlling Google Meet calls via headless browser automation.

## Features

- **Join meetings** - By code or URL, with mute/video control
- **Meeting controls** - Mute, unmute, camera on/off, leave
- **Chat** - Send and read chat messages
- **Participants** - List and count participants
- **Captions** - Enable, read, and save captions/transcripts
- **Screenshots** - Capture meeting screenshots

## Requirements

- Google Chrome installed
- Clawdbot gateway running with browser enabled
- Google account logged in (one-time setup)

## Installation

```bash
# Install via ClawdHub
npx clawdhub install google-meet

# Or manually
cp -r google-meet ~/clawd/skills/
chmod +x ~/clawd/skills/google-meet/meet-cli
ln -sf ~/clawd/skills/google-meet/meet-cli ~/.local/bin/meet-cli
```

## Setup

### 1. Install Chrome (if not installed)

```bash
# Ubuntu/Debian
wget https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb
sudo dpkg -i google-chrome-stable_current_amd64.deb
sudo apt-get -f install
```

### 2. Configure clawdbot.json

```json
{
  "browser": {
    "enabled": true,
    "executablePath": "/usr/bin/google-chrome",
    "headless": true,
    "noSandbox": true
  }
}
```

### 3. Login to Google (one-time)

```bash
# Start browser
clawdbot browser start --url http://127.0.0.1:8082/

# Navigate to Google login
meet-cli auth
# Complete login in the browser
```

## Usage

```bash
# Join a meeting
meet-cli join abc-defg-hij

# Join muted without video (default)
meet-cli join abc-defg-hij --mute --no-video

# Control meeting
meet-cli mute
meet-cli unmute
meet-cli video off
meet-cli leave

# Chat
meet-cli chat "Hello!"
meet-cli chat --read

# Participants
meet-cli participants
meet-cli participants --count

# Captions
meet-cli captions --on
meet-cli captions --read
meet-cli captions --save transcript.txt

# Screenshot
meet-cli screenshot /tmp/meet.png

# Status
meet-cli status
```

## Limitations

- **No real audio/video**: Headless Chrome cannot capture/play audio. Use for observation only.
- **Google login required**: Must be logged into Google in the browser profile.
- **UI changes**: Google Meet UI updates may break selectors - report issues.
- **Waiting room**: If host has waiting room enabled, you'll need manual admission.

## License

MIT

## Linux Workaround

If you see WebSocket connection errors (403 Forbidden), create a Chrome wrapper:

```bash
sudo tee /usr/local/bin/google-chrome-meet << 'WRAPPER'
#!/bin/bash
exec /usr/bin/google-chrome --remote-allow-origins=* "$@"
WRAPPER
sudo chmod +x /usr/local/bin/google-chrome-meet
```

Then set `browser.executablePath` to `/usr/local/bin/google-chrome-meet` in your clawdbot config.
