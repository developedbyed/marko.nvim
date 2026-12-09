local M = {}

local default_config = {
  -- Values <= 1 are a fraction of the editor size (0.8 = 80%);
  -- larger values are absolute columns / rows.
  width = 0.8,
  height = 0.8,  -- Capped at the number of mark rows
  border = "rounded",
  title = " Marko ",
  -- Default keymap to open popup (set to false to disable)
  default_keymap = "'",
  -- Navigation mode: "popup" (current) or "direct" (jump directly to marks)
  navigation_mode = "popup",
  keymaps = {
    delete = "d",
    ["goto"] = "<CR>",  -- "goto" is a reserved word in Lua 5.2+
    close = "<Esc>",
  },
  -- Direct mode configuration
  direct_mode = {
    -- Optional key to toggle between popup and direct modes (off by default;
    -- use :MarkoToggleMode or press ';' in the popup)
    mode_toggle_key = false,
  },
  exclude_marks = { "'", "`", "^", ".", "[", "]", "<", ">" },
  -- Show buffer marks from all buffers or just current buffer
  show_all_buffers = true,

  -- Visual styling options
  transparency = 0,  -- 0-100, window background transparency
  shadow = false,    -- Drop shadow effect

  -- Separator character
  separator = "│",   -- Column separator

  -- Virtual text marks configuration
  virtual_text = {
    enabled = true,        -- Show virtual text marks in buffers
    icon = "●",           -- Icon to show next to mark
    position = "eol",     -- "eol" (end of line) or "overlay"
    format = function(mark, icon)
      return icon .. " " .. mark
    end
  },

  -- Filename column width (other columns are sized by the layout itself)
  columns = {
    filename = 25,
  },

  -- Highlight groups. Defaults link to standard groups, so they follow the
  -- active colorscheme. Give a group colors (fg/bg/bold/...) to override it.
  highlights = {
    -- Window
    normal = { link = "NormalFloat" },
    border = { link = "FloatBorder" },
    title = { link = "Title" },
    cursor_line = { link = "Visual" },

    -- Header and structure
    stats = { link = "Special" },
    separator = { link = "NonText" },
    column_header = { link = "Type" },
    status_bar = { link = "Comment" },

    -- Content
    buffer_mark = { link = "Function" },
    global_mark = { link = "Constant" },
    line_number = { link = "LineNr" },
    filename = { link = "Directory" },
    content = { link = "Normal" },

    -- Icons
    icon_buffer = { link = "Function" },
    icon_global = { link = "Constant" },
    icon_file = { link = "Directory" },

    -- Popup mode (blue) and direct mode (red)
    popup_mode_border = { link = "DiagnosticInfo" },
    popup_mode_title = { link = "DiagnosticInfo" },
    popup_mode_status = { link = "DiagnosticInfo" },
    direct_mode_title = { link = "DiagnosticError" },
    direct_mode_border = { link = "DiagnosticError" },
    direct_mode_status = { link = "DiagnosticError" },
  }
}

local config = default_config

-- Apply one group. A link is dropped if the user also gave it colors,
-- because nvim_set_hl ignores the other attributes when a link is set.
local function apply_hl(name, opts)
  opts = vim.deepcopy(opts or {})
  if opts.link then
    for key in pairs(opts) do
      if key ~= "link" then
        opts.link = nil
        break
      end
    end
  end
  vim.api.nvim_set_hl(0, name, opts)
end

-- Setup highlight groups
local function setup_highlights()
  local highlights = config.highlights

  -- Define all custom highlight groups
  local hl_groups = {
    -- Window highlights
    MarkoNormal = highlights.normal,
    MarkoBorder = highlights.border,
    MarkoTitle = highlights.title,
    MarkoCursorLine = highlights.cursor_line,

    -- Header and structure highlights
    MarkoStats = highlights.stats,
    MarkoSeparator = highlights.separator,
    MarkoColumnHeader = highlights.column_header,
    MarkoStatusBar = highlights.status_bar,

    -- Content highlights
    MarkoBufferMark = highlights.buffer_mark,
    MarkoGlobalMark = highlights.global_mark,
    MarkoLineNumber = highlights.line_number,
    MarkoFilename = highlights.filename,
    MarkoContent = highlights.content,

    -- Icon highlights
    MarkoIconBuffer = highlights.icon_buffer,
    MarkoIconGlobal = highlights.icon_global,
    MarkoIconFile = highlights.icon_file,

    -- Mode-specific highlights
    MarkoPopupModeBorder = highlights.popup_mode_border,
    MarkoPopupModeTitle = highlights.popup_mode_title,
    MarkoPopupModeStatus = highlights.popup_mode_status,

    MarkoDirectModeTitle = highlights.direct_mode_title,
    MarkoDirectModeBorder = highlights.direct_mode_border,
    MarkoDirectModeStatus = highlights.direct_mode_status,
  }

  -- Apply highlight groups
  for group, opts in pairs(hl_groups) do
    apply_hl(group, opts)
  end
end

-- Create namespace for extmarks
local ns_id = vim.api.nvim_create_namespace("marko_highlights")

function M.setup(opts)
  config = vim.tbl_deep_extend("force", default_config, opts or {})

  -- Setup highlights after config is merged
  setup_highlights()
end

function M.get()
  return config
end

function M.get_namespace()
  return ns_id
end

-- Function to refresh highlights (useful for theme changes)
function M.refresh_highlights()
  setup_highlights()
end

return M
