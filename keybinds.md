# Keybinds

Leader is `Space` and local leader is `,`. So `Space ff` means press Space, then `f`, then `f`, and `,xb` means comma, then `x`, then `b`.

Keys marked "buffer" only exist in some buffers (a file with a language server attached, a Java file, the file tree and so on). Anything not listed here works like stock Vim.

- [Changed from stock Vim](#changed-from-stock-vim)
- [Moving around](#moving-around)
- [Text objects](#text-objects)
- [Editing](#editing)
- [Finding things](#finding-things)
- [Files and projects](#files-and-projects)
- [Buffers, windows and tabs](#buffers-windows-and-tabs)
- [Code (LSP)](#code-lsp)
- [Diagnostics](#diagnostics)
- [Completion](#completion)
- [Git](#git)
- [Terminal and running code](#terminal-and-running-code)
- [Debugging](#debugging)
- [Java](#java)
- [Swift and Xcode](#swift-and-xcode)
- [LaTeX](#latex)
- [Interface and themes](#interface-and-themes)
- [Commands](#commands)

## Changed from stock Vim

Read this first: these keys don't do what Vim normally does.

| Key | Mode | Does |
| :--- | :--- | :--- |
| `q` | normal | Back one word (what `b` normally does) |
| `b` | normal | Record a macro (what `q` normally does) |
| `U` | normal | Redo (`Ctrl-r` still works too) |
| `gg` | normal | First line, start of the line |
| `G` | normal | Last line, end of the line |
| `d` `D` `x` | normal, visual | Delete without touching any register |
| `s` `S` | normal | Substitute (see [Editing](#editing)); `S` clears the line without yanking it |
| `c` + motion | normal | Cut: copy to the system clipboard and delete, staying in normal mode |
| `cc` | normal | Cut the line |
| `C` | normal | Cut to the end of the line |
| `c` | visual | Cut the selection |
| `Tab` / `Shift-Tab` | visual | Indent / unindent and keep the selection |

So `d` is for throwing text away and `c` is for moving it somewhere else.

## Moving around

| Key | Mode | Does |
| :--- | :--- | :--- |
| `f` | normal, visual | Leap: type two characters, then the label of the match you want |
| `F` | normal | Leap to another window |
| `,f` / `,F` | after an operator | Leap forward / backward (e.g. `d,f`) |
| `Ctrl-j` / `Ctrl-k` | normal, visual | Smooth scroll half a page down / up |
| `Ctrl-d` `Ctrl-u` `Ctrl-f` `Ctrl-b` `Ctrl-e` `Ctrl-y` `zt` `zz` `zb` | normal, visual | Same as stock, but smooth |
| `Alt-h/j/k/l` | normal, visual | Move the line or selection left / down / up / right |

Jumping by code structure: `Space j` goes to the next one, `Space k` to the previous one.

| Key | Jumps to |
| :--- | :--- |
| `Space jf` / `Space kf` | Start of a function |
| `Space jF` / `Space kF` | End of a function |
| `Space jc` / `Space kc` | Start of a conditional |
| `Space jC` / `Space kC` | End of a conditional |
| `Space jl` / `Space kl` | Start of a loop |
| `Space jL` / `Space kL` | End of a loop |
| `Space jr` / `Space kr` | Start of a return |
| `Space jR` / `Space kR` | End of a return |
| `Space ja` / `Space ka` | A parameter |
| `Space jd` / `Space kd` | A diagnostic (buffer) |
| `,jh` / `,kh` | A git hunk (buffer) |

## Text objects

Use them after an operator (`d`, `c`, `y`, `s`...) or in visual mode. `a` takes the whole thing, `i` only the inside.

| Key | Selects |
| :--- | :--- |
| `af` / `if` | Function |
| `ak` / `ik` | Function call |
| `aa` / `ia` | Parameter |
| `ac` / `ic` | Conditional |
| `al` / `il` | Loop |
| `ab` / `ib` | Block |
| `ar` / `ir` | Return |
| `a=` / `i=` | Assignment |
| `a@` / `i@` | Attribute or annotation |
| `as` | Statement |
| `in` | Number |

## Editing

Substitute replaces text with what you last yanked, without overwriting the register. Exchange swaps two pieces of text: mark the first, then the second.

| Key | Mode | Does |
| :--- | :--- | :--- |
| `s` + motion | normal | Substitute (e.g. `siw` replaces a word) |
| `ss` | normal | Substitute the line |
| `sS` | normal | Substitute to the end of the line |
| `s` | visual | Substitute the selection |
| `sx` + motion | normal | Exchange (do it twice to swap) |
| `sxx` | normal | Exchange the line |
| `X` | visual | Exchange the selection |
| `sxc` | normal | Cancel an exchange |
| `Space r` | normal | Replace the word under the cursor everywhere, asking each time |

Surrounding, with nvim-surround's defaults plus two shortcuts:

| Key | Mode | Does |
| :--- | :--- | :--- |
| `ys` + motion + char | normal | Surround (e.g. `ysiw)`) |
| `yss` + char | normal | Surround the line |
| `ds` + char | normal | Delete the surrounding (e.g. `ds"`, `dst` for a tag) |
| `cs` + old + new | normal | Change the surrounding (e.g. `cs'"`) |
| `S` + char | visual | Surround the selection |
| `Space s` + char | normal | Surround the word under the cursor |
| `Space S` + char | normal | Surround to the end of the line |

Comments and documentation:

| Key | Mode | Does |
| :--- | :--- | :--- |
| `gcc` | normal | Toggle comment on the line |
| `gc` + motion | normal | Toggle comment |
| `gc` | visual | Toggle comment on the selection |
| `Space df` | normal | Generate a doc comment for the function |
| `Space dc` | normal | Generate a doc comment for the class |
| `Space dF` | normal | Generate a doc comment for the file |

Undo, redo, paste and search (`u`, `p`, `P`, `n`, `N`, `*`, `#`) work as normal but flash the text they touch.

## Finding things

Everything here opens in Telescope.

| Key | Finds |
| :--- | :--- |
| `Space ff` | Files |
| `Space fg` | Text in every file (live grep) |
| `Space fw` | The word under the cursor |
| `Space fc` | Text in the current file |
| `Space fr` | Recent files |
| `Space fb` | Open buffers |
| `Space fs` | Symbols in the current file |
| `Space fd` | Diagnostics |
| `Space fh` | Help pages |
| `Space fk` | Keymaps |

## Files and projects

| Key | Does |
| :--- | :--- |
| `Space n` | Toggle the file tree, opened at the current file |
| `,pa` | Add the current file's project root to the project list |
| `Space db` | Open the dashboard |

On the dashboard: `f` find file, `r` recent files, `n` new file, `b` bookmarks, `º` projects, `l` plugins (Lazy), `h` help, `t` terminal, `c` config, `q` quit.

Inside the file tree:

| Key | Does |
| :--- | :--- |
| `Enter` | Open |
| `Space` | Expand or collapse |
| `s` / `S` / `t` | Open in a vertical split / horizontal split / new tab |
| `w` | Open in a window you pick |
| `P` | Toggle preview, `l` to focus it |
| `a` / `A` | New file / new folder |
| `d` / `r` | Delete / rename |
| `y` / `x` / `p` | Copy / cut / paste |
| `c` / `m` | Copy to / move to (asks for the path) |
| `C` / `z` / `Z` | Close the node / close all / expand all |
| `b` or `Backspace` | Up a folder |
| `e` | Make this folder the root |
| `H` | Show hidden files |
| `/` / `D` | Fuzzy find files / folders |
| `[g` / `]g` | Previous / next changed file |
| `o` then `c d g m n s t` | Sort by created, diagnostics, git status, modified, name, size, type |
| `ga` / `gu` / `A` | Stage the file / unstage it / stage everything |
| `gr` / `gc` / `gp` / `gg` | Revert / commit / push / commit and push |
| `i` | File details |
| `<` / `>` | Switch between files, buffers and git status |
| `R` | Refresh |
| `q` | Close |
| `?` | Help |

## Buffers, windows and tabs

| Key | Does |
| :--- | :--- |
| `Space b` | Previous buffer |
| `Space wh/j/k/l` | Move to the window left / down / up / right |
| `Space ws` / `Space wv` | Split horizontally / vertically |
| `Space w=` | Make all windows the same size |
| `Space wr` | Resize mode: `h/j/k/l` resize, `Space wr` again to leave |
| `Space tn` | New tab |
| `Space tc` | Close tab |
| `Space 1` to `Space 9` | Go to that tab |

## Code (LSP)

All buffer keys, available once a language server is attached.

| Key | Mode | Does |
| :--- | :--- | :--- |
| `gd` | normal | Go to definition |
| `gD` | normal | Go to declaration |
| `gt` | normal | Go to type definition |
| `gi` | normal | Go to implementation |
| `gr` | normal | List references |
| `K` | normal | Documentation |
| `Ctrl-h` | normal, insert | Signature help |
| `Space ca` | normal | Code actions |
| `,r` | normal | Rename the symbol |
| `Space ds` | normal | Symbols in the file |
| `Space ih` | normal | Toggle inlay hints (if the server has them) |
| `Space gf` | normal | Format the file |

Files are also formatted on save.

## Diagnostics

| Key | Does |
| :--- | :--- |
| `Space dg` | Show the diagnostic under the cursor (buffer) |
| `Space jd` / `Space kd` | Next / previous diagnostic (buffer) |
| `Space dq` | Put all diagnostics in the location list (buffer) |
| `Space dt` | Turn the inline diagnostic messages on or off |
| `,dg` | Turn diagnostics on or off |
| `Space fd` | Search diagnostics in Telescope |

## Completion

Insert mode, while the completion menu is open.

| Key | Does |
| :--- | :--- |
| `Ctrl-Space` | Open the menu |
| `Tab` / `Shift-Tab` | Next / previous item, or jump through a snippet |
| `Enter` | Accept |
| `Ctrl-e` | Close the menu |
| `Ctrl-f` / `Ctrl-b` | Scroll the documentation down / up |
| `Ctrl-n` / `Ctrl-p` | Next / previous item |

## Git

| Key | Does |
| :--- | :--- |
| `Space gt` | Toggle git signs and blame together (buffer) |
| `,gs` | Toggle git signs only (buffer) |
| `,gb` | Toggle line blame only (buffer) |
| `,gp` | Preview the hunk (buffer) |
| `,jh` / `,kh` | Next / previous hunk (buffer) |
| `,hs` | Stage the hunk (buffer) |
| `,hr` | Reset the hunk (buffer) |
| `,gd` | Diff this file (buffer) |

In a file with merge conflicts:

| Key | Keeps |
| :--- | :--- |
| `co` | Ours |
| `ct` | Theirs |
| `cb` | Both |
| `cn` | Neither |
| `n` / `N` | Next / previous conflict |

In `:CodeDiff`:

| Key | Does |
| :--- | :--- |
| `do` / `dp` | Take the change from the other side / put it on the other side |
| `gf` | Open the file in the previous tab |
| `Space b` | Toggle the file list |
| `Enter` / `K` | Open the diff / preview it (file list) |
| `S` / `U` / `X` | Stage all / unstage all / discard the file's changes (file list) |
| `i` | Switch between list and tree view (file list) |
| `R` | Refresh (file list) |
| `Space ct` / `Space co` / `Space cb` / `Space cx` | Accept incoming / current / both / neither (conflicts) |
| `q` | Close |

## Terminal and running code

| Key | Mode | Does |
| :--- | :--- | :--- |
| `F5` | normal, terminal | Toggle the floating terminal |
| `F6` | normal | Run the current file in a floating terminal |

Inside the `F6` terminal: `Esc` goes to normal mode, `q` (in normal mode) closes it, `Ctrl-c` copies to the clipboard and `Ctrl-v` pastes from it.

## Debugging

| Key | Does |
| :--- | :--- |
| `,dt` | Toggle a breakpoint |
| `,dc` | Start or continue |

## Java

Buffer keys in Java files, on top of the LSP ones.

| Key | Mode | Does |
| :--- | :--- | :--- |
| `Space oi` | normal | Organize imports |
| `Space ev` | normal, visual | Extract a variable |
| `Space em` | visual | Extract a method |

## Swift and Xcode

| Key | Does |
| :--- | :--- |
| `,X` | Pick any xcodebuild action |
| `,xb` | Build |
| `,xr` | Build and run |
| `,xR` | Run without building |
| `,xk` | Clean |
| `,xt` | Run all tests |
| `,xT` | Run this test class |
| `,x.` | Run the selected tests |
| `,xd` | Pick a device or simulator |
| `,xs` | Pick a scheme |
| `,xp` | Pick a test plan |
| `,xu` | Boot the simulator |
| `,xi` / `,xU` | Install / uninstall the app |
| `,xl` / `,xL` | Toggle / open the build logs |
| `,xc` / `,xC` | Toggle code coverage / show the report |
| `,xq` | Quickfix list |
| `,xa` | Code actions |
| `,xS` | Set up xcode-build-server for the LSP |

## LaTeX

| Key | Does |
| :--- | :--- |
| `Space lc` | Compile (buffer) |
| `Space lv` | View the PDF (buffer) |
| `Space le` | Show errors (buffer) |
| `Space lo` | Open the PDF in Skim, if the viewer doesn't |

VimTeX's own keys start with `\l`, and `dse` / `cse` delete or change the surrounding environment.

## Interface and themes

| Key | Does |
| :--- | :--- |
| `Space h` | Fold or unfold the current function |
| `Space H` | Fold or unfold every function |
| `Space ll` | Toggle the status line |
| `Space ct` | Toggle colour previews |
| `,s` | Turn on spell check (asks for the language, e.g. `en` or `pt`) |
| `,i` | Show the highlight groups under the cursor |
| `Space tr` | Reload my theme |

In Tailwind files, `Ctrl-a` / `Ctrl-x` step through Tailwind values.

## Commands

| Command | Does |
| :--- | :--- |
| `:W` `:Q` `:Wq` `:Wqa` `:WQa` `:WQA` | Same as the lowercase ones |
| `:JdtlsRestart` | Restart the Java language server |
| `:OpenPDF` | Open the current `.tex` file's PDF in Skim |
| `:CodeDiff` | Open the diff view |
