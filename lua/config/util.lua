local api = vim.api

-- Set the global namespace
_G.om = {}

---Check if a certain feature/version exists in nvim
---@param feature string
---@return boolean
function om.has(feature)
  return vim.fn.has(feature) > 0
end

---Determine if you're on a large screen
---@return boolean
function om.on_big_screen()
  return vim.o.columns > 150 and vim.o.lines >= 40
end

---Set a keymap in Neovim
---@param lhs string
---@param rhs string|function
---@param mode string
---@param opts? table
function om.set_keymaps(lhs, rhs, mode, opts)
  opts = opts or {}
  vim.keymap.set(mode, lhs, rhs, opts)
end

---Create a user command
---@param name string
---@param desc string
---@param command string|function
---@param opts? table
function om.create_user_command(name, desc, command, opts)
  api.nvim_create_user_command(name, command, {
    desc = desc,
    nargs = opts and opts.nargs or 0,
  })
end

---Create an autocommand
---@param autocmd string|table
---@param opts table
function om.create_autocmd(autocmd, opts)
  opts = opts or {}

  -- Pattern takes precedence over buffer
  if opts.pattern and opts.buffer then
    opts.buffer = nil
  end

  api.nvim_create_autocmd(autocmd, {
    group = opts.group,
    buffer = opts.buffer,
    pattern = opts.pattern,
    callback = type(opts.callback) == "function" and opts.callback or function()
      vim.cmd(opts.callback)
    end,
  })
end
