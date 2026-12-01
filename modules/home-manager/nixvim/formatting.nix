{
  flake.modules.nixvim.default = {
    autoCmd = [
      {
        # Format the current buffer with its attached LSP clients before saving
        event = "BufWritePre";
        pattern = "*";
        callback.__raw = ''
          function(args)
            local bufnr = args.buf

            if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
              return
            end

            if vim.bo[bufnr].buftype ~= "" then
              return
            end

            local function organize_ruff_imports(buffer)
              local client = vim.lsp.get_clients({
                bufnr = buffer,
                name = "ruff",
                method = "textDocument/codeAction",
              })[1]

              if not client then
                return
              end

              local line_count = vim.api.nvim_buf_line_count(buffer)
              local last_line = vim.api.nvim_buf_get_lines(buffer, line_count - 1, line_count, false)[1]
                or ""

              local params = {
                textDocument = vim.lsp.util.make_text_document_params(buffer),
                range = {
                  start = { line = 0, character = 0 },
                  ["end"] = { line = line_count - 1, character = #last_line },
                },
                context = {
                  only = { "source.organizeImports.ruff" },
                  diagnostics = {},
                },
              }

              local ok, response = pcall(
                client.request_sync,
                client,
                "textDocument/codeAction",
                params,
                2000,
                buffer
              )

              if not ok or not response or not response.result then
                return
              end

              for _, action in ipairs(response.result) do
                if not action.edit and action.data and client:supports_method("codeAction/resolve") then
                  local resolve_ok, resolved = pcall(
                    client.request_sync,
                    client,
                    "codeAction/resolve",
                    action,
                    2000,
                    buffer
                  )

                  if resolve_ok and resolved and resolved.result then
                    action = resolved.result
                  end
                end

                if action.edit then
                  pcall(vim.lsp.util.apply_workspace_edit, action.edit, client.offset_encoding)
                  break
                end
              end
            end

            if vim.bo[bufnr].filetype == "python" then
              organize_ruff_imports(bufnr)
            end

            local clients = vim.lsp.get_clients({
              bufnr = bufnr,
              method = "textDocument/formatting",
            })

            -- Neovim already applies textDocument/willSaveWaitUntil edits on
            -- save. Skip those clients here to avoid formatting twice
            local function can_format(client)
              return not client:supports_method("textDocument/willSaveWaitUntil", bufnr)
            end

            clients = vim.tbl_filter(can_format, clients)

            if #clients > 0 then
              -- Prefer oxfmt when it is attached to this buffer so Oxfmt and
              -- another LSP formatter do not run one after another.
              local preferred = vim.tbl_filter(function(client)
                return client.name == "oxfmt"
              end, clients)

              if #preferred > 0 then
                clients = preferred
              end

              local allowed = {}
              for _, client in ipairs(clients) do
                allowed[client.id] = true
              end

              vim.lsp.buf.format({
                bufnr = bufnr,
                async = false,
                timeout_ms = 4500,
                filter = function(client)
                  return can_format(client) and allowed[client.id]
                end,
              })
            end
          end
        '';
        desc = "Format buffer with native LSP formatter";
      }
    ];
    keymaps = [
      {
        mode = "n";
        key = "<leader>tf";
        action.__raw = ''
          function()
            if vim.b.disable_autoformat then
              vim.b.disable_autoformat = false
              vim.notify("Enabled LSP autoformat for this buffer")
            else
              vim.b.disable_autoformat = true
              vim.notify("Disabled LSP autoformat for this buffer")
            end
          end
        '';
        options = {
          silent = true;
          desc = "Toggle LSP autoformat for this buffer";
        };
      }
    ];
  };
}
