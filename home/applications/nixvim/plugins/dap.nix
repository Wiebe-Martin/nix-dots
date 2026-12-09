{ pkgs, ... }:
{
    plugins.dap-ui.settings.floating.mappings = {
        close = [
            "<ESC>"
            "q"
        ];
    };
    plugins.dap-ui.enable = true;
    plugins.dap-virtual-text.enable = true;
    plugins = {
        dap = {
            enable = true;
            extensions = {
            };
            signs = {
                dapBreakpoint = {
                    text = "";
                    texthl = "DapBreakpoint";
                };
                dapBreakpointCondition = {
                    text = "";
                    texthl = "DapBreakpointCondition";
                };
                dapLogPoint = {
                    text = "";
                    texthl = "DapLogPoint";
                };
            };

            adapters = {
                executables.gdb = {
                    command = "${pkgs.gdb}/bin/gdb";
                    args = [
                        "--eval-command"
                        "set print pretty on"
                    ];
                };
            };
        };
    };
    plugins.dap-python.enable = true;

    keymaps = [
        {
            mode = "n";
            key = "<leader>dB";
            action = "<cmd>lua require('dap').set_breakpoint(vim.fn.input('Breakpoint condition: '))<cr>";
            options = {
                silent = true;
                desc = "Breakpoint Condition";
            };
        }
        {
            mode = "n";
            key = "<leader>db";
            action = ":DapToggleBreakpoint<cr>";
            options = {
                silent = true;
                desc = "Toggle Breakpoint";
            };
        }
        {
            mode = "n";
            key = "<leader>dc";
            action = ":DapContinue<cr>";
            options = {
                silent = true;
                desc = "Continue";
            };
        }
        {
            mode = "n";
            key = "<leader>da";
            action.__raw = ''
                function()
                    local args_str = vim.fn.input("Arguments: ")
                    local args = args_str ~= "" and vim.split(args_str, " +") or {}
                    require("dap").continue({
                        before = function(config)
                            return vim.tbl_extend("force", config, { args = args })
                        end,
                    })
                end
            '';
            options = {
                silent = true;
                desc = "Run with Args";
            };
        }
        {
            mode = "n";
            key = "<leader>dC";
            action = "<cmd>lua require('dap').run_to_cursor()<cr>";
            options = {
                silent = true;
                desc = "Run to cursor";
            };
        }
        {
            mode = "n";
            key = "<leader>dg";
            action = "<cmd>lua require('dap').goto_()<cr>";
            options = {
                silent = true;
                desc = "Go to line (no execute)";
            };
        }
        {
            mode = "n";
            key = "<leader>di";
            action = ":DapStepInto<cr>";
            options = {
                silent = true;
                desc = "Step into";
            };
        }
        {
            mode = "n";
            key = "<leader>dj";
            action = "<cmd>lua require('dap').down()<cr>";
            options = {
                silent = true;
                desc = "Down";
            };
        }
        {
            mode = "n";
            key = "<leader>dk";
            action = "<cmd>lua require('dap').up()<cr>";
            options = {
                silent = true;
                desc = "Up";
            };
        }
        {
            mode = "n";
            key = "<leader>dl";
            action = "<cmd>lua require('dap').run_last()<cr>";
            options = {
                silent = true;
                desc = "Run Last";
            };
        }
        {
            mode = "n";
            key = "<leader>do";
            action = ":DapStepOut<cr>";
            options = {
                silent = true;
                desc = "Step Out";
            };
        }
        {
            mode = "n";
            key = "<leader>dO";
            action = ":DapStepOver<cr>";
            options = {
                silent = true;
                desc = "Step Over";
            };
        }
        {
            mode = "n";
            key = "<leader>dp";
            action = "<cmd>lua require('dap').pause()<cr>";
            options = {
                silent = true;
                desc = "Pause";
            };
        }
        {
            mode = "n";
            key = "<leader>dr";
            action = ":DapToggleRepl<cr>";
            options = {
                silent = true;
                desc = "Toggle REPL";
            };
        }
        {
            mode = "n";
            key = "<leader>ds";
            action = "<cmd>lua require('dap').session()<cr>";
            options = {
                silent = true;
                desc = "Session";
            };
        }
        {
            mode = "n";
            key = "<leader>dt";
            action = ":DapTerminate<cr>";
            options = {
                silent = true;
                desc = "Terminate";
            };
        }
        {
            mode = "n";
            key = "<leader>du";
            action = "<cmd>lua require('dapui').toggle()<cr>";
            options = {
                silent = true;
                desc = "Dap UI";
            };
        }
        {
            mode = "n";
            key = "<leader>dw";
            action = "<cmd>lua require('dap.ui.widgets').hover()<cr>";
            options = {
                silent = true;
                desc = "Widgets";
            };
        }
        {
            mode = [
                "n"
                "v"
            ];
            key = "<leader>de";
            action = "<cmd>lua require('dapui').eval()<cr>";
            options = {
                silent = true;
                desc = "Eval";
            };
        }
    ];

    # Allow DAP UI to automatically open and close when possible
    extraConfigLua = ''
        require('dap').listeners.after.event_initialized['dapui_config'] = require('dapui').open
        require('dap').listeners.before.event_terminated['dapui_config'] = require('dapui').close
        require('dap').listeners.before.event_exited['dapui_config'] = require('dapui').close
    '';
}
