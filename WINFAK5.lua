local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

--==================================================
-- DATOS VISUALES
--==================================================

local stats = {
	Level = "3053",
	Streak = "43095",
	Wins = "6352",
	Rank = "Nemesis"
}

local ranks = {
	"Bronce I",
	"Bronce II",
	"Bronce III",

	"Plata I",
	"Plata II",
	"Plata III",

	"Oro I",
	"Oro II",
	"Oro III",

	"Platino I",
	"Platino II",
	"Platino III",

	"Diamante I",
	"Diamante II",
	"Diamante III",

	"Onyx I",
	"Onyx II",
	"Onyx III",

	"Nemesis"
}

--==================================================
-- NOMBRE DEL RANGO COMO APARECE EN LA UI
--==================================================

local function displayRank(rank)

	local conversion = {
		["Bronce I"] = "Bronze 1",
		["Bronce II"] = "Bronze 2",
		["Bronce III"] = "Bronze 3",

		["Plata I"] = "Silver 1",
		["Plata II"] = "Silver 2",
		["Plata III"] = "Silver 3",

		["Oro I"] = "Gold 1",
		["Oro II"] = "Gold 2",
		["Oro III"] = "Gold 3",

		["Platino I"] = "Platinum 1",
		["Platino II"] = "Platinum 2",
		["Platino III"] = "Platinum 3",

		["Diamante I"] = "Diamond 1",
		["Diamante II"] = "Diamond 2",
		["Diamante III"] = "Diamond 3",

		["Onyx I"] = "Onyx 1",
		["Onyx II"] = "Onyx 2",
		["Onyx III"] = "Onyx 3",

		["Nemesis"] = "Nemesis"
	}

	return conversion[rank] or rank
end

--==================================================
-- GUI
--==================================================

local gui = Instance.new("ScreenGui")
gui.Name = "VisualProfileEditor"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(310, 390)
panel.Position = UDim2.fromOffset(25, 100)
panel.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
panel.BorderSizePixel = 0
panel.Active = true
panel.Parent = gui

local panelCorner = Instance.new("UICorner")
panelCorner.CornerRadius = UDim.new(0, 10)
panelCorner.Parent = panel

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -20, 0, 40)
title.Position = UDim2.fromOffset(10, 5)
title.BackgroundTransparency = 1
title.Text = "VISUAL PROFILE EDITOR"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 18
title.Font = Enum.Font.GothamBold
title.Parent = panel

--==================================================
-- CAMPOS
--==================================================

local function makeBox(name, value, y)

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, -30, 0, 20)
	label.Position = UDim2.fromOffset(15, y)
	label.BackgroundTransparency = 1
	label.Text = name
	label.TextColor3 = Color3.fromRGB(180, 180, 190)
	label.TextSize = 14
	label.Font = Enum.Font.Gotham
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Parent = panel

	local box = Instance.new("TextBox")
	box.Size = UDim2.new(1, -30, 0, 35)
	box.Position = UDim2.fromOffset(15, y + 22)
	box.BackgroundColor3 = Color3.fromRGB(40, 40, 47)
	box.BorderSizePixel = 0
	box.Text = value
	box.TextColor3 = Color3.new(1, 1, 1)
	box.TextSize = 16
	box.Font = Enum.Font.Gotham
	box.ClearTextOnFocus = false
	box.Parent = panel

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 6)
	corner.Parent = box

	return box
end

local levelBox = makeBox("Nivel", stats.Level, 45)
local streakBox = makeBox("Racha", stats.Streak, 110)
local winsBox = makeBox("Victorias", stats.Wins, 175)

levelBox.FocusLost:Connect(function()
	if levelBox.Text ~= "" then
		stats.Level = levelBox.Text
	end
end)

streakBox.FocusLost:Connect(function()
	if streakBox.Text ~= "" then
		stats.Streak = streakBox.Text
	end
end)

winsBox.FocusLost:Connect(function()
	if winsBox.Text ~= "" then
		stats.Wins = winsBox.Text
	end
end)

