local HttpService = game:GetService("HttpService")

local WebhookNotifier = {}

local function getRequestFn()
	if type(request) == "function" then return request end
	if type(http_request) == "function" then return http_request end
	if type(syn) == "table" and type(syn.request) == "function" then return syn.request end
	return nil
end

function WebhookNotifier.Send(cfg, title: string, description: string)
	local url = cfg.WebhookUrl or ""
	if not string.find(url, "^https://discord%.com/api/webhooks/") then
		return false, "Webhook URL chưa hợp lệ"
	end
	local req = getRequestFn()
	if not req then
		return false, "Executor không hỗ trợ HTTP request"
	end

	local contentParts = {}
	if cfg.PingEveryone then
		table.insert(contentParts, "@everyone")
	end
	if cfg.PingRoleId and cfg.PingRoleId ~= "" then
		table.insert(contentParts, "<@&" .. cfg.PingRoleId .. ">")
	end
	if cfg.PingUserId and cfg.PingUserId ~= "" then
		table.insert(contentParts, "<@" .. cfg.PingUserId .. ">")
	end

	local payload = {
		content = table.concat(contentParts, " "),
		embeds = {
			{
				title = title,
				description = description,
				color = 0x6366F1,
				footer = { text = "DIVINE • Steal An Egg" },
			},
		},
	}

	local ok, err = pcall(function()
		req({
			Url = url,
			Method = "POST",
			Headers = { ["Content-Type"] = "application/json" },
			Body = HttpService:JSONEncode(payload),
		})
	end)
	return ok, tostring(err)
end

return WebhookNotifier
