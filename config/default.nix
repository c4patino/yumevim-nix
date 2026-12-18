{...} @ inputs: {
  imports = [
    (import ./bundles inputs)

    (import ./languages inputs)
    (import ./navigation inputs)
    (import ./ui inputs)
    (import ./utils inputs)

    ./autocmds.nix
    ./commands.nix
    ./mappings.nix
    ./options.nix
  ];

  viAlias = true;
  vimAlias = true;

  clipboard.providers.wl-copy.enable = true;

  extraConfigLua = ''
    if vim.fn.has("wsl") == 1 and vim.fn.executable("win32yank.exe") == 1 then
      local copy = { "win32yank.exe", "-i", "--crlf" }
      local paste = { "win32yank.exe", "-o", "--lf" }
      vim.g.clipboard = {
        name = "win32yank",
        copy = { ["+"] = copy, ["*"] = copy },
        paste = { ["+"] = paste, ["*"] = paste },
        cache_enabled = 0,
      }
    end
  '';
}
