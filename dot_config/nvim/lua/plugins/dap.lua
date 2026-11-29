local function cargo_binary()
	local out = vim.fn.systemlist({ "cargo", "build", "--message-format=json" })
	if vim.v.shell_error ~= 0 then
		vim.notify("cargo build failed", vim.log.levels.ERROR)
		return require("dap").ABORT
	end
	local exes = {}
	for _, line in ipairs(out) do
		local ok, msg = pcall(vim.json.decode, line)
		if ok and type(msg.executable) == "string" and vim.tbl_contains(msg.target.kind, "bin") then
			table.insert(exes, msg.executable)
		end
	end
	if #exes == 0 then
		vim.notify("no binary found in cargo output", vim.log.levels.ERROR)
		return require("dap").ABORT
	end
	if #exes == 1 then
		return exes[1]
	end
	local choice = vim.fn.inputlist(vim.list_extend({ "Pick a binary:" }, exes))
	return exes[choice] or require("dap").ABORT
end

return {
	"mfussenegger/nvim-dap",
	dependencies = {
		{ "rcarriga/nvim-dap-ui", dependencies = { "nvim-neotest/nvim-nio" } },
		"mfussenegger/nvim-dap-python",
	},
	keys = {
		{ "<leader>bb", function() require("dap").toggle_breakpoint() end, desc = "Toggle breakpoint" },
		{
			"<leader>bB",
			function()
				require("dap").set_breakpoint(vim.fn.input("Condition: "))
			end,
			desc = "Conditional breakpoint",
		},
		{ "<leader>bc", function() require("dap").continue() end, desc = "Start / continue" },
		{ "<leader>bn", function() require("dap").step_over() end, desc = "Step over (next)" },
		{ "<leader>bi", function() require("dap").step_into() end, desc = "Step into" },
		{ "<leader>bo", function() require("dap").step_out() end, desc = "Step out" },
		{ "<leader>br", function() require("dap").run_to_cursor() end, desc = "Run to cursor" },
		{ "<leader>bl", function() require("dap").run_last() end, desc = "Rerun last" },
		{ "<leader>bq", function() require("dap").terminate() end, desc = "Stop" },
		{ "<leader>bu", function() require("dapui").toggle() end, desc = "Toggle debug UI" },
		{ "<leader>be", function() require("dapui").eval() end, mode = { "n", "v" }, desc = "Evaluate expression" },
	},
	config = function()
		local dap = require("dap")
		local dapui = require("dapui")
		local mason = vim.fn.stdpath("data") .. "/mason"

		dapui.setup()
		dap.listeners.after.event_initialized.dapui = function()
			dapui.open()
		end
		dap.listeners.before.event_terminated.dapui = function()
			dapui.close()
		end
		dap.listeners.before.event_exited.dapui = function()
			dapui.close()
		end

		dap.adapters.codelldb = {
			type = "executable",
			command = mason .. "/bin/codelldb",
		}
		dap.configurations.rust = {
			{
				name = "Debug cargo binary",
				type = "codelldb",
				request = "launch",
				program = cargo_binary,
				cwd = "${workspaceFolder}",
				stopOnEntry = false,
			},
		}

		require("dap-python").setup(mason .. "/packages/debugpy/venv/bin/python")

		vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError" })
		vim.fn.sign_define("DapBreakpointCondition", { text = "◆", texthl = "DiagnosticWarn" })
		vim.fn.sign_define("DapStopped", { text = "▶", texthl = "DiagnosticOk", linehl = "Visual" })
	end,
}
