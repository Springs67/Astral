local Astral = {}
Astral.Storage = {
	Connections = {},
}

Astral.Services = {
	inputService = game:GetService('UserInputService'),
	replStorage = game:GetService('ReplicatedStorage'),
	tweenService = game:GetService('TweenService'),
	textService = game:GetService('TextService'),
	playerService = game:GetService('Players'),
	lightService = game:GetService('Lighting'),
}

Astral.screenGui = (function()
	local screenGui = Instance.new('ScreenGui')
	screenGui.Parent = Astral.Services.playerService.LocalPlayer:WaitForChild('PlayerGui')
	screenGui.IgnoreGuiInset = true
	screenGui.ResetOnSpawn = false
	
	local guiSize = Instance.new('UIScale')
	guiSize.Parent = screenGui
	guiSize.Scale = 1
	
	local uiBlur = Instance.new('BlurEffect')
	uiBlur.Parent = Astral.Services.lightService
	uiBlur.Name = ''
	uiBlur.Size = 25
	
	local clickGui = Instance.new('Frame')
	clickGui.Parent = screenGui
	clickGui.Position = UDim2.fromScale(0.5, 0,5)
	clickGui.AnchorPoint = Vector2.new(0.5, 0.5)
	clickGui.Size = UDim2.fromScale(1, 1)
	clickGui.BackgroundTransparency = 1
	
	local clickGuiSize = Instance.new('UIScale')
	clickGuiSize.Parent = clickGui
	clickGuiSize.Scale = 1
	
	local hud = Instance.new('Frame')
	hud.Parent = screenGui
	hud.Size = UDim2.fromScale(1, 1)
	hud.BackgroundTransparency = 1
	
	local uiEnabled = true
	return {
		gui = screenGui,
		blur = uiBlur,
		
		toggle = function(self, what: string)
			if what == 'Gui' then
				uiEnabled = not uiEnabled
				Astral.Services.tweenService:Create(clickGuiSize, TweenInfo.new(0.2), {
					Scale = uiEnabled and 1 or 0
				}):Play()
				
				Astral.Services.tweenService:Create(uiBlur, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
					Size = uiEnabled and 25 or 0
				}):Play()
				
				--clickGui.Visible = not clickGui.Visible
				--uiBlur.Enabled = clickGui.Visible
			elseif what == 'HUD' then
				hud.Visible = not hud.Visible
			end
		end,
		
		setScale = function(self, val: number)
			guiSize.Scale = val
		end,
	}
end)()

table.insert(Astral.Storage.Connections, Astral.Services.inputService.InputBegan:Connect(function(input: InputObject)
	if not Astral.Services.inputService:GetFocusedTextBox() and input.KeyCode == Enum.KeyCode.RightShift then
		Astral.screenGui:toggle('Gui')
	end
end))

Astral.screenGui:setScale(math.max(Astral.screenGui.gui.AbsoluteSize.X / 1920, 0.8));

local backgroundFrame = Instance.new('Frame')
backgroundFrame.Parent = Astral.screenGui.gui
backgroundFrame.Position = UDim2.fromScale(0.5, 0.5)
backgroundFrame.AnchorPoint = Vector2.new(0.5, 0.5)
backgroundFrame.Size = UDim2.fromOffset(500, 500)
backgroundFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
