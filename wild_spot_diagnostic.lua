-- Sovereigns WILD Marker Diagnostic v1.2 | hover-only; no GO or movement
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
   markers[#markers+1]={key=ucoord(v),object=v}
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
-- Only hover signals. Never activate or click any map button, including GO.
local function hoverSignals(row,enter)
 if type(firesignal)~="function" or not row then return false end
 local ok=false
 local function emit(v)
  if not v:IsA("GuiObject") or not visible(v) then return end
  local passed=pcall(function()
   if enter then firesignal(v.MouseEnter,v.AbsolutePosition.X+5,v.AbsolutePosition.Y+5)
   else firesignal(v.MouseLeave,v.AbsolutePosition.X+5,v.AbsolutePosition.Y+5) end
  end)
  ok=ok or passed
 end
 emit(row)
 local n=0
 for _,v in ipairs(row:GetDescendants()) do
  if n>=10 then break end
  if v:IsA("GuiObject") and norm(v.Name)~="GO" and (not v:IsA("TextButton") or norm(v.Text)~="GO") then
   n=n+1;emit(v)
  end
 end
 return ok
end
local function cursor(v)
 if not VIM or not v then return false end
 return pcall(function()
  local abs=v.AbsolutePosition
  local sg=v:FindFirstAncestorOfClass("ScreenGui")
  if sg and not sg.IgnoreGuiInset then abs=abs+game:GetService("GuiService"):GetGuiInset() end
  local x=abs.X+math.min(20,v.AbsoluteSize.X/2)
  local y=abs.Y+v.AbsoluteSize.Y/2
  VIM:SendMouseMoveEvent(x,y,game)
 end)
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
frame.AnchorPoint=Vector2.new(1,1);frame.Position=UDim2.new(1,-12,1,-90);frame.Size=UDim2.fromOffset(292,125)
frame.BackgroundColor3=Color3.fromRGB(17,23,36);frame.BorderSizePixel=0
Instance.new("UICorner",frame).CornerRadius=UDim.new(0,12)
local label=Instance.new("TextLabel",frame)
label.Size=UDim2.new(1,-18,0,66);label.Position=UDim2.fromOffset(9,6);label.BackgroundTransparency=1
label.TextColor3=Color3.fromRGB(235,241,251);label.Font=Enum.Font.GothamMedium;label.TextSize=13;label.TextWrapped=true
label.Text="WILD MARCADORES v1.2\nAbra MAP > WILD e clique em iniciar."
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
 local prev
 local saved=list:IsA("ScrollingFrame") and list.CanvasPosition or nil
 local confirmed,partial,failed=0,0,0
 for i,info in ipairs(rows) do
  if not active or not gui.Parent or not visible(map) then break end
  label.Text=string.format("Mapeando %d/%d • %s\nConfirmados: %d",i,#rows,info.key,confirmed)
  if prev then hoverSignals(prev,false) end
  cursor(canvas);task.wait(.16)
  reveal(list,info.row)
  local baseline=collect(canvas)
  hoverSignals(info.row,true);task.wait(.22)
  local markers=collect(canvas)
  if #markers==0 or not changed(baseline,markers) then
   cursor(info.row);task.wait(.32);markers=collect(canvas)
  end
  local fresh=changed(baseline,markers) or #baseline==0
  local status
  if #markers==info.count and fresh then status="COUNT_MATCH";confirmed=confirmed+1
  elseif #markers>0 and fresh then status="PARTIAL";partial=partial+1
  else status="UNCONFIRMED";failed=failed+1 end
  note("ROW | "..info.key.." | "..info.count.." | "..#markers.." | "..status.." | "..info.detail)
  if status~="UNCONFIRMED" then
   for _,p in ipairs(markers) do note("WILD_UV | "..info.key.." | "..p.key.." | "..status) end
  end
  prev=info.row
 end
 if prev then hoverSignals(prev,false) end
 if saved and list.Parent then list.CanvasPosition=saved end
 note(string.format("SUMMARY | count_match=%d | partial=%d | unconfirmed=%d",confirmed,partial,failed))
end
start.Activated:Connect(function()
 if busy then active=false;return end
 lines={"=== SOVEREIGNS WILD MARKERS V1.2 ===","WILD_UV = SPECIES | X_SCALE | Y_SCALE | X_OFFSET | Y_OFFSET | STATUS. Coordenadas da UI, nao XYZ.","COUNT_MATCH confirma o numero de marcadores exibidos apos hover, nao a altura nem a posicao de farm.","Nenhum GO, click de viagem, ataque ou movimento do personagem."}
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
