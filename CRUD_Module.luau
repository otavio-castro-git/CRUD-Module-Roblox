local CRUD_Module = {}
local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")



-- FUNÇÃO DE CRIAR DADOS
function CRUD_Module.CreateData(Player: Player, Data: string | {[string]: any}, Value: any)

	-- SE FOR UMA TABELA 
	if type(Data) == "table" then
		for Key, Val in pairs(Data) do
			local DataStore = DataStoreService:GetDataStore(Key)
			local success, err = pcall(function()
				DataStore:SetAsync(Player.UserId, Val)
			end)
			if not success then
				warn("[CRUD] CreateData falhou em '" .. Key .. "' para " .. Player.Name .. ": " .. tostring(err))
			end
		end

		-- SE FOR UMA STRING
	elseif type(Data) == "string" then
		local DataStore = DataStoreService:GetDataStore(Data)
		local success, err = pcall(function()
			DataStore:SetAsync(Player.UserId, Value)
		end)
		if not success then
			warn("[CRUD] CreateData falhou para " .. Player.Name .. ": " .. tostring(err))
		end

	else
		warn("[CRUD] CreateData recebeu um tipo inválido: " .. type(Data))
	end
end




-- FUNÇÃO DE LER DADOS
function CRUD_Module.ReadData(Player: Player, Data: string | {string})
	
		-- SE FOR UMA TABELA
	if type(Data) == "table" then

		local TableToReturn = {}

		for _, Key in ipairs(Data) do
			local DataStore = DataStoreService:GetDataStore(Key)
			local success, result = pcall(function()
				return DataStore:GetAsync(Player.UserId)
			end)
			if not success then
				warn("[CRUD] ReadData falhou em '" .. Key .. "' para " .. Player.Name .. ": " .. tostring(result))
				TableToReturn[Key] = nil
			else
				TableToReturn[Key] = result
			end
		end

		return TableToReturn

		-- SE FOR UMA STRING
	elseif type(Data) == "string" then

		local DataStore = DataStoreService:GetDataStore(Data)
		local success, result = pcall(function()
			return DataStore:GetAsync(Player.UserId)
		end)
		if not success then
			warn("[CRUD] ReadData falhou para " .. Player.Name .. ": " .. tostring(result))
			return nil, result
		end
		return result

		-- SE O TIPO FOR INVÁLIDO
	else
		warn("[CRUD] ReadData recebeu um tipo inválido: " .. type(Data))
		return nil --, "Tipo inválido"
	end
end



-- FUNÇÃO DE ATUALIZAR DADOS
function CRUD_Module.UpdateData(Player: Player, Data: string | {[string]: any}, NewValue: any)

	-- SE FOR UMA TABELA 
	if type(Data) == "table" then
		for Key, Val in pairs(Data) do
			local DataStore = DataStoreService:GetDataStore(Key)
			local success, err = pcall(function()
				DataStore:UpdateAsync(Player.UserId, function(OldValue)
					if OldValue == nil then
						warn("[CRUD] UpdateData: '" .. Key .. "' não existia, criando para " .. Player.Name)
					end
					return Val
				end)
			end)
			if not success then
				warn("[CRUD] UpdateData falhou em '" .. Key .. "' para " .. Player.Name .. ": " .. tostring(err))
			end
		end

		-- SE FOR UMA STRING
	elseif type(Data) == "string" then
		local DataStore = DataStoreService:GetDataStore(Data)
		local success, err = pcall(function()
			DataStore:UpdateAsync(Player.UserId, function(OldValue)
				if OldValue == nil then
					warn("[CRUD] UpdateData: '" .. Data .. "' não existia, criando para " .. Player.Name)
				end
				return NewValue
			end)
		end)
		if not success then
			warn("[CRUD] UpdateData falhou para " .. Player.Name .. ": " .. tostring(err))
		end

	else
		warn("[CRUD] UpdateData recebeu um tipo inválido: " .. type(Data))
	end
end




-- FUNÇÃO DE ENCREMENTAR DADOS
function CRUD_Module.IncrementData(Player: Player, Data: string | {[string]: any}, Value: number)

	-- SE FOR UMA TABELA 
	if type(Data) == "table" then
		for Key, Val in pairs(Data) do
			local DataStore = DataStoreService:GetDataStore(Key)
			local success, err = pcall(function()
				DataStore:IncrementAsync(Player.UserId, Val)
			end)
			if not success then
				warn("[CRUD] IncrementData falhou em '" .. Key .. "' para " .. Player.Name .. ": " .. tostring(err))
			end
		end

		-- SE FOR UMA STRING
	elseif type(Data) == "string" then
		local DataStore = DataStoreService:GetDataStore(Data)
		local success, err = pcall(function()
			DataStore:IncrementAsync(Player.UserId, Value)
		end)
		if not success then
			warn("[CRUD] IncrementData falhou para " .. Player.Name .. ": " .. tostring(err))
		end

	else
		warn("[CRUD] IncrementData recebeu um tipo inválido: " .. type(Data))
	end
end



-- FUNÇÃO DE DELETAR DADOS
function CRUD_Module.DeleteData(Player: Player, Data: string | {string})

	-- SE FOR UMA TABELA 
	if type(Data) == "table" then
		for Key, _ in pairs(Data) do
			local DataStore = DataStoreService:GetDataStore(Key)
			local success, err = pcall(function()
				DataStore:RemoveAsync(Player.UserId)
			end)
			if not success then
				warn("[CRUD] DeleteData falhou em '" .. Key .. "' para " .. Player.Name .. ": " .. tostring(err))
			end
		end

		-- SE FOR UMA STRING
	elseif type(Data) == "string" then
		local DataStore = DataStoreService:GetDataStore(Data)
		local success, err = pcall(function()
			DataStore:RemoveAsync(Player.UserId)
		end)
		if not success then
			warn("[CRUD] DeleteData falhou para " .. Player.Name .. ": " .. tostring(err))
		end

	else
		warn("[CRUD] DeleteData recebeu um tipo inválido: " .. type(Data))
	end
end



return CRUD_Module