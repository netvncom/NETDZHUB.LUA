-- 1. Gọi thư viện giao diện (Orion Library)
local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/shlexware/Orion/main/source')))()

-- 2. Tạo cửa sổ chính với tên của bạn
local Window = OrionLib:MakeWindow({
    Name = "NETDZ HUB 🚀", 
    HidePremium = false, 
    SaveConfig = true, 
    ConfigFolder = "NetdzHubConfig"
})

-- 3. Tạo các Tab chức năng
local Tab1 = Window:MakeTab({
    Name = "Tính năng chính",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

-- 4. Thêm nút bấm (Button) bên trong Tab
Tab1:AddButton({
    Name = "Bật Auto Farm (Ví dụ)",
    Callback = function()
        print("Đang kích hoạt Auto Farm cho NETDZ HUB...")
        -- Đoạn code hack/cheat thực tế của bạn sẽ nằm ở đây
    end    
})

Tab1:AddToggle({
    Name = "Siêu nhảy (Infinite Jump)",
    Default = false,
    Callback = function(Value)
        _G.InfJump = Value
        game:GetService("UserInputService").JumpRequest:Connect(function()
            if _G.InfJump then
                game:GetService("Players").LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState("Jumping")
            end
        end)
    end
})

-- Khởi tạo Hub
OrionLib:Init()
