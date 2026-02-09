local commands = {
  {
    "LineNumbers",
    "Toggle line numbers",
    function()
      om.ToggleLineNumbers()
    end,
  },
  {
    "ChangeFiletype",
    "Change filetype of current buffer",
    function()
      om.ChangeFiletype()
    end,
  },
  {
    "CopyMessage",
    "Copy message output",
    function()
      vim.cmd([[let @+ = execute('messages')]])
    end,
  },
  {
    "New",
    "New buffer",
    ":enew",
  },
  {
    "Theme",
    "Toggle theme",
    function()
      om.ToggleTheme()
    end,
  },
}

for _, cmd in ipairs(commands) do
  om.create_user_command(cmd[1], cmd[2], cmd[3], cmd.opts)
end