--==================================================
-- SELECTOR DE RANGO
--==================================================

local rankLabel = Instance.new("TextLabel")
rankLabel.Size = UDim2.new(1, -30, 0, 20)
rankLabel.Position = UDim2.fromOffset(15, 240)
rankLabel.BackgroundTransparency = 1
rankLabel.Text = "Rango"
rankLabel.TextColor3 = Color3.fromRGB(180, 180, 190)
rankLabel.TextSize = 14
rankLabel.Font = Enum.Font.Gotham
rankLabel.TextXAlignment = Enum.TextXAlignment.Left
rankLabel.Parent = panel

local rankButton = Instance.new("TextButton")
rankButton.Size = UDim2.new(1, -30, 0, 35)
rankButton.Position = UDim2.fromOffset(15, 262)
rankButton.BackgroundColor3 = Color3.fromRGB(40, 40, 47)
rankButton.BorderSizePixel = 0
rankButton.Text = stats.Rank .. " ▼"
rankButton.TextColor3 = Color3.new(1, 1, 1)
rankButton.TextSize = 15
rankButton.Font = Enum.Font.Gotham
rankButton.Parent = panel

local rankCorner = Instance.new("UICorner")
rankCorner.CornerRadius = UDim.new(0, 6)
rankCorner.Parent = rankButton

local dropdown = Instance.new("ScrollingFrame")
dropdown.Size = UDim2.fromOffset(280, 180)
dropdown.Position = UDim2.fromOffset(15, 300)
dropdown.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
dropdown.BorderSizePixel = 0
dropdown.ScrollBarThickness = 5
dropdown.Visible = false
dropdown.ZIndex = 50
dropdown.Parent = panel

local dropdownCorner = Instance.new("UICorner")
dropdownCorner.CornerRadius = UDim.new(0, 6)
dropdownCorner.Parent = dropdown

local layout = Instance.new("UIListLayout")
layout.Parent = dropdown

--==================================================
-- FUNCIONES
--==================================================

local function clean(text)

	text = tostring(text or "")
	text = string.lower(text)
	text = string.gsub(text, "%s+", "")
	text = string.gsub(text, "[^%w]", "")

	return text
end

local function isTextObject(object)

	return object:IsA("TextLabel")
		or object:IsA("TextButton")
		or object:IsA("TextBox")
end

local function isPlayerText(text)

	if not text then
		return false
	end

	local value = string.lower(tostring(text))

	local username = string.lower(player.Name)
	local displayName = string.lower(player.DisplayName)

	return string.find(value, username, 1, true) ~= nil
		or string.find(value, displayName, 1, true) ~= nil
end

local function isNumeric(text)

	if not text then
		return false
	end

	return string.match(
		tostring(text),
		"^%d+$"
	) ~= nil
end

--==================================================
-- RECONOCER RANGOS DE LA UI
--==================================================

local function isDisplayedRank(text)

	local value = clean(text)

	local displayedRanks = {

		"bronze1",
		"bronze2",
		"bronze3",

		"silver1",
		"silver2",
		"silver3",

		"gold1",
		"gold2",
		"gold3",

		"platinum1",
		"platinum2",
		"platinum3",

		"diamond1",
		"diamond2",
		"diamond3",

		"onyx1",
		"onyx2",
		"onyx3",

		"nemesis"
	}

	for _, rank in ipairs(displayedRanks) do

		if value == rank then
			return true
		end
	end

	return false
end

--==================================================
-- ENCONTRAR EL CONTENEDOR DEL PERFIL
--==================================================

local function findProfile()

	local best = nil
	local bestScore = -1

	for _, object in ipairs(playerGui:GetDescendants()) do

		if not isTextObject(object) then
			continue
		end

		if not isPlayerText(object.Text) then
			continue
		end

		local parent = object.Parent

		for depth = 1, 7 do

			if not parent then
				break
			end

			if parent:IsA("Frame")
				or parent:IsA("ScrollingFrame")
				or parent:IsA("CanvasGroup") then

				local score = 0

				for _, child in ipairs(parent:GetDescendants()) do

					if isTextObject(child) then

						local text = clean(child.Text)

						if text == "level"
							or text == "streak"
							or text == "wins"
							or text == "victorias" then

							score += 5

						elseif isDisplayedRank(child.Text) then

							score += 4

						elseif isNumeric(child.Text) then

							score += 1
						end
					end
				end

				score -= depth * 0.2

				if score > bestScore then
					bestScore = score
					best = parent
				end
			end

			parent = parent.Parent
		end
	end

	return best
