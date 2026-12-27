-- Sovereigns WILD Marker Diagnostic v1.3 | select WILD cards; no GO or movement
local EXPECTED={"AGUMON","AIRDRAMON","ANGEMON","ANGEWOMON","ANKYLOMON","ANTYLAMON","ASTAMON","BAOHUCKMON","BARBAMONX","BEELZEMONX","BELPHEMONSLEEPMODE","BETAMON","BIRDRAMON","BLACKGARURUMON","BLACKGREYMON","BLACKMETALGREYMON","CHIRINMON","CRESCEMON","CYBERDRAMON","DEVIDRAMON","DOKUGUMON","DYNASMON","ELECMON","EXVEEMON","GABUMON","GALLANTMONX","GAOGAMON","GAOMON","GARGOMON","GARUDAMON","GATOMON","GIGASEADRAMON","GINRYUMON","GOMAMON","GRANDISKUWAGAMON","GRANKUWAGAMON","GRAPLEOMON","GROWLMON","GUILMON","GULFMON","HACKMON","HISYARYUMON","HOUOUMON","IKKAKUMON","IMPMON","KABUTERIMON","KODOKUGUMON","KUDAMON","LEKISMON","LEOMON","LEOPARDMONX","LOPMON","LUNAMON","MACHGAOGAMON","MAGNAANGEMON","MAGNADRAMON","MAGNAMONX","MEGADRAMON","MEGAKABUTERIMON","MEGASEADRAMON","MEGIDRAMONX","MEPHISTOMON","METALGARURUMONX","METALGREYMON","METALSEADRAMON","OPHANIMON","OURYUMON","PAILDRAMON","PORCUPAMON","RAPIDMON","REPPAMON","SEADRAMON","SERAPHIMON","SHADOWWEREGARURUMON","SHAKKOUMON","SILPHYMON","SLEIPMONX","STINGMON","STRIKEDRAMON","TENTOMON","TERRIERMON","TURUIEMON","VEEMON","WARGREYMONX","WEREGARURUMON","WIZARDMON","WORMMON","ZUDOMON"}
local P=game:GetService("Players").LocalPlayer
local PG=P:WaitForChild("PlayerGui")
local VIM
pcall(function() VIM=game:GetService("VirtualInputManager") end)
local known={}
for _,k in ipairs(EXPECTED) do known[k]=true end
local function clean(s)
 return type(s)=="string" and s:gsub("<[^>]+>",""):gsub("[\r\n]+"," "):upper() or ""
end
local function norm(s) return clean(s):gsub("[^%w]","") end
local function visible(v)
 while v and v~=PG do
  if v:IsA("GuiObject") and not v.Visible then return false end
  if v:IsA("LayerCollector") and not v.Enabled then return false end
  v=v.Parent
 end
 return v==PG
end
local function getMap()
 local w=PG:FindFirstChild("WorldUI")
 local m=w and w:FindFirstChild("Map")
 if not m or not visible(m) then return end
 local p=m:FindFirstChild("Places")
 local list=p and p:FindFirstChild("List")
 local canvas=m:FindFirstChild("Canvas")
 if list and canvas then return m,list,canvas end
