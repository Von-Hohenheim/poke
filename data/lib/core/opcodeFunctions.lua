function Player.sendCustomStorageUpdate(self)
    local packet = NetworkMessage()
    packet:addByte(0x32) -- Extended Opcode (0x32 = 50 (in dec))
    packet:addByte(0x36) -- The Opcode of this Request (0x37 = 55 (in dec))
    packet:addString(tostring(self:getStorageValue(999999999)))
    packet:sendToPlayer(self)
    packet:delete()
end

