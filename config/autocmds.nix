{
  autoCmd = [
    {
      event = "TextYankPost";
      callback.__raw = ''
        function()
          vim.highlight.on_yank({ higroup = "IncSearch", timeout = 50, });
        end
      '';
    }
    {
      event = "FileType";
      pattern = [
        "astro"
        "haskell"
        "java"
        "javascript"
        "javascriptreact"
        "json"
        "nix"
        "tex"
        "toml"
        "typescript"
        "typescriptreact"
        "yaml"
      ];
      callback.__raw = ''
        function()
          vim.opt_local.tabstop = 2;
          vim.opt_local.shiftwidth = 2;
          vim.opt_local.expandtab = true;
        end
      '';
    }
    {
      event = "BufWinEnter";
      callback.__raw = ''
        function()
          local win = vim.api.nvim_get_current_win();
          local scratch = vim.bo.buftype ~= "" or not vim.bo.buflisted or vim.api.nvim_win_get_config(win).relative ~= "";
          if scratch or not vim.wo.foldenable then return end

          vim.defer_fn(function()
            if vim.api.nvim_get_current_win() == win then
              vim.cmd("silent! normal! zx")
            end
          end, 100)
        end
      '';
    }
    {
      event = "FileType";
      pattern = ["tex" "latex"];
      callback.__raw = ''
        function()
          vim.opt_local.wrap = true;
          vim.opt_local.textwidth = 80;
          vim.opt_local.linebreak = true;
          vim.keymap.set("n", "<leader>zz", function()
            if require("zen-mode.view").is_open() then
              require("zen-mode").toggle()
            else
              require("zen-mode").toggle({ window = { width = 90 } })
            end
          end, { buffer = true, desc = "ZenMode toggle" })
        end
      '';
    }
  ];
}
