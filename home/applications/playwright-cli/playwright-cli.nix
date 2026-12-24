{ pkgs, ... }:

let
    playwright-cli = pkgs.writeShellScriptBin "playwright-cli" ''
        export PLAYWRIGHT_MCP_BROWSER="''${PLAYWRIGHT_MCP_BROWSER:-chromium}"
        exec ${pkgs.playwright-test}/bin/playwright cli "$@"
    '';
in
{
    home.packages = [
        playwright-cli
        pkgs.playwright-test
    ];

    home.sessionVariables.PLAYWRIGHT_MCP_BROWSER = "chromium";
}
