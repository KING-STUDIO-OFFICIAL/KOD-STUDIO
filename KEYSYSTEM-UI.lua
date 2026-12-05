local a=Color3 .fromRGB
local b=UDim2 .new
local c=Instance.new
local d=Vector2 .new
local e=UDim.new
local f=Enum.EasingStyle
local g={}
local h={}
local function i(j)
local k=h[j]
if k~=nil then
return k
end
local l=g[j]
if not l then
error("module not found: "..tostring(j))
end
local m=l()
h[j]=m
return m
end
g["m0"]=function()
local j=game:GetService("Lighting")
local k={}
local l={stripe="1",pill="2",island="3",ring="4",solid="5"}
function k.new(m)
local n=m.C
local o,p,q,r=m.make,m.frame,m.text,m.round
local s,t,u=m.tween,m.prep,m.fade
local v,w,x=m.root,m.cfg,m.images
local y,z=m.FONT,m.FONT_BOLD
local A=m.markBoldFont
local B=w.NOTIF_W
local C=w.NOTIF_TRANSPARENCY
local D=w.NOTIF_COLOR
local E=w.NOTIF_BLUR
local F=260
local G=28
local H=4
local I=a(255,255,255)
local J=a(11,11,11)
local K={key={x.KEY,18},submit={x.SUBMIT,18},link={x.LINK,18},discord={x.DISCORD,18},close={x.CLOSE_ICON,14},moon={x.MOON_ICON,14}}
local function L(M)
if M=="success"then
return n.success
elseif M=="warn"then
return n.warn
elseif M=="error"then
return n.error
end
return n.accent
end
local function M(N)
local O=0.299*N.R+0.587*N.G+0.114*N.B
return O>0.55 and J or I
end
local function N()
return D=="bg"and n.card or n.btn2
end
local O=o("Frame",{AnchorPoint=d(1,1),Position=b(1,-16,1,-8),Size=b(0,B,1,-16),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=20},v)
o("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Bottom,HorizontalAlignment=Enum.HorizontalAlignment.Right},O)
local P=o("Frame",{AnchorPoint=d(0.5,0),Position=b(0.5,0,0,12),Size=b(0,F,1,-24),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=20},v)
o("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Top,HorizontalAlignment=Enum.HorizontalAlignment.Center},P)
local Q=0
local R={}
local S={effect=nil,users=0}
function S.to(T,U)
if E<=0 then
return
end
if not S.effect then
local V,W=pcall(function()
local V=c("BlurEffect")
V.Name="AirflowBlur"
V.Size=0
V.Parent=j
return V
end)
if not V then
return
end
S.effect=W
end
s(S.effect,U,{Size=T})
end
function S.acquire()
S.users+=1
S.to(E,0.35)
end
function S.release()
S.users=math.max(S.users-1,0)
if S.users==0 and S.effect then
S.to(0,0.5)
end
end
v.Destroying:Connect(function()
if S.effect then
S.effect:Destroy()
S.effect=nil
end
end)
local function T(U,V,W)
return o("Frame",{LayoutOrder=Q,Size=b(0,V,0,W+8),BackgroundTransparency=1,BorderSizePixel=0},U)
end
local function U(V,W,X,Y)
W.BorderSizePixel=0
W.AutoButtonColor=false
W.ClipsDescendants=true
W.Text=""
local Z=o("TextButton",W,V)
r(Z,X,Y)
local aa=Z:FindFirstChildOfClass("UIStroke")
if aa then
aa.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
aa.Transparency=0.35
end
return Z
end
local function V(W,X,Y,Z,aa,ab,ac,ad,ae)
local af=q(W,X,Y,Z,aa,ab,ac,ad)
if ae then
A(af)
end
af.TextTruncate=Enum.TextTruncate.AtEnd
return af
end
local function W(X,Y,Z,aa)
return o("ImageLabel",{AnchorPoint=d(0.5,0.5),Position=b(0.5,0,0.5,0),Size=b(0,aa,0,aa),BackgroundTransparency=1,Image=Y[1],ImageColor3=Z},X)
end
local function X(Y,Z,aa)
local ab,ac=B,62
local ad=T(O,ab,ac)
local ae=U(ad,{Position=b(0,40,0,0),Size=b(0,ab,0,ac),BackgroundColor3=n[D],BackgroundTransparency=C},10,n.stroke)
r(p(ae,8,10,3,ac-20,aa,0),2)
V(ae,Y,22,11,ab-36,18,13,n.text,true)
V(ae,Z,22,30,ab-36,16,12,n.muted)
local af=ab-44
r(p(ae,22,ac-9,af,2,aa,0.8),1)
local ag=p(ae,22,ac-9,af,2,aa,0)
r(ag,1)
return{wrapper=ad,toast=ae,startPos=b(0,40,0,0),restPos=b(0,0,0,0),baseColor=n[D],hoverColor=N(),progress=function(ah)
s(ag,0.06,{Size=b(0,math.floor(af*ah),0,2)},f.Linear)
end}
end
local function Y(Z)
return(Z:gsub("&","&amp;"):gsub("<","&lt;"):gsub(">","&gt;"))
end
local function Z(aa,ab,ac,ad)
local ae=36
local af=o("Frame",{LayoutOrder=Q,Size=b(0,B,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,BorderSizePixel=0},O)
o("UIPadding",{PaddingBottom=e(0,8)},af)
local ag=U(af,{AnchorPoint=d(1,0),Position=b(1,40,0,0),Size=b(0,0,0,0),AutomaticSize=Enum.AutomaticSize.XY,BackgroundColor3=n[D],BackgroundTransparency=C},ae/2,n.stroke)
o("UISizeConstraint",{MinSize=d(0,ae)},ag)
o("UIPadding",{PaddingLeft=e(0,6),PaddingRight=e(0,14),PaddingTop=e(0,6),PaddingBottom=e(0,6)},ag)
o("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=e(0,8)},ag)
local ah=o("Frame",{LayoutOrder=1,Size=b(0,24,0,24),BackgroundColor3=ac,BorderSizePixel=0},ag)
o("UICorner",{CornerRadius=e(1,0)},ah)
W(ah,ad,M(ac),math.min(ad[2],14))
local ai="<b>"..Y(aa).."</b>"
if ab~=""then
ai=ai..'  <font color="#'..n.muted:ToHex()..'">'..Y(ab).."</font>"
end
local aj=o("TextLabel",{LayoutOrder=2,Size=b(0,0,0,0),AutomaticSize=Enum.AutomaticSize.XY,BackgroundTransparency=1,BorderSizePixel=0,RichText=true,TextWrapped=true,Text=ai,TextSize=13,TextColor3=n.text,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,FontFace=y},ag)
o("UISizeConstraint",{MaxSize=d(B-52,math.huge)},aj)
return{wrapper=af,toast=ag,startPos=b(1,40,0,0),restPos=b(1,0,0,0),baseColor=n[D],hoverColor=N()}
end
local function aa(ab,ac,ad,ae)
local af,ag=F,52
local ah=a(42,42,48)
local ai=T(P,af,ag)
local aj=U(ai,{AnchorPoint=d(0.5,0),Position=b(0.5,0,0,-70),Size=b(0,ag,0,ag),BackgroundColor3=a(0,0,0),BackgroundTransparency=0.06},ag/2,ah)
local ak=p(aj,10,10,32,32,ad,0)
o("UICorner",{CornerRadius=e(1,0)},ak)
W(ak,ae,M(ad),ae[2])
V(aj,ab,54,9,af-70,16,13,a(244,244,245),true)
V(aj,ac,54,27,af-70,14,12,a(154,154,162))
return{wrapper=ai,toast=aj,baseColor=a(0,0,0),hoverColor=a(22,22,26),enter=function(al)
u(al,1,0.25)
s(aj,0.4,{Position=b(0.5,0,0,0)},f.Quint)
task.delay(0.12,function()
s(aj,0.5,{Size=b(0,af,0,ag)},f.Quint)
end)
end,leave=function(al)
u(al,0,0.25)
s(aj,0.3,{Size=b(0,ag,0,ag)},f.Quint,Enum.EasingDirection.In)
task.delay(0.15,function()
s(aj,0.3,{Position=b(0.5,0,0,-70)},f.Quint,Enum.EasingDirection.In)
end)
end}
end
local function ab(ac,ad,ae,af)
local ag,ah=B,60
local ai=T(O,ag,ah)
local aj=U(ai,{Position=b(0,40,0,0),Size=b(0,ag,0,ah),BackgroundColor3=n[D],BackgroundTransparency=C},10,n.stroke)
local ak=p(aj,10,10,40,40)
local al={}
for am=0,G-1 do
local an=(am/G)*math.pi*2-math.pi/2
local ao=o("Frame",{AnchorPoint=d(0.5,0.5),Position=b(0.5+math.cos(an)*0.425,0,0.5+math.sin(an)*0.425,0),Size=b(0,3,0,3),BackgroundColor3=ae,BorderSizePixel=0},ak)
o("UICorner",{CornerRadius=e(1,0)},ao)
al[#al+1]=ao
end
W(ak,af,m.tintIcons and ae or I,math.min(af[2],18))
V(aj,ac,62,11,ag-76,18,13,n.text,true)
V(aj,ad,62,31,ag-76,16,12,n.muted)
local am=G
return{wrapper=ai,toast=aj,startPos=b(0,40,0,0),restPos=b(0,0,0,0),baseColor=n[D],hoverColor=N(),progress=function(an)
local ao=math.ceil(an*G)
if ao>=am then
return
end
for ap=ao+1,am do
s(al[ap],0.15,{BackgroundTransparency=0.82})
end
am=ao
end}
end
local function ac(ad,ae,af,ag)
local ah,ai=B,58
local aj=M(af)
local ak=T(O,ah,ai)
local al=U(ak,{Position=b(0,40,0,0),Size=b(0,ah,0,ai),BackgroundColor3=af,BackgroundTransparency=0.04},10,nil)
local am=p(al,14,(ai-22)/2,22,22)
W(am,ag,aj,math.min(ag[2]+4,22))
V(al,ad,48,10,ah-62,18,13,aj,true)
V(al,ae,48,30,ah-62,16,12,aj:Lerp(af,0.35))
return{wrapper=ak,toast=al,startPos=b(0,40,0,0),restPos=b(0,0,0,0),baseColor=af,hoverColor=af:Lerp(I,0.12)}
end
local ad={["1"]=X,["2"]=Z,["3"]=aa,["4"]=ab,["5"]=ac}
local function ae()
local af=m.getStyle and m.getStyle()or"1"
local ag=(tostring(af):lower():gsub("%s+",""))
ag=l[ag]or ag
return ad[ag]and ag or"1"
end
local function af()
return ad[ae()]
end
local function ag(ah,ai,aj,ak,al)
aj=aj or"info"
al=al or 3.5
ah=tostring(ah or"")
ai=tostring(ai or"")
local am=L(aj)
local an=K[ak]or(aj=="error"and K.close or K.key)
Q+=1
S.acquire()
local ao=af()(ah,ai,am,an)
local ap,aq=ao.wrapper,ao.toast
local ar=t(aq)
u(ar,0)
local as={}
local at=false
function as.dismiss()
if at then
return
end
at=true
S.release()
local au=table.find(R,as)
if au then
table.remove(R,au)
end
if ao.leave then
ao.leave(ar)
else
u(ar,0,0.25)
s(aq,0.3,{Position=ao.startPos},f.Quint,Enum.EasingDirection.In)
end
task.delay(0.28,function()
local av=ap.Size
local aw=ap.AbsoluteSize.Y
ap.AutomaticSize=Enum.AutomaticSize.None
ap.Size=b(av.X.Scale,av.X.Offset,0,aw)
s(ap,0.2,{Size=b(av.X.Scale,av.X.Offset,0,0)})
task.delay(0.22,function()
ap:Destroy()
end)
end)
end
aq.MouseButton1Click:Connect(as.dismiss)
if ao.enter then
ao.enter(ar)
else
u(ar,1,0.3)
s(aq,0.45,{Position=ao.restPos},f.Quint)
end
local au,av=false,0
aq.MouseEnter:Connect(function()
if at then
return
end
au=true
av=os.clock()
s(aq,0.15,{BackgroundColor3=ao.hoverColor})
end)
aq.MouseLeave:Connect(function()
if at then
return
end
au=false
s(aq,0.15,{BackgroundColor3=ao.baseColor})
end)
task.spawn(function()
local aw=al
local ax=os.clock()
local ay=ax
while not at do
task.wait(0.05)
local az=os.clock()
if not(au and az-av<8)then
aw-=az-ay
end
ay=az
if ao.progress and az-ax>0.35 then
ao.progress(math.clamp(aw/al,0,1))
end
if aw<=0 then
as.dismiss()
break
end
end
end)
table.insert(R,as)
while#R>H do
R[1].dismiss()
end
return as
end
local function ah()
for ai=#R,1,-1 do
R[ai].dismiss()
end
end
return{notify=ag,dismissAll=ah,styleKey=ae,blur=S}
end
return k
end
g["m3"]=function()
local j=game:GetService("TweenService")
local k=game:GetService("Players")
local l=game:GetService("HttpService")
local m=game:GetService("MarketplaceService")
local n=k.LocalPlayer
local o=i("m10")
local p=i("m0")
local q=i("m11")
local r=i("m9")
local s=i("m5")
local t=i("m8")
local u=i("m6")
local v=i("m2")
local w=Font.new(o.FONT,Enum.FontWeight.Regular,Enum.FontStyle.Normal)
local x=Font.new(o.FONT,Enum.FontWeight.Bold,Enum.FontStyle.Normal)
local y=o.GLOW
local z=o.CLOSE_ICON
local A=o.MOON_ICON
local B,C=460,260
local D,E=300,70
local F=0.28
local G="bg"
local H=6
local I=1
local J=0.15
local K=a(255,255,255)
local L={tintIcons=true,tintLogo=true}
local function M(N,O)
if N==nil then
return O
end
if type(N)=="string"then
return N:lower()=="true"
end
return N==true
end
local function N(O)
if O==nil or O==""then
return nil
end
local P=tostring(O)
if P:match("^%d+$")then
return"rbxassetid://"..P
end
return P
end
local function O(P)
return L.tintIcons and P or K
end
local function P(Q)
return L.tintLogo and Q or K
end
local Q={"Carmim","Plant","Plant-Dark","Dark","Light","Violet","Midnight","Amber","Indigo","Amethyst"}
local R={}
for S,T in pairs(u.themes)do
R[S]=T
end
for S,T in ipairs(u.order)do
table.insert(Q,T)
end
local S=1
local T={}
local function U(V)
for W,X in pairs(V)do
T[W]=X
end
end
local V={BackgroundColor3=true,TextColor3=true,ImageColor3=true,Color=true,PlaceholderColor3=true}
local W={}
local X={}
local Y={}
local Z={ui=nil,title=nil}
local function aa(ab)
if ab.title and Z.title then
local ac=Z.title
if ab.bold then
return Font.new(ac.Family,Enum.FontWeight.Bold,ac.Style)
end
return ac
end
if Z.ui then
local ac=Z.ui
if ab.bold then
return Font.new(ac.Family,Enum.FontWeight.Bold,ac.Style)
end
return ac
end
return ab.bold and x or w
end
local function ab()
for ac,ad in ipairs(Y)do
if ad.inst.Parent then
ad.inst.FontFace=aa(ad)
end
end
end
local function ac(ad)
for ae,af in ipairs(Y)do
if af.inst==ad then
af.title=true
ad.FontFace=aa(af)
return
end
end
end
local function ad(ae)
for af,ag in ipairs(Y)do
if ag.inst==ae then
ag.bold=true
ae.FontFace=aa(ag)
return
end
end
end
local function ae(af)
if af==nil then
return nil
end
if typeof(af)=="Font"then
return af
end
if type(af)=="table"then
return Font.new(af.Family or af.family,af.Weight or Enum.FontWeight.Regular,af.Style or Enum.FontStyle.Normal)
end
local ag=tostring(af)
local ah,ai=pcall(function()
return Enum.Font[ag]
end)
if ah and typeof(ai)=="EnumItem"then
return Font.fromEnum(ai)
end
local aj=ag
if aj:match("^%d+$")then
aj="rbxassetid://"..aj
end
return Font.new(aj,Enum.FontWeight.Regular,Enum.FontStyle.Normal)
end
local function af(ag,ah,ai)
local aj=c(ag)
for ak,al in pairs(ah)do
if type(al)=="string"and V[ak]then
W[#W+1]={aj,ak,al}
aj[ak]=T[al]
elseif ak=="FontFace"and(al==w or al==x)then
Y[#Y+1]={inst=aj,bold=(al==x),title=false}
aj[ak]=al
else
aj[ak]=al
end
end
aj.Parent=ai
return aj
end
local function ag(ah,ai)
for aj=#W,1,-1 do
local ak=W[aj]
if ak[1]==ah and ak[2]==ai then
table.remove(W,aj)
end
end
end
local function ah(ai,aj,ak)
local al=false
for am,an in ipairs(W)do
if an[1]==ai and an[2]==aj then
an[3]=ak
al=true
break
end
end
if not al then
W[#W+1]={ai,aj,ak}
end
ai[aj]=T[ak]
end
local function ai(aj,ak,al,am,an,ao,ap)
return af("Frame",{Position=b(0,ak,0,al),Size=b(0,am,0,an),BackgroundColor3=ao or T.bg,BackgroundTransparency=ap or 1,BorderSizePixel=0},aj)
end
local function aj(ak,al,am,an,ao,ap,aq,ar,as)
return af("TextLabel",{Position=b(0,am,0,an),Size=b(0,ao,0,ap),BackgroundTransparency=1,BorderSizePixel=0,Text=al,TextSize=aq,TextColor3=ar,TextXAlignment=as or Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,FontFace=w},ak)
end
local function ak(al,am,an)
af("UICorner",{CornerRadius=e(0,am)},al)
if an then
af("UIStroke",{Thickness=1,ApplyStrokeMode=al:IsA("TextButton")and Enum.ApplyStrokeMode.Border or Enum.ApplyStrokeMode.Contextual,Color=an},al)
end
end
local function al(am,an,ao,ap,aq)
local ar=ai(am,an,ao,16,16)
af("ImageLabel",{Name="iconglow",Size=b(2,0,2,0),Position=b(0.5,0,0.5,0),AnchorPoint=d(0.5,0.5),BackgroundTransparency=1,Image=y,ImageColor3=ap,ImageTransparency=0.9,ZIndex=0},ar)
af("ImageLabel",{Name="iconimage",Size=b(1,0,1,0),BackgroundTransparency=1,Image=aq,ImageColor3=O(ap)},ar)
return ar
end
local function am(an,ao,ap,aq,ar,as,at)
local au=af("ImageLabel",{Size=b(0,ao,0,ap),Position=b(0,aq,0,ar),AnchorPoint=d(0.5,0.5),BackgroundTransparency=1,Image=y,ImageColor3="glowBase",ImageTransparency=as,ScaleType=Enum.ScaleType.Stretch},an)
local av=af("UIGradient",{Rotation=at,Color=ColorSequence.new(T.glowFrom,T.glowTo)},au)
X[#X+1]=av
return au
end
local function an(ao,ap,aq)
return af("Frame",{AnchorPoint=d(0.5,0.5),Position=b(0.5,0,0.5,0),Size=b(0,ap,0,aq),BackgroundTransparency=1,BorderSizePixel=0},ao)
end
local function ao(ap,aq,ar,as,at)
local au=j:Create(ap,TweenInfo.new(aq,as or f.Quad,at or Enum.EasingDirection.Out),ar)
au:Play()
return au
end
local function ap(aq,ar,as,at,au)
local av=af("Frame",{AnchorPoint=d(0.5,0.5),Position=b(0.5,0,0.5,0),Size=b(0,ar,0,ar),BackgroundTransparency=1,BorderSizePixel=0},aq)
af("UICorner",{CornerRadius=e(1,0)},av)
local aw=af("UIStroke",{Thickness=as,Color=at,Transparency=au},av)
return av,aw
end
local function aq(ar)
af("UIGradient",{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.35,0),NumberSequenceKeypoint.new(0.7,1),NumberSequenceKeypoint.new(1,1)})},ar)
end
local function ar(as)
local at={}
local function au(av)
if av:IsA("GuiObject")then
at[#at+1]={av,"BackgroundTransparency",av.BackgroundTransparency}
if av:IsA("TextLabel")or av:IsA("TextButton")or av:IsA("TextBox")then
at[#at+1]={av,"TextTransparency",av.TextTransparency}
elseif av:IsA("ImageLabel")or av:IsA("ImageButton")then
at[#at+1]={av,"ImageTransparency",av.ImageTransparency}
end
elseif av:IsA("UIStroke")then
at[#at+1]={av,"Transparency",av.Transparency}
end
end
au(as)
for av,aw in ipairs(as:GetDescendants())do
au(aw)
end
return at
end
local function as(at,au,av)
for aw,ax in ipairs(at)do
local ay,az,aA=ax[1],ax[2],ax[3]
local aB=1-(1-aA)*au
if av and av>0 then
ao(ay,av,{[az]=aB})
else
ay[az]=aB
end
end
end
local function at(au,av)
if L.tintIcons then
ao(au,0.15,{ImageColor3=av})
end
end
local function au(av,aw)
local ax=R[av]
if not ax then
return
end
local ay,az=T.glowFrom,T.glowTo
U(ax)
local aA,aB=f.Sine,Enum.EasingDirection.InOut
for aC=#W,1,-1 do
local aD=W[aC]
local aE=aD[1]
if aE.Parent==nil then
table.remove(W,aC)
else
ao(aE,aw,{[aD[2]]=T[aD[3]]},aA,aB)
end
end
local aC,aD=T.glowFrom,T.glowTo
local aE=c("NumberValue")
local aF=aE.Changed:Connect(function(aF)
local aG=ColorSequence.new(ay:Lerp(aC,aF),az:Lerp(aD,aF))
for aH,aI in ipairs(X)do
aI.Color=aG
end
end)
local aG=ao(aE,aw,{Value=1},aA,aB)
aG.Completed:Connect(function()
aF:Disconnect()
aE:Destroy()
for aH,aI in ipairs(X)do
aI.Color=ColorSequence.new(aC,aD)
end
end)
end
local av={}
av.Jnkie=r
local aw={title=nil,icon=nil}
local ax={}
local function ay()
for az,aA in ipairs(ax)do
aA()
end
end
local az={}
local aA=nil
function av.GetMethod(aB)
aB=aB or{}
local aC={title=aB.Title~=nil and tostring(aB.Title)or nil,icon=aB.Icon,url=aB.URL,getKeyLink=aB.GetKeyLink or aB.getKeyLink,fields=aB}
table.insert(az,aC)
if not aA then
aA=1
end
ay()
return#az
end
local function aB(aC)
local aD=0.299*aC.R+0.587*aC.G+0.114*aC.B
return aD>0.55 and a(11,11,11)or a(255,255,255)
end
local aC={style=nil}
function av.SetNotifStyle(aD)
aC.style=aD~=nil and tostring(aD)or nil
end
function av.SetUIFont(aD)
Z.ui=ae(aD)
ab()
end
function av.SetTitleFont(aD)
Z.title=ae(aD)
ab()
end
function av.SetGetkeyTitle(aD)
aw.title=aD~=nil and tostring(aD)or nil
ay()
end
function av.SetGetkeyIcon(aD)
aw.icon=aD
ay()
end
function av.new(aD)
local aE={}
for aF,aG in pairs(q)do
aE[aF]=aG
end
for aF,aG in pairs(aD or{})do
aE[aF]=aG
end
local aF=tostring(aE.Title)
local aG=tostring(aE.Description)
local aH=aE.Folder
local aI=N(aE.Logo)or o.LOGO
local aJ=false
task.spawn(function()
pcall(function()
local aK={}
for aL,aM in pairs(o)do
if type(aM)=="string"then
table.insert(aK,aM)
end
end
table.insert(aK,aI)
game:GetService("ContentProvider"):PreloadAsync(aK)
end)
aJ=true
end)
local aK=tonumber(aE.startintro_size)or 80
local aL=3
local aM=tonumber(aE.squareintro_time)or 1.2
local aN=M(aE.squarecontorn,true)
L.tintLogo=M(aE.Changelogocolor,true)
L.tintIcons=M(aE.Changeiconscolor,true)
local aO=M(aE.getkey,true)
local aP=M(aE.ChangeTheme,true)
local aQ=aE.Theme
if tostring(aQ):lower()=="auto"then
aQ=u.seasonal()
end
if not R[aQ]then
aQ="Amethyst"
end
local aR=tostring(aE.discord_link or"")
local aS=tostring(aE.website_link or"")
local aT=aR~=""
local aU=aS~=""
local function aV(aW,...)
for aX,aY in ipairs({aD or{},q})do
for aZ,a0 in ipairs({...})do
if aY[a0]~=nil then
return M(aY[a0],aW)
end
end
end
return aW
end
local aW=aV(true,"Discord","discord")
local aX=aV(aU,"Website","website")
local aY=aV(true,"Informations","Information","informations","information")
local aZ=aV(true,"Intro","intro")
local a0=aW and not aX and aT
local a1="1"
for a2,a3 in ipairs({aD or{},q})do
local a4=a3 .NotifStyle
if a4==nil then
a4=a3 .notifstyle
end
if a4~=nil then
a1=tostring(a4)
break
end
end
local a2,a3,a4="Not Configured","",""
if aT then
local a5=aR
if not a5:find("[/.]")then
a5="discord.gg/"..a5
end
a2=a5:gsub("^https?://","")
a3=a5:match("^https?://")and a5 or("https://"..a5)
a4=(a2:gsub("[?#].*$","")):match("([^/]+)/*$")or a2
end
local a5,a6="Not Configured",""
if aU then
a5=aS:gsub("^https?://","")
a6=aS:match("^https?://")and aS or("https://"..aS)
end
local a7=aE.KeySystem or{}
local a8=a7 .Key
local a9={platoboost=function(a9)
return s.new(a9)
end,panda=function(a9)
return t.new(a9)
end,jnkie=function(a9)
local a_=r.new(a9)
return{CheckKey=function(ba,bb)
local bc=a_:CheckKey(bb)
local bd=bc and(bc.error or bc.message)
return bc~=nil and bc.valid==true,bd
end,GetKeyLink=function()
return a_:GetKeyLink()
end}
end}
local function a_()
return request or http_request or(syn and syn.request)or(http and http.request)
end
a9 .custom=function(ba)
local bb=ba.CheckKey or ba.checkKey
if type(bb)~="function"then
error("KeySystem.API custom entry needs a CheckKey function")
end
local bc=ba.GetKeyLink or ba.getKeyLink
local function bd()
local be={Request=a_()}
for bf,bg in pairs(ba)do
be[bf]=bg
end
return be
end
return{CheckKey=function(be,bf)
local bg,bh=bb(bf,bd())
return bg==true,bh
end,GetKeyLink=(type(bc)=="function")and function()
return bc(bd())
end or nil}
end
a9 .pandaauth=a9 .panda
local ba=type(a7 .API)=="table"and a7 .API or{}
if ba.Type~=nil or ba.type~=nil then
ba={ba}
end
local bb={}
for bc,bd in ipairs(ba)do
local be=type(bd)=="table"and tostring(bd.Type or bd.type or""):lower()or""
local bf=a9[be]
if bf then
local bg,bh=pcall(bf,bd)
if bg and bh then
table.insert(bb,bh)
else
warn("["..aF.."] KeySystem.API["..bc.."] failed to load: "..tostring(bh))
end
else
warn("["..aF.."] KeySystem.API["..bc.."] has an unknown Type: '"..be.."'")
end
end
if a8==nil and#bb==0 then
a8={"key"}
end
local bc=tostring(a7 .URL or"")
local bd=M(a7 .SaveKey,false)
local be={getKey=bc,website=a6,discord=a3}
local function bf(bg)
if type(bg)=="function"then
return true
end
local bh=type(bg)=="table"and getmetatable(bg)
return bh~=nil and bh.__call~=nil
end
if type(a8)=="table"and a8 .__isJnkieInstance and not a8 .__isJnkie then
a8=a8:Validator()
end
local bg=type(a8)=="table"and a8 .__isJnkie and a8 .__instance or nil
local function bh(bi)
local bj
if a8~=nil then
if bf(a8)then
local bk,bl=a8(bi)
if bk then
return true
end
bj=bl
elseif type(a8)=="table"then
for bk,bl in ipairs(a8)do
if tostring(bl)==bi then
return true
end
end
elseif tostring(a8)==bi then
return true
end
end
for bk,bl in ipairs(bb)do
local bm,bn,bo=pcall(bl.CheckKey,bl,bi)
if bm and bn then
return true
end
bj=(bm and bo)or(not bm and tostring(bn))or bj
end
return false,bj
end
local function bi(bj)
if not isfile then
return false
end
local bk,bl=pcall(isfile,bj)
return bk and bl==true
end
local function bj(bk)
if not readfile then
return nil
end
local bl,bm=pcall(readfile,bk)
if bl and type(bm)=="string"then
return bm
end
return nil
end
local function bk(bl,bm)
if not writefile then
return false
end
if aH and aH~=""and isfolder and makefolder then
local bn,bo=pcall(isfolder,aH)
if bn and not bo then
pcall(makefolder,aH)
end
end
return pcall(writefile,bl,bm)==true
end
local function bl(bm)
local bn=bit32 and bit32 .bxor
local bo={}
for bp=1,4 do
local bq=(2166136261+bp*16777619)%4294967296
local br=bm.."|"..bp
for bs=1,#br do
local bt=br:byte(bs)
bq=bn and bn(bq,bt)or((bq+bt)%4294967296)
bq=(bq*16777619)%4294967296
end
bo[bp]=string.format("%08x",bq)
end
return table.concat(bo)
end
local bm=bl(tostring(aH or"").."|"..aF)
local bn=(aH and aH~=""and(aH.."/"..bm))or bm
local bo=nil
if bd and bi(bn)then
local bp=bj(bn)
if bp then
bp=bp:match("^%s*(.-)%s*$")
if bp~=""then
bo=bp
end
end
end
local bp=M(aE.SaveTheme,true)
local bq=bl(tostring(aH or"").."|"..aF.."|prefs")
local br=(aH and aH~=""and(aH.."/"..bq))or bq
local bs={}
if bp and bi(br)then
local bt,bu=pcall(function()
return l:JSONDecode(bj(br))
end)
if bt and type(bu)=="table"then
bs=bu
end
end
local bt=tostring(aE.Theme):lower()=="auto"
if aP and bs.theme and R[bs.theme]and(not bt or bs.season==u.seasonal())then
aQ=bs.theme
end
S=table.find(Q,aQ)or 1
U(R[aQ])
local function bu()
if not bp then
return
end
local bv,bw=pcall(function()
return l:JSONEncode(bs)
end)
if bv then
bk(br,bw)
end
end
local bv=bl(tostring(aH or"").."|"..aF.."|stats")
local bw=(aH and aH~=""and(aH.."/"..bv))or bv
local bx={valid=0,expired=0,last=0}
do
local by=bj(bw)
if by then
local bz,bA=pcall(function()
return l:JSONDecode(by)
end)
if bz and type(bA)=="table"then
bx.valid=tonumber(bA.valid)or 0
bx.expired=tonumber(bA.expired)or 0
bx.last=tonumber(bA.last)or 0
end
end
end
local function by()
local bz,bA=pcall(function()
return l:JSONEncode(bx)
end)
if bz then
bk(bw,bA)
end
end
local function bz(bA)
if not bA or bA<=0 then
return"Never"
end
local bB=os.time()-bA
if bB<60 then
return"Just now"
elseif bB<3600 then
return math.floor(bB/60).." min ago"
elseif bB<86400 then
return math.floor(bB/3600).." h ago"
else
return math.floor(bB/86400).." d ago"
end
end
local bA={ready=false,closing=false}
local bB=false
local bC=c("ScreenGui")
bC.Name="ophyn-ui-wow"
bC.Enabled=true
bC.DisplayOrder=999
bC.IgnoreGuiInset=true
bC.ResetOnSpawn=false
bC.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
bC.ClipToDeviceSafeArea=true
local bD=af("Frame",{Name="Frame",Size=b(0,aK,0,aK),Position=b(0.5,0,0.5,0),AnchorPoint=d(0.5,0.5),BackgroundTransparency=1,BorderSizePixel=0},bC)
local bE=af("ImageLabel",{Size=b(1,50,1,50),Position=b(0,-25,0,-25),BackgroundTransparency=1,Image=o.SHADOW,ImageColor3=a(0,0,0),ImageTransparency=1,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(49,49,450,450)},bD)
local bF=af("Frame",{Size=b(1,0,1,0),BackgroundColor3="bg",BackgroundTransparency=1,BorderSizePixel=0,ClipsDescendants=true},bD)
local bG=af("UICorner",{CornerRadius=e(0,10)},bF)
local bH=af("UIStroke",{Thickness=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color="accent",Transparency=1},bF)
local bI=af("CanvasGroup",{Size=b(1,0,1,0),BackgroundTransparency=1,BorderSizePixel=0,GroupTransparency=1},bF)
af("UICorner",{CornerRadius=e(0,10)},bI)
local bJ=an(bI,B,C)
am(bJ,380,140,230,266,0.86,270)
am(bJ,100,46,-8,252,0.75,90)
am(bJ,400,184,450,8,0.92,90)
am(bJ,70,138,5,-5,0.78,90)
bI.ZIndex=-1
local bK=v.new({root=bC,canvas=bF,borderStroke=bH,tween=ao,C=T,state=bA,asBool=M,cfg=aE,muted=bs.muted==true})
local bL={C=T,make=af,frame=ai,text=aj,round=ak,tween=ao,prep=ar,fade=as,images=o,FONT=w,FONT_BOLD=x,markBoldFont=ad,root=bC,canvas=bF,state=bA,tintIcons=L.tintIcons,getStyle=function()
return aC.style or a1
end,cfg={NOTIF_W=D,NOTIF_H=E,NOTIF_TRANSPARENCY=F,NOTIF_COLOR=G,NOTIF_BLUR=H}}
local bM=p.new(bL)
local function bN(bO,bP,bQ,bR,bS)
bK.play((bQ=="error"and"Error")or(bQ=="warn"and"Warn")or(bQ=="success"and"Notify")or"Theme")
if(bO=="Invalid key"or bO=="Empty key")and bK.keyInput then
bK.shake(bK.keyInput)
end
return bM.notify(bO,bP,bQ,bR,bS)
end
local bO=bM.blur
local bP=an(bF,B,C)
local bQ=af("ImageLabel",{AnchorPoint=d(0.5,0.5),Position=b(0.5,0,0.5,0),Size=b(0,64,0,58),BackgroundTransparency=1,Image=aI,ImageColor3=P("accent"),ImageTransparency=1,ScaleType=Enum.ScaleType.Fit},bP)
local bR=af("Frame",{AnchorPoint=d(0.5,0.5),Position=b(0.5,0,0.5,36),Size=b(0,36,0,36),BackgroundTransparency=1,BorderSizePixel=0},bP)
local bS=af("Frame",{AnchorPoint=d(0.5,0.5),Position=b(0.5,0,0.5,0),Size=b(0,24,0,24),BackgroundTransparency=1,BorderSizePixel=0},bR)
af("UICorner",{CornerRadius=e(1,0)},bS)
af("UIStroke",{Thickness=2.5,Color="muted",Transparency=0.75},bS)
local bT=af("Frame",{AnchorPoint=d(0.5,0.5),Position=b(0.5,0,0.5,0),Size=b(0,24,0,24),BackgroundTransparency=1,BorderSizePixel=0},bR)
af("UICorner",{CornerRadius=e(1,0)},bT)
local bU=af("UIStroke",{Thickness=2.5,Color="accent"},bT)
af("UIGradient",{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.35,0),NumberSequenceKeypoint.new(0.7,1),NumberSequenceKeypoint.new(1,1)})},bU)
local bV=j:Create(bT,TweenInfo.new(0.9,f.Linear,Enum.EasingDirection.Out,-1),{Rotation=360})
local bW=an(bF,B,C)
bW.Visible=false
local bX=an(bW,64,64)
bX.Position=b(0.5,0,0.5,-12)
local bY=af("UIScale",{Scale=1},bX)
ap(bX,56,3,"accent",0)
local bZ,b0,b1=d(-12,0),d(-4,9),d(13,-9)
local function b2(b3,b4)
local b5=b4-b3
local b6=af("Frame",{AnchorPoint=d(0.5,0.5),Position=b(0.5,b3 .X,0.5,b3 .Y),Size=b(0,0,0,3),Rotation=math.deg(math.atan2(b5 .Y,b5 .X)),BackgroundColor3="accent",BorderSizePixel=0,Visible=false},bX)
af("UICorner",{CornerRadius=e(1,0)},b6)
return{frame=b6,a=b3,b=b4,len=b5 .Magnitude}
end
local b3=b2(bZ,b0)
local b4=b2(b0,b1)
local b5=ai(bW,0,0,B,C)
b5 .ZIndex=3
local b6=aj(bW,"Correct Key!",0,156,B,22,16,"text",Enum.TextXAlignment.Center)
ad(b6)
b6 .TextTransparency=1
local b7=ar(bX)
as(b7,0)
local b8=an(bF,D,62)
b8 .Visible=false
local b9,b_="Loading Script..","Can take 1-2s..."
local function ca(cb,cc,cd,ce,cf,cg)
ap(cb,cc,cd,cf,cg)
local ch,ci=ap(cb,cc,cd,ce,0)
aq(ci)
return j:Create(ch,TweenInfo.new(0.8,f.Linear,Enum.EasingDirection.Out,-1),{Rotation=360})
end
local function cb(cc,cd,ce,cf,cg,ch,ci,cj)
local ck=aj(b8,cg,cc,cd,ce,cf,ch,ci)
if cj then
ad(ck)
end
return ck
end
local function cc(cd)
b8:ClearAllChildren()
local ce,cf=D,62
local cg={top=false,radius=10,bg=T[G],bgTransparency=F,border=T.stroke,borderTransparency=0.35}
local ch
if cd=="2"then
ce,cf=240,36
cg.radius=18
local ci=ai(b8,6,6,24,24)
ch=ca(ci,20,2,"accent","muted",0.75)
af("TextLabel",{Position=b(0,38,0,0),Size=b(0,ce-52,0,cf),BackgroundTransparency=1,BorderSizePixel=0,RichText=true,Text="<b>Loading script..</b>  <font color=\"#"..T.muted:ToHex().."\">1-2s</font>",TextSize=13,TextColor3="text",TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,FontFace=w},b8)
elseif cd=="3"then
ce,cf=260,52
cg.top=true
cg.radius=26
cg.bg=a(0,0,0)
cg.bgTransparency=0.06
cg.border=a(42,42,48)
local ci=ai(b8,10,10,32,32,"accent",0.86)
ak(ci,16,"accent")
ci.UIStroke.Transparency=0.6
ch=ca(ci,16,2,"accent","muted",0.75)
cb(54,9,ce-70,16,b9,13,a(244,244,245),true)
cb(54,27,ce-70,14,b_,12,a(154,154,162))
elseif cd=="4"then
cf=60
local ci=ai(b8,10,10,40,40)
ch=ca(ci,34,3,"accent","muted",0.75)
cb(62,11,ce-76,18,b9,13,"text",true)
cb(62,31,ce-76,16,b_,12,"muted")
elseif cd=="5"then
cf=58
local ci=T.accent
local cj=aB(ci)
cg.bg=ci
cg.bgTransparency=0.04
cg.borderTransparency=1
local ck=ai(b8,14,(cf-22)/2,22,22)
ch=ca(ck,20,3,cj,cj,0.75)
cb(48,10,ce-62,18,b9,13,cj,true)
cb(48,30,ce-62,16,b_,12,cj:Lerp(ci,0.35))
else
ak(ai(b8,8,10,3,cf-20,"accent",0),2)
cb(22,11,ce-36,18,b9,13,"text",true)
cb(22,30,ce-36,16,b_,12,"muted")
local ci=ce-44
ak(ai(b8,22,cf-9,ci,2,"accent",0.8),1)
local cj=ai(b8,22,cf-9,0,2,"accent",0)
ak(cj,1)
ch=j:Create(cj,TweenInfo.new(2.2,f.Linear),{Size=b(0,ci,0,2)})
end
b8 .Size=b(0,ce,0,cf)
local ci=ar(b8)
as(ci,0)
cg.w,cg.h,cg.spin,cg.items=ce,cf,ch,ci
return cg
end
local cd=an(bF,B,C)
cd.Visible=false
local ce=ai(cd,0,0,272,260)
bK.logo=af("ImageLabel",{Position=b(0,22,0,20),Size=b(0,36,0,32),BackgroundTransparency=1,Image=aI,ImageColor3=P("accent"),ScaleType=Enum.ScaleType.Fit},ce)
local cf=aj(ce,aF,66,20,190,22,20,"text")
ac(cf)
cf.TextTruncate=Enum.TextTruncate.AtEnd
local cg=aj(ce,aG,66,42,190,14,12,"muted")
cg.TextTruncate=Enum.TextTruncate.AtEnd
aj(ce,"License key",22,78,228,14,11,"muted")
local ch=ai(ce,22,96,228,36,"input",0)
ch.ClipsDescendants=true
ak(ch,8,"stroke")
al(ch,12,10,"muted",o.KEY)
local ci=256
local cj=af("TextBox",{Name="TextBox",Position=b(0,38,0,0),Size=b(1,-48,1,0),BackgroundTransparency=1,BorderSizePixel=0,Text="",TextSize=13,TextColor3="text",TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,PlaceholderText="Paste your key here",PlaceholderColor3="muted",ClearTextOnFocus=false,MultiLine=false,FontFace=w},ch)
cj:GetPropertyChangedSignal("Text"):Connect(function()
if#cj.Text>ci then
cj.Text=cj.Text:sub(1,ci)
end
end)
local ck=af("TextButton",{Name="TextButton",Position=b(0,22,0,142),Size=b(0,110,0,34),BackgroundColor3="submitBg",BackgroundTransparency=0,BorderSizePixel=0,AutoButtonColor=false,Text="Submit",TextSize=13,TextColor3="submitText",FontFace=w},ce)
ak(ck,8)
af("UIPadding",{PaddingLeft=e(0,24)},ck)
al(ck,-12,9,"submitText",o.SUBMIT)
local cl=af("TextButton",{Name="TextButton",Position=b(0,140,0,142),Size=b(0,110,0,34),BackgroundColor3="btn2",BorderSizePixel=0,AutoButtonColor=false,Text="Get a key",TextTruncate=Enum.TextTruncate.AtEnd,TextSize=13,TextColor3="text",FontFace=w},ce)
ak(cl,8)
local cm=af("UIPadding",{PaddingLeft=e(0,24)},cl)
local cn=al(cl,-12,9,"text",o.KEY)
local co=af("TextButton",{Name="TextButton",Position=b(1,-26,0,0),Size=b(0,26,1,0),BackgroundTransparency=1,AutoButtonColor=false,Text="\226\150\190",TextSize=11,TextColor3="text",FontFace=w,Visible=false},cl)
local cp=af("Frame",{Name="GetKeyDropdown",BackgroundColor3="card",BorderSizePixel=0,Visible=false,ZIndex=50,ClipsDescendants=true},bD)
ak(cp,8,"stroke")
local function cq()
cp.Visible=false
end
local function cr()
for cs,ct in ipairs(cp:GetChildren())do
if ct:IsA("GuiObject")then
ct:Destroy()
end
end
local cs=32
for ct,cu in ipairs(az)do
local cv=af("TextButton",{Name="TextButton",Position=b(0,0,0,(ct-1)*cs),Size=b(1,0,0,cs),BackgroundTransparency=1,AutoButtonColor=false,Text="",ZIndex=51},cp)
al(cv,10,8,"text",N(cu.icon)or o.KEY)
local cw=aj(cv,cu.title or("Method "..ct),34,0,96,cs,12,"text")
cw.ZIndex=52
cv.MouseButton1Click:Connect(function()
aA=ct
ay()
cq()
end)
bK.button(cv,{})
end
cp.Size=b(0,140,0,cs*math.max(#az,1))
end
co.MouseButton1Click:Connect(function()
if not bA.ready or bA.closing or#az<2 then
return
end
if cp.Visible then
cq()
return
end
cr()
local cs=cl.AbsolutePosition-bD.AbsolutePosition
local ct=cp.AbsoluteSize.Y
cp.Position=b(0,cs.X,0,cs.Y-ct-6)
cp.Visible=true
end)
local function cs()
local ct=az[aA or 0]
local cu=ct and ct.title
local cv=ct and ct.icon
if not cu or cu==""then
cu=aw.title
end
cl.Text=(cu and cu~="")and cu or"Get a key"
local cw=cn:FindFirstChild("iconimage")
if cw then
cw.Image=N(cv)or N(aw.icon)or o.KEY
end
local cx=#az>1
co.Visible=cx
cm.PaddingRight=cx and e(0,20)or e(0,0)
if not cx then
cq()
end
end
cs()
table.insert(ax,cs)
bC.Destroying:Connect(function()
local ct=table.find(ax,cs)
if ct then
table.remove(ax,ct)
end
end)
if not aO then
cl.Visible=false
ck.Size=b(0,228,0,34)
end
local ct=af("ImageLabel",{Position=b(0,22,0,214),Size=b(0,32,0,32),BackgroundColor3="input",BorderSizePixel=0,Image=n and("rbxthumb://type=AvatarHeadShot&id="..n.UserId.."&w=150&h=150")or"",ScaleType=Enum.ScaleType.Crop},ce)
ak(ct,16,"stroke")
bK.greet=aj(ce,"Welcome Back",62,215,188,14,11,"muted")
local cu=aj(ce,((n and n.DisplayName)or"User").."!",62,229,188,16,14,"text")
ad(cu)
cu.TextTruncate=Enum.TextTruncate.AtEnd
ai(cd,272,20,1,220,"stroke",0)
local cv=ai(cd,273,0,187,260)
aj(cv,"Detected game",20,24,147,14,11,"muted")
local cw=ai(cv,20,42,147,52,"card",0)
ak(cw,8)
local cx=af("ImageLabel",{Position=b(0,9,0,9),Size=b(0,34,0,34),BackgroundColor3="input",BorderSizePixel=0,Image=o.GAME_PLACEHOLDER,ScaleType=Enum.ScaleType.Stretch},cw)
ak(cx,7,"stroke")
local cy=aj(cw,"Loading...",52,10,90,14,12,"text")
cy.TextTruncate=Enum.TextTruncate.AtEnd
local cz=aj(cw,"Checking...",52,27,90,13,11,"muted")
local cA=ai(cv,0,0,187,260)
aj(cA,"Executor",20,106,60,14,11,"muted")
local cB=aj(cA,"Detecting...",80,106,87,14,11,"text",Enum.TextXAlignment.Right)
cB.TextTruncate=Enum.TextTruncate.AtEnd
aj(cA,"Status",20,126,60,14,11,"muted")
local cC=aj(cA,"Key required",80,126,87,14,11,"warn",Enum.TextXAlignment.Right)
local cD=ai(cv,20,148,147,1,"stroke",0)
local function cE(cF,cG,cH,cI)
local cJ=af("TextButton",{Name="TextButton",Position=b(0,20,0,cF),Size=b(0,147,0,40),BackgroundColor3="card",BorderSizePixel=0,AutoButtonColor=false,Text=""},cv)
ak(cJ,8,"stroke")
local cK=al(cJ,11,12,"accent",cI)
local cL=aj(cJ,cG,36,6,106,14,12,"text")
local cM=aj(cJ,cH,36,21,106,13,11,"muted")
cM.TextTruncate=Enum.TextTruncate.AtEnd
return cJ,cK,cL,cM
end
local cF,cG,cH,cI=cE(158,"Discord",a2,o.DISCORD)
local cJ=cE(206,"Website",a5,o.LINK)
cF.Visible=aW
cJ.Visible=aX
cH.TextTruncate=Enum.TextTruncate.AtEnd
cF.ClipsDescendants=true
local cK=ai(cF,0,0,147,82)
cK.Visible=false
local cL=af("ImageLabel",{Position=b(0,9,0,7),Size=b(0,26,0,26),BackgroundColor3="input",BorderSizePixel=0,Image=aI,ImageColor3=P("accent"),ScaleType=Enum.ScaleType.Fit},cK)
ak(cL,8,"stroke")
local cM=af("TextButton",{Position=b(0,40,0,19),Size=b(0,102,0,17),BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Text=""},cK)
ai(cK,10,41,127,1,"stroke",0)
local function cN(cO,cP,cQ)
local cR=aj(cK,"...",cO,47,62,16,13,"text")
ad(cR)
local cS=ai(cK,cO,66,6,6,cQ,0)
af("UICorner",{CornerRadius=e(1,0)},cS)
aj(cK,cP,cO+10,62,50,14,10,"muted")
return cR
end
local cO=cN(12,"Online","success")
local cP=cN(80,"Offline","muted")
local cQ=ar(cK)
local cR=ar(cA)
local cS=ar(cG)
local cT,cU,cV,cW=cE(254,"Information","Tap to view",o.KEY)
cT.Visible=aY
local cX=af("TextButton",{Name="CloseButton",AnchorPoint=d(1,0),Position=b(1,-12,0,12),Size=b(0,26,0,26),BackgroundColor3="card",BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Text="",ZIndex=5},cd)
af("UICorner",{CornerRadius=e(0,7)},cX)
local cY=af("ImageLabel",{AnchorPoint=d(0.5,0.5),Position=b(0.5,0,0.5,0),Size=b(0,12,0,12),BackgroundTransparency=1,Image=z,ImageColor3=O("muted"),ZIndex=6},cX)
local cZ=af("TextButton",{Name="ThemeButton",AnchorPoint=d(1,0),Position=b(1,-38,0,12),Size=b(0,26,0,26),BackgroundColor3="card",BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Text="",ZIndex=5},cd)
af("UICorner",{CornerRadius=e(0,7)},cZ)
local c0=af("ImageLabel",{AnchorPoint=d(0.5,0.5),Position=b(0.5,0,0.5,0),Size=b(0,12,0,12),BackgroundTransparency=1,Image=A,ImageColor3=O("muted"),ZIndex=6},cZ)
cZ.Visible=aP
do
local function c1(c2,c3,c4,c5)
local c6=af("TextButton",{Name=c2,Position=b(0,c4,0,182),Size=b(0,c5,0,26),BackgroundColor3="card",BorderSizePixel=0,AutoButtonColor=false,Text=c3,TextSize=12,TextColor3="text",FontFace=w},ce)
ak(c6,8)
af("UIPadding",{PaddingLeft=e(0,18)},c6)
return c6
end
local c2=aE.Sounds~=false and M(aE.SoundEnabled,true)
bK.paletteBtn=c1("PaletteButton","Themes",22,c2 and 110 or 228)
bK.paletteBtn.Visible=aP
bK.muteBtn=c1("MuteButton","",aP and 140 or 22,aP and 110 or 228)
bK.muteBtn.Visible=c2
function bK.muteLabel()
bK.muteBtn.Text=bK.sounds.enabled and"Sound on"or"Muted"
end
bK.muteLabel()
local function c3(c4,c5,c6,c7,c8)
local c9=af("Frame",{AnchorPoint=d(0.5,0.5),Position=b(0,c5,0.5,c6),Size=b(0,c7,0,c8),BackgroundColor3="accent",BorderSizePixel=0},c4)
af("UICorner",{CornerRadius=e(1,0)},c9)
return c9
end
bK.dots={c3(bK.paletteBtn,2,-3,7,7),c3(bK.paletteBtn,-3,4,7,7),c3(bK.paletteBtn,7,4,7,7)}
bK.bars={c3(bK.muteBtn,-3,0,2,8),c3(bK.muteBtn,2,0,2,11),c3(bK.muteBtn,7,0,2,6)}
bK.fancy(ck,"submitBg")
bK.fancy(cl,"btn2")
bK.fancy(bK.paletteBtn,"card")
bK.fancy(bK.muteBtn,"card")
end
local c1
local c2=ar(bR)
local c3=ar(cd)
as(c2,0)
as(c3,0)
local c4={}
for c5,c6 in ipairs({aD or{},q})do
local c7=c6 .SupportedGames
if c7==nil then
c7=c6 .supportedgames
end
if type(c7)=="table"then
for c8,c9 in pairs(c7)do
if type(c9)=="number"then
c4[c9]=true
elseif c9 then
c4[tonumber(c8)or c8]=true
end
end
break
end
end
task.spawn(function()
local c5,c6=pcall(function()
return m:GetProductInfo(game.PlaceId)
end)
if bA.closing then
return
end
cy.Text=(c5 and type(c6)=="table"and c6 .Name)or"Unknown game"
if game.GameId~=0 then
cx.Image="rbxthumb://type=GameIcon&id="..game.GameId.."&w=150&h=150"
end
if c4[game.PlaceId]then
cz.Text="Supported"
ah(cz,"TextColor3","success")
else
cz.Text="Not in our list"
ah(cz,"TextColor3","muted")
end
end)
local function c5()
local c6,c7=pcall(function()
if identifyexecutor then
return identifyexecutor()
elseif getexecutorname then
return getexecutorname()
end
end)
if c6 and c7 and tostring(c7)~=""then
return tostring(c7)
end
return"Unknown"
end
cB.Text=c5()
local function c6(c7,c8,c9)
if not bA.ready or bA.closing then
return false
end
local c_=setclipboard or toclipboard
local da=c_ and pcall(c_,c7)
if da then
if c9=="link"and c8=="Key link"then
cl.Text="Copied!"
task.delay(1.6,cs)
end
bN(c8 .." copied","The link is in your clipboard.","success",c9)
return true
end
bN("Couldn't copy",c7,"warn",c9,5)
return false
end
local c7=false
cl.MouseButton1Click:Connect(function()
if not bA.ready or bA.closing then
return
end
if#az>0 then
local c8=az[aA or 1]
if not c8 then
return
end
if c8 .url and c8 .url~=""then
c6(c8 .url,"Key link","link")
return
end
if type(c8 .getKeyLink)=="function"then
if c7 then
return
end
c7=true
task.spawn(function()
local c9=request or http_request or(syn and syn.request)or(http and http.request)
local c_={Request=c9}
for da,db in pairs(c8 .fields or{})do
c_[da]=db
end
local da,db,dc=pcall(c8 .getKeyLink,c_)
c7=false
if not bA.ready or bA.closing then
return
end
if da and db then
c6(db,"Key link","link")
else
bN("Couldn't get a key",tostring((not da)and db or dc or"Try again."),"warn","link",5)
end
end)
end
return
end
if be.getKey~=""then
c6(be.getKey,"Key link","link")
return
end
local c8={}
for c9,c_ in ipairs(bb)do
if c_.GetKeyLink then
table.insert(c8,function()
return c_:GetKeyLink()
end)
end
end
if bg then
table.insert(c8,function()
return bg:GetKeyLink()
end)
end
if#c8>0 then
if c7 then
return
end
c7=true
task.spawn(function()
local c9,c_
for da,db in ipairs(c8)do
local dc,dd,de=pcall(db)
if dc and dd then
c9=dd
break
end
c_=dc and de or(not dc and dd)or c_
end
c7=false
if not bA.ready or bA.closing then
return
end
if c9 then
c6(c9,"Key link","link")
elseif c_=="RATE_LIMITED"then
bN("Slow down","Wait 5 minutes before requesting another link.","warn","link",5)
else
bN("Couldn't get a link",tostring(c_ or"Unknown error"),"warn","link",5)
end
end)
return
end
if be.website~=""then
c6(be.website,"Key link","link")
return
end
bN("No link set","The key link isn't set.","warn","link")
end)
local c8=request or http_request or(syn and syn.request)or(http and http.request)
local c9={fetching=false,ok=false,iconLoaded=false,last=0,online=0,offline=0}
local c_=false
local function da()
local db=(c_ and c9 .name)or"Discord"
if cH.Text==db then
return
end
if not bA.ready then
cH.Text=db
return
end
ao(cH,0.12,{TextTransparency=1})
task.delay(0.12,function()
if bA.closing then
return
end
cH.Text=(c_ and c9 .name)or"Discord"
ao(cH,0.15,{TextTransparency=0})
end)
end
local function db(dc)
local dd=tostring(math.floor(dc)):reverse():gsub("(%d%d%d)","%1,"):reverse()
return(dd:gsub("^,",""))
end
local function dc()
if c9 .ok then
cO.Text=db(c9 .online)
cP.Text=db(c9 .offline)
elseif c9 .fetching then
cO.Text="..."
cP.Text="..."
else
cO.Text="N/A"
cP.Text="N/A"
end
end
local function dd()
if c9 .fetching then
return
end
c9 .fetching=true
dc()
if c8 then
local de,df=pcall(c8,{Url="https://discord.com/api/v10/invites/"..a4 .."?with_counts=true",Method="GET"})
if de and df and df.StatusCode==200 and df.Body then
local dg,dh=pcall(function()
return l:JSONDecode(df.Body)
end)
if dg and type(dh)=="table"and dh.approximate_member_count then
local di=dh.approximate_presence_count or 0
c9 .online=di
c9 .offline=math.max(dh.approximate_member_count-di,0)
c9 .ok=true
c9 .last=os.clock()
if type(dh.guild)=="table"and dh.guild.name then
c9 .name=dh.guild.name
end
local dj=dh.guild
local dk=getcustomasset or getsynasset
if dj and dj.icon and not c9 .iconLoaded and writefile and dk then
local dl=("https://cdn.discordapp.com/icons/%s/%s.png?size=128"):format(dj.id,dj.icon)
local dm,dn=pcall(c8,{Url=dl,Method="GET"})
if dm and dn and dn.StatusCode==200 and dn.Body and#dn.Body>0 then
local dp,dq=pcall(function()
local dp="discord_"..a4 ..".png"
if aH and aH~=""then
if isfolder and makefolder and not isfolder(aH)then
makefolder(aH)
end
dp=aH.."/"..dp
end
writefile(dp,dn.Body)
return dk(dp)
end)
if dp and dq then
cL.Image=dq
ag(cL,"ImageColor3")
cL.ImageColor3=a(255,255,255)
cL.ScaleType=Enum.ScaleType.Crop
c9 .iconLoaded=true
end
end
end
end
end
end
c9 .fetching=false
dc()
da()
end
if aT then
task.spawn(dd)
end
local de=8
local df={}
if aW then
table.insert(df,cF)
end
if aX then
table.insert(df,cJ)
end
if aY then
table.insert(df,cT)
end
local function dg(dh)
local di=f.Quint
local dj=c_ and 106 or 148
if dh then
cD.Position=b(0,20,0,dj)
else
ao(cD,0.55,{Position=b(0,20,0,dj)},di)
end
local dk=c_ and 114 or 158
for dl,dm in ipairs(df)do
local dn=(dm==cF and c_)and 82 or 40
if dh then
dm.Position=b(0,20,0,dk)
dm.Size=b(0,147,0,dn)
else
ao(dm,0.55,{Position=b(0,20,0,dk),Size=b(0,147,0,dn)},di)
end
dk=dk+dn+de
end
end
dg(true)
local dh=0
local function di(dj)
c_=dj
da()
dh+=1
local dk=dh
local dl=f.Quint
dg()
local dm=dj and 40 or 36
ao(cH,0.4,{Position=b(0,dm,0,6)},dl)
ao(cI,0.4,{Position=b(0,dm,0,21),Size=b(0,dj and 102 or 106,0,13)},dl)
as(cR,dj and 0 or 1,0.25)
as(cS,dj and 0 or 1,0.2)
if dj then
cK.Visible=true
as(cQ,0)
task.delay(0.15,function()
if dk==dh then
as(cQ,1,0.3)
end
end)
if not c9 .fetching and(not c9 .ok or os.clock()-c9 .last>60)then
task.spawn(dd)
end
else
as(cQ,0,0.15)
ao(cI,0.15,{TextColor3=T.muted})
task.delay(0.17,function()
if dk==dh then
cK.Visible=false
end
end)
end
end
if a0 then
c_=true
dh+=1
dg(true)
cH.Position=b(0,40,0,6)
cI.Position=b(0,40,0,21)
cI.Size=b(0,102,0,13)
as(cR,0)
as(cS,0)
cK.Visible=true
end
cF.MouseButton1Click:Connect(function()
if not bA.ready or bA.closing then
return
end
if not aT then
bN("Not configured","No Discord link has been set.","warn","discord")
return
end
di(not c_)
end)
cM.MouseButton1Click:Connect(function()
c6(be.discord,"Discord invite","discord")
end)
cM.MouseEnter:Connect(function()
if c_ then
ao(cI,0.15,{TextColor3=T.accent})
end
end)
cM.MouseLeave:Connect(function()
ao(cI,0.15,{TextColor3=T.muted})
end)
cJ.MouseButton1Click:Connect(function()
if not bA.ready or bA.closing then
return
end
if not aU then
bN("Not configured","No website link has been set.","warn","link")
return
end
c6(be.website,"Website link","link")
end)
cT.MouseButton1Click:Connect(function()
if not bA.ready or bA.closing then
return
end
bN("Key history",("Valid: %d   Expired: %d   Last used: %s"):format(bx.valid,bx.expired,bz(bx.last)),"success","key",6)
end)
local dj=false
local dk={}
for dl,dm in ipairs(cR)do
dk[dm[1]]=true
end
for dl,dm in ipairs(cS)do
dk[dm[1]]=true
end
local function dl(dm,dn)
if c_ and dm>0 then
local dp={}
for dq,dr in ipairs(c3)do
if not dk[dr[1]]then
dp[#dp+1]=dr
end
end
as(dp,dm,dn)
else
as(c3,dm,dn)
end
end
local function dm()
bY.Scale=0.6
for dn,dp in ipairs({b3,b4})do
dp.frame.Visible=false
dp.frame.Size=b(0,0,0,3)
end
b6 .TextTransparency=1
b6 .Position=b(0,0,0,162)
as(b7,0)
end
local function dn(dp,dq)
dp.frame.Size=b(0,0,0,3)
dp.frame.Position=b(0.5,dp.a.X,0.5,dp.a.Y)
dp.frame.Visible=true
local dr=(dp.a+dp.b)/2
ao(dp.frame,dq,{Size=b(0,dp.len,0,3),Position=b(0.5,dr.X,0.5,dr.Y)})
end
local function dp(dq,dr)
local ds=T.confetti
for dt=1,dq do
local du=(dt/dq)*math.pi*2+math.random()*0.3
local dv=70+math.random()*45
local dw=af("Frame",{AnchorPoint=d(0.5,0.5),Position=b(0.5,0,0.5,-12),Size=b(0,math.random(4,7),0,math.random(3,5)),BackgroundColor3=ds[math.random(#ds)],BorderSizePixel=0,Rotation=math.random(0,360),ZIndex=3},b5)
af("UICorner",{CornerRadius=e(0,2)},dw)
local dx=0.55+math.random()*0.3
ao(dw,dx,{Position=b(0.5,math.cos(du)*dv,0.5,-12+math.sin(du)*dv*0.85+14),Rotation=dw.Rotation+math.random(-260,260)},f.Quint)
task.delay(dx*0.6,function()
ao(dw,dx*0.8,{BackgroundTransparency=1})
end)
task.delay(dx*1.5+0.2,function()
dw:Destroy()
end)
end
if dr then
local dt,du=ap(b5,56,2,T.accent,0.2)
dt.Position=b(0.5,0,0.5,-12)
ao(dt,0.7,{Size=b(0,150,0,150)},f.Quint)
ao(du,0.7,{Transparency=1})
task.delay(0.8,function()
dt:Destroy()
end)
end
end
local function dq(dr,ds)
dj=true
bA.ready=false
bM.dismissAll()
local dt
task.spawn(function()
local du,dv,dw=pcall(bh,dr)
dt={ok=du,valid=dv,reason=dw}
end)
dl(0,0.25)
task.wait(0.25)
cd.Visible=false
bR.Position=b(0.5,0,0.5,0)
bV:Play()
as(c2,1,0.25)
local du=ds and J or I
local dv=os.clock()
repeat
task.wait()
until(dt and os.clock()-dv>=du)or os.clock()-dv>15
if not(dt and dt.ok and dt.valid)then
as(c2,0,0.25)
task.wait(0.25)
bV:Cancel()
cd.Visible=true
dl(1,0.35)
if dt and dt.ok then
local dw=dt.reason and tostring(dt.reason)or"That key isn't valid. Get a new one."
if dw:lower():find("expir")then
bx.expired+=1
by()
end
bN("Invalid key",dw,"error")
else
local dw=dt and dt.valid and tostring(dt.valid)or"Couldn't check your key. Try again."
bN("Something went wrong",dw,"error")
end
task.wait(0.35)
bA.ready=true
dj=false
return
end
cC.Text="Key valid"
ah(cC,"TextColor3","success")
b6 .Text=ds and"Saved Key Found!"or"Correct Key!"
if bd then
bk(bn,dr)
end
bx.valid+=1
bx.last=os.time()
by()
as(c2,0,0.25)
task.wait(0.25)
bV:Cancel()
dm()
bW.Visible=true
as(b7,1,0.25)
ao(bY,0.45,{Scale=1},f.Back)
task.wait(ds and 0.15 or 0.4)
dn(b3,0.14)
task.wait(0.14)
dn(b4,0.22)
task.wait(0.22)
bK.celebrate(b5)
if ds then
dp(10,false)
else
dp(22,true)
task.delay(0.3,function()
dp(12,false)
end)
end
task.wait(ds and 0.2 or 1)
ao(b6,0.3,{TextTransparency=0,Position=b(0,0,0,156)},f.Quint)
task.wait(ds and 0.35 or 1)
bB=true
as(b7,0,0.2)
ao(b6,0.2,{TextTransparency=1})
task.wait(0.2)
bW.Visible=false
bK.show(false)
bK.border(false)
local dw=cc(bM.styleKey())
b8 .Visible=true
dw.spin:Play()
bO.acquire()
local dx=bC.AbsoluteSize
local dy,dz
if dw.top then
dy=dx.X/2
dz=12+dw.h/2
else
dy=dx.X-16-dw.w/2
dz=dx.Y-16-dw.h/2
end
ao(bD,0.7,{Size=b(0,dw.w,0,dw.h),Position=b(0,dy,0,dz)},f.Quart,Enum.EasingDirection.InOut)
ao(bF,0.7,{BackgroundColor3=dw.bg,BackgroundTransparency=dw.bgTransparency})
ao(bG,0.7,{CornerRadius=e(0,dw.radius)})
ao(bI,0.4,{GroupTransparency=1})
ao(bE,0.5,{ImageTransparency=1})
ao(bH,0.5,{Transparency=dw.borderTransparency,Color=dw.border})
task.delay(0.35,function()
as(dw.items,1,0.3)
end)
task.wait(0.75)
task.wait(ds and 0.2 or 1)
local dA
task.spawn(function()
local dB=aE.Callback
if type(dB)=="string"and dB~=""then
if not loadstring then
dA="loadstring is not available"
return
end
local dC,dD=loadstring(dB)
if not dC then
dA=dD
return
end
dB=dC
end
if type(dB)=="function"then
local dC,dD=pcall(dB,dr)
if not dC then
dA=dD
end
end
end)
task.wait(0.3)
dw.spin:Cancel()
bO.release()
as(dw.items,0,0.25)
ao(bF,0.3,{BackgroundTransparency=1})
ao(bH,0.3,{Transparency=1})
task.wait(0.35)
if dA then
bN("Script error",tostring(dA):sub(1,80),"error",nil,5)
task.wait(5.5)
end
bC:Destroy()
end
local function dr()
if not bA.ready or bA.closing or dj then
return
end
local ds=cj.Text:match("^%s*(.-)%s*$")
if ds==""then
bN("Empty key","Paste your key in the box first.","warn","key")
return
end
dq(ds)
end
ck.MouseButton1Click:Connect(dr)
cj.FocusLost:Connect(function(ds)
if ds then
dr()
end
end)
c1=function()
if bA.closing then
return
end
bA.closing=true
bA.ready=false
bM.dismissAll()
bK.play("Close")
bK.show(false)
bK.border(false)
at(cY,T.muted)
ao(cX,0.15,{BackgroundTransparency=1})
if not aZ then
dl(0,0.3)
ao(bF,0.35,{BackgroundTransparency=1})
ao(bI,0.35,{GroupTransparency=1})
ao(bH,0.35,{Transparency=1})
ao(bE,0.35,{ImageTransparency=1})
task.wait(0.4)
bC:Destroy()
return
end
dl(0,0.2)
task.wait(0.2)
cd.Visible=false
bQ.Position=b(0.5,0,0.5,0)
ao(bQ,0.4,{ImageTransparency=0})
ao(bH,0.5,{Transparency=0.55})
ao(bD,0.65,{Size=b(0,aK,0,aK)},f.Quart,Enum.EasingDirection.InOut)
task.wait(0.7)
ao(bF,0.35,{BackgroundTransparency=1})
ao(bI,0.35,{GroupTransparency=1})
ao(bQ,0.35,{ImageTransparency=1})
ao(bH,0.35,{Transparency=1})
ao(bE,0.35,{ImageTransparency=1})
task.wait(0.4)
bC:Destroy()
end
cX.MouseButton1Click:Connect(function()
if not bA.ready or bA.closing then
return
end
task.spawn(c1)
end)
cX.MouseEnter:Connect(function()
if not bA.ready or bA.closing then
return
end
ao(cX,0.15,{BackgroundTransparency=0})
at(cY,T.text)
end)
cX.MouseLeave:Connect(function()
if not bA.ready or bA.closing then
return
end
ao(cX,0.15,{BackgroundTransparency=1})
at(cY,T.muted)
end)
cZ.MouseEnter:Connect(function()
if not bA.ready or bA.closing then
return
end
ao(cZ,0.15,{BackgroundTransparency=0})
at(c0,T.text)
end)
cZ.MouseLeave:Connect(function()
ao(cZ,0.15,{BackgroundTransparency=1})
at(c0,T.muted)
end)
local ds=0.8
local dt=false
local function du(dv)
if not bA.ready or bA.closing or dj or dt then
return
end
dt=true
bA.ready=false
bM.dismissAll()
at(c0,T.muted)
ao(cZ,0.15,{BackgroundTransparency=1})
dl(0,0.25)
task.wait(0.25)
cd.Visible=false
bR.Position=b(0.5,0,0.5,0)
bV:Play()
as(c2,1,0.25)
task.wait(0.4)
S=(dv and table.find(Q,dv))or(S%#Q+1)
local dw=Q[S]
bK.play("Theme")
bK.show(false)
au(dw,ds)
bK.setTheme(dw)
bK.show(true)
bs.theme=dw
bs.season=u.seasonal()
bu()
task.wait(ds+0.3)
as(c2,0,0.25)
task.wait(0.25)
bV:Cancel()
cd.Visible=true
bK.intro()
dl(1,0.35)
bK.typewriter(bK.greet)
bK.border(true)
bN("Theme: "..dw,"Theme applied.","info","moon")
task.wait(0.35)
bA.ready=true
dt=false
end
cZ.MouseButton1Click:Connect(function()
task.spawn(du)
end)
bK.switchTheme=du
do
local dv=af("CanvasGroup",{Name="ThemePicker",Size=b(1,0,1,0),BackgroundColor3="bg",BorderSizePixel=0,GroupTransparency=1,Visible=false,ZIndex=30},bF)
af("UICorner",{CornerRadius=e(0,10)},dv)
af("TextButton",{Size=b(1,0,1,0),BackgroundTransparency=1,Text=""},dv)
ad(aj(dv,"Choose a theme",18,12,220,22,15,"text"))
local dw=af("TextButton",{Position=b(1,-38,0,11),Size=b(0,26,0,26),BackgroundColor3="card",BorderSizePixel=0,AutoButtonColor=false,Text="✕",TextSize=13,TextColor3="text",FontFace=w},dv)
ak(dw,7,"stroke")
dw:FindFirstChildOfClass("UIStroke").ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local dx=af("ScrollingFrame",{Position=b(0,14,0,46),Size=b(1,-24,1,-56),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=a(140,140,140),CanvasSize=b(0,0,0,math.ceil(#Q/4)*46+8)},dv)
af("UIPadding",{PaddingLeft=e(0,4),PaddingTop=e(0,4)},dx)
af("UIGridLayout",{CellSize=b(0,100,0,38),CellPadding=b(0,8,0,8),SortOrder=Enum.SortOrder.LayoutOrder},dx)
local dy={}
local function dz(dA)
cq()
bK.pickerOpen=dA
bK.play(dA and"Open"or"Toggle")
if dA then
dv.Visible=true
end
ao(dv,0.25,{GroupTransparency=dA and 0 or 1})
if dA then
for dB,dC in ipairs(dy)do
local dD=dC.name==Q[S]
dC.stroke.Thickness=dD and 3 or 1.5
dC.stroke.Color=dD and a(255,255,255)or dC.accent
dC.scale.Scale=0.7
task.delay(math.min(dB,16)*0.015,function()
ao(dC.scale,0.3,{Scale=1},f.Back)
end)
end
end
if not dA then
task.delay(0.27,function()
if not bK.pickerOpen then
dv.Visible=false
end
end)
end
end
for dA,dB in ipairs(Q)do
local dC=R[dB]
local dD=u.fx[dB]
local dE=af("TextButton",{Name=dB,LayoutOrder=dA<=#Q-#u.order and 100+dA or dA,BackgroundColor3=dC.bg,BorderSizePixel=0,AutoButtonColor=false,Text=dB,TextSize=11,TextColor3=dC.text,TextTruncate=Enum.TextTruncate.AtEnd,FontFace=w},dx)
af("UICorner",{CornerRadius=e(0,8)},dE)
local dF=af("UIStroke",{Thickness=1.5,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=dC.accent},dE)
local dG=af("UIScale",{Scale=1},dE)
table.insert(dy,{name=dB,button=dE,stroke=dF,scale=dG,accent=dC.accent})
local dH=bK.shape(dE,dD and dD.shapes[1]or"dot",12,dC.accent)
dH.Position=b(0,-4,0.5,0)
af("UIPadding",{PaddingLeft=e(0,14)},dE)
dE.MouseEnter:Connect(function()
bK.play("Hover")
ao(dG,0.15,{Scale=1.05})
end)
dE.MouseLeave:Connect(function()
ao(dG,0.15,{Scale=1})
end)
dE.MouseButton1Click:Connect(function()
if not bK.pickerOpen then
return
end
dz(false)
task.spawn(du,dB)
end)
end
bK.paletteBtn.MouseButton1Click:Connect(function()
if bA.ready and not bA.closing and not dj then
dz(true)
end
end)
dw.MouseButton1Click:Connect(function()
dz(false)
end)
end
bK.muteBtn.MouseButton1Click:Connect(function()
if not bA.ready or bA.closing then
return
end
bK.sounds.enabled=not bK.sounds.enabled
bK.muteLabel()
bs.muted=not bK.sounds.enabled
bu()
bK.play("Toggle")
end)
do
bK.button(ck,{lift=true,ripple=true})
bK.shine(ck)
bK.button(cl,{lift=true,ripple=true,wiggle=cn})
bK.hover(cl,"btn2","btn2Hover")
bK.button(co,{ripple=true})
bK.button(cX,{scale=1.18})
bK.button(cZ,{scale=1.18,wiggle=c0})
for dv,dw in ipairs({bK.paletteBtn,bK.muteBtn})do
bK.button(dw,{lift=true,ripple=true})
bK.hover(dw,"card","btn2Hover")
bK.polish(dw)
end
bK.polish(ck)
bK.polish(cl)
for dv,dw in ipairs({cF,cJ,cT})do
bK.hover(dw,"card","btn2")
end
bK.button(cF,{ripple=true,glow=true})
bK.button(cJ,{ripple=true,glow=true,wiggle=cJ:FindFirstChildOfClass("Frame")})
bK.button(cT,{ripple=true,glow=true,wiggle=cU})
bK.button(cM,{})
bK.input(cj,ch)
bK.keyInput=ch
bK.shimmer(cf)
function bK.intro()
local dv={}
for dw,dx in ipairs(ce:GetChildren())do
if dx:IsA("GuiObject")and dx~=bK.logo then
dv[#dv+1]=dx
end
end
dv[#dv+1]=cw
dv[#dv+1]=cA
bK.entrance(dv)
end
end
bK.setTheme(Q[S])
pcall(function()
local dv=game:GetService("CoreGui"):FindFirstChild(bC.Name)
if dv then
dv:Destroy()
end
end)
bC.Parent=game:GetService("CoreGui")
local function dv()
if bB then
return
end
local dw=bC.AbsoluteSize
bD.Position=b(0,math.floor(dw.X/2),0,math.floor(dw.Y/2))
end
dv()
bC:GetPropertyChangedSignal("AbsoluteSize"):Connect(dv)
task.spawn(function()
bK.play("Open")
if aZ then
bK.show(true)
bD.Size=b(0,aK-20,0,aK-20)
ao(bD,0.6,{Size=b(0,aK,0,aK)},f.Quint)
ao(bF,0.5,{BackgroundTransparency=0})
ao(bI,0.5,{GroupTransparency=0})
ao(bQ,0.5,{ImageTransparency=0})
if aN then
ao(bH,0.5,{Transparency=0.55})
end
ao(bE,0.5,{ImageTransparency=0.6})
task.wait(aM)
ao(bH,0.7,{Transparency=1})
ao(bD,0.85,{Size=b(0,B,0,C)},f.Quint)
ao(bQ,0.7,{Position=b(0.5,0,0.5,-20)},f.Quint)
task.wait(0.35)
bV:Play()
as(c2,1,0.4)
task.wait(aL)
as(c2,0,0.3)
ao(bQ,0.3,{ImageTransparency=1})
task.wait(0.2)
bV:Cancel()
else
bD.Size=b(0,B,0,C)
task.wait(aL)
ao(bF,0.5,{BackgroundTransparency=0})
ao(bI,0.5,{GroupTransparency=0})
ao(bE,0.5,{ImageTransparency=0.6})
task.wait(0.25)
end
while not aJ do
task.wait()
end
cd.Visible=true
bK.show(true)
bK.border(true)
bK.intro()
dl(1,0.45)
bK.typewriter(cf,0.07)
bK.typewriter(cg)
bK.typewriter(bK.greet)
task.wait(0.3)
bA.ready=true
if bo and not dj then
cj.Text=bo
task.wait(0.15)
dq(bo,true)
end
end)
local dw={}
function dw:SetGetkeyTitle(dy)
av.SetGetkeyTitle(dy)
return self
end
function dw:SetGetkeyIcon(dy)
av.SetGetkeyIcon(dy)
return self
end
function dw:SetNotifStyle(dy)
av.SetNotifStyle(dy)
return self
end
dw.NotifStyle=dw.SetNotifStyle
function dw:GetMethod(dy)
av.GetMethod(dy)
return self
end
function dw:SetUIFont(dy)
av.SetUIFont(dy)
return self
end
function dw:SetTitleFont(dy)
av.SetTitleFont(dy)
return self
end
function dw:SetTheme(dy)
task.spawn(function()
while bC.Parent and not bA.closing and not bA.ready do
task.wait(0.1)
end
if R[dy]and bC.Parent then
bK.switchTheme(dy)
end
end)
return self
end
function dw:SetSoundEnabled(dy)
bK.sounds.enabled=dy==true
bK.muteLabel()
return self
end
function dw:SetVolume(dy)
bK.sounds.volume=math.clamp(tonumber(dy)or 0.5,0,1)
return self
end
dw.Gui=bC
return setmetatable(dw,{__index=function(dx,dy)
local dz=bC[dy]
if type(dz)=="function"then
return function(dA,...)
return dz(bC,...)
end
end
return dz
end,__newindex=function(dx,dy,dz)
bC[dy]=dz
end})
end
return av
end
g["m10"]=function()
local j={FONT="rbxassetid://12187365364",KEY="rbxassetid://96510194465420",SUBMIT="rbxassetid://113692007244654",LINK="rbxassetid://114238209622913",DISCORD="rbxassetid://127255077587058",GLOW="rbxassetid://8992230677",LOGO="rbxassetid://135012855003966",CLOSE_ICON="rbxassetid://110786993356448",MOON_ICON="rbxassetid://83380517901735",SHADOW="rbxassetid://6014261993",GAME_PLACEHOLDER="rbxassetid://74584987850498"}
return j
end
g["m9"]=function()
local j="https://jnkie.com/sdk/library.lua"
local k={}
k.__index=k
local function l(m)
if not loadstring then
return nil,"loadstring is not available"
end
local n,o=pcall(function()
return game:HttpGet(m)
end)
if not n then
return nil,tostring(o)
end
local p,q=loadstring(o)
if not p then
return nil,tostring(q)
end
local r,s=pcall(p)
if not r then
return nil,tostring(s)
end
return s
end
function k.new(m)
m=m or{}
local self=setmetatable({},k)
self.__isJnkieInstance=true
self.service=m.Service or m.service
self.identifier=m.Identifier or m.identifier
self.provider=m.Provider or m.provider or"Mixed"
self.client=nil
self.loadError=nil
if not self.service or self.service==""then
warn("[Jnkie] Service is missing — check your dashboard for the exact name")
end
if not self.identifier or self.identifier==""then
warn("[Jnkie] Identifier is missing — check your dashboard for your user ID")
end
return self
end
function k:_client()
if self.client then
return self.client
end
local n,o=l(j)
if not n then
self.loadError=o
warn("[Jnkie] failed to load SDK: "..tostring(o))
return nil
end
n.service=self.service
n.identifier=self.identifier
n.provider=self.provider
self.client=n
return n
end
local function m(n)
if type(n)~="table"then
return false
end
if n.valid==true or n.success==true then
return true
end
if n.message=="KEY_VALID"or n.message=="KEYLESS"then
return true
end
return false
end
function k:CheckKey(o)
local p=self:_client()
if not p then
return{valid=false,error=self.loadError or"SDK_LOAD_FAILED"}
end
local q,r=pcall(p.check_key,o)
if not q then
return{valid=false,error=tostring(r)}
end
if type(r)~="table"then
return{valid=false,error="UNEXPECTED_RESPONSE: "..tostring(r)}
end
r.valid=m(r)
return r
end
function k:GetKeyLink()
local o=self:_client()
if not o then
return nil,self.loadError or"SDK_LOAD_FAILED"
end
local p,q,r=pcall(o.get_key_link)
if not p then
return nil,tostring(q)
end
return q,r
end
function k:Validator()
local o=self
local p=setmetatable({__isJnkie=true,__instance=o},{__call=function(p,q)
local r=o:CheckKey(q)
local s=r and(r.error or r.message)
return r and r.valid==true,s
end})
return p
end
return k
end
g["m8"]=function()
local j="https://secure.pandauth.com/pv4/lib"
local k={INVALID_KEY="key is invalid or expired.",RATE_LIMITED="you are being rate limited, please wait a moment and try again.",NETWORK="network error, please try again.",NO_SERVICE="Panda ServiceId is missing or invalid.",NO_KEY="key is empty.",NO_HTTP="your executor doesn't support HTTP requests.",IDENTITY="couldn't verify the Panda server identity, please try again later.",PROTOCOL="Panda protocol error, please try again later."}
local l={}
l.__index=l
function l.new(m)
m=m or{}
local self=setmetatable({},l)
local o=m.ServiceId or m.Service or m.serviceId
self.serviceId=o~=nil and tostring(o)or""
self.debug=m.Debug==true
self.lib=nil
self.loading=false
if self.serviceId==""then
warn("[Panda] ServiceId is missing — check your Panda dashboard")
end
return self
end
function l:_load()
while self.loading do
task.wait(0.1)
end
if self.lib then
return self.lib
end
if self.serviceId==""then
return nil,k.NO_SERVICE
end
self.loading=true
local n,o
local p,q=pcall(function()
return game:HttpGet(j)
end)
if not p or type(q)~="string"or q==""then
o="couldn't download the Panda library."
elseif not loadstring then
o="loadstring is not available."
else
local r,s=loadstring(q)
if not r then
o="couldn't load the Panda library: "..tostring(s)
else
local t,u=pcall(r)
if t and type(u)=="table"and type(u.configure)=="function"then
local v,w=pcall(u.configure,{serviceId=self.serviceId,debug=self.debug,kickOnDetect=false})
if v then
n=u
else
o="couldn't configure the Panda library: "..tostring(w)
end
else
o="Panda library failed to initialize."
end
end
end
self.loading=false
if n then
self.lib=n
return n
end
return nil,o
end
function l:CheckKey(n)
n=tostring(n or""):match("^%s*(.-)%s*$")
if n==""then
return false,k.NO_KEY
end
local o,p=self:_load()
if not o then
return false,p
end
if type(o.validateEx)=="function"then
local q,r,s=pcall(o.validateEx,n)
if not q then
return false,tostring(r)
end
if r==true then
return true
end
return false,k[s]or("Panda error: "..tostring(s))
end
local q,r=pcall(o.validate,n)
if not q then
return false,tostring(r)
end
if type(r)=="table"and r.success==true then
return true
end
local s=type(r)=="table"and(r.reason or r.error)or nil
return false,k[s]or tostring(s or"key is invalid.")
end
function l:GetKeyLink()
local n,o=self:_load()
if not n then
return nil,o
end
if type(n.getKeyUrl)~="function"then
return nil,"Panda library has no getKeyUrl."
end
local p,q=pcall(n.getKeyUrl)
if p and type(q)=="string"and q~=""then
return q
end
return nil,"Failed to get link."
end
return l
end
g["m5"]=function()
local j=game:GetService("HttpService")
local k=game:GetService("Players")
local l=(function()
local l=2^32;local m=l-1;local function n(o,p)local q,r=0,1;while o~=0 or p~=0 do local s,t=o%2,p%2;local u=(s+t)%2;q=q+u*r;o=math.floor(o/2)p=math.floor(p/2)r=r*2 end;return q%l end;local function o(p,q,r,...)local s;if q then p=p%l;q=q%l;s=n(p,q)if r then s=o(s,r,...)end;return s elseif p then return p%l else return 0 end end;local function p(q,r,s,...)local t;if r then q=q%l;r=r%l;t=(q+r-n(q,r))/2;if s then t=p(t,s,...)end;return t elseif q then return q%l else return m end end;local function q(r)return m-r end;local function r(s,t)if t<0 then return lshift(s,-t)end;return math.floor(s%2^32/2^t)end;local function s(t,u)if u>31 or u<-31 then return 0 end;return r(t%l,u)end;local function t(u,v)if v<0 then return s(u,-v)end;return u*2^v%2^32 end;local function u(v,w)v=v%l;w=w%32;local x=p(v,2^w-1)return s(v,w)+t(x,32-w)end;local v={0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2}local function w(x)return string.gsub(x,".",function(y)return string.format("%02x",string.byte(y))end)end;local function x(y,z)local A=""for B=1,z do local C=y%256;A=string.char(C)..A;y=(y-C)/256 end;return A end;local function y(z,A)local B=0;for C=A,A+3 do B=B*256+string.byte(z,C)end;return B end;local function z(A,B)local C=64-(B+9)%64;B=x(8*B,8)A=A.."\128"..string.rep("\0",C)..B;assert(#A%64==0)return A end;local function A(B)B[1]=0x6a09e667;B[2]=0xbb67ae85;B[3]=0x3c6ef372;B[4]=0xa54ff53a;B[5]=0x510e527f;B[6]=0x9b05688c;B[7]=0x1f83d9ab;B[8]=0x5be0cd19;return B end;local function B(C,D,E)local F={}for G=1,16 do F[G]=y(C,D+(G-1)*4)end;for G=17,64 do local H=F[G-15]local I=o(u(H,7),u(H,18),s(H,3))H=F[G-2]F[G]=(F[G-16]+I+F[G-7]+o(u(H,17),u(H,19),s(H,10)))%l end;local G,H,I,J,K,L,M,N=E[1],E[2],E[3],E[4],E[5],E[6],E[7],E[8]for O=1,64 do local P=o(u(G,2),u(G,13),u(G,22))local Q=o(p(G,H),p(G,I),p(H,I))local R=(P+Q)%l;local S=o(u(K,6),u(K,11),u(K,25))local T=o(p(K,L),p(q(K),M))local U=(N+S+T+v[O]+F[O])%l;N=M;M=L;L=K;K=(J+U)%l;J=I;I=H;H=G;G=(U+R)%l end;E[1]=(E[1]+G)%l;E[2]=(E[2]+H)%l;E[3]=(E[3]+I)%l;E[4]=(E[4]+J)%l;E[5]=(E[5]+K)%l;E[6]=(E[6]+L)%l;E[7]=(E[7]+M)%l;E[8]=(E[8]+N)%l end;local function C(D)D=z(D,#D)local E=A({})for F=1,#D,64 do B(D,F,E)end;return w(x(E[1],4)..x(E[2],4)..x(E[3],4)..x(E[4],4)..x(E[5],4)..x(E[6],4)..x(E[7],4)..x(E[8],4))end;
return C
end)()
local m={}
m.__index=m
local n={"https://api.platoboost.app","https://api.platoboost.com","https://api.platoboost.net"}
local o=10*60
local p="you are being rate limited, please wait 20 seconds and try again."
local q="server returned an invalid status code, please try again later."
local r={["Content-Type"]="application/json"}
local s=Random.new()
local function t()
return request or http_request or(syn and syn.request)or(http and http.request)
end
local function u()
if gethwid then
local v,w=pcall(gethwid)
if v and w~=nil and tostring(w)~=""then
return tostring(w)
end
end
local v=k.LocalPlayer
return tostring(v and v.UserId or 0)
end
local function v()
local w=table.create(16)
for x=1,16 do
w[x]=string.char(s:NextInteger(97,122))
end
return table.concat(w)
end
local function w(x)
local y,z=pcall(j.JSONDecode,j,x)
if y and type(z)=="table"then
return z
end
return nil
end
function m.new(x)
x=x or{}
local self=setmetatable({},m)
self.__isPlatoboostInstance=true
local z=x.ServiceId or x.Service or x.service
self.service=tonumber(z)or z
self.secret=x.Secret or x.secret
local A=x.UseNonce
if A==nil then
A=x.useNonce
end
self.useNonce=A~=false
local B=x.Host or x.host
if type(B)=="string"and B~=""then
B=B:gsub("/+$","")
if not B:match("^https?://")then
B="https://"..B
end
self.host=B
end
self.identifier=nil
self.requestSending=false
self.cachedLink=nil
self.cachedTime=0
if self.service==nil or self.service==""then
warn("[Platoboost] ServiceId is missing — check your Platoboost dashboard")
end
if self.useNonce and(type(self.secret)~="string"or self.secret=="")then
warn("[Platoboost] Secret is missing — keys can't be verified without it")
end
return self
end
function m:_host()
if self.host then
return self.host
end
local y=t()
if y then
for z,A in ipairs(n)do
local B,C=pcall(y,{Url=A.."/public/connectivity",Method="GET"})
if B and type(C)=="table"and(C.StatusCode==200 or C.StatusCode==429)then
self.host=A
return self.host
end
end
end
self.host=n[1]
return self.host
end
function m:_identifier()
if not self.identifier then
self.identifier=l(u())
end
return self.identifier
end
function m:_send(y)
local z=t()
if not z then
return nil,"your executor doesn't support HTTP requests."
end
local A,B=pcall(z,y)
if not A then
return nil,tostring(B)
end
if type(B)~="table"then
return nil,"invalid response from server."
end
return B
end
function m:GetKeyLink()
if self.cachedLink and self.cachedTime+o>os.time()then
return self.cachedLink
end
if self.service==nil or self.service==""then
return nil,"Platoboost ServiceId is missing."
end
local y,z=self:_send({Url=self:_host().."/public/start",Method="POST",Body=j:JSONEncode({service=self.service,identifier=self:_identifier()}),Headers=r})
if not y then
return nil,z
end
if y.StatusCode==200 then
local A=w(y.Body)
if A then
if A.success==true and type(A.data)=="table"and A.data.url then
self.cachedLink=A.data.url
self.cachedTime=os.time()
return self.cachedLink
end
return nil,tostring(A.message or"Failed to get link.")
end
elseif y.StatusCode==429 then
return nil,p
end
return nil,"Failed to get link."
end
function m:_integrityOk(y,z)
if not self.useNonce then
return true
end
return y.hash==l("true".."-"..z.."-"..tostring(self.secret))
end
function m:_redeem(y)
local z=v()
local A={identifier=self:_identifier(),key=y}
if self.useNonce then
A.nonce=z
end
local B,C=self:_send({Url=self:_host().."/public/redeem/"..tostring(self.service),Method="POST",Body=j:JSONEncode(A),Headers=r})
if not B then
return false,C
end
if B.StatusCode==429 then
return false,p
end
if B.StatusCode~=200 then
return false,q
end
local D=w(B.Body)
if not D then
return false,"invalid response from server."
end
if D.success~=true then
local E=tostring(D.message or"request failed.")
if E:sub(1,27)=="unique constraint violation"then
return false,"you already have an active key, please wait for it to expire before redeeming it."
end
return false,E
end
local E=type(D.data)=="table"and D.data or{}
if E.valid~=true then
return false,"key is invalid."
end
if not self:_integrityOk(E,z)then
return false,"failed to verify integrity."
end
return true
end
function m:_verify(y)
local z=v()
local A=self:_host()
.."/public/whitelist/"
..tostring(self.service)
.."?identifier="
..self:_identifier()
.."&key="
..j:UrlEncode(y)
if self.useNonce then
A=A.."&nonce="..z
end
local B,C=self:_send({Url=A,Method="GET"})
if not B then
return false,C
end
if B.StatusCode==429 then
return false,p
end
if B.StatusCode~=200 then
return false,q
end
local D=w(B.Body)
if not D then
return false,"invalid response from server."
end
if D.success~=true then
return false,tostring(D.message or"request failed.")
end
local E=type(D.data)=="table"and D.data or{}
if E.valid==true then
if not self:_integrityOk(E,z)then
return false,"failed to verify integrity."
end
return true
end
if y:sub(1,4)=="KEY_"then
return self:_redeem(y)
end
return false,"key is invalid."
end
function m:CheckKey(y)
y=tostring(y or""):match("^%s*(.-)%s*$")
if y==""then
return false,"key is empty."
end
if self.service==nil or self.service==""then
return false,"Platoboost ServiceId is missing."
end
if self.useNonce and(type(self.secret)~="string"or self.secret=="")then
return false,"Platoboost Secret is missing."
end
if self.requestSending then
return false,"a request is already being sent, please slow down."
end
self.requestSending=true
local z,A,B=pcall(self._verify,self,y)
self.requestSending=false
if not z then
return false,tostring(A)
end
return A==true,B
end
function m:Validator()
local y=self
return setmetatable({__isPlatoboost=true,__instance=y},{__call=function(z,A)
return y:CheckKey(A)
end})
end
return m
end
g["m6"]=function()
local j=a
local k=j(255,255,255)
local l={}
l.order={"Christmas","Snow","Thanksgiving","Halloween","NewYear","Valentine","Easter","Sakura","Summer","Autumn","Ocean","Galaxy","Neon","Matrix","Sunset","Gold"}
local m={"bg","input","card","stroke","btn2","btn2Hover","text","muted","accent","warn","success","error","submitBg","submitText","glowBase","glowFrom","glowTo"}
l.themes={}
for n,o in pairs({["Amber"]="a0541084440ab0621cce843eba6c26c87a34ffffffffe4c4fffffffff0aad7ffcd6e12126e3206fffffffffffffffffffff0dcffffffffdca0ffb45afff0aa6e3206",["Amethyst"]="1410141813181c161c2820292a242b362f37e9e5ea7d737eebc7f6f0b06c78d28cf07878ebc7f618121ae2dae6ffffffebc7f6ebc7f678d28cfffffff0b06c96beff",["Autumn"]="221a121b140d2f241856442c3e301f503e28faeedabca888de8238ffc86e7ddc91ff7373964820ffffffde8238de8238964820de8238be3c28e6be46788232964820",["Carmim"]="0a0a0a100e0e141111262020201c1c2e2828f0ecec827a7ae62d37f0b06c78d28cf078788b111bffffffff7878ff5a5ac81423e62d37ff7878fffffff0b06c96141e",["Christmas"]="0e20160a1911162d1f34563e203a2a2c4c38faf6eca0bea8ff5252ffc86e7ddc91ff7373be1e2dffffffff5252ff5252be1e2de6323c3cbe64ffffffffd65a961423",["Dark"]="0a0a0a1212121717172e2e2e222222303030ffffff969696fffffff0b06c78d28cf07878424242ffffffffffffffffffd2d2d2ffffffc8c8c88c8c8cf0b06c78d28c",["Easter"]="faf4ffefe7f8f3ecfbd5c5e8e8ddf6dbccf03c2a527e6c94965cd6ffc86e7ddc91ff7373965cd6ffffff965cd6965cd6965cd6ffa0be96d7b4ffd66e96beffbe8cf0",["Galaxy"]="0c081c090616160f2e3426602017422e225aeee8ff988cc4be82ffffc86e7ddc91ff73737c42dcffffffbe82ffbe82ff7c42dcbe82ff64b4ffff78dcffffff7c42dc",["Gold"]="0e0c080a090619150d42371c241e11342b16fff4d6a89870f0c44cffc86e7ddc91ff7373c89c28181000f0c44cf0c44cc89c28f0c44cffe896c89c28ffffff8c6814",["Halloween"]="120a1a0d07141e112a3e26542a193a3a234ef5ebffa087b9ff8a1cffc86e7ddc91ff7373e66c08190a04ff8a1cff8a1ce66c08ff8a1c9646dc6ee650ffffff3c1e50",["Indigo"]="140e3a0f0a2e1c144c322870261d60342a7af0eeff968ecc9684fff0be7878dca0ff788c5440d2ffffffa08cff8c78ff5a46e69684ffc8befffffffff0be785440d2",["Light"]="fffffff0f0f0f5f5f5d8d8d8e8e8e8dadada0a0a0a6e6e6e0a0a0ac474181c9648d23a3a141414ffffff1e1e1e3c3c3c0000000a0a0a5a5a5aa0a0a0e6963232aa64",["Matrix"]="020a04010702051409123a1c081e0d0d2c14c8ffd25ca06c32ff64ffc86e7ddc91ff737314963cffffff32ff6432ff6414963c32ff6496ffaf14963cffffff0a5a28",["Midnight"]="1a2c6812205022387c3e589e2c468e3a56a4ffffffbeccf0ffffffffd68cbeffd7ff96a0345cc4ffffffffffffffffffe2ecffffffffaac8ff6496ffffd68c345cc4",["Neon"]="08080e05050a10101c2c2c4e18182a24243ef0ffff8894b400ffe0ffc86e7ddc91ff7373ff28aaffffff00ffe000ffe0ff28aa00ffe0ff28aafff03c825affffffff",["NewYear"]="090a1806071212142a3632521e1f3c2c2d52fff8e1a8a2beffcf50ffc86e7ddc91ff7373e4b0301e1400ffcf50ffcf50e4b030ffcf50ff5aa050d2ffffffff966eff",["Ocean"]="05182c03122309243e18466c0d3050134068e6f8ff82b4ce3cd6e2ffc86e7ddc91ff7373128caaffffff3cd6e23cd6e2128caa3cd6e28cf0ebffffff3282dcffaa78",["Plant"]="1c5e38174e2e226c413a8c5c2c7a4a388c58ffffffbce2caffffffffd68cc8ffd2ff969660cd7a0e4224ffffffffffffebfff0ffffff96ebaa60cd7affd68cd2ffdc",["Plant-Dark"]="0a0a0a0e100e121613222a241c221d28302aeef2ee7a847c46d66ef0b06c78dc96f07878166534ffffff6eff965af0821eaa4646d66e96f5affffffff0b06c166534",["Sakura"]="341c282a162044263570445a5632446a4055fff0f5d6aabeffaac8ffc86e7ddc91ff7373f688b2340e1effaac8ffaac8f688b2ffaac8ffd7e4fffffff688b2aadc96",["Snow"]="162438111d2f1f30483e5a7c2a405c385272f0f8ffa0bcd6aae1ffffc86e7ddc91ff737378bef00a1e32aae1ffaae1ff78bef0ffffffc8e8ff8cc8ffe1f0ff64a0dc",["Summer"]="083646062d3b0d465924708613566c1c6880fffae8a0d0daffcd42ffc86e7ddc91ff7373ff96322e1400ffcd42ffcd42ff9632ffcd42ff963246dcdcffffffff5f78",["Sunset"]="28122c200e24381a3a66365e4822485e2e5affeee8d6a4b2ff8e64ffc86e7ddc91ff7373e84e68ffffffff8e64ff8e64e84e68ff8e64e84e68ffce6eaa50beffffff",["Thanksgiving"]="26160c1e1109341f115e3b21442a1758371efff0dccca884f59e42ffc86e7ddc91ff7373b85a1cfffffff59e42f59e42b85a1cf59e42c8461effcd5a8c5a28a0281e",["Valentine"]="2e0c1c2509163e12276c2846501a33662442ffecf3dc9eb8ff6996ffc86e7ddc91ff7373e0346cffffffff6996ff6996e0346cff6996ffb4cdffffffe0346cff3c5a",["Violet"]="5e40a24e348c6c4eb4886ccc785ac0886ad0ffffffd6caf2ffffffffd68cc8ffd2ffa0aa3a2070fffffffffffffffffff0e8ffffffffd6beffaa82ffffd68c3a2070"})do
local p={}
for q,r,s in o:gmatch("(%x%x)(%x%x)(%x%x)")do
p[#p+1]=a(tonumber(q,16),tonumber(r,16),tonumber(s,16))
end
local q={confetti={}}
for r,s in ipairs(m)do
q[s]=p[r]
end
for r=1,5 do
q.confetti[r]=p[#m+r]
end
l.themes[n]=q
end
l.fx={Christmas={hat="santa",snow=true,trees=true,shapes={"flake","flake","flake","dot","dot","gift"},mode="fall",count=34,lights={j(255,60,60),j(70,220,100),j(255,214,70),j(80,170,255)},greet="Merry Christmas!"},Snow={snow=true,shapes={"flake","flake","dot","dot","dot"},mode="fall",count=46,color=k,greet="Stay warm"},Thanksgiving={pile="leaf",shapes={"leaf"},mode="fall",count=22,greet="Happy Thanksgiving!"},Halloween={hat="witch",pile="pumpkin",shapes={"pumpkin","ghost","dot","dot"},mode="rise",count=20,lights={j(255,138,28),j(150,70,220)},greet="Happy Halloween!"},NewYear={hat="party",shapes={"spark","dot","spark","diamond"},mode="twinkle",count=28,color=j(255,214,110),fireworks=true,lights={j(255,214,80),k},greet="Happy New Year!"},Valentine={pile="heart",shapes={"heart"},mode="rise",count=24,color=j(255,105,150),greet="With love"},Easter={hat="bunny",pile="egg",shapes={"egg","egg","blossom"},mode="fall",count=18,greet="Happy Easter!"},Sakura={pile="blossom",shapes={"blossom","petal","petal"},mode="fall",count=28,color=j(255,190,212),greet="Hello Spring"},Summer={shapes={"bubble","bubble","dot"},mode="rise",count=22,color=j(190,240,245),greet="Enjoy Summer"},Autumn={pile="leaf",shapes={"leaf"},mode="fall",count=24,greet="Cozy Autumn"},Ocean={shapes={"bubble","bubble","dot"},mode="rise",count=26,color=j(150,230,240),greet="Dive In"},Galaxy={shapes={"spark","dot","dot","dot"},mode="twinkle",count=44,color=j(220,200,255),shooting=true,greet="To The Stars"},Neon={shapes={"square","diamond","ring"},mode="rise",count=24,rainbow=true,greet="Welcome Back"},Matrix={shapes={"digit"},mode="matrix",count=46,color=j(50,255,100),greet="Wake up..."},Sunset={shapes={"dot","dot","spark"},mode="rise",count=30,color=j(255,190,150),shooting=true,greet="Good Evening"},Gold={shapes={"spark","diamond","dot"},mode="twinkle",count=30,color=j(255,220,120),greet="Welcome, VIP"}}
l.default={shapes={"dot"},mode="rise",count=16,greet="Welcome Back"}
local function n(o)
local p=math.floor
local q,r,s=o%19,p(o/100),o%100
local t=(19*q+r-p(r/4)-p((r-p((r+8)/25)+1)/3)+15)%30
local u=(32+2*(r%4)+2*p(s/4)-t-s%4)%7
local v=t+u-7*p((q+11*t+22*u)/451)+114
local w=(o%4==0 and o%100~=0)or o%400==0
return(p(v/31)==3 and 0 or 31)+v%31+1+(w and 60 or 59)
end
local function o(p)
local q=(p.wday-1-(p.day-1))%7
return 22+(4-q)%7
end
function l.seasonal(p)
p=p or os.date("*t")
local q,r=p.month,p.day
local s=n(p.year)
if(q==12 and r>=27)or(q==1 and r<=6)then
return"NewYear"
elseif q==12 then
return"Christmas"
elseif p.yday>=s-7 and p.yday<=s+1 then
return"Easter"
elseif q==1 then
return"Snow"
elseif q==2 then
return r<=14 and"Valentine"or"Snow"
elseif q<=5 then
return"Sakura"
elseif q<=8 then
return"Summer"
elseif q==9 then
return"Autumn"
elseif q==10 then
return"Halloween"
end
return r<=o(p)+1 and"Thanksgiving"or"Autumn"
end
function l.greeting(p,q)
q=q or os.date("*t")
if p~=l.seasonal(q)then
return nil
end
local r,s
if p=="NewYear"then
if q.month==12 then
return(q.year+1).." is coming!"
end
return"Happy New Year "..q.year.."!"
elseif p=="Christmas"then
r,s=25,"Christmas"
elseif p=="Halloween"then
r,s=31,"Halloween"
elseif p=="Thanksgiving"then
r,s=o(q),"Thanksgiving"
else
return nil
end
local t=r-q.day
if t>1 then
return t.." days to "..s
elseif t==1 then
return s.." is tomorrow!"
end
return nil
end
return l
end
g["m4"]=function()
local j={}
local k="rbxasset://sounds/electronicpingshort.wav"
local l="rbxasset://sounds/clickfast.wav"
local m="rbxasset://sounds/switch.wav"
local n="rbxasset://sounds/button.wav"
local o={Hover={l,0.18,{{0,1.6}}},Click={n,0.6,{{0,1.15}}},Type={l,0.25,{{0,2.1}}},Toggle={m,0.6,{{0,1}}},Open={k,0.35,{{0,0.8},{0.09,1},{0.18,1.2}}},Close={k,0.35,{{0,1.1},{0.1,0.75}}},Notify={k,0.35,{{0,1.25}}},Warn={k,0.45,{{0,0.9},{0.14,0.9}}},Error={k,0.55,{{0,0.6},{0.13,0.45}}},Success={k,0.55,{{0,1},{0.1,1.26},{0.2,1.5},{0.32,2}}},Theme={k,0.4,{{0,1.5},{0.08,1.8}}},Firework={m,0.25,{{0,0.6}}}}
function j.new(p,q,r,s)
local self={enabled=q,volume=r}
local u={}
local function v(w,x,y)
if not self.enabled or not p.Parent then
return
end
pcall(function()
local z=c("Sound")
z.SoundId=w
z.Volume=x*self.volume
z.PlaybackSpeed=y
z.Parent=p
z:Play()
task.delay(3,function()
z:Destroy()
end)
end)
end
function self.play(w)
local x=o[w]
if not x then
return
end
local y=os.clock()
if u[w]and y-u[w]<0.05 then
return
end
u[w]=y
local z=s and s[w]
if z then
local A=tostring(z)
if A:match("^%d+$")then
A="rbxassetid://"..A
end
v(A,x[2],1)
return
end
for A,B in ipairs(x[3])do
if B[1]==0 then
v(x[1],x[2],B[2])
else
task.delay(B[1],v,x[1],x[2],B[2])
end
end
end
return self
end
return j
end
g["m1"]=function()
local j={}
local k=math.random
local l=a
local function m(n,o)
return n+(o-n)*k()
end
local function n(o,p,q,r,s,t,u,v)
local w=c("Frame")
w.AnchorPoint=d(0.5,0.5)
w.Position=b(p,0,q,0)
w.Size=b(r,0,s,0)
w.BackgroundColor3=t
w.BorderSizePixel=0
w.Rotation=v or 0
if u then
local x=c("UICorner")
x.CornerRadius=e(u,0)
x.Parent=w
end
w.Parent=o
return w
end
local function o(p,q,r)
local s=c("UIStroke")
s.Color=q
s.Thickness=r
s.Parent=p
return s
end
local p={l(232,130,42),l(196,62,34),l(240,180,50),l(160,90,36)}
local q={l(255,150,185),l(120,205,165),l(255,200,80),l(130,170,250)}
local r={}
function r.dot(s,t)
n(s,0.5,0.5,0.45,0.45,t,1)
end
function r.square(s,t)
n(s,0.5,0.5,0.65,0.65,t,0.15)
end
function r.diamond(s,t)
n(s,0.5,0.5,0.55,0.55,t,0.12,45)
end
function r.ring(s,t,u)
local v=n(s,0.5,0.5,0.7,0.7,t,1)
v.BackgroundTransparency=1
o(v,t,math.max(1,u*0.1))
end
function r.bubble(s,t,u)
r.ring(s,t,u)
n(s,0.38,0.36,0.16,0.16,t,1)
end
function r.flake(s,t,u)
local v=math.max(1,u*0.09)/u
for w=0,2 do
local x=w*60
n(s,0.5,0.5,1,v,t,1,x)
if u>=12 then
local y=math.rad(x)
for z,A in ipairs({-1,1})do
local B,C=0.5+math.cos(y)*0.3*A,0.5+math.sin(y)*0.3*A
n(s,B,C,v,0.28,t,1,x)
end
end
end
end
function r.spark(s,t)
for u=0,1 do
local v=n(s,0.5,0.5,1,0.1,t,1,u*90)
local w=c("UIGradient")
w.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.5,0),NumberSequenceKeypoint.new(1,1)})
w.Parent=v
end
n(s,0.5,0.5,0.24,0.24,t,1)
end
function r.heart(s,t)
n(s,0.5,0.55,0.55,0.55,t,0.04,45)
n(s,0.306,0.356,0.55,0.55,t,1)
n(s,0.694,0.356,0.55,0.55,t,1)
end
function r.petal(s,t)
n(s,0.5,0.5,0.46,0.8,t,1,25)
end
function r.blossom(s,t)
for u=0,4 do
local v=math.rad(u*72-90)
n(s,0.5+math.cos(v)*0.26,0.5+math.sin(v)*0.26,0.42,0.42,t,1)
end
n(s,0.5,0.5,0.26,0.26,l(255,214,90),1)
end
function r.leaf(s,t)
local u=t:Lerp(l(0,0,0),0.35)
for v,w in ipairs({{0.66,0.38},{0.54,0.52},{0.41,0.46},{0.29,0.32},{0.19,0.19},{0.11,0.08}})do
n(s,0.5,w[1],w[2],w[2],t,1)
end
n(s,0.5,0.55,0.06,0.82,u,1)
end
function r.egg(s,t)
n(s,0.5,0.5,0.66,0.9,t,1)
n(s,0.5,0.55,0.62,0.12,l(255,255,255),1)
end
function r.pumpkin(s,t)
n(s,0.5,0.18,0.12,0.24,l(90,140,50),0.3,15)
local u=t:Lerp(l(0,0,0),0.18)
n(s,0.3,0.6,0.46,0.64,u,1)
n(s,0.7,0.6,0.46,0.64,u,1)
n(s,0.5,0.6,0.52,0.7,t,1)
end
function r.ghost(s,t)
n(s,0.5,0.36,0.7,0.62,t,1)
n(s,0.5,0.58,0.7,0.42,t)
for u,v in ipairs({0.27,0.5,0.73})do
n(s,v,0.79,0.24,0.24,t,1)
end
for u,v in ipairs({0.38,0.62})do
n(s,v,0.4,0.12,0.17,l(30,20,45),1)
end
end
function r.gift(s,t)
local u=l(255,214,90)
n(s,0.5,0.62,0.74,0.6,t,0.1)
n(s,0.5,0.35,0.86,0.18,t,0.2)
n(s,0.5,0.59,0.14,0.66,u)
n(s,0.37,0.18,0.26,0.17,u,1,25)
n(s,0.63,0.18,0.26,0.17,u,1,-25)
end
local s={leaf=true,petal=true,egg=true,square=true,diamond=true,blossom=true}
local t={pumpkin=18,ghost=14,gift=20,egg=25,heart=12}
local u={leaf=p,egg=q,pumpkin={l(245,130,20)},ghost={l(235,232,250)},gift={l(220,50,60),l(50,160,90)}}
function j.shape(v,w,x,y,z,A)
local B=u[w]
if B then
y=B[k(#B)]
end
if z then
y=y:Lerp(A,z)
end
local C
if w=="digit"then
C=c("TextLabel")
C.Font=Enum.Font.Code
C.Text=tostring(k(0,9))
C.TextSize=x
C.TextColor3=y
else
C=c("Frame")
end
C.AnchorPoint=d(0.5,0.5)
C.Size=b(0,x,0,x)
C.BackgroundTransparency=1
C.BorderSizePixel=0
if w~="digit"then
(r[w]or r.dot)(C,y,x)
end
C.Parent=v
return C
end
function j.new(v,w)
local self={}
local y={}
local z={}
local A={}
local B=nil
local C,D,E=0,2,1.5
local function F(G,H)
local I=B.mode
G.x=k()
G.phase=k()*math.pi*2
G.angle=k(0,360)
G.born=H and-9 or C
G.speed=m(1.4,3.2)
G.spin=0
if I=="fall"then
G.y=H and k()or-0.08
G.vy=m(0.06,0.17)
G.sway=m(0.005,0.035)
G.spin=m(-45,45)
elseif I=="rise"then
G.y=H and k()or 1.08
G.vy=-m(0.04,0.13)
G.sway=m(0.005,0.035)
G.angle=0
elseif I=="matrix"then
G.y=H and k()or-m(0.05,0.5)
G.vy=m(0.2,0.55)
G.sway=0
G.angle=0
else
G.y=k()
G.vy=m(-0.01,0.01)
G.sway=0.004
G.angle=0
end
end
function self.setSpec(G,H,I)
B=G
for J,K in ipairs(y)do
K.holder:Destroy()
end
for J,K in ipairs(z)do
K.dot:Destroy()
end
for J in pairs(A)do
J:Destroy()
end
y,z,A={},{},{}
for J=1,math.floor(B.count*w*0.8)do
local K=B.shapes[(J-1)%#B.shapes+1]
local L=k()
local M=math.floor(7+L*9)
if K=="dot"then
M=math.floor(5+L*6)
end
local N=B.color or H[k(#H)]
local O={holder=j.shape(v,K,M,N,0.5-L*0.45,I),size=M,kind=K}
F(O,true)
O.holder.Position=b(O.x,0,O.y,0)
O.holder.Rotation=O.angle
y[#y+1]=O
end
if B.lights then
for J=1,22 do
local K=B.lights[(J-1)%#B.lights+1]
local L=(J%4==0 or J%4==1)and 4 or 7
local M=n(v,(J-0.5)/22,0,0,0,K,1)
M.Position=b((J-0.5)/22,0,0,L)
M.Size=b(0,5,0,5)
z[#z+1]={dot=M,group=J%3}
end
end
end
local function G(H,I)
A[H]=true
task.delay(I,function()
if A[H]then
A[H]=nil
H:Destroy()
end
end)
end
function self.firework(H,I,J,K)
for L=1,16 do
local M=(L/16)*math.pi*2
local N=m(28,55)
local O=n(v,I,J,0,0,K,1)
O.Size=b(0,4,0,4)
H(O,0.8,{Position=b(I,math.cos(M)*N,J,math.sin(M)*N+10),Size=b(0,0,0,0)},f.Quint)
G(O,0.85)
end
end
function self.burst(H,I)
if not B then
return
end
for J=1,26 do
local K=(J/26)*math.pi*2
local L=m(70,170)
local M=j.shape(v,B.shapes[(J-1)%#B.shapes+1],k(9,17),I[k(#I)])
M.Position=b(0.5,0,0.45,0)
H(M,1,{Position=b(0.5,math.cos(K)*L,0.45,math.sin(K)*L*0.65),Rotation=k(-200,200)},f.Quint)
task.delay(0.7,function()
H(M,0.4,{Size=b(0,0,0,0)})
end)
G(M,1.15)
end
end
local function H(I,J)
local K,L=m(0.1,0.7),m(0.02,0.4)
local M=n(v,K,L,0,0,J,nil,25)
M.Size=b(0,36,0,2)
local N=c("UIGradient")
N.Transparency=NumberSequence.new(1,0)
N.Parent=M
I(M,0.8,{Position=b(K+0.3,0,L+0.24,0),BackgroundTransparency=1})
G(M,0.85)
end
function self.step(I,J,K,L)
if not B then
return
end
C+=I
local M=math.sin(C*0.35)*0.025
for N,O in ipairs(y)do
O.y+=O.vy*I
local P,Q=O.holder,O.kind
if B.mode=="fall"then
O.x=(O.x+M*I*(O.size/12))%1
end
P.Position=b(O.x+math.sin(C*1.2+O.phase)*O.sway,0,O.y,0)
local R=math.sin(C*O.speed+O.phase)
if t[Q]then
P.Rotation=R*t[Q]
elseif O.spin~=0 then
O.angle+=O.spin*I
P.Rotation=O.angle
end
local S=O.size*math.clamp((C-O.born)*2,0,1)
local T,U=S,S
if B.mode=="twinkle"or Q=="spark"then
T=S*(0.45+0.55*math.abs(R))
U=T
P.Rotation=R*45
elseif s[Q]then
T=S*(0.25+0.75*math.abs(math.cos(C*O.speed+O.phase)))
elseif Q=="heart"then
T=S*(1+0.25*math.max(0,math.sin(C*5+O.phase))^3)
U=T
elseif Q=="bubble"or Q=="ghost"then
T,U=S*(1+0.1*R),S*(1-0.1*R)
end
P.Size=b(0,T,0,U)
if B.mode=="matrix"and k()<I*3 then
P.Text=tostring(k(0,9))
end
if B.rainbow then
local V=Color3 .fromHSV((C*0.12+O.phase/6.3)%1,0.8,1)
for W,X in ipairs(P:GetChildren())do
if X:IsA("Frame")then
X.BackgroundColor3=V
end
end
end
if O.y>1.1 or O.y<-0.6 or(B.mode=="rise"and O.y<-0.1)then
F(O,false)
end
end
local N=math.floor(C*2.5)%3
for O,P in ipairs(z)do
P.dot.BackgroundTransparency=(P.group==N)and 0 or 0.65
end
if B.shooting and C>=D then
D=C+m(1.8,4)
H(J,a(255,255,255))
end
if B.fireworks and C>=E then
E=C+m(1.1,2.4)
self.firework(J,m(0.15,0.85),m(0.2,0.55),K[k(#K)])
if L then
L()
end
end
end
return self
end
return j
end
g["m7"]=function()
local j=i("m1")
local k=a
local l=k(255,255,255)
local m={}
local function n(o,p,q,r,s,t,u)
local v=c("Frame")
v.AnchorPoint=d(0.5,0.5)
v.Position=b(0,p,0,q)
v.Size=b(0,r,0,s)
v.BackgroundColor3=t
v.BorderSizePixel=0
v.Rotation=u or 0
local w=c("UICorner")
w.CornerRadius=e(1,0)
w.Parent=v
v.Parent=o
return v
end
local function o(p,q,r,s,t)
for u=0,9 do
local v=u/9
n(p,20+t*v*v,24-s*v,r-(r-4)*v,r-(r-4)*v,q)
end
end
local p={}
function p.santa(q)
o(q,k(215,35,50),20,17,13)
n(q,20,27,30,8,l)
n(q,34,9,9,9,l)
end
function p.witch(q)
o(q,k(125,62,190),19,21,8)
n(q,20,26,36,7,k(125,62,190))
n(q,20,22,21,4,k(255,140,30))
end
function p.party(q)
o(q,k(255,196,60),18,20,0)
n(q,17,21,5,5,k(255,80,150))
n(q,23,14,4,4,k(70,200,255))
n(q,20,3,8,8,k(255,80,150))
end
function p.bunny(q)
for r,s in ipairs({-1,1})do
n(q,20+s*9,17,9,24,l,s*14)
n(q,20+s*9,18,4,16,k(255,165,190),s*14)
end
end
local function q(r,s)
n(r,s,253,4,8,k(130,85,45))
for t,u in ipairs({8,13,17,12,18,23})do
n(r,s,224+t*4,u,6,k(40,150,85))
end
local t=j.shape(r,"spark",11,k(255,220,90))
t.Position=b(0,s,0,225)
end
function m.apply(r,s,t,u)
if t.hat then
local v=c("Frame")
v.Name="Hat"
v.AnchorPoint=d(0.5,0.5)
v.Position=b(0,33,0,17)
v.Size=b(0,40,0,32)
v.BackgroundTransparency=1
v.Rotation=-16
v.Parent=r
p[t.hat](v)
end
local v={}
if t.snow then
for w=0,17 do
local x=22+(w*7)%15
v[#v+1]=n(s,w*27,260+x/2-7-(w*5)%4,x,x,k(228,240,255))
end
end
if t.trees then
q(s,262)
q(s,449)
end
if t.pile then
for w=0,15 do
local x=j.shape(s,t.pile,12+(w*5)%8,u[w%#u+1])
x.Position=b(0,8+w*30+(w*11)%13,0,255+(w*3)%5)
x.Rotation=(w*47)%70-35
end
end
end
return m
end
g["m2"]=function()
local j=game:GetService("RunService")
local k=game:GetService("UserInputService")
local l=i("m6")
local m=i("m4")
local n=i("m1")
local o=i("m7")
local p={}
local q=a(255,255,255)
local function r(s)
return s.UserInputType==Enum.UserInputType.MouseButton1 or s.UserInputType==Enum.UserInputType.Touch
end
function p.new(s)
local t,u,v,w,x,y=s.root,s.canvas,s.tween,s.C,s.state,s.cfg
local z=s.asBool
local A={}
local B=z(y.Animations,true)
local C=z(y.Particles,true)
local D=math.clamp(tonumber(y.ParticleAmount)or 1,0,3)
local E=m.new(t,z(y.SoundEnabled,true)and y.Sounds~=false and not s.muted,math.clamp(tonumber(y.Volume)or 0.5,0,1),type(y.Sounds)=="table"and y.Sounds or nil)
A.sounds=E
A.play=E.play
local F=c("CanvasGroup")
F.Name="Particles"
F.Size=b(1,0,1,0)
F.BackgroundTransparency=1
F.BorderSizePixel=0
F.GroupTransparency=1
F.ZIndex=0
local G=c("UICorner")
G.CornerRadius=e(0,10)
G.Parent=F
F.Parent=u
local H=n.new(F,C and D or 0)
local I=F:Clone()
local J=F:Clone()
I.Name,I.ZIndex,I.Parent="Ground",0,u
J.Name,J.ZIndex,J.Parent="Topper",2,u
local K=c("UIGradient")
K.Enabled=false
K.Parent=s.borderStroke
local L
local M,N={},{}
local O=false
local P=l.default
local Q=0
function A.setTheme(R)
P=l.fx[R]or l.default
local S=P
H.setSpec(S,w.confetti,w.bg)
I:ClearAllChildren()
J:ClearAllChildren()
o.apply(J,I,S,w.confetti)
for T,U in ipairs(M)do
U.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,w.accent),ColorSequenceKeypoint.new(0.5,w.confetti[2]),ColorSequenceKeypoint.new(1,w.accent)})
end
for T,U in ipairs(N)do
U.frame.BackgroundColor3=w[U.role]:Lerp(Color3 .new(0,0,0),0.45)
end
for T,U in ipairs(A.dots or{})do
U.BackgroundColor3=w.confetti[T]
end
K.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,w.accent),ColorSequenceKeypoint.new(0.5,w.confetti[2]),ColorSequenceKeypoint.new(1,w.confetti[4])})
if L then
L.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,q),ColorSequenceKeypoint.new(0.4,q),ColorSequenceKeypoint.new(0.5,w.accent:Lerp(w.muted,0.35)),ColorSequenceKeypoint.new(0.6,q),ColorSequenceKeypoint.new(1,q)})
end
if A.greet then
A.greet.Text=l.greeting(R)or S.greet
end
end
function A.show(R)
O=R
for S,T in ipairs({F,I,J})do
v(T,0.4,{GroupTransparency=R and 0 or 1})
end
end
function A.border(R)
if R then
K.Enabled=true
v(s.borderStroke,0.6,{Transparency=0.15,Color=q})
else
K.Enabled=false
s.borderStroke.Color=w.accent
end
end
local R=j.Heartbeat:Connect(function(R)
if not O then
return
end
R=math.min(R,0.1)
H.step(R,v,w.confetti,function()
A.play("Firework")
end)
if B then
Q=(Q+R*70)%360
K.Rotation=Q
for S,T in ipairs(M)do
T.Rotation=(Q*1.6)%360
end
for S,T in ipairs(A.bars or{})do
local U=A.sounds.enabled and(3+8*math.abs(math.sin(os.clock()*(3+S)+S)))or 2
T.Size=b(0,2,0,U)
end
if L then
L.Offset=d(((os.clock()*0.55)%2.6)-1.3,0)
end
if A.logo then
A.logo.Rotation=math.sin(os.clock()*1.6)*5
local S=math.floor(math.sin(os.clock()*2.2)*2+0.5)
A.logo.Position=b(0,22,0,20+S)
local T=J:FindFirstChild("Hat")
if T then
T.Position=b(0,33,0,17+S)
T.Rotation=-16+math.sin(os.clock()*1.6)*5
end
end
end
end)
t.Destroying:Connect(function()
R:Disconnect()
end)
function A.shimmer(S)
if not B then
return
end
L=c("UIGradient")
L.Parent=S
end
function A.typewriter(S,T)
if not B or not S then
return
end
local U=S.Text
local V=utf8 .len(U)or#U
S.MaxVisibleGraphemes=0
task.spawn(function()
for W=1,V do
if S.Parent==nil or S.Text~=U then
break
end
S.MaxVisibleGraphemes=W
if W%2==0 then
A.play("Type")
end
task.wait(T or 0.045)
end
S.MaxVisibleGraphemes=-1
end)
end
local function S(T)
local U=T:FindFirstChild("Overlay")
if U then
return U
end
local V=T:FindFirstChildOfClass("UIPadding")
local W=V and V.PaddingLeft.Offset or 0
local X=c("CanvasGroup")
X.Name="Overlay"
X.Position=b(0,-W,0,0)
X.Size=b(1,W,1,0)
X.BackgroundTransparency=1
X.BorderSizePixel=0
X.ZIndex=3
local Y=T:FindFirstChildOfClass("UICorner")
local Z=c("UICorner")
Z.CornerRadius=Y and Y.CornerRadius or e(0,8)
Z.Parent=X
X.Parent=T
return X
end
local function T(U,V)
local W=U.AbsolutePosition
local X=c("Frame")
X.Name="Ripple"
X.AnchorPoint=d(0.5,0.5)
X.Position=b(0,V.Position.X-W.X,0,V.Position.Y-W.Y)
X.Size=b(0,0,0,0)
X.BackgroundColor3=w.text
X.BackgroundTransparency=0.7
X.BorderSizePixel=0
local Y=c("UICorner")
Y.CornerRadius=e(1,0)
Y.Parent=X
X.Parent=S(U)
local Z=math.max(U.AbsoluteSize.X,U.AbsoluteSize.Y)*2
v(X,0.5,{Size=b(0,Z,0,Z),BackgroundTransparency=1})
task.delay(0.55,function()
X:Destroy()
end)
end
function A.fancy(U,V)
local W=U:FindFirstChildOfClass("UICorner")
W.CornerRadius=e(0.5,0)
local X=c("Frame")
X.Name="Lip"
X.Position=U.Position+b(0,0,0,4)
X.Size=U.Size
X.BorderSizePixel=0
X.BackgroundColor3=w[V]:Lerp(Color3 .new(0,0,0),0.45)
X.Visible=U.Visible
X.ZIndex=0
local Y=c("UICorner")
Y.CornerRadius=e(0.5,0)
Y.Parent=X
X.Parent=U.Parent
N[#N+1]={frame=X,role=V}
local Z=c("UIStroke")
Z.Thickness=1.5
Z.Color=q
Z.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
Z.Parent=U
local aa=c("UIGradient")
aa.Parent=Z
M[#M+1]=aa
end
function A.button(U,V)
V=V or{}
local W
if V.scale and B then
local X,Y,Z=U.AnchorPoint,U.Position,U.Size
U.Position=b(Y.X.Scale+(0.5-X.X)*Z.X.Scale,Y.X.Offset+math.floor((0.5-X.X)*Z.X.Offset),Y.Y.Scale+(0.5-X.Y)*Z.Y.Scale,Y.Y.Offset+math.floor((0.5-X.Y)*Z.Y.Offset))
U.AnchorPoint=d(0.5,0.5)
W=c("UIScale")
W.Parent=U
end
if V.ripple and B then
S(U)
end
local X=U.Position
local function Y(Z,aa)
if V.lift and B then
v(U,aa,{Position=X+b(0,0,0,Z)})
end
end
local Z=false
local function aa(ab,ac)
if W then
v(W,ac,{Scale=ab},f.Back)
end
end
U.MouseEnter:Connect(function()
if not x.ready or x.closing then
return
end
Z=true
if not V.silent then
A.play("Hover")
end
aa(V.scale,0.2)
Y(-2,0.12)
local ab=V.glow and U:FindFirstChildOfClass("UIStroke")
if ab then
v(ab,0.2,{Color=w.accent})
end
if V.wiggle and B then
v(V.wiggle,0.1,{Rotation=-18})
task.delay(0.1,function()
v(V.wiggle,0.12,{Rotation=14})
task.delay(0.12,function()
v(V.wiggle,0.18,{Rotation=0},f.Back)
end)
end)
end
end)
U.MouseLeave:Connect(function()
if Z then
Y(0,0.15)
end
Z=false
aa(1,0.2)
local ab=V.glow and U:FindFirstChildOfClass("UIStroke")
if ab then
v(ab,0.2,{Color=w.stroke})
end
end)
U.InputBegan:Connect(function(ab)
if not r(ab)or not x.ready or x.closing then
return
end
if not V.silent then
A.play("Click")
end
aa(0.93,0.08)
Y(3,0.06)
if V.ripple and B then
T(U,ab)
end
end)
U.InputEnded:Connect(function(ab)
if r(ab)then
aa(Z and V.scale or 1,0.25)
if x.ready then
Y(0,0.2)
end
end
end)
end
function A.shine(U)
if not B then
return
end
local V=S(U)
local W=c("Frame")
W.Name="Shine"
W.Size=b(0,28,2,0)
W.AnchorPoint=d(0.5,0.5)
W.Position=b(0,-40,0.5,0)
W.Rotation=20
W.BackgroundColor3=q
W.BackgroundTransparency=0.65
W.BorderSizePixel=0
local X=c("UIGradient")
X.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.5,0),NumberSequenceKeypoint.new(1,1)})
X.Parent=W
W.Parent=V
task.spawn(function()
while W.Parent do
task.wait(2.8)
if O and x.ready and not x.closing then
W.Visible=true
W.Position=b(0,-40,0.5,0)
v(W,0.7,{Position=b(1,40,0.5,0)},f.Sine)
task.wait(0.75)
end
W.Visible=false
end
end)
W.Visible=false
end
function A.polish(U)
local V=c("UIGradient")
V.Rotation=90
V.Color=ColorSequence.new(q,a(205,205,205))
V.Parent=U
end
function A.hover(U,V,W)
U.MouseEnter:Connect(function()
if x.ready and not x.closing then
v(U,0.15,{BackgroundColor3=w[W]})
end
end)
U.MouseLeave:Connect(function()
v(U,0.2,{BackgroundColor3=w[V]})
end)
end
local U={}
function A.entrance(V)
if not B then
return
end
for W,X in ipairs(V)do
U[X]=U[X]or X.Position
local Y=U[X]
X.Position=Y+b(0,0,0,14)
task.delay(W*0.025,function()
v(X,0.4,{Position=Y},f.Back)
end)
end
end
function A.input(V,W)
V.Focused:Connect(function()
local X=W:FindFirstChildOfClass("UIStroke")
if X then
v(X,0.2,{Color=w.accent,Thickness=2})
end
A.play("Toggle")
end)
V.FocusLost:Connect(function()
local X=W:FindFirstChildOfClass("UIStroke")
if X then
v(X,0.2,{Color=w.stroke,Thickness=1})
end
end)
V:GetPropertyChangedSignal("Text"):Connect(function()
if k:GetFocusedTextBox()==V then
A.play("Type")
end
end)
end
local V=false
function A.shake(W)
if V or not B then
return
end
V=true
local X=W.Position
task.spawn(function()
for Y,Z in ipairs({-9,8,-6,5,-3,2,0})do
v(W,0.045,{Position=X+b(0,Z,0,0)})
task.wait(0.05)
end
W.Position=X
V=false
end)
end
function A.celebrate()
A.play("Success")
if not B then
return
end
H.burst(v,w.confetti)
for W,X in ipairs({0.2,0.8,0.5})do
task.delay(W*0.18,function()
H.firework(v,X,0.25+(W%2)*0.12,w.confetti[W])
end)
end
end
A.shape=n.shape
return A
end
return p
end
g["m11"]=function()
return{Title="KOD",Description="Key System",Logo="rbxassetid://135012855003966",Theme="Auto",SaveTheme=true,Animations=true,Particles=true,ParticleAmount=1,SoundEnabled=true,Volume=0.5,Folder="KOD-HUB",getkey=true,Intro="true",startintro_size=80,squareintro_time=1.2,squarecontorn="true",Changelogocolor=true,Changeiconscolor=true,ChangeTheme=true,discord_link="",website_link="",Discord="true",Website="false",Informations="true",NotifStyle="1",SupportedGames={},Callback=function(j)
end}
end
local j={}
function j.new(k)
return i("m3").new(k)
end
local function k(l,m)
if l==j then
return m
end
return l
end
function j.SetGetkeyTitle(l,m)
i("m3").SetGetkeyTitle(k(l,m))
return j
end
function j.SetGetkeyIcon(l,m)
i("m3").SetGetkeyIcon(k(l,m))
return j
end
function j.SetNotifStyle(l,m)
i("m3").SetNotifStyle(k(l,m))
return j
end
j.NotifStyle=j.SetNotifStyle
function j.GetMethod(l,m)
return i("m3").GetMethod(k(l,m))
end
function j.SetUIFont(l,m)
i("m3").SetUIFont(k(l,m))
return j
end
function j.SetTitleFont(l,m)
i("m3").SetTitleFont(k(l,m))
return j
end
j.Jnkie=i("m9")
return j