end

--==================================================
-- ENCONTRAR FILA DEL JUGADOR EN LEADERBOARD
--==================================================

local function findLeaderboardRow()

	local bestRow = nil

	for _, object in ipairs(playerGui:GetDescendants()) do

		if not isTextObject(object) then
			continue
		end

		if not isPlayerText(object.Text) then
			continue
		end

		local parent = object.Parent

		-- Solo buscamos una fila cercana al nombre.
		for depth = 1, 5 do

			if not parent then
				break
			end

			if parent:IsA("Frame")
				or parent:IsA("CanvasGroup") then

				local numericObjects = {}

				for _, child in ipairs(parent:GetDescendants()) do

					if isTextObject(child)
						and isNumeric(child.Text) then

						table.insert(
							numericObjects,
							child
						)
					end
				end

				-- Una fila del leaderboard normalmente
				-- tiene al menos un número (victorias).
				if #numericObjects > 0 then

					-- Preferimos la fila más pequeña.
					if not bestRow then
						bestRow = parent
					else
						local currentCount =
							#bestRow:GetDescendants()

						local newCount =
							#parent:GetDescendants()

						if newCount < currentCount then
							bestRow = parent
						end
					end
				end
			end

			parent = parent.Parent
		end
	end

	return bestRow
end

--==================================================
-- CAMBIAR RANGO DEL PERFIL
--==================================================

local function applyRankToProfile(root)

	if not root then
		return 0
	end

	local newRank = displayRank(stats.Rank)
	local changed = 0

	local objects = {}

	for _, object in ipairs(root:GetDescendants()) do

		if isTextObject(object) then
			table.insert(objects, object)
		end
	end

	-- Primero buscamos el rango actual.
	for _, object in ipairs(objects) do

		if isDisplayedRank(object.Text) then

			object.Text = newRank
			changed += 1

		end
	end

	return changed
end

--==================================================
-- CAMBIAR VICTORIAS DE TU FILA
--==================================================

local function applyWinsToLeaderboard()

	local row = findLeaderboardRow()

	if not row then
		return 0
	end

	local numbers = {}

	for _, object in ipairs(row:GetDescendants()) do

		if isTextObject(object)
			and isNumeric(object.Text) then

			table.insert(numbers, object)

		end
	end

	if #numbers == 0 then
		return 0
	end

	-- Elegimos el número situado más a la derecha,
	-- que corresponde al contador de victorias
	-- de la tabla mostrada en tu captura.
	local selected = numbers[1]

	for _, object in ipairs(numbers) do

		if object.AbsolutePosition.X >
			selected.AbsolutePosition.X then

			selected = object
		end
	end

	selected.Text = stats.Wins

	return 1
end

--==================================================
-- NIVEL Y RACHA
--==================================================

local function applyBasicStats(root)

	if not root then
		return 0
	end

	local changed = 0

	for _, object in ipairs(root:GetDescendants()) do

		if not isTextObject(object) then
			continue
		end

		local text = clean(object.Text)

		if text == "level" then

			local parent = object.Parent

			if parent then

				for _, sibling in ipairs(parent:GetDescendants()) do

					if isTextObject(sibling)
						and isNumeric(sibling.Text) then

						sibling.Text = stats.Level
						changed += 1
						break
					end
				end
			end

		elseif text == "streak" then

			local parent = object.Parent

			if parent then

				for _, sibling in ipairs(parent:GetDescendants()) do

					if isTextObject(sibling)
						and isNumeric(sibling.Text) then

						sibling.Text = stats.Streak
						changed += 1
						break
					end
				end
			end
		end
	end

	return changed
