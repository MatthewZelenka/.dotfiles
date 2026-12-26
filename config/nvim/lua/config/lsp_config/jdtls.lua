return function(on_attach, capabilities)
    vim.lsp.config("jdtls", {
        on_attach = on_attach,
        capabilities = capabilities,
    })
end
