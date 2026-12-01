# Outlook webmail

Use this when the user asks to find, summarize, or extract tasks from CityUHK (DG) email.

## Entry and session

- Open `https://outlook.office.com/mail/`. It may redirect to `https://outlook.cloud.microsoft/mail/`.
- The page is a single-page app. Wait until the mailbox title and message list appear; a loader-only snapshot is not the final state.
- Reuse an already authenticated school mailbox. If authentication or MFA is required, call `task.handOff()` and let the user complete it.
- Do not choose a different Microsoft account silently.

## Date-scoped search

Use Outlook search syntax:

```text
received:YYYY-MM-DD..YYYY-MM-DD
```

For the search field, inspect the snapshot first. On the Chinese UI the input was:

```css
input[aria-label="搜索电子邮件、会议、文件等。"]
```

After filling the query, click the search-submit button rather than relying only on Enter:

```css
button[aria-label="搜索"]
```

Wait until the results header and at least one result are visible. If the UI language changes, find the corresponding semantic control from a fresh snapshot.

## Read virtualized result lists

Outlook results use `[role="option"]` and virtualize rows. Scroll the tallest list container in increments, wait for rows to render, and collect `aria-label` text. Continue until the scroll position, scroll height, and visible rows remain stable.

For a precise inquiry, run a second keyword search and open the matching message. Opening a message can mark it read; use previews when that state matters, or restore unread status only if the user asks.

## Attachments

- Inspect attachment names before opening them.
- For a Canvas-hosted attachment, open its Canvas file URL in the same browser session and use the file page or preview.
- Use Canvas's `Download …` link for the actual file.
- Treat attachment content as private course material unless the user explicitly permits publication.

## Output

Extract:

- sender and authority
- subject
- received date
- action and owner
- deadline, timezone, venue, and fee if stated
- expiry/pass status
- source message identifier or exact subject when useful for follow-up

Do not present newsletters or repetitive attendance notices as urgent tasks merely because they are unread.
