--// Safe Load Rayfield (Fix Delta)
local success, Rayfield = pcall(function()
    return loadstring(game:HttpGet(
        "https://raw.githubusercontent.com/SiriusSoftwareLtd/Rayfield/main/source.lua"
    ))()
end)

if not success or not Rayfield then
    warn("Không thể load Rayfield")
    print(Rayfield)
    return
end

-- Services
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Workspace = game:GetService("Workspace")

-- State (không dùng _G để tránh lỗi)
local State = {
    GardenCheck = false
}

-- Character Safe
local function GetCharacter()
    return LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
end

local function GetRoot()
    local char = GetCharacter()
    if not char then return nil end
    return char:FindFirstChild("HumanoidRootPart")
end

-- Window
local Window = Rayfield:CreateWindow({
   Name = "🍓 RayZ Hub | Grow a Garden 2",
   LoadingTitle = "Made by khoidz",
   LoadingSubtitle = "Đang khởi chạy...",
   ConfigurationSaving = {
      Enabled = false,
      FolderName = "RayZHub"
   },
   KeySystem = false
})

-- Tab test để kiểm tra UI
local MainTab = Window:CreateTab("Main", 4483362458)

MainTab:CreateButton({
   Name = "Test UI",
   Callback = function()
      Rayfield:Notify({
         Title = "RayZ Hub",
         Content = "UI hoạt động!",
         Duration = 3
      })

      local root = GetRoot()
      if root then
          print("Character OK")
      else
          warn("Không tìm thấy HumanoidRootPart")
      end
   end
})

Rayfield:Notify({
   Title = "RayZ Hub",
   Content = "Đã load thành công!",
   Duration = 5
})