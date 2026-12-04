return {
	"hat0uma/csvview.nvim",
	opts = {},
	cmd = { "CsvViewEnable", "CsvViewDisable", "CsvViewToggle" },
	init = function()
		vim.api.nvim_create_autocmd("FileType", {
			pattern = "csv",
			callback = function(args)
				vim.api.nvim_buf_call(args.buf, function()
					vim.cmd.CsvViewEnable()
				end)
			end,
		})
	end,
}
