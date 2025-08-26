local cleanMapAtServerSave = true

local function serverSave()
	-- cleanMap()
	saveServer()
end

function onThink(interval)
	broadcastMessage("El servidor se esta guardando, puede fallar levemente.", MESSAGE_STATUS_WARNING)
	addEvent(serverSave, 60000)
	return true
end
