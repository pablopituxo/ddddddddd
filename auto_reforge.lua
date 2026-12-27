-- Auto Reforge 0.4 - UI only, equipped Omnimon X pieces.
local P=game:GetService("Players").LocalPlayer
local PG=P:WaitForChild("PlayerGui")
local env=(getgenv and getgenv()) or _G
if env.SOV_REFORGE_STOP then pcall(env.SOV_REFORGE_STOP) end
local gui=Instance.new("ScreenGui")
gui.Name="SovereignsReforge";gui.DisplayOrder=99999;gui.ResetOnSpawn=false
gui.Parent=PG
local alive,running=true,false
local serial=0
local paidPending=nil
local logs={}
local slots={
 {"Head","ORNAMENT"},{"Cape","CAPE"},{"Top","TOP"},{"Bottom","BOTTOM"},
 {"Gloves","GLOVES"},{"Ring","RING"},{"Necklace","NECKLACE"},{"Earring","EARRING"}
}
local frame=Instance.new("Frame",gui)
frame.Size=UDim2.fromOffset(320,146);frame.Position=UDim2.new(.5,-160,0,45)
frame.BackgroundColor3=Color3.fromRGB(20,19,34)
Instance.new("UICorner",frame)
local function mk(class,text,x,y,w,h)
 local v=Instance.new(class,frame);v.Position=UDim2.fromOffset(x,y);v.Size=UDim2.fromOffset(w,h)
 v.BackgroundColor3=Color3.fromRGB(39,38,57);v.TextColor3=Color3.new(1,1,1)
 v.Font=Enum.Font.GothamBold;v.TextSize=14;v.Text=text
 Instance.new("UICorner",v)
 return v
