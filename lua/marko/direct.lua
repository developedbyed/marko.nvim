local M = {}

local keymaps_active = false

-- Setup direct navigation keymaps (no global mappings)
function M.setup_keymaps()
  if keymaps_active then
    return
  end
  
  -- Direct mode doesn't set up global keymaps anymore
  -- All mark jumping happens within the popup buffer
  keymaps_active = true
end

-- Remove direct navigation keymaps
function M.remove_keymaps()
  if not keymaps_active then
    return
  end
  
  -- No global keymaps to remove in the new approach
  keymaps_active = false
end

return M