-- Sovereigns: mapeamento de SEALS, uma leitura por card.
-- Abra Seal Master, selecione ALL, pause os outros scripts e execute.
-- Apenas seleciona cards, nao compra, nao vende e nao usa itens.
local P=game:GetService("Players").LocalPlayer
local PG=P:WaitForChild("PlayerGui")
local GS=game:GetService("GuiService")
local VIM
pcall(function() VIM=game:GetService("VirtualInputManager") end)
local old=PG:FindFirstChild("SovereignsSealMapper")
if old then old:Destroy() end
local gui=Instance.new("ScreenGui",PG)
gui.Name="SovereignsSealMapper";gui.ResetOnSpawn=false;gui.DisplayOrder=200
local frame=Instance.new("Frame",gui)
frame.AnchorPoint=Vector2.new(1,1);frame.Position=UDim2.new(1,-12,1,-12)
frame.Size=UDim2.fromOffset(285,95);frame.BackgroundColor3=Color3.fromRGB(17,24,39)
frame.BorderSizePixel=0
Instance.new("UICorner",frame).CornerRadius=UDim.new(0,10)
local label=Instance.new("TextLabel",frame)
label.Position=UDim2.fromOffset(8,5);label.Size=UDim2.fromOffset(269,48)
label.BackgroundTransparency=1;label.Font=Enum.Font.GothamMedium
label.TextColor3=Color3.fromRGB(235,242,249);label.TextSize=13;label.TextWrapped=true
label.Text="Mapeando Seal Master..."
local running=true
local result=""
local catalog,processed={},{}
local function btn(txt,x,w,fn)
 local b=Instance.new("TextButton",frame)
 b.Position=UDim2.fromOffset(x,58);b.Size=UDim2.fromOffset(w,29)
 b.BackgroundColor3=Color3.fromRGB(31,65,74);b.TextColor3=Color3.fromRGB(230,250,248)
 b.Font=Enum.Font.GothamBold;b.TextSize=12;b.Text=txt
 Instance.new("UICorner",b).CornerRadius=UDim.new(0,6)
 b.Activated:Connect(fn)
 return b
end
local function clipboard(s)
 return pcall(function()
  if type(setclipboard)=="function" then setclipboard(s) else error("clipboard indisponivel") end
 end)
end
btn("COPIAR",8,126,function()
 if result~="" then
  local ok=clipboard(result)
  label.Text=ok and "Resultado copiado. Cole no chat." or "Clipboard indisponivel; veja o console."
 end
end)
btn("PARAR / FECHAR",142,135,function()
 if running then running=false;label.Text="Encerrando e salvando parcial..." else gui:Destroy() end
end)
local function clean(s)
 return tostring(s or ""):gsub("<[^>]+>",""):gsub("%s+"," "):match("^%s*(.-)%s*$")
end
local function norm(s) return clean(s):upper():gsub("[^%w]","") end
local function vis(v)
 while v and v~=PG do
  if v:IsA("GuiObject") and not v.Visible then return false end
  if v:IsA("LayerCollector") and not v.Enabled then return false end
  v=v.Parent
 end
 return v==PG
end
local function textNodes(scope)
 local out={}
 if not scope then return out end
 if (scope:IsA("TextLabel") or scope:IsA("TextButton")) and vis(scope) and clean(scope.Text)~="" then out[#out+1]=scope end
 for _,v in ipairs(scope:GetDescendants()) do
  if (v:IsA("TextLabel") or v:IsA("TextButton")) and vis(v) and clean(v.Text)~="" then out[#out+1]=v end
 end
 return out
end
local diagnostics={}
-- Descobre a tela por mais de um sinal independente. Nao depende do titulo.
local function getRoot()
 local best,score=nil,0
 for _,root in ipairs(PG:GetChildren()) do
  if root~=gui and vis(root) then
   local title,where,collected,sell,found=false,false,false,false,false
   local filters={}
   for _,v in ipairs(textNodes(root)) do
    local t=norm(v.Text)
    if t:find("SEALMASTER",1,true) then title=true end
    if t:sub(1,5)=="WHERE" then where=true end
    if t:sub(1,9)=="COLLECTED" then collected=true end
    if t=="SELLEXTRAS" then sell=true end
    if t:match("^FOUND%d+%d+$") then found=true end
    if t=="ATTACK" or t=="FSKILL" or t=="ESKILL" or t=="HEALTH" or t=="DEFENSE" or t=="DIGISOUL" then filters[t]=true end
   end
   local n=0;for _ in pairs(filters) do n=n+1 end
   local points=(title and 6 or 0)+(where and 4 or 0)+(collected and 4 or 0)+(sell and 3 or 0)+(found and 2 or 0)+n
   if points>score and (title or (where and collected) or (sell and n>=3)) then best=root;score=points end
  end
 end
 return best
end
local function collectDiagnostics(root)
 local out={"=== DIAGNOSTICO SEAL MASTER ==="}
 local tops={}
 for _,o in ipairs(PG:GetChildren()) do
  if o~=gui then tops[#tops+1]=o.Name.." ("..o.ClassName..", visible="..tostring(vis(o))..")" end
 end
 out[#out+1]="PLAYERGUI: "..table.concat(tops,", ")
 if root then out[#out+1]="ROOT: "..root:GetFullName() end
 local n=0
 for _,v in ipairs((root or PG):GetDescendants()) do
  if (v:IsA("TextLabel") or v:IsA("TextButton")) and not v:IsDescendantOf(gui) then
   local t=norm(v.Text)
   local relevant=t:find("SEALMASTER",1,true) or t=="SEALS" or t:sub(1,5)=="WHERE" or t:sub(1,9)=="COLLECTED" or t=="SELLEXTRAS" or t=="ATTACK" or t=="FSKILL" or t=="ESKILL" or t:match("^FOUND%d+")
   if root and (t=="NORMAL" or t=="BRONZE" or t=="NOTFOUND" or t=="PLATINUM") then relevant=true end
   if relevant and n<40 then
    n=n+1
    local button=v:FindFirstAncestorOfClass("GuiButton")
    local scroll=v:FindFirstAncestorOfClass("ScrollingFrame")
    out[#out+1]=v:GetFullName().." | visible="..tostring(vis(v)).." | "..clean(v.Text).." | button="..tostring(button and button.Name).." | scroll="..tostring(scroll and scroll.Name)
   end
  end
 end
 if n==0 then out[#out+1]="Nenhum texto relacionado a seals encontrado." end
 diagnostics=out
end
local ranks={NORMAL=true,BRONZE=true,SILVER=true,GOLD=true,PLATINUM=true,MASTER=true,["NOT FOUND"]=true}
local categories={"ATTACK","F SKILL","E SKILL","HEALTH","DEFENSE","DIGI-SOUL","SPEED","BLOCK"}
local catset={}
for _,v in ipairs(categories) do catset[v]=true end
local function number(s)
 return tonumber((tostring(s):gsub("[,%.]","")))
end
local function parseCard(scope)
 local names,rank,totalRank,counts={},nil,0,0
 for _,t in ipairs(textNodes(scope)) do
  local text=clean(t.Text);local up=text:upper()
  if ranks[up] then rank=up;totalRank=totalRank+1
  elseif up:match("^%d[%d,%.]*%s*/%s*%d[%d,%.]*$") then counts=counts+1
  elseif up~="BUTTON" and up~="TEXTBUTTON" and up~="LABEL" and not catset[up] and not up:find("DAMAGE",1,true) and not up:find("RECHARGE",1,true)
   and not up:find("MOVEMENT",1,true) and not up:find("BONUS",1,true)
   and not up:find("MAX HP",1,true) and not up:find("SPEED",1,true)
   and not up:find("TAKEN",1,true) and not up:find("BLOCK",1,true)
   and not up:find("SEAL MASTER",1,true) and not up:match("^%+") and not up:match("^%d")
   and norm(up):match("%a") then
   names[#names+1]=text
  end
 end
 if totalRank==1 and (counts==1 or (rank=="MASTER" and counts==0)) and #names==1 and rank then return names[1],rank end
end
local function findCards(root)
 local rows,seen={},{}
 for _,b in ipairs(root:GetDescendants()) do
  if b:IsA("GuiButton") and vis(b) then
   local scroll=b:FindFirstAncestorOfClass("ScrollingFrame")
   if scroll and scroll:IsDescendantOf(root) then
    local scope=b
    for _=1,3 do
     if not scope or scope==scroll then break end
     local name,rank=parseCard(scope)
     if name then
      local key=norm(name)
      if not seen[key] then rows[#rows+1]={b=b,scroll=scroll,name=name,key=key,rank=rank};seen[key]=true end
      break
     end
     scope=scope.Parent
    end
   end
  end
 end
 table.sort(rows,function(a,b) return a.key<b.key end)
 return rows
end
local function sourceType(where)
 local w=where:upper()
 local wild=w:find("WILD",1,true)~=nil
 local boss=w:find("BOSS",1,true)~=nil or w:find("RAID",1,true)~=nil or w:find("DUNGEON",1,true)~=nil
 if wild and boss then return "MIXED" elseif wild then return "WILD" elseif boss then return "BOSS" end
 return "UNKNOWN"
end
local function detail(root,wanted)
 for _,v in ipairs(textNodes(root)) do
  local head=clean(v.Text):upper():match("^(.+)%s+SEAL$")
  if head and norm(head)==wanted and not v:FindFirstAncestorOfClass("ScrollingFrame") then
   local scope=v.Parent
   for _=1,6 do
    if not scope then break end
    local where,collected,category
    for _,t in ipairs(textNodes(scope)) do
     local raw=clean(t.Text);local s=raw:upper()
     local w=s:match("^WHERE%s*:%s*(.+)$")
     if w then where=raw end
     local q=s:match("^COLLECTED%s*:?%s*(%d[%d,%.]*)%s*/")
     if q then collected=number(q) end
     for _,cat in ipairs(categories) do
      if s:sub(-#cat)==cat and (s:find("·",1,true) or s:find("•",1,true)) and not s:find("WHERE",1,true) then category=cat end
     end
    end
    if where and collected~=nil and category then
     return {name=head,category=category,where=where,collected=collected,kind=sourceType(where)}
    end
    if scope==root then break end
    scope=scope.Parent
   end
  end
 end
end
local function waitDetail(root,key,seconds)
 local untilAt=os.clock()+seconds
 local previous
 repeat
  if not running or not gui.Parent or not vis(root) then return end
  local d=detail(root,key)
  if d and previous and d.where==previous.where and d.collected==previous.collected and d.category==previous.category then return d end
  previous=d
  task.wait(.12)
 until os.clock()>=untilAt
end
local function clickCard(row,method)
 local b,sc=row.b,row.scroll
 if not b.Parent or not vis(b) or not running then return false end
 if method<=2 then
  if type(firesignal)~="function" then return false end
  return pcall(function()
   if method==1 then firesignal(b.Activated,nil,1) else firesignal(b.MouseButton1Click) end
  end)
 end
 if not VIM then return false end
 -- Para clique virtual, primeiro traz o card para dentro do scroll.
 local p=b.AbsolutePosition+b.AbsoluteSize/2
 local y=sc.CanvasPosition.Y+p.Y-sc.AbsolutePosition.Y-sc.AbsoluteWindowSize.Y/2
 local maxY=math.max(0,sc.AbsoluteCanvasSize.Y-sc.AbsoluteWindowSize.Y)
 sc.CanvasPosition=Vector2.new(sc.CanvasPosition.X,math.clamp(y,0,maxY));task.wait(.15)
 p=b.AbsolutePosition+b.AbsoluteSize/2
 local a,z=sc.AbsolutePosition,sc.AbsoluteWindowSize
 if p.X<a.X or p.X>a.X+z.X or p.Y<a.Y or p.Y>a.Y+z.Y or not vis(b) then return false end
 local sg=b:FindFirstAncestorOfClass("ScreenGui")
 if sg and not sg.IgnoreGuiInset then p=p+GS:GetGuiInset() end
 return pcall(function()
  VIM:SendMouseButtonEvent(p.X,p.Y,0,true,game,0)
  task.wait(.07)
  VIM:SendMouseButtonEvent(p.X,p.Y,0,false,game,0)
 end)
end
local function readCard(root,row)
 local d
 if detail(root,row.key) then d=waitDetail(root,row.key,.3);if d then return d end end
 for method=1,3 do
  if not running then return end
  if clickCard(row,method) then
   d=waitDetail(root,row.key,1.5)
   if d then return d end
  end
 end
end
local function count(t)
 local n=0;for _ in pairs(t) do n=n+1 end;return n
end
local function esc(s) return clean(s):gsub("|","/") end
local function finish(expected,reason)
 local list,miss={},{}
 local wild,boss,unknown=0,0,0
 for _,d in pairs(catalog) do
  list[#list+1]=d
  if d.kind=="WILD" or d.kind=="MIXED" then wild=wild+1
  elseif d.kind=="BOSS" then boss=boss+1 else unknown=unknown+1 end
 end
 table.sort(list,function(a,b) return norm(a.name)<norm(b.name) end)
 for key,n in pairs(processed) do if not catalog[key] then miss[#miss+1]=n end end
 table.sort(miss)
 local lines={"=== SOVEREIGNS SEAL CATALOG V0.2 ===",
  "READ="..#list.." | EXPECTED="..tostring(expected or "?").." | WILD/MIXED="..wild.." | BOSS="..boss.." | UNKNOWN="..unknown,
  "STATUS="..tostring(reason),"FORMAT=NAME | CATEGORY | COLLECTED | TYPE | WHERE"}
 for _,d in ipairs(list) do
  lines[#lines+1]=esc(d.name).." | "..esc(d.category).." | "..d.collected.." | "..d.kind.." | "..esc(d.where)
 end
 if #miss>0 then lines[#lines+1]="UNREAD: "..table.concat(miss,", ") end
 if #diagnostics>0 then for _,line in ipairs(diagnostics) do lines[#lines+1]=line end end
 result=table.concat(lines,"\n")
 local ok=clipboard(result)
 pcall(function() if type(getgenv)=="function" then getgenv().SOV_SEAL_CATALOG=list end end)
 pcall(function() if type(writefile)=="function" then writefile("Sovereigns_SealCatalog.txt",result) end end)
 print(result)
 running=false
 if gui.Parent then label.Text="Lidos: "..#list.." | Selvagens: "..wild.." | Boss: "..boss.."\n"..(ok and "Copiado! Cole no chat." or "Use o console / arquivo.") end
end
task.spawn(function()
 local expected
 local ok,err=pcall(function()
  local root
  local deadline=os.clock()+12
  repeat
   if not running or not gui.Parent then finish(nil,"PARCIAL - cancelado");return end
   root=getRoot()
   if root then break end
   label.Text="Aguardando Seal Master...\nAbra o menu SEALS e selecione ALL."
   task.wait(.4)
  until os.clock()>=deadline
  if not root then collectDiagnostics();error("Seal Master nao localizado apos 12s.") end
  for _,v in ipairs(textNodes(root)) do
   local n=clean(v.Text):upper():match("FOUND%s+%d+%s*/%s*(%d+)")
   if n then expected=tonumber(n);break end
  end
  local rows=findCards(root)
  if #rows==0 then
   local retry=os.clock()+3
   while running and #rows==0 and os.clock()<retry do task.wait(.25);rows=findCards(root) end
   if #rows==0 then collectDiagnostics(root);error("Tela localizada, mas nenhum card reconhecido.") end
  end
  local sc=rows[1].scroll;local initial=sc.CanvasPosition
  -- Se a lista renderiza por pagina, percorre todos os trechos do scroll.
  local page=0
  local loops=0
  while running and gui.Parent and vis(root) do
   loops=loops+1;if loops>250 then break end
   rows=findCards(root)
   local row
   for _,r in ipairs(rows) do if not processed[r.key] then row=r;break end end
   if row then
    processed[row.key]=row.name
    label.Text="Mapeando: "..row.name.."\n"..count(catalog).." lidos / "..tostring(expected or "?")
    local d=readCard(root,row)
    if d then catalog[row.key]=d end
    task.wait(.08)
   else
    if not sc.Parent then break end
    local maxY=math.max(0,sc.AbsoluteCanvasSize.Y-sc.AbsoluteWindowSize.Y)
    if page>=maxY then break end
    page=math.min(maxY,page+math.max(1,sc.AbsoluteWindowSize.Y*.75))
    sc.CanvasPosition=Vector2.new(initial.X,page);task.wait(.35)
   end
  end
  if sc.Parent then sc.CanvasPosition=initial end
  local complete=running and vis(root) and (not expected or count(catalog)>=expected) and count(catalog)==count(processed)
  if count(catalog)==0 then collectDiagnostics(root) end
  finish(expected,complete and "SCAN COMPLETE" or "PARCIAL - confira READ, EXPECTED e UNREAD")
 end)
 if not ok then finish(expected,"ERRO: "..tostring(err)) end
end)
