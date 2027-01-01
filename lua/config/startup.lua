
-- ==========================================
-- CUSTOM NEOVIM DEFAULT STARTUP SCREEN
-- ==========================================

vim.opt.shortmess:append("I")

local intro_win
local intro_buf
local original_buf
local saved_win_options
local key_ns

local function close_intro()
    if key_ns then
        vim.on_key(nil, key_ns)
        key_ns = nil
    end

    -- Restore the buffer that was visible before the startup screen.
    if intro_win and vim.api.nvim_win_is_valid(intro_win) then
        if original_buf and vim.api.nvim_buf_is_valid(original_buf) then
            vim.api.nvim_win_set_buf(intro_win, original_buf)
        end

        -- Restore the window's original local options.
        if saved_win_options then
            for name, value in pairs(saved_win_options) do
                vim.wo[intro_win][name] = value
            end
        end
    end

    if intro_buf and vim.api.nvim_buf_is_valid(intro_buf) then
        vim.api.nvim_buf_delete(intro_buf, { force = true })
    end

    intro_win = nil
    intro_buf = nil
    original_buf = nil
    saved_win_options = nil
end

vim.api.nvim_create_autocmd("VimEnter", {
    callback = function()

        if vim.fn.argc() ~= 0 then
            return
        end

        if vim.api.nvim_buf_line_count(0) ~= 1
            or vim.api.nvim_get_current_line() ~= "" then
            return
        end

        local v = vim.version()
        local version = string.format(
            "NVIM v%d.%d.%d",
            v.major, v.minor, v.patch
        )

        if v.prerelease and v.prerelease ~= "" then
            version = version .. "-" .. v.prerelease
        end

        -- ==================================
        -- STARTUP TEXT
        -- ==================================

        local lines = {
            "│ ╲ ││",
            "││╲╲││",
            "││ ╲ │",
            "",
            version,
            "────────────────────────────────────────────",
            "type  :help nvim<Enter>     if you are new! ",
            "type  :checkhealth<Enter>   to optimize Nvim",
            "type  :q<Enter>             to exit         ",
            "type  :help<Enter>          for help        ",
            "────────────────────────────────────────────",
            string.format(
                "type  :help news<Enter>     for v%d.%d notes ",
                v.major, v.minor
            ),
            "────────────────────────────────────────────",
        }

        -- ==================================
        -- FULL-WINDOW LAYOUT
        -- ==================================

        local width = 0

        for _, line in ipairs(lines) do
            width = math.max(
                width,
                vim.fn.strdisplaywidth(line)
            )
        end

        -- Measure the current editor window and center the text within it.
        local win_width = vim.api.nvim_win_get_width(0)
        local win_height = vim.api.nvim_win_get_height(0)

        local side_padding = math.max(
            0,
            math.floor((win_width - width) / 2)
        )

        local top_padding = math.max(
            0,
            math.floor((win_height - #lines) / 2)
        )

        -- ==================================
        -- PAD STARTUP TEXT
        -- ==================================

        local padded_lines = {}
        local padding = {}

        -- Top spacing
        for _ = 1, top_padding do
            table.insert(padded_lines, "")
        end

        for i, line in ipairs(lines) do
            padding[i] = math.floor(
                (width - vim.fn.strdisplaywidth(line)) / 2
            )

            table.insert(
                padded_lines,
                string.rep(" ", side_padding + padding[i]) .. line
            )
        end

        -- Bottom spacing
        for _ = 1, top_padding do
            table.insert(padded_lines, "")
        end

        -- ==================================
        -- CREATE STARTUP BUFFER
        -- ==================================

        intro_buf = vim.api.nvim_create_buf(false, true)

        vim.api.nvim_buf_set_lines(
            intro_buf, 0, -1, false, padded_lines
        )

        vim.bo[intro_buf].buftype = "nofile"
        vim.bo[intro_buf].bufhidden = "wipe"
        vim.bo[intro_buf].swapfile = false
        vim.bo[intro_buf].modifiable = false

        -- ==================================
        -- COLORS / HIGHLIGHTS
        -- ==================================

        vim.api.nvim_set_hl(0, "NvimIntroLogo", {
            link = "Special",
            default = true,
        })

        vim.api.nvim_set_hl(0, "NvimIntroVersion", {
            link = "String",
            default = true,
        })

        vim.api.nvim_set_hl(0, "NvimIntroSeparator", {
            link = "NonText",
            default = true,
        })

        vim.api.nvim_set_hl(0, "NvimIntroCommand", {
            link = "Identifier",
            default = true,
        })

        vim.api.nvim_set_hl(0, "NvimIntroKey", {
            link = "SpecialKey",
            default = true,
        })

        local ns = vim.api.nvim_create_namespace("nvim-intro")

        local function highlight(line, group)
            vim.api.nvim_buf_add_highlight(
                intro_buf,
                ns,
                group,
                line - 1 + top_padding,
                0,
                -1
            )
        end

        -- Logo
        highlight(1, "NvimIntroLogo")
        highlight(2, "NvimIntroLogo")
        highlight(3, "NvimIntroLogo")

        -- Version
        highlight(5, "NvimIntroVersion")

        -- Separators
        for _, i in ipairs({ 6, 11, 13 }) do
            highlight(i, "NvimIntroSeparator")
        end

        -- Commands and key labels
        for _, i in ipairs({ 7, 8, 9, 10, 12 }) do
            local line = lines[i]
            local pad = side_padding + padding[i]
            local buf_line = i - 1 + top_padding

            local start = line:find(":[%w_]+")
            local key_start = line:find("<", 1, true)

            if start and key_start then
                vim.api.nvim_buf_add_highlight(
                    intro_buf,
                    ns,
                    "SpecialKey",
                    buf_line,
                    pad + start - 1,
                    pad + start
                )

                vim.api.nvim_buf_add_highlight(
                    intro_buf,
                    ns,
                    "NvimIntroCommand",
                    buf_line,
                    pad + start,
                    pad + key_start - 1
                )

                local _, key_end = line:find(
                    "<[^>]+>", key_start
                )

                if key_end then
                    vim.api.nvim_buf_add_highlight(
                        intro_buf,
                        ns,
                        "NvimIntroKey",
                        buf_line,
                        pad + key_start - 1,
                        pad + key_end
                    )
                end
            end
        end

        -- ==================================
        -- SHOW STARTUP BUFFER IN THE FULL WINDOW
        -- ==================================

        intro_win = vim.api.nvim_get_current_win()
        original_buf = vim.api.nvim_get_current_buf()

        saved_win_options = {
            wrap = vim.wo[intro_win].wrap,
            number = vim.wo[intro_win].number,
            relativenumber = vim.wo[intro_win].relativenumber,
            signcolumn = vim.wo[intro_win].signcolumn,
            winhl = vim.wo[intro_win].winhl,
        }

        vim.api.nvim_win_set_buf(intro_win, intro_buf)

        vim.wo[intro_win].wrap = false
        vim.wo[intro_win].number = false
        vim.wo[intro_win].relativenumber = false
        vim.wo[intro_win].signcolumn = "no"
        vim.wo[intro_win].winhl =
            "Normal:Normal,EndOfBuffer:Normal"

        -- ==================================
        -- DISMISS ON FIRST KEYPRESS
        -- ==================================

        key_ns = vim.api.nvim_create_namespace("nvim-intro-key")

        vim.on_key(function()
            vim.schedule(close_intro)
        end, key_ns)

        -- ==================================
        -- HANDLE TERMINAL RESIZE
        -- ==================================

        vim.api.nvim_create_autocmd("VimResized", {
            once = true,
            callback = close_intro,
        })
    end,
})

