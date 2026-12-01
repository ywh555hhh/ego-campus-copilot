# Reusable workflows

## Monthly email triage

Prompt:

```text
Use $ego-campus-copilot to review my school Outlook mail from DATE_START through DATE_END. Give me a prioritized todo list and a categorized notice brief. Mark expired items separately.
```

Return two sections:

1. **Todo**: only actionable items, sorted by urgency.
2. **Notices**: academic, campus operations, and optional opportunities.

Do not turn every unread message into a task.

## Exam timetable audit

Prompt:

```text
Use $ego-campus-copilot to check my SIS exam timetable for TERM. Report date, start time, course, venue, missing courses, and conflicts.
```

Use Outlook only for the university-wide exam period or rules. Use SIS for the personal schedule.

## Course workspace map

Prompt:

```text
Use $ego-campus-copilot to find all of my Canvas courses for TERM. Group them by course code and list direct course links plus the navigation tabs each page actually exposes.
```

## Assessment radar

Prompt:

```text
Use $ego-campus-copilot to combine my Canvas due dates with relevant school email notices. Separate official deadlines from tentative or unknown information.
```

Source order:

1. SIS for enrollment and personal exams.
2. Outlook for official notices.
3. Canvas for assignment details and submissions.

## Final handoff format

Use a short lead sentence, then:

- **Immediate**: items due within 72 hours or blocking academic access
- **This week**: dated tasks
- **Notices**: non-actionable changes
- **Unknowns**: what the systems do not establish

Include exact dates and local times. Never include passwords, student identifiers, or unredacted personal screenshots in a public artifact.
