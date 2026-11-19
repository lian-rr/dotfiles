local previous = {}

local function session_view(ctx)
	local session_id = ctx and ctx.session_id
	if not session_id or session_id == "" then
		return nil
	end
	local view, err = rex.session.view({ session_id = session_id })
	if not view or err or not view.active_window_id then
		return nil
	end
	return view
end

local function remember(view)
	previous[view.session_id] = view.active_window_id
end

local function window_index(view, window_id)
	for index, window in ipairs(view.windows or {}) do
		if window.window_id == window_id then
			return index
		end
	end
	return nil
end

local function goto_index(view, index)
	local window = (view.windows or {})[index]
	if not window or window.window_id == view.active_window_id then
		return
	end
	remember(view)
	rex.client.queue("client.tab.goto", { index = index })
end

local function define(name, title, keys, run)
	rex.action({
		name = name,
		title = title,
		category = "Navigation",
		run = function(ctx)
			local view = session_view(ctx)
			if view then
				view.session_id = ctx.session_id
				run(view)
			end
		end,
	})
	for _, key in ipairs(keys) do
		rex.bind("ctrl+a>" .. key, name)
		rex.bind("ctrl+a>ctrl+" .. key, name)
	end
end

define("rex_last_window", "Switch to the last active tab", { "space" }, function(view)
	local index = window_index(view, previous[view.session_id])
	if index and view.windows[index].window_id ~= view.active_window_id then
		goto_index(view, index)
		return
	end
	remember(view)
	rex.client.queue("client.tab.previous", {})
end)

define("rex_next_window", "Switch to the next tab", { "n" }, function(view)
	remember(view)
	rex.client.queue("client.tab.next", {})
end)

define("rex_previous_window", "Switch to the previous tab", { "p" }, function(view)
	remember(view)
	rex.client.queue("client.tab.previous", {})
end)

define("rex_new_window", "Open a new tab", { "c" }, function(view)
	remember(view)
	rex.client.queue("client.tab.new", {})
end)

for index = 1, 9 do
	define("rex_select_window_" .. index, "Switch to tab " .. index, { tostring(index) }, function(view)
		goto_index(view, index)
	end)
end
