
-- Leader keys
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Lazy.nvim
vim.opt.rtp:prepend(
    vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
)

-- Configurations
require("config.options")
require("config.keymaps")

-- Plugins
require("lazy").setup("plugins")


-- ==========================================
-- AUTO SAVE
-- Save 1 second after the last change
-- ==========================================

local autosave_timers = {}

vim.api.nvim_create_autocmd({ "TextChanged", "TextChangedI" }, {
    callback = function(args)
        local bufnr = args.buf

        if autosave_timers[bufnr] then
            autosave_timers[bufnr]:stop()
        end

        autosave_timers[bufnr] = vim.defer_fn(function()
            if vim.api.nvim_buf_is_valid(bufnr)
                and vim.bo[bufnr].modified
                and vim.bo[bufnr].buftype == ""
                and vim.bo[bufnr].modifiable
                and vim.api.nvim_buf_get_name(bufnr) ~= "" then

                pcall(vim.api.nvim_buf_call, bufnr, function()
                    vim.cmd("silent write")
                end)
            end

            autosave_timers[bufnr] = nil
        end, 1000)
    end,
})

vim.api.nvim_create_autocmd("BufWipeout", {
    callback = function(args)
        if autosave_timers[args.buf] then
            autosave_timers[args.buf]:stop()
            autosave_timers[args.buf] = nil
        end
    end,
})


-- ==========================================
-- AUTO RELOAD
-- Detect files changed outside Neovim
-- ==========================================

vim.opt.autoread = true

vim.api.nvim_create_autocmd({
    "FocusGained",
    "BufEnter",
    "TermClose",
}, {
    pattern = "*",
    command = "checktime",
})


-- ==========================================
-- BACKGROUND FILE CHECK
-- Check external changes every 1 second
-- ==========================================

local uv = vim.uv or vim.loop

local checktime_timer = uv.new_timer()

checktime_timer:start(1000, 1000, vim.schedule_wrap(function()
    if not vim.v.exiting then
        vim.cmd("checktime")
    end
end))

vim.api.nvim_create_autocmd("VimLeavePre", {
    callback = function()
        if not checktime_timer:is_closing() then
            checktime_timer:stop()
            checktime_timer:close()
        end
    end,
})