end
local title=mk("TextLabel","REFORGE V0.4 | DAMAGE PERFECT",8,6,274,25)
title.BackgroundTransparency=1;title.TextColor3=Color3.fromRGB(255,205,70)
local exit=mk("TextButton","X",282,6,30,25)
local status=mk("TextLabel","Abra a Forge e inicie",8,35,304,55)
status.TextWrapped=true;status.BackgroundTransparency=1
local reserve=mk("TextBox","0",8,94,78,24)
reserve.PlaceholderText="Reserva";reserve.ClearTextOnFocus=false
local start=mk("TextButton","INICIAR",92,94,110,42)
local copy=mk("TextButton","COPIAR LOG",208,94,104,42)
local hint=mk("TextLabel","Bits reserva",8,119,78,18);hint.BackgroundTransparency=1;hint.TextSize=11
local function log(s)
 s=tostring(s);logs[#logs+1]=string.format("%.1f | %s",os.clock(),s)
 if #logs>500 then table.remove(logs,1) end
 status.Text=s
 print("[REFORGE] "..s)
end
local function clean(s)
 return (tostring(s or ""):gsub("<[^>]->",""):gsub("%s+"," "):match("^%s*(.-)%s*$")):upper()
end
local function vis(v)
 if not v or not v.Parent then return false end
 while v and v~=PG do
  if v:IsA("GuiObject") and not v.Visible then return false end
  if v:IsA("ScreenGui") and not v.Enabled then return false end
  v=v.Parent
 end
 return true
end
local function txt(v) return (v:IsA("TextLabel") or v:IsA("TextButton")) and clean(v.Text) or "" end
local function labels(root,direct)
 local out={}
 if root then
  for _,v in ipairs(direct and root:GetChildren() or root:GetDescendants()) do
   if vis(v) and (v:IsA("TextLabel") or v:IsA("TextButton")) then out[#out+1]=v end
  end
 end
 return out
end
local function unique(list)
 if #list==1 then return list[1] end
end
local function isButton(v)
 return v and (v.ClassName=="TextButton" or v.ClassName=="ImageButton")
end
local function button(root,text,direct)
 local list={}
 for _,v in ipairs(labels(root,direct)) do
  if isButton(v) and txt(v)==text then list[#list+1]=v end
 end
 return unique(list)
end
local mainCache
local forgeReason="GearUI nao encontrada"
local function slotButton(root,name)
 if not root then return nil end
 local category
 for _,s in ipairs(slots) do if s[1]==name then category=s[2];break end end
 if not category then return nil end
 local named,byLabel={},{}
 for _,v in ipairs(root:GetDescendants()) do
  if isButton(v) and vis(v) then
   local identified=false
   for _,l in ipairs(labels(v,true)) do
    if txt(l)==category then identified=true;break end
   end
   if identified then
    byLabel[#byLabel+1]=v
    if v.Name==name then named[#named+1]=v end
   end
  end
 end
 return unique(named) or unique(byLabel)
end
local function forgeTitle(v)
 return v.ClassName=="TextLabel" and txt(v):find("CINDERFORGE FORGE",1,true)~=nil
end
local function hasTitle(p)
 if not p or not vis(p) then return false end
 for _,v in ipairs(p:GetDescendants()) do
  if forgeTitle(v) and vis(v) then return true end
 end
 return false
end
local function forgePanel(p)
 if not hasTitle(p) then return false end
 for _,s in ipairs(slots) do if not slotButton(p,s[1]) then return false end end
 return true
end
local function main()
 if forgePanel(mainCache) then return mainCache end
 mainCache=nil
 local roots,candidates=0,{}
 local seen={}
 for _,g in ipairs(PG:GetChildren()) do
  if g.Name=="GearUI" then
   roots=roots+1
   -- Find both title and equipment buttons even in sibling Frames.
   for _,v in ipairs(g:GetDescendants()) do
    if forgeTitle(v) and vis(v) then
     local p=v.Parent
     while p and p~=PG do
      if forgePanel(p) then
       if not seen[p] then candidates[#candidates+1]=p;seen[p]=true end
       break
      end
      if p==g then break end
      p=p.Parent
     end
    end
   end
  end
 end
 mainCache=unique(candidates)
 if mainCache then return mainCache end
 if roots==0 then forgeReason="GearUI nao encontrada"
 elseif #candidates>1 then forgeReason="Mais de uma Forge valida"
 else forgeReason="Nenhum painel contem titulo e oito slots" end
 return nil
end
local function reportRoots()
 for _,g in ipairs(PG:GetChildren()) do
  if g.Name=="GearUI" then
   log("GEARUI | "..g:GetFullName().." | vis="..tostring(vis(g)).." | descendentes="..#g:GetDescendants())
   for _,v in ipairs(g:GetDescendants()) do
    local t=txt(v)
    for _,s in ipairs(slots) do
     if v.Name==s[1] or t==s[2] then
      log("  SLOT CANDIDATO | "..v:GetFullName().." | "..v.ClassName.." | vis="..tostring(vis(v)).." | "..t)
      break
     end
    end
   end
  end
 end
end
local function reportSlots(panel)
 local found=0
 for _,s in ipairs(slots) do
  local b=slotButton(panel,s[1])
  if b then
   found=found+1
   log("SLOT OK | "..s[2].." | "..b:GetFullName())
  else
   log("SLOT AUSENTE | "..s[2])
   for _,v in ipairs(panel:GetDescendants()) do
    if v.Name==s[1] or (v.ClassName=="TextLabel" and txt(v)==s[2]) then
     log("  CANDIDATO | "..v:GetFullName().." | "..v.ClassName.." | vis="..tostring(vis(v)))
    end
   end
  end
 end
 return found
end
local function modal()
 local m=main()
 if not m then return nil end
 local matches={}
 for _,v in ipairs(m:GetDescendants()) do
  if v.Name=="ReforgeBonuses" and vis(v) then matches[#matches+1]=v end
 end
 return unique(matches)
end
local function guard(token)
 if not alive or not running or serial~=token then error("Pausado",0) end
end
local function waitFor(fn,seconds,token)
 local untilAt=os.clock()+seconds
 repeat
  guard(token)
  local a,b,c=fn()
  if a then return a,b,c end
  task.wait(.12)
 until os.clock()>=untilAt
end
local VIM
pcall(function() VIM=game:GetService("VirtualInputManager") end)
local function click(b,method)
 if not b or not isButton(b) or not vis(b) then return false end
 if method==1 or method==2 then
  if type(firesignal)~="function" then return false end
  return pcall(function()
   if method==1 then firesignal(b.Activated,nil,1)
   else firesignal(b.MouseButton1Click) end
  end)
 end
 if not VIM then return false end
 return pcall(function()
  local p=b.AbsolutePosition+b.AbsoluteSize/2
  local sg=b:FindFirstAncestorOfClass("ScreenGui")
  if sg and not sg.IgnoreGuiInset then p=p+game:GetService("GuiService"):GetGuiInset() end
  VIM:SendMouseButtonEvent(p.X,p.Y,0,true,game,0)
  task.wait(.08)
  VIM:SendMouseButtonEvent(p.X,p.Y,0,false,game,0)
 end)
end
local function confirm(get,done,token)
 if done() then return true end
 for method=1,3 do
  guard(token)
  if done() then return true end
  if click(get(),method) and waitFor(done,1.8,token) then return true,method end
 end
 return false
end
local function need(ok,msg) if not ok then error(msg,0) end end
local function closeModal(token)
 need(confirm(function() return button(modal(),"X",true) end,function() return main()~=nil and modal()==nil end,token),"Janela de bonus nao fechou")
end
local function cash()
 local m=main();local nums={}
 for _,v in ipairs(labels(m,false)) do
  local n=txt(v):match("^BITS%s+([%d,]+)$")
  if n then nums[#nums+1]=tonumber((n:gsub(",",""))) end
 end
 return unique(nums)
end
local function selectedSlot(s)
 local m=main()
 for _,v in ipairs(labels(m,false)) do
  if txt(v):match("^"..s[2].."%s*%-%s*%d+ PIECES$") then return true end
 end
end
local function equipped(s)
 local m=main();local b=slotButton(m,s[1])
 if not b then return false end
 for _,l in ipairs(labels(b,false)) do
  if txt(l):match("^OMNIMONX .+ LV %d+$") then return true end
 end
 return false
end
local function wornRow(s)
 if not selectedSlot(s) or not equipped(s) then return nil end
 local m=main();local matches={}
 for _,scroll in ipairs(m:GetDescendants()) do
  if scroll:IsA("ScrollingFrame") and vis(scroll) then
   for _,row in ipairs(scroll:GetChildren()) do
    if isButton(row) and vis(row) then
     local title,bonus,worn
     for _,l in ipairs(labels(row,false)) do
      local t=txt(l)
      if t:match("^OMEGAMON X'S ") then title=t end
      if t:find("BONUS ",1,true) then bonus=t end
      if t:match("^LV %d+ WORN$") then worn=true end
     end
     if worn and title then matches[#matches+1]={row=row,name=title,bonus=bonus or ""} end
    end
   end
  end
 end
 return unique(matches)
end
local function bonusOnly(t)
 return clean(t):match("(BONUS .+)$") or ""
end
local function perfect(t)
 return bonusOnly(t)=="BONUS +4% DAMAGE (PERFECT)"
end
local function detail(s)
 local row=wornRow(s)
 if not row then return nil end
 local m=main()
 for _,v in ipairs(m:GetDescendants()) do
  if v:IsA("Frame") and vis(v) and button(v,"TAKE OFF",true) and button(v,"REFORGE",true) then
   local title,bonus
   for _,l in ipairs(labels(v,true)) do
    local t=txt(l)
    if t:match("^OMEGAMON X'S .+ LV %d+/%d+$") then title=t:gsub(" LV %d+/%d+$","") end
    if t:find("BONUS ",1,true) then bonus=t end
   end
   if title==row.name and bonusOnly(bonus)==bonusOnly(row.bonus) then
    return {name=title,bonus=bonusOnly(bonus),perfect=perfect(bonus)}
   end
  end
 end
end
local function selectPiece(s,token)
 closeModal(token)
 need(equipped(s),"Slot "..s[2].." nao confirmado como Omnimon X")
 need(confirm(function() local m=main();return slotButton(m,s[1]) end,function() return selectedSlot(s) end,token),"Slot nao confirmou: "..s[2])
 need(waitFor(function() return wornRow(s) end,3,token),"Peca WORN nao localizada")
 need(confirm(function() local r=wornRow(s);return r and r.row end,function() return detail(s) end,token),"Detalhes da peca nao confirmaram")
 return detail(s)
end
local function openModal(token)
 need(confirm(function() return button(main(),"REFORGE BONUSES",false) end,modal,token),"REFORGE BONUSES nao abriu")
end
-- A cell must be on the exact DAMAGE row and the gold PERFECT column.
-- Every row has five value TextLabels with nested TextButtons.
local function rows()
 local m=modal();local scroll=m and m:FindFirstChild("ScrollingFrame")
 if not scroll then return {} end
 local raw=labels(scroll,true)
 local headers,cells={},{}
 for _,l in ipairs(raw) do
  if l:IsA("TextLabel") then
   local b=l:FindFirstChildWhichIsA("TextButton")
   if b and vis(b) then
    if l.BackgroundColor3.R>.95 and l.BackgroundColor3.G>.72 and l.BackgroundColor3.B<.4 then
     cells[#cells+1]={label=l,button=b}
    end
   elseif txt(l)~="" and not txt(l):find("%%") and txt(l)~="BONUS" then
    headers[#headers+1]=l
   end
  end
 end
 local out={}
 for _,r in ipairs(headers) do
  local y=r.AbsolutePosition.Y+r.AbsoluteSize.Y/2
  local closest,dist
  for _,c in ipairs(cells) do
   local dy=math.abs(c.label.AbsolutePosition.Y+c.label.AbsoluteSize.Y/2-y)
   if dy<=math.max(4,r.AbsoluteSize.Y*.45) and (not dist or dy<dist) then closest,dist=c,dy end
  end
  if closest then out[txt(r)]=closest end
 end
 return out
end
local function cell(name)
 local c=rows()[name]
 if name=="DAMAGE" and c and txt(c.label)~="+4%" then return nil end
 return c and c.button
end
local function selectionCount()
 for _,v in ipairs(labels(modal(),true)) do
  local t=txt(v)
  local n=t:match("STOPS ON ANY OF THE (%d+) LIT BONUS")
  if n then return tonumber(n) end
  if t:find("TAP THE LOWEST QUALITY",1,true) then return 0 end
 end
end
local function flip(name,token)
 local old=selectionCount()
 for method=1,3 do
  guard(token)
  -- Free selection clicks only; never use this retry mechanism for paid spins.
  if click(cell(name),method) then
   local n=waitFor(function()
    local c=selectionCount()
    if c~=nil and c~=old then return c end
   end,.9,token)
   if n~=nil then return n,method end
  end
 end
 error("Selecao nao confirmou: "..name,0)
end
local function markPerfect(token)
 need(cell("DAMAGE"),"Celula DAMAGE +4% PERFECT nao localizada")
 local count=selectionCount()
 if count==nil then count=flip("DAMAGE",token) end
 -- Clear any existing filters without spending. Checking zero before the
 -- final click proves that the sole selected filter is the target cell.
 if count==1 then
  count=flip("DAMAGE",token)
 end
 if count~=0 then
  -- Safer to stop than guess which unrelated threshold is selected.
  error("Ha outros filtros marcados. Desmarque todos e inicie novamente.",0)
 end
 local n,method=flip("DAMAGE",token)
 need(n==1 and selectionCount()==1,"Selecao exclusiva de DAMAGE PERFECT nao confirmada")
 return method
end
local function finishedNotice()
 for _,l in ipairs(labels(modal(),true)) do
  local t=txt(l)
  if t:find("NOTHING YOU PICKED IN ",1,true) and t:find("SPINS",1,true) then return true end
 end
end
local function receipt(p)
 local after=cash()
 local piece=detail(p.slot)
 if after and after<p.before and piece and piece.name==p.name
  and (piece.perfect or finishedNotice()) then return piece end
end
local function run(token)
 local keep=tonumber((reserve.Text:gsub(",","")))
 need(keep and keep>=0,"Reserva invalida")
 local panel=main()
 if not panel then reportRoots() end
 need(panel,"Forge nao confirmada | "..forgeReason)
 log("FORGE OK | "..panel:GetFullName())
 if paidPending then
  need(waitFor(function() return receipt(paidPending) end,40,token),"Lote anterior pendente. Confira o resultado na Forge.")
  paidPending=nil
 end
 closeModal(token)
 panel=waitFor(main,3,token)
 need(panel,"Forge nao confirmou apos fechar bonus")
 need(reportSlots(panel)==#slots,"Slots nao confirmados; copie o log")
 local initial=cash()
 need(initial,"Bits nao confirmados")
 local complete=0
 for _,s in ipairs(slots) do
  guard(token)
  local d=selectPiece(s,token)
  log(s[2].." | "..d.bonus)
  while not d.perfect do
   guard(token)
   local method
   openModal(token)
   method=markPerfect(token)
   local fresh=detail(s)
   need(fresh and fresh.name==d.name,"Peca mudou antes do reforge")
   if fresh.perfect then d=fresh;break end
   local before=cash()
   need(before and before-keep>=100000,"Bits insuficientes para 25 spins com a reserva")
   need(button(modal(),"25 SPINS",true),"Selecione 25 SPINS no jogo")
   need(selectionCount()==1,"Filtro exclusivo perdeu confirmacao")
   local b=button(modal(),"AUTO REFORGE",true)
   need(b,"AUTO REFORGE indisponivel")
   log(s[2].." | DAMAGE PERFECT marcado | 25 spins | Bits "..before)
   -- Exactly one paid click. A timeout pauses, never retries an uncertain purchase.
   need(method==1 or method==2,"Clique pago seguro indisponivel; nao gastei Bits")
   guard(token)
   paidPending={slot=s,before=before,name=d.name}
   need(click(b,method),"Clique pago nao confirmado")
   local result=waitFor(function() return receipt(paidPending) end,40,token)
   need(result,"Resultado/consumo nao confirmado. Confira a Forge antes de retomar.")
   task.wait(.6);guard(token)
   d=detail(s)
   need(d and d.name==fresh.name,"Peca nao confirmou apos reforge")
   paidPending=nil
   log(s[2].." | "..d.bonus.." | gastos "..(initial-(cash() or initial)))
  end
  closeModal(token)
  complete=complete+1
  log("OK "..complete.."/8 | "..s[2].." | DAMAGE +4% PERFECT")
 end
 log("Concluido: 8/8 DAMAGE +4% PERFECT")
end
start.Activated:Connect(function()
 if running then running=false;serial=serial+1;start.Text="INICIAR";log("Pausado. Lote enviado pode terminar.");return end
 running=true;serial=serial+1;local token=serial;start.Text="PAUSAR"
 task.spawn(function()
  local ok,err=pcall(run,token)
  if token~=serial then return end
  running=false;start.Text="INICIAR"
  if not ok then log("PAUSADO | "..tostring(err)) end
 end)
end)
copy.Activated:Connect(function()
 if type(setclipboard)=="function" then setclipboard(table.concat(logs,"\n"));copy.Text="COPIADO" end
end)
env.SOV_REFORGE_STOP=function()
 alive=false;running=false;serial=serial+1
 if gui.Parent then gui:Destroy() end
end
exit.Activated:Connect(env.SOV_REFORGE_STOP)
log("Abra a Forge | oito pecas | somente DAMAGE PERFECT")
