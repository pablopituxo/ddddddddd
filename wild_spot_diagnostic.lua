-- Sovereigns WILD Spot Diagnostic v1.1 | read-only; no movement, GO, attacks or remote calls
local EXPECTED={"AGUMON","AIRDRAMON","ANGEMON","ANGEWOMON","ANKYLOMON","ANTYLAMON","ASTAMON","BAOHUCKMON","BARBAMONX","BEELZEMONX","BELPHEMONSLEEPMODE","BETAMON","BIRDRAMON","BLACKGARURUMON","BLACKGREYMON","BLACKMETALGREYMON","CHIRINMON","CRESCEMON","CYBERDRAMON","DEVIDRAMON","DOKUGUMON","DYNASMON","ELECMON","EXVEEMON","GABUMON","GALLANTMONX","GAOGAMON","GAOMON","GARGOMON","GARUDAMON","GATOMON","GIGASEADRAMON","GINRYUMON","GOMAMON","GRANDISKUWAGAMON","GRANKUWAGAMON","GRAPLEOMON","GROWLMON","GUILMON","GULFMON","HACKMON","HISYARYUMON","HOUOUMON","IKKAKUMON","IMPMON","KABUTERIMON","KODOKUGUMON","KUDAMON","LEKISMON","LEOMON","LEOPARDMONX","LOPMON","LUNAMON","MACHGAOGAMON","MAGNAANGEMON","MAGNADRAMON","MAGNAMONX","MEGADRAMON","MEGAKABUTERIMON","MEGASEADRAMON","MEGIDRAMONX","MEPHISTOMON","METALGARURUMONX","METALGREYMON","METALSEADRAMON","OPHANIMON","OURYUMON","PAILDRAMON","PORCUPAMON","RAPIDMON","REPPAMON","SEADRAMON","SERAPHIMON","SHADOWWEREGARURUMON","SHAKKOUMON","SILPHYMON","SLEIPMONX","STINGMON","STRIKEDRAMON","TENTOMON","TERRIERMON","TURUIEMON","VEEMON","WARGREYMONX","WEREGARURUMON","WIZARDMON","WORMMON","ZUDOMON"}
local P=game:GetService("Players").LocalPlayer
local PG=P:WaitForChild("PlayerGui")
local RS=game:GetService("ReplicatedStorage")
local function norm(s)
 return type(s)=="string" and s:gsub("<[^>]+>",""):upper():gsub("[^%w]","") or ""
end
local known={}
for _,k in ipairs(EXPECTED) do known[k]=true end
local function species(s)
 local k=norm(s):gsub("^WILD",""):gsub("SEAL$","")
 if k=="BELPHEMONSM" then k="BELPHEMONSLEEPMODE" end
 return known[k] and k or nil
end
local function plain(s,max)
 return tostring(s or ""):gsub("<[^>]+>",""):gsub("[\r\n]+"," "):sub(1,max or 200)
end
local function finite(n) return type(n)=="number" and n==n and math.abs(n)<100000 end
local function validXYZ(x,y,z)
 return finite(x) and finite(y) and finite(z) and math.abs(y)<3000 and math.max(math.abs(x),math.abs(z))>2
end
local positionKeys={POSITION=true,POS=true,SPAWNPOS=true,SPAWNPOSITION=true,SPAWNPOINT=true,LOCATION=true,LOC=true,CENTER=true,CENTRE=true,POINT=true,COORD=true,COORDS=true,COORDINATES=true,CFRAME=true,CF=true,WORLDPOSITION=true,WORLDCOORDINATES=true,SPOT=true,SPOTPOSITION=true}
local collectionKeys={SPOTS=true,SPAWNS=true,SPAWNPOINTS=true,POSITIONS=true,POINTS=true,LOCATIONS=true,COORDINATES=true,SPAWNLOCATIONS=true,SPAWNPOSITIONS=true,NODES=true,ENTRIES=true,WILD=true,WILDDIGIMON=true,REGIONS=true,AREAS=true}
local nameKeys={"species","Species","name","Name","mob","Mob","mobName","MobName","digimon","Digimon","digimonName","DigimonName","form","Form","type","Type","id","Id","mobType","MobType","enemy","Enemy"}
local function tableSpecies(t)
 for _,k in ipairs(nameKeys) do
  local n=species(rawget(t,k))
  if n then return n end
 end
