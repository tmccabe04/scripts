vim.opt.showmode = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.expandtab = true -- Convert tabs to spaces
vim.o.smartindent = true
vim.opt.list = true
vim.opt.listchars = { tab = '  ', trail = '.', nbsp = '^' }
vim.opt.cursorline = true
vim.opt.clipboard = "unnamedplus"
vim.opt.guicursor = ""
vim.opt.termguicolors = true

--set colorscheme
vim.cmd('colorscheme quiet');
vim.cmd('highlight StatusLine guibg=#4cbb17')
vim.cmd('highlight StatusLineNC guibg=#4cbb17')
vim.cmd('pwd');

-- \r toggles between abs and rel line numbers
vim.keymap.set('n', '<leader>r', function()
  vim.wo.relativenumber = not vim.wo.relativenumber
end, { desc = "Toggle relative line numbers", silent = true })

vim.api.nvim_create_autocmd("OptionSet", {
  pattern = "background",
  callback = function()
    if vim.o.background == 'light' then
      vim.cmd('hi Normal guibg=white')
    else
      vim.cmd('hi Normal guibg=NONE')
    end
  end,
})

-- absolute line number function
vim.api.nvim_create_autocmd("BufEnter", {
  pattern = "*",
  callback = function()
    vim.wo.number = true
  end
})


-- Remap :e to :e . when no argument is given
vim.api.nvim_create_user_command('E', function(opts)
  if opts.args == '' then
    vim.cmd('edit .')
  else
    vim.cmd('edit ' .. opts.args)
  end
end, { nargs = '?' })

-- Optionally override :e as an abbreviation for :E
--vim.cmd('cnoreabbrev <expr> e ((getcmdtype() == ":" && getcmdline() == "e") ? "E" : "e")')

-- Remap :Q to :q because I don't know how to type
vim.cmd('cnoreabbrev <expr> Q ((getcmdtype() == ":" && getcmdline() == "Q") ? "q" : "Q")')

-- same for :W
vim.cmd('cnoreabbrev <expr> W ((getcmdtype() == ":" && getcmdline() == "W") ? "w" : "W")')
