-- Change filetype of current buffer
function om.ChangeFiletype()
  vim.ui.input({ prompt = "Change filetype to: " }, function(new_ft)
    if new_ft ~= nil then
      vim.bo.filetype = new_ft
    end
  end)
end

-- Move to specific buffer number
function om.MoveToBuffer()
  vim.ui.input({ prompt = "Move to buffer number: " }, function(bufnr)
    if bufnr ~= nil then
      pcall(vim.cmd, "b " .. bufnr)
    end
  end)
end

-- Toggle line numbers
function om.ToggleLineNumbers()
  vim.wo.relativenumber = not vim.wo.relativenumber
end
