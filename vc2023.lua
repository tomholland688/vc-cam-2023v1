-- OLD VC UI & CAM | Delta (145x55)
local Players = game:GetService("Players")
local lp = Players.LocalPlayer

local UI_ID = "rbxassetid://99836934419570"

local function getParent()
    local ok, res = pcall(function()
        return (gethui and gethui()) or game:GetService("CoreGui")
    end)
    if ok and res then return res end
    return lp:WaitForChild("PlayerGui")
end

-- Hapus versi lama kalau dieksekusi ulang
local parent = getParent()
local old = parent:FindFirstChild("OldVC_UI")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "OldVC_UI"
gui.ResetOnSpawn = false
gui.Parent = parent

local bb = Instance.new("BillboardGui")
bb.Name = "OldVC_Billboard"
bb.Size = UDim2.fromOffset(145, 55)
bb.StudsOffset = Vector3.new(0, 2.2, 0)
bb.AlwaysOnTop = true
bb.ResetOnSpawn = false
bb.Parent = gui

local img = Instance.new("ImageLabel")
img.Size = UDim2.fromScale(1, 1)
img.BackgroundTransparency = 1
img.Image = UI_ID
img.ScaleType = Enum.ScaleType.Fit
img.Parent = bb

-- Ikut avatar, nempel lagi otomatis setelah reset
local function attach(char)
    local head = char:WaitForChild("Head", 10)
    if head then bb.Adornee = head end
end

if lp.Character then task.spawn(attach, lp.Character) end
lp.CharacterAdded:Connect(attach)