end
local function xyz(v,allowArray)
 local ty=typeof(v)
 if ty=="Vector3" or ty=="CFrame" then
  if ty=="CFrame" then v=v.Position end
  if validXYZ(v.X,v.Y,v.Z) then return v.X,v.Y,v.Z,ty end
 elseif type(v)=="table" then
  local x,y,z=rawget(v,"X") or rawget(v,"x"),rawget(v,"Y") or rawget(v,"y"),rawget(v,"Z") or rawget(v,"z")
  if validXYZ(x,y,z) then return x,y,z,"XYZ_TABLE" end
  if allowArray then
   x,y,z=rawget(v,1),rawget(v,2),rawget(v,3)
   if rawget(v,4)==nil and validXYZ(x,y,z) then return x,y,z,"ARRAY_XYZ_CANDIDATE" end
  end
 end
end
local lines,seen,counts,limits={},{},{},{}
local active=false
local function add(section,line,max)
 counts[section]= (counts[section] or 0)
 if counts[section]>=(max or 600) then limits[section]=true;return end
 local key=section.." | "..line
 if seen[key] then return end
 seen[key]=true;counts[section]=counts[section]+1;lines[#lines+1]=key
end
local function point(source,k,v,kind,allowArray)
 local x,y,z,fmt=xyz(v,allowArray)
 if not x then
  if typeof(v)=="Vector2" and k then
   add("XZ_CANDIDATE",string.format("%s | %.2f | %.2f | %s",k,v.X,v.Y,plain(source,180)),500)
  end
  return false
 end
 local key=string.format("%s | %.2f | %.2f | %.2f",k or "UNKNOWN",x,y,z)
 -- Keep separate evidence classes; never promote GC/UI candidates to confirmed spawns.
 local section=kind or "XYZ_CANDIDATE"
 local fingerprint=section.."|"..key
 if not seen[fingerprint] then
  seen[fingerprint]=true
  add(section,key.." | "..fmt.." | "..plain(source,250),3000)
 end
 return true
end
local function relevant(s)
 local n=norm(s)
 return n:find("SPAWN",1,true) or n:find("WILD",1,true) or n:find("SPOT",1,true) or n:find("WAYPOINT",1,true) or n:find("MAP",1,true)
end
local function contextOf(obj)
 local v=obj
 local matched,related
 local ancestors={}
 for _=1,7 do
  if not v then break end
  ancestors[#ancestors+1]=v
  matched=matched or species(v.Name)
  related=related or relevant(v.Name)
  v=v.Parent
 end
 if related and not matched then
  for _,ancestor in ipairs(ancestors) do
   for _,key in ipairs(nameKeys) do
    matched=species(ancestor:GetAttribute(key))
    if matched then break end
   end
   if matched then break end
  end
 end
 return matched,related
end
local function inspectInstances(root,tag)
 local ok,items=pcall(function() return root:GetDescendants() end)
 if not ok then add("STATUS",tag.." descendants unavailable");return end
 local checked=0
 for _,v in ipairs(items) do
  if not active or checked>=60000 then break end
  checked=checked+1
  if checked%400==0 then task.wait() end
  -- Restrict instance data to named spawn/spot/map objects or explicitly typed positions.
  if relevant(v.Name) or v:IsA("Vector3Value") or v:IsA("CFrameValue") or v:IsA("Configuration") or v:IsA("Attachment") or v:IsA("BasePart") or v:IsA("Folder") or v:IsA("Model") then
   local k,related=contextOf(v)
   if related then
    local source=v:GetFullName()
    if (v:IsA("Folder") or v:IsA("Configuration") or v:IsA("ModuleScript")) and relevant(v.Name) then
     add("STRUCTURE",tag.." | "..source.." | "..v.ClassName,250)
    end
    for attr,value in pairs(v:GetAttributes()) do
     if positionKeys[norm(attr)] then
      point(source..".@"..attr,k,value,"XYZ_METADATA",false)
     end
    end
    if v:IsA("Vector3Value") or v:IsA("CFrameValue") then
     point(source,k,v.Value,"XYZ_METADATA",false)
    elseif v:IsA("Attachment") and relevant(v.Name) then
     point(source,k,v.WorldPosition,"XYZ_MARKER_CANDIDATE",false)
    elseif v:IsA("BasePart") and relevant(v.Name) then
     point(source,k,v.Position,"XYZ_MARKER_CANDIDATE",false)
    elseif v:IsA("Model") and k and tonumber(v:GetAttribute("MobLevel")) then
     local h=v:FindFirstChildOfClass("Humanoid")
     if h and h.Health>0 then point(source,k,v:GetPivot().Position,"XYZ_LIVE_MOB",false) end
    end
   end
  elseif v:IsA("ModuleScript") and relevant(v.Name) then
   add("STRUCTURE",tag.." | "..v:GetFullName().." | ModuleScript",250)
  end
 end
 add("STATUS",tag.." objetos analisados="..checked.."/"..#items)
end
local function inspectMap()
 local w=PG:FindFirstChild("WorldUI")
 local map=w and w:FindFirstChild("Map")
 if not map then add("STATUS","WorldUI.Map nao localizado; abra o mapa e selecione WILD");return end
 local places=map:FindFirstChild("Places")
 local list=places and places:FindFirstChild("List")
 local cr=P.Character and P.Character:FindFirstChild("HumanoidRootPart")
 if cr then add("PLAYER_REF",string.format("%.2f | %.2f | %.2f",cr.Position.X,cr.Position.Y,cr.Position.Z)) end
 if list then
  for _,row in ipairs(list:GetChildren()) do
   local texts,k={},nil
   for _,v in ipairs(row:GetDescendants()) do
    if v:IsA("TextLabel") or v:IsA("TextButton") then
     local t=plain(v.Text,240)
     if t~="" then texts[#texts+1]=t;k=k or species(t) end
    end
   end
   if k then add("WILD_ROW",k.." | "..table.concat(texts," / "),300) end
  end
 else add("STATUS","WorldUI.Map.Places.List nao localizado") end
 local inspected=0
 for _,v in ipairs(map:GetDescendants()) do
  if not active then break end
  inspected=inspected+1
  if inspected%200==0 then task.wait() end
  if v:IsA("TextLabel") and norm(v.Text):find("^YOU") then add("MAP_REFERENCE",plain(v.Text,150)) end
  if v:IsA("GuiObject") and (not list or not v:IsDescendantOf(list)) then
   local n=norm(v.Name)
   local marker=n:find("MARKER",1,true) or n:find("SPOT",1,true) or n:find("PIN",1,true) or n:find("DOT",1,true) or n:find("WILD",1,true) or species(v.Name)
   local k=species(v.Name)
   for _,a in ipairs(nameKeys) do k=k or species(v:GetAttribute(a)) end
   for a,value in pairs(v:GetAttributes()) do
    if positionKeys[norm(a)] then
     point(v:GetFullName()..".@"..a,k,value,"XYZ_UI_METADATA",false)
     if typeof(value)=="Vector2" then
      add("MAP_XY",plain(v:GetFullName(),200).." | "..a.." | "..tostring(value),300)
     end
    end
   end
   if marker or k then
    local pp=v.Parent
    if pp and pp:IsA("GuiObject") then
     local a,b=v.AbsolutePosition,v.AbsoluteSize
     local pa,pb=pp.AbsolutePosition,pp.AbsoluteSize
     local u=v.Position
     add("MAP_MARKER",plain(v:GetFullName(),220).." | species="..(k or "?").." | visible="..tostring(v.Visible)..
      string.format(" | absolute=%.1f,%.1f | size=%.1f,%.1f | parent=%.1f,%.1f,%.1f,%.1f | UDim=%.5f,%d,%.5f,%d",a.X,a.Y,b.X,b.Y,pa.X,pa.Y,pb.X,pb.Y,u.X.Scale,u.X.Offset,u.Y.Scale,u.Y.Offset),350)
    end
   end
  end
 end
 add("STATUS","Map UI objetos analisados="..inspected)
end
-- Only candidate spawn tables associated with a known species. No functions,
-- upvalues, scripts, remote invocation, data modification or arbitrary dumps.
local function walkCandidate(v,k,source,depth,state,allowArray)
 if state.nodes>=600 or depth>5 then return end
 state.nodes=state.nodes+1
 if type(v)=="table" then
  local own=tableSpecies(v)
  if own then k=own end
 end
 if point(source,k,v,"XYZ_GC_CANDIDATE",allowArray) then return end
 if type(v)~="table" or state.visited[v] then return end
 state.visited[v]=true
 local scanned=0
 for key,value in next,v do
  scanned=scanned+1;if scanned>220 then break end
  local nk=norm(key)
  if positionKeys[nk] then
   if not point(source.."."..nk,k,value,"XYZ_GC_CANDIDATE",true) and type(value)=="table" then
    walkCandidate(value,k,source.."."..nk,depth+1,state,true)
   end
  elseif collectionKeys[nk] or type(key)=="number" or species(key) then
   walkCandidate(value,species(key) or k,source.."."..(type(key)=="number" and tostring(key) or nk),depth+1,state,collectionKeys[nk] or allowArray)
  end
 end
end
local function inspectTables()
 if type(getgc)~="function" then add("STATUS","getgc indisponivel neste executor");return end
 local ok,objects=pcall(getgc,true)
 if not ok or type(objects)~="table" then add("STATUS","getgc(true) indisponivel");return end
 local started=os.clock()
 local examined,matched=0,0
 local handled={}
 local function inspect(v,k,source)
  if type(v)=="table" then
   local bySpecies=handled[k] or {};handled[k]=bySpecies
   if bySpecies[v] then return end
   bySpecies[v]=true
  end
  walkCandidate(v,k,source,0,{nodes=0,visited={}},false)
 end
 for _,t in ipairs(objects) do
  if not active or examined>=30000 or os.clock()-started>18 then break end
  if type(t)=="table" then
   examined=examined+1
   if examined%100==0 then task.wait() end
   local k=tableSpecies(t)
   if k then
    matched=matched+1
    inspect(t,k,"record:"..k)
   end
   local i=0
   for key,value in next,t do
    i=i+1;if i>160 then break end
    local n=species(key)
    if n and (type(value)=="table" or typeof(value)=="Vector3" or typeof(value)=="CFrame") then
     matched=matched+1
     inspect(value,n,"species_key:"..n)
    end
   end
  end
 end
 add("STATUS","GC tables="..examined.." | entradas de especie="..matched.." | snapshot objetos="..#objects.." | limitado a 30k/18s")
end
-- Exact map-data modules identified in the previous diagnostic; no other module
-- is required, no functions returned by them are called.
local moduleNames={"WorldMap","VerdandiWilds"}
local poolKeys={SPECIES=true,MOBS=true,MOBTYPES=true,DIGIMON=true,DIGIMONS=true,ENEMIES=true,FORMS=true,POOL=true,TYPES=true,MONSTERS=true}
local function directNames(t)
 local out={}
 local k=tableSpecies(t)
 if k then out[k]=true end
 local scanned=0
 for key,v in next,t do
  scanned=scanned+1;if scanned>100 then break end
  local name=species(v)
  if name then out[name]=true end
  if poolKeys[norm(key)] and type(v)=="table" then
   local count=0
   for a,b in next,v do
    count=count+1;if count>100 then break end
    local n=species(a) or species(b)
    if n then out[n]=true end
   end
  end
 end
 return out
end
local function namesText(names)
 local a={}
 for k in pairs(names) do a[#a+1]=k end
 table.sort(a)
 return #a>0 and table.concat(a,",") or "?"
end
local function modulePos(v,allowArray)
 local x,y,z,fmt=xyz(v,allowArray)
 if x then return string.format("XYZ | %.4f | %.4f | %.4f | %s",x,y,z,fmt) end
 if typeof(v)=="Vector2" then
  return string.format("XY_RAW | %.4f | %.4f | Vector2",v.X,v.Y)
 end
 if type(v)=="table" then
  local a=rawget(v,"x") or rawget(v,"X")
  local b=rawget(v,"z") or rawget(v,"Z")
  if finite(a) and finite(b) then return string.format("XZ_RAW | %.4f | %.4f | XZ_TABLE",a,b) end
  local c=rawget(v,"y") or rawget(v,"Y")
  if finite(a) and finite(c) and b==nil then return string.format("XY_RAW | %.4f | %.4f | XY_TABLE",a,c) end
  if allowArray and rawget(v,3)==nil and finite(rawget(v,1)) and finite(rawget(v,2)) then
   return string.format("PAIR_RAW | %.4f | %.4f | ARRAY",rawget(v,1),rawget(v,2))
  end
 end
end
local function pathKey(key)
 if type(key)=="number" then return "["..key.."]" end
 if type(key)=="string" then return "."..plain(key,70) end
 return ".<"..type(key)..">"
end
local function scanModuleData(name,root)
 local state={nodes=0,visited={},started=os.clock()}
 local function visit(v,path,depth,inherited,allowArray)
  if not active or state.nodes>=22000 or depth>10 or os.clock()-state.started>18 then return end
  state.nodes=state.nodes+1
  if state.nodes%200==0 then task.wait() end
  local names=inherited
  if type(v)=="table" then
   local own=directNames(v)
   if next(own) then names=own end
  end
  local format=modulePos(v,allowArray)
  if format then
   add("MODULE_COORD",name.." | "..namesText(names).." | "..format.." | "..plain(path,250),5000)
   -- Structured coordinate records may also contain region/pool metadata.
   if type(v)~="table" then return end
  end
  if type(v)~="table" then return end
  -- The same position record can be referenced by distinct species.
  local sig=namesText(names)
  local visited=state.visited[v] or {};state.visited[v]=visited
  if visited[sig] then return end
  visited[sig]=true
  if depth<=3 then
   local keys,n={},0
   for k,val in next,v do
    n=n+1
    if n<=24 then keys[#keys+1]=pathKey(k)..":"..typeof(val) end
    if n>=4000 then break end
   end
   add("MODULE_SHAPE",name.." | "..plain(path,200).." | fields="..n.." | "..table.concat(keys,", "),600)
  end
  local count=0
  for k,val in next,v do
   count=count+1;if count>1200 then break end
   local nk=norm(k)
   local childNames=names
   local sp=species(k)
   if sp then childNames={[sp]=true} end
   local childPath=path..pathKey(k)
   local positional=positionKeys[nk] or collectionKeys[nk] or nk=="GROUPS" or nk=="WILDS" or nk=="SPAWNPOINTS"
   if typeof(val)=="Vector3" or typeof(val)=="Vector2" or typeof(val)=="CFrame" or type(val)=="table" then
    visit(val,childPath,depth+1,childNames,not not (positional or (type(k)=="number" and allowArray)))
   elseif depth<=5 and type(val)=="string" and (species(val) or nk=="REGION" or nk=="ZONE" or nk=="AREA" or nk=="WAYPOINT" or nk=="NAME") then
    add("MODULE_LABEL",name.." | "..plain(childPath,200).." | "..plain(val,100),600)
   elseif finite(val) and (nk=="OFFSETX" or nk=="OFFSETZ" or nk=="ORIGINX" or nk=="ORIGINZ" or nk=="MINX" or nk=="MAXX" or nk=="MINZ" or nk=="MAXZ" or nk=="SCALE" or nk=="SIZE") then
    add("MODULE_MAP_CONSTANT",name.." | "..plain(childPath,200).." | "..tostring(val),100)
   end
  end
 end
 visit(root,"$",0,{},false)
 add("STATUS",name.." | nos analisados="..state.nodes.." | tempo="..string.format("%.1f",os.clock()-state.started).."s")
end
local function inspectMapModules()
 for _,name in ipairs(moduleNames) do
  if not active then break end
  local obj=RS:FindFirstChild(name)
  if not obj or not obj:IsA("ModuleScript") then
   add("STATUS",name.." | ModuleScript ausente")
  else
   local done,ok,data=false,false,nil
   task.spawn(function()
    ok,data=pcall(require,obj);done=true
   end)
   local untilAt=os.clock()+8
   while active and not done and os.clock()<untilAt do task.wait(.1) end
   if not done then
    add("STATUS",name.." | require sem resposta")
   elseif not ok then
    add("STATUS",name.." | require nao acessivel neste cliente")
   else
    add("STATUS",name.." | retorno="..typeof(data))
    if type(data)=="table" then scanModuleData(name,data) end
   end
  end
 end
end
local old=PG:FindFirstChild("SovereignsWildDiagnostic")
if old then old:Destroy() end
local gui=Instance.new("ScreenGui",PG)
gui.Name="SovereignsWildDiagnostic";gui.ResetOnSpawn=false;gui.DisplayOrder=500
local frame=Instance.new("Frame",gui)
frame.AnchorPoint=Vector2.new(1,1);frame.Position=UDim2.new(1,-12,1,-90);frame.Size=UDim2.fromOffset(292,124)
frame.BackgroundColor3=Color3.fromRGB(17,23,36);frame.BorderSizePixel=0
Instance.new("UICorner",frame).CornerRadius=UDim.new(0,12)
local label=Instance.new("TextLabel",frame)
label.Size=UDim2.new(1,-18,0,66);label.Position=UDim2.fromOffset(9,6);label.BackgroundTransparency=1
label.TextColor3=Color3.fromRGB(235,241,251);label.Font=Enum.Font.GothamMedium;label.TextSize=13;label.TextWrapped=true
label.Text="WILD DIAGNOSTICO v1.1\nAbra MAP > WILD e clique em iniciar."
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
local function report()
 local out={"=== SOVEREIGNS WILD SPOT DIAGNOSTIC V1.1 ===","Candidatos XYZ nao confirmam spawn; XYZ_LIVE_MOB e posicao atual. MAP_MARKER e pixel/UI, nao mundo.","FORMAT XYZ = SPECIES | X | Y | Z | TYPE | SOURCE","MODULE_COORD = raw module coordinate; may be local map data, not confirmed world position."}
 local keys={};for k in pairs(counts) do keys[#keys+1]=k end;table.sort(keys)
 for _,k in ipairs(keys) do out[#out+1]="TOTAL "..k.."="..counts[k]..(limits[k] and " (LIMITADO)" or "") end
 for _,line in ipairs(lines) do out[#out+1]=line end
 return table.concat(out,"\n")
end
local busy=false
gui.Destroying:Connect(function() active=false end)
local function stage(name,fn)
 if not active or not gui.Parent then return end
 label.Text="Analisando "..name.."...\nAguarde; nao move o personagem."
 local ok=pcall(fn)
 if not ok then add("STATUS",name.." falhou; leitura parcial preservada") end
end
start.Activated:Connect(function()
 if busy then active=false;label.Text="Parando...";return end
 lines,seen,counts,limits={},{},{},{}
 busy=true;active=true;start.Text="PARAR SCAN"
 task.spawn(function()
  stage("mapa WILD",inspectMap)
  stage("WorldMap e VerdandiWilds",inspectMapModules)
  active=false;busy=false;start.Text="INICIAR SCAN"
  label.Text="Scan finalizado • "..#lines.." linhas\nClique em COPIAR LOG."
 end)
end)
copy.Activated:Connect(function()
 local result=report()
 local ok=type(setclipboard)=="function" and pcall(setclipboard,result)
 if ok then label.Text="Log copiado • "..#lines.." linhas\nCole aqui no chat."
 else print(result);label.Text="Clipboard indisponivel • log no console" end
end)
