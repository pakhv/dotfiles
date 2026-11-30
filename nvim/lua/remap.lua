local opts = { silent = true }

vim.keymap.set({ 'n', 'v' }, '<Space>', '<Nop>', opts)
vim.keymap.set('i', 'jk', '<ESC>')

-- Remap for dealing with word wrap
vim.keymap.set('n', 'k', "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
vim.keymap.set('n', 'j', "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })

-- Resize with arrows
vim.keymap.set("n", "<C-Up>", ":resize -2<CR>", opts)
vim.keymap.set("n", "<C-Down>", ":resize +2<CR>", opts)
vim.keymap.set("n", "<C-Left>", ":vertical resize -2<CR>", opts)
vim.keymap.set("n", "<C-Right>", ":vertical resize +2<CR>", opts)

-- Stay in indent mode
vim.keymap.set("v", "<", "<gv", opts)
vim.keymap.set("v", ">", ">gv", opts)

-- Better replace
vim.keymap.set("v", "p", '"_dP', opts)

vim.keymap.set("n", "<C-t>", ':ToggleTerm<cr>', opts)
vim.keymap.set("t", "<C-t>", '<C-\\><C-n>:ToggleTerm<cr>', opts)
vim.keymap.set("t", "<ESC>", '<C-\\><C-n>', opts)

vim.keymap.set('n', '<leader>gf', ':find ', opts)
vim.keymap.set("n", '<leader>sg', function() vim.api.nvim_feedkeys(":Rg ", "n", false) end, opts)
vim.keymap.set("n", '<leader><leader>', function() vim.api.nvim_feedkeys(":buffer ", "n", false) end, opts)

vim.keymap.set("n", "<C-c>",
  '<Cmd>nohlsearch|diffupdate|call nvim_buf_clear_namespace(0, nvim_create_namespace("nvim.multicursor"), 0, -1)|normal! <C-L><CR>',
  opts)
