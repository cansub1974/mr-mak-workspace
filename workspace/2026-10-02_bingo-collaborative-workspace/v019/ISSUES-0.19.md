# BCW V0.19 issue list

Collected from work use of V0.18, from 27 November 2026. Code references are to the
V0.18 source (BCW commit 39f4614).

**Status (29 November 2026):** issues 1-7 are built in V0.19, BCW `release/0.19`
commits 90bc5ff and dc472ce (local, not pushed); tests `v2/tests/test_release19.py` and
`v2/tests/release19-ui.mjs`; full suite 927 passed, 7 skipped. Release notes
`docs/RELEASE-0.19.md`. Issue 5 got **Read again** in Add documents; Docling status
on the Ascent services page was not added.

## BCW

### 1. Assistant gives up on long chats after 10 minutes

- **Seen:** after a while of work in one chat the Assistant shows "Local Codex failed
  at inference. Check the local Ollama service…". The owner confirmed it happens at
  about 10 minutes. The Ascent's `llama-chat` log shows
  `srv operator(): http client error: Failed to read connection`, meaning BCW hung up
  while the Ascent was still working. No context or memory error was logged.
- **Cause:** `INFERENCE_TIMEOUT=600` (`v2/bcw_desktop/agent.py:156`) is a fixed limit
  on the whole turn (`agent.py` `Server.run`, `self.done.wait`). Long chats on
  Inkling, including Codex's own compaction turn, can exceed it.
- **Fix:** time out on lack of progress (no app-server events for about 10 minutes),
  with an overall ceiling of about 30 minutes. Test with a fixture server that keeps
  emitting progress past 10 minutes, and one that goes silent.

### 2. BCW uses the whole shared context pool for one chat

- **Seen:** the Ascent runs Inkling with `np = 2`, `kv-unified = true`: one
  262144-token pool shared by two conversations. With the context field blank, BCW
  takes all of it (`model_settings.py` around line 240, `slot_context`), and Codex
  compacts only at 3/4 of that (196608, `agent.py` `model_auto_compact_token_limit`).
  Turns get slow before compaction, and a second conversation (another BCW user or
  OpenCode on HAL3000) shares the same pool.
- **Workaround in place:** set Administration → Model server context to 131072.
- **Fix:** when the server's slots share one pool, default to a share of it (for
  example the pool divided by the slot count) and say so in the Model server page.

### 3. Assistant failure message names Ollama

- **Seen:** `failure_guidance` (`agent.py` around line 497) tells the user to check
  "the local Ollama service" whatever the server is; at work it is llama.cpp on the
  Ascent.
- **Fix:** name the configured model server, and give a specific message for a
  timeout: "The model took too long to answer. Start a new chat or try again; this
  chat is kept."

### 4. A duplicate in Library → Add documents cannot be removed

- **Seen:** dropping a file already in the library shows "Already in the library" in
  "Will be filed as", and the row stays stuck. It was cleared once by posting its id
  to `/api/library/intake-dismiss` through OpenCode.
- **Cause:** `v2/src/library-intake.jsx`: the checkbox is disabled for rows with a
  `problem`, and "Remove from list" only acts on selected rows. The backend
  (`library_intake.dismiss`) already accepts any open row the user owns.
- **Fix:** let problem rows be ticked for removal (File selected still sends only
  ready rows), or add a per-row Remove button. Add a UI test.

### 5. Docling fell back to the plain reader once (watch)

- **Seen:** a "Docling not functioning, using the fallback" note in Add documents; the
  owner then found it fine. Cause not recorded.
- **Next:** if it recurs, record the exact note (unreachable, timed out, or could not
  read) and `sudo docker ps -a --filter name=docling` on the Ascent. Consider showing
  Docling's status on the Ascent services page and offering "Read again with Docling"
  for files read by the fallback.

### 6. Attaching an image for an image edit looks like it failed

- **Seen:** the owner wanted a ComfyUI image edit in the Assistant and could not attach
  an image to the chat.
- **Cause:** the only attach control is "Add a file to this session" under "Files and
  execution", below the chat (`v2/src/agent-workspace.jsx`). The upload itself accepts
  images and `edit_image` can use them (`image_edit.queue` looks them up in the
  session's files), but attachment reading (`attachment_extract.py`) only knows text
  documents, so the image is shown as **Failed: Unsupported attachment**, and that
  error is put in the model's context (`attachments.context`), so the Assistant may
  also believe the image is unusable.
- **Fix:** an attach button beside the message box; PNG, JPEG and WebP listed as
  "Image, ready for image edits" (no text reading, no Failed state, no Retry); the
  model's context names the image path and says `edit_image` can use it. Test an
  image upload end to end with a fixture ComfyUI.

### 7. The Assistant answered one person at a time for the whole site

- **Seen:** the owner asked whether the Assistant only works for one person at a time.
  It did: `agent.Manager` had `threading.Semaphore(1)` from the 8 GB office-PC days, so
  everyone queued behind one turn, which with issue 1's 30-minute ceiling could mean a
  30-minute wait.
- **Fix (built):** two turns at once on llama.cpp when Model server settings work out
  room (`min(2, total_slots, slot n_ctx // context)`), one per person, one at a time on
  Ollama. Takes effect after Model server settings are saved once.

## HAL3000 OpenCode kit (not BCW, tracked here for the same trip)

- **MCP tools off by default:** a new chat sent about 50k tokens, mostly MCP tool
  descriptions. The installer now hides MCP tools and adds `browser`, `cad` and
  `images` agents that switch one group on (tested on OpenCode 1.19.6 against a mock
  server). Staged in `D:\Downloads\HAL3000-OpenCode-stage\pkg`; not yet on the
  Transcend or committed.
- **Approvals:** the owner finds approving every edit and command cumbersome. Options
  given: allow edits, or edits and commands with the deny list kept. Pending the
  owner's choice for the kit default.
- **Speed:** Inkling vs gpt-oss-120b in OpenCode not yet measured on the Ascent.
