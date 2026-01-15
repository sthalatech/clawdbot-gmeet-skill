---
name: google-meet
description: Join and interact with Google Meet calls headlessly - join meetings, control audio/video, read chat, and capture screenshots.
homepage: https://meet.google.com
metadata: {"clawdbot":{"emoji":"📹","requires":{"bins":["google-chrome"]}}}
---

# google-meet

Join and control Google Meet calls via headless browser automation.

## Prerequisites

- Google Chrome installed (`google-chrome` in PATH)
- Clawdbot browser enabled and configured
- Logged into Google account in the browser profile

## Setup

### 1. Configure browser in clawdbot.json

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

### 2. Login to Google (one-time)

Run browser in headful mode first to login:
```bash
# Temporarily set headless: false, then:
clawdbot browser start
# Navigate to Google and login
# Then revert to headless: true
```

Or use the meet-cli tool:
```bash
meet-cli auth
```

## Commands

### Join a Meeting

```bash
# Join by meeting code
meet-cli join abc-defg-hij

# Join by full URL
meet-cli join "https://meet.google.com/abc-defg-hij"

# Join with options
meet-cli join abc-defg-hij --mute --no-video --name "Bot"
```

### Control Meeting

```bash
# Toggle microphone
meet-cli mute
meet-cli unmute

# Toggle camera
meet-cli video on
meet-cli video off

# Leave meeting
meet-cli leave

# Get meeting info
meet-cli status
```

### Chat

```bash
# Send chat message
meet-cli chat "Hello everyone!"

# Read recent chat
meet-cli chat --read

# Read chat continuously
meet-cli chat --follow
```

### Screen & Participants

```bash
# Take screenshot
meet-cli screenshot /tmp/meet.png

# List participants
meet-cli participants

# Get participant count
meet-cli participants --count
```

### Captions & Transcription

```bash
# Enable captions
meet-cli captions on

# Read captions (live)
meet-cli captions --read

# Save transcript
meet-cli captions --save /tmp/transcript.txt
```

## Browser Tool Integration

You can also use Clawdbot's browser tools directly:

```javascript
// Navigate to meet
browser_navigate({ url: "https://meet.google.com/abc-defg-hij" })

// Click join button
browser_eval({ expression: "document.querySelector('[data-mdc-dialog-action=\"join\"]')?.click()" })

// Mute
browser_eval({ expression: "document.querySelector('[data-is-muted=\"false\"][aria-label*=\"microphone\"]')?.click()" })

// Take screenshot
browser_take_screenshot({})
```

## Common Workflows

### Attend a meeting silently
```bash
meet-cli join abc-defg-hij --mute --no-video
meet-cli captions on
meet-cli captions --save /tmp/meeting-notes.txt
# ... meeting happens ...
meet-cli leave
```

### Monitor meeting
```bash
meet-cli join abc-defg-hij --mute --no-video
watch -n 30 'meet-cli participants --count'
```

## Selectors Reference

Key DOM selectors for Google Meet (may change with updates):

| Element | Selector |
|---------|----------|
| Join button | `[data-mdc-dialog-action="join"]`, `button[jsname="Qx7uuf"]` |
| Mute button | `[aria-label*="microphone"]`, `[data-is-muted]` |
| Camera button | `[aria-label*="camera"]` |
| Leave button | `[aria-label="Leave call"]` |
| Chat input | `textarea[aria-label*="message"]` |
| Chat send | `button[aria-label="Send"]` |
| Participants | `[data-participant-id]` |
| Captions toggle | `[aria-label*="captions"]` |
| Captions container | `[class*="caption"]` |

## Troubleshooting

### "Not signed in"
Run `meet-cli auth` to login interactively.

### "Waiting room" / "Ask to join"
The meeting host needs to admit the bot, or use a meeting where you're the host.

### No audio/video permissions
Headless Chrome doesn't have real audio/video. Use `--mute --no-video` to avoid issues.

### "Browser not found"
Ensure `google-chrome` is in PATH and browser config is set in clawdbot.json.

## Notes

- Headless Chrome has no audio input/output - use for observation only
- For real participation with audio, use headed mode or a different tool
- Google Meet UI changes frequently - selectors may need updates
- Rate limit your interactions to avoid being flagged

## Linux Setup Note

On Linux, you may need to create a Chrome wrapper script to allow WebSocket connections:

```bash
# Create wrapper
sudo tee /usr/local/bin/google-chrome-meet << 'WRAPPER'
#!/bin/bash
exec /usr/bin/google-chrome --remote-allow-origins=* "$@"
WRAPPER
sudo chmod +x /usr/local/bin/google-chrome-meet

# Update clawdbot config
# In ~/.clawdbot/clawdbot.json, set:
# "browser": {
#   "executablePath": "/usr/local/bin/google-chrome-meet"
# }
```
