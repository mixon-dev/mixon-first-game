game.Players.PlayerAdded:Connect(
	
	function(player)
		player.CharacterAdded:Connect(
			
			function(character)
				local humanoid = character:WaitForChild("Humanoid")

				-- Tworzenie wartości głodu
				local hunger = Instance.new("IntValue")
				hunger.Name = "Hunger"
				hunger.Value = 100 -- Najedzony
				hunger.Parent = player

				-- Głód spada co jakiś czas
				while player.Parent and character.Parent do
					wait(10) -- Co 30 sekund
					if hunger.Value > 0 then
						hunger.Value = hunger.Value - 5
					end

					-- Jeśli głód = 0, gracz traci zdrowie
					if hunger.Value <= 0 then
						humanoid.Health = humanoid.Health - 5
					end
				end
			end
		)
	end
) 	
