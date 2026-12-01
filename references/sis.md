# SIS

Use SIS for the user's authoritative personal schedule, enrollment, registration windows, and exam timetable.

## Preferred entry

Open the school Portal:

```text
https://portal.cityu-dg.edu.cn/index.html#/
```

Then choose the **SIS** service card.

Direct access to `https://sis.cityu-dg.edu.cn/` may show a stale or invalid saved credential. Prefer the authenticated Portal path. If SIS still requires a password, SSO, CAPTCHA, or MFA, hand off control; never request or store the password.

## Adopt the opened page

Clicking SIS may create a new tab. After it loads, list `task.tabs()` and adopt the tab whose URL contains `sis.cityu-dg.edu.cn` if it is unmanaged.

The authenticated student homepage usually exposes:

- `Manage Classes`
- `Academic Records`
- `Academic Application`
- the Student ID and term

## Check the personal exam timetable

1. Select `Manage Classes`.
2. Open `View My Classes/Schedule`.
3. Select the correct term, for example `Semester A 2026/27`.
4. Choose `By Date`.
5. Set `From` to the first exam-period date and `To` to the last exam-period date.
6. Enable `Show Exam Schedule`.
7. Read every listed exam: date, start time, course, room, and status.
8. Check for overlapping dates/times and report any missing course.

If a control looks like a link but does not expand, try its enclosing button using the same accessible name. After an auto-submit, take a fresh snapshot because element refs are invalidated.

SIS may show only the start time. Do not invent an end time. Seat numbers may be published only at the venue on exam day.

## Cross-check course enrollment

On `By Class`, inspect the term and course list. A course can have no final-exam row; report “no exam listed” rather than assuming cancellation or absence from the course.

## Registration

Use the dates and rules from Outlook, then perform actual registration in SIS:

1. Review the term and program.
2. Inspect prerequisites, credits, and the shopping cart.
3. Ask before enrolling, dropping, swapping, or changing a course.

Do not infer that a saved cart equals successful registration.
