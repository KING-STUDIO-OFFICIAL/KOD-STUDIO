local a=Color3 .fromRGB
local b={}
local c={}
local function d(e)
local f=c[e]
if f~=nil then
return f
end
local g=b[e]
if not g then
error("module not found: "..tostring(e))
end
local h=g()
c[e]=h
return h
end
b["components/window/notification"]=function()
local e=game:GetService("Lighting")
local f={}
local g={stripe="1",pill="2",island="3",ring="4",solid="5"}
function f.new(h)
local i=h.C
local j,k,l,m=h.make,h.frame,h.text,h.round
local n,o,p=h.tween,h.prep,h.fade
local q,r,s=h.root,h.cfg,h.images
local t,u=h.FONT,h.FONT_BOLD
local v=h.markBoldFont
local w=r.NOTIF_W
local x=r.NOTIF_TRANSPARENCY
local y=r.NOTIF_COLOR
local z=r.NOTIF_BLUR
local A=260
local B=28
local C=4
local D=a(255,255,255)
local E=a(11,11,11)
local F={key={s.KEY,18},submit={s.SUBMIT,18},link={s.LINK,18},discord={s.DISCORD,18},close={s.CLOSE_ICON,14},moon={s.MOON_ICON,14}}
local function G(H)
if H=="success"then
return i.success
elseif H=="warn"then
return i.warn
elseif H=="error"then
return i.error
end
return i.accent
end
local function H(I)
local J=0.299*I.R+0.587*I.G+0.114*I.B
return J>0.55 and E or D
end
local function I()
return y=="bg"and i.card or i.btn2
end
local J=j("Frame",{AnchorPoint=Vector2 .new(1,1),Position=UDim2 .new(1,-16,1,-8),Size=UDim2 .new(0,w,1,-16),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=20},q)
j("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Bottom,HorizontalAlignment=Enum.HorizontalAlignment.Right},J)
local K=j("Frame",{AnchorPoint=Vector2 .new(0.5,0),Position=UDim2 .new(0.5,0,0,12),Size=UDim2 .new(0,A,1,-24),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=20},q)
j("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Top,HorizontalAlignment=Enum.HorizontalAlignment.Center},K)
local L=0
local M={}
local N={effect=nil,users=0}
function N.to(O,P)
if z<=0 then
return
end
if not N.effect then
local Q,R=pcall(function()
local Q=Instance.new("BlurEffect")
Q.Name="AirflowBlur"
Q.Size=0
Q.Parent=e
return Q
end)
if not Q then
return
end
N.effect=R
end
n(N.effect,P,{Size=O})
end
function N.acquire()
N.users+=1
N.to(z,0.35)
end
function N.release()
N.users=math.max(N.users-1,0)
if N.users==0 and N.effect then
N.to(0,0.5)
end
end
q.Destroying:Connect(function()
if N.effect then
N.effect:Destroy()
N.effect=nil
end
end)
local function O(P,Q,R)
return j("Frame",{LayoutOrder=L,Size=UDim2 .new(0,Q,0,R+8),BackgroundTransparency=1,BorderSizePixel=0},P)
end
local function P(Q,R,S,T)
R.BorderSizePixel=0
R.AutoButtonColor=false
R.ClipsDescendants=true
R.Text=""
local U=j("TextButton",R,Q)
m(U,S,T)
local V=U:FindFirstChildOfClass("UIStroke")
if V then
V.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
V.Transparency=0.35
end
return U
end
local function Q(R,S,T,U,V,W,X,Y,Z)
local aa=l(R,S,T,U,V,W,X,Y)
if Z then
v(aa)
end
aa.TextTruncate=Enum.TextTruncate.AtEnd
return aa
end
local function R(S,T,U,V)
return j("ImageLabel",{AnchorPoint=Vector2 .new(0.5,0.5),Position=UDim2 .new(0.5,0,0.5,0),Size=UDim2 .new(0,V,0,V),BackgroundTransparency=1,Image=T[1],ImageColor3=U},S)
end
local function S(T,U,V)
local W,X=w,62
local Y=O(J,W,X)
local Z=P(Y,{Position=UDim2 .new(0,40,0,0),Size=UDim2 .new(0,W,0,X),BackgroundColor3=i[y],BackgroundTransparency=x},10,i.stroke)
m(k(Z,8,10,3,X-20,V,0),2)
Q(Z,T,22,11,W-36,18,13,i.text,true)
Q(Z,U,22,30,W-36,16,12,i.muted)
local aa=W-44
m(k(Z,22,X-9,aa,2,V,0.8),1)
local ab=k(Z,22,X-9,aa,2,V,0)
m(ab,1)
return{wrapper=Y,toast=Z,startPos=UDim2 .new(0,40,0,0),restPos=UDim2 .new(0,0,0,0),baseColor=i[y],hoverColor=I(),progress=function(ac)
n(ab,0.06,{Size=UDim2 .new(0,math.floor(aa*ac),0,2)},Enum.EasingStyle.Linear)
end}
end
local function T(U)
return(U:gsub("&","&amp;"):gsub("<","&lt;"):gsub(">","&gt;"))
end
local function U(V,W,X,Y)
local Z=36
local aa=j("Frame",{LayoutOrder=L,Size=UDim2 .new(0,w,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,BorderSizePixel=0},J)
j("UIPadding",{PaddingBottom=UDim.new(0,8)},aa)
local ab=P(aa,{AnchorPoint=Vector2 .new(1,0),Position=UDim2 .new(1,40,0,0),Size=UDim2 .new(0,0,0,0),AutomaticSize=Enum.AutomaticSize.XY,BackgroundColor3=i[y],BackgroundTransparency=x},Z/2,i.stroke)
j("UISizeConstraint",{MinSize=Vector2 .new(0,Z)},ab)
j("UIPadding",{PaddingLeft=UDim.new(0,6),PaddingRight=UDim.new(0,14),PaddingTop=UDim.new(0,6),PaddingBottom=UDim.new(0,6)},ab)
j("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,8)},ab)
local ac=j("Frame",{LayoutOrder=1,Size=UDim2 .new(0,24,0,24),BackgroundColor3=X,BorderSizePixel=0},ab)
j("UICorner",{CornerRadius=UDim.new(1,0)},ac)
R(ac,Y,H(X),math.min(Y[2],14))
local ad="<b>"..T(V).."</b>"
if W~=""then
ad=ad..'  <font color="#'..i.muted:ToHex()..'">'..T(W).."</font>"
end
local ae=j("TextLabel",{LayoutOrder=2,Size=UDim2 .new(0,0,0,0),AutomaticSize=Enum.AutomaticSize.XY,BackgroundTransparency=1,BorderSizePixel=0,RichText=true,TextWrapped=true,Text=ad,TextSize=13,TextColor3=i.text,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,FontFace=t},ab)
j("UISizeConstraint",{MaxSize=Vector2 .new(w-52,math.huge)},ae)
return{wrapper=aa,toast=ab,startPos=UDim2 .new(1,40,0,0),restPos=UDim2 .new(1,0,0,0),baseColor=i[y],hoverColor=I()}
end
local function V(W,X,Y,Z)
local aa,ab=A,52
local ac=a(42,42,48)
local ad=O(K,aa,ab)
local ae=P(ad,{AnchorPoint=Vector2 .new(0.5,0),Position=UDim2 .new(0.5,0,0,-70),Size=UDim2 .new(0,ab,0,ab),BackgroundColor3=a(0,0,0),BackgroundTransparency=0.06},ab/2,ac)
local af=k(ae,10,10,32,32,Y,0)
j("UICorner",{CornerRadius=UDim.new(1,0)},af)
R(af,Z,H(Y),Z[2])
Q(ae,W,54,9,aa-70,16,13,a(244,244,245),true)
Q(ae,X,54,27,aa-70,14,12,a(154,154,162))
return{wrapper=ad,toast=ae,baseColor=a(0,0,0),hoverColor=a(22,22,26),enter=function(ag)
p(ag,1,0.25)
n(ae,0.4,{Position=UDim2 .new(0.5,0,0,0)},Enum.EasingStyle.Quint)
task.delay(0.12,function()
n(ae,0.5,{Size=UDim2 .new(0,aa,0,ab)},Enum.EasingStyle.Quint)
end)
end,leave=function(ag)
p(ag,0,0.25)
n(ae,0.3,{Size=UDim2 .new(0,ab,0,ab)},Enum.EasingStyle.Quint,Enum.EasingDirection.In)
task.delay(0.15,function()
n(ae,0.3,{Position=UDim2 .new(0.5,0,0,-70)},Enum.EasingStyle.Quint,Enum.EasingDirection.In)
end)
end}
end
local function W(X,Y,Z,aa)
local ab,ac=w,60
local ad=O(J,ab,ac)
local ae=P(ad,{Position=UDim2 .new(0,40,0,0),Size=UDim2 .new(0,ab,0,ac),BackgroundColor3=i[y],BackgroundTransparency=x},10,i.stroke)
local af=k(ae,10,10,40,40)
local ag={}
for ah=0,B-1 do
local ai=(ah/B)*math.pi*2-math.pi/2
local aj=j("Frame",{AnchorPoint=Vector2 .new(0.5,0.5),Position=UDim2 .new(0.5+math.cos(ai)*0.425,0,0.5+math.sin(ai)*0.425,0),Size=UDim2 .new(0,3,0,3),BackgroundColor3=Z,BorderSizePixel=0},af)
j("UICorner",{CornerRadius=UDim.new(1,0)},aj)
ag[#ag+1]=aj
end
R(af,aa,h.tintIcons and Z or D,math.min(aa[2],18))
Q(ae,X,62,11,ab-76,18,13,i.text,true)
Q(ae,Y,62,31,ab-76,16,12,i.muted)
local ah=B
return{wrapper=ad,toast=ae,startPos=UDim2 .new(0,40,0,0),restPos=UDim2 .new(0,0,0,0),baseColor=i[y],hoverColor=I(),progress=function(ai)
local aj=math.ceil(ai*B)
if aj>=ah then
return
end
for ak=aj+1,ah do
n(ag[ak],0.15,{BackgroundTransparency=0.82})
end
ah=aj
end}
end
local function X(Y,Z,aa,ab)
local ac,ad=w,58
local ae=H(aa)
local af=O(J,ac,ad)
local ag=P(af,{Position=UDim2 .new(0,40,0,0),Size=UDim2 .new(0,ac,0,ad),BackgroundColor3=aa,BackgroundTransparency=0.04},10,nil)
local ah=k(ag,14,(ad-22)/2,22,22)
R(ah,ab,ae,math.min(ab[2]+4,22))
Q(ag,Y,48,10,ac-62,18,13,ae,true)
Q(ag,Z,48,30,ac-62,16,12,ae:Lerp(aa,0.35))
return{wrapper=af,toast=ag,startPos=UDim2 .new(0,40,0,0),restPos=UDim2 .new(0,0,0,0),baseColor=aa,hoverColor=aa:Lerp(D,0.12)}
end
local Y={["1"]=S,["2"]=U,["3"]=V,["4"]=W,["5"]=X}
local function Z()
local aa=h.getStyle and h.getStyle()or"1"
local ab=(tostring(aa):lower():gsub("%s+",""))
ab=g[ab]or ab
return Y[ab]and ab or"1"
end
local function aa()
return Y[Z()]
end
local function ab(ac,ad,ae,af,ag)
ae=ae or"info"
ag=ag or 3.5
ac=tostring(ac or"")
ad=tostring(ad or"")
local ah=G(ae)
local ai=F[af]or(ae=="error"and F.close or F.key)
L+=1
N.acquire()
local aj=aa()(ac,ad,ah,ai)
local ak,al=aj.wrapper,aj.toast
local am=o(al)
p(am,0)
local an={}
local ao=false
function an.dismiss()
if ao then
return
end
ao=true
N.release()
local ap=table.find(M,an)
if ap then
table.remove(M,ap)
end
if aj.leave then
aj.leave(am)
else
p(am,0,0.25)
n(al,0.3,{Position=aj.startPos},Enum.EasingStyle.Quint,Enum.EasingDirection.In)
end
task.delay(0.28,function()
local aq=ak.Size
local ar=ak.AbsoluteSize.Y
ak.AutomaticSize=Enum.AutomaticSize.None
ak.Size=UDim2 .new(aq.X.Scale,aq.X.Offset,0,ar)
n(ak,0.2,{Size=UDim2 .new(aq.X.Scale,aq.X.Offset,0,0)})
task.delay(0.22,function()
ak:Destroy()
end)
end)
end
al.MouseButton1Click:Connect(an.dismiss)
if aj.enter then
aj.enter(am)
else
p(am,1,0.3)
n(al,0.45,{Position=aj.restPos},Enum.EasingStyle.Quint)
end
local ap,aq=false,0
al.MouseEnter:Connect(function()
if ao then
return
end
ap=true
aq=os.clock()
n(al,0.15,{BackgroundColor3=aj.hoverColor})
end)
al.MouseLeave:Connect(function()
if ao then
return
end
ap=false
n(al,0.15,{BackgroundColor3=aj.baseColor})
end)
task.spawn(function()
local ar=ag
local as=os.clock()
local at=as
while not ao do
task.wait(0.05)
local au=os.clock()
if not(ap and au-aq<8)then
ar-=au-at
end
at=au
if aj.progress and au-as>0.35 then
aj.progress(math.clamp(ar/ag,0,1))
end
if ar<=0 then
an.dismiss()
break
end
end
end)
table.insert(M,an)
while#M>C do
M[1].dismiss()
end
return an
end
local function ac()
for ad=#M,1,-1 do
M[ad].dismiss()
end
end
return{notify=ab,dismissAll=ac,styleKey=Z,blur=N}
end
return f
end
b["components/window/ui"]=function()
local e=game:GetService("TweenService")
local f=game:GetService("Players")
local g=game:GetService("HttpService")
local h=game:GetService("MarketplaceService")
local i=f.LocalPlayer
local j=d("images/images")
local k=d("components/window/notification")
local l=d("variables")
local m=d("utilities/jnkie")
local n=d("utilities/platoboost")
local o=d("utilities/panda")
local p=d("components/fx/themes")
local q=d("components/fx/effects")
local r=Font.new(j.FONT,Enum.FontWeight.Regular,Enum.FontStyle.Normal)
local s=Font.new(j.FONT,Enum.FontWeight.Bold,Enum.FontStyle.Normal)
local t=j.GLOW
local u=j.CLOSE_ICON
local v=j.MOON_ICON
local w,x=460,260
local y,z=300,70
local A=0.28
local B="bg"
local C=6
local D=1
local E=0.15
local F=a(255,255,255)
local G={tintIcons=true,tintLogo=true}
local function H(I,J)
if I==nil then
return J
end
if type(I)=="string"then
return I:lower()=="true"
end
return I==true
end
local function I(J)
if J==nil or J==""then
return nil
end
local K=tostring(J)
if K:match("^%d+$")then
return"rbxassetid://"..K
end
return K
end
local function J(K)
return G.tintIcons and K or F
end
local function K(L)
return G.tintLogo and L or F
end
local L={"Carmim","Plant","Plant-Dark","Dark","Light","Violet","Midnight","Amber","Indigo","Amethyst"}
local M={Amethyst={bg=a(20,16,20),input=a(24,19,24),card=a(28,22,28),stroke=a(40,32,41),btn2=a(42,36,43),btn2Hover=a(54,47,55),text=a(233,229,234),muted=a(125,115,126),accent=a(235,199,246),warn=a(240,176,108),success=a(120,210,140),error=a(240,120,120),submitBg=a(235,199,246),submitText=a(24,18,26),glowBase=a(226,218,230),glowFrom=a(255,255,255),glowTo=a(235,199,246),confetti={a(235,199,246),a(120,210,140),a(255,255,255),a(240,176,108),a(150,190,255)}},Carmim={bg=a(10,10,10),input=a(16,14,14),card=a(20,17,17),stroke=a(38,32,32),btn2=a(32,28,28),btn2Hover=a(46,40,40),text=a(240,236,236),muted=a(130,122,122),accent=a(230,45,55),warn=a(240,176,108),success=a(120,210,140),error=a(240,120,120),submitBg=a(139,17,27),submitText=a(255,255,255),glowBase=a(255,120,120),glowFrom=a(255,90,90),glowTo=a(200,20,35),confetti={a(230,45,55),a(255,120,120),a(255,255,255),a(240,176,108),a(150,20,30)}},Plant={bg=a(28,94,56),input=a(23,78,46),card=a(34,108,65),stroke=a(58,140,92),btn2=a(44,122,74),btn2Hover=a(56,140,88),text=a(255,255,255),muted=a(188,226,202),accent=a(255,255,255),warn=a(255,214,140),success=a(200,255,210),error=a(255,150,150),submitBg=a(96,205,122),submitText=a(14,66,36),glowBase=a(255,255,255),glowFrom=a(255,255,255),glowTo=a(235,255,240),confetti={a(255,255,255),a(150,235,170),a(96,205,122),a(255,214,140),a(210,255,220)}},["Plant-Dark"]={bg=a(10,10,10),input=a(14,16,14),card=a(18,22,19),stroke=a(34,42,36),btn2=a(28,34,29),btn2Hover=a(40,48,42),text=a(238,242,238),muted=a(122,132,124),accent=a(70,214,110),warn=a(240,176,108),success=a(120,220,150),error=a(240,120,120),submitBg=a(22,101,52),submitText=a(255,255,255),glowBase=a(110,255,150),glowFrom=a(90,240,130),glowTo=a(30,170,70),confetti={a(70,214,110),a(150,245,175),a(255,255,255),a(240,176,108),a(22,101,52)}},Dark={bg=a(10,10,10),input=a(18,18,18),card=a(23,23,23),stroke=a(46,46,46),btn2=a(34,34,34),btn2Hover=a(48,48,48),text=a(255,255,255),muted=a(150,150,150),accent=a(255,255,255),warn=a(240,176,108),success=a(120,210,140),error=a(240,120,120),submitBg=a(66,66,66),submitText=a(255,255,255),glowBase=a(255,255,255),glowFrom=a(255,255,255),glowTo=a(210,210,210),confetti={a(255,255,255),a(200,200,200),a(140,140,140),a(240,176,108),a(120,210,140)}},Light={bg=a(255,255,255),input=a(240,240,240),card=a(245,245,245),stroke=a(216,216,216),btn2=a(232,232,232),btn2Hover=a(218,218,218),text=a(10,10,10),muted=a(110,110,110),accent=a(10,10,10),warn=a(196,116,24),success=a(28,150,72),error=a(210,58,58),submitBg=a(20,20,20),submitText=a(255,255,255),glowBase=a(30,30,30),glowFrom=a(60,60,60),glowTo=a(0,0,0),confetti={a(10,10,10),a(90,90,90),a(160,160,160),a(230,150,50),a(50,170,100)}},Violet={bg=a(94,64,162),input=a(78,52,140),card=a(108,78,180),stroke=a(136,108,204),btn2=a(120,90,192),btn2Hover=a(136,106,208),text=a(255,255,255),muted=a(214,202,242),accent=a(255,255,255),warn=a(255,214,140),success=a(200,255,210),error=a(255,160,170),submitBg=a(58,32,112),submitText=a(255,255,255),glowBase=a(255,255,255),glowFrom=a(255,255,255),glowTo=a(240,232,255),confetti={a(255,255,255),a(214,190,255),a(170,130,255),a(255,214,140),a(58,32,112)}},Midnight={bg=a(26,44,104),input=a(18,32,80),card=a(34,56,124),stroke=a(62,88,158),btn2=a(44,70,142),btn2Hover=a(58,86,164),text=a(255,255,255),muted=a(190,204,240),accent=a(255,255,255),warn=a(255,214,140),success=a(190,255,215),error=a(255,150,160),submitBg=a(52,92,196),submitText=a(255,255,255),glowBase=a(255,255,255),glowFrom=a(255,255,255),glowTo=a(226,236,255),confetti={a(255,255,255),a(170,200,255),a(100,150,255),a(255,214,140),a(52,92,196)}},Amber={bg=a(160,84,16),input=a(132,68,10),card=a(176,98,28),stroke=a(206,132,62),btn2=a(186,108,38),btn2Hover=a(200,122,52),text=a(255,255,255),muted=a(255,228,196),accent=a(255,255,255),warn=a(255,240,170),success=a(215,255,205),error=a(110,18,18),submitBg=a(110,50,6),submitText=a(255,255,255),glowBase=a(255,255,255),glowFrom=a(255,255,255),glowTo=a(255,240,220),confetti={a(255,255,255),a(255,220,160),a(255,180,90),a(255,240,170),a(110,50,6)}},Indigo={bg=a(20,14,58),input=a(15,10,46),card=a(28,20,76),stroke=a(50,40,112),btn2=a(38,29,96),btn2Hover=a(52,42,122),text=a(240,238,255),muted=a(150,142,204),accent=a(150,132,255),warn=a(240,190,120),success=a(120,220,160),error=a(255,120,140),submitBg=a(84,64,210),submitText=a(255,255,255),glowBase=a(160,140,255),glowFrom=a(140,120,255),glowTo=a(90,70,230),confetti={a(150,132,255),a(200,190,255),a(255,255,255),a(240,190,120),a(84,64,210)}}}
for N,O in ipairs(p.order)do
M[O]=p.themes[O]
table.insert(L,O)
end
local N=1
local O={}
local function P(Q)
for R,S in pairs(Q)do
O[R]=S
end
end
local Q={BackgroundColor3=true,TextColor3=true,ImageColor3=true,Color=true,PlaceholderColor3=true}
local R={}
local S={}
local T={}
local U={ui=nil,title=nil}
local function V(W)
if W.title and U.title then
local X=U.title
if W.bold then
return Font.new(X.Family,Enum.FontWeight.Bold,X.Style)
end
return X
end
if U.ui then
local X=U.ui
if W.bold then
return Font.new(X.Family,Enum.FontWeight.Bold,X.Style)
end
return X
end
return W.bold and s or r
end
local function W()
for X,Y in ipairs(T)do
if Y.inst.Parent then
Y.inst.FontFace=V(Y)
end
end
end
local function X(Y)
for Z,aa in ipairs(T)do
if aa.inst==Y then
aa.title=true
Y.FontFace=V(aa)
return
end
end
end
local function Y(Z)
for aa,ab in ipairs(T)do
if ab.inst==Z then
ab.bold=true
Z.FontFace=V(ab)
return
end
end
end
local function Z(aa)
if aa==nil then
return nil
end
if typeof(aa)=="Font"then
return aa
end
if type(aa)=="table"then
return Font.new(aa.Family or aa.family,aa.Weight or Enum.FontWeight.Regular,aa.Style or Enum.FontStyle.Normal)
end
local ab=tostring(aa)
local ac,ad=pcall(function()
return Enum.Font[ab]
end)
if ac and typeof(ad)=="EnumItem"then
return Font.fromEnum(ad)
end
local ae=ab
if ae:match("^%d+$")then
ae="rbxassetid://"..ae
end
return Font.new(ae,Enum.FontWeight.Regular,Enum.FontStyle.Normal)
end
local function aa(ab,ac,ad)
local ae=Instance.new(ab)
for af,ag in pairs(ac)do
if type(ag)=="string"and Q[af]then
R[#R+1]={ae,af,ag}
ae[af]=O[ag]
elseif af=="FontFace"and(ag==r or ag==s)then
T[#T+1]={inst=ae,bold=(ag==s),title=false}
ae[af]=ag
else
ae[af]=ag
end
end
ae.Parent=ad
return ae
end
local function ab(ac,ad)
for ae=#R,1,-1 do
local af=R[ae]
if af[1]==ac and af[2]==ad then
table.remove(R,ae)
end
end
end
local function ac(ad,ae,af)
local ag=false
for ah,ai in ipairs(R)do
if ai[1]==ad and ai[2]==ae then
ai[3]=af
ag=true
break
end
end
if not ag then
R[#R+1]={ad,ae,af}
end
ad[ae]=O[af]
end
local function ad(ae,af,ag,ah,ai,aj,ak)
return aa("Frame",{Position=UDim2 .new(0,af,0,ag),Size=UDim2 .new(0,ah,0,ai),BackgroundColor3=aj or O.bg,BackgroundTransparency=ak or 1,BorderSizePixel=0},ae)
end
local function ae(af,ag,ah,ai,aj,ak,al,am,an)
return aa("TextLabel",{Position=UDim2 .new(0,ah,0,ai),Size=UDim2 .new(0,aj,0,ak),BackgroundTransparency=1,BorderSizePixel=0,Text=ag,TextSize=al,TextColor3=am,TextXAlignment=an or Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,FontFace=r},af)
end
local function af(ag,ah,ai)
aa("UICorner",{CornerRadius=UDim.new(0,ah)},ag)
if ai then
aa("UIStroke",{Thickness=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Contextual,Color=ai},ag)
end
end
local function ag(ah,ai,aj,ak,al)
local am=ad(ah,ai,aj,16,16)
aa("ImageLabel",{Name="iconglow",Size=UDim2 .new(2,0,2,0),Position=UDim2 .new(0.5,0,0.5,0),AnchorPoint=Vector2 .new(0.5,0.5),BackgroundTransparency=1,Image=t,ImageColor3=ak,ImageTransparency=0.9,ZIndex=0},am)
aa("ImageLabel",{Name="iconimage",Size=UDim2 .new(1,0,1,0),BackgroundTransparency=1,Image=al,ImageColor3=J(ak)},am)
return am
end
local function ah(ai,aj,ak,al,am,an,ao)
local ap=aa("ImageLabel",{Size=UDim2 .new(0,aj,0,ak),Position=UDim2 .new(0,al,0,am),AnchorPoint=Vector2 .new(0.5,0.5),BackgroundTransparency=1,Image=t,ImageColor3="glowBase",ImageTransparency=an,ScaleType=Enum.ScaleType.Stretch},ai)
local aq=aa("UIGradient",{Rotation=ao,Color=ColorSequence.new(O.glowFrom,O.glowTo)},ap)
S[#S+1]=aq
return ap
end
local function ai(aj,ak,al)
return aa("Frame",{AnchorPoint=Vector2 .new(0.5,0.5),Position=UDim2 .new(0.5,0,0.5,0),Size=UDim2 .new(0,ak,0,al),BackgroundTransparency=1,BorderSizePixel=0},aj)
end
local function aj(ak,al,am,an,ao)
local ap=e:Create(ak,TweenInfo.new(al,an or Enum.EasingStyle.Quad,ao or Enum.EasingDirection.Out),am)
ap:Play()
return ap
end
local function ak(al,am,an,ao,ap)
local aq=aa("Frame",{AnchorPoint=Vector2 .new(0.5,0.5),Position=UDim2 .new(0.5,0,0.5,0),Size=UDim2 .new(0,am,0,am),BackgroundTransparency=1,BorderSizePixel=0},al)
aa("UICorner",{CornerRadius=UDim.new(1,0)},aq)
local ar=aa("UIStroke",{Thickness=an,Color=ao,Transparency=ap},aq)
return aq,ar
end
local function al(am)
aa("UIGradient",{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.35,0),NumberSequenceKeypoint.new(0.7,1),NumberSequenceKeypoint.new(1,1)})},am)
end
local function am(an)
local ao={}
local function ap(aq)
if aq:IsA("GuiObject")then
ao[#ao+1]={aq,"BackgroundTransparency",aq.BackgroundTransparency}
if aq:IsA("TextLabel")or aq:IsA("TextButton")or aq:IsA("TextBox")then
ao[#ao+1]={aq,"TextTransparency",aq.TextTransparency}
elseif aq:IsA("ImageLabel")or aq:IsA("ImageButton")then
ao[#ao+1]={aq,"ImageTransparency",aq.ImageTransparency}
end
elseif aq:IsA("UIStroke")then
ao[#ao+1]={aq,"Transparency",aq.Transparency}
end
end
ap(an)
for aq,ar in ipairs(an:GetDescendants())do
ap(ar)
end
return ao
end
local function an(ao,ap,aq)
for ar,as in ipairs(ao)do
local at,au,av=as[1],as[2],as[3]
local aw=1-(1-av)*ap
if aq and aq>0 then
aj(at,aq,{[au]=aw})
else
at[au]=aw
end
end
end
local function ao(ap,aq)
if G.tintIcons then
aj(ap,0.15,{ImageColor3=aq})
end
end
local function ap(aq,ar)
local as=M[aq]
if not as then
return
end
local at,au=O.glowFrom,O.glowTo
P(as)
local av,aw=Enum.EasingStyle.Sine,Enum.EasingDirection.InOut
for ax=#R,1,-1 do
local ay=R[ax]
local az=ay[1]
if az.Parent==nil then
table.remove(R,ax)
else
aj(az,ar,{[ay[2]]=O[ay[3]]},av,aw)
end
end
local ax,ay=O.glowFrom,O.glowTo
local az=Instance.new("NumberValue")
local aA=az.Changed:Connect(function(aA)
local aB=ColorSequence.new(at:Lerp(ax,aA),au:Lerp(ay,aA))
for aC,aD in ipairs(S)do
aD.Color=aB
end
end)
local aB=aj(az,ar,{Value=1},av,aw)
aB.Completed:Connect(function()
aA:Disconnect()
az:Destroy()
for aC,aD in ipairs(S)do
aD.Color=ColorSequence.new(ax,ay)
end
end)
end
local aq={}
aq.Jnkie=m
local ar={title=nil,icon=nil}
local as={}
local function at()
for au,av in ipairs(as)do
av()
end
end
local au={}
local av=nil
function aq.GetMethod(aw)
aw=aw or{}
local ax={title=aw.Title~=nil and tostring(aw.Title)or nil,icon=aw.Icon,url=aw.URL,getKeyLink=aw.GetKeyLink or aw.getKeyLink,fields=aw}
table.insert(au,ax)
if not av then
av=1
end
at()
return#au
end
local function aw(ax)
local ay=0.299*ax.R+0.587*ax.G+0.114*ax.B
return ay>0.55 and a(11,11,11)or a(255,255,255)
end
local ax={style=nil}
function aq.SetNotifStyle(ay)
ax.style=ay~=nil and tostring(ay)or nil
end
function aq.SetUIFont(ay)
U.ui=Z(ay)
W()
end
function aq.SetTitleFont(ay)
U.title=Z(ay)
W()
end
function aq.SetGetkeyTitle(ay)
ar.title=ay~=nil and tostring(ay)or nil
at()
end
function aq.SetGetkeyIcon(ay)
ar.icon=ay
at()
end
function aq.new(ay)
local az={}
for aA,aB in pairs(l)do
az[aA]=aB
end
for aA,aB in pairs(ay or{})do
az[aA]=aB
end
local aA=tostring(az.Title)
local aB=tostring(az.Description)
local aC=az.Folder
local aD=I(az.Logo)or j.LOGO
local aE=false
task.spawn(function()
pcall(function()
local aF={}
for aG,aH in pairs(j)do
if type(aH)=="string"then
table.insert(aF,aH)
end
end
table.insert(aF,aD)
game:GetService("ContentProvider"):PreloadAsync(aF)
end)
aE=true
end)
local aF=tonumber(az.startintro_size)or 80
local aG=3
local aH=tonumber(az.squareintro_time)or 1.2
local aI=H(az.squarecontorn,true)
G.tintLogo=H(az.Changelogocolor,true)
G.tintIcons=H(az.Changeiconscolor,true)
local aJ=H(az.getkey,true)
local aK=H(az.ChangeTheme,true)
local aL=az.Theme
if tostring(aL):lower()=="auto"then
aL=p.seasonal()
end
if not M[aL]then
aL="Amethyst"
end
local aM=tostring(az.discord_link or"")
local aN=tostring(az.website_link or"")
local aO=aM~=""
local aP=aN~=""
local function aQ(aR,...)
for aS,aT in ipairs({ay or{},l})do
for aU,aV in ipairs({...})do
if aT[aV]~=nil then
return H(aT[aV],aR)
end
end
end
return aR
end
local aR=aQ(true,"Discord","discord")
local aS=aQ(aP,"Website","website")
local aT=aQ(true,"Informations","Information","informations","information")
local aU=aQ(true,"Intro","intro")
local aV=aR and not aS and aO
local aW="1"
for aX,aY in ipairs({ay or{},l})do
local aZ=aY.NotifStyle
if aZ==nil then
aZ=aY.notifstyle
end
if aZ~=nil then
aW=tostring(aZ)
break
end
end
local aX,aY,aZ="Not Configured","",""
if aO then
local a0=aM
if not a0:find("[/.]")then
a0="discord.gg/"..a0
end
aX=a0:gsub("^https?://","")
aY=a0:match("^https?://")and a0 or("https://"..a0)
aZ=(aX:gsub("[?#].*$","")):match("([^/]+)/*$")or aX
end
local a0,a1="Not Configured",""
if aP then
a0=aN:gsub("^https?://","")
a1=aN:match("^https?://")and aN or("https://"..aN)
end
local a2=az.KeySystem or{}
local a3=a2 .Key
local a4={platoboost=function(a4)
return n.new(a4)
end,panda=function(a4)
return o.new(a4)
end,jnkie=function(a4)
local a5=m.new(a4)
return{CheckKey=function(a6,a7)
local a8=a5:CheckKey(a7)
local a9=a8 and(a8 .error or a8 .message)
return a8~=nil and a8 .valid==true,a9
end,GetKeyLink=function()
return a5:GetKeyLink()
end}
end}
local function a5()
return request or http_request or(syn and syn.request)or(http and http.request)
end
a4 .custom=function(a6)
local a7=a6 .CheckKey or a6 .checkKey
if type(a7)~="function"then
error("KeySystem.API custom entry needs a CheckKey function")
end
local a8=a6 .GetKeyLink or a6 .getKeyLink
local function a9()
local a_={Request=a5()}
for ba,bb in pairs(a6)do
a_[ba]=bb
end
return a_
end
return{CheckKey=function(a_,ba)
local bb,bc=a7(ba,a9())
return bb==true,bc
end,GetKeyLink=(type(a8)=="function")and function()
return a8(a9())
end or nil}
end
a4 .pandaauth=a4 .panda
local a6=type(a2 .API)=="table"and a2 .API or{}
if a6 .Type~=nil or a6 .type~=nil then
a6={a6}
end
local a7={}
for a8,a9 in ipairs(a6)do
local a_=type(a9)=="table"and tostring(a9 .Type or a9 .type or""):lower()or""
local ba=a4[a_]
if ba then
local bb,bc=pcall(ba,a9)
if bb and bc then
table.insert(a7,bc)
else
warn("["..aA.."] KeySystem.API["..a8 .."] failed to load: "..tostring(bc))
end
else
warn("["..aA.."] KeySystem.API["..a8 .."] has an unknown Type: '"..a_.."'")
end
end
if a3==nil and#a7==0 then
a3={"key"}
end
local a8=tostring(a2 .URL or"")
local a9=H(a2 .SaveKey,false)
local a_={getKey=a8,website=a1,discord=aY}
local function ba(bb)
if type(bb)=="function"then
return true
end
local bc=type(bb)=="table"and getmetatable(bb)
return bc~=nil and bc.__call~=nil
end
if type(a3)=="table"and a3 .__isJnkieInstance and not a3 .__isJnkie then
a3=a3:Validator()
end
local bb=type(a3)=="table"and a3 .__isJnkie and a3 .__instance or nil
local function bc(bd)
local be
if a3~=nil then
if ba(a3)then
local bf,bg=a3(bd)
if bf then
return true
end
be=bg
elseif type(a3)=="table"then
for bf,bg in ipairs(a3)do
if tostring(bg)==bd then
return true
end
end
elseif tostring(a3)==bd then
return true
end
end
for bf,bg in ipairs(a7)do
local bh,bi,bj=pcall(bg.CheckKey,bg,bd)
if bh and bi then
return true
end
be=(bh and bj)or(not bh and tostring(bi))or be
end
return false,be
end
local function bd(be)
if not isfile then
return false
end
local bf,bg=pcall(isfile,be)
return bf and bg==true
end
local function be(bf)
if not readfile then
return nil
end
local bg,bh=pcall(readfile,bf)
if bg and type(bh)=="string"then
return bh
end
return nil
end
local function bf(bg,bh)
if not writefile then
return false
end
if aC and aC~=""and isfolder and makefolder then
local bi,bj=pcall(isfolder,aC)
if bi and not bj then
pcall(makefolder,aC)
end
end
return pcall(writefile,bg,bh)==true
end
local function bg(bh)
local bi=bit32 and bit32 .bxor
local bj={}
for bk=1,4 do
local bl=(2166136261+bk*16777619)%4294967296
local bm=bh.."|"..bk
for bn=1,#bm do
local bo=bm:byte(bn)
bl=bi and bi(bl,bo)or((bl+bo)%4294967296)
bl=(bl*16777619)%4294967296
end
bj[bk]=string.format("%08x",bl)
end
return table.concat(bj)
end
local bh=bg(tostring(aC or"").."|"..aA)
local bi=(aC and aC~=""and(aC.."/"..bh))or bh
local bj=nil
if a9 and bd(bi)then
local bk=be(bi)
if bk then
bk=bk:match("^%s*(.-)%s*$")
if bk~=""then
bj=bk
end
end
end
local bk=H(az.SaveTheme,true)
local bl=bg(tostring(aC or"").."|"..aA.."|prefs")
local bm=(aC and aC~=""and(aC.."/"..bl))or bl
local bn={}
if bk and bd(bm)then
local bo,bp=pcall(function()
return g:JSONDecode(be(bm))
end)
if bo and type(bp)=="table"then
bn=bp
end
end
if aK and bn.theme and M[bn.theme]then
aL=bn.theme
end
N=table.find(L,aL)or 1
P(M[aL])
local function bo()
if not bk then
return
end
local bp,bq=pcall(function()
return g:JSONEncode(bn)
end)
if bp then
bf(bm,bq)
end
end
local bp=bg(tostring(aC or"").."|"..aA.."|stats")
local bq=(aC and aC~=""and(aC.."/"..bp))or bp
local br={valid=0,expired=0,last=0}
do
local bs=be(bq)
if bs then
local bt,bu=pcall(function()
return g:JSONDecode(bs)
end)
if bt and type(bu)=="table"then
br.valid=tonumber(bu.valid)or 0
br.expired=tonumber(bu.expired)or 0
br.last=tonumber(bu.last)or 0
end
end
end
local function bs()
local bt,bu=pcall(function()
return g:JSONEncode(br)
end)
if bt then
bf(bq,bu)
end
end
local function bt(bu)
if not bu or bu<=0 then
return"Never"
end
local bv=os.time()-bu
if bv<60 then
return"Just now"
elseif bv<3600 then
return math.floor(bv/60).." min ago"
elseif bv<86400 then
return math.floor(bv/3600).." h ago"
else
return math.floor(bv/86400).." d ago"
end
end
local bu={ready=false,closing=false}
local bv=false
local bw=Instance.new("ScreenGui")
bw.Name="ophyn-ui-wow"
bw.Enabled=true
bw.DisplayOrder=999
bw.IgnoreGuiInset=true
bw.ResetOnSpawn=false
bw.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
bw.ClipToDeviceSafeArea=true
local bx=aa("Frame",{Name="Frame",Size=UDim2 .new(0,aF,0,aF),Position=UDim2 .new(0.5,0,0.5,0),AnchorPoint=Vector2 .new(0.5,0.5),BackgroundTransparency=1,BorderSizePixel=0},bw)
local by=aa("ImageLabel",{Size=UDim2 .new(1,50,1,50),Position=UDim2 .new(0,-25,0,-25),BackgroundTransparency=1,Image=j.SHADOW,ImageColor3=a(0,0,0),ImageTransparency=1,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(49,49,450,450)},bx)
local bz=aa("Frame",{Size=UDim2 .new(1,0,1,0),BackgroundColor3="bg",BackgroundTransparency=1,BorderSizePixel=0,ClipsDescendants=true},bx)
local bA=aa("UICorner",{CornerRadius=UDim.new(0,10)},bz)
local bB=aa("UIStroke",{Thickness=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color="accent",Transparency=1},bz)
local bC=aa("CanvasGroup",{Size=UDim2 .new(1,0,1,0),BackgroundTransparency=1,BorderSizePixel=0,GroupTransparency=1},bz)
aa("UICorner",{CornerRadius=UDim.new(0,10)},bC)
local bD=ai(bC,w,x)
ah(bD,380,140,230,266,0.86,270)
ah(bD,100,46,-8,252,0.75,90)
ah(bD,400,184,450,8,0.92,90)
ah(bD,70,138,5,-5,0.78,90)
bC.ZIndex=-1
local bE=q.new({root=bw,canvas=bz,borderStroke=bB,tween=aj,C=O,state=bu,asBool=H,cfg=az,muted=bn.muted==true})
local bF={C=O,make=aa,frame=ad,text=ae,round=af,tween=aj,prep=am,fade=an,images=j,FONT=r,FONT_BOLD=s,markBoldFont=Y,root=bw,canvas=bz,state=bu,tintIcons=G.tintIcons,getStyle=function()
return ax.style or aW
end,cfg={NOTIF_W=y,NOTIF_H=z,NOTIF_TRANSPARENCY=A,NOTIF_COLOR=B,NOTIF_BLUR=C}}
local bG=k.new(bF)
local function bH(bI,bJ,bK,bL,bM)
bE.play((bK=="error"and"Error")or(bK=="warn"and"Warn")or(bK=="success"and"Notify")or"Theme")
if(bI=="Invalid key"or bI=="Empty key")and bE.keyInput then
bE.shake(bE.keyInput)
end
return bG.notify(bI,bJ,bK,bL,bM)
end
local bI=bG.blur
local bJ=ai(bz,w,x)
local bK=aa("ImageLabel",{AnchorPoint=Vector2 .new(0.5,0.5),Position=UDim2 .new(0.5,0,0.5,0),Size=UDim2 .new(0,64,0,58),BackgroundTransparency=1,Image=aD,ImageColor3=K("accent"),ImageTransparency=1,ScaleType=Enum.ScaleType.Fit},bJ)
local bL=aa("Frame",{AnchorPoint=Vector2 .new(0.5,0.5),Position=UDim2 .new(0.5,0,0.5,36),Size=UDim2 .new(0,36,0,36),BackgroundTransparency=1,BorderSizePixel=0},bJ)
local bM=aa("Frame",{AnchorPoint=Vector2 .new(0.5,0.5),Position=UDim2 .new(0.5,0,0.5,0),Size=UDim2 .new(0,24,0,24),BackgroundTransparency=1,BorderSizePixel=0},bL)
aa("UICorner",{CornerRadius=UDim.new(1,0)},bM)
aa("UIStroke",{Thickness=2.5,Color="muted",Transparency=0.75},bM)
local bN=aa("Frame",{AnchorPoint=Vector2 .new(0.5,0.5),Position=UDim2 .new(0.5,0,0.5,0),Size=UDim2 .new(0,24,0,24),BackgroundTransparency=1,BorderSizePixel=0},bL)
aa("UICorner",{CornerRadius=UDim.new(1,0)},bN)
local bO=aa("UIStroke",{Thickness=2.5,Color="accent"},bN)
aa("UIGradient",{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.35,0),NumberSequenceKeypoint.new(0.7,1),NumberSequenceKeypoint.new(1,1)})},bO)
local bP=e:Create(bN,TweenInfo.new(0.9,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,-1),{Rotation=360})
local bQ=ai(bz,w,x)
bQ.Visible=false
local bR=ai(bQ,64,64)
bR.Position=UDim2 .new(0.5,0,0.5,-12)
local bS=aa("UIScale",{Scale=1},bR)
ak(bR,56,3,"accent",0)
local bT,bU,bV=Vector2 .new(-12,0),Vector2 .new(-4,9),Vector2 .new(13,-9)
local function bW(bX,bY)
local bZ=bY-bX
local b0=aa("Frame",{AnchorPoint=Vector2 .new(0.5,0.5),Position=UDim2 .new(0.5,bX.X,0.5,bX.Y),Size=UDim2 .new(0,0,0,3),Rotation=math.deg(math.atan2(bZ.Y,bZ.X)),BackgroundColor3="accent",BorderSizePixel=0,Visible=false},bR)
aa("UICorner",{CornerRadius=UDim.new(1,0)},b0)
return{frame=b0,a=bX,b=bY,len=bZ.Magnitude}
end
local bX=bW(bT,bU)
local bY=bW(bU,bV)
local bZ=ad(bQ,0,0,w,x)
bZ.ZIndex=3
local b0=ae(bQ,"Correct Key!",0,156,w,22,16,"text",Enum.TextXAlignment.Center)
Y(b0)
b0 .TextTransparency=1
local b1=am(bR)
an(b1,0)
local b2=ai(bz,y,62)
b2 .Visible=false
local b3,b4="Loading Script..","Can take 1-2s..."
local function b5(b6,b7,b8,b9,b_,ca)
ak(b6,b7,b8,b_,ca)
local cb,cc=ak(b6,b7,b8,b9,0)
al(cc)
return e:Create(cb,TweenInfo.new(0.8,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,-1),{Rotation=360})
end
local function b6(b7,b8,b9,b_,ca,cb,cc,cd)
local ce=ae(b2,ca,b7,b8,b9,b_,cb,cc)
if cd then
Y(ce)
end
return ce
end
local function b7(b8)
b2:ClearAllChildren()
local b9,b_=y,62
local ca={top=false,radius=10,bg=O[B],bgTransparency=A,border=O.stroke,borderTransparency=0.35}
local cb
if b8=="2"then
b9,b_=240,36
ca.radius=18
local cc=ad(b2,6,6,24,24)
cb=b5(cc,20,2,"accent","muted",0.75)
aa("TextLabel",{Position=UDim2 .new(0,38,0,0),Size=UDim2 .new(0,b9-52,0,b_),BackgroundTransparency=1,BorderSizePixel=0,RichText=true,Text="<b>Loading script..</b>  <font color=\"#"..O.muted:ToHex().."\">1-2s</font>",TextSize=13,TextColor3="text",TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,FontFace=r},b2)
elseif b8=="3"then
b9,b_=260,52
ca.top=true
ca.radius=26
ca.bg=a(0,0,0)
ca.bgTransparency=0.06
ca.border=a(42,42,48)
local cc=ad(b2,10,10,32,32,"accent",0.86)
af(cc,16,"accent")
cc.UIStroke.Transparency=0.6
cb=b5(cc,16,2,"accent","muted",0.75)
b6(54,9,b9-70,16,b3,13,a(244,244,245),true)
b6(54,27,b9-70,14,b4,12,a(154,154,162))
elseif b8=="4"then
b_=60
local cc=ad(b2,10,10,40,40)
cb=b5(cc,34,3,"accent","muted",0.75)
b6(62,11,b9-76,18,b3,13,"text",true)
b6(62,31,b9-76,16,b4,12,"muted")
elseif b8=="5"then
b_=58
local cc=O.accent
local cd=aw(cc)
ca.bg=cc
ca.bgTransparency=0.04
ca.borderTransparency=1
local ce=ad(b2,14,(b_-22)/2,22,22)
cb=b5(ce,20,3,cd,cd,0.75)
b6(48,10,b9-62,18,b3,13,cd,true)
b6(48,30,b9-62,16,b4,12,cd:Lerp(cc,0.35))
else
af(ad(b2,8,10,3,b_-20,"accent",0),2)
b6(22,11,b9-36,18,b3,13,"text",true)
b6(22,30,b9-36,16,b4,12,"muted")
local cc=b9-44
af(ad(b2,22,b_-9,cc,2,"accent",0.8),1)
local cd=ad(b2,22,b_-9,0,2,"accent",0)
af(cd,1)
cb=e:Create(cd,TweenInfo.new(2.2,Enum.EasingStyle.Linear),{Size=UDim2 .new(0,cc,0,2)})
end
b2 .Size=UDim2 .new(0,b9,0,b_)
local cc=am(b2)
an(cc,0)
ca.w,ca.h,ca.spin,ca.items=b9,b_,cb,cc
return ca
end
local b8=ai(bz,w,x)
b8 .Visible=false
local b9=ad(b8,0,0,272,260)
bE.logo=aa("ImageLabel",{Position=UDim2 .new(0,22,0,20),Size=UDim2 .new(0,36,0,32),BackgroundTransparency=1,Image=aD,ImageColor3=K("accent"),ScaleType=Enum.ScaleType.Fit},b9)
local b_=ae(b9,aA,66,20,190,22,20,"text")
X(b_)
b_.TextTruncate=Enum.TextTruncate.AtEnd
local ca=ae(b9,aB,66,42,190,14,12,"muted")
ca.TextTruncate=Enum.TextTruncate.AtEnd
ae(b9,"License key",22,78,228,14,11,"muted")
local cb=ad(b9,22,96,228,36,"input",0)
cb.ClipsDescendants=true
af(cb,8,"stroke")
ag(cb,12,10,"muted",j.KEY)
local cc=256
local cd=aa("TextBox",{Name="TextBox",Position=UDim2 .new(0,38,0,0),Size=UDim2 .new(1,-48,1,0),BackgroundTransparency=1,BorderSizePixel=0,Text="",TextSize=13,TextColor3="text",TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,PlaceholderText="Paste your key here",PlaceholderColor3="muted",ClearTextOnFocus=false,MultiLine=false,FontFace=r},cb)
cd:GetPropertyChangedSignal("Text"):Connect(function()
if#cd.Text>cc then
cd.Text=cd.Text:sub(1,cc)
end
end)
local ce=aa("TextButton",{Name="TextButton",Position=UDim2 .new(0,22,0,142),Size=UDim2 .new(0,110,0,34),BackgroundColor3="submitBg",BackgroundTransparency=0.12,BorderSizePixel=0,AutoButtonColor=false,Text="Submit",TextSize=13,TextColor3="submitText",FontFace=r},b9)
af(ce,8)
aa("UIPadding",{PaddingLeft=UDim.new(0,24)},ce)
ag(ce,-12,9,"submitText",j.SUBMIT)
local cf=aa("TextButton",{Name="TextButton",Position=UDim2 .new(0,140,0,142),Size=UDim2 .new(0,110,0,34),BackgroundColor3="btn2",BorderSizePixel=0,AutoButtonColor=false,Text="Get a key",TextTruncate=Enum.TextTruncate.AtEnd,TextSize=13,TextColor3="text",FontFace=r},b9)
af(cf,8,"stroke")
local cg=aa("UIPadding",{PaddingLeft=UDim.new(0,24)},cf)
local ch=ag(cf,-12,9,"text",j.KEY)
local ci=aa("TextButton",{Name="TextButton",Position=UDim2 .new(1,-26,0,0),Size=UDim2 .new(0,26,1,0),BackgroundTransparency=1,AutoButtonColor=false,Text="\226\150\190",TextSize=11,TextColor3="text",FontFace=r,Visible=false},cf)
local cj=aa("Frame",{Name="GetKeyDropdown",BackgroundColor3="card",BorderSizePixel=0,Visible=false,ZIndex=50,ClipsDescendants=true},bx)
af(cj,8,"stroke")
local function ck()
cj.Visible=false
end
local function cl()
for cm,cn in ipairs(cj:GetChildren())do
if cn:IsA("GuiObject")then
cn:Destroy()
end
end
local cm=32
for cn,co in ipairs(au)do
local cp=aa("TextButton",{Name="TextButton",Position=UDim2 .new(0,0,0,(cn-1)*cm),Size=UDim2 .new(1,0,0,cm),BackgroundTransparency=1,AutoButtonColor=false,Text="",ZIndex=51},cj)
ag(cp,10,8,"text",I(co.icon)or j.KEY)
local cq=ae(cp,co.title or("Method "..cn),34,0,96,cm,12,"text")
cq.ZIndex=52
cp.MouseButton1Click:Connect(function()
av=cn
at()
ck()
end)
bE.button(cp,{})
end
cj.Size=UDim2 .new(0,140,0,cm*math.max(#au,1))
end
ci.MouseButton1Click:Connect(function()
if not bu.ready or bu.closing or#au<2 then
return
end
if cj.Visible then
ck()
return
end
cl()
local cm=cf.AbsolutePosition-bx.AbsolutePosition
local cn=cj.AbsoluteSize.Y
cj.Position=UDim2 .new(0,cm.X,0,cm.Y-cn-6)
cj.Visible=true
end)
local function cm()
local cn=au[av or 0]
local co=cn and cn.title
local cp=cn and cn.icon
if not co or co==""then
co=ar.title
end
cf.Text=(co and co~="")and co or"Get a key"
local cq=ch:FindFirstChild("iconimage")
if cq then
cq.Image=I(cp)or I(ar.icon)or j.KEY
end
local cr=#au>1
ci.Visible=cr
cg.PaddingRight=cr and UDim.new(0,20)or UDim.new(0,0)
if not cr then
ck()
end
end
cm()
table.insert(as,cm)
bw.Destroying:Connect(function()
local cn=table.find(as,cm)
if cn then
table.remove(as,cn)
end
end)
if not aJ then
cf.Visible=false
ce.Size=UDim2 .new(0,228,0,34)
end
local cn=aa("ImageLabel",{Position=UDim2 .new(0,22,0,214),Size=UDim2 .new(0,32,0,32),BackgroundColor3="input",BorderSizePixel=0,Image=i and("rbxthumb://type=AvatarHeadShot&id="..i.UserId.."&w=150&h=150")or"",ScaleType=Enum.ScaleType.Crop},b9)
af(cn,16,"stroke")
bE.greet=ae(b9,"Welcome Back",62,215,188,14,11,"muted")
local co=ae(b9,((i and i.DisplayName)or"User").."!",62,229,188,16,14,"text")
Y(co)
co.TextTruncate=Enum.TextTruncate.AtEnd
ad(b8,272,20,1,220,"stroke",0)
local cp=ad(b8,273,0,187,260)
ae(cp,"Detected game",20,24,147,14,11,"muted")
local cq=ad(cp,20,42,147,52,"card",0)
af(cq,8)
local cr=aa("ImageLabel",{Position=UDim2 .new(0,9,0,9),Size=UDim2 .new(0,34,0,34),BackgroundColor3="input",BorderSizePixel=0,Image=j.GAME_PLACEHOLDER,ScaleType=Enum.ScaleType.Stretch},cq)
af(cr,7,"stroke")
local cs=ae(cq,"Loading...",52,10,90,14,12,"text")
cs.TextTruncate=Enum.TextTruncate.AtEnd
local ct=ae(cq,"Checking...",52,27,90,13,11,"muted")
local cu=ad(cp,0,0,187,260)
ae(cu,"Executor",20,106,60,14,11,"muted")
local cv=ae(cu,"Detecting...",80,106,87,14,11,"text",Enum.TextXAlignment.Right)
cv.TextTruncate=Enum.TextTruncate.AtEnd
ae(cu,"Status",20,126,60,14,11,"muted")
local cw=ae(cu,"Key required",80,126,87,14,11,"warn",Enum.TextXAlignment.Right)
local cx=ad(cp,20,148,147,1,"stroke",0)
local function cy(cz,cA,cB,cC)
local cD=aa("TextButton",{Name="TextButton",Position=UDim2 .new(0,20,0,cz),Size=UDim2 .new(0,147,0,40),BackgroundColor3="card",BorderSizePixel=0,AutoButtonColor=false,Text=""},cp)
af(cD,8,"stroke")
local cE=ag(cD,11,12,"accent",cC)
local cF=ae(cD,cA,36,6,106,14,12,"text")
local cG=ae(cD,cB,36,21,106,13,11,"muted")
cG.TextTruncate=Enum.TextTruncate.AtEnd
return cD,cE,cF,cG
end
local cz,cA,cB,cC=cy(158,"Discord",aX,j.DISCORD)
local cD=cy(206,"Website",a0,j.LINK)
cz.Visible=aR
cD.Visible=aS
cB.TextTruncate=Enum.TextTruncate.AtEnd
cz.ClipsDescendants=true
local cE=ad(cz,0,0,147,82)
cE.Visible=false
local cF=aa("ImageLabel",{Position=UDim2 .new(0,9,0,7),Size=UDim2 .new(0,26,0,26),BackgroundColor3="input",BorderSizePixel=0,Image=aD,ImageColor3=K("accent"),ScaleType=Enum.ScaleType.Fit},cE)
af(cF,8,"stroke")
local cG=aa("TextButton",{Position=UDim2 .new(0,40,0,19),Size=UDim2 .new(0,102,0,17),BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Text=""},cE)
ad(cE,10,41,127,1,"stroke",0)
local function cH(cI,cJ,cK)
local cL=ae(cE,"...",cI,47,62,16,13,"text")
Y(cL)
local cM=ad(cE,cI,66,6,6,cK,0)
aa("UICorner",{CornerRadius=UDim.new(1,0)},cM)
ae(cE,cJ,cI+10,62,50,14,10,"muted")
return cL
end
local cI=cH(12,"Online","success")
local cJ=cH(80,"Offline","muted")
local cK=am(cE)
local cL=am(cu)
local cM=am(cA)
local cN,cO,cP,cQ=cy(254,"Information","Tap to view",j.KEY)
cN.Visible=aT
local cR=aa("TextButton",{Name="CloseButton",AnchorPoint=Vector2 .new(1,0),Position=UDim2 .new(1,-12,0,12),Size=UDim2 .new(0,26,0,26),BackgroundColor3="card",BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Text="",ZIndex=5},b8)
aa("UICorner",{CornerRadius=UDim.new(0,7)},cR)
local cS=aa("ImageLabel",{AnchorPoint=Vector2 .new(0.5,0.5),Position=UDim2 .new(0.5,0,0.5,0),Size=UDim2 .new(0,12,0,12),BackgroundTransparency=1,Image=u,ImageColor3=J("muted"),ZIndex=6},cR)
local cT=aa("TextButton",{Name="ThemeButton",AnchorPoint=Vector2 .new(1,0),Position=UDim2 .new(1,-38,0,12),Size=UDim2 .new(0,26,0,26),BackgroundColor3="card",BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Text="",ZIndex=5},b8)
aa("UICorner",{CornerRadius=UDim.new(0,7)},cT)
local cU=aa("ImageLabel",{AnchorPoint=Vector2 .new(0.5,0.5),Position=UDim2 .new(0.5,0,0.5,0),Size=UDim2 .new(0,12,0,12),BackgroundTransparency=1,Image=v,ImageColor3=J("muted"),ZIndex=6},cT)
cT.Visible=aK
do
local function cV(cW,cX,cY)
local cZ=aa("TextButton",{Name=cW,Position=UDim2 .new(0,cY,0,71),Size=UDim2 .new(0,22,0,22),BackgroundColor3="card",BorderSizePixel=0,AutoButtonColor=false,Text=cX,TextSize=12,TextColor3="text",FontFace=r,ZIndex=5},b9)
af(cZ,7,"stroke")
cZ:FindFirstChildOfClass("UIStroke").ApplyStrokeMode=Enum.ApplyStrokeMode.Border
return cZ
end
bE.paletteBtn=cV("PaletteButton","🎨",202)
bE.paletteBtn.Visible=aK
bE.muteBtn=cV("MuteButton",bE.sounds.enabled and"🔊"or"🔇",228)
bE.muteBtn.Visible=az.Sounds~=false and H(az.SoundEnabled,true)
end
local cV
local cW=am(bL)
local cX=am(b8)
an(cW,0)
an(cX,0)
local cY={}
for cZ,c0 in ipairs({ay or{},l})do
local c1=c0 .SupportedGames
if c1==nil then
c1=c0 .supportedgames
end
if type(c1)=="table"then
for c2,c3 in pairs(c1)do
if type(c3)=="number"then
cY[c3]=true
elseif c3 then
cY[tonumber(c2)or c2]=true
end
end
break
end
end
task.spawn(function()
local cZ,c0=pcall(function()
return h:GetProductInfo(game.PlaceId)
end)
if bu.closing then
return
end
cs.Text=(cZ and type(c0)=="table"and c0 .Name)or"Unknown game"
if game.GameId~=0 then
cr.Image="rbxthumb://type=GameIcon&id="..game.GameId.."&w=150&h=150"
end
if cY[game.PlaceId]then
ct.Text="Supported"
ac(ct,"TextColor3","success")
else
ct.Text="Not in our list"
ac(ct,"TextColor3","muted")
end
end)
local function cZ()
local c0,c1=pcall(function()
if identifyexecutor then
return identifyexecutor()
elseif getexecutorname then
return getexecutorname()
end
end)
if c0 and c1 and tostring(c1)~=""then
return tostring(c1)
end
return"Unknown"
end
cv.Text=cZ()
local function c0(c1,c2,c3)
if not bu.ready or bu.closing then
return false
end
local c4=setclipboard or toclipboard
local c5=c4 and pcall(c4,c1)
if c5 then
bH(c2 .." copied","The link is in your clipboard.","success",c3)
return true
end
bH("Couldn't copy",c1,"warn",c3,5)
return false
end
local c1=false
cf.MouseButton1Click:Connect(function()
if not bu.ready or bu.closing then
return
end
if#au>0 then
local c2=au[av or 1]
if not c2 then
return
end
if c2 .url and c2 .url~=""then
c0(c2 .url,"Key link","link")
return
end
if type(c2 .getKeyLink)=="function"then
if c1 then
return
end
c1=true
task.spawn(function()
local c3=request or http_request or(syn and syn.request)or(http and http.request)
local c4={Request=c3}
for c5,c6 in pairs(c2 .fields or{})do
c4[c5]=c6
end
local c5,c6,c7=pcall(c2 .getKeyLink,c4)
c1=false
if not bu.ready or bu.closing then
return
end
if c5 and c6 then
c0(c6,"Key link","link")
else
bH("Couldn't get a key",tostring((not c5)and c6 or c7 or"Try again."),"warn","link",5)
end
end)
end
return
end
if a_.getKey~=""then
c0(a_.getKey,"Key link","link")
return
end
local c2={}
for c3,c4 in ipairs(a7)do
if c4 .GetKeyLink then
table.insert(c2,function()
return c4:GetKeyLink()
end)
end
end
if bb then
table.insert(c2,function()
return bb:GetKeyLink()
end)
end
if#c2>0 then
if c1 then
return
end
c1=true
task.spawn(function()
local c3,c4
for c5,c6 in ipairs(c2)do
local c7,c8,c9=pcall(c6)
if c7 and c8 then
c3=c8
break
end
c4=c7 and c9 or(not c7 and c8)or c4
end
c1=false
if not bu.ready or bu.closing then
return
end
if c3 then
c0(c3,"Key link","link")
elseif c4=="RATE_LIMITED"then
bH("Slow down","Wait 5 minutes before requesting another link.","warn","link",5)
else
bH("Couldn't get a link",tostring(c4 or"Unknown error"),"warn","link",5)
end
end)
return
end
if a_.website~=""then
c0(a_.website,"Key link","link")
return
end
bH("No link set","The key link isn't set.","warn","link")
end)
local c2=request or http_request or(syn and syn.request)or(http and http.request)
local c3={fetching=false,ok=false,iconLoaded=false,last=0,online=0,offline=0}
local c4=false
local function c5()
local c6=(c4 and c3 .name)or"Discord"
if cB.Text==c6 then
return
end
if not bu.ready then
cB.Text=c6
return
end
aj(cB,0.12,{TextTransparency=1})
task.delay(0.12,function()
if bu.closing then
return
end
cB.Text=(c4 and c3 .name)or"Discord"
aj(cB,0.15,{TextTransparency=0})
end)
end
local function c6(c7)
local c8=tostring(math.floor(c7)):reverse():gsub("(%d%d%d)","%1,"):reverse()
return(c8:gsub("^,",""))
end
local function c7()
if c3 .ok then
cI.Text=c6(c3 .online)
cJ.Text=c6(c3 .offline)
elseif c3 .fetching then
cI.Text="..."
cJ.Text="..."
else
cI.Text="N/A"
cJ.Text="N/A"
end
end
local function c8()
if c3 .fetching then
return
end
c3 .fetching=true
c7()
if c2 then
local c9,c_=pcall(c2,{Url="https://discord.com/api/v10/invites/"..aZ.."?with_counts=true",Method="GET"})
if c9 and c_ and c_.StatusCode==200 and c_.Body then
local da,db=pcall(function()
return g:JSONDecode(c_.Body)
end)
if da and type(db)=="table"and db.approximate_member_count then
local dc=db.approximate_presence_count or 0
c3 .online=dc
c3 .offline=math.max(db.approximate_member_count-dc,0)
c3 .ok=true
c3 .last=os.clock()
if type(db.guild)=="table"and db.guild.name then
c3 .name=db.guild.name
end
local dd=db.guild
local de=getcustomasset or getsynasset
if dd and dd.icon and not c3 .iconLoaded and writefile and de then
local df=("https://cdn.discordapp.com/icons/%s/%s.png?size=128"):format(dd.id,dd.icon)
local dg,dh=pcall(c2,{Url=df,Method="GET"})
if dg and dh and dh.StatusCode==200 and dh.Body and#dh.Body>0 then
local di,dj=pcall(function()
local di="discord_"..aZ..".png"
if aC and aC~=""then
if isfolder and makefolder and not isfolder(aC)then
makefolder(aC)
end
di=aC.."/"..di
end
writefile(di,dh.Body)
return de(di)
end)
if di and dj then
cF.Image=dj
ab(cF,"ImageColor3")
cF.ImageColor3=a(255,255,255)
cF.ScaleType=Enum.ScaleType.Crop
c3 .iconLoaded=true
end
end
end
end
end
end
c3 .fetching=false
c7()
c5()
end
if aO then
task.spawn(c8)
end
local c9=8
local c_={}
if aR then
table.insert(c_,cz)
end
if aS then
table.insert(c_,cD)
end
if aT then
table.insert(c_,cN)
end
local function da(db)
local dc=Enum.EasingStyle.Quint
local dd=c4 and 106 or 148
if db then
cx.Position=UDim2 .new(0,20,0,dd)
else
aj(cx,0.55,{Position=UDim2 .new(0,20,0,dd)},dc)
end
local de=c4 and 114 or 158
for df,dg in ipairs(c_)do
local dh=(dg==cz and c4)and 82 or 40
if db then
dg.Position=UDim2 .new(0,20,0,de)
dg.Size=UDim2 .new(0,147,0,dh)
else
aj(dg,0.55,{Position=UDim2 .new(0,20,0,de),Size=UDim2 .new(0,147,0,dh)},dc)
end
de=de+dh+c9
end
end
da(true)
local db=0
local function dc(dd)
c4=dd
c5()
db+=1
local de=db
local df=Enum.EasingStyle.Quint
da()
local dg=dd and 40 or 36
aj(cB,0.4,{Position=UDim2 .new(0,dg,0,6)},df)
aj(cC,0.4,{Position=UDim2 .new(0,dg,0,21),Size=UDim2 .new(0,dd and 102 or 106,0,13)},df)
an(cL,dd and 0 or 1,0.25)
an(cM,dd and 0 or 1,0.2)
if dd then
cE.Visible=true
an(cK,0)
task.delay(0.15,function()
if de==db then
an(cK,1,0.3)
end
end)
if not c3 .fetching and(not c3 .ok or os.clock()-c3 .last>60)then
task.spawn(c8)
end
else
an(cK,0,0.15)
aj(cC,0.15,{TextColor3=O.muted})
task.delay(0.17,function()
if de==db then
cE.Visible=false
end
end)
end
end
if aV then
c4=true
db+=1
da(true)
cB.Position=UDim2 .new(0,40,0,6)
cC.Position=UDim2 .new(0,40,0,21)
cC.Size=UDim2 .new(0,102,0,13)
an(cL,0)
an(cM,0)
cE.Visible=true
end
cz.MouseButton1Click:Connect(function()
if not bu.ready or bu.closing then
return
end
if not aO then
bH("Not configured","No Discord link has been set.","warn","discord")
return
end
dc(not c4)
end)
cG.MouseButton1Click:Connect(function()
c0(a_.discord,"Discord invite","discord")
end)
cG.MouseEnter:Connect(function()
if c4 then
aj(cC,0.15,{TextColor3=O.accent})
end
end)
cG.MouseLeave:Connect(function()
aj(cC,0.15,{TextColor3=O.muted})
end)
cD.MouseButton1Click:Connect(function()
if not bu.ready or bu.closing then
return
end
if not aP then
bH("Not configured","No website link has been set.","warn","link")
return
end
c0(a_.website,"Website link","link")
end)
cN.MouseButton1Click:Connect(function()
if not bu.ready or bu.closing then
return
end
bH("Key history",("Valid: %d   Expired: %d   Last used: %s"):format(br.valid,br.expired,bt(br.last)),"success","key",6)
end)
local dd=false
local de={}
for df,dg in ipairs(cL)do
de[dg[1]]=true
end
for df,dg in ipairs(cM)do
de[dg[1]]=true
end
local function df(dg,dh)
if c4 and dg>0 then
local di={}
for dj,dk in ipairs(cX)do
if not de[dk[1]]then
di[#di+1]=dk
end
end
an(di,dg,dh)
else
an(cX,dg,dh)
end
end
local function dg()
bS.Scale=0.6
for dh,di in ipairs({bX,bY})do
di.frame.Visible=false
di.frame.Size=UDim2 .new(0,0,0,3)
end
b0 .TextTransparency=1
b0 .Position=UDim2 .new(0,0,0,162)
an(b1,0)
end
local function dh(di,dj)
di.frame.Size=UDim2 .new(0,0,0,3)
di.frame.Position=UDim2 .new(0.5,di.a.X,0.5,di.a.Y)
di.frame.Visible=true
local dk=(di.a+di.b)/2
aj(di.frame,dj,{Size=UDim2 .new(0,di.len,0,3),Position=UDim2 .new(0.5,dk.X,0.5,dk.Y)})
end
local function di(dj,dk)
local dl=O.confetti
for dm=1,dj do
local dn=(dm/dj)*math.pi*2+math.random()*0.3
local dp=70+math.random()*45
local dq=aa("Frame",{AnchorPoint=Vector2 .new(0.5,0.5),Position=UDim2 .new(0.5,0,0.5,-12),Size=UDim2 .new(0,math.random(4,7),0,math.random(3,5)),BackgroundColor3=dl[math.random(#dl)],BorderSizePixel=0,Rotation=math.random(0,360),ZIndex=3},bZ)
aa("UICorner",{CornerRadius=UDim.new(0,2)},dq)
local dr=0.55+math.random()*0.3
aj(dq,dr,{Position=UDim2 .new(0.5,math.cos(dn)*dp,0.5,-12+math.sin(dn)*dp*0.85+14),Rotation=dq.Rotation+math.random(-260,260)},Enum.EasingStyle.Quint)
task.delay(dr*0.6,function()
aj(dq,dr*0.8,{BackgroundTransparency=1})
end)
task.delay(dr*1.5+0.2,function()
dq:Destroy()
end)
end
if dk then
local dm,dn=ak(bZ,56,2,O.accent,0.2)
dm.Position=UDim2 .new(0.5,0,0.5,-12)
aj(dm,0.7,{Size=UDim2 .new(0,150,0,150)},Enum.EasingStyle.Quint)
aj(dn,0.7,{Transparency=1})
task.delay(0.8,function()
dm:Destroy()
end)
end
end
local function dj(dk,dl)
dd=true
bu.ready=false
bG.dismissAll()
local dm
task.spawn(function()
local dn,dp,dq=pcall(bc,dk)
dm={ok=dn,valid=dp,reason=dq}
end)
df(0,0.25)
task.wait(0.25)
b8 .Visible=false
bL.Position=UDim2 .new(0.5,0,0.5,0)
bP:Play()
an(cW,1,0.25)
local dn=dl and E or D
local dp=os.clock()
repeat
task.wait()
until(dm and os.clock()-dp>=dn)or os.clock()-dp>15
if not(dm and dm.ok and dm.valid)then
an(cW,0,0.25)
task.wait(0.25)
bP:Cancel()
b8 .Visible=true
df(1,0.35)
if dm and dm.ok then
local dq=dm.reason and tostring(dm.reason)or"That key isn't valid. Get a new one."
if dq:lower():find("expir")then
br.expired+=1
bs()
end
bH("Invalid key",dq,"error")
else
local dq=dm and dm.valid and tostring(dm.valid)or"Couldn't check your key. Try again."
bH("Something went wrong",dq,"error")
end
task.wait(0.35)
bu.ready=true
dd=false
return
end
cw.Text="Key valid"
ac(cw,"TextColor3","success")
b0 .Text=dl and"Saved Key Found!"or"Correct Key!"
if a9 then
bf(bi,dk)
end
br.valid+=1
br.last=os.time()
bs()
an(cW,0,0.25)
task.wait(0.25)
bP:Cancel()
dg()
bQ.Visible=true
an(b1,1,0.25)
aj(bS,0.45,{Scale=1},Enum.EasingStyle.Back)
task.wait(dl and 0.15 or 0.4)
dh(bX,0.14)
task.wait(0.14)
dh(bY,0.22)
task.wait(0.22)
bE.celebrate(bZ)
if dl then
di(10,false)
else
di(22,true)
task.delay(0.3,function()
di(12,false)
end)
end
task.wait(dl and 0.2 or 1)
aj(b0,0.3,{TextTransparency=0,Position=UDim2 .new(0,0,0,156)},Enum.EasingStyle.Quint)
task.wait(dl and 0.35 or 1)
bv=true
an(b1,0,0.2)
aj(b0,0.2,{TextTransparency=1})
task.wait(0.2)
bQ.Visible=false
bE.show(false)
bE.border(false)
local dq=b7(bG.styleKey())
b2 .Visible=true
dq.spin:Play()
bI.acquire()
local dr=bw.AbsoluteSize
local ds,dt
if dq.top then
ds=dr.X/2
dt=12+dq.h/2
else
ds=dr.X-16-dq.w/2
dt=dr.Y-16-dq.h/2
end
aj(bx,0.7,{Size=UDim2 .new(0,dq.w,0,dq.h),Position=UDim2 .new(0,ds,0,dt)},Enum.EasingStyle.Quart,Enum.EasingDirection.InOut)
aj(bz,0.7,{BackgroundColor3=dq.bg,BackgroundTransparency=dq.bgTransparency})
aj(bA,0.7,{CornerRadius=UDim.new(0,dq.radius)})
aj(bC,0.4,{GroupTransparency=1})
aj(by,0.5,{ImageTransparency=1})
aj(bB,0.5,{Transparency=dq.borderTransparency,Color=dq.border})
task.delay(0.35,function()
an(dq.items,1,0.3)
end)
task.wait(0.75)
task.wait(dl and 0.2 or 1)
local du
task.spawn(function()
local dv=az.Callback
if type(dv)=="string"and dv~=""then
if not loadstring then
du="loadstring is not available"
return
end
local dw,dx=loadstring(dv)
if not dw then
du=dx
return
end
dv=dw
end
if type(dv)=="function"then
local dw,dx=pcall(dv,dk)
if not dw then
du=dx
end
end
end)
task.wait(0.3)
dq.spin:Cancel()
bI.release()
an(dq.items,0,0.25)
aj(bz,0.3,{BackgroundTransparency=1})
aj(bB,0.3,{Transparency=1})
task.wait(0.35)
if du then
bH("Script error",tostring(du):sub(1,80),"error",nil,5)
task.wait(5.5)
end
bw:Destroy()
end
ce.MouseButton1Click:Connect(function()
if not bu.ready or bu.closing or dd then
return
end
local dk=cd.Text:match("^%s*(.-)%s*$")
if dk==""then
bH("Empty key","Paste your key in the box first.","warn","key")
return
end
dj(dk)
end)
cV=function()
if bu.closing then
return
end
bu.closing=true
bu.ready=false
bG.dismissAll()
bE.play("Close")
bE.show(false)
bE.border(false)
ao(cS,O.muted)
aj(cR,0.15,{BackgroundTransparency=1})
if not aU then
df(0,0.3)
aj(bz,0.35,{BackgroundTransparency=1})
aj(bC,0.35,{GroupTransparency=1})
aj(bB,0.35,{Transparency=1})
aj(by,0.35,{ImageTransparency=1})
task.wait(0.4)
bw:Destroy()
return
end
df(0,0.2)
task.wait(0.2)
b8 .Visible=false
bK.Position=UDim2 .new(0.5,0,0.5,0)
aj(bK,0.4,{ImageTransparency=0})
aj(bB,0.5,{Transparency=0.55})
aj(bx,0.65,{Size=UDim2 .new(0,aF,0,aF)},Enum.EasingStyle.Quart,Enum.EasingDirection.InOut)
task.wait(0.7)
aj(bz,0.35,{BackgroundTransparency=1})
aj(bC,0.35,{GroupTransparency=1})
aj(bK,0.35,{ImageTransparency=1})
aj(bB,0.35,{Transparency=1})
aj(by,0.35,{ImageTransparency=1})
task.wait(0.4)
bw:Destroy()
end
cR.MouseButton1Click:Connect(function()
if not bu.ready or bu.closing then
return
end
task.spawn(cV)
end)
cR.MouseEnter:Connect(function()
if not bu.ready or bu.closing then
return
end
aj(cR,0.15,{BackgroundTransparency=0})
ao(cS,O.text)
end)
cR.MouseLeave:Connect(function()
if not bu.ready or bu.closing then
return
end
aj(cR,0.15,{BackgroundTransparency=1})
ao(cS,O.muted)
end)
cT.MouseEnter:Connect(function()
if not bu.ready or bu.closing then
return
end
aj(cT,0.15,{BackgroundTransparency=0})
ao(cU,O.text)
end)
cT.MouseLeave:Connect(function()
aj(cT,0.15,{BackgroundTransparency=1})
ao(cU,O.muted)
end)
local dk=0.8
local dl=false
local function dm(dn)
if not bu.ready or bu.closing or dd or dl then
return
end
dl=true
bu.ready=false
bG.dismissAll()
ao(cU,O.muted)
aj(cT,0.15,{BackgroundTransparency=1})
df(0,0.25)
task.wait(0.25)
b8 .Visible=false
bL.Position=UDim2 .new(0.5,0,0.5,0)
bP:Play()
an(cW,1,0.25)
task.wait(0.4)
N=(dn and table.find(L,dn))or(N%#L+1)
local dp=L[N]
bE.play("Theme")
bE.show(false)
ap(dp,dk)
bE.setTheme(dp)
bE.show(true)
bn.theme=dp
bo()
task.wait(dk+0.3)
an(cW,0,0.25)
task.wait(0.25)
bP:Cancel()
b8 .Visible=true
df(1,0.35)
bE.typewriter(bE.greet)
bE.border(true)
bH("Theme: "..dp,"Theme applied.","info","moon")
task.wait(0.35)
bu.ready=true
dl=false
end
cT.MouseButton1Click:Connect(function()
task.spawn(dm)
end)
bE.switchTheme=dm
do
local dn=aa("CanvasGroup",{Name="ThemePicker",Size=UDim2 .new(1,0,1,0),BackgroundColor3="bg",BorderSizePixel=0,GroupTransparency=1,Visible=false,ZIndex=30},bz)
aa("UICorner",{CornerRadius=UDim.new(0,10)},dn)
aa("TextButton",{Size=UDim2 .new(1,0,1,0),BackgroundTransparency=1,Text=""},dn)
Y(ae(dn,"Choose a theme",18,12,220,22,15,"text"))
local dp=aa("TextButton",{Position=UDim2 .new(1,-38,0,11),Size=UDim2 .new(0,26,0,26),BackgroundColor3="card",BorderSizePixel=0,AutoButtonColor=false,Text="✕",TextSize=13,TextColor3="text",FontFace=r},dn)
af(dp,7,"stroke")
dp:FindFirstChildOfClass("UIStroke").ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local dq=aa("ScrollingFrame",{Position=UDim2 .new(0,14,0,46),Size=UDim2 .new(1,-24,1,-56),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=a(140,140,140),CanvasSize=UDim2 .new(0,0,0,math.ceil(#L/4)*46+8)},dn)
aa("UIPadding",{PaddingLeft=UDim.new(0,4),PaddingTop=UDim.new(0,4)},dq)
aa("UIGridLayout",{CellSize=UDim2 .new(0,100,0,38),CellPadding=UDim2 .new(0,8,0,8),SortOrder=Enum.SortOrder.LayoutOrder},dq)
local function dr(ds)
ck()
bE.pickerOpen=ds
bE.play(ds and"Open"or"Toggle")
if ds then
dn.Visible=true
end
aj(dn,0.25,{GroupTransparency=ds and 0 or 1})
if not ds then
task.delay(0.27,function()
if not bE.pickerOpen then
dn.Visible=false
end
end)
end
end
for ds,dt in ipairs(L)do
local du=M[dt]
local dv=p.fx[dt]
local dw=aa("TextButton",{Name=dt,LayoutOrder=ds<=#L-#p.order and 100+ds or ds,BackgroundColor3=du.bg,BorderSizePixel=0,AutoButtonColor=false,Text=(dv and(dv.glyphs[1].." ")or"")..dt,TextSize=12,TextColor3=du.text,TextTruncate=Enum.TextTruncate.AtEnd,FontFace=r},dq)
aa("UICorner",{CornerRadius=UDim.new(0,8)},dw)
aa("UIStroke",{Thickness=1.5,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=du.accent},dw)
local dx=aa("UIScale",{Scale=1},dw)
dw.MouseEnter:Connect(function()
bE.play("Hover")
aj(dx,0.15,{Scale=1.05})
end)
dw.MouseLeave:Connect(function()
aj(dx,0.15,{Scale=1})
end)
dw.MouseButton1Click:Connect(function()
if not bE.pickerOpen then
return
end
dr(false)
task.spawn(dm,dt)
end)
end
bE.paletteBtn.MouseButton1Click:Connect(function()
if bu.ready and not bu.closing and not dd then
dr(true)
end
end)
dp.MouseButton1Click:Connect(function()
dr(false)
end)
end
bE.muteBtn.MouseButton1Click:Connect(function()
if not bu.ready or bu.closing then
return
end
bE.sounds.enabled=not bE.sounds.enabled
bE.muteBtn.Text=bE.sounds.enabled and"🔊"or"🔇"
bn.muted=not bE.sounds.enabled
bo()
bE.play("Toggle")
end)
do
bE.button(ce,{scale=1.06,ripple=true})
bE.shine(ce)
bE.button(cf,{scale=1.06,ripple=true,wiggle=ch})
bE.button(ci,{ripple=true})
bE.button(cR,{scale=1.18})
bE.button(cT,{scale=1.18,wiggle=cU})
bE.button(bE.paletteBtn,{scale=1.18,glow=true})
bE.button(bE.muteBtn,{scale=1.18,glow=true})
bE.button(cz,{ripple=true,glow=true})
bE.button(cD,{ripple=true,glow=true,wiggle=cD:FindFirstChildOfClass("Frame")})
bE.button(cN,{ripple=true,glow=true,wiggle=cO})
bE.button(cG,{})
bE.input(cd,cb)
bE.keyInput=cb
bE.shimmer(b_)
end
bE.setTheme(L[N])
bw.Parent=game:GetService("CoreGui")
local function dn()
if bv then
return
end
local dp=bw.AbsoluteSize
bx.Position=UDim2 .new(0,math.floor(dp.X/2),0,math.floor(dp.Y/2))
end
dn()
bw:GetPropertyChangedSignal("AbsoluteSize"):Connect(dn)
task.spawn(function()
bE.play("Open")
if aU then
bE.show(true)
bx.Size=UDim2 .new(0,aF-20,0,aF-20)
aj(bx,0.6,{Size=UDim2 .new(0,aF,0,aF)},Enum.EasingStyle.Quint)
aj(bz,0.5,{BackgroundTransparency=0})
aj(bC,0.5,{GroupTransparency=0})
aj(bK,0.5,{ImageTransparency=0})
if aI then
aj(bB,0.5,{Transparency=0.55})
end
aj(by,0.5,{ImageTransparency=0.6})
task.wait(aH)
aj(bB,0.7,{Transparency=1})
aj(bx,0.85,{Size=UDim2 .new(0,w,0,x)},Enum.EasingStyle.Quint)
aj(bK,0.7,{Position=UDim2 .new(0.5,0,0.5,-20)},Enum.EasingStyle.Quint)
task.wait(0.35)
bP:Play()
an(cW,1,0.4)
task.wait(aG)
an(cW,0,0.3)
aj(bK,0.3,{ImageTransparency=1})
task.wait(0.2)
bP:Cancel()
else
bx.Size=UDim2 .new(0,w,0,x)
task.wait(aG)
aj(bz,0.5,{BackgroundTransparency=0})
aj(bC,0.5,{GroupTransparency=0})
aj(by,0.5,{ImageTransparency=0.6})
task.wait(0.25)
end
while not aE do
task.wait()
end
b8 .Visible=true
bE.show(true)
bE.border(true)
df(1,0.45)
bE.typewriter(b_,0.07)
bE.typewriter(ca)
bE.typewriter(bE.greet)
task.wait(0.3)
bu.ready=true
if bj and not dd then
cd.Text=bj
task.wait(0.15)
dj(bj,true)
end
end)
local dp={}
function dp:SetGetkeyTitle(dr)
aq.SetGetkeyTitle(dr)
return self
end
function dp:SetGetkeyIcon(dr)
aq.SetGetkeyIcon(dr)
return self
end
function dp:SetNotifStyle(dr)
aq.SetNotifStyle(dr)
return self
end
dp.NotifStyle=dp.SetNotifStyle
function dp:GetMethod(dr)
aq.GetMethod(dr)
return self
end
function dp:SetUIFont(dr)
aq.SetUIFont(dr)
return self
end
function dp:SetTitleFont(dr)
aq.SetTitleFont(dr)
return self
end
function dp:SetTheme(dr)
task.spawn(function()
while bw.Parent and not bu.closing and not bu.ready do
task.wait(0.1)
end
if M[dr]and bw.Parent then
bE.switchTheme(dr)
end
end)
return self
end
function dp:SetSoundEnabled(dr)
bE.sounds.enabled=dr==true
bE.muteBtn.Text=bE.sounds.enabled and"🔊"or"🔇"
return self
end
function dp:SetVolume(dr)
bE.sounds.volume=math.clamp(tonumber(dr)or 0.5,0,1)
return self
end
dp.Gui=bw
return setmetatable(dp,{__index=function(dq,dr)
local ds=bw[dr]
if type(ds)=="function"then
return function(dt,...)
return ds(bw,...)
end
end
return ds
end,__newindex=function(dq,dr,ds)
bw[dr]=ds
end})
end
return aq
end
b["images/images"]=function()
local e={FONT="rbxassetid://12187365364",KEY="rbxassetid://96510194465420",SUBMIT="rbxassetid://113692007244654",LINK="rbxassetid://114238209622913",DISCORD="rbxassetid://127255077587058",GLOW="rbxassetid://8992230677",LOGO="rbxassetid://135012855003966",CLOSE_ICON="rbxassetid://110786993356448",MOON_ICON="rbxassetid://83380517901735",SHADOW="rbxassetid://6014261993",GAME_PLACEHOLDER="rbxassetid://74584987850498"}
return e
end
b["utilities/jnkie"]=function()
local e="https://jnkie.com/sdk/library.lua"
local f={}
f.__index=f
local function g(h)
if not loadstring then
return nil,"loadstring is not available"
end
local i,j=pcall(function()
return game:HttpGet(h)
end)
if not i then
return nil,tostring(j)
end
local k,l=loadstring(j)
if not k then
return nil,tostring(l)
end
local m,n=pcall(k)
if not m then
return nil,tostring(n)
end
return n
end
function f.new(h)
h=h or{}
local self=setmetatable({},f)
self.__isJnkieInstance=true
self.service=h.Service or h.service
self.identifier=h.Identifier or h.identifier
self.provider=h.Provider or h.provider or"Mixed"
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
function f:_client()
if self.client then
return self.client
end
local i,j=g(e)
if not i then
self.loadError=j
warn("[Jnkie] failed to load SDK: "..tostring(j))
return nil
end
i.service=self.service
i.identifier=self.identifier
i.provider=self.provider
self.client=i
return i
end
local function h(i)
if type(i)~="table"then
return false
end
if i.valid==true or i.success==true then
return true
end
if i.message=="KEY_VALID"or i.message=="KEYLESS"then
return true
end
return false
end
function f:CheckKey(j)
local k=self:_client()
if not k then
return{valid=false,error=self.loadError or"SDK_LOAD_FAILED"}
end
local l,m=pcall(k.check_key,j)
if not l then
return{valid=false,error=tostring(m)}
end
if type(m)~="table"then
return{valid=false,error="UNEXPECTED_RESPONSE: "..tostring(m)}
end
m.valid=h(m)
return m
end
function f:GetKeyLink()
local j=self:_client()
if not j then
return nil,self.loadError or"SDK_LOAD_FAILED"
end
local k,l,m=pcall(j.get_key_link)
if not k then
return nil,tostring(l)
end
return l,m
end
function f:Validator()
local j=self
local k=setmetatable({__isJnkie=true,__instance=j},{__call=function(k,l)
local m=j:CheckKey(l)
local n=m and(m.error or m.message)
return m and m.valid==true,n
end})
return k
end
return f
end
b["utilities/panda"]=function()
local e="https://secure.pandauth.com/pv4/lib"
local f={INVALID_KEY="key is invalid or expired.",RATE_LIMITED="you are being rate limited, please wait a moment and try again.",NETWORK="network error, please try again.",NO_SERVICE="Panda ServiceId is missing or invalid.",NO_KEY="key is empty.",NO_HTTP="your executor doesn't support HTTP requests.",IDENTITY="couldn't verify the Panda server identity, please try again later.",PROTOCOL="Panda protocol error, please try again later."}
local g={}
g.__index=g
function g.new(h)
h=h or{}
local self=setmetatable({},g)
local j=h.ServiceId or h.Service or h.serviceId
self.serviceId=j~=nil and tostring(j)or""
self.debug=h.Debug==true
self.lib=nil
self.loading=false
if self.serviceId==""then
warn("[Panda] ServiceId is missing — check your Panda dashboard")
end
return self
end
function g:_load()
while self.loading do
task.wait(0.1)
end
if self.lib then
return self.lib
end
if self.serviceId==""then
return nil,f.NO_SERVICE
end
self.loading=true
local i,j
local k,l=pcall(function()
return game:HttpGet(e)
end)
if not k or type(l)~="string"or l==""then
j="couldn't download the Panda library."
elseif not loadstring then
j="loadstring is not available."
else
local m,n=loadstring(l)
if not m then
j="couldn't load the Panda library: "..tostring(n)
else
local o,p=pcall(m)
if o and type(p)=="table"and type(p.configure)=="function"then
local q,r=pcall(p.configure,{serviceId=self.serviceId,debug=self.debug,kickOnDetect=false})
if q then
i=p
else
j="couldn't configure the Panda library: "..tostring(r)
end
else
j="Panda library failed to initialize."
end
end
end
self.loading=false
if i then
self.lib=i
return i
end
return nil,j
end
function g:CheckKey(i)
i=tostring(i or""):match("^%s*(.-)%s*$")
if i==""then
return false,f.NO_KEY
end
local j,k=self:_load()
if not j then
return false,k
end
if type(j.validateEx)=="function"then
local l,m,n=pcall(j.validateEx,i)
if not l then
return false,tostring(m)
end
if m==true then
return true
end
return false,f[n]or("Panda error: "..tostring(n))
end
local l,m=pcall(j.validate,i)
if not l then
return false,tostring(m)
end
if type(m)=="table"and m.success==true then
return true
end
local n=type(m)=="table"and(m.reason or m.error)or nil
return false,f[n]or tostring(n or"key is invalid.")
end
function g:GetKeyLink()
local i,j=self:_load()
if not i then
return nil,j
end
if type(i.getKeyUrl)~="function"then
return nil,"Panda library has no getKeyUrl."
end
local k,l=pcall(i.getKeyUrl)
if k and type(l)=="string"and l~=""then
return l
end
return nil,"Failed to get link."
end
return g
end
b["utilities/platoboost"]=function()
local e=game:GetService("HttpService")
local f=game:GetService("Players")
local g=(function()
local g=2^32;local h=g-1;local function i(j,k)local l,m=0,1;while j~=0 or k~=0 do local n,o=j%2,k%2;local p=(n+o)%2;l=l+p*m;j=math.floor(j/2)k=math.floor(k/2)m=m*2 end;return l%g end;local function j(k,l,m,...)local n;if l then k=k%g;l=l%g;n=i(k,l)if m then n=j(n,m,...)end;return n elseif k then return k%g else return 0 end end;local function k(l,m,n,...)local o;if m then l=l%g;m=m%g;o=(l+m-i(l,m))/2;if n then o=k(o,n,...)end;return o elseif l then return l%g else return h end end;local function l(m)return h-m end;local function m(n,o)if o<0 then return lshift(n,-o)end;return math.floor(n%2^32/2^o)end;local function n(o,p)if p>31 or p<-31 then return 0 end;return m(o%g,p)end;local function o(p,q)if q<0 then return n(p,-q)end;return p*2^q%2^32 end;local function p(q,r)q=q%g;r=r%32;local s=k(q,2^r-1)return n(q,r)+o(s,32-r)end;local q={0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2}local function r(s)return string.gsub(s,".",function(t)return string.format("%02x",string.byte(t))end)end;local function s(t,u)local v=""for w=1,u do local x=t%256;v=string.char(x)..v;t=(t-x)/256 end;return v end;local function t(u,v)local w=0;for x=v,v+3 do w=w*256+string.byte(u,x)end;return w end;local function u(v,w)local x=64-(w+9)%64;w=s(8*w,8)v=v.."\128"..string.rep("\0",x)..w;assert(#v%64==0)return v end;local function v(w)w[1]=0x6a09e667;w[2]=0xbb67ae85;w[3]=0x3c6ef372;w[4]=0xa54ff53a;w[5]=0x510e527f;w[6]=0x9b05688c;w[7]=0x1f83d9ab;w[8]=0x5be0cd19;return w end;local function w(x,y,z)local A={}for B=1,16 do A[B]=t(x,y+(B-1)*4)end;for B=17,64 do local C=A[B-15]local D=j(p(C,7),p(C,18),n(C,3))C=A[B-2]A[B]=(A[B-16]+D+A[B-7]+j(p(C,17),p(C,19),n(C,10)))%g end;local B,C,D,E,F,G,H,I=z[1],z[2],z[3],z[4],z[5],z[6],z[7],z[8]for J=1,64 do local K=j(p(B,2),p(B,13),p(B,22))local L=j(k(B,C),k(B,D),k(C,D))local M=(K+L)%g;local N=j(p(F,6),p(F,11),p(F,25))local O=j(k(F,G),k(l(F),H))local P=(I+N+O+q[J]+A[J])%g;I=H;H=G;G=F;F=(E+P)%g;E=D;D=C;C=B;B=(P+M)%g end;z[1]=(z[1]+B)%g;z[2]=(z[2]+C)%g;z[3]=(z[3]+D)%g;z[4]=(z[4]+E)%g;z[5]=(z[5]+F)%g;z[6]=(z[6]+G)%g;z[7]=(z[7]+H)%g;z[8]=(z[8]+I)%g end;local function x(y)y=u(y,#y)local z=v({})for A=1,#y,64 do w(y,A,z)end;return r(s(z[1],4)..s(z[2],4)..s(z[3],4)..s(z[4],4)..s(z[5],4)..s(z[6],4)..s(z[7],4)..s(z[8],4))end;
return x
end)()
local h={}
h.__index=h
local i={"https://api.platoboost.app","https://api.platoboost.com","https://api.platoboost.net"}
local j=10*60
local k="you are being rate limited, please wait 20 seconds and try again."
local l="server returned an invalid status code, please try again later."
local m={["Content-Type"]="application/json"}
local n=Random.new()
local function o()
return request or http_request or(syn and syn.request)or(http and http.request)
end
local function p()
if gethwid then
local q,r=pcall(gethwid)
if q and r~=nil and tostring(r)~=""then
return tostring(r)
end
end
local q=f.LocalPlayer
return tostring(q and q.UserId or 0)
end
local function q()
local r=table.create(16)
for s=1,16 do
r[s]=string.char(n:NextInteger(97,122))
end
return table.concat(r)
end
local function r(s)
local t,u=pcall(e.JSONDecode,e,s)
if t and type(u)=="table"then
return u
end
return nil
end
function h.new(s)
s=s or{}
local self=setmetatable({},h)
self.__isPlatoboostInstance=true
local u=s.ServiceId or s.Service or s.service
self.service=tonumber(u)or u
self.secret=s.Secret or s.secret
local v=s.UseNonce
if v==nil then
v=s.useNonce
end
self.useNonce=v~=false
local w=s.Host or s.host
if type(w)=="string"and w~=""then
w=w:gsub("/+$","")
if not w:match("^https?://")then
w="https://"..w
end
self.host=w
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
function h:_host()
if self.host then
return self.host
end
local t=o()
if t then
for u,v in ipairs(i)do
local w,x=pcall(t,{Url=v.."/public/connectivity",Method="GET"})
if w and type(x)=="table"and(x.StatusCode==200 or x.StatusCode==429)then
self.host=v
return self.host
end
end
end
self.host=i[1]
return self.host
end
function h:_identifier()
if not self.identifier then
self.identifier=g(p())
end
return self.identifier
end
function h:_send(t)
local u=o()
if not u then
return nil,"your executor doesn't support HTTP requests."
end
local v,w=pcall(u,t)
if not v then
return nil,tostring(w)
end
if type(w)~="table"then
return nil,"invalid response from server."
end
return w
end
function h:GetKeyLink()
if self.cachedLink and self.cachedTime+j>os.time()then
return self.cachedLink
end
if self.service==nil or self.service==""then
return nil,"Platoboost ServiceId is missing."
end
local t,u=self:_send({Url=self:_host().."/public/start",Method="POST",Body=e:JSONEncode({service=self.service,identifier=self:_identifier()}),Headers=m})
if not t then
return nil,u
end
if t.StatusCode==200 then
local v=r(t.Body)
if v then
if v.success==true and type(v.data)=="table"and v.data.url then
self.cachedLink=v.data.url
self.cachedTime=os.time()
return self.cachedLink
end
return nil,tostring(v.message or"Failed to get link.")
end
elseif t.StatusCode==429 then
return nil,k
end
return nil,"Failed to get link."
end
function h:_integrityOk(t,u)
if not self.useNonce then
return true
end
return t.hash==g("true".."-"..u.."-"..tostring(self.secret))
end
function h:_redeem(t)
local u=q()
local v={identifier=self:_identifier(),key=t}
if self.useNonce then
v.nonce=u
end
local w,x=self:_send({Url=self:_host().."/public/redeem/"..tostring(self.service),Method="POST",Body=e:JSONEncode(v),Headers=m})
if not w then
return false,x
end
if w.StatusCode==429 then
return false,k
end
if w.StatusCode~=200 then
return false,l
end
local y=r(w.Body)
if not y then
return false,"invalid response from server."
end
if y.success~=true then
local z=tostring(y.message or"request failed.")
if z:sub(1,27)=="unique constraint violation"then
return false,"you already have an active key, please wait for it to expire before redeeming it."
end
return false,z
end
local z=type(y.data)=="table"and y.data or{}
if z.valid~=true then
return false,"key is invalid."
end
if not self:_integrityOk(z,u)then
return false,"failed to verify integrity."
end
return true
end
function h:_verify(t)
local u=q()
local v=self:_host()
.."/public/whitelist/"
..tostring(self.service)
.."?identifier="
..self:_identifier()
.."&key="
..e:UrlEncode(t)
if self.useNonce then
v=v.."&nonce="..u
end
local w,x=self:_send({Url=v,Method="GET"})
if not w then
return false,x
end
if w.StatusCode==429 then
return false,k
end
if w.StatusCode~=200 then
return false,l
end
local y=r(w.Body)
if not y then
return false,"invalid response from server."
end
if y.success~=true then
return false,tostring(y.message or"request failed.")
end
local z=type(y.data)=="table"and y.data or{}
if z.valid==true then
if not self:_integrityOk(z,u)then
return false,"failed to verify integrity."
end
return true
end
if t:sub(1,4)=="KEY_"then
return self:_redeem(t)
end
return false,"key is invalid."
end
function h:CheckKey(t)
t=tostring(t or""):match("^%s*(.-)%s*$")
if t==""then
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
local u,v,w=pcall(self._verify,self,t)
self.requestSending=false
if not u then
return false,tostring(v)
end
return v==true,w
end
function h:Validator()
local t=self
return setmetatable({__isPlatoboost=true,__instance=t},{__call=function(u,v)
return t:CheckKey(v)
end})
end
return h
end
b["components/fx/themes"]=function()
local e=a
local function f(g,h,i,j,k,l,m,n,o,p,q,r)
return{bg=g,input=h,card=i,stroke=j,btn2=k,btn2Hover=l,text=m,muted=n,accent=o,warn=e(255,200,110),success=e(125,220,145),error=e(255,115,115),submitBg=p,submitText=q,glowBase=o,glowFrom=o,glowTo=p,confetti=r}
end
local g=e(255,255,255)
local h={}
h.order={"Christmas","Snow","Thanksgiving","Halloween","NewYear","Valentine","Easter","Sakura","Summer","Autumn","Ocean","Galaxy","Neon","Matrix","Sunset","Gold"}
h.themes={Christmas=f(e(14,32,22),e(10,25,17),e(22,45,31),e(52,86,62),e(32,58,42),e(44,76,56),e(250,246,236),e(160,190,168),e(255,82,82),e(190,30,45),g,{e(230,50,60),e(60,190,100),g,e(255,214,90),e(150,20,35)}),Snow=f(e(22,36,56),e(17,29,47),e(31,48,72),e(62,90,124),e(42,64,92),e(56,82,114),e(240,248,255),e(160,188,214),e(170,225,255),e(120,190,240),e(10,30,50),{g,e(200,232,255),e(140,200,255),e(225,240,255),e(100,160,220)}),Thanksgiving=f(e(38,22,12),e(30,17,9),e(52,31,17),e(94,59,33),e(68,42,23),e(88,55,30),e(255,240,220),e(204,168,132),e(245,158,66),e(184,90,28),g,{e(245,158,66),e(200,70,30),e(255,205,90),e(140,90,40),e(160,40,30)}),Halloween=f(e(18,10,26),e(13,7,20),e(30,17,42),e(62,38,84),e(42,25,58),e(58,35,78),e(245,235,255),e(160,135,185),e(255,138,28),e(230,108,8),e(25,10,4),{e(255,138,28),e(150,70,220),e(110,230,80),g,e(60,30,80)}),NewYear=f(e(9,10,24),e(6,7,18),e(18,20,42),e(54,50,82),e(30,31,60),e(44,45,82),e(255,248,225),e(168,162,190),e(255,207,80),e(228,176,48),e(30,20,0),{e(255,207,80),e(255,90,160),e(80,210,255),g,e(150,110,255)}),Valentine=f(e(46,12,28),e(37,9,22),e(62,18,39),e(108,40,70),e(80,26,51),e(102,36,66),e(255,236,243),e(220,158,184),e(255,105,150),e(224,52,108),g,{e(255,105,150),e(255,180,205),g,e(224,52,108),e(255,60,90)}),Easter=f(e(250,244,255),e(239,231,248),e(243,236,251),e(213,197,232),e(232,221,246),e(219,204,240),e(60,42,82),e(126,108,148),e(150,92,214),e(150,92,214),g,{e(255,160,190),e(150,215,180),e(255,214,110),e(150,190,255),e(190,140,240)}),Sakura=f(e(52,28,40),e(42,22,32),e(68,38,53),e(112,68,90),e(86,50,68),e(106,64,85),e(255,240,245),e(214,170,190),e(255,170,200),e(246,136,178),e(52,14,30),{e(255,170,200),e(255,215,228),g,e(246,136,178),e(170,220,150)}),Summer=f(e(8,54,70),e(6,45,59),e(13,70,89),e(36,112,134),e(19,86,108),e(28,104,128),e(255,250,232),e(160,208,218),e(255,205,66),e(255,150,50),e(46,20,0),{e(255,205,66),e(255,150,50),e(70,220,220),g,e(255,95,120)}),Autumn=f(e(34,26,18),e(27,20,13),e(47,36,24),e(86,68,44),e(62,48,31),e(80,62,40),e(250,238,218),e(188,168,136),e(222,130,56),e(150,72,32),g,{e(222,130,56),e(190,60,40),e(230,190,70),e(120,130,50),e(150,72,32)}),Ocean=f(e(5,24,44),e(3,18,35),e(9,36,62),e(24,70,108),e(13,48,80),e(19,64,104),e(230,248,255),e(130,180,206),e(60,214,226),e(18,140,170),g,{e(60,214,226),e(140,240,235),g,e(50,130,220),e(255,170,120)}),Galaxy=f(e(12,8,28),e(9,6,22),e(22,15,46),e(52,38,96),e(32,23,66),e(46,34,90),e(238,232,255),e(152,140,196),e(190,130,255),e(124,66,220),g,{e(190,130,255),e(100,180,255),e(255,120,220),g,e(124,66,220)}),Neon=f(e(8,8,14),e(5,5,10),e(16,16,28),e(44,44,78),e(24,24,42),e(36,36,62),e(240,255,255),e(136,148,180),e(0,255,224),e(255,40,170),g,{e(0,255,224),e(255,40,170),e(255,240,60),e(130,90,255),g}),Matrix=f(e(2,10,4),e(1,7,2),e(5,20,9),e(18,58,28),e(8,30,13),e(13,44,20),e(200,255,210),e(92,160,108),e(50,255,100),e(20,150,60),g,{e(50,255,100),e(150,255,175),e(20,150,60),g,e(10,90,40)}),Sunset=f(e(40,18,44),e(32,14,36),e(56,26,58),e(102,54,94),e(72,34,72),e(94,46,90),e(255,238,232),e(214,164,178),e(255,142,100),e(232,78,104),g,{e(255,142,100),e(232,78,104),e(255,206,110),e(170,80,190),g}),Gold=f(e(14,12,8),e(10,9,6),e(25,21,13),e(66,55,28),e(36,30,17),e(52,43,22),e(255,244,214),e(168,152,112),e(240,196,76),e(200,156,40),e(24,16,0),{e(240,196,76),e(255,232,150),e(200,156,40),g,e(140,104,20)})}
h.fx={Christmas={glyphs={"❄","❄","❄","•","🎄","🎁","⭐"},mode="fall",count=34,lights={e(255,60,60),e(70,220,100),e(255,214,70),e(80,170,255)},greet="Merry Christmas 🎄"},Snow={glyphs={"❄","❅","❆","•","•"},mode="fall",count=46,color=g,greet="Stay warm ⛄"},Thanksgiving={glyphs={"🍂","🍁","🍂","🍁","🦃","🌽","🥧"},mode="fall",count=22,greet="Happy Thanksgiving 🦃"},Halloween={glyphs={"🦇","👻","🎃","🕷","•"},mode="rise",count=20,lights={e(255,138,28),e(150,70,220)},greet="Happy Halloween 🎃"},NewYear={glyphs={"✨","•","✦","🎉"},mode="twinkle",count=28,color=e(255,214,110),fireworks=true,lights={e(255,214,80),g},greet="Happy New Year 🎆"},Valentine={glyphs={"❤","💖","💕","🌹"},mode="rise",count=24,color=e(255,105,150),greet="Happy Valentine's 💘"},Easter={glyphs={"🥚","🐰","🌷","🌼","🐣"},mode="fall",count=18,greet="Happy Easter 🐰"},Sakura={glyphs={"🌸","🌸","🌸","•"},mode="fall",count=28,color=e(255,190,212),greet="Hello Spring 🌸"},Summer={glyphs={"○","○","☀","🌴","🍉"},mode="rise",count=22,color=e(190,240,245),greet="Enjoy Summer ☀"},Autumn={glyphs={"🍂","🍁","🍃"},mode="fall",count=24,greet="Cozy Autumn 🍁"},Ocean={glyphs={"○","○","•","🐠","🐚"},mode="rise",count=26,color=e(150,230,240),greet="Dive In 🌊"},Galaxy={glyphs={"✦","✧","•","•","🪐"},mode="twinkle",count=44,color=e(220,200,255),shooting=true,greet="To The Stars 🚀"},Neon={glyphs={"■","▲","●","◆"},mode="rise",count=24,rainbow=true,greet="Welcome Back ⚡"},Matrix={glyphs={"0","1","ア","カ","サ","7","Z"},mode="matrix",count=46,color=e(50,255,100),greet="Wake up..."},Sunset={glyphs={"•","•","✦"},mode="rise",count=30,color=e(255,190,150),shooting=true,greet="Good Evening 🌇"},Gold={glyphs={"✦","✨","•"},mode="twinkle",count=30,color=e(255,220,120),greet="Welcome, VIP 👑"}}
h.default={glyphs={"•"},mode="rise",count=16,greet="Welcome Back"}
function h.seasonal()
local i=os.date("*t")
local j,k=i.month,i.day
if(j==12 and k>=29)or(j==1 and k<=6)then
return"NewYear"
elseif j==12 then
return"Christmas"
elseif j==1 then
return"Snow"
elseif j==2 then
return k<=15 and"Valentine"or"Snow"
elseif j==3 or j==5 then
return"Sakura"
elseif j==4 then
return"Easter"
elseif j<=8 then
return"Summer"
elseif j==9 then
return"Autumn"
elseif j==10 then
return"Halloween"
end
return"Thanksgiving"
end
return h
end
b["components/fx/sounds"]=function()
local e={}
local f="rbxasset://sounds/electronicpingshort.wav"
local g="rbxasset://sounds/clickfast.wav"
local h="rbxasset://sounds/switch.wav"
local i="rbxasset://sounds/button.wav"
local j={Hover={g,0.18,{{0,1.6}}},Click={i,0.6,{{0,1.15}}},Type={g,0.25,{{0,2.1}}},Toggle={h,0.6,{{0,1}}},Open={f,0.35,{{0,0.8},{0.09,1},{0.18,1.2}}},Close={f,0.35,{{0,1.1},{0.1,0.75}}},Notify={f,0.35,{{0,1.25}}},Warn={f,0.45,{{0,0.9},{0.14,0.9}}},Error={f,0.55,{{0,0.6},{0.13,0.45}}},Success={f,0.55,{{0,1},{0.1,1.26},{0.2,1.5},{0.32,2}}},Theme={f,0.4,{{0,1.5},{0.08,1.8}}},Firework={h,0.25,{{0,0.6}}}}
function e.new(k,l,m,n)
local self={enabled=l,volume=m}
local p={}
local function q(r,s,t)
if not self.enabled or not k.Parent then
return
end
pcall(function()
local u=Instance.new("Sound")
u.SoundId=r
u.Volume=s*self.volume
u.PlaybackSpeed=t
u.Parent=k
u:Play()
task.delay(3,function()
u:Destroy()
end)
end)
end
function self.play(r)
local s=j[r]
if not s then
return
end
local t=os.clock()
if p[r]and t-p[r]<0.05 then
return
end
p[r]=t
local u=n and n[r]
if u then
local v=tostring(u)
if v:match("^%d+$")then
v="rbxassetid://"..v
end
q(v,s[2],1)
return
end
for v,w in ipairs(s[3])do
if w[1]==0 then
q(s[1],s[2],w[2])
else
task.delay(w[1],q,s[1],s[2],w[2])
end
end
end
return self
end
return e
end
b["components/fx/particles"]=function()
local e={}
local f=math.random
local function g(h,i)
return h+(i-h)*f()
end
function e.new(h,i)
local self={}
local k={}
local l={}
local m={}
local n=nil
local o,p,q=0,2,1.5
local function r(s,t,u)
local v=Instance.new("TextLabel")
v.AnchorPoint=Vector2 .new(0.5,0.5)
v.Size=UDim2 .new(0,t+6,0,t+6)
v.BackgroundTransparency=1
v.BorderSizePixel=0
v.Font=Enum.Font.Gotham
v.Text=s
v.TextSize=t
v.TextColor3=u
v.Parent=h
return v
end
local function s(t,u,v,w)
local x=Instance.new("Frame")
x.AnchorPoint=Vector2 .new(0.5,0.5)
x.Position=UDim2 .new(t,0,0,u)
x.Size=UDim2 .new(0,v,0,v)
x.BackgroundColor3=w
x.BorderSizePixel=0
local y=Instance.new("UICorner")
y.CornerRadius=UDim.new(1,0)
y.Parent=x
x.Parent=h
return x
end
local function t(u,v)
local w=n.mode
u.x=f()
u.phase=f()*math.pi*2
if w=="fall"then
u.y=v and f()or-0.08
u.vy=g(0.07,0.2)
u.sway=g(0.005,0.035)
u.spin=g(-60,60)
elseif w=="rise"then
u.y=v and f()or 1.08
u.vy=-g(0.05,0.16)
u.sway=g(0.005,0.04)
u.spin=g(-25,25)
elseif w=="matrix"then
u.y=v and f()or-g(0.05,0.5)
u.vy=g(0.2,0.55)
u.sway=0
u.spin=0
else
u.y=f()
u.vy=g(-0.01,0.01)
u.sway=0.004
u.spin=g(-15,15)
end
end
function self.setSpec(u,v)
n=u
for w,x in ipairs(k)do
x.label:Destroy()
end
for w,x in ipairs(l)do
x.dot:Destroy()
end
for w in pairs(m)do
w:Destroy()
end
k,l,m={},{},{}
local w=math.floor(n.count*i)
for x=1,w do
local y=n.glyphs[(x-1)%#n.glyphs+1]
local z=f(9,18)
if y=="•"then
z=f(8,16)
end
local A=n.color or v[f(#v)]
local B={label=r(y,z,A),alpha=g(0.25,0.65)}
B.label.TextTransparency=B.alpha
t(B,true)
B.label.Position=UDim2 .new(B.x,0,B.y,0)
k[#k+1]=B
end
if n.lights then
local x=24
for y=1,x do
local z=n.lights[(y-1)%#n.lights+1]
local A=(y%4==0 or y%4==1)and 4 or 7
l[#l+1]={dot=s((y-0.5)/x,A,5,z),group=y%3}
end
end
end
local function u(v,w)
m[v]=true
task.delay(w,function()
if m[v]then
m[v]=nil
v:Destroy()
end
end)
end
function self.firework(v,w,x,y)
for z=1,18 do
local A=(z/18)*math.pi*2
local B=g(28,55)
local C=s(w,0,4,y)
C.Position=UDim2 .new(w,0,x,0)
v(C,0.8,{Position=UDim2 .new(w,math.cos(A)*B,x,math.sin(A)*B+10),BackgroundTransparency=1,Size=UDim2 .new(0,1,0,1)},Enum.EasingStyle.Quint)
u(C,0.85)
end
end
local function v(w,x)
local y,z=g(0.1,0.7),g(0.02,0.4)
local A=Instance.new("Frame")
A.AnchorPoint=Vector2 .new(0.5,0.5)
A.Position=UDim2 .new(y,0,z,0)
A.Size=UDim2 .new(0,36,0,2)
A.Rotation=25
A.BackgroundColor3=x
A.BorderSizePixel=0
local B=Instance.new("UIGradient")
B.Transparency=NumberSequence.new(1,0)
B.Parent=A
A.Parent=h
w(A,0.8,{Position=UDim2 .new(y+0.3,0,z+0.24,0),BackgroundTransparency=1})
u(A,0.85)
end
function self.step(w,x,y,z)
if not n then
return
end
o+=w
for A,B in ipairs(k)do
B.y+=B.vy*w
local C=B.label
C.Position=UDim2 .new(B.x+math.sin(o*1.3+B.phase)*B.sway,0,B.y,0)
if B.spin~=0 then
C.Rotation=math.sin(o*0.8+B.phase)*B.spin
end
if n.mode=="twinkle"then
C.TextTransparency=0.2+0.75*(0.5+0.5*math.sin(o*2.2+B.phase*3))
elseif n.mode=="matrix"and f()<w*3 then
C.Text=n.glyphs[f(#n.glyphs)]
end
if n.rainbow then
C.TextColor3=Color3 .fromHSV((o*0.12+B.phase/6.3)%1,0.8,1)
end
if B.y>1.1 or B.y<-0.6 or(n.mode=="rise"and B.y<-0.1)then
t(B,false)
end
end
local A=math.floor(o*2.5)%3
for B,C in ipairs(l)do
C.dot.BackgroundTransparency=(C.group==A)and 0 or 0.65
end
if n.shooting and o>=p then
p=o+g(1.8,4)
v(x,a(255,255,255))
end
if n.fireworks and o>=q then
q=o+g(1.1,2.4)
self.firework(x,g(0.1,0.9),g(0.12,0.55),y[f(#y)])
if z then
z()
end
end
end
return self
end
return e
end
b["components/fx/effects"]=function()
local e=game:GetService("RunService")
local f=game:GetService("UserInputService")
local g=d("components/fx/themes")
local h=d("components/fx/sounds")
local i=d("components/fx/particles")
local j={}
local k=a(255,255,255)
local function l(m)
return m.UserInputType==Enum.UserInputType.MouseButton1 or m.UserInputType==Enum.UserInputType.Touch
end
function j.new(m)
local n,o,p,q,r,s=m.root,m.canvas,m.tween,m.C,m.state,m.cfg
local t=m.asBool
local u={}
local v=t(s.Animations,true)
local w=t(s.Particles,true)
local x=math.clamp(tonumber(s.ParticleAmount)or 1,0,3)
local y=h.new(n,t(s.SoundEnabled,true)and s.Sounds~=false and not m.muted,math.clamp(tonumber(s.Volume)or 0.5,0,1),type(s.Sounds)=="table"and s.Sounds or nil)
u.sounds=y
u.play=y.play
local z=Instance.new("CanvasGroup")
z.Name="Particles"
z.Size=UDim2 .new(1,0,1,0)
z.BackgroundTransparency=1
z.BorderSizePixel=0
z.GroupTransparency=1
z.ZIndex=0
local A=Instance.new("UICorner")
A.CornerRadius=UDim.new(0,10)
A.Parent=z
z.Parent=o
local B=i.new(z,w and x or 0)
local C
if w and t(s.ScreenParticles,false)then
local D=Instance.new("Frame")
D.Name="ScreenParticles"
D.Size=UDim2 .new(1,0,1,0)
D.BackgroundTransparency=1
D.BorderSizePixel=0
D.ZIndex=0
D.Visible=false
D.Parent=n
C=i.new(D,x*1.4)
u.screen=D
end
local D=Instance.new("UIGradient")
D.Enabled=false
D.Parent=m.borderStroke
local E
local F=false
local G=g.default
local H=0
function u.setTheme(I)
G=g.fx[I]or g.default
local J=G
B.setSpec(J,q.confetti)
if C then
C.setSpec(J,q.confetti)
end
D.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,q.accent),ColorSequenceKeypoint.new(0.5,q.confetti[2]),ColorSequenceKeypoint.new(1,q.confetti[4])})
if E then
E.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,k),ColorSequenceKeypoint.new(0.4,k),ColorSequenceKeypoint.new(0.5,q.accent:Lerp(q.muted,0.35)),ColorSequenceKeypoint.new(0.6,k),ColorSequenceKeypoint.new(1,k)})
end
if u.greet then
u.greet.Text=J.greet
end
end
function u.show(I)
F=I
p(z,0.4,{GroupTransparency=I and 0 or 1})
if u.screen then
u.screen.Visible=I
end
end
function u.border(I)
if I then
D.Enabled=true
p(m.borderStroke,0.6,{Transparency=0.15,Color=k})
else
D.Enabled=false
m.borderStroke.Color=q.accent
end
end
local I=e.Heartbeat:Connect(function(I)
if not F then
return
end
I=math.min(I,0.1)
B.step(I,p,q.confetti,function()
u.play("Firework")
end)
if C then
C.step(I,p,q.confetti)
end
if v then
H=(H+I*70)%360
D.Rotation=H
if E then
E.Offset=Vector2 .new(((os.clock()*0.55)%2.6)-1.3,0)
end
if u.logo then
u.logo.Rotation=math.sin(os.clock()*1.6)*5
u.logo.Position=UDim2 .new(0,22,0,20+math.floor(math.sin(os.clock()*2.2)*2+0.5))
end
end
end)
n.Destroying:Connect(function()
I:Disconnect()
end)
function u.shimmer(J)
if not v then
return
end
E=Instance.new("UIGradient")
E.Parent=J
end
function u.typewriter(J,K)
if not v or not J then
return
end
local L=J.Text
local M=utf8 .len(L)or#L
J.MaxVisibleGraphemes=0
task.spawn(function()
for N=1,M do
if J.Parent==nil or J.Text~=L then
break
end
J.MaxVisibleGraphemes=N
if N%2==0 then
u.play("Type")
end
task.wait(K or 0.045)
end
J.MaxVisibleGraphemes=-1
end)
end
local function J(K,L)
local M=K:FindFirstChildOfClass("UIPadding")
local N=M and M.PaddingLeft.Offset or 0
local O=M and M.PaddingTop.Offset or 0
local P=K.AbsolutePosition
local Q=L.Position.X-P.X-N
local R=L.Position.Y-P.Y-O
local S=Instance.new("Frame")
S.Name="Ripple"
S.AnchorPoint=Vector2 .new(0.5,0.5)
S.Position=UDim2 .new(0,Q,0,R)
S.Size=UDim2 .new(0,0,0,0)
S.BackgroundColor3=q.text
S.BackgroundTransparency=0.7
S.BorderSizePixel=0
local T=Instance.new("UICorner")
T.CornerRadius=UDim.new(1,0)
T.Parent=S
S.Parent=K
local U=math.max(K.AbsoluteSize.X,K.AbsoluteSize.Y)*1.6
p(S,0.5,{Size=UDim2 .new(0,U,0,U),BackgroundTransparency=1})
task.delay(0.55,function()
S:Destroy()
end)
end
function u.button(K,L)
L=L or{}
local M
if L.scale and v then
local N,O,P=K.AnchorPoint,K.Position,K.Size
K.Position=UDim2 .new(O.X.Scale+(0.5-N.X)*P.X.Scale,O.X.Offset+math.floor((0.5-N.X)*P.X.Offset),O.Y.Scale+(0.5-N.Y)*P.Y.Scale,O.Y.Offset+math.floor((0.5-N.Y)*P.Y.Offset))
K.AnchorPoint=Vector2 .new(0.5,0.5)
M=Instance.new("UIScale")
M.Parent=K
end
if L.ripple and v then
K.ClipsDescendants=true
end
local N=false
local function O(P,Q)
if M then
p(M,Q,{Scale=P},Enum.EasingStyle.Back)
end
end
K.MouseEnter:Connect(function()
if not r.ready or r.closing then
return
end
N=true
if not L.silent then
u.play("Hover")
end
O(L.scale,0.2)
local P=L.glow and K:FindFirstChildOfClass("UIStroke")
if P then
p(P,0.2,{Color=q.accent})
end
if L.wiggle and v then
p(L.wiggle,0.1,{Rotation=-18})
task.delay(0.1,function()
p(L.wiggle,0.12,{Rotation=14})
task.delay(0.12,function()
p(L.wiggle,0.18,{Rotation=0},Enum.EasingStyle.Back)
end)
end)
end
end)
K.MouseLeave:Connect(function()
N=false
O(1,0.2)
local P=L.glow and K:FindFirstChildOfClass("UIStroke")
if P then
p(P,0.2,{Color=q.stroke})
end
end)
K.InputBegan:Connect(function(P)
if not l(P)or not r.ready or r.closing then
return
end
if not L.silent then
u.play("Click")
end
O(0.93,0.08)
if L.ripple and v then
J(K,P)
end
end)
K.InputEnded:Connect(function(P)
if l(P)then
O(N and L.scale or 1,0.25)
end
end)
end
function u.shine(K)
if not v then
return
end
local L=K:FindFirstChildOfClass("UIPadding")
local M=L and L.PaddingLeft.Offset or 0
K.ClipsDescendants=true
local N=Instance.new("Frame")
N.Name="Shine"
N.Size=UDim2 .new(0,28,2,0)
N.AnchorPoint=Vector2 .new(0.5,0.5)
N.Position=UDim2 .new(0,-M-40,0.5,0)
N.Rotation=20
N.BackgroundColor3=k
N.BackgroundTransparency=0.65
N.BorderSizePixel=0
local O=Instance.new("UIGradient")
O.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.5,0),NumberSequenceKeypoint.new(1,1)})
O.Parent=N
N.Parent=K
task.spawn(function()
while N.Parent and n.Parent do
task.wait(2.8)
if F and r.ready and not r.closing then
N.Visible=true
N.Position=UDim2 .new(0,-M-40,0.5,0)
p(N,0.7,{Position=UDim2 .new(1,40,0.5,0)},Enum.EasingStyle.Sine)
task.wait(0.75)
end
N.Visible=false
end
end)
N.Visible=false
end
function u.input(K,L)
K.Focused:Connect(function()
local M=L:FindFirstChildOfClass("UIStroke")
if M then
p(M,0.2,{Color=q.accent,Thickness=2})
end
u.play("Toggle")
end)
K.FocusLost:Connect(function()
local M=L:FindFirstChildOfClass("UIStroke")
if M then
p(M,0.2,{Color=q.stroke,Thickness=1})
end
end)
K:GetPropertyChangedSignal("Text"):Connect(function()
if f:GetFocusedTextBox()==K then
u.play("Type")
end
end)
end
local K=false
function u.shake(L)
if K or not v then
return
end
K=true
local M=L.Position
task.spawn(function()
for N,O in ipairs({-9,8,-6,5,-3,2,0})do
p(L,0.045,{Position=M+UDim2 .new(0,O,0,0)})
task.wait(0.05)
end
L.Position=M
K=false
end)
end
function u.celebrate(L)
u.play("Success")
if not v then
return
end
for M=1,20 do
local N=(M/20)*math.pi*2
local O=80+math.random()*100
local P=Instance.new("TextLabel")
P.AnchorPoint=Vector2 .new(0.5,0.5)
P.Position=UDim2 .new(0.5,0,0.5,-12)
P.Size=UDim2 .new(0,24,0,24)
P.BackgroundTransparency=1
P.Text=G.glyphs[(M-1)%#G.glyphs+1]
P.TextSize=math.random(12,20)
P.TextColor3=q.confetti[math.random(#q.confetti)]
P.ZIndex=4
P.Parent=L
p(P,1,{Position=UDim2 .new(0.5,math.cos(N)*O,0.5,-12+math.sin(N)*O*0.6),Rotation=math.random(-180,180)},Enum.EasingStyle.Quint)
task.delay(0.55,function()
p(P,0.5,{TextTransparency=1})
end)
task.delay(1.1,function()
P:Destroy()
end)
end
for M,N in ipairs({0.2,0.8,0.5})do
task.delay(M*0.18,function()
B.firework(p,N,0.25+(M%2)*0.12,q.confetti[M])
end)
end
end
return u
end
return j
end
b["variables"]=function()
return{Title="KOD",Description="Key System",Logo="rbxassetid://135012855003966",Theme="Auto",SaveTheme=true,Animations=true,Particles=true,ParticleAmount=1,ScreenParticles=false,SoundEnabled=true,Volume=0.5,Folder="KOD-HUB",getkey=true,Intro="true",startintro_size=80,squareintro_time=1.2,squarecontorn="true",Changelogocolor=true,Changeiconscolor=true,ChangeTheme=true,discord_link="",website_link="",Discord="true",Website="false",Informations="true",NotifStyle="1",SupportedGames={},Callback=function(e)
end}
end
local e={}
function e.new(f)
return d("components/window/ui").new(f)
end
local function f(g,h)
if g==e then
return h
end
return g
end
function e.SetGetkeyTitle(g,h)
d("components/window/ui").SetGetkeyTitle(f(g,h))
return e
end
function e.SetGetkeyIcon(g,h)
d("components/window/ui").SetGetkeyIcon(f(g,h))
return e
end
function e.SetNotifStyle(g,h)
d("components/window/ui").SetNotifStyle(f(g,h))
return e
end
e.NotifStyle=e.SetNotifStyle
function e.GetMethod(g,h)
return d("components/window/ui").GetMethod(f(g,h))
end
function e.SetUIFont(g,h)
d("components/window/ui").SetUIFont(f(g,h))
return e
end
function e.SetTitleFont(g,h)
d("components/window/ui").SetTitleFont(f(g,h))
return e
end
e.Jnkie=d("utilities/jnkie")
return e
