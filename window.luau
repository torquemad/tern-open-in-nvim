--!strict
-- File links clicked in pane output (e.g. rg results) open in Neovim (default) or Vim in a new tab.

-- Only these two literal names ever reach the shell, whatever kv.json holds.
local function editor(): string
	return if tern.kv.get("editor") == "vim" then "vim" else "nvim"
end

tern.command({
	id = "choose-editor",
	title = "Choose editor for file links",
	icon = "terminal",
	run = function(cx)
		local current = editor()
		cx:pick({
			items = {
				{ label = "nvim", detail = "Neovim (default)", current = current == "nvim" },
				{ label = "vim", detail = "Vim", current = current == "vim" },
			},
			placeholder = "Editor for file links",
			icon = "terminal",
		}):next(function(item, _err, cx2)
			if not item then
				return
			end
			tern.kv.set("editor", item.label)
			if cx2 then
				cx2:toast("info", `File links now open in {item.label}`)
			end
		end)
	end,
})

tern.route.open(function(req, cx)
	-- palette, Files pane, `tern open`, Carly and in-place opens (file-block links, peeks) keep Tern's viewer
	if req.origin ~= "link" or req.how == "replace" then
		return nil
	end
	-- runs in the host's login shell: single quotes are literal in sh/bash/zsh/fish/nu/pwsh only without these
	if req.path:find("[%c'\\]") or req.path:find("\226\128[\152-\155]") then
		return nil
	end
	local pos = if req.line then `'+call cursor({req.line},{req.col or 1})' ` else ""
	cx.hosts:terminal(req.host, {
		cwd = req.path:match("^(.+)/") or "/",
		command = `{editor()} {pos}'{req.path}'`,
	})
	return { handled = true }
end)
