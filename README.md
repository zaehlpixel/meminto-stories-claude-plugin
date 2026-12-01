# Meminto – Write Your Book for Claude

![Meminto Stories](assets/logo-square-512x512.png)

**From idea to printed book.** Plan, write and organize your book with Claude.
Turn memories, ideas and scattered notes into a coherent manuscript, find a
central thread and develop your own voice. Planning, coaching and feedback on
supplied passages can begin in the conversation without a Meminto account.
Review the final layout and order your printed book in Meminto when you are
ready; the plugin does not place orders or process payments.

Connect [Meminto](https://meminto.com/) to work with an existing book: organize
chapters, rename the book, chapters and sections, change the author name and the
dedication, save approved revisions, delete answers, sections or chapters into
the book's trash and restore them, import manuscripts and supported photos,
resume private working notes and check technical print readiness. You can also
ask how many credits you have and what they were spent on, and how much of your
book's package is left (pages, words, contributors, images, audio and video).
Seven shared workflows support memoirs, family and travel stories, other factual
subjects and explicitly requested fiction. Guided questions and free writing are
both welcome. No questionnaire or complete chapter plan is required.

## What the plugin contains

- A remote MCP server reference to `https://app.meminto.com/mcp/v1/mcp.php`,
  the same server as the Meminto Stories connector.
- Seven skills:

| Skill | What it helps with |
| --- | --- |
| `start-book` | Begin or continue a book through a guided interview or free writing, including an empty book and an author without an idea. |
| `shape-book` | Find a central thread, a flexible structure and a chapter plan, or organize scattered material. |
| `writing-coach` | Small optional exercises and explanations of writing techniques, in the author's own voice. |
| `rewrite-story` | Faithful revision, including Hemingway-inspired clarity, shown as a preview before anything is saved. |
| `review-book` | Editorial feedback on structure, continuity, voice and reader orientation, citing the actual passages. |
| `import-book` | Private manuscript upload, a proposed structure and a complete conversion review before an approved import. |
| `check-print-readiness` | Technical print blockers, warnings and optional improvements. |

## Installation

**Claude Code:**

```
/plugin install meminto-stories --marketplace zaehlpixel/meminto-stories-claude-plugin
```

Older versions: `/plugin marketplace add zaehlpixel/meminto-stories-claude-plugin`,
then `/plugin install meminto-stories@meminto`.

**claude.ai and the Claude desktop app (Chat and Cowork):** open
Customize → Plugins, add a marketplace from GitHub with
`zaehlpixel/meminto-stories-claude-plugin` and install "meminto-stories".
Connect Meminto when the plugin asks for it.

## Requirements

- No Meminto account is needed for conversation-only planning, coaching or
  feedback on supplied book material. Reading or saving stored book content
  requires a connected Meminto account and an accessible existing book.
- Sign-in uses Meminto's OAuth page (Authorization Code with PKCE). Your
  Meminto password is entered only on `app.meminto.com`; the plugin contains no
  credentials or tokens.

## What the Meminto server's tools can do

The plugin connects to the Meminto MCP server. Besides reading and writing book
content, some of its tools act beyond a single text change. Each one runs only
when you ask for it, and the assistant shows what will happen and waits for your
explicit approval first:

- **Send:** send a feedback message you approved to Meminto support; create a
  private upload link for your own files.
- **Publish into the book:** accept or reject contributions that guests or
  co-authors submitted, which adds their text to the book or discards it.
- **Delete:** move an answer, section or chapter to the book's trash (it can be
  restored); detach or replace a photo or video in an answer; merge or split
  answers. Whole books and accounts cannot be deleted.
- **Change access:** show the book's invite link for sharing (only after you
  agree, because it does not expire); change a collaborator's role; remove a
  collaborator's or a guest's access to the book.
- **Change settings:** switch a book's security question, question-email
  weekday or your own email notifications, when the server enables it.
- **Create:** start one free trial book after you approve its theme, title and
  capacity, with a separate permission.
- **Pay:** none. The server cannot order prints, buy credits or take payments.

Your Meminto role in the book limits all of this; manuscript import, for
example, is owner-only.

