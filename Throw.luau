local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local Assets = Players.LocalPlayer.PlayerGui:WaitForChild("Assets")

local main = {}

function main.throw(info)
	local num = info.number
	local image = info.img
	local position: UDim2 = info.pos

	local template = Assets.CardThrowed:Clone()

	template.Img.Image = image
	template.Img.num.Text = num
	template.Position = position
	template.Parent = Players.LocalPlayer.PlayerGui.main

	local info = TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
	local track = TweenService:Create(
		template,
		info,
		{ Position = position - UDim2.new(0, 0, 0.3, 0), Rotation = math.random(-20, 20) }
	)

	track:Play()
end

return main
