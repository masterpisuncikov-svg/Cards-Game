local Players = game:GetService("Players")
local card_spawn = require(script.Modules["Visual Cards"].Spawn)
local Assets = Players.LocalPlayer.PlayerGui:WaitForChild("Assets")
local asd = {
	[1] = "Hearts",
	[2] = "Clubs",
	[3] = "Diamonds",
	[4] = "Spades",
}
for i = 1, 9 do
	local cardProperty = {
		num = math.random(2, 10),
		suit = asd[math.random(1, 4)],
		inst = Assets.Card:Clone(),
	}

	local card = card_spawn.init(cardProperty)
	card:AppearCard()
	task.wait(0.5)
end
