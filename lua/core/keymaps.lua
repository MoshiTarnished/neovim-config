-- Map ',' to <Leader>
vim.g.mapleader = " "

-- Map <C-j> to <Down> in Insert mode
vim.keymap.set('i', '<C-j>', '<Down>', {silent = true, noremap = true})

-- Map <C-k> to <Up> in Insert mode
vim.keymap.set('i', '<C-k>', '<Up>', {silent = true, noremap = true})

-- Map <C-h> to <Left> in Insert mode
vim.keymap.set('i', '<C-h>', '<Left>', {silent = true, noremap = true})

-- Map <C-l> to <Right> in Insert mode
vim.keymap.set('i', '<C-l>', '<Right>', {silent = true, noremap = true})

-- Map <C-f> to <Right> in Insert mode (same as <C-l>)
vim.keymap.set('i', '<C-f>', '<Right>', {silent = true, noremap = true})

-- Map <C-d> to <Del> in Insert mode
vim.keymap.set('i', '<C-d>', '<Del>', {silent = true, noremap = true})

-- Map :tabnext<CR> to <TAB> in Normal mode
vim.keymap.set('n', '<TAB>', ':tabnext<CR>', {silent = true, noremap = true})

-- Map :tabprevious<CR> to <TAB> in Normal mode
vim.keymap.set('n', '<S-TAB>', ':tabprevious<CR>', {silent = true, noremap = true})

-- Compile and run based on filetype
vim.keymap.set('n', '<leader>r', function()
  vim.cmd('write')
  local ft = vim.bo.filetype
  local file = vim.fn.expand('%')
  local name = vim.fn.expand('%:r')
  local cmd
  if ft == 'cpp' then
    cmd = 'g++ -mconsole -o ' .. name .. '.exe ' .. file .. ' && .\\' .. name .. '.exe'
  elseif ft == 'c' then
    cmd = 'gcc -mconsole -o ' .. name .. '.exe ' .. file .. ' && .\\' .. name .. '.exe'
  elseif ft == 'python' then
    cmd = 'python ' .. file
  elseif ft == 'lua' then
    cmd = 'lua ' .. file
  else
    print('No run command for filetype: ' .. ft)
    return
  end
  vim.cmd('split | terminal ' .. cmd)
end, { desc = "Compile & Run" })

