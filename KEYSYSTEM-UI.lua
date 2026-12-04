local a=Color3 .fromRGB
local b=UDim2 .new
local c={}
local d={}
local function e(f)
local g=d[f]
if g~=nil then
return g
end
local h=c[f]
if not h then
error("module not found: "..tostring(f))
end
local i=h()
d[f]=i
return i
end
c["components/window/notification"]=function()
local f=game:GetService("Lighting")
local g={}
local h={stripe="1",pill="2",island="3",ring="4",solid="5"}
function g.new(i)
local j=i.C
local k,l,m,n=i.make,i.frame,i.text,i.round
local o,p,q=i.tween,i.prep,i.fade
local r,s,t=i.root,i.cfg,i.images
local u,v=i.FONT,i.FONT_BOLD
local w=i.markBoldFont
local x=s.NOTIF_W
local y=s.NOTIF_TRANSPARENCY
local z=s.NOTIF_COLOR
local A=s.NOTIF_BLUR
local B=260
local C=28
local D=4
local E=a(255,255,255)
local F=a(11,11,11)
local G={key={t.KEY,18},submit={t.SUBMIT,18},link={t.LINK,18},discord={t.DISCORD,18},close={t.CLOSE_ICON,14},moon={t.MOON_ICON,14}}
local function H(I)
if I=="success"then
return j.success
elseif I=="warn"then
return j.warn
elseif I=="error"then
return j.error
end
return j.accent
end
local function I(J)
local K=0.299*J.R+0.587*J.G+0.114*J.B
return K>0.55 and F or E
end
local function J()
return z=="bg"and j.card or j.btn2
end
local K=k("Frame",{AnchorPoint=Vector2 .new(1,1),Position=b(1,-16,1,-8),Size=b(0,x,1,-16),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=20},r)
k("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Bottom,HorizontalAlignment=Enum.HorizontalAlignment.Right},K)
local L=k("Frame",{AnchorPoint=Vector2 .new(0.5,0),Position=b(0.5,0,0,12),Size=b(0,B,1,-24),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=20},r)
k("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Top,HorizontalAlignment=Enum.HorizontalAlignment.Center},L)
local M=0
local N={}
local O={effect=nil,users=0}
function O.to(P,Q)
if A<=0 then
return
end
if not O.effect then
local R,S=pcall(function()
local R=Instance.new("BlurEffect")
R.Name="AirflowBlur"
R.Size=0
R.Parent=f
return R
end)
if not R then
return
end
O.effect=S
end
o(O.effect,Q,{Size=P})
end
function O.acquire()
O.users+=1
O.to(A,0.35)
end
function O.release()
O.users=math.max(O.users-1,0)
if O.users==0 and O.effect then
O.to(0,0.5)
end
end
r.Destroying:Connect(function()
if O.effect then
O.effect:Destroy()
O.effect=nil
end
end)
local function P(Q,R,S)
return k("Frame",{LayoutOrder=M,Size=b(0,R,0,S+8),BackgroundTransparency=1,BorderSizePixel=0},Q)
end
local function Q(R,S,T,U)
S.BorderSizePixel=0
S.AutoButtonColor=false
S.ClipsDescendants=true
S.Text=""
local V=k("TextButton",S,R)
n(V,T,U)
local W=V:FindFirstChildOfClass("UIStroke")
if W then
W.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
W.Transparency=0.35
end
return V
end
local function R(S,T,U,V,W,X,Y,Z,aa)
local ab=m(S,T,U,V,W,X,Y,Z)
if aa then
w(ab)
end
ab.TextTruncate=Enum.TextTruncate.AtEnd
return ab
end
local function S(T,U,V,W)
return k("ImageLabel",{AnchorPoint=Vector2 .new(0.5,0.5),Position=b(0.5,0,0.5,0),Size=b(0,W,0,W),BackgroundTransparency=1,Image=U[1],ImageColor3=V},T)
end
local function T(U,V,W)
local X,Y=x,62
local Z=P(K,X,Y)
local aa=Q(Z,{Position=b(0,40,0,0),Size=b(0,X,0,Y),BackgroundColor3=j[z],BackgroundTransparency=y},10,j.stroke)
n(l(aa,8,10,3,Y-20,W,0),2)
R(aa,U,22,11,X-36,18,13,j.text,true)
R(aa,V,22,30,X-36,16,12,j.muted)
local ab=X-44
n(l(aa,22,Y-9,ab,2,W,0.8),1)
local ac=l(aa,22,Y-9,ab,2,W,0)
n(ac,1)
return{wrapper=Z,toast=aa,startPos=b(0,40,0,0),restPos=b(0,0,0,0),baseColor=j[z],hoverColor=J(),progress=function(ad)
o(ac,0.06,{Size=b(0,math.floor(ab*ad),0,2)},Enum.EasingStyle.Linear)
end}
end
local function U(V)
return(V:gsub("&","&amp;"):gsub("<","&lt;"):gsub(">","&gt;"))
end
local function V(W,X,Y,Z)
local aa=36
local ab=k("Frame",{LayoutOrder=M,Size=b(0,x,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,BorderSizePixel=0},K)
k("UIPadding",{PaddingBottom=UDim.new(0,8)},ab)
local ac=Q(ab,{AnchorPoint=Vector2 .new(1,0),Position=b(1,40,0,0),Size=b(0,0,0,0),AutomaticSize=Enum.AutomaticSize.XY,BackgroundColor3=j[z],BackgroundTransparency=y},aa/2,j.stroke)
k("UISizeConstraint",{MinSize=Vector2 .new(0,aa)},ac)
k("UIPadding",{PaddingLeft=UDim.new(0,6),PaddingRight=UDim.new(0,14),PaddingTop=UDim.new(0,6),PaddingBottom=UDim.new(0,6)},ac)
k("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,8)},ac)
local ad=k("Frame",{LayoutOrder=1,Size=b(0,24,0,24),BackgroundColor3=Y,BorderSizePixel=0},ac)
k("UICorner",{CornerRadius=UDim.new(1,0)},ad)
S(ad,Z,I(Y),math.min(Z[2],14))
local ae="<b>"..U(W).."</b>"
if X~=""then
ae=ae..'  <font color="#'..j.muted:ToHex()..'">'..U(X).."</font>"
end
local af=k("TextLabel",{LayoutOrder=2,Size=b(0,0,0,0),AutomaticSize=Enum.AutomaticSize.XY,BackgroundTransparency=1,BorderSizePixel=0,RichText=true,TextWrapped=true,Text=ae,TextSize=13,TextColor3=j.text,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,FontFace=u},ac)
k("UISizeConstraint",{MaxSize=Vector2 .new(x-52,math.huge)},af)
return{wrapper=ab,toast=ac,startPos=b(1,40,0,0),restPos=b(1,0,0,0),baseColor=j[z],hoverColor=J()}
end
local function W(X,Y,Z,aa)
local ab,ac=B,52
local ad=a(42,42,48)
local ae=P(L,ab,ac)
local af=Q(ae,{AnchorPoint=Vector2 .new(0.5,0),Position=b(0.5,0,0,-70),Size=b(0,ac,0,ac),BackgroundColor3=a(0,0,0),BackgroundTransparency=0.06},ac/2,ad)
local ag=l(af,10,10,32,32,Z,0)
k("UICorner",{CornerRadius=UDim.new(1,0)},ag)
S(ag,aa,I(Z),aa[2])
R(af,X,54,9,ab-70,16,13,a(244,244,245),true)
R(af,Y,54,27,ab-70,14,12,a(154,154,162))
return{wrapper=ae,toast=af,baseColor=a(0,0,0),hoverColor=a(22,22,26),enter=function(ah)
q(ah,1,0.25)
o(af,0.4,{Position=b(0.5,0,0,0)},Enum.EasingStyle.Quint)
task.delay(0.12,function()
o(af,0.5,{Size=b(0,ab,0,ac)},Enum.EasingStyle.Quint)
end)
end,leave=function(ah)
q(ah,0,0.25)
o(af,0.3,{Size=b(0,ac,0,ac)},Enum.EasingStyle.Quint,Enum.EasingDirection.In)
task.delay(0.15,function()
o(af,0.3,{Position=b(0.5,0,0,-70)},Enum.EasingStyle.Quint,Enum.EasingDirection.In)
end)
end}
end
local function X(Y,Z,aa,ab)
local ac,ad=x,60
local ae=P(K,ac,ad)
local af=Q(ae,{Position=b(0,40,0,0),Size=b(0,ac,0,ad),BackgroundColor3=j[z],BackgroundTransparency=y},10,j.stroke)
local ag=l(af,10,10,40,40)
local ah={}
for ai=0,C-1 do
local aj=(ai/C)*math.pi*2-math.pi/2
local ak=k("Frame",{AnchorPoint=Vector2 .new(0.5,0.5),Position=b(0.5+math.cos(aj)*0.425,0,0.5+math.sin(aj)*0.425,0),Size=b(0,3,0,3),BackgroundColor3=aa,BorderSizePixel=0},ag)
k("UICorner",{CornerRadius=UDim.new(1,0)},ak)
ah[#ah+1]=ak
end
S(ag,ab,i.tintIcons and aa or E,math.min(ab[2],18))
R(af,Y,62,11,ac-76,18,13,j.text,true)
R(af,Z,62,31,ac-76,16,12,j.muted)
local ai=C
return{wrapper=ae,toast=af,startPos=b(0,40,0,0),restPos=b(0,0,0,0),baseColor=j[z],hoverColor=J(),progress=function(aj)
local ak=math.ceil(aj*C)
if ak>=ai then
return
end
for al=ak+1,ai do
o(ah[al],0.15,{BackgroundTransparency=0.82})
end
ai=ak
end}
end
local function Y(Z,aa,ab,ac)
local ad,ae=x,58
local af=I(ab)
local ag=P(K,ad,ae)
local ah=Q(ag,{Position=b(0,40,0,0),Size=b(0,ad,0,ae),BackgroundColor3=ab,BackgroundTransparency=0.04},10,nil)
local ai=l(ah,14,(ae-22)/2,22,22)
S(ai,ac,af,math.min(ac[2]+4,22))
R(ah,Z,48,10,ad-62,18,13,af,true)
R(ah,aa,48,30,ad-62,16,12,af:Lerp(ab,0.35))
return{wrapper=ag,toast=ah,startPos=b(0,40,0,0),restPos=b(0,0,0,0),baseColor=ab,hoverColor=ab:Lerp(E,0.12)}
end
local Z={["1"]=T,["2"]=V,["3"]=W,["4"]=X,["5"]=Y}
local function aa()
local ab=i.getStyle and i.getStyle()or"1"
local ac=(tostring(ab):lower():gsub("%s+",""))
ac=h[ac]or ac
return Z[ac]and ac or"1"
end
local function ab()
return Z[aa()]
end
local function ac(ad,ae,af,ag,ah)
af=af or"info"
ah=ah or 3.5
ad=tostring(ad or"")
ae=tostring(ae or"")
local ai=H(af)
local aj=G[ag]or(af=="error"and G.close or G.key)
M+=1
O.acquire()
local ak=ab()(ad,ae,ai,aj)
local al,am=ak.wrapper,ak.toast
local an=p(am)
q(an,0)
local ao={}
local ap=false
function ao.dismiss()
if ap then
return
end
ap=true
O.release()
local aq=table.find(N,ao)
if aq then
table.remove(N,aq)
end
if ak.leave then
ak.leave(an)
else
q(an,0,0.25)
o(am,0.3,{Position=ak.startPos},Enum.EasingStyle.Quint,Enum.EasingDirection.In)
end
task.delay(0.28,function()
local ar=al.Size
local as=al.AbsoluteSize.Y
al.AutomaticSize=Enum.AutomaticSize.None
al.Size=b(ar.X.Scale,ar.X.Offset,0,as)
o(al,0.2,{Size=b(ar.X.Scale,ar.X.Offset,0,0)})
task.delay(0.22,function()
al:Destroy()
end)
end)
end
am.MouseButton1Click:Connect(ao.dismiss)
if ak.enter then
ak.enter(an)
else
q(an,1,0.3)
o(am,0.45,{Position=ak.restPos},Enum.EasingStyle.Quint)
end
local aq,ar=false,0
am.MouseEnter:Connect(function()
if ap then
return
end
aq=true
ar=os.clock()
o(am,0.15,{BackgroundColor3=ak.hoverColor})
end)
am.MouseLeave:Connect(function()
if ap then
return
end
aq=false
o(am,0.15,{BackgroundColor3=ak.baseColor})
end)
task.spawn(function()
local as=ah
local at=os.clock()
local au=at
while not ap do
task.wait(0.05)
local av=os.clock()
if not(aq and av-ar<8)then
as-=av-au
end
au=av
if ak.progress and av-at>0.35 then
ak.progress(math.clamp(as/ah,0,1))
end
if as<=0 then
ao.dismiss()
break
end
end
end)
table.insert(N,ao)
while#N>D do
N[1].dismiss()
end
return ao
end
local function ad()
for ae=#N,1,-1 do
N[ae].dismiss()
end
end
return{notify=ac,dismissAll=ad,styleKey=aa,blur=O}
end
return g
end
c["components/window/ui"]=function()
local f=game:GetService("TweenService")
local g=game:GetService("Players")
local h=game:GetService("HttpService")
local i=game:GetService("MarketplaceService")
local j=g.LocalPlayer
local k=e("images/images")
local l=e("components/window/notification")
local m=e("variables")
local n=e("utilities/jnkie")
local o=e("utilities/platoboost")
local p=e("utilities/panda")
local q=e("components/fx/themes")
local r=e("components/fx/effects")
local s=Font.new(k.FONT,Enum.FontWeight.Regular,Enum.FontStyle.Normal)
local t=Font.new(k.FONT,Enum.FontWeight.Bold,Enum.FontStyle.Normal)
local u=k.GLOW
local v=k.CLOSE_ICON
local w=k.MOON_ICON
local x,y=460,260
local z,A=300,70
local B=0.28
local C="bg"
local D=6
local E=1
local F=0.15
local G=a(255,255,255)
local H={tintIcons=true,tintLogo=true}
local function I(J,K)
if J==nil then
return K
end
if type(J)=="string"then
return J:lower()=="true"
end
return J==true
end
local function J(K)
if K==nil or K==""then
return nil
end
local L=tostring(K)
if L:match("^%d+$")then
return"rbxassetid://"..L
end
return L
end
local function K(L)
return H.tintIcons and L or G
end
local function L(M)
return H.tintLogo and M or G
end
local M={"Carmim","Plant","Plant-Dark","Dark","Light","Violet","Midnight","Amber","Indigo","Amethyst"}
local N={}
for O,P in pairs(q.themes)do
N[O]=P
end
for O,P in ipairs(q.order)do
table.insert(M,P)
end
local O=1
local P={}
local function Q(R)
for S,T in pairs(R)do
P[S]=T
end
end
local R={BackgroundColor3=true,TextColor3=true,ImageColor3=true,Color=true,PlaceholderColor3=true}
local S={}
local T={}
local U={}
local V={ui=nil,title=nil}
local function W(X)
if X.title and V.title then
local Y=V.title
if X.bold then
return Font.new(Y.Family,Enum.FontWeight.Bold,Y.Style)
end
return Y
end
if V.ui then
local Y=V.ui
if X.bold then
return Font.new(Y.Family,Enum.FontWeight.Bold,Y.Style)
end
return Y
end
return X.bold and t or s
end
local function X()
for Y,Z in ipairs(U)do
if Z.inst.Parent then
Z.inst.FontFace=W(Z)
end
end
end
local function Y(Z)
for aa,ab in ipairs(U)do
if ab.inst==Z then
ab.title=true
Z.FontFace=W(ab)
return
end
end
end
local function Z(aa)
for ab,ac in ipairs(U)do
if ac.inst==aa then
ac.bold=true
aa.FontFace=W(ac)
return
end
end
end
local function aa(ab)
if ab==nil then
return nil
end
if typeof(ab)=="Font"then
return ab
end
if type(ab)=="table"then
return Font.new(ab.Family or ab.family,ab.Weight or Enum.FontWeight.Regular,ab.Style or Enum.FontStyle.Normal)
end
local ac=tostring(ab)
local ad,ae=pcall(function()
return Enum.Font[ac]
end)
if ad and typeof(ae)=="EnumItem"then
return Font.fromEnum(ae)
end
local af=ac
if af:match("^%d+$")then
af="rbxassetid://"..af
end
return Font.new(af,Enum.FontWeight.Regular,Enum.FontStyle.Normal)
end
local function ab(ac,ad,ae)
local af=Instance.new(ac)
for ag,ah in pairs(ad)do
if type(ah)=="string"and R[ag]then
S[#S+1]={af,ag,ah}
af[ag]=P[ah]
elseif ag=="FontFace"and(ah==s or ah==t)then
U[#U+1]={inst=af,bold=(ah==t),title=false}
af[ag]=ah
else
af[ag]=ah
end
end
af.Parent=ae
return af
end
local function ac(ad,ae)
for af=#S,1,-1 do
local ag=S[af]
if ag[1]==ad and ag[2]==ae then
table.remove(S,af)
end
end
end
local function ad(ae,af,ag)
local ah=false
for ai,aj in ipairs(S)do
if aj[1]==ae and aj[2]==af then
aj[3]=ag
ah=true
break
end
end
if not ah then
S[#S+1]={ae,af,ag}
end
ae[af]=P[ag]
end
local function ae(af,ag,ah,ai,aj,ak,al)
return ab("Frame",{Position=b(0,ag,0,ah),Size=b(0,ai,0,aj),BackgroundColor3=ak or P.bg,BackgroundTransparency=al or 1,BorderSizePixel=0},af)
end
local function af(ag,ah,ai,aj,ak,al,am,an,ao)
return ab("TextLabel",{Position=b(0,ai,0,aj),Size=b(0,ak,0,al),BackgroundTransparency=1,BorderSizePixel=0,Text=ah,TextSize=am,TextColor3=an,TextXAlignment=ao or Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,FontFace=s},ag)
end
local function ag(ah,ai,aj)
ab("UICorner",{CornerRadius=UDim.new(0,ai)},ah)
if aj then
ab("UIStroke",{Thickness=1,ApplyStrokeMode=ah:IsA("TextButton")and Enum.ApplyStrokeMode.Border or Enum.ApplyStrokeMode.Contextual,Color=aj},ah)
end
end
local function ah(ai,aj,ak,al,am)
local an=ae(ai,aj,ak,16,16)
ab("ImageLabel",{Name="iconglow",Size=b(2,0,2,0),Position=b(0.5,0,0.5,0),AnchorPoint=Vector2 .new(0.5,0.5),BackgroundTransparency=1,Image=u,ImageColor3=al,ImageTransparency=0.9,ZIndex=0},an)
ab("ImageLabel",{Name="iconimage",Size=b(1,0,1,0),BackgroundTransparency=1,Image=am,ImageColor3=K(al)},an)
return an
end
local function ai(aj,ak,al,am,an,ao,ap)
local aq=ab("ImageLabel",{Size=b(0,ak,0,al),Position=b(0,am,0,an),AnchorPoint=Vector2 .new(0.5,0.5),BackgroundTransparency=1,Image=u,ImageColor3="glowBase",ImageTransparency=ao,ScaleType=Enum.ScaleType.Stretch},aj)
local ar=ab("UIGradient",{Rotation=ap,Color=ColorSequence.new(P.glowFrom,P.glowTo)},aq)
T[#T+1]=ar
return aq
end
local function aj(ak,al,am)
return ab("Frame",{AnchorPoint=Vector2 .new(0.5,0.5),Position=b(0.5,0,0.5,0),Size=b(0,al,0,am),BackgroundTransparency=1,BorderSizePixel=0},ak)
end
local function ak(al,am,an,ao,ap)
local aq=f:Create(al,TweenInfo.new(am,ao or Enum.EasingStyle.Quad,ap or Enum.EasingDirection.Out),an)
aq:Play()
return aq
end
local function al(am,an,ao,ap,aq)
local ar=ab("Frame",{AnchorPoint=Vector2 .new(0.5,0.5),Position=b(0.5,0,0.5,0),Size=b(0,an,0,an),BackgroundTransparency=1,BorderSizePixel=0},am)
ab("UICorner",{CornerRadius=UDim.new(1,0)},ar)
local as=ab("UIStroke",{Thickness=ao,Color=ap,Transparency=aq},ar)
return ar,as
end
local function am(an)
ab("UIGradient",{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.35,0),NumberSequenceKeypoint.new(0.7,1),NumberSequenceKeypoint.new(1,1)})},an)
end
local function an(ao)
local ap={}
local function aq(ar)
if ar:IsA("GuiObject")then
ap[#ap+1]={ar,"BackgroundTransparency",ar.BackgroundTransparency}
if ar:IsA("TextLabel")or ar:IsA("TextButton")or ar:IsA("TextBox")then
ap[#ap+1]={ar,"TextTransparency",ar.TextTransparency}
elseif ar:IsA("ImageLabel")or ar:IsA("ImageButton")then
ap[#ap+1]={ar,"ImageTransparency",ar.ImageTransparency}
end
elseif ar:IsA("UIStroke")then
ap[#ap+1]={ar,"Transparency",ar.Transparency}
end
end
aq(ao)
for ar,as in ipairs(ao:GetDescendants())do
aq(as)
end
return ap
end
local function ao(ap,aq,ar)
for as,at in ipairs(ap)do
local au,av,aw=at[1],at[2],at[3]
local ax=1-(1-aw)*aq
if ar and ar>0 then
ak(au,ar,{[av]=ax})
else
au[av]=ax
end
end
end
local function ap(aq,ar)
if H.tintIcons then
ak(aq,0.15,{ImageColor3=ar})
end
end
local function aq(ar,as)
local at=N[ar]
if not at then
return
end
local au,av=P.glowFrom,P.glowTo
Q(at)
local aw,ax=Enum.EasingStyle.Sine,Enum.EasingDirection.InOut
for ay=#S,1,-1 do
local az=S[ay]
local aA=az[1]
if aA.Parent==nil then
table.remove(S,ay)
else
ak(aA,as,{[az[2]]=P[az[3]]},aw,ax)
end
end
local ay,az=P.glowFrom,P.glowTo
local aA=Instance.new("NumberValue")
local aB=aA.Changed:Connect(function(aB)
local aC=ColorSequence.new(au:Lerp(ay,aB),av:Lerp(az,aB))
for aD,aE in ipairs(T)do
aE.Color=aC
end
end)
local aC=ak(aA,as,{Value=1},aw,ax)
aC.Completed:Connect(function()
aB:Disconnect()
aA:Destroy()
for aD,aE in ipairs(T)do
aE.Color=ColorSequence.new(ay,az)
end
end)
end
local ar={}
ar.Jnkie=n
local as={title=nil,icon=nil}
local at={}
local function au()
for av,aw in ipairs(at)do
aw()
end
end
local av={}
local aw=nil
function ar.GetMethod(ax)
ax=ax or{}
local ay={title=ax.Title~=nil and tostring(ax.Title)or nil,icon=ax.Icon,url=ax.URL,getKeyLink=ax.GetKeyLink or ax.getKeyLink,fields=ax}
table.insert(av,ay)
if not aw then
aw=1
end
au()
return#av
end
local function ax(ay)
local az=0.299*ay.R+0.587*ay.G+0.114*ay.B
return az>0.55 and a(11,11,11)or a(255,255,255)
end
local ay={style=nil}
function ar.SetNotifStyle(az)
ay.style=az~=nil and tostring(az)or nil
end
function ar.SetUIFont(az)
V.ui=aa(az)
X()
end
function ar.SetTitleFont(az)
V.title=aa(az)
X()
end
function ar.SetGetkeyTitle(az)
as.title=az~=nil and tostring(az)or nil
au()
end
function ar.SetGetkeyIcon(az)
as.icon=az
au()
end
function ar.new(az)
local aA={}
for aB,aC in pairs(m)do
aA[aB]=aC
end
for aB,aC in pairs(az or{})do
aA[aB]=aC
end
local aB=tostring(aA.Title)
local aC=tostring(aA.Description)
local aD=aA.Folder
local aE=J(aA.Logo)or k.LOGO
local aF=false
task.spawn(function()
pcall(function()
local aG={}
for aH,aI in pairs(k)do
if type(aI)=="string"then
table.insert(aG,aI)
end
end
table.insert(aG,aE)
game:GetService("ContentProvider"):PreloadAsync(aG)
end)
aF=true
end)
local aG=tonumber(aA.startintro_size)or 80
local aH=3
local aI=tonumber(aA.squareintro_time)or 1.2
local aJ=I(aA.squarecontorn,true)
H.tintLogo=I(aA.Changelogocolor,true)
H.tintIcons=I(aA.Changeiconscolor,true)
local aK=I(aA.getkey,true)
local aL=I(aA.ChangeTheme,true)
local aM=aA.Theme
if tostring(aM):lower()=="auto"then
aM=q.seasonal()
end
if not N[aM]then
aM="Amethyst"
end
local aN=tostring(aA.discord_link or"")
local aO=tostring(aA.website_link or"")
local aP=aN~=""
local aQ=aO~=""
local function aR(aS,...)
for aT,aU in ipairs({az or{},m})do
for aV,aW in ipairs({...})do
if aU[aW]~=nil then
return I(aU[aW],aS)
end
end
end
return aS
end
local aS=aR(true,"Discord","discord")
local aT=aR(aQ,"Website","website")
local aU=aR(true,"Informations","Information","informations","information")
local aV=aR(true,"Intro","intro")
local aW=aS and not aT and aP
local aX="1"
for aY,aZ in ipairs({az or{},m})do
local a0=aZ.NotifStyle
if a0==nil then
a0=aZ.notifstyle
end
if a0~=nil then
aX=tostring(a0)
break
end
end
local aY,aZ,a0="Not Configured","",""
if aP then
local a1=aN
if not a1:find("[/.]")then
a1="discord.gg/"..a1
end
aY=a1:gsub("^https?://","")
aZ=a1:match("^https?://")and a1 or("https://"..a1)
a0=(aY:gsub("[?#].*$","")):match("([^/]+)/*$")or aY
end
local a1,a2="Not Configured",""
if aQ then
a1=aO:gsub("^https?://","")
a2=aO:match("^https?://")and aO or("https://"..aO)
end
local a3=aA.KeySystem or{}
local a4=a3 .Key
local a5={platoboost=function(a5)
return o.new(a5)
end,panda=function(a5)
return p.new(a5)
end,jnkie=function(a5)
local a6=n.new(a5)
return{CheckKey=function(a7,a8)
local a9=a6:CheckKey(a8)
local a_=a9 and(a9 .error or a9 .message)
return a9~=nil and a9 .valid==true,a_
end,GetKeyLink=function()
return a6:GetKeyLink()
end}
end}
local function a6()
return request or http_request or(syn and syn.request)or(http and http.request)
end
a5 .custom=function(a7)
local a8=a7 .CheckKey or a7 .checkKey
if type(a8)~="function"then
error("KeySystem.API custom entry needs a CheckKey function")
end
local a9=a7 .GetKeyLink or a7 .getKeyLink
local function a_()
local ba={Request=a6()}
for bb,bc in pairs(a7)do
ba[bb]=bc
end
return ba
end
return{CheckKey=function(ba,bb)
local bc,bd=a8(bb,a_())
return bc==true,bd
end,GetKeyLink=(type(a9)=="function")and function()
return a9(a_())
end or nil}
end
a5 .pandaauth=a5 .panda
local a7=type(a3 .API)=="table"and a3 .API or{}
if a7 .Type~=nil or a7 .type~=nil then
a7={a7}
end
local a8={}
for a9,a_ in ipairs(a7)do
local ba=type(a_)=="table"and tostring(a_.Type or a_.type or""):lower()or""
local bb=a5[ba]
if bb then
local bc,bd=pcall(bb,a_)
if bc and bd then
table.insert(a8,bd)
else
warn("["..aB.."] KeySystem.API["..a9 .."] failed to load: "..tostring(bd))
end
else
warn("["..aB.."] KeySystem.API["..a9 .."] has an unknown Type: '"..ba.."'")
end
end
if a4==nil and#a8==0 then
a4={"key"}
end
local a9=tostring(a3 .URL or"")
local a_=I(a3 .SaveKey,false)
local ba={getKey=a9,website=a2,discord=aZ}
local function bb(bc)
if type(bc)=="function"then
return true
end
local bd=type(bc)=="table"and getmetatable(bc)
return bd~=nil and bd.__call~=nil
end
if type(a4)=="table"and a4 .__isJnkieInstance and not a4 .__isJnkie then
a4=a4:Validator()
end
local bc=type(a4)=="table"and a4 .__isJnkie and a4 .__instance or nil
local function bd(be)
local bf
if a4~=nil then
if bb(a4)then
local bg,bh=a4(be)
if bg then
return true
end
bf=bh
elseif type(a4)=="table"then
for bg,bh in ipairs(a4)do
if tostring(bh)==be then
return true
end
end
elseif tostring(a4)==be then
return true
end
end
for bg,bh in ipairs(a8)do
local bi,bj,bk=pcall(bh.CheckKey,bh,be)
if bi and bj then
return true
end
bf=(bi and bk)or(not bi and tostring(bj))or bf
end
return false,bf
end
local function be(bf)
if not isfile then
return false
end
local bg,bh=pcall(isfile,bf)
return bg and bh==true
end
local function bf(bg)
if not readfile then
return nil
end
local bh,bi=pcall(readfile,bg)
if bh and type(bi)=="string"then
return bi
end
return nil
end
local function bg(bh,bi)
if not writefile then
return false
end
if aD and aD~=""and isfolder and makefolder then
local bj,bk=pcall(isfolder,aD)
if bj and not bk then
pcall(makefolder,aD)
end
end
return pcall(writefile,bh,bi)==true
end
local function bh(bi)
local bj=bit32 and bit32 .bxor
local bk={}
for bl=1,4 do
local bm=(2166136261+bl*16777619)%4294967296
local bn=bi.."|"..bl
for bo=1,#bn do
local bp=bn:byte(bo)
bm=bj and bj(bm,bp)or((bm+bp)%4294967296)
bm=(bm*16777619)%4294967296
end
bk[bl]=string.format("%08x",bm)
end
return table.concat(bk)
end
local bi=bh(tostring(aD or"").."|"..aB)
local bj=(aD and aD~=""and(aD.."/"..bi))or bi
local bk=nil
if a_ and be(bj)then
local bl=bf(bj)
if bl then
bl=bl:match("^%s*(.-)%s*$")
if bl~=""then
bk=bl
end
end
end
local bl=I(aA.SaveTheme,true)
local bm=bh(tostring(aD or"").."|"..aB.."|prefs")
local bn=(aD and aD~=""and(aD.."/"..bm))or bm
local bo={}
if bl and be(bn)then
local bp,bq=pcall(function()
return h:JSONDecode(bf(bn))
end)
if bp and type(bq)=="table"then
bo=bq
end
end
if aL and bo.theme and N[bo.theme]then
aM=bo.theme
end
O=table.find(M,aM)or 1
Q(N[aM])
local function bp()
if not bl then
return
end
local bq,br=pcall(function()
return h:JSONEncode(bo)
end)
if bq then
bg(bn,br)
end
end
local bq=bh(tostring(aD or"").."|"..aB.."|stats")
local br=(aD and aD~=""and(aD.."/"..bq))or bq
local bs={valid=0,expired=0,last=0}
do
local bt=bf(br)
if bt then
local bu,bv=pcall(function()
return h:JSONDecode(bt)
end)
if bu and type(bv)=="table"then
bs.valid=tonumber(bv.valid)or 0
bs.expired=tonumber(bv.expired)or 0
bs.last=tonumber(bv.last)or 0
end
end
end
local function bt()
local bu,bv=pcall(function()
return h:JSONEncode(bs)
end)
if bu then
bg(br,bv)
end
end
local function bu(bv)
if not bv or bv<=0 then
return"Never"
end
local bw=os.time()-bv
if bw<60 then
return"Just now"
elseif bw<3600 then
return math.floor(bw/60).." min ago"
elseif bw<86400 then
return math.floor(bw/3600).." h ago"
else
return math.floor(bw/86400).." d ago"
end
end
local bv={ready=false,closing=false}
local bw=false
local bx=Instance.new("ScreenGui")
bx.Name="ophyn-ui-wow"
bx.Enabled=true
bx.DisplayOrder=999
bx.IgnoreGuiInset=true
bx.ResetOnSpawn=false
bx.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
bx.ClipToDeviceSafeArea=true
local by=ab("Frame",{Name="Frame",Size=b(0,aG,0,aG),Position=b(0.5,0,0.5,0),AnchorPoint=Vector2 .new(0.5,0.5),BackgroundTransparency=1,BorderSizePixel=0},bx)
local bz=ab("ImageLabel",{Size=b(1,50,1,50),Position=b(0,-25,0,-25),BackgroundTransparency=1,Image=k.SHADOW,ImageColor3=a(0,0,0),ImageTransparency=1,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(49,49,450,450)},by)
local bA=ab("Frame",{Size=b(1,0,1,0),BackgroundColor3="bg",BackgroundTransparency=1,BorderSizePixel=0,ClipsDescendants=true},by)
local bB=ab("UICorner",{CornerRadius=UDim.new(0,10)},bA)
local bC=ab("UIStroke",{Thickness=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color="accent",Transparency=1},bA)
local bD=ab("CanvasGroup",{Size=b(1,0,1,0),BackgroundTransparency=1,BorderSizePixel=0,GroupTransparency=1},bA)
ab("UICorner",{CornerRadius=UDim.new(0,10)},bD)
local bE=aj(bD,x,y)
ai(bE,380,140,230,266,0.86,270)
ai(bE,100,46,-8,252,0.75,90)
ai(bE,400,184,450,8,0.92,90)
ai(bE,70,138,5,-5,0.78,90)
bD.ZIndex=-1
local bF=r.new({root=bx,canvas=bA,borderStroke=bC,tween=ak,C=P,state=bv,asBool=I,cfg=aA,muted=bo.muted==true})
local bG={C=P,make=ab,frame=ae,text=af,round=ag,tween=ak,prep=an,fade=ao,images=k,FONT=s,FONT_BOLD=t,markBoldFont=Z,root=bx,canvas=bA,state=bv,tintIcons=H.tintIcons,getStyle=function()
return ay.style or aX
end,cfg={NOTIF_W=z,NOTIF_H=A,NOTIF_TRANSPARENCY=B,NOTIF_COLOR=C,NOTIF_BLUR=D}}
local bH=l.new(bG)
local function bI(bJ,bK,bL,bM,bN)
bF.play((bL=="error"and"Error")or(bL=="warn"and"Warn")or(bL=="success"and"Notify")or"Theme")
if(bJ=="Invalid key"or bJ=="Empty key")and bF.keyInput then
bF.shake(bF.keyInput)
end
return bH.notify(bJ,bK,bL,bM,bN)
end
local bJ=bH.blur
local bK=aj(bA,x,y)
local bL=ab("ImageLabel",{AnchorPoint=Vector2 .new(0.5,0.5),Position=b(0.5,0,0.5,0),Size=b(0,64,0,58),BackgroundTransparency=1,Image=aE,ImageColor3=L("accent"),ImageTransparency=1,ScaleType=Enum.ScaleType.Fit},bK)
local bM=ab("Frame",{AnchorPoint=Vector2 .new(0.5,0.5),Position=b(0.5,0,0.5,36),Size=b(0,36,0,36),BackgroundTransparency=1,BorderSizePixel=0},bK)
local bN=ab("Frame",{AnchorPoint=Vector2 .new(0.5,0.5),Position=b(0.5,0,0.5,0),Size=b(0,24,0,24),BackgroundTransparency=1,BorderSizePixel=0},bM)
ab("UICorner",{CornerRadius=UDim.new(1,0)},bN)
ab("UIStroke",{Thickness=2.5,Color="muted",Transparency=0.75},bN)
local bO=ab("Frame",{AnchorPoint=Vector2 .new(0.5,0.5),Position=b(0.5,0,0.5,0),Size=b(0,24,0,24),BackgroundTransparency=1,BorderSizePixel=0},bM)
ab("UICorner",{CornerRadius=UDim.new(1,0)},bO)
local bP=ab("UIStroke",{Thickness=2.5,Color="accent"},bO)
ab("UIGradient",{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.35,0),NumberSequenceKeypoint.new(0.7,1),NumberSequenceKeypoint.new(1,1)})},bP)
local bQ=f:Create(bO,TweenInfo.new(0.9,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,-1),{Rotation=360})
local bR=aj(bA,x,y)
bR.Visible=false
local bS=aj(bR,64,64)
bS.Position=b(0.5,0,0.5,-12)
local bT=ab("UIScale",{Scale=1},bS)
al(bS,56,3,"accent",0)
local bU,bV,bW=Vector2 .new(-12,0),Vector2 .new(-4,9),Vector2 .new(13,-9)
local function bX(bY,bZ)
local b0=bZ-bY
local b1=ab("Frame",{AnchorPoint=Vector2 .new(0.5,0.5),Position=b(0.5,bY.X,0.5,bY.Y),Size=b(0,0,0,3),Rotation=math.deg(math.atan2(b0 .Y,b0 .X)),BackgroundColor3="accent",BorderSizePixel=0,Visible=false},bS)
ab("UICorner",{CornerRadius=UDim.new(1,0)},b1)
return{frame=b1,a=bY,b=bZ,len=b0 .Magnitude}
end
local bY=bX(bU,bV)
local bZ=bX(bV,bW)
local b0=ae(bR,0,0,x,y)
b0 .ZIndex=3
local b1=af(bR,"Correct Key!",0,156,x,22,16,"text",Enum.TextXAlignment.Center)
Z(b1)
b1 .TextTransparency=1
local b2=an(bS)
ao(b2,0)
local b3=aj(bA,z,62)
b3 .Visible=false
local b4,b5="Loading Script..","Can take 1-2s..."
local function b6(b7,b8,b9,b_,ca,cb)
al(b7,b8,b9,ca,cb)
local cc,cd=al(b7,b8,b9,b_,0)
am(cd)
return f:Create(cc,TweenInfo.new(0.8,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,-1),{Rotation=360})
end
local function b7(b8,b9,b_,ca,cb,cc,cd,ce)
local cf=af(b3,cb,b8,b9,b_,ca,cc,cd)
if ce then
Z(cf)
end
return cf
end
local function b8(b9)
b3:ClearAllChildren()
local b_,ca=z,62
local cb={top=false,radius=10,bg=P[C],bgTransparency=B,border=P.stroke,borderTransparency=0.35}
local cc
if b9=="2"then
b_,ca=240,36
cb.radius=18
local cd=ae(b3,6,6,24,24)
cc=b6(cd,20,2,"accent","muted",0.75)
ab("TextLabel",{Position=b(0,38,0,0),Size=b(0,b_-52,0,ca),BackgroundTransparency=1,BorderSizePixel=0,RichText=true,Text="<b>Loading script..</b>  <font color=\"#"..P.muted:ToHex().."\">1-2s</font>",TextSize=13,TextColor3="text",TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,FontFace=s},b3)
elseif b9=="3"then
b_,ca=260,52
cb.top=true
cb.radius=26
cb.bg=a(0,0,0)
cb.bgTransparency=0.06
cb.border=a(42,42,48)
local cd=ae(b3,10,10,32,32,"accent",0.86)
ag(cd,16,"accent")
cd.UIStroke.Transparency=0.6
cc=b6(cd,16,2,"accent","muted",0.75)
b7(54,9,b_-70,16,b4,13,a(244,244,245),true)
b7(54,27,b_-70,14,b5,12,a(154,154,162))
elseif b9=="4"then
ca=60
local cd=ae(b3,10,10,40,40)
cc=b6(cd,34,3,"accent","muted",0.75)
b7(62,11,b_-76,18,b4,13,"text",true)
b7(62,31,b_-76,16,b5,12,"muted")
elseif b9=="5"then
ca=58
local cd=P.accent
local ce=ax(cd)
cb.bg=cd
cb.bgTransparency=0.04
cb.borderTransparency=1
local cf=ae(b3,14,(ca-22)/2,22,22)
cc=b6(cf,20,3,ce,ce,0.75)
b7(48,10,b_-62,18,b4,13,ce,true)
b7(48,30,b_-62,16,b5,12,ce:Lerp(cd,0.35))
else
ag(ae(b3,8,10,3,ca-20,"accent",0),2)
b7(22,11,b_-36,18,b4,13,"text",true)
b7(22,30,b_-36,16,b5,12,"muted")
local cd=b_-44
ag(ae(b3,22,ca-9,cd,2,"accent",0.8),1)
local ce=ae(b3,22,ca-9,0,2,"accent",0)
ag(ce,1)
cc=f:Create(ce,TweenInfo.new(2.2,Enum.EasingStyle.Linear),{Size=b(0,cd,0,2)})
end
b3 .Size=b(0,b_,0,ca)
local cd=an(b3)
ao(cd,0)
cb.w,cb.h,cb.spin,cb.items=b_,ca,cc,cd
return cb
end
local b9=aj(bA,x,y)
b9 .Visible=false
local b_=ae(b9,0,0,272,260)
bF.logo=ab("ImageLabel",{Position=b(0,22,0,20),Size=b(0,36,0,32),BackgroundTransparency=1,Image=aE,ImageColor3=L("accent"),ScaleType=Enum.ScaleType.Fit},b_)
local ca=af(b_,aB,66,20,190,22,20,"text")
Y(ca)
ca.TextTruncate=Enum.TextTruncate.AtEnd
local cb=af(b_,aC,66,42,190,14,12,"muted")
cb.TextTruncate=Enum.TextTruncate.AtEnd
af(b_,"License key",22,78,228,14,11,"muted")
local cc=ae(b_,22,96,228,36,"input",0)
cc.ClipsDescendants=true
ag(cc,8,"stroke")
ah(cc,12,10,"muted",k.KEY)
local cd=256
local ce=ab("TextBox",{Name="TextBox",Position=b(0,38,0,0),Size=b(1,-48,1,0),BackgroundTransparency=1,BorderSizePixel=0,Text="",TextSize=13,TextColor3="text",TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,PlaceholderText="Paste your key here",PlaceholderColor3="muted",ClearTextOnFocus=false,MultiLine=false,FontFace=s},cc)
ce:GetPropertyChangedSignal("Text"):Connect(function()
if#ce.Text>cd then
ce.Text=ce.Text:sub(1,cd)
end
end)
local cf=ab("TextButton",{Name="TextButton",Position=b(0,22,0,142),Size=b(0,110,0,34),BackgroundColor3="submitBg",BackgroundTransparency=0.12,BorderSizePixel=0,AutoButtonColor=false,Text="Submit",TextSize=13,TextColor3="submitText",FontFace=s},b_)
ag(cf,8)
ab("UIPadding",{PaddingLeft=UDim.new(0,24)},cf)
ah(cf,-12,9,"submitText",k.SUBMIT)
local cg=ab("TextButton",{Name="TextButton",Position=b(0,140,0,142),Size=b(0,110,0,34),BackgroundColor3="btn2",BorderSizePixel=0,AutoButtonColor=false,Text="Get a key",TextTruncate=Enum.TextTruncate.AtEnd,TextSize=13,TextColor3="text",FontFace=s},b_)
ag(cg,8,"stroke")
local ch=ab("UIPadding",{PaddingLeft=UDim.new(0,24)},cg)
local ci=ah(cg,-12,9,"text",k.KEY)
local cj=ab("TextButton",{Name="TextButton",Position=b(1,-26,0,0),Size=b(0,26,1,0),BackgroundTransparency=1,AutoButtonColor=false,Text="\226\150\190",TextSize=11,TextColor3="text",FontFace=s,Visible=false},cg)
local ck=ab("Frame",{Name="GetKeyDropdown",BackgroundColor3="card",BorderSizePixel=0,Visible=false,ZIndex=50,ClipsDescendants=true},by)
ag(ck,8,"stroke")
local function cl()
ck.Visible=false
end
local function cm()
for cn,co in ipairs(ck:GetChildren())do
if co:IsA("GuiObject")then
co:Destroy()
end
end
local cn=32
for co,cp in ipairs(av)do
local cq=ab("TextButton",{Name="TextButton",Position=b(0,0,0,(co-1)*cn),Size=b(1,0,0,cn),BackgroundTransparency=1,AutoButtonColor=false,Text="",ZIndex=51},ck)
ah(cq,10,8,"text",J(cp.icon)or k.KEY)
local cr=af(cq,cp.title or("Method "..co),34,0,96,cn,12,"text")
cr.ZIndex=52
cq.MouseButton1Click:Connect(function()
aw=co
au()
cl()
end)
bF.button(cq,{})
end
ck.Size=b(0,140,0,cn*math.max(#av,1))
end
cj.MouseButton1Click:Connect(function()
if not bv.ready or bv.closing or#av<2 then
return
end
if ck.Visible then
cl()
return
end
cm()
local cn=cg.AbsolutePosition-by.AbsolutePosition
local co=ck.AbsoluteSize.Y
ck.Position=b(0,cn.X,0,cn.Y-co-6)
ck.Visible=true
end)
local function cn()
local co=av[aw or 0]
local cp=co and co.title
local cq=co and co.icon
if not cp or cp==""then
cp=as.title
end
cg.Text=(cp and cp~="")and cp or"Get a key"
local cr=ci:FindFirstChild("iconimage")
if cr then
cr.Image=J(cq)or J(as.icon)or k.KEY
end
local cs=#av>1
cj.Visible=cs
ch.PaddingRight=cs and UDim.new(0,20)or UDim.new(0,0)
if not cs then
cl()
end
end
cn()
table.insert(at,cn)
bx.Destroying:Connect(function()
local co=table.find(at,cn)
if co then
table.remove(at,co)
end
end)
if not aK then
cg.Visible=false
cf.Size=b(0,228,0,34)
end
local co=ab("ImageLabel",{Position=b(0,22,0,214),Size=b(0,32,0,32),BackgroundColor3="input",BorderSizePixel=0,Image=j and("rbxthumb://type=AvatarHeadShot&id="..j.UserId.."&w=150&h=150")or"",ScaleType=Enum.ScaleType.Crop},b_)
ag(co,16,"stroke")
bF.greet=af(b_,"Welcome Back",62,215,188,14,11,"muted")
local cp=af(b_,((j and j.DisplayName)or"User").."!",62,229,188,16,14,"text")
Z(cp)
cp.TextTruncate=Enum.TextTruncate.AtEnd
ae(b9,272,20,1,220,"stroke",0)
local cq=ae(b9,273,0,187,260)
af(cq,"Detected game",20,24,147,14,11,"muted")
local cr=ae(cq,20,42,147,52,"card",0)
ag(cr,8)
local cs=ab("ImageLabel",{Position=b(0,9,0,9),Size=b(0,34,0,34),BackgroundColor3="input",BorderSizePixel=0,Image=k.GAME_PLACEHOLDER,ScaleType=Enum.ScaleType.Stretch},cr)
ag(cs,7,"stroke")
local ct=af(cr,"Loading...",52,10,90,14,12,"text")
ct.TextTruncate=Enum.TextTruncate.AtEnd
local cu=af(cr,"Checking...",52,27,90,13,11,"muted")
local cv=ae(cq,0,0,187,260)
af(cv,"Executor",20,106,60,14,11,"muted")
local cw=af(cv,"Detecting...",80,106,87,14,11,"text",Enum.TextXAlignment.Right)
cw.TextTruncate=Enum.TextTruncate.AtEnd
af(cv,"Status",20,126,60,14,11,"muted")
local cx=af(cv,"Key required",80,126,87,14,11,"warn",Enum.TextXAlignment.Right)
local cy=ae(cq,20,148,147,1,"stroke",0)
local function cz(cA,cB,cC,cD)
local cE=ab("TextButton",{Name="TextButton",Position=b(0,20,0,cA),Size=b(0,147,0,40),BackgroundColor3="card",BorderSizePixel=0,AutoButtonColor=false,Text=""},cq)
ag(cE,8,"stroke")
local cF=ah(cE,11,12,"accent",cD)
local cG=af(cE,cB,36,6,106,14,12,"text")
local cH=af(cE,cC,36,21,106,13,11,"muted")
cH.TextTruncate=Enum.TextTruncate.AtEnd
return cE,cF,cG,cH
end
local cA,cB,cC,cD=cz(158,"Discord",aY,k.DISCORD)
local cE=cz(206,"Website",a1,k.LINK)
cA.Visible=aS
cE.Visible=aT
cC.TextTruncate=Enum.TextTruncate.AtEnd
cA.ClipsDescendants=true
local cF=ae(cA,0,0,147,82)
cF.Visible=false
local cG=ab("ImageLabel",{Position=b(0,9,0,7),Size=b(0,26,0,26),BackgroundColor3="input",BorderSizePixel=0,Image=aE,ImageColor3=L("accent"),ScaleType=Enum.ScaleType.Fit},cF)
ag(cG,8,"stroke")
local cH=ab("TextButton",{Position=b(0,40,0,19),Size=b(0,102,0,17),BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Text=""},cF)
ae(cF,10,41,127,1,"stroke",0)
local function cI(cJ,cK,cL)
local cM=af(cF,"...",cJ,47,62,16,13,"text")
Z(cM)
local cN=ae(cF,cJ,66,6,6,cL,0)
ab("UICorner",{CornerRadius=UDim.new(1,0)},cN)
af(cF,cK,cJ+10,62,50,14,10,"muted")
return cM
end
local cJ=cI(12,"Online","success")
local cK=cI(80,"Offline","muted")
local cL=an(cF)
local cM=an(cv)
local cN=an(cB)
local cO,cP,cQ,cR=cz(254,"Information","Tap to view",k.KEY)
cO.Visible=aU
local cS=ab("TextButton",{Name="CloseButton",AnchorPoint=Vector2 .new(1,0),Position=b(1,-12,0,12),Size=b(0,26,0,26),BackgroundColor3="card",BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Text="",ZIndex=5},b9)
ab("UICorner",{CornerRadius=UDim.new(0,7)},cS)
local cT=ab("ImageLabel",{AnchorPoint=Vector2 .new(0.5,0.5),Position=b(0.5,0,0.5,0),Size=b(0,12,0,12),BackgroundTransparency=1,Image=v,ImageColor3=K("muted"),ZIndex=6},cS)
local cU=ab("TextButton",{Name="ThemeButton",AnchorPoint=Vector2 .new(1,0),Position=b(1,-38,0,12),Size=b(0,26,0,26),BackgroundColor3="card",BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Text="",ZIndex=5},b9)
ab("UICorner",{CornerRadius=UDim.new(0,7)},cU)
local cV=ab("ImageLabel",{AnchorPoint=Vector2 .new(0.5,0.5),Position=b(0.5,0,0.5,0),Size=b(0,12,0,12),BackgroundTransparency=1,Image=w,ImageColor3=K("muted"),ZIndex=6},cU)
cU.Visible=aL
do
local function cW(cX,cY,cZ,c0)
local c1=ab("TextButton",{Name=cX,Position=b(0,cZ,0,182),Size=b(0,c0,0,26),BackgroundColor3="card",BorderSizePixel=0,AutoButtonColor=false,Text=cY,TextSize=12,TextColor3="text",FontFace=s},b_)
ag(c1,8,"stroke")
return c1
end
local cX=aA.Sounds~=false and I(aA.SoundEnabled,true)
bF.paletteBtn=cW("PaletteButton","🎨  Themes",22,cX and 110 or 228)
bF.paletteBtn.Visible=aL
bF.muteBtn=cW("MuteButton","",aL and 140 or 22,aL and 110 or 228)
bF.muteBtn.Visible=cX
function bF.muteLabel()
bF.muteBtn.Text=bF.sounds.enabled and"🔊  Sound on"or"🔇  Muted"
end
bF.muteLabel()
end
local cW
local cX=an(bM)
local cY=an(b9)
ao(cX,0)
ao(cY,0)
local cZ={}
for c0,c1 in ipairs({az or{},m})do
local c2=c1 .SupportedGames
if c2==nil then
c2=c1 .supportedgames
end
if type(c2)=="table"then
for c3,c4 in pairs(c2)do
if type(c4)=="number"then
cZ[c4]=true
elseif c4 then
cZ[tonumber(c3)or c3]=true
end
end
break
end
end
task.spawn(function()
local c0,c1=pcall(function()
return i:GetProductInfo(game.PlaceId)
end)
if bv.closing then
return
end
ct.Text=(c0 and type(c1)=="table"and c1 .Name)or"Unknown game"
if game.GameId~=0 then
cs.Image="rbxthumb://type=GameIcon&id="..game.GameId.."&w=150&h=150"
end
if cZ[game.PlaceId]then
cu.Text="Supported"
ad(cu,"TextColor3","success")
else
cu.Text="Not in our list"
ad(cu,"TextColor3","muted")
end
end)
local function c0()
local c1,c2=pcall(function()
if identifyexecutor then
return identifyexecutor()
elseif getexecutorname then
return getexecutorname()
end
end)
if c1 and c2 and tostring(c2)~=""then
return tostring(c2)
end
return"Unknown"
end
cw.Text=c0()
local function c1(c2,c3,c4)
if not bv.ready or bv.closing then
return false
end
local c5=setclipboard or toclipboard
local c6=c5 and pcall(c5,c2)
if c6 then
if c4=="link"and c3=="Key link"then
cg.Text="Copied ✓"
task.delay(1.6,cn)
end
bI(c3 .." copied","The link is in your clipboard.","success",c4)
return true
end
bI("Couldn't copy",c2,"warn",c4,5)
return false
end
local c2=false
cg.MouseButton1Click:Connect(function()
if not bv.ready or bv.closing then
return
end
if#av>0 then
local c3=av[aw or 1]
if not c3 then
return
end
if c3 .url and c3 .url~=""then
c1(c3 .url,"Key link","link")
return
end
if type(c3 .getKeyLink)=="function"then
if c2 then
return
end
c2=true
task.spawn(function()
local c4=request or http_request or(syn and syn.request)or(http and http.request)
local c5={Request=c4}
for c6,c7 in pairs(c3 .fields or{})do
c5[c6]=c7
end
local c6,c7,c8=pcall(c3 .getKeyLink,c5)
c2=false
if not bv.ready or bv.closing then
return
end
if c6 and c7 then
c1(c7,"Key link","link")
else
bI("Couldn't get a key",tostring((not c6)and c7 or c8 or"Try again."),"warn","link",5)
end
end)
end
return
end
if ba.getKey~=""then
c1(ba.getKey,"Key link","link")
return
end
local c3={}
for c4,c5 in ipairs(a8)do
if c5 .GetKeyLink then
table.insert(c3,function()
return c5:GetKeyLink()
end)
end
end
if bc then
table.insert(c3,function()
return bc:GetKeyLink()
end)
end
if#c3>0 then
if c2 then
return
end
c2=true
task.spawn(function()
local c4,c5
for c6,c7 in ipairs(c3)do
local c8,c9,c_=pcall(c7)
if c8 and c9 then
c4=c9
break
end
c5=c8 and c_ or(not c8 and c9)or c5
end
c2=false
if not bv.ready or bv.closing then
return
end
if c4 then
c1(c4,"Key link","link")
elseif c5=="RATE_LIMITED"then
bI("Slow down","Wait 5 minutes before requesting another link.","warn","link",5)
else
bI("Couldn't get a link",tostring(c5 or"Unknown error"),"warn","link",5)
end
end)
return
end
if ba.website~=""then
c1(ba.website,"Key link","link")
return
end
bI("No link set","The key link isn't set.","warn","link")
end)
local c3=request or http_request or(syn and syn.request)or(http and http.request)
local c4={fetching=false,ok=false,iconLoaded=false,last=0,online=0,offline=0}
local c5=false
local function c6()
local c7=(c5 and c4 .name)or"Discord"
if cC.Text==c7 then
return
end
if not bv.ready then
cC.Text=c7
return
end
ak(cC,0.12,{TextTransparency=1})
task.delay(0.12,function()
if bv.closing then
return
end
cC.Text=(c5 and c4 .name)or"Discord"
ak(cC,0.15,{TextTransparency=0})
end)
end
local function c7(c8)
local c9=tostring(math.floor(c8)):reverse():gsub("(%d%d%d)","%1,"):reverse()
return(c9:gsub("^,",""))
end
local function c8()
if c4 .ok then
cJ.Text=c7(c4 .online)
cK.Text=c7(c4 .offline)
elseif c4 .fetching then
cJ.Text="..."
cK.Text="..."
else
cJ.Text="N/A"
cK.Text="N/A"
end
end
local function c9()
if c4 .fetching then
return
end
c4 .fetching=true
c8()
if c3 then
local c_,da=pcall(c3,{Url="https://discord.com/api/v10/invites/"..a0 .."?with_counts=true",Method="GET"})
if c_ and da and da.StatusCode==200 and da.Body then
local db,dc=pcall(function()
return h:JSONDecode(da.Body)
end)
if db and type(dc)=="table"and dc.approximate_member_count then
local dd=dc.approximate_presence_count or 0
c4 .online=dd
c4 .offline=math.max(dc.approximate_member_count-dd,0)
c4 .ok=true
c4 .last=os.clock()
if type(dc.guild)=="table"and dc.guild.name then
c4 .name=dc.guild.name
end
local de=dc.guild
local df=getcustomasset or getsynasset
if de and de.icon and not c4 .iconLoaded and writefile and df then
local dg=("https://cdn.discordapp.com/icons/%s/%s.png?size=128"):format(de.id,de.icon)
local dh,di=pcall(c3,{Url=dg,Method="GET"})
if dh and di and di.StatusCode==200 and di.Body and#di.Body>0 then
local dj,dk=pcall(function()
local dj="discord_"..a0 ..".png"
if aD and aD~=""then
if isfolder and makefolder and not isfolder(aD)then
makefolder(aD)
end
dj=aD.."/"..dj
end
writefile(dj,di.Body)
return df(dj)
end)
if dj and dk then
cG.Image=dk
ac(cG,"ImageColor3")
cG.ImageColor3=a(255,255,255)
cG.ScaleType=Enum.ScaleType.Crop
c4 .iconLoaded=true
end
end
end
end
end
end
c4 .fetching=false
c8()
c6()
end
if aP then
task.spawn(c9)
end
local c_=8
local da={}
if aS then
table.insert(da,cA)
end
if aT then
table.insert(da,cE)
end
if aU then
table.insert(da,cO)
end
local function db(dc)
local dd=Enum.EasingStyle.Quint
local de=c5 and 106 or 148
if dc then
cy.Position=b(0,20,0,de)
else
ak(cy,0.55,{Position=b(0,20,0,de)},dd)
end
local df=c5 and 114 or 158
for dg,dh in ipairs(da)do
local di=(dh==cA and c5)and 82 or 40
if dc then
dh.Position=b(0,20,0,df)
dh.Size=b(0,147,0,di)
else
ak(dh,0.55,{Position=b(0,20,0,df),Size=b(0,147,0,di)},dd)
end
df=df+di+c_
end
end
db(true)
local dc=0
local function dd(de)
c5=de
c6()
dc+=1
local df=dc
local dg=Enum.EasingStyle.Quint
db()
local dh=de and 40 or 36
ak(cC,0.4,{Position=b(0,dh,0,6)},dg)
ak(cD,0.4,{Position=b(0,dh,0,21),Size=b(0,de and 102 or 106,0,13)},dg)
ao(cM,de and 0 or 1,0.25)
ao(cN,de and 0 or 1,0.2)
if de then
cF.Visible=true
ao(cL,0)
task.delay(0.15,function()
if df==dc then
ao(cL,1,0.3)
end
end)
if not c4 .fetching and(not c4 .ok or os.clock()-c4 .last>60)then
task.spawn(c9)
end
else
ao(cL,0,0.15)
ak(cD,0.15,{TextColor3=P.muted})
task.delay(0.17,function()
if df==dc then
cF.Visible=false
end
end)
end
end
if aW then
c5=true
dc+=1
db(true)
cC.Position=b(0,40,0,6)
cD.Position=b(0,40,0,21)
cD.Size=b(0,102,0,13)
ao(cM,0)
ao(cN,0)
cF.Visible=true
end
cA.MouseButton1Click:Connect(function()
if not bv.ready or bv.closing then
return
end
if not aP then
bI("Not configured","No Discord link has been set.","warn","discord")
return
end
dd(not c5)
end)
cH.MouseButton1Click:Connect(function()
c1(ba.discord,"Discord invite","discord")
end)
cH.MouseEnter:Connect(function()
if c5 then
ak(cD,0.15,{TextColor3=P.accent})
end
end)
cH.MouseLeave:Connect(function()
ak(cD,0.15,{TextColor3=P.muted})
end)
cE.MouseButton1Click:Connect(function()
if not bv.ready or bv.closing then
return
end
if not aQ then
bI("Not configured","No website link has been set.","warn","link")
return
end
c1(ba.website,"Website link","link")
end)
cO.MouseButton1Click:Connect(function()
if not bv.ready or bv.closing then
return
end
bI("Key history",("Valid: %d   Expired: %d   Last used: %s"):format(bs.valid,bs.expired,bu(bs.last)),"success","key",6)
end)
local de=false
local df={}
for dg,dh in ipairs(cM)do
df[dh[1]]=true
end
for dg,dh in ipairs(cN)do
df[dh[1]]=true
end
local function dg(dh,di)
if c5 and dh>0 then
local dj={}
for dk,dl in ipairs(cY)do
if not df[dl[1]]then
dj[#dj+1]=dl
end
end
ao(dj,dh,di)
else
ao(cY,dh,di)
end
end
local function dh()
bT.Scale=0.6
for di,dj in ipairs({bY,bZ})do
dj.frame.Visible=false
dj.frame.Size=b(0,0,0,3)
end
b1 .TextTransparency=1
b1 .Position=b(0,0,0,162)
ao(b2,0)
end
local function di(dj,dk)
dj.frame.Size=b(0,0,0,3)
dj.frame.Position=b(0.5,dj.a.X,0.5,dj.a.Y)
dj.frame.Visible=true
local dl=(dj.a+dj.b)/2
ak(dj.frame,dk,{Size=b(0,dj.len,0,3),Position=b(0.5,dl.X,0.5,dl.Y)})
end
local function dj(dk,dl)
local dm=P.confetti
for dn=1,dk do
local dp=(dn/dk)*math.pi*2+math.random()*0.3
local dq=70+math.random()*45
local dr=ab("Frame",{AnchorPoint=Vector2 .new(0.5,0.5),Position=b(0.5,0,0.5,-12),Size=b(0,math.random(4,7),0,math.random(3,5)),BackgroundColor3=dm[math.random(#dm)],BorderSizePixel=0,Rotation=math.random(0,360),ZIndex=3},b0)
ab("UICorner",{CornerRadius=UDim.new(0,2)},dr)
local ds=0.55+math.random()*0.3
ak(dr,ds,{Position=b(0.5,math.cos(dp)*dq,0.5,-12+math.sin(dp)*dq*0.85+14),Rotation=dr.Rotation+math.random(-260,260)},Enum.EasingStyle.Quint)
task.delay(ds*0.6,function()
ak(dr,ds*0.8,{BackgroundTransparency=1})
end)
task.delay(ds*1.5+0.2,function()
dr:Destroy()
end)
end
if dl then
local dn,dp=al(b0,56,2,P.accent,0.2)
dn.Position=b(0.5,0,0.5,-12)
ak(dn,0.7,{Size=b(0,150,0,150)},Enum.EasingStyle.Quint)
ak(dp,0.7,{Transparency=1})
task.delay(0.8,function()
dn:Destroy()
end)
end
end
local function dk(dl,dm)
de=true
bv.ready=false
bH.dismissAll()
local dn
task.spawn(function()
local dp,dq,dr=pcall(bd,dl)
dn={ok=dp,valid=dq,reason=dr}
end)
dg(0,0.25)
task.wait(0.25)
b9 .Visible=false
bM.Position=b(0.5,0,0.5,0)
bQ:Play()
ao(cX,1,0.25)
local dp=dm and F or E
local dq=os.clock()
repeat
task.wait()
until(dn and os.clock()-dq>=dp)or os.clock()-dq>15
if not(dn and dn.ok and dn.valid)then
ao(cX,0,0.25)
task.wait(0.25)
bQ:Cancel()
b9 .Visible=true
dg(1,0.35)
if dn and dn.ok then
local dr=dn.reason and tostring(dn.reason)or"That key isn't valid. Get a new one."
if dr:lower():find("expir")then
bs.expired+=1
bt()
end
bI("Invalid key",dr,"error")
else
local dr=dn and dn.valid and tostring(dn.valid)or"Couldn't check your key. Try again."
bI("Something went wrong",dr,"error")
end
task.wait(0.35)
bv.ready=true
de=false
return
end
cx.Text="Key valid"
ad(cx,"TextColor3","success")
b1 .Text=dm and"Saved Key Found!"or"Correct Key!"
if a_ then
bg(bj,dl)
end
bs.valid+=1
bs.last=os.time()
bt()
ao(cX,0,0.25)
task.wait(0.25)
bQ:Cancel()
dh()
bR.Visible=true
ao(b2,1,0.25)
ak(bT,0.45,{Scale=1},Enum.EasingStyle.Back)
task.wait(dm and 0.15 or 0.4)
di(bY,0.14)
task.wait(0.14)
di(bZ,0.22)
task.wait(0.22)
bF.celebrate(b0)
if dm then
dj(10,false)
else
dj(22,true)
task.delay(0.3,function()
dj(12,false)
end)
end
task.wait(dm and 0.2 or 1)
ak(b1,0.3,{TextTransparency=0,Position=b(0,0,0,156)},Enum.EasingStyle.Quint)
task.wait(dm and 0.35 or 1)
bw=true
ao(b2,0,0.2)
ak(b1,0.2,{TextTransparency=1})
task.wait(0.2)
bR.Visible=false
bF.show(false)
bF.border(false)
local dr=b8(bH.styleKey())
b3 .Visible=true
dr.spin:Play()
bJ.acquire()
local ds=bx.AbsoluteSize
local dt,du
if dr.top then
dt=ds.X/2
du=12+dr.h/2
else
dt=ds.X-16-dr.w/2
du=ds.Y-16-dr.h/2
end
ak(by,0.7,{Size=b(0,dr.w,0,dr.h),Position=b(0,dt,0,du)},Enum.EasingStyle.Quart,Enum.EasingDirection.InOut)
ak(bA,0.7,{BackgroundColor3=dr.bg,BackgroundTransparency=dr.bgTransparency})
ak(bB,0.7,{CornerRadius=UDim.new(0,dr.radius)})
ak(bD,0.4,{GroupTransparency=1})
ak(bz,0.5,{ImageTransparency=1})
ak(bC,0.5,{Transparency=dr.borderTransparency,Color=dr.border})
task.delay(0.35,function()
ao(dr.items,1,0.3)
end)
task.wait(0.75)
task.wait(dm and 0.2 or 1)
local dv
task.spawn(function()
local dw=aA.Callback
if type(dw)=="string"and dw~=""then
if not loadstring then
dv="loadstring is not available"
return
end
local dx,dy=loadstring(dw)
if not dx then
dv=dy
return
end
dw=dx
end
if type(dw)=="function"then
local dx,dy=pcall(dw,dl)
if not dx then
dv=dy
end
end
end)
task.wait(0.3)
dr.spin:Cancel()
bJ.release()
ao(dr.items,0,0.25)
ak(bA,0.3,{BackgroundTransparency=1})
ak(bC,0.3,{Transparency=1})
task.wait(0.35)
if dv then
bI("Script error",tostring(dv):sub(1,80),"error",nil,5)
task.wait(5.5)
end
bx:Destroy()
end
local function dl()
if not bv.ready or bv.closing or de then
return
end
local dm=ce.Text:match("^%s*(.-)%s*$")
if dm==""then
bI("Empty key","Paste your key in the box first.","warn","key")
return
end
dk(dm)
end
cf.MouseButton1Click:Connect(dl)
ce.FocusLost:Connect(function(dm)
if dm then
dl()
end
end)
cW=function()
if bv.closing then
return
end
bv.closing=true
bv.ready=false
bH.dismissAll()
bF.play("Close")
bF.show(false)
bF.border(false)
ap(cT,P.muted)
ak(cS,0.15,{BackgroundTransparency=1})
if not aV then
dg(0,0.3)
ak(bA,0.35,{BackgroundTransparency=1})
ak(bD,0.35,{GroupTransparency=1})
ak(bC,0.35,{Transparency=1})
ak(bz,0.35,{ImageTransparency=1})
task.wait(0.4)
bx:Destroy()
return
end
dg(0,0.2)
task.wait(0.2)
b9 .Visible=false
bL.Position=b(0.5,0,0.5,0)
ak(bL,0.4,{ImageTransparency=0})
ak(bC,0.5,{Transparency=0.55})
ak(by,0.65,{Size=b(0,aG,0,aG)},Enum.EasingStyle.Quart,Enum.EasingDirection.InOut)
task.wait(0.7)
ak(bA,0.35,{BackgroundTransparency=1})
ak(bD,0.35,{GroupTransparency=1})
ak(bL,0.35,{ImageTransparency=1})
ak(bC,0.35,{Transparency=1})
ak(bz,0.35,{ImageTransparency=1})
task.wait(0.4)
bx:Destroy()
end
cS.MouseButton1Click:Connect(function()
if not bv.ready or bv.closing then
return
end
task.spawn(cW)
end)
cS.MouseEnter:Connect(function()
if not bv.ready or bv.closing then
return
end
ak(cS,0.15,{BackgroundTransparency=0})
ap(cT,P.text)
end)
cS.MouseLeave:Connect(function()
if not bv.ready or bv.closing then
return
end
ak(cS,0.15,{BackgroundTransparency=1})
ap(cT,P.muted)
end)
cU.MouseEnter:Connect(function()
if not bv.ready or bv.closing then
return
end
ak(cU,0.15,{BackgroundTransparency=0})
ap(cV,P.text)
end)
cU.MouseLeave:Connect(function()
ak(cU,0.15,{BackgroundTransparency=1})
ap(cV,P.muted)
end)
local dm=0.8
local dn=false
local function dp(dq)
if not bv.ready or bv.closing or de or dn then
return
end
dn=true
bv.ready=false
bH.dismissAll()
ap(cV,P.muted)
ak(cU,0.15,{BackgroundTransparency=1})
dg(0,0.25)
task.wait(0.25)
b9 .Visible=false
bM.Position=b(0.5,0,0.5,0)
bQ:Play()
ao(cX,1,0.25)
task.wait(0.4)
O=(dq and table.find(M,dq))or(O%#M+1)
local dr=M[O]
bF.play("Theme")
bF.show(false)
aq(dr,dm)
bF.setTheme(dr)
bF.show(true)
bo.theme=dr
bp()
task.wait(dm+0.3)
ao(cX,0,0.25)
task.wait(0.25)
bQ:Cancel()
b9 .Visible=true
bF.intro()
dg(1,0.35)
bF.typewriter(bF.greet)
bF.border(true)
bI("Theme: "..dr,"Theme applied.","info","moon")
task.wait(0.35)
bv.ready=true
dn=false
end
cU.MouseButton1Click:Connect(function()
task.spawn(dp)
end)
bF.switchTheme=dp
do
local dq=ab("CanvasGroup",{Name="ThemePicker",Size=b(1,0,1,0),BackgroundColor3="bg",BorderSizePixel=0,GroupTransparency=1,Visible=false,ZIndex=30},bA)
ab("UICorner",{CornerRadius=UDim.new(0,10)},dq)
ab("TextButton",{Size=b(1,0,1,0),BackgroundTransparency=1,Text=""},dq)
Z(af(dq,"Choose a theme",18,12,220,22,15,"text"))
local dr=ab("TextButton",{Position=b(1,-38,0,11),Size=b(0,26,0,26),BackgroundColor3="card",BorderSizePixel=0,AutoButtonColor=false,Text="✕",TextSize=13,TextColor3="text",FontFace=s},dq)
ag(dr,7,"stroke")
dr:FindFirstChildOfClass("UIStroke").ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local ds=ab("ScrollingFrame",{Position=b(0,14,0,46),Size=b(1,-24,1,-56),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=a(140,140,140),CanvasSize=b(0,0,0,math.ceil(#M/4)*46+8)},dq)
ab("UIPadding",{PaddingLeft=UDim.new(0,4),PaddingTop=UDim.new(0,4)},ds)
ab("UIGridLayout",{CellSize=b(0,100,0,38),CellPadding=b(0,8,0,8),SortOrder=Enum.SortOrder.LayoutOrder},ds)
local dt={}
local function du(dv)
cl()
bF.pickerOpen=dv
bF.play(dv and"Open"or"Toggle")
if dv then
dq.Visible=true
end
ak(dq,0.25,{GroupTransparency=dv and 0 or 1})
if dv then
for dw,dx in ipairs(dt)do
local dy=dx.name==M[O]
dx.stroke.Thickness=dy and 3 or 1.5
dx.button.Text=(dy and"✓ "or dx.icon)..dx.name
dx.scale.Scale=0.7
task.delay(math.min(dw,16)*0.015,function()
ak(dx.scale,0.3,{Scale=1},Enum.EasingStyle.Back)
end)
end
end
if not dv then
task.delay(0.27,function()
if not bF.pickerOpen then
dq.Visible=false
end
end)
end
end
for dv,dw in ipairs(M)do
local dx=N[dw]
local dy=q.fx[dw]
local dz=ab("TextButton",{Name=dw,LayoutOrder=dv<=#M-#q.order and 100+dv or dv,BackgroundColor3=dx.bg,BorderSizePixel=0,AutoButtonColor=false,Text=(dy and(dy.glyphs[1].." ")or"")..dw,TextSize=11,TextColor3=dx.text,TextTruncate=Enum.TextTruncate.AtEnd,FontFace=s},ds)
ab("UICorner",{CornerRadius=UDim.new(0,8)},dz)
local dA=ab("UIStroke",{Thickness=1.5,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=dx.accent},dz)
local dB=ab("UIScale",{Scale=1},dz)
table.insert(dt,{name=dw,button=dz,stroke=dA,scale=dB,icon=dy and(dy.glyphs[1].." ")or""})
dz.MouseEnter:Connect(function()
bF.play("Hover")
ak(dB,0.15,{Scale=1.05})
end)
dz.MouseLeave:Connect(function()
ak(dB,0.15,{Scale=1})
end)
dz.MouseButton1Click:Connect(function()
if not bF.pickerOpen then
return
end
du(false)
task.spawn(dp,dw)
end)
end
bF.paletteBtn.MouseButton1Click:Connect(function()
if bv.ready and not bv.closing and not de then
du(true)
end
end)
dr.MouseButton1Click:Connect(function()
du(false)
end)
end
bF.muteBtn.MouseButton1Click:Connect(function()
if not bv.ready or bv.closing then
return
end
bF.sounds.enabled=not bF.sounds.enabled
bF.muteLabel()
bo.muted=not bF.sounds.enabled
bp()
bF.play("Toggle")
end)
do
bF.button(cf,{scale=1.06,ripple=true})
bF.shine(cf)
bF.button(cg,{scale=1.06,ripple=true,glow=true,wiggle=ci})
bF.hover(cg,"btn2","btn2Hover")
bF.button(cj,{ripple=true})
bF.button(cS,{scale=1.18})
bF.button(cU,{scale=1.18,wiggle=cV})
for dq,dr in ipairs({bF.paletteBtn,bF.muteBtn})do
bF.button(dr,{scale=1.05,glow=true,ripple=true})
bF.hover(dr,"card","btn2Hover")
bF.polish(dr)
end
bF.polish(cf)
bF.polish(cg)
cf.MouseEnter:Connect(function()
ak(cf,0.15,{BackgroundTransparency=0})
end)
cf.MouseLeave:Connect(function()
ak(cf,0.2,{BackgroundTransparency=0.12})
end)
for dq,dr in ipairs({cA,cE,cO})do
bF.hover(dr,"card","btn2")
end
bF.button(cA,{ripple=true,glow=true})
bF.button(cE,{ripple=true,glow=true,wiggle=cE:FindFirstChildOfClass("Frame")})
bF.button(cO,{ripple=true,glow=true,wiggle=cP})
bF.button(cH,{})
bF.input(ce,cc)
bF.keyInput=cc
bF.shimmer(ca)
function bF.intro()
local dq={}
for dr,ds in ipairs(b_:GetChildren())do
if ds:IsA("GuiObject")and ds~=bF.logo then
dq[#dq+1]=ds
end
end
dq[#dq+1]=cr
dq[#dq+1]=cv
bF.entrance(dq)
end
end
bF.setTheme(M[O])
pcall(function()
local dq=game:GetService("CoreGui"):FindFirstChild(bx.Name)
if dq then
dq:Destroy()
end
end)
bx.Parent=game:GetService("CoreGui")
local function dq()
if bw then
return
end
local dr=bx.AbsoluteSize
by.Position=b(0,math.floor(dr.X/2),0,math.floor(dr.Y/2))
end
dq()
bx:GetPropertyChangedSignal("AbsoluteSize"):Connect(dq)
task.spawn(function()
bF.play("Open")
if aV then
bF.show(true)
by.Size=b(0,aG-20,0,aG-20)
ak(by,0.6,{Size=b(0,aG,0,aG)},Enum.EasingStyle.Quint)
ak(bA,0.5,{BackgroundTransparency=0})
ak(bD,0.5,{GroupTransparency=0})
ak(bL,0.5,{ImageTransparency=0})
if aJ then
ak(bC,0.5,{Transparency=0.55})
end
ak(bz,0.5,{ImageTransparency=0.6})
task.wait(aI)
ak(bC,0.7,{Transparency=1})
ak(by,0.85,{Size=b(0,x,0,y)},Enum.EasingStyle.Quint)
ak(bL,0.7,{Position=b(0.5,0,0.5,-20)},Enum.EasingStyle.Quint)
task.wait(0.35)
bQ:Play()
ao(cX,1,0.4)
task.wait(aH)
ao(cX,0,0.3)
ak(bL,0.3,{ImageTransparency=1})
task.wait(0.2)
bQ:Cancel()
else
by.Size=b(0,x,0,y)
task.wait(aH)
ak(bA,0.5,{BackgroundTransparency=0})
ak(bD,0.5,{GroupTransparency=0})
ak(bz,0.5,{ImageTransparency=0.6})
task.wait(0.25)
end
while not aF do
task.wait()
end
b9 .Visible=true
bF.show(true)
bF.border(true)
bF.intro()
dg(1,0.45)
bF.typewriter(ca,0.07)
bF.typewriter(cb)
bF.typewriter(bF.greet)
task.wait(0.3)
bv.ready=true
if bk and not de then
ce.Text=bk
task.wait(0.15)
dk(bk,true)
end
end)
local dr={}
function dr:SetGetkeyTitle(dt)
ar.SetGetkeyTitle(dt)
return self
end
function dr:SetGetkeyIcon(dt)
ar.SetGetkeyIcon(dt)
return self
end
function dr:SetNotifStyle(dt)
ar.SetNotifStyle(dt)
return self
end
dr.NotifStyle=dr.SetNotifStyle
function dr:GetMethod(dt)
ar.GetMethod(dt)
return self
end
function dr:SetUIFont(dt)
ar.SetUIFont(dt)
return self
end
function dr:SetTitleFont(dt)
ar.SetTitleFont(dt)
return self
end
function dr:SetTheme(dt)
task.spawn(function()
while bx.Parent and not bv.closing and not bv.ready do
task.wait(0.1)
end
if N[dt]and bx.Parent then
bF.switchTheme(dt)
end
end)
return self
end
function dr:SetSoundEnabled(dt)
bF.sounds.enabled=dt==true
bF.muteLabel()
return self
end
function dr:SetVolume(dt)
bF.sounds.volume=math.clamp(tonumber(dt)or 0.5,0,1)
return self
end
dr.Gui=bx
return setmetatable(dr,{__index=function(ds,dt)
local du=bx[dt]
if type(du)=="function"then
return function(dv,...)
return du(bx,...)
end
end
return du
end,__newindex=function(ds,dt,du)
bx[dt]=du
end})
end
return ar
end
c["images/images"]=function()
local f={FONT="rbxassetid://12187365364",KEY="rbxassetid://96510194465420",SUBMIT="rbxassetid://113692007244654",LINK="rbxassetid://114238209622913",DISCORD="rbxassetid://127255077587058",GLOW="rbxassetid://8992230677",LOGO="rbxassetid://135012855003966",CLOSE_ICON="rbxassetid://110786993356448",MOON_ICON="rbxassetid://83380517901735",SHADOW="rbxassetid://6014261993",GAME_PLACEHOLDER="rbxassetid://74584987850498"}
return f
end
c["utilities/jnkie"]=function()
local f="https://jnkie.com/sdk/library.lua"
local g={}
g.__index=g
local function h(i)
if not loadstring then
return nil,"loadstring is not available"
end
local j,k=pcall(function()
return game:HttpGet(i)
end)
if not j then
return nil,tostring(k)
end
local l,m=loadstring(k)
if not l then
return nil,tostring(m)
end
local n,o=pcall(l)
if not n then
return nil,tostring(o)
end
return o
end
function g.new(i)
i=i or{}
local self=setmetatable({},g)
self.__isJnkieInstance=true
self.service=i.Service or i.service
self.identifier=i.Identifier or i.identifier
self.provider=i.Provider or i.provider or"Mixed"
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
function g:_client()
if self.client then
return self.client
end
local j,k=h(f)
if not j then
self.loadError=k
warn("[Jnkie] failed to load SDK: "..tostring(k))
return nil
end
j.service=self.service
j.identifier=self.identifier
j.provider=self.provider
self.client=j
return j
end
local function i(j)
if type(j)~="table"then
return false
end
if j.valid==true or j.success==true then
return true
end
if j.message=="KEY_VALID"or j.message=="KEYLESS"then
return true
end
return false
end
function g:CheckKey(k)
local l=self:_client()
if not l then
return{valid=false,error=self.loadError or"SDK_LOAD_FAILED"}
end
local m,n=pcall(l.check_key,k)
if not m then
return{valid=false,error=tostring(n)}
end
if type(n)~="table"then
return{valid=false,error="UNEXPECTED_RESPONSE: "..tostring(n)}
end
n.valid=i(n)
return n
end
function g:GetKeyLink()
local k=self:_client()
if not k then
return nil,self.loadError or"SDK_LOAD_FAILED"
end
local l,m,n=pcall(k.get_key_link)
if not l then
return nil,tostring(m)
end
return m,n
end
function g:Validator()
local k=self
local l=setmetatable({__isJnkie=true,__instance=k},{__call=function(l,m)
local n=k:CheckKey(m)
local o=n and(n.error or n.message)
return n and n.valid==true,o
end})
return l
end
return g
end
c["utilities/panda"]=function()
local f="https://secure.pandauth.com/pv4/lib"
local g={INVALID_KEY="key is invalid or expired.",RATE_LIMITED="you are being rate limited, please wait a moment and try again.",NETWORK="network error, please try again.",NO_SERVICE="Panda ServiceId is missing or invalid.",NO_KEY="key is empty.",NO_HTTP="your executor doesn't support HTTP requests.",IDENTITY="couldn't verify the Panda server identity, please try again later.",PROTOCOL="Panda protocol error, please try again later."}
local h={}
h.__index=h
function h.new(i)
i=i or{}
local self=setmetatable({},h)
local k=i.ServiceId or i.Service or i.serviceId
self.serviceId=k~=nil and tostring(k)or""
self.debug=i.Debug==true
self.lib=nil
self.loading=false
if self.serviceId==""then
warn("[Panda] ServiceId is missing — check your Panda dashboard")
end
return self
end
function h:_load()
while self.loading do
task.wait(0.1)
end
if self.lib then
return self.lib
end
if self.serviceId==""then
return nil,g.NO_SERVICE
end
self.loading=true
local j,k
local l,m=pcall(function()
return game:HttpGet(f)
end)
if not l or type(m)~="string"or m==""then
k="couldn't download the Panda library."
elseif not loadstring then
k="loadstring is not available."
else
local n,o=loadstring(m)
if not n then
k="couldn't load the Panda library: "..tostring(o)
else
local p,q=pcall(n)
if p and type(q)=="table"and type(q.configure)=="function"then
local r,s=pcall(q.configure,{serviceId=self.serviceId,debug=self.debug,kickOnDetect=false})
if r then
j=q
else
k="couldn't configure the Panda library: "..tostring(s)
end
else
k="Panda library failed to initialize."
end
end
end
self.loading=false
if j then
self.lib=j
return j
end
return nil,k
end
function h:CheckKey(j)
j=tostring(j or""):match("^%s*(.-)%s*$")
if j==""then
return false,g.NO_KEY
end
local k,l=self:_load()
if not k then
return false,l
end
if type(k.validateEx)=="function"then
local m,n,o=pcall(k.validateEx,j)
if not m then
return false,tostring(n)
end
if n==true then
return true
end
return false,g[o]or("Panda error: "..tostring(o))
end
local m,n=pcall(k.validate,j)
if not m then
return false,tostring(n)
end
if type(n)=="table"and n.success==true then
return true
end
local o=type(n)=="table"and(n.reason or n.error)or nil
return false,g[o]or tostring(o or"key is invalid.")
end
function h:GetKeyLink()
local j,k=self:_load()
if not j then
return nil,k
end
if type(j.getKeyUrl)~="function"then
return nil,"Panda library has no getKeyUrl."
end
local l,m=pcall(j.getKeyUrl)
if l and type(m)=="string"and m~=""then
return m
end
return nil,"Failed to get link."
end
return h
end
c["utilities/platoboost"]=function()
local f=game:GetService("HttpService")
local g=game:GetService("Players")
local h=(function()
local h=2^32;local i=h-1;local function j(k,l)local m,n=0,1;while k~=0 or l~=0 do local o,p=k%2,l%2;local q=(o+p)%2;m=m+q*n;k=math.floor(k/2)l=math.floor(l/2)n=n*2 end;return m%h end;local function k(l,m,n,...)local o;if m then l=l%h;m=m%h;o=j(l,m)if n then o=k(o,n,...)end;return o elseif l then return l%h else return 0 end end;local function l(m,n,o,...)local p;if n then m=m%h;n=n%h;p=(m+n-j(m,n))/2;if o then p=l(p,o,...)end;return p elseif m then return m%h else return i end end;local function m(n)return i-n end;local function n(o,p)if p<0 then return lshift(o,-p)end;return math.floor(o%2^32/2^p)end;local function o(p,q)if q>31 or q<-31 then return 0 end;return n(p%h,q)end;local function p(q,r)if r<0 then return o(q,-r)end;return q*2^r%2^32 end;local function q(r,s)r=r%h;s=s%32;local t=l(r,2^s-1)return o(r,s)+p(t,32-s)end;local r={0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2}local function s(t)return string.gsub(t,".",function(u)return string.format("%02x",string.byte(u))end)end;local function t(u,v)local w=""for x=1,v do local y=u%256;w=string.char(y)..w;u=(u-y)/256 end;return w end;local function u(v,w)local x=0;for y=w,w+3 do x=x*256+string.byte(v,y)end;return x end;local function v(w,x)local y=64-(x+9)%64;x=t(8*x,8)w=w.."\128"..string.rep("\0",y)..x;assert(#w%64==0)return w end;local function w(x)x[1]=0x6a09e667;x[2]=0xbb67ae85;x[3]=0x3c6ef372;x[4]=0xa54ff53a;x[5]=0x510e527f;x[6]=0x9b05688c;x[7]=0x1f83d9ab;x[8]=0x5be0cd19;return x end;local function x(y,z,A)local B={}for C=1,16 do B[C]=u(y,z+(C-1)*4)end;for C=17,64 do local D=B[C-15]local E=k(q(D,7),q(D,18),o(D,3))D=B[C-2]B[C]=(B[C-16]+E+B[C-7]+k(q(D,17),q(D,19),o(D,10)))%h end;local C,D,E,F,G,H,I,J=A[1],A[2],A[3],A[4],A[5],A[6],A[7],A[8]for K=1,64 do local L=k(q(C,2),q(C,13),q(C,22))local M=k(l(C,D),l(C,E),l(D,E))local N=(L+M)%h;local O=k(q(G,6),q(G,11),q(G,25))local P=k(l(G,H),l(m(G),I))local Q=(J+O+P+r[K]+B[K])%h;J=I;I=H;H=G;G=(F+Q)%h;F=E;E=D;D=C;C=(Q+N)%h end;A[1]=(A[1]+C)%h;A[2]=(A[2]+D)%h;A[3]=(A[3]+E)%h;A[4]=(A[4]+F)%h;A[5]=(A[5]+G)%h;A[6]=(A[6]+H)%h;A[7]=(A[7]+I)%h;A[8]=(A[8]+J)%h end;local function y(z)z=v(z,#z)local A=w({})for B=1,#z,64 do x(z,B,A)end;return s(t(A[1],4)..t(A[2],4)..t(A[3],4)..t(A[4],4)..t(A[5],4)..t(A[6],4)..t(A[7],4)..t(A[8],4))end;
return y
end)()
local i={}
i.__index=i
local j={"https://api.platoboost.app","https://api.platoboost.com","https://api.platoboost.net"}
local k=10*60
local l="you are being rate limited, please wait 20 seconds and try again."
local m="server returned an invalid status code, please try again later."
local n={["Content-Type"]="application/json"}
local o=Random.new()
local function p()
return request or http_request or(syn and syn.request)or(http and http.request)
end
local function q()
if gethwid then
local r,s=pcall(gethwid)
if r and s~=nil and tostring(s)~=""then
return tostring(s)
end
end
local r=g.LocalPlayer
return tostring(r and r.UserId or 0)
end
local function r()
local s=table.create(16)
for t=1,16 do
s[t]=string.char(o:NextInteger(97,122))
end
return table.concat(s)
end
local function s(t)
local u,v=pcall(f.JSONDecode,f,t)
if u and type(v)=="table"then
return v
end
return nil
end
function i.new(t)
t=t or{}
local self=setmetatable({},i)
self.__isPlatoboostInstance=true
local v=t.ServiceId or t.Service or t.service
self.service=tonumber(v)or v
self.secret=t.Secret or t.secret
local w=t.UseNonce
if w==nil then
w=t.useNonce
end
self.useNonce=w~=false
local x=t.Host or t.host
if type(x)=="string"and x~=""then
x=x:gsub("/+$","")
if not x:match("^https?://")then
x="https://"..x
end
self.host=x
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
function i:_host()
if self.host then
return self.host
end
local u=p()
if u then
for v,w in ipairs(j)do
local x,y=pcall(u,{Url=w.."/public/connectivity",Method="GET"})
if x and type(y)=="table"and(y.StatusCode==200 or y.StatusCode==429)then
self.host=w
return self.host
end
end
end
self.host=j[1]
return self.host
end
function i:_identifier()
if not self.identifier then
self.identifier=h(q())
end
return self.identifier
end
function i:_send(u)
local v=p()
if not v then
return nil,"your executor doesn't support HTTP requests."
end
local w,x=pcall(v,u)
if not w then
return nil,tostring(x)
end
if type(x)~="table"then
return nil,"invalid response from server."
end
return x
end
function i:GetKeyLink()
if self.cachedLink and self.cachedTime+k>os.time()then
return self.cachedLink
end
if self.service==nil or self.service==""then
return nil,"Platoboost ServiceId is missing."
end
local u,v=self:_send({Url=self:_host().."/public/start",Method="POST",Body=f:JSONEncode({service=self.service,identifier=self:_identifier()}),Headers=n})
if not u then
return nil,v
end
if u.StatusCode==200 then
local w=s(u.Body)
if w then
if w.success==true and type(w.data)=="table"and w.data.url then
self.cachedLink=w.data.url
self.cachedTime=os.time()
return self.cachedLink
end
return nil,tostring(w.message or"Failed to get link.")
end
elseif u.StatusCode==429 then
return nil,l
end
return nil,"Failed to get link."
end
function i:_integrityOk(u,v)
if not self.useNonce then
return true
end
return u.hash==h("true".."-"..v.."-"..tostring(self.secret))
end
function i:_redeem(u)
local v=r()
local w={identifier=self:_identifier(),key=u}
if self.useNonce then
w.nonce=v
end
local x,y=self:_send({Url=self:_host().."/public/redeem/"..tostring(self.service),Method="POST",Body=f:JSONEncode(w),Headers=n})
if not x then
return false,y
end
if x.StatusCode==429 then
return false,l
end
if x.StatusCode~=200 then
return false,m
end
local z=s(x.Body)
if not z then
return false,"invalid response from server."
end
if z.success~=true then
local A=tostring(z.message or"request failed.")
if A:sub(1,27)=="unique constraint violation"then
return false,"you already have an active key, please wait for it to expire before redeeming it."
end
return false,A
end
local A=type(z.data)=="table"and z.data or{}
if A.valid~=true then
return false,"key is invalid."
end
if not self:_integrityOk(A,v)then
return false,"failed to verify integrity."
end
return true
end
function i:_verify(u)
local v=r()
local w=self:_host()
.."/public/whitelist/"
..tostring(self.service)
.."?identifier="
..self:_identifier()
.."&key="
..f:UrlEncode(u)
if self.useNonce then
w=w.."&nonce="..v
end
local x,y=self:_send({Url=w,Method="GET"})
if not x then
return false,y
end
if x.StatusCode==429 then
return false,l
end
if x.StatusCode~=200 then
return false,m
end
local z=s(x.Body)
if not z then
return false,"invalid response from server."
end
if z.success~=true then
return false,tostring(z.message or"request failed.")
end
local A=type(z.data)=="table"and z.data or{}
if A.valid==true then
if not self:_integrityOk(A,v)then
return false,"failed to verify integrity."
end
return true
end
if u:sub(1,4)=="KEY_"then
return self:_redeem(u)
end
return false,"key is invalid."
end
function i:CheckKey(u)
u=tostring(u or""):match("^%s*(.-)%s*$")
if u==""then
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
local v,w,x=pcall(self._verify,self,u)
self.requestSending=false
if not v then
return false,tostring(w)
end
return w==true,x
end
function i:Validator()
local u=self
return setmetatable({__isPlatoboost=true,__instance=u},{__call=function(v,w)
return u:CheckKey(w)
end})
end
return i
end
c["components/fx/themes"]=function()
local f=a
local g=f(255,255,255)
local h={}
h.order={"Christmas","Snow","Thanksgiving","Halloween","NewYear","Valentine","Easter","Sakura","Summer","Autumn","Ocean","Galaxy","Neon","Matrix","Sunset","Gold"}
local i={"bg","input","card","stroke","btn2","btn2Hover","text","muted","accent","warn","success","error","submitBg","submitText","glowBase","glowFrom","glowTo"}
h.themes={}
for j,k in pairs({["Amber"]="a0541084440ab0621cce843eba6c26c87a34ffffffffe4c4fffffffff0aad7ffcd6e12126e3206fffffffffffffffffffff0dcffffffffdca0ffb45afff0aa6e3206",["Amethyst"]="1410141813181c161c2820292a242b362f37e9e5ea7d737eebc7f6f0b06c78d28cf07878ebc7f618121ae2dae6ffffffebc7f6ebc7f678d28cfffffff0b06c96beff",["Autumn"]="221a121b140d2f241856442c3e301f503e28faeedabca888de8238ffc86e7ddc91ff7373964820ffffffde8238de8238964820de8238be3c28e6be46788232964820",["Carmim"]="0a0a0a100e0e141111262020201c1c2e2828f0ecec827a7ae62d37f0b06c78d28cf078788b111bffffffff7878ff5a5ac81423e62d37ff7878fffffff0b06c96141e",["Christmas"]="0e20160a1911162d1f34563e203a2a2c4c38faf6eca0bea8ff5252ffc86e7ddc91ff7373be1e2dffffffff5252ff5252be1e2de6323c3cbe64ffffffffd65a961423",["Dark"]="0a0a0a1212121717172e2e2e222222303030ffffff969696fffffff0b06c78d28cf07878424242ffffffffffffffffffd2d2d2ffffffc8c8c88c8c8cf0b06c78d28c",["Easter"]="faf4ffefe7f8f3ecfbd5c5e8e8ddf6dbccf03c2a527e6c94965cd6ffc86e7ddc91ff7373965cd6ffffff965cd6965cd6965cd6ffa0be96d7b4ffd66e96beffbe8cf0",["Galaxy"]="0c081c090616160f2e3426602017422e225aeee8ff988cc4be82ffffc86e7ddc91ff73737c42dcffffffbe82ffbe82ff7c42dcbe82ff64b4ffff78dcffffff7c42dc",["Gold"]="0e0c080a090619150d42371c241e11342b16fff4d6a89870f0c44cffc86e7ddc91ff7373c89c28181000f0c44cf0c44cc89c28f0c44cffe896c89c28ffffff8c6814",["Halloween"]="120a1a0d07141e112a3e26542a193a3a234ef5ebffa087b9ff8a1cffc86e7ddc91ff7373e66c08190a04ff8a1cff8a1ce66c08ff8a1c9646dc6ee650ffffff3c1e50",["Indigo"]="140e3a0f0a2e1c144c322870261d60342a7af0eeff968ecc9684fff0be7878dca0ff788c5440d2ffffffa08cff8c78ff5a46e69684ffc8befffffffff0be785440d2",["Light"]="fffffff0f0f0f5f5f5d8d8d8e8e8e8dadada0a0a0a6e6e6e0a0a0ac474181c9648d23a3a141414ffffff1e1e1e3c3c3c0000000a0a0a5a5a5aa0a0a0e6963232aa64",["Matrix"]="020a04010702051409123a1c081e0d0d2c14c8ffd25ca06c32ff64ffc86e7ddc91ff737314963cffffff32ff6432ff6414963c32ff6496ffaf14963cffffff0a5a28",["Midnight"]="1a2c6812205022387c3e589e2c468e3a56a4ffffffbeccf0ffffffffd68cbeffd7ff96a0345cc4ffffffffffffffffffe2ecffffffffaac8ff6496ffffd68c345cc4",["Neon"]="08080e05050a10101c2c2c4e18182a24243ef0ffff8894b400ffe0ffc86e7ddc91ff7373ff28aaffffff00ffe000ffe0ff28aa00ffe0ff28aafff03c825affffffff",["NewYear"]="090a1806071212142a3632521e1f3c2c2d52fff8e1a8a2beffcf50ffc86e7ddc91ff7373e4b0301e1400ffcf50ffcf50e4b030ffcf50ff5aa050d2ffffffff966eff",["Ocean"]="05182c03122309243e18466c0d3050134068e6f8ff82b4ce3cd6e2ffc86e7ddc91ff7373128caaffffff3cd6e23cd6e2128caa3cd6e28cf0ebffffff3282dcffaa78",["Plant"]="1c5e38174e2e226c413a8c5c2c7a4a388c58ffffffbce2caffffffffd68cc8ffd2ff969660cd7a0e4224ffffffffffffebfff0ffffff96ebaa60cd7affd68cd2ffdc",["Plant-Dark"]="0a0a0a0e100e121613222a241c221d28302aeef2ee7a847c46d66ef0b06c78dc96f07878166534ffffff6eff965af0821eaa4646d66e96f5affffffff0b06c166534",["Sakura"]="341c282a162044263570445a5632446a4055fff0f5d6aabeffaac8ffc86e7ddc91ff7373f688b2340e1effaac8ffaac8f688b2ffaac8ffd7e4fffffff688b2aadc96",["Snow"]="162438111d2f1f30483e5a7c2a405c385272f0f8ffa0bcd6aae1ffffc86e7ddc91ff737378bef00a1e32aae1ffaae1ff78bef0ffffffc8e8ff8cc8ffe1f0ff64a0dc",["Summer"]="083646062d3b0d465924708613566c1c6880fffae8a0d0daffcd42ffc86e7ddc91ff7373ff96322e1400ffcd42ffcd42ff9632ffcd42ff963246dcdcffffffff5f78",["Sunset"]="28122c200e24381a3a66365e4822485e2e5affeee8d6a4b2ff8e64ffc86e7ddc91ff7373e84e68ffffffff8e64ff8e64e84e68ff8e64e84e68ffce6eaa50beffffff",["Thanksgiving"]="26160c1e1109341f115e3b21442a1758371efff0dccca884f59e42ffc86e7ddc91ff7373b85a1cfffffff59e42f59e42b85a1cf59e42c8461effcd5a8c5a28a0281e",["Valentine"]="2e0c1c2509163e12276c2846501a33662442ffecf3dc9eb8ff6996ffc86e7ddc91ff7373e0346cffffffff6996ff6996e0346cff6996ffb4cdffffffe0346cff3c5a",["Violet"]="5e40a24e348c6c4eb4886ccc785ac0886ad0ffffffd6caf2ffffffffd68cc8ffd2ffa0aa3a2070fffffffffffffffffff0e8ffffffffd6beffaa82ffffd68c3a2070"})do
local l={}
for m,n,o in k:gmatch("(%x%x)(%x%x)(%x%x)")do
l[#l+1]=a(tonumber(m,16),tonumber(n,16),tonumber(o,16))
end
local m={confetti={}}
for n,o in ipairs(i)do
m[o]=l[n]
end
for n=1,5 do
m.confetti[n]=l[#i+n]
end
h.themes[j]=m
end
h.fx={Christmas={glyphs={"❄","❄","❄","•","🎄","🎁","⭐"},mode="fall",count=34,lights={f(255,60,60),f(70,220,100),f(255,214,70),f(80,170,255)},greet="Merry Christmas 🎄"},Snow={glyphs={"❄","❅","❆","•","•"},mode="fall",count=46,color=g,greet="Stay warm ⛄"},Thanksgiving={glyphs={"🍂","🍁","🍂","🍁","🦃","🌽","🥧"},mode="fall",count=22,greet="Happy Thanksgiving 🦃"},Halloween={glyphs={"🦇","👻","🎃","🕷","•"},mode="rise",count=20,lights={f(255,138,28),f(150,70,220)},greet="Happy Halloween 🎃"},NewYear={glyphs={"✨","•","✦","🎉"},mode="twinkle",count=28,color=f(255,214,110),fireworks=true,lights={f(255,214,80),g},greet="Happy New Year 🎆"},Valentine={glyphs={"❤","💖","💕","🌹"},mode="rise",count=24,color=f(255,105,150),greet="Happy Valentine's 💘"},Easter={glyphs={"🥚","🐰","🌷","🌼","🐣"},mode="fall",count=18,greet="Happy Easter 🐰"},Sakura={glyphs={"🌸","🌸","🌸","•"},mode="fall",count=28,color=f(255,190,212),greet="Hello Spring 🌸"},Summer={glyphs={"○","○","☀","🌴","🍉"},mode="rise",count=22,color=f(190,240,245),greet="Enjoy Summer ☀"},Autumn={glyphs={"🍂","🍁","🍃"},mode="fall",count=24,greet="Cozy Autumn 🍁"},Ocean={glyphs={"○","○","•","🐠","🐚"},mode="rise",count=26,color=f(150,230,240),greet="Dive In 🌊"},Galaxy={glyphs={"✦","✧","•","•","🪐"},mode="twinkle",count=44,color=f(220,200,255),shooting=true,greet="To The Stars 🚀"},Neon={glyphs={"■","▲","●","◆"},mode="rise",count=24,rainbow=true,greet="Welcome Back ⚡"},Matrix={glyphs={"0","1","ア","カ","サ","7","Z"},mode="matrix",count=46,color=f(50,255,100),greet="Wake up..."},Sunset={glyphs={"•","•","✦"},mode="rise",count=30,color=f(255,190,150),shooting=true,greet="Good Evening 🌇"},Gold={glyphs={"✦","✨","•"},mode="twinkle",count=30,color=f(255,220,120),greet="Welcome, VIP 👑"}}
h.default={glyphs={"•"},mode="rise",count=16,greet="Welcome Back"}
function h.seasonal()
local j=os.date("*t")
local k,l=j.month,j.day
if(k==12 and l>=29)or(k==1 and l<=6)then
return"NewYear"
elseif k==12 then
return"Christmas"
elseif k==1 then
return"Snow"
elseif k==2 then
return l<=15 and"Valentine"or"Snow"
elseif k==3 or k==5 then
return"Sakura"
elseif k==4 then
return"Easter"
elseif k<=8 then
return"Summer"
elseif k==9 then
return"Autumn"
elseif k==10 then
return"Halloween"
end
return"Thanksgiving"
end
return h
end
c["components/fx/sounds"]=function()
local f={}
local g="rbxasset://sounds/electronicpingshort.wav"
local h="rbxasset://sounds/clickfast.wav"
local i="rbxasset://sounds/switch.wav"
local j="rbxasset://sounds/button.wav"
local k={Hover={h,0.18,{{0,1.6}}},Click={j,0.6,{{0,1.15}}},Type={h,0.25,{{0,2.1}}},Toggle={i,0.6,{{0,1}}},Open={g,0.35,{{0,0.8},{0.09,1},{0.18,1.2}}},Close={g,0.35,{{0,1.1},{0.1,0.75}}},Notify={g,0.35,{{0,1.25}}},Warn={g,0.45,{{0,0.9},{0.14,0.9}}},Error={g,0.55,{{0,0.6},{0.13,0.45}}},Success={g,0.55,{{0,1},{0.1,1.26},{0.2,1.5},{0.32,2}}},Theme={g,0.4,{{0,1.5},{0.08,1.8}}},Firework={i,0.25,{{0,0.6}}}}
function f.new(l,m,n,o)
local self={enabled=m,volume=n}
local q={}
local function r(s,t,u)
if not self.enabled or not l.Parent then
return
end
pcall(function()
local v=Instance.new("Sound")
v.SoundId=s
v.Volume=t*self.volume
v.PlaybackSpeed=u
v.Parent=l
v:Play()
task.delay(3,function()
v:Destroy()
end)
end)
end
function self.play(s)
local t=k[s]
if not t then
return
end
local u=os.clock()
if q[s]and u-q[s]<0.05 then
return
end
q[s]=u
local v=o and o[s]
if v then
local w=tostring(v)
if w:match("^%d+$")then
w="rbxassetid://"..w
end
r(w,t[2],1)
return
end
for w,x in ipairs(t[3])do
if x[1]==0 then
r(t[1],t[2],x[2])
else
task.delay(x[1],r,t[1],t[2],x[2])
end
end
end
return self
end
return f
end
c["components/fx/particles"]=function()
local f={}
local g=math.random
local function h(i,j)
return i+(j-i)*g()
end
function f.new(i,j)
local self={}
local l={}
local m={}
local n={}
local o=nil
local p,q,r=0,2,1.5
local function s(t,u,v)
local w=Instance.new("TextLabel")
w.AnchorPoint=Vector2 .new(0.5,0.5)
w.Size=b(0,u+6,0,u+6)
w.BackgroundTransparency=1
w.BorderSizePixel=0
w.Font=Enum.Font.Gotham
w.Text=t
w.TextSize=u
w.TextColor3=v
w.Parent=i
return w
end
local function t(u,v,w,x)
local y=Instance.new("Frame")
y.AnchorPoint=Vector2 .new(0.5,0.5)
y.Position=b(u,0,0,v)
y.Size=b(0,w,0,w)
y.BackgroundColor3=x
y.BorderSizePixel=0
local z=Instance.new("UICorner")
z.CornerRadius=UDim.new(1,0)
z.Parent=y
y.Parent=i
return y
end
local function u(v,w)
local x=o.mode
v.x=g()
v.phase=g()*math.pi*2
if x=="fall"then
v.y=w and g()or-0.08
v.vy=h(0.07,0.2)
v.sway=h(0.005,0.035)
v.spin=h(-60,60)
elseif x=="rise"then
v.y=w and g()or 1.08
v.vy=-h(0.05,0.16)
v.sway=h(0.005,0.04)
v.spin=h(-25,25)
elseif x=="matrix"then
v.y=w and g()or-h(0.05,0.5)
v.vy=h(0.2,0.55)
v.sway=0
v.spin=0
else
v.y=g()
v.vy=h(-0.01,0.01)
v.sway=0.004
v.spin=h(-15,15)
end
end
function self.setSpec(v,w)
o=v
for x,y in ipairs(l)do
y.label:Destroy()
end
for x,y in ipairs(m)do
y.dot:Destroy()
end
for x in pairs(n)do
x:Destroy()
end
l,m,n={},{},{}
local x=math.floor(o.count*j)
for y=1,x do
local z=o.glyphs[(y-1)%#o.glyphs+1]
local A=g(9,18)
if z=="•"then
A=g(8,16)
end
local B=o.color or w[g(#w)]
local C={label=s(z,A,B),alpha=h(0.25,0.65)}
C.label.TextTransparency=C.alpha
u(C,true)
C.label.Position=b(C.x,0,C.y,0)
l[#l+1]=C
end
if o.lights then
local y=24
for z=1,y do
local A=o.lights[(z-1)%#o.lights+1]
local B=(z%4==0 or z%4==1)and 4 or 7
m[#m+1]={dot=t((z-0.5)/y,B,5,A),group=z%3}
end
end
end
local function v(w,x)
n[w]=true
task.delay(x,function()
if n[w]then
n[w]=nil
w:Destroy()
end
end)
end
function self.firework(w,x,y,z)
for A=1,18 do
local B=(A/18)*math.pi*2
local C=h(28,55)
local D=t(x,0,4,z)
D.Position=b(x,0,y,0)
w(D,0.8,{Position=b(x,math.cos(B)*C,y,math.sin(B)*C+10),BackgroundTransparency=1,Size=b(0,1,0,1)},Enum.EasingStyle.Quint)
v(D,0.85)
end
end
local function w(x,y)
local z,A=h(0.1,0.7),h(0.02,0.4)
local B=Instance.new("Frame")
B.AnchorPoint=Vector2 .new(0.5,0.5)
B.Position=b(z,0,A,0)
B.Size=b(0,36,0,2)
B.Rotation=25
B.BackgroundColor3=y
B.BorderSizePixel=0
local C=Instance.new("UIGradient")
C.Transparency=NumberSequence.new(1,0)
C.Parent=B
B.Parent=i
x(B,0.8,{Position=b(z+0.3,0,A+0.24,0),BackgroundTransparency=1})
v(B,0.85)
end
function self.step(x,y,z,A)
if not o then
return
end
p+=x
for B,C in ipairs(l)do
C.y+=C.vy*x
local D=C.label
D.Position=b(C.x+math.sin(p*1.3+C.phase)*C.sway,0,C.y,0)
if C.spin~=0 then
D.Rotation=math.sin(p*0.8+C.phase)*C.spin
end
if o.mode=="twinkle"then
D.TextTransparency=0.2+0.75*(0.5+0.5*math.sin(p*2.2+C.phase*3))
elseif o.mode=="matrix"and g()<x*3 then
D.Text=o.glyphs[g(#o.glyphs)]
end
if o.rainbow then
D.TextColor3=Color3 .fromHSV((p*0.12+C.phase/6.3)%1,0.8,1)
end
if C.y>1.1 or C.y<-0.6 or(o.mode=="rise"and C.y<-0.1)then
u(C,false)
end
end
local B=math.floor(p*2.5)%3
for C,D in ipairs(m)do
D.dot.BackgroundTransparency=(D.group==B)and 0 or 0.65
end
if o.shooting and p>=q then
q=p+h(1.8,4)
w(y,a(255,255,255))
end
if o.fireworks and p>=r then
r=p+h(1.1,2.4)
self.firework(y,h(0.1,0.9),h(0.12,0.55),z[g(#z)])
if A then
A()
end
end
end
return self
end
return f
end
c["components/fx/effects"]=function()
local f=game:GetService("RunService")
local g=game:GetService("UserInputService")
local h=e("components/fx/themes")
local i=e("components/fx/sounds")
local j=e("components/fx/particles")
local k={}
local l=a(255,255,255)
local function m(n)
return n.UserInputType==Enum.UserInputType.MouseButton1 or n.UserInputType==Enum.UserInputType.Touch
end
function k.new(n)
local o,p,q,r,s,t=n.root,n.canvas,n.tween,n.C,n.state,n.cfg
local u=n.asBool
local v={}
local w=u(t.Animations,true)
local x=u(t.Particles,true)
local y=math.clamp(tonumber(t.ParticleAmount)or 1,0,3)
local z=i.new(o,u(t.SoundEnabled,true)and t.Sounds~=false and not n.muted,math.clamp(tonumber(t.Volume)or 0.5,0,1),type(t.Sounds)=="table"and t.Sounds or nil)
v.sounds=z
v.play=z.play
local A=Instance.new("CanvasGroup")
A.Name="Particles"
A.Size=b(1,0,1,0)
A.BackgroundTransparency=1
A.BorderSizePixel=0
A.GroupTransparency=1
A.ZIndex=0
local B=Instance.new("UICorner")
B.CornerRadius=UDim.new(0,10)
B.Parent=A
A.Parent=p
local C=j.new(A,x and y or 0)
local D
if x and u(t.ScreenParticles,false)then
local E=Instance.new("Frame")
E.Name="ScreenParticles"
E.Size=b(1,0,1,0)
E.BackgroundTransparency=1
E.BorderSizePixel=0
E.ZIndex=0
E.Visible=false
E.Parent=o
D=j.new(E,y*1.4)
v.screen=E
end
local E=Instance.new("UIGradient")
E.Enabled=false
E.Parent=n.borderStroke
local F
local G=false
local H=h.default
local I=0
function v.setTheme(J)
H=h.fx[J]or h.default
local K=H
C.setSpec(K,r.confetti)
if D then
D.setSpec(K,r.confetti)
end
E.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,r.accent),ColorSequenceKeypoint.new(0.5,r.confetti[2]),ColorSequenceKeypoint.new(1,r.confetti[4])})
if F then
F.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,l),ColorSequenceKeypoint.new(0.4,l),ColorSequenceKeypoint.new(0.5,r.accent:Lerp(r.muted,0.35)),ColorSequenceKeypoint.new(0.6,l),ColorSequenceKeypoint.new(1,l)})
end
if v.greet then
v.greet.Text=K.greet
end
end
function v.show(J)
G=J
q(A,0.4,{GroupTransparency=J and 0 or 1})
if v.screen then
v.screen.Visible=J
end
end
function v.border(J)
if J then
E.Enabled=true
q(n.borderStroke,0.6,{Transparency=0.15,Color=l})
else
E.Enabled=false
n.borderStroke.Color=r.accent
end
end
local J=f.Heartbeat:Connect(function(J)
if not G then
return
end
J=math.min(J,0.1)
C.step(J,q,r.confetti,function()
v.play("Firework")
end)
if D then
D.step(J,q,r.confetti)
end
if w then
I=(I+J*70)%360
E.Rotation=I
if F then
F.Offset=Vector2 .new(((os.clock()*0.55)%2.6)-1.3,0)
end
if v.logo then
v.logo.Rotation=math.sin(os.clock()*1.6)*5
v.logo.Position=b(0,22,0,20+math.floor(math.sin(os.clock()*2.2)*2+0.5))
end
end
end)
o.Destroying:Connect(function()
J:Disconnect()
end)
function v.shimmer(K)
if not w then
return
end
F=Instance.new("UIGradient")
F.Parent=K
end
function v.typewriter(K,L)
if not w or not K then
return
end
local M=K.Text
local N=utf8 .len(M)or#M
K.MaxVisibleGraphemes=0
task.spawn(function()
for O=1,N do
if K.Parent==nil or K.Text~=M then
break
end
K.MaxVisibleGraphemes=O
if O%2==0 then
v.play("Type")
end
task.wait(L or 0.045)
end
K.MaxVisibleGraphemes=-1
end)
end
local function K(L,M)
local N=L:FindFirstChildOfClass("UIPadding")
local O=N and N.PaddingLeft.Offset or 0
local P=N and N.PaddingTop.Offset or 0
local Q=L.AbsolutePosition
local R=M.Position.X-Q.X-O
local S=M.Position.Y-Q.Y-P
local T=Instance.new("Frame")
T.Name="Ripple"
T.AnchorPoint=Vector2 .new(0.5,0.5)
T.Position=b(0,R,0,S)
T.Size=b(0,0,0,0)
T.BackgroundColor3=r.text
T.BackgroundTransparency=0.7
T.BorderSizePixel=0
local U=Instance.new("UICorner")
U.CornerRadius=UDim.new(1,0)
U.Parent=T
T.Parent=L
local V=math.max(L.AbsoluteSize.X,L.AbsoluteSize.Y)*1.6
q(T,0.5,{Size=b(0,V,0,V),BackgroundTransparency=1})
task.delay(0.55,function()
T:Destroy()
end)
end
function v.button(L,M)
M=M or{}
local N
if M.scale and w then
local O,P,Q=L.AnchorPoint,L.Position,L.Size
L.Position=b(P.X.Scale+(0.5-O.X)*Q.X.Scale,P.X.Offset+math.floor((0.5-O.X)*Q.X.Offset),P.Y.Scale+(0.5-O.Y)*Q.Y.Scale,P.Y.Offset+math.floor((0.5-O.Y)*Q.Y.Offset))
L.AnchorPoint=Vector2 .new(0.5,0.5)
N=Instance.new("UIScale")
N.Parent=L
end
if M.ripple and w then
L.ClipsDescendants=true
end
local O=false
local function P(Q,R)
if N then
q(N,R,{Scale=Q},Enum.EasingStyle.Back)
end
end
L.MouseEnter:Connect(function()
if not s.ready or s.closing then
return
end
O=true
if not M.silent then
v.play("Hover")
end
P(M.scale,0.2)
local Q=M.glow and L:FindFirstChildOfClass("UIStroke")
if Q then
q(Q,0.2,{Color=r.accent})
end
if M.wiggle and w then
q(M.wiggle,0.1,{Rotation=-18})
task.delay(0.1,function()
q(M.wiggle,0.12,{Rotation=14})
task.delay(0.12,function()
q(M.wiggle,0.18,{Rotation=0},Enum.EasingStyle.Back)
end)
end)
end
end)
L.MouseLeave:Connect(function()
O=false
P(1,0.2)
local Q=M.glow and L:FindFirstChildOfClass("UIStroke")
if Q then
q(Q,0.2,{Color=r.stroke})
end
end)
L.InputBegan:Connect(function(Q)
if not m(Q)or not s.ready or s.closing then
return
end
if not M.silent then
v.play("Click")
end
P(0.93,0.08)
if M.ripple and w then
K(L,Q)
end
end)
L.InputEnded:Connect(function(Q)
if m(Q)then
P(O and M.scale or 1,0.25)
end
end)
end
function v.shine(L)
if not w then
return
end
local M=L:FindFirstChildOfClass("UIPadding")
local N=M and M.PaddingLeft.Offset or 0
L.ClipsDescendants=true
local O=Instance.new("Frame")
O.Name="Shine"
O.Size=b(0,28,2,0)
O.AnchorPoint=Vector2 .new(0.5,0.5)
O.Position=b(0,-N-40,0.5,0)
O.Rotation=20
O.BackgroundColor3=l
O.BackgroundTransparency=0.65
O.BorderSizePixel=0
local P=Instance.new("UIGradient")
P.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.5,0),NumberSequenceKeypoint.new(1,1)})
P.Parent=O
O.Parent=L
task.spawn(function()
while O.Parent do
task.wait(2.8)
if G and s.ready and not s.closing then
O.Visible=true
O.Position=b(0,-N-40,0.5,0)
q(O,0.7,{Position=b(1,40,0.5,0)},Enum.EasingStyle.Sine)
task.wait(0.75)
end
O.Visible=false
end
end)
O.Visible=false
end
function v.polish(L)
local M=Instance.new("UIGradient")
M.Rotation=90
M.Color=ColorSequence.new(l,a(205,205,205))
M.Parent=L
end
function v.hover(L,M,N)
L.MouseEnter:Connect(function()
if s.ready and not s.closing then
q(L,0.15,{BackgroundColor3=r[N]})
end
end)
L.MouseLeave:Connect(function()
q(L,0.2,{BackgroundColor3=r[M]})
end)
end
local L={}
function v.entrance(M)
if not w then
return
end
for N,O in ipairs(M)do
L[O]=L[O]or O.Position
local P=L[O]
O.Position=P+b(0,0,0,14)
task.delay(N*0.025,function()
q(O,0.4,{Position=P},Enum.EasingStyle.Back)
end)
end
end
function v.input(M,N)
M.Focused:Connect(function()
local O=N:FindFirstChildOfClass("UIStroke")
if O then
q(O,0.2,{Color=r.accent,Thickness=2})
end
v.play("Toggle")
end)
M.FocusLost:Connect(function()
local O=N:FindFirstChildOfClass("UIStroke")
if O then
q(O,0.2,{Color=r.stroke,Thickness=1})
end
end)
M:GetPropertyChangedSignal("Text"):Connect(function()
if g:GetFocusedTextBox()==M then
v.play("Type")
end
end)
end
local M=false
function v.shake(N)
if M or not w then
return
end
M=true
local O=N.Position
task.spawn(function()
for P,Q in ipairs({-9,8,-6,5,-3,2,0})do
q(N,0.045,{Position=O+b(0,Q,0,0)})
task.wait(0.05)
end
N.Position=O
M=false
end)
end
function v.celebrate(N)
v.play("Success")
if not w then
return
end
for O=1,20 do
local P=(O/20)*math.pi*2
local Q=80+math.random()*100
local R=Instance.new("TextLabel")
R.AnchorPoint=Vector2 .new(0.5,0.5)
R.Position=b(0.5,0,0.5,-12)
R.Size=b(0,24,0,24)
R.BackgroundTransparency=1
R.Text=H.glyphs[(O-1)%#H.glyphs+1]
R.TextSize=math.random(12,20)
R.TextColor3=r.confetti[math.random(#r.confetti)]
R.ZIndex=4
R.Parent=N
q(R,1,{Position=b(0.5,math.cos(P)*Q,0.5,-12+math.sin(P)*Q*0.6),Rotation=math.random(-180,180)},Enum.EasingStyle.Quint)
task.delay(0.55,function()
q(R,0.5,{TextTransparency=1})
end)
task.delay(1.1,function()
R:Destroy()
end)
end
for O,P in ipairs({0.2,0.8,0.5})do
task.delay(O*0.18,function()
C.firework(q,P,0.25+(O%2)*0.12,r.confetti[O])
end)
end
end
return v
end
return k
end
c["variables"]=function()
return{Title="KOD",Description="Key System",Logo="rbxassetid://135012855003966",Theme="Auto",SaveTheme=true,Animations=true,Particles=true,ParticleAmount=1,ScreenParticles=false,SoundEnabled=true,Volume=0.5,Folder="KOD-HUB",getkey=true,Intro="true",startintro_size=80,squareintro_time=1.2,squarecontorn="true",Changelogocolor=true,Changeiconscolor=true,ChangeTheme=true,discord_link="",website_link="",Discord="true",Website="false",Informations="true",NotifStyle="1",SupportedGames={},Callback=function(f)
end}
end
local f={}
function f.new(g)
return e("components/window/ui").new(g)
end
local function g(h,i)
if h==f then
return i
end
return h
end
function f.SetGetkeyTitle(h,i)
e("components/window/ui").SetGetkeyTitle(g(h,i))
return f
end
function f.SetGetkeyIcon(h,i)
e("components/window/ui").SetGetkeyIcon(g(h,i))
return f
end
function f.SetNotifStyle(h,i)
e("components/window/ui").SetNotifStyle(g(h,i))
return f
end
f.NotifStyle=f.SetNotifStyle
function f.GetMethod(h,i)
return e("components/window/ui").GetMethod(g(h,i))
end
function f.SetUIFont(h,i)
e("components/window/ui").SetUIFont(g(h,i))
return f
end
function f.SetTitleFont(h,i)
e("components/window/ui").SetTitleFont(g(h,i))
return f
end
f.Jnkie=e("utilities/jnkie")
return f
