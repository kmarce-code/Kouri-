# Daily sweep: scheduled task settings

Paste these into Unsloth's Scheduled page → New task.

- **Name:** Haiti daily sweep
- **Schedule:** Daily, 06:00, your time zone (America/Chicago)
- **Project:** Haiti Briefs
- **Tools:** Web search ON, Code ON (so it can write the logbook files)
- **Skills:** chosen: haiti-osint-sweep, intel-brief
- **Model:** your main model (a larger one works better for this)

**Prompt:**

```
Run @haiti-osint-sweep for {{$date}}. Follow it step by step: read the logbook,
search non-US sources from the last 48 hours, log only new findings with
timestamps and Admiralty grades, flag disagreements, and route relevant findings
to this project. If you now have 3 or more strong findings for this project that
are not yet in a draft, also run @intel-brief to make the next draft version.
Start your reply with "PING:" plus the headline only if a finding meets
big-news.md; otherwise start with "No ping."
```