end
local function rowInfo(row)
 if not row:IsA("GuiObject") or not visible(row) then return end
 local species,count,waypoint
 local details={}
 for _,v in ipairs(row:GetDescendants()) do
  if (v:IsA("TextLabel") or v:IsA("TextButton")) and visible(v) then
   local t=clean(v.Text)
   local k=norm(t)
   if known[k] then species=k end
   local n=t:match("(%d+)%s+SPOTS?%f[%W]")
   if n then count=tonumber(n) end
   local wp=t:match("GO:%s*(.-)%s*·") or t:match("GO:%s*(.+)")
   if wp then waypoint=wp end
   if t~="" then details[#details+1]=t end
  end
 end
 if species and count then return {key=species,count=count,waypoint=waypoint or "?",detail=table.concat(details," / "),row=row} end
end
local function currentWorld()
 local c=P.Character
 local r=c and c:FindFirstChild("HumanoidRootPart")
 if not r then return "UNKNOWN" end
 local p=r.Position
 if p.X< -10500 and p.X> -22000 then return "VERDANDI",p end
 if math.abs(p.X)<10000 and math.abs(p.Z)<10000 then return "BASE",p end
 return "UNKNOWN",p
end
local function ucoord(v)
 local u=v.Position
 return string.format("%.9f | %.9f | %d | %d",u.X.Scale,u.Y.Scale,u.X.Offset,u.Y.Offset)
end
local function collect(canvas)
 local markers={}
 for _,v in ipairs(canvas:GetDescendants()) do
  if v:IsA("GuiObject") and v.Name=="WildSpot" and visible(v) then
   local u=v.Position
   markers[#markers+1]={key=ucoord(v),object=v,u=u.X.Scale,v=u.Y.Scale,ox=u.X.Offset,oy=u.Y.Offset}
  end
 end
 table.sort(markers,function(a,b) return a.key<b.key end)
 return markers
end
local function signature(markers)
 local out={}
 for _,m in ipairs(markers) do out[#out+1]=m.key end
 return table.concat(out,";")
end
local function changed(before,after)
 if #before~=#after or signature(before)~=signature(after) then return true end
 local old={}
 for _,v in ipairs(before) do old[v.object]=true end
 for _,v in ipairs(after) do if not old[v.object] then return true end end
 return false
end
local lines={}
local function note(t) lines[#lines+1]=t end
local function mapReference(map,canvas)
 local w,p=currentWorld()
 note("WORLD | "..w)
 if p then note(string.format("PLAYER_XYZ | %.3f | %.3f | %.3f",p.X,p.Y,p.Z)) end
 for _,v in ipairs(map:GetDescendants()) do
  if (v:IsA("TextLabel") or v:IsA("TextButton")) and visible(v) then
   local t=clean(v.Text)
   if t:match("^YOU:") then note("MAP_REFERENCE | "..t) end
  end
 end
 note(string.format("CANVAS | %.2f | %.2f | %.2f | %.2f",canvas.AbsolutePosition.X,canvas.AbsolutePosition.Y,canvas.AbsoluteSize.X,canvas.AbsoluteSize.Y))
 local n=0
 for _,v in ipairs(canvas:GetChildren()) do
  if v:IsA("GuiObject") then
   n=n+1
   if n<=160 then
    note("CANVAS_CHILD | "..v.Name.." | "..v.ClassName.." | "..tostring(v.Visible).." | "..ucoord(v))
   end
  end
 end
end
-- The WILD card and its GO are separate. Never invoke the GO button.
local function isGo(v)
 return v and (norm(v.Name)=="GO" or (v:IsA("TextButton") and norm(v.Text)=="GO"))
end
local function titleOf(info)
 for _,v in ipairs(info.row:GetDescendants()) do
  if (v:IsA("TextLabel") or v:IsA("TextButton")) and visible(v) and norm(v.Text)==info.key then return v end
 end
end
local function cardButton(info)
 local title=titleOf(info)
 local v=title
 while v do
  if isGo(v) then return nil end
  if v:IsA("GuiButton") and visible(v) then return v end
  if v==info.row then break end
  v=v.Parent
 end
 if info.row:IsA("GuiButton") and not isGo(info.row) then return info.row end
end
local function selected(canvas,k)
 for _,v in ipairs(canvas:GetDescendants()) do
  if (v:IsA("TextLabel") or v:IsA("TextButton")) and visible(v) and norm(v.Text)==k then return true end
 end
 return false
end
local function contains(v,x,y)
 local p,s=v.AbsolutePosition,v.AbsoluteSize
 return x>=p.X and x<=p.X+s.X and y>=p.Y and y<=p.Y+s.Y
end
local function clickTitle(info,list,method)
 local b=cardButton(info)
 if method<=2 and b and type(firesignal)=="function" then
  return pcall(function()
   if method==1 then firesignal(b.Activated,nil,1) else firesignal(b.MouseButton1Click) end
  end)
 end
 if method==3 and b and type(getconnections)=="function" then
  -- Same non-GO card selection approach used by the Seal catalog scanner.
  local did=false
  for _,signal in ipairs({b.Activated,b.MouseButton1Click}) do
   local ok,connections=pcall(getconnections,signal)
   if ok then
    for _,con in ipairs(connections or {}) do
     if type(con.Function)=="function" then
      local called=pcall(con.Function);did=did or called
     end
    end
   end
   if did then return true end
  end
  return false
 end
 if method~=4 or not VIM then return false end
 local title=titleOf(info)
 if not title then return false end
 local a,s=title.AbsolutePosition,title.AbsoluteSize
 local x,y=a.X+math.min(s.X*.35,50),a.Y+s.Y*.5
 if not contains(list,x,y) or not contains(info.row,x,y) then return false end
 for _,v in ipairs(info.row:GetDescendants()) do
  if v:IsA("GuiObject") and visible(v) and isGo(v) and contains(v,x,y) then return false end
 end
 -- Do not click through another UI overlay or a different row.
 local ok,hit=pcall(function() return PG:GetGuiObjectsAtPosition(x,y) end)
 if not ok or #hit==0 then return false end
 local top=hit[1]
 if top~=info.row and not top:IsDescendantOf(info.row) then return false end
 if isGo(top) then return false end
 local sg=title:FindFirstAncestorOfClass("ScreenGui")
 if sg and not sg.IgnoreGuiInset then
  local inset=game:GetService("GuiService"):GetGuiInset();x=x+inset.X;y=y+inset.Y
 end
 return pcall(function()
  VIM:SendMouseButtonEvent(x,y,0,true,game,0);task.wait(.06)
  VIM:SendMouseButtonEvent(x,y,0,false,game,0)
 end)
end
local function mapCalibration(canvas)
 local w,p=currentWorld()
 if not p or w=="UNKNOWN" then return nil end
 local size,offset=w=="VERDANDI" and 3000 or 12000,w=="VERDANDI" and -16000 or 0
 local u,v=.5+(p.X-offset)/size,.5+p.Z/size
 -- Verify the expected transform against the actual player icon (ImageLabel).
 for _,obj in ipairs(canvas:GetChildren()) do
  if obj:IsA("ImageLabel") and visible(obj) then
   local q=obj.Position
   if q.X.Offset==0 and q.Y.Offset==0 and math.abs(q.X.Scale-u)<.004 and math.abs(q.Y.Scale-v)<.004 then
    return {world=w,size=size,offset=offset}
   end
  end
 end
end
local function toXZ(marker,cal)
 if not cal or marker.ox~=0 or marker.oy~=0 then return nil end
 if marker.u<0 or marker.u>1 or marker.v<0 or marker.v>1 then return nil end
 return cal.offset+(marker.u-.5)*cal.size,(marker.v-.5)*cal.size
end
local function reveal(list,row)
 if list:IsA("ScrollingFrame") then
  local current=list.CanvasPosition
  local rel=row.AbsolutePosition.Y-list.AbsolutePosition.Y
  local target=current.Y+rel-list.AbsoluteSize.Y*.30
  local max=math.max(0,list.AbsoluteCanvasSize.Y-list.AbsoluteWindowSize.Y)
  list.CanvasPosition=Vector2.new(current.X,math.clamp(target,0,max))
  task.wait(.12)
 end
end
local old=PG:FindFirstChild("SovereignsWildDiagnostic")
if old then old:Destroy() end
local gui=Instance.new("ScreenGui",PG);gui.Name="SovereignsWildDiagnostic";gui.ResetOnSpawn=false;gui.DisplayOrder=500
local frame=Instance.new("Frame",gui)
frame.AnchorPoint=Vector2.new(0,1);frame.Position=UDim2.new(0,12,1,-90);frame.Size=UDim2.fromOffset(292,125)
frame.BackgroundColor3=Color3.fromRGB(17,23,36);frame.BorderSizePixel=0
Instance.new("UICorner",frame).CornerRadius=UDim.new(0,12)
local label=Instance.new("TextLabel",frame)
label.Size=UDim2.new(1,-18,0,66);label.Position=UDim2.fromOffset(9,6);label.BackgroundTransparency=1
label.TextColor3=Color3.fromRGB(235,241,251);label.Font=Enum.Font.GothamMedium;label.TextSize=13;label.TextWrapped=true
label.Text="WILD MARCADORES v1.3\nAbra MAP > WILD e clique em iniciar."
local function button(title,x,w,color)
 local b=Instance.new("TextButton",frame)
 b.Text=title;b.Size=UDim2.fromOffset(w,36);b.Position=UDim2.fromOffset(x,77)
 b.Font=Enum.Font.GothamBold;b.TextSize=12;b.TextColor3=Color3.fromRGB(245,250,255)
 b.BackgroundColor3=color;b.BorderSizePixel=0
 Instance.new("UICorner",b).CornerRadius=UDim.new(0,8)
 return b
end
local start=button("INICIAR SCAN",9,132,Color3.fromRGB(24,128,88))
local copy=button("COPIAR LOG",149,134,Color3.fromRGB(49,71,116))
local active,busy=false,false
gui.Destroying:Connect(function() active=false end)
local function run()
 local map,list,canvas=getMap()
 if not map then note("ERRO | Abra o mapa na aba WILD antes de iniciar.");return end
 mapReference(map,canvas)
 local cal=mapCalibration(canvas)
 if cal then note("CALIBRATION | "..cal.world.." | size="..cal.size.." | originX="..cal.offset) else note("CALIBRATION | NAO CONFIRMADA; UV apenas") end
 local rows,duplicates={},{}
 for _,row in ipairs(list:GetChildren()) do
  local info=rowInfo(row)
  if info then
   local key=info.key.."|"..info.detail
   if not duplicates[key] then rows[#rows+1]=info;duplicates[key]=true end
  end
 end
 table.sort(rows,function(a,b) return a.row.AbsolutePosition.Y<b.row.AbsolutePosition.Y end)
 note("WILD_ROWS_VISIVEIS | "..#rows)
 if #rows==0 then note("ERRO | nenhuma especie visivel; selecione WILD");return end
 local saved=list:IsA("ScrollingFrame") and list.CanvasPosition or nil
 local confirmed,partial,failed=0,0,0
 for i,info in ipairs(rows) do
  if not active or not gui.Parent or not visible(map) then break end
  label.Text=string.format("Mapeando %d/%d • %s\nConfirmados: %d",i,#rows,info.key,confirmed)
  reveal(list,info.row)
  local baseline=collect(canvas)
  local markers=baseline
  local verified=selected(canvas,info.key)
  local methodUsed=verified and 0 or -1
  if not verified then
   for method=1,4 do
    if not active or not visible(map) then break end
    if clickTitle(info,list,method) then
     task.wait(.23)
     markers=collect(canvas)
     verified=selected(canvas,info.key)
     if verified or (#markers>0 and changed(baseline,markers)) then methodUsed=method;break end
    end
   end
  end
  local fresh=verified or (methodUsed>0 and changed(baseline,markers))
  local status
  if #markers==info.count and fresh then status="COUNT_MATCH";confirmed=confirmed+1
  elseif #markers>0 and fresh then status="PARTIAL";partial=partial+1
  else status="UNCONFIRMED";failed=failed+1 end
  note("ROW | "..info.key.." | "..info.count.." | "..#markers.." | "..status.." | select="..tostring(verified).." | method="..methodUsed.." | "..info.detail)
  if status~="UNCONFIRMED" then
   local layer=(info.detail:find("THE UNDERNET",1,true) or info.detail:find("IN CAVES",1,true)) and "MAY_INCLUDE_CAVE" or "Y_UNKNOWN"
   for _,p in ipairs(markers) do
    note("WILD_UV | "..info.key.." | "..p.key.." | "..status)
    local x,z=toXZ(p,cal)
    if x then note(string.format("WILD_XZ | %s | %.2f | %.2f | %s | %s | %s",info.key,x,z,cal.world,layer,status)) end
   end
  end
 end
 if saved and list.Parent then list.CanvasPosition=saved end
 note(string.format("SUMMARY | count_match=%d | partial=%d | unconfirmed=%d",confirmed,partial,failed))
end
start.Activated:Connect(function()
 if busy then active=false;return end
 lines={"=== SOVEREIGNS WILD MARKERS V1.3 ===","WILD_UV = SPECIES | X_SCALE | Y_SCALE | X_OFFSET | Y_OFFSET | STATUS. Coordenadas da UI, nao XYZ.","COUNT_MATCH confirma o numero de marcadores apos selecao; WILD_XZ usa calibracao pelo icone do jogador; Y desconhecido.","Nenhum GO, click de viagem, ataque ou movimento do personagem."}
 busy=true;active=true;start.Text="PARAR SCAN"
 task.spawn(function()
  local ok,err=pcall(run)
  if not ok then note("ERRO | "..tostring(err):sub(1,280)) end
  active=false;busy=false
  if gui.Parent then start.Text="INICIAR SCAN";label.Text="Scan finalizado • "..#lines.." linhas\nCOPIAR LOG e cole aqui." end
 end)
end)
copy.Activated:Connect(function()
 local text=table.concat(lines,"\n")
 local ok=type(setclipboard)=="function" and pcall(setclipboard,text)
 if not ok then print(text) end
 label.Text=ok and "Log copiado • "..#lines.." linhas" or "Log no console"
end)
