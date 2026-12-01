---
name: ego-campus-copilot
description: Use ego lite to navigate City University of Hong Kong (Dongguan) student systems—Outlook webmail, SIS, and Canvas—for course discovery, assessment tracking, exam-timetable checks, email triage, and actionable study summaries. Not for submitting work, changing enrollment, or bypassing authentication.
metadata:
  version: "1.0.0"
  tested_against: "ego lite 2.2.1"
  institution: "City University of Hong Kong (Dongguan)"
---

# Ego Campus Copilot

Use this skill for CityUHK (DG) student workflows that combine a browser with `ego-browser`. Treat portal sessions as the user's own authenticated browser context.

## First move

1. Read the installed `ego-browser` skill and run `ego-browser skill` before using the browser.
2. Choose the authoritative source for the request:
   - Course content, announcements, assignments, grades, and files: Canvas.
   - Personal class schedule, registration, and exam timetable: SIS.
   - Official university notices and deadline communications: Outlook.
3. Read only the reference needed for that source:
   - Outlook: [references/outlook.md](references/outlook.md)
   - SIS: [references/sis.md](references/sis.md)
   - Canvas: [references/canvas.md](references/canvas.md)
   - Output and task patterns: [references/workflows.md](references/workflows.md)

## Source hierarchy

When sources disagree, prefer:

1. SIS for the user's personal enrollment, term, and official exam timetable.
2. Outlook for institution-wide deadlines, closures, registration windows, and policy notices.
3. Canvas for what is actually assigned, submitted, graded, or attached to a course.

State the source and access time for time-sensitive conclusions. Distinguish confirmed facts from missing or unread information.

## Operating rules

- Keep one ego TaskSpace for one user goal. Reuse its pages and preserve an authenticated session when possible.
- Default to read-only navigation and extraction.
- Do not submit assignments, send email, change enrollment, delete messages, or alter calendar events unless the user explicitly asks.
- Stop and hand control back for passwords, SSO prompts, CAPTCHA, 2FA, device approval, or ambiguous account selection.
- Do not place credentials, student IDs, personal email addresses, one-time codes, screenshots with personal data, or extracted private mail in a repository.
- Do not copy copyrighted lecture material or protected course files into a public repository. Link to the original course only.
- Before concluding that data is absent, inspect the full relevant view and the correct term or folder. For virtualized lists, continue scrolling and verify the endpoint.

## Completion standard

Return a compact answer that prioritizes dates, times, locations, owners, and the next action. Include conflicts or unknowns. For multi-source work, say which source is authoritative and flag stale duplication.
