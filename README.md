# clawdbot-gmeet-skill

Clawdbot skill for joining and controlling Google Meet calls via headless browser automation: join, mute/unmute, chat, participants, captions, and screenshots.

## Install

```bash
npx clawdhub install google-meet
```

Requires Google Chrome installed, a Clawdbot gateway with browser enabled, and a Google account logged in (one-time setup via `meet-cli auth`). See `SKILL.md` for the Chrome config and login walkthrough.

## Usage

```bash
meet-cli join abc-defg-hij --mute --no-video
meet-cli mute
meet-cli chat "Hello!"
meet-cli participants --count
meet-cli captions --save transcript.txt
meet-cli leave
```

**Limitation:** headless Chrome cannot capture or play audio/video — observation only.

## Contributing

Issues and PRs are welcome. For significant changes, please open an issue first to discuss what you'd like to change.

## Reporting Issues

Found a bug or have a feature request? [Open an issue](../../issues/new) with steps to reproduce (or the use case, for feature requests).

## License

MIT © Sthala
