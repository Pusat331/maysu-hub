local p=game:GetService("Players").LocalPlayer
local RS=game:GetService("ReplicatedStorage")
local TS=game:GetService("TweenService")
local UIS=game:GetService("UserInputService")
local cfg={farm=false,skip=false,afk=false,upgrade=false,redeem=false}
local function inv(n) pcall(function() local e=RS:FindFirstChild("endpoints") if not e then return end local c=e:FindFirstChild("client_to_server") if not c then return end local r=c:FindFirstChild(n) if not r then return end if r:IsA("RemoteFunction") then r:InvokeServer() else r:FireServer() end end) end
pcall(function() game:GetService("CoreGui"):FindFirstChild("MH"):Destroy() end)
pcall(function() p.PlayerGui:FindFirstChild("MH"):Destroy() end)
local sg=Instance.new("ScreenGui") sg.Name="MH" sg.ResetOnSpawn=false sg.DisplayOrder=999
local ok=pcall(function() sg.Parent=game:GetService("CoreGui") end) if not ok then sg.Parent=p.PlayerGui end
local win=Instance.new("Frame") win.Size=UDim2.new(0,520,0,340) win.Position=UDim2.new(0,30,0,30) win.BackgroundColor3=Color3.fromRGB(28,28,32) win.BorderSizePixel=0 win.ClipsDescendants=true win.Parent=sg
Instance.new("UICorner",win).CornerRadius=UDim.new(0,8)
local bar=Instance.new("Frame") bar.Size=UDim2.new(1,0,0,34) bar.BackgroundColor3=Color3.fromRGB(20,20,24) bar.BorderSizePixel=0 bar.Parent=win
local ttl=Instance.new("TextLabel") ttl.Text="MAYSU HUB" ttl.Font=Enum.Font.GothamBold ttl.TextSize=12 ttl.TextColor3=Color3.fromRGB(220,60,60) ttl.BackgroundTransparency=1 ttl.Position=UDim2.new(0,12,0,0) ttl.Size=UDim2.new(0,100,1,0) ttl.TextXAlignment=Enum.TextXAlignment.Left ttl.Parent=bar
local sub=Instance.new("TextLabel") sub.Text="Anime Crusaders X" sub.Font=Enum.Font.Gotham sub.TextSize=10 sub.TextColor3=Color3.fromRGB(90,90,110) sub.BackgroundTransparency=1 sub.Position=UDim2.new(0,118,0,0) sub.Size=UDim2.new(0,160,1,0) sub.TextXAlignment=Enum.TextXAlignment.Left sub.Parent=bar
local xb=Instance.new("TextButton") xb.Text="✕" xb.Font=Enum.Font.GothamBold xb.TextSize=12 xb.TextColor3=Color3.fromRGB(100,100,120) xb.BackgroundTransparency=1 xb.Size=UDim2.new(0,34,1,0) xb.Position=UDim2.new(1,-34,0,0) xb.Parent=bar xb.MouseButton1Click:Connect(function() win.Visible=false end)
local dr,ds,wp=false,nil,nil
bar.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dr=true ds=i.Position wp=win.Position end end)
bar.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dr=false end end)
UIS.InputChanged:Connect(function(i) if dr and(i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then local d=i.Position-ds win.Position=UDim2.new(wp.X.Scale,wp.X.Offset+d.X,wp.Y.Scale,wp.Y.Offset+d.Y) end end)
local SB=120
local sb=Instance.new("Frame") sb.Size=UDim2.new(0,SB,1,-34) sb.Position=UDim2.new(0,0,0,34) sb.BackgroundColor3=Color3.fromRGB(20,20,24) sb.BorderSizePixel=0 sb.Parent=win
local sd=Instance.new("Frame") sd.Size=UDim2.new(0,1,1,0) sd.Position=UDim2.new(1,0,0,0) sd.BackgroundColor3=Color3.fromRGB(40,40,50) sd.BorderSizePixel=0 sd.Parent=sb
local ct=Instance.new("Frame") ct.Size=UDim2.new(1,-SB,1,-34) ct.Position=UDim2.new(0,SB,0,34) ct.BackgroundColor3=Color3.fromRGB(28,28,32) ct.BorderSizePixel=0 ct.Parent=win
local pages={} local tbs={}
local function sw(k) for n,pg in pairs(pages) do pg.Visible=(n==k) end for n,tb in pairs(tbs) do local on=(n==k) tb.BackgroundTransparency=on and 0 or 1 tb.BackgroundColor3=Color3.fromRGB(32,32,38) tb.TextColor3=on and Color3.fromRGB(220,220,235) or Color3.fromRGB(90,90,110) local id=tb:FindFirstChild("I") if id then id.Visible=on end end end
for i,nm in ipairs({"Farm","Units","Rewards","Settings"}) do
	local tb=Instance.new("TextButton") tb.Size=UDim2.new(1,0,0,36) tb.Position=UDim2.new(0,0,0,(i-1)*36+8) tb.Text="  "..nm tb.Font=Enum.Font.GothamMedium tb.TextSize=12 tb.TextColor3=Color3.fromRGB(90,90,110) tb.BackgroundColor3=Color3.fromRGB(32,32,38) tb.BackgroundTransparency=1 tb.BorderSizePixel=0 tb.TextXAlignment=Enum.TextXAlignment.Left tb.Parent=sb
	local id=Instance.new("Frame") id.Name="I" id.Size=UDim2.new(0,3,0,18) id.Position=UDim2.new(0,0,0.5,-9) id.BackgroundColor3=Color3.fromRGB(220,50,50) id.BorderSizePixel=0 id.Visible=false id.Parent=tb
	tb.MouseButton1Click:Connect(function() sw(nm) end) tbs[nm]=tb
	local pg=Instance.new("ScrollingFrame") pg.Name=nm pg.Size=UDim2.new(1,0,1,0) pg.BackgroundTransparency=1 pg.BorderSizePixel=0 pg.ScrollBarThickness=3 pg.ScrollBarImageColor3=Color3.fromRGB(80,80,100) pg.CanvasSize=UDim2.new(0,0,0,500) pg.ScrollingDirection=Enum.ScrollingDirection.Y pg.Visible=false pg.Parent=ct
	local ll=Instance.new("UIListLayout") ll.FillDirection=Enum.FillDirection.Vertical ll.Padding=UDim.new(0,0) ll.SortOrder=Enum.SortOrder.LayoutOrder ll.Parent=pg
	local lp=Instance.new("UIPadding") lp.PaddingTop=UDim.new(0,6) lp.PaddingLeft=UDim.new(0,8) lp.PaddingRight=UDim.new(0,8) lp.Parent=pg
	pages[nm]=pg
end
local lo=0
local function sec(pr,tx) lo=lo+1 local f=Instance.new("Frame") f.BackgroundColor3=Color3.fromRGB(33,33,40) f.Size=UDim2.new(1,0,0,22) f.LayoutOrder=lo f.BorderSizePixel=0 f.Parent=pr local t=Instance.new("TextLabel") t.Text=tx t.Font=Enum.Font.GothamBold t.TextSize=10 t.TextColor3=Color3.fromRGB(150,150,170) t.BackgroundTransparency=1 t.Size=UDim2.new(1,-8,1,0) t.Position=UDim2.new(0,8,0,0) t.TextXAlignment=Enum.TextXAlignment.Left t.Parent=f end
local function tog(pr,key,lbl) lo=lo+1
	local row=Instance.new("Frame") row.BackgroundTransparency=1 row.Size=UDim2.new(1,0,0,32) row.LayoutOrder=lo row.Parent=pr
	local dv=Instance.new("Frame") dv.Size=UDim2.new(1,0,0,1) dv.Position=UDim2.new(0,0,1,-1) dv.BackgroundColor3=Color3.fromRGB(36,36,44) dv.BorderSizePixel=0 dv.Parent=row
	local lb=Instance.new("TextLabel") lb.Text=lbl lb.Font=Enum.Font.GothamMedium lb.TextSize=11 lb.TextColor3=Color3.fromRGB(185,185,210) lb.BackgroundTransparency=1 lb.Position=UDim2.new(0,8,0,0) lb.Size=UDim2.new(1,-55,1,0) lb.TextXAlignment=Enum.TextXAlignment.Left lb.Parent=row
	local pl=Instance.new("Frame") pl.Size=UDim2.new(0,36,0,18) pl.Position=UDim2.new(1,-44,0.5,-9) pl.BackgroundColor3=Color3.fromRGB(50,50,62) pl.BorderSizePixel=0 pl.Parent=row
	Instance.new("UICorner",pl).CornerRadius=UDim.new(0,9)
	local th=Instance.new("Frame") th.Size=UDim2.new(0,14,0,14) th.Position=UDim2.new(0,2,0.5,-7) th.BackgroundColor3=Color3.fromRGB(190,190,210) th.BorderSizePixel=0 th.Parent=pl
	Instance.new("UICorner",th).CornerRadius=UDim.new(0,7)
	local ht=Instance.new("TextButton") ht.Size=UDim2.new(1,0,1,0) ht.BackgroundTransparency=1 ht.Text="" ht.Parent=row
	ht.MouseButton1Click:Connect(function() cfg[key]=not cfg[key] local on=cfg[key] TS:Create(pl,TweenInfo.new(0.15),{BackgroundColor3=on and Color3.fromRGB(200,45,45) or Color3.fromRGB(50,50,62)}):Play() TS:Create(th,TweenInfo.new(0.15),{Position=on and UDim2.new(1,-16,0.5,-7) or UDim2.new(0,2,0.5,-7)}):Play() end)
end
local function btn(pr,tx,fn) lo=lo+1 local b=Instance.new("TextButton") b.Text=tx b.Font=Enum.Font.GothamBold b.TextSize=11 b.TextColor3=Color3.fromRGB(215,215,230) b.BackgroundColor3=Color3.fromRGB(38,38,48) b.Size=UDim2.new(1,0,0,30) b.LayoutOrder=lo b.AutoButtonColor=false b.BorderSizePixel=0 b.Parent=pr Instance.new("UICorner",b).CornerRadius=UDim.new(0,5) b.MouseButton1Click:Connect(fn) b.MouseEnter:Connect(function() b.BackgroundColor3=Color3.fromRGB(50,50,62) end) b.MouseLeave:Connect(function() b.BackgroundColor3=Color3.fromRGB(38,38,48) end) end
local fp=pages["Farm"] lo=0 sec(fp,"Oyun") tog(fp,"farm","Auto Farm") tog(fp,"skip","Skip Wave Vote") sec(fp,"Koruma") tog(fp,"afk","Anti-AFK")
local up=pages["Units"] lo=0 sec(up,"Yonetim") tog(up,"upgrade","Auto Upgrade") btn(up,"Hepsini Yukselt",function() pcall(function() local u=workspace:FindFirstChild("_UNITS") if u then for _,v in ipairs(u:GetChildren()) do inv("upgrade_unit_ingame") task.wait(0.1) end end end) end)
local rp=pages["Rewards"] lo=0 sec(rp,"Otomatik") tog(rp,"redeem","Auto Redeem") sec(rp,"Manuel") btn(rp,"Tum Odulleri Al",function() task.spawn(function() for _,n in ipairs({"claim_daily_reward","redeem_all_quests","claim_battlepass_rewards","events_claim","claim_all_index","ClaimMilestone","claim_free_rewards","login_rewards_claim"}) do inv(n) task.wait(0.2) end end) end) btn(rp,"Gunluk Odul",function() inv("claim_daily_reward") inv("login_rewards_claim") end)
local sp=pages["Settings"] lo=0 sec(sp,"Bilgi")
local function ir(pr,l,r) lo=lo+1 local row=Instance.new("Frame") row.BackgroundTransparency=1 row.Size=UDim2.new(1,0,0,26) row.LayoutOrder=lo row.Parent=pr local lt=Instance.new("TextLabel") lt.Text=l lt.Font=Enum.Font.Gotham lt.TextSize=11 lt.TextColor3=Color3.fromRGB(90,90,110) lt.BackgroundTransparency=1 lt.Size=UDim2.new(0.5,0,1,0) lt.Position=UDim2.new(0,8,0,0) lt.TextXAlignment=Enum.TextXAlignment.Left lt.Parent=row local rt=Instance.new("TextLabel") rt.Text=r rt.Font=Enum.Font.GothamBold rt.TextSize=11 rt.TextColor3=Color3.fromRGB(185,185,210) rt.BackgroundTransparency=1 rt.Size=UDim2.new(0.5,-8,1,0) rt.Position=UDim2.new(0.5,0,0,0) rt.TextXAlignment=Enum.TextXAlignment.Right rt.Parent=row end
ir(sp,"Versiyon","PRO v5") ir(sp,"Oyun","Anime Crusaders X") ir(sp,"Oyuncu",p.Name) ir(sp,"Toggle","RightCtrl")
sec(sp,"Islemler") btn(sp,"Kapat",function() win.Visible=false end)
UIS.InputBegan:Connect(function(i,gp) if gp then return end if i.KeyCode==Enum.KeyCode.RightControl then win.Visible=not win.Visible end end)
sw("Farm")
task.spawn(function() while task.wait(5) do if cfg.upgrade then pcall(function() local u=workspace:FindFirstChild("_UNITS") if u then for _,v in ipairs(u:GetChildren()) do inv("upgrade_unit_ingame") task.wait(0.1) end end end) end end end)
task.spawn(function() while task.wait(60) do if cfg.afk then pcall(function() local V=game:GetService("VirtualUser") V:CaptureController() V:ClickButton2(Vector2.new(0,0)) end) end end end)
task.spawn(function() while task.wait(30) do if cfg.redeem then inv("redeem_all_quests") inv("claim_daily_reward") end end end)
pcall(function() local e=RS:FindFirstChild("endpoints") if e then local s=e:FindFirstChild("server_to_client") if s then local gf=s:FindFirstChild("game_finished") if gf then gf.OnClientEvent:Connect(function() task.wait(2) if cfg.farm then inv("request_start_game") end if cfg.redeem then inv("redeem_all_quests") inv("claim_daily_reward") end end) end local ws=s:FindFirstChild("wave_started") if ws then ws.OnClientEvent:Connect(function() if cfg.skip then task.wait(0.5) inv("vote_wave_skip") end end) end end end end)
pcall(function() game:GetService("StarterGui"):SetCore("SendNotification",{Title="Maysu Hub",Text="Aktif! RCtrl=gizle",Duration=4}) end)
