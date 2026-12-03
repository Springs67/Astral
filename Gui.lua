local GuiLibrary = {
    Name = 'Astral',
    Version = '1.00',

    Objects = {},
    __cleanup = {},
    Events = {
        NameChanged = Instance.new('BindableEvent'),
        ColorChanged = Instance.new('BindableEvent'),
        Destroyed = Instance.new('BindableEvent'),
    },

    Color = Color3.fromRGB(150, 0, 240),
};

function GuiLibrary:clean(obj)
    table.insert(self.__cleanup, obj)
end

local coreGui = cloneref(game:GetService('CoreGui'));
local textService = cloneref(game:GetService('TextService'));

local ScreenGui = Instance.new('ScreenGui');
ScreenGui.IgnoreGuiInset = true;
ScreenGui.ResetOnSpawn = false;
ScreenGui.Name = GuiLibrary.Name .. ' [' .. GuiLibrary.Version .. ']';
ScreenGui.Parent = coreGui;

GuiLibrary.Objects.Tab = {Tabs = {}};
GuiLibrary.Objects.Module = {Modules = {}};

function GuiLibrary.Objects.Tab.new(Name: string)
    local Frame = Instance.new('Frame');
    Frame.Size = UDim2.fromOffset(255, 55);
    Frame.Position = UDim2.fromOffset(20 + (262 * #GuiLibrary.Objects.Tab.Tabs), 27);
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35);
    Frame.Parent = ScreenGui;

    local Modules = Instance.new('Frame');
    Modules.Size = UDim2.fromScale(1, 0);
    Modules.Position = UDim2.fromScale(0, 1);
    Modules.BackgroundTransparency = 1;
    Modules.Parent = Frame;

    do
        local ModulesList = Instance.new('UIListLayout');
        ModulesList.SortOrder = Enum.SortOrder.LayoutOrder;
        ModulesList.Parent = Modules;

        local Title = Instance.new('TextLabel');
        Title.Size = UDim2.fromScale(1, 1);
        Title.Position = UDim2.fromOffset(7, 0);
        Title.BackgroundTransparency = 1;
        Title.Text = '';
        Title.TextSize = 23;
        Title.TextColor3 = Color3.fromRGB(200, 200, 200);
        Title.TextXAlignment = Enum.TextXAlignment.Left;
        Title.Font = Enum.Font.GothamBold;
        Title.Parent = Frame;

        local Line = Instance.new('Frame');
        Line.Size = UDim2.new(1, 0, 0, 5);
        Line.Position = UDim2.fromOffset(0, -5);
        Line.BackgroundColor3 = GuiLibrary.Color;
        Line.Parent = Frame;

        GuiLibrary:clean(GuiLibrary.Events.ColorChanged.Event:Connect(function(color: Color3)
            Line.BackgroundColor3 = color;
        end));
    end;

    local self = {
        Name = Name,
        Instances = {
            Main = Frame,
            Modules = Modules,
        },
        Toggle = function(self)
            self.Instances.Modules.Visible = not self.Instance.Modules.Visible;
        end,
    };

    GuiLibrary:clean(Frame.MouseButton2Down:Connect(function()
        self:Toggle();
    end));

    table.insert(GuiLibrary.Objects.Tab.Tabs, self);
    return self;
end;

GuiLibrary.Objects.Tab.new('Combat');
GuiLibrary.Objects.Tab.new('Combat');
GuiLibrary.Objects.Tab.new('Combat');
GuiLibrary.Objects.Tab.new('Combat');

getgenv().Astral = GuiLibrary;
return GuiLibrary;
