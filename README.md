# madOS for Claude

Grow a local business or run a marketing agency with Claude and [madOS](https://mados.ai).

Tell Claude about your business. It asks the right questions, suggests what will bring in more customers, and sets it up for you in madOS: booking pages, reminders, missed-call text back, follow-ups, review requests, a website, funnels and quizzes, Facebook and Google ads, and an AI receptionist. Nothing goes live without your yes.

## Skills

| Skill | For |
| --- | --- |
| `local-business-onboarding` | A business owner: learns your business, proposes a growth plan and builds it. |
| `agency-onboarding` | An agency: your brand and domain on the app, the plans you sell, a ready-made setup for your niche, your clients, and finding new ones. |
| `websites-and-funnels` | Websites, landing pages, funnels, quizzes and surveys that turn visitors into bookings. |
| `facebook-and-google-ads` | Facebook, Instagram and Google ads, with every lead in your CRM and followed up in minutes. |
| `ai-receptionist` | An AI that answers calls, texts and chat, books appointments and hands over to your team. |

## Install

In Claude Code:

```
/plugin marketplace add hachly/mados-plugin
/plugin install mados@mados
```

Then ask: "Help me grow my business with madOS" or "Set up my agency on madOS".

The plugin connects to madOS at `https://mcp.mados.ai`. The first time, you enter your workspace address, sign in, and choose which business Claude may work in, what it may do and how much it may spend. If you run madOS yourself, use your own address followed by `/mcp`.

## Calls and recordings

An AI receptionist can answer and place phone calls, and calls can be recorded or transcribed. Each business sets the notice its AI agent opens calls with (that callers are talking to an AI) and its recording notice. Whether callers must be told, and how, depends on where the business and its callers are; the business is responsible for it, and Claude asks the owner to confirm this before turning on calls, recording or transcripts.

No madOS account yet? Start at [mados.ai](https://mados.ai).

## License

MIT
