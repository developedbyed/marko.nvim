# marko.nvim

A modern Neovim plugin for enhanced mark management with a beautiful popup interface and dual navigation modes.

<p align="center">
  <img src="assets/marco-polo.png?v=2" alt="Marco Polo" width="300" />
</p>

## Demo

https://github.com/user-attachments/assets/ed8e6942-fbd0-44d0-8f35-fcb1c9cdb6fb

## Features

- **Beautiful popup interface** with clean, modern UI for browsing marks
- **Dual navigation modes**: Traditional popup navigation or direct mark jumping
- **Visual mode indicators** with color-coded borders (blue for popup mode, red for direct mode)
- **Mark type support** for both buffer marks (a-z) and global marks (A-Z)
- **Line preview** showing the actual content at each mark location
- **Easy mark deletion** with single key press in popup mode
- **Virtual text indicators** showing marks directly in your code
- **Highly configurable** appearance and keybindings
- **Responsive design** that adapts to your terminal size

## Installation

### Using Neovim's built-in [vim.pack](https://neovim.io/doc/user/pack.html) (Neovim 0.12+)

```lua
vim.pack.add({
  'https://github.com/developedbyed/marko.nvim',
})

require('marko').setup()
```

Update later with `:lua vim.pack.update()`.

### Using [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  'developedbyed/marko.nvim',
  config = function()
    require('marko').setup()
  end,
}
```

### Using [packer.nvim](https://github.com/wbthomason/packer.nvim)

```lua
use {
  'developedbyed/marko.nvim',
  config = function()
    require('marko').setup()
  end
}
```

### Using [vim-plug](https://github.com/junegunn/vim-plug)

```vim
Plug 'developedbyed/marko.nvim'
```

## Usage

### Basic Usage

1. **Set marks** in your files:
   ```vim
   ma    " Set buffer mark 'a'
   mA    " Set global mark 'A'
   ```

2. **Open the marks popup**:
   ```vim
   :Marko
   ```
   Or press the default keymap: `'`

3. **Navigate in the popup**:
   - `j/k` - Navigate marks
   - `Enter` - Jump to mark
   - `d` - Delete mark
   - `;` - Switch to direct mode
   - `q` or `Esc` - Close popup

### Direct Navigation Mode

Direct mode allows instant mark jumping without cursor navigation. The popup displays with a red border to indicate direct mode is active.

1. **Enable direct mode**:
   - Press `;` in the popup, or
   - Use command: `:MarkoDirectMode`, or 
   - Use the `direct_mode.mode_toggle_key` keymap, if you set one

2. **Navigate directly** (popup must remain open):
   - Press any mark letter (`a`, `b`, `c`, etc.) to jump instantly to that mark
   - `;` - Switch back to popup mode (blue border)
   - `'` - Close popup and return to normal file navigation
   - Note: Mark deletion is only available in popup mode

### Mark Types

- **Buffer marks (a-z)**: Local to the current buffer, lost when buffer is closed
- **Global marks (A-Z)**: Persist across files and vim sessions

### Virtual Text

When enabled, marks are displayed as virtual text in your code:
- Set a mark with `ma`, `mB`, etc. and see the indicator appear immediately
- Virtual text shows both buffer marks (blue) and global marks (red)
- Toggle virtual text on/off with `:MarkoToggleVirtual`

## Configuration

`setup()` is optional. Call it with no arguments to use these defaults, or pass only the options you want to change:

```lua
require('marko').setup({
  width = 0.8,                -- Popup width: fraction of editor (<= 1) or columns
  height = 0.8,               -- Popup height: fraction of editor (<= 1) or rows
  border = "rounded",
  title = " Marko ",
  default_keymap = "'",       -- Open popup key; set to false to disable
  navigation_mode = "popup",  -- "popup" or "direct"
  keymaps = {
    delete = "d",
    goto = "<CR>",            -- Can be a table, e.g. { "<CR>", "o" }
    close = "<Esc>",          -- Can be a table, e.g. { "<Esc>", "q" }
  },
  direct_mode = {
    mode_toggle_key = false,  -- Optional key to toggle modes, e.g. "<leader>mm"
  },
  exclude_marks = { "'", "`", "^", ".", "[", "]", "<", ">" },
  show_all_buffers = true,    -- false = only the current buffer's marks
  transparency = 0,           -- 0-100, popup background transparency
  shadow = false,
  separator = "│",
  virtual_text = {
    enabled = true,
    icon = "●",
    position = "eol",         -- "eol" or "overlay"
  },
  columns = { filename = 25 },  -- Filename column width
  -- highlights = { ... }     -- Override any highlight group; see lua/marko/config.lua
})
```

## Customization

### Custom Keymaps

```lua
-- Disable default keymap and set your own
require('marko').setup({
  default_keymap = false,  -- Disable the default key
})

-- Set custom keymap
vim.keymap.set('n', '"', function()
  require('marko').show_marks()
end, { desc = 'Show marks popup' })

-- Or use leader key
vim.keymap.set('n', '<leader>mm', function()
  require('marko').show_marks()
end, { desc = 'Show marks popup' })
```

### Styling

Highlights link to standard groups (`FloatBorder`, `Title`, `Function`, `Comment`, ...), so the popup follows your colorscheme with no setup. To change one group, give it colors in `highlights`:

```lua
require('marko').setup({
  highlights = {
    title = { fg = "#E5C07B", bold = true },
    buffer_mark = { link = "Identifier" },  -- or link to another group
  },
})
```

Group names are `Marko` plus the key in `highlights`, e.g. `MarkoTitle`, `MarkoBufferMark`, `MarkoPopupModeBorder`. You can also override them after your colorscheme loads:

```lua
vim.api.nvim_set_hl(0, "MarkoBorder", { link = "FloatBorder" })
```

## Commands

| Command | Description |
|---------|-------------|
| `:Marko` | Open the marks popup |
| `:MarkoToggleVirtual` | Toggle virtual text marks on/off |
| `:MarkoToggleMode` | Toggle between popup and direct navigation modes |
| `:MarkoDirectMode` | Enable direct navigation mode |
| `:MarkoPopupMode` | Enable popup navigation mode |

## Mark Quick Reference

| Mark | Type | Scope | Persistence |
|------|------|-------|-------------|
| `a-z` | Buffer | Current buffer only | Lost when buffer closes |
| `A-Z` | Global | Across all files | Saved in shada file |

## Contributing

Contributions are welcome! Please feel free to:

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## Related Projects

- [vim-signature](https://github.com/kshenoy/vim-signature) - Mark visualization
- [marks.nvim](https://github.com/chentoast/marks.nvim) - Alternative marks plugin

## License

MIT License - see [LICENSE](LICENSE) file for details.

## Acknowledgments

- Built for the Neovim community
- Inspired by vim's built-in marks system  
- Uses Neovim's modern Lua API
