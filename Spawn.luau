local Players = game:GetService("Players")
local StarterPlayer = game:GetService("StarterPlayer")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local ThrowModule = require(StarterPlayer.StarterPlayerScripts.Client.Modules["Visual Cards"].Effects.Throw)

local playerGui = Players.LocalPlayer.PlayerGui
local images = {
	["Hearts"] = "rbxassetid://85269448343697",
	["Spades"] = "rbxassetid://139438572728868",
	["Diamonds"] = "rbxassetid://113682625261455",
	["Clubs"] = "rbxassetid://125964937184134",
}
local mod = {}
mod.__index = mod

mod.totalCards = Instance.new("NumberValue")
mod.totalCards.Value = 0

function mod.init(card)
	local self = setmetatable({}, mod)

	self.number = card.num
	self.suit = card.suit
	self.instance = card.inst
	mod.totalCards.Value += 1

	return self
end

function mod:AppearCard()
	self.whereis = "Inventory"
	self.instance.Parent = playerGui.main.Bar

	self.instance.MouseEnter:Connect(function()
		self:ShowCard()
	end)

	self.instance.MouseLeave:Connect(function()
		self:HideCard()
	end)

	self.instance.Throw.MouseButton1Up:Connect(function()
		self:Throw()
	end)

	task.wait() -- небольшая задержка, чтобы Size обновился
	self:UpdateCardsLayout()
end

function mod:UpdateCardsLayout()
	local bar = playerGui.main.Bar
	local cards = {}

	for _, child in ipairs(bar:GetChildren()) do
		if child:IsA("Frame") or child:IsA("ImageLabel") then
			table.insert(cards, child)
		end
	end

	local total = #cards
	if total == 0 then
		return
	end

	local spacing = 75 -- расстояние между картами
	local centerX = bar.AbsoluteSize.X / 2

	for i, card in ipairs(cards) do
		local indexFromCenter = i - math.ceil(total / 2)

		-- === ПОЗИЦИЯ X ===
		local targetX = centerX + indexFromCenter * spacing

		-- === ПОДЪЁМ Y (главное исправление) ===
		local heightLift = math.abs(indexFromCenter) * 12 -- чем дальше от центра — тем выше

		TweenService:Create(card, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
			Position = UDim2.new(0, targetX - card.AbsoluteSize.X / 2, 1, -heightLift),
			AnchorPoint = Vector2.new(0.5, 1), -- важно!
		}):Play()

		-- === ПОВОРОТ ===
		local targetRotation = indexFromCenter * 7
		card:SetAttribute("Rotation", targetRotation)
		TweenService:Create(
			card.Img,
			TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
			{ Rotation = targetRotation }
		):Play()
	end
end

function mod:ShowCard()
	game.SoundService.Show:Play()
	TweenService:Create(
		self.instance.Img,
		TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
		{ Position = UDim2.new(0.5, 0, -0.3, 0), Rotation = 0 }
	):Play()

	local flipAnim = TweenService:Create(
		self.instance.Img,
		TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
		{ Size = UDim2.new(0.05, 0, 1, 0) }
	)
	flipAnim:Play()
	task.wait(0.15)
	self.instance.Img.num.Visible = true
	self.instance.Img.num.Text = self.number
	self.instance.Img.Image = images[self.suit]
	print(self.suit)
	local flipAnimBackwards = TweenService:Create(
		self.instance.Img,
		TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
		{ Size = UDim2.new(1, 0, 1, 0) }
	)
	flipAnimBackwards:Play()
end

function mod:HideCard()
	game.SoundService.Hide:Play()
	TweenService:Create(
		self.instance.Img,
		TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
		{ Position = UDim2.new(0.5, 0, 0.5, 0), Rotation = self.instance:GetAttribute("Rotation") }
	):Play()
	local flipAnim = TweenService:Create(
		self.instance.Img,
		TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
		{ Size = UDim2.new(0.05, 0, 1, 0) }
	)
	flipAnim:Play()
	task.wait(0.15)
	self.instance.Img.num.Visible = false
	self.instance.Img.Image = "rbxassetid://133854721480899"
	local flipAnimBackwards = TweenService:Create(
		self.instance.Img,
		TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
		{ Size = UDim2.new(1, 0, 1, 0) }
	)
	flipAnimBackwards:Play()
end

function mod:Throw()
	ThrowModule.throw({
		number = self.number,
		img = self.instance.Img.Image,
		pos = UDim2.fromOffset(self.instance.AbsolutePosition.X, self.instance.AbsolutePosition.Y),
	})
	self.instance:Destroy()
	self:UpdateCardsLayout()
end

return mod
