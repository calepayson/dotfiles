-- Helpers for reviewing a checked-out PR branch against its base.
local M = {}

-- Base branch for the current PR: the upstream's default branch
-- (origin/HEAD), falling back to origin/main.
function M.base()
	local out = vim.fn.systemlist("git symbolic-ref --quiet --short refs/remotes/origin/HEAD")
	if vim.v.shell_error == 0 and out[1] and out[1] ~= "" then
		return out[1]
	end
	return "origin/main"
end

-- Three-dot range: only commits on this branch since it diverged from base.
function M.range()
	return M.base() .. "...HEAD"
end

return M
