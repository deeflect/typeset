# Changelog

All notable changes to Typeset.md. Versions follow [Semantic Versioning](https://semver.org).

## [1.1.2] - 2026-12-13

Live reload keeps up with continuous edits, and you have more control over what you copy, share and save.

### Fixed

- Copy as Rich Text (<kbd>⇧⌘C</kbd>) copies just the selection in the reader and source editor. With nothing selected, it copies the whole document.
- Share a Copy includes unsaved edits and leaves the original file alone.
- If Typeset can’t read a conflicting file, your draft stays open with Retry and Save As options. Conflict warnings wrap in narrow windows.
- If a checkbox change can’t be saved, Save As lets you keep the change in a writable copy.

### Changed

- The reader shows intermediate revisions while another app writes to a large file. Update notices appear when the new content is ready.
- Source editing follows the reader’s zoom level. Code block Copy buttons are easier to see in light and dark modes.
- Open Quickly accepts typing while it searches the folder and waits for the search to finish before showing No Matches.

## [1.1.1] - 2026-12-05

Reliability and responsiveness fixes for live reload, source editing, MDX, and large documents.

### Fixed

- MDX documents with tab-attributed nested components no longer crash the reader or Quick Look.
- Live reload now stays accurate when an edit changes the first line of a block (such as setext headings or list continuations) and clears rapid change pulses cleanly.
- Source edit mode: <kbd>⌘E</kbd> preview on New from Clipboard documents now preserves Save As prompts on close or navigation, "Keep Mine" conflict choices persist across further edits, and Light/Dark switches restyle inline code backgrounds.
- Task checkboxes inside blockquotes and nested list markers now toggle on click.
- Native <kbd>⌘G</kbd> / <kbd>⇧⌘G</kbd> find now initializes reliably on the first search in a fresh window, and unreadable external file writes surface an error instead of failing silently.
- Fixed a background timer leak when closing or leaving a window mid-reload animation.

### Changed

- Saving and toggling checkboxes parse off the main thread, change markers clip to the visible viewport, vertical window resizes skip redundant attachment updates, and queued code-highlight or diagram work cancels on rapid scrolling or file switches.
- Faster UTF-8 line splitting during incremental live reload.

## [1.1.0] - 2026-11-24

Diagrams and math, drawn right on your Mac with no network access.

### Added

- Mermaid diagrams: flowchart, sequence, state, ER, class, pie, git graph, journey and architecture. They are drawn natively and offline. If a diagram can't be drawn, you see its source instead.
- LaTeX math: inline `$…$`, display `$$…$$`, and `math`, `latex` or `tex` code blocks. Formulas sit on the text baseline.
- Quick Look thumbnails: Finder icons for .md files now show the first page.
- A `typeset` command for Terminal: open a file, a folder, or piped text with `git diff --stat | typeset -`. See [CLI and agent hooks](https://github.com/deeflect/typeset/blob/main/docs/cli-and-agents.md) for a Claude Code hook that opens plans as they are written.

### Changed

- Large files open and reload faster: each document is parsed once, footnotes are found in a single pass, and the outline is cached.

## [1.0.1] - 2026-11-14

First public release. Free, open source under AGPL-3.0, signed and notarized.

### Added

- Live reload in place: when the file changes, only the changed part redraws and your place stays put.
- Change markers: a blue bar shows what changed since you last opened the file. <kbd>⌥⌘↓</kbd> jumps to the next change.
- Copy for agent: <kbd>⇧⌥⌘C</kbd> copies a passage with its file path and line numbers.
- GitHub-flavoured Markdown: tables, highlighted code, alerts, footnotes, task lists, frontmatter and README HTML. Light and dark follow your Mac.
- Quick Look: press <kbd>Space</kbd> on a .md file in Finder to preview it.
- Folders: <kbd>⇧⌘O</kbd> opens a folder, <kbd>⌘K</kbd> jumps to any file in it by name.
- Export as PDF (<kbd>⇧⌘E</kbd>), print, or Rich Text for Pages, Word and Google Docs.
- Edit the source with <kbd>⌘E</kbd>. Ticking a task in the reader saves it to the file.
- New from Clipboard opens whatever Markdown you copied.
- No account, no analytics, no network access.

[1.1.2]: https://github.com/deeflect/typeset/releases/tag/v1.1.2
[1.1.1]: https://github.com/deeflect/typeset/releases/tag/v1.1.1
[1.1.0]: https://github.com/deeflect/typeset/releases/tag/v1.1.0
[1.0.1]: https://github.com/deeflect/typeset/releases/tag/v1.0.1
