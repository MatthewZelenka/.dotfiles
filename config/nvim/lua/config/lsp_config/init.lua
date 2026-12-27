local common = require("config.lsp_config.common")

-- Load per-language configs
local servers = {
    "lua_ls",
    "rust_analyzer",
    "pyright",
    "tinymist",
    "clangd",
    "jdtls",
}

for _, server in ipairs(servers) do
    require("config.lsp_config." .. server)(
        common.on_attach,
        common.capabilities
    )
end

-- Enable all configured servers
vim.lsp.enable(servers)
