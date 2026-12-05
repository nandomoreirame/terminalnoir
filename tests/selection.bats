#!/usr/bin/env bats

# Selected text is amber: accent.primary behind accent.onPrimary text, in every
# port that draws a text selection. Apps that only take a background color for
# the selection get a translucent amber wash, so the text keeps its own color.
# Menus and list rows keep surface.selection.

load test_helper

PORTS="$PROJECT_ROOT/ports"

variant_file() {
    printf '%s/%s%s%s' "$PORTS" "$1" "$([ "$2" = light ] && echo "$4" || true)" "$3"
}

@test "terminals: ghostty, kitty and alacritty select in amber with onPrimary text" {
    local v bg fg
    for v in dark light; do
        bg="$(pal $v accent.primary)"
        fg="$(pal $v accent.onPrimary)"
        grep -Fqx "selection-background = ${bg,,}" "$PORTS/ghostty/terminal-noir-$v"
        grep -Fqx "selection-foreground = ${fg,,}" "$PORTS/ghostty/terminal-noir-$v"
        grep -Fqx "selection_background $bg" "$(variant_file kitty/terminal-noir $v .conf -paper)"
        grep -Fqx "selection_foreground $fg" "$(variant_file kitty/terminal-noir $v .conf -paper)"
        run /usr/bin/python3 -I -c 'import sys, tomllib; s = tomllib.load(open(sys.argv[1], "rb"))["colors"]["selection"]; print(s["background"], s["text"])' \
            "$(variant_file alacritty/terminal-noir $v .toml -paper)"
        assert_success
        [ "$output" = "$bg $fg" ]
    done
}

@test "iterm2: selection and selected text colors are amber and onPrimary" {
    local v f
    for v in dark light; do
        f="$PORTS/iterm2/Terminal Noir$([ "$v" = light ] && echo ' Paper' || true).itermcolors"
        [ "$(itermcolor "$f" 'Selection Color')" = "$(srgb "$(pal $v accent.primary)")" ]
        [ "$(itermcolor "$f" 'Selected Text Color')" = "$(srgb "$(pal $v accent.onPrimary)")" ]
    done
}

@test "noctalia: the terminal template selection is amber with onPrimary text" {
    local v f="$PORTS/noctalia/Terminal Noir.json"
    for v in dark light; do
        [ "$(jq -r ".$v.terminal.selectionBg" "$f")" = "$(pal $v accent.primary)" ]
        [ "$(jq -r ".$v.terminal.selectionFg" "$f")" = "$(pal $v accent.onPrimary)" ]
    done
}

@test "hyper: the selection is a translucent amber wash in both variants" {
    command -v node >/dev/null 2>&1 || skip "node is not installed"
    run node -e '
        const p = require(process.argv[1]);
        console.log(p.decorateConfig({}).selectionColor, p.decorateConfig({ terminalNoir: { variant: "paper" } }).selectionColor);' \
        "$PORTS/hyper/index.js"
    assert_success
    [ "$output" = "$(pal dark accent.primary)66 $(pal light accent.primary)66" ]
}

@test "nvim and vim: Visual is amber with onPrimary text" {
    local v out lua_out
    for v in dark light; do
        out="$(env -i HOME="$BATS_TMPDIR" PATH=/usr/bin:/bin vim -Nu NONE -i NONE -es \
            -c "set background=$v termguicolors rtp^=$PORTS/nvim/vim" -c 'colorscheme terminal-noir' \
            -c 'call writefile([synIDattr(hlID("Visual"), "bg#"), synIDattr(hlID("Visual"), "fg#")], "/dev/stdout")' \
            -c 'qa!' 2>&1 | tr 'a-f' 'A-F' | tr '\n' ' ')"
        [ "$out" = "$(pal $v accent.primary) $(pal $v accent.onPrimary) " ] || { echo "vim $v: $out"; return 1; }
        if command -v nvim >/dev/null 2>&1; then
            lua_out="$(nvim --clean --headless -c "set background=$v rtp^=$PORTS/nvim" -c 'colorscheme terminal-noir' \
                -c 'lua local h = vim.api.nvim_get_hl(0, {name = "Visual"}); io.stdout:write(string.format("#%06X #%06X", h.bg, h.fg))' -c 'qa!' 2>&1)"
            [ "$lua_out" = "$(pal $v accent.primary) $(pal $v accent.onPrimary)" ] || { echo "nvim $v: $lua_out"; return 1; }
        fi
    done
}

@test "nvim: popup menu selection keeps the neutral selection surface" {
    command -v nvim >/dev/null 2>&1 || skip "nvim is not installed"
    local out
    out="$(nvim --clean --headless -c "set background=dark rtp^=$PORTS/nvim" -c 'colorscheme terminal-noir' \
        -c 'lua io.stdout:write(string.format("#%06X", vim.api.nvim_get_hl(0, {name = "PmenuSel"}).bg))' -c 'qa!' 2>&1)"
    [ "$out" = "$(pal dark surface.selection)" ]
}

@test "micro: selection is onPrimary text on amber" {
    local v
    for v in dark light; do
        grep -Fqx "color-link selection \"$(pal $v accent.onPrimary),$(pal $v accent.primary)\"" \
            "$(variant_file micro/terminal-noir $v .micro -paper)"
    done
}

@test "fish: vi-mode selection is onPrimary text on amber" {
    local v f="$PORTS/fish/terminal-noir.theme"
    for v in dark light; do
        [ "$(fishcolor "$f" "$v" fish_color_selection)" = "$(pal $v accent.onPrimary | hex6) --background=$(pal $v accent.primary | hex6)" ]
    done
}

@test "zen: ::selection is onPrimary text on amber in both variants" {
    local v block
    for v in dark light; do
        block="$(zen_media "$PORTS/zen/userChrome.css" "$v" | sed -n '/::selection {/,/}/p')"
        [[ "$block" == *"background-color: $(pal $v accent.primary) !important;"* ]] || { echo "$v: $block"; return 1; }
        [[ "$block" == *"color: $(pal $v accent.onPrimary) !important;"* ]] || { echo "$v: $block"; return 1; }
    done
}

@test "vscode: terminal selection is amber with onPrimary text, editor selection an amber wash" {
    local f="$PORTS/vscode/themes/terminal-noir-color-theme.json" amber
    amber="$(pal dark accent.primary)"
    [ "$(jq -r '.colors["terminal.selectionBackground"]' "$f")" = "$amber" ]
    [ "$(jq -r '.colors["terminal.selectionForeground"]' "$f")" = "$(pal dark accent.onPrimary)" ]
    [ "$(jq -r '.colors["editor.selectionBackground"]' "$f")" = "${amber}66" ]
    [ "$(jq -r '.colors["editor.inactiveSelectionBackground"]' "$f")" = "${amber}33" ]
    [ "$(jq -r '.colors["selection.background"]' "$f")" = "${amber}66" ]
}

@test "obsidian: text selection is a translucent amber wash" {
    grep -Fq -- "--text-selection: rgba(245, 166, 35, 0.4);" "$PORTS/obsidian/Terminal Noir/theme.css"
}

@test "site: ::selection uses the amber accent and onPrimary text" {
    local css="$PROJECT_ROOT/site/src/styles/global.css"
    sed -n '/::selection {/,/}/p' "$css" | grep -Fq 'background: var(--color-accent);'
    sed -n '/::selection {/,/}/p' "$css" | grep -Fq 'color: var(--color-on-accent);'
}

# Same extractor as tests/ports.bats: one @media block per variant.
zen_media() {
    awk -v variant="$2" '
        /^[[:space:]]*@media / {
            if (active) exit
            active = index($0, "prefers-color-scheme: " variant ")") > 0
        }
        active { print }
    ' "$1"
}