end

--==================================================
-- APLICAR TODO
--==================================================

local function applyEverything()

	local total = 0

	local profile = findProfile()

	if profile then

		total += applyBasicStats(profile)
		total += applyRankToProfile(profile)

	end

	-- Las victorias se buscan en la fila del
	-- jugador, no en toda la tabla.
	total += applyWinsToLeaderboard()

	return total
end

--==================================================
-- OPCIONES DE RANGO
--==================================================

for index, rank in ipairs(ranks) do

	local button = Instance.new("TextButton")

	button.Size = UDim2.new(1, -8, 0, 30)
	button.BackgroundColor3 =
		Color3.fromRGB(42, 42, 49)

	button.BorderSizePixel = 0
	button.Text = rank
	button.TextColor3 = Color3.new(1, 1, 1)
	button.TextSize = 14
	button.Font = Enum.Font.Gotham
	button.LayoutOrder = index
	button.ZIndex = 51
	button.Parent = dropdown

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 5)
	corner.Parent = button

	button.MouseButton1Click:Connect(function()

		stats.Rank = rank

		rankButton.Text =
			rank .. " ▼"

		dropdown.Visible = false

		-- Aplicar inmediatamente.
		local amount = applyEverything()

		if amount > 0 then

			rankButton.Text =
				rank .. " ✓"

			task.delay(0.8, function()

				if rankButton.Parent then
					rankButton.Text =
						stats.Rank .. " ▼"
				end

			end)
		end
	end)
end

dropdown.CanvasSize =
	UDim2.fromOffset(
		0,
		#ranks * 30
	)

rankButton.MouseButton1Click:Connect(function()

	dropdown.Visible =
		not dropdown.Visible

end)

--==================================================
-- BOTÓN APLICAR
--==================================================

local applyButton = Instance.new("TextButton")

applyButton.Size =
	UDim2.new(1, -30, 0, 35)

applyButton.Position =
	UDim2.fromOffset(15, 345)

applyButton.BackgroundColor3 =
	Color3.fromRGB(55, 55, 65)

applyButton.BorderSizePixel = 0
applyButton.Text = "APLICAR AL PERFIL"
applyButton.TextColor3 = Color3.new(1, 1, 1)
applyButton.TextSize = 14
applyButton.Font = Enum.Font.GothamBold
applyButton.Parent = panel

local applyCorner = Instance.new("UICorner")
applyCorner.CornerRadius = UDim.new(0, 6)
applyCorner.Parent = applyButton

applyButton.MouseButton1Click:Connect(function()

	stats.Level = levelBox.Text
	stats.Streak = streakBox.Text
	stats.Wins = winsBox.Text

	local amount = applyEverything()

	if amount > 0 then

		applyButton.Text =
			"✓ APLICADO (" .. amount .. ")"

	else

		applyButton.Text =
			"NO ENCONTRADO"

	end

	task.delay(1.5, function()

		if applyButton.Parent then
			applyButton.Text =
				"APLICAR AL PERFIL"
		end

	end)
end)

--==================================================
-- PANEL MOVIBLE
--==================================================

local dragging = false
local dragStart
local startPosition

title.InputBegan:Connect(function(input)

	if input.UserInputType ==
		Enum.UserInputType.MouseButton1 then

		dragging = true
		dragStart = input.Position
		startPosition = panel.Position

	end
end)

UserInputService.InputChanged:Connect(function(input)

	if not dragging then
		return
	end

	if input.UserInputType ~=
		Enum.UserInputType.MouseMovement then
		return
	end

	local delta =
		input.Position - dragStart

	panel.Position = UDim2.new(

		startPosition.X.Scale,
		startPosition.X.Offset + delta.X,

		startPosition.Y.Scale,
		startPosition.Y.Offset + delta.Y
	)
end)

UserInputService.InputEnded:Connect(function(input)

	if input.UserInputType ==
		Enum.UserInputType.MouseButton1 then

		dragging = false

	end
end)

print("Visual Profile Editor cargado correctamente.")