---
description: Review code changes with Crit
---

Review the changes with `crit $ARGUMENTS`, then address the reviewer's comments
until approved.

1. If the shell tool supports `background`, run `crit` with `background: true`
   and no timeout; otherwise run it in the foreground with `timeout: 86400000`.
   Never poll or launch a second `crit` while one is running.
2. After launching in the background, read the command's streamed output once to
   find the Crit address (e.g. `Started crit daemon at http://localhost:<port>`).
   Show that address in your reply and tell the user to click **Finish Review**
   when done — browsers don't always open automatically. Then end your turn and
   wait for the completion notification. In foreground mode, wait for the
   command to exit. Do not continue until `crit` exits. If the wait is
   interrupted, rerun the same command to reconnect.
3. Read stdout (check stderr for `approved: true|false`). For each unresolved
   comment, make the change in the referenced source file, then reply with
   `crit comment --reply-to <id> --author 'OpenCode' '<what you did>'`.
   Do not pass `--resolve`; resolving is the reviewer's call. Run the same
   `crit` command again for the next round and repeat until approved.

Keep explanations in the Crit replies, not in chat.
