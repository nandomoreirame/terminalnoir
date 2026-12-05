# Changelog

All notable changes to this project are documented in this file.

This project adheres to [Keep a Changelog](https://keepachangelog.com/en/1.0.0/) and follows [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.4.0] - 2026-12-05

### Changed

- Select text in amber (`accent.primary`) with `accent.onPrimary` text in Ghostty, kitty, Alacritty, iTerm2, Noctalia's terminal template, Neovim and Vim (`Visual`), micro, fish (vi-mode selection), Zen Browser and the VS Code integrated terminal.
- Use a translucent amber wash for the text selection in the VS Code editor, Hyper and Obsidian, which only take a background color, so the text keeps its own color.
- Keep `surface.selection` for selected rows and menus (`PmenuSel`, fish search matches) and relabel it on the website and in the README.
- Select text in amber on the website.

## [0.3.2] - 2026-11-12

### Added

- Add a /dev/null terminal client port with `terminal-noir.json` and `terminal-noir-paper.json` custom themes and a merge command for `tui.json`.

## [0.3.1] - 2026-11-02

### Changed

- Use the amber accent in the Obsidian port on the active file, current tab, active icons, focus borders, caret and empty-tab actions, and update its screenshot.

## [0.3.0] - 2026-11-02

### Added

- Add a presenterm port with `terminal-noir.yaml` and `terminal-noir-paper.yaml` slide themes and matching code highlighting themes that set code blocks on the raised surface, with a logo and screenshot on the website.
- Add a Zen Browser port with `userChrome.css` and `userContent.css`, dark and light variants following Zen's appearance setting, and overrides for the workspace gradient.
- Add a Brazilian Portuguese README, `README.pt-br.md`.

### Changed

- Rewrite the README to open with why the theme exists, split install from usage, and document the repository scope and what each port and script touches.
- Pin the website's dev server to port 4322.

## [0.2.0-beta] - 2026-10-21

### Added

- Add 9 generated ports, for 21 in total, each with dark and light variants, install guides in English and Brazilian Portuguese and a screenshot.
- Add an iTerm2 port, `Terminal Noir.itermcolors` and `Terminal Noir Paper.itermcolors`, as color presets.
- Add a zsh port, `terminal-noir.zsh` and `terminal-noir-paper.zsh`, with zsh-syntax-highlighting and zsh-autosuggestions styles.
- Add a fish port, `terminal-noir.theme`, with light and dark sections that fish picks to match the terminal background.
- Add Alacritty and kitty color files with cursor, selection, search, hint and tab colors; the kitty files also work as its `dark-theme.auto.conf` and `light-theme.auto.conf`.
- Add a Hyper plugin that paints the terminal, tabs and cursor, with `terminalNoir.variant` to pick Noir or Paper.
- Add Neovim and Vim colorschemes that follow `background`; the Neovim one covers Tree-sitter, LSP, diagnostics, GitSigns and Telescope groups.
- Add micro colorschemes built from the shared syntax roles.
- Add Telegram Desktop palettes and `.tdesktop-theme` files that bring the noir and paper wallpapers, with the key mapping adapted from catppuccin/telegram and three of its key typos fixed.
- Show each port's logo in the port list instead of its screenshot, from simple-icons or from the project itself (Noctalia, btop, Shiki, kitty).

### Changed

- Show the screenshot border only on hover and keyboard focus, and drop it in the lightbox.
- Retake the niri screenshot with VS Code, Ghostty and Obsidian in three columns, show six Noctalia panels in its port, and use the original iTerm2 window capture.

## [0.1.0-beta] - 2026-10-20

### Added

- Add the Terminal Noir palette: a dark variant (Noir) of cold near-black surfaces stepped by luminance with one amber accent and an emerald status color, a light variant (Paper) on warm paper tones, 16 ANSI colors per variant, and syntax roles that point at palette names instead of raw hex.
- Add 12 generated ports: Noctalia and Ghostty (dark and light), niri, VS Code and Cursor, GTK 4 and libadwaita, Google Chrome, bat and delta, btop, fzf, Powerlevel10k, Obsidian and Shiki (dark and light), each with an install guide in English and Brazilian Portuguese and a screenshot.
- Add a Shiki port, `terminal-noir.json` and `terminal-noir-paper.json`, for highlighting code on websites with both variants.
- Add a contrast gate to the test suite: text, accents, syntax roles and ANSI colors must reach 4.5:1 and `text.faint` and `surface.outline` 3:1 on every surface of both variants, computed with a WCAG 2.1 library in jq.
- Add `scripts/build` to regenerate every port from `palette/palette.json`, with tests that fail when a committed port drifts from a fresh build.
- Add the VS Code installer and the GTK icon builder that recolors Adwaita folder icons to amber.
- Add the bilingual terminalnoir.web.app website, built from the palette, the port registry and each port's README, with port screenshots in a lightbox and a deploy to Firebase Hosting on every push to main.
- Add the noir and paper city wallpapers.

### Changed

- Darken 13 Paper colors and lighten the Noir bright black and outline, keeping each hue, so every readable role passes WCAG AA on every surface.
- Ship the Chrome theme with a numeric `version` and the full release label in `version_name`, since Chrome accepts only dot-separated integers.
