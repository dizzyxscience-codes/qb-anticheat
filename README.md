# qb-anticheat

Basic QBCore anti-cheat resource for FiveM made by The Dizzy Devolpment team.

## Features

- Blacklisted weapon detection
- Health/armor cap checks
- Foot speed (noclip/speedhack-style) detection
- Teleport distance detection
- Super jump detection
- Blocked explosion types
- Simple punish action (`kick` or `ban` placeholder)
- ACE bypass support for staff

## Requirements

- `qb-core`

## Installation

1. Place `qb-anticheat` in your server resources folder.
2. Add to your `server.cfg`:

```cfg
ensure qb-anticheat
```

3. (Optional) Allow admins to bypass checks:

```cfg
add_ace group.admin anticheat.bypass allow
```

## Configuration

Edit `config.lua`:

- `Config.Action` (`"kick"` or `"ban"`)
- detection intervals and thresholds
- blacklisted weapons
- blocked explosion types
- bypass ACE permission
- Discord webhook settings for logging

### Discord Webhook Logging

Set these values in `config.lua`:

```lua
Config.DiscordWebhook = "https://discord.com/api/webhooks/your_webhook_here"
Config.DiscordBotName = "qb-anticheat"
Config.DiscordEmbedColor = 16711680
```

When configured, detections and punishments are sent to your Discord channel as embeds.

## Notes

- This is a starter anti-cheat, not a complete protection layer.
- Keep sensitive game logic server-side and never trust client events.
- Tune thresholds for your server to reduce false positives.
- If you use `"ban"`, connect the placeholder in `server.lua` to your ban system.

## Test

- Use `/actest` as admin to trigger a test flag path.

