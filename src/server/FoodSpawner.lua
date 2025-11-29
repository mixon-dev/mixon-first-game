-- Ustawienia
local foodTemplate = game.ReplicatedStorage:WaitForChild("FoodTemplate")
local spawnInterval = 3 -- co ile sekund spawnuje nowe jedzenie
local maxFoodCount = 10 -- maksymalna liczba jedzeń w świecie
local spawnArea = workspace:WaitForChild("FoodSpawnArea") -- część, w której będzie losować pozycje

-- Funkcja do losowania pozycji
local function getRandomPosition()
	local size = spawnArea.Size
	local position = spawnArea.Position

	local randomX = math.random(-size.X/2, size.X/2)
	local randomZ = math.random(-size.Z/2, size.Z/2)

	return Vector3.new(position.X + randomX, position.Y + size.Y/2, position.Z + randomZ)
end

-- Funkcja tworząca jedzenie
local function spawnFood()
	local existingFoods = workspace:GetChildren()
	local count = 0

	for _, obj in ipairs(existingFoods) do
		if obj.Name == "Food" then
			count += 1
		end
	end

	if count < maxFoodCount then
		local newFood = foodTemplate:Clone()
		newFood.Name = "Food"

		if newFood:FindFirstChild("Handle") then
			newFood.Handle.Anchored = false
			newFood.Handle.CFrame = CFrame.new(getRandomPosition())
		end

		newFood.Parent = workspace
	end
end

-- Pętla spawnowania
while true do
	spawnFood()
	wait(spawnInterval)
end