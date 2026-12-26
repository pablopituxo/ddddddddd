-- Sovereigns Spot Mapper 1.1 | standalone, no combat or forced teleport
local EXPECTED={"AGUMON","AIRDRAMON","ANGEMON","ANGEWOMON","ANKYLOMON","ANTYLAMON","ASTAMON","BAOHUCKMON","BARBAMONX","BEELZEMONX","BELPHEMONSLEEPMODE","BETAMON","BIRDRAMON","BLACKGARURUMON","BLACKGREYMON","BLACKMETALGREYMON","CHIRINMON","CRESCEMON","CYBERDRAMON","DEVIDRAMON","DOKUGUMON","DYNASMON","ELECMON","EXVEEMON","GABUMON","GALLANTMONX","GAOGAMON","GAOMON","GARGOMON","GARUDAMON","GATOMON","GIGASEADRAMON","GINRYUMON","GOMAMON","GRANDISKUWAGAMON","GRANKUWAGAMON","GRAPLEOMON","GROWLMON","GUILMON","GULFMON","HACKMON","HISYARYUMON","HOUOUMON","IKKAKUMON","IMPMON","KABUTERIMON","KODOKUGUMON","KUDAMON","LEKISMON","LEOMON","LEOPARDMONX","LOPMON","LUNAMON","MACHGAOGAMON","MAGNAANGEMON","MAGNADRAMON","MAGNAMONX","MEGADRAMON","MEGAKABUTERIMON","MEGASEADRAMON","MEGIDRAMONX","MEPHISTOMON","METALGARURUMONX","METALGREYMON","METALSEADRAMON","OPHANIMON","OURYUMON","PAILDRAMON","PORCUPAMON","RAPIDMON","REPPAMON","SEADRAMON","SERAPHIMON","SHADOWWEREGARURUMON","SHAKKOUMON","SILPHYMON","SLEIPMONX","STINGMON","STRIKEDRAMON","TENTOMON","TERRIERMON","TURUIEMON","VEEMON","WARGREYMONX","WEREGARURUMON","WIZARDMON","WORMMON","ZUDOMON"}
local P=game:GetService("Players").LocalPlayer
local PG=P:WaitForChild("PlayerGui")
local VIM
pcall(function() VIM=game:GetService("VirtualInputManager") end)
local expected={}
for _,k in ipairs(EXPECTED) do expected[k]=true end
local aliases={SPROUTMEADOWS="SILVERLAKE",WHISPERWOOD="SILENTFOREST",VERDANDI="VERDANDISERVER"}
local towns={
 {"VILLAGE OF BEGINNING","SILVERLAKE"},{"MOONHOWL HAMLET","SILENTFOREST"},
 {"LUNARIA LANDING","MIRRORLAKE"},{"PETALFALL VILLAGE","SAKURAVALE"},
 {"SANDSONG VILLAGE","SUNSCORCHDESERT"},{"HIVEWOOD VILLAGE","EMERALDJUNGLE"},
 {"CLOUDCREST VILLAGE","SKYREACHHIGHLANDS"},{"HEARTHFROST VILLAGE","FROSTVEIL"},
 {"CINDERFORGE VILLAGE","EMBERPEAKS"}
}
local regions={VERDANDISERVER=true,VERDANDIDEPTHS=true}
for _,v in ipairs(towns) do regions[v[2]]=true end
local function norm(s) return tostring(s or ""):gsub("<[^>]+>",""):upper():gsub("[^%w]","") end
local function regionKey(s) local k=norm(s);return aliases[k] or k end
local function flatDist(a,b) return math.sqrt((a.X-b.X)^2+(a.Z-b.Z)^2) end
local function world(p)
 if not p then return nil end
 if p.X>10000 and p.Z< -10000 and p.Y>900 then return "DG" end
 if p.X< -10500 and p.X> -22000 then return "VERDANDI" end
 if math.abs(p.X)<10000 and math.abs(p.Z)<10000 and p.Y<900 then return "BASE" end
end
local function regionOf(folder,p)
 local w=world(p);if w~="BASE" and w~="VERDANDI" then return nil end
 local v=folder.Parent;local found
 while v and v~=workspace do
  local k=regionKey(v.Name)
  if k:find("BOSS",1,true) or k:find("DUNGEON",1,true) or k:find("RAID",1,true) then return nil end
  if k=="VERDANDIDEPTHS" and w=="VERDANDI" then return k end
  if regions[k] and ((w=="BASE" and not k:find("VERDANDI",1,true)) or (w=="VERDANDI" and k=="VERDANDISERVER")) then found=found or k end
  v=v.Parent
 end
 return found or (w=="VERDANDI" and "VERDANDIUNKNOWN" or "BASEUNKNOWN")
end
local function mobName(m)
 local raw=norm(m:GetAttribute("Form") or m.Name)
 local nm=norm(m.Name)
 for _,s in ipairs({raw,nm}) do
  if expected[s] then return s end
  local wild=s:match("^WILD(.+)$")
  if wild and expected[wild] then return wild end
 end
 -- Extra species are kept separately, without claiming a farmable seal.
 return raw:gsub("^WILD","")
end
local old=PG:FindFirstChild("SovereignsSpotMapper")
if old then old:Destroy() end
local gui=Instance.new("ScreenGui",PG)
gui.Name="SovereignsSpotMapper";gui.ResetOnSpawn=false;gui.DisplayOrder=220
local frame=Instance.new("Frame",gui)
frame.AnchorPoint=Vector2.new(1,1);frame.Position=UDim2.new(1,-12,1,-12)
frame.Size=UDim2.fromOffset(286,123);frame.BackgroundColor3=Color3.fromRGB(19,20,35);frame.BorderSizePixel=0
Instance.new("UICorner",frame).CornerRadius=UDim.new(0,10)
local label=Instance.new("TextLabel",frame)
label.Position=UDim2.fromOffset(9,5);label.Size=UDim2.fromOffset(268,65)
label.BackgroundTransparency=1;label.Font=Enum.Font.GothamMedium;label.TextSize=13
label.TextColor3=Color3.fromRGB(236,240,251);label.TextWrapped=true
label.Text="SPOT MAPPER • Pause o Sovereigns e desligue Auto Skills.\nINICIAR para mapear."
local function button(title,x,w,color)
 local b=Instance.new("TextButton",frame)
 b.Position=UDim2.fromOffset(x,79);b.Size=UDim2.fromOffset(w,35)
 b.BackgroundColor3=color;b.TextColor3=Color3.fromRGB(245,248,253)
 b.Font=Enum.Font.GothamBold;b.TextSize=12;b.Text=title;b.BorderSizePixel=0
 Instance.new("UICorner",b).CornerRadius=UDim.new(0,7)
 return b
end
local start=button("INICIAR SCAN",9,128,Color3.fromRGB(23,128,87))
local copy=button("COPIAR LOG",145,132,Color3.fromRGB(58,67,111))
local running,busy=false,false
local spots,visits,events={},{},{}
local snapshots=0
local streamPending=false
local streamDisabled=false
local function note(s) events[#events+1]=tostring(s);print("[SPOT MAPPER] "..tostring(s)) end
local function root()
 local c=P.Character;return c and c:FindFirstChild("HumanoidRootPart")
end
local function pos() local r=root();return r and r.Position end
local function check() if not running or not gui.Parent then error("SCAN_CANCELADO",0) end end
local function waitFor(fn,t)
 local deadline=os.clock()+t
 repeat check();local v=fn();if v then return v end;task.wait(.12) until os.clock()>=deadline
end
local function totals()
 local seen,n,dense= {},0,0
 for k,byRegion in pairs(spots) do
  for region,list in pairs(byRegion) do
   if expected[k] and regions[region] and #list>0 then seen[k]=true end
   for _,s in ipairs(list) do n=n+1;if s.n>=4 then dense=dense+1 end end
  end
 end
 local found=0;for _ in pairs(seen) do found=found+1 end
 return found,n,dense,seen
end
local function display(msg)
 local f,n,d=totals()
 label.Text=string.format("%s\n%d/%d seals | %d spots | %d com 4+",msg,f,#EXPECTED,n,d)
end
-- The F radius is a mapping estimate, not a claim about the game's hitbox.
-- Every score uses actual simultaneous model positions. Output includes radius
-- needed to hit all members, so the main bot can validate the safe range.
local GROUP_RADIUS=45
local function chooseGroup(points)
 local best
 local function consider(x,y,z)
  local members,n,far,sum,ys={},0,0,0,0
  for i,p in ipairs(points) do
   local d2=(p.X-x)^2+(p.Z-z)^2
   if d2<=GROUP_RADIUS^2 and math.abs(p.Y-y)<=14 then
    n=n+1;members[i]=true;far=math.max(far,d2);sum=sum+d2;ys=ys+p.Y
   end
  end
  if n>0 and (not best or n>best.n or (n==best.n and (far<best.far-0.01 or (math.abs(far-best.far)<=.01 and sum<best.sum)))) then
   best={p=Vector3.new(x,ys/n,z),n=n,far=far,sum=sum,members=members}
  end
 end
 -- A minimum enclosing circle is determined by one, two, or three points.
 -- Restrict pair/triple candidates to local neighbours to keep mobile cost bounded.
 for _,a in ipairs(points) do
  consider(a.X,a.Y,a.Z)
  local near={}
  for _,b in ipairs(points) do
   if b~=a and flatDist(a,b)<=GROUP_RADIUS*2 and math.abs(a.Y-b.Y)<=14 then near[#near+1]=b end
  end
  table.sort(near,function(b,c)return flatDist(a,b)<flatDist(a,c)end)
  for i=1,math.min(12,#near) do
   local b=near[i]
   consider((a.X+b.X)/2,(a.Y+b.Y)/2,(a.Z+b.Z)/2)
   for j=i+1,math.min(12,#near) do
    local c=near[j]
    local bx,bz=b.X-a.X,b.Z-a.Z
    local cx,cz=c.X-a.X,c.Z-a.Z
    local det=2*(bx*cz-bz*cx)
    if math.abs(det)>.01 then
     local b2,c2=bx*bx+bz*bz,cx*cx+cz*cz
     local x=a.X+(cz*b2-bz*c2)/det
     local z=a.Z+(bx*c2-cx*b2)/det
     if (x-a.X)^2+(z-a.Z)^2<=GROUP_RADIUS^2 then consider(x,(a.Y+b.Y+c.Y)/3,z) end
    end
   end
  end
 end
 return best
end
local function splitGroups(points)
 local out={}
 while #points>0 do
  local b=chooseGroup(points)
  if not b then break end
  out[#out+1]={p=b.p,n=b.n,radius=math.sqrt(b.far)}
  local left={}
  for i,p in ipairs(points) do if not b.members[i] then left[#left+1]=p end end
  points=left
 end
 return out
end
local function floorCenter(p,excluded)
 local ok,hit=pcall(function()
  local params=RaycastParams.new()
  params.FilterType=Enum.RaycastFilterType.Exclude
  params.FilterDescendantsInstances=excluded
  params.RespectCanCollide=true
  return workspace:Raycast(p+Vector3.new(0,3,0),Vector3.new(0,-25,0),params)
 end)
 if ok and hit and hit.Normal.Y>=.55 and math.abs(hit.Position.Y-p.Y)<=14 then
  return Vector3.new(p.X,hit.Position.Y,p.Z),true
 end
 return p,false
end
local function record(k,r,p,n,radius,floor)
 local byRegion=spots[k] or {};spots[k]=byRegion
 local list=byRegion[r] or {};byRegion[r]=list
 local best={p=p,n=n,radius=radius,floor=floor}
 local function better(a,b)
  return a.n>b.n or (a.n==b.n and ((a.floor and not b.floor) or (a.floor==b.floor and a.radius<b.radius)))
 end
 -- Merge repeated observations of the same neighbourhood without ever
 -- summing mob counts from different frames or respawn waves.
 for i=#list,1,-1 do
  local old=list[i]
  if flatDist(p,old.p)<=45 and math.abs(p.Y-old.p.Y)<=18 then
   if better(old,best) then best=old end
   table.remove(list,i)
  end
 end
 list[#list+1]=best
end
local function snapshot()
 check()
 local groups={}
 local excluded=P.Character and {P.Character} or {}
 for _,folder in ipairs(workspace:GetDescendants()) do
  if folder.Name=="WildDigimon" and (folder:IsA("Folder") or folder:IsA("Model")) then
   excluded[#excluded+1]=folder
   for _,m in ipairs(folder:GetChildren()) do
    if m:IsA("Model") and tonumber(m:GetAttribute("MobLevel")) and not m:GetAttribute("Dead")
     and not m:GetAttribute("Boss") and not m:GetAttribute("IsBoss") and not m:GetAttribute("WorldBoss") then
     local h=m:FindFirstChildOfClass("Humanoid")
     if h and h.Health>0 and m.Parent then
      local ok,p=pcall(function() return m:GetPivot().Position end)
      if ok and p then
       local r=regionOf(folder,p);local k=mobName(m)
       if r and k~="" then
        local id=k.."@"..r
        local g=groups[id] or {key=k,region=r,points={}};groups[id]=g;g.points[#g.points+1]=p
       end
      end
     end
    end
   end
  end
 end
 for _,g in pairs(groups) do
  for _,sp in ipairs(splitGroups(g.points)) do
   local center,confirmed=floorCenter(sp.p,excluded)
   record(g.key,g.region,center,sp.n,sp.radius,confirmed)
  end
 end
 snapshots=snapshots+1
end
local function burst(name,n)
 for _=1,n or 3 do
  snapshot();display(name);task.wait(.65);check()
 end
end
local function vis(v)
 while v and v~=PG do
  if v:IsA("GuiObject") and not v.Visible then return false end
  if v:IsA("LayerCollector") and not v.Enabled then return false end
  v=v.Parent
 end
 return v==PG
end
local function buttonOf(v)
 while v and v~=PG do if v:IsA("GuiButton") and vis(v) then return v end;v=v.Parent end
end
local function findButton(scope,name)
 if not scope then return nil end
 local k=norm(name)
 for _,v in ipairs(scope:GetDescendants()) do
  if vis(v) then
   if v:IsA("GuiButton") and norm(v.Name)==k then return v end
   if (v:IsA("TextLabel") or v:IsA("TextButton")) and norm(v.Text)==k then
    local b=buttonOf(v);if b then return b end
   end
  end
 end
end
local function click(b,method)
 if not b or not vis(b) then return false end
 if type(firesignal)=="function" and method~=3 then
  local ok=pcall(function()
   if method==2 then firesignal(b.MouseButton1Click) else firesignal(b.Activated,nil,1) end
  end)
  if ok then return true end
 end
 if VIM then return pcall(function()
  local p=b.AbsolutePosition+b.AbsoluteSize/2
  local sg=b:FindFirstAncestorOfClass("ScreenGui")
  if sg and not sg.IgnoreGuiInset then p=p+game:GetService("GuiService"):GetGuiInset() end
  VIM:SendMouseButtonEvent(p.X,p.Y,0,true,game,0);task.wait(.08)
  VIM:SendMouseButtonEvent(p.X,p.Y,0,false,game,0)
 end) end
 return false
end
local function mapUI() local w=PG:FindFirstChild("WorldUI");return w and w:FindFirstChild("Map") end
local function mapReady() local m=mapUI();return m and vis(m) and m end
local function closeMap()
 local m=mapReady()
 if m then
  local b=findButton(m,"X") or findButton(m,"Close")
  if b then click(b,1);task.wait(.2) end
 end
end
local function openMap()
 if mapReady() then return mapReady() end
 local hub=PG:FindFirstChild("DigiviceHub")
 for method=1,3 do
  check()
  local b=findButton(hub,"Map")
  if b and click(b,method) and waitFor(mapReady,1.6) then return mapReady() end
 end
 if VIM then pcall(function()VIM:SendKeyEvent(true,Enum.KeyCode.M,false,game);VIM:SendKeyEvent(false,Enum.KeyCode.M,false,game)end) end
 return waitFor(mapReady,2)
end
local function rowGo(m,title)
 local places=m and m:FindFirstChild("Places")
 local list=places and places:FindFirstChild("List")
 if not list then return nil end
 for _,row in ipairs(list:GetChildren()) do
  for _,v in ipairs(row:GetDescendants()) do
   if (v:IsA("TextLabel") or v:IsA("TextButton")) and norm(v.Text)==norm(title) and vis(v) then
    local b=row:FindFirstChild("Go",true) or findButton(row,"GO")
    if b and b:IsA("GuiButton") and vis(b) then return b end
   end
  end
 end
end
local lastGo=-100
local function go(tab,title)
 for method=1,3 do
  check()
  local m=openMap()
  if not m then return false,"mapa nao abriu" end
  local b=rowGo(m,title)
  if not b then
   local t=findButton(m,tab)
   if t then click(t,method);b=waitFor(function() return rowGo(mapReady(),title) end,3) end
  end
  if not b then closeMap();return false,"GO nao encontrado" end
  while os.clock()-lastGo<4.5 do check();task.wait(.15) end
  local before=pos()
  if not before then return false,"sem personagem" end
  lastGo=os.clock()
  click(b,method)
  local arrived=waitFor(function()
   local p=pos();return p and world(p)==world(before) and flatDist(p,before)>45
  end,5)
  closeMap()
  if arrived then task.wait(.65);return true end
 end
 return false,"sem deslocamento confirmado (ja perto ou bloqueado)"
end
-- Request streaming only; never assign CFrame or teleport the player to probes.
local function streamAt(q)
 if streamDisabled or streamPending then return false end
 streamPending=true
 local done,ok=false,false
 task.spawn(function()
  ok=pcall(function() P:RequestStreamAroundAsync(q,2) end)
  done=true;streamPending=false
 end)
 waitFor(function()return done end,3)
 if not done or not ok then streamDisabled=true;note("Streaming sob demanda indisponivel; usando apenas regioes visitadas.") end
 return done and ok
end
local function survey(title)
 burst(title,3)
 local p=pos();if not p then return end
 local enabled=true
 pcall(function() enabled=workspace.StreamingEnabled end)
 if not enabled or streamDisabled then return end
 -- Bounded probes cover the area around an actual travel landing.
 for i=0,11 do
  check()
  local a=i<8 and i*math.pi/4 or (i-8)*math.pi/2
  local radius=i>=8 and 1400 or (i%2==0 and 450 or 850)
  local q=p+Vector3.new(math.cos(a)*radius,0,math.sin(a)*radius)
  if not streamAt(q) then break end
  burst(title.." • setor "..(i+1).."/12",2)
 end
end
local function visit(tab,title)
 display("Viajando: "..title)
 local ok,why=go(tab,title)
 visits[#visits+1]=title.." | "..(ok and "GO CONFIRMADO" or tostring(why))
 if not ok then note(title..": "..tostring(why));burst(title.." • leitura local",2);return false end
 survey(title);return true
end
local function walk(point,tolerance,timeout)
 local c=P.Character;local h=c and c:FindFirstChildOfClass("Humanoid")
 if not h then return false end
 local deadline=os.clock()+timeout
 repeat
  check()
  local p=pos();if not p or h.Health<=0 then return false end
  if flatDist(p,point)<=tolerance and math.abs(p.Y-point.Y)<=18 then h:MoveTo(p);return true end
  h:MoveTo(point)
  task.wait(.3)
 until os.clock()>=deadline
 local p=pos();if p then h:MoveTo(p) end
 return false
end
local function stopWalk()
 local c=P.Character;local h=c and c:FindFirstChildOfClass("Humanoid")
 local p=pos();if h and p then h:MoveTo(p) end
end
local function gate(name)
 local g=workspace:FindFirstChild("VerdandiGates")
 g=g and g:FindFirstChild(name)
 return g and g:FindFirstChildWhichIsA("ProximityPrompt",true)
end
local function gatePos(pr)
 local v=pr and pr.Parent
 if not v then return end
 if v:IsA("Attachment") then return v.WorldPosition end
 if v:IsA("BasePart") then return v.Position end
 if v:IsA("Model") then return v:GetPivot().Position end
end
local function useGate(name,want)
 local pr=waitFor(function()return gate(name)end,10)
 if not pr or not pr.Enabled then return false end
 local q=gatePos(pr)
 if not q or not walk(q,math.max(2,math.min(8,pr.MaxActivationDistance-2)),25) then return false end
 if not pos() or (pos()-q).Magnitude>pr.MaxActivationDistance then return false end
 if type(fireproximityprompt)=="function" then pcall(fireproximityprompt,pr)
 else pcall(function()pr:InputHoldBegin();task.wait(pr.HoldDuration+.1);pr:InputHoldEnd()end) end
 return not not waitFor(function()return world(pos())==want end,12)
end
local function changeWorld(want)
 if world(pos())==want then return true end
 if want=="VERDANDI" and world(pos())=="BASE" then
  local spawn=Vector3.new(201.17,36.34,3827.60)
  if not pos() or flatDist(pos(),spawn)>35 then go("TOWNS","VILLAGE OF BEGINNING") end
  if not pos() or flatDist(pos(),spawn)>45 then return false end
  display("Caminho para Verdandi")
  for _,q in ipairs({Vector3.new(222.21,38.18,3987.99),Vector3.new(381.55,37.14,3973.13)}) do
   if not walk(q,5,30) then return false end
  end
  return useGate("HomeGate","VERDANDI")
 elseif want=="BASE" and world(pos())=="VERDANDI" then
  go("CAMP","ARK CAMP")
  return useGate("CampGate","BASE")
 end
 return false
end
local function scanWorld(w)
 if world(pos())~=w and not changeWorld(w) then
  note("Mundo "..w.." nao confirmado. Entre manualmente e rode novamente.");return false
 end
 survey("Entrada "..w)
 if w=="BASE" then
  for _,v in ipairs(towns) do visit("TOWNS",v[1]) end
  for _,q in ipairs({Vector3.new(1972.36,169.95,-3038.17),Vector3.new(2193.70,128.02,-3184.41)}) do
   if streamAt(q) then burst("Magma Tube",2) end
  end
 else
  visit("CAMP","ARK CAMP")
  for _,title in ipairs({"CINDER RIFT","SHATTERED SPIRES","KNIGHT'S SUMMIT","VERDANDI DEPTHS"}) do visit("AREAS",title) end
 end
 return true
end
local function report()
 local f,n,d,seen=totals()
 local out={"=== SOVEREIGNS SPOT MAPPER V1.1 ===",string.format("SEALS=%d/%d | SPOTS=%d | DENSOS_4+=%d | SNAPSHOTS=%d",f,#EXPECTED,n,d,snapshots),"FORMAT=SPOT | DIGIMON | REGIAO | X | Y | Z | VIVOS | RAIO_NECESSARIO | PISO | SEAL/EXTRA","COBERTURA=OBSERVADA; raio de agrupamento estimado 45 studs; RAIO_NECESSARIO e a distancia XZ ao mob mais distante; nao e alcance F confirmado"}
 local lines={}
 for k,byRegion in pairs(spots) do
  for r,list in pairs(byRegion) do
   for _,s in ipairs(list) do
    lines[#lines+1]=string.format("SPOT | %s | %s | %.2f | %.2f | %.2f | %d | %.2f | %s | %s",k,r,s.p.X,s.p.Y,s.p.Z,s.n,s.radius,s.floor and "PISO_OK" or "SEM_PISO",expected[k] and "SEAL" or "EXTRA")
   end
  end
 end
 table.sort(lines);for _,s in ipairs(lines) do out[#out+1]=s end
 local missing={}
 for _,k in ipairs(EXPECTED) do if not seen[k] then missing[#missing+1]=k end end
 table.sort(missing);out[#out+1]="FALTAM | "..table.concat(missing,", ")
 for _,v in ipairs(visits) do out[#out+1]="VISITA | "..v end
 for _,v in ipairs(events) do out[#out+1]="INFO | "..v end
 return table.concat(out,"\n")
end
local function save()
 local data=report()
 if type(writefile)=="function" then pcall(writefile,"Sovereigns_SpotMapper_Centros.txt",data) end
 return data
end
copy.Activated:Connect(function()
 local data=save()
 local ok=type(setclipboard)=="function" and pcall(setclipboard,data)
 display(ok and "Log copiado • cole no chat" or "Clipboard indisponivel • arquivo/console")
 if not ok then print(data) end
end)
start.Activated:Connect(function()
 if busy then running=false;stopWalk();display("Parando; salvando parcial");return end
 busy=true;running=true;streamDisabled=false;start.Text="PARAR SCAN"
 task.spawn(function()
  local ok,err=pcall(function()
   burst("Leitura inicial de todos os mobs",4)
   local w=world(pos())
   if w=="DG" then note("Saia da dungeon para mapear os mundos.");return end
   if w=="VERDANDI" then scanWorld("VERDANDI");scanWorld("BASE")
   else scanWorld("BASE");scanWorld("VERDANDI") end
  end)
  stopWalk();running=false;busy=false;start.Text="INICIAR SCAN"
  if not ok and tostring(err)~="SCAN_CANCELADO" then note(err) end
  save();display(ok and "Scan finalizado • copie o log" or "Scan interrompido • copie o log")
 end)
end)
