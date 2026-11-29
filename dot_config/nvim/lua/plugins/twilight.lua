return {
	"folke/twilight.nvim",
	cmd = { "Twilight", "TwilightEnable", "TwilightDisable" },
	opts = {
		expand = {
			"function_item",
			"impl_item",
			"struct_item",
			"enum_item",
			"trait_item",
			"function_definition",
			"class_definition",
			"function_declaration",
			"method_definition",
			"arrow_function",
			"class_declaration",
			"interface_declaration",
		},
	},
	config = function(_, opts)
		require("twilight").setup(opts)
		local config = require("twilight.config")
		config.expand = {}
		for _, t in ipairs(opts.expand) do
			config.expand[t] = true
		end
		local view = require("twilight.view")
		view.get_node = function(buf, line)
			local text = vim.api.nvim_buf_get_lines(buf, line, line + 1, false)[1]
			local col = math.max(text and #text - 1 or 0, 0)
			local ok, parser = pcall(vim.treesitter.get_parser, buf)
			if not ok or not parser then
				return
			end
			local root = parser:parse()[1]:root()
			local node = root:descendant_for_range(line, col, line, col)
			local parent = node and node:parent()
			while parent and not config.expand[node:type()] and (parent:start() == line or parent:end_() == line) do
				node = parent
				parent = node:parent()
			end
			if node and node ~= root then
				return node
			end
		end
		local get_root = view.get_expand_root
		view.get_expand_root = function(node, o)
			return get_root(node, vim.tbl_extend("force", o or {}, { first = true }))
		end
	end,
}