## How changes are handled

- Suggestions are not authorization. Nothing is saved unless you ask for it.
- Rewrites of existing text are stored as a concrete preview first. They are
  applied only after your explicit approval and only with the matching current
  preview version. Facts, uncertainty, narrator, voice and media are preserved.
  Missing memories, dialogue and facts are never invented.
- Deleting one answer, section or chapter is shown as a preview first,
  including any writing by other people, and happens only after your explicit
  approval. Deleted items go to the book's trash and can be restored. One item
  per request; whole books cannot be deleted.
- Manuscript import is owner-only and needs an existing writable book. A file
  attached to the chat is not a Meminto upload: the skill gives you a private
  upload link, shows the complete converted plan, and adds new chapters and
  sections at the end of the book only after you approve. Supported sources are
  DOCX, UTF-8 TXT and Markdown, and, when enabled, digital PDF text with supported
  embedded images. No OCR or exact original layout is promised. Recognized
  public YouTube links can become video/QR references; other links stay text.
  Remote videos are not downloaded and original photos are never replaced by
  generated pictures.
- Book permissions, book status and package capacity always apply.
- When first-book setup is enabled, register and confirm your email in the
  Meminto browser flow, then grant access separately. Eligible accounts can
  approve a free trial book after reviewing its theme, title and actual
  capacities, also when they already own books (a new trial book is an
  additional book, never a way to continue an existing one; a few per day).
  Blank mode adds no preset questions. A separate permission is required;
  existing write grants do not automatically include it.
- Titles, the author name on the cover and the dedication change only after you
  approved the exact wording. Before printing, the assistant asks whether you
  want a dedication if the page is still empty.
- The print layout (table of contents, chapter and story titles, a new page
  before each story) can be changed for the whole book or for single stories,
  only after you agree. A Mini book has separate limits for chapters and
  sections; a full chapter list does not stop you from writing in an existing
  chapter.
- Feedback to Meminto support is optional. The assistant first shows you the
  complete message and sends it only after you agree; it contains your words, a
  few technical facts, your account name and email (so support can reply) and the
  title and ID of the book concerned, never book text.
- Your credit balance and history and your book's progress, usage and limits
  can be read at any time. Credits and larger packages are bought in your
  Meminto account, never in the conversation.
- When the server enables settings changes, you can switch the security
  question after a QR scan, the weekday of the question email (both owner or
  assistant only) and your own email notifications for a book. Each change is
  shown as a preview with old and new values and is saved only after your
  explicit approval. The CC recipient of book emails is shown to owners and
  assistants but cannot be changed here.
- General book creation, template changes, whole-book deletion, print orders,
  buying credits and payments are not supported.
- When the server enables private working notes, they stay outside printed
  book content and are private to you and the selected book.

## Data and privacy

The plugin runs no local code. It sends requests only to the Meminto MCP server
above, which returns the book data needed for the tools Claude calls (for
example outlines, sections, media metadata, import previews or print findings)
to Claude so it can answer you. When you ask about credits, it also returns
your account's credit balance and history. Meminto stores data under its
[privacy policy](https://meminto.com/privacy-policy/) and
[terms](https://meminto.com/general-terms-and-conditions/). You can disconnect
at any time in Claude's connector settings; disconnecting does not delete your
Meminto books.

## Example prompts

- "I want to write a book, but I don't know where to start."
- "Help me turn my memories and notes into a chapter plan."
- "I already have a manuscript. Help me organize it into a book."
- "How many credits do I have, and how much audio is left in my book?"

The connection is needed for stored book operations, not to discuss an idea.
A plan in the conversation does not create a book in Meminto. An installation
screen may still offer connector setup; it is distinct from the writing task.

## Support

- Help center: https://helpdesk.meminto.com
- Email: support@meminto.com
- Website: https://meminto.com/

Copyright Meminto GmbH. See [LICENSE](LICENSE).

If you choose to send feedback, the message you approved goes to Meminto support
(support@meminto.com) together with your account name and email, the title and ID
of the book concerned and a few technical facts such as the tool involved. It
never contains book text and is never sent without your agreement.
