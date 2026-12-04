# Threads Board

**An infinite board with blocks and threads between them** — in the spirit of Freeform and Obsidian Canvas.
One HTML file, no install, no accounts, works offline.

*[Читать на русском](README.ru.md)*

## Features

- **Blocks:** text, code (syntax highlighting), to-do lists, images, GIFs and mp4 videos
- **Threads:** drag from the dot on a block's edge to another block to connect them
- **Folders with their own boards:** double-click a folder to zoom into its inner board
  (smooth animation, breadcrumb path to go back). The folder itself shows a live thumbnail
  of what is inside. Folders can be nested
- **Right-click menu** for everything: create blocks, code snippets, duplicate, move to a folder, delete
- **Drag & drop** files onto the board: images, GIFs, videos, source code and text files
- **Sidebar** with boards grouped into folders
- **Settings** (⚙, bottom left): themes (system, dark, light, midnight, forest, sunset),
  background style (dots, grid, lines, plain), custom background color and accent color,
  **your own background image** with dimming and blur, editable code snippets, English / Russian UI
- **Automatic saving** in your browser, plus a one-click backup to a file

## Quick start

**Just open it:** download `index.html` and open it in any modern browser.

**As a website:** enable GitHub Pages (`Settings → Pages → Branch: main`) and the board
will be available at `https://<your-name>.github.io/<repo-name>/`.

**As a desktop app on Linux (Arch / CachyOS):**

```bash
bash install.sh
```

The script adds *Threads Board* to your app launcher. It opens in its own window
without tabs or an address bar. Chromium is used if installed, otherwise Firefox.

## Controls

| Action | How |
|---|---|
| Create a block | Right-click on empty space (or double-click) |
| Connect blocks | Drag from the dot on a block's edge to another block |
| Create a block and connect it | Drag a thread and release on empty space |
| Open a folder | Double-click it |
| Go back | Click a level in the path at the top right |
| Zoom | Mouse wheel |
| Pan | Drag the empty background |
| Move a block | Drag its header (a folder moves together with its branches) |
| Delete | `Delete` key, or right-click → Delete |
| Insert a code snippet | Right-click → Code snippet… |

## Your data

Everything is stored locally in your browser (local storage and IndexedDB for images and videos).
Nothing is uploaded anywhere: the app makes no network requests and has no tracking.

- Back up: `⚙ → Backup to file` (images and videos are included)
- Restore: `⚙ → Load from file`
- Boards live in the browser profile, so they are tied to the browser/app you use.
  Opening the same page in another browser starts with an empty board.

## Credits

Built with the help of [Claude](https://claude.ai) by Anthropic.
