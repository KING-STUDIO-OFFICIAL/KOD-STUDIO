local a=game:GetService('TweenService')local b=game:GetService(
'UserInputService')local c=game:GetService('GuiService')local d=game:GetService(
'RunService')local e=game:GetService('HttpService')local f=game:GetService(
'Players')local g=f.LocalPlayer local h={}local i={}h.Name='KodUI'h.Version
='4.14.1'h.Flags={}h.Windows={}i.LIB_NAME='KodUI'i.LOG_PREFIX=
'[KodUI] 'i.GUI_NAME='KodUI'i.FONT_FOLDER='KodUIFonts'i.
ATTR_NO_THEME='KodUINoTheme'i.ATTR_NO_DRAG='NoDrag'i.ATTR_HIDDEN=
'KodUIHidden'i.ATTR_STROKE_BASE='KodUIStrokeBase'local function log(j)warn(i
.LOG_PREFIX..tostring(j))end local j={}local k={}for l in string.gmatch(
[[AU AbsoluteContentSize AbsoluteSize Accent AccentDark Active ActiveOnly AliveCheck Always Anonymous Asc Australia AutoLoad AutoSave BR Background BackgroundColor3 BackgroundTransparency Backspace BasePart Began Body Bold BottomRight Brazil Button ButtonRow Buttons CA CFrame Callback Canada Cancel CancelText CanvasGroup Caption Changed Changes ClearOnFocus Close CloseOnBackdrop Code Collapsed Color Color3 ColorPicker Configs ConfigurationSaving Confirm ConfirmText ConfirmTimeout Content ContentProvider Copied Copy Copyable CoreGui Create CurrentKeybind CurrentOption CurrentValue Custom CustomFont DE Danger Date DateFormat Decal Default DefaultState Delay Delete Depends DependsOn Desc Description Details Discord DiscordButton DiscordLink Divider Dropdown Duration Element EmptyText Enabled Ended Enter Entries Enum EnumItem Error ErrorNotifications Esc Example ExcludeSelf Executor Expired Expiry FPS FR FileName Flag Folder FolderName Format Frame France Free GET Game Germany GetActive GetKey Glow Greeting Group GuiButton GuiName GuiObject GuiService HWID HasKey Header HeaderItems Height Hold Home HttpService Humanoid HumanoidRootPart IN Icon Image ImageButton ImageColor3 ImageLabel ImageRectPosition ImageRectSize ImageTransparency Increment India Info Input Instance JP Japan KeepOnScreen Key KeyInfo KeyPanel Keybind Keybinds LAlt LCtrl LShift Label Language Lifetime Lighting Load Loading LoadingDuration LoadingSteps LoadingSubtitle LoadingText LoadingTitle Localization Lock Locked LockedReason Loop LoopDelay Lowest Main MarketplaceService Max MaxDistance MaxHeight MaxLength MaxNotifications MaxSize Medium Membership Merge Message Method Min MinSize MobileButton MobileIcon Mode Model MinimizeButton Mono Monospace Monthly Multi MultiLine Multiline MultipleOptions Muted NL Name KodUIHidden KodUI KodUIBlur KodUIFonts KodUILoc KodUILocPlaceholderText KodUILocText KodUINoTheme Netherlands NoDrag None Not Notification NotificationPosition Notifications Numeric OK OnCancel OnChanged OnClose OnRelease Open OpenButton Opened Options Page Pages Paragraph Parent Ping Placeholder PlaceholderColor3 PlaceholderText Player PlayerGui Players Popup Position Prefix Premium PremiumBanner PremiumButton Perks Price PopupDelay Cooldown HeaderButton ExpiryButtons OnClick OnShown ShowWithoutKey ButtonText Link PremiumLink PremiumText Primary Profile Progress Qd Qn RAlt RCtrl RShift Radius Range Region RegionCity Regular Reminders Render Reset ResetOnUnload Resizable RunService SG Save Scale ScaleType ScreenGui ScrollBarImageColor3 ScrollingFrame Search SearchAfter SearchPlaceholder SearchResults Secondary Section SectionName Sections SemiBold Session ShowFPS ShowPing ShowPromo ShowTime Sidebar SidebarCollapsed Singapore Size Slider Sound Space Standard Stat Stats Step Stepper Stroke StrokeHover Studio Style Subtitle Success Suffix Surface Surface2 Surface3 Tab TabIcon TabSection Tabs Tag TeamCheck TeleportService Tertiary Text TextArea TextBounds TextBox TextButton TextColor3 TextLabel TextScale TextSize TextTransparency Texture Theme ThemeName Time TimeFormat Title Toggle ToggleUIKeybind Tooltip Top TotalTime TouchOnly TransitionIn TransitionOut Translations Transparency TweenService Type TypeName TypeNames UDim2 UICorner UIGradient UIGridLayout UIListLayout UIPadding UIScale UISizeConstraint UIStroke Unavailable Unknown Update UpdateRate Uptime Usage UseDisplayName User UserInputService UserInputType Value Values Variant Vector2 Vector3 Version VirtualUser Visible Volume Warning Weekly Weights Welcome Window Appearance WindowRadius CardRadius CardBorder SidebarWidth Spacing Shadow TabHighlight Fill Outline Data Labels Texts Protected Badge TimeLeft NoKey NeverExpires Ends Ocean Crimson Amber Violet Slate Obsidian Mint Light Badge Settings SettingsTab AccentPicker Interface Server Unload History FlagPrefix Socials Donations Links Url URL Robux AssetId ShirtId GamePassId PassId Address Goal Target Current Thanks ThanksTitle OnDonate ShowOnHome Tiers Amount Currency Network Wallet Depth InnerShadow ScrollFades RememberTab IncludeSelf DisplayNames MaxLines Timestamps AutoScroll EmptyText Status Hidden Build PerGame IgnoreGameProcessed OnResult Elements Element Url Current Notify Author ToggleKey HideSearchBar SideBarWidth Folder Transparent Values AllowNone InputIcon Opened ImageSize Thumbnail ThumbnailSize ScrollBarEnabled Checkbox MinimizedBar MiniBar KeySystem Hide Note SaveKey Check Validate Verify Keys KeyLink GetKeyText SubmitText CanClose OnSuccess OnFail Toggles Restore Logo Discord CloseAction ConfirmClose Particles   Invite Profile LanguagePicker Sounds SoundVolume Animations Steps InputTitle FooterText SavedNotice Timer]]
,'%S+')do j[l]=true k[string.lower(l)]=l end local l={}local function 
editDistance(m:string,n:string):number local o,p=string.len(m),string.len(n)if
math.abs(o-p)>2 then return 3 end local q={}for r=1,p+1 do q[r]=r-1 end for r=1,
o do local s={r}local t=r for u=1,p do local v=string.sub(m,r,r)==string.sub(n,u
,u)and 0 or 1 local w=math.min(q[u+1]+1,s[u]+1,q[u]+v)s[u+1]=w t=math.min(t,w)
end if t>2 then return 3 end q=s end return q[p+1]end local function 
suggestOption(m)local n=string.lower(m)local o,p=nil,#m<=5 and 1 or 2 for q in
pairs(j)do local r=editDistance(n,string.lower(q))if r<=p then if r<p or not o
then o,p=q,r end end end return o end local function checkOptionKeys(m)for n,o
in pairs(m)do if type(n)=='string'and not j[n]and#n>=3 then local p=k[string.
lower(n)]if p then if m[p]==nil then m[p]=o end if not l[n]then l[n]=true log((
[[option '%s' should be written '%s' (capital letters matter). KodUI used it as '%s' for you.]]
):format(n,p,p))end elseif not l[n]then local q=suggestOption(n)if q then l[n]=
true log(("unknown option '%s'. Did you mean '%s'?"):format(n,q))end end end end
end local function normalizeOptions(m,n)local o={}if type(m)=='string'then o.
Name=m elseif type(m)=='table'then for p,q in pairs(m)do o[p]=q end
checkOptionKeys(o)end local p=o.Value if type(p)=='table'and(p.Min~=nil or p.Max
~=nil or p.Default~=nil)and p[1]==nil then o.Min=o.Min or p.Min o.Max=o.Max or p
.Max if o.Default==nil then o.Default=p.Default end o.Value=p.Default end if o.
Options==nil and type(o.Values)=='table'then o.Options=o.Values end for q,r in
pairs(n or{})do if o[r]==nil and o[q]~=nil then o[r]=o[q]end end if type(o.Range
)=='table'then o.Min=o.Min or o.Range[1]o.Max=o.Max or o.Range[2]end return o
end local m=debug.info(1,'s')h.Errors={}h.ErrorNotifications=true h.
_errorListeners={}local n={}local function captureError(o)local p,q for r=2,40
do local s,t=debug.info(r,'sl')if s==nil then break end if s~=m and s~='[C]'and
t and t>0 then p,q=s,t break end end local r=''pcall(function()local s=string.
split(debug.traceback()or'','\n')local t=1 for u,v in ipairs(s)do if v:find(
'captureError',1,true)then t=u+1 break end end r=table.concat(s,'\n',t)end)
return{Error=o,Traceback=r,Source=p,Line=q}end local function describeError(o)
local p=tostring(o)local q,r,s=p:match('^(.-):(%d+): (.*)$')if q and#q<200 and
not q:find('\n')then return s,tonumber(r),q end return p,nil,nil end local 
function reportError(o,p)if type(p)~='table'then p={Error=p,Traceback=''}end
local q,r,s=describeError(p.Error)local t=s~=nil and s==m if t or not r then r=p
.Line or r end local u={Where=o,Message=q,Line=r,InsideLibrary=t,Raw=tostring(p.
Error),Traceback=p.Traceback or'',Time=os.time()}table.insert(h.Errors,u)if#h.
Errors>50 then table.remove(h.Errors,1)end local v=o..'\0'..q local w=os.clock()
if n[v]and w-n[v]<2 then return u end n[v]=w u.Summary=q..(r and(' (line '..r..
')')or'')warn(('%serror in %s: %s\n%s'):format(i.LOG_PREFIX,o,u.Summary,u.
Traceback))for x,y in ipairs(table.clone(h._errorListeners))do pcall(y,u)end if
h.ErrorNotifications~=false and type(h._showErrorToast)=='function'then pcall(h.
_showErrorToast,u)end return u end local function runProtected(o,p,...)if type(p
)~='function'then return false end local q,r=xpcall(p,captureError,...)if not q
then reportError(o,r)end return q,r end local function safeCall(o,...)if type(o)
~='function'then return end runProtected('a callback',o,...)end local o={
'Background','Surface','Surface2','Surface3','Stroke','StrokeHover','Accent',
'AccentDark','Text','Muted','Glow','Warning','Success','Error'}local function 
rgb(p,q,r)return Color3.fromRGB(p,q,r)end i.STATUS_COLORS={Warning=rgb(240,176,
108),Success=rgb(150,220,170),Error=rgb(240,120,120)}local function 
withStatusColors(p)for q,r in pairs(i.STATUS_COLORS)do if p[q]==nil then p[q]=r
end end return p end h.Themes={Default=withStatusColors({Background=rgb(11,9,17),Surface=rgb(16,13,24),Surface2=rgb(25,20,37),Surface3=rgb(37,30,55),Stroke=rgb(47,38,70),StrokeHover=rgb(120,88,180),Accent=rgb(158,78,255),AccentDark=rgb(22,10,40),Text=rgb(238,235,247),Muted=rgb(158,152,178),Glow=rgb(206,170,255)})}h.Theme=table.clone(h.Themes.Default)h.ThemeName='Default'h
.Assets={Shadow='rbxassetid://6014261993',Glow='rbxassetid://8992230677',Logo='rbxassetid://83103713233711',ResizeGrip='rbxassetid://120997033468887'}i.
DEFAULT_FONT_FAMILY='rbxasset://fonts/families/GothamSSm.json'i.TEXT_WEIGHTS={
Regular=Enum.FontWeight.Medium,Medium=Enum.FontWeight.Bold,Bold=Enum.FontWeight.
Bold}h.Fonts={Regular=Font.new(i.DEFAULT_FONT_FAMILY,i.TEXT_WEIGHTS.Regular),
Medium=Font.new(i.DEFAULT_FONT_FAMILY,i.TEXT_WEIGHTS.Medium),Bold=Font.new(i.
DEFAULT_FONT_FAMILY,i.TEXT_WEIGHTS.Bold)}local p={ValleySans={Regular=
[[https://raw.githubusercontent.com/HelsinkiTypeStudio/valley-sans/main/fonts/ttf/ValleySans-Regular.ttf]]
,Medium=
[[https://raw.githubusercontent.com/HelsinkiTypeStudio/valley-sans/main/fonts/ttf/ValleySans-Medium.ttf]]
,SemiBold=
[[https://raw.githubusercontent.com/HelsinkiTypeStudio/valley-sans/main/fonts/ttf/ValleySans-SemiBold.ttf]]
}}local q={Regular={400,Enum.FontWeight.Regular},Medium={500,Enum.FontWeight.
Medium},SemiBold={600,Enum.FontWeight.SemiBold},Bold={700,Enum.FontWeight.Bold}}
function h:SetFont(r)local s if typeof(r)=='EnumItem'then local t,u=pcall(Font.
fromEnum,r)s=t and u and u.Family or nil elseif type(r)=='string'and r~=''then
if r:find('^rbxasset')then s=r else s='rbxasset://fonts/families/'..r:gsub('%s',
'')..'.json'end end if not s then log(
'SetFont needs a font name like "Montserrat" or an Enum.Font')return false end
local t=h.Fonts t.Regular=Font.new(s,i.TEXT_WEIGHTS.Regular)t.Medium=Font.new(s,
i.TEXT_WEIGHTS.Medium)t.Bold=Font.new(s,i.TEXT_WEIGHTS.Bold)return true end
function h:LoadFont(r)r=normalizeOptions(r,{})if type(writefile)~='function'or
type(isfile)~='function'or type(getcustomasset)~='function'then log(
'custom fonts need writefile, isfile and getcustomasset')return false end local
s=r.Name or'CustomFont'local t=r.Weights or p[s]if type(t)~='table'then log(
'no font weights for '..s)return false end local u=r.Folder or i.FONT_FOLDER
pcall(function()if type(isfolder)=='function'and type(makefolder)=='function'and
not isfolder(u)then makefolder(u)end end)local v={}local w={}for x,y in pairs(t)
do local z=q[x]if z then local A=u..'/'..s..'-'..x..'.ttf'local B=true if not
isfile(A)then B=pcall(function()writefile(A,game:HttpGet(y))end)end local C,D=
false,nil if B then C,D=pcall(getcustomasset,A)end if B and C and D then w[x]=
true table.insert(v,{name=x,weight=z[1],style='normal',assetId=D})else log(
'could not download the '..x..' weight of '..s)end end end if#v==0 then return
false end local x=u..'/'..s..'.json'local y=pcall(function()writefile(x,e:
JSONEncode({name=s,faces=v}))end)if not y then return false end local z,A=pcall(
getcustomasset,x)if not z or not A then return false end local function fontFor(
B,C)local D=q[B]if D and w[B]then return Font.new(A,D[2])end return C end local
B=h.Fonts B.Regular=fontFor('Regular',B.Regular)B.Medium=fontFor('Medium',
fontFor('Regular',B.Medium))B.Bold=fontFor('SemiBold',fontFor('Bold',B.Bold))
return true end i.ICON_PACK_URL=
[[https://raw.githubusercontent.com/Footagesus/Icons/refs/heads/main/lucide/dist/Icons.lua]]
local r local s=false local function getIconPack()if r~=nil then return r end if
s then local t=0 while r==nil and t<15 do t+=task.wait(0.05)end return r or
false end s=true local t,u=pcall(function()return loadstring(game:HttpGet(i.
ICON_PACK_URL))()end)if t and type(u)=='table'then r=u else r=false log(
'lucide icons unavailable: '..tostring(u))end s=false return r end task.spawn(
getIconPack)function h:PreloadIcons()return getIconPack()~=false end local t={[
'logo-discord']={'rbxassetid://86699749765447',Vector2.new(256,0),Vector2.new(
128,128)},['logo-github']={'rbxassetid://86699749765447',Vector2.new(128,128),
Vector2.new(128,128)},['logo-facebook']={'rbxassetid://86699749765447',Vector2.
new(512,0),Vector2.new(128,128)},['logo-x']={'rbxassetid://86699749765447',
Vector2.new(512,512),Vector2.new(128,128)},['logo-reddit']={
'rbxassetid://86699749765447',Vector2.new(128,384),Vector2.new(128,128)},[
'logo-whatsapp']={'rbxassetid://86699749765447',Vector2.new(640,640),Vector2.
new(128,128)},['logo-google']={'rbxassetid://86699749765447',Vector2.new(384,128
),Vector2.new(128,128)},['logo-visa']={'rbxassetid://86699749765447',Vector2.
new(256,640),Vector2.new(128,128)},['logo-mastercard']={
'rbxassetid://86699749765447',Vector2.new(0,256),Vector2.new(128,128)},[
'logo-youtube']={'rbxassetid://74032637954135',Vector2.new(480,864),Vector2.new(
96,96)},['logo-instagram']={'rbxassetid://122943914188262',Vector2.new(768,864),
Vector2.new(96,96)},['logo-twitch']={'rbxassetid://74032637954135',Vector2.new(
768,192),Vector2.new(96,96)},['logo-telegram']={'rbxassetid://107947096000444',
Vector2.new(96,672),Vector2.new(96,96)},['logo-pinterest']={
'rbxassetid://130202200859762',Vector2.new(288,0),Vector2.new(96,96)},[
'logo-threads']={'rbxassetid://107947096000444',Vector2.new(864,672),Vector2.
new(96,96)},['logo-bitcoin']={'rbxassetid://90196769916139',Vector2.new(0,0),
Vector2.new(96,96)}}t.discord=t['logo-discord']t['logo-twitter']=t['logo-x']
local function resolveIcon(u)if type(u)=='string'and t[string.lower(u)]then
local v=t[string.lower(u)]return v[1],v[2],v[3]end if typeof(u)=='table'then
return u.Image,u.RectOffset,u.RectSize end if type(u)=='number'then return
'rbxassetid://'..tostring(u)end if type(u)~='string'or u==''then return nil end
if u:find('^rbx%a*://')or u:find('^http')then return u end local v=u:gsub(
'^lucide:','')local w=getIconPack()if not w then return nil end local x=(w.Icons
and w.Icons[v])or w[v]if type(x)=='table'then local y=x.Image if type(y)==
'number'then y='rbxassetid://'..tostring(y)end local z=w.Spritesheets and w.
Spritesheets[tostring(y)]or y return z,x.ImageRectPosition,x.ImageRectSize
elseif type(x)=='string'then return x end log('unknown lucide icon: '..v)return
nil end local u=h.Theme local v=h.Assets local w=h.Fonts local x=b.TouchEnabled
and not b.KeyboardEnabled h.Touch=x h.Animations=true h.Particles=true h.SoundsEnabled=true h.SoundVolume=1
h.Sounds={
Click={'rbxasset://sounds/clickfast.wav',0.5,1},
Hover={'rbxasset://sounds/clickfast.wav',0.1,1.7},
Tab={'rbxasset://sounds/clickfast.wav',0.4,1.3},
ToggleOn={'rbxasset://sounds/switch.wav',0.45,1.2},
ToggleOff={'rbxasset://sounds/switch.wav',0.45,0.85},
Open={'rbxasset://sounds/electronicpingshort.wav',0.2,1.15},
Close={'rbxasset://sounds/electronicpingshort.wav',0.15,0.8},
Notify={'rbxasset://sounds/electronicpingshort.wav',0.35,1},
}   local function instantUI()return h.Animations~=true end i.ROW_HEIGHT=38 i.MIN_TEXT_SIZE=12 i.
REAL_GROUPS={TransitionIn=true,TransitionOut=true}i.PANEL_BUTTON_GAP=8 i.
PREMIUM_GOLD=Color3.fromRGB(232,186,90)i.ROW_HEIGHT_DESC=50 i.OPTION_HEIGHT=28 i
.CHIP_HEIGHT=22 local function removeLeftoverBlur()pcall(function()for y,z in
ipairs(game:GetService('Lighting'):GetChildren())do if z.Name=='NeoxHubBlur'then
z:Destroy()end end end)end removeLeftoverBlur()local function logoColor(y)if y~=
nil then return u.Accent end return Color3.new(1,1,1)end local y={}local z=
setmetatable({},{__mode='k'})local function fadeGroup(A,B,C)local D=z[A]if not D
then D={Value=0,Bases=setmetatable({},{__mode='k'})}z[A]=D end local E=D.Value D
.Value=B local F local function apply(G,H)local I=D.Bases[G]if not I then I={}D.
Bases[G]=I end local J=I[H]if J==nil then J=G[H]if type(J)~='number'then return
end I[H]=J G[H]=J+(1-J)*E end local K=J+(1-J)*B if C then F=a:Create(G,C,{[H]=K}
)F:Play()else G[H]=K end end local function visit(G)if G:IsA('TextLabel')or G:
IsA('TextButton')or G:IsA('TextBox')then apply(G,'TextTransparency')elseif G:
IsA('ImageLabel')or G:IsA('ImageButton')then apply(G,'ImageTransparency')end if
G:IsA('UIStroke')then apply(G,'Transparency')elseif G:IsA('GuiObject')then
apply(G,'BackgroundTransparency')end end visit(A)for G,H in ipairs(A:
GetDescendants())do visit(H)end return F end local function tween(A,B,C,D,E)C=C
or 0.2 C=C/(h.AnimSpeed or 1) if instantUI()then C=0 end if B.GroupTransparency~=nil and z[A]
then local F=table.clone(B)F.GroupTransparency=nil local G if C>0 then G=
TweenInfo.new(C,D or Enum.EasingStyle.Quart,E or Enum.EasingDirection.Out)end
local H=fadeGroup(A,B.GroupTransparency,G)if next(F)then return tween(A,F,C,D,E)
or H end return H end if C<=0 then for F,G in pairs(B)do if F~=
'GroupTransparency'or A:IsA('CanvasGroup')then A[F]=G elseif A:IsA('GuiObject')
then A.Visible=G<1 end end return nil end D=D or Enum.EasingStyle.Quart E=E or
Enum.EasingDirection.Out local F=C..D.Name..E.Name local G=y[F]if not G then G=
TweenInfo.new(C,D,E)y[F]=G end local H=a:Create(A,G,B)H:Play()return H end h.
TextScale=0.9 h.NotificationPosition=nil local A h._themeListeners={}h._cleanup=
{}local B={Prefix='loc:',Default='en',Language='en',Translations={}}h.
_localization=B local function translate(C)if type(C)~='string'then return C,nil
end local D=B.Prefix if D==''or C:sub(1,#D)~=D then return C,nil end local E=C:
sub(#D+1)local F=B.Translations[B.Language]or{}local G=B.Translations[B.Default]
or{}return F[E]or G[E]or E,E end i.TRANSLATED_PROPERTIES={Text=true,
PlaceholderText=true}local function setTranslated(C,D,E)local F,G=translate(E)C[
D]=F C:SetAttribute('KodUILoc'..D,G)end local function create(C,D,E)local F=C=='CanvasGroup'and not i.REAL_GROUPS[D.Name or'']local G=Instance.new(F
and'Frame'or C)if F then z[G]={Value=D.GroupTransparency or 0,Bases=
setmetatable({},{__mode='k'})}end for H,I in pairs(D)do if F and H==
'GroupTransparency'then continue elseif H=='TextSize'then G.TextSize=math.max(i.
MIN_TEXT_SIZE,math.floor(I*(h.TextScale or 1)+0.5))elseif i.
TRANSLATED_PROPERTIES[H]and type(I)=='string'then setTranslated(G,H,I)elseif H~=
'Parent'then G[H]=I end end if E then for H,I in ipairs(E)do I.Parent=G end end
if D.Parent then G.Parent=D.Parent end return G end local function addCorner(C,D
)return create('UICorner',{CornerRadius=D or UDim.new(0,8),Parent=C})end local 
function addStroke(C,D,E,F)return create('UIStroke',{Color=D or u.Stroke,
Transparency=E or 0,Thickness=F or 1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border
,Parent=C})end i.APPEARANCE_DEFAULTS={WindowRadius=12,CardRadius=10,CardBorder=false,SidebarWidth=158,Spacing=6,Shadow=true,TabHighlight='Fill',Depth=true}i.
APPEARANCE_LIMITS={WindowRadius={0,24},CardRadius={0,18},SidebarWidth={120,220},
Spacing={2,16}}i.TAB_HIGHLIGHTS={Fill=true,Outline=true}local C=table.clone(i.
APPEARANCE_DEFAULTS)h.Appearance=C local function applyAppearance(D)for E,F in
pairs(i.APPEARANCE_DEFAULTS)do C[E]=F end if D==nil then return end if type(D)~=
'table'then log(
[[Appearance should be a table, like Appearance = { CardRadius = 8 }]])return
end for E,F in pairs(D)do local G=i.APPEARANCE_DEFAULTS[E]if E=='Font'then h:
SetFont(F)elseif G==nil then local H={'Font'}for I in pairs(i.
APPEARANCE_DEFAULTS)do table.insert(H,I)end table.sort(H)log((
"Appearance has no option '%s'. Options: %s"):format(tostring(E),table.concat(H,
', ')))elseif type(G)=='number'then local H=tonumber(F)if H then local I=i.
APPEARANCE_LIMITS[E]C[E]=math.clamp(math.floor(H+0.5),I[1],I[2])else log((
'Appearance.%s should be a number'):format(E))end elseif type(G)=='boolean'then
C[E]=F==true elseif E=='TabHighlight'then if i.TAB_HIGHLIGHTS[F]then C[E]=F else
log('Appearance.TabHighlight should be "Fill" or "Outline"')end end end end h.
_applyAppearance=applyAppearance local function styleCard(D)addCorner(D,UDim.
new(0,C.CardRadius))local E=C.CardBorder and'Stroke'or'Surface2'local F=
addStroke(D,u[E])F:SetAttribute(i.ATTR_STROKE_BASE,E)if C.Depth then create(
'UIGradient',{Name='Depth',Rotation=90,Color=ColorSequence.new(Color3.new(1,1,1)
,Color3.fromRGB(222,222,226)),Parent=D})end return F end local function 
addPadding(D,E,F,G,H)return create('UIPadding',{PaddingLeft=UDim.new(0,E or 0),
PaddingRight=UDim.new(0,F or 0),PaddingTop=UDim.new(0,G or 0),PaddingBottom=UDim
.new(0,H or 0),Parent=D})end local function createLabel(D)local E={
BackgroundTransparency=1,TextColor3=u.Text,TextSize=14,FontFace=w.Medium,
TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.
Center,TextTruncate=Enum.TextTruncate.AtEnd}for F,G in pairs(D)do E[F]=G end
return create('TextLabel',E)end local function addInnerShadow(D,E,F)local G=
create('Frame',{Name='InnerShadow',Size=UDim2.fromScale(1,1),BackgroundColor3=
Color3.new(0,0,0),BorderSizePixel=0,ZIndex=0,Parent=D})G:SetAttribute(i.
ATTR_NO_THEME,true)local H=D:FindFirstChildOfClass('UICorner')if H then
addCorner(G,H.CornerRadius)end create('UIGradient',{Rotation=90,Transparency=
NumberSequence.new({NumberSequenceKeypoint.new(0,E or 0.55),
NumberSequenceKeypoint.new(F or 0.5,1),NumberSequenceKeypoint.new(1,1)}),Parent=
G})return G end local function addScrollFades(D,E,F)F=F or 18 local G=create(
'Frame',{Name='ScrollFades',Position=D.Position,Size=D.Size,
BackgroundTransparency=1,ZIndex=(D.ZIndex or 1)+5,Parent=D.Parent})local 
function makeFade(H)local I=create('Frame',{AnchorPoint=Vector2.new(0,H and 0 or
1),Position=H and UDim2.new()or UDim2.fromScale(0,1),Size=UDim2.new(1,0,0,F),
BackgroundColor3=u[E],BorderSizePixel=0,Visible=false,ZIndex=G.ZIndex,Parent=G})
create('UIGradient',{Rotation=H and 90 or 270,Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(1,1)}),Parent=I})
return I end local H,I=makeFade(true),makeFade(false)local function update()
local J,K,L=D.AbsoluteCanvasSize,D.AbsoluteWindowSize,D.CanvasPosition if not(J
and K and L)then return end local M=L.Y local N=K.Y local O=J.Y H.Visible=M>2 I.
Visible=O-N-M>2 end local function sync()G.Position=D.Position G.Size=D.Size G.
Visible=D.Visible end for J,K in ipairs({'CanvasPosition','AbsoluteCanvasSize',
'AbsoluteWindowSize'})do D:GetPropertyChangedSignal(K):Connect(update)end for J,
K in ipairs({'Position','Size','Visible'})do D:GetPropertyChangedSignal(K):
Connect(sync)end task.defer(update)return G end local function addTopHighlight()
return nil end local function setIcon(D,E)local F,G,H=resolveIcon(E)if not F
then return false end D.Image=F D.ImageRectOffset=G or Vector2.zero D.
ImageRectSize=H or Vector2.zero return true end local D={}local E local F=false
local function imageLoads(G)local H=false local I=pcall(function()game:
GetService('ContentProvider'):PreloadAsync({G},function(I,J)H=J==Enum.
AssetFetchStatus.Success end)end)return I and H end local function findLogoImage
(G)if imageLoads(G)then return G end local H,I=pcall(function()return game:
GetObjects(G)end)if H and type(I)=='table'then local J=I[1]if typeof(J)==
'Instance'and(J:IsA('Decal')or J:IsA('Texture'))and J.Texture~=''then return J.
Texture end end return G end local function setLogo(G,H)if H~=nil then setIcon(G
,H)return end G.Image=E or v.Logo if E then return end D[G]=true if F then
return end F=true task.spawn(function()local I=findLogoImage(v.Logo)E=I for J in
pairs(D)do if J.Parent then J.Image=I end end table.clear(D)end)end local 
function createIcon(G,H,I,J)local K=create('Frame',{AnchorPoint=Vector2.new(0,
0.5),Position=J,Size=UDim2.fromOffset(16,16),BackgroundTransparency=1,Parent=G})
local L=create('ImageLabel',{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,
ImageColor3=I,ScaleType=Enum.ScaleType.Fit,Parent=K})setIcon(L,H)return K,L end
local function getGuiParent()local G pcall(function()if typeof(gethui)==
'function'then G=gethui()end end)if typeof(G)=='Instance'then return G end local
H pcall(function()local I=game:GetService('CoreGui')local J=Instance.new(
'Folder')J.Parent=I J:Destroy()H=I end)if H then return H end return g:
WaitForChild('PlayerGui')end local G,H=nil,Vector2.zero local function 
getMousePosition()local I=time()if G~=I then G=I H=c:GetGuiInset()end return b:
GetMouseLocation()-H end local function isPress(I)return I.UserInputType==Enum.
UserInputType.MouseButton1 or I.UserInputType==Enum.UserInputType.Touch end
local function isMove(I)return I.UserInputType==Enum.UserInputType.MouseMovement
or I.UserInputType==Enum.UserInputType.Touch end local function pointInside(I,J)
local K,L=J.AbsolutePosition,J.AbsoluteSize return I.X>=K.X and I.X<=K.X+L.X and
I.Y>=K.Y and I.Y<=K.Y+L.Y end local function createChevron(I,J,K)local L=create(
'Frame',{AnchorPoint=Vector2.new(J,0.5),Position=UDim2.new(J,K,0.5,0),Size=UDim2
.fromOffset(18,18),BackgroundTransparency=1,Parent=I})local M={}local N=create(
'ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5)
,Size=UDim2.fromOffset(16,16),BackgroundTransparency=1,ImageColor3=u.Muted,
ScaleType=Enum.ScaleType.Fit,Parent=L})if setIcon(N,'chevron-down')then function
M:Set(O)tween(N,{Rotation=O and 180 or 0,ImageColor3=O and u.Accent or u.Muted},
0.3,Enum.EasingStyle.Quint)end return M end N:Destroy()local function glyph(O,P)
return createLabel({AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(
0.5,0.5),Size=UDim2.fromOffset(18,18),Text='\u{203a}',TextSize=22,TextXAlignment
=Enum.TextXAlignment.Center,TextColor3=u.Muted,TextTransparency=P,Rotation=O,
Parent=L})end local O=glyph(90,0)local P=glyph(270,1)function M:Set(Q)tween(O,{
TextTransparency=Q and 1 or 0},0.2)tween(P,{TextTransparency=Q and 0 or 1,
TextColor3=Q and u.Accent or u.Muted},0.2)end return M end local I={}local 
function ripple(J,K)local L=getMousePosition()local M=math.max(J.AbsoluteSize.X,
J.AbsoluteSize.Y)*2.2 local N=table.remove(I)if not N then N=create('Frame',{
AnchorPoint=Vector2.new(0.5,0.5),BorderSizePixel=0})addCorner(N,UDim.new(1,0))
end N.BackgroundColor3=K or u.Accent N.Position=UDim2.fromOffset(L.X-J.
AbsolutePosition.X,L.Y-J.AbsolutePosition.Y)N.Size=UDim2.fromOffset(0,0)N.
BackgroundTransparency=0.82 N.ZIndex=J.ZIndex+1 N.Parent=J tween(N,{Size=UDim2.
fromOffset(M,M),BackgroundTransparency=1},0.55)task.delay(0.55,function()if N.
Parent~=J then return end N.Parent=nil if#I<4 then table.insert(I,N)else N:
Destroy()end end)end local function strokeBase(J)return u[J:GetAttribute(i.
ATTR_STROKE_BASE)or'Stroke']or u.Stroke end local function flashStroke(J)if not
J then return end tween(J,{Color=u.Accent,Transparency=0.2},0.08)task.delay(0.12
,function()tween(J,{Color=strokeBase(J),Transparency=0},0.35)end)end i.
HOVER_LIFT=0.4 i.MINI_TEXT_WIDTH=170 local function bindHoverStroke(J,K)local L=
false J.MouseEnter:Connect(function()if x then return end tween(K,{Color=u.
StrokeHover},0.12)if J.BackgroundColor3==u.Surface2 and(J.BackgroundTransparency
or 0)<1 then L=true tween(J,{BackgroundColor3=u.Surface2:Lerp(u.Surface3,i.
HOVER_LIFT)},0.12)end end)J.MouseLeave:Connect(function()tween(K,{Color=
strokeBase(K)},0.25)if L then L=false tween(J,{BackgroundColor3=u.Surface2},0.25
)end end)end i.SHORT_KEY_NAMES={[Enum.KeyCode.LeftControl]='LCtrl',[Enum.KeyCode
.RightControl]='RCtrl',[Enum.KeyCode.LeftShift]='LShift',[Enum.KeyCode.
RightShift]='RShift',[Enum.KeyCode.LeftAlt]='LAlt',[Enum.KeyCode.RightAlt]=
'RAlt',[Enum.KeyCode.Return]='Enter',[Enum.KeyCode.Escape]='Esc',[Enum.KeyCode.
Backspace]='Backspace'}local function keyDisplayName(J)if J==nil then return
'None'end return i.SHORT_KEY_NAMES[J]or J.Name end local function toKeyCode(J)if
typeof(J)=='EnumItem'then return J end if type(J)~='string'or J==''or J=='None'
then return nil end local K,L=pcall(function()return Enum.KeyCode[J]end)if K and
L then return L end log('unknown key name: '..J)return nil end local function 
createStepper(J,K,L)if K<J then J,K=K,J end if not L or L<=0 then L=1 end local
M=0 while M<6 do local N=L*10^M if math.abs(N-math.floor(N+0.5))<1e-9 then break
end M+=1 end local N='%.'..M..'f'return{snap=function(O)O=math.floor(O/L+0.5)*L
O=tonumber(string.format(N,O))or O return math.clamp(O,J,K)end,format=function(O
)return string.format(N,O)end}end local J local function registerElement(K,L,M,N
,O,P)M._type=O M._frame=N M._listeners=M._listeners or{}local Q=K and K.Window M
._tab=K P=P or'Callback'local R=L.Name or L.Title or L.Text or L.Flag local S=R
~=nil and('%s "%s"'):format(O,tostring(R))or O M._label=S local T=L[P]local U=Q
~=nil local V={}if T~=nil and type(T)~='function'then log((
[[%s: %s should be a function, but got a %s. It will be ignored.]]):format(S,P,
typeof(T)))T=nil end if L.Flag~=nil and type(L.Flag)~='string'then log((
'%s: Flag should be a string, but got a %s.'):format(S,typeof(L.Flag)))L.Flag=
tostring(L.Flag)end if L.Flag and Q then local W=Q.Flags[L.Flag]if W and W~=M
and not W._destroyed then log((
[[%s: Flag "%s" is already used by %s. Every Flag needs to be unique, otherwise saving and loading mixes them up.]]
):format(S,L.Flag,W._label or'another element'))end end if O=='Slider'and L.
Range~=nil and(type(L.Range)~='table'or not tonumber(L.Range[1])or not tonumber(
L.Range[2]))then log((
[[%s: Range should look like { min, max }, for example { 0, 100 }.]]):format(S))
end if(O=='Slider'or O=='Stepper')and L.Increment~=nil and(not tonumber(L.
Increment)or tonumber(L.Increment)<=0)then log((
'%s: Increment should be a number above 0.'):format(S))end if O=='Dropdown'and L
.Options~=nil and type(L.Options)~='table'then log((
'%s: Options should be a list, for example { "A", "B" }.'):format(S))end if O==
'Toggle'and L.Loop~=nil and type(L.Loop)~='function'then log((
'%s: Loop should be a function.'):format(S))end function M:OnChanged(W)if type(W
)~='function'then return{Disconnect=function()end}end table.insert(V,W)return{
Disconnect=function()local X=table.find(V,W)if X then table.remove(V,X)end end}
end if L.Flag then h.Flags[L.Flag]=M if Q then Q.Flags[L.Flag]=M end if Q and Q.
_loadedConfig and Q._applyLateConfig then local W=L.Flag task.defer(function()if
Q.Flags[W]==M and not M._destroyed then Q:_applyLateConfig(M,W)end end)end local
W=h._flagListeners and h._flagListeners[L.Flag]if W then for X,Y in ipairs(W)do
Y.Connections[M]=M:OnChanged(Y.Listener)end end end if Q and P~='Callback'and
type(L.Callback)=='function'then local W=L.Callback L.Callback=function(...)
runProtected(S,W,...)end end if Q then L[P]=function(...)if M._destroyed then
return end runProtected(S,T,...)for W,X in ipairs(table.clone(V))do
runProtected(S..' OnChanged',X,...)end if L.Flag then Q:_autoSave()end Q:
_queueDependencies()end table.insert(Q._elements,M)local W=L.DependsOn if W==nil
then W=L.Depends end if W~=nil then M._dependsOn=W table.insert(Q._dependents,M)
Q:_queueDependencies()end end if type(M.Get)=='function'then local W,X=pcall(M.
Get,M)if W then M._defaultValue=type(X)=='table'and table.clone(X)or X end end
if type(M.Set)=='function'then if M.Reset==nil then function M:Reset()local W=M.
_defaultValue if type(W)=='table'then W=table.clone(W)end M:Set(W)end end if M.
SetValue==nil then M.SetValue=M.Set end end if type(M.Get)=='function'and M.
GetValue==nil then M.GetValue=M.Get end function M:SetCallback(W)if U then T=W
else L[P]=W end end if Q and N and Q._searchIndex then local W=L.Name or L.Title
or L.Text if type(W)=='string'and W~=''then table.insert(Q._searchIndex,{Name=W,
 Tab=K._rootTab or K,Group=K._groupElement,Frame=N,Element=M,Kind=O,Desc=type(L.Desc)=='string'and L.Desc or nil}) end end function M:
Destroy()if M._destroyed then return end M._destroyed=true for W,X in ipairs(M.
_listeners)do X()end M._listeners={}if L.Flag then if h.Flags[L.Flag]==M then h.
Flags[L.Flag]=nil end if Q and Q.Flags[L.Flag]==M then Q.Flags[L.Flag]=nil end
end table.clear(V)if Q then Q._controlsDirty=true local W=table.find(Q._elements
,M)if W then table.remove(Q._elements,W)end W=table.find(Q._dependents,M)if W
then table.remove(Q._dependents,W)end if Q._searchIndex then for X=#Q.
_searchIndex,1,-1 do if Q._searchIndex[X].Element==M then table.remove(Q.
_searchIndex,X)end end end end if N then N:Destroy()end end if N then J(M,N,L,Q)
end if O~='KeyInfo'then for W,X in pairs(M)do if type(W)=='string'and type(X)==
'function'and W:sub(1,1)~='_'then M[W]=function(Y,...)if Y~=M then error((
[[%s%s: %s was called with a dot. Write element:%s(...) with a colon, not element.%s(...)]]
):format(i.LOG_PREFIX,S,W,W,W),2)end return X(Y,...)end end end end return M end
function i.pop(o,from,time)
if not o or instantUI()then return end
local sc=o:FindFirstChild('KodUIPop')
if not sc then sc=create('UIScale',{Name='KodUIPop',Parent=o})end
sc.Scale=from
tween(sc,{Scale=1},time,Enum.EasingStyle.Back)
end
 function i.bindPress(o)
o.MouseButton1Click:Connect(function()if not o:GetAttribute('KodUIOwnSound')then i.sound('Click')end end)
o.MouseEnter:Connect(function()if not x then i.sound('Hover')end end) 
local sc local down=false
local function release()
if not down then return end down=false
if sc and sc.Parent then tween(sc,{Scale=1},0.35,Enum.EasingStyle.Back)end
end
o.InputBegan:Connect(function(input)
if instantUI()or not isPress(input)then return end
if o:FindFirstChildOfClass('UIScale')~=sc then return end
if not sc then sc=create('UIScale',{Name='KodUIPress',Parent=o})end
down=true
tween(sc,{Scale=0.975},0.1,Enum.EasingStyle.Quad)
end)
o.InputEnded:Connect(function(input)if isPress(input)then release()end end)
o.MouseLeave:Connect(release)
end
function i.dot(parent,color,size,pos,z)
local d=create('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=pos,Size=UDim2.fromOffset(size,size),BackgroundColor3=color,BorderSizePixel=0,Active=false,ZIndex=z,Parent=parent})
addCorner(d,UDim.new(1,0))
return d
end
function i.burst(parent,color,count,atMouse)
if instantUI()or not h.Particles or not parent or not parent.Parent then return end
local origin=UDim2.fromScale(0.5,0.5)
if atMouse then
local m=getMousePosition()if pointInside(m,parent)then origin=UDim2.fromOffset(m.X-parent.AbsolutePosition.X,m.Y-parent.AbsolutePosition.Y)end end
count=count or 10
for n=1,count do
local angle=(n/count)*math.pi*2+math.random()*0.6
 local dist=22+math.random()*34 
 local d=i.dot(parent,color or u.Accent,math.random(3,7),origin,parent.ZIndex+2)
if n%3==0 then local c=d:FindFirstChildOfClass('UICorner')if c then c.CornerRadius=UDim.new(0,1)end d.Rotation=math.random(0,90)tween(d,{Rotation=d.Rotation+180},0.7,Enum.EasingStyle.Quad)end 
 local life=0.45+math.random()*0.3 
 tween(d,{Position=origin+UDim2.fromOffset(math.cos(angle)*dist,math.sin(angle)*dist+12),Size=UDim2.fromOffset(0,0),BackgroundTransparency=1},life+0.15,Enum.EasingStyle.Quart) 
task.delay(life,function()d:Destroy()end)
end
end
function i.ambient(window)
if window._ambient or not window.Body then return end
local layer=create('Frame',{Name='Particles',Position=UDim2.fromOffset(10,10),Size=UDim2.new(1,-20,1,-20),BackgroundTransparency=1,ClipsDescendants=true,ZIndex=0,Parent=window.Body})
window._ambient=layer
task.spawn(function()
local alive=0
while not window._destroyed and layer.Parent do
local on=h.Particles and not instantUI()
layer.Visible=on
if on and window.Open and not window.Minimized and  alive<(x and 14 or 32) then
alive+=1
local px=math.random()
local size=math.random(2,5)
local life=4+math.random()*4
 local d=i.dot(layer,math.random()<0.25 and u.Text or u.Accent,size,UDim2.new(px,0,1,size),0) 
d.BackgroundTransparency=1
tween(d,{Position=UDim2.new(px+(math.random()-0.5)*0.25,0,0.15+math.random()*0.45,0)},life,Enum.EasingStyle.Sine)
tween(d,{BackgroundTransparency=0.45+math.random()*0.3},life*0.3,Enum.EasingStyle.Sine)
task.delay(life*0.6,function()if d.Parent then tween(d,{BackgroundTransparency=1},life*0.4,Enum.EasingStyle.Sine)end end)
task.delay(life,function()alive-=1 d:Destroy()end)
end
task.wait(x and 0.6 or 0.3)
end
end)
end
  function i.beam(window)
if window._beam or not window.Body then return end
local bar=create('Frame',{Name='LightBeam',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(-0.3,0.5),Size=UDim2.new(0.22,0,2,0),Rotation=18,BackgroundColor3=u.Accent,BackgroundTransparency=0.9,BorderSizePixel=0,Active=false,Visible=false,ZIndex=0,Parent=window.Body})
create('UIGradient',{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.5,0),NumberSequenceKeypoint.new(1,1)}),Parent=bar})
window._beam=bar
task.spawn(function()
while not window._destroyed and bar.Parent do
task.wait(5+math.random()*3)
if h.Particles and not instantUI()and window.Open and not window.Minimized then
bar.BackgroundColor3=u.Accent
bar.Position=UDim2.fromScale(-0.3,0.5)
bar.Visible=true
tween(bar,{Position=UDim2.fromScale(1.3,0.5)},2.2,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut)
task.wait(2.3)
bar.Visible=false
end
end
end)
end
function i.borderGlow(window)
if window._glow or instantUI()or not window.BodyStroke then return end
local g=create('UIGradient',{Rotation=0,Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.35,0.85),NumberSequenceKeypoint.new(0.5,0),NumberSequenceKeypoint.new(0.85,0.85),NumberSequenceKeypoint.new(1,0)}),Parent=window.BodyStroke})
window._glow=g
window.BodyStroke.Color=u.Accent
a:Create(g,TweenInfo.new(6,Enum.EasingStyle.Linear,Enum.EasingDirection.In,-1),{Rotation=360}):Play()
end
function i.trail(window) 
if x or window._trail then return end
window._trail=true
local last,lastT=nil,0
window._trailConn=b.InputChanged:Connect(function(input)
if input.UserInputType~=Enum.UserInputType.MouseMovement or not h.Particles or instantUI()then return end
if not window.Open or window.Minimized or window._destroyed then return end
local now=os.clock()
if now-lastT<0.045 then return end
local m=getMousePosition()
if not pointInside(m,window.Body)then return end
lastT=now
local pos=UDim2.fromOffset(m.X-window.Body.AbsolutePosition.X,m.Y-window.Body.AbsolutePosition.Y)
local d=i.dot(window.Body,u.Accent,math.random(2,4),pos,950)
d.BackgroundTransparency=0.5
tween(d,{Position=pos+UDim2.fromOffset(math.random(-8,8),math.random(6,16)),Size=UDim2.fromOffset(0,0),BackgroundTransparency=1},0.5,Enum.EasingStyle.Quad)
task.delay(0.5,function()d:Destroy()end)
end)
end
function i.shine(window) 
if instantUI()or not window.Body then return end
local bar=create('Frame',{Name='Shine',Position=UDim2.fromScale(-0.5,0),Size=UDim2.fromScale(0.4,1),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,Active=false,ZIndex=900,Parent=window.Body})
create('UIGradient',{Rotation=15,Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.5,0.9),NumberSequenceKeypoint.new(1,1)}),Parent=bar})
tween(bar,{Position=UDim2.fromScale(1.2,0)},0.8,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut)
task.delay(0.8,function()bar:Destroy()end)
end
function i.sweep(button)
 if instantUI()or button:FindFirstChild('Sweep')then return end 
local bar=create('Frame',{Name='Sweep',Position=UDim2.fromScale(-0.4,0),Size=UDim2.fromScale(0.3,1),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,Active=false,ZIndex=button.ZIndex,Parent=button})
create('UIGradient',{Rotation=12,Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.5,0.88),NumberSequenceKeypoint.new(1,1)}),Parent=bar})
tween(bar,{Position=UDim2.fromScale(1.1,0)},0.55,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut)
task.delay(0.55,function()bar:Destroy()end)
end
function i.ring(button,color)
if instantUI()or not button.Parent then return end
local m=getMousePosition()
local pos=UDim2.fromScale(0.5,0.5)
if pointInside(m,button)then pos=UDim2.fromOffset(m.X-button.AbsolutePosition.X,m.Y-button.AbsolutePosition.Y)end
local c=i.dot(button,color,8,pos,button.ZIndex+1)
c.BackgroundTransparency=1
local edge=addStroke(c,color,0.2,2)
tween(c,{Size=UDim2.fromOffset(90,90)},0.5,Enum.EasingStyle.Quint)
tween(edge,{Transparency=1,Thickness=0.5},0.5,Enum.EasingStyle.Quad)
task.delay(0.5,function()c:Destroy()end)
end
function i.hoverIcon(button,icon,kind)
if not icon then return icon end
local inside=false
button.MouseEnter:Connect(function()
if x or instantUI()then return end
inside=true
i.pop(icon,0.7,0.35)
if kind=='wiggle'then
tween(icon,{Rotation=-14},0.1,Enum.EasingStyle.Quad)
task.delay(0.1,function()if inside then tween(icon,{Rotation=0},0.45,Enum.EasingStyle.Elastic)end end)
else
tween(icon,{Rotation=-18},0.25,Enum.EasingStyle.Back)
end
end)
button.MouseLeave:Connect(function()inside=false tween(icon,{Rotation=0},0.25,Enum.EasingStyle.Quint)end)
 button.MouseButton1Click:Connect(function()
i.pop(icon,0.5,0.4)
if x and not instantUI()then
tween(icon,{Rotation=-18},0.1,Enum.EasingStyle.Quad)
task.delay(0.1,function()tween(icon,{Rotation=0},0.45,Enum.EasingStyle.Elastic)end)
end
end) 
return icon
end
function i.buttonFx(button)
 button.MouseEnter:Connect(function()if not x then i.sweep(button)end end)
button.MouseButton1Click:Connect(function()if x then i.sweep(button)end end) 
end
 i.soundTimes={}
function i.sound(name)
local def=h.Sounds[name]
if not h.SoundsEnabled or not def then return end
local now=os.clock()
if now-(i.soundTimes[name]or 0)<0.06 then return end
i.soundTimes[name]=now
pcall(function()
local snd=Instance.new('Sound')
snd.Name='KodUISound'
snd.SoundId=def[1]
snd.Volume=def[2]*h.SoundVolume
snd.PlaybackSpeed=def[3]
snd.Parent=game:GetService('SoundService')
snd:Play()
task.delay(3,function()
if snd.TimeLength==0 and def[1]:match('^rbxasset://sounds/.+%.wav$')then def[1]=def[1]:gsub('%.wav$','.mp3')..''end
snd:Destroy()
end)
end)
end
function i.breathe(edge)
if instantUI()then return end
a:Create(edge,TweenInfo.new(1.2,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{Color=u.Accent,Thickness=2}):Play()
end
 local function createCard(K,L,M)local N={Size=UDim2.new(1,0,0,M),
BackgroundColor3=u.Surface2,BorderSizePixel=0,LayoutOrder=K:_nextOrder(),Parent=
K.List}if L=='TextButton'then N.AutoButtonColor=false N.Text=''end local O=
create(L,N)O.BackgroundTransparency=h.CardAlpha or 0 O:SetAttribute('KodUICard',true) O:SetAttribute(i.ATTR_NO_DRAG,true)local P=styleCard(O)if L=='TextButton'then i.bindPress(O)end return O,P end
local function createTitleBlock(K,L,M,N)local O,P if M then local Q=(i.
ROW_HEIGHT_DESC-38)/2 O=createLabel({Name='Title',Position=UDim2.fromOffset(14,Q
),Size=UDim2.new(1,-(14+N),0,18),Text=L,Parent=K})P=createLabel({Name='Desc',
Position=UDim2.fromOffset(14,Q+20),Size=UDim2.new(1,-(14+N),0,17),Text=M,
TextSize=13,FontFace=w.Regular,TextColor3=u.Muted,Parent=K})else O=createLabel({
Name='Title',Position=UDim2.fromOffset(14,0),Size=UDim2.new(1,-(14+N),1,0),Text=
L,Parent=K})end return O,P end local function createRowElement(K,L,M,N,O,P)local
Q=normalizeOptions(L,M)local R=i.rowH(K,Q.Desc)local S,T=createCard(K,N or'Frame',R)bindHoverStroke(S,T)local U,V if O then U,V
=createTitleBlock(S,Q.Name or P,Q.Desc,O)end return Q,S,T,R,U,V end local 
function setTitleReserve(K,L,M)if K then K.Size=UDim2.new(1,-(14+M),K.Size.Y.
Scale,K.Size.Y.Offset)end if L then L.Size=UDim2.new(1,-(14+M),0,L.Size.Y.Offset
)end end J=function(K,L,M,N)local function findChild(O)return L:FindFirstChild(O
,true)end if K.SetTitle==nil then function K:SetTitle(O)local P=findChild(
'Title')if P then setTranslated(P,'Text',O==nil and''or tostring(O))end end end
if K.SetDesc==nil then function K:SetDesc(O)local P=findChild('Desc')if P then
setTranslated(P,'Text',O==nil and''or tostring(O))elseif O~=nil and O~=''then
log((K._label or'Element')..
[[: SetDesc only works if the element was created with a Desc. Add Desc = "" when you create it.]]
)end end end K.Visible=true function K:SetVisible(O)K.Visible=O~=false L.Visible
=K.Visible L:SetAttribute(i.ATTR_HIDDEN,not K.Visible)end K.Locked=false local O
,P function K:Lock(Q)return K:SetLocked(true,Q)end function K:Unlock()return K:
SetLocked(false)end function K:SetLocked(Q,R)K.Locked=Q==true if K.Locked and
type(K.SetOpen)=='function'then K:SetOpen(false)end if not O then if not K.
Locked then return end O=create('TextButton',{Name='Lock',Size=UDim2.fromScale(1
,1),BackgroundColor3=u.Background,BackgroundTransparency=1,Text='',
AutoButtonColor=false,ZIndex=20,Parent=L})addCorner(O)local S=create('Frame',{
AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),Size=UDim2.
fromOffset(0,i.CHIP_HEIGHT),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=
u.Surface,BorderSizePixel=0,ZIndex=21,Parent=O})addCorner(S,UDim.new(0,6))
addStroke(S)addPadding(S,8,10)create('UIListLayout',{FillDirection=Enum.
FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,6),Parent=S})local T=
create('ImageLabel',{Size=UDim2.fromOffset(14,14),BackgroundTransparency=1,
ImageColor3=u.Muted,ScaleType=Enum.ScaleType.Fit,LayoutOrder=1,ZIndex=22,Parent=
S})setIcon(T,'lock')P=createLabel({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.
AutomaticSize.X,TextSize=12,TextColor3=u.Muted,TextTruncate=Enum.TextTruncate.
None,LayoutOrder=2,ZIndex=22,Parent=S})end P.Text=R or'Locked'O.Visible=K.Locked
O.BackgroundTransparency=K.Locked and 0.35 or 1 end local Q=M.Tooltip if N then
L.MouseEnter:Connect(function()if x then return end if Q and not K.Locked then N
:_showTooltip(Q,L)end end)L.MouseLeave:Connect(function()N:_hideTooltip(L)end)
end function K:SetTooltip(R)Q=R end if M.Locked then K:SetLocked(true,M.
LockedReason)end if M.Visible==false then K:SetVisible(false)end end  --KODUI_BIG_BEGIN
--TR_BEGIN
i.LANGS_RAW={
{'English','English','en'},{'Español','Spanish','es'},{'Português','Portuguese','pt'},{'Français','French','fr'},{'Deutsch','German','de'},{'Italiano','Italian','it'},
{'Русский','Russian','ru'},{'中文 (简体)','Chinese Simplified','zh-CN'},{'中文 (繁體)','Chinese Traditional','zh-TW'},{'日本語','Japanese','ja'},{'한국어','Korean','ko'},
{'العربية','Arabic','ar'},{'हिन्दी','Hindi','hi'},{'Türkçe','Turkish','tr'},{'Polski','Polish','pl'},{'Nederlands','Dutch','nl'},{'Svenska','Swedish','sv'},
{'Norsk','Norwegian','no'},{'Dansk','Danish','da'},{'Suomi','Finnish','fi'},{'Ελληνικά','Greek','el'},{'עברית','Hebrew','iw'},{'Čeština','Czech','cs'},
{'Magyar','Hungarian','hu'},{'Română','Romanian','ro'},{'Українська','Ukrainian','uk'},{'Български','Bulgarian','bg'},{'Hrvatski','Croatian','hr'},
{'Српски','Serbian','sr'},{'Slovenčina','Slovak','sk'},{'Slovenščina','Slovenian','sl'},{'Lietuvių','Lithuanian','lt'},{'Latviešu','Latvian','lv'},
{'Eesti','Estonian','et'},{'Bahasa Indonesia','Indonesian','id'},{'Bahasa Melayu','Malay','ms'},{'Tiếng Việt','Vietnamese','vi'},{'ไทย','Thai','th'},
{'Filipino','Filipino','tl'},{'বাংলা','Bengali','bn'},{'اردو','Urdu','ur'},{'فارسی','Persian','fa'},{'தமிழ்','Tamil','ta'},{'తెలుగు','Telugu','te'},
{'मराठी','Marathi','mr'},{'ગુજરાતી','Gujarati','gu'},{'ಕನ್ನಡ','Kannada','kn'},{'മലയാളം','Malayalam','ml'},{'ਪੰਜਾਬੀ','Punjabi','pa'},{'नेपाली','Nepali','ne'},
{'සිංහල','Sinhala','si'},{'မြန်မာ','Burmese','my'},{'ខ្មែរ','Khmer','km'},{'ລາວ','Lao','lo'},{'Монгол','Mongolian','mn'},{'Қазақша','Kazakh','kk'},
{'Oʻzbekcha','Uzbek','uz'},{'Azərbaycan','Azerbaijani','az'},{'Հայերեն','Armenian','hy'},{'ქართული','Georgian','ka'},{'Afrikaans','Afrikaans','af'},
{'Shqip','Albanian','sq'},{'Euskara','Basque','eu'},{'Català','Catalan','ca'},{'Galego','Galician','gl'},{'Íslenska','Icelandic','is'},{'Gaeilge','Irish','ga'},
{'Cymraeg','Welsh','cy'},{'Malti','Maltese','mt'},{'Lëtzebuergesch','Luxembourgish','lb'},{'Македонски','Macedonian','mk'},{'Беларуская','Belarusian','be'},
{'Bosanski','Bosnian','bs'},{'Latina','Latin','la'},{'Esperanto','Esperanto','eo'},{'Kiswahili','Swahili','sw'},{'isiZulu','Zulu','zu'},{'isiXhosa','Xhosa','xh'},
{'Hausa','Hausa','ha'},{'Yorùbá','Yoruba','yo'},{'Igbo','Igbo','ig'},{'Soomaali','Somali','so'},{'አማርኛ','Amharic','am'},{'Malagasy','Malagasy','mg'},
{'Sesotho','Sesotho','st'},{'chiShona','Shona','sn'},{'Chichewa','Chichewa','ny'},{'Kinyarwanda','Kinyarwanda','rw'},{'Kurdî','Kurdish','ku'},{'پښتو','Pashto','ps'},
{'سنڌي','Sindhi','sd'},{'Тоҷикӣ','Tajik','tg'},{'Кыргызча','Kyrgyz','ky'},{'Türkmen','Turkmen','tk'},{'Basa Jawa','Javanese','jw'},{'Basa Sunda','Sundanese','su'},
{'Cebuano','Cebuano','ceb'},{'Hmoob','Hmong','hmn'},{'ʻŌlelo Hawaiʻi','Hawaiian','haw'},{'Te Reo Māori','Maori','mi'},{'Gagana Samoa','Samoan','sm'},
{'Corsu','Corsican','co'},{'Frysk','Frisian','fy'},{'Gàidhlig','Scottish Gaelic','gd'},{'Kreyòl ayisyen','Haitian Creole','ht'},{'ייִדיש','Yiddish','yi'},
{'ଓଡ଼ିଆ','Odia','or'},{'অসমীয়া','Assamese','as'},{'ئۇيغۇرچە','Uyghur','ug'},{'ދިވެހި','Dhivehi','dv'},{'ትግርኛ','Tigrinya','ti'},{'Lingála','Lingala','ln'},
{'Luganda','Luganda','lg'},{'Twi','Twi','ak'}}
i.LANGS={} i.LANG_BY_CODE={} i.LANG_CODE_BY_LABEL={}
for idx,l in ipairs(i.LANGS_RAW) do
 l.Index=idx
 i.LANGS[idx]=l
 i.LANG_BY_CODE[l[3]]=l
end
i.tr={Lang='en',Cache={},Orig=setmetatable({},{__mode='k'}),Hooked=setmetatable({},{__mode='k'}),Gen=0,Queue={},Workers=0,Fail=0,Listeners={},Scheduled=false}
i.tr.Lang='en'
function i.tr.http(url)
 local fn=request or http_request
 if not fn and syn then fn=syn.request end
 if fn then
  local ok,r=pcall(fn,{Url=url,Method='GET'})
  if ok and type(r)=='table' and type(r.Body)=='string' and (r.StatusCode==nil or r.StatusCode==200) then return r.Body end
 end
 local ok,b=pcall(function()return game:HttpGet(url)end)
 if ok and type(b)=='string' then return b end
 return nil
end
function i.tr.fetch(text,code)
 local body=i.tr.http('https://translate.googleapis.com/translate_a/single?client=gtx&sl=auto&tl='..code..'&dt=t&q='..e:UrlEncode(text))
 if not body then return nil end
 local ok,data=pcall(function()return e:JSONDecode(body)end)
 if not ok or type(data)~='table' or type(data[1])~='table' then return nil end
 local out={}
 for _,seg in ipairs(data[1]) do
  if type(seg)=='table' and type(seg[1])=='string' then table.insert(out,seg[1]) end
 end
 if #out==0 then return nil end
 return table.concat(out)
end
function i.tr.mymemory(text,code)
 local c=code
 if c=='iw' then c='he' elseif c=='jw' then c='jv' end
 local body=i.tr.http('https://api.mymemory.translated.net/get?q='..e:UrlEncode(text)..'&langpair=en|'..c)
 if not body then return nil end
 local ok,data=pcall(function()return e:JSONDecode(body)end)
 if not ok or type(data)~='table' or type(data.responseData)~='table' then return nil end
 local t=data.responseData.translatedText
 if type(t)=='string' and t~='' then return t end
 return nil
end
function i.tr.single(text,code)
 local out=i.tr.fetch(text,code)
 if out then return out end
 task.wait(0.3)
 out=i.tr.fetch(text,code)
 if out then return out end
 return i.tr.mymemory(text,code)
end
function i.tr.batch(list,code)
 local qs={}
 for _,t in ipairs(list) do table.insert(qs,'&q='..e:UrlEncode(t)) end
 local body=i.tr.http('https://translate.googleapis.com/translate_a/t?client=gtx&sl=auto&tl='..code..'&dt=t'..table.concat(qs))
 if not body then return nil end
 local ok,data=pcall(function()return e:JSONDecode(body)end)
 if not ok or type(data)~='table' or #data~=#list then return nil end
 local out={}
 for k,v in ipairs(data) do
  if type(v)=='table' then v=v[1] end
  if type(v)~='string' or v=='' then return nil end
  out[k]=v
 end
 return out
end
function i.tr.worth(t)
 if type(t)~='string' or #t<2 or #t>400 then return false end
 local core=(t:gsub('[%d%p%s]',''))
 if #core<3 then return false end
 if not t:find('%a') and #core<8 then return false end
 return true
end
function i.tr.split(src)
 local parts={}
 local function addText(p)
  local lead,core,trail=p:match('^(%s*)(.-)(%s*)$')
  if lead~='' then table.insert(parts,{s=lead}) end
  if core~='' then table.insert(parts,{s=core,tr=i.tr.worth(core)}) end
  if trail~='' then table.insert(parts,{s=trail}) end
 end
 local done=false
 for _,n in ipairs({g.DisplayName,g.Name}) do
  if type(n)=='string' and #n>=3 then
   local a,b2=src:find(n,1,true)
   if a then
    addText(src:sub(1,a-1))
    table.insert(parts,{s=n})
    addText(src:sub(b2+1))
    done=true
    break
   end
  end
 end
 if not done then addText(src) end
 return parts
end
function i.tr.compose(parts,code)
 local out={}
 for _,p in ipairs(parts) do
  if p.tr then
   local t=i.tr.Cache[code..'\0'..p.s]
   if not t then return nil end
   table.insert(out,t)
  else
   table.insert(out,p.s)
  end
 end
 return table.concat(out)
end
function i.tr.set(inst,p,val)
 local rec=i.tr.Orig[inst]
 if not rec then return end
 rec.T[p]=val
 if inst.Parent and inst[p]~=val then inst[p]=val end
end
function i.tr.abort()
 i.tr.Queue={}
 if i.tr.Aborted then return end
 i.tr.Aborted=true
 i.tr.Lang='en'
 for inst,rec in pairs(i.tr.Orig) do
  for p,src in pairs(rec.S) do i.tr.set(inst,p,src) end
 end
 for _,fn in ipairs(i.tr.Listeners) do pcall(fn) end
 pcall(function()h:Notify({Title='Language',Content='Could not reach the translator. Your executor needs HttpGet or request.',Type='Error'})end)
end
function i.tr.process(jobs,gen)
 local code=i.tr.Lang
 local need,seen={},{}
 for _,job in ipairs(jobs) do
  job.parts=i.tr.split(job[3])
  for _,p in ipairs(job.parts) do
   if p.tr and not i.tr.Cache[code..'\0'..p.s] and not seen[p.s] then
    seen[p.s]=true
    table.insert(need,p.s)
   end
  end
 end
 local k=1
 while k<=#need do
  local chunk,len={},0
  while k<=#need and #chunk<20 and len<1200 do
   table.insert(chunk,need[k])
   len=len+#need[k]*3+6
   k=k+1
  end
  if gen~=i.tr.Gen then return end
  local res=i.tr.batch(chunk,code)
  if res then
   for n,t in ipairs(chunk) do i.tr.Cache[code..'\0'..t]=res[n] end
  else
   for _,t in ipairs(chunk) do
    local out=i.tr.single(t,code)
    if out then i.tr.Cache[code..'\0'..t]=out end
   end
  end
  task.wait(0.15)
 end
 if gen~=i.tr.Gen then return end
 local done,failed=0,0
 for _,job in ipairs(jobs) do
  local r=i.tr.compose(job.parts,code)
  if r then
   done=done+1
   i.tr.set(job[1],job[2],r)
  else
   failed=failed+1
   local tries=job[5] or 0
   if tries<3 then
    job[5]=tries+1
    task.delay(2*(tries+1),function()
     if job[4]==i.tr.Gen and job[1].Parent then
      table.insert(i.tr.Queue,job)
      i.tr.pump()
     end
    end)
   end
  end
 end
 if done==0 and failed>0 then
  i.tr.Fail=i.tr.Fail+1
  if i.tr.Fail>=4 then i.tr.abort() end
 else
  i.tr.Fail=0
 end
end
function i.tr.pump()
 if i.tr.Scheduled then return end
 i.tr.Scheduled=true
 task.delay(0.25,function()
  i.tr.Scheduled=false
  while i.tr.Workers<3 and #i.tr.Queue>0 do
   i.tr.Workers=i.tr.Workers+1
   task.spawn(function()
    while #i.tr.Queue>0 do
     local gen=i.tr.Gen
     local jobs={}
     while #i.tr.Queue>0 and #jobs<40 do
      local job=table.remove(i.tr.Queue,1)
      if job[4]==gen and job[1].Parent then table.insert(jobs,job) end
     end
     if #jobs>0 then i.tr.process(jobs,gen) end
     task.wait(0.1)
    end
    i.tr.Workers=i.tr.Workers-1
   end)
  end
 end)
end
function i.tr.enqueue(inst,p)
 local rec=i.tr.Orig[inst]
 local src=rec and rec.S[p]
 if i.tr.Lang=='en' then
  if src then i.tr.set(inst,p,src) end
  return
 end
 if type(src)~='string' then return end
 local r=i.tr.compose(i.tr.split(src),i.tr.Lang)
 if r then i.tr.set(inst,p,r) return end
 table.insert(i.tr.Queue,{inst,p,src,i.tr.Gen})
 i.tr.pump()
end
function i.tr.register(inst,noQueue)
 if i.tr.Orig[inst] then return end
 local props
 if inst:IsA('TextLabel') or inst:IsA('TextButton') then props={'Text'}
 elseif inst:IsA('TextBox') then props={'PlaceholderText'}
 else return end
 if inst:GetAttribute('KodUINoTr') then return end
 if inst.RichText then return end
 local rec={S={},T={}}
 i.tr.Orig[inst]=rec
 for _,p in ipairs(props) do
  rec.S[p]=inst[p]
  inst:GetPropertyChangedSignal(p):Connect(function()
   local cur=inst[p]
   if cur==rec.T[p] then return end
   rec.S[p]=cur
   rec.T[p]=nil
   if i.tr.Lang~='en' then i.tr.enqueue(inst,p) end
  end)
 end
 if not noQueue and i.tr.Lang~='en' then
  for _,p in ipairs(props) do i.tr.enqueue(inst,p) end
 end
end
function i.tr.attach(win)
 local gui=win and win.Gui
 if not gui then return end
 for _,d in ipairs(gui:GetDescendants()) do i.tr.register(d,i.tr.Bulk==true) end
 if not i.tr.Hooked[win] then
  i.tr.Hooked[win]=true
  gui.DescendantAdded:Connect(function(d) task.defer(i.tr.register,d) end)
 end
end
function i.tr.setLanguage(code,silent)
 if not i.LANG_BY_CODE[code] then return false end
 i.tr.Gen=i.tr.Gen+1
 i.tr.Queue={}
 i.tr.Fail=0
 i.tr.Aborted=false
 i.tr.Lang=code
 pcall(function()
  if writefile then
   if makefolder and isfolder and not isfolder('KodUI') then makefolder('KodUI') end
   writefile('KodUI/language.txt',code)
  end
 end)
 if code~='en' then
  for _,win in ipairs(h.Windows) do
   if win.BuildAllTabs then pcall(function() win:BuildAllTabs() end) end
  end
 end
 i.tr.Bulk=true
 for _,win in ipairs(h.Windows) do i.tr.attach(win) end
 i.tr.Bulk=false
 for inst,rec in pairs(i.tr.Orig) do
  for p,_ in pairs(rec.S) do i.tr.enqueue(inst,p) end
 end
 for _,fn in ipairs(i.tr.Listeners) do pcall(fn) end
 if code~='en' and not silent then
  pcall(function()h:Notify({Title='Language',Content='Translating to '..i.LANG_BY_CODE[code][2]..'...',Type='Info',Duration=2})end)
 end
 return true
end
function i.score(text,tokens)
 local low=text:lower()
 local total=0
 for _,tk in ipairs(tokens) do
  local s1=low:find(tk,1,true)
  local sc
  if s1 then
   if low==tk then sc=100
   elseif s1==1 then sc=80
   elseif low:sub(s1-1,s1-1):match('[%s%p]') then sc=60
   else sc=40 end
  elseif #tk>=3 then
   local pos=1
   local ok=true
   for ch in tk:gmatch('.') do
    local f1=low:find(ch,pos,true)
    if not f1 then ok=false break end
    pos=f1+1
   end
   if ok then sc=10 end
  end
  if not sc then return nil end
  total=total+sc
 end
 return total
end
function i.rank(name,desc,tabName,tokens)
 local ns=i.score(name,tokens)
 if ns then return ns end
 local all=i.score(name..' '..(desc or '')..' '..(tabName or ''),tokens)
 if all then return all*0.3 end
 return nil
end
function i.esc(t)
 return ((tostring(t):gsub('&','&amp;')):gsub('<','&lt;')):gsub('>','&gt;')
end
--TR_END
pcall(function()
 if isfile and isfile('KodUI/language.txt') then
  local c=readfile('KodUI/language.txt'):gsub('%s','')
  if i.LANG_BY_CODE[c] then i.tr.Lang=c end
 end
end)
function h:SetUILanguage(v)
 local q=tostring(v or ''):lower()
 for _,l in ipairs(i.LANGS) do
  if l[3]:lower()==q or l[1]:lower()==q or l[2]:lower()==q then return i.tr.setLanguage(l[3]) end
 end
 log('SetUILanguage: unknown language "'..tostring(v)..'"')
 return false
end
function h:GetUILanguage() return i.tr.Lang end
function i.highlight(text,tokens)
 local low=text:lower()
 local a,b2
 for _,tk in ipairs(tokens) do
  local s1,e1=low:find(tk,1,true)
  if s1 and (not a or s1<a) then a,b2=s1,e1 end
 end
 if not a then return i.esc(text) end
 local hex=string.format('#%02X%02X%02X',math.floor(u.Accent.R*255+0.5),math.floor(u.Accent.G*255+0.5),math.floor(u.Accent.B*255+0.5))
 return i.esc(text:sub(1,a-1))..'<font color="'..hex..'"><b>'..i.esc(text:sub(a,b2))..'</b></font>'..i.esc(text:sub(b2+1))
end
function i.hoverLift(f,amount)
 if x then return end
 local sc=create('UIScale',{Name='KodUILift',Parent=f})
 f.MouseEnter:Connect(function()
  if instantUI() then return end
  tween(sc,{Scale=1+(amount or 0.015)},0.18,Enum.EasingStyle.Quint)
 end)
 f.MouseLeave:Connect(function() tween(sc,{Scale=1},0.25,Enum.EasingStyle.Quint) end)
end
function i.pinButton(card,win,rightOffset,spec)
 if not win then return end
 local pinned
 local b=create('TextButton',{Name='Pin',AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,rightOffset,0.5,0),Size=UDim2.fromOffset(24,24),BackgroundColor3=u.Accent,BackgroundTransparency=1,Text='\u{1F4CC}',TextSize=11,TextTransparency=0.7,AutoButtonColor=false,ZIndex=card.ZIndex+3,Parent=card})
 addCorner(b,UDim.new(0,7))
 b:SetAttribute('KodUIOwnSound',true)
 local function active()return pinned and pinned.Frame and pinned.Frame.Parent end
 local function paint(on,hover)
  tween(b,{TextTransparency=on and 0 or(hover and 0.2 or 0.7),Rotation=on and -25 or(hover and -12 or 0),BackgroundTransparency=on and 0.8 or(hover and 0.9 or 1)},0.18,Enum.EasingStyle.Quint)
 end
 -- stable key so auto save / auto load can bring the pin back
 local label
 for _,d in ipairs(card:GetDescendants())do
  if d:IsA('TextLabel')and d.Text~=''and d.Parent~=b then label=d.Text break end
 end
 win._pinnable=win._pinnable or{}
 local key='pin:'..tostring(label or spec().Title or'Button')
 local dup=1
 local base=key
 while win._pinnable[key]do dup=dup+1 key=base..'#'..dup end
 local function doPin(pos)
  local opts=spec()
  if label and(opts.Title==nil or opts.Title=='Button'or opts.Title=='Toggle')then opts.Title=label end
  opts.Closable=true
  opts.PinKey=key
  opts.OnClose=function()pinned=nil paint(false,false)pcall(function()win:_autoSave()end)end
  local gui=win.Gui
  local target=UDim2.new(1,-16,0.5,(#(win._floating or{}))*(x and 52 or 44))
  if gui and not pos then
   local cp=card.AbsolutePosition-gui.AbsolutePosition
   opts.Position=UDim2.fromOffset(cp.X+card.AbsoluteSize.X-20,cp.Y+card.AbsoluteSize.Y/2)
  end
  pinned=win:FloatingButton(opts)
  paint(true,false)
  if pinned and pinned.Frame then
   if pos then
    i.placeFloating(pinned.Frame,pos)
    i.pop(pinned.Frame,0.6,0.35)
   else
    i.sound('Open')
    i.burst(b,u.Accent,8)
    i.pop(pinned.Frame,0.5,0.4)
    tween(pinned.Frame,{Position=target},0.5,Enum.EasingStyle.Quint)
   end
  end
  pcall(function()win:_autoSave()end)
 end
 win._pinnable[key]={restore=function(pos)if not active()and not win._destroyed then doPin(pos or true and nil)end end}
 b.MouseEnter:Connect(function()if not x then paint(active(),true)end end)
 b.MouseLeave:Connect(function()paint(active(),false)end)
 b.MouseButton1Click:Connect(function()
  if win._destroyed then return end
  if active()then
   local fb=pinned
   pinned=nil
   i.sound('Close')
   paint(false,false)
   if instantUI()then fb:Destroy()pcall(function()win:_autoSave()end)return end
   local sc=create('UIScale',{Parent=fb.Frame})
   tween(sc,{Scale=0},0.2,Enum.EasingStyle.Back,Enum.EasingDirection.In)
   task.delay(0.22,function()fb:Destroy()pcall(function()win:_autoSave()end)end)
   return
  end
  doPin(nil)
 end)
 -- elements created after the config was loaded
 local fs=win._loadedConfig and win._loadedConfig.__floating
 if type(fs)=='table'and fs.Pins and table.find(fs.Pins,key)then
  win._restoredPins=win._restoredPins or{}
  if not win._restoredPins[key]then
   win._restoredPins[key]=true
   task.defer(function()pcall(win._pinnable[key].restore,fs.Pos and fs.Pos[key])end)
  end
 end
 return b
end
function i.homeIntro(win)
 if instantUI() then return end
 local av=win._homeAv
 if not av or not av.Parent then return end
 local n=0
 local function visit(c)
  if c:IsA('GuiObject') and c.Visible then
   n=n+1
   task.delay(0.045*n,function() if c.Parent then i.pop(c,0.88,0.45) end end)
  end
 end
 for _,c in ipairs(av:GetChildren()) do
  if c:IsA('GuiObject') then
   if c:FindFirstChildOfClass('UIGridLayout') then
    for _,t in ipairs(c:GetChildren()) do visit(t) end
   else visit(c) end
  end
 end
end
function i.languagePicker(tab)
 local HEAD=i.ROW_HEIGHT_DESC
 local LIST_H=176
 local OPEN_H=HEAD+10+32+6+LIST_H+10
 local card,stroke=createCard(tab,'Frame',HEAD)
 local baseStroke=stroke.Color
 card.ClipsDescendants=true
 card.LayoutOrder=0
 card.Name='LanguagePicker'
 bindHoverStroke(card,stroke)
 local head=create('TextButton',{Name='Head',Size=UDim2.new(1,0,0,HEAD),BackgroundTransparency=1,Text='',AutoButtonColor=false,Parent=card})
 head:SetAttribute('KodUIOwnSound',true)
 createIcon(head,'languages',u.Accent,UDim2.new(0,14,0.5,0))
 local title,desc=createTitleBlock(head,'Language','Change the interface language',190)
 for _,l in ipairs({title,desc}) do
  l.Position=l.Position+UDim2.fromOffset(26,0)
  l.Size=l.Size-UDim2.fromOffset(26,0)
 end
 local chip=create('Frame',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),Size=UDim2.fromOffset(160,i.CHIP_HEIGHT),BackgroundColor3=u.Surface,BorderSizePixel=0,ClipsDescendants=true,Parent=head})
 addCorner(chip,UDim.new(0,6))
 addStroke(chip)
 local chipLabel=createLabel({Position=UDim2.fromOffset(10,0),Size=UDim2.new(1,-34,1,0),TextColor3=u.Muted,TextSize=13,TextTruncate=Enum.TextTruncate.AtEnd,Parent=chip})
 chipLabel:SetAttribute('KodUINoTr',true)
 local chevron=createChevron(chip,1,-6)
 local panel=create('Frame',{Position=UDim2.fromOffset(10,HEAD),Size=UDim2.new(1,-20,0,LIST_H+38),BackgroundTransparency=1,Parent=card})
 local sbox=create('Frame',{Size=UDim2.new(1,0,0,32),BackgroundColor3=u.Surface,BorderSizePixel=0,Parent=panel})
 addCorner(sbox,UDim.new(0,6))
 addStroke(sbox)
 createIcon(sbox,'search',u.Muted,UDim2.new(0,10,0.5,0))
 local input=create('TextBox',{Position=UDim2.fromOffset(32,0),Size=UDim2.new(1,-40,1,0),BackgroundTransparency=1,Text='',PlaceholderText='Search languages',PlaceholderColor3=u.Muted,TextColor3=u.Text,TextSize=13,FontFace=w.Regular,TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false,Parent=sbox})
 local list=create('ScrollingFrame',{Position=UDim2.fromOffset(0,38),Size=UDim2.new(1,0,0,LIST_H),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=u.Muted,ScrollBarImageTransparency=0.5,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y,Parent=panel})
 list:SetAttribute(i.ATTR_NO_DRAG,true)
 create('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,3),Parent=list})
 addPadding(list,0,6,0,0)
 local empty=createLabel({Position=UDim2.fromOffset(0,70),Size=UDim2.new(1,0,0,20),Text='No languages found',TextSize=13,FontFace=w.Regular,TextColor3=u.Muted,TextXAlignment=Enum.TextXAlignment.Center,Visible=false,Parent=panel})
 local rows={}
 local built=false
 local isOpen=false
 local function refreshMarks()
  if not chipLabel.Parent then return end
  for code,r in pairs(rows) do
   local on=(code==i.tr.Lang)
   r.Nat.TextColor3=on and u.Text or u.Muted
   r.Check.ImageTransparency=on and 0 or 1
  end
  local l=i.LANG_BY_CODE[i.tr.Lang]
  chipLabel.Text=l and l[1] or 'English'
 end
 table.insert(i.tr.Listeners,refreshMarks)
 local function applyFilter()
  local q=input.Text:lower():match('^%s*(.-)%s*$')
  local n=0
  for _,r in pairs(rows) do
   local show=(q=='') or (r.Search:find(q,1,true)~=nil)
   r.Row.Visible=show
   if show then n=n+1 end
  end
  empty.Visible=(n==0)
 end
 input:GetPropertyChangedSignal('Text'):Connect(applyFilter)
 local function setOpen(v)
  isOpen=v
  if v then
   if not built then
    built=true
    for idx,l in ipairs(i.LANGS) do
     local row=create('TextButton',{Size=UDim2.new(1,0,0,28),BackgroundColor3=u.Surface3,BackgroundTransparency=1,Text='',AutoButtonColor=false,LayoutOrder=idx,Parent=list})
     row:SetAttribute('KodUIOwnSound',true)
     addCorner(row,UDim.new(0,6))
     local nat=createLabel({Position=UDim2.fromOffset(10,0),Size=UDim2.new(0.55,-10,1,0),Text=l[1],TextSize=13,TextColor3=u.Muted,TextTruncate=Enum.TextTruncate.AtEnd,Parent=row})
     local eng=createLabel({AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-30,0,0),Size=UDim2.new(0.45,-30,1,0),Text=l[2],TextSize=12,FontFace=w.Regular,TextColor3=u.Muted,TextXAlignment=Enum.TextXAlignment.Right,TextTruncate=Enum.TextTruncate.AtEnd,Parent=row})
     nat:SetAttribute('KodUINoTr',true)
     eng:SetAttribute('KodUINoTr',true)
     local check=create('ImageLabel',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-8,0.5,0),Size=UDim2.fromOffset(14,14),BackgroundTransparency=1,ImageColor3=u.Accent,ImageTransparency=1,ScaleType=Enum.ScaleType.Fit,Parent=row})
     setIcon(check,'check')
     rows[l[3]]={Row=row,Nat=nat,Check=check,Search=(l[1]..' '..l[2]..' '..l[3]):lower(),Lang=l}
     row.MouseEnter:Connect(function() if not x then tween(row,{BackgroundTransparency=0.5},0.12) end end)
     row.MouseLeave:Connect(function() tween(row,{BackgroundTransparency=1},0.2) end)
     row.MouseButton1Click:Connect(function()
      i.tr.setLanguage(l[3])
      i.sound('Tab')
      i.burst(row,u.Accent,8,true)
      refreshMarks()
      task.delay(0.25,function() if isOpen then setOpen(false) end end)
     end)
    end
   end
   refreshMarks()
   applyFilter()
   task.delay(0.05,function()
    local r=rows[i.tr.Lang]
    if r and list.Parent then list.CanvasPosition=Vector2.new(0,math.max(0,(r.Lang.Index-1)*31-70)) end
   end)
   for idx=1,12 do
    local l=i.LANGS[idx]
    local r=rows[l[3]]
    task.delay(0.02*idx,function() if r and r.Row.Parent and isOpen then i.pop(r.Row,0.85,0.3) end end)
   end
  else
   input.Text=''
   input:ReleaseFocus()
  end
  chevron:Set(v)
  tween(card,{Size=UDim2.new(1,0,0,v and OPEN_H or HEAD)},0.35,Enum.EasingStyle.Quint)
  tween(stroke,{Color=v and u.StrokeHover or baseStroke},0.2)
 end
 head.MouseButton1Click:Connect(function()
  i.sound('Click')
  setOpen(not isOpen)
 end)
 refreshMarks()
 return card
end
function i.discordCard(win,parent,order,opt)
 if opt==false then return nil end
 local cfg=type(opt)=='table' and opt or {}
 local invite=cfg.Invite or cfg.Link or (type(opt)=='string' and opt) or i.DISCORD_INVITE
 invite=tostring(invite)
 invite=invite:match('discord%.gg/([%w%-_]+)') or invite:match('invite/([%w%-_]+)') or invite
 local blurple=Color3.fromRGB(88,101,242)
 local card=create('Frame',{Name='DiscordCard',Size=UDim2.new(1,0,0,88),BackgroundColor3=u.Surface2,BorderSizePixel=0,LayoutOrder=order,ClipsDescendants=true,Parent=parent})
 card:SetAttribute(i.ATTR_NO_DRAG,true)
 styleCard(card)
 i.hoverLift(card,0.012)
 local box=create('Frame',{Position=UDim2.fromOffset(14,16),Size=UDim2.fromOffset(56,56),BackgroundColor3=blurple,BorderSizePixel=0,ClipsDescendants=true,Parent=card})
 addCorner(box,UDim.new(0,14))
 addStroke(box,u.Stroke,0.3)
 local logo=create('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromScale(0.62,0.62),BackgroundTransparency=1,ImageColor3=Color3.new(1,1,1),ScaleType=Enum.ScaleType.Fit,Parent=box})
 setIcon(logo,'logo-discord')
 local nameLbl=createLabel({Position=UDim2.fromOffset(82,14),Size=UDim2.new(1,-190,0,20),Text=cfg.Name or 'Discord',TextSize=16,FontFace=w.Bold,Parent=card})
 nameLbl:SetAttribute('KodUINoTr',true)
 local row=create('Frame',{Position=UDim2.fromOffset(82,40),Size=UDim2.new(1,-190,0,18),BackgroundTransparency=1,Parent=card})
 create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,5),Parent=row})
 local function stat(order0,color,word)
  local dot=create('Frame',{Size=UDim2.fromOffset(8,8),BackgroundColor3=color,BorderSizePixel=0,LayoutOrder=order0,Parent=row})
  addCorner(dot,UDim.new(1,0))
  local num=createLabel({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text='-',TextSize=13,TextTruncate=Enum.TextTruncate.None,LayoutOrder=order0+1,Parent=row})
  num:SetAttribute('KodUINoTr',true)
  createLabel({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=word,TextSize=12,FontFace=w.Regular,TextColor3=u.Muted,TextTruncate=Enum.TextTruncate.None,LayoutOrder=order0+2,Parent=row})
  return dot,num
 end
 local onDot,onNum=stat(1,u.Success,'online')
 create('Frame',{Size=UDim2.fromOffset(8,1),BackgroundTransparency=1,LayoutOrder=4,Parent=row})
 local _,memNum=stat(5,u.Muted,'members')
 local linkLbl=createLabel({Position=UDim2.fromOffset(82,62),Size=UDim2.new(1,-190,0,16),Text='discord.gg/'..invite,TextSize=12,FontFace=w.Regular,TextColor3=u.Muted,Parent=card})
 linkLbl:SetAttribute('KodUINoTr',true)
 if not instantUI() then
  a:Create(onDot,TweenInfo.new(1,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{BackgroundTransparency=0.7}):Play()
 end
 local join=create('TextButton',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-14,0.5,0),Size=UDim2.fromOffset(0,34),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=blurple,BorderSizePixel=0,Text='',AutoButtonColor=false,ClipsDescendants=true,Parent=card})
 addCorner(join,UDim.new(0,8))
 addPadding(join,16,16)
 createLabel({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text='Join',TextSize=14,FontFace=w.Bold,TextColor3=Color3.new(1,1,1),TextTruncate=Enum.TextTruncate.None,Parent=join})
 i.bindPress(join)
 i.buttonFx(join)
 join.MouseEnter:Connect(function() if not x then tween(join,{BackgroundColor3=blurple:Lerp(Color3.new(1,1,1),0.15)},0.12) end end)
 join.MouseLeave:Connect(function() tween(join,{BackgroundColor3=blurple},0.2) end)
 join.MouseButton1Click:Connect(function()
  i.burst(join,Color3.new(1,1,1),12,true)
  i.ring(join,Color3.new(1,1,1))
  pcall(function() h:Copy('https://discord.gg/'..invite,true) end)
  task.spawn(function()
   local fn=request or http_request
   if not fn and syn then fn=syn.request end
   if fn then
    pcall(fn,{Url='http://127.0.0.1:6463/rpc?v=1',Method='POST',Headers={['Content-Type']='application/json',Origin='https://discord.com'},Body=e:JSONEncode({cmd='INVITE_BROWSER',args={code=invite},nonce=e:GenerateGUID(false)})})
   end
  end)
  pcall(function() h:Notify({Title='Discord',Content='Invite copied: discord.gg/'..invite,Type='Success'}) end)
 end)
 local function fmt(n)
  local s1=tostring(n):reverse():gsub('(%d%d%d)','%1,'):reverse()
  return (s1:gsub('^,',''))
 end
 local function countTo(lbl,target)
  local from=tonumber((lbl.Text:gsub(',','')))or 0
  if instantUI() then lbl.Text=fmt(target) return end
  task.spawn(function()
   local t0=os.clock()
   while lbl.Parent do
    local k=math.min((os.clock()-t0)/0.9,1)
    k=1-(1-k)^3
    lbl.Text=fmt(math.floor(from+(target-from)*k+0.5))
    if k>=1 then break end
    task.wait()
   end
  end)
 end
 local iconDone=false
 local function refresh()
  local body=i.tr.http('https://discord.com/api/v10/invites/'..invite..'?with_counts=true')
  if not body then return false end
  local ok,j=pcall(function() return e:JSONDecode(body) end)
  if not ok or type(j)~='table' or type(j.guild)~='table' then return false end
  if not card.Parent then return true end
  if not cfg.Name and type(j.guild.name)=='string' then nameLbl.Text=j.guild.name end
  if tonumber(j.approximate_presence_count) then countTo(onNum,tonumber(j.approximate_presence_count)) end
  if tonumber(j.approximate_member_count) then countTo(memNum,tonumber(j.approximate_member_count)) end
  if not iconDone and j.guild.icon and j.guild.id and writefile and getcustomasset then
   iconDone=true
   task.spawn(function()
    local ext=tostring(j.guild.icon):sub(1,2)=='a_' and 'gif' or 'png'
    local data=i.tr.http('https://cdn.discordapp.com/icons/'..j.guild.id..'/'..j.guild.icon..'.png?size=128')
    if not data then return end
    local good,asset=pcall(function()
     if makefolder and isfolder and not isfolder('KodUI') then makefolder('KodUI') end
     local path='KodUI/discord_'..invite..'.png'
     writefile(path,data)
     return getcustomasset(path)
    end)
    if good and asset and logo.Parent then
     logo.ImageRectOffset=Vector2.zero
     logo.ImageRectSize=Vector2.zero
     logo.Image=asset
     logo.Size=UDim2.fromScale(1,1)
     i.pop(logo,0.6,0.5)
    end
   end)
  end
  return true
 end
 task.spawn(function()
  while card.Parent and not win._destroyed do
   local ok=refresh()
   if not ok and onNum.Text=='-' then onNum.Text='?' memNum.Text='?' end
   task.wait(ok and 60 or 20)
  end
 end)
 return card
end
i.DISCORD_INVITE='5xqFJAQCJq'
--KODUI_BIG_END
 local K={}K
.__index=K function K:_nextOrder()self._order+=1 return self._order end function
K:Section(L)local M=L if type(L)=='table'then M=L.Name or L.Title or''end M=
tostring(M or'')local N=create('Frame',{Size=UDim2.new(1,0,0,32),
BackgroundTransparency=1,LayoutOrder=self:_nextOrder(),Parent=self.List})local O
=createLabel({Name='Title',Position=UDim2.fromOffset(2,12),Size=UDim2.new(1,-4,0
,16),Text=M,TextSize=13,FontFace=w.Bold,TextColor3=u.Text,Parent=N})pcall(i.sectionDecor,N,O,L)local P={}
function P:Set(Q)setTranslated(O,'Text',tostring(Q))end P.SetTitle=P.Set return
registerElement(self,{},P,N,'Section')end function K:Graph(opts)
 local o=normalizeOptions(opts,{Name='Title',Text='Title'})
 local n=math.clamp(tonumber(o.Points)or 30,8,80)
 local height=math.clamp(tonumber(o.Height)or 70,40,200)
 local card=create('Frame',{Size=UDim2.new(1,0,0,height+34),BackgroundColor3=u.Surface2,BorderSizePixel=0,LayoutOrder=self:_nextOrder(),Parent=self.List})
 addCorner(card,UDim.new(0,8))
 addStroke(card,u.Stroke,1)
 local title=createLabel({Name='Title',Position=UDim2.fromOffset(10,6),Size=UDim2.new(1,-90,0,16),Text=tostring(o.Title or'Graph'),TextSize=13,TextColor3=u.Text,Parent=card})
 local val=createLabel({Position=UDim2.new(1,-80,0,6),Size=UDim2.fromOffset(70,16),Text='',TextSize=12,FontFace=w.Bold,TextColor3=u.Accent,TextXAlignment=Enum.TextXAlignment.Right,Parent=card})
 local area=create('Frame',{Position=UDim2.fromOffset(10,26),Size=UDim2.new(1,-20,0,height),BackgroundTransparency=1,ClipsDescendants=true,Parent=card})
 local bars,data={}, {}
 local gap=2
 for k=1,n do
  data[k]=0
  local b=create('Frame',{AnchorPoint=Vector2.new(0,1),Position=UDim2.new((k-1)/n,0,1,0),Size=UDim2.new(1/n,-gap,0,1),BackgroundColor3=u.Accent,BackgroundTransparency=0.35,BorderSizePixel=0,Parent=area})
  bars[k]=b
 end
 local maxV=tonumber(o.Max)
 local suffix=tostring(o.Suffix or'')
 local G={}
 local function redraw()
  local m=maxV
  if not m then m=1 for k=1,n do if data[k]>m then m=data[k] end end end
  for k=1,n do
   local f=math.clamp(data[k]/m,0,1)
   local goal=UDim2.new(1/n,-gap,0,math.max(1,math.floor(f*height)))
   if instantUI() then bars[k].Size=goal else tween(bars[k],{Size=goal},0.25,Enum.EasingStyle.Quint) end
  end
  val.Text=string.format('%.1f',data[n])..suffix
 end
 function G:Push(v)
  v=tonumber(v)or 0
  table.remove(data,1)
  data[#data+1]=v
  redraw()
 end
 function G:Clear()for k=1,n do data[k]=0 end redraw()end
 function G:Get()return data[n]end
 if type(o.Update)=='function'then
  local rate=math.max(tonumber(o.UpdateRate)or 1,0.1)
  task.spawn(function()
   while card.Parent do
    local ok,v=pcall(o.Update)
    if ok then G:Push(v) end
    task.wait(rate)
   end
  end)
 end
 redraw()
 return registerElement(self,{},G,card,'Graph')
end
i.NOTICE_TYPES={Info={Color3.fromRGB(110,170,250),'info'},Success={Color3.fromRGB(120,210,150),'check-circle'},Warning={Color3.fromRGB(240,205,100),'alert-triangle'},Error={Color3.fromRGB(240,110,110),'x-circle'}}
function K:Notice(opts)
 local o=normalizeOptions(opts,{Name='Title',Text='Content',Desc='Content',Message='Content'})
 local def=i.NOTICE_TYPES[o.Type or'Info']or i.NOTICE_TYPES.Info
 local col=def[1]
 local card=create('Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=u.Surface2:Lerp(col,0.1),BorderSizePixel=0,LayoutOrder=self:_nextOrder(),Parent=self.List})
 card:SetAttribute(i.ATTR_NO_THEME,true)
 addCorner(card,UDim.new(0,8))
 local st=addStroke(card,col,1)
 st.Transparency=0.6
 st:SetAttribute(i.ATTR_NO_THEME,true)
 addPadding(card,14,12,10,10)
 local bar=create('Frame',{Position=UDim2.fromOffset(-14,-10),Size=UDim2.new(0,3,1,20),BackgroundColor3=col,BorderSizePixel=0,Parent=card})
 bar:SetAttribute(i.ATTR_NO_THEME,true)
 local ic,img=createIcon(card,o.Icon or def[2],col,UDim2.new(0,8,0,9))
 img:SetAttribute(i.ATTR_NO_THEME,true)
 local title=createLabel({Name='Title',Position=UDim2.fromOffset(26,0),Size=UDim2.new(1,-26,0,18),Text=tostring(o.Title or o.Type or'Info'),TextSize=13,FontFace=w.Bold,TextColor3=col,Parent=card})
 title:SetAttribute(i.ATTR_NO_THEME,true)
 local body=createLabel({Position=UDim2.fromOffset(26,20),Size=UDim2.new(1,-26,0,0),AutomaticSize=Enum.AutomaticSize.Y,Text=tostring(o.Content or''),TextSize=12,FontFace=w.Regular,TextColor3=u.Muted,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Parent=card})
 local pad=create('Frame',{Size=UDim2.fromOffset(1,1),Position=UDim2.fromOffset(0,0),BackgroundTransparency=1,Parent=card})
 if o.Pulse~=false then
  pcall(function()a:Create(bar,TweenInfo.new(1.6,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{BackgroundTransparency=0.55}):Play()end)
 end
 local N={}
 function N:Set(t)body.Text=tostring(t)end
 function N:SetTitle(t)title.Text=tostring(t)end
 N.SetContent=N.Set
 return registerElement(self,{},N,card,'Notice')
end
function i.rowH(t,desc)
 if t and t._compact then return desc and 44 or 30 end
 return desc and i.ROW_HEIGHT_DESC or i.ROW_HEIGHT
end
function i.subTab(parent,frame,name)
 return setmetatable({Name=name,Window=parent.Window,List=frame,_order=0,_rootTab=parent._rootTab or parent,_parentGroup=parent._groupElement,_compact=parent._compact,_checkbox=parent._checkbox},K)
end
function K:Columns(opts)
 local o=type(opts)=='table'and opts or{}
 local n=math.clamp(math.floor(tonumber(o.Count)or 2),1,4)
 local gap=math.clamp(tonumber(o.Gap)or 16,0,30)
 local row=create('Frame',{Name='Columns',Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=self:_nextOrder(),Parent=self.List})
 local holder=create('Frame',{Name='ColumnHolder',Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Parent=row})
 create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,gap),VerticalAlignment=Enum.VerticalAlignment.Top,Parent=holder})
 if o.Divider~=false then
  for k=1,n-1 do
   local d=create('Frame',{Name='ColumnDivider'..k,AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(k/n,0,0,0),Size=UDim2.new(0,1,1,0),BackgroundColor3=u.Stroke,BorderSizePixel=0,Parent=row})
   create('UIGradient',{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0.7),NumberSequenceKeypoint.new(0.5,0),NumberSequenceKeypoint.new(1,0.7)}),Rotation=90,Parent=d})
  end
 end
 local cols={}
 for k=1,n do
  local f=create('Frame',{Name='Column'..k,Size=UDim2.new(1/n,-math.ceil(gap*(n-1)/n),0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=k,Parent=holder})
  create('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,10),Parent=f})
  cols[k]=i.subTab(self,f,'Column '..k)
 end
 return table.unpack(cols)
end
function K:Box(opts)
 local o=normalizeOptions(opts,{Title='Name',Description='Desc'})
 local H=32
 local card,stroke=createCard(self,'Frame',H)
 card.BackgroundColor3=u.Surface
 card.AutomaticSize=Enum.AutomaticSize.Y
 if o.Outline~=false and stroke then
  stroke.Color=typeof(o.OutlineColor)=='Color3'and o.OutlineColor or Color3.new(1,1,1)
  stroke.Transparency=math.clamp(tonumber(o.OutlineTransparency)or 0.55,0,1)
  stroke.Thickness=1
  stroke:SetAttribute(i.ATTR_NO_THEME,true)
  local base=stroke.Transparency
  card.MouseEnter:Connect(function()if not x then tween(stroke,{Transparency=math.max(base-0.25,0)},0.15)end end)
  card.MouseLeave:Connect(function()tween(stroke,{Transparency=base},0.25)end)
 end
 card.ClipsDescendants=true
 local ix=12
 if o.Icon then createIcon(card,o.Icon,u.Accent,UDim2.new(0,12,0,H/2)) ix=34 end
 local title=createLabel({Name='Title',Position=UDim2.fromOffset(ix,0),Size=UDim2.new(1,-(ix+60),0,H),Text=tostring(o.Name or'Box'),TextSize=14,FontFace=w.Bold,Parent=card})
 local line=create('Frame',{Name='HeaderLine',Position=UDim2.fromOffset(0,H),Size=UDim2.new(1,0,0,1),BackgroundColor3=u.Stroke,BorderSizePixel=0,Parent=card})
 pcall(i.boxFlow,card,H)
 local content=create('Frame',{Name='BoxContent',Position=UDim2.fromOffset(0,H+1),Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Parent=card})
 addPadding(content,6,6,6,6)
 create('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,4),Parent=content})
 local bx=i.subTab(self,content,tostring(o.Name or'Box'))
 bx._compact=o.Compact~=false
 bx._checkbox=o.Checkbox~=false
 bx._groupElement=bx
 local tg=o.Toggle
 if tg==true then tg={}end
 local topts={Name=o.Name,Flag=type(tg)=='table'and tg.Flag or nil,Callback=type(tg)=='table'and tg.Callback or nil}
 local state=type(tg)=='table'and tg.Default==true
 local sw,knob
 local function paint(animate)
  if not sw then return end
  local on=state
  local goalC=on and u.Accent or u.Surface3
  local goalP=on and UDim2.new(1,-14,0.5,0)or UDim2.new(0,2,0.5,0)
  if animate and not instantUI()then
   tween(sw,{BackgroundColor3=goalC},0.18,Enum.EasingStyle.Quint)
   tween(knob,{Position=goalP},0.18,Enum.EasingStyle.Back)
  else
   sw.BackgroundColor3=goalC knob.Position=goalP
  end
 end
 if tg then
  sw=create('TextButton',{Name='Switch',AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-10,0,H/2),Size=UDim2.fromOffset(30,16),BackgroundColor3=u.Surface3,Text='',AutoButtonColor=false,Parent=card})
  addCorner(sw,UDim.new(1,0))
  addStroke(sw,u.Stroke,1)
  knob=create('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,2,0.5,0),Size=UDim2.fromOffset(12,12),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,Parent=sw})
  addCorner(knob,UDim.new(1,0))
  paint(false)
 end
 function bx:Get()return state end
 function bx:Set(v,silent)
  state=v==true
  paint(true)
  if not silent and type(topts.Callback)=='function'then topts.Callback(state)end
 end
 function bx:SetTitle(t)bx.Name=tostring(t)title.Text=bx.Name end
 if sw then
  sw.MouseButton1Click:Connect(function()
   if i.sound then i.sound('Click')end
   bx:Set(not state)
  end)
 end
 registerElement(self,topts,bx,card,'Box')
 return bx
end
function K:SubTabs(opts)
 local o=type(opts)=='table'and opts or{}
 local names=o.Tabs or o.Names or o
 local bar=create('Frame',{Name='SubTabs',Size=UDim2.new(1,0,0,30),BackgroundTransparency=1,LayoutOrder=self:_nextOrder(),Parent=self.List})
 create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,6),VerticalAlignment=Enum.VerticalAlignment.Center,Parent=bar})
 local host=create('Frame',{Name='SubPages',Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=self:_nextOrder(),Parent=self.List})
 local buttons,pages,out,unders={}, {}, {}, {}
 local current
 local function select(idx,animate)
  if idx==current then return end
  current=idx
  for k,b in ipairs(buttons)do
   local on=k==idx
   local goalT=on and 0 or 1
   local goalC=on and u.Text or u.Muted
   if animate and not instantUI()then
    tween(b,{BackgroundTransparency=goalT,TextColor3=goalC},0.18,Enum.EasingStyle.Quint)
    tween(unders[k],{BackgroundTransparency=on and 0 or 1,Size=on and UDim2.new(1,-16,0,2)or UDim2.new(0,0,0,2)},0.22,Enum.EasingStyle.Quint)
   else
    b.BackgroundTransparency=goalT b.TextColor3=goalC
    unders[k].BackgroundTransparency=on and 0 or 1
    unders[k].Size=on and UDim2.new(1,-16,0,2)or UDim2.new(0,0,0,2)
   end
   pages[k].Visible=on
  end
  if animate then
   local n=0
   for _,c in ipairs(pages[idx]:GetChildren())do
    if c:IsA('GuiObject')and n<8 then
     n+=1
     task.delay(0.04*n,function()if c.Parent then pcall(i.pop,c,0.96,0.4)end end)
    end
   end
  end
 end
 for k,nm in ipairs(names)do
  local label=type(nm)=='table'and(nm.Name or nm.Title)or nm
  local b=create('TextButton',{Name='SubTab'..k,Size=UDim2.new(0,0,0,26),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=u.Surface2,BackgroundTransparency=1,Text=tostring(label),TextSize=14,FontFace=w.Bold,TextColor3=u.Muted,AutoButtonColor=false,LayoutOrder=k,Parent=bar})
  addCorner(b,UDim.new(0,7))
  addPadding(b,12,12,0,0)
  local ul=create('Frame',{Name='Underline',AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,0),Size=UDim2.new(0,0,0,2),BackgroundColor3=u.Accent,BackgroundTransparency=1,BorderSizePixel=0,Parent=b})
  addCorner(ul,UDim.new(1,0))
  pcall(i.accentGrad,ul,0,'ab')
  unders[k]=ul
  b:SetAttribute(i.ATTR_NO_DRAG,true)
  buttons[k]=b
  local pg=create('Frame',{Name='SubPage'..k,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Visible=false,Parent=host})
  create('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,10),Parent=pg})
  pages[k]=pg
  local page=i.subTab(self,pg,tostring(label))
  page.Select=function()select(k,true)end
  out[k]=page
  b.MouseButton1Click:Connect(function()
   if i.sound then i.sound('Click')end
   select(k,true)
  end)
 end
 select(math.clamp(tonumber(o.Default)or 1,1,math.max(#buttons,1)),false)
 return table.unpack(out)
end
function K:Divider()local L=create(
'Frame',{Size=UDim2.new(1,0,0,1),BackgroundColor3=u.Stroke,BorderSizePixel=0,
LayoutOrder=self:_nextOrder(),Parent=self.List})return registerElement(self,{},{
},L,'Divider')end function K:Label(L)local M=normalizeOptions(L,{Name='Text',
Title='Text'})local N=createLabel({Size=UDim2.new(1,0,0,18),Text=tostring(M.Text
or''),TextSize=13,FontFace=w.Regular,TextColor3=M.Color or u.Muted,LayoutOrder=
self:_nextOrder(),Parent=self.List})addPadding(N,2)local O={_listeners={}}
function O:Set(P)N.Text=tostring(P)end function O:Get()return N.Text end if
type(M.Update)=='function'then local P=math.max(tonumber(M.UpdateRate)or 1,0.05)
local Q=true table.insert(O._listeners,function()Q=false end)task.spawn(function
()while Q and N.Parent do local R,S=pcall(M.Update)if R and S~=nil then N.Text=
tostring(S)elseif not R then log('label update error: '..tostring(S))end task.
wait(P)end end)function O:SetUpdateRate(R)P=math.max(tonumber(R)or P,0.05)end
end return registerElement(self,M,O,N,'Label')end i.PARAGRAPH_COLORS={Red=Color3
.fromRGB(240,110,110),Orange=Color3.fromRGB(245,160,90),Yellow=Color3.fromRGB(
240,205,100),Green=Color3.fromRGB(120,210,150),Blue=Color3.fromRGB(110,170,250),
Purple=Color3.fromRGB(175,140,250),Pink=Color3.fromRGB(240,140,190),Grey=Color3.
fromRGB(150,150,156),Gray=Color3.fromRGB(150,150,156),White=Color3.fromRGB(235,
235,240)}function K:Paragraph(L)local M=normalizeOptions(L,{Title='Name',Desc=
'Content',Description='Content',Text='Content'})local N=createCard(self,'Frame',
0)N.AutomaticSize=Enum.AutomaticSize.Y addPadding(N,14,14,11,12)create(
'UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,4),
Parent=N})local O=N local P if M.Copyable then O=create('Frame',{Size=UDim2.new(
1,0,0,14),BackgroundTransparency=1,LayoutOrder=1,Parent=N})P=create(
'ImageButton',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,4,0.5,0),Size
=UDim2.fromOffset(16,16),BackgroundTransparency=1,ImageColor3=u.Muted,ScaleType=
Enum.ScaleType.Fit,Parent=O})setIcon(P,'copy')P.MouseEnter:Connect(function()if
x then return end tween(P,{ImageColor3=u.Accent},0.12)end)P.MouseLeave:Connect(
function()tween(P,{ImageColor3=u.Muted},0.2)end)end createLabel({Name='Title',
Size=UDim2.new(1,M.Copyable and-24 or 0,0,14),Text=M.Name or'',LayoutOrder=1,
Parent=O})local Q=createLabel({Name='Content',Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,Text=M.Content or'',TextSize=13,FontFace=w.
Regular,TextColor3=u.Muted,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,
TextYAlignment=Enum.TextYAlignment.Top,LayoutOrder=2,Parent=N})local R=M.Color
if type(R)=='string'then R=i.PARAGRAPH_COLORS[R]or u[R]end local S=O:
FindFirstChild('Title')if typeof(R)=='Color3'then N.BackgroundColor3=u.Surface2:
Lerp(R,0.12)N:SetAttribute(i.ATTR_NO_THEME,true)if S then S.TextColor3=R S:
SetAttribute(i.ATTR_NO_THEME,true)end end local T=M.Image or M.Icon if T~=nil
and T~=''and S then local U=math.clamp(tonumber(M.ImageSize)or 16,12,40)local V=
create('Frame',{Name='TitleRow',Size=UDim2.new(1,0,0,math.max(U,14)),
BackgroundTransparency=1,LayoutOrder=1,Parent=O==N and N or O})local W=create(
'ImageLabel',{Name='ParagraphImage',AnchorPoint=Vector2.new(0,0.5),Position=
UDim2.fromScale(0,0.5),Size=UDim2.fromOffset(U,U),BackgroundTransparency=1,
ImageColor3=typeof(R)=='Color3'and R or u.Accent,ScaleType=Enum.ScaleType.Fit,
Parent=V})setIcon(W,T)S.Parent=V S.AnchorPoint=Vector2.new(0,0.5)S.Position=
UDim2.new(0,U+8,0.5,0)S.Size=UDim2.new(1,-(U+8)-(M.Copyable and 24 or 0),0,14)
end local U={}function U:Set(V)if type(V)=='table'then if V.Title~=nil then U:
SetTitle(V.Title)end V=V.Content or V.Desc if V==nil then return end end Q.Text=
V==nil and''or tostring(V)end U.SetContent=U.Set U.SetDesc=U.Set function U:Get(
)return Q.Text end if type(M.Buttons)=='table'and#M.Buttons>0 then local V=
create('Frame',{Name='Buttons',Size=UDim2.new(1,0,0,30),BackgroundTransparency=1
,LayoutOrder=3,Parent=N})create('UIListLayout',{FillDirection=Enum.FillDirection
.Horizontal,Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder,Parent=V}
)create('UIPadding',{PaddingTop=UDim.new(0,4),Parent=V})for W,X in ipairs(M.
Buttons)do if type(X)=='table'then local Y=X.Primary==true or X.Variant==
'Primary'local Z=create('TextButton',{Size=UDim2.fromOffset(0,26),AutomaticSize=
Enum.AutomaticSize.X,BackgroundColor3=Y and u.Accent or u.Surface,
BorderSizePixel=0,Text='',AutoButtonColor=false,LayoutOrder=W,Parent=V})Z:
SetAttribute(i.ATTR_NO_DRAG,true)addCorner(Z,UDim.new(0,7))if not Y then
addStroke(Z)end local _=10 if X.Icon then createIcon(Z,X.Icon,Y and u.AccentDark
or u.Muted,UDim2.new(0,9,0.5,0))_=29 end addPadding(Z,_,10)createLabel({Size=
UDim2.fromOffset(0,26),AutomaticSize=Enum.AutomaticSize.X,Text=tostring(X.Title
or X.Name or'Button'),TextSize=12,TextColor3=Y and u.AccentDark or u.Text,
TextTruncate=Enum.TextTruncate.None,Parent=Z})Z.MouseButton1Click:Connect(
function()if type(X.Callback)=='function'then runProtected((
'paragraph button "%s"'):format(tostring(X.Title or X.Name)),X.Callback)end end)
end end end if P then P.MouseButton1Click:Connect(function()h:Copy(Q.Text)end)
end return registerElement(self,M,U,N,'Paragraph')end i.BUTTON_STYLES={Primary=
'Accent',Danger='Error'}function K:Button(L)local M=normalizeOptions(L,{Title=
'Name',Description='Desc'})local N=i.BUTTON_STYLES[M.Style]local O=N~=nil local P=i.rowH(self,M.Desc)local Q,R=createCard(self,
'TextButton',P)Q.ClipsDescendants=true if O then Q.BackgroundColor3=u[N]Q.
BackgroundTransparency=0.12 R.Color=u[N]R.Transparency=0.4 Q.MouseEnter:Connect(
function()if x then return end tween(Q,{BackgroundTransparency=0},0.12)tween(R,{
Transparency=0},0.12)end)Q.MouseLeave:Connect(function()tween(Q,{
BackgroundTransparency=0.12},0.25)tween(R,{Transparency=0.4},0.25)end)else
bindHoverStroke(Q,R)end local S=0 if M.Icon then i.hoverIcon(Q,createIcon(Q,M.Icon,O and u.AccentDark or u.Accent,UDim2.new(0,14,0.5,0)),'wiggle')S=26 end local T,U=
 createTitleBlock(Q,M.Name or'Button',M.Desc,60) for V,W in ipairs({T,U})do if S>0
then W.Position+=UDim2.fromOffset(S,0)W.Size-=UDim2.fromOffset(S,0)end if O then
W.TextColor3=u.AccentDark end end i.buttonFx(Q)i.hoverIcon(Q,createIcon(Q,'mouse-pointer-click',O and u.AccentDark or u.Muted,UDim2.new(1,-30,0.5,0)),'tilt')local V={}local W=T.Text local X=T.
TextColor3 local Y=false local Z=0 local _=type(M.Confirm)=='string'and M.
Confirm or'Click again to confirm'local function disarm()Y=false Z+=1 T.Text=W
tween(T,{TextColor3=X},0.2)end local function activate()if V.Locked or V.
_destroyed then return end ripple(Q,O and u.AccentDark or u.Accent)i.burst(Q,O and u.AccentDark or u.Accent,10,true)i.ring(Q,O and u.AccentDark or u.Accent)if M.Confirm
and not Y then Y=true Z+=1 local aa=Z T.Text=_ tween(T,{TextColor3=O and u.
AccentDark or u.Warning},0.15)task.delay(M.ConfirmTimeout or 2.5,function()if Y
and Z==aa then disarm()end end)return end if Y then disarm()end safeCall(M.
Callback)end  Q.MouseButton1Click:Connect(activate)i.pinButton(Q,self.Window,-36,function()return{Title=M.Name or'Button',Icon=M.Icon,Callback=activate}end)local aa=self.Window  local ab=
toKeyCode(M.Keybind)local ac=createLabel({AnchorPoint=Vector2.new(1,0.5),
 Position=UDim2.new(1,-70,0.5,0),Size=UDim2.fromOffset(0,18),AutomaticSize=Enum.AutomaticSize.X,Text='',TextSize=12,TextColor3=O and u.AccentDark or u.Muted ,
TextTruncate=Enum.TextTruncate.None,Visible=false,Parent=Q})local function 
renderKey()ac.Visible=ab~=nil ac.Text=ab and('['..keyDisplayName(ab)..']')or''
 setTitleReserve(T,U,60+(ab and(ac.TextBounds.X+14)or 0)) end ac:
GetPropertyChangedSignal('TextBounds'):Connect(renderKey)if aa then aa:_listen(
'Began',function(ad,ae)if ae or ab==nil or ad.KeyCode~=ab then return end if b:
GetFocusedTextBox()then return end activate()end,V)aa:_registerKeybind({Name=M.
Name or'Button',Element=V,GetKey=function()return ab end,GetActive=function()
return false end})end renderKey()function V:SetKeybind(ad)ab=toKeyCode(ad)
renderKey()end function V:GetKeybind()return ab end function V:Press()activate()
end function V:SetText(ad)W=tostring(ad)if not Y then T.Text=W end end V.
SetTitle=V.SetText return registerElement(self,M,V,Q,'Button')end function K:
Toggle(aa)local ab,ac,ad,ae,L,M=createRowElement(self,aa,{Title='Name',
Description='Desc',CurrentValue='Default',Value='Default'}, 'TextButton',86,'Toggle') local N=x and 36 or 32 local O=x and 14 or 12 local P=ab.Type=='Checkbox'or ab.Style=='Checkbox'or(self._checkbox==true and ab.Type==nil and ab.Style==nil)local Q=x and 20 or 18 local R=create('Frame',{
AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-14,0.5,0),Size=P and UDim2.
fromOffset(Q,Q)or(x and UDim2.fromOffset(36,20)or UDim2.fromOffset(32,18)),
BackgroundColor3=u.Surface3,BorderSizePixel=0,Parent=ac})addCorner(R,P and UDim.new(0,5)or UDim.new(1,0))do local rs=addStroke(R,u.Stroke)if P then rs.Color=u.Muted rs.Transparency=0.5 end end addInnerShadow(R,0.62,0.6)local S
if P then N=Q S=create('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=
UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(Q-6,Q-6),BackgroundTransparency=1
,ImageColor3=u.AccentDark,ImageTransparency=1,ZIndex=2,Parent=R})setIcon(S,
'check')end local T=create('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=
UDim2.new(0,3,0.5,0),Size=UDim2.fromOffset(O,O),BackgroundColor3=u.Muted,
BorderSizePixel=0,Parent=R})addCorner(T,UDim.new(1,0))local U={Value=ab.Default
==true}local function render(V)local W=U.Value local X=V and 0.25 or 0 if P then
T.Visible=false tween(R,{BackgroundColor3=W and u.Accent or u.Surface3},X*0.6)
tween(S,{ImageTransparency=W and 0 or 1},X*0.6)return end tween(R,{
BackgroundColor3=W and u.Accent or u.Surface3},X)tween(T,{Position=W and UDim2.
new(0,N-3-O,0.5,0)or UDim2.new(0,3,0.5,0)},X,Enum.EasingStyle.Back)tween(T,{
BackgroundColor3=W and u.AccentDark or u.Muted},X)if V then tween(T,{Size=UDim2.
fromOffset(O+4,O-2)},0.08)task.delay(0.08,function()tween(T,{Size=UDim2.
fromOffset(O,O)},0.2,Enum.EasingStyle.Back)end)end end local V=false function U:
Set(W,X)W=W==true if W==U.Value then return end U.Value=W render(true)if not V then flashStroke(ad)end if W and V then i.burst(P and R or T,u.Accent,9)end  if V then i.sound(W and'ToggleOn'or'ToggleOff')if W then i.burst(ac,u.Accent,12)end end   if not X then safeCall(ab.Callback,W)end end function U:
Get()return U.Value end render(false) ac:SetAttribute('KodUIOwnSound',true) ac.MouseButton1Click:Connect(function()V=
true U:Set(not U.Value)V=false end)local W=self.Window local X=toKeyCode(ab.
Keybind)local Y=createLabel({AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-(14+N+38),0.5,0) ,Size=UDim2.fromOffset(0,18),AutomaticSize=Enum.AutomaticSize.
X,Text='',TextSize=12,TextColor3=u.Muted,TextTruncate=Enum.TextTruncate.None,
Visible=false,Parent=ac})local function renderKey()Y.Visible=X~=nil Y.Text=X and
('['..keyDisplayName(X)..']')or''local Z=X and(Y.TextBounds.X+10)or 0
 setTitleReserve(L,M,86+Z) end Y:GetPropertyChangedSignal('TextBounds'):Connect(
renderKey)function U:SetKeybind(Z)X=toKeyCode(Z)renderKey()end function U:
GetKeybind()return X end W:_listen('Began',function(Z,_)if _ or U.Locked or X==
nil then return end if Z.KeyCode~=X or b:GetFocusedTextBox()then return end U:
Set(not U.Value)end,U)W:_registerKeybind({Name=ab.Name or'Toggle',Element=U,
GetKey=function()return X end,GetActive=function()return U.Value end})renderKey(
) local Z=registerElement(self,ab,U,ac,'Toggle')i.pinButton(ac,W,-(14+N+8),function()return{Title=ab.Name or'Toggle',Icon=ab.Icon,Toggle=U}end) if type(ab.Loop)=='function'then
local _ local function syncLoop(af)if af==true and not(_ and _.Running)then _=W:
Loop(ab.Loop,ab.LoopDelay or ab.Delay,ab.Name or'Toggle')elseif af~=true and _
then _:Stop()_=nil end end local af=U.Set function U:Set(ag,ah)af(self,ag,ah)
syncLoop(U.Value)end table.insert(U._listeners,function()syncLoop(false)end)task
.defer(function()if not U._destroyed then syncLoop(U.Value)end end)end if ab.
MobileButton and(x or ab.MobileButton=='Always')then W:FloatingButton({Title=ab.
Name or'Toggle',Icon=ab.MobileIcon,Toggle=U})end if U.Value then safeCall(ab.
Callback,true)end return Z end function K:Slider(aa)local ab=normalizeOptions(aa
,{Title='Name',Description='Desc',CurrentValue='Default',Value='Default',
Increment='Step'})local ac=math.min(tonumber(ab.Min)or 0,tonumber(ab.Max)or 100)
local ad=math.max(tonumber(ab.Min)or 0,tonumber(ab.Max)or 100)local ae=tonumber(
ab.Step)or 1 local af=ab.Suffix or''local ag=createStepper(ac,ad,ae)local ah=
self.Window local L=i.ROW_HEIGHT_DESC+4+(ab.Desc and 18 or 0)local M,N=
createCard(self,'Frame',L)bindHoverStroke(M,N)createLabel({Name='Title',Position
=UDim2.fromOffset(14,10),Size=UDim2.new(1,-120,0,18),Text=ab.Name or'Slider',
Parent=M})if ab.Desc then createLabel({Name='Desc',Position=UDim2.fromOffset(14,
28),Size=UDim2.new(1,-28,0,17),Text=ab.Desc,TextSize=13,FontFace=w.Regular,
TextColor3=u.Muted,Parent=M})end local O=create('Frame',{AnchorPoint=Vector2.
new(1,0),Position=UDim2.new(1,-10,0,8),Size=UDim2.fromOffset(40,22),
BackgroundColor3=u.Surface,BorderSizePixel=0,ClipsDescendants=true,Parent=M})
addCorner(O,UDim.new(0,6))local P=addStroke(O)local Q=createLabel({Size=UDim2.
new(1,0,1,0),TextSize=13,TextColor3=u.Accent,TextXAlignment=Enum.TextXAlignment.
Center,TextTruncate=Enum.TextTruncate.None,Parent=O})local R=create('TextBox',{
Position=UDim2.fromOffset(9,0),Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.
AutomaticSize.X,BackgroundTransparency=1,Text='',TextColor3=u.Text,TextSize=13,
FontFace=w.Medium,TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false
,Visible=false,Parent=O})create('UISizeConstraint',{MinSize=Vector2.new(14,0),
Parent=R})local S=createLabel({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.
AutomaticSize.X,Text=af,TextSize=13,TextColor3=u.Accent,TextTruncate=Enum.
TextTruncate.None,Visible=false,Parent=O})local T=create('TextButton',{Size=
UDim2.fromScale(1,1),BackgroundTransparency=1,Text='',AutoButtonColor=false,
ZIndex=2,Parent=O})local U=false local function fitChip(V)local W if U then
local X=R.AbsoluteSize.X/ah.Scale.Scale W=9+X+S.TextBounds.X+9 S.Position=UDim2.
fromOffset(9+X,0)else W=Q.TextBounds.X+18 end W=math.max(W,36)if V then O.Size=
UDim2.fromOffset(W,22)else tween(O,{Size=UDim2.fromOffset(W,22)},0.2)end end Q:
GetPropertyChangedSignal('TextBounds'):Connect(function()if not U then fitChip(
false)end end)R:GetPropertyChangedSignal('AbsoluteSize'):Connect(function()if U
then fitChip(false)end end)local V=create('Frame',{Position=UDim2.new(0,14,0,L-
16),Size=UDim2.new(1,-28,0,5),BackgroundColor3=u.Surface3,BorderSizePixel=0,
Parent=M})addCorner(V,UDim.new(1,0))addInnerShadow(V,0.6,1)local W=create('Frame',{Size=UDim2.new(0,0,1,0),BackgroundColor3=u.Accent,BorderSizePixel=0,Parent=V})addCorner(W,UDim.new(1,0))pcall(i.accentGrad,W,0,'ab')local X=create('Frame',{AnchorPoint=Vector2.
new(0.5,0.5),Position=UDim2.new(0,0,0.5,0),Size=UDim2.fromOffset(12,12),
BackgroundColor3=u.Accent,BorderSizePixel=0,ZIndex=3,Parent=V})addCorner(X,UDim.
new(1,0))local Y=create('TextButton',{Position=UDim2.new(0,8,0,L-(x and 35 or 29
)),Size=UDim2.new(1,-16,0,x and 38 or 26),BackgroundTransparency=1,Text='',
AutoButtonColor=false,ZIndex=4,Parent=M})local Z={Value=math.clamp(tonumber(ab.
Default)or ac,ac,ad)}local _=false T.MouseEnter:Connect(function()if x then
return end tween(P,{Color=u.StrokeHover},0.12)end)T.MouseLeave:Connect(function(
)if not R:IsFocused()then tween(P,{Color=u.Stroke},0.2)end end)T.
MouseButton1Click:Connect(function()U=true R.Text=ag.format(Z.Value)Q.Visible=
false R.Visible=true S.Visible=af~=''T.Visible=false tween(P,{Color=u.
StrokeHover},0.12)R:CaptureFocus()task.defer(fitChip,false)end)R.FocusLost:
Connect(function()local ai=tonumber(R.Text)U=false R.Visible=false S.Visible=
false Q.Visible=true T.Visible=true tween(P,{Color=u.Stroke},0.2)if ai then Z:
Set(ai)end fitChip(false)end)Y.MouseEnter:Connect(function()if x then return end
if not _ then tween(X,{Size=UDim2.fromOffset(14,14)},0.15,Enum.EasingStyle.Back)
end end)Y.MouseLeave:Connect(function()if not _ then tween(X,{Size=UDim2.
fromOffset(12,12)},0.2)end end)local ai=ag.snap local function getAlpha()if ad-
ac==0 then return 0 end return(Z.Value-ac)/(ad-ac)end local function moveTo(aj,
ak,al)al=al or Enum.EasingStyle.Linear tween(W,{Size=UDim2.new(aj,0,1,0)},ak,al)
tween(X,{Position=UDim2.new(aj,0,0.5,0)},ak,al)end local function render(aj,ak)
moveTo(getAlpha(),aj,ak)Q.Text=ag.format(Z.Value)..af end local function 
renderWithNudge(aj)local ak=getAlpha()local al=math.max(V.AbsoluteSize.X,1)local
am=(ak>=aj and 1 or-1)*(5/al)moveTo(math.clamp(ak+am,0,1),0.22,Enum.EasingStyle.
Quint)task.delay(0.22,function()if not _ then moveTo(getAlpha(),0.18,Enum.
EasingStyle.Quint)end end)Q.Text=ag.format(Z.Value)..af end local function 
pulseKnob()tween(X,{Size=UDim2.fromOffset(14,12)},0.08)task.delay(0.1,function()
tween(X,{Size=UDim2.fromOffset(12,12)},0.25,Enum.EasingStyle.Quint)end)end
function Z:Set(aj,ak)aj=ai(tonumber(aj)or ac)if aj==Z.Value then return end
local al=getAlpha()Z.Value=aj if _ then render(0.05)else renderWithNudge(al)
pulseKnob()flashStroke(N)end if not ak then safeCall(ab.Callback,aj)end end
function Z:Get()return Z.Value end function Z:SetMin(aj)return Z:SetRange(aj,ad)
end function Z:SetMax(aj)return Z:SetRange(ac,aj)end function Z:SetRange(aj,ak,
al)ac=math.min(tonumber(aj)or ac,tonumber(ak)or ad)ad=math.max(tonumber(aj)or ac
,tonumber(ak)or ad)ae=tonumber(al)or ae ag=createStepper(ac,ad,ae)ai=ag.snap Z.
Value=ai(Z.Value)render(0.2,Enum.EasingStyle.Quint)end local function 
setFromScreenX(aj)local ak=V.AbsoluteSize.X if ak<=0 then return end local al=
math.clamp((aj-V.AbsolutePosition.X)/ak,0,1)Z:Set(ac+(ad-ac)*al)end Y.InputBegan
:Connect(function(aj)if isPress(aj)and not Z.Locked then _=true tween(X,{Size=
UDim2.fromOffset(16,16)},0.15,Enum.EasingStyle.Back)setFromScreenX(
getMousePosition().X)end end)ah:_listen('Changed',function(aj)if _ and isMove(aj
)then setFromScreenX(getMousePosition().X)end end,Z)ah:_listen('Ended',function(
aj)if _ and isPress(aj)then  _=false tween(X,{Size=UDim2.fromOffset(12,12)},0.2)i.burst(X,u.Accent,8)i.sound('Tab')safeCall(ab.OnRelease,Z.Value) end end,Z)Z.Value=ai(Z.Value)render(0)task.defer(
fitChip,true)return registerElement(self,ab,Z,M,'Slider')end i.
DROPDOWN_CHIP_MAX_TEXT=146 function K:Dropdown(aa)local ab=normalizeOptions(aa,{
Title='Name',Description='Desc',CurrentOption='Default',Value='Default',
MultipleOptions='Multi',Values='Options'})local ac=ab.Multi==true if ac and
type(ab.Default)~='table'and ab.Default~=nil then ab.Default={ab.Default}elseif
not ac and type(ab.Default)=='table'then ab.Default=ab.Default[1]end local ad=
table.clone(ab.Options or{})local ae=ab.Placeholder or'None'local af=ab.
SearchAfter or 6 local ag,ah,ai,aj=createRowElement(self,ab,{},'Frame')ah.
ClipsDescendants=true local ak=create('TextButton',{Size=UDim2.new(1,0,0,aj),
BackgroundTransparency=1,Text='',AutoButtonColor=false,Parent=ah})local al,am=
createTitleBlock(ak,ab.Name or'Dropdown',ab.Desc,180)local L=create('Frame',{
AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),Size=UDim2.
fromOffset(60,i.CHIP_HEIGHT),BackgroundColor3=u.Surface,BorderSizePixel=0,
ClipsDescendants=true,Parent=ak})addCorner(L,UDim.new(0,6))local M=addStroke(L)
local N=createLabel({Position=UDim2.fromOffset(10,0),Size=UDim2.new(1,-34,1,0),
TextColor3=u.Muted,TextSize=13,TextTruncate=Enum.TextTruncate.None,
ClipsDescendants=true,Parent=L})local O=createChevron(L,1,-6)local P=
createLabel({Position=UDim2.fromOffset(0,1000),Size=UDim2.fromOffset(0,i.
CHIP_HEIGHT),AutomaticSize=Enum.AutomaticSize.X,TextSize=13,TextTransparency=1,
TextTruncate=Enum.TextTruncate.None,Parent=L})local Q=''local function 
truncatedSelection()P.Text=Q if P.TextBounds.X<=i.DROPDOWN_CHIP_MAX_TEXT then
return Q end local R=utf8.len(Q)local function prefix(S)if not R then return Q:
sub(1,S)end return Q:sub(1,(utf8.offset(Q,S+1)or#Q+1)-1)end local S,T=0,(R or#Q)
-1 while S<T do local U=math.ceil((S+T)/2)P.Text=prefix(U)..'..'if P.TextBounds.
X<=i.DROPDOWN_CHIP_MAX_TEXT then S=U else T=U-1 end end return prefix(S)..'..'
end local function fitChip(R)local S=math.clamp(N.TextBounds.X+10+34,60,190)
setTitleReserve(al,am,S+20)if R then L.Size=UDim2.fromOffset(S,i.CHIP_HEIGHT)
else tween(L,{Size=UDim2.fromOffset(S,i.CHIP_HEIGHT)},0.2)end end N:
GetPropertyChangedSignal('TextBounds'):Connect(function()fitChip(false)end)local
R=create('Frame',{Position=UDim2.new(0,10,0,aj),Size=UDim2.new(1,-20,0,0),
BackgroundTransparency=1,Parent=ah})create('UIListLayout',{SortOrder=Enum.
SortOrder.LayoutOrder,Padding=UDim.new(0,4),Parent=R})local S={Open=false}local
T={}local U={}local V=''local W=0 local X=create('Frame',{Size=UDim2.new(1,0,0,i
.OPTION_HEIGHT),BackgroundColor3=u.Surface,BackgroundTransparency=1,
BorderSizePixel=0,LayoutOrder=0,Visible=false,Parent=R})addCorner(X,UDim.new(0,6
))local Y=addStroke(X,u.Stroke,1)local Z,_=createIcon(X,'search',u.Muted,UDim2.
new(0,10,0.5,0))_.Parent.Size=UDim2.fromOffset(14,14)_.ImageTransparency=1 local
an=create('TextBox',{Position=UDim2.fromOffset(32,0),Size=UDim2.new(1,-40,1,0),
BackgroundTransparency=1,Text='',PlaceholderText='Search',PlaceholderColor3=u.
Muted,TextColor3=u.Text,TextSize=13,FontFace=w.Regular,TextXAlignment=Enum.
TextXAlignment.Left,ClearTextOnFocus=false,TextTransparency=1,Parent=X})local 
function matchesSearch(ao)return V==''or string.find(string.lower(tostring(ao)),
V,1,true)~=nil end if ac then for ao,ap in ipairs(ab.Default or{})do T[ap]=true
end elseif ab.Default~=nil then T[ab.Default]=true end local function 
getSelection()if ac then local ao={}for ap,aq in ipairs(ad)do if T[aq]then table
.insert(ao,aq)end end return ao end for ao,ap in ipairs(ad)do if T[ap]then
return ap end end return nil end local function renderSelection()local ao=
getSelection()if ac then local ap={}for aq,ar in ipairs(ao)do ap[aq]=tostring(ar
)end Q=#ap>0 and table.concat(ap,', ')or ae else Q=ao~=nil and tostring(ao)or ae
end N.Text=truncatedSelection()for ap,aq in pairs(U)do local ar=T[ap]==true if
aq.On~=ar then aq.On=ar tween(aq.Label,{TextColor3=ar and u.Text or u.Muted},
0.15)if S.Open then tween(aq.Check,{ImageTransparency=ar and 0 or 1},0.15)tween(
aq.CheckScale,{Scale=ar and 1 or 0.6},ar and 0.3 or 0.15,ar and Enum.EasingStyle
.Back or Enum.EasingStyle.Quint)end end end end local function 
visibleOptionCount()local ao=0 for ap,aq in ipairs(ad)do if matchesSearch(aq)
then ao+=1 end end return ao end local function applySearch()for ao,ap in pairs(
U)do ap.Frame.Visible=matchesSearch(ao)end end local function openHeight()local
ao=visibleOptionCount()+(X.Visible and 1 or 0)return aj+ao*(i.OPTION_HEIGHT+4)+8
end local function fadeRow(ao,ap)if not ao.Stroke then ao.Stroke=addStroke(ao.
Frame,u.Stroke,1)end local aq=ap and ao.On tween(ao.Check,{ImageTransparency=aq
and 0 or 1},0.18)ao.CheckScale.Scale=aq and 1 or 0.6 tween(ao.Label,{
TextTransparency=ap and 0 or 1},0.18)tween(ao.Stroke,{Transparency=ap and 0 or 1
},0.18)tween(ao.Frame,{BackgroundTransparency=ap and 0 or 1},0.18)end local 
function setOpen(ao)S.Open=ao X.Visible=#ad>af if not ao then V=''an.Text=''an:
ReleaseFocus()applySearch()end tween(ah,{Size=UDim2.new(1,0,0,ao and openHeight(
)or aj)},0.3,Enum.EasingStyle.Quint)tween(X,{BackgroundTransparency=ao and 0 or
1},0.2)tween(Y,{Transparency=ao and 0 or 1},0.2)tween(an,{TextTransparency=ao
and 0 or 1},0.2)tween(_,{ImageTransparency=ao and 0 or 1},0.2)O:Set(ao)tween(M,{
Color=ao and u.StrokeHover or u.Stroke},0.2)W+=1 local ap=W if ao then task.
spawn(function()local aq=true for ar,as in ipairs(ad)do local at=U[as]if at and
at.Frame.Visible then if not aq then task.wait(0.025)if W~=ap or not S.Open then
return end end  aq=false i.pop(at.Frame,0.8,0.3)fadeRow(at,true)end  end end)else local aq={}for ar,as in
ipairs(ad)do local at=U[as]if at and at.Frame.Visible then table.insert(aq,at)
end end task.spawn(function()for ar=#aq,1,-1 do fadeRow(aq[ar],false)if ar>1
then task.wait(0.015)if W~=ap or S.Open then return end end end end)end end
local function buildRows()local ao={}for ap,aq in ipairs(ad)do ao[aq]=ap end for
ap,aq in pairs(U)do if not ao[ap]then aq.Frame:Destroy()U[ap]=nil end end for ap
,aq in ipairs(ad)do local ar=U[aq]if ar then ar.Frame.LayoutOrder=ap continue
end local as=create('TextButton',{Size=UDim2.new(1,0,0,i.OPTION_HEIGHT),
BackgroundColor3=u.Surface,BackgroundTransparency=1,Text='',AutoButtonColor=
false,LayoutOrder=ap,Parent=R})addCorner(as,UDim.new(0,6))local at=create(
'ImageLabel',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),
Size=UDim2.fromOffset(14,14),BackgroundTransparency=1,ImageColor3=u.Accent,
ImageTransparency=1,ScaleType=Enum.ScaleType.Fit,Parent=as})setIcon(at,'check')
local au=create('UIScale',{Scale=0.6,Parent=at})local av=createLabel({Position=
UDim2.fromOffset(12,-1),Size=UDim2.new(1,-36,1,0),Text=tostring(aq),TextSize=13,
TextColor3=u.Muted,TextTransparency=1,Parent=as})local aw={Frame=as,Label=av,
Check=at,CheckScale=au,Stroke=nil,On=nil}U[aq]=aw as.MouseEnter:Connect(function
()if x then return end tween(av,{TextColor3=u.Text},0.15)if aw.Stroke then
tween(aw.Stroke,{Color=u.StrokeHover},0.12)end end)as.MouseLeave:Connect(
function()tween(av,{TextColor3=T[aq]and u.Text or u.Muted},0.2)if aw.Stroke then
tween(aw.Stroke,{Color=u.Stroke},0.2)end end)as.MouseButton1Click:Connect(
function() if not S.Open then return end i.sound('Click')if not T[aq]then i.burst(as,u.Accent,6,true)end if T[aq]then T[aq]=nil else  if not ac
then T={}end T[aq]=true end renderSelection()safeCall(ab.Callback,getSelection()
)if not ac and T[aq]then setOpen(false)end end)end applySearch()if S.Open then
ah.Size=UDim2.new(1,0,0,openHeight())end end function S:Set(ao,ap)T={}if ac then
for aq,ar in ipairs(type(ao)=='table'and ao or{ao})do T[ar]=true end elseif ao~=
nil then T[ao]=true end renderSelection()flashStroke(ai)if not ap then safeCall(
ab.Callback,getSelection())end end function S:Get()return getSelection()end
function S:Select(ao)return S:Set(ao)end function S:Refresh(ao,ap)ad=table.
clone(ao or{})if not ap then T={}end buildRows()renderSelection()if S.Open then
setOpen(true)end end function S:SetOpen(ao)setOpen(ao==true)end function S:
GetOptions()return table.clone(ad)end function S:Add(ao)if table.find(ad,ao)then
return end local ap=table.clone(ad)table.insert(ap,ao)S:Refresh(ap,true)end
function S:Remove(ao)local ap=table.find(ad,ao)if not ap then return end local
aq=table.clone(ad)table.remove(aq,ap)local ar=T[ao]T[ao]=nil S:Refresh(aq,true)
if ar then safeCall(ab.Callback,getSelection())end end function S:Clear(ao)S:
Set(ac and{}or nil,ao)end ak.MouseButton1Click:Connect(function()setOpen(not S.
Open)end)if ab.Players then local function playerNames()local ao={}for ap,aq in
ipairs(f:GetPlayers())do if not(ab.ExcludeSelf and aq==g)then table.insert(ao,ab
.UseDisplayName and aq.DisplayName or aq.Name)end end table.sort(ao,function(ap,
aq)return string.lower(ap)<string.lower(aq)end)return ao end ad=playerNames()
local function resync()task.defer(function()if not S._destroyed then S:Refresh(
playerNames(),true)end end)end local ao=f.PlayerAdded:Connect(resync)local ap=f.
PlayerRemoving:Connect(resync)S._listeners=S._listeners or{}table.insert(S.
_listeners,function()ao:Disconnect()ap:Disconnect()end)end an.Focused:Connect(
function()tween(_,{ImageColor3=u.Text},0.15)tween(Y,{Color=u.StrokeHover},0.15)
end)an.FocusLost:Connect(function()tween(_,{ImageColor3=u.Muted},0.2)tween(Y,{
Color=u.Stroke},0.2)end)an:GetPropertyChangedSignal('Text'):Connect(function()V=
string.lower(an.Text)applySearch()if S.Open then tween(ah,{Size=UDim2.new(1,0,0,
openHeight())},0.2,Enum.EasingStyle.Quint)end end)buildRows()renderSelection()
task.defer(fitChip,true)return registerElement(self,ab,S,ah,'Dropdown')end
function K:Input(aa)if type(aa)=='table'and(aa.MultiLine or aa.Multiline)then
return self:TextArea(aa)end local ab,ac,ad,ae,af,ah=createRowElement(self,aa,{
Title='Name',Description='Desc',PlaceholderText='Placeholder',CurrentValue=
'Default',Value='Default'},'Frame',160,'Input')local ai=self.Window local aj=ab.
Icon~=nil local ak=tonumber(ab.MaxLength)local al=create('Frame',{AnchorPoint=
Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),Size=UDim2.fromOffset(170,26)
,BackgroundColor3=u.Surface,BorderSizePixel=0,ClipsDescendants=true,Parent=ac})
addCorner(al,UDim.new(0,6))local am=addStroke(al)addInnerShadow(al,0.6,0.45)if
aj then createIcon(al,ab.Icon,u.Muted,UDim2.new(0,8,0.5,0))end local function 
clampLength(an)an=tostring(an or'')if ak and#an>ak then return an:sub(1,ak)end
return an end local an=create('TextBox',{Position=UDim2.fromOffset(aj and 30 or
8,0),Size=UDim2.new(1,aj and-38 or-16,1,0),BackgroundTransparency=1,Text=
clampLength(ab.Default),PlaceholderText=ab.Placeholder or'',PlaceholderColor3=u.
Muted,TextColor3=u.Text,TextSize=14,FontFace=w.Regular,TextXAlignment=Enum.
TextXAlignment.Left,ClearTextOnFocus=ab.ClearOnFocus==true,TextTruncate=Enum.
TextTruncate.None,ClipsDescendants=true,Parent=al})local ao=false local ap=(aj
and 30 or 8)+8 local function fitBox(aq)local ar=ac.AbsoluteSize.X/ai.Scale.
Scale local as=math.clamp(ar-14-110-20,100,200)local at=an.TextBounds.X if#an.
Text==0 then at=math.min(an.TextBounds.X,90)end local au=math.clamp(at+ap+12,90,
as)+(ao and 8 or 0)au=math.min(au,as+8)setTitleReserve(af,ah,au+20)if aq then al
.Size=UDim2.fromOffset(au,26)else tween(al,{Size=UDim2.fromOffset(au,26)},0.18)
end end ac:GetPropertyChangedSignal('AbsoluteSize'):Connect(function()fitBox(
true)end)an:GetPropertyChangedSignal('Text'):Connect(function()local aq=
clampLength(an.Text)if aq~=an.Text then an.Text=aq return end fitBox(false)if an
:IsFocused()then safeCall(ab.OnChanged,an.Text)end end)an:
GetPropertyChangedSignal('TextBounds'):Connect(function()fitBox(false)end)task.
defer(fitBox,true)an.Focused:Connect(function()ao=true tween(am,{Color=u.
StrokeHover},0.15)fitBox(false)end)an.FocusLost:Connect(function(aq)ao=false
tween(am,{Color=u.Stroke},0.15)fitBox(false)if ab.Numeric and not tonumber(an.
Text)then an.Text=''return end safeCall(ab.Callback,an.Text,aq)end)local aq={}
function aq:Set(ar,as)an.Text=clampLength(ar)flashStroke(ad)if not as then
safeCall(ab.Callback,an.Text,false)end end function aq:Get()return an.Text end
function aq:SetPlaceholder(ar)an.PlaceholderText=tostring(ar)end function aq:
Focus()an:CaptureFocus()end return registerElement(self,ab,aq,ac,'Input')end
function K:Keybind(aa)local ab,ac,ad,ae,af,ah=createRowElement(self,aa,{Title=
'Name',Description='Desc',CurrentKeybind='Default',Value='Default'},'Frame',110,
'Keybind')local ai=self.Window ab.Default=toKeyCode(ab.Default)local aj=ab.Mode
=='Hold'local ak=ab.Mode=='Toggle'local al=create('TextButton',{AnchorPoint=
Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),Size=UDim2.fromOffset(44,i.
CHIP_HEIGHT),BackgroundColor3=u.Surface,BorderSizePixel=0,Text='',
AutoButtonColor=false,ClipsDescendants=true,Parent=ac})addCorner(al,UDim.new(0,6
))local am=addStroke(al)local an=createLabel({Size=UDim2.new(1,0,1,0),TextSize=
13,TextColor3=u.Muted,TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=
Enum.TextTruncate.None,Parent=al})local ao={Value=ab.Default,Listening=false,
Held=false,State=ab.DefaultState==true}local function fitChip(ap)local aq=math.
max(an.TextBounds.X+20,36)setTitleReserve(af,ah,aq+20)if ap then al.Size=UDim2.
fromOffset(aq,i.CHIP_HEIGHT)else tween(al,{Size=UDim2.fromOffset(aq,i.
CHIP_HEIGHT)},0.2)end end an:GetPropertyChangedSignal('TextBounds'):Connect(
function()fitChip(false)end)local function render()an.Text=ao.Listening and'...'
or keyDisplayName(ao.Value)tween(am,{Color=ao.Listening and u.StrokeHover or u.
Stroke},0.15)tween(an,{TextColor3=ao.Listening and u.Accent or u.Muted},0.15)end
local function releaseHold()if ao.Held then ao.Held=false safeCall(ab.Callback,
false)end end function ao:Set(ap,aq)local ar=ao.Listening releaseHold()ap=
toKeyCode(ap)ao.Value=ap ao.Listening=false render()if not ar then flashStroke(
ad)end if not aq then safeCall(ab.OnChanged,ap)end end function ao:Get()return
ao.Value end function ao:GetState()if aj then return ao.Held end return ao.State
end function ao:SetState(ap,aq)ao.State=ap==true if not aq then safeCall(ab.
Callback,ao.State)end end al.MouseButton1Click:Connect(function()ao.Listening=
not ao.Listening render()end)ai:_listen('Began',function(ap,aq)if ap.
UserInputType~=Enum.UserInputType.Keyboard then return end if ao.Listening then
if b:GetFocusedTextBox()then ao.Listening=false render()return end ai.
_consumedKey=ap.KeyCode ai._consumedAt=os.clock()if ap.KeyCode==Enum.KeyCode.
Escape then ao.Listening=false render()elseif ap.KeyCode==Enum.KeyCode.Backspace
or ap.KeyCode==Enum.KeyCode.Delete then ao:Set(nil)else ao:Set(ap.KeyCode)end
return end if aq or ao.Locked or ao.Value==nil or ap.KeyCode~=ao.Value then
return end if aj then ao.Held=true safeCall(ab.Callback,true)elseif ak then ao:
SetState(not ao.State)else safeCall(ab.Callback,ap.KeyCode)end end,ao)ai:
_registerKeybind({Name=ab.Name or'Keybind',Element=ao,GetKey=function()return ao
.Value end,GetActive=function()if aj then return ao.Held elseif ak then return
ao.State end return nil end})if aj then ai:_listen('Ended',function(ap)if ap.
KeyCode==ao.Value then releaseHold()end end,ao)end render()task.defer(fitChip,
true)return registerElement(self,ab,ao,ac,'Keybind','OnChanged')end local 
function colorToHex(aa)return string.format('#%02X%02X%02X',math.floor(aa.R*255+
0.5),math.floor(aa.G*255+0.5),math.floor(aa.B*255+0.5))end local function 
parseColor(aa)if type(aa)=='string'then local ab,ac=pcall(Color3.fromHex,aa)
return ab and ac or nil end if typeof(aa)=='Color3'then return aa end return nil
end local function exemptFromTheme(aa)aa:SetAttribute(i.ATTR_NO_THEME,true)
return aa end function K:ColorPicker(aa)local ab,ac,ad,ae=createRowElement(self,
aa,{Title='Name',Description='Desc',Color='Default',CurrentValue='Default',Value
='Default'},'Frame')ac.ClipsDescendants=true local af=create('TextButton',{Size=
UDim2.new(1,0,0,ae),BackgroundTransparency=1,Text='',AutoButtonColor=false,
Parent=ac})createTitleBlock(af,ab.Name or'Color',ab.Desc,90)local ah=
exemptFromTheme(create('Frame',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.
new(1,-34,0.5,0),Size=UDim2.fromOffset(36,20),BorderSizePixel=0,Parent=af}))
addCorner(ah,UDim.new(0,6))addStroke(ah,u.Stroke)local ai=createChevron(af,1,-12
)local aj=create('Frame',{Position=UDim2.fromOffset(14,ae+2),Size=UDim2.new(1,-28,0,ab.Alpha and 180 or 156),BackgroundTransparency=1,Visible=false,Parent=ac})local ak=
exemptFromTheme(create('TextButton',{Size=UDim2.new(1,-30,0,110),
BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,Text='',AutoButtonColor=
false,ClipsDescendants=true,Parent=aj}))addCorner(ak,UDim.new(0,6))local al=
create('UIGradient',{Color=ColorSequence.new(Color3.new(1,1,1),Color3.new(1,0,0)
),Parent=ak})local am=exemptFromTheme(create('Frame',{Size=UDim2.fromScale(1,1),
BackgroundColor3=Color3.new(0,0,0),BorderSizePixel=0,Parent=ak}))create(
'UIGradient',{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(1,0)}),Rotation=90,Parent=am})local an=
exemptFromTheme(create('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.
fromOffset(10,10),BackgroundTransparency=1,ZIndex=3,Parent=ak}))addCorner(an,
UDim.new(1,0))addStroke(an,Color3.new(1,1,1),0,2)local ao=exemptFromTheme(
create('TextButton',{AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,0,0,0),
Size=UDim2.fromOffset(14,110),BorderSizePixel=0,Text='',AutoButtonColor=false,
Parent=aj}))addCorner(ao,UDim.new(0,6))create('UIGradient',{Color=ColorSequence.
new({ColorSequenceKeypoint.new(0,Color3.fromRGB(255,0,0)),ColorSequenceKeypoint.
new(1/6,Color3.fromRGB(255,255,0)),ColorSequenceKeypoint.new(2/6,Color3.fromRGB(
0,255,0)),ColorSequenceKeypoint.new(3/6,Color3.fromRGB(0,255,255)),
ColorSequenceKeypoint.new(4/6,Color3.fromRGB(0,0,255)),ColorSequenceKeypoint.
new(5/6,Color3.fromRGB(255,0,255)),ColorSequenceKeypoint.new(1,Color3.fromRGB(
255,0,0))}),Rotation=90,Parent=ao})local ap=exemptFromTheme(create('Frame',{
AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0,0),Size=UDim2.
fromOffset(18,5),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=3,
Parent=ao}))addCorner(ap,UDim.new(1,0))addStroke(ap,u.AccentDark,0.4)local aq=
create('Frame',{Position=UDim2.fromOffset(6,122),Size=UDim2.fromOffset(118,28),
BackgroundColor3=u.Surface,BorderSizePixel=0,Parent=aj})addCorner(aq,UDim.new(0,
6))local ar=addStroke(aq)local as=create('TextBox',{Position=UDim2.fromOffset(14
,0),Size=UDim2.new(1,-24,1,0),BackgroundTransparency=1,Text='',TextTruncate=Enum
.TextTruncate.None,ClipsDescendants=false,TextColor3=u.Text,TextSize=13,FontFace
=w.Regular,TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false,Parent
=aq})local at=createLabel({Position=UDim2.fromOffset(134,122),Size=UDim2.new(1,-
134,0,28),TextXAlignment=Enum.TextXAlignment.Right,TextSize=13,FontFace=w.
Regular,TextColor3=u.Muted,Parent=aj})local au={Open=false,Alpha=math.clamp(tonumber(ab.DefaultAlpha)or 1,0,1)}local av=parseColor(
ab.Default)or u.Accent local aw,L,M=Color3.toHSV(av)local N local alphaBar,alphaKnob
if ab.Alpha then
 alphaBar=exemptFromTheme(create('TextButton',{Position=UDim2.fromOffset(0,160),Size=UDim2.new(1,0,0,14),BackgroundColor3=Color3.new(1,1,1),Text='',AutoButtonColor=false,BorderSizePixel=0,Parent=aj}))
 addCorner(alphaBar,UDim.new(0,6))
 create('UIGradient',{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0.92),NumberSequenceKeypoint.new(1,0)}),Parent=alphaBar})
 alphaKnob=exemptFromTheme(create('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(au.Alpha,0,0.5,0),Size=UDim2.fromOffset(5,18),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=3,Parent=alphaBar}))
 addCorner(alphaKnob,UDim.new(1,0))
 addStroke(alphaKnob,u.AccentDark,0.4)
end
local function render(O)local P=Color3.fromHSV(aw,L,M)au.Value=P if alphaBar then alphaBar.BackgroundColor3=P tween(alphaKnob,{Position=UDim2.new(au.Alpha,0,0.5,0)},O,Enum.EasingStyle.Linear)end ah.BackgroundColor3=P al.Color
=ColorSequence.new(Color3.new(1,1,1),Color3.fromHSV(aw,1,1))tween(an,{Position=
UDim2.fromScale(L,1-M)},O,Enum.EasingStyle.Linear)tween(ap,{Position=UDim2.new(
0.5,0,aw,0)},O,Enum.EasingStyle.Linear)if not as:IsFocused()then as.Text=
colorToHex(P)end at.Text=string.format('RGB %d, %d, %d',math.floor(P.R*255+0.5),
math.floor(P.G*255+0.5),math.floor(P.B*255+0.5))end local function update(O,P) render(O)if not P then safeCall(ab.Callback,au.Value,au.Alpha)end end function au:GetAlpha()return au.Alpha end function au:SetAlpha(v,silent)au.Alpha=math.clamp(tonumber(v)or 1,0,1)update(0.2,silent)end function au:Set(O,P
)local Q=parseColor(O)if not Q then log(
'ColorPicker:Set expects a Color3 or hex string')return end aw,L,M=Color3.toHSV(
Q)update(0.25,P)flashStroke(ad)end function au:Get()return au.Value end local 
function setOpen(O)au.Open=O tween(ac,{Size=UDim2.new(1,0,0,O and ae+(ab.Alpha and 192 or 168)or ae)}
,0.35,Enum.EasingStyle.Quint)ai:Set(O)if O then aj.Visible=true else N=nil task.
delay(0.35,function()if not au.Open then aj.Visible=false end end)end end
function au:SetOpen(O)setOpen(O==true)end af.MouseButton1Click:Connect(function(
)setOpen(not au.Open)end)local function pickSV(O)L=math.clamp((O.X-ak.
AbsolutePosition.X)/ak.AbsoluteSize.X,0,1)M=1-math.clamp((O.Y-ak.
AbsolutePosition.Y)/ak.AbsoluteSize.Y,0,1)update(0.04)end local function pickHue
(O)aw=math.clamp((O.Y-ao.AbsolutePosition.Y)/ao.AbsoluteSize.Y,0,0.999)update(
0.04)end ak.InputBegan:Connect(function(O)if isPress(O)then N='sv'tween(an,{Size
=UDim2.fromOffset(14,14)},0.15,Enum.EasingStyle.Back)pickSV(getMousePosition())
end end)ao.InputBegan:Connect(function(O)if isPress(O)then N='hue'tween(ap,{Size
=UDim2.fromOffset(20,7)},0.15,Enum.EasingStyle.Back)pickHue(getMousePosition())
end end)if alphaBar then alphaBar.InputBegan:Connect(function(O)if isPress(O)then N='alpha'local Q=getMousePosition()au.Alpha=math.clamp((Q.X-alphaBar.AbsolutePosition.X)/alphaBar.AbsoluteSize.X,0,1)update(0.04)end end)end local O=self.Window O:_listen('Changed',function(P)if not N or not
isMove(P)then return end local Q=getMousePosition()if N=='sv'then pickSV(Q)elseif N=='alpha'then au.Alpha=math.clamp((Q.X-alphaBar.AbsolutePosition.X)/alphaBar.AbsoluteSize.X,0,1)update(0.04)else pickHue(Q)end end,au)O:_listen('Ended',function(P)if N and isPress(P)then N=nil
tween(an,{Size=UDim2.fromOffset(10,10)},0.2)tween(ap,{Size=UDim2.fromOffset(18,5
)},0.2)end end,au)as.Focused:Connect(function()tween(ar,{Color=u.StrokeHover},
0.15)end)as.FocusLost:Connect(function()tween(ar,{Color=u.Stroke},0.15)local P,Q
,R=as.Text:match('^%s*#?(%x%x)(%x%x)(%x%x)%s*$')if P then au:Set(Color3.fromRGB(
tonumber(P,16),tonumber(Q,16),tonumber(R,16)))else as.Text=colorToHex(au.Value)
end end)render(0)return registerElement(self,ab,au,ac,'ColorPicker')end function i.colorPopover(win,anchor,color,alpha,useAlpha,cb)
 local body=win.Body
 if win._colorPop then win._colorPop.Close() end
 local hh,ss,vv=Color3.toHSV(color)
 local al=alpha or 1
 local W=176
 local SVH=88
 local Hgt=useAlpha and 128 or 108
 local blocker=create('TextButton',{Name='ColorPopBlocker',Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text='',AutoButtonColor=false,ZIndex=60,Parent=body})
 local pop=create('Frame',{Name='ColorPop',Size=UDim2.fromOffset(W,Hgt),BackgroundColor3=u.Surface,BorderSizePixel=0,ZIndex=61,Parent=body})
 pop:SetAttribute(i.ATTR_NO_DRAG,true)
 addCorner(pop,UDim.new(0,8))
 addStroke(pop,Color3.new(1,1,1),1).Transparency=0.6
 local sc=win.Scale and win.Scale.Scale or 1
 local ax=(anchor.AbsolutePosition.X-body.AbsolutePosition.X)/sc
 local ay=(anchor.AbsolutePosition.Y-body.AbsolutePosition.Y)/sc
 local bw=body.AbsoluteSize.X/sc
 local bh=body.AbsoluteSize.Y/sc
 local px=math.clamp(ax+anchor.AbsoluteSize.X/sc-W,6,math.max(bw-W-6,6))
 local py=ay+anchor.AbsoluteSize.Y/sc+6
 if py+Hgt>bh-6 then py=math.max(ay-Hgt-6,6) end
 pop.Position=UDim2.fromOffset(px,py)
 local sv=create('TextButton',{Position=UDim2.fromOffset(8,8),Size=UDim2.fromOffset(W-34,SVH),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,Text='',AutoButtonColor=false,ClipsDescendants=true,ZIndex=62,Parent=pop})
 addCorner(sv,UDim.new(0,5))
 local svg=create('UIGradient',{Color=ColorSequence.new(Color3.new(1,1,1),Color3.fromHSV(hh,1,1)),Parent=sv})
 local dark=create('Frame',{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(0,0,0),BorderSizePixel=0,ZIndex=63,Parent=sv})
 create('UIGradient',{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(1,0)}),Rotation=90,Parent=dark})
 local svk=create('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(10,10),BackgroundTransparency=1,ZIndex=65,Parent=sv})
 addCorner(svk,UDim.new(1,0))
 addStroke(svk,Color3.new(1,1,1),0,2)
 local hue=create('TextButton',{Position=UDim2.fromOffset(W-20,8),Size=UDim2.fromOffset(12,SVH),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,Text='',AutoButtonColor=false,ZIndex=62,Parent=pop})
 addCorner(hue,UDim.new(0,5))
 create('UIGradient',{Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(255,0,0)),ColorSequenceKeypoint.new(1/6,Color3.fromRGB(255,255,0)),ColorSequenceKeypoint.new(2/6,Color3.fromRGB(0,255,0)),ColorSequenceKeypoint.new(3/6,Color3.fromRGB(0,255,255)),ColorSequenceKeypoint.new(4/6,Color3.fromRGB(0,0,255)),ColorSequenceKeypoint.new(5/6,Color3.fromRGB(255,0,255)),ColorSequenceKeypoint.new(1,Color3.fromRGB(255,0,0))}),Rotation=90,Parent=hue})
 local huek=create('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(16,5),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=64,Parent=hue})
 addCorner(huek,UDim.new(1,0))
 local ab,abk
 if useAlpha then
  ab=create('TextButton',{Position=UDim2.fromOffset(8,SVH+16),Size=UDim2.fromOffset(W-16,12),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,Text='',AutoButtonColor=false,ZIndex=62,Parent=pop})
  addCorner(ab,UDim.new(0,5))
  create('UIGradient',{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0.9),NumberSequenceKeypoint.new(1,0)}),Parent=ab})
  abk=create('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(5,16),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=64,Parent=ab})
  addCorner(abk,UDim.new(1,0))
 end
 local P={}
 local closed=false
 local function paint(fire)
  local c=Color3.fromHSV(hh,ss,vv)
  svg.Color=ColorSequence.new(Color3.new(1,1,1),Color3.fromHSV(hh,1,1))
  svk.Position=UDim2.fromScale(ss,1-vv)
  huek.Position=UDim2.new(0.5,0,hh,0)
  if ab then ab.BackgroundColor3=c abk.Position=UDim2.new(al,0,0.5,0) end
  if fire then pcall(cb,c,al) end
 end
 local mode
 local function rel(pos,obj,axis)
  local o0=axis=='x' and obj.AbsolutePosition.X or obj.AbsolutePosition.Y
  local sz=axis=='x' and obj.AbsoluteSize.X or obj.AbsoluteSize.Y
  local p0=axis=='x' and pos.X or pos.Y
  return math.clamp((p0-o0)/math.max(sz,1),0,1)
 end
 local function drag(pos)
  if mode=='sv' then ss=rel(pos,sv,'x') vv=1-rel(pos,sv,'y')
  elseif mode=='hue' then hh=math.min(rel(pos,hue,'y'),0.999)
  elseif mode=='alpha' then al=rel(pos,ab,'x') end
  paint(true)
 end
 local function begin(m,obj)
  obj.InputBegan:Connect(function(inp)
   if isPress(inp)then mode=m drag(getMousePosition())end
  end)
 end
 begin('sv',sv) begin('hue',hue) if ab then begin('alpha',ab) end
 local d1=win:_listen('Changed',function(inp)if mode and isMove(inp)then drag(getMousePosition())end end,P)
 local d2=win:_listen('Ended',function(inp)if mode and isPress(inp)then mode=nil end end,P)
 function P.Close()
  if closed then return end
  closed=true
  d1() d2()
  if win._colorPop==P then win._colorPop=nil end
  blocker:Destroy() pop:Destroy()
 end
 blocker.MouseButton1Click:Connect(P.Close)
 win._colorPop=P
 paint(false)
 i.pop(pop,0.92,0.25)
 return P
end
function i.toggleColor(tab,el,o)
 local card=el._frame
 if not card then return end
 local win=tab.Window
 local cw=0
 for _,c in ipairs(card:GetChildren())do
  if c:IsA('Frame')and c.AnchorPoint.X==1 and c.Size.X.Offset>0 and c.Size.X.Offset<60 then cw=math.max(cw,c.Size.X.Offset)end
 end
 local color=typeof(o.Color)=='Color3'and o.Color or Color3.new(1,1,1)
 local alpha=math.clamp(tonumber(o.ColorAlpha)or 1,0,1)
 local sw=create('TextButton',{Name='ColorSwatch',AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-(14+cw+8),0.5,0),Size=UDim2.fromOffset(16,16),BackgroundColor3=color,BorderSizePixel=0,Text='',AutoButtonColor=false,ZIndex=card.ZIndex+6,Parent=card})
 sw:SetAttribute(i.ATTR_NO_THEME,true)
 local pinBtn=card:FindFirstChild('Pin')
 if pinBtn then local pp=pinBtn.Position pinBtn.Position=UDim2.new(pp.X.Scale,pp.X.Offset-24,pp.Y.Scale,pp.Y.Offset)end
 addCorner(sw,UDim.new(0,4))
 local st=addStroke(sw,Color3.new(1,1,1),1)
 st.Transparency=0.6
 st:SetAttribute(i.ATTR_NO_THEME,true)
 local obj={}
 function obj:Get()return color end
 function obj:GetAlpha()return alpha end
 function obj:Set(c,silent)
  if typeof(c)=='string'then local okc,cc=pcall(Color3.fromHex,c)c=okc and cc or nil end
  if typeof(c)~='Color3'then return end
  color=c sw.BackgroundColor3=c
  if not silent and type(o.OnColor)=='function'then safeCall(o.OnColor,color,alpha)end
 end
 sw.MouseButton1Click:Connect(function()
  if i.sound then i.sound('Click')end
  i.colorPopover(win,sw,color,alpha,o.ColorAlpha~=nil or o.UseAlpha==true,function(c,a)
   color=c alpha=a sw.BackgroundColor3=c
   if type(o.OnColor)=='function'then safeCall(o.OnColor,c,a)end
  end)
 end)
 el.Color=obj
 el.GetColor=function()return color end
 el.SetColor=function(_,c,silent)obj:Set(c,silent)end
 if o.ColorFlag then registerElement(tab,{Flag=o.ColorFlag,Name=(o.Name or'Toggle')..' color'},obj,sw,'ColorSwatch')end
end
do
 local baseToggle=K.Toggle
 function K:Toggle(o)
  local el=baseToggle(self,o)
  if type(o)=='table'and o.Color~=nil then pcall(i.toggleColor,self,el,o)end
  return el
 end
end
i.
HOLD_DELAY=0.4 i.HOLD_REPEAT=0.07 function K:Stepper(aa)local ab,ac,ad,ae,af,ah=
createRowElement(self,aa,{Title='Name',Description='Desc',CurrentValue='Default'
,Value='Default',Increment='Step'},'Frame',150,'Stepper')local ai=self.Window
local aj=math.min(tonumber(ab.Min)or 0,tonumber(ab.Max)or 100)local ak=math.max(
tonumber(ab.Min)or 0,tonumber(ab.Max)or 100)local al=tonumber(ab.Step)or 1 local
am=ab.Suffix or''local an=createStepper(aj,ak,al)local ao=create('Frame',{
AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),Size=UDim2.
fromOffset(0,i.CHIP_HEIGHT),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=
u.Surface,BorderSizePixel=0,Parent=ac})addCorner(ao,UDim.new(0,6))local ap=
addStroke(ao)create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,
SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.
Center,Parent=ao})local function createStepButton(aq,ar)local as=create(
'TextButton',{Size=UDim2.fromOffset(i.CHIP_HEIGHT,i.CHIP_HEIGHT),
BackgroundTransparency=1,Text=aq,TextColor3=u.Muted,TextSize=18,FontFace=w.
Medium,AutoButtonColor=false,LayoutOrder=ar,Parent=ao})as.MouseEnter:Connect(
function()if x then return end tween(as,{TextColor3=u.Accent},0.12)end)as.
MouseLeave:Connect(function()tween(as,{TextColor3=u.Muted},0.2)end)return as end
local aq=createStepButton('\u{2212}',1)local ar=createLabel({Size=UDim2.new(0,30
,1,0),TextSize=13,TextColor3=u.Accent,TextXAlignment=Enum.TextXAlignment.Center,
TextTruncate=Enum.TextTruncate.None,LayoutOrder=2,Parent=ao})local as=
createStepButton('+',3)local function fitValue(at)local au=math.max(ar.
TextBounds.X+12,30)if at then ar.Size=UDim2.new(0,au,1,0)else tween(ar,{Size=
UDim2.new(0,au,1,0)},0.2)end end ar:GetPropertyChangedSignal('TextBounds'):
Connect(function()fitValue(false)end)ao:GetPropertyChangedSignal('AbsoluteSize')
:Connect(function()setTitleReserve(af,ah,ao.AbsoluteSize.X/ai.Scale.Scale+20)end
)local at={Value=math.clamp(tonumber(ab.Default)or aj,aj,ak)}local au=false
local function render()ar.Text=an.format(at.Value)..am tween(aq,{
TextTransparency=at.Value<=aj and 0.6 or 0},0.15)tween(as,{TextTransparency=at.
Value>=ak and 0.6 or 0},0.15)end function at:Set(av,aw)av=an.snap(tonumber(av)or
aj)if av==at.Value then return end at.Value=av render()if not au then
flashStroke(ad)end if not aw then safeCall(ab.Callback,av)end end function at:
Get()return at.Value end local function nudge(av)au=true at:Set(at.Value+av*al)
au=false tween(ap,{Color=u.StrokeHover},0.08)task.delay(0.12,function()tween(ap,
{Color=u.Stroke},0.2)end)end local function bindRepeat(av,aw)local L,M=0,false
av.InputBegan:Connect(function(N)if not isPress(N)then return end L+=1 local O=L
M=true nudge(aw)task.delay(i.HOLD_DELAY,function()while M and L==O and not at.
Locked and not at._destroyed and av.Parent do nudge(aw)task.wait(i.HOLD_REPEAT)
end end)end)av.InputEnded:Connect(function(N)if isPress(N)then M=false end end)
av.MouseLeave:Connect(function()M=false end)end bindRepeat(aq,-1)bindRepeat(as,1
)at.Value=an.snap(at.Value)render()task.defer(fitValue,true)return
registerElement(self,ab,at,ac,'Stepper')end function K:Progress(aa)local ab=
normalizeOptions(aa,{Title='Name',Description='Desc',CurrentValue='Default',
Value='Default'})local ac,ad=createCard(self,'Frame',ab.Desc and i.
ROW_HEIGHT_DESC+10 or i.ROW_HEIGHT+10)bindHoverStroke(ac,ad)local ae=ab.Desc and
(i.ROW_HEIGHT_DESC-38)/2-2 or 12 createLabel({Name='Title',Position=UDim2.
fromOffset(14,ae),Size=UDim2.new(1,-110,0,18),Text=ab.Name or'Progress',Parent=
ac})if ab.Desc then createLabel({Name='Desc',Position=UDim2.fromOffset(14,ae+20)
,Size=UDim2.new(1,-110,0,17),Text=ab.Desc,TextSize=13,FontFace=w.Regular,
TextColor3=u.Muted,Parent=ac})end local af=createLabel({AnchorPoint=Vector2.new(
1,0),Position=UDim2.new(1,-14,0,ae),Size=UDim2.fromOffset(90,18),TextXAlignment=
Enum.TextXAlignment.Right,TextSize=13,TextColor3=u.Accent,Parent=ac})local ah=
create('Frame',{Position=UDim2.new(0,14,1,-16),Size=UDim2.new(1,-28,0,5),
BackgroundColor3=u.Surface3,BorderSizePixel=0,Parent=ac})addCorner(ah,UDim.new(1
,0))local ai=create('Frame',{Size=UDim2.new(0,0,1,0),BackgroundColor3=ab.Color or u.Accent,BorderSizePixel=0,Parent=ah})addCorner(ai,UDim.new(1,0))if not ab.Color then pcall(i.accentGrad,ai,0,'ab')end local aj={
Value=math.clamp(tonumber(ab.Default)or 0,0,1)}local ak=ab.Format local function 
render(al)local am=aj.Value tween(ai,{Size=UDim2.new(am,0,1,0)},al,Enum.
EasingStyle.Quint)if type(ak)=='function'then local an,ao=pcall(ak,am)af.Text=an
and tostring(ao)or''else af.Text=string.format('%d%%',math.floor(am*100+0.5))end
end function aj:Set(al,am)al=math.clamp(tonumber(al)or 0,0,1)if al==aj.Value
then return end aj.Value=al render(0.35)if not am then safeCall(ab.Callback,al)
end end function aj:Get()return aj.Value end function aj:SetColor(al)ai.
BackgroundColor3=al end render(0)return registerElement(self,ab,aj,ac,'Progress'
)end function K:Group(aa)local ab=normalizeOptions(aa,{Title='Name',Description=
'Desc'})local ac=self.Window local ad=ab.Desc and i.ROW_HEIGHT_DESC or i.
ROW_HEIGHT local ae=not(ab.Collapsed==true or ab.Opened==false)local af,ah=
createCard(self,'Frame',ad)af.BackgroundColor3=u.Surface af.ClipsDescendants=
true local ai=create('TextButton',{Size=UDim2.new(1,0,0,ad),
BackgroundTransparency=1,Text='',AutoButtonColor=false,Parent=af})
bindHoverStroke(ai,ah)local aj=0 if ab.Icon then createIcon(ai,ab.Icon,u.Accent,
UDim2.new(0,14,0.5,0))aj=26 end local ak,al=createTitleBlock(ai,ab.Name or
'Group',ab.Desc,40)for am,an in ipairs({ak,al})do an.Position+=UDim2.fromOffset(
aj,0)an.Size-=UDim2.fromOffset(aj,0)end local am=createChevron(ai,1,-14)local an
=create('Frame',{Position=UDim2.fromOffset(10,ad),Size=UDim2.new(1,-20,0,0),
AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Parent=af})local ao=
create('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,8
),Parent=an})local ap=setmetatable({Name=ab.Name or'Group',Window=ac,List=an,
Open=ae,_order=0,_rootTab=self._rootTab or self,_parentGroup=self._groupElement}
,K)ap._groupElement=ap local function targetHeight()if not ap.Open then return
ad end local aq=ao.AbsoluteContentSize.Y/ac.Scale.Scale return ad+(aq>0 and aq+
10 or 0)end local aq=false local function fit(ar)if ar then aq=true tween(af,{
Size=UDim2.new(1,0,0,targetHeight())},0.3,Enum.EasingStyle.Quint)task.delay(0.3,
function()aq=false af.Size=UDim2.new(1,0,0,targetHeight())end)elseif not aq then
af.Size=UDim2.new(1,0,0,targetHeight())end end ao:GetPropertyChangedSignal(
'AbsoluteContentSize'):Connect(function()fit(false)end)function ap:SetOpen(ar)ap
.Open=ar==true am:Set(ap.Open)fit(true)end function ap:ToggleOpen()ap:SetOpen(
not ap.Open)end function ap:SetTitle(ar)ap.Name=tostring(ar)ak.Text=ap.Name end
function ap:Select()ac:SelectTab(ap._rootTab)if not ap.Open then ap:SetOpen(true
)end end ai.MouseButton1Click:Connect(function()ap:SetOpen(not ap.Open)end)am:
Set(ap.Open)task.defer(fit,false)return registerElement(self,ab,ap,af,'Group')
end function K:ConfigManager(aa)local ab=normalizeOptions(aa,{})local ac=self.
Window local ad={}self:Section(ab.Name or'Configs')local ae=self:Input({Name=
'Config name',Placeholder=ac.ConfigName,Callback=function(ae,af)if af and#ae>0
then ad:Save(ae)end end})local af=self:Dropdown({Name='Saved configs',Options=ac
:ListConfigs(),Default=ac.ConfigName,Callback=function(af)if af then ae:Set(af,
true)end end})function ad:Refresh()af:Refresh(ac:ListConfigs(),true)end function
ad:Save(ah)ah=ah or af:Get()or ac.ConfigName local ai,aj=ac:SaveConfig(ah)ad:
Refresh()if ai then af:Set(ac.ConfigName,true)end ac:Notify({Title=ai and
'Config saved'or'Save failed',Content=ai and ac.ConfigName or tostring(aj),Type=
ai and'Success'or'Error',Duration=3})end function ad:Load(ah)ah=ah or af:Get()if
not ah then return end local ai,aj=ac:LoadConfig(ah)ac:Notify({Title=ai and
'Config loaded'or'Load failed',Content=ai and ah or tostring(aj),Type=ai and
'Success'or'Error',Duration=3})end function ad:Delete(ah)ah=ah or af:Get()if not
ah then return end local ai,aj=ac:DeleteConfig(ah)ad:Refresh()ac:Notify({Title=
ai and'Config deleted'or'Delete failed',Content=ai and ah or tostring(aj),Type=
ai and'Info'or'Error',Duration=3})end self:Button({Name='Save',Desc=
'Writes every flagged element to the selected name',Icon='save',Style='Primary',
Callback=function()local ah=ae:Get()ad:Save(#ah>0 and ah or nil)end})self:
Button({Name='Load',Icon='folder-open',Callback=function()ad:Load()end})self:
Button({Name='Delete',Icon='trash-2',Callback=function()local ah=af:Get()if not
ah then return end ac:Confirm({Title='Delete config',Content='Remove '..ah..
'? This cannot be undone.',Icon='trash-2',ConfirmText='Delete',Callback=function
()ad:Delete(ah)end})end})self:Button({Name='Export to clipboard',Desc=
'Copy every setting as text to share or back up',Icon='copy',Callback=function()
local ah=ac:ExportConfig()if ah then h:Copy(ah)end end})local ah=''self:Input({
Name='Import config',Placeholder='Paste config text',Callback=function(ai)ah=ai
end})self:Button({Name='Apply imported config',Icon='download',Callback=function
()local ai,aj=ac:ImportConfig(ah)ac:Notify({Title=ai and'Config imported'or
'Import failed',Content=ai and('Applied '..aj..' settings.')or tostring(aj),Type
=ai and'Success'or'Error',Duration=3})end})self:Button({Name='Reset to defaults'
,Icon='rotate-ccw',Style='Danger',Callback=function()ac:Confirm({Title=
'Reset settings',Content='Put every setting back to its default value?',Icon=
'rotate-ccw',ConfirmText='Reset',Callback=function()local ai=ac:ResetConfig()ac:
Notify({Title='Settings reset',Content=ai..' settings back to default.',Type=
'Info',Duration=3})end})end})self:Toggle({Name='Auto save',Desc='Save whenever a flagged element changes',Default=ac._autoSaveEnabled,Callback=function(ai)ac:SetAutoSave(ai)end})self:Toggle({Name='Auto load',Desc='Load the saved config when the script starts',Default=ac._autoLoad==true,Callback=function(ai)ac:SetAutoLoad(ai)end})return ad end function K:ThemePicker(aa)local
ab=normalizeOptions(aa,{Title='Name',Description='Desc'})local ac=ab.Callback
return self:Dropdown({Name=ab.Name or'Theme',Desc=ab.Desc,Options=h:GetThemes(),
Default=h.ThemeName,Flag=ab.Flag,Callback=function(ad)if ad then h:SetTheme(ad)
end safeCall(ac,ad)end})end i.KEY_TYPE_NAMES={lifetime='Lifetime',['1month']=
'Monthly',monthly='Monthly',weekly='Weekly',default='Standard',free='Free'}i.
KEY_DETAIL_LABELS={Usage='Usage',Discord='Discord',HWID='HWID'}local function 
readGlobal(aa)local ab,ac=pcall(function()local ab=(type(getgenv)=='function'and
getgenv())or _G return ab[aa]end)if ab then return ac end return nil end local 
function rawKeyData()local aa=h._keySource if type(aa)=='function'then local ab,
ac=pcall(aa)if ab and type(ac)=='table'then return ac end if not h.
_keySourceWarned then h._keySourceWarned=true if ab then log(
[[the Membership Data function should return a table, like { Type = "lifetime" }]]
)else log('the Membership Data function failed: '..tostring(ac))end end return{}
end return{Type=readGlobal('NEOX_KEY_TYPE'),Expiry=readGlobal('NEOX_KEY_EXPIRY')
,Lifetime=readGlobal('NEOX_KEY_IS_LIFETIME'),Usage=readGlobal(
'NEOX_KEY_USAGE_COUNT'),Discord=readGlobal('NEOX_KEY_DISCORD'),HWID=readGlobal(
'NEOX_ACTIVE_HWID')}end local function readKeyData()local aa=rawKeyData()local
ab=aa.Type if ab~=nil then ab=tostring(ab)end local ac=tonumber(aa.Expiry)local
ad=aa.Lifetime==true or ab=='lifetime'local ae=ab~=nil or ac~=nil or ad if type(
aa.HasKey)=='boolean'then ae=aa.HasKey end local af=ad or ab=='1month'or ab==
'monthly'if type(aa.Premium)=='boolean'then af=aa.Premium end return aa,{HasKey=
ae,Premium=ae and af,Type=ab,Expiry=ac,Lifetime=ad}end local function 
getKeyStatus()local aa,ab=readKeyData()return{HasKey=ab.HasKey,Premium=ab.
Premium,Type=ab.Type,Expiry=ab.Expiry}end h._getKeyStatus=getKeyStatus function
h:SetKeySource(aa)if aa~=nil and type(aa)~='function'then log(
[[SetKeySource needs a function that returns your key data, or nil to use the built-in key system]]
)return false end h._keySource=aa h._keySourceWarned=false for ab,ac in ipairs(h
.Windows)do if ac.KeyPanel and ac.KeyPanel.Refresh then safeCall(ac.KeyPanel.
Refresh,ac.KeyPanel)end end return true end local function formatDuration(aa)aa=
math.max(0,math.floor(aa))if aa<60 then return aa..'s'elseif aa<3600 then return
string.format('%dm %02ds',aa//60,aa%60)elseif aa<86400 then return string.
format('%dh %02dm',aa//3600,(aa%3600)//60)end return string.format('%dd %dh',aa
//86400,(aa%86400)//3600)end local function createKeyPanel(aa,ab,ac,ad)local ae=
normalizeOptions(ad,{Title='Name'})if type(ae.Data)=='function'then h._keySource
=ae.Data h._keySourceWarned=false elseif ae.Data~=nil then log(
[[Membership Data should be a function that returns your key data]])end local af
=type(ae.Texts)=='table'and ae.Texts or{}local function text(ah,ai)local aj=af[
ah]if aj==nil then return ai end return tostring(aj)end local ah=type(ae.Labels)
=='table'and ae.Labels or{}local function snapshot()local ai,aj=readKeyData()
local ak=ae.TypeNames or i.KEY_TYPE_NAMES local al if aj.HasKey then al=aj.Type
~=nil and(ak[aj.Type]or aj.Type)or text('Active','Active')else al=text(
'NoKeyBadge','No key')end local am={HasKey=aj.HasKey,TypeName=tostring(al),
Lifetime=aj.Lifetime,Premium=aj.Premium,Expiry=aj.Expiry}for an,ao in pairs(ai)
do if am[an]==nil then am[an]=ao end end return am end local ai=create('Frame',{
Name='KeyPanel',Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,
BackgroundColor3=u.Surface2,BorderSizePixel=0,LayoutOrder=ac,Parent=ab})ai:
SetAttribute(i.ATTR_NO_DRAG,true)styleCard(ai)addPadding(ai,14,14,12,12)create(
'UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,8),
Parent=ai})local aj=create('Frame',{Size=UDim2.new(1,0,0,20),
BackgroundTransparency=1,LayoutOrder=1,Parent=ai})createIcon(aj,ae.Icon or
'key-round',u.Accent,UDim2.new(0,0,0.5,0))createLabel({Name='Title',Position=
UDim2.fromOffset(24,0),Size=UDim2.new(1,-130,1,0),Text=ae.Name or'Membership',
TextSize=14,Parent=aj})local ak=create('Frame',{AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,0,0.5,0),Size=UDim2.fromOffset(0,20),AutomaticSize=Enum.
AutomaticSize.X,BackgroundColor3=u.Accent,BackgroundTransparency=0.85,
BorderSizePixel=0,Visible=ae.Badge~=false,Parent=aj})addCorner(ak,UDim.new(1,0))
local al=addStroke(ak,u.Accent,0.5)addPadding(ak,9,9)local am=createLabel({Size=
UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text='',TextSize=11,
FontFace=w.Bold,TextColor3=u.Accent,TextTruncate=Enum.TextTruncate.None,Parent=
ak})local an=create('Frame',{Size=UDim2.new(1,0,0,38),BackgroundTransparency=1,
LayoutOrder=2,Parent=ai})local ao=createLabel({Size=UDim2.new(0.55,0,0,24),Text=
'...',TextSize=20,FontFace=w.Bold,Parent=an})createLabel({Position=UDim2.
fromOffset(0,24),Size=UDim2.new(0.55,0,0,14),Text=text('TimeLeft','Time left'),
TextSize=12,FontFace=w.Regular,TextColor3=u.Muted,Parent=an})local ap=
createLabel({AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,0,0,4),Size=UDim2
.new(0.45,0,0,16),Text='',TextSize=12,FontFace=w.Regular,TextColor3=u.Muted,
TextXAlignment=Enum.TextXAlignment.Right,Parent=an})local aq=tonumber(ae.
TotalTime)local ar if aq and aq>0 then local as=create('Frame',{Size=UDim2.new(1
,0,0,4),BackgroundColor3=u.Surface3,BorderSizePixel=0,LayoutOrder=3,Parent=ai})
addCorner(as,UDim.new(1,0))ar=create('Frame',{Size=UDim2.fromScale(1,1),
BackgroundColor3=u.Accent,BorderSizePixel=0,Parent=as})addCorner(ar,UDim.new(1,0
))end local as=ae.Details or{'Usage','Discord','HWID'}local at={}if#as>0 then
local au=create('Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.
AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=4,Parent=ai})create(
'UIGridLayout',{CellSize=UDim2.new(1/math.min(#as,3),-6,0,40),CellPadding=UDim2.
fromOffset(8,8),SortOrder=Enum.SortOrder.LayoutOrder,Parent=au})for av,aw in
ipairs(as)do local L=create('Frame',{BackgroundColor3=u.Surface,BorderSizePixel=
0,LayoutOrder=av,Parent=au})addCorner(L,UDim.new(0,6))createLabel({Position=
UDim2.fromOffset(10,5),Size=UDim2.new(1,-20,0,13),Text=tostring(ah[aw]or i.
KEY_DETAIL_LABELS[aw]or aw),TextSize=11,FontFace=w.Regular,TextColor3=u.Muted,
Parent=L})at[aw]=createLabel({Position=UDim2.fromOffset(10,19),Size=UDim2.new(1,
-20,0,16),Text='-',TextSize=13,Parent=L})end end local au=createLabel({Size=
UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Text=ae.PremiumText or
[[You're on a free key. Premium means no key resets and no waiting.]],TextSize=
12,FontFace=w.Regular,TextColor3=u.Muted,TextWrapped=true,TextTruncate=Enum.
TextTruncate.None,Visible=false,LayoutOrder=5,Parent=ai})local av=x and 32 or 30
local aw=create('Frame',{Size=UDim2.new(1,0,0,av),BackgroundTransparency=1,
Visible=false,LayoutOrder=6,Parent=ai})create('UIListLayout',{FillDirection=Enum
.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(
0,i.PANEL_BUTTON_GAP),Parent=aw})local L={}local function layoutRow()local M={}
for N,O in ipairs(L)do if O.Button.Visible then table.insert(M,O)end end local N
=#M local O=N>0 and N<=3 for P,Q in ipairs(M)do if O then Q.Button.AutomaticSize
=Enum.AutomaticSize.None Q.Button.Size=UDim2.new(1/N,-math.ceil(i.
PANEL_BUTTON_GAP*(N-1)/N),0,av)else Q.Button.AutomaticSize=Enum.AutomaticSize.X
Q.Button.Size=UDim2.fromOffset(0,av)end Q.Layout.HorizontalAlignment=O and Enum.
HorizontalAlignment.Center or Enum.HorizontalAlignment.Left end end local 
function addPanelButton(M,N,O,P,Q)local R=P=='Primary'local S=P=='Premium'local
T=R and u.Accent or(S and i.PREMIUM_GOLD or u.Stroke)local U=S and 0.55 or 0
local V=create('TextButton',{Size=UDim2.fromOffset(0,av),AutomaticSize=Enum.
AutomaticSize.X,BackgroundColor3=R and u.Accent or u.Surface,
BackgroundTransparency=R and 0.1 or 0,Text='',AutoButtonColor=false,LayoutOrder=
M,Parent=aw})addCorner(V,UDim.new(0,7))local W=addStroke(V,T,U)addPadding(V,10,
10)local X=create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,
VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.
LayoutOrder,Padding=UDim.new(0,7),Parent=V})if O then local Y=create(
'ImageLabel',{Size=UDim2.fromOffset(15,15),BackgroundTransparency=1,ImageColor3=
R and u.AccentDark or(S and i.PREMIUM_GOLD or u.Accent),ScaleType=Enum.ScaleType
.Fit,LayoutOrder=1,Parent=V})if not setIcon(Y,O)then Y:Destroy()end end
createLabel({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=N,
TextSize=12,TextColor3=R and u.AccentDark or u.Text,TextTruncate=Enum.
TextTruncate.None,LayoutOrder=2,Parent=V})V.MouseEnter:Connect(function()if x
then return end if R then tween(V,{BackgroundTransparency=0},0.12)elseif S then
tween(W,{Transparency=0.15},0.12)tween(V,{BackgroundColor3=u.Surface2},0.12)else
tween(W,{Color=u.StrokeHover},0.12)tween(V,{BackgroundColor3=u.Surface2},0.12)
end end)V.MouseLeave:Connect(function()if R then tween(V,{BackgroundTransparency
=0.1},0.2)else tween(W,{Color=T,Transparency=U},0.2)tween(V,{BackgroundColor3=u.
Surface},0.2)end end)V.MouseButton1Click:Connect(function()safeCall(Q)end)table.
insert(L,{Button=V,Layout=X})return V end local M if ae.PremiumLink then M=
addPanelButton(1,ae.PremiumButton or'Get Premium','crown','Premium',function()h:
Copy(ae.PremiumLink)end)end local N=0 if ae.DiscordLink then N+=1
addPanelButton(2,ae.DiscordButton or'Discord','discord',nil,function()h:Copy(ae.
DiscordLink)end)end for O,P in ipairs(ae.Buttons or{})do N+=1 local Q=(P.Primary
==true or P.Variant=='Primary'or P.Style=='Primary')and'Primary'or nil
addPanelButton(2+O,P.Title or P.Name or'Button',P.Icon,Q,P.Callback)end
layoutRow()local O={Frame=ai}aa._keyWarned=aa._keyWarned or{}local P=aa.
_keyWarned local Q={}local function setText(R,S,T)if Q[S]~=T then Q[S]=T R.Text=
T end end local function remind(R,S,T,U)if ae.Reminders==false or P[R]then
return end P[R]=true local V=ae.PremiumLink or(aa._premium and aa._premium.Link)
local W if V and not getKeyStatus().Premium then T=T..text('PremiumHint',
' Premium keys never run out.')W={{Title='Later'},{Title='Get Premium',Primary=
true,Callback=function()if aa._premium then aa:_premiumClicked('reminder')else h
:Copy(V)end end}}end aa:Notify({Title=S,Content=T,Type=U,Duration=W and 12 or 6,
Buttons=W})end function O:Refresh()local R=snapshot()local S=(not R.HasKey and u
.Muted)or(R.Premium and u.Accent)or u.Warning setText(am,'badge',string.upper(R.
TypeName))ak.BackgroundColor3=S al.Color=S am.TextColor3=S local T if R.Lifetime
then setText(ao,'time',text('NeverExpires','Never expires'))setText(ap,'expires'
,text('Lifetime','Lifetime key'))elseif R.Expiry then T=math.floor(R.Expiry-os.
time())setText(ao,'time',T>0 and formatDuration(T)or text('Expired','Expired'))
setText(ap,'expires',text('Ends','Ends ')..os.date(ae.DateFormat or
'%b %d, %H:%M',R.Expiry))elseif R.HasKey then setText(ao,'time',text('Active',
'Active'))setText(ap,'expires','')else setText(ao,'time',text('NoKey',
'No key loaded'))setText(ap,'expires','')end ao.TextColor3=(T and T<=0)and u.
Error or((T and T<=900)and u.Warning or u.Text)if ar then local U=R.Lifetime and
1 or(T and math.clamp(T/aq,0,1)or 0)ar.Size=UDim2.fromScale(U,1)ar.
BackgroundColor3=U<=0.15 and u.Warning or u.Accent end for U,V in pairs(at)do
local W=R[U]local X if U=='HWID'then X=(type(W)=='string'and#W>=4)and(
'\u{2022}\u{2022}\u{2022}\u{2022}'..string.sub(W,-4))or text('Unknown','Unknown'
)elseif U=='Discord'then X=(type(W)=='string'and W~='')and W or text('NotLinked'
,'Not linked')elseif W~=nil and W~=''then X=tostring(W)else X='-'end setText(V,
'detail'..U,X)end au.Visible=R.HasKey and not R.Premium and ae.ShowPromo~=false
if M and M.Visible~=not R.Premium then M.Visible=not R.Premium layoutRow()end aw
.Visible=(M~=nil and not R.Premium)or N>0 if T and not R.Lifetime then if T<=0
then remind('expired',text('ExpiredTitle','Key expired'),text('ExpiredMessage',
'Get a new key to keep using the script.'),'Error')elseif T<=900 then local U=
tostring(math.max(1,math.floor(T/60)))remind('15m',text('SoonTitle',
'Key expiring soon'),(text('SoonMessage',
'Your key ends in about {minutes} minutes.'):gsub('{minutes}',U)),'Warning')
elseif T<=3600 then remind('60m',text('HourTitle','Key expires in 1 hour'),text(
'HourMessage','Your key has about an hour left.'),'Warning')end end end O:
Refresh()task.spawn(function()while ai.Parent and not aa._destroyed do task.
wait(1)if ai.Parent then O:Refresh()end end end)return O,ai end function K:
KeyInfo(aa)local ab=normalizeOptions(aa,{Title='Name'})local ac,ad=
createKeyPanel(self.Window,self.List,self:_nextOrder(),ab)return
registerElement(self,{Name=ab.Name or'Membership'},ac,ad,'KeyInfo')end function
K:Select()self.Window:SelectTab(self)end function K:SetTitle(aa)self.Name=
tostring(aa)self._label.Text=self.Name if self._pageTitle then self._pageTitle.
Text=self.Name end end i.NO_CREATE_ALIAS={Select=true,SetTitle=true}for aa,ab in
pairs(table.clone(K))do if type(ab)=='function'and aa:sub(1,1)~='_'and aa:sub(1,
6)~='Create'and not i.NO_CREATE_ALIAS[aa]then K['Create'..aa]=ab end end local 
function getExecutorName()local aa pcall(function()if typeof(identifyexecutor)==
'function'then aa=(identifyexecutor())elseif typeof(getexecutorname)=='function'
then aa=getexecutorname()end end)if type(aa)=='string'and#aa>0 then return aa
end return d:IsStudio()and'Studio'or'Unknown'end local function getGameName()
local aa,ab=pcall(function()return game:GetService('MarketplaceService'):
GetProductInfo(game.PlaceId)end)if aa and type(ab)=='table'and ab.Name then
return ab.Name end return'Unknown game'end i.COUNTRY_NAMES={US='United States',
GB='United Kingdom',DE='Germany',FR='France',NL='Netherlands',SG='Singapore',JP=
'Japan',AU='Australia',BR='Brazil',IN='India',HK='Hong Kong',CA='Canada'}local 
function fetchRegion(aa,ab)task.spawn(function()local ac=request or http_request
or(syn and syn.request)or(http and http.request)local ad if type(ac)=='function'
then pcall(function()local ae=ac({Url='https://ipinfo.io/json',Method='GET'})
local af=type(ae)=='table'and(ae.Body or ae.body)or nil if type(af)=='string'
then local ah=e:JSONDecode(af)if type(ah)=='table'and ah.country then local ai=i
.COUNTRY_NAMES[ah.country]or ah.country if ah.city and not ab then ad=ah.city..
', '..ai else ad=ai end end end end)end aa(ad or'Unavailable')end)end i.
NOTIFY_ICONS={Info='info',Success='circle-check',Warning='triangle-alert',Error=
'circle-x'}i.NOTIFY_TYPES={Info='Accent',Success='Success',Warning='Warning',
Error='Error'}local aa={}aa.__index=aa i.DEFAULT_WINDOW_SIZE=UDim2.fromOffset(520,400)i.COMPACT_WIDTH=560 i.SCROLLBAR_GRAB=6 i.PAGE_PAD=18 i.TAB_HEIGHT=32 i.
PHONE_LAYOUT=Vector2.new(520,360)i.PHONE_FIT={PortraitX=0.9,PortraitY=0.56,
TabletX=0.56,LandscapeX=0.52,LandscapeY=0.82}i.COMPACT_SIDEBAR=64 i.COMPACT_MIN=
Vector2.new(400,260)i.DEFAULT_MIN_SIZE=Vector2.new(480,360)local function 
getTopbarInset()local ab,ac=pcall(function()return c.TopbarInset end)if ab and
typeof(ac)=='Rect'and ac.Height>0 then return ac end return nil end local 
function getTopbarHeight()local ab=getTopbarInset()if ab then return ab.Max.Y
end local ac,ad=pcall(function()return c:GetGuiInset()end)return ac and typeof(
ad)=='Vector2'and ad.Y or 36 end local function toVector2(ab)if typeof(ab)==
'Vector2'then return ab elseif typeof(ab)=='UDim2'then return Vector2.new(ab.X.
Offset,ab.Y.Offset)elseif type(ab)=='table'then local ac,ad=tonumber(ab[1]or ab.
X),tonumber(ab[2]or ab.Y)if ac and ad then return Vector2.new(ac,ad)end end
return nil end h._toVector2=toVector2 function h.Window(ab,ac)local ad=ac if ab
~=h and ac==nil then ad=ab end local ae=normalizeOptions(ad,{Name='Title',
LoadingSubtitle='Subtitle',Author='Subtitle',ToggleUIKeybind='Keybind',ToggleKey
='Keybind'})if ae.HideSearchBar==true and ae.Search==nil then ae.Search=false
end local af=ae.SidebarWidth or ae.SideBarWidth if af~=nil then ae.Appearance=
type(ae.Appearance)=='table'and table.clone(ae.Appearance)or{}if ae.Appearance.
SidebarWidth==nil then ae.Appearance.SidebarWidth=af end end if type(ae.Folder)
=='string'and ae.ConfigurationSaving==nil then ae.ConfigurationSaving={Enabled=
true,FolderName=ae.Folder}end if ae.Theme~=nil then h:SetTheme(ae.Theme)end   if
type(ae.Localization)=='table'then h:SetLocalization(ae.Localization)end if ae.
ErrorNotifications~=nil then h.ErrorNotifications=ae.ErrorNotifications~=false
end if tonumber(ae.TextScale)then h.TextScale=math.clamp(tonumber(ae.TextScale),
0.7,1.3)end applyAppearance(ae.Appearance)do local ah=type(ae.Home)=='table'and
ae.Home or{}local ai=type(ae.Membership)=='table'and ae.Membership or(type(ah.
Key)=='table'and ah.Key)or{}if type(ai.Data)=='function'then h._keySource=ai.
Data h._keySourceWarned=false end end local ah=toKeyCode(ae.Keybind)or Enum.
KeyCode.RightControl local ai=setmetatable({Tabs={},Flags={},CurrentTab=nil,Open
=true,Keybind=ah,_connections={},_controls={},_inputListeners={Began={},Changed=
{},Ended={},Render={}},_frameSteps={},_destroyed=false,_elements={},_dependents=
{},_loops={},_resetOnUnload=ae.ResetOnUnload==true,_events={Open={},Close={},
Destroy={}},_sidebarCollapsed=ae.SidebarCollapsed==true,_looseTabOrder=0,
_sectionCount=0,_searchIndex={},_keybinds={},_overlays={},_userScale=math.clamp(
tonumber(ae.Scale)or 1,0.5,1.5),_sidebarWidth=C.SidebarWidth,_socialsOptions=ae.
Socials,_donationOptions=ae.Donations},aa)local function dispatcher(aj)return
function(...)for ak,al in ipairs(table.clone(ai._inputListeners[aj]))do al(...)
end end end local aj=dispatcher('Render')table.insert(ai._connections,d.
RenderStepped:Connect(function(ak)aj(ak)for al,am in ipairs(ai._frameSteps)do
am(ak)end end))table.insert(ai._connections,b.InputBegan:Connect(dispatcher(
'Began')))table.insert(ai._connections,b.InputChanged:Connect(dispatcher(
'Changed')))table.insert(ai._connections,b.InputEnded:Connect(dispatcher('Ended'
)))local ak=create('ScreenGui',{Name=ae.GuiName or i.GUI_NAME,IgnoreGuiInset=
true,ResetOnSpawn=false,DisplayOrder=999,ZIndexBehavior=Enum.ZIndexBehavior.
Sibling})ai.Gui=ak local al=create('Frame',{Name='Window',AnchorPoint=Vector2.
new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=(function()local al=
toVector2(ae.Size)if not al then return i.DEFAULT_WINDOW_SIZE end return UDim2.
fromOffset(math.max(al.X,300),math.max(al.Y,220))end)(),BackgroundTransparency=1
,Parent=ak})ai.Root=al ai._baseSize=Vector2.new(al.Size.X.Offset,al.Size.Y.
Offset)ai.Scale=create('UIScale',{Parent=al})ai.Shadow=create('ImageLabel',{
Position=UDim2.fromOffset(-25,-25),Size=UDim2.new(1,50,1,50),
BackgroundTransparency=1,Image=v.Shadow,ImageColor3=Color3.new(0,0,0),
ImageTransparency=0.6,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(49,49,
450,450),Visible=C.Shadow,Parent=al})local am=create('Frame',{Name='Body',Active
=true,Size=UDim2.fromScale(1,1),BackgroundColor3=u.Background,BorderSizePixel=0,
ClipsDescendants=true,Parent=al})ai.Body=am addCorner(am,UDim.new(0,C.
WindowRadius))ai.BodyStroke=addStroke(am,u.Stroke)local an=create('Frame',{Name=
'Fader',Size=UDim2.fromScale(1,1),BackgroundColor3=u.Background,
BackgroundTransparency=1,BorderSizePixel=0,Visible=false,ZIndex=1000,Parent=am})
addCorner(an,UDim.new(0,C.WindowRadius))ai._fader=an local ao=create('Frame',{
Name='Sidebar',Active=true,Position=UDim2.fromOffset(8,8),Size=UDim2.new(0,ai.
_sidebarWidth-8,1,-16),BackgroundColor3=u.Surface,BorderSizePixel=0,Parent=am})
addCorner(ao,UDim.new(0,10))ai._sidebar=ao if ae.Transparent==true then am.
BackgroundTransparency=0.12 ao.BackgroundTransparency=0.35 end local ap=create(
'Frame',{Name='Header',Size=UDim2.new(1,0,0,88),BackgroundTransparency=1,Parent=
ao})local aq=create('ImageLabel',{Position=UDim2.fromOffset(6,6),Size=UDim2.new(1,-12,0,76),BackgroundTransparency=1,Image='',ImageColor3=Color3.new(1,1,1),ScaleType=Enum.ScaleType.Fit,Parent=ap})setLogo(aq,nil)ai._logo=aq ai.
_titleLabel=createLabel({Position=UDim2.fromOffset(78,16),Size=UDim2.new(1,-82,0,20),Text=ae.Title or i.LIB_NAME,TextSize=16,Parent=ap})ai._subtitleLabel=
createLabel({Position=UDim2.fromOffset(78,36),Size=UDim2.new(1,-82,0,14),Text=ae.Subtitle or'',TextSize=12,FontFace=w.Regular,TextColor3=u.Muted,Parent=ap})
local ar=ae.Search~=false local as=ar and 134 or 92 ai._listTop=as local at=
create('ScrollingFrame',{Name='Tabs',Position=UDim2.fromOffset(0,as),Size=UDim2.
new(1,0,1,-(as+66)),BackgroundTransparency=1,BorderSizePixel=0,
ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,
AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),ZIndex=2,Parent=
ao})addScrollFades(at,'Surface',14)ai.TabList=at if ar then local au au=create(
'Frame',{Name='Search',Position=UDim2.fromOffset(10,94),Size=UDim2.new(1,-20,0,
30),BackgroundColor3=u.Surface,BorderSizePixel=0,Parent=ao})addCorner(au,UDim.
new(0,7))local av=addStroke(au)local aw,L=createIcon(au,'search',u.Muted,UDim2.
new(0,10,0.5,0))L.Parent.Size=UDim2.fromOffset(15,15)local M=create('TextBox',{
Position=UDim2.fromOffset(31,0),Size=UDim2.new(1,-38,1,0),BackgroundTransparency
=1,Text='',PlaceholderText=ae.SearchPlaceholder or'Search',PlaceholderColor3=u.
Muted,TextColor3=u.Text,TextSize=13,FontFace=w.Regular,TextXAlignment=Enum.
TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,ClearTextOnFocus=false,
Parent=au})local N=create('ImageButton',{Name='Clear',AnchorPoint=Vector2.new(1,
0.5),Position=UDim2.new(1,-7,0.5,0),Size=UDim2.fromOffset(16,16),
BackgroundTransparency=1,ImageColor3=u.Muted,ScaleType=Enum.ScaleType.Fit,
Visible=false,Parent=au})setIcon(N,'x')N.MouseButton1Click:Connect(function()M.
Text=''end)M.Focused:Connect(function()tween(av,{Color=u.StrokeHover},0.15)
tween(L,{ImageColor3=u.Text},0.15)end)M.FocusLost:Connect(function()tween(av,{
Color=u.Stroke},0.15)tween(L,{ImageColor3=u.Muted},0.2)end)M:
GetPropertyChangedSignal('Text'):Connect(function()N.Visible=M.Text~=''M.Size=
UDim2.new(1,M.Text~=''and-60 or-38,1,0)end)local O=create('ScrollingFrame',{Name
='SearchResults',Position=UDim2.fromOffset(0,as),Size=UDim2.new(1,0,1,-(as+66)),
BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=0,
ScrollingDirection=Enum.ScrollingDirection.Y,AutomaticCanvasSize=Enum.
AutomaticSize.Y,CanvasSize=UDim2.new(),Visible=false,Parent=ao})addPadding(O,10,
10,4,4)create('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.
new(0,4),Parent=O}) M.FocusLost:Connect(function(enter)if enter and ai._firstResult and M.Text~=''then ai:_jumpTo(ai._firstResult)end end)ai._searchBox=M ai._searchFrame=au ai._searchResults=O  M:
GetPropertyChangedSignal('Text'):Connect(function()ai:_runSearch(M.Text)end)end
if x then at:SetAttribute(i.ATTR_NO_DRAG,true)end addPadding(at,10,10,4,4)
create('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=
Enum.HorizontalAlignment.Right,Padding=UDim.new(0,4),Parent=at})local au=create(
'Frame',{Name='Highlight',Size=UDim2.fromScale(1,1),BackgroundColor3=u.Accent,
BackgroundTransparency=0.91,BorderSizePixel=0,Visible=false,ZIndex=0})addCorner(
au,UDim.new(0,8))if C.TabHighlight=='Outline'then au.BackgroundTransparency=0.86
addStroke(au,u.Accent,0.7)end ai.Indicator=au local av=create('Frame',{Name=
'Profile',Position=UDim2.new(0,10,1,-58),Size=UDim2.new(1,-20,0,48),
BackgroundColor3=u.Surface2,BorderSizePixel=0,Parent=ao})av:SetAttribute(i.
ATTR_NO_DRAG,true)ai._profile=av addCorner(av,UDim.new(0,8))addStroke(av)local
aw=create('ImageLabel',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,8,
0.5,0),Size=UDim2.fromOffset(32,32),BackgroundColor3=u.Surface3,BorderSizePixel=
0,Parent=av})addCorner(aw,UDim.new(1,0))task.spawn(function()local L,M=pcall(
function()return f:GetUserThumbnailAsync(g.UserId,Enum.ThumbnailType.HeadShot,
Enum.ThumbnailSize.Size100x100)end)if L and M and aw.Parent then ai._avatarImage
=M if not ai._anonymous then aw.Image=M end end end)ai._avatar=aw ai.
_profileName=createLabel({Position=UDim2.fromOffset(48,7),Size=UDim2.new(1,-54,0
,16),Text=g.DisplayName,TextSize=13,Parent=av})local L=create('Frame',{Position=
UDim2.fromOffset(48,26),Size=UDim2.fromOffset(0,16),AutomaticSize=Enum.
AutomaticSize.X,BackgroundColor3=u.Surface,BorderSizePixel=0,Parent=av})
addCorner(L,UDim.new(0,4))addStroke(L)addPadding(L,5,5)ai._keyChip=L ai.
_keyChipLabel=createLabel({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.
AutomaticSize.X,Text=keyDisplayName(ah),TextSize=10,TextColor3=u.Muted,
TextTruncate=Enum.TextTruncate.None,Parent=L})local M=createLabel({Position=
UDim2.fromOffset(48,26),Size=UDim2.new(1,-54,0,16),Text=x and'Tap top button'or
'to hide',TextSize=11,FontFace=w.Regular,TextColor3=u.Muted,Parent=av})ai.
_hintLabel=M if x then L.Visible=false end local function placeHint()if x then M
.Position=UDim2.fromOffset(48,26)M.Size=UDim2.new(1,-54,0,16)return end local N=
L.AbsoluteSize.X/ai.Scale.Scale M.Position=UDim2.fromOffset(48+N+6,26)M.Size=
UDim2.new(1,-(54+N+6),0,16)end L:GetPropertyChangedSignal('AbsoluteSize'):
Connect(placeHint)task.defer(placeHint)local N=create('Frame',{Name='Content',
Active=true,Position=UDim2.fromOffset(ai._sidebarWidth+2,0),Size=UDim2.new(1,-(
ai._sidebarWidth+2),1,0),BackgroundTransparency=1,ClipsDescendants=true,Parent=
am})ai.Content=N ai._outLayer=create('CanvasGroup',{Name='TransitionOut',Size=
UDim2.fromScale(1,1),BackgroundTransparency=1,Visible=false,ZIndex=2,Parent=N})
ai._inLayer=create('CanvasGroup',{Name='TransitionIn',Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,Visible=false,ZIndex=3,Parent=N})local O=create(
'TextButton',{Name='SidebarToggle',Position=UDim2.fromOffset(i.PAGE_PAD,16),Size
=UDim2.fromOffset(28,28),BackgroundColor3=u.Surface2,BackgroundTransparency=1,
BorderSizePixel=0,Text='',AutoButtonColor=false,ZIndex=6,Parent=N})O:
SetAttribute(i.ATTR_NO_DRAG,true)addCorner(O,UDim.new(0,7))local P=create(
'ImageLabel',{Name='Arrow',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.
fromScale(0.5,0.5),Size=UDim2.fromOffset(18,18),BackgroundTransparency=1,
ImageColor3=u.Muted,ScaleType=Enum.ScaleType.Fit,ZIndex=7,Parent=O})setIcon(P,
'chevron-left')ai._sidebarButton=O ai._sidebarIcon=P O.MouseEnter:Connect(
function()if x then return end tween(O,{BackgroundTransparency=0},0.15)tween(P,{
ImageColor3=u.Text},0.15)ai:_showTooltip(ai._compact and'Show tab names'or
'Hide tab names',O)end)O.MouseLeave:Connect(function()tween(O,{
BackgroundTransparency=1},0.2)tween(P,{ImageColor3=u.Muted},0.2)ai:_hideTooltip(
O)end)O.MouseButton1Click:Connect(function()ai:_hideTooltip(O)ai:ToggleSidebar()
end)local function headerIconButton(Q,R,S)local T=create('TextButton',{Name=Q,
AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,S,0,13),Size=UDim2.fromOffset(
34,34),BackgroundColor3=u.Surface2,BackgroundTransparency=1,Text='',
AutoButtonColor=false,ZIndex=5,Parent=N})addCorner(T,UDim.new(0,8))local U=
create('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(
0.5,0.5),Size=UDim2.fromOffset(17,17),BackgroundTransparency=1,ImageColor3=u.
Muted,ScaleType=Enum.ScaleType.Fit,ZIndex=6,Parent=T})setIcon(U,R)T.MouseEnter:
Connect(function()if x then return end tween(T,{BackgroundTransparency=0},0.15)
tween(U,{ImageColor3=u.Text},0.15)end)T.MouseLeave:Connect(function()tween(T,{
BackgroundTransparency=1},0.2)tween(U,{ImageColor3=u.Muted},0.2)end)return T end
local Q=headerIconButton('Close','x',-14)Q.MouseButton1Click:Connect(function()
ai:RequestClose()end)ai._closeButton=Q if ae.MinimizeButton~=false then local R=
headerIconButton('Minimize','minus',-52)R:SetAttribute(i.ATTR_NO_DRAG,true)R.
MouseButton1Click:Connect(function()ai:Minimize(true)end)ai._minimizeButton=R
end ai._notifyHost=A(ak,ai._connections,ae.MaxNotifications or 4,ae.
NotificationPosition or h.NotificationPosition)ai.NotifyHolder=ai._notifyHost.
Holder ai._toasts=ai._notifyHost.Toasts ai.MaxNotifications=ai._notifyHost.
MaxNotifications ai._controlsDirty=true table.insert(ai._connections,am.
DescendantAdded:Connect(function()ai._controlsDirty=true end))table.insert(ai.
_connections,am.DescendantRemoving:Connect(function()ai._controlsDirty=true end)
)local R=create('Frame',{Name='Tooltip',Size=UDim2.fromOffset(0,0),AutomaticSize
=Enum.AutomaticSize.XY,BackgroundColor3=u.Surface,BorderSizePixel=0,Visible=
false,ZIndex=100,Parent=ak})addCorner(R,UDim.new(0,6))addStroke(R)addPadding(R,9
,9,6,6)local S=createLabel({Size=UDim2.fromOffset(0,0),AutomaticSize=Enum.
AutomaticSize.XY,TextSize=12,FontFace=w.Regular,TextWrapped=true,TextTruncate=
Enum.TextTruncate.None,ZIndex=101,Parent=R})create('UISizeConstraint',{MaxSize=
Vector2.new(240,math.huge),Parent=S})ai._tooltip=R ai._tooltipLabel=S table.
insert(ai._frameSteps,function()if not R.Visible then return end local T=
getMousePosition()-ak.AbsolutePosition local U=ak.AbsoluteSize local V=math.min(
T.X+14,U.X-R.AbsoluteSize.X-8)local W=T.Y+18 if W+R.AbsoluteSize.Y>U.Y-8 then W=
T.Y-R.AbsoluteSize.Y-8 end R.Position=UDim2.fromOffset(math.max(V,8),math.max(W,
8))end)ai:_enableDrag()ai.MaxSize=toVector2(ae.MaxSize)ai.KeepOnScreen=ae.
KeepOnScreen~=false  if ae.Sounds~=nil then h.SoundsEnabled=ae.Sounds==true end if ae.SoundVolume~=nil then h:SetSoundVolume(ae.SoundVolume)end if ae.Particles~=nil then h.Particles=ae.Particles==true end if ae.Animations~=nil then h.Animations=ae.Animations==true
end ai._closeAction=(type(ae.CloseAction)=='string'and string.lower(ae.
CloseAction)=='hide')and'Hide'or'Unload'ai._confirmClose=ae.ConfirmClose~=false
local T=ae.MinimizedBar if T==nil then T=ae.MiniBar end if type(T)=='string'or
type(T)=='function'then T={Text=T}end ai._miniOptions=type(T)=='table'and T or{}
ai._miniText=ai._miniOptions.Text ai:_enableResize(toVector2(ae.MinSize)or i.
DEFAULT_MIN_SIZE)if ae.Resizable==false then ai._grip.Visible=false end local U=
ae.ConfigurationSaving if type(U)=='table'and U.Enabled~=false then ai.
ConfigFolder=U.FolderName or i.GUI_NAME if not U.FolderName and type(isfolder)==
'function'then local V,W=pcall(isfolder,i.GUI_NAME)local X,Y=pcall(isfolder,
'NeoxHub')if V and X and not W and Y then ai.ConfigFolder='NeoxHub'end end if U.
PerGame==true then local V=(game.GameId and game.GameId~=0)and game.GameId or
game.PlaceId ai.ConfigFolder=ai.ConfigFolder..'/'..tostring(V)end ai.ConfigName=
U.FileName or'default'ai._autoSaveEnabled=U.AutoSave==true ai._autoLoad=U.AutoLoad~=false pcall(i.loadPrefs,ai) else ai.ConfigFolder=i.GUI_NAME ai.ConfigName='default'ai.
_autoSaveEnabled=false end table.insert(ai._connections,b.InputBegan:Connect(
function(V,W)if W then return end if V.KeyCode==Enum.KeyCode.Escape and ai.
_dialog and ai._dialog.Dismissable then ai._dialog.Cancel()return end if V.
UserInputType==Enum.UserInputType.Keyboard and V.KeyCode==ai.Keybind then task.
defer(function()local X=ai._consumedKey==V.KeyCode and os.clock()-(ai.
_consumedAt or 0)<0.2 ai._consumedKey=nil if not X and not ai._destroyed then ai
:Toggle(not ai.Open)end end)end end))pcall(function()if typeof(syn)=='table'and
typeof(syn.protect_gui)=='function'then syn.protect_gui(ak)end end)ak.Parent=ae.
Parent or getGuiParent()ai.Scale.Scale=0.9 ai:_setFade(0)ai.Shadow.
ImageTransparency=1 ai.BodyStroke.Transparency=1 al.Visible=false ai:
_fitToScreen(true)table.insert(ai._connections,ak:GetPropertyChangedSignal(
'AbsoluteSize'):Connect(function()ai:_fitToScreen()ai:_clampToScreen()end))local
V=ae.OpenButton if(V~=nil and V~=false)or(V==nil and x)then ai:
_createOpenButton(type(V)=='table'and V or{})end ai._introDone=false table.
insert(h.Windows,ai)ai:_setupPremium(ae)ai:_setupDonations()if ae.RememberTab==
true then local W=tostring(ae.Title or'window'):gsub('[^%w]','')ai._rememberKey=
'tab_'..(W~=''and W or'window')task.delay(0.6,function()if not ai._destroyed
then ai:_restoreTab()end end)end if ae.Home~=false then ai:_buildHome(type(ae.
Home)=='table'and ae.Home or{},ae.Membership)end pcall(function()ai:_buildProfileTabs(ae)end) pcall(i.applyBackdrop,ai) pcall(i.applyVideo,ai) pcall(i.flowFx,ai)  pcall(function()i.titleFx(ai)end) if type(ae.User)=='table'and ae
.User.Anonymous then ai:SetAnonymous(true)end if ae.Background then ai._customBackground=true ai:SetBackground(ae.Background,ae.BackgroundTransparency)end local W=ae.Loading if
type(W)=='table'then ae.LoadingDuration=W.Duration or ae.LoadingDuration ae.
LoadingText=W.Text or W.Subtitle or ae.LoadingText ae.LoadingSteps=W.Steps or ae
.LoadingSteps ae.LoadingTitle=W.Title or ae.LoadingTitle W=W.Enabled~=false end
if W==false and ae.SkipIntro==true then task.defer(function()if not ai._destroyed then ai:_playIntro()
end end)else ai:_showLoader(ae)end return ai end h.CreateWindow=h.Window local 
function remapProperty(ab,ac,ad)local ae=ad[ab[ac]:ToHex()]if ae then ab[ac]=ae
end end local function remapGradient(ab,ac)local ad=false local ae={}for af,ah
in ipairs(ab.Color.Keypoints)do local ai=ac[ah.Value:ToHex()]if ai then ad=true
end ae[af]=ColorSequenceKeypoint.new(ah.Time,ai or ah.Value)end if ad then ab.
Color=ColorSequence.new(ae)end end local function isThemeExempt(ab)if ab:
GetAttribute(i.ATTR_NO_THEME)then return true end local ac=ab.Parent return ac~=
nil and(ab:IsA('UIStroke')or ab:IsA('UIGradient'))and ac:GetAttribute(i.
ATTR_NO_THEME)==true end local function recolorInstance(ab,ac)if isThemeExempt(
ab)then return end if ab:IsA('GuiObject')then remapProperty(ab,
'BackgroundColor3',ac)end if ab:IsA('TextLabel')or ab:IsA('TextButton')or ab:
IsA('TextBox')then remapProperty(ab,'TextColor3',ac)end if ab:IsA('TextBox')then
remapProperty(ab,'PlaceholderColor3',ac)end if ab:IsA('ImageLabel')or ab:IsA(
'ImageButton')then remapProperty(ab,'ImageColor3',ac)end if ab:IsA(
'ScrollingFrame')then remapProperty(ab,'ScrollBarImageColor3',ac)end if ab:IsA(
'UIStroke')then remapProperty(ab,'Color',ac)elseif ab:IsA('UIGradient')then
remapGradient(ab,ac)end end local function recolorAllWindows(ab)for ac,ad in
ipairs(h.Windows)do if ad.Gui and ad.Gui.Parent then for ae,af in ipairs(ad.Gui:
GetDescendants())do recolorInstance(af,ab)end end end end i.THEME_ALIASES={Mono=
'Default',Dark='Default',White='Light',Black='Obsidian'}local function 
resolveTheme(ab)if type(ab)=='string'then ab=i.THEME_ALIASES[ab]or ab local ac=h.Themes[ab]if not ac then ac=h.Themes.Default ab='Default' end return table.
clone(ac),ab elseif type(ab)=='table'then local ac=ab.Base or'Default'local ad=h
.Themes[i.THEME_ALIASES[ac]or ac]or h.Themes.Default local ae=table.clone(ad)for
af,ah in ipairs(o)do if typeof(ab[ah])=='Color3'then ae[ah]=ab[ah]end end return
ae,ab.Name or'Custom'end log(
'SetTheme expects a theme name or a table of colours')return nil end function h:
SetAccent(ab)if ab~=nil and typeof(ab)~='Color3'then log(
[[SetAccent needs a Color3, like Color3.fromRGB(120, 200, 255), or nil to use the theme's own accent]]
)return false end h._accent=ab return h:SetTheme(h._themeInput or h.ThemeName)
end function h:GetAccent()return u.Accent end function h:GetThemes()local ab={}
for ac in pairs(h.Themes)do if ac~='Default'then table.insert(ab,ac)end end
table.sort(ab)table.insert(ab,1,'Default')return ab end function h:AddTheme(ab,
ac)assert(type(ab)=='string'and ab~='','AddTheme needs a name')local ad=
resolveTheme(ac)if ad then h.Themes[ab]=ad end return ad~=nil end local ab=0
local function accentContrast(ac)local ad=0.299*ac.R+0.587*ac.G+0.114*ac.B if ad
>0.55 then return Color3.fromRGB(17,17,19)end return Color3.fromRGB(251,251,252)
end function h:SetTheme(ac)local ad,ae=resolveTheme(ac)if not ad then return
false end h._themeInput=ac local af=h._accent if af then ad.Accent=af ad.
AccentDark=accentContrast(af)end local ah={}local ai={}for aj,ak in ipairs(o)do
ai[ad[ak]:ToHex()]=true end for aj,ak in ipairs(o)do local al,am=u[ak],ad[ak]
local an=al:ToHex()if al~=am and ah[an]==nil then ah[an]=am end end for aj,ak in
ipairs(o)do u[ak]=ad[ak]end  h.ThemeName=ae recolorAllWindows(ah)do local w=h.Windows[#h.Windows]if w and w.Body and w._introDone then i.shine(w)i.burst(w.Body,u.Accent,16)end end for aj,ak in
ipairs(h._themeListeners)do safeCall(ak)end ab+=1 local aj=ab local ak={}for al,
am in pairs(ah)do if not ai[al]then ak[al]=am end end task.delay(0.6,function()
if aj==ab then recolorAllWindows(ak)end end)return true end local function 
latestWindow()return h.Windows[#h.Windows]end function h:Notify(ac)local ad=
latestWindow()if ad then return ad:Notify(ac)end return h:_notifyFallback(ac)end
function h:Confirm(ac)local ad=latestWindow()return ad and ad:Confirm(ac)or nil
end function h:Prompt(ac)local ad=latestWindow()return ad and ad:Prompt(ac)or
nil end function h:Dialog(ac)local ad=latestWindow()return ad and ad:Dialog(ac)
or nil end function h:GetFlag(ac)return h.Flags[ac]end function h:GetValue(ac)
local ad=h.Flags[ac]if ad and type(ad.Get)=='function'then return ad:Get()end
return nil end function h:SetValue(ac,ad,ae)local af=h.Flags[ac]if af and type(
af.Set)=='function'then af:Set(ad,ae)return true end return false end function h
:Copy(ac,ad)ac=tostring(ac or'')local ae=setclipboard or toclipboard or(syn and
syn.write_clipboard)or(Clipboard and Clipboard.set)if type(ae)~='function'then h
:Notify({Title="Can't copy",Content="Your executor doesn't support copying.",
Type='Error',Duration=3})return false end local af=pcall(ae,ac)if ad and af then
return true end local ah=#ac>60 and(ac:sub(1,57)..'...')or ac h:Notify({Title=af
and'Copied to clipboard'or'Copy failed',Content=ah~=''and ah or nil,Type=af and
'Success'or'Error',Duration=2.5})return af end function h:Destroy()for ac=#h.
Windows,1,-1 do h.Windows[ac]:Destroy()end local ac=h._cleanup h._cleanup={}for
ad,ae in ipairs(ac)do task.spawn(safeCall,ae)end end h.Unload=h.Destroy local 
function isVisiblyAt(ac,ad,ae)local af=ac while af and af~=ad and af:IsA(
'GuiObject')do if not af.Visible then return false end local ah=af.Parent if ah
and ah~=ad and ah:IsA('GuiObject')and(ah.ClipsDescendants or ah:IsA(
'ScrollingFrame'))and not pointInside(ae,ah)then return false end af=ah end
return true end function aa:_refreshControls()local ac,ad={},{}for ae,af in
ipairs(self.Body:GetDescendants())do if af:IsA('GuiButton')or af:IsA('TextBox')
or af:GetAttribute(i.ATTR_NO_DRAG)then table.insert(ac,af)elseif af:IsA(
'ScrollingFrame')then table.insert(ad,af)end end self._controls=ac self.
_scrollers=ad self._controlsDirty=false end function aa:_overScrollbar(ac)for ad
,ae in ipairs(self._scrollers or{})do if ae.Parent and ae.ScrollBarThickness>0
and pointInside(ac,ae)then local af,ah=ae.AbsoluteCanvasSize,ae.
AbsoluteWindowSize local ai=ae.AbsolutePosition.X+ae.AbsoluteSize.X local aj=ae.
AbsolutePosition.Y+ae.AbsoluteSize.Y local ak=ae.ScrollBarThickness+i.
SCROLLBAR_GRAB local al=af.Y>ah.Y+1 and ac.X>=ai-ak local am=af.X>ah.X+1 and ac.
Y>=aj-ak if(al or am)and isVisiblyAt(ae,self.Body,ac)then return true end end
end return false end function aa:_overControl(ac)if self._dialog then return
true end if self._controlsDirty then self:_refreshControls()end for ad,ae in
ipairs(self._controls)do if ae.Parent and pointInside(ac,ae)and isVisiblyAt(ae,
self.Body,ac)then return true end end return self:_overScrollbar(ac)end function
aa:_overOverlay(ac)if self._grip and pointInside(ac,self._grip)then return true
end for ad,ae in ipairs(self._overlays)do if ae.Parent and ae.Visible and
pointInside(ac,ae)then return true end end if self.OpenButton and self.
OpenButton.Visible and pointInside(ac,self.OpenButton)then return true end for
ad,ae in ipairs(self.NotifyHolder:GetChildren())do if ae:IsA('GuiObject')and
pointInside(ac,ae)then return true end end return false end function aa:
_enableDrag()local ac=false local ad=Vector2.zero local function rootCenter()
local ae=self.Root return ae.AbsolutePosition+ae.AbsoluteSize*ae.AnchorPoint-
self.Gui.AbsolutePosition end table.insert(self._connections,b.InputBegan:
Connect(function(ae)if not isPress(ae)or not self.Open or not self.Root.Visible
then return end local af=getMousePosition()if not pointInside(af,self.Body)or
self:_overControl(af)or self:_overOverlay(af)then return end  ac=true ad=af-rootCenter()if not instantUI()then tween(self.Scale,{Scale=(self._fitScale or 1)*1.015},0.2,Enum.EasingStyle.Quint)tween(self.Shadow,{ImageTransparency=0.35},0.2)end end)) table.insert(self._connections,b.InputEnded:Connect(function(ae
) if ac and isPress(ae)then ac=false self:_clampToScreen()if not instantUI()then tween(self.Scale,{Scale=self._fitScale or 1},0.35,Enum.EasingStyle.Back)tween(self.Shadow,{ImageTransparency=0.6},0.3)end end  end))table.insert(
self._frameSteps,function(ae)if not ac then return end local af=
getMousePosition()-ad local ah=1-math.exp(-ae*45)local ai=rootCenter():Lerp(af,
ah)self.Root.Position=UDim2.fromOffset(math.floor(ai.X+0.5),math.floor(ai.Y+0.5)
)self._userMoved=true end)end function aa:_restPosition()return self._restCenter
or UDim2.fromScale(0.5,0.5)end local function revealElement(ac,ad,ae)if not ac.
Visible and not ae then return end ac.Visible=false task.delay(ad,function()if
not ac.Parent or ac:GetAttribute(i.ATTR_HIDDEN)then return end local af=create('UIScale',{Scale=0.9,Parent=ac})ac.Visible=true if not ae and i.fadeInTree then i.fadeInTree(ac)end tween(af,{Scale=1},0.4,Enum.EasingStyle.Back)task.delay(0.4,function()af:Destroy()end)end)end function aa:
_revealCards(ac,ad)if ac._revealed then return end ac._revealed=true if
instantUI()then return end local ae=0 for af,ah in ipairs(ac.List:GetChildren())
do if ah:IsA('GuiObject')then revealElement(ah,(ad or 0)+math.min(ae,12)*0.045)ae+=1 end end
end function aa:_playIntro(ac)if self._introDone or self._destroyed then return
end  self._introDone=true   i.ambient(self)i.trail(self)i.beam(self)i.borderGlow(self)i.tr.attach(self)    task.delay(0.45,function()if not self._destroyed then i.shine(self)i.burst(self.Body,u.Accent,20)end end) if self._autoLoad and not self._autoLoaded then self.
_autoLoaded=true self:LoadConfig(self.ConfigName)end task.delay(1,function()self
._autoSaveReady=true end)local ad,ae,af=self.Root,self.Shadow,self.Scale if self
.CurrentTab then self:_revealCards(self.CurrentTab,ac and 0.15 or 0.25)end ad.
Visible=true if ac then af.Scale=self._fitScale or 1 ad.Position=self:
_restPosition()self:_fadeIn(0.3)tween(self.BodyStroke,{Transparency=0},0.3)
tween(ae,{ImageTransparency=0.6},0.3)else ad.Position=self:_restPosition()+UDim2
.fromOffset(0,24)tween(af,{Scale=self._fitScale or 1},0.5,Enum.EasingStyle.Back)
tween(ad,{Position=self:_restPosition()},0.5,Enum.EasingStyle.Quint)self:
_fadeIn(0.35)tween(self.BodyStroke,{Transparency=0},0.35)tween(ae,{
ImageTransparency=0.6},0.5)end if instantUI()then for ah,ai in ipairs(self.Tabs)
do ai._button.Visible=ai._button:GetAttribute(i.ATTR_HIDDEN)~=true end else for
ah,ai in ipairs(self.Tabs)do revealElement(ai._button,0.1+ah*0.05,true)end end
if self.CurrentTab then self:_placeIndicator(self.CurrentTab)end end function aa
:_showLoader(ac)local ad=ac.LoadingDuration or 1.6 local ae=create('CanvasGroup'
,{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,16),Size=UDim2.
fromOffset(300,132),BackgroundColor3=u.Background,BorderSizePixel=0,
GroupTransparency=1,ZIndex=10,Parent=self.Gui})local af=addCorner(ae,UDim.new(0,
12))local ah=addStroke(ae,u.Stroke,1)addTopHighlight(ae)local ai=create(
'UIScale',{Scale=0.92,Parent=ae})local aj=create('ImageLabel',{Position=UDim2.
fromOffset(-25,-25),Size=UDim2.new(1,50,1,50),BackgroundTransparency=1,Image=v.
Shadow,ImageColor3=Color3.new(0,0,0),ImageTransparency=1,ScaleType=Enum.
ScaleType.Slice,SliceCenter=Rect.new(49,49,450,450),ZIndex=0,Parent=ae})local ak
=create('Frame',{Position=UDim2.fromOffset(22,24),Size=UDim2.fromOffset(48,48),
BackgroundTransparency=1,Parent=ae})local al=create('ImageLabel',{AnchorPoint=
Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromScale(0.5,
0.5),Rotation=-14,BackgroundTransparency=1,ImageColor3=logoColor(ac.Icon),
ImageTransparency=1,ScaleType=Enum.ScaleType.Fit,Parent=ak})setLogo(al,ac.Icon)
task.delay(0.15,function()tween(al,{Size=UDim2.fromScale(0.85,0.85),Rotation=0},
0.6,Enum.EasingStyle.Back)tween(al,{ImageTransparency=0},0.4)end)createLabel({
Position=UDim2.fromOffset(84,30),Size=UDim2.new(1,-104,0,22),Text=ac.
LoadingTitle or ac.Title or i.LIB_NAME,TextSize=20,Parent=ae})local am=
createLabel({Position=UDim2.fromOffset(84,52),Size=UDim2.new(1,-104,0,16),Text=
ac.LoadingText or ac.Subtitle or'Loading',TextSize=13,FontFace=w.Regular,
TextColor3=u.Muted,Parent=ae})local an=create('Frame',{Position=UDim2.new(0,24,1
,-30),Size=UDim2.new(1,-48,0,4),BackgroundColor3=u.Surface3,BorderSizePixel=0,
ClipsDescendants=true,Parent=ae})addCorner(an,UDim.new(1,0))local ao=create(
'Frame',{Size=UDim2.fromScale(0,1),BackgroundColor3=u.Accent,BorderSizePixel=0,
Parent=an})addCorner(ao,UDim.new(1,0))local ap=create('Frame',{Position=UDim2.
fromScale(-0.4,0),Size=UDim2.fromScale(0.4,1),BackgroundColor3=Color3.new(1,1,1)
,BackgroundTransparency=0.6,BorderSizePixel=0,ZIndex=2,Parent=an})create(
'UIGradient',{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.5,0),NumberSequenceKeypoint.new(1,1)}),Parent=ap})
tween(ae,{GroupTransparency=0,Position=UDim2.fromScale(0.5,0.5)},0.4,Enum.
EasingStyle.Quint)tween(ai,{Scale=1},0.5,Enum.EasingStyle.Back)tween(aj,{
ImageTransparency=0.6},0.4)local aq=a:Create(ap,TweenInfo.new(1.1,Enum.
EasingStyle.Sine,Enum.EasingDirection.InOut,-1),{Position=UDim2.fromScale(1,0)})
 aq:Play()if not instantUI()then local pulse=create('UIScale',{Parent=ak})a:Create(pulse,TweenInfo.new(0.9,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{Scale=1.1}):Play()end tween(ao,{Size=UDim2.fromScale(0.85,1)} ,ad*0.8,Enum.EasingStyle.Quart)
task.spawn(getIconPack)local ar=ac.LoadingSteps or{'Preparing interface',
'Loading icons','Almost there'}for as,at in ipairs(ar)do task.delay(ad*(as-1)/#
ar,function() if ae.Parent then tween(am,{TextTransparency=1},0.1)task.delay(0.1,function()if ae.Parent then am.Text=at tween(am,{TextTransparency=0},0.15)end end)end end)end  task.delay(ad,function()if
self._destroyed or not ae.Parent then aq:Cancel()return end tween(ao,{Size=UDim2
.fromScale(1,1)},0.25,Enum.EasingStyle.Quint)task.delay(0.25,function()aq:
Cancel()if self._destroyed or not ae.Parent then return end for as,at in ipairs(
ae:GetChildren())do if at:IsA('TextLabel')then tween(at,{TextTransparency=1},
0.15)end end tween(al,{ImageTransparency=1},0.15)tween(an,{
BackgroundTransparency=1},0.15)tween(ao,{BackgroundTransparency=1},0.15)tween(ap
,{BackgroundTransparency=1},0.1)local as=self._fitScale or 1 local at=self.Root.
Size tween(ae,{Size=UDim2.fromOffset(at.X.Offset*as,at.Y.Offset*as),Position=
self:_restPosition()},0.5,Enum.EasingStyle.Quint)tween(af,{CornerRadius=UDim.
new(0,10)},0.5,Enum.EasingStyle.Quint)tween(ai,{Scale=1},0.5,Enum.EasingStyle.
Quint)task.delay(0.28,function()if self._destroyed then return end  self:_playIntro(true)i.burst(ae,u.Accent,18)tween(ae,{GroupTransparency=1},0.25) tween(ah,{Transparency=1},
0.2)tween(aj,{ImageTransparency=1},0.2)end)task.delay(0.6,function()ae:Destroy()
end)end)end)end 
--KODUI_LOADER_BEGIN
h.DiscordInvite='kD2MYT3sc3'
h.DiscordNotice=true
h.LoaderMinTime=2.4
local SILVER=Color3.fromRGB(214,218,230)
function i.discordCode(link)
 local s=tostring(link or h.DiscordInvite or'')
 s=s:gsub('^%s+',''):gsub('%s+$','')
 s=s:gsub('^https?://',''):gsub('^www%.',''):gsub('^discord%.gg/',''):gsub('^discord%.com/invite/',''):gsub('[/%?#].*$','')
 return s
end
function i.joinDiscord(link)
 local code=i.discordCode(link)
 local url='https://discord.gg/'..code
 local okc=false
 pcall(function()okc=h:Copy(url,true)==true end)
 task.spawn(function()
  local fn=request or http_request
  if not fn and syn then fn=syn.request end
  if fn then
   pcall(fn,{Url='http://127.0.0.1:6463/rpc?v=1',Method='POST',Headers={['Content-Type']='application/json',Origin='https://discord.com'},Body=e:JSONEncode({cmd='INVITE_BROWSER',args={code=code},nonce=e:GenerateGUID(false)})})
  end
 end)
 return url,okc
end
-- the logo image, never tinted by themes
function i.logoPic(parent,props)
 local p={BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit,ImageColor3=Color3.new(1,1,1),Parent=parent}
 for k,val in pairs(props or{})do p[k]=val end
 local img=create('ImageLabel',p)
 img:SetAttribute(i.ATTR_NO_THEME,true)
 setLogo(img,nil)
 return img
end
-- a white-to-transparent band that sweeps over a copy of the logo
function i.logoShine(logo,delay,period)
 local copy=create('ImageLabel',{Name='LogoShine',Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit,ImageColor3=Color3.new(1,1,1),ZIndex=logo.ZIndex+1,Active=false,Parent=logo})
 copy:SetAttribute(i.ATTR_NO_THEME,true)
 setLogo(copy,nil)
 local g=create('UIGradient',{Transparency=i.bandSeq(0.09),Rotation=20,Offset=Vector2.new(-1,0),Parent=copy})
 copy.ImageColor3=Color3.new(1,1,1)
 i.loop(g,TweenInfo.new(period or 2.2,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,false,delay or 0.6),{Offset=Vector2.new(1,0)})
 return copy
end
-- a rotating purple-to-silver border
function i.spinStroke(stroke)
 local g=create('UIGradient',{Color=ColorSequence.new({ColorSequenceKeypoint.new(0,u.Accent),ColorSequenceKeypoint.new(0.5,SILVER),ColorSequenceKeypoint.new(1,u.Accent)}),Rotation=0,Parent=stroke})
 i.loop(g,TweenInfo.new(4,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,-1),{Rotation=360})
 return g
end
local function motes(parent,count,z)
 for n=1,count do
  local sz=math.random(2,4)
  local x0=math.random()
  local d=create('Frame',{Name='Mote',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(x0,0.55+math.random()*0.5),Size=UDim2.fromOffset(sz,sz),BackgroundColor3=n%3==0 and SILVER or u.Accent,BackgroundTransparency=0.35,BorderSizePixel=0,ZIndex=z,Active=false,Parent=parent})
  d:SetAttribute(i.ATTR_NO_THEME,true)
  addCorner(d,UDim.new(1,0))
  i.loop(d,TweenInfo.new(3+math.random()*3,Enum.EasingStyle.Sine,Enum.EasingDirection.Out,-1,false,math.random()*3),{Position=UDim2.fromScale(math.clamp(x0+(math.random()-0.5)*0.2,0,1),-0.05),BackgroundTransparency=1})
 end
end
local function fitFor(gui,w0,h0)
 local ok,sz=pcall(function()return gui.AbsoluteSize end)
 if not ok or typeof(sz)~='Vector2'or sz.X<=0 then return 1 end
 return math.clamp(math.min((sz.X-24)/w0,(sz.Y-24)/h0),0.5,1.15)
end
---------------------------------------------------------------- discord notice
function i.discordNotice(win,opts,done)
 opts=type(opts)=='table'and opts or{}
 local gui=win.Gui
 local code=i.discordCode(opts.Invite or opts.Link or h.DiscordInvite)
 local fin=false
 local layer=create('Frame',{Name='KodDiscordNotice',Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=60,Active=true,Parent=gui})
 local dim=create('TextButton',{Name='Dim',Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.fromRGB(5,3,10),BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Text='',ZIndex=60,Parent=layer})
 local W0,H0=360,350
 local card=create('CanvasGroup',{Name='Card',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,34),Size=UDim2.fromOffset(W0,H0),BackgroundColor3=u.Background,BorderSizePixel=0,GroupTransparency=1,ZIndex=61,Parent=layer})
 addCorner(card,UDim.new(0,18))
 local stroke=addStroke(card,Color3.new(1,1,1),0,2)
 i.spinStroke(stroke)
 local fit=fitFor(gui,W0,H0)
 local scale=create('UIScale',{Scale=fit*0.88,Parent=card})
 local glow=create('ImageLabel',{Name='Glow',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0,84),Size=UDim2.fromOffset(330,200),BackgroundTransparency=1,Image=v.Glow,ImageColor3=u.Accent,ImageTransparency=0.55,ScaleType=Enum.ScaleType.Fit,ZIndex=61,Active=false,Parent=card})
 glow:SetAttribute(i.ATTR_NO_THEME,true)
 i.loop(glow,TweenInfo.new(2.4,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{ImageTransparency=0.8,Size=UDim2.fromOffset(370,224)})
 motes(card,10,62)
 local logo=i.logoPic(card,{Name='Logo',AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,18),Size=UDim2.fromOffset(190,107),ImageTransparency=1,ZIndex=63})
 i.logoShine(logo,1.2,2.4)
 i.loop(logo,TweenInfo.new(2.6,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{Position=UDim2.new(0.5,0,0,24)})
 local title=createLabel({Name='Title',Position=UDim2.fromOffset(20,134),Size=UDim2.new(1,-40,0,26),Text=tostring(opts.Title or'Join our Discord'),TextSize=21,TextXAlignment=Enum.TextXAlignment.Center,TextTransparency=1,ZIndex=63,Parent=card})
 local sub=createLabel({Name='Sub',Position=UDim2.fromOffset(28,162),Size=UDim2.new(1,-56,0,36),Text=tostring(opts.Text or'Get updates, support and new scripts first. Say hi to the community!'),TextSize=13,FontFace=w.Regular,TextColor3=u.Muted,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Center,TextYAlignment=Enum.TextYAlignment.Top,TextTransparency=1,ZIndex=63,Parent=card})
 -- invite chip
 local chip=create('TextButton',{Name='Invite',AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,206),Size=UDim2.fromOffset(236,32),BackgroundColor3=u.Surface2,BorderSizePixel=0,AutoButtonColor=false,Text='',ZIndex=63,Parent=card})
 addCorner(chip,UDim.new(0,9))
 local chipStroke=addStroke(chip,u.Stroke,0,1)
 local chipTxt=createLabel({Position=UDim2.fromOffset(12,0),Size=UDim2.new(1,-44,1,0),Text='discord.gg/'..code,TextSize=13,TextColor3=SILVER,ZIndex=64,Parent=chip})
 local chipIc=create('ImageLabel',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),Size=UDim2.fromOffset(15,15),BackgroundTransparency=1,ImageColor3=u.Muted,ScaleType=Enum.ScaleType.Fit,ZIndex=64,Parent=chip})
 setIcon(chipIc,'copy')
 -- join button
 local pulse=create('Frame',{Name='Pulse',AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,252),Size=UDim2.new(1,-40,0,44),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=62,Active=false,Parent=card})
 addCorner(pulse,UDim.new(0,12))
 local pulseStroke=addStroke(pulse,u.Accent,0.3,2)
 pulseStroke:SetAttribute(i.ATTR_NO_THEME,true)
 i.loop(pulse,TweenInfo.new(1.7,Enum.EasingStyle.Quad,Enum.EasingDirection.Out,-1,false,0.8),{Size=UDim2.new(1,-24,0,56)})
 i.loop(pulseStroke,TweenInfo.new(1.7,Enum.EasingStyle.Quad,Enum.EasingDirection.Out,-1,false,0.8),{Transparency=1})
 local join=create('TextButton',{Name='Join',AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,253),Size=UDim2.new(1,-40,0,42),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,AutoButtonColor=false,Text='',ClipsDescendants=true,ZIndex=64,Parent=card})
 addCorner(join,UDim.new(0,11))
 i.accentGrad(join,0,nil)
 local row=create('Frame',{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ZIndex=65,Active=false,Parent=join})
 create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Center,VerticalAlignment=Enum.VerticalAlignment.Center,Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder,Parent=row})
 local jIc=create('ImageLabel',{LayoutOrder=1,Size=UDim2.fromOffset(20,20),BackgroundTransparency=1,ImageColor3=Color3.new(1,1,1),ScaleType=Enum.ScaleType.Fit,ZIndex=66,Parent=row})
 if not setIcon(jIc,'discord')then jIc.Visible=false end
 local jTxt=createLabel({LayoutOrder=2,Size=UDim2.fromOffset(0,20),AutomaticSize=Enum.AutomaticSize.X,Text=tostring(opts.Button or'JOIN DISCORD'),TextSize=15,FontFace=w.Bold,TextColor3=Color3.new(1,1,1),ZIndex=66,Parent=row})
 local sh=create('Frame',{Name='Shine',Size=UDim2.fromScale(0.5,1),BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=0.7,BorderSizePixel=0,ZIndex=65,Active=false,Parent=join})
 local shg=create('UIGradient',{Transparency=i.bandSeq(0.3),Parent=sh})
 sh.Position=UDim2.fromScale(-0.5,0)
 i.loop(sh,TweenInfo.new(1.6,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,false,1.2),{Position=UDim2.fromScale(1,0)})
 -- continue
 local cont=create('TextButton',{Name='Continue',AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,305),Size=UDim2.fromOffset(160,28),BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Text=tostring(opts.Skip or'Maybe later'),TextSize=13,FontFace=w.Medium,TextColor3=u.Muted,ZIndex=64,Parent=card})
 local xb=create('TextButton',{Name='Close',AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-10,0,10),Size=UDim2.fromOffset(28,28),BackgroundColor3=u.Surface2,BackgroundTransparency=0.4,BorderSizePixel=0,AutoButtonColor=false,Text='',ZIndex=64,Parent=card})
 addCorner(xb,UDim.new(1,0))
 local xIc=create('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(14,14),BackgroundTransparency=1,ImageColor3=u.Muted,ScaleType=Enum.ScaleType.Fit,ZIndex=65,Parent=xb})
 if not setIcon(xIc,'x')then xIc.Visible=false xb.Text='x'xb.TextColor3=u.Muted end
 -- behaviour
 local function close()
  if fin then return end
  fin=true
  win._noticeActive=false
  tween(scale,{Scale=fit*0.94},0.28,Enum.EasingStyle.Quint)
  tween(card,{GroupTransparency=1,Position=UDim2.new(0.5,0,0.5,-14)},0.28,Enum.EasingStyle.Quint)
  tween(dim,{BackgroundTransparency=1},0.35)
  task.delay(0.4,function()
   layer:Destroy()
   if done then done()end
  end)
 end
 local copied=false
 join.MouseButton1Click:Connect(function()
  i.burst(join,Color3.new(1,1,1),14,true)
  pcall(i.ring,join,Color3.new(1,1,1))
  local _,okj=i.joinDiscord(code)
  if okj then pcall(function()h:Notify({Title='Discord',Content='Invite copied: discord.gg/'..code,Type='Success'})end)end
  if not copied then
   copied=true
   jTxt.Text='INVITE COPIED'
   if jIc.Visible then setIcon(jIc,'check')end
   cont.Text='Continue'
   cont.TextColor3=u.Text
   task.delay(2.2,function()
    if fin then return end
    jTxt.Text=tostring(opts.Button or'JOIN DISCORD')
    if jIc.Visible then setIcon(jIc,'discord')end
    copied=false
   end)
  end
 end)
 join.MouseEnter:Connect(function()tween(join,{Size=UDim2.new(1,-34,0,44)},0.15,Enum.EasingStyle.Quint)end)
 join.MouseLeave:Connect(function()tween(join,{Size=UDim2.new(1,-40,0,42)},0.2,Enum.EasingStyle.Quint)end)
 chip.MouseButton1Click:Connect(function()
  pcall(function()h:Copy('https://discord.gg/'..code,true)end)
  chipTxt.Text='Copied!'
  tween(chipStroke,{Color=u.Accent},0.15)
  task.delay(1.1,function()
   if fin then return end
   chipTxt.Text='discord.gg/'..code
   tween(chipStroke,{Color=u.Stroke},0.2)
  end)
 end)
 chip.MouseEnter:Connect(function()tween(chipStroke,{Color=u.StrokeHover},0.12)end)
 chip.MouseLeave:Connect(function()tween(chipStroke,{Color=u.Stroke},0.15)end)
 cont.MouseButton1Click:Connect(close)
 cont.MouseEnter:Connect(function()tween(cont,{TextColor3=u.Text},0.12)end)
 cont.MouseLeave:Connect(function()if not copied then tween(cont,{TextColor3=u.Muted},0.15)end end)
 xb.MouseButton1Click:Connect(close)
 xb.MouseEnter:Connect(function()tween(xb,{BackgroundColor3=u.Error,BackgroundTransparency=0.15},0.12)tween(xIc,{ImageColor3=Color3.new(1,1,1)},0.12)end)
 xb.MouseLeave:Connect(function()tween(xb,{BackgroundColor3=u.Surface2,BackgroundTransparency=0.4},0.15)tween(xIc,{ImageColor3=u.Muted},0.15)end)
 -- entrance
 win._noticeActive=true
 tween(dim,{BackgroundTransparency=0.28},0.4)
 tween(card,{GroupTransparency=0,Position=UDim2.fromScale(0.5,0.5)},0.55,Enum.EasingStyle.Quint)
 tween(scale,{Scale=fit},0.6,Enum.EasingStyle.Back)
 logo.Size=UDim2.fromOffset(150,84)
 tween(logo,{ImageTransparency=0,Size=UDim2.fromOffset(190,107)},0.7,Enum.EasingStyle.Back)
 task.delay(0.25,function()
  if fin then return end
  tween(title,{TextTransparency=0},0.35)
  tween(sub,{TextTransparency=0},0.4)
 end)
 pcall(i.burst,card,u.Accent,16)
 -- safety: never leave the window hidden forever
 task.delay(180,close)
 return close,{Sub=sub,Title=title,Card=card}
end
function aa:ShowDiscordNotice(opts,cb)
 return i.discordNotice(self,opts,cb)
end
function h:ShowDiscordNotice(opts,cb)
 local win=h.Windows[#h.Windows]
 if win then return i.discordNotice(win,opts,cb)end
end
---------------------------------------------------------------- loader
local function afterLoad(self,ac)
 if self._destroyed then return end
 -- settings saved by the user are applied before deciding to show the notice
 if self._autoLoad and not self._autoLoaded then
  self._autoLoaded=true
  pcall(function()self:LoadConfig(self.ConfigName)end)
 end
 local nopt=ac.DiscordNotice
 if nopt==nil then nopt=ac.Notice end
 local want=h.DiscordNotice~=false and nopt~=false
 local function go()
  if not self._destroyed and not self._introDone then self:_playIntro()end
 end

 if want then
  log('discord notice shown')
  local ok,nerr=pcall(i.discordNotice,self,type(nopt)=='table'and nopt or ac.Discord,go)
  if ok then return end
  log('discord notice failed: '..tostring(nerr))
  pcall(function()local f=self.Gui:FindFirstChild('KodDiscordNotice')if f then f:Destroy()end end)
 end
 go()
end
function i.runLoader(self,ac)
 local gui=self.Gui
 log('loading screen started')
 local dur=math.max(tonumber(ac.LoadingDuration)or h.LoaderMinTime or 2.4,1.2)
 local W0,H0=340,238
 local layer=create('Frame',{Name='KodLoader',Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=50,Active=true,Parent=gui})
 local dim=create('Frame',{Name='Dim',Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.fromRGB(5,3,10),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=50,Parent=layer})
 tween(dim,{BackgroundTransparency=0.12},0.35)
 local card=create('CanvasGroup',{Name='Card',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,24),Size=UDim2.fromOffset(W0,H0),BackgroundColor3=u.Background,BorderSizePixel=0,GroupTransparency=1,ZIndex=51,Parent=layer})
 addCorner(card,UDim.new(0,18))
 local stroke=addStroke(card,Color3.new(1,1,1),0,2)
 i.spinStroke(stroke)
 local fit=fitFor(gui,W0,H0)
 local scale=create('UIScale',{Scale=fit*0.9,Parent=card})
 local glow=create('ImageLabel',{Name='Glow',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0,92),Size=UDim2.fromOffset(300,190),BackgroundTransparency=1,Image=v.Glow,ImageColor3=u.Accent,ImageTransparency=0.5,ScaleType=Enum.ScaleType.Fit,ZIndex=51,Active=false,Parent=card})
 glow:SetAttribute(i.ATTR_NO_THEME,true)
 i.loop(glow,TweenInfo.new(2.2,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{ImageTransparency=0.8,Size=UDim2.fromOffset(350,214)})
 motes(card,12,52)
 local logo=i.logoPic(card,{Name='Logo',AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,22),Size=UDim2.fromOffset(200,113),ImageTransparency=1,ZIndex=53})
 i.logoShine(logo,0.5,2)
 i.loop(logo,TweenInfo.new(2.4,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{Position=UDim2.new(0.5,0,0,28)})
 local stepLbl=createLabel({Position=UDim2.fromOffset(26,160),Size=UDim2.new(1,-100,0,16),Text=ac.LoadingText or'Loading',TextSize=13,FontFace=w.Regular,TextColor3=u.Muted,ZIndex=53,Parent=card})
 local pct=createLabel({Name='Percent',AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-26,0,160),Size=UDim2.fromOffset(60,16),Text='0%',TextSize=13,FontFace=w.Bold,TextColor3=SILVER,TextXAlignment=Enum.TextXAlignment.Right,ZIndex=53,Parent=card})
 local track=create('Frame',{Position=UDim2.new(0,26,0,186),Size=UDim2.new(1,-52,0,6),BackgroundColor3=u.Surface3,BorderSizePixel=0,ClipsDescendants=true,ZIndex=53,Parent=card})
 addCorner(track,UDim.new(1,0))
 local fill=create('Frame',{Size=UDim2.fromScale(0,1),BackgroundColor3=u.Accent,BorderSizePixel=0,ZIndex=54,Parent=track})
 addCorner(fill,UDim.new(1,0))
 pcall(i.accentGrad,fill,0,'ab')
 local sheen=create('Frame',{Position=UDim2.fromScale(-0.4,0),Size=UDim2.fromScale(0.4,1),BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=0.5,BorderSizePixel=0,ZIndex=55,Active=false,Parent=track})
 create('UIGradient',{Transparency=i.bandSeq(0.3),Parent=sheen})
 i.loop(sheen,TweenInfo.new(1.1,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1),{Position=UDim2.fromScale(1,0)})
 local tip=createLabel({Position=UDim2.fromOffset(0,206),Size=UDim2.new(1,0,0,16),Text=tostring(ac.LoadingTitle or ac.Title or i.LIB_NAME),TextSize=11,FontFace=w.Medium,TextColor3=u.Muted,TextTransparency=0.35,TextXAlignment=Enum.TextXAlignment.Center,ZIndex=53,Parent=card})
 tween(card,{GroupTransparency=0,Position=UDim2.fromScale(0.5,0.5)},0.5,Enum.EasingStyle.Quint)
 tween(scale,{Scale=fit},0.6,Enum.EasingStyle.Back)
 logo.Size=UDim2.fromOffset(150,85)
 tween(logo,{ImageTransparency=0,Size=UDim2.fromOffset(200,113)},0.75,Enum.EasingStyle.Back)
 -- real loading work
 local steps=ac.LoadingSteps or{'Preparing interface','Loading images','Loading icons','Almost there'}
 local assets={}
 local function add(id)
  if type(id)=='string'and id~=''and not table.find(assets,id)then table.insert(assets,id)end
 end
 pcall(function()add(self._logo.Image)end)
 if h.BackdropEnabled~=false and h.BackdropId then add('rbxassetid://'..tostring(h.BackdropId))end
 local loaded,total=0,#assets
 local preDone,iconsDone=total==0,false
 task.spawn(function()pcall(getIconPack)iconsDone=true end)
 if total>0 then
  task.spawn(function()
   pcall(function()game:GetService('ContentProvider'):PreloadAsync(assets,function()loaded=loaded+1 end)end)
   preDone=true
  end)
 end
 local cur=0
 local function setStep(txt)
  if not card.Parent then return end
  tween(stepLbl,{TextTransparency=1},0.1)
  task.delay(0.1,function()
   if card.Parent then stepLbl.Text=txt tween(stepLbl,{TextTransparency=0},0.15)end
  end)
 end
 local proceeded=false
 local function proceed()
  if proceeded then return end
  proceeded=true
  if layer.Parent then layer:Destroy()end
  afterLoad(self,ac)
 end
 local function finish()
  if self._destroyed or not card.Parent then
   layer:Destroy()
   return
  end
  pct.Text='100%'
  stepLbl.Text='Ready'
  tween(fill,{Size=UDim2.fromScale(1,1)},0.25,Enum.EasingStyle.Quint)
  pcall(i.burst,card,u.Accent,22)
  task.delay(0.55,function()
   if self._destroyed or not card.Parent then layer:Destroy()return end
   tween(scale,{Scale=fit*1.06},0.4,Enum.EasingStyle.Quint)
   tween(card,{GroupTransparency=1,Position=UDim2.new(0.5,0,0.5,-16)},0.4,Enum.EasingStyle.Quint)
   tween(dim,{BackgroundTransparency=1},0.45)
   task.delay(0.46,proceed)
  end)
 end
 task.spawn(function()
  local okp,perr=pcall(function()
   local t0=os.clock()
   local prog=0
   while card.Parent and not self._destroyed do
    local el=os.clock()-t0
    local fl=total>0 and loaded/total or 1
    local target=0.06+0.5*math.min(el/dur,1)+0.3*fl+(iconsDone and 0.1 or 0)
    target=math.min(target,0.97)
    prog=prog+(target-prog)*0.18
    fill.Size=UDim2.fromScale(prog,1)
    pct.Text=math.floor(prog*100+0.5)..'%'
    local si=math.clamp(math.floor(prog*#steps)+1,1,#steps)
    if si~=cur then cur=si setStep(steps[si])end
    if(el>=dur and preDone and iconsDone)or el>=8 then break end
    task.wait(0.03)
   end
  end)
  if not okp then log('loader loop failed: '..tostring(perr))end
  local okf,ferr=pcall(finish)
  if not okf then log('loader finish failed: '..tostring(ferr))proceed()end
 end)
 task.delay(dur+10,proceed)
end
function aa:_showLoader(ac)
 local ok,err=pcall(i.runLoader,self,ac)
 if not ok then
  log('loader failed: '..tostring(err))
  pcall(function()h:Notify({Title='KodUI loader error',Content=tostring(err),Type='Error',Duration=10})end)
  pcall(function()local f=self.Gui:FindFirstChild('KodLoader')if f then f:Destroy()end end)
  task.defer(function()
   if not self._destroyed and not self._introDone then self:_playIntro()end
  end)
 end
end
function h:ShowLoader()
 local win=h.Windows[#h.Windows]
 if win then return pcall(i.runLoader,win,{})end
end
--KODUI_LOADER_END
function aa:_fitToScreen(ac)local ad=self.Gui.AbsoluteSize if ad
.X==0 or ad.Y==0 then return end local ae=self._baseSize or Vector2.new(self.
Root.Size.X.Offset,self.Root.Size.Y.Offset)local af=self._userScale or 1 local
ah,ai if x then local aj=math.min(ad.X,ad.Y)>=700 local ak=ad.Y>ad.X local al=
math.clamp(getTopbarHeight(),0,ad.Y*0.25)local am=ad.Y-al local an if self.
_userResized then ah=math.floor(ae.X)ai=math.floor(ae.Y)an=self._lockedFit or
self._fitScale or 1 else ah=math.floor(aj and ae.X or math.min(ae.X,i.
PHONE_LAYOUT.X))ai=math.floor(aj and ae.Y or math.min(ae.Y,i.PHONE_LAYOUT.Y))
local ao=ad.X*(ak and i.PHONE_FIT.PortraitX or(aj and i.PHONE_FIT.TabletX or i.
PHONE_FIT.LandscapeX))local ap=am*(ak and i.PHONE_FIT.PortraitY or i.PHONE_FIT.
LandscapeY)an=math.min(ao/ah,ap/ai,1)*af end an=math.min(an,(ad.X-16)/ah,(am-16)
/ai)self._fitScale=math.max(an,0.45)self._restCenter=UDim2.new(0.5,0,0.5,math.
floor(al/2))if self._introDone and not self._userMoved and self.Root.Position~=
self._restCenter then self.Root.Position=self._restCenter end else local aj=24
local ak,al=ad.X-aj*2,ad.Y-aj*2 ah=math.min(ae.X,ak/af)ai=math.min(ae.Y,al/af)ah
=math.floor(math.max(ah,math.min(i.COMPACT_MIN.X,ae.X)))ai=math.floor(math.max(
ai,math.min(i.COMPACT_MIN.Y,ae.Y)))local am=math.min(ak/ah,al/ai)self._fitScale=
math.max(math.min(af,am),0.5)local an=self.Root local ao=an.AnchorPoint.X==0.5
and an.Position.X.Scale==0.5 if ao then ah-=(math.floor(ad.X)-ah)%2 ai-=(math.
floor(ad.Y)-ai)%2 else ah-=ah%2 ai-=ai%2 end end local aj=self.Root.Size if aj.X
.Offset~=ah or aj.Y.Offset~=ai then self.Root.Size=UDim2.fromOffset(ah,ai)end
self._autoCompact=ah<(x and i.PHONE_LAYOUT.X or i.COMPACT_WIDTH)self:
_setCompact(self._autoCompact or self._sidebarCollapsed==true)if self._introDone
and self.Open then if ac then self.Scale.Scale=self._fitScale else tween(self.
Scale,{Scale=self._fitScale},0.2)end end end i.SIDEBAR_TWEEN=0.3 function aa:
_layoutTabButton(ac,ad,ae)local af=self._compact==true ac._button.Size=UDim2.
new(1,0,0,i.TAB_HEIGHT)if ac._icon then local ah=math.floor(ac._icon.Size.X.
Offset/2)local ai=af and UDim2.new(0.5,-ah,0.5,0)or UDim2.new(0,12,0.5,0)ac.
_icon.AnchorPoint=Vector2.new(0,0.5)if ad then tween(ac._icon,{Position=ai},i.
SIDEBAR_TWEEN,Enum.EasingStyle.Quint)else ac._icon.Position=ai end end if ae
then return end ac._label.Visible=not af if ac._initial then ac._initial.Visible
=af and not ac._icon end if ac._badge then ac._badge.Visible=not af and ac.
_badgeText~=nil ac:_fitBadge()end if ac._lockIcon then ac._lockIcon.Visible=ac.
_locked==true and not af end end function aa:_fadeItem(ac,ad,ae)if not ac then
return end self._fadeBase=self._fadeBase or setmetatable({},{__mode='k'})local
af=self._fadeBase local ah={}local function add(ai,aj)local ak=af[ai]local al=ak
and ak[aj]if al==nil then al=ai[aj]if type(al)~='number'or al>=1 then return end
ak=ak or{}ak[aj]=al af[ai]=ak end table.insert(ah,{ai,aj,al})end local function 
scan(ai)if ai:IsA('TextLabel')or ai:IsA('TextButton')or ai:IsA('TextBox')then
add(ai,'TextTransparency')elseif ai:IsA('ImageLabel')or ai:IsA('ImageButton')
then add(ai,'ImageTransparency')end if ai:IsA('UIStroke')then add(ai,
'Transparency')elseif ai:IsA('GuiObject')then add(ai,'BackgroundTransparency')
end end scan(ac)for ai,aj in ipairs(ac:GetDescendants())do scan(aj)end if ad
then ac.Visible=true for ai,aj in ipairs(ah)do aj[1][aj[2] ]=1 end task.delay(
0.08,function()if self._compactGeneration~=ae or self._destroyed then return end
for ai,aj in ipairs(ah)do tween(aj[1],{[aj[2] ]=aj[3]},0.22)end end)else for ai,
aj in ipairs(ah)do tween(aj[1],{[aj[2] ]=1},0.12)end end end function aa:
_restoreFades()for ac,ad in pairs(self._fadeBase or{})do for ae,af in pairs(ad)
do ac[ae]=af end end self._fadeBase=nil end function aa:_sidebarTextItems(ac)
local ad={self._titleLabel,self._subtitleLabel,self._profileName,self._hintLabel
}if not x then table.insert(ad,self._keyChip)end if self._searchFrame then table
.insert(ad,self._searchFrame)end for ae,af in ipairs(self.Tabs)do table.insert(
ad,af._label)if af._badge and af._badgeText~=nil then table.insert(ad,af._badge)
end if af._lockIcon and af._locked then table.insert(ad,af._lockIcon)end end
return ad end function aa:_setCompact(ac,ad)ac=ac==true if self._compact==ac
then return end self._compact=ac ad=ad==true and not instantUI()self.
_compactGeneration=(self._compactGeneration or 0)+1 local ae=self.
_compactGeneration if self._sidebarIcon then local af=ac and 180 or 0 if ad then
tween(self._sidebarIcon,{Rotation=af},i.SIDEBAR_TWEEN,Enum.EasingStyle.Quint)
else self._sidebarIcon.Rotation=af end end local af=ac and i.COMPACT_SIDEBAR or
self._sidebarWidth local ah=UDim2.new(0,af-8,1,-16)local ai=UDim2.fromOffset(af+
2,0)local aj=UDim2.new(1,-(af+2),1,0)local ak=ac and 66 or self._listTop local
al=UDim2.fromOffset(0,ak)local am=UDim2.new(1,0,1,-(ak+(self._listBottom or 66))
)local an=math.floor(self._logo.Size.X.Offset/2)local ao=math.floor(self._avatar
.Size.X.Offset/2)local ap=ac and UDim2.new(0.5,-an,0,15)or UDim2.fromOffset(6,6)local aq=ac and UDim2.new(0.5,-ao,0.5,0)or UDim2.new(0,8,0.5,0)self._logo.
AnchorPoint=Vector2.zero self._avatar.AnchorPoint=Vector2.new(0,0.5)local 
function placeLists(ar)ar.Position=al ar.Size=am end local function finish()if
self._compactGeneration~=ae or self._destroyed then return end self._sidebar.
ClipsDescendants=false self._sidebar.Size=ah self.Content.Position=ai self.
Content.Size=aj self._logo.Position=ap self._avatar.Position=aq placeLists(self.
TabList)if self._searchResults then placeLists(self._searchResults)end self.
_titleLabel.Visible=not ac self._subtitleLabel.Visible=not ac if self.
_searchFrame then self._searchFrame.Visible=not ac end self._profileName.Visible
=not ac self._keyChip.Visible=not ac and not x self._hintLabel.Visible=not ac if
self._enforceParts then self:_enforceParts()end for ar,as in ipairs(self.Tabs)do
self:_layoutTabButton(as)end for ar,as in ipairs(self._sections or{})do as:
_applyCompact(ac)if as._header then as._header.Size=UDim2.new(1,0,0,38)as.
_header.ClipsDescendants=false end end self:_restoreFades()local ar=self.
CurrentTab if ar and self._introDone and ar._button.Visible then self:
_placeIndicator(ar)end end if ac and self._searchFrame and self._searchBox.Text
~=''then self._searchBox.Text=''end if not ad then finish()return end local ar=
Enum.EasingStyle.Quint local as=i.SIDEBAR_TWEEN self._sidebar.ClipsDescendants=
true tween(self._sidebar,{Size=ah},as,ar)tween(self.Content,{Position=ai,Size=aj
},as,ar)tween(self._logo,{Position=ap},as,ar)tween(self._avatar,{Position=aq},as
,ar)tween(self.TabList,{Position=al,Size=am},as,ar)if self._searchResults then
placeLists(self._searchResults)end if ac then for at,au in ipairs(self:
_sidebarTextItems())do if au.Visible then self:_fadeItem(au,false,ae)end end for
at,au in ipairs(self.Tabs)do self:_layoutTabButton(au,true,true)end for at,au in
ipairs(self._sections or{})do if au._header and au._header.Visible then au.
_header.ClipsDescendants=true self:_fadeItem(au._header,false,ae)tween(au.
_header,{Size=UDim2.new(1,0,0,0)},as,ar)end end else self._titleLabel.Visible=
true self._subtitleLabel.Visible=true self._profileName.Visible=true self.
_hintLabel.Visible=true self._keyChip.Visible=not x if self._searchFrame then
self._searchFrame.Visible=true end if self._enforceParts then self:
_enforceParts()end for at,au in ipairs(self.Tabs)do self:_layoutTabButton(au,
true)end for at,au in ipairs(self:_sidebarTextItems())do if au.Visible then self
:_fadeItem(au,true,ae)end end for at,au in ipairs(self._sections or{})do au:
_applyCompact(false)local av=au._header if av then av.ClipsDescendants=true av.
Size=UDim2.new(1,0,0,0)self:_fadeItem(av,true,ae)tween(av,{Size=UDim2.new(1,0,0,
38)},as,ar)end end end task.delay(as+0.04,finish)end function aa:_clampToScreen(
)if not self.KeepOnScreen then return end local ac=self.Gui.AbsoluteSize local
ad=self.Root local ae=ad.AbsoluteSize/2 local af=ad.AbsolutePosition+ae-self.Gui
.AbsolutePosition local ah=Vector2.new(math.clamp(af.X,math.min(ae.X,ac.X/2),
math.max(ac.X-ae.X,ac.X/2)),math.clamp(af.Y,math.min(ae.Y,ac.Y/2),math.max(ac.Y-
ae.Y,ac.Y/2)))if(ah-af).Magnitude>0.5 then tween(ad,{Position=UDim2.fromOffset(
math.floor(ah.X+0.5),math.floor(ah.Y+0.5))},0.25,Enum.EasingStyle.Quint)end end
function aa:_createOpenButton(ac)local ad=self.Gui local ae=create('TextButton',
{AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,6),Size=UDim2.
fromOffset(0,34),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=u.Background:Lerp(u.Accent,0.14),BorderSizePixel=0,Text='',AutoButtonColor=false,ZIndex=30,Parent=ad})
addCorner(ae,UDim.new(1,0))  addStroke(ae,u.Stroke)addPadding(ae,12,16)i.bindPress(ae)i.buttonFx(ae)
ae.MouseEnter:Connect(function()if x or instantUI()then return end tween(ae,{BackgroundColor3=u.Surface2:Lerp(u.Accent,0.22)},0.2)end)
ae.MouseLeave:Connect(function()tween(ae,{BackgroundColor3=u.Background:Lerp(u.Accent,0.14)},0.25)end)
ae.MouseButton1Click:Connect(function()i.burst(ae,u.Accent,14,true)end)
task.defer(function()
if instantUI()or not ae.Parent then return end
i.pop(ae,0.6,0.6)
local logo=ae:FindFirstChildOfClass('ImageLabel')
if logo then
ae.MouseEnter:Connect(function()if instantUI()then return end tween(logo,{Rotation=360},0.7,Enum.EasingStyle.Back)task.delay(0.7,function()logo.Rotation=0 end)end)
ae.MouseButton1Click:Connect(function()i.pop(logo,0.5,0.45)end)
end
end)  local af=
create('ImageLabel',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,0,0.5,0
),Size=UDim2.fromOffset(22,22),BackgroundTransparency=1,ImageColor3=logoColor(ac
.Icon),ScaleType=Enum.ScaleType.Fit,ZIndex=31,Parent=ae})setLogo(af,ac.Icon)
local ah=createLabel({Position=UDim2.fromOffset(30,0),Size=UDim2.new(0,0,1,0),
AutomaticSize=Enum.AutomaticSize.X,Text=ac.Title or i.LIB_NAME,TextSize=13,
TextTruncate=Enum.TextTruncate.None,ZIndex=31,Parent=ae})self.OpenButton=ae pcall(i.themeOpenButton,self,ae,af,ah)pcall(i.openButtonPlus,self,ae,af) local ai local function placePill()if ai and ae.Position~=ai then return end
local aj=getTopbarInset()if aj and aj.Min.X>0 and aj.Height>=30 then local ak=aj
.Height>=50 local al=ak and 44 or 32 local am=ak and(aj.Max.Y-24)or(aj.Min.Y+aj.
Height/2)ae.AnchorPoint=Vector2.new(0,0.5)ae.Size=UDim2.fromOffset(0,al)af.Size=
UDim2.fromOffset(ak and 26 or 22,ak and 26 or 22)ah.Position=UDim2.fromOffset(ak
and 34 or 30,0)ah.TextSize=math.floor((ak and 15 or 13)*h.TextScale+0.5)ai=UDim2
.fromOffset(aj.Min.X+10,am)else ae.AnchorPoint=Vector2.new(0.5,0)ai=UDim2.new(
0.5,0,0,6)end ae.Position=ai end placePill()self._resetOpenPos=function()ai=nil placePill()end pcall(function()table.insert(self._connections,c:GetPropertyChangedSignal('TopbarInset'):Connect(placePill))end)
self:_makeDraggable(ae,function()self:Toggle()end)table.insert(self._overlays,ae
)end function aa:_makeDraggable(ac,ad)local ae=self.Gui local af,ah=false,false
local ai,aj=Vector2.zero,Vector2.zero ac.InputBegan:Connect(function(ak)if
isPress(ak)then af,ah=true,false aj=getMousePosition()ai=aj-ac.AbsolutePosition
end end)table.insert(self._connections,b.InputChanged:Connect(function(ak)if not af or not isMove(ak)then return end if self._floatLocked and ac:GetAttribute('KodUILockable')then return end local al=getMousePosition()if(al-aj).Magnitude>4 then ah=true end if not ah then return end local am=al-ai-ae.
AbsolutePosition ac.AnchorPoint=Vector2.new(0,0)ac.Position=UDim2.fromOffset(
math.floor(math.clamp(am.X,0,math.max(ae.AbsoluteSize.X-ac.AbsoluteSize.X,0))+
0.5),math.floor(math.clamp(am.Y,0,math.max(ae.AbsoluteSize.Y-ac.AbsoluteSize.Y,0
))+0.5))end))table.insert(self._connections,b.InputEnded:Connect(function(ak)if
af and isPress(ak)then af=false if not ah and ad then ad()end end end))end
function aa:_enableResize(ac)local ad=self.MaxSize or Vector2.new(math.huge,math
.huge)if x then ac=Vector2.new(math.min(ac.X,360),math.min(ac.Y,240))end local
ae=create('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(1,4,1,4),
Size=x and UDim2.fromOffset(48,48)or UDim2.fromOffset(32,32),
BackgroundTransparency=1,Active=true,ZIndex=20,Parent=self.Root})self._grip=ae
local af=create('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.
new(0.5,-16,0.5,-16),Size=UDim2.fromOffset(96,96),BackgroundTransparency=1,Image
=v.ResizeGrip,ImageColor3=u.Accent,ImageTransparency=0.8,ZIndex=20,Parent=ae})
local ah=false local ai=self.Root.Size local aj=Vector2.zero local ak ae.
InputBegan:Connect(function(al)if isPress(al)then ah=true ai=self.Root.Size aj=
getMousePosition()tween(af,{ImageTransparency=0.35},0.1)end end)ae.MouseEnter:
Connect(function()if x then return end if not ah then tween(af,{
ImageTransparency=0.35},0.1)end end)ae.MouseLeave:Connect(function()if not ah
then tween(af,{ImageTransparency=0.8},0.17)end end)table.insert(self.
_connections,b.InputEnded:Connect(function(al)if ah and isPress(al)then ah=false
tween(af,{ImageTransparency=0.8},0.17)if ak then self.Root.Size=UDim2.
fromOffset(ak.X,ak.Y)self._baseSize=ak ak=nil self._userResized=true self.
_lockedFit=self._fitScale end self:_fitToScreen()self:_clampToScreen()end end))
table.insert(self._frameSteps,function(al)if not ah then return end local am=(
getMousePosition()-aj)/self.Scale.Scale ak=Vector2.new(math.clamp(ai.X.Offset+am
.X*2,ac.X,ad.X),math.clamp(ai.Y.Offset+am.Y*2,ac.Y,ad.Y))local an=Vector2.new(
self.Root.Size.X.Offset,self.Root.Size.Y.Offset)local ao=1-math.exp(-al*35)local
ap=an:Lerp(ak,ao)ap=Vector2.new(math.floor(ap.X+0.5),math.floor(ap.Y+0.5))if ap
~=an then self.Root.Size=UDim2.fromOffset(ap.X,ap.Y)end end)end local function 
sanitizeConfigName(ac)ac=tostring(ac or''):gsub('[%c/\\:%*%?"<>|]',''):gsub(
'%.%.+','.'):gsub('^[%s%.]+',''):gsub('[%s%.]+$','')if ac==''then return nil end
return ac end local function configPath(ac,ad)local ae=sanitizeConfigName(ad)if
not ae then return nil,'invalid config name'end return ac.ConfigFolder..'/'..ae
..'.json',ae end local function hasFileApi()return type(writefile)=='function'
and type(readfile)=='function'and type(isfile)=='function'end local function 
ensureFolder(ac)if type(isfolder)~='function'or type(makefolder)~='function'then
return end local ad=''for ae in string.gmatch(ac,'[^/]+')do ad=ad==''and ae or(
ad..'/'..ae)if not isfolder(ad)then makefolder(ad)end end end local function 
serializeElement(ac)local ad=ac._type local ae=ac:Get()if ad=='Keybind'then
return{Type=ad,Value=ae and ae.Name or nil}elseif ad=='ColorPicker'then return{
Type=ad,Value={ae.R,ae.G,ae.B}}end return{Type=ad,Value=ae}end local function 
applySavedValue(ac,ad,ae)local af=ac._type local ah=ad.Value if af=='Keybind'
then ac:Set(toKeyCode(ah),ae)elseif af=='ColorPicker'then if type(ah)=='table'
then ac:Set(Color3.new(ah[1],ah[2],ah[3]),ae)end elseif af=='Dropdown'then ac:
Set(ah,ae)elseif ah~=nil then ac:Set(ah,ae)end end function aa:SaveConfig(ac)if
not hasFileApi()then return false,'file API unavailable'end local ad,ae=
configPath(self,ac or self.ConfigName)if not ad then return false,ae end local
af={}for ah,ai in pairs(self.Flags)do if ai._type and type(ai.Get)=='function'
then af[ah]=serializeElement(ai)end end for ah,ai in pairs(self._loadedConfig or {})do if af[ah]==nil then af[ah]=ai end end local okf,fst=pcall(self._floatingState,self)if okf and fst then af.__floating=fst end local ah,ai=pcall(function() ensureFolder(self.ConfigFolder)writefile(ad,e:JSONEncode(af))end)if ah then self
.ConfigName=ae end return ah,ai end function aa:LoadConfig(ac,ad)if not
hasFileApi()then return false,'file API unavailable'end local ae,af=configPath(
self,ac or self.ConfigName)if not ae then return false,af end if not isfile(ae)
then return false,'no config named '..af end local ah,ai=pcall(function()return
e:JSONDecode(readfile(ae))end)if not ah or type(ai)~='table'then return false,
'config is not valid JSON'end local aj=self._autoSaveEnabled self.
_autoSaveEnabled=false for ak,al in pairs(ai)do local am=self.Flags[ak]if am and
type(am.Set)=='function'and type(al)=='table'and al.Type==am._type then local an
,ao=pcall(applySavedValue,am,al,ad==true)if not an then log(
'could not load flag '..tostring(ak)..': '..tostring(ao))end end end self._autoSaveEnabled=aj self._autoSaveReady=true self.ConfigName=af self._loadedConfig=ai self:_queueDependencies()task.defer(function()if not self._destroyed then pcall(self._restoreFloating,self)end end)return true end function aa:
_applyLateConfig(ac,ad)local ae=self._loadedConfig local af=ae and ae[ad]if
type(af)~='table'or af.Type~=ac._type or type(ac.Set)~='function'then return end
local ah=self._autoSaveEnabled self._autoSaveEnabled=false local ai,aj=pcall(
applySavedValue,ac,af,false)self._autoSaveEnabled=ah if not ai then log(
'could not load flag '..tostring(ad)..': '..tostring(aj))end end function aa:
DeleteConfig(ac)if not hasFileApi()or type(delfile)~='function'then return false
,'file API unavailable'end local ad,ae=configPath(self,ac)if not ad then return
false,ae end if not isfile(ad)then return false,'no config named '..ae end
return pcall(delfile,ad)end function aa:ListConfigs()local ac={}if type(
listfiles)~='function'or type(isfolder)~='function'or not isfolder(self.
ConfigFolder)then return ac end local ad,ae=pcall(listfiles,self.ConfigFolder)if
not ad or type(ae)~='table'then return ac end for af,ah in ipairs(ae)do local ai
=ah:match('([^/\\]+)%.json$')if ai then table.insert(ac,ai)end end table.sort(ac
)return ac end function aa:ExportConfig()local ac={}for ad,ae in pairs(self.
Flags)do if ae._type and type(ae.Get)=='function'then ac[ad]=serializeElement(ae
)end end for ad,ae in pairs(self._loadedConfig or{})do if ac[ad]==nil then ac[ad
]=ae end end local ad,ae=pcall(function()return e:JSONEncode(ac)end)return ad
and ae or nil end function aa:ImportConfig(ac)local ad,ae=pcall(function()return
e:JSONDecode(ac)end)if not ad or type(ae)~='table'then return false,
'that is not a valid config'end local af=0 for ah,ai in pairs(ae)do local aj=
self.Flags[ah]if aj and type(aj.Set)=='function'and type(ai)=='table'and ai.Type
==aj._type then if pcall(applySavedValue,aj,ai,false)then af+=1 end end end self
._loadedConfig=ae if af==0 then return false,
'nothing in that config matches this script'end return true,af end function aa:
ResetConfig()local ac=0 for ad,ae in pairs(self.Flags)do if ae._defaultValue~=
nil and type(ae.Set)=='function'then local af=ae._defaultValue if type(af)==
'table'then af=table.clone(af)end if pcall(ae.Set,ae,af)then ac+=1 end end end
return ac end function i.scaleFloating(fr,v)
 local function sz(inst,key,x0,y0)
  local b=inst:GetAttribute(key)
  if not b then b=Vector2.new(x0,y0)inst:SetAttribute(key,b)end
  return b
 end
 if fr:IsA('GuiObject')then
  local b=sz(fr,'KBS',0,fr.Size.Y.Offset)
  fr.Size=UDim2.new(fr.Size.X.Scale,0,0,math.floor(b.Y*v+0.5))
 end
 for _,d in ipairs(fr:GetDescendants())do
  if d:IsA('TextLabel')or d:IsA('TextButton')then
   local b=d:GetAttribute('KBT')
   if not b then b=d.TextSize d:SetAttribute('KBT',b)end
   d.TextSize=math.max(8,math.floor(b*v+0.5))
  end
  if(d:IsA('ImageLabel')or d:IsA('Frame')or d:IsA('TextButton'))and d.Size.X.Scale==0 and d.Size.X.Offset>0 and d.Size.Y.Scale==0 and d.Size.Y.Offset>0 then
   local b=sz(d,'KBS',d.Size.X.Offset,d.Size.Y.Offset)
   d.Size=UDim2.fromOffset(math.floor(b.X*v+0.5),math.floor(b.Y*v+0.5))
  end
  if d:IsA('UIPadding')then
   local function pv(key,cur)
    local b=d:GetAttribute(key)
    if not b then b=cur d:SetAttribute(key,b)end
    return math.floor(b*v+0.5)
   end
   d.PaddingLeft=UDim.new(0,pv('KBPL',d.PaddingLeft.Offset))
   d.PaddingRight=UDim.new(0,pv('KBPR',d.PaddingRight.Offset))
   d.PaddingTop=UDim.new(0,pv('KBPT',d.PaddingTop.Offset))
   d.PaddingBottom=UDim.new(0,pv('KBPB',d.PaddingBottom.Offset))
  end
  if d:IsA('UISizeConstraint')then
   local b=d:GetAttribute('KBC')
   if not b then b=d.MaxSize.X d:SetAttribute('KBC',b)end
   d.MaxSize=Vector2.new(b*v,d.MaxSize.Y)
  end
 end
end
function aa:_applyFloatStyle(fr,isOpen)
 if not fr or not fr.Parent then return end
 local v=self._floatScale or 1
 if not isOpen and(v~=1 or fr:GetAttribute('KBS'))then pcall(i.scaleFloating,fr,v)end
 if not isOpen and self._floatHidden then
  if fr.Visible then fr:SetAttribute('KodUIWasVisible',true)end
  fr.Visible=false
 end
end
function aa:SetFloatingLocked(v)self._floatLocked=v==true end
function aa:IsFloatingLocked()return self._floatLocked==true end
function aa:SetFloatingScale(v)
 self._floatScale=math.clamp(tonumber(v)or 1,0.6,1.6)
 for _,f in ipairs(self._floating or{})do pcall(self._applyFloatStyle,self,f.Frame)end
  
end
function aa:SetFloatingVisible(v)
 self._floatHidden=v==false
 for _,f in ipairs(self._floating or{})do
  local fr=f.Frame
  if fr and fr.Parent then
   if self._floatHidden then
    if fr.Visible then fr:SetAttribute('KodUIWasVisible',true)end
    fr.Visible=false
   elseif fr:GetAttribute('KodUIWasVisible')then
    fr:SetAttribute('KodUIWasVisible',nil)
    fr.Visible=true
   end
  end
 end
end
function aa:ResetFloatingPositions()
 local n=0
 for _,f in ipairs(self._floating or{})do
  local fr=f.Frame
  if fr and fr.Parent then
   fr.AnchorPoint=Vector2.new(1,0.5)
   local goal=UDim2.new(1,-16,0.5,n*(x and 52 or 44))
   if instantUI()then fr.Position=goal else tween(fr,{Position=goal},0.4,Enum.EasingStyle.Quint)end
   n=n+1
  end
 end
 if self._resetOpenPos then pcall(self._resetOpenPos)end
 pcall(function()self:_autoSave()end)
 return n
end
function aa:ClearFloating()
 local list=table.clone(self._floating or{})
 local n=0
 for _,f in ipairs(list)do
  if f.Pinned then
   if type(f.OnClose)=='function'then pcall(f.OnClose)end
   f:Destroy()
   n=n+1
  end
 end
 pcall(function()self:_autoSave()end)
 return n
end
function aa:SetAutoSave(ac)self._autoSaveEnabled=ac==true pcall(i.savePrefs,self)end
function aa:SetAutoLoad(ac)self._autoLoad=ac==true pcall(i.savePrefs,self)end
function i.prefsPath(win)return tostring(win.ConfigFolder)..'/KodUIPrefs.dat'end
function i.loadPrefs(win)
 if not hasFileApi()then return end
 local path=i.prefsPath(win)
 local okf,exists=pcall(isfile,path)
 if not okf or not exists then return end
 local ok,d=pcall(function()return e:JSONDecode(readfile(path))end)
 if ok and type(d)=='table'then
  if d.AutoLoad~=nil then win._autoLoad=d.AutoLoad==true end
  if d.AutoSave~=nil then win._autoSaveEnabled=d.AutoSave==true end
 end
end
function i.savePrefs(win)
 if not hasFileApi()or not win.ConfigFolder then return end
 pcall(function()ensureFolder(win.ConfigFolder)writefile(i.prefsPath(win),e:JSONEncode({AutoLoad=win._autoLoad==true,AutoSave=win._autoSaveEnabled==true}))end)
end
function i.placeFloating(frame,pos)
 if not frame or type(pos)~='table'then return end
 frame.AnchorPoint=Vector2.new(0.5,0.5)
 frame.Position=UDim2.fromScale(math.clamp(tonumber(pos[1])or 0.5,0,1),math.clamp(tonumber(pos[2])or 0.5,0,1))
end
function aa:_floatingState()
 local gui=self.Gui
 local saved=self._loadedConfig and self._loadedConfig.__floating
 local out={Pos={},Pins={}}
 if type(saved)=='table'then
  for k,v in pairs(saved.Pos or{})do out.Pos[k]=v end
  for _,k in ipairs(saved.Pins or{})do if not(self._unpinned and self._unpinned[k])then table.insert(out.Pins,k)end end
 end
 if gui and self._floating then
  local sz=gui.AbsoluteSize
  if sz.X>0 and sz.Y>0 then
   for _,f in ipairs(self._floating)do
    local fr=f.Frame
    if fr and fr.Parent and f.Key then
     local c=fr.AbsolutePosition-gui.AbsolutePosition+fr.AbsoluteSize/2
     out.Pos[f.Key]={math.clamp(c.X/sz.X,0,1),math.clamp(c.Y/sz.Y,0,1)}
     if f.Pinned and not table.find(out.Pins,f.Key)then table.insert(out.Pins,f.Key)end
    end
   end
  end
 end
 for k in pairs(self._unpinned or{})do
  out.Pos[k]=nil
  local idx=table.find(out.Pins,k)
  if idx then table.remove(out.Pins,idx)end
 end
 return out
end
function aa:_restoreFloating()
 local fs=self._loadedConfig and self._loadedConfig.__floating
 if type(fs)~='table'then return end
 self._restoredPins=self._restoredPins or{}
 for _,f in ipairs(self._floating or{})do
  local pos=fs.Pos and fs.Pos[f.Key]
  if pos and f.Frame then i.placeFloating(f.Frame,pos)end
 end
 for _,key in ipairs(fs.Pins or{})do
  local entry=self._pinnable and self._pinnable[key]
  if entry and not self._restoredPins[key]then
   self._restoredPins[key]=true
   pcall(entry.restore,fs.Pos and fs.Pos[key])
  end
 end
end
function aa:_autoSave()if not self._autoSaveEnabled or self._destroyed or not
self._autoSaveReady or self._autoSavePending then return end self.
_autoSavePending=true task.delay(0.5,function()self._autoSavePending=false if
not self._destroyed then self:SaveConfig(self.ConfigName)end end)end local 
function createEmptyState(ac,ad,ae)local af=create('Frame',{AnchorPoint=Vector2.
new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,-10),Size=UDim2.fromOffset(200,70),
BackgroundTransparency=1,Parent=ac})local ah=create('ImageLabel',{AnchorPoint=
Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,0),Size=UDim2.fromOffset(26,26),
BackgroundTransparency=1,ImageColor3=u.Muted,ImageTransparency=0.15,ScaleType=
Enum.ScaleType.Fit,Parent=af})setIcon(ah,ad)local ai=createLabel({Position=UDim2
.fromOffset(0,36),Size=UDim2.new(1,0,0,16),Text=ae,TextSize=13,FontFace=w.
Regular,TextColor3=u.Muted,TextXAlignment=Enum.TextXAlignment.Center,Parent=af})
return af,ai,ah end local function createStatTile(ac,ad,ae,af)local ah=create(
'Frame',{Size=UDim2.new(0.5,-4,0,62),BackgroundColor3=u.Surface2,BorderSizePixel
=0, LayoutOrder=ad,Parent=ac})styleCard(ah)i.hoverLift(ah,0.025)ah:SetAttribute(i.ATTR_NO_DRAG,true) if
ae then createIcon(ah,ae,u.Muted,UDim2.new(0,14,0,21))end createLabel({Position=
UDim2.fromOffset(ae and 36 or 14,12),Size=UDim2.new(1,-(ae and 50 or 28),0,16),
Text=af,TextSize=12,TextColor3=u.Muted,Parent=ah})return createLabel({Position=
UDim2.fromOffset(14,34),Size=UDim2.new(1,-28,0,18),Text='\u{2026}',TextSize=15,
Parent=ah})end local ac=setmetatable({},{__mode='k'})local function fadeInTree(
ad)local ae={}local function remember(af,ah)local ai=ac[af]if ai==nil then ai=af
[ah]ac[af]=ai end table.insert(ae,{af,ah,ai})end local function walk(af)for ah,
ai in ipairs(af:GetChildren())do if ai:IsA('TextLabel')or ai:IsA('TextButton')or
ai:IsA('TextBox')then remember(ai,'TextTransparency')elseif ai:IsA('ImageLabel')
or ai:IsA('ImageButton')then remember(ai,'ImageTransparency')elseif ai:IsA(
'UIStroke')then remember(ai,'Transparency')elseif ai:IsA('Frame')then remember(
ai,'BackgroundTransparency')end walk(ai)end end if ad:IsA('Frame')then remember(
ad,'BackgroundTransparency')end walk(ad)for af,ah in ipairs(ae)do ah[1][ah[2] ]=
1 tween(ah[1],{[ah[2] ]=ah[3]},0.28)end end i.fadeInTree=fadeInTree local function slideIn(ad,ae)ae=ae
or 0 ad.GroupTransparency=1 ad.Position=UDim2.fromOffset(0,ae+14)ad.Visible=true
tween(ad,{GroupTransparency=0,Position=UDim2.fromOffset(0,ae)},0.32,Enum.
EasingStyle.Quint)end local function createChangelogCard(ad,ae,af)local ah=
create('Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,
BackgroundColor3=u.Surface2,BorderSizePixel=0,LayoutOrder=ae,Parent=ad})ah:
SetAttribute(i.ATTR_NO_DRAG,true)styleCard(ah)addPadding(ah,14,14,12,14)create(
'UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,4),
Parent=ah})local ai=create('Frame',{Size=UDim2.new(1,0,0,18),
BackgroundTransparency=1,LayoutOrder=1,Parent=ah})createLabel({Size=UDim2.new(1,
-70,1,0),Text=af.Title or af.Version or'Update',TextSize=14,Parent=ai})if af.
Date or af.Tag then local aj=create('Frame',{AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,0,0.5,0),Size=UDim2.fromOffset(0,20),AutomaticSize=Enum.
AutomaticSize.X,BackgroundColor3=u.Surface,BorderSizePixel=0,Parent=ai})
addCorner(aj,UDim.new(0,5))addStroke(aj)addPadding(aj,8,8)createLabel({Size=
UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=tostring(af.Tag or af
.Date),TextSize=11,TextColor3=u.Muted,TextTruncate=Enum.TextTruncate.None,Parent
=aj})end local aj=af.Content or af.Body if type(af.Changes)=='table'then aj=
'\u{2022} '..table.concat(af.Changes,'\n\u{2022} ')end if aj then createLabel({
Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Text=tostring(aj),
TextSize=13,FontFace=w.Regular,TextColor3=u.Muted,TextWrapped=true,TextTruncate=
Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,LayoutOrder=2,
Parent=ah})end return ah end --KODUI_AI_BEGIN
function i.robloxJson(host,path)
 for _,dom in ipairs({'roblox.com','roproxy.com'}) do
  local body=i.tr.http('https://'..host..'.'..dom..path)
  if body then
   local ok,data=pcall(function() return e:JSONDecode(body) end)
   if ok and type(data)=='table' then return data end
  end
 end
 return nil
end
h.AvatarSpin=0.18
function i.playerViewport(hero,win,page)
 local ctl={}
 local vp=create('ViewportFrame',{Name='Avatar3D',Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Ambient=Color3.new(0.55+u.Accent.R*0.18,0.55+u.Accent.G*0.18,0.58+u.Accent.B*0.18),LightColor=Color3.fromRGB(255,250,240),LightDirection=Vector3.new(-0.6,-1,-0.5),ZIndex=2,Parent=hero})
 local world=Instance.new('WorldModel')
 world.Parent=vp
 local cam=Instance.new('Camera')
 cam.FieldOfView=38
 cam.Parent=vp
 vp.CurrentCamera=cam
 local function part(props)
  local p=Instance.new('Part')
  p.Anchored=true p.CanCollide=false p.CanTouch=false p.CastShadow=false p.TopSurface=Enum.SurfaceType.Smooth p.BottomSurface=Enum.SurfaceType.Smooth
  for k,v in pairs(props) do p[k]=v end
  p.Parent=world
  return p
 end
 local flat=CFrame.Angles(0,0,math.pi/2)
 local function disc(y,diam,thick,color,mat,tr)
  return part({Shape=Enum.PartType.Cylinder,Size=Vector3.new(thick,diam,diam),CFrame=CFrame.new(0,y,0)*flat,Color=color,Material=mat or Enum.Material.SmoothPlastic,Transparency=tr or 0})
 end
 local dark=Color3.fromRGB(24,24,32)
 disc(-0.35,9.4,0.5,Color3.fromRGB(16,16,22))
 disc(0,8.2,0.5,dark,Enum.Material.Metal)
 disc(0.27,6.8,0.1,Color3.fromRGB(40,40,54),Enum.Material.SmoothPlastic)
 local rim=disc(-0.1,8.5,0.12,u.Accent,Enum.Material.Neon)
 local rim2=disc(0.3,7.0,0.06,u.Accent,Enum.Material.Neon,0.5)
 local rim3=disc(0.31,4.6,0.04,u.Accent,Enum.Material.Neon,0.75)
 local beam=part({Shape=Enum.PartType.Cylinder,Size=Vector3.new(9,6.4,6.4),CFrame=CFrame.new(0,4.7,0)*flat,Color=u.Accent,Material=Enum.Material.Neon,Transparency=0.94})
 local runes={}
 for k=1,24 do runes[k]=part({Size=Vector3.new(0.16,0.06,0.55),Color=u.Accent,Material=Enum.Material.Neon,Transparency=0.4}) end
 local scan=part({Shape=Enum.PartType.Cylinder,Size=Vector3.new(0.05,6.4,6.4),CFrame=CFrame.new(0,1,0)*flat,Color=u.Accent,Material=Enum.Material.Neon,Transparency=0.6})
 local pulses={}
 for k=1,3 do pulses[k]=disc(0.32,6,0.03,u.Accent,Enum.Material.Neon,1) end
 local orbs={}
 for k=1,6 do orbs[k]=part({Shape=Enum.PartType.Ball,Size=Vector3.new(0.38,0.38,0.38),Color=u.Accent,Material=Enum.Material.Neon}) end
 local sparks={}
 for k=1,16 do
  sparks[k]={part=part({Shape=Enum.PartType.Ball,Size=Vector3.new(0.14,0.14,0.14),Color=Color3.new(1,1,1),Material=Enum.Material.Neon}),a=math.random()*6.28,r=0.6+math.random()*3,s=0.5+math.random()*0.9,o=math.random()}
 end
 local model
 local center=Vector3.new(0,3,0)
 local radius=11
 local height=5.5
 local track
 local emotes={Idle='507766666',Wave='507770239',Dance='507771019',Cheer='507770677'}
 function ctl.Play(name)
  if not model then return end
  local hum=model:FindFirstChildOfClass('Humanoid')
  if not hum or hum.RigType~=Enum.HumanoidRigType.R15 then return end
  local animator=hum:FindFirstChildOfClass('Animator') or Instance.new('Animator',hum)
  pcall(function()
   local anim=Instance.new('Animation')
   anim.AnimationId='rbxassetid://'..(emotes[name] or emotes.Idle)
   if track then track:Stop(0.2) end
   track=animator:LoadAnimation(anim)
   track.Looped=true
   track:Play(0.2)
  end)
 end
 local function load()
  if model then model:Destroy() model=nil track=nil end
  local m
  local ch=g.Character
  if ch then
   local prev=ch.Archivable
   ch.Archivable=true
   local ok,c=pcall(function() return ch:Clone() end)
   ch.Archivable=prev
   if ok then m=c end
  end
  if not m then
   local ok,c=pcall(function() return f:CreateHumanoidModelFromUserId(g.UserId) end)
   if ok then m=c end
  end
  if not m or not vp.Parent then return end
  for _,d2 in ipairs(m:GetDescendants()) do
   if d2:IsA('LuaSourceContainer') or d2:IsA('Tool') or d2:IsA('Sound') then d2:Destroy() end
  end
  local hum=m:FindFirstChildOfClass('Humanoid')
  if hum then hum.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None end
  local root=m:FindFirstChild('HumanoidRootPart')
  if root then root.Anchored=true end
  m.Parent=world
  local cf,size=m:GetBoundingBox()
  m:PivotTo(m:GetPivot()+Vector3.new(-cf.X,0.32-(cf.Y-size.Y/2),-cf.Z))
  height=size.Y
  center=Vector3.new(0,0.32+size.Y*0.5,0)
  radius=math.max(size.Y*2.1+3,12)
  model=m
  ctl.Play('Idle')
 end
 task.spawn(load)
 ctl.Reload=function() task.spawn(load) end
 local con1=g.CharacterAdded:Connect(function()
  task.delay(1.2,function() if vp.Parent then ctl.Reload() end end)
 end)
 -- drag to rotate (resumes auto spin after a pause)
 local dragging,lastX=false,0
 local manual,idleSince=0,0
 local zoom=1
 hero.InputBegan:Connect(function(inp)
  if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then
   dragging=true lastX=inp.Position.X
  end
 end)
 hero.InputChanged:Connect(function(inp)
  if inp.UserInputType==Enum.UserInputType.MouseWheel then
   zoom=math.clamp(zoom-inp.Position.Z*0.07,0.55,1.35)
   idleSince=os.clock()
  end
  if dragging and (inp.UserInputType==Enum.UserInputType.MouseMovement or inp.UserInputType==Enum.UserInputType.Touch) then
   manual=manual-(inp.Position.X-lastX)*0.012
   lastX=inp.Position.X
   idleSince=os.clock()
  end
 end)
 hero.InputEnded:Connect(function(inp)
  if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then
   dragging=false idleSince=os.clock()
  end
 end)
 local t0=os.clock()
 local ang=0
 local last=os.clock()
 local con2
 con2=d.RenderStepped:Connect(function()
  if not vp.Parent then
   con1:Disconnect()
   con2:Disconnect()
   return
  end
  local now=os.clock()
  local dt=math.min(now-last,0.1)
  last=now
  if not (win.Open and not win.Minimized and page.Visible) then return end
  local t=now-t0
  if not dragging and now-idleSince>1.5 then ang=ang+dt*(h.AvatarSpin or 0.18) end
  local a2=ang+manual
  local rr=(radius+math.sin(t*0.4)*0.6)*zoom
  cam.FieldOfView=38+math.sin(t*0.5)*1.6
  cam.CFrame=CFrame.lookAt(center+Vector3.new(math.sin(a2)*rr,height*0.16+math.sin(t*0.5)*0.35,math.cos(a2)*rr),center)
  for k,rp in ipairs(runes) do
   local a3=t*0.25+k*(math.pi*2/#runes)
   rp.CFrame=CFrame.new(math.cos(a3)*3.55,0.33,math.sin(a3)*3.55)*CFrame.Angles(0,-a3,0)
   rp.Transparency=0.15+0.7*(0.5+0.5*math.sin(t*3+k*0.7))
  end
  scan.CFrame=CFrame.new(0,0.4+(0.5+0.5*math.sin(t*0.9))*height,0)*flat
  scan.Transparency=0.4+0.5*(1-math.abs(math.sin(t*0.9)))
  local pl=0.5+0.5*math.sin(t*2)
  rim.Transparency=0.05+0.2*pl
  rim2.Transparency=0.45+0.25*(1-pl)
  rim3.Transparency=0.7+0.2*pl
  beam.Transparency=0.93+0.04*pl
  for k,pp in ipairs(pulses) do
   local ph=((t*0.5)+k/3)%1
   local dia=2+ph*6.2
   pp.Size=Vector3.new(0.03,dia,dia)
   pp.Transparency=0.35+ph*0.65
  end
  for k,o in ipairs(orbs) do
   local b=t*0.9+k*(math.pi*2/#orbs)
   o.Position=Vector3.new(math.cos(b)*3.7,0.9+k*0.7+math.sin(t*1.6+k)*0.3,math.sin(b)*3.7)
  end
  for _,sp in ipairs(sparks) do
   local ph=(t*sp.s*0.25+sp.o)%1
   sp.part.Position=Vector3.new(math.cos(sp.a+t*0.4)*sp.r,0.4+ph*height*1.1,math.sin(sp.a+t*0.4)*sp.r)
   sp.part.Transparency=ph*ph
  end
 end)
 ctl.Emotes={'Idle','Wave','Dance','Cheer'}
 return ctl
end
function aa:_buildPlayerTab(tab)
 local win=self
 local list=tab.List
 local H=x and 236 or 268
 local hero=create('Frame',{Name='Hero',Size=UDim2.new(1,0,0,H),BackgroundColor3=u.Surface2,BorderSizePixel=0,ClipsDescendants=true,LayoutOrder=1,Parent=list})
 hero:SetAttribute(i.ATTR_NO_DRAG,true)
 styleCard(hero)
 local glow=create('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.62,0),Size=UDim2.fromOffset(H*1.1,H*1.1),BackgroundColor3=u.Accent,BackgroundTransparency=0.9,BorderSizePixel=0,ZIndex=1,Parent=hero})
 addCorner(glow,UDim.new(1,0))
 if not instantUI() then
  a:Create(glow,TweenInfo.new(2.4,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{BackgroundTransparency=0.82,Size=UDim2.fromOffset(H*1.3,H*1.3)}):Play()
 end
 i.drawArt(hero,1)
 table.insert(h._themeListeners,function() if hero.Parent then i.drawArt(hero,1) end end)
 local ctl=i.playerViewport(hero,win,tab._page)
 local nameL=createLabel({Position=UDim2.fromOffset(16,H-62),Size=UDim2.new(0.6,0,0,26),Text=g.DisplayName,TextSize=21,FontFace=w.Bold,ZIndex=5,Parent=hero})
 nameL:SetAttribute('KodUINoTr',true)
 local userL=createLabel({Position=UDim2.fromOffset(16,H-35),Size=UDim2.new(0.6,0,0,18),Text='@'..g.Name,TextSize=13,FontFace=w.Regular,TextColor3=u.Muted,ZIndex=5,Parent=hero})
 userL:SetAttribute('KodUINoTr',true)
 local chips=create('Frame',{AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-12,0,12),Size=UDim2.fromOffset(0,28),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,ZIndex=5,Parent=hero})
 create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,5),SortOrder=Enum.SortOrder.LayoutOrder,Parent=chips})
 local chipBtns={}
 for idx,name in ipairs(ctl.Emotes) do
  local c=create('TextButton',{Size=UDim2.fromOffset(0,26),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=u.Background,BackgroundTransparency=0.15,BorderSizePixel=0,Text='',AutoButtonColor=false,LayoutOrder=idx,ZIndex=5,Parent=chips})
  addCorner(c,UDim.new(1,0))
  local cs=addStroke(c,idx==1 and u.Accent or u.Stroke)
  addPadding(c,11,11)
  local cl=createLabel({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=name,TextSize=12,TextTruncate=Enum.TextTruncate.None,ZIndex=6,Parent=c})
  chipBtns[name]={Stroke=cs,Frame=c}
  c.MouseButton1Click:Connect(function()
   for n2,b2 in pairs(chipBtns) do tween(b2.Stroke,{Color=n2==name and u.Accent or u.Stroke},0.15) end
   ctl.Play(name)
   i.burst(c,u.Accent,8,true)
   i.sound('Tab')
  end)
 end
 local grid=create('Frame',{Name='Info',Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=2,Parent=list})
 create('UIGridLayout',{CellSize=UDim2.new(0.5,-4,0,62),CellPadding=UDim2.fromOffset(8,8),SortOrder=Enum.SortOrder.LayoutOrder,Parent=grid})
 local idx=0
 local function tile(icon,label,value)
  idx=idx+1
  local v=createStatTile(grid,idx,icon,label)
  v.Text=value or '...'
  v:SetAttribute('KodUINoTr',true)
  local t=v.Parent
  local btn=create('TextButton',{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text='',ZIndex=5,Parent=t})
  btn.MouseButton1Click:Connect(function()
   i.pop(t,0.94,0.3)
   i.sound('Click')
   pcall(function() h:Copy(v.Text) end)
  end)
  return v
 end
 local premium='No'
 pcall(function() premium=g.MembershipType==Enum.MembershipType.Premium and 'Premium' or 'None' end)
 local vName=tile('user','Display name',g.DisplayName)
 local vUser=tile('at-sign','Username','@'..g.Name)
 local vId=tile('hash','User ID',tostring(g.UserId))
 local days=tonumber(g.AccountAge) or 0
 local vAge=tile('calendar','Account age',days..' days'..(days>=365 and (' ('..string.format('%.1f',days/365)..' y)') or ''))
 local vPrem=tile('crown','Membership',premium)
 local vTeam=tile('flag','Team',g.Team and g.Team.Name or 'None')
 local vHp=tile('heart','Health')
 local vSpeed=tile('zap','Walk speed')
 local vJump=tile('arrow-up','Jump')
 local vPos=tile('map-pin','Position')
 local vCreated=tile('calendar-days','Joined Roblox')
 local vFriends=tile('users','Friends')
 local vFollowers=tile('user-plus','Followers')
 local vFollowing=tile('user-check','Following')
 local vServer=tile('server','Server players',#f:GetPlayers()..' / '..f.MaxPlayers)
 local vPlace=tile('gamepad-2','Place ID',tostring(game.PlaceId))
 local bio=create('Frame',{Name='About',Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=u.Surface2,BorderSizePixel=0,LayoutOrder=3,Parent=list})
 bio:SetAttribute(i.ATTR_NO_DRAG,true)
 styleCard(bio)
 addPadding(bio,14,14,12,14)
 create('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,6),Parent=bio})
 createLabel({Size=UDim2.new(1,0,0,16),Text='About',TextSize=12,TextColor3=u.Muted,LayoutOrder=1,Parent=bio})
 local bioText=createLabel({Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Text='...',TextSize=13,FontFace=w.Regular,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,LayoutOrder=2,Parent=bio})
 bioText:SetAttribute('KodUINoTr',true)
 local function fetchProfile()
  task.spawn(function()
   local info=i.robloxJson('users','/v1/users/'..g.UserId)
   if info then
    local d2=tostring(info.created or ''):match('^(%d+%-%d+%-%d+)')
    vCreated.Text=d2 or '-'
    local desc=tostring(info.description or '')
    bioText.Text=desc~='' and desc or 'No description.'
   else
    vCreated.Text='-'
    bioText.Text='Could not load the profile (the executor cannot reach Roblox web).'
   end
   local function count(path,label)
    local c=i.robloxJson('friends',path)
    label.Text=(c and tonumber(c.count)) and tostring(c.count) or '-'
   end
   count('/v1/users/'..g.UserId..'/friends/count',vFriends)
   count('/v1/users/'..g.UserId..'/followers/count',vFollowers)
   count('/v1/users/'..g.UserId..'/followings/count',vFollowing)
  end)
 end
 fetchProfile()
 tab._order=10
 tab:Button({Name='Copy profile link',Desc='Copies your roblox.com profile URL',Icon='link',Callback=function()
  h:Copy('https://www.roblox.com/users/'..g.UserId..'/profile')
 end})
 tab:Button({Name='Copy User ID',Icon='hash',Callback=function() h:Copy(tostring(g.UserId)) end})
 tab:Button({Name='Refresh avatar and profile',Icon='refresh-cw',Callback=function()
  ctl.Reload()
  fetchProfile()
 end})
 tab:Button({Name='Copy server JobId',Icon='hash',Callback=function() h:Copy(tostring(game.JobId)) end})
 tab:Button({Name='Rejoin server',Desc='Teleports you back into this same server',Icon='rotate-cw',Callback=function()
  pcall(function() game:GetService('TeleportService'):TeleportToPlaceInstance(game.PlaceId,game.JobId,g) end)
 end})
 tab:Button({Name='Server hop',Desc='Joins another public server of this game',Icon='shuffle',Callback=function()
  task.spawn(function()
   h:Notify({Title='Server hop',Content='Looking for a server...',Type='Info',Duration=2})
   local data=i.robloxJson('games','/v1/games/'..game.PlaceId..'/servers/Public?sortOrder=Asc&limit=100')
   local pick
   if data and type(data.data)=='table' then
    local pool={}
    for _,sv in ipairs(data.data) do
     if sv.id~=game.JobId and tonumber(sv.playing) and tonumber(sv.maxPlayers) and sv.playing<sv.maxPlayers then pool[#pool+1]=sv end
    end
    if #pool>0 then pick=pool[math.random(1,#pool)] end
   end
   if not pick then
    h:Notify({Title='Server hop',Content='No other server found (or the executor cannot reach Roblox web).',Type='Error',Duration=4})
    return
   end
   pcall(function() game:GetService('TeleportService'):TeleportToPlaceInstance(game.PlaceId,pick.id,g) end)
  end)
 end})
 local function r1(n) return math.floor((tonumber(n) or 0)*10+0.5)/10 end
 task.spawn(function()
  while not win._destroyed and list.Parent do
   if win.Open and not win.Minimized and tab._page.Visible then
    local ch=g.Character
    local hum=ch and ch:FindFirstChildOfClass('Humanoid')
    local root=ch and ch:FindFirstChild('HumanoidRootPart')
    vHp.Text=hum and (math.floor(hum.Health+0.5)..' / '..math.floor(hum.MaxHealth+0.5)) or '-'
    vSpeed.Text=hum and tostring(r1(hum.WalkSpeed)) or '-'
    vJump.Text=hum and tostring(r1(hum.UseJumpPower and hum.JumpPower or hum.JumpHeight)) or '-'
    vPos.Text=root and (math.floor(root.Position.X)..', '..math.floor(root.Position.Y)..', '..math.floor(root.Position.Z)) or '-'
    vTeam.Text=g.Team and g.Team.Name or 'None'
    vServer.Text=#f:GetPlayers()..' / '..f.MaxPlayers
   end
   task.wait(0.5)
  end
 end)
end
function aa:_buildProfileTabs(opts)
 if opts.Profile~=false then
  local t=self:Tab({Name='Profile',Icon='user',Section=false,Desc='Your player information',Build=function(tab) self:_buildPlayerTab(tab) end})
  t._button.LayoutOrder=99990
  self.ProfileTab=t
  local prof=self._profile
  if prof then
   local hit=create('TextButton',{Name='ProfileHit',Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text='',AutoButtonColor=false,ZIndex=10,Parent=prof})
   hit.MouseEnter:Connect(function()
    if x then return end
    for _,c in ipairs(prof:GetChildren()) do
     if c:IsA('UIStroke') then tween(c,{Color=u.Accent},0.15) end
    end
   end)
   hit.MouseLeave:Connect(function()
    for _,c in ipairs(prof:GetChildren()) do
     if c:IsA('UIStroke') then tween(c,{Color=u.Stroke},0.2) end
    end
   end)
   hit.MouseButton1Click:Connect(function()
    i.sound('Tab')
    i.ring(prof,u.Accent)
    self:SelectTab(t)
   end)
  end
 end
end
--KODUI_AI_END
--KODUI_ART_BEGIN
h.ThemeArt=false
function h:SetThemeArt()end
function i.drawArt()return nil end
function aa:_applyArt()end
--KODUI_ART_END
h.BackdropId='112288451180232'
h.BackdropTransparency=0.16
h.BackdropEnabled=true
function i.backdropTint()
 return Color3.new(1,1,1):Lerp(u.Accent,0.1)
end
function i.applyBackdrop(win)
 if win._destroyed or not win.Body then return end
 if win._customBackground then return end
 local on=h.BackdropEnabled~=false and h.BackdropId~=nil and h.BackdropId~=''
 win:SetBackground(on and('rbxassetid://'..tostring(h.BackdropId))or nil,h.BackdropTransparency)
 local bg0=win._background if bg0 and win._video and win._video.Parent then bg0.Visible=false end local bg=win._background if bg and on and not bg:FindFirstChild('Fade') then create('UIGradient',{Name='Fade',Rotation=0,Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0.35),NumberSequenceKeypoint.new(0.4,0.1),NumberSequenceKeypoint.new(1,0)}),Parent=bg})end if bg and on then local goal=i.backdropTint() 
  if instantUI()then bg.ImageColor3=goal else tween(bg,{ImageColor3=goal},0.5,Enum.EasingStyle.Quint)end
 end
end
function h:SetBackdrop(id,transparency)
 if id==false or id==''then h.BackdropEnabled=false elseif id~=nil then h.BackdropId=tostring(id):gsub('rbxassetid://','')h.BackdropEnabled=true end
 if tonumber(transparency)then h.BackdropTransparency=math.clamp(tonumber(transparency),0,1)end
 for _,win in ipairs(h.Windows)do pcall(i.applyBackdrop,win)end
end
function h:SetBackdropEnabled(v)h:SetBackdrop(v~=false and h.BackdropId or false)h.BackdropEnabled=v~=false for _,win in ipairs(h.Windows)do pcall(i.applyBackdrop,win)end end
table.insert(h._themeListeners,function()
 for _,win in ipairs(h.Windows)do pcall(i.applyBackdrop,win)end
end)
--KODUI_FLOW_BEGIN
i.loops={}
function i.loop(inst,info,goal)
 local ok,tw=pcall(function()return a:Create(inst,info,goal)end)
 if not ok or not tw then return nil end
 table.insert(i.loops,{inst=inst,tw=tw})
 if h.Animations==true then pcall(function()tw:Play()end)end
 return tw
end
function i.syncLoops()
 local keep={}
 for _,l in ipairs(i.loops)do
  if l.inst.Parent then
   table.insert(keep,l)
   if h.Animations==true then pcall(function()l.tw:Play()end)else pcall(function()l.tw:Pause()end)end
  end
 end
 i.loops=keep
end
function i.bandSeq(width)
 local w2=width or 0.12
 return NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(math.max(0.5-w2,0.01),1),NumberSequenceKeypoint.new(0.5,0),NumberSequenceKeypoint.new(math.min(0.5+w2,0.99),1),NumberSequenceKeypoint.new(1,1)})
end
function h:SetWashes(v)
 h.Washes=v~=false
 for _,win in ipairs(h.Windows)do
  local b=win.Body
  if b then
   for _,n in ipairs({'WashTop','WashBottom','FlowSweep'})do
    local f=b:FindFirstChild(n)
    if f then f.Visible=h.Washes end
   end
  end
 end
end
function i.flowFx(win)
 if win._flowDone or win._destroyed or not win.Body then return end
 win._flowDone=true
 local body=win.Body
 -- moving light line on the top edge
 local line=create('Frame',{Name='FlowLine',Position=UDim2.fromOffset(14,0),Size=UDim2.new(1,-28,0,2),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=9,Active=false,Parent=body})
 local lg=create('UIGradient',{Color=ColorSequence.new(u.Accent),Transparency=i.bandSeq(0.25),Offset=Vector2.new(-1,0),Parent=line})
 i.loop(lg,TweenInfo.new(3.2,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,false,1.4),{Offset=Vector2.new(1,0)})
 -- slow light sweep over the whole window
 local sweep=create('Frame',{Name='FlowSweep',Size=UDim2.fromScale(1,1),BackgroundColor3=u.Accent:Lerp(Color3.new(1,1,1),0.45),BackgroundTransparency=0,BorderSizePixel=0,ZIndex=0,Active=false,Parent=body})
 sweep:SetAttribute(i.ATTR_NO_THEME,true)
 addCorner(sweep,UDim.new(0,C.WindowRadius))
 local sg=create('UIGradient',{Rotation=25,Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.38,1),NumberSequenceKeypoint.new(0.5,0.94),NumberSequenceKeypoint.new(0.62,1),NumberSequenceKeypoint.new(1,1)}),Offset=Vector2.new(-1,0),Parent=sweep})
 i.loop(sg,TweenInfo.new(5.5,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,false,3),{Offset=Vector2.new(1,0)})
 -- color washes (gradients) over the window background
 local wt=create('Frame',{Name='WashTop',Size=UDim2.new(1,0,0,150),BorderSizePixel=0,ZIndex=0,Active=false,Parent=body})
 addCorner(wt,UDim.new(0,C.WindowRadius))
 i.accentGrad(wt,90,'ab',i.fade(0.88,1))
 local wb=create('Frame',{Name='WashBottom',AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),Size=UDim2.new(1,0,0,130),BorderSizePixel=0,ZIndex=0,Active=false,Parent=body})
 addCorner(wb,UDim.new(0,C.WindowRadius))
 i.accentGrad(wb,270,'ba',i.fade(0.92,1))
 if h.Washes==false then wt.Visible=false wb.Visible=false sweep.Visible=false end
 -- shimmer across the window title
 local title=win._titleLabel
 local tg
 if title and title:IsA('TextLabel')then
  local function seq()local c=u.Accent:Lerp(Color3.new(1,1,1),0.55)return ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),ColorSequenceKeypoint.new(0.5,c),ColorSequenceKeypoint.new(1,Color3.new(1,1,1))})end
  tg=create('UIGradient',{Color=seq(),Offset=Vector2.new(-1,0),Parent=title})
  i.loop(tg,TweenInfo.new(2.2,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,false,2.5),{Offset=Vector2.new(1,0)})
  table.insert(h._themeListeners,function()if tg.Parent then tg.Color=seq()end end)
 end
 table.insert(h._themeListeners,function()
  if lg.Parent then lg.Color=ColorSequence.new(u.Accent)end
  if sweep.Parent then sweep.BackgroundColor3=u.Accent:Lerp(Color3.new(1,1,1),0.45)end
 end)
end
function i.boxFlow(card,H)
 local hw=create('Frame',{Name='HeaderWash',Size=UDim2.new(1,0,0,H),BorderSizePixel=0,ZIndex=math.max(card.ZIndex-1,0),Active=false,Parent=card})
 addCorner(hw,UDim.new(0,8))
 i.accentGrad(hw,0,'ab',i.fade(0.84,1))
 local glow=create('Frame',{Name='HeaderGlow',Position=UDim2.fromOffset(0,H),Size=UDim2.new(1,0,0,1),BackgroundColor3=u.Accent,BorderSizePixel=0,ZIndex=card.ZIndex+1,Active=false,Parent=card})
 local g=create('UIGradient',{Transparency=i.bandSeq(0.2),Offset=Vector2.new(-1,0),Parent=glow})
 i.loop(g,TweenInfo.new(3.6+(math.random()*2),Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,false,1+math.random()*3),{Offset=Vector2.new(1,0)})
end
--KODUI_FLOW_END
--KODUI_GRAD_BEGIN
i.grads={}
function i.accent2(c)
 c=c or u.Accent
 local hh,ss,vv=Color3.toHSV(c)
 return Color3.fromHSV((hh+0.07)%1,math.clamp(ss*0.9,0,1),math.clamp(vv*1.12+0.04,0,1))
end
function i.gradColor(kind)
 if kind=='ba'then return ColorSequence.new(i.accent2(),u.Accent)end
 return ColorSequence.new(u.Accent,i.accent2())
end
function i.accentGrad(frame,rotation,kind,transparency)
 frame.BackgroundColor3=Color3.new(1,1,1)
 frame:SetAttribute(i.ATTR_NO_THEME,true)
 local g=create('UIGradient',{Color=i.gradColor(kind),Rotation=rotation or 0,Parent=frame})
 if transparency then g.Transparency=transparency end
 table.insert(i.grads,{g=g,kind=kind})
 return g
end
function i.refreshGrads()
 local keep={}
 for _,r in ipairs(i.grads)do
  if r.g.Parent then r.g.Color=i.gradColor(r.kind)table.insert(keep,r)end
 end
 i.grads=keep
end
table.insert(h._themeListeners,i.refreshGrads)
function i.fade(a,b)return NumberSequence.new({NumberSequenceKeypoint.new(0,a),NumberSequenceKeypoint.new(1,b)})end
--KODUI_GRAD_END
function i.applyVideo()end
function i.removeVideo()end
--KODUI_BGFX_BEGIN
h.BackdropFx=true
i.DEFAULT_BG='112288451180232'
h.BackdropAspect=1086/1448
h.BackdropMode='cover'
h.BackdropFocus=Vector2.new(0.45,0.58)
h.BackdropRegions={
 {'Headlight',0.32,0.545,0.24,0.085,0.8,0.05,1.5,0.5},
 {'Roof',0,0.02,1,0.115,0.86,0.25,2.6,0.4},
 {'Plate',0.78,0.635,0.16,0.055,0.8,0.1,1.9,0.5},
 {'Floor',0,0.7,1,0.3,0.92,0.6,3.4,0.35},
}
function i.kodVignette(clip)
 local function band(name,pos,size,rot,seq)
  local f=create('Frame',{Name=name,Position=pos,Size=size,BackgroundColor3=Color3.fromRGB(4,2,9),BorderSizePixel=0,ZIndex=6,Active=false,Parent=clip})
  f:SetAttribute(i.ATTR_NO_THEME,true)
  create('UIGradient',{Rotation=rot,Transparency=seq,Parent=f})
 end
 local function seq(a,b)return NumberSequence.new({NumberSequenceKeypoint.new(0,a),NumberSequenceKeypoint.new(1,b)})end
 band('VigTop',UDim2.fromScale(0,0),UDim2.fromScale(1,0.4),90,seq(0.3,1))
 band('VigBottom',UDim2.fromScale(0,0.6),UDim2.fromScale(1,0.4),90,seq(1,0.2))
 band('VigLeft',UDim2.fromScale(0,0),UDim2.fromScale(0.4,1),0,seq(0.35,1))
 band('VigRight',UDim2.fromScale(0.75,0),UDim2.fromScale(0.25,1),0,seq(1,0.45))
end
h.CardAlpha=0.3
function i.layoutBackdrop(win)
 local bg,body=win._background,win.Body
 if not bg or not body or win._destroyed then return end
 local clip=win._bgClip
 if not clip or not clip.Parent then
  clip=create('Frame',{Name='BackgroundClip',Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,ClipsDescendants=true,ZIndex=0,Active=false,Parent=body})
  clip:SetAttribute(i.ATTR_NO_THEME,true)
  addCorner(clip,UDim.new(0,C.WindowRadius))
  win._bgClip=clip
  pcall(i.kodVignette,clip)
  body:GetPropertyChangedSignal('AbsoluteSize'):Connect(function()pcall(i.layoutBackdrop,win)end)
 end
 if bg.Parent~=clip then bg.Parent=clip end
 local abs=body.AbsoluteSize
 if abs.X<=0 or abs.Y<=0 then return end
 local ar=h.BackdropAspect or 4/3
 local cover=h.BackdropMode=='cover'
 local W,H
 if cover then
  W=math.max(abs.X,abs.Y*ar)H=W/ar
 else
  local cW,cH,vW,vH
  if abs.X/abs.Y>ar then
   cH=abs.Y cW=cH*ar vW=abs.X vH=vW/ar
  else
   cW=abs.X cH=cW/ar vH=abs.Y vW=vH*ar
  end
  W,H=cW,cH
  if vW<=cW*1.12 and vH<=cH*1.12 then W,H=vW,vH end
 end
 bg.ScaleType=Enum.ScaleType.Stretch
 if cover then
  local f=h.BackdropFocus or Vector2.new(0.5,0.5)
  bg.AnchorPoint=f
  bg.Position=UDim2.fromScale(f.X,f.Y)
 else
  bg.AnchorPoint=Vector2.new(1,1)
  bg.Position=UDim2.fromScale(1,1)
 end
 bg.Size=UDim2.fromOffset(W,H)
 local fade=bg:FindFirstChild('Fade')
 if fade then
  if not cover and abs.X-W>2 then
   fade.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(math.min(0.12,40/W),0),NumberSequenceKeypoint.new(1,0)})
  else
   fade.Transparency=NumberSequence.new(0)
  end
 end
end
function h:SetBackdropMode(mode,fx,fy)
 h.BackdropMode=mode=='cover'and'cover'or'auto'
 if tonumber(fx)and tonumber(fy)then h.BackdropFocus=Vector2.new(math.clamp(fx,0,1),math.clamp(fy,0,1))end
 for _,win in ipairs(h.Windows)do pcall(i.layoutBackdrop,win)end
end
function h:SetCardAlpha(v)
 h.CardAlpha=math.clamp(tonumber(v)or 0,0,0.9)
 for _,win in ipairs(h.Windows)do
  if win.Body then
   for _,d in ipairs(win.Body:GetDescendants())do
    if d:GetAttribute('KodUICard')then d.BackgroundTransparency=h.CardAlpha end
   end
  end
 end
end
do
 local baseSet=h.SetBackdrop
 function h:SetBackdrop(id,transparency,aspect)
  if tonumber(aspect)and tonumber(aspect)>0 then h.BackdropAspect=tonumber(aspect)end
  if id~=nil and id~=false and id~=''then
   local clean=(tostring(id):gsub('rbxassetid://',''))
   if clean~=i.DEFAULT_BG then
    h.BackdropRegions={}
    if h.BackdropMode=='cover'and not tonumber(aspect)then h.BackdropMode='auto'end
   end
  end
  local r=baseSet(h,id,transparency)
  for _,win in ipairs(h.Windows)do
   if win._bgfx then
    pcall(function()win._bgfx.root:Destroy()end)
    win._bgfx=nil
    pcall(i.bgFx,win)
   end
   pcall(i.layoutBackdrop,win)
  end
  return r
 end
end
function i.bgFx(win)
 local bg=win._background
 if not bg or win._destroyed then return end
 local on=h.BackdropEnabled~=false and h.BackdropId~=nil and h.BackdropId~=''
 local show=on and h.BackdropFx~=false
 local fx=win._bgfx
 if not fx then
  if not show then return end
  local root=create('Frame',{Name='BgFx',Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=1,Active=false,Parent=bg})
  fx={root=root,copies={},cols={},motes={}}
  win._bgfx=fx
  local function copy(name,parent,props,amount)
   local l=create('ImageLabel',{Name=name,BackgroundTransparency=1,BorderSizePixel=0,Image=bg.Image,ScaleType=Enum.ScaleType.Stretch,Active=false,Parent=parent})
   for k,v in pairs(props)do l[k]=v end
   l:SetAttribute(i.ATTR_NO_THEME,true)
   table.insert(fx.copies,l)
   table.insert(fx.cols,{l,amount})
   return l
  end
  bg:GetPropertyChangedSignal('Image'):Connect(function()for _,l in ipairs(fx.copies)do if l.Parent then l.Image=bg.Image end end end)
  local sine=Enum.EasingStyle.Sine
  local zoom=create('UIScale',{Name='KodUIZoom',Scale=1,Parent=bg})
  i.loop(zoom,TweenInfo.new(9,sine,Enum.EasingDirection.InOut,-1,true),{Scale=1.035})
  local inout=Enum.EasingDirection.InOut
  -- breathing accent light over the whole picture
  local breath=copy('Breath',root,{Size=UDim2.fromScale(1,1),ImageTransparency=0.9,ZIndex=1},0.6)
  addCorner(breath,UDim.new(0,C.WindowRadius))
  i.loop(breath,TweenInfo.new(2.6,sine,inout,-1,true),{ImageTransparency=0.72})
  -- light sweep across the angel and the letters
  local shine=copy('Shine',root,{Size=UDim2.fromScale(1,1),ImageTransparency=0.4,ZIndex=2},0)
  addCorner(shine,UDim.new(0,C.WindowRadius))
  local g=create('UIGradient',{Rotation=25,Transparency=i.bandSeq(0.1),Offset=Vector2.new(-1,0),Parent=shine})
  i.loop(g,TweenInfo.new(3.4,sine,inout,-1,false,2.5),{Offset=Vector2.new(1,0)})
  -- glow on a small region of the same picture (halo and lettering)
  local function region(name,x,y,w,hh,t0,t1,time,amount)
   local clip=create('Frame',{Name=name,Position=UDim2.fromScale(x,y),Size=UDim2.fromScale(w,hh),BackgroundTransparency=1,BorderSizePixel=0,ClipsDescendants=true,ZIndex=3,Active=false,Parent=root})
   local l=copy(name..'Img',clip,{Position=UDim2.fromScale(-x/w,-y/hh),Size=UDim2.fromScale(1/w,1/hh),ImageTransparency=t0,ZIndex=1},amount)
   i.loop(l,TweenInfo.new(time,sine,inout,-1,true),{ImageTransparency=t1})
  end
  for _,r in ipairs(h.BackdropRegions or{})do region(r[1],r[2],r[3],r[4],r[5],r[6],r[7],r[8],r[9])end
  -- rain over the picture
  for _=1,22 do
   local sx=math.random()
   local dot=create('Frame',{Name='Mote',AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(1,math.random(8,16)),Rotation=12,BackgroundColor3=Color3.new(1,1,1):Lerp(u.Accent,0.45),BackgroundTransparency=0.72,BorderSizePixel=0,Position=UDim2.fromScale(sx,-0.06),ZIndex=4,Active=false,Parent=root})
   dot:SetAttribute(i.ATTR_NO_THEME,true)
   table.insert(fx.motes,dot)
   i.loop(dot,TweenInfo.new(0.9+math.random()*0.8,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,-1,false,math.random()*2),{Position=UDim2.fromScale(sx-0.08,1.06)})
  end
 end
 fx.root.Visible=show
 for _,l in ipairs(fx.copies)do if l.Image~=bg.Image then l.Image=bg.Image end end
 for _,c in ipairs(fx.cols)do c[1].ImageColor3=Color3.new(1,1,1):Lerp(u.Accent,c[2])end
 for _,m in ipairs(fx.motes)do m.Visible=h.Particles~=false end
end
do
 local base=i.applyBackdrop
 function i.applyBackdrop(win)
  base(win)
  pcall(i.layoutBackdrop,win)
  pcall(i.bgFx,win)
 end
end
function h:SetBackdropFx(v)
 h.BackdropFx=v~=false
 for _,win in ipairs(h.Windows)do pcall(i.applyBackdrop,win)end
end
--KODUI_BGFX_END

function i.openButtonPlus(win,btn,logo)
 create('UIGradient',{Name='Sheen',Color=ColorSequence.new(Color3.new(1,1,1),Color3.fromRGB(170,170,170)),Rotation=90,Parent=btn})
 btn:SetAttribute('KodUILockable',true)
  
 local ring=create('ImageLabel',{Name='SpinRing',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromScale(2.2,2.2),BackgroundTransparency=1,Image='rbxassetid://79203264314078',ImageColor3=u.Accent:Lerp(Color3.new(1,1,1),0.4),ImageTransparency=0.1,ScaleType=Enum.ScaleType.Fit,ZIndex=logo.ZIndex,Active=false,Parent=logo})
 ring:SetAttribute(i.ATTR_NO_THEME,true)
 i.loop(ring,TweenInfo.new(8,Enum.EasingStyle.Linear,Enum.EasingDirection.In,-1),{Rotation=360})
 table.insert(h._themeListeners,function()if ring.Parent then ring.ImageColor3=u.Accent:Lerp(Color3.new(1,1,1),0.4)end end)
 task.delay(3,function()
  if logo.Parent and logo.IsLoaded==false then
   if setIcon(logo,'layout-grid')then logo.ImageColor3=u.Accent end
  end
 end)
 local dot=create('Frame',{Name='StateDot',AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-3,0,3),Size=UDim2.fromOffset(8,8),BackgroundColor3=u.Muted,BorderSizePixel=0,ZIndex=34,Active=false,Parent=btn})
 addCorner(dot,UDim.new(1,0))
 dot:SetAttribute(i.ATTR_NO_THEME,true)
 local function paint(on)
  if not dot.Parent then return end
  local goal=on and u.Success or u.Muted
  if instantUI()then dot.BackgroundColor3=goal else tween(dot,{BackgroundColor3=goal},0.25,Enum.EasingStyle.Quint)end
 end
 paint(win.Open==true)
 local ev=win._events
 if ev and ev.Open and ev.Close then
  table.insert(ev.Open,function()paint(true)end)
  table.insert(ev.Close,function()paint(false)end)
 end
end
function i.themeOpenButton(win,btn,logo,label)
 local stroke
 for _,c in ipairs(btn:GetChildren()) do if c:IsA('UIStroke') then stroke=c end end
 local glow=create('ImageLabel',{Name='ThemeGlow',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.new(1,60,1,60),BackgroundTransparency=1,Image=h.Assets.Glow,ImageColor3=u.Accent,ImageTransparency=0.72,ZIndex=29,Active=false,Parent=btn})
 glow:SetAttribute('KodUINoTr',true)
 local bar=create('Frame',{Name='ThemeBar',AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,-2),Size=UDim2.new(0.5,0,0,2),BackgroundColor3=u.Accent,BorderSizePixel=0,ZIndex=32,Active=false,Parent=btn})
 addCorner(bar,UDim.new(1,0))
 local stTw
 local function apply()
  if not btn.Parent then return end
  btn.BackgroundColor3=u.Background:Lerp(u.Accent,0.14)
  if stroke then
   if stTw then stTw:Cancel() end
   if instantUI() then
    stroke.Color=u.Accent
   else
    stroke.Color=u.Stroke
    stTw=a:Create(stroke,TweenInfo.new(1.2,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{Color=u.Accent,Thickness=2})
    stTw:Play()
   end
  end
  glow.ImageColor3=u.Accent
  bar.BackgroundColor3=u.Accent
  label.TextColor3=u.Text
 end
 apply()
 if not instantUI() then
  pcall(function()a:Create(glow,TweenInfo.new(2.2,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{ImageTransparency=0.86}):Play()end)
  pcall(function()a:Create(bar,TweenInfo.new(1.8,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{Size=UDim2.new(0.8,0,0,2)}):Play()end)
 end
 table.insert(h._themeListeners,function() apply() end)
end
--KODUI_TABFX_BEGIN
function i.tabHoverFx(tab)
 local btn=tab._button
 if not btn or tab._hoverFx or x then return end
 tab._hoverFx=true
 btn.MouseEnter:Connect(function()
  if instantUI() or not tab._label then return end
  tween(tab._label,{Position=UDim2.fromOffset(tab._labelX+4,0)},0.16,Enum.EasingStyle.Quint)
  if tab._icon then tween(tab._icon,{Rotation=10},0.18,Enum.EasingStyle.Back) end
 end)
 btn.MouseLeave:Connect(function()
  if instantUI() or not tab._label then return end
  tween(tab._label,{Position=UDim2.fromOffset(tab._labelX,0)},0.22,Enum.EasingStyle.Quint)
  if tab._icon then tween(tab._icon,{Rotation=0},0.22,Enum.EasingStyle.Quint) end
 end)
end
function i.tabSelectFx(win,tab)
 if instantUI() or not tab then return end
 local lbl=tab._label
 if lbl then
  lbl.Position=UDim2.fromOffset(tab._labelX-12,0)
  lbl.TextTransparency=0.7
  tween(lbl,{Position=UDim2.fromOffset(tab._labelX,0),TextTransparency=0},0.4,Enum.EasingStyle.Quint)
 end
 local ic=tab._icon
 if ic then
  task.spawn(function()
   for _,rot in ipairs({-16,12,-6,0}) do
    if not ic.Parent then return end
    tween(ic,{Rotation=rot},0.09,Enum.EasingStyle.Sine)
    task.wait(0.09)
   end
  end)
 end
 if tab._button then i.ring(tab._button,u.Accent) end
 local list=tab.List
 if not list or not list.Parent then return end
 local cards={}
 for _,c in ipairs(list:GetChildren()) do
  if c:IsA('GuiObject') and c.Visible then cards[#cards+1]=c end
 end
 table.sort(cards,function(a1,b1) return a1.LayoutOrder<b1.LayoutOrder end)
 for idx,c in ipairs(cards) do
  if idx>14 then break end
  local d=0.045*idx
  task.delay(d,function()
   if not c.Parent then return end
   if not c:GetAttribute('KodUISection') then pcall(i.cardHoverFx,c) end
   if c:GetAttribute('KodUISection') then pcall(i.sectionFx,c) else i.pop(c,0.93,0.5) end
   local t=c:FindFirstChild('Title',true)
   if t and t:IsA('TextLabel') and not t.RichText then
    local orig=t.TextColor3
    t.TextColor3=u.Accent
    tween(t,{TextColor3=orig},0.7,Enum.EasingStyle.Quint)
   end
  end)
 end
end
function i.sectionDecor(frame,lbl,opts)
 frame:SetAttribute('KodUISection',true)
 lbl.Position=UDim2.fromOffset(10,12)
 lbl.Size=UDim2.new(1,-14,0,16)
 if type(opts)=='table' then
  if opts.Uppercase==true then lbl.Text=string.upper(lbl.Text) end
  local tag=opts.Tag or opts.Right
  if tag~=nil and tag~='' then
   local row=create('Frame',{Name='TitleRow',Position=UDim2.fromOffset(10,12),Size=UDim2.new(1,-14,0,16),BackgroundTransparency=1,Parent=frame})
   create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,8),VerticalAlignment=Enum.VerticalAlignment.Center,Parent=row})
   lbl.Parent=row lbl.Position=UDim2.new() lbl.Size=UDim2.new(0,0,1,0) lbl.AutomaticSize=Enum.AutomaticSize.X lbl.TextTruncate=Enum.TextTruncate.None lbl.LayoutOrder=1
   create('Frame',{Name='Sep',Size=UDim2.fromOffset(1,12),BackgroundColor3=u.StrokeHover,BorderSizePixel=0,LayoutOrder=2,Parent=row})
   createLabel({Name='Tag',Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=string.upper(tostring(tag)),TextSize=11,FontFace=w.Bold,TextColor3=u.Muted,TextTruncate=Enum.TextTruncate.None,LayoutOrder=3,Parent=row})
  end
 end
 local bar=create('Frame',{Name='KodUIBar',Position=UDim2.fromOffset(0,13),Size=UDim2.fromOffset(3,14),BackgroundColor3=u.Accent,BorderSizePixel=0,Parent=frame})
 addCorner(bar,UDim.new(0,2))
 local line=create('Frame',{Name='KodUILine',AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,-1),Size=UDim2.new(1,0,0,1),BackgroundColor3=u.Accent,BackgroundTransparency=0.82,BorderSizePixel=0,Parent=frame})
 create('UIGradient',{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(1,1)}),Parent=line})
end
function i.sectionFx(frame)
 local bar=frame:FindFirstChild('KodUIBar')
 local line=frame:FindFirstChild('KodUILine')
 local lbl=frame:FindFirstChild('Title',true)
 if bar then bar.Size=UDim2.fromOffset(3,0) tween(bar,{Size=UDim2.fromOffset(3,14)},0.45,Enum.EasingStyle.Back) end
 if line then line.Size=UDim2.new(0,0,0,1) tween(line,{Size=UDim2.new(1,0,0,1)},0.7,Enum.EasingStyle.Quint) end
 if lbl and lbl:IsA('TextLabel') and not lbl.RichText then
  task.spawn(function()
   local n=utf8.len(lbl.Text) or #lbl.Text
   if n<2 or n>40 then return end
   local step=math.min(0.035,0.5/n)
   for k=0,n do
    if not lbl.Parent then return end
    lbl.MaxVisibleGraphemes=k
    task.wait(step)
   end
   lbl.MaxVisibleGraphemes=-1
  end)
 end
end
function i.cardHoverFx(c)
 if c:GetAttribute('KodUIHover') or x or not c:IsA('GuiButton') and not c:IsA('Frame') then return end
 c:SetAttribute('KodUIHover',true)
 local function t() local l=c:FindFirstChild('Title',true) if l and l:IsA('TextLabel') and not l.RichText and not l:GetAttribute(i.ATTR_NO_THEME) then return l end end
 c.MouseEnter:Connect(function()
  if instantUI() then return end
  local l=t() if l then tween(l,{TextColor3=u.Text:Lerp(u.Accent,0.55)},0.18,Enum.EasingStyle.Quint) end
 end)
 c.MouseLeave:Connect(function()
  local l=t() if l then tween(l,{TextColor3=u.Text},0.25,Enum.EasingStyle.Quint) end
 end)
end
function i.titleFx(win)
 if instantUI() then return end
 local lbl=win._titleLabel
 if lbl and lbl.Parent and not lbl:FindFirstChild('KodUIShimmer') then
  local acc=u.Accent
  local hi=Color3.new(math.min(1,acc.R*0.5+0.5),math.min(1,acc.G*0.5+0.5),math.min(1,acc.B*0.5+0.5))
  local gr=create('UIGradient',{Name='KodUIShimmer',Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),ColorSequenceKeypoint.new(0.5,hi),ColorSequenceKeypoint.new(1,Color3.new(1,1,1))}),Offset=Vector2.new(-1,0),Parent=lbl})
  gr:SetAttribute(i.ATTR_NO_THEME,true)
  task.spawn(function()
   while gr.Parent and not win._destroyed do
    gr.Offset=Vector2.new(-1,0)
    local tw=a:Create(gr,TweenInfo.new(2.4,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{Offset=Vector2.new(1,0)})
    tw:Play()
    tw.Completed:Wait()
    task.wait(3.5)
   end
  end)
 end
 local sub=win._subtitleLabel
 if sub and sub.Parent then
  pcall(function()
   a:Create(sub,TweenInfo.new(2.6,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{TextTransparency=0.35}):Play()
  end)
 end
 local hint=win._hintLabel
 if hint and hint.Parent then
  pcall(function()
   a:Create(hint,TweenInfo.new(3,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true,0.8),{TextTransparency=0.4}):Play()
  end)
 end
end
--KODUI_TABFX_END


i.DEFAULT_STATS={'FPS','Ping','Executor','Game',
'Region','Time'}function aa:_buildHome(ad,ae)local af=self:Tab({Name=ad.Name or
ad.Title or'Home',Desc=ad.Desc,Icon=ad.Icon or'house'})local ah=af.List local ai
=ad.Pages or ad.Tabs local aj={}local ak=type(ad.Layout)=='table'and ad.Layout
or nil local al={}if ak then for am,an in ipairs(ak)do al[tostring(an)]=am end
end local function shown(am)return ak==nil or al[am]~=nil end local function 
orderOf(am,an)return al[am]and al[am]*10 or an end self._homeShown=shown self.
_homeOrderOf=orderOf if type(ai)~='table'then ai={}end local am=create('Frame',{
Name='PageBar',Size=UDim2.new(1,0,0,32),BackgroundTransparency=1,LayoutOrder=1,
Visible=#ai>0,Parent=ah})am:SetAttribute(i.ATTR_NO_DRAG,true)local an=create(
'ScrollingFrame',{Name='Strip',Size=UDim2.fromScale(1,1),BackgroundTransparency=
1,BorderSizePixel=0,ScrollBarThickness=0,ScrollingDirection=Enum.
ScrollingDirection.X,AutomaticCanvasSize=Enum.AutomaticSize.X,CanvasSize=UDim2.
new(),ElasticBehavior=Enum.ElasticBehavior.Never,Parent=am})an:SetAttribute(i.
ATTR_NO_DRAG,true)local ao=create('UIListLayout',{FillDirection=Enum.
FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0
,6),Parent=an})local function pageArrow(ap,aq,ar)local as=create('TextButton',{
Name=ap,AnchorPoint=Vector2.new(ar,0),Position=UDim2.fromScale(ar,0),Size=UDim2.
fromOffset(28,32),BackgroundColor3=u.Surface2,Text='',AutoButtonColor=false,
Visible=false,ZIndex=3,Parent=am})addCorner(as,UDim.new(0,7))local at=addStroke(
as)local au=create('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2
.fromScale(0.5,0.5),Size=UDim2.fromOffset(16,16),BackgroundTransparency=1,
ImageColor3=u.Text,ScaleType=Enum.ScaleType.Fit,ZIndex=4,Parent=as})setIcon(au,
aq)as.MouseEnter:Connect(function()if not x and as:GetAttribute('Enabled')~=
false then at.Color=u.StrokeHover end end)as.MouseLeave:Connect(function()at.
Color=u.Stroke end)return as,au end local ap,aq=pageArrow('Previous',
'chevron-left',0)local ar,as=pageArrow('Next','chevron-right',1)local function 
stripLimit()return math.max(ao.AbsoluteContentSize.X-an.AbsoluteSize.X,0)end
local function updateArrows()local at=ao.AbsoluteContentSize.X>am.AbsoluteSize.X
+1 ap.Visible=at ar.Visible=at if at then an.Position=UDim2.fromOffset(34,0)an.
Size=UDim2.new(1,-68,1,0)else an.Position=UDim2.fromOffset(0,0)an.Size=UDim2.
fromScale(1,1)an.CanvasPosition=Vector2.zero end local au=an.CanvasPosition.X
local av=at and au>1 local aw=at and au<stripLimit()-1 ap:SetAttribute('Enabled'
,av)ar:SetAttribute('Enabled',aw)aq.ImageTransparency=av and 0 or 0.65 as.
ImageTransparency=aw and 0 or 0.65 end local function scrollStrip(at)at=math.
clamp(math.floor(at+0.5),0,stripLimit())an.CanvasPosition=Vector2.new(at,0)
updateArrows()end ap.MouseButton1Click:Connect(function()scrollStrip(an.
CanvasPosition.X-math.max(an.AbsoluteSize.X*0.7,80))end)ar.MouseButton1Click:
Connect(function()scrollStrip(an.CanvasPosition.X+math.max(an.AbsoluteSize.X*0.7
,80))end)ao:GetPropertyChangedSignal('AbsoluteContentSize'):Connect(updateArrows
)am:GetPropertyChangedSignal('AbsoluteSize'):Connect(updateArrows)an:
GetPropertyChangedSignal('CanvasPosition'):Connect(updateArrows)local at=ad.
Greeting if at==nil then local au=tonumber(os.date('%H'))or 12 local av=au<12
and'morning'or(au<18 and'afternoon'or'evening')at='Good '..av..'.'end local au
if ad.Welcome~=false and shown('Welcome')then au=create('Frame',{Size=UDim2.new(
1,0,0,58),BackgroundColor3=u.Surface2,BorderSizePixel=0,LayoutOrder=2,Parent=ah}
) au:SetAttribute(i.ATTR_NO_DRAG,true)styleCard(au)i.hoverLift(au,0.012) local av=create('ImageLabel',{
Position=UDim2.fromOffset(12,11),Size=UDim2.fromOffset(36,36),BackgroundColor3=u
.Surface,BorderSizePixel=0,Parent=au})addCorner(av,UDim.new(0,8))addStroke(av)
task.spawn(function()local aw,L=pcall(function()return f:GetUserThumbnailAsync(g
.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size100x100)end)if aw and
L and av.Parent then av.Image=L end end)createLabel({Position=UDim2.fromOffset(
58,11),Size=UDim2.new(1,-72,0,18),Text=tostring(ad.Welcome or'Hello, ')..g.
DisplayName,TextSize=15,Parent=au})createLabel({Position=UDim2.fromOffset(58,30)
,Size=UDim2.new(1,-72,0,16),Text=at,TextSize=13,FontFace=w.Regular,TextColor3=u.
Muted,Parent=au})end local av=create('Frame',{Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=3,Parent
=ah})create('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.
new(0,8),Parent=av})if ad.Sections~=false and shown('Stats')then local aw=
create('Frame',{Size=UDim2.new(1,0,0,24),BackgroundTransparency=1,LayoutOrder=
orderOf('Stats',2)-1,Parent=av})local L=createLabel({Position=UDim2.fromOffset(2
,6),Size=UDim2.new(0,0,0,16),AutomaticSize=Enum.AutomaticSize.X,Text=string.
upper(ad.SectionName or'System info'),TextSize=12,TextColor3=u.Muted,
TextTruncate=Enum.TextTruncate.None,Parent=aw})local M=create('Frame',{
AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,0,0,14),Size=UDim2.new(1,-12
,0,1),BackgroundColor3=u.Stroke,BorderSizePixel=0,Parent=aw})local function 
fitLine()M.Size=UDim2.new(1,-(L.AbsoluteSize.X/self.Scale.Scale+14),0,1)end L:
GetPropertyChangedSignal('AbsoluteSize'):Connect(fitLine)task.defer(fitLine)end
local aw=ae if aw==nil then aw=ad.Key end local L=type(aw)=='table'and aw or{}if
not shown('Membership')then aw=false end local M= orderOf('Membership',-2) if aw~=
false then self.KeyPanel=createKeyPanel(self,av,M,L)end task.spawn(function()
while aw~=false and L.Protected~=false and not self._destroyed and av.Parent do
task.wait(2)if self._destroyed or not av.Parent then break end local N=self.
KeyPanel and self.KeyPanel.Frame if not N or N.Parent~=av then if N and N.Parent
then pcall(function()N:Destroy()end)end self.KeyPanel=createKeyPanel(self,av,M,L
)elseif not N.Visible then N.Visible=true end end end)local N=create('Frame',{
Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,LayoutOrder=orderOf('Stats',2),Visible=shown('Stats'),
Parent=av})create('UIGridLayout',{CellSize=UDim2.new(0.5,-4,0,62),CellPadding=
UDim2.fromOffset(8,8),SortOrder=Enum.SortOrder.LayoutOrder,Parent=N})local O={}
if shown('Stats')then for P,Q in ipairs(ad.Stats or i.DEFAULT_STATS)do O[Q]=true
end end local P=0 local function addStat(Q,R,S)if not O[Q]then return nil end P
+=1 return createStatTile(N,P,R,S)end local Q=addStat('FPS','activity','FPS')
local R=addStat('Ping','wifi','Ping')local S=addStat('Executor','terminal',
'Executor')local T=addStat('Game','gamepad-2','Game')local U=addStat('Region',
'globe','Your region')local V=addStat('Time','clock','Time of day')local W=
addStat('Players','users','Players')local X=addStat('Uptime','timer','Session')
if S then S.Text=getExecutorName()end if T then T.Text='Loading'task.spawn(
function()local Y=getGameName()if T.Parent then T.Text=Y end end)end if U then U
.Text='Loading'fetchRegion(function(Y)if U.Parent then U.Text=Y end end,ad.
RegionCity==false)end local Y=0 local Z=os.clock()self:_listen('Render',function
()Y+=1 end)task.spawn(function()while not self._destroyed and af.List.Parent and
af._page.Parent do if not self.Open or self.CurrentTab~=af then Y=0 task.wait(1)
continue end if Q then Q.Text=tostring(Y)end Y=0 if R then local _,ax=pcall(
function()return math.floor(g:GetNetworkPing()*1000)end)R.Text=(_ and ax or 0)..
' ms'end if V then V.Text=os.date(ad.TimeFormat or'%H:%M')end if W then W.Text=#
f:GetPlayers()..' / '..f.MaxPlayers end if X then local ax=math.floor(os.clock()
-Z)X.Text=string.format('%d:%02d',math.floor(ax/60),ax%60)end task.wait(1)end
end) self._homeAv=av if self._buildCommunity then self:_buildCommunity(av)end i.discordCard(self,av,orderOf('Discord',-1),ad.Discord)  table.insert(aj,{
Title=ad.SectionName or'Details',Icon=ad.TabIcon or'layout-grid',Frame=av})do
local function addTextCard(ax,_)local ay=create('Frame',{Size=UDim2.new(1,0,0,0)
,AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=u.Surface2,BorderSizePixel=
0,LayoutOrder=_,Parent=ax})ay:SetAttribute(i.ATTR_NO_DRAG,true)styleCard(ay)
addPadding(ay,14,14,12,14)return ay end local function buildPage(ax)local ay=
create('Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,Visible=false,LayoutOrder=3,Parent=ah})create(
'UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,8),
Parent=ay})if type(ax.Content)=='string'then local _=addTextCard(ay,1)
createLabel({Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Text=ax.
Content,TextSize=13,FontFace=w.Regular,TextColor3=u.Muted,TextWrapped=true,
TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,
Parent=_})end if type(ax.Entries)=='table'then for _,az in ipairs(ax.Entries)do
createChangelogCard(ay,_+1,az)end end if type(ax.Build)=='function'then
safeCall(ax.Build,ay)for az,_ in ipairs(ay:GetChildren())do if _:IsA('GuiObject'
)then _:SetAttribute(i.ATTR_NO_DRAG,true)end end end return{Title=ax.Name or ax.
Title or'Page',Icon=ax.Icon,Frame=ay}end for ax,ay in ipairs(ai)do if type(ay)==
'table'then table.insert(aj,buildPage(ay))end end local ax={}local function 
revealPill(ay)local az=ax[ay]if not az or not ap.Visible then return end local _
=az.Frame.AbsolutePosition.X-an.AbsolutePosition.X+an.CanvasPosition.X local aA=
_+az.Frame.AbsoluteSize.X local aB=an.CanvasPosition.X if _<aB then scrollStrip(
_)elseif aA>aB+an.AbsoluteSize.X then scrollStrip(aA-an.AbsoluteSize.X)end end
local function showPage(ay,az)local aA=self._homeIndex~=ay self._homeIndex=ay if
au then au.Visible=ay==1 if ay==1 and aA and not az then fadeInTree(au)end end
for aB,_ in ipairs(aj)do local aC=aB==ay _.Frame.Visible=aC if aC and aA and not
az then for aD,aE in ipairs(_.Frame:GetChildren())do if aE:IsA('GuiObject')then
fadeInTree(aE)end end end local aD=ax[aB]if aD then if aC then task.defer(
revealPill,aB)end tween(aD.Frame,{BackgroundTransparency=aC and 0 or 1},0.15)
tween(aD.Stroke,{Transparency=aC and 0 or 1},0.15)tween(aD.Label,{TextColor3=aC
and u.Text or u.Muted},0.15)if aD.Icon then tween(aD.Icon,{ImageColor3=aC and u.
Accent or u.Muted},0.15)end end end end local function addPill(ay,az)local aA=
create('TextButton',{Size=UDim2.fromOffset(0,32),AutomaticSize=Enum.
AutomaticSize.X,BackgroundColor3=u.Surface2,BackgroundTransparency=1,Text='',
AutoButtonColor=false,LayoutOrder=ay,Parent=an})addCorner(aA,UDim.new(0,7))local
aB=addStroke(aA,u.Stroke,1)addPadding(aA,12,12)local aC if az.Icon then aC=
create('ImageLabel',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,0,0.5,0
),Size=UDim2.fromOffset(14,14),BackgroundTransparency=1,ImageColor3=u.Muted,
ScaleType=Enum.ScaleType.Fit,Parent=aA})setIcon(aC,az.Icon)end local aD=
createLabel({Position=UDim2.fromOffset(aC and 20 or 0,0),Size=UDim2.new(0,0,1,0)
,AutomaticSize=Enum.AutomaticSize.X,Text=az.Title,TextSize=13,TextColor3=u.Muted
,TextTruncate=Enum.TextTruncate.None,Parent=aA})ax[ay]={Frame=aA,Stroke=aB,Label
=aD,Icon=aC}aA.MouseEnter:Connect(function()if x then return end if self.
_homeIndex~=ay then tween(aA,{BackgroundTransparency=0.4},0.12)tween(aB,{
Transparency=0.5},0.12)end end)aA.MouseLeave:Connect(function()if self.
_homeIndex~=ay then tween(aA,{BackgroundTransparency=1},0.2)tween(aB,{
Transparency=1},0.2)end end)aA.MouseButton1Click:Connect(function()showPage(ay)
end)end for ay,az in ipairs(aj)do addPill(ay,az)end showPage(1)self.
_showHomePage=showPage self._homePages=aj self._addHomePage=function(ay)local az
=buildPage(ay)table.insert(aj,az)addPill(#aj,az)am.Visible=#aj>1 showPage(self.
_homeIndex or 1,true)task.defer(updateArrows)return az end task.defer(
updateArrows)end  if ad.LanguagePicker~=false then i.languagePicker(af)end af._order=10 self.Home=af return af end  function aa:Tab(ad,ae)
local af=normalizeOptions(ad,{Title='Name',Description='Desc'})if ae~=nil and af
.Icon==nil then af.Icon=ae end local ah=setmetatable({Name=af.Name or'Tab',
Window=self,_order=0},K)local ai=af.Section if ai==nil then ai=self.
_currentSection end if ai==false then ai=nil end local aj if ai then ai._count+=
1 aj=ai._base+ai._count ah._section=ai table.insert(ai.Tabs,ah)if ai.
_refreshCount then ai:_refreshCount()end else self._looseTabOrder+=1 aj=self.
_looseTabOrder end local ak=create('TextButton',{Size=UDim2.new(1,0,0,i.
TAB_HEIGHT),BackgroundColor3=u.Surface2,BackgroundTransparency=1,Text='',
AutoButtonColor=false,LayoutOrder=aj,Parent=self.TabList})addCorner(ak)local al=
addStroke(ak,u.Stroke,1)ah._button=ak ah._stroke=al local am=af.Icon~=nil if am
then local an=create('ImageLabel',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2
.new(0,12,0.5,0),Size=UDim2.fromOffset(16,16),BackgroundTransparency=1,
ImageColor3=u.Muted,ScaleType=Enum.ScaleType.Fit,Parent=ak})setIcon(an,af.Icon)
ah._icon=an end ah._labelX=am and 36 or 14 if not am then ah._initial=
createLabel({AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),
Size=UDim2.fromOffset(20,20),Text=string.upper(string.sub(ah.Name,1,1)),TextSize
=14,FontFace=w.Bold,TextColor3=u.Muted,TextXAlignment=Enum.TextXAlignment.Center
,Visible=false,Parent=ak})end ah._label=createLabel({Position=UDim2.fromOffset(
ah._labelX,0),Size=UDim2.new(1,-(am and 44 or 22),1,0),Text=ah.Name,TextColor3=u
.Muted,Parent=ak})local an=create('Frame',{Name=ah.Name,Size=UDim2.fromScale(1,1
),BackgroundTransparency=1,Visible=false,Parent=self.Content})ah._page=an ah.
_pageTitle=createLabel({Position=UDim2.fromOffset(i.PAGE_PAD+36,18),Size=UDim2.
new(1,-108,0,24),Text=ah.Name,TextSize=19,Parent=an})if af.Desc then ah.
_pageDesc=createLabel({Position=UDim2.fromOffset(i.PAGE_PAD+36,40),Size=UDim2.
new(1,-108,0,16),Text=af.Desc,TextSize=13,FontFace=w.Regular,TextColor3=u.Muted,
Parent=an})end local ao=af.Desc and 64 or 54 local ap=create('ScrollingFrame',{
Active=true,Position=UDim2.fromOffset(0,ao),Size=UDim2.new(1,0,1,-ao),
BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,
ScrollBarImageColor3=u.Muted,ScrollBarImageTransparency=0.55,ScrollingDirection=
Enum.ScrollingDirection.Y,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=
UDim2.new(),Parent=an})addScrollFades(ap,'Background',16)addPadding(ap,i.
PAGE_PAD,i.PAGE_PAD,2,20)if x then ap:SetAttribute(i.ATTR_NO_DRAG,true)end
create('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,C
.Spacing),Parent=ap})ah.List=ap local aq=createEmptyState(an,af.Icon or
'layout-grid',af.EmptyText or'Nothing here yet')local ar=0 ap.ChildAdded:
Connect(function(as)if as:IsA('GuiObject')then ar+=1 aq.Visible=false end end)ap
.ChildRemoved:Connect(function(as)if as:IsA('GuiObject')then ar=math.max(ar-1,0)
aq.Visible=ar<=0 end end)aq.Visible=true ak.MouseEnter:Connect(function()if x
then return end if self._compact then self:_showTooltip(ah.Name,ak)end if self.CurrentTab~=ah and not ah._locked then tween(ah._label,{TextColor3=u.Text,Position=UDim2.fromOffset(ah._labelX+3,0)},0.18,Enum.EasingStyle.Quint)
if ah._icon then tween(ah._icon,{ImageColor3=u.Text},0.15)end end end)ak.
MouseLeave:Connect(function()self:_hideTooltip(ak)if self.CurrentTab~=ah then tween(ah._label,{TextColor3=u.Muted,Position=UDim2.fromOffset(ah._labelX,0)},0.2,Enum.EasingStyle.Quint)if ah._icon then tween(ah._icon,{
ImageColor3=u.Muted},0.2)end end end) ak.MouseButton1Click:Connect(function()i.sound('Tab')i.ring(ak,u.Accent)self:SelectTab(ah)end) if not self._introDone then ak.Visible=false end if ai and not
ai.Opened and not self._compact then ak.Visible=false ak:SetAttribute(i.
ATTR_HIDDEN,true)end if af.Badge~=nil then ah:SetBadge(af.Badge)end self:
_layoutTabButton(ah)if type(af.Build)=='function'then ah._lazyBuild=af.Build end
if af.Locked==true then ah:SetLocked(true,af.LockedReason)end if af.Visible==
false or af.Hidden==true then task.defer(function()ah:SetVisible(false)end)end
pcall(i.tabHoverFx,ah)table.insert(self.Tabs,ah)if#self.Tabs==1 then task.defer(function()if not self.
CurrentTab then self:SelectTab(ah)end end)end return ah end aa.CreateTab=aa.Tab
function aa:_placeIndicator(ad)local ae=self.Indicator if not ad or not ad.
_button or self._destroyed then return end if ae.Parent~=ad._button then ae.
Parent=ad._button end if ae.Visible and not instantUI()then ae.BackgroundTransparency=1 tween(ae,{BackgroundTransparency=0.86},0.3,Enum.EasingStyle.Quint)else ae.BackgroundTransparency=0.86 end ae.Visible=true end
function aa:SetBlur()removeLeftoverBlur()end 
--KODUI_FX2_BEGIN
h.ClickFx=true
h.CardSpot=true
local function fx2Visible(c,root)
 local n=c
 while n and n~=root do
  if n:IsA('GuiObject')and not n.Visible then return false end
  n=n.Parent
 end
 return n==root
end
function i.cardSpot(c)
 if c:GetAttribute('KodUISpot')then return end
 if not(c:IsA('Frame')or c:IsA('TextButton'))then return end
 if c:FindFirstChildOfClass('UIListLayout')or c:FindFirstChildOfClass('UIGridLayout')then return end
 c:SetAttribute('KodUISpot',true)
 local clip=create('Frame',{Name='SpotClip',Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,ClipsDescendants=true,Active=false,ZIndex=c.ZIndex,Parent=c})
 local holder=create('Frame',{Name='SpotHolder',Size=UDim2.fromOffset(0,0),BackgroundTransparency=1,BorderSizePixel=0,Active=false,Parent=clip})
 local rings={}
 for k,sz in ipairs({150,96,52})do
  local r=create('Frame',{Name='Spot'..k,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(sz,sz),BackgroundColor3=u.Accent,BackgroundTransparency=1,BorderSizePixel=0,Active=false,Parent=holder})
  addCorner(r,UDim.new(1,0))
  rings[k]=r
 end
 local goals={0.95,0.92,0.88}
 local function place()
  local m=getMousePosition()
  local ap,as=c.AbsolutePosition,c.AbsoluteSize
  if as.X<=0 or as.Y<=0 then return end
  holder.Position=UDim2.fromScale((m.X-ap.X)/as.X,(m.Y-ap.Y)/as.Y)
 end
 c.MouseEnter:Connect(function()
  if x or instantUI()or h.CardSpot==false then return end
  place()
  for k,r in ipairs(rings)do tween(r,{BackgroundTransparency=goals[k]},0.2,Enum.EasingStyle.Quint)end
 end)
 c.MouseMoved:Connect(function()
  if x or h.CardSpot==false then return end
  place()
 end)
 c.MouseLeave:Connect(function()
  for _,r in ipairs(rings)do tween(r,{BackgroundTransparency=1},0.3,Enum.EasingStyle.Quint)end
 end)
end
function i.cardWave(tab)
 if instantUI()or not tab or not tab.List or not tab.List.Parent then return end
 local list=tab.List
 local items={}
 for _,d in ipairs(list:GetDescendants())do
  if #items>=40 then break end
  if d:GetAttribute('KodUICard')then
   pcall(i.cardSpot,d)
   if fx2Visible(d,list)then
    local st=d:FindFirstChildOfClass('UIStroke')
    if st then table.insert(items,{d,st})end
   end
  end
 end
 table.sort(items,function(p,q)return p[1].AbsolutePosition.Y<q[1].AbsolutePosition.Y end)
 for idx,it in ipairs(items)do
  if idx>14 then break end
  local st=it[2]
  task.delay(0.05*idx,function()
   if not st.Parent then return end
   local col,tr=st.Color,st.Transparency
   st.Color=u.Accent
   st.Transparency=math.min(tr,0.15)
   tween(st,{Color=col,Transparency=tr},0.7,Enum.EasingStyle.Quint)
  end)
 end
end
do
 local baseFx=i.tabSelectFx
 function i.tabSelectFx(win,tab)
  baseFx(win,tab)
  pcall(i.cardWave,tab)
 end
end
function i.tabHover(win,t)
 local btn=t._button
 if not btn or btn:FindFirstChild('HoverBar')then return end
 local bar=create('Frame',{Name='HoverBar',AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,2,0.5,0),Size=UDim2.fromOffset(3,0),BackgroundColor3=u.Accent,BorderSizePixel=0,Active=false,ZIndex=btn.ZIndex+2,Parent=btn})
 addCorner(bar,UDim.new(1,0))
 btn.MouseEnter:Connect(function()
  if x or instantUI()or win.CurrentTab==t then return end
  tween(bar,{Size=UDim2.fromOffset(3,16)},0.18,Enum.EasingStyle.Quint)
 end)
 btn.MouseLeave:Connect(function()
  tween(bar,{Size=UDim2.fromOffset(3,0)},0.2,Enum.EasingStyle.Quint)
 end)
 btn.MouseButton1Click:Connect(function()tween(bar,{Size=UDim2.fromOffset(3,0)},0.15)end)
end
do
 local baseTab=aa.Tab
 function aa:Tab(...)
  local t=baseTab(self,...)
  if type(t)=='table'then pcall(i.tabHover,self,t)end
  return t
 end
end
function i.clickFx(win)
 local conn
 conn=b.InputBegan:Connect(function(input)
  if win._destroyed or not win.Body or not win.Body.Parent then conn:Disconnect()return end
  if h.ClickFx==false or instantUI()or not isPress(input)then return end
  local body=win.Body
  if not body.Visible then return end
  local m=getMousePosition()
  if not pointInside(m,body)then return end
  local ap,as=body.AbsolutePosition,body.AbsoluteSize
  if as.X<=0 or as.Y<=0 then return end
  local ring=create('Frame',{Name='ClickRing',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale((m.X-ap.X)/as.X,(m.Y-ap.Y)/as.Y),Size=UDim2.fromOffset(6,6),BackgroundTransparency=1,BorderSizePixel=0,Active=false,ZIndex=800,Parent=body})
  addCorner(ring,UDim.new(1,0))
  local st=addStroke(ring,u.Accent)
  st.Thickness=2
  st.Transparency=0.15
  tween(ring,{Size=UDim2.fromOffset(44,44)},0.45,Enum.EasingStyle.Quint)
  tween(st,{Transparency=1},0.45,Enum.EasingStyle.Quad)
  task.delay(0.5,function()ring:Destroy()end)
 end)
end
do
 local baseApply=i.applyBackdrop
 function i.applyBackdrop(win)
  baseApply(win)
  if not win._clickFx and not win._destroyed then
   win._clickFx=true
   pcall(i.clickFx,win)
  end
 end
end
--KODUI_FX2_END
--KODUI_FX3_BEGIN
h.Performance=false
h.AutoPerformance=false
function h:SetPerformance(v)
 v=v==true
 if v==h.Performance then return end
 h.Performance=v
 if v then
  h._perfPrev={Animations=h.Animations,Particles=h.Particles,Washes=h.Washes,BackdropFx=h.BackdropFx,ClickFx=h.ClickFx,CardSpot=h.CardSpot}
  h:SetAnimations(false)
  h:SetParticles(false)
  h:SetWashes(false)
  h:SetBackdropFx(false)
  h.ClickFx=false
  h.CardSpot=false
 else
  local p=h._perfPrev or{}
  h:SetAnimations(p.Animations~=false)
  h:SetParticles(p.Particles~=false)
  h:SetWashes(p.Washes~=false)
  h:SetBackdropFx(p.BackdropFx~=false)
  h.ClickFx=p.ClickFx~=false
  h.CardSpot=p.CardSpot~=false
 end
end
function h:SetAutoPerformance(v)h.AutoPerformance=v~=false end
function i.fpsWatch()
 if h._fpsWatch then return end
 h._fpsWatch=true
 local acc,frames,low=0,0,0
 local conn
 conn=d.Heartbeat:Connect(function(dt)
  if #h.Windows==0 then conn:Disconnect()h._fpsWatch=false return end
  acc=acc+dt
  frames=frames+1
  if acc>=3 then
   local fps=frames/acc
   acc,frames=0,0
   if h.AutoPerformance~=false and not h.Performance and h.Animations==true then
    if fps<20 then low=low+1 else low=0 end
    if low>=3 then
     low=0
     h:SetPerformance(true)
     pcall(function()h:Notify({Title='Low FPS detected',Content='Performance mode is on. Turn it off in Settings.',Duration=5})end)
    end
   else
    low=0
   end
  end
 end)
end
function i.cycleTab(win,dir)
 if win._destroyed or not win.Tabs then return end
 local list={}
 for _,t in ipairs(win.Tabs)do
  if not t._userHidden then table.insert(list,t)end
 end
 if #list<2 then return end
 local cur=table.find(list,win.CurrentTab)or 0
 local nxt=cur==0 and 1 or((cur-1+dir)%#list)+1
 win:SelectTab(list[nxt])
end
function i.winFx3(win)
 local function ready()
  return not win._destroyed and win.Open and not win.Minimized and not win._dialog and win.Body and win.Body.Parent
 end
 -- PC: Ctrl+Tab / Ctrl+Left / Ctrl+Right change tab
 table.insert(win._connections,b.InputBegan:Connect(function(input,processed)
  if input.UserInputType~=Enum.UserInputType.Keyboard or not ready()then return end
  if b:GetFocusedTextBox()then return end
  local ctrl=b:IsKeyDown(Enum.KeyCode.LeftControl)or b:IsKeyDown(Enum.KeyCode.RightControl)
  if not ctrl then return end
  local k=input.KeyCode
  if k==Enum.KeyCode.Tab then
   local back=b:IsKeyDown(Enum.KeyCode.LeftShift)or b:IsKeyDown(Enum.KeyCode.RightShift)
   i.cycleTab(win,back and-1 or 1)
  elseif k==Enum.KeyCode.Right then i.cycleTab(win,1)
  elseif k==Enum.KeyCode.Left then i.cycleTab(win,-1)
  end
 end))
 -- Mobile: swipe in from the left/right edge of the content to change tab
 local start,startT
 table.insert(win._connections,b.InputBegan:Connect(function(input)
  if input.UserInputType~=Enum.UserInputType.Touch or not ready()or not win.Content then return end
  local pos=Vector2.new(input.Position.X,input.Position.Y)
  local ap,as=win.Content.AbsolutePosition,win.Content.AbsoluteSize
  local inY=pos.Y>=ap.Y and pos.Y<=ap.Y+as.Y
  local edge=math.clamp(as.X*0.07,16,36)
  if inY and pos.X>=ap.X and pos.X<=ap.X+edge then start,startT=pos,{input,-1}
  elseif inY and pos.X<=ap.X+as.X and pos.X>=ap.X+as.X-edge then start,startT=pos,{input,1}
  else start,startT=nil,nil end
 end))
 table.insert(win._connections,b.InputEnded:Connect(function(input)
  if input.UserInputType~=Enum.UserInputType.Touch or not start or not startT or startT[1]~=input then return end
  local dx=input.Position.X-start.X
  local dy=input.Position.Y-start.Y
  local dir=startT[2]
  start,startT=nil,nil
  if math.abs(dx)>=70 and math.abs(dx)>math.abs(dy)*2 and((dir==-1 and dx>0)or(dir==1 and dx<0))and ready()then
   i.cycleTab(win,dir)
  end
 end))
 -- Double click / double tap the logo area: minimize
 local hdr=win._sidebar and win._sidebar:FindFirstChild('Header')
 if hdr then
  local last=0
  hdr.InputBegan:Connect(function(input)
   if not isPress(input)then return end
   local now=time()
   if now-last<0.35 and ready()then
    last=0
    win:Minimize(true)
   else
    last=now
   end
  end)
 end
end
do
 local baseApply3=i.applyBackdrop
 function i.applyBackdrop(win)
  baseApply3(win)
  if not win._fx3 and not win._destroyed then
   win._fx3=true
   pcall(i.winFx3,win)
   pcall(i.fpsWatch)
  end
 end
end
--KODUI_FX3_END
--KODUI_FX4_BEGIN
h.AnimSpeed=1
h.CursorTrail=false
function h:SetAnimSpeed(v)h.AnimSpeed=math.clamp(tonumber(v)or 1,0.4,2.5)end
function h:SetCursorTrail(v)h.CursorTrail=v==true end
function i.trailFx(win)
 if x then return end
 local last,lastT=nil,0
 local conn
 conn=d.Heartbeat:Connect(function()
  if win._destroyed or not win.Body or not win.Body.Parent then conn:Disconnect()return end
  if not h.CursorTrail or instantUI()or not win.Open or win.Minimized then last=nil return end
  local now=time()
  if now-lastT<0.04 then return end
  local m=getMousePosition()
  local body=win.Body
  if not pointInside(m,body)then last=nil return end
  if last and(m-last).Magnitude<8 then return end
  last,lastT=m,now
  local ap,as=body.AbsolutePosition,body.AbsoluteSize
  if as.X<=0 or as.Y<=0 then return end
  local dot=create('Frame',{Name='Trail',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale((m.X-ap.X)/as.X,(m.Y-ap.Y)/as.Y),Size=UDim2.fromOffset(7,7),BackgroundColor3=u.Accent,BackgroundTransparency=0.35,BorderSizePixel=0,Active=false,ZIndex=790,Parent=body})
  addCorner(dot,UDim.new(1,0))
  tween(dot,{Size=UDim2.fromOffset(1,1),BackgroundTransparency=1},0.45,Enum.EasingStyle.Quad)
  task.delay(0.5,function()dot:Destroy()end)
 end)
end
do
 local baseApply4=i.applyBackdrop
 function i.applyBackdrop(win)
  baseApply4(win)
  if not win._fx4 and not win._destroyed then
   win._fx4=true
   pcall(i.trailFx,win)
  end
 end
end
--KODUI_FX4_END
--KODUI_FX5_BEGIN
function K:SetBadge(text,color)
 local btn=self._button
 if not btn or not btn.Parent then return self end
 local old=btn:FindFirstChild('KodUIBadge')
 if text==nil or text==false or text==''then
  if old then
   tween(old,{BackgroundTransparency=1},0.15)
   task.delay(0.16,function()if old.Parent then old:Destroy()end end)
  end
  return self
 end
 text=tostring(text)
 local custom=typeof(color)=='Color3'
 if not old then
  old=create('Frame',{Name='KodUIBadge',AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),Size=UDim2.fromOffset(0,16),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=custom and color or u.Accent,BorderSizePixel=0,Active=false,ZIndex=btn.ZIndex+4,Parent=btn})
  addCorner(old,UDim.new(0,8))
  addPadding(old,6,6,0,0)
  createLabel({Name='Text',Size=UDim2.fromOffset(0,16),AutomaticSize=Enum.AutomaticSize.X,Text=text,TextSize=10,FontFace=w.Bold,TextColor3=Color3.new(1,1,1),TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=Enum.TextTruncate.None,ZIndex=btn.ZIndex+5,Parent=old})
  i.pop(old,0.4,0.35)
 else
  local lbl=old:FindFirstChild('Text')
  if lbl then lbl.Text=text end
  old.BackgroundTransparency=0
  i.pop(old,0.8,0.25)
 end
 if custom then
  old:SetAttribute(i.ATTR_NO_THEME,true)
  old.BackgroundColor3=color
 end
 return self
end
function aa:SetProgress(p,text)
 if self._destroyed or not self.Body then return end
 local bar=self._progress
 if p==nil or p==false then
  if bar and bar.Parent then
   tween(bar.Fill,{BackgroundTransparency=1},0.25)
   tween(bar.Track,{BackgroundTransparency=1},0.25)
   tween(bar.Label,{TextTransparency=1},0.25)
   task.delay(0.3,function()if bar.Root.Parent then bar.Root.Visible=false end end)
  end
  return
 end
 p=math.clamp(tonumber(p)or 0,0,1)
 if not bar or not bar.Root.Parent then
  local root=create('Frame',{Name='KodUIProgress',AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),Size=UDim2.new(1,0,0,3),BackgroundTransparency=1,BorderSizePixel=0,Active=false,ZIndex=850,Parent=self.Body})
  local track=create('Frame',{Name='Track',Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=0.5,BorderSizePixel=0,Active=false,ZIndex=850,Parent=root})
  local fill=create('Frame',{Name='Fill',Size=UDim2.fromScale(0,1),BackgroundColor3=u.Accent,BorderSizePixel=0,Active=false,ZIndex=851,Parent=root})
  pcall(i.accentGrad,fill,0,'ab')
  local label=createLabel({Name='Label',AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,10,0,-4),Size=UDim2.fromOffset(300,14),Text='',TextSize=11,FontFace=w.Medium,TextColor3=u.Muted,Active=false,ZIndex=851,Parent=root})
  bar={Root=root,Track=track,Fill=fill,Label=label}
  self._progress=bar
 end
 bar.Root.Visible=true
 bar.Track.BackgroundTransparency=0.5
 bar.Label.TextTransparency=0
 if bar.Fill.BackgroundTransparency>0.99 then bar.Fill.BackgroundTransparency=0 end
 if text~=nil then bar.Label.Text=tostring(text)end
 tween(bar.Fill,{Size=UDim2.fromScale(p,1)},0.3,Enum.EasingStyle.Quint)
end
function h:SetProgress(p,text)
 local win=h.Windows[#h.Windows]
 if win then win:SetProgress(p,text)end
end
--KODUI_FX5_END

--KODUI_THEMES2_BEGIN
h.Floaters=true
h.ThemeDecor={}
local function mkTheme(bg,acc,warm)
 local function C3(t)return Color3.fromRGB(math.clamp(math.floor(t[1]),0,255),math.clamp(math.floor(t[2]),0,255),math.clamp(math.floor(t[3]),0,255))end
 local function add(t,n)return{t[1]+n,t[2]+n,t[3]+n}end
 local function mix(a2,b2,k)return{a2[1]+(b2[1]-a2[1])*k,a2[2]+(b2[2]-a2[2])*k,a2[3]+(b2[3]-a2[3])*k}end
 local white={255,255,255}
 local text=mix(white,acc,0.07)
 return withStatusColors({
  Background=C3(bg),Surface=C3(add(bg,3)),Surface2=C3(add(bg,12)),Surface3=C3(add(bg,22)),
  Stroke=C3(add(bg,18)),StrokeHover=C3(add(mix(bg,acc,0.4),14)),
  Accent=C3(acc),AccentDark=C3(mix(bg,acc,0.12)),
  Text=C3(text),Muted=C3(mix(text,bg,0.38)),Glow=C3(mix(acc,white,0.72))
 })
end
local newThemes={}
for _,t in ipairs(newThemes)do
 if not h.Themes[t[1]]then h.Themes[t[1]]=mkTheme(t[2],t[3])end
 if not h.ThemeDecor[t[1]]then h.ThemeDecor[t[1]]={Floaters=t[4]}end
end
local oldDecor={}
for n,l in pairs(oldDecor)do if h.Themes[n]and not h.ThemeDecor[n]then h.ThemeDecor[n]={Floaters=l}end end
function i.floaters(win)
 if win._destroyed or not win.Body then return end
 if win._floatConn then pcall(function()win._floatConn:Disconnect()end)win._floatConn=nil end
 if win._floaters then pcall(function()win._floaters:Destroy()end)win._floaters=nil end
 local cfg=h.ThemeDecor[h.ThemeName]or{}
 local list=cfg.Floaters
 local dec=h.DecorOverride
 if dec==nil then dec=cfg.Decor end
 if dec==false then dec=nil end
 if h.Floaters==false or not((list and #list>0)or dec)then return end
 local parent=win._bgClip or win.Body
 local box=create('Frame',{Name='Floaters',Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,ClipsDescendants=true,ZIndex=win._bgClip and 1 or 0,Active=false,Parent=parent})
 box:SetAttribute(i.ATTR_NO_THEME,true)
 win._floaters=box
 local sine=Enum.EasingStyle.Sine
 local inout=Enum.EasingDirection.InOut
 if list and #list>0 and h.Particles~=false and not h.Performance then
  for k=1,12 do
   local x0=0.04+math.random()*0.92
   local item=list[(k-1)%#list+1]
   local obj
   if item=='paw'and i.drawPet then
    local sz=math.random(16,26)
    obj=i.drawPet('paw',sz,'light',1,0.45)
    obj.AnchorPoint=Vector2.new(0.5,0.5)
    obj.Position=UDim2.fromScale(x0,1.08)
    obj.Parent=box
   else
    obj=create('TextLabel',{Name='Floater',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(x0,1.08),Size=UDim2.fromOffset(36,36),BackgroundTransparency=1,Text=item,TextSize=math.random(15,27),TextTransparency=0.4,TextColor3=Color3.new(1,1,1),ZIndex=1,Parent=box})
   end
   obj:SetAttribute(i.ATTR_NO_THEME,true)
   local goal={Position=UDim2.fromScale(math.clamp(x0+(math.random()-0.5)*0.22,0.02,0.98),-0.12)}
   if obj:IsA('TextLabel')then goal.TextTransparency=1 end
   i.loop(obj,TweenInfo.new(9+math.random()*8,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,-1,false,math.random()*9),goal)
   obj.Rotation=-math.random(8,18)
   i.loop(obj,TweenInfo.new(1.8+math.random()*2,sine,inout,-1,true),{Rotation=math.random(8,18)})
  end
 end
 if dec and type(dec)=='table'and dec.Id then
  local cols,rows=dec.Cols or 1,dec.Rows or 1
  local fw,fh=dec.FrameWidth or dec.W,dec.FrameHeight or dec.H
  local frames=dec.Frames or cols*rows
  local sz=dec.Size or 96
  local ratio=(fw and fh)and(fh/fw)or 1
  local anc=dec.Anchor or'BottomRight'
  local ax=(anc=='BottomLeft'or anc=='TopLeft')and 0 or 1
  local ay=(anc=='TopLeft'or anc=='TopRight')and 0 or 1
  local img=create('ImageLabel',{Name='Decor',AnchorPoint=Vector2.new(ax,ay),Position=UDim2.new(ax,ax==0 and 10 or-10,ay,ay==0 and 10 or-10),Size=UDim2.fromOffset(sz,sz*ratio),BackgroundTransparency=1,Image='rbxassetid://'..tostring(dec.Id):gsub('rbxassetid://',''),ImageTransparency=dec.Transparency or 0.15,ScaleType=Enum.ScaleType.Fit,ZIndex=2,Parent=box})
  img:SetAttribute(i.ATTR_NO_THEME,true)
  if cols*rows>1 and fw and fh then
   img.ImageRectSize=Vector2.new(fw,fh)
   local acc,fi=0,0
   local conn
   conn=d.Heartbeat:Connect(function(dt)
    if not img.Parent then conn:Disconnect()return end
    if instantUI()then return end
    acc=acc+dt
    local step=1/math.max(1,dec.FPS or 8)
    if acc>=step then
     acc=acc-step*math.floor(acc/step)
     fi=(fi+1)%math.max(1,frames)
     img.ImageRectOffset=Vector2.new((fi%cols)*fw,math.floor(fi/cols)*fh)
    end
   end)
   win._floatConn=conn
  end
  local off=ay==0 and 6 or-6
  i.loop(img,TweenInfo.new(2.4,sine,inout,-1,true),{Position=UDim2.new(ax,ax==0 and 10 or-10,ay,(ay==0 and 10 or-10)+off)})
 end
end
function i.refreshFloaters()
 for _,win in ipairs(h.Windows)do pcall(i.floaters,win)end
end
function h:SetThemeDecor(name,tbl)
 h.ThemeDecor[tostring(name)]=tbl or nil
 i.refreshFloaters()
end
function h:SetDecor(tbl)
 if tbl==false then h.DecorOverride=false elseif type(tbl)=='table'then h.DecorOverride=tbl else h.DecorOverride=nil end
 i.refreshFloaters()
end
function h:SetFloaters(v)h.Floaters=v~=false i.refreshFloaters()end
table.insert(h._themeListeners,i.refreshFloaters)
do
 local baseApply5=i.applyBackdrop
 function i.applyBackdrop(win)
  baseApply5(win)
  if not win._fx5 and not win._destroyed then
   win._fx5=true
   pcall(i.floaters,win)
   if not h._spWrapped and type(h.SetParticles)=='function'then
    h._spWrapped=true
    local baseSP=h.SetParticles
    h.SetParticles=function(...)local r=baseSP(...)i.refreshFloaters()return r end
   end
  end
 end
end
--KODUI_THEMES2_END
--KODUI_CAT_BEGIN
h.CatDecor=false
i.petParts={}
local WHITE,BLACK=Color3.new(1,1,1),Color3.new(0,0,0)
function i.petColorOf(kind)
 local a2=u.Accent
 if kind=='main'then return a2:Lerp(WHITE,0.1)
 elseif kind=='shade'then return a2:Lerp(BLACK,0.38)
 elseif kind=='light'then return a2:Lerp(WHITE,0.62)
 elseif kind=='dim'then return a2:Lerp(u.Background,0.4)
 elseif kind=='eye'then return u.Background:Lerp(BLACK,0.65)
 elseif kind=='line'then return a2:Lerp(BLACK,0.62)
 elseif kind=='ink'then return u.Background:Lerp(a2,0.22):Lerp(BLACK,0.1)
 elseif kind=='ink2'then return Color3.fromRGB(30,30,34):Lerp(a2,0.08)
 elseif kind=='rim'then return a2:Lerp(u.Background,0.5)
 elseif kind=='glow'then return a2:Lerp(WHITE,0.3)
 elseif kind=='cream'then return Color3.fromRGB(250,242,230):Lerp(a2,0.1)
 elseif kind=='creamShade'then return Color3.fromRGB(250,242,230):Lerp(a2,0.1):Lerp(BLACK,0.2)
 elseif kind=='patchA'then return a2
 elseif kind=='patchB'then return a2:Lerp(BLACK,0.5)
 elseif kind=='pink'then return Color3.fromRGB(255,160,185):Lerp(a2,0.2)
 elseif kind=='pinkDark'then return Color3.fromRGB(255,160,185):Lerp(a2,0.2):Lerp(BLACK,0.35)
 elseif kind=='gold'then return Color3.fromRGB(255,212,90)
 elseif kind=='bamboo'then return Color3.fromRGB(110,190,100):Lerp(a2,0.12)
 elseif kind=='shadow'then return BLACK
 end
 return WHITE
end
function i.petRecolor()
 local keep={}
 for _,pp in ipairs(i.petParts)do
  if pp[1].Parent then
   pp[1][pp[3]or'BackgroundColor3']=i.petColorOf(pp[2])
   table.insert(keep,pp)
  end
 end
 i.petParts=keep
end
table.insert(h._themeListeners,i.petRecolor)
-- every pet is drawn from rounded frames in a square root with scale coordinates
local function newPart(size,tone,z,alpha0)
 return function(par,kind,layer,cx,cy,w,hh,rot,a,round,stroke)
  if tone=='dim'and kind~='eye'then kind='dim'stroke=nil end
  local f=create('Frame',{BackgroundColor3=i.petColorOf(kind),BackgroundTransparency=a or alpha0 or 0,BorderSizePixel=0,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(cx,cy),Size=UDim2.fromScale(w,hh),Rotation=rot or 0,ZIndex=z+layer,Active=false,Parent=par})
  f:SetAttribute(i.ATTR_NO_THEME,true)
  addCorner(f,UDim.new(round or 0.5,0))
  table.insert(i.petParts,{f,kind,'BackgroundColor3'})
  if stroke and tone~='dim'then
   local sk=create('UIStroke',{Color=i.petColorOf(stroke),Thickness=math.max(1,size*0.018),Transparency=alpha0 or 0,Parent=f})
   table.insert(i.petParts,{sk,stroke,'Color'})
  end
  return f
 end
end
function i.drawPet(kind,size,tone,z,alpha,species)
 tone=tone or'main'
 z=z or 1
 species=species or'cat'
 local root=create('Frame',{Name='Pet',BackgroundTransparency=1,BorderSizePixel=0,Size=UDim2.fromOffset(size,size),ZIndex=z,Active=false})
 local P=newPart(size,tone,z,alpha)
 local sine=Enum.EasingStyle.Sine
 local inout=Enum.EasingDirection.InOut
 local anim=size>=40 and tone~='dim'
 local function L(inst,t,goal,delay)
  if anim then i.loop(inst,TweenInfo.new(t,sine,inout,-1,true,delay or 0),goal)end
 end
 -- UI rotation turns around the centre of a frame, so every joint is a square frame
 -- centred on the joint and the limb is drawn as a child that reaches out of it
 local function chain(par,layer,x,y,rot0,specs,fillKind,outline,inner)
  local th=0.011
  local parent,pS,px,py,first=par,1,x,y,true
  for _,sp in ipairs(specs)do
   local S=2*sp[1]+0.12
   local rel=first and S or S/pS
   local r0=(first and rot0 or 0)+sp[3]
   local j=create('Frame',{Name='Joint',BackgroundTransparency=1,BorderSizePixel=0,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(px,py),Size=UDim2.fromScale(rel,rel),Rotation=r0-sp[4],ZIndex=z+layer,Active=false,Parent=parent})
   local k=outline and'line'or(sp[7]or fillKind)
   local w,l=sp[2],sp[1]
   if outline then w,l=w+2*th,l+2*th end
   if inner then w,l=w*inner,l*0.8 k=sp[8]or'pink' end
   P(j,k,0,0.5,0.5-(sp[1]/2)/S,w/S,l/S,0)
   if anim then i.loop(j,TweenInfo.new(sp[5]or 1,sine,inout,-1,true,sp[6]or 0),{Rotation=r0+sp[4]})end
   parent,pS,px,py,first=j,S,0.5,0.5-0.9*sp[1]/S,false
  end
 end
 local function taper(n,lq,w0,w1,bias,a0,a1,per)
  local t={}
  for k=1,n do
   local f=(k-1)/math.max(1,n-1)
   t[k]={lq,w0+(w1-w0)*f,k==1 and 0 or bias,a0+(a1-a0)*f,per,(k-1)*0.08}
  end
  return t
 end
 local function eye(par,layer,cx,cy,w,hh,delay,ek)
  local e=P(par,ek or'eye',layer,cx,cy,w,hh)
  if tone~='dim'and(ek==nil or ek=='eye')then
   local h1=create('Frame',{BackgroundColor3=WHITE,BorderSizePixel=0,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.64,0.3),Size=UDim2.fromScale(0.36,0.34),ZIndex=z+layer+1,Active=false,Parent=e})
   addCorner(h1,UDim.new(0.5,0))
   local h2=create('Frame',{BackgroundColor3=WHITE,BorderSizePixel=0,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.3,0.72),Size=UDim2.fromScale(0.17,0.16),ZIndex=z+layer+1,Active=false,Parent=e})
   addCorner(h2,UDim.new(0.5,0))
  end
  if anim then i.loop(e,TweenInfo.new(0.09,sine,inout,-1,true,delay or 2.6),{Size=UDim2.fromScale(w,0.012)})end
  return e
 end
 local function whiskers(par,layer,hy,k)
  for n=-1,1 do
   P(par,k,layer,0.215,hy+n*0.03,0.2,0.01,n*9,0.3,0)
   P(par,k,layer,0.785,hy+n*0.03,0.2,0.01,-n*9,0.3,0)
  end
 end
 -- three toe beans on a paw
 local function toes(cx,cy,k,sk)
  P(root,k,9,cx-0.045,cy-0.002,0.04,0.04,0,nil,nil,sk)
  P(root,k,9,cx,cy+0.005,0.04,0.04,0,nil,nil,sk)
  P(root,k,9,cx+0.045,cy-0.002,0.04,0.04,0,nil,nil,sk)
 end
 local function headNode()
  local g=create('Frame',{Name='Head',BackgroundTransparency=1,BorderSizePixel=0,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromScale(1,1),Rotation=-4,ZIndex=z+12,Active=false,Parent=root})
  L(g,3.2,{Rotation=4})
  return g
 end
 -- ===== paw icon =====
 if kind=='paw'then
  P(root,'main',0,0.5,0.7,0.54,0.44)
  P(root,'main',0,0.16,0.45,0.2,0.26,-20)
  P(root,'main',0,0.38,0.22,0.2,0.28,-6)
  P(root,'main',0,0.62,0.22,0.2,0.28,6)
  P(root,'main',0,0.84,0.45,0.2,0.26,20)
  return root
 end
 -- ===== small head icon (tab badge / slider knob) =====
 if kind=='head'then
  if species=='bunny'then
   P(root,'cream',0,0.34,0.2,0.2,0.46,-8)
   P(root,'cream',0,0.66,0.2,0.2,0.46,8)
   P(root,'pink',0,0.34,0.22,0.09,0.32,-8)
   P(root,'pink',0,0.66,0.22,0.09,0.32,8)
   P(root,'cream',1,0.5,0.62,0.8,0.62)
  elseif species=='dog'then
   P(root,'shade',0,0.12,0.5,0.22,0.46,14)
   P(root,'shade',0,0.88,0.5,0.22,0.46,-14)
   P(root,'main',1,0.5,0.55,0.74,0.66)
   P(root,'cream',2,0.5,0.7,0.4,0.3)
  elseif species=='panda'then
   P(root,'ink2',0,0.2,0.2,0.26,0.26)
   P(root,'ink2',0,0.8,0.2,0.26,0.26)
   P(root,'cream',1,0.5,0.58,0.84,0.7)
   P(root,'ink2',2,0.33,0.54,0.2,0.26,24)
   P(root,'ink2',2,0.67,0.54,0.2,0.26,-24)
  else
   local bk=species=='blackcat'and'ink'or species=='calico'and'cream'or'main'
   P(root,species=='calico'and'patchA'or bk,0,0.22,0.22,0.28,0.28,45,nil,0.2)
   P(root,species=='calico'and'patchB'or bk,0,0.78,0.22,0.28,0.28,45,nil,0.2)
   P(root,bk,1,0.5,0.58,0.86,0.68)
  end
  local ek=species=='blackcat'and'glow'or nil
  if species=='panda'then
   P(root,'cream',3,0.35,0.54,0.08,0.1)
   P(root,'cream',3,0.65,0.54,0.08,0.1)
  else
   P(root,ek or'eye',3,0.34,0.56,0.1,0.14)
   P(root,ek or'eye',3,0.66,0.56,0.1,0.14)
  end
  P(root,species=='dog'and'ink'or species=='panda'and'ink2'or'pink',3,0.5,0.7,0.1,0.07)
  return root
 end
 -- ===== full sitting pets =====
 P(root,'shadow',0,0.5,0.985,0.64,0.05,0,0.7)
 if species=='dog'then
  -- tail: four tapered segments that whip when it wags
  local ts=taper(4,0.085,0.115,0.075,-9,8,14,0.36)
  chain(root,1,0.86,0.9,60,ts,'main',true)
  chain(root,2,0.86,0.9,60,ts,'main',false)
  -- hind legs: thigh + foot + toes
  P(root,'main',3,0.27,0.8,0.31,0.35,-12,nil,nil,'line')
  P(root,'main',3,0.73,0.8,0.31,0.35,12,nil,nil,'line')
  P(root,'cream',4,0.21,0.955,0.22,0.085,0,nil,nil,'line')
  P(root,'cream',4,0.79,0.955,0.22,0.085,0,nil,nil,'line')
  local body=P(root,'main',5,0.5,0.68,0.5,0.56,0,nil,nil,'line')
  L(body,1.5,{Size=UDim2.fromScale(0.5,0.585)})
  P(root,'cream',6,0.5,0.77,0.26,0.36)
  P(root,'shade',6,0.7,0.66,0.15,0.2,15,0.3)
  -- fur tufts on the chest
  P(root,'cream',7,0.46,0.6,0.06,0.1,18)
  P(root,'cream',7,0.54,0.6,0.06,0.1,-18)
  -- front legs with elbow, forearm, paw and toes
  P(root,'main',7,0.4,0.79,0.14,0.3,3,nil,nil,'line')
  P(root,'main',7,0.6,0.79,0.14,0.3,-3,nil,nil,'line')
  P(root,'cream',8,0.4,0.95,0.18,0.09,0,nil,nil,'line')
  P(root,'cream',8,0.6,0.95,0.18,0.09,0,nil,nil,'line')
  toes(0.4,0.968,'cream','line')
  toes(0.6,0.968,'cream','line')
  P(root,'shade',10,0.5,0.6,0.3,0.05,0,nil,0.5,'line')
  P(root,'gold',11,0.5,0.645,0.07,0.07,0,nil,nil,'line')
  local head=headNode()
  -- floppy ears hang from the top of the head and swing
  local esL={{0.13,0.17,0,4,1.1,0},{0.11,0.15,7,6,1.1,0.12}}
  local esR={{0.13,0.17,0,4,1.1,0.3},{0.11,0.15,-7,6,1.1,0.42}}
  chain(head,1,0.27,0.17,196,esL,'shade',true)
  chain(head,2,0.27,0.17,196,esL,'shade',false)
  chain(head,1,0.73,0.17,164,esR,'shade',true)
  chain(head,2,0.73,0.17,164,esR,'shade',false)
  P(head,'main',3,0.5,0.34,0.54,0.42,0,nil,nil,'line')
  P(head,'shade',4,0.63,0.32,0.17,0.17)
  P(head,'cream',4,0.5,0.45,0.3,0.2)
  P(head,'light',5,0.42,0.2,0.18,0.06,-8,0.7)
  P(head,'cream',5,0.385,0.245,0.05,0.035,0,0.1)
  P(head,'cream',5,0.615,0.245,0.05,0.035,0,0.1)
  eye(head,5,0.385,0.33,0.075,0.1)
  eye(head,5,0.615,0.33,0.075,0.1)
  P(head,'ink',6,0.5,0.4,0.11,0.07,0)
  P(head,'white',7,0.48,0.385,0.03,0.014,0,0.3)
  P(head,'line',6,0.5,0.45,0.008,0.04,0)
  P(head,'line',6,0.47,0.475,0.04,0.012,20,0.1,0.5)
  P(head,'line',6,0.53,0.475,0.04,0.012,-20,0.1,0.5)
  local tongue=P(head,'pink',6,0.5,0.505,0.08,0.1,0,nil,nil,'line')
  L(tongue,0.5,{Size=UDim2.fromScale(0.08,0.07)})
 elseif species=='bunny'then
  -- fluffy tail made of three puffs
  local puff=P(root,'cream',1,0.8,0.88,0.15,0.15,0,nil,nil,'creamShade')
  P(root,'cream',1,0.86,0.83,0.1,0.1,0,nil,nil,'creamShade')
  P(root,'cream',1,0.75,0.82,0.09,0.09,0,nil,nil,'creamShade')
  L(puff,0.6,{Position=UDim2.fromScale(0.81,0.87)})
  -- big hind legs: thigh and a long foot
  P(root,'cream',3,0.26,0.8,0.33,0.36,-14,nil,nil,'creamShade')
  P(root,'cream',3,0.74,0.8,0.33,0.36,14,nil,nil,'creamShade')
  P(root,'cream',4,0.2,0.955,0.26,0.085,0,nil,nil,'creamShade')
  P(root,'cream',4,0.8,0.955,0.26,0.085,0,nil,nil,'creamShade')
  local body=P(root,'cream',5,0.5,0.72,0.44,0.5,0,nil,nil,'creamShade')
  L(body,1.6,{Size=UDim2.fromScale(0.44,0.525)})
  P(root,'pink',6,0.5,0.8,0.2,0.2,0,0.7)
  P(root,'cream',7,0.43,0.82,0.11,0.26,2,nil,nil,'creamShade')
  P(root,'cream',7,0.57,0.82,0.11,0.26,-2,nil,nil,'creamShade')
  P(root,'cream',8,0.43,0.95,0.14,0.08,0,nil,nil,'creamShade')
  P(root,'cream',8,0.57,0.95,0.14,0.08,0,nil,nil,'creamShade')
  toes(0.43,0.967,'cream','creamShade')
  toes(0.57,0.967,'cream','creamShade')
  P(root,'main',10,0.43,0.62,0.09,0.06,-20,nil,0.5,'line')
  P(root,'main',10,0.57,0.62,0.09,0.06,20,nil,0.5,'line')
  P(root,'main',11,0.5,0.625,0.04,0.045,0,nil,0.5,'line')
  local head=headNode()
  local esL={{0.2,0.15,-4,6,1.4,0},{0.15,0.13,-8,8,1.4,0.14}}
  local esR={{0.2,0.15,4,6,1.4,0.4},{0.15,0.13,8,8,1.4,0.55}}
  chain(head,1,0.37,0.3,-4,esL,'cream',true)
  chain(head,2,0.37,0.3,-4,esL,'cream',false)
  chain(head,3,0.37,0.3,-4,esL,'cream',false,0.55)
  chain(head,1,0.63,0.3,4,esR,'cream',true)
  chain(head,2,0.63,0.3,4,esR,'cream',false)
  chain(head,3,0.63,0.3,4,esR,'cream',false,0.55)
  P(head,'cream',4,0.5,0.42,0.5,0.4,0,nil,nil,'creamShade')
  P(head,'light',5,0.42,0.28,0.16,0.05,-8,0.7)
  P(head,'pink',5,0.3,0.5,0.08,0.05,0,0.4)
  P(head,'pink',5,0.7,0.5,0.08,0.05,0,0.4)
  eye(head,6,0.39,0.42,0.07,0.095)
  eye(head,6,0.61,0.42,0.07,0.095)
  local nose=P(head,'pink',6,0.5,0.475,0.055,0.04,0,nil,nil,'line')
  L(nose,0.3,{Size=UDim2.fromScale(0.045,0.034)},1.4)
  P(head,'line',6,0.5,0.505,0.008,0.025,0)
  P(head,'line',6,0.48,0.52,0.03,0.01,20,0.1,0.5)
  P(head,'line',6,0.52,0.52,0.03,0.01,-20,0.1,0.5)
  P(head,'white',6,0.485,0.548,0.028,0.04,0,nil,0.2,'line')
  P(head,'white',6,0.515,0.548,0.028,0.04,0,nil,0.2,'line')
  whiskers(head,6,0.49,'creamShade')
 elseif species=='panda'then
  P(root,'cream',1,0.8,0.9,0.1,0.1,0,nil,nil,'creamShade')
  -- hind legs with round soles
  P(root,'ink2',3,0.28,0.84,0.28,0.3,-10)
  P(root,'ink2',3,0.72,0.84,0.28,0.3,10)
  P(root,'ink2',4,0.25,0.95,0.24,0.09)
  P(root,'ink2',4,0.75,0.95,0.24,0.09)
  P(root,'cream',9,0.25,0.955,0.1,0.05,0,0.3)
  P(root,'cream',9,0.75,0.955,0.1,0.05,0,0.3)
  local body=P(root,'cream',5,0.5,0.7,0.54,0.56,0,nil,nil,'creamShade')
  L(body,1.8,{Size=UDim2.fromScale(0.54,0.585)})
  P(root,'ink2',6,0.5,0.56,0.5,0.1,0,nil,0.5)
  -- arm holding bamboo: upper arm and forearm
  local la={{0.15,0.15,0,2,1.6,0},{0.13,0.13,-16,3,1.6,0.1}}
  chain(root,7,0.3,0.58,196,la,'ink2',true)
  chain(root,8,0.3,0.58,196,la,'ink2',false)
  P(root,'bamboo',9,0.17,0.64,0.05,0.42,-6,nil,0.3,'line')
  P(root,'line',10,0.17,0.5,0.052,0.012,-6,0.1,0)
  P(root,'line',10,0.165,0.66,0.052,0.012,-6,0.1,0)
  P(root,'ink2',11,0.2,0.68,0.12,0.1)
  -- waving arm: forearm swings a lot
  local ra={{0.15,0.15,0,5,0.7,0},{0.13,0.13,-24,24,0.45,0}}
  chain(root,7,0.72,0.58,38,ra,'ink2',true)
  chain(root,8,0.72,0.58,38,ra,'ink2',false)
  local head=headNode()
  P(head,'ink2',1,0.29,0.15,0.17,0.17,0,nil,0.5)
  P(head,'ink2',1,0.71,0.15,0.17,0.17,0,nil,0.5)
  P(head,'cream',3,0.5,0.34,0.54,0.44,0,nil,nil,'creamShade')
  P(head,'light',4,0.42,0.17,0.18,0.05,-8,0.6)
  P(head,'ink2',4,0.37,0.34,0.14,0.19,24)
  P(head,'ink2',4,0.63,0.34,0.14,0.19,-24)
  local e1=P(head,'cream',5,0.375,0.335,0.05,0.07)
  local e2=P(head,'cream',5,0.625,0.335,0.05,0.07)
  P(head,'eye',6,0.38,0.34,0.028,0.04)
  P(head,'eye',6,0.62,0.34,0.028,0.04)
  if anim then
   for _,e in ipairs({e1,e2})do i.loop(e,TweenInfo.new(0.09,sine,inout,-1,true,2.8),{Size=UDim2.fromScale(0.05,0.012)})end
  end
  P(head,'pink',4,0.28,0.47,0.08,0.05,0,0.5)
  P(head,'pink',4,0.72,0.47,0.08,0.05,0,0.5)
  P(head,'ink2',5,0.5,0.43,0.09,0.06)
  P(head,'white',6,0.48,0.415,0.025,0.012,0,0.3)
  P(head,'ink2',5,0.5,0.47,0.008,0.03,0)
  P(head,'ink2',5,0.48,0.49,0.03,0.01,20,0.1,0.5)
  P(head,'ink2',5,0.52,0.49,0.03,0.01,-20,0.1,0.5)
 else
  -- felines: cat, blackcat, calico, kitten
  local bodyK=species=='blackcat'and'ink'or species=='calico'and'cream'or'main'
  local stk=species=='blackcat'and'rim'or'line'
  local bellyK=species=='cat'and'light'or species=='blackcat'and'ink'or'cream'
  local pawK=species=='blackcat'and'ink'or species=='cat'and'light'or'cream'
  local toeK=species=='blackcat'and'rim'or'line'
  local kit=species=='kitten'
  local hw,hhh,hy,bw,bh,by=0.5,0.4,0.34,0.5,0.56,0.68
  if kit then hw,hhh,hy,bw,bh,by=0.6,0.48,0.38,0.42,0.46,0.75 end
  -- tail: tapered chain, striped on the tabby, tipped on the calico
  local ts
  if kit then
   ts=taper(5,0.058,0.1,0.07,-17,4,9,1)
  else
   ts=taper(7,0.066,0.09,0.06,-13,3,10,1.1)
   if species=='cat'then for _,n in ipairs({3,5,7})do ts[n][7]='shade'end end
   if species=='calico'then for n=5,7 do ts[n][7]='patchB'end end
  end
  local tr=kit and 70 or 80
  chain(root,1,0.86,0.9,tr,ts,bodyK,true)
  chain(root,2,0.86,0.9,tr,ts,species=='calico'and'patchA'or bodyK,false)
  -- hind legs: thigh, foot and toes
  P(root,bodyK,3,0.27,0.8,0.31,0.35,-12,nil,nil,stk)
  P(root,bodyK,3,0.73,0.8,0.31,0.35,12,nil,nil,stk)
  P(root,pawK,4,0.21,0.955,0.21,0.085,0,nil,nil,stk)
  P(root,pawK,4,0.79,0.955,0.21,0.085,0,nil,nil,stk)
  local body=P(root,bodyK,5,0.5,by,bw,bh,0,nil,nil,stk)
  L(body,1.7,{Size=UDim2.fromScale(bw,bh+0.025)})
  if species=='blackcat'then
   P(root,'cream',6,0.5,by-0.02,0.1,0.14,0,0.1)
  else
   P(root,bellyK,6,0.5,by+0.07,bw*0.5,bh*0.6,0,0.15)
  end
  if species=='cat'then
   for n=1,3 do
    P(root,'shade',6,0.32,by-0.12+n*0.06,0.09,0.016,-15,0.3,0)
    P(root,'shade',6,0.68,by-0.12+n*0.06,0.09,0.016,15,0.3,0)
   end
  elseif species=='calico'then
   P(root,'patchA',6,0.42,by-0.05,0.16,0.2)
   P(root,'patchB',6,0.66,by+0.05,0.17,0.2)
  end
  -- front legs: forearm, paw and toes
  P(root,bodyK,7,0.4,0.79,0.13,0.3,3,nil,nil,stk)
  P(root,bodyK,7,0.6,0.79,0.13,0.3,-3,nil,nil,stk)
  P(root,pawK,8,0.4,0.95,0.17,0.09,0,nil,nil,stk)
  P(root,pawK,8,0.6,0.95,0.17,0.09,0,nil,nil,stk)
  toes(0.4,0.968,pawK,toeK)
  toes(0.6,0.968,pawK,toeK)
  if kit then
   P(root,'shade',10,0.5,0.6,0.26,0.045,0,nil,0.5,'line')
   P(root,'gold',11,0.5,0.645,0.065,0.065,0,nil,nil,'line')
  end
  local head=headNode()
  local es=kit and 0.19 or 0.17
  local earL=P(head,species=='calico'and'patchA'or bodyK,1,kit and 0.26 or 0.29,0.15,es,es,33,nil,0.2,stk)
  P(head,species=='calico'and'patchB'or bodyK,1,kit and 0.74 or 0.71,0.15,es,es,57,nil,0.2,stk)
  P(head,species=='blackcat'and'pinkDark'or'pink',2,kit and 0.26 or 0.29,0.17,es*0.5,es*0.5,33,nil,0.2)
  P(head,species=='blackcat'and'pinkDark'or'pink',2,kit and 0.74 or 0.71,0.17,es*0.5,es*0.5,57,nil,0.2)
  L(earL,0.12,{Rotation=22},3.4)
  P(head,bodyK,3,0.5,hy,hw,hhh,0,nil,nil,stk)
  P(head,'light',4,0.42,hy-0.14,0.16,0.05,-8,0.72)
  if species=='calico'then
   P(head,'patchA',4,0.38,hy-0.07,0.2,0.17)
   P(head,'patchB',4,0.64,hy-0.06,0.17,0.15)
  elseif species=='cat'then
   P(head,'shade',4,0.5,hy-0.14,0.014,0.08,0,0.1,0.5)
   P(head,'shade',4,0.44,hy-0.13,0.014,0.07,-14,0.1,0.5)
   P(head,'shade',4,0.56,hy-0.13,0.014,0.07,14,0.1,0.5)
  end
  if species~='blackcat'then P(head,bellyK,4,0.5,hy+0.09,0.3,0.16,0,0.4)end
  if kit then
   P(head,'pink',4,0.3,hy+0.08,0.08,0.05,0,0.35)
   P(head,'pink',4,0.7,hy+0.08,0.08,0.05,0,0.35)
   P(head,'shade',4,0.5,hy+0.23,0.32,0.045,0,nil,0.5,'line')
   P(head,'gold',5,0.5,hy+0.265,0.065,0.065,0,nil,nil,'line')
  end
  local ew,eh=0.08,0.105
  local ex=0.385
  if kit then ew,eh,ex=0.12,0.15,0.37 end
  if species=='blackcat'then
   for _,sx in ipairs({ex,1-ex})do
    local e=eye(head,5,sx,hy-0.01,ew*1.1,eh*0.9,2.6,'glow')
    local sl=create('Frame',{BackgroundColor3=i.petColorOf('eye'),BorderSizePixel=0,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromScale(0.16,0.85),ZIndex=z+6,Active=false,Parent=e})
    addCorner(sl,UDim.new(0.5,0))
    table.insert(i.petParts,{sl,'eye','BackgroundColor3'})
   end
  else
   eye(head,5,ex,hy-0.01,ew,eh)
   eye(head,5,1-ex,hy-0.01,ew,eh)
  end
  P(head,species=='blackcat'and'pinkDark'or'pink',5,0.5,hy+0.075,0.06,0.04)
  P(head,species=='blackcat'and'rim'or'line',5,0.47,hy+0.115,0.032,0.01,25,0.1,0.5)
  P(head,species=='blackcat'and'rim'or'line',5,0.53,hy+0.115,0.032,0.01,-25,0.1,0.5)
  P(head,species=='blackcat'and'rim'or'line',5,0.5,hy+0.1,0.008,0.02,0)
  whiskers(head,5,hy+0.1,species=='blackcat'and'glow'or species=='cat'and'light'or'creamShade')
 end
 return root
end
do
 local list={
  {'Neko',{'paw','💗','✨'},'cat'},{'Black Cat',{'paw','🌙','⭐'},'blackcat'},{'Calico',{'paw','🧶','🐟'},'calico'},
  {'Kitty Mint',{'paw','💚','🌿'},'kitten'},{'Bunny',{'paw','🥕','🌸'},'bunny'},{'Doggo',{'paw','🦴','⭐'},'dog'},{'Panda',{'paw','🎋','🍃'},'panda'},{'Fox',{'paw','🍂','🔥'},'fox'},
 }
 for _,c in ipairs(list)do
  local d0=h.ThemeDecor[c[1]]
  if d0 then
   d0.Floaters=c[2]
   d0.Cat={Tab={on='paw',off='head_dim'},Knob='head',Mascot='cat',MascotSize=88,Species=c[3]}
  end
 end
end
local function catCfg()
 if h.CatDecor==false then return nil end
 local c=h.ThemeDecor[h.ThemeName]
 return c and c.Cat
end
function i.catSet(parent,name,spec,size,pos,anchor,z,trans,species)
 local old=parent:FindFirstChild(name)
 if spec==nil or spec==false or spec==''then
  if old then old:Destroy()end
  return nil
 end
 local key=tostring(spec)..'|'..tostring(species or'')
 if old and old:GetAttribute('KodUISpec')==key then return old end
 if old then old:Destroy()end
 local obj
 local base,dim=tostring(spec):match('^(%a+)_dim$')
 base=base or tostring(spec)
 key=tostring(spec)
 if base=='paw'or base=='head'or base=='cat'then
  obj=i.drawPet(base,size,dim and'dim'or'main',z,nil,species)
  obj.Name=name
  obj.AnchorPoint=anchor
  obj.Position=pos
  obj.Parent=parent
 elseif type(spec)=='number'or key:match('^%d+$')or key:match('^rbxassetid')then
  obj=create('ImageLabel',{Name=name,BackgroundTransparency=1,Image='rbxassetid://'..key:gsub('rbxassetid://',''),ScaleType=Enum.ScaleType.Fit,ImageTransparency=trans or 0,AnchorPoint=anchor,Position=pos,Size=UDim2.fromOffset(size,size),ZIndex=z,Active=false,Parent=parent})
 else
  obj=create('TextLabel',{Name=name,BackgroundTransparency=1,Text=key,TextSize=math.floor(size*0.75),TextTransparency=trans or 0,TextColor3=WHITE,AnchorPoint=anchor,Position=pos,Size=UDim2.fromOffset(size,size),ZIndex=z,Active=false,Parent=parent})
 end
 obj:SetAttribute('KodUISpec',tostring(spec)..'|'..tostring(species or''))
 obj:SetAttribute(i.ATTR_NO_THEME,true)
 return obj
end

--KODUI_SPRITES_BEGIN
h.PetSprites=h.PetSprites~=false
h.PetSheets={cat='129743913004022',pose='85124081355284',paw='87478307458055',head='100864098495589'}
local SPR_IDX={cat=1,blackcat=2,calico=3,kitten=4,bunny=5,dog=6,panda=7,fox=8}
local SPR={
 cat={r=0.3589,{0.0104,0.1300,0.2496,0.3150},{0.2576,0.1284,0.2560,0.3166},{0.5088,0.1284,0.2544,0.3166},{0.7584,0.1268,0.2384,0.3190},{0.0128,0.5263,0.2273,0.3636},{0.2424,0.5662,0.2679,0.3270},{0.5112,0.5718,0.2360,0.3214},{0.7640,0.5478,0.2360,0.3437}},
 pose={r=0.3509,{0.0072,0.1978,0.2424,0.2807},{0.2632,0.1906,0.2313,0.2863},{0.5175,0.1914,0.2249,0.2847},{0.7695,0.1914,0.2233,0.2863},{0.0351,0.5319,0.2169,0.3525},{0.2528,0.6085,0.2584,0.2799},{0.5207,0.6005,0.2281,0.2863},{0.7711,0.5861,0.2225,0.3022}},
 head={r=0.2791,{0.0064,0.2121,0.2480,0.2145},{0.2568,0.2105,0.2424,0.2161},{0.5064,0.2089,0.2424,0.2169},{0.7520,0.2097,0.2416,0.2488},{0.0064,0.5144,0.2392,0.2855},{0.2392,0.5853,0.2767,0.2057},{0.5104,0.5845,0.2424,0.2153},{0.7536,0.5742,0.2432,0.2249}},
 paw={r=0.2440,{0.0032,0.1946,0.2472,0.2504},{0.2520,0.1954,0.2472,0.2504},{0.5024,0.1954,0.2464,0.2496},{0.7512,0.1954,0.2472,0.2496},{0.0024,0.5710,0.2480,0.2488},{0.2528,0.5686,0.2464,0.2504},{0.5024,0.5702,0.2472,0.2488},{0.7520,0.5710,0.2472,0.2480}},
}
local function sprApply(root,img,kind,idx,size)
 local sh=SPR[kind]
 local c=sh[idx]
 img.Image='rbxassetid://'..h.PetSheets[kind]
 img.Size=UDim2.fromScale(1/c[3],1/c[4])
 img.Position=UDim2.fromScale(-c[1]/c[3],-c[2]/c[4])
 root.Size=UDim2.fromOffset(size*c[3]/sh.r,size*c[4]/sh.r)
end
local baseCatSet=i.catSet
function i.catSet(parent,name,spec,size,pos,anchor,z,trans,species)
 local idx=SPR_IDX[species or'']
 local base,dim=tostring(spec):match('^(%a+)_dim$')
 base=base or tostring(spec)
 local kind=(base=='cat'or base=='paw'or base=='head')and base or nil
 if spec==nil or spec==false or spec==''or not h.PetSprites or not idx or not kind then
  if species=='fox'then species='cat'end
  return baseCatSet(parent,name,spec,size,pos,anchor,z,trans,species)
 end
 local key=tostring(spec)..'|'..tostring(species)..'|spr'
 local old=parent:FindFirstChild(name)
 if old and old:GetAttribute('KodUISpec')==key then return old end
 if old then old:Destroy()end
 local root=create('Frame',{Name=name,BackgroundTransparency=1,BorderSizePixel=0,ClipsDescendants=true,AnchorPoint=anchor,Position=pos,Size=UDim2.fromOffset(size,size),ZIndex=z,Active=false})
 local img=create('ImageLabel',{Name='Sprite',BackgroundTransparency=1,BorderSizePixel=0,ScaleType=Enum.ScaleType.Stretch,ImageTransparency=dim and 0.4 or(trans or 0),ZIndex=z,Active=false,Parent=root})
 sprApply(root,img,kind,idx,size)
 root:SetAttribute('KodUISprite',true)
 root:SetAttribute('KodUISpec',key)
 root:SetAttribute(i.ATTR_NO_THEME,true)
 img:SetAttribute(i.ATTR_NO_THEME,true)
 root.Parent=parent
 if kind=='cat'then
  task.spawn(function()
   pcall(function()game:GetService('ContentProvider'):PreloadAsync({img})end)
   local alt=false
   while root.Parent do
    task.wait(1.15)
    if not root.Parent then break end
    if h.Animations==true and not h.Performance then
     alt=not alt
     pcall(sprApply,root,img,alt and'pose'or'cat',idx,size)
    end
   end
  end)
 end
 return root
end
function h:SetPetSprites(v)h.PetSprites=v~=false i.catRefresh()end
--KODUI_SPRITES_END
local function catAlpha(o,v)
 if not o or v==nil then return end
 if o:GetAttribute('KodUISprite')then local sp=o:FindFirstChild('Sprite')if sp then sp.ImageTransparency=v end return end
 if o:IsA('TextLabel')then o.TextTransparency=v elseif o:IsA('ImageLabel')then o.ImageTransparency=v end
end
function i.catUpdate(win)
 if win._destroyed or not win.Body then return end
 local cat=catCfg()
 for _,t in ipairs(win.Tabs or{})do
  local btn=t._button
  if btn then
   local spec,tr
   if cat and cat.Tab and btn.AbsoluteSize.X>=100 and not t._userHidden then
    if win.CurrentTab==t then spec,tr=cat.Tab.on,0 else spec,tr=cat.Tab.off,0.45 end
   end
   if spec or btn:FindFirstChild('CatBadge')then
    local o=i.catSet(btn,'CatBadge',spec,20,UDim2.new(1,-10,0.5,0),Vector2.new(1,0.5),btn.ZIndex+2,tr,cat.Species)
    catAlpha(o,tr)
   end
  end
 end
 if win.Content and(cat and cat.Knob or win._catKnobs)then
  local spec=cat and cat.Knob or nil
  win._catKnobs=spec~=nil
  for _,d0 in ipairs(win.Content:GetDescendants())do
   if d0:IsA('Frame')and d0.AnchorPoint==Vector2.new(0.5,0.5)and d0.Position.Y.Scale==0.5 and(d0.Size.X.Offset==12 or d0.Size.X.Offset==14)and d0.Size.X.Scale==0 then
    local par=d0.Parent
    if par and par:IsA('Frame')and par.Size.Y.Offset==5 and par.Size.Y.Scale==0 then
     local o=i.catSet(d0,'CatKnob',spec,24,UDim2.fromScale(0.5,0.5),Vector2.new(0.5,0.5),d0.ZIndex+1,0,cat and cat.Species or nil)
     d0.BackgroundTransparency=o and 1 or 0
    end
   end
  end
 end
 local ms=cat and cat.Mascot or nil
 if ms or win.Body:FindFirstChild('CatMascot')then
  local sz=cat and cat.MascotSize or 88
  local o=i.catSet(win.Body,'CatMascot',ms,sz,UDim2.new(1,-14,1,-22),Vector2.new(1,1),780,0,cat and cat.Species or nil)
  if o and not o:GetAttribute('KodUIBob')then
   o:SetAttribute('KodUIBob',true)
   i.loop(o,TweenInfo.new(2.2,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{Position=UDim2.new(1,-14,1,-25)})
  end
 end
 i.petRecolor()
end
function i.catRefresh()
 for _,win in ipairs(h.Windows)do pcall(i.catUpdate,win)end
end
function h:SetCatDecor(v)h.CatDecor=v~=false i.catRefresh()end
table.insert(h._themeListeners,i.catRefresh)
do
 local baseFx6=i.tabSelectFx
 function i.tabSelectFx(win,tab)
  baseFx6(win,tab)
  pcall(i.catUpdate,win)
 end
 local baseApply6=i.applyBackdrop
 function i.applyBackdrop(win)
  baseApply6(win)
  if not win._fx6 and not win._destroyed then
   win._fx6=true
   task.spawn(function()
    while not win._destroyed do
     pcall(i.catUpdate,win)
     task.wait(2)
    end
   end)
  end
 end
 -- picking another theme resets the accent override so the whole palette changes
 local baseSetTheme=h.SetTheme
 function h:SetTheme(ac,...)
  if type(ac)=='string'and ac~=h.ThemeName and h._accent then
   h._accent=nil
   local r=baseSetTheme(h,ac,...)
   for k,fl in pairs(h.Flags)do
    if type(k)=='string'and k:match('Accent$')and type(fl)=='table'and type(fl.Set)=='function'then pcall(fl.Set,fl,u.Accent,true)end
   end
   return r
  end
  return baseSetTheme(h,ac,...)
 end
end
--KODUI_CAT_END




function aa:SelectTab(ad)self:
_hideTooltip()if type(ad)=='string'then local ae=ad ad=nil for af,ah in ipairs(
self.Tabs)do if ah.Name==ae then ad=ah break end end end if type(ad)~='table'or
self.CurrentTab==ad then return end if ad._section and not ad._section.Opened
then ad._section:SetOpen(true)end local ae=self.CurrentTab self.CurrentTab=ad
self:_settleTransition()self._transitionGeneration=(self._transitionGeneration
or 0)+1 local af=self._transitionGeneration if ae then ae._button.
BackgroundTransparency=1 ae._stroke.Transparency=1 tween(ae._label,{TextColor3=u
.Muted},0.18)ae._label.Position=UDim2.fromOffset(ae._labelX,0)if ae._icon then
tween(ae._icon,{ImageColor3=u.Muted},0.18)end if instantUI()then ae._page.Parent
=self.Content ae._page.Visible=false end local ah=(not instantUI())and self.
_outLayer or nil if ah then ae._page.Parent=ah self._outPage=ae._page ah.
GroupTransparency=0 ah.Position=UDim2.fromOffset(0,0)ah.Visible=true tween(ah,{
GroupTransparency=1,Position=UDim2.fromOffset(0,-10)},0.18)task.delay(0.18,
function()if self._transitionGeneration==af then self:_settleOut()end end)end
end ad._button.BackgroundTransparency=1 ad._stroke.Transparency=1 tween(ad.
_label,{TextColor3=u.Text},0.18)ad._label.Position=UDim2.fromOffset(ad._labelX,0
)if ad._icon then tween(ad._icon,{ImageColor3=u.Accent},0.18)end self:_placeIndicator(ad)  i.pop(ad._icon,0.55,0.45)i.shine(self)pcall(i.tabSelectFx,self,ad)if ad==self.Home then task.defer(i.homeIntro,self)end  local ah=ad._page ah.Position=UDim2.fromOffset(0,0)ah.Visible
=true if instantUI()then ah.Parent=self.Content return end ah.Parent=self.
_inLayer self._inPage=ah slideIn(self._inLayer)task.delay(0.32,function()if self
._transitionGeneration==af then self:_settleIn()end end)end function aa:
_settleOut()if self._destroyed then return end local ad=self._outPage if ad then
ad.Parent=self.Content ad.Visible=false self._outPage=nil end self._outLayer.
Visible=false end function aa:_settleIn()if self._destroyed then return end
local ad=self._inPage if ad then ad.Parent=self.Content ad.Position=UDim2.
fromOffset(0,0)self._inPage=nil end self._inLayer.Visible=false end function aa:
_settleTransition()self:_settleOut()self:_settleIn()end i.DIALOG_PADDING=18 i.
DIALOG_WIDTH=300 function aa:Dialog(ad)local ae=normalizeOptions(ad,{Text=
'Content',Message='Content'})if self._dialog then self._dialog.Close()end local
af=i.DIALOG_PADDING local ah=create('TextButton',{Size=UDim2.fromScale(1,1),
BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=1,Text='',
AutoButtonColor=false,ZIndex=40,Parent=self.Body})addCorner(ah,UDim.new(0,C.
WindowRadius))local ai=create('TextButton',{AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,10),Size=UDim2.fromOffset(i.DIALOG_WIDTH,120),
BackgroundColor3=u.Background,BackgroundTransparency=1,BorderSizePixel=0,Text=''
,AutoButtonColor=false,ZIndex=41,Parent=ah})addCorner(ai,UDim.new(0,10))local aj
=addStroke(ai,u.Stroke,1)local ak=create('UIScale',{Scale=0.94,Parent=ai})local
al={}local am=0 if ae.Icon then local an,ao=createIcon(ai,ae.Icon,u.Accent,UDim2
.new(0,af,0,af+9))ao.ImageTransparency=1 an.ZIndex=42 ao.ZIndex=42 table.insert(
al,{ao,'ImageTransparency',0})am=24 end local an=createLabel({Position=UDim2.
fromOffset(af+am,af),Size=UDim2.new(1,-(af*2+am),0,18),Text=ae.Title or
'Are you sure?',TextSize=15,TextTransparency=1,ZIndex=42,Parent=ai})table.
insert(al,{an,'TextTransparency',0})local ao=create('Frame',{Name='ButtonRow',
Size=UDim2.new(1,-af*2,0,34),BackgroundTransparency=1,ZIndex=42,Parent=ai})
create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,
HorizontalAlignment=Enum.HorizontalAlignment.Right,SortOrder=Enum.SortOrder.
LayoutOrder,Padding=UDim.new(0,8),Parent=ao})local ap=0 local aq,ar,as local at=
type(ae.Input)=='table'and ae.Input or(ae.Input and{}or nil)local au=at and 42
or 0 local function layout()ai.Size=UDim2.fromOffset(i.DIALOG_WIDTH,af+24+ap+au+
12+34+af)if aq then aq.Position=UDim2.fromOffset(af,af+24+ap+6)end ao.Position=
UDim2.fromOffset(af,af+24+ap+au+12)end if at then aq=create('Frame',{Size=UDim2.
new(1,-af*2,0,34),BackgroundColor3=u.Surface,BackgroundTransparency=1,
BorderSizePixel=0,ZIndex=42,Parent=ai})addCorner(aq,UDim.new(0,7))as=addStroke(
aq,u.Stroke,1)as.Transparency=1 local av=tonumber(at.MaxLength)ar=create(
'TextBox',{Position=UDim2.fromOffset(10,0),Size=UDim2.new(1,-20,1,0),
BackgroundTransparency=1,Text='',PlaceholderText=tostring(at.Placeholder or''),
PlaceholderColor3=u.Muted,TextColor3=u.Text,TextSize=13,FontFace=w.Regular,
TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false,ClipsDescendants=
true,TextTransparency=1,ZIndex=43,Parent=aq})ar.Text=tostring(at.Default or'')ar
:GetPropertyChangedSignal('Text'):Connect(function()if av and#ar.Text>av then ar
.Text=ar.Text:sub(1,av)end end)ar.Focused:Connect(function()tween(as,{Color=u.
StrokeHover},0.15)end)ar.FocusLost:Connect(function()tween(as,{Color=u.Stroke},
0.15)end)table.insert(al,{aq,'BackgroundTransparency',0})table.insert(al,{as,
'Transparency',0})table.insert(al,{ar,'TextTransparency',0})end if ae.Content
then local av=createLabel({Position=UDim2.fromOffset(af,af+24),Size=UDim2.new(1,
-af*2,0,0),AutomaticSize=Enum.AutomaticSize.Y,Text=tostring(ae.Content),TextSize
=13,FontFace=w.Regular,TextColor3=u.Muted,TextWrapped=true,TextTransparency=1,
TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,
ZIndex=42,Parent=ai})table.insert(al,{av,'TextTransparency',0})ap=math.max(av.
TextBounds.Y,16)+6 av:GetPropertyChangedSignal('TextBounds'):Connect(function()
local aw=math.max(av.TextBounds.Y,16)+6 if aw~=ap then ap=aw layout()end end)end
layout()local av={}local aw=false function av.Close()if aw then return end aw=
true if self._dialog==av then self._dialog=nil end tween(ah,{
BackgroundTransparency=1},0.18)tween(ai,{BackgroundTransparency=1,Position=UDim2
.new(0.5,0,0.5,8)},0.18,Enum.EasingStyle.Quint)tween(ak,{Scale=0.96},0.18,Enum.
EasingStyle.Quint)tween(aj,{Transparency=1},0.12)for ax,ay in ipairs(al)do
tween(ay[1],{[ay[2] ]=1},0.12)end task.delay(0.2,function()ah:Destroy()end)end
function av.Cancel()if aw then return end av.Close()safeCall(ae.OnCancel)end
function av.GetText()return ar and ar.Text or nil end local function inputValid(
)if not ar or not at.Numeric or tonumber(ar.Text)then return true end as.Color=u
.Error tween(as,{Color=u.Stroke},0.6)return false end local ax local ay=ae.
Buttons if type(ay)~='table'or#ay==0 then ay={{Title='OK',Variant='Primary'}}end
for az,aA in ipairs(ay)do local aB=aA.Variant=='Primary'local aC=aB and 0.12 or
0 local aD=aB and 0.4 or 0 local aE=create('TextButton',{Size=UDim2.fromOffset(0
,34),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=aB and u.Accent or u.
Surface2,BackgroundTransparency=1,BorderSizePixel=0,Text='',AutoButtonColor=
false,ClipsDescendants=true,LayoutOrder=az,ZIndex=43,Parent=ao})addCorner(aE,
UDim.new(0,7))local L=addStroke(aE,aB and u.Accent or u.Stroke,1)addPadding(aE,
14,14)local M=createLabel({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.
AutomaticSize.X,Text=aA.Title or aA.Name or'OK',TextSize=13,TextColor3=aB and u.
AccentDark or u.Text,TextXAlignment=Enum.TextXAlignment.Center,TextTransparency=
1,ZIndex=44,Parent=aE})table.insert(al,{aE,'BackgroundTransparency',aC})table.
insert(al,{L,'Transparency',aD})table.insert(al,{M,'TextTransparency',0})aE.
MouseEnter:Connect(function()if x then return end if aw then return end if aB
then tween(aE,{BackgroundTransparency=0},0.12)tween(L,{Transparency=0},0.12)else
tween(L,{Color=u.StrokeHover},0.12)end end)aE.MouseLeave:Connect(function()if aw
then return end if aB then tween(aE,{BackgroundTransparency=aC},0.2)tween(L,{
Transparency=aD},0.2)else tween(L,{Color=u.Stroke},0.2)end end)local function 
activate()if aw then return end if aB and not inputValid()then return end local
N=ar and ar.Text or nil av.Close()runProtected(('dialog button "%s"'):format(
tostring(aA.Title or aA.Name or'OK')),aA.Callback,N)end if aB then ax=activate
end aE.MouseButton1Click:Connect(activate)end if ar then ar.FocusLost:Connect(
function(az)if az and ax then ax()end end)task.delay(0.3,function()if not aw and
ar.Parent and not x then ar:CaptureFocus()end end)end av.Dismissable=ae.
CloseOnBackdrop~=false if av.Dismissable then ah.MouseButton1Click:Connect(av.
Cancel)end self._dialog=av tween(ah,{BackgroundTransparency=0.45},0.25)tween(ai,
{BackgroundTransparency=0,Position=UDim2.fromScale(0.5,0.5)},0.3,Enum.
EasingStyle.Quint)tween(aj,{Transparency=0},0.25)tween(ak,{Scale=1},0.4,Enum.
EasingStyle.Back)for az,aA in ipairs(al)do tween(aA[1],{[aA[2] ]=aA[3]},0.25)end
return av end function aa:Prompt(ad)local ae=normalizeOptions(ad,{Text='Content'
,Message='Content',PlaceholderText='Placeholder'})return self:Dialog({Title=ae.
Title or'Enter a value',Content=ae.Content,Icon=ae.Icon,OnCancel=ae.OnCancel,
CloseOnBackdrop=ae.CloseOnBackdrop,Input={Placeholder=ae.Placeholder,Default=ae.
Default,Numeric=ae.Numeric,MaxLength=ae.MaxLength},Buttons={{Title=ae.CancelText
or'Cancel',Callback=function()safeCall(ae.OnCancel)end},{Title=ae.ConfirmText or
'OK',Variant='Primary',Callback=function(af)safeCall(ae.Callback,ae.Numeric and
tonumber(af)or af)end}}})end function aa:Confirm(ad)local ae=normalizeOptions(ad
,{Text='Content',Message='Content'})return self:Dialog({Title=ae.Title or
'Are you sure?',Content=ae.Content,Icon=ae.Icon,OnCancel=ae.OnCancel,
CloseOnBackdrop=ae.CloseOnBackdrop,Buttons={{Title=ae.CancelText or'Cancel',
Callback=ae.OnCancel},{Title=ae.ConfirmText or'Confirm',Variant='Primary',
Callback=ae.Callback}}})end function aa:_listen(ad,ae,af)local ah=self.
_inputListeners[ad]table.insert(ah,ae)local function disconnect()local ai=table.
find(ah,ae)if ai then table.remove(ah,ai)end end if af then af._listeners=af.
_listeners or{}table.insert(af._listeners,disconnect)end return disconnect end
function aa:Toggle(ad)if not self._introDone or self._destroyed then return end
if self.Minimized then self:Minimize(false)if ad~=false then return end end if
ad==nil then ad=not self.Open end if ad==self.Open then return end self.Open=ad i.sound(ad and'Open'or'Close') 
self:_hideTooltip()for ae,af in ipairs(self._events[ad and'Open'or'Close'])do
task.spawn(safeCall,af)end if ad then self.Root.Visible=true if not instantUI()then self.Scale.Scale=(self._fitScale or 1)*0.88 end tween(self.Scale,{
Scale=self._fitScale or 1},0.4,Enum.EasingStyle.Back)self:_fadeIn(0.25)i.shine(self)tween(self.BodyStroke,{Transparency=0},0.25)tween(self.Shadow,{ImageTransparency=0.6},
0.3)else tween(self.Scale,{Scale=(self._fitScale or 1)*0.88},0.2,Enum.EasingStyle.Quint)self:_fadeOut(0.16)tween(self.BodyStroke,{Transparency=1},0.12
)tween(self.Shadow,{ImageTransparency=1},0.16)if instantUI()then self.Root.
Visible=false end task.delay(0.2,function()if not self.Open and not self.
_destroyed then self.Root.Visible=false end end)end end function aa:_setFade(ad)
self._fadeGeneration=(self._fadeGeneration or 0)+1 local ae=self._fader ae.
BackgroundColor3=u.Background ae.BackgroundTransparency=ad ae.Visible=ad<1 end
function aa:_fadeIn(ad)self._fadeGeneration=(self._fadeGeneration or 0)+1 local
ae=self._fadeGeneration local af=self._fader af.BackgroundColor3=u.Background if
instantUI()or not ad or ad<=0 then af.BackgroundTransparency=1 af.Visible=false
return end af.Visible=true tween(af,{BackgroundTransparency=1},ad)task.delay(ad,
function()if self._fadeGeneration==ae and not self._destroyed then af.Visible=
false end end)end function aa:_fadeOut(ad)self._fadeGeneration=(self.
_fadeGeneration or 0)+1 local ae=self._fader ae.BackgroundColor3=u.Background ae
.Visible=true if instantUI()or not ad or ad<=0 then ae.BackgroundTransparency=0
return end tween(ae,{BackgroundTransparency=0},ad*0.7)end function aa:
SetKeepOnScreen(ad)self.KeepOnScreen=ad~=false if self.KeepOnScreen then self:
_clampToScreen()end end function aa:SetKeybind(ad)ad=toKeyCode(ad)if not ad then
return end self.Keybind=ad self._keyChipLabel.Text=keyDisplayName(ad)end
function aa:SetTitle(ad)self._titleLabel.Text=tostring(ad)end function aa:
SetSubtitle(ad)self._subtitleLabel.Text=tostring(ad)end function aa:SetIcon(ad)
setIcon(self._logo,ad)end function aa:SetTheme(ad)return h:SetTheme(ad)end
function aa:SetScale(ad)self._userScale=math.clamp(tonumber(ad)or 1,0.5,1.5)self
:_fitToScreen()self:_clampToScreen()end function aa:GetScale()return self.
_userScale or 1 end function aa:_registerKeybind(ad)table.insert(self._keybinds,
ad)end function aa:_showTooltip(ad,ae)if x then return end self._tooltipOwner=ae
self._tooltipGeneration=(self._tooltipGeneration or 0)+1 local af=self.
_tooltipGeneration task.delay(0.35,function()if self._destroyed or self.
_tooltipGeneration~=af or self._tooltipOwner~=ae or not self.Open then return
end if typeof(ae)=='Instance'then local ah=ae while ah and ah~=self.Gui do if ah
:IsA('GuiObject')and not ah.Visible then return end ah=ah.Parent end if ah~=self
.Gui then return end end self._tooltipLabel.Text=tostring(ad)self._tooltip.
Visible=true task.spawn(function()while self._tooltip.Visible and self.
_tooltipGeneration==af and not self._destroyed do task.wait(0.25)if typeof(ae)==
'Instance'and(not ae.Parent or not ae.Visible)then self:_hideTooltip(ae)end end
end)end)end function aa:_hideTooltip(ad)if ad and ad~=self._tooltipOwner then
return end self._tooltipOwner=nil self._tooltipGeneration=(self.
_tooltipGeneration or 0)+1 if self._tooltip then self._tooltip.Visible=false end
end i.MAX_SEARCH_RESULTS=40  i.KIND_ICON={Button="mouse-pointer-click",Toggle="toggle-right",Slider="sliders-horizontal",Dropdown="chevrons-up-down",Input="text-cursor-input",Keybind="keyboard",ColorPicker="palette",Label="type",Tab="layout-grid"} i.MAX_SEARCH_RESULTS=40 function aa:_runSearch(ad)
local host=self._searchResults
if not host then return end
for _,c in ipairs(host:GetChildren())do if c:IsA('GuiObject')then c:Destroy()end end
local raw=(ad or''):match('^%s*(.-)%s*$')
local q=raw:lower()
self._firstResult=nil
if q==''then
host.Visible=false
self.TabList.Visible=true
if self.CurrentTab and self._introDone then self:_placeIndicator(self.CurrentTab)end
return
end
host.Visible=true
self.TabList.Visible=false
self.Indicator.Visible=false
local tokens={}
for tk in q:gmatch('%S+')do table.insert(tokens,tk)end
local res={}
local function shownText(frame,fallback)
local t=frame and frame:FindFirstChild('Title',true)
if t and t:IsA('TextLabel')and t.Text~=''then return t.Text end
return fallback
end
for _,tab in ipairs(self.Tabs)do
if not tab._userHidden then
local shown=(tab._label and tab._label.Text~='')and tab._label.Text or tab.Name
local sc=i.rank(shown..' '..tab.Name,nil,nil,tokens)
if sc then table.insert(res,{Score=sc+5,Title=shown,Subtitle='Tab',Kind='Tab',Tab=tab})end
end
end
for _,item in ipairs(self._searchIndex)do
local el=item.Element
if not el._destroyed and item.Frame.Parent and el.Visible~=false and not(item.Tab and item.Tab._userHidden)then
local shown=shownText(item.Frame,item.Name)
local sc=i.rank(shown..' '..item.Name,item.Desc,item.Tab and item.Tab.Name,tokens)
if sc then
table.insert(res,{Score=sc,Title=shown,Subtitle=(item.Tab and item.Tab.Name or'')..(item.Kind and(' \u{203A} '..item.Kind)or''),Kind=item.Kind,Tab=item.Tab,Group=item.Group,Frame=item.Frame})
end
end
end
table.sort(res,function(l,r)if l.Score~=r.Score then return l.Score>r.Score end return tostring(l.Title)<tostring(r.Title)end)
while #res>i.MAX_SEARCH_RESULTS do table.remove(res)end
self._firstResult=res[1]
if #res==0 then
local box=create('Frame',{Size=UDim2.new(1,0,0,96),BackgroundTransparency=1,Parent=host})
createIcon(box,'search-x',u.Muted,UDim2.new(0.5,-8,0,10))
createLabel({Position=UDim2.fromOffset(0,40),Size=UDim2.new(1,0,0,20),Text='No results',TextSize=14,TextXAlignment=Enum.TextXAlignment.Center,Parent=box})
local hint=createLabel({Position=UDim2.fromOffset(0,60),Size=UDim2.new(1,0,0,16),Text='"'..raw..'"',TextSize=12,FontFace=w.Regular,TextColor3=u.Muted,TextXAlignment=Enum.TextXAlignment.Center,Parent=box})
hint:SetAttribute('KodUINoTr',true)
i.pop(box,0.9,0.3)
return
end
local head=create('Frame',{Size=UDim2.new(1,0,0,18),BackgroundTransparency=1,LayoutOrder=0,Parent=host})
create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,Padding=UDim.new(0,4),Parent=head})
local cnt=createLabel({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=tostring(#res),TextSize=11,TextColor3=u.Accent,TextTruncate=Enum.TextTruncate.None,LayoutOrder=1,Parent=head})
cnt:SetAttribute('KodUINoTr',true)
createLabel({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=#res==1 and'result'or'results',TextSize=11,FontFace=w.Regular,TextColor3=u.Muted,TextTruncate=Enum.TextTruncate.None,LayoutOrder=2,Parent=head})
for idx,item in ipairs(res)do
local row=create('TextButton',{Size=UDim2.new(1,0,0,44),BackgroundColor3=u.Surface2,BackgroundTransparency=1,Text='',AutoButtonColor=false,LayoutOrder=idx,Parent=host})
addCorner(row)
local stroke=addStroke(row,u.Stroke,1)
createIcon(row,i.KIND_ICON[item.Kind]or'layout-grid',idx==1 and u.Accent or u.Muted,UDim2.new(0,14,0.5,0))
local t=createLabel({Position=UDim2.fromOffset(40,6),Size=UDim2.new(1,-52,0,16),Text=i.highlight(item.Title,tokens),RichText=true,TextSize=13,Parent=row})
t:SetAttribute('KodUINoTr',true)
local sub=createLabel({Position=UDim2.fromOffset(40,24),Size=UDim2.new(1,-52,0,14),Text=item.Subtitle,TextSize=11,FontFace=w.Regular,TextColor3=u.Muted,Parent=row})
sub:SetAttribute('KodUINoTr',true)
if idx==1 then stroke.Transparency=0.4 stroke.Color=u.Accent end
row.MouseEnter:Connect(function()if x then return end tween(row,{BackgroundTransparency=0.4},0.12)tween(stroke,{Transparency=0.5},0.12)end)
row.MouseLeave:Connect(function()tween(row,{BackgroundTransparency=1},0.2)tween(stroke,{Transparency=idx==1 and 0.4 or 1},0.2)end)
row.MouseButton1Click:Connect(function()i.sound('Tab')self:_jumpTo(item)end)
if idx<=10 then task.delay(0.03*idx,function()if row.Parent then i.pop(row,0.92,0.3)end end)end
end
end
function aa:
_jumpTo(ad)if self._searchBox then self._searchBox.Text=''end self:SelectTab(ad.
Tab)local ae=ad.Group while ae do if not ae.Open then ae:SetOpen(true)end ae=ae.
_parentGroup end local af=ad.Frame if not af then return end task.delay(0.4,
function()if self._destroyed or not af.Parent then return end local ah=ad.Tab.
List local ai=(af.AbsolutePosition.Y-ah.AbsolutePosition.Y)/self.Scale.Scale
local aj=math.max(ah.CanvasPosition.Y+ai-12,0)tween(ah,{CanvasPosition=Vector2.
new(0,aj)},0.35,Enum.EasingStyle.Quint)task.delay(0.3,function()for ak,al in
ipairs(af:GetChildren())do if al:IsA('UIStroke')then flashStroke(al)task.delay(
0.5,function()flashStroke(al)end)break end end end)end)end function aa:Search(ad
)if self._searchBox then self._searchBox.Text=tostring(ad or'')end end local 
function createOverlayPanel(ad,ae,af,ah)local ai=create('Frame',{Position=ae,
Size=UDim2.fromOffset(af or 0,0),AutomaticSize=af and Enum.AutomaticSize.Y or
Enum.AutomaticSize.XY,BackgroundColor3=u.Background,BorderSizePixel=0,ZIndex=50,
Parent=ad.Gui})addCorner(ai,UDim.new(0,8))addStroke(ai)if not ah then
addTopHighlight(ai)end table.insert(ad._overlays,ai)return ai end function aa:
Watermark(ad)local ae=normalizeOptions(ad,{Name='Text',Title='Text'})local af=ae
.ShowFPS~=false local ah=ae.ShowPing~=false local ai=ae.ShowTime~=false local aj
=createOverlayPanel(self,ae.Position or UDim2.fromOffset(16,math.floor(
getTopbarHeight())+10),nil,true)aj.Size=UDim2.fromOffset(0,30)aj.AutomaticSize=
Enum.AutomaticSize.X addPadding(aj,10,12)create('UIListLayout',{FillDirection=
Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,8),Parent=aj})local ak=
create('ImageLabel',{Size=UDim2.fromOffset(20,20),BackgroundTransparency=1,
ImageColor3=logoColor(ae.Icon),ScaleType=Enum.ScaleType.Fit,LayoutOrder=1,ZIndex
=51,Parent=aj})setLogo(ak,ae.Icon)local al=createLabel({Size=UDim2.new(0,0,1,0),
AutomaticSize=Enum.AutomaticSize.X,TextSize=13,TextTruncate=Enum.TextTruncate.
None,LayoutOrder=2,ZIndex=51,Parent=aj})local am={Frame=aj,Visible=true}local an
=ae.Text or self._titleLabel.Text local ao,ap=0,0 local aq=self:_listen('Render'
,function()ao+=1 end)local function render()local ar={}local as=an if type(as)==
'function'then local at,au=pcall(as)as=at and au or''end if as~=nil and
tostring(as)~=''then table.insert(ar,tostring(as))end if af then table.insert(ar
,ap..' fps')end if ah then local at,au=pcall(function()return math.floor(g:
GetNetworkPing()*1000)end)table.insert(ar,(at and au or 0)..' ms')end if ai then
table.insert(ar,os.date(ae.TimeFormat or'%H:%M'))end al.Text=table.concat(ar,
'  \u{2022}  ')end function am:SetText(ar)an=ar render()end function am:
SetVisible(ar)am.Visible=ar~=false aj.Visible=am.Visible end function am:Destroy
()aq()aj:Destroy()end self:_makeDraggable(aj)render()task.spawn(function()local
ar=os.clock()while not self._destroyed and aj.Parent do task.wait(1)local as=os.
clock()ap=math.floor(ao/math.max(as-ar,0.001)+0.5)ao,ar=0,as if aj.Visible then
render()end end end)if ae.Visible==false then am:SetVisible(false)end return am
end function aa:KeybindList(ad)local ae=normalizeOptions(ad,{Name='Title'})local
af=ae.ActiveOnly==true local ah=createOverlayPanel(self,ae.Position or UDim2.
new(0,16,0.5,-80),210,true)addPadding(ah,12,12,10,10)create('UIListLayout',{
SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,6),Parent=ah})local ai=
create('Frame',{Size=UDim2.new(1,0,0,18),BackgroundTransparency=1,LayoutOrder=1,
ZIndex=51,Parent=ah})createIcon(ai,'keyboard',u.Accent,UDim2.new(0,0,0.5,0))
createLabel({Position=UDim2.fromOffset(24,0),Size=UDim2.new(1,-24,1,0),Text=ae.
Title or'Keybinds',TextSize=13,ZIndex=51,Parent=ai})create('Frame',{Size=UDim2.
new(1,0,0,1),BackgroundColor3=u.Stroke,BorderSizePixel=0,LayoutOrder=2,ZIndex=51
,Parent=ah})local aj=create('Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.
AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=3,ZIndex=51,Parent=ah})
create('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,4
),Parent=aj})local ak={Frame=ah,Visible=true}local al local function refresh()
local am={}local an={}for ao,ap in ipairs(self._keybinds)do local aq=ap.GetKey()
if aq and not ap.Element._destroyed then local ar=ap.GetActive()if not af or ar
then table.insert(am,{Name=ap.Name,Key=aq,Active=ar})table.insert(an,ap.Name..aq
.Name..tostring(ar))end end end local ao=table.concat(an,'|')if ao==al then
return end al=ao for ap,aq in ipairs(aj:GetChildren())do if aq:IsA('GuiObject')
then aq:Destroy()end end if#am==0 then createLabel({Size=UDim2.new(1,0,0,18),
Text=af and'Nothing active'or'No keybinds',TextSize=12,FontFace=w.Regular,
TextColor3=u.Muted,ZIndex=51,Parent=aj})return end for ap,aq in ipairs(am)do
local ar=create('Frame',{Size=UDim2.new(1,0,0,18),BackgroundTransparency=1,
LayoutOrder=ap,ZIndex=51,Parent=aj})createLabel({Size=UDim2.new(1,-70,1,0),Text=
aq.Name,TextSize=12,FontFace=w.Regular,TextColor3=aq.Active and u.Text or u.
Muted,ZIndex=51,Parent=ar})createLabel({AnchorPoint=Vector2.new(1,0),Position=
UDim2.new(1,0,0,0),Size=UDim2.new(0,70,1,0),Text='['..keyDisplayName(aq.Key)..
']',TextSize=12,TextColor3=aq.Active and u.Accent or u.Muted,TextXAlignment=Enum
.TextXAlignment.Right,ZIndex=51,Parent=ar})end end function ak:SetVisible(am)ak.
Visible=am~=false ah.Visible=ak.Visible end function ak:Refresh()al=nil refresh(
)end function ak:Destroy()ah:Destroy()end self:_makeDraggable(ah)refresh()task.
spawn(function()while not self._destroyed and ah.Parent do task.wait(0.2)if ah.
Visible then refresh()end end end)if ae.Visible==false then ak:SetVisible(false)
end return ak end local ad={TopRight={Anchor=Vector2.new(1,0),Position=UDim2.
new(1,-16,0,16),Bottom=false,Side=1},BottomRight={Anchor=Vector2.new(1,1),
Position=UDim2.new(1,-16,1,-16),Bottom=true,Side=1},TopLeft={Anchor=Vector2.new(
0,0),Position=UDim2.new(0,16,0,16),Bottom=false,Side=-1},BottomLeft={Anchor=
Vector2.new(0,1),Position=UDim2.new(0,16,1,-16),Bottom=true,Side=-1},Top={Anchor
=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,x and 64 or 16),Bottom=false,Side
=0},Bottom={Anchor=Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,-16),Bottom=
true,Side=0}}i.DEFAULT_NOTIFY_POSITION=x and'TopRight'or'BottomRight'i.
NOTIFY_WIDTH=300 local function applyNotifyPosition(ae,af)local ah=ad[af]or ad[i
.DEFAULT_NOTIFY_POSITION]ae.Position=ad[af]and af or i.DEFAULT_NOTIFY_POSITION
ae.Layout=ah ae.Holder.AnchorPoint=ah.Anchor ae.Holder.Position=ah.Position ae.
ListLayout.VerticalAlignment=ah.Bottom and Enum.VerticalAlignment.Bottom or Enum
.VerticalAlignment.Top end A=function(ae,af,ah,ai)local aj=create('Frame',{Name=
'Notifications',Size=UDim2.new(0,i.NOTIFY_WIDTH,1,-32),BackgroundTransparency=1,
ZIndex=80,Parent=ae})local ak=create('UIListLayout',{SortOrder=Enum.SortOrder.
LayoutOrder,Padding=UDim.new(0,6),Parent=aj})if x then create('UIScale',{Scale=
0.85,Parent=aj})end local al={Holder=aj,ListLayout=ak,Toasts={},Order=0,
MaxNotifications=math.clamp(math.floor(tonumber(ah)or 4),1,10)}local function 
fit()local am=ae.AbsoluteSize if am.X>0 then local an=(al.Layout and al.Layout.
Position.Y.Offset or 16)aj.Size=UDim2.new(0,math.min(i.NOTIFY_WIDTH,am.X-24),1,-
(math.abs(an)+16))end end table.insert(af,ae:GetPropertyChangedSignal(
'AbsoluteSize'):Connect(fit))applyNotifyPosition(al,ai)fit()al.Fit=fit return al
end local function toastKey(ae)return tostring(ae.Title)..'\0'..tostring(ae.
Content)..'\0'..tostring(ae.Type)end local function showToast(ae,af)local ah=
normalizeOptions(af,{Text='Content',Message='Content',Image='Icon'})local ai=ah.
Type=='Loading'if not ai and ah.Merge~=false then local aj=toastKey(ah)for ak,al
in ipairs(ae.Toasts)do if al._key==aj and not al._dismissed then al:_bump()
return al end end end local aj={_key=toastKey(ah)}ae.Order+=1 local ak=ae.Layout
local al=ak.Side~=0 and ak.Side*(i.NOTIFY_WIDTH+24)or 0 local am=ak.Side==0 and(
ak.Bottom and 30 or-30)or 0 local an=create('Frame',{Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,LayoutOrder=ak.Bottom and ae.Order or-ae.Order,Parent=
ae.Holder})local ao=create('Frame',{Position=UDim2.fromOffset(al,am),Size=UDim2.
new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Parent=
an})local ap=create('ImageLabel',{Position=UDim2.fromOffset(-20,-20),Size=UDim2.
new(1,40,1,40),BackgroundTransparency=1,Image=v.Shadow,ImageColor3=Color3.new(0,
0,0),ImageTransparency=1,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(49,
49,450,450),ZIndex=0,Parent=ao})local aq=create('CanvasGroup',{Name='Toast',Size
=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=u.
Background,BorderSizePixel=0,GroupTransparency=1,Parent=ao})addCorner(aq,UDim.
new(0,8))local ar=addStroke(aq,u.Stroke)local as=ah.Timer==true local at=create(
'Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,Parent=aq})addPadding(at,12,12,11,12)create(
'UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,8),
Parent=at})local au=create('Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.
AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=1,Parent=at})local av=
create('Frame',{Size=UDim2.fromOffset(16,16),BackgroundTransparency=1,
BorderSizePixel=0,Parent=au})local aw=create('ImageLabel',{Size=UDim2.fromScale(
1,1),BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit,Parent=av})local ax=
create('Frame',{Position=UDim2.fromOffset(24,0),Size=UDim2.new(1,-46,0,0),
AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Parent=au})create(
'UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,3),
Parent=ax})local ay=create('Frame',{Size=UDim2.new(1,0,0,16),
BackgroundTransparency=1,LayoutOrder=1,Parent=ax})local az=createLabel({Size=
UDim2.new(1,-30,1,0),Text='',TextSize=13,TextColor3=u.Text,Parent=ay})local aA=
create('Frame',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,0,0.5,0),
Size=UDim2.fromOffset(0,16),AutomaticSize=Enum.AutomaticSize.X,
BackgroundTransparency=1,BorderSizePixel=0,Visible=false,Parent=ay})local aB=
createLabel({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text='',
TextSize=12,FontFace=w.Regular,TextColor3=u.Muted,TextTruncate=Enum.TextTruncate
.None,Parent=aA})local aC=createLabel({Size=UDim2.new(1,0,0,0),AutomaticSize=
Enum.AutomaticSize.Y,Text='',TextSize=12,FontFace=w.Regular,TextColor3=u.Muted,
TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.
TextYAlignment.Top,LayoutOrder=2,Parent=ax})local aD=create('TextButton',{Name=
'Dismiss',AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,4,0,-4),Size=UDim2.
fromOffset(x and 30 or 22,x and 30 or 22),BackgroundTransparency=1,Text='',
AutoButtonColor=false,Visible=x,Parent=au})setIcon(create('ImageLabel',{
AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.
fromOffset(13,13),BackgroundTransparency=1,ImageColor3=u.Muted,ScaleType=Enum.
ScaleType.Fit,Parent=aD}),'x')local aE if type(ah.Buttons)=='table'and#ah.
Buttons>0 then aE=create('Frame',{Size=UDim2.new(1,0,0,x and 32 or 28),
BackgroundTransparency=1,LayoutOrder=2,Parent=at})create('UIListLayout',{
FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.
HorizontalAlignment.Right,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(
0,6),Parent=aE})end local L=create('Frame',{AnchorPoint=Vector2.new(0,1),
Position=UDim2.new(0,12,1,-6),Size=UDim2.new(1,-24,0,2),BackgroundColor3=u.
Surface3,BorderSizePixel=0,Parent=aq})addCorner(L,UDim.new(1,0))local M=create(
'Frame',{Size=UDim2.fromScale(1,1),BackgroundColor3=u.Accent,BorderSizePixel=0,
Parent=L})addCorner(M,UDim.new(1,0))local N,O,P=4,4,false local Q,R=false,false
local S=false local function setDuration(T,U)if T==nil then if U then T=false
else T=4 end end P=T==false or(type(T)=='number'and(T<=0 or T==math.huge))N=
type(T)=='number'and T>0 and T~=math.huge and T or 4 O=N L.Visible=as and not P
M.Size=UDim2.fromScale(1,1)end local function paint(T)local U=T.Type local V=U==
'Success'or U=='Warning'or U=='Error'local W=V and i.NOTIFY_TYPES[U]or nil local
X=W and u[W]or(U=='Loading'and u.Muted)or u.Text aw.ImageColor3=X M.
BackgroundColor3=u.Muted az.TextColor3=u.Text local Y=T.Icon if Y==nil then Y=(U
=='Loading'and'loader-circle')or(V and i.NOTIFY_ICONS[U])or false end local Z=Y
~=false and setIcon(aw,Y)av.Visible=Z ax.Position=UDim2.fromOffset(Z and 24 or 0
,0)ax.Size=UDim2.new(1,Z and-46 or-22,0,0)S=U=='Loading'and Z if not S then aw.
Rotation=0 end setTranslated(az,'Text',tostring(T.Title or'Notification'))local
_=T.Content aC.Visible=_~=nil and tostring(_)~=''setTranslated(aC,'Text',_~=nil
and tostring(_)or'')end paint(ah)setDuration(ah.Duration,ai)if aE then for T,U
in ipairs(ah.Buttons)do local V=U.Primary==true or U.Variant=='Primary'local W=
create('TextButton',{Size=UDim2.fromOffset(0,x and 32 or 28),AutomaticSize=Enum.
AutomaticSize.X,BackgroundColor3=V and u.Accent or u.Surface2,Text='',
AutoButtonColor=false,LayoutOrder=T,Parent=aE})addCorner(W,UDim.new(0,6))if not
V then addStroke(W)end addPadding(W,12,12)createLabel({Size=UDim2.new(0,0,1,0),
AutomaticSize=Enum.AutomaticSize.X,Text=tostring(U.Title or U.Name or'OK'),
TextSize=12,TextColor3=V and u.AccentDark or u.Text,TextTruncate=Enum.
TextTruncate.None,Parent=W})W.MouseButton1Click:Connect(function()runProtected((
'notification button "%s"'):format(tostring(U.Title or U.Name or'Button')),U.
Callback)if U.Close~=false then aj:Dismiss()end end)end end   if not ah.Sound then i.sound('Notify')end task.defer(function() if an.Parent then i.sweep(aq)if ah.Type=='Error'and not instantUI()then task.delay(0.45,function()if ao.Parent then for k=1,4 do tween(ao,{Position=UDim2.fromOffset(k%2==0 and 6 or-6,0)},0.05)task.wait(0.05)end tween(ao,{Position=UDim2.fromOffset(0,0)},0.1)end end)end i.burst(aq, u[i.NOTIFY_TYPES[ah.Type]or'Accent']or u.Accent,8)end end)  if ah.Sound then
pcall(function()local T=Instance.new('Sound')T.SoundId=tostring(ah.Sound)T.
Volume=tonumber(ah.Volume)or 0.5 T.Parent=ae.Holder T:Play()task.delay(5,
function()T:Destroy()end)end)end local T=1 local U={}aj._dismissed=false
function aj:Dismiss(V)if aj._dismissed then return end aj._dismissed=true local
W=table.find(ae.Toasts,aj)if W then table.remove(ae.Toasts,W)end for X,Y in
ipairs(U)do Y:Disconnect()end if instantUI()then an:Destroy()safeCall(ah.OnClose
)return end local X=V or(ak.Side~=0 and ak.Side*(i.NOTIFY_WIDTH+24)or 0)tween(ao
,{Position=UDim2.fromOffset(X,am)},0.3,Enum.EasingStyle.Quint)tween(aq,{
GroupTransparency=1},0.2)tween(ar,{Transparency=1},0.15)tween(ap,{
ImageTransparency=1},0.2)task.delay(0.22,function()if not an.Parent then return
end an.ClipsDescendants=true tween(an,{Size=UDim2.new(1,0,0,0)},0.22,Enum.
EasingStyle.Quint)task.delay(0.24,function()an:Destroy()end)end)safeCall(ah.
OnClose)end function aj:Update(V)if aj._dismissed or type(V)~='table'then return
end for W,X in pairs(V)do ah[W]=X end paint(ah)if V.Duration~=nil or V.Type~=nil
then setDuration(ah.Duration,ah.Type=='Loading')end aj._key=toastKey(ah)end
function aj:SetProgress(V)L.Visible=true P=true M.Size=UDim2.fromScale(math.
clamp(tonumber(V)or 0,0,1),1)end function aj:_bump()T+=1 aA.Visible=true aB.Text
='\u{d7}'..T O=N end aj.Close=aj.Dismiss local V={aq,aD}for W,X in ipairs(V)do X
.MouseEnter:Connect(function()if x then return end Q=true aD.Visible=true end)X.
MouseLeave:Connect(function()Q=false if not x and X==aq then aD.Visible=false
end end)end aD.MouseButton1Click:Connect(function()aj:Dismiss()end)local W,X,Y=
nil,false,false aq.InputBegan:Connect(function(Z)if isPress(Z)then W=
getMousePosition()X,Y,R=true,false,true end end)table.insert(U,b.InputChanged:
Connect(function(Z)if not X or not isMove(Z)then return end local _=
getMousePosition().X-W.X if math.abs(_)>6 then Y=true end if Y then ao.Position=
UDim2.fromOffset(_,0)if aq:IsA('CanvasGroup')then aq.GroupTransparency=math.
clamp(math.abs(_)/220,0,0.6)end end end))table.insert(U,b.InputEnded:Connect(
function(Z)if not X or not isPress(Z)then return end X,R=false,false local _=
getMousePosition().X-W.X if Y and math.abs(_)>70 then aj:Dismiss((_>0 and 1 or-1
)*(i.NOTIFY_WIDTH+40))elseif Y then tween(ao,{Position=UDim2.fromOffset(0,0)},
0.25,Enum.EasingStyle.Quint)tween(aq,{GroupTransparency=0},0.2)elseif type(ah.
Callback)=='function'then runProtected(('notification "%s"'):format(tostring(ah.
Title or'')),ah.Callback)aj:Dismiss()end end))task.defer(function()if an.Parent
then tween(an,{Size=UDim2.new(1,0,0,aq.AbsoluteSize.Y)},0.3,Enum.EasingStyle.
Quint)end end)local Z=false task.delay(0.32,function()Z=true if an.Parent and
not aj._dismissed then an.Size=UDim2.new(1,0,0,aq.AbsoluteSize.Y)end end)aq:
GetPropertyChangedSignal('AbsoluteSize'):Connect(function()if Z and an.Parent
and not aj._dismissed then an.Size=UDim2.new(1,0,0,aq.AbsoluteSize.Y)end end)
tween(ao,{Position=UDim2.fromOffset(0,0)},0.45,Enum.EasingStyle.Quint)tween(aq,{
GroupTransparency=0},0.3)tween(ap,{ImageTransparency=0.75},0.4)task.spawn(
function()while an.Parent and not aj._dismissed do local _=task.wait(0.05)or
0.05 if S then aw.Rotation=(aw.Rotation+_*360)%360 end if not P and not Q and
not R then O-=_ M.Size=UDim2.fromScale(math.clamp(O/N,0,1),1)if O<=0 then aj:
Dismiss()end end end end)table.insert(ae.Toasts,aj)while#ae.Toasts>ae.
MaxNotifications do local _=ae.Toasts[1]_:Dismiss()if ae.Toasts[1]==_ then table
.remove(ae.Toasts,1)end end return aj end function aa:Notify(ae)local af={Time=
os.time()}if type(ae)=='table'then af.Title=tostring(ae.Title or ae.Name or'')af
.Content=tostring(ae.Content or ae.Text or ae.Message or'')af.Type=ae.Type else
af.Title=tostring(ae or'')af.Content=''end self._notifyHistory=self.
_notifyHistory or{}table.insert(self._notifyHistory,1,af)if#self._notifyHistory>
50 then table.remove(self._notifyHistory)end return showToast(self._notifyHost,
ae)end function aa:SetNotificationPosition(ae)applyNotifyPosition(self.
_notifyHost,ae)self._notifyHost.Fit()end local ae function h:_notifyFallback(af)
if not ae or not ae.Holder.Parent then local ah=create('ScreenGui',{Name=i.
GUI_NAME..'Notifications',IgnoreGuiInset=true,ResetOnSpawn=false,DisplayOrder=
1000,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,Parent=getGuiParent()})ae=A(ah,{
},4,h.NotificationPosition)table.insert(h._cleanup,function()ae=nil ah:Destroy()
end)end return showToast(ae,af)end h._showErrorToast=function(af)local ah=af.
Where or'a callback'h:Notify({Title='Script error',Content=('In %s: %s'):format(
ah,af.Summary or af.Message or'unknown error'),Type='Error',Duration=8,Buttons={
{Title='Copy details',Callback=function()h:Copy((
'KodUI %s\nWhere: %s\nError: %s\n%s'):format(h.Version,ah,tostring(af.Raw),
tostring(af.Traceback or'')))end}}})end --KODUI_TOAST_BEGIN
do
 local baseNotify=aa.Notify
 function aa:Notify(opts)
  local host=self._notifyHost
  local holder=host and host.Holder
  local before={}
  if holder then for _,c in ipairs(holder:GetChildren())do before[c]=true end end
  local res=baseNotify(self,opts)
  if holder and not instantUI()then
   task.defer(function()
    local dur=type(opts)=='table'and tonumber(opts.Duration)or 4
    if dur<=0 or dur>=600 then return end
    for _,c in ipairs(holder:GetChildren())do
     if not before[c]and c:IsA('GuiObject')and not c:FindFirstChild('KodUIToastBar')then
      local bar=create('Frame',{Name='KodUIToastBar',AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),Size=UDim2.new(1,0,0,2),BackgroundColor3=u.Accent,BackgroundTransparency=0.15,BorderSizePixel=0,Active=false,ZIndex=c.ZIndex+20,Parent=c})
      tween(bar,{Size=UDim2.new(0,0,0,2)},dur,Enum.EasingStyle.Linear)
      break
     end
    end
   end)
  end
  return res
 end
end
--KODUI_TOAST_END
function aa:Destroy()if self._destroyed
then return end if self._resetOnUnload then self._autoSaveEnabled=false for af,
ah in ipairs(table.clone(self._elements))do if ah._type=='Toggle'and ah.Value==
true and not ah._destroyed then pcall(ah.Set,ah,false)end end end self.
_destroyed=true for af,ah in ipairs(self._loops)do ah.Running=false end for af,
ah in ipairs(self._events.Destroy)do task.spawn(safeCall,ah)end local af=table.
find(h.Windows,self)if af then table.remove(h.Windows,af)end for ah,ai in
ipairs(self._connections)do ai:Disconnect()end self._connections={}for ah,ai in
pairs(self._inputListeners)do table.clear(ai)end table.clear(self._frameSteps)
for ah,ai in pairs(self.Flags)do if h.Flags[ah]==ai then h.Flags[ah]=nil end end
self.Flags={}tween(self.Scale,{Scale=0.9},0.2)self:_fadeOut(0.2)tween(self.
BodyStroke,{Transparency=1},0.12)tween(self.Shadow,{ImageTransparency=1},0.2)
task.delay(0.22,function()self.Gui:Destroy()end)end local function 
installFeatures()i.ATTR_LOC_TEXT='KodUILocText'i.ATTR_LOC_PLACEHOLDER=
'KodUILocPlaceholderText'function h:SetLocalization(af)af=type(af)=='table'and
af or{}if type(af.Prefix)=='string'then B.Prefix=af.Prefix end if type(af.
Default)=='string'then B.Default=af.Default end if type(af.Translations)==
'table'then for ah,ai in pairs(af.Translations)do B.Translations[ah]=B.
Translations[ah]or{}for aj,ak in pairs(ai)do B.Translations[ah][aj]=ak end end
end h:SetLanguage(af.Language or B.Language)end function h:SetLanguage(af)B.
Language=tostring(af or B.Default)local ah=B.Prefix for ai,aj in ipairs(h.
Windows)do if aj.Gui then for ak,al in ipairs(aj.Gui:GetDescendants())do local
am=al:GetAttribute(i.ATTR_LOC_TEXT)if am then setTranslated(al,'Text',ah..am)end
local an=al:GetAttribute(i.ATTR_LOC_PLACEHOLDER)if an then setTranslated(al,
'PlaceholderText',ah..an)end end end end end function h:GetLanguage()return B.
Language end function h:Translate(af)return(translate(B.Prefix..tostring(af)))
end function aa:OnOpen(af)table.insert(self._events.Open,af)end function aa:
OnClose(af)table.insert(self._events.Close,af)end function aa:OnDestroy(af)table
.insert(self._events.Destroy,af)end function aa:Show()self:Toggle(true)end
function aa:Hide()self:Toggle(false)end aa.SetToggleKey=aa.SetKeybind function
aa:SetSize(af)local ah=h._toVector2(af)if not ah then return end af=UDim2.
fromOffset(math.max(ah.X,300),math.max(ah.Y,220))self._baseSize=Vector2.new(af.X
.Offset,af.Y.Offset)tween(self.Root,{Size=af},0.25,Enum.EasingStyle.Quint)task.
delay(0.26,function()if not self._destroyed then self:_fitToScreen()self:
_clampToScreen()end end)end function aa:SetResizable(af)if self._grip then self.
_grip.Visible=af~=false end end function aa:GetElements()local af={}for ah,ai in
ipairs(self._elements)do if not ai._destroyed then table.insert(af,ai)end end
return af end function aa:GetLockedElements()local af={}for ah,ai in ipairs(self
:GetElements())do if ai.Locked then table.insert(af,ai)end end return af end
function aa:LockAll(af)for ah,ai in ipairs(self:GetElements())do if type(ai.
SetLocked)=='function'and ai._type~='Section'and ai._type~='Divider'then ai:
SetLocked(true,af)end end end function aa:UnlockAll()for af,ah in ipairs(self:
GetElements())do if ah.Locked and type(ah.SetLocked)=='function'then ah:
SetLocked(false)end end end function aa:SetAnonymous(af)self._anonymous=af==true
if self._profileName then self._profileName.Text=self._anonymous and'Anonymous'
or g.DisplayName end if self._avatar then self._avatar.Image=(not self.
_anonymous and self._avatarImage)or''end end function aa:SetBackground(af,ah)if
not self._background then self._background=create('ImageLabel',{Name=
'Background',Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ScaleType=Enum.
ScaleType.Crop,ImageTransparency=1,ZIndex=0,Parent=self.Body})addCorner(self.
_background,UDim.new(0,C.WindowRadius))self._background:SetAttribute(i.
ATTR_NO_THEME,true)end if af==nil or af==false or af==''then self._background.
Image=''return end setIcon(self._background,af)self._background.
ImageTransparency=tonumber(ah)or 0.85 end function aa:TabSection(af)local ah=
normalizeOptions(af,{Name='Title'})self._sectionCount+=1 local ai={Title=ah.
Title or'Section',Tabs={},Opened=ah.Opened~=false,Window=self,_base=self.
_sectionCount*1000,_count=0}local aj=create('TextButton',{Name='TabSection',Size
=UDim2.new(1,0,0,38),BackgroundTransparency=1,Text='',AutoButtonColor=false,
LayoutOrder=ai._base,Parent=self.TabList})local ak=create('Frame',{Position=
UDim2.fromOffset(0,12),Size=UDim2.new(1,0,0,26),BackgroundTransparency=1,Parent=
aj})local al=12 if ah.Icon then createIcon(ak,ah.Icon,u.Muted,UDim2.new(0,12,0.5
,0))al=36 end local am=createLabel({Name='Title',Position=UDim2.fromOffset(al,0)
,Size=UDim2.new(1,-(al+24),1,0),Text=ai.Title,TextSize=12,FontFace=w.Bold,
TextColor3=u.Muted,Parent=ak})local an=createChevron(ak,1,-4)local ao=
createLabel({Name='Count',AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-
28,0.5,0),Size=UDim2.fromOffset(28,18),Text='',TextSize=11,FontFace=w.Bold,
TextColor3=u.Muted,TextXAlignment=Enum.TextXAlignment.Right,Visible=false,Parent
=ak})am.Size=UDim2.new(1,-(al+58),1,0)function ai:_refreshCount()local ap=#ai.
Tabs ao.Text=tostring(ap)ao.Visible=not ai.Opened and ap>0 end ai._header=aj
local function refreshIndicator()local ap=self.CurrentTab if ap and not self.
_destroyed then self:_placeIndicator(ap)end end function ai:SetOpen(ap)ai.Opened
=ap==true an:Set(ai.Opened)for aq,ar in ipairs(ai.Tabs)do local as=ai.Opened and
not ar._userHidden ar._button:SetAttribute(i.ATTR_HIDDEN,not as)if self.Window.
_introDone then ar._button.Visible=as end end ai:_refreshCount()
refreshIndicator()end function ai:Toggle()ai:SetOpen(not ai.Opened)end function
ai:SetTitle(ap)ai.Title=tostring(ap)setTranslated(am,'Text',ai.Title)end
function ai:Tab(ap,aq)local ar=normalizeOptions(ap,{Title='Name',Description=
'Desc'})ar.Section=ai return self.Window:Tab(ar,aq)end ai.CreateTab=ai.Tab aj.
MouseButton1Click:Connect(function()ai:Toggle()end)function ai:_applyCompact(ap)
aj.Visible=not ap if ap then for aq,ar in ipairs(ai.Tabs)do ar._button:
SetAttribute(i.ATTR_HIDDEN,ar._userHidden==true)if ai.Window._introDone then ar.
_button.Visible=not ar._userHidden end end else ai:SetOpen(ai.Opened)end end an:
Set(ai.Opened)self._sections=self._sections or{}table.insert(self._sections,ai)
if self._compact then ai:_applyCompact(true)end self._currentSection=ai return
ai end aa.CreateTabSection=aa.TabSection function aa:_headerRow()if self.
_headerItems then return self._headerItems end local af=create('Frame',{Name=
'HeaderItems',AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,self.
_minimizeButton and-94 or-56,0,18),Size=UDim2.fromOffset(0,24),AutomaticSize=
Enum.AutomaticSize.X,BackgroundTransparency=1,ZIndex=5,Parent=self.Content})
create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,
HorizontalAlignment=Enum.HorizontalAlignment.Right,VerticalAlignment=Enum.
VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0
,6),Parent=af})self._headerItems=af self._headerOrder=0 if self._layoutHeader
then self:_layoutHeader()end return af end function aa:Tag(af)local ah=
normalizeOptions(af,{Name='Title',Text='Title'})local ai=self:_headerRow()self.
_headerOrder+=1 local aj=ah.Color or u.Accent local ak=create('Frame',{Size=
UDim2.fromOffset(0,22),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=aj,
BackgroundTransparency=0.86,BorderSizePixel=0,LayoutOrder=self._headerOrder,
ZIndex=5,Parent=ai})addCorner(ak,UDim.new(0,math.clamp(tonumber(ah.Radius)or 11,
0,11)))local al=addStroke(ak,aj,0.55)addPadding(ak,8,9)create('UIListLayout',{
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0
,5),Parent=ak})local am if ah.Icon then am=create('ImageLabel',{Size=UDim2.
fromOffset(12,12),BackgroundTransparency=1,ImageColor3=aj,ScaleType=Enum.
ScaleType.Fit,LayoutOrder=1,ZIndex=6,Parent=ak})if not setIcon(am,ah.Icon)then
am:Destroy()am=nil end end local an=createLabel({Size=UDim2.new(0,0,1,0),
AutomaticSize=Enum.AutomaticSize.X,Text=tostring(ah.Title or'Tag'),TextSize=12,
FontFace=w.Bold,TextColor3=aj,TextTruncate=Enum.TextTruncate.None,LayoutOrder=2,
ZIndex=6,Parent=ak})local ao={Frame=ak}function ao:SetTitle(ap)setTranslated(an,
'Text',tostring(ap))end function ao:SetColor(ap)ak.BackgroundColor3=ap al.Color=
ap an.TextColor3=ap if am then am.ImageColor3=ap end end function ao:Destroy()ak
:Destroy()end return ao end function aa:HeaderButton(af)local ah=
normalizeOptions(af,{})local ai=self:_headerRow()self._headerOrder+=1 local aj=
create('TextButton',{Size=UDim2.fromOffset(26,26),BackgroundColor3=u.Surface2,
BackgroundTransparency=1,Text='',AutoButtonColor=false,LayoutOrder=self.
_headerOrder,ZIndex=5,Parent=ai})addCorner(aj,UDim.new(0,7))local ak=create(
'ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5)
,Size=UDim2.fromOffset(15,15),BackgroundTransparency=1,ImageColor3=u.Muted,
ScaleType=Enum.ScaleType.Fit,ZIndex=6,Parent=aj})setIcon(ak,ah.Icon or'circle')
aj.MouseEnter:Connect(function()if x then return end tween(aj,{
BackgroundTransparency=0},0.15)tween(ak,{ImageColor3=u.Text},0.15)if ah.Tooltip
then self:_showTooltip(ah.Tooltip,aj)end end)aj.MouseLeave:Connect(function()
tween(aj,{BackgroundTransparency=1},0.2)tween(ak,{ImageColor3=u.Muted},0.2)self:
_hideTooltip(aj)end)aj.MouseButton1Click:Connect(function()runProtected((
'header button "%s"'):format(tostring(ah.Tooltip or ah.Icon or'button')),ah.
Callback)end)local al={Frame=aj}function al:SetIcon(am)setIcon(ak,am)end
function al:Destroy()aj:Destroy()end return al end aa.CreateTopbarButton=aa.
HeaderButton i.POPUP_VARIANTS={Primary=true,Secondary=true,Tertiary=true}
function h:Popup(af)local ah=normalizeOptions(af,{Text='Content',Message=
'Content'})local ai=h.Windows[#h.Windows]local aj local ak=ai and ai.Gui if not
ak then aj=create('ScreenGui',{Name=i.GUI_NAME..'Popup',IgnoreGuiInset=true,
ResetOnSpawn=false,DisplayOrder=1000,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,
Parent=getGuiParent()})ak=aj end local al=create('TextButton',{Name='Popup',Size
=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=
1,Text='',AutoButtonColor=false,ZIndex=200,Parent=ak})local am=create(
'CanvasGroup',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,12)
,Size=UDim2.fromOffset(340,0),AutomaticSize=Enum.AutomaticSize.Y,
BackgroundColor3=u.Background,BorderSizePixel=0,GroupTransparency=1,ZIndex=201,
Parent=al})addCorner(am,UDim.new(0,10))addStroke(am,u.Stroke)addTopHighlight(am)
addPadding(am,18,18,16,16)create('UIListLayout',{SortOrder=Enum.SortOrder.
LayoutOrder,Padding=UDim.new(0,10),Parent=am})local an=create('Frame',{Size=
UDim2.new(1,0,0,22),BackgroundTransparency=1,LayoutOrder=1,ZIndex=202,Parent=am}
)local ao=0 if ah.Icon then local ap,aq=createIcon(an,ah.Icon,u.Accent,UDim2.
new(0,0,0.5,0))ap.ZIndex=202 aq.ZIndex=202 ao=26 end createLabel({Position=UDim2
.fromOffset(ao,0),Size=UDim2.new(1,-ao,1,0),Text=tostring(ah.Title or i.LIB_NAME
),TextSize=16,FontFace=w.Bold,ZIndex=202,Parent=an})if ah.Content then
createLabel({Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Text=
tostring(ah.Content),TextSize=13,FontFace=w.Regular,TextColor3=u.Muted,
TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.
TextYAlignment.Top,LayoutOrder=2,ZIndex=202,Parent=am})end local ap=create(
'Frame',{Size=UDim2.new(1,0,0,32),BackgroundTransparency=1,LayoutOrder=3,ZIndex=
202,Parent=am})create('UIListLayout',{FillDirection=Enum.FillDirection.
Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,VerticalAlignment=
Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.
new(0,8),Parent=ap})local aq={}local ar=false function aq.Close()if ar then
return end ar=true tween(al,{BackgroundTransparency=1},0.18)tween(am,{
GroupTransparency=1,Position=UDim2.new(0.5,0,0.5,8)},0.18,Enum.EasingStyle.Quint
)task.delay(0.2,function()al:Destroy()if aj then aj:Destroy()end end)end local
as=ah.Buttons if type(as)~='table'or#as==0 then as={{Title='OK',Variant=
'Primary'}}end for at,au in ipairs(as)do local av=i.POPUP_VARIANTS[au.Variant]
and au.Variant or'Secondary'local aw=av=='Primary'local ax=av=='Tertiary'local
ay=create('TextButton',{Size=UDim2.fromOffset(0,32),AutomaticSize=Enum.
AutomaticSize.X,BackgroundColor3=aw and u.Accent or u.Surface2,
BackgroundTransparency=ax and 1 or 0,Text='',AutoButtonColor=false,LayoutOrder=
at,ZIndex=203,Parent=ap})addCorner(ay,UDim.new(0,7))if not aw and not ax then
addStroke(ay,u.Stroke)end addPadding(ay,14,14)create('UIListLayout',{
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0
,6),Parent=ay})createLabel({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.
AutomaticSize.X,Text=tostring(au.Title or au.Name or'OK'),TextSize=13,TextColor3
=aw and u.AccentDark or(ax and u.Muted or u.Text),TextTruncate=Enum.TextTruncate
.None,LayoutOrder=1,ZIndex=204,Parent=ay})if au.Icon then local az=create(
'ImageLabel',{Size=UDim2.fromOffset(14,14),BackgroundTransparency=1,ImageColor3=
aw and u.AccentDark or u.Text,ScaleType=Enum.ScaleType.Fit,LayoutOrder=2,ZIndex=
204,Parent=ay})if not setIcon(az,au.Icon)then az:Destroy()end end ay.
MouseButton1Click:Connect(function()aq.Close()runProtected(('popup button "%s"')
:format(tostring(au.Title or au.Name or'Button')),au.Callback)end)end if ah.
CloseOnBackdrop~=false then al.MouseButton1Click:Connect(aq.Close)end tween(al,{
BackgroundTransparency=0.5},0.25)tween(am,{GroupTransparency=0,Position=UDim2.
fromScale(0.5,0.5)},0.3,Enum.EasingStyle.Quint)return aq end local af={}for ah,
ai in ipairs({'and','break','do','else','elseif','end','false','for','function',
'if','in','local','nil','not','or','repeat','return','then','true','until',
'while','continue'})do af[ai]=true end local ah={}for ai,aj in ipairs({'game',
'workspace','script','print','warn','error','pairs','ipairs','require','task',
'math','string','table','Instance','Vector3','Vector2','CFrame','Color3','UDim2'
,'Enum','tostring','tonumber','typeof','type','pcall','loadstring','getgenv'})do
ah[aj]=true end i.MONO_FONT=Font.new('rbxasset://fonts/families/RobotoMono.json'
,Enum.FontWeight.Regular)local function escapeRich(ai)return(ai:gsub('&','&amp;'
):gsub('<','&lt;'):gsub('>','&gt;'))end local function colorHex(ai)return string
.format('#%02X%02X%02X',math.floor(ai.R*255+0.5),math.floor(ai.G*255+0.5),math.
floor(ai.B*255+0.5))end local function highlightLua(ai)local aj={keyword=
colorHex(u.Accent),global=colorHex(u.Glow),string=colorHex(u.Success),number=
colorHex(u.Warning),comment=colorHex(u.Muted)}local ak={}local function paint(al
,am)table.insert(ak,string.format('<font color="%s">%s</font>',aj[am],
escapeRich(al)))end local al,am=1,string.len(ai)while al<=am do local an=ai:sub(
al)local ao=an:match('^%-%-%[(=*)%[')if ao then local ap=']'..ao..']'local aq=ai
:find(ap,al,true)local ar=aq and(aq+#ap-1)or am paint(ai:sub(al,ar),'comment')al
=ar+1 elseif an:sub(1,2)=='--'then local ap=ai:find('\n',al,true)local aq=ap and
(ap-1)or am paint(ai:sub(al,aq),'comment')al=aq+1 elseif an:match('^%[=*%[')then
local ap=an:match('^%[(=*)%[')local aq=']'..ap..']'local ar=ai:find(aq,al,true)
local as=ar and(ar+#aq-1)or am paint(ai:sub(al,as),'string')al=as+1 else local
ap=an:sub(1,1)if ap=='"'or ap=="'"then local aq=al+1 while aq<=am do local ar=ai
:sub(aq,aq)if ar=='\\'then aq+=2 elseif ar==ap or ar=='\n'then break else aq+=1
end end paint(ai:sub(al,math.min(aq,am)),'string')al=aq+1 elseif ap:match('%d')
then local aq=an:match('^0[xX]%x+')or an:match('^%d+%.?%d*[eE]?[%-+]?%d*')paint(
aq,'number')al+=#aq elseif ap:match('[%a_]')then local aq=an:match('^[%w_]+')if
af[aq]then paint(aq,'keyword')elseif ah[aq]then paint(aq,'global')else table.
insert(ak,escapeRich(aq))end al+=#aq else table.insert(ak,escapeRich(ap))al+=1
end end end return table.concat(ak)end local ai=setmetatable({},{__mode='k'})
function K:Code(aj)local ak=normalizeOptions(aj,{Name='Title',Text='Code',
Content='Code'})local al=tostring(ak.Code or'')local am=create('Frame',{Size=
UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=u.
Surface2,BorderSizePixel=0,LayoutOrder=self:_nextOrder(),Parent=self.List})am:
SetAttribute(i.ATTR_NO_DRAG,true)styleCard(am)addPadding(am,12,12,10,12)create(
'UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,8),
Parent=am})local an=create('Frame',{Size=UDim2.new(1,0,0,22),
BackgroundTransparency=1,LayoutOrder=1,Parent=am})createIcon(an,'code',u.Accent,
UDim2.new(0,2,0.5,0))createLabel({Name='Title',Position=UDim2.fromOffset(24,0),
Size=UDim2.new(1,-110,1,0),Text=tostring(ak.Name or'Code'),Parent=an})local ao=
create('TextButton',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,0,0.5,0
),Size=UDim2.fromOffset(0,22),AutomaticSize=Enum.AutomaticSize.X,
BackgroundColor3=u.Surface,Text='',AutoButtonColor=false,Parent=an})addCorner(ao
,UDim.new(0,6))local ap=addStroke(ao)addPadding(ao,8,9)create('UIListLayout',{
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0
,5),Parent=ao})local aq=create('ImageLabel',{Size=UDim2.fromOffset(12,12),
BackgroundTransparency=1,ImageColor3=u.Muted,ScaleType=Enum.ScaleType.Fit,
LayoutOrder=1,Parent=ao})if not setIcon(aq,'copy')then aq:Destroy()end local ar=
createLabel({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=
'Copy',TextSize=12,TextColor3=u.Muted,TextTruncate=Enum.TextTruncate.None,
LayoutOrder=2,Parent=ao})local as=create('Frame',{Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=u.Background,BorderSizePixel
=0,LayoutOrder=2,Parent=am})addCorner(as,UDim.new(0,6))addStroke(as)addPadding(
as,12,12,10,10)local at=createLabel({Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.
AutomaticSize.Y,Text='',TextSize=13,FontFace=i.MONO_FONT,TextColor3=u.Text,
RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,
TextYAlignment=Enum.TextYAlignment.Top,Parent=as})local au={Title=ak.Name or
'Code'}local av={}local function render()local aw,ax=pcall(highlightLua,al)at.
Text=aw and ax or escapeRich(al)end function au:SetCode(aw)al=tostring(aw or'')
render()end function au:GetCode()return al end au.Get=au.GetCode function au:
OnCopy(aw)table.insert(av,aw)end function au:_rerender()render()end ao.
MouseEnter:Connect(function()if x then return end tween(ap,{Color=u.StrokeHover}
,0.12)tween(ar,{TextColor3=u.Text},0.12)end)ao.MouseLeave:Connect(function()
tween(ap,{Color=u.Stroke},0.2)tween(ar,{TextColor3=u.Muted},0.2)end)ao.
MouseButton1Click:Connect(function()h:Copy(al)ar.Text='Copied'task.delay(1.5,
function()if ar.Parent then ar.Text='Copy'end end)for aw,ax in ipairs(av)do
safeCall(ax,al)end end)render()ai[au]=true return registerElement(self,ak,au,am,
'Code')end function K:Space(aj)local ak=tonumber(aj)or(type(aj)=='table'and
tonumber(aj.Size or aj.Height))or 8 local al=create('Frame',{Size=UDim2.new(1,0,
0,ak),BackgroundTransparency=1,LayoutOrder=self:_nextOrder(),Parent=self.List})
return registerElement(self,{},{},al,'Space')end function K:Stat(aj)local ak=
normalizeOptions(aj,{Title='Name',Text='Value'})local al=i.rowH(self,ak.Desc)local am,an=createCard(self,'Frame',al)
bindHoverStroke(am,an)local ao=14 if ak.Icon then createIcon(am,ak.Icon,u.Accent
,UDim2.new(0,14,0.5,0))ao=40 end local ap,aq=createTitleBlock(am,ak.Name or
'Stat',ak.Desc,150)for ar,as in ipairs({ap,aq})do as.Position+=UDim2.fromOffset(
ao-14,0)as.Size-=UDim2.fromOffset(ao-14,0)end local ar=createLabel({AnchorPoint=
Vector2.new(1,0.5),Position=UDim2.new(1,-14,0.5,0),Size=UDim2.new(0,140,0,20),
Text=tostring(ak.Value or'-'),TextSize=14,FontFace=w.Bold,TextColor3=ak.Color or
u.Accent,TextXAlignment=Enum.TextXAlignment.Right,Parent=am})local as={Value=ak.
Value,_listeners={}}function as:Set(at)as.Value=at local au=tostring(at)if ar.
Text~=au then ar.Text=au end end as.SetValue=as.Set function as:Get()return as.
Value end function as:SetColor(at)ar.TextColor3=at end if type(ak.Update)==
'function'then local at=math.max(tonumber(ak.UpdateRate)or 1,0.05)local au=true
table.insert(as._listeners,function()au=false end)task.spawn(function()while au
and am.Parent do local av,aw=pcall(ak.Update)if av and aw~=nil then as:Set(aw)
end task.wait(at)end end)end return registerElement(self,ak,as,am,'Stat')end
function K:Image(aj)local ak=normalizeOptions(aj,{Title='Name',Text='Caption',
Desc='Caption'})local al=tonumber(ak.Height)or 150 local am=create('Frame',{Size
=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=u.
Surface2,BorderSizePixel=0,LayoutOrder=self:_nextOrder(),Parent=self.List})am:
SetAttribute(i.ATTR_NO_DRAG,true)styleCard(am)addPadding(am,8,8,8,8)create(
'UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,8),
Parent=am})local an=create('ImageLabel',{Size=UDim2.new(1,0,0,al),
BackgroundColor3=u.Background,ScaleType=ak.ScaleType or Enum.ScaleType.Fit,
LayoutOrder=1,Parent=am})an:SetAttribute(i.ATTR_NO_THEME,true)addCorner(an,UDim.
new(0,6))setIcon(an,ak.Image or ak.Icon)local ao if ak.Name or ak.Caption then
ao=createLabel({Name='Title',Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.
AutomaticSize.Y,Text=tostring(ak.Caption or ak.Name),TextSize=12,FontFace=w.
Regular,TextColor3=u.Muted,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,
LayoutOrder=2,Parent=am})addPadding(ao,4,4)end local ap={}function ap:SetImage(
aq)setIcon(an,aq)end function ap:SetHeight(aq)an.Size=UDim2.new(1,0,0,tonumber(
aq)or al)end return registerElement(self,ak,ap,am,'Image')end function aa:
FloatingButton(aj)local ak=self local al=normalizeOptions(aj,{Name='Title',Text='Title'})if al.Toggle==nil and not(al.Title or al.Name)and not al.Icon then return{SetTitle=function()end,SetVisible=function()end,Destroy=function()end}end local am=al.Toggle  local an=#(self._floating or{})self._floating=self.
_floating or{}local ao=create('TextButton',{AnchorPoint=Vector2.new(1,0.5),
Position=al.Position or UDim2.new(1,-16,0.5,an*(x and 52 or 44)),Size=UDim2.
fromOffset(0,x and 44 or 36),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3
=u.Background,Text='',AutoButtonColor=false,ZIndex=60,Parent=self.Gui})
addCorner(ao,UDim.new(1,0))local ap=addStroke(ao,u.Stroke)addPadding(ao,12,14)
create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,
VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.
LayoutOrder,Padding=UDim.new(0,7),Parent=ao})local aq=create('Frame',{Size=UDim2
.fromOffset(8,8),BackgroundColor3=u.Muted,BorderSizePixel=0,LayoutOrder=1,
Visible=am~=nil,ZIndex=61,Parent=ao})addCorner(aq,UDim.new(1,0))if al.Icon then
local ar=create('ImageLabel',{Size=UDim2.fromOffset(16,16),
BackgroundTransparency=1,ImageColor3=u.Accent,ScaleType=Enum.ScaleType.Fit,
LayoutOrder=2,ZIndex=61,Parent=ao})if not setIcon(ar,al.Icon)then ar:Destroy()
end end local ar=createLabel({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.
AutomaticSize.X,Text=tostring(al.Title or'Button'),TextSize=13,TextTruncate=Enum
.TextTruncate.AtEnd,LayoutOrder=3,ZIndex=61,Parent=ao})create('UISizeConstraint'
,{MaxSize=Vector2.new(x and 140 or 220,math.huge),Parent=ar})local as={Frame=ao}local baseKey=tostring(al.PinKey or al.Title or al.Name or'Button')local key=baseKey local dup=1 for _,f0 in ipairs(self._floating)do if f0.Key==key then dup=dup+1 key=baseKey..'#'..dup end end as.Key=key as.Pinned=al.Closable==true as.OnClose=al.OnClose create('UIGradient',{Name='Sheen',Color=ColorSequence.new(Color3.new(1,1,1),Color3.fromRGB(170,170,170)),Rotation=90,Parent=ao})ao:SetAttribute('KodUILockable',true)pcall(ak._applyFloatStyle,ak,ao) if self._unpinned then self._unpinned[key]=nil end do local fs=self._loadedConfig and self._loadedConfig.__floating if type(fs)=='table'and fs.Pos and fs.Pos[key]and not al.Position then i.placeFloating(ao,fs.Pos[key])end end ao.InputEnded:Connect(function(inp)if isPress(inp)then task.delay(0.2,function()pcall(function()ak:_autoSave()end)end)end end)
local function renderState()if not am then return end local at=am:Get()==true
tween(aq,{BackgroundColor3=at and u.Success or u.Muted},0.15)tween(ap,{Color=at
and u.Accent or u.Stroke},0.15)end local function press()if ao:GetAttribute('KodUIClosing')then return end if am and type(am.Set)=='function'then if not am.Locked then am:Set(not am:Get())end else
runProtected(('on-screen button "%s"'):format(tostring(al.Title or'Button')),al.
Callback)end renderState()local at=create('UIScale',{Scale=0.94,Parent=ao})
tween(at,{Scale=1},0.2,Enum.EasingStyle.Back)task.delay(0.21,function()at:
Destroy()end)end self:_makeDraggable(ao,press)table.insert(self._overlays,ao)
table.insert(self._floating,as)if am then task.spawn(function()local at while ao
.Parent and not am._destroyed do local au=am:Get()==true if au~=at then at=au
renderState()end task.wait(0.2)end if ao.Parent and am._destroyed then as:
Destroy()end end)end function as:SetTitle(at)setTranslated(ar,'Text',tostring(at
))end function as:SetVisible(at)ao.Visible=at~=false end function as:Destroy() if as.Key and not ak._destroyed then ak._unpinned=ak._unpinned or{}ak._unpinned[as.Key]=true end local at=table.find(ak._floating,as)if at then table.remove(ak._floating,at)end
at=table.find(ak._overlays,ao)if at then table.remove(ak._overlays,at)end ao:
Destroy()end if al.Closable then
  local cb=create('TextButton',{Name='Close',Size=UDim2.fromOffset(18,18),BackgroundTransparency=1,Text='\u{d7}',TextSize=17,TextColor3=u.Muted,AutoButtonColor=false,LayoutOrder=4,ZIndex=62,Parent=ao})
  cb.InputBegan:Connect(function(inp)if isPress(inp)then ao:SetAttribute('KodUIClosing',true)end end)
  cb.MouseButton1Click:Connect(function()
   i.sound('Close')
   if type(al.OnClose)=='function'then safeCall(al.OnClose)end
   as:Destroy()
  end)
 end
 if al.Visible==false or(al.TouchOnly and not x)then as:SetVisible(false)end renderState()return as end aa.MobileButton=aa.FloatingButton function
aa:_miniBar()if self._miniBarFrame then return self._miniBarFrame end local aj=
self._miniOptions or{}local function shown(ak)if aj[ak]==false then return false
end if type(aj.Hide)=='table'then for al,am in pairs(aj.Hide)do if am==ak or(al
==ak and am==true)then return false end end end return true end local ak=create(
'Frame',{Name='MinimizedBar',Size=UDim2.fromOffset(0,50),AutomaticSize=Enum.
AutomaticSize.X,BackgroundColor3=u.Background,BorderSizePixel=0,Active=true,
Visible=false,ZIndex=40,Parent=self.Gui})addCorner(ak,UDim.new(0,12))addStroke(
ak)addPadding(ak,10,7)create('UIListLayout',{FillDirection=Enum.FillDirection.
Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.
SortOrder.LayoutOrder,Padding=UDim.new(0,10),Parent=ak})local al=create(
'ImageLabel',{Size=UDim2.fromOffset(28,28),BackgroundTransparency=1,ImageColor3=
Color3.new(1,1,1),ScaleType=Enum.ScaleType.Fit,LayoutOrder=1,Visible=shown(
'Logo'),ZIndex=41,Parent=ak})al.Image=self._logo.Image al.ImageColor3=self._logo
.ImageColor3 al.ImageRectOffset=self._logo.ImageRectOffset al.ImageRectSize=self
._logo.ImageRectSize local am=create('Frame',{Name='Text',Size=UDim2.new(0,0,1,0
),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,LayoutOrder=2,
ZIndex=41,Parent=ak})create('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder
,VerticalAlignment=Enum.VerticalAlignment.Center,Padding=UDim.new(0,1),Parent=am
})local an=createLabel({Name='Title',Size=UDim2.fromOffset(0,17),AutomaticSize=
Enum.AutomaticSize.X,Text=self._titleLabel.Text,TextSize=14,TextTruncate=Enum.
TextTruncate.None,LayoutOrder=1,Visible=shown('Title'),ZIndex=41,Parent=am})
create('UISizeConstraint',{MaxSize=Vector2.new(i.MINI_TEXT_WIDTH,17),Parent=an})
local ao=createLabel({Name='Info',Size=UDim2.fromOffset(0,14),AutomaticSize=Enum
.AutomaticSize.X,Text='',TextSize=11,FontFace=w.Regular,TextColor3=u.Muted,
TextTruncate=Enum.TextTruncate.AtEnd,LayoutOrder=2,ZIndex=41,Parent=am})create(
'UISizeConstraint',{MaxSize=Vector2.new(i.MINI_TEXT_WIDTH,14),Parent=ao})local
ap=create('Frame',{Name='Active',Size=UDim2.fromOffset(0,22),AutomaticSize=Enum.
AutomaticSize.X,BackgroundColor3=u.Surface2,BorderSizePixel=0,LayoutOrder=3,
Visible=false,ZIndex=41,Parent=ak})addCorner(ap,UDim.new(1,0))addStroke(ap)
addPadding(ap,8,9)create('UIListLayout',{FillDirection=Enum.FillDirection.
Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.
SortOrder.LayoutOrder,Padding=UDim.new(0,6),Parent=ap})local aq=create('Frame',{
Size=UDim2.fromOffset(6,6),BackgroundColor3=u.Success,BorderSizePixel=0,
LayoutOrder=1,ZIndex=42,Parent=ap})addCorner(aq,UDim.new(1,0))local ar=
createLabel({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text='',
TextSize=11,TextTruncate=Enum.TextTruncate.None,LayoutOrder=2,ZIndex=42,Parent=
ap})local as=createLabel({Name='Stats',Size=UDim2.new(0,0,1,0),AutomaticSize=
Enum.AutomaticSize.X,Text='',TextSize=11,FontFace=w.Regular,TextColor3=u.Muted,
TextTruncate=Enum.TextTruncate.None,LayoutOrder=5,Visible=shown('Stats'),ZIndex=
41,Parent=ak})local at={}for au,av in ipairs(type(aj.Toggles)=='table'and aj.
Toggles or{})do local aw=type(av)=='table'and av.Flag or av local ax=create(
'TextButton',{Name='Toggle',Size=UDim2.fromOffset(0,24),AutomaticSize=Enum.
AutomaticSize.X,BackgroundColor3=u.Surface2,Text='',AutoButtonColor=false,
LayoutOrder=4,Visible=false,ZIndex=41,Parent=ak})addCorner(ax,UDim.new(1,0))
local ay=addStroke(ax)addPadding(ax,10,10)local az=createLabel({Size=UDim2.new(0
,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text='',TextSize=11,TextColor3=u.
Muted,TextTruncate=Enum.TextTruncate.None,ZIndex=42,Parent=ax})ax.
MouseButton1Click:Connect(function()local aA=self.Flags[tostring(aw)]if aA and
aA.Set and not aA._destroyed then aA:Set(aA.Value~=true)if self._miniRefresh
then self._miniRefresh()end end end)table.insert(at,{Flag=tostring(aw),Title=
type(av)=='table'and(av.Title or av.Name)or nil,Button=ax,Stroke=ay,Label=az})
end local function barButton(au,av,aw,ax)local ay=create('TextButton',{Name=av,
Size=UDim2.fromOffset(32,32),BackgroundColor3=u.Surface2,BackgroundTransparency=
1,Text='',AutoButtonColor=false,LayoutOrder=au,ZIndex=41,Parent=ak})addCorner(ay
,UDim.new(0,8))local az=create('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(16,16),
BackgroundTransparency=1,ImageColor3=u.Muted,ScaleType=Enum.ScaleType.Fit,ZIndex
=42,Parent=ay})setIcon(az,aw)ay.MouseEnter:Connect(function()if x then return
end tween(ay,{BackgroundTransparency=0},0.15)tween(az,{ImageColor3=u.Text},0.15)
end)ay.MouseLeave:Connect(function()tween(ay,{BackgroundTransparency=1},0.2)
tween(az,{ImageColor3=u.Muted},0.2)end)ay.MouseButton1Click:Connect(ax)return ay
end for au,av in ipairs(type(aj.Buttons)=='table'and aj.Buttons or{})do if type(
av)=='table'then local aw=barButton(6,'Custom'..au,av.Icon or'circle',function()
safeCall(av.Callback)end)if av.Tooltip or av.Title then aw.MouseEnter:Connect(
function()self:_showTooltip(tostring(av.Tooltip or av.Title),aw)end)aw.
MouseLeave:Connect(function()self:_hideTooltip(aw)end)end end end barButton(7,
'Restore','maximize-2',function()self:Minimize(false)end).Visible=shown(
'Restore')barButton(8,'Close','x',function()self:RequestClose()end).Visible=
shown('Close')local au,av=0,os.clock()local function refresh()an.Text=self.
_titleLabel.Text local aw=self._miniText if type(aw)=='function'then local ax,ay
=pcall(aw)aw=ax and ay or nil end if aw==nil or tostring(aw)==''then aw=self.
_subtitleLabel.Text end ao.Text=tostring(aw or'')ao.Visible=ao.Text~=''and
shown('Text')for ax,ay in ipairs(at)do local az=self.Flags[ay.Flag]local aA=az~=
nil and not az._destroyed and az.Set~=nil ay.Button.Visible=aA if aA then local
aB=az.Value==true ay.Label.Text=ay.Title or(az._label and az._label:match(
'^%w+ "(.*)"$'))or ay.Flag ay.Label.TextColor3=aB and u.Text or u.Muted ay.
Stroke.Color=aB and u.Accent or u.Stroke end end local ax=0 if shown('Active')
then for ay,az in ipairs(self._elements)do if az._type=='Toggle'and az.Value==
true and not az._destroyed then ax+=1 end end end ap.Visible=ax>0 ar.Text=ax..
' on'if as.Visible then local ay=os.clock()local az=math.floor(au/math.max(ay-av
,0.001)+0.5)au,av=0,ay local aA,aB=pcall(function()return math.floor(g:
GetNetworkPing()*1000)end)as.Text=('%d fps  \u{b7}  %d ms'):format(math.min(az,
999),aA and aB or 0)end end self:_makeDraggable(ak,function()self:Minimize(false
)end)self._miniBarFrame=ak self._miniBarTitle=an self._miniBarInfo=ao self.
_miniBarLogo=al self._miniRefresh=refresh self._miniCount=function()au+=1 end
return ak end function aa:_startMiniLoop()if self._miniStop then self._miniStop(
)end local aj=self:_listen('Render',self._miniCount)local ak=true self._miniStop
=function()ak=false aj()self._miniStop=nil end task.spawn(function()while ak and
not self._destroyed do task.wait(1)if ak and self.Minimized then self.
_miniRefresh()end end end)end function aa:AddHomePage(aj,ak,al)if not self.
_addHomePage then log(
[[AddHomePage needs the Home tab. Remove Home = false from your window to use it.]]
)return nil end local am=aj if type(aj)=='string'then am={Title=aj}for an,ao in
ipairs({ak,al})do if type(ao)=='function'then am.Build=ao elseif type(ao)==
'table'then am.Entries=ao elseif type(ao)=='string'then if am.Content==nil then
am.Content=ao else am.Icon=ao end end end end if type(am)~='table'then return
nil end local an=self._addHomePage(am)return an and an.Frame or nil end function
aa:SelectHomePage(aj)if not self._showHomePage or not self._homePages then
return false end local ak=tonumber(aj)if not ak then for al,am in ipairs(self.
_homePages)do if am.Title==aj then ak=al end end end if not ak or not self.
_homePages[ak]then return false end self._showHomePage(ak)return true end
 function h:SetSounds(v)h.SoundsEnabled=v==true end
function h:SetSoundVolume(v)h.SoundVolume=math.clamp(tonumber(v)or 1,0,2)end
function h:SetSound(name,id,volume,pitch)
local old=h.Sounds[name]or{'',0.5,1}
if type(id)=='number'then id='rbxassetid://'..id end
h.Sounds[name]={id or old[1],volume or old[2],pitch or old[3]}
end function h:SetParticles(v)h.Particles=v==true end function h:SetAnimations(aj)h.Animations=aj==true pcall(i.syncLoops)end function aa:RequestClose()
if self._destroyed then return end if self._closeAction=='Hide'then self:Toggle(
false)return end if not self._confirmClose then h:Destroy()return end if self.
Minimized then self:Minimize(false)end if not self.Open then self:Toggle(true)
end self:Dialog({Title='Unload '..tostring(self._titleLabel.Text~=''and self.
_titleLabel.Text or i.LIB_NAME)..'?',Content=
[[This closes the menu and turns off everything it was running. Run the script again to bring it back.]]
,Icon='power',Buttons={{Title='Cancel'},{Title='Unload',Variant='Primary',
Callback=function()task.defer(function()h:Destroy()end)end}}})end function aa:
SetMinimizedBar(aj)if type(aj)~='table'then return end self._miniOptions=self.
_miniOptions or{}for ak,al in pairs(aj)do self._miniOptions[ak]=al end if aj.
Text~=nil then self._miniText=aj.Text end local ak=self._miniBarFrame if not ak
then return end local al=ak.Position local am=self.Minimized self._miniBarFrame=
nil ak:Destroy()local an=self:_miniBar()an.Position=al if am then an.Visible=
true self._miniRefresh()self:_startMiniLoop()end end function aa:
SetMinimizedText(aj)self._miniText=aj if self.Minimized and self._miniRefresh
then self._miniRefresh()end end function aa:Minimize(aj)if aj==nil then aj=not
self.Minimized end aj=aj==true if self._destroyed or not self._introDone or aj==
(self.Minimized==true)then return end if aj and not self.Open then return end
local ak=self.Root local al=self:_miniBar()self:_hideTooltip()if aj then self.
Minimized=true self._miniBarTitle.Text=self._titleLabel.Text self._miniBarLogo.
Image=self._logo.Image self._miniRefresh()local am=ak.AbsolutePosition-self.Gui.
AbsolutePosition al.Position=UDim2.fromOffset(math.max(am.X,8),math.max(am.Y,8))
ak.Visible=false al.Visible=true self:_startMiniLoop()else self.Minimized=false
if self._miniStop then self._miniStop()end al.Visible=false local am=al.
AbsolutePosition-self.Gui.AbsolutePosition local an=ak.AbsoluteSize ak.Position=
UDim2.fromOffset(am.X+an.X*ak.AnchorPoint.X,am.Y+an.Y*ak.AnchorPoint.Y)ak.
Visible=true self:_clampToScreen()end for am,an in ipairs(self._events[aj and
'Close'or'Open'])do task.spawn(safeCall,an)end end function aa:Restore()self:
Minimize(false)end
--KODUI_DOCK_BEGIN
h.DockStats=false
function aa:_createOpenButton(ac)
 local gui=self.Gui
 local btn=create('TextButton',{Name='KodUIDock',AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,6),Size=UDim2.fromOffset(0,30),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=0.28,BorderSizePixel=0,Text='',AutoButtonColor=false,ZIndex=30,Parent=gui})
 btn:SetAttribute(i.ATTR_NO_THEME,true)
 btn:SetAttribute('KodUILockable',true)
 addCorner(btn,UDim.new(0,9))
 local st=addStroke(btn,Color3.new(1,1,1))
 st.Transparency=0.9
 st:SetAttribute(i.ATTR_NO_THEME,true)
 addPadding(btn,12,12,0,0)
 create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,9),Parent=btn})
 local function label(name,order,width,align)
  local l=createLabel({Name=name,Size=UDim2.fromOffset(width,16),Text='',TextSize=10,FontFace=w.Bold,TextColor3=Color3.new(1,1,1),TextXAlignment=align,TextTruncate=Enum.TextTruncate.None,LayoutOrder=order,ZIndex=31,Active=false,Parent=btn})
  l:SetAttribute(i.ATTR_NO_THEME,true)
  return l
 end
 local fps=label('Fps',1,42,Enum.TextXAlignment.Right)
 local icon=create('ImageLabel',{Name='Menu',Size=UDim2.fromOffset(18,18),BackgroundTransparency=1,ImageColor3=Color3.new(1,1,1),ImageTransparency=0.1,ScaleType=Enum.ScaleType.Fit,LayoutOrder=2,ZIndex=31,Active=false,Parent=btn})
 icon:SetAttribute(i.ATTR_NO_THEME,true)
 setIcon(icon,'menu')
 local mark=create('Frame',{Name='OpenMark',AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,1,3),Size=UDim2.fromOffset(0,2),BackgroundColor3=u.Accent,BorderSizePixel=0,ZIndex=32,Active=false,Parent=icon})
 addCorner(mark,UDim.new(1,0))
 mark:SetAttribute(i.ATTR_NO_THEME,true)
 task.spawn(function()
  local last
  while btn.Parent and not self._destroyed do
   local o=self.Open==true
   if o~=last then
    last=o
    mark.BackgroundColor3=u.Accent
    tween(mark,{Size=UDim2.fromOffset(o and 14 or 0,2)},0.25,Enum.EasingStyle.Quint)
   end
   task.wait(0.12)
  end
 end)
 local ping=label('Ping',3,64,Enum.TextXAlignment.Left)
 task.delay(3,function()
  if icon.Parent and icon.Image==''then
   icon.Visible=false
   local t=label('Bars',2,18,Enum.TextXAlignment.Center)
   t.Text='\u{2261}'
   t.TextSize=20
  end
 end)
 local function showStats()
  local on=h.DockStats==true
  fps.Visible=on
  ping.Visible=on
 end
 showStats()
 function self:SetDockStats(v)h.DockStats=v==true showStats()end
 i.bindPress(btn)
 btn.MouseEnter:Connect(function()if x or instantUI()then return end tween(btn,{BackgroundTransparency=0.1},0.15)end)
 btn.MouseLeave:Connect(function()tween(btn,{BackgroundTransparency=0.28},0.25)end)
 self.OpenButton=btn
 local function ok(v,good,mid)
  if v>=good then return Color3.fromRGB(110,255,150)elseif v>=mid then return Color3.fromRGB(255,214,90)end
  return Color3.fromRGB(255,95,95)
 end
 local frames=0
 local conn=d.Heartbeat:Connect(function()frames=frames+1 end)
 table.insert(self._connections,conn)
 task.spawn(function()
  while btn.Parent and not self._destroyed do
   task.wait(0.5)
   local f=math.floor(frames/0.5+0.5)
   frames=0
   if fps.Visible then
    fps.Text='FPS '..f
    fps.TextColor3=ok(f,50,30)
    local okp,ms=pcall(function()return math.floor(g:GetNetworkPing()*1000+0.5)end)
    ms=okp and ms or 0
    ping.Text='PING '..ms..' ms'
    ping.TextColor3=ms<=120 and Color3.fromRGB(110,255,150)or(ms<=220 and Color3.fromRGB(255,214,90)or Color3.fromRGB(255,95,95))
   end
   tween(icon,{ImageColor3=self.Open and u.Accent or Color3.new(1,1,1)},0.25)
  end
  conn:Disconnect()
 end)
 local home
 local function place()
  local y=6
  local okT,ti=pcall(getTopbarInset)
  if okT and ti and ti.Height and ti.Height>=30 then
   y=math.floor((ti.Min.Y+ti.Max.Y)/2-15)
  end
  home=UDim2.new(0.5,0,0,math.max(y,2))
  btn.AnchorPoint=Vector2.new(0.5,0)
  btn.Position=home
 end
 local moved=false
 place()
 local homePos=btn.Position
 self._resetOpenPos=function()moved=false place()homePos=btn.Position end
 pcall(function()
  table.insert(self._connections,c:GetPropertyChangedSignal('TopbarInset'):Connect(function()
   if btn.Position==homePos then place()homePos=btn.Position end
  end))
 end)
 if self._floatLocked==nil then self._floatLocked=true end
 btn.MouseButton1Click:Connect(function()self:Toggle()end)
 table.insert(self._overlays,btn)
 task.defer(function()if btn.Parent then i.pop(btn,0.6,0.5)end end)
end
function aa:Minimize(on)
 if self._destroyed then return end
 if on==nil then on=self.Open else on=on==true end
 self.Minimized=false
 self:Toggle(not on)
end
--KODUI_DOCK_END
--KODUI_KOD_BEGIN
h.KodFx=true
function i.accent2(c)
 c=c or u.Accent
 return c:Lerp(Color3.fromRGB(214,218,230),0.34)
end
local KSILVER=Color3.fromRGB(214,218,230)
-- window title + subtitle live in the top bar of the content area
function i.kodTop(win)
 if win._kodTop or win._destroyed or not win.Content or not win._titleLabel then return end
 win._kodTop=true
 local t,sb=win._titleLabel,win._subtitleLabel
 t.Parent=win.Content sb.Parent=win.Content
 t.ZIndex=8 sb.ZIndex=8
 t.TextSize=20 t.FontFace=w.Bold t.TextColor3=Color3.new(1,1,1)
 sb.TextSize=13
 t:SetAttribute(i.ATTR_NO_THEME,true)
 local function enforce()
  if win._destroyed then return end
  local hp=win._hiddenParts or{}
  local x=hp.SidebarButton and i.PAGE_PAD or(i.PAGE_PAD+36)
  local hasSub=tostring(sb.Text)~=''and not hp.Subtitle
  local tp=UDim2.fromOffset(x,hasSub and 10 or 18)
  local ts=UDim2.new(1,-(x+100),0,26)
  local sp=UDim2.fromOffset(x,36)
  local ss=UDim2.new(1,-(x+100),0,16)
  if t.Position~=tp then t.Position=tp end
  if t.Size~=ts then t.Size=ts end
  if sb.Position~=sp then sb.Position=sp end
  if sb.Size~=ss then sb.Size=ss end
  local tv=not hp.Title
  if t.Visible~=tv then t.Visible=tv end
  if sb.Visible~=hasSub then sb.Visible=hasSub end
 end
 for _,lbl in ipairs({t,sb})do
  for _,prop in ipairs({'Position','Size','Visible'})do
   table.insert(win._connections,lbl:GetPropertyChangedSignal(prop):Connect(enforce))
  end
 end
 table.insert(win._connections,sb:GetPropertyChangedSignal('Text'):Connect(enforce))
 enforce()
 -- shimmer over the title
 local g=create('UIGradient',{Color=ColorSequence.new({ColorSequenceKeypoint.new(0,KSILVER),ColorSequenceKeypoint.new(0.4,KSILVER),ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),ColorSequenceKeypoint.new(0.6,KSILVER),ColorSequenceKeypoint.new(1,KSILVER)}),Offset=Vector2.new(-1,0),Parent=t})
 i.loop(g,TweenInfo.new(1.3,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,false,3.8),{Offset=Vector2.new(1,0)})
 -- divider with a moving light
 local line=create('Frame',{Name='TopLine',Position=UDim2.fromOffset(i.PAGE_PAD,55),Size=UDim2.new(1,-(i.PAGE_PAD*2),0,1),BackgroundColor3=u.Stroke,BorderSizePixel=0,ZIndex=8,Active=false,Parent=win.Content})
 local lt=create('Frame',{Name='TopLight',Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=9,Active=false,Parent=line})
 lt:SetAttribute(i.ATTR_NO_THEME,true)
 local lg=create('UIGradient',{Color=ColorSequence.new(u.Accent),Transparency=i.bandSeq(0.18),Offset=Vector2.new(-1,0),Parent=lt})
 i.loop(lg,TweenInfo.new(2.8,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,false,1.2),{Offset=Vector2.new(1,0)})
 win._kodLine=line
end
-- glow, aurora and sparkles around the sidebar banner
function i.kodFx(win)
 if win._kodFx or win._destroyed or not win._logo or not win._sidebar then return end
 win._kodFx=true
 local header=win._logo.Parent
 local list={}
 local function reg(f)table.insert(list,f)return f end
 local aur=reg(create('Frame',{Name='KodAurora',Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=0.9,BorderSizePixel=0,ZIndex=0,Active=false,Parent=win._sidebar}))
 aur:SetAttribute(i.ATTR_NO_THEME,true)
 addCorner(aur,UDim.new(0,10))
 local ag=create('UIGradient',{Color=ColorSequence.new({ColorSequenceKeypoint.new(0,u.Accent),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(40,34,60)),ColorSequenceKeypoint.new(1,KSILVER)}),Rotation=35,Parent=aur})
 i.loop(ag,TweenInfo.new(16,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,-1),{Rotation=395})
 header.ClipsDescendants=true
 local glow=reg(create('ImageLabel',{Name='KodAura',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.48),Size=UDim2.new(1,-4,0,96),BackgroundTransparency=1,Image=v.Glow,ImageColor3=u.Accent,ImageTransparency=0.62,ScaleType=Enum.ScaleType.Fit,ZIndex=0,Active=false,Parent=header}))
 glow:SetAttribute(i.ATTR_NO_THEME,true)
 i.loop(glow,TweenInfo.new(2.6,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{ImageTransparency=0.82})
 for n=1,8 do
  local sz=math.random(2,3)
  local x0=0.08+math.random()*0.84
  local d=reg(create('Frame',{Name='Spark',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(x0,0.95),Size=UDim2.fromOffset(sz,sz),BackgroundColor3=n%2==0 and KSILVER or u.Accent,BackgroundTransparency=0.3,BorderSizePixel=0,ZIndex=2,Active=false,Parent=header}))
  d:SetAttribute(i.ATTR_NO_THEME,true)
  addCorner(d,UDim.new(1,0))
  i.loop(d,TweenInfo.new(2.4+math.random()*2.4,Enum.EasingStyle.Sine,Enum.EasingDirection.Out,-1,false,math.random()*3),{Position=UDim2.fromScale(math.clamp(x0+(math.random()-0.5)*0.25,0,1),0.02),BackgroundTransparency=1})
 end
 win._kodFxList=list
 i.kodFxRefresh()
end
function i.kodFxRefresh()
 local on=h.KodFx~=false and not h.Performance
 for _,win in ipairs(h.Windows)do
  for _,f in ipairs(win._kodFxList or{})do
   if f.Parent then f.Visible=on end
  end
 end
end
function h:SetKodFx(on)h.KodFx=on~=false i.kodFxRefresh()end
do
 local baseCompact=aa._setCompact
 function aa:_setCompact(on,anim)
  if self._logo then self._logo.Size=on==true and UDim2.fromOffset(46,26)or UDim2.new(1,-12,0,76)end
  return baseCompact(self,on,anim)
 end
 local baseApply=i.applyBackdrop
 function i.applyBackdrop(win)
  baseApply(win)
  if not win._kodLogo and not win._destroyed and win._logo then
   win._kodLogo=true
   pcall(i.logoShine,win._logo,2.5,2.4)
   pcall(i.kodTop,win)
   pcall(i.kodFx,win)
  end
 end
 local baseTab=aa.Tab
 function aa:Tab(...)
  local tab=baseTab(self,...)
  if type(tab)=='table'then
   if tab._pageTitle then tab._pageTitle.Visible=false end
   if tab._pageDesc then tab._pageDesc.Visible=false end
  end
  return tab
 end
 local baseSel=i.tabSelectFx
 function i.tabSelectFx(win,tab)
  baseSel(win,tab)
  if tab and tab._icon and not instantUI()then pcall(i.pop,tab._icon,0.6,0.5)end
 end
 local basePerf=h.SetPerformance
 function h:SetPerformance(...)
  local r=basePerf(self,...)
  i.kodFxRefresh()
  return r
 end
end
--KODUI_KOD_END
--KODUI_HUB_BEGIN
h.StatsWidget=true
h.CreatorName='KING'
h.HubTagline='Best Script Hub'
local GOOD,MID,BAD=Color3.fromRGB(110,255,150),Color3.fromRGB(255,214,90),Color3.fromRGB(255,95,95)
local HSILVER=Color3.fromRGB(214,218,230)
local function fpsColor(v)return v>=50 and GOOD or(v>=30 and MID or BAD)end
local function pingColor(v)return v<=120 and GOOD or(v<=220 and MID or BAD)end
local function hex(c)return string.format('#%02x%02x%02x',math.floor(c.R*255+0.5),math.floor(c.G*255+0.5),math.floor(c.B*255+0.5))end
---------------------------------------------------------------- live numbers
i.stats={fps=0,ping=0,fh={},ph={},max=36,subs={},started=false,frames=0}
function i.statsStart()
 local S=i.stats
 if S.started then return end
 S.started=true
 local conn=d.Heartbeat:Connect(function()S.frames=S.frames+1 end)
 table.insert(h._cleanup,function()S.started=false conn:Disconnect()end)
 task.spawn(function()
  local t0=os.clock()
  while S.started do
   task.wait(0.5)
   local now=os.clock()
   local dt=math.max(now-t0,0.05)
   t0=now
   S.fps=math.floor(S.frames/dt+0.5)
   S.frames=0
   local okp,ms=pcall(function()return g:GetNetworkPing()*1000 end)
   S.ping=okp and math.floor(ms+0.5)or 0
   table.insert(S.fh,S.fps)
   if #S.fh>S.max then table.remove(S.fh,1)end
   table.insert(S.ph,S.ping)
   if #S.ph>S.max then table.remove(S.ph,1)end
   for k=#S.subs,1,-1 do
    local ok2=pcall(S.subs[k],S)
    if not ok2 then table.remove(S.subs,k)end
   end
  end
 end)
end
function i.statsSub(fn)
 i.statsStart()
 table.insert(i.stats.subs,fn)
 pcall(fn,i.stats)
end
-- little bar graph
function i.spark(parent,n,props)
 local p={BackgroundTransparency=1,BorderSizePixel=0,ClipsDescendants=true,Parent=parent}
 for k,val in pairs(props or{})do p[k]=val end
 local box=create('Frame',p)
 local bars={}
 for k=1,n do
  bars[k]=create('Frame',{AnchorPoint=Vector2.new(0,1),Position=UDim2.new((k-1)/n,0,1,0),Size=UDim2.new(1/n,-1,0,1),BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=0.85,BorderSizePixel=0,Active=false,Parent=box})
  bars[k]:SetAttribute(i.ATTR_NO_THEME,true)
 end
 local obj={Box=box}
 function obj.Set(hist,lo,hi,colorFn)
  local cnt=#hist
  for k=1,n do
   local val=hist[cnt-n+k]
   local b=bars[k]
   if val==nil then
    b.Size=UDim2.new(1/n,-1,0,1)
    b.BackgroundTransparency=0.88
   else
    local f=math.clamp((val-lo)/math.max(hi-lo,1),0,1)
    b.BackgroundColor3=colorFn(val)
    b.BackgroundTransparency=0.1+(1-k/n)*0.55
    tween(b,{Size=UDim2.new(1/n,-1,f,2)},0.3,Enum.EasingStyle.Quint)
   end
  end
 end
 return obj
end
---------------------------------------------------------------- movable widget
function i.statsWidget(win)
 if h._statsGui and h._statsGui.Parent then return end
 local gui=create('ScreenGui',{Name=i.GUI_NAME..'Stats',IgnoreGuiInset=true,ResetOnSpawn=false,DisplayOrder=998,ZIndexBehavior=Enum.ZIndexBehavior.Sibling})
 gui.Parent=getGuiParent()
 h._statsGui=gui
 table.insert(win._connections,{Disconnect=function()if h._statsGui==gui then h._statsGui=nil end gui:Destroy()end})
 -- saved position and size
 local px,py,compact=14,52,false
 local file='KodUI/stats.txt'
 pcall(function()
  if isfile and isfile(file)then
   local a1,b1,c1=tostring(readfile(file)):match('(-?%d+),(-?%d+),(%d)')
   if a1 then px,py,compact=tonumber(a1),tonumber(b1),c1=='1'end
  end
 end)
 local FULL,COMP=Vector2.new(188,62),Vector2.new(128,28)
 local panel=create('Frame',{Name='Panel',Position=UDim2.fromOffset(px,py),Size=UDim2.fromOffset(compact and COMP.X or FULL.X,compact and COMP.Y or FULL.Y),BackgroundColor3=Color3.fromRGB(8,6,14),BackgroundTransparency=0.18,BorderSizePixel=0,ClipsDescendants=true,Active=true,Visible=h.StatsWidget~=false,ZIndex=2,Parent=gui})
 panel:SetAttribute(i.ATTR_NO_THEME,true)
 addCorner(panel,UDim.new(0,12))
 local stroke=addStroke(panel,Color3.new(1,1,1),0.1,1.5)
 i.spinStroke(stroke)
 local shadow=create('ImageLabel',{Position=UDim2.fromOffset(-18,-14),Size=UDim2.new(1,36,1,36),BackgroundTransparency=1,Image=v.Shadow,ImageColor3=Color3.new(0,0,0),ImageTransparency=0.55,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(49,49,450,450),ZIndex=1,Active=false,Parent=gui})
 local function mk(name,x0,y0,w0,h0,size,font,color,align)
  local l=createLabel({Name=name,Position=UDim2.fromOffset(x0,y0),Size=UDim2.fromOffset(w0,h0),Text='',TextSize=size,FontFace=font,TextColor3=color,TextXAlignment=align or Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.None,ZIndex=3,Active=false,Parent=panel})
  l:SetAttribute(i.ATTR_NO_THEME,true)
  l:SetAttribute('KodUINoTr',true)
  return l
 end
 local fLab=mk('FpsLabel',12,6,60,12,10,w.Bold,HSILVER)
 fLab.Text='FPS'
 local fVal=mk('FpsValue',12,15,72,24,20,w.Bold,GOOD)
 local pLab=mk('PingLabel',104,6,60,12,10,w.Bold,HSILVER)
 pLab.Text='PING'
 local pVal=mk('PingValue',104,15,80,24,20,w.Bold,GOOD)
 local fSpark=i.spark(panel,18,{Name='FpsSpark',Position=UDim2.fromOffset(12,42),Size=UDim2.fromOffset(74,14),ZIndex=3})
 local pSpark=i.spark(panel,18,{Name='PingSpark',Position=UDim2.fromOffset(104,42),Size=UDim2.fromOffset(74,14),ZIndex=3})
 local div=create('Frame',{Position=UDim2.fromOffset(94,8),Size=UDim2.fromOffset(1,46),BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=0.88,BorderSizePixel=0,ZIndex=3,Active=false,Parent=panel})
 local dot=create('Frame',{AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-9,0,8),Size=UDim2.fromOffset(6,6),BackgroundColor3=GOOD,BorderSizePixel=0,ZIndex=4,Active=false,Parent=panel})
 addCorner(dot,UDim.new(1,0))
 dot:SetAttribute(i.ATTR_NO_THEME,true)
 i.loop(dot,TweenInfo.new(0.9,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{BackgroundTransparency=0.7})
 local comp=createLabel({Name='Compact',Position=UDim2.fromOffset(0,0),Size=UDim2.fromScale(1,1),Text='',TextSize=13,FontFace=w.Bold,TextXAlignment=Enum.TextXAlignment.Center,RichText=true,TextTruncate=Enum.TextTruncate.None,ZIndex=3,Active=false,Parent=panel})
 comp:SetAttribute(i.ATTR_NO_THEME,true)
 local fScale=create('UIScale',{Parent=fVal})
 local pScale=create('UIScale',{Parent=pVal})
 local lastF,lastP
 local function applyMode(anim)
  local sz=compact and COMP or FULL
  local goal=UDim2.fromOffset(sz.X,sz.Y)
  if anim and not instantUI()then tween(panel,{Size=goal},0.3,Enum.EasingStyle.Quint)else panel.Size=goal end
  for _,o in ipairs({fLab,fVal,pLab,pVal,fSpark.Box,pSpark.Box,div})do o.Visible=not compact end
  comp.Visible=compact
 end
 local function refresh(S)
  if not panel.Parent then error('gone')end
  local fc,pc=fpsColor(S.fps),pingColor(S.ping)
  fVal.Text=tostring(S.fps)
  pVal.Text=S.ping..' ms'
  tween(fVal,{TextColor3=fc},0.3)
  tween(pVal,{TextColor3=pc},0.3)
  comp.Text='<font color="'..hex(fc)..'">'..S.fps..'</font> FPS   <font color="'..hex(pc)..'">'..S.ping..'</font> ms'
  tween(dot,{BackgroundColor3=fc},0.3)
  if S.fps~=lastF and not compact then fScale.Scale=1.12 tween(fScale,{Scale=1},0.35,Enum.EasingStyle.Back)end
  if S.ping~=lastP and not compact then pScale.Scale=1.12 tween(pScale,{Scale=1},0.35,Enum.EasingStyle.Back)end
  lastF,lastP=S.fps,S.ping
  if not compact then
   fSpark.Set(S.fh,0,70,fpsColor)
   pSpark.Set(S.ph,0,300,function(vv)return pingColor(vv)end)
  end
 end
 applyMode(false)
 i.statsSub(refresh)
 -- drag (and tap to shrink / expand)
 local dragging,moved,start,orig=false,false,Vector2.zero,Vector2.zero
 local function clamp(x0,y0)
  local sz=gui.AbsoluteSize
  local pw=panel.AbsoluteSize
  return math.clamp(x0,0,math.max(sz.X-pw.X,0)),math.clamp(y0,0,math.max(sz.Y-pw.Y,0))
 end
 local function follow()shadow.Position=UDim2.new(panel.Position.X.Scale,panel.Position.X.Offset-18,panel.Position.Y.Scale,panel.Position.Y.Offset-14)shadow.Size=UDim2.fromOffset(panel.Size.X.Offset+36,panel.Size.Y.Offset+36)end
 panel:GetPropertyChangedSignal('Position'):Connect(follow)
 panel:GetPropertyChangedSignal('Size'):Connect(follow)
 follow()
 local function save()
  pcall(function()
   if makefolder and isfolder and not isfolder('KodUI')then makefolder('KodUI')end
   if writefile then writefile(file,math.floor(panel.Position.X.Offset)..','..math.floor(panel.Position.Y.Offset)..','..(compact and 1 or 0))end
  end)
 end
 panel.InputBegan:Connect(function(inp)
  if not isPress(inp)then return end
  dragging=true moved=false
  start=Vector2.new(inp.Position.X,inp.Position.Y)
  orig=Vector2.new(panel.Position.X.Offset,panel.Position.Y.Offset)
  tween(stroke,{Thickness=2.5},0.12)
 end)
 table.insert(win._connections,b.InputChanged:Connect(function(inp)
  if not dragging or not isMove(inp)then return end
  local cur=Vector2.new(inp.Position.X,inp.Position.Y)
  local dl=cur-start
  if dl.Magnitude>6 then moved=true end
  if moved then
   local nx,ny=clamp(orig.X+dl.X,orig.Y+dl.Y)
   panel.Position=UDim2.fromOffset(nx,ny)
  end
 end))
 table.insert(win._connections,b.InputEnded:Connect(function(inp)
  if not dragging or not isPress(inp)then return end
  dragging=false
  tween(stroke,{Thickness=1.5},0.2)
  if moved then save()else
   compact=not compact
   applyMode(true)
   i.pop(panel,0.96,0.25)
   save()
   pcall(refresh,i.stats)
  end
 end))
 -- keep inside the screen if it changes
 pcall(function()
  table.insert(win._connections,gui:GetPropertyChangedSignal('AbsoluteSize'):Connect(function()
   local nx,ny=clamp(panel.Position.X.Offset,panel.Position.Y.Offset)
   panel.Position=UDim2.fromOffset(nx,ny)
  end))
 end)
 -- entrance
 if not instantUI()then
  panel.Position=UDim2.fromOffset(px,py-16)
  tween(panel,{Position=UDim2.fromOffset(px,py)},0.5,Enum.EasingStyle.Back)
 end
 h._statsPanel=panel
 shadow.Visible=panel.Visible
 panel:GetPropertyChangedSignal('Visible'):Connect(function()shadow.Visible=panel.Visible end)
end
function h:SetStatsWidget(on)
 h.StatsWidget=on~=false
 if h._statsPanel and h._statsPanel.Parent then h._statsPanel.Visible=h.StatsWidget
 elseif h.StatsWidget then
  local win=h.Windows[#h.Windows]
  if win then pcall(i.statsWidget,win)end
 end
end
function h:ResetStatsWidget()
 if h._statsPanel and h._statsPanel.Parent then h._statsPanel.Position=UDim2.fromOffset(14,52)end
 pcall(function()if delfile and isfile and isfile('KodUI/stats.txt')then delfile('KodUI/stats.txt')end end)
end
function aa:SetStatsWidget(on)h:SetStatsWidget(on)end
function aa:SetDockStats(on)h:SetStatsWidget(on)end
---------------------------------------------------------------- creator info (long press)
function i.hubInfo(win)
 local code=i.discordCode(h.DiscordInvite)
 local line1='Created by '..tostring(h.CreatorName)..' \u{2022} '..tostring(h.HubTagline)
 local close,refs=i.discordNotice(win,{Title=tostring(win.Title or'KOD HUB'),Text=line1,Button='JOIN DISCORD',Skip='Close'},nil)
 task.spawn(function()
  local okb,body=pcall(function()return i.tr.http('https://discord.com/api/v10/invites/'..code..'?with_counts=true')end)
  if not okb or not body then return end
  local okj,j=pcall(function()return e:JSONDecode(body)end)
  if not okj or type(j)~='table'then return end
  local m,o=tonumber(j.approximate_member_count),tonumber(j.approximate_presence_count)
  if m and refs and refs.Sub and refs.Sub.Parent then
   refs.Sub.Text=line1..'\n'..tostring(m)..' members'..(o and(' \u{2022} '..tostring(o)..' online')or'')
  end
 end)
 return close
end
---------------------------------------------------------------- flat, wide floating button
function aa:_createOpenButton(ac)
 local gui=self.Gui
 local btn=create('TextButton',{Name='KodUIDock',AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,6),Size=UDim2.fromOffset(140,24),BackgroundColor3=Color3.fromRGB(8,6,14),BackgroundTransparency=0.15,BorderSizePixel=0,Text='',AutoButtonColor=false,ClipsDescendants=true,ZIndex=30,Parent=gui})
 btn:SetAttribute(i.ATTR_NO_THEME,true)
 btn:SetAttribute('KodUILockable',true)
 addCorner(btn,UDim.new(0,8))
 local st=addStroke(btn,u.Accent,0.55,1)
 st:SetAttribute(i.ATTR_NO_THEME,true)
 local logo=i.logoPic(btn,{Name='DockLogo',Position=UDim2.fromOffset(8,3),Size=UDim2.fromOffset(34,18),ZIndex=31,Active=false})
 local lbl=createLabel({Name='DockText',Position=UDim2.fromOffset(48,0),Size=UDim2.new(1,-84,1,0),Text='KOD HUB',TextSize=12,FontFace=w.Bold,TextColor3=HSILVER,TextTruncate=Enum.TextTruncate.None,ZIndex=31,Active=false,Parent=btn})
 lbl:SetAttribute(i.ATTR_NO_THEME,true)
 local icon=create('ImageLabel',{Name='Menu',AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-9,0.5,0),Size=UDim2.fromOffset(14,14),BackgroundTransparency=1,ImageColor3=Color3.new(1,1,1),ImageTransparency=0.1,ScaleType=Enum.ScaleType.Fit,ZIndex=31,Active=false,Parent=btn})
 icon:SetAttribute(i.ATTR_NO_THEME,true)
 setIcon(icon,'menu')
 local mark=create('Frame',{Name='OpenMark',AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-28,0.5,0),Size=UDim2.fromOffset(5,5),BackgroundColor3=u.Accent,BackgroundTransparency=0.6,BorderSizePixel=0,ZIndex=31,Active=false,Parent=btn})
 addCorner(mark,UDim.new(1,0))
 mark:SetAttribute(i.ATTR_NO_THEME,true)
 local hold=create('Frame',{Name='Hold',AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,0),Size=UDim2.new(0,0,0,2),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=33,Active=false,Parent=btn})
 hold:SetAttribute(i.ATTR_NO_THEME,true)
 pcall(i.accentGrad,hold,0,'ab')
 local sheen=create('Frame',{Name='Sheen',Position=UDim2.fromScale(-0.4,0),Size=UDim2.fromScale(0.3,1),BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=0.88,BorderSizePixel=0,ZIndex=32,Active=false,Parent=btn})
 create('UIGradient',{Transparency=i.bandSeq(0.3),Parent=sheen})
 i.loop(sheen,TweenInfo.new(1.2,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,false,4),{Position=UDim2.fromScale(1.1,0)})
 task.delay(3,function()
  if icon.Parent and icon.Image==''then icon.Visible=false lbl.Size=UDim2.new(1,-56,1,0)end
 end)
 i.bindPress(btn)
 btn.MouseEnter:Connect(function()if x or instantUI()then return end tween(btn,{BackgroundTransparency=0.02},0.15)tween(st,{Transparency=0.2},0.15)end)
 btn.MouseLeave:Connect(function()tween(btn,{BackgroundTransparency=0.15},0.25)tween(st,{Transparency=0.55},0.25)end)
 self.OpenButton=btn
 task.spawn(function()
  local last
  while btn.Parent and not self._destroyed do
   local o=self.Open==true
   if o~=last then
    last=o
    tween(mark,{BackgroundTransparency=o and 0 or 0.6,Size=UDim2.fromOffset(o and 7 or 5,o and 7 or 5)},0.25,Enum.EasingStyle.Back)
    tween(icon,{ImageColor3=o and u.Accent or Color3.new(1,1,1)},0.25)
   end
   task.wait(0.12)
  end
 end)
 -- tap toggles; holding for 5 seconds opens the creator / Discord card
 local holding,fired,t0=false,false,0
 local holdTw
 local function reset()
  holding=false
  if holdTw then pcall(function()holdTw:Cancel()end)holdTw=nil end
  tween(hold,{Size=UDim2.new(0,0,0,2)},0.2)
  lbl.Text='KOD HUB'
 end
 btn.InputBegan:Connect(function(inp)
  if not isPress(inp)or holding then return end
  holding=true fired=false t0=os.clock()
  hold.Size=UDim2.new(0,0,0,2)
  local okT,tw=pcall(function()return a:Create(hold,TweenInfo.new(5,Enum.EasingStyle.Linear),{Size=UDim2.new(1,0,0,2)})end)
  if okT and tw then holdTw=tw tw:Play()end
  task.spawn(function()
   while holding and btn.Parent and not self._destroyed do
    local el=os.clock()-t0
    if el>=0.7 and el<5 then lbl.Text='HOLD '..math.ceil(5-el)..'s'end
    if el>=5 then
     fired=true
     reset()
     pcall(i.burst,btn,u.Accent,16)
     i.sound('Click')
     local okI,errI=pcall(i.hubInfo,self)
     if not okI then log('info card failed: '..tostring(errI))end
     break
    end
    task.wait(0.1)
   end
  end)
 end)
 btn.InputEnded:Connect(function(inp)
  if not isPress(inp)then return end
  if fired then fired=false return end
  if not holding then return end
  local el=os.clock()-t0
  reset()
  if el<0.45 then self:Toggle()end
 end)
 local home
 local function place()
  local y=6
  local okT,ti=pcall(getTopbarInset)
  if okT and ti and ti.Height and ti.Height>=30 then
   y=math.floor((ti.Min.Y+ti.Max.Y)/2-12)
  end
  home=UDim2.new(0.5,0,0,math.max(y,2))
  btn.AnchorPoint=Vector2.new(0.5,0)
  btn.Position=home
 end
 place()
 local homePos=btn.Position
 self._resetOpenPos=function()place()homePos=btn.Position end
 pcall(function()
  table.insert(self._connections,c:GetPropertyChangedSignal('TopbarInset'):Connect(function()
   if btn.Position==homePos then place()homePos=btn.Position end
  end))
 end)
 if self._floatLocked==nil then self._floatLocked=true end
 table.insert(self._overlays,btn)
 task.defer(function()if btn.Parent then i.pop(btn,0.6,0.5)end end)
end
---------------------------------------------------------------- profile tab extras
function i.profileExtras(win,tab)
 local list=tab.List
 local info,about=list:FindFirstChild('Info'),list:FindFirstChild('About')
 if info then info.LayoutOrder=3 end
 if about then about.LayoutOrder=4 end
 local function card(name,order)
  local f=create('Frame',{Name=name,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=u.Surface2,BorderSizePixel=0,LayoutOrder=order,Parent=list})
  f:SetAttribute(i.ATTR_NO_DRAG,true)
  styleCard(f)
  return f
 end
 -- badges
 local badges=create('Frame',{Name='Badges',Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=2,Parent=list})
 create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,Wraps=true,Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder,Parent=badges})
 local function chip(icon,text,color,order)
  local c=create('Frame',{Size=UDim2.fromOffset(0,24),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=u.Surface2,BorderSizePixel=0,LayoutOrder=order,Parent=badges})
  addCorner(c,UDim.new(1,0))
  local s=addStroke(c,color,0.45)
  s:SetAttribute(i.ATTR_NO_THEME,true)
  addPadding(c,9,10)
  create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,Padding=UDim.new(0,5),SortOrder=Enum.SortOrder.LayoutOrder,Parent=c})
  local ic=create('ImageLabel',{LayoutOrder=1,Size=UDim2.fromOffset(13,13),BackgroundTransparency=1,ImageColor3=color,ScaleType=Enum.ScaleType.Fit,Parent=c})
  ic:SetAttribute(i.ATTR_NO_THEME,true)
  if not setIcon(ic,icon)then ic.Visible=false end
  local l=createLabel({LayoutOrder=2,Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=text,TextSize=11,FontFace=w.Bold,TextColor3=color,TextTruncate=Enum.TextTruncate.None,Parent=c})
  l:SetAttribute(i.ATTR_NO_THEME,true)
  l:SetAttribute('KodUINoTr',true)
  if not instantUI()then i.pop(c,0.7,0.4+order*0.05)end
 end
 local n=0
 local function add(icon,text,color)n=n+1 chip(icon,text,color,n)end
 add('shield-check','KOD MEMBER',u.Accent)
 local premium=false
 pcall(function()premium=g.MembershipType==Enum.MembershipType.Premium end)
 if premium then add('crown',"PREMIUM",Color3.fromRGB(232,186,90))end
 if(tonumber(g.AccountAge)or 0)>=365 then add('award','VETERAN',HSILVER)end
 add(x and'smartphone'or'monitor',x and'MOBILE'or'PC',HSILVER)
 pcall(function()add('terminal',string.upper(tostring((identifyexecutor())or'EXECUTOR')),HSILVER)end)
 -- live graph card
 local live=card('Live',5)
 addPadding(live,14,14,12,12)
 create('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,8),Parent=live})
 createLabel({Size=UDim2.new(1,0,0,16),Text='Live performance',TextSize=12,TextColor3=u.Muted,LayoutOrder=1,Parent=live})
 local row=create('Frame',{Size=UDim2.new(1,0,0,64),BackgroundTransparency=1,LayoutOrder=2,Parent=live})
 local function col(x0,name)
  local lab=createLabel({Position=UDim2.new(x0,0,0,0),Size=UDim2.new(0.5,-8,0,14),Text=name,TextSize=11,TextColor3=u.Muted,Parent=row})
  local val=createLabel({Position=UDim2.new(x0,0,0,14),Size=UDim2.new(0.5,-8,0,24),Text='...',TextSize=21,FontFace=w.Bold,Parent=row})
  val:SetAttribute(i.ATTR_NO_THEME,true)
  val:SetAttribute('KodUINoTr',true)
  local sp=i.spark(row,24,{Position=UDim2.new(x0,0,0,42),Size=UDim2.new(0.5,-12,0,20)})
  return val,sp
 end
 local fv,fs=col(0,'FPS')
 local pv,ps=col(0.5,'PING')
 local sess=createLabel({Size=UDim2.new(1,0,0,16),Text='',TextSize=12,FontFace=w.Regular,TextColor3=u.Muted,LayoutOrder=3,Parent=live})
 sess:SetAttribute('KodUINoTr',true)
 local t0=os.clock()
 i.statsSub(function(S)
  if not live.Parent then error('gone')end
  fv.Text=tostring(S.fps)
  fv.TextColor3=fpsColor(S.fps)
  pv.Text=S.ping..' ms'
  pv.TextColor3=pingColor(S.ping)
  fs.Set(S.fh,0,70,fpsColor)
  ps.Set(S.ph,0,300,pingColor)
  local el=math.floor(os.clock()-t0)
  sess.Text=string.format('Session %02d:%02d:%02d  \u{2022}  %s',math.floor(el/3600),math.floor(el/60)%60,el%60,os.date('%H:%M'))
 end)
 -- creator card
 local cr=card('Creator',6)
 addPadding(cr,14,14,14,14)
 local logoBox=create('Frame',{Size=UDim2.fromOffset(112,64),BackgroundTransparency=1,Parent=cr})
 local g1=create('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(120,80),BackgroundTransparency=1,Image=v.Glow,ImageColor3=u.Accent,ImageTransparency=0.7,ScaleType=Enum.ScaleType.Fit,Parent=logoBox})
 g1:SetAttribute(i.ATTR_NO_THEME,true)
 i.loop(g1,TweenInfo.new(2.4,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{ImageTransparency=0.88})
 local lg=i.logoPic(logoBox,{Size=UDim2.fromScale(1,1),ZIndex=2})
 i.logoShine(lg,1,2.4)
 createLabel({Position=UDim2.fromOffset(126,0),Size=UDim2.new(1,-126,0,22),Text=tostring(win.Title or'KOD HUB'),TextSize=17,FontFace=w.Bold,Parent=cr})
 createLabel({Position=UDim2.fromOffset(126,22),Size=UDim2.new(1,-126,0,16),Text='Created by '..tostring(h.CreatorName),TextSize=13,FontFace=w.Regular,TextColor3=u.Muted,Parent=cr})
 local jb=create('TextButton',{Position=UDim2.fromOffset(126,44),Size=UDim2.fromOffset(122,26),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,AutoButtonColor=false,Text='',ClipsDescendants=true,Parent=cr})
 addCorner(jb,UDim.new(0,8))
 pcall(i.accentGrad,jb,0,nil)
 createLabel({Size=UDim2.fromScale(1,1),Text='JOIN DISCORD',TextSize=12,FontFace=w.Bold,TextColor3=Color3.new(1,1,1),TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=Enum.TextTruncate.None,ZIndex=2,Active=false,Parent=jb})
 cr.Size=UDim2.new(1,0,0,98)
 cr.AutomaticSize=Enum.AutomaticSize.None
 jb.MouseButton1Click:Connect(function()
  i.burst(jb,Color3.new(1,1,1),12,true)
  local _,okj=i.joinDiscord(h.DiscordInvite)
  if okj then pcall(function()h:Notify({Title='Discord',Content='Invite copied: discord.gg/'..i.discordCode(h.DiscordInvite),Type='Success'})end)end
 end)
 local ib=create('TextButton',{Position=UDim2.fromOffset(254,44),Size=UDim2.fromOffset(26,26),BackgroundColor3=u.Surface3,BorderSizePixel=0,AutoButtonColor=false,Text='i',TextColor3=u.Text,TextSize=14,FontFace=w.Bold,Parent=cr})
 addCorner(ib,UDim.new(0,8))
 ib.MouseButton1Click:Connect(function()pcall(i.hubInfo,win)end)
end
do
 local baseBuild=aa._buildPlayerTab
 function aa:_buildPlayerTab(tab)
  baseBuild(self,tab)
  local ok,err=pcall(i.profileExtras,self,tab)
  if not ok then log('profile extras failed: '..tostring(err))end
 end
 local baseApply=i.applyBackdrop
 function i.applyBackdrop(win)
  baseApply(win)
  if not win._hubInit and not win._destroyed then
   win._hubInit=true
   task.spawn(function()
    local waited=0
    while not win._introDone and not win._destroyed and waited<30 do task.wait(0.25)waited=waited+0.25 end
    if win._destroyed then return end
    if h.StatsWidget~=false then
     local ok,err=pcall(i.statsWidget,win)
     if not ok then log('stats widget failed: '..tostring(err))end
    end
   end)
  end
 end
end
--KODUI_HUB_END
--KODUI_POLISH_BEGIN
do
local SILV=Color3.fromRGB(214,218,230)
local GOODC,MIDC,BADC=Color3.fromRGB(110,255,150),Color3.fromRGB(255,214,90),Color3.fromRGB(255,95,95)
local function fpsCol(n)return n>=50 and GOODC or(n>=30 and MIDC or BADC)end
local function pingCol(n)return n<=120 and GOODC or(n<=220 and MIDC or BADC)end
local function hx(c)return string.format('#%02x%02x%02x',math.floor(c.R*255+0.5),math.floor(c.G*255+0.5),math.floor(c.B*255+0.5))end
h.IntroFx=true
h.TypeFx=true
---------------------------------------------------------------- text effects
-- typewriter: reveals the text one character at a time
function i.typeText(lbl,text,cps,delay)
 if not lbl or not lbl.Parent then return end
 text=text or lbl.Text
 lbl.Text=text
 if instantUI()or h.TypeFx==false or h.Performance==true then return end
 local id=(lbl:GetAttribute('KodTypeId')or 0)+1
 lbl:SetAttribute('KodTypeId',id)
 lbl.MaxVisibleGraphemes=0
 task.spawn(function()
  if delay and delay>0 then task.wait(delay)end
  local n=utf8.len(text)or #text
  local step=1/math.max(cps or 40,5)
  for k=1,n do
   if not lbl.Parent or lbl:GetAttribute('KodTypeId')~=id then return end
   lbl.MaxVisibleGraphemes=k
   task.wait(step)
  end
  if lbl.Parent and lbl:GetAttribute('KodTypeId')==id then lbl.MaxVisibleGraphemes=-1 end
 end)
end
-- letter by letter fade-in (each letter rises, flashes white and settles)
function i.letters(label,opts)
 opts=opts or{}
 if not label or not label.Parent or instantUI()or h.TypeFx==false or h.Performance==true then return nil end
 local txt=label.Text
 local row=create('Frame',{Name='Letters',AnchorPoint=label.AnchorPoint,Position=label.Position,Size=label.Size,BackgroundTransparency=1,BorderSizePixel=0,ZIndex=label.ZIndex,Active=false,Parent=label.Parent})
 create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=opts.Align or Enum.HorizontalAlignment.Center,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=row})
 label.Visible=false
 local n=0
 local base=label.TextColor3
 local flash=opts.Flash or Color3.new(1,1,1)
 for _,cp in utf8.codes(txt)do
  local ch=utf8.char(cp)
  n=n+1
  if ch==' 'then
   create('Frame',{LayoutOrder=n,Size=UDim2.fromOffset(math.max(3,math.floor(label.TextSize*0.32)),1),BackgroundTransparency=1,Parent=row})
  else
   local slot=create('Frame',{LayoutOrder=n,Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,Active=false,Parent=row})
   local l=createLabel({Text=ch,Size=UDim2.new(0,0,1,0),Position=UDim2.fromOffset(0,10),AutomaticSize=Enum.AutomaticSize.X,TextSize=label.TextSize,FontFace=label.FontFace,TextColor3=flash,TextTransparency=1,TextTruncate=Enum.TextTruncate.None,ZIndex=label.ZIndex,Active=false,Parent=slot})
   l:SetAttribute('KodUINoTr',true)
   l:SetAttribute(i.ATTR_NO_THEME,true)
   task.delay((opts.Delay or 0)+n*(opts.Stagger or 0.05),function()
    if not l.Parent then return end
    tween(l,{TextTransparency=0,Position=UDim2.fromOffset(0,0)},0.38,Enum.EasingStyle.Back)
    task.delay(0.22,function()if l.Parent then tween(l,{TextColor3=base},0.5)end end)
   end)
  end
 end
 return row
end
---------------------------------------------------------------- light beams, particles and sweep
function i.lightBeams(parent,z,count,alpha,speed)
 local box=create('Frame',{Name='KodBeams',Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,ClipsDescendants=true,ZIndex=z,Active=false,Parent=parent})
 local rot=create('Frame',{Name='Rot',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(1500,1500),BackgroundTransparency=1,ZIndex=z,Active=false,Parent=box})
 for k=1,count do
  local bm=create('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.new(0,70+(k*37)%90,1,0),Rotation=(k-1)*(180/count)+8,BackgroundColor3=k%2==0 and SILV or u.Accent,BackgroundTransparency=alpha or 0.92,BorderSizePixel=0,ZIndex=z,Active=false,Parent=rot})
  bm:SetAttribute(i.ATTR_NO_THEME,true)
  create('UIGradient',{Transparency=i.bandSeq(0.42),Parent=bm})
  i.loop(bm,TweenInfo.new(2.2+k*0.6,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{BackgroundTransparency=math.min((alpha or 0.92)+0.06,0.99)})
 end
 i.loop(rot,TweenInfo.new(speed or 30,Enum.EasingStyle.Linear,Enum.EasingDirection.In,-1),{Rotation=360})
 return box
end
function i.risingDots(parent,z,count,big)
 for n=1,count do
  local sz=big and math.random(10,26)or math.random(2,5)
  local x0=math.random()
  local dt=create('Frame',{Name='Dot',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(x0,1.05),Size=UDim2.fromOffset(sz,sz),BackgroundColor3=n%3==0 and SILV or u.Accent,BackgroundTransparency=big and 0.9 or 0.35,BorderSizePixel=0,ZIndex=z,Active=false,Parent=parent})
  dt:SetAttribute(i.ATTR_NO_THEME,true)
  addCorner(dt,UDim.new(1,0))
  i.loop(dt,TweenInfo.new((big and 9 or 4.5)+math.random()*(big and 6 or 5),Enum.EasingStyle.Sine,Enum.EasingDirection.Out,-1,false,math.random()*5),{Position=UDim2.fromScale(math.clamp(x0+(math.random()-0.5)*0.25,0,1),-0.06),BackgroundTransparency=1})
 end
end
function i.sweepLine(parent,z,period,thick)
 local sw=create('Frame',{Name='Sweep',Size=UDim2.new(1,0,0,thick or 120),Position=UDim2.new(0,0,0,-(thick or 120)),BackgroundColor3=u.Accent,BackgroundTransparency=0.9,BorderSizePixel=0,ZIndex=z,Active=false,Parent=parent})
 sw:SetAttribute(i.ATTR_NO_THEME,true)
 create('UIGradient',{Rotation=90,Transparency=i.bandSeq(0.5),Parent=sw})
 i.loop(sw,TweenInfo.new(period or 3.4,Enum.EasingStyle.Linear,Enum.EasingDirection.In,-1,false,0.4),{Position=UDim2.new(0,0,1,0)})
 return sw
end
function i.introFx(layer,z)
 if instantUI()or h.IntroFx==false or h.Performance==true then return end
 local fx=create('Frame',{Name='KodIntroFx',Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,ClipsDescendants=true,ZIndex=z,Active=false,Parent=layer})
 i.lightBeams(fx,z,4,0.93,34)
 i.risingDots(fx,z,16,true)
 i.risingDots(fx,z,26,false)
 i.sweepLine(fx,z,3.6,150)
end
---------------------------------------------------------------- intro: loader + notice + window
do
 local base=i.runLoader
 function i.runLoader(self,ac)
  base(self,ac)
  pcall(function()
   local layer=self.Gui:FindFirstChild('KodLoader')
   if not layer then return end
   i.introFx(layer,50)
   local card=layer:FindFirstChild('Card')
   if not card then return end
   local lbls={}
   for _,l in ipairs(card:GetDescendants())do
    if l:IsA('TextLabel')and l.Name~='Percent'and l.Parent==card then table.insert(lbls,l)end
   end
   local stepL,tipL=lbls[1],lbls[#lbls]
   if stepL then
    local last=stepL.Text
    i.typeText(stepL,stepL.Text,46,0.45)
    stepL:GetPropertyChangedSignal('Text'):Connect(function()
     if stepL.Text~=last then last=stepL.Text i.typeText(stepL,stepL.Text,52)end
    end)
   end
   if tipL and tipL~=stepL then
    tipL.TextSize=14 tipL.FontFace=w.Bold tipL.TextColor3=SILV tipL.TextTransparency=0
    i.letters(tipL,{Delay=0.5,Stagger=0.06})
   end
  end)
 end
end
do
 local base=i.discordNotice
 function i.discordNotice(win,opts,done)
  local close,refs=base(win,opts,done)
  pcall(function()
   local layer=win.Gui:FindFirstChild('KodDiscordNotice')
   if layer then i.introFx(layer,60)end
   if refs then
    i.letters(refs.Title,{Delay=0.4,Stagger=0.05})
    local s=refs.Sub
    s.TextTransparency=0
    i.typeText(s,s.Text,70,0.9)
   end
  end)
  return close,refs
 end
end
do
 local base=aa._playIntro
 function aa:_playIntro(...)
  base(self,...)
  pcall(function()
   if instantUI()or h.IntroFx==false then return end
   task.delay(0.12,function()
    if self._destroyed or not self.Root or not self.Root.Parent then return end
    pcall(i.ring,self.Root,u.Accent)
    pcall(i.burst,self.Root,u.Accent,26)
    local t1,t2=self._titleLabel,self._subtitleLabel
    if t1 and t1.Parent then i.typeText(t1,t1.Text,28,0.3)end
    if t2 and t2.Parent then i.typeText(t2,t2.Text,44,0.9)end
   end)
  end)
 end
end
---------------------------------------------------------------- FPS / ping widget (new design)
function i.statsWidget(win)
 if h._statsGui and h._statsGui.Parent then return end
 local gui=create('ScreenGui',{Name=i.GUI_NAME..'Stats',IgnoreGuiInset=true,ResetOnSpawn=false,DisplayOrder=998,ZIndexBehavior=Enum.ZIndexBehavior.Sibling})
 gui.Parent=getGuiParent()
 h._statsGui=gui
 table.insert(win._connections,{Disconnect=function()if h._statsGui==gui then h._statsGui=nil end gui:Destroy()end})
 local px,py,compact=14,52,false
 local file='KodUI/stats.txt'
 pcall(function()
  if isfile and isfile(file)then
   local a1,b1,c1=tostring(readfile(file)):match('(-?%d+),(-?%d+),(%d)')
   if a1 then px,py,compact=tonumber(a1),tonumber(b1),c1=='1'end
  end
 end)
 local FULL,COMP=Vector2.new(226,100),Vector2.new(150,28)
 local shadow=create('ImageLabel',{Name='Shadow',Position=UDim2.fromOffset(px-20,py-14),Size=UDim2.fromOffset(FULL.X+40,FULL.Y+40),BackgroundTransparency=1,Image=v.Shadow,ImageColor3=Color3.new(0,0,0),ImageTransparency=0.45,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(49,49,450,450),ZIndex=1,Active=false,Parent=gui})
 local halo=create('ImageLabel',{Name='Halo',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromOffset(px+FULL.X/2,py+FULL.Y/2),Size=UDim2.fromOffset(FULL.X+90,FULL.Y+70),BackgroundTransparency=1,Image=v.Glow,ImageColor3=u.Accent,ImageTransparency=0.8,ScaleType=Enum.ScaleType.Fit,ZIndex=1,Active=false,Parent=gui})
 halo:SetAttribute(i.ATTR_NO_THEME,true)
 i.loop(halo,TweenInfo.new(2.6,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{ImageTransparency=0.9})
 local panel=create('Frame',{Name='Panel',Position=UDim2.fromOffset(px,py),Size=UDim2.fromOffset(compact and COMP.X or FULL.X,compact and COMP.Y or FULL.Y),BackgroundColor3=Color3.fromRGB(9,7,16),BackgroundTransparency=0.1,BorderSizePixel=0,ClipsDescendants=true,ZIndex=2,Active=true,Parent=gui})
 panel:SetAttribute(i.ATTR_NO_THEME,true)
 addCorner(panel,UDim.new(0,12))
 local stroke=addStroke(panel,Color3.new(1,1,1),0.05,1.5)
 i.spinStroke(stroke)
 local wash=create('Frame',{Name='Wash',Size=UDim2.fromScale(1,1),BackgroundColor3=u.Accent,BackgroundTransparency=0.82,BorderSizePixel=0,ZIndex=2,Active=false,Parent=panel})
 wash:SetAttribute(i.ATTR_NO_THEME,true)
 create('UIGradient',{Rotation=60,Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.6,0.85),NumberSequenceKeypoint.new(1,1)}),Parent=wash})
 local flashF=create('Frame',{Name='Flash',Size=UDim2.fromScale(1,1),BackgroundColor3=BADC,BackgroundTransparency=1,BorderSizePixel=0,ZIndex=7,Active=false,Parent=panel})
 flashF:SetAttribute(i.ATTR_NO_THEME,true)
 -- moving light
 local sheen=create('Frame',{Name='Sheen',Position=UDim2.fromScale(-0.5,0),Size=UDim2.fromScale(0.35,1),BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=0.9,BorderSizePixel=0,ZIndex=6,Active=false,Parent=panel})
 create('UIGradient',{Transparency=i.bandSeq(0.35),Parent=sheen})
 i.loop(sheen,TweenInfo.new(2.4,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,false,2.4),{Position=UDim2.fromScale(1.2,0)})
 local function mk(name,x0,y0,w0,h0,size,font,color,align,rich)
  local l=createLabel({Name=name,Position=UDim2.fromOffset(x0,y0),Size=UDim2.fromOffset(w0,h0),Text='',TextSize=size,FontFace=font,TextColor3=color,TextXAlignment=align or Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.None,RichText=rich==true,ZIndex=4,Active=false,Parent=panel})
  l:SetAttribute(i.ATTR_NO_THEME,true)
  l:SetAttribute('KodUINoTr',true)
  return l
 end
 -- header
 local logo=i.logoPic(panel,{Name='StatLogo',Position=UDim2.fromOffset(9,4),Size=UDim2.fromOffset(32,18),ZIndex=4,Active=false})
 local head=mk('Head',44,5,80,14,10,w.Bold,SILV)
 head.Text='KOD HUB'
 local mem=mk('Mem',104,6,60,12,9,w.Medium,u.Muted)
 local status=mk('Status',0,5,0,14,10,w.Bold,GOODC,Enum.TextXAlignment.Right)
 status.AnchorPoint=Vector2.new(1,0)
 status.Position=UDim2.new(1,-24,0,5)
 status.Size=UDim2.fromOffset(90,14)
 local dot=create('Frame',{AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-10,0,9),Size=UDim2.fromOffset(6,6),BackgroundColor3=GOODC,BorderSizePixel=0,ZIndex=5,Active=false,Parent=panel})
 addCorner(dot,UDim.new(1,0))
 dot:SetAttribute(i.ATTR_NO_THEME,true)
 i.loop(dot,TweenInfo.new(0.8,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{BackgroundTransparency=0.75})
 local hl=create('Frame',{Name='HeadLine',Position=UDim2.fromOffset(9,24),Size=UDim2.new(1,-18,0,1),BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=0.8,BorderSizePixel=0,ZIndex=4,Active=false,Parent=panel})
 pcall(i.accentGrad,hl,0,'ab')
 -- numbers
 local fLab=mk('FpsLabel',12,28,60,11,9,w.Bold,u.Muted)
 fLab.Text='FPS'
 local fVal=mk('FpsValue',12,37,92,26,23,w.Bold,GOODC)
 local pLab=mk('PingLabel',122,28,60,11,9,w.Bold,u.Muted)
 pLab.Text='PING'
 local pVal=mk('PingValue',122,37,100,26,23,w.Bold,GOODC)
 local div=create('Frame',{Name='Div',Position=UDim2.fromOffset(113,30),Size=UDim2.fromOffset(1,66),BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=0.88,BorderSizePixel=0,ZIndex=4,Active=false,Parent=panel})
 local fSpark=i.spark(panel,20,{Name='FpsSpark',Position=UDim2.fromOffset(12,66),Size=UDim2.fromOffset(92,16),ZIndex=4})
 local pSpark=i.spark(panel,20,{Name='PingSpark',Position=UDim2.fromOffset(122,66),Size=UDim2.fromOffset(92,16),ZIndex=4})
 local fInfo=mk('FpsInfo',12,84,98,11,9,w.Regular,u.Muted)
 local pInfo=mk('PingInfo',122,84,98,11,9,w.Regular,u.Muted)
 -- corner ticks
 local ticks={}
 for k=1,4 do
  local rx=(k==2 or k==4)and 1 or 0
  local ry=(k>=3)and 1 or 0
  local ax,ay=rx==1 and -1 or 1,ry==1 and -1 or 1
  for part=1,2 do
   local tk=create('Frame',{AnchorPoint=Vector2.new(rx,ry),Position=UDim2.new(rx,-ax*3,ry,-ay*3),Size=part==1 and UDim2.fromOffset(8,1)or UDim2.fromOffset(1,8),BackgroundColor3=u.Accent,BackgroundTransparency=0.35,BorderSizePixel=0,ZIndex=6,Active=false,Parent=panel})
   tk:SetAttribute(i.ATTR_NO_THEME,true)
   table.insert(ticks,tk)
  end
 end
 for _,tk in ipairs(ticks)do i.loop(tk,TweenInfo.new(1.4,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{BackgroundTransparency=0.85})end
 local comp=createLabel({Name='Compact',Position=UDim2.fromOffset(0,0),Size=UDim2.fromScale(1,1),Text='',TextSize=13,FontFace=w.Bold,TextXAlignment=Enum.TextXAlignment.Center,RichText=true,TextTruncate=Enum.TextTruncate.None,ZIndex=4,Active=false,Parent=panel})
 comp:SetAttribute(i.ATTR_NO_THEME,true)
 local fScale=create('UIScale',{Parent=fVal})
 local pScale=create('UIScale',{Parent=pVal})
 local lift=create('UIScale',{Scale=h.StatsScale or 1,Parent=panel})
 h._statsLift=lift
 panel.BackgroundTransparency=1-(h.StatsOpacity or 0.9)
 local fullObjs={logo,head,mem,status,hl,fLab,fVal,pLab,pVal,div,fSpark.Box,pSpark.Box,fInfo,pInfo}
 local function follow()
  local sx,sy=panel.Size.X.Offset,panel.Size.Y.Offset
  shadow.Position=UDim2.fromOffset(panel.Position.X.Offset-20,panel.Position.Y.Offset-14)
  shadow.Size=UDim2.fromOffset(sx+40,sy+40)
  halo.Position=UDim2.fromOffset(panel.Position.X.Offset+sx/2,panel.Position.Y.Offset+sy/2)
  halo.Size=UDim2.fromOffset(sx+90,sy+70)
 end
 panel:GetPropertyChangedSignal('Position'):Connect(follow)
 panel:GetPropertyChangedSignal('Size'):Connect(follow)
 follow()
 local function applyMode(anim)
  local sz=compact and COMP or FULL
  local goal=UDim2.fromOffset(sz.X,sz.Y)
  if anim and not instantUI()then tween(panel,{Size=goal},0.3,Enum.EasingStyle.Quint)else panel.Size=goal end
  for _,o in ipairs(fullObjs)do o.Visible=not compact end
  comp.Visible=compact
 end
 local lastF,lastP,lastStat,lowFlag
 local function refresh(S)
  if not panel.Parent then error('gone')end
  local fc,pc=fpsCol(S.fps),pingCol(S.ping)
  fVal.Text=tostring(S.fps)
  pVal.Text=S.ping..' ms'
  tween(fVal,{TextColor3=fc},0.3)
  tween(pVal,{TextColor3=pc},0.3)
  local stat,sc='SMOOTH',GOODC
  if S.fps<30 or S.ping>220 then stat,sc='LAGGY',BADC elseif S.fps<50 or S.ping>120 then stat,sc='STABLE',MIDC end
  status.Text=stat
  pcall(function()local mb=game:GetService('Stats'):GetTotalMemoryUsageMb()mem.Text=math.floor(mb+0.5)..' MB'end)
  tween(status,{TextColor3=sc},0.3)
  tween(dot,{BackgroundColor3=sc},0.3)
  comp.Text='<font color="'..hx(sc)..'">\u{25CF}</font>  <font color="'..hx(fc)..'">'..S.fps..'</font> FPS   <font color="'..hx(pc)..'">'..S.ping..'</font> ms'
  if stat~=lastStat then
   lastStat=stat
   tween(halo,{ImageColor3=stat=='SMOOTH'and u.Accent or sc},0.5)
   if stat=='LAGGY'and not instantUI()then
    flashF.BackgroundTransparency=0.7
    tween(flashF,{BackgroundTransparency=1},0.8)
   end
  end
  if not compact then
   if S.fps~=lastF then fScale.Scale=1.14 tween(fScale,{Scale=1},0.4,Enum.EasingStyle.Back)end
   if S.ping~=lastP then pScale.Scale=1.14 tween(pScale,{Scale=1},0.4,Enum.EasingStyle.Back)end
   fSpark.Set(S.fh,0,70,fpsCol)
   pSpark.Set(S.ph,0,300,pingCol)
   local function agg(hist)
    local lo,hi,sum=1e9,0,0
    for _,q in ipairs(hist)do lo=math.min(lo,q)hi=math.max(hi,q)sum=sum+q end
    local c2=#hist
    if c2==0 then return 0,0,0 end
    return math.floor(sum/c2+0.5),lo,hi
   end
   local fa,fl,fh2=agg(S.fh)
   local pa,pl,ph2=agg(S.ph)
   fInfo.Text='AVG '..fa..'  MIN '..fl
   pInfo.Text='AVG '..pa..'  MAX '..ph2
  end
  lastF,lastP=S.fps,S.ping
 end
 applyMode(false)
 i.statsSub(refresh)
 -- drag (tap = compact / full)
 local dragging,moved,start,orig=false,false,Vector2.zero,Vector2.zero
 local function clamp(x0,y0)
  local sz=gui.AbsoluteSize
  local pw=panel.AbsoluteSize
  if sz.X<=0 or sz.Y<=0 then return x0,y0 end
  return math.clamp(x0,0,math.max(sz.X-pw.X,0)),math.clamp(y0,0,math.max(sz.Y-pw.Y,0))
 end
 local function save()
  pcall(function()
   if makefolder and isfolder and not isfolder('KodUI')then makefolder('KodUI')end
   if writefile then writefile(file,math.floor(panel.Position.X.Offset)..','..math.floor(panel.Position.Y.Offset)..','..(compact and 1 or 0))end
  end)
 end
 panel.InputBegan:Connect(function(inp)
  if not isPress(inp)then return end
  dragging=true moved=false
  start=Vector2.new(inp.Position.X,inp.Position.Y)
  orig=Vector2.new(panel.Position.X.Offset,panel.Position.Y.Offset)
  tween(stroke,{Thickness=2.5},0.12)
  tween(lift,{Scale=(h.StatsScale or 1)*1.04},0.15,Enum.EasingStyle.Quint)
  tween(shadow,{ImageTransparency=0.25},0.15)
 end)
 table.insert(win._connections,b.InputChanged:Connect(function(inp)
  if not dragging or not isMove(inp)then return end
  local dl=Vector2.new(inp.Position.X,inp.Position.Y)-start
  if dl.Magnitude>6 then moved=true end
  if moved then
   local nx,ny=clamp(orig.X+dl.X,orig.Y+dl.Y)
   panel.Position=UDim2.fromOffset(nx,ny)
  end
 end))
 table.insert(win._connections,b.InputEnded:Connect(function(inp)
  if not dragging or not isPress(inp)then return end
  dragging=false
  tween(stroke,{Thickness=1.5},0.2)
  tween(lift,{Scale=h.StatsScale or 1},0.25,Enum.EasingStyle.Back)
  tween(shadow,{ImageTransparency=0.45},0.25)
  if moved then save()else
   compact=not compact
   applyMode(true)
   i.pop(panel,0.96,0.25)
   save()
   pcall(refresh,i.stats)
  end
 end))
 pcall(function()
  table.insert(win._connections,gui:GetPropertyChangedSignal('AbsoluteSize'):Connect(function()
   local nx,ny=clamp(panel.Position.X.Offset,panel.Position.Y.Offset)
   panel.Position=UDim2.fromOffset(nx,ny)
  end))
 end)
 panel.MouseEnter:Connect(function()tween(wash,{BackgroundTransparency=0.7},0.2)end)
 panel.MouseLeave:Connect(function()tween(wash,{BackgroundTransparency=0.82},0.3)end)
 -- entrance: slides in, then the labels type themselves
 if not instantUI()then
  panel.Position=UDim2.fromOffset(px,py-18)
  tween(panel,{Position=UDim2.fromOffset(px,py)},0.55,Enum.EasingStyle.Back)
  i.typeText(head,'KOD HUB',14,0.3)
  i.typeText(fLab,'FPS',10,0.5)
  i.typeText(pLab,'PING',10,0.6)
 else
  head.Text='KOD HUB' fLab.Text='FPS' pLab.Text='PING'
 end
 if compact then head.Text='KOD HUB' fLab.Text='FPS' pLab.Text='PING'end
 table.insert(h._themeListeners,function()
  if not panel.Parent then return end
  halo.ImageColor3=u.Accent
  wash.BackgroundColor3=u.Accent
  for _,tk in ipairs(ticks)do tk.BackgroundColor3=u.Accent end
  pcall(i.accentGrad,hl,0,'ab')
 end)
 h._statsPanel=panel
 shadow.Visible=panel.Visible
 halo.Visible=panel.Visible
 panel:GetPropertyChangedSignal('Visible'):Connect(function()shadow.Visible=panel.Visible halo.Visible=panel.Visible end)
end
---------------------------------------------------------------- profile avatar polish
function i.heroPolish(win,tab)
 local list=tab.List
 local hero=list and list:FindFirstChild('Hero')
 if not hero then return end
 local H=hero.Size.Y.Offset
 -- picture shown until the 3D avatar is ready
 local bust=create('ImageLabel',{Name='BustFallback',AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,6),Size=UDim2.fromOffset(H*0.9,H*0.9),BackgroundTransparency=1,Image='rbxthumb://type=AvatarBust&id='..tostring(g.UserId)..'&w=420&h=420',ScaleType=Enum.ScaleType.Fit,ZIndex=1,Active=false,Parent=hero})
 bust:SetAttribute(i.ATTR_NO_THEME,true)
 task.spawn(function()
  for _=1,50 do
   task.wait(0.4)
   if not bust.Parent then return end
   local vp=hero:FindFirstChild('Avatar3D')
   local wm=vp and vp:FindFirstChildOfClass('WorldModel')
   if wm and wm:FindFirstChildOfClass('Model')then
    tween(bust,{ImageTransparency=1},0.6)
    return
   end
  end
 end)
 -- light, floor glow, particles, scan
 i.lightBeams(hero,1,3,0.93,40)
 local floor=create('ImageLabel',{Name='FloorGlow',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.88,0),Size=UDim2.fromOffset(H*1.3,H*0.42),BackgroundTransparency=1,Image=v.Glow,ImageColor3=u.Accent,ImageTransparency=0.45,ScaleType=Enum.ScaleType.Fit,ZIndex=1,Active=false,Parent=hero})
 floor:SetAttribute(i.ATTR_NO_THEME,true)
 i.loop(floor,TweenInfo.new(2.2,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{ImageTransparency=0.75,Size=UDim2.fromOffset(H*1.5,H*0.5)})
 if not instantUI()and h.Performance~=true then
  i.risingDots(hero,3,14,false)
  i.sweepLine(hero,3,4.2,90)
 end
 -- corner brackets
 for k=1,4 do
  local rx=(k==2 or k==4)and 1 or 0
  local ry=(k>=3)and 1 or 0
  local ax,ay=rx==1 and -1 or 1,ry==1 and -1 or 1
  for part=1,2 do
   local tk=create('Frame',{AnchorPoint=Vector2.new(rx,ry),Position=UDim2.new(rx,-ax*7,ry,-ay*7),Size=part==1 and UDim2.fromOffset(16,2)or UDim2.fromOffset(2,16),BackgroundColor3=u.Accent,BackgroundTransparency=0.3,BorderSizePixel=0,ZIndex=6,Active=false,Parent=hero})
   tk:SetAttribute(i.ATTR_NO_THEME,true)
   i.loop(tk,TweenInfo.new(1.6,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{BackgroundTransparency=0.8})
  end
 end
 -- account chip (top left) and live status pill (bottom right)
 local function pill(name,x0,y0,ax,ay,txt,color)
  local f=create('Frame',{Name=name,AnchorPoint=Vector2.new(ax,ay),Position=UDim2.new(ax,x0,ay,y0),Size=UDim2.fromOffset(0,22),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=Color3.fromRGB(8,6,14),BackgroundTransparency=0.25,BorderSizePixel=0,ZIndex=6,Active=false,Parent=hero})
  addCorner(f,UDim.new(1,0))
  addStroke(f,color,0.5,1)
  addPadding(f,9,10)
  create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder,Parent=f})
  local dt=create('Frame',{LayoutOrder=1,Size=UDim2.fromOffset(6,6),BackgroundColor3=color,BorderSizePixel=0,ZIndex=7,Active=false,Parent=f})
  addCorner(dt,UDim.new(1,0))
  dt:SetAttribute(i.ATTR_NO_THEME,true)
  i.loop(dt,TweenInfo.new(0.9,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{BackgroundTransparency=0.7})
  local l=createLabel({LayoutOrder=2,Size=UDim2.fromOffset(0,22),AutomaticSize=Enum.AutomaticSize.X,Text=txt,TextSize=11,FontFace=w.Bold,TextColor3=SILV,TextTruncate=Enum.TextTruncate.None,ZIndex=7,Active=false,Parent=f})
  l:SetAttribute('KodUINoTr',true)
  return l,dt
 end
 local age=tonumber(g.AccountAge)or 0
 pill('AccountChip',12,12,0,0,'DAY '..age,u.Accent)
 local live,liveDot=pill('LivePill',-12,-12,1,1,'ONLINE',GOODC)
 i.statsSub(function(S)
  if not live.Parent then error('gone')end
  live.Text='ONLINE  '..S.ping..' ms'
  liveDot.BackgroundColor3=pingCol(S.ping)
 end)
 -- name and username type themselves whenever the tab opens
 local nameL,userL
 for _,c in ipairs(hero:GetChildren())do
  if c:IsA('TextLabel')then
   if c.Text==g.DisplayName then nameL=c elseif c.Text=='@'..g.Name then userL=c end
  end
 end
 local function play()
  if instantUI()then return end
  if nameL then i.typeText(nameL,g.DisplayName,26,0.15)end
  if userL then i.typeText(userL,'@'..g.Name,34,0.5)end
  i.pop(hero,0.985,0.35)
 end
 local function header(order,txt)
  local f=create('Frame',{Name='Header',Size=UDim2.new(1,0,0,22),BackgroundTransparency=1,LayoutOrder=order,Active=false,Parent=list})
  local l=createLabel({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=string.upper(txt),TextSize=11,FontFace=w.Bold,TextColor3=u.Muted,TextTruncate=Enum.TextTruncate.None,Active=false,Parent=f})
  l:SetAttribute('KodUINoTr',true)
  local ln=create('Frame',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,0,0.5,0),Size=UDim2.new(1,-(#txt*8+16),0,1),BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=0.8,BorderSizePixel=0,Active=false,Parent=f})
  pcall(i.accentGrad,ln,0,'ab')
 end
 header(10,'Quick actions')
 play()
 if tab._page then tab._page:GetPropertyChangedSignal('Visible'):Connect(function()if tab._page.Visible then play()end end)end
end
do
 local base=aa._buildPlayerTab
 function aa:_buildPlayerTab(tab)
  base(self,tab)
  local ok,err=pcall(i.heroPolish,self,tab)
  if not ok then log('profile polish failed: '..tostring(err))end
 end
end
end
--KODUI_POLISH_END
--KODUI_EXTRAS_BEGIN
do
h.WelcomeToast=true
h.LagAlert=true
h.PanicKey=Enum.KeyCode.End
h._panic=false
-- hides every KodUI screen at once (and brings it back)
function h:Panic(on,restoreAfter)
 if on==nil then on=not h._panic end
 h._panic=on==true
 if h._panic and restoreAfter then task.delay(restoreAfter,function()if h._panic then h:Panic(false)end end)end
 for _,win in ipairs(h.Windows)do
  pcall(function()if win.Gui then win.Gui.Enabled=not h._panic end end)
 end
 pcall(function()if h._statsGui then h._statsGui.Enabled=not h._panic end end)
 return h._panic
end
function aa:Panic(on)return h:Panic(on)end
do
 local base=aa._playIntro
 function aa:_playIntro(...)
  base(self,...)
  if self._extrasDone then return end
  self._extrasDone=true
  -- panic key (PC)
  pcall(function()
   table.insert(self._connections,b.InputBegan:Connect(function(inp,gp)
    if gp or b:GetFocusedTextBox()then return end
    if inp.KeyCode==h.PanicKey then h:Panic()end
   end))
  end)
  -- Alt + 1..9 jumps to a tab (PC)
  pcall(function()
   local keys={Enum.KeyCode.One,Enum.KeyCode.Two,Enum.KeyCode.Three,Enum.KeyCode.Four,Enum.KeyCode.Five,Enum.KeyCode.Six,Enum.KeyCode.Seven,Enum.KeyCode.Eight,Enum.KeyCode.Nine}
   table.insert(self._connections,b.InputBegan:Connect(function(inp,gp)
    if gp or not self.Open or b:GetFocusedTextBox()then return end
    if not(b:IsKeyDown(Enum.KeyCode.LeftAlt)or b:IsKeyDown(Enum.KeyCode.RightAlt))then return end
    local n=table.find(keys,inp.KeyCode)
    local t=n and self.Tabs and self.Tabs[n]
    if t then pcall(function()self:SelectTab(t)end)end
   end))
  end)
  -- welcome toast
  task.delay(1.8,function()
   if self._destroyed or h.WelcomeToast==false then return end
   pcall(function()h:Notify({Title='Welcome, '..tostring(g.DisplayName),Content='KOD HUB by '..tostring(h.CreatorName or'KING')..' is ready. Hold the top button for 5s for creator info.',Type='Success',Duration=5})end)
  end)
  -- lag alert: 6 seconds of very low FPS suggests performance mode once in a while
  local low,cool=0,0
  i.statsSub(function(S)
   if self._destroyed then error('gone')end
   if h.LagAlert==false or h.Performance==true then low=0 return end
   if S.fps>0 and S.fps<22 then low=low+1 else low=0 end
   if low>=12 and os.clock()>cool then
    low=0 cool=os.clock()+150
    pcall(function()h:Notify({Title='Low FPS detected',Content='Turn on Performance mode in Settings > Motion to make the interface lighter.',Type='Warning',Duration=7})end)
   end
  end)
 end
end
end

h.StatsScale=1
h.StatsOpacity=0.9
function h:SetStatsStyle(scale,opacity)
 if scale then h.StatsScale=math.clamp(scale,0.6,1.8)end
 if opacity then h.StatsOpacity=math.clamp(opacity,0.3,1)end
 pcall(function()
  if h._statsLift and h._statsLift.Parent then tween(h._statsLift,{Scale=h.StatsScale},0.2,Enum.EasingStyle.Quint)end
  if h._statsPanel and h._statsPanel.Parent then tween(h._statsPanel,{BackgroundTransparency=1-h.StatsOpacity},0.2)end
 end)
end
h.AccentPresets={Violet=Color3.fromRGB(158,78,255),Purple=Color3.fromRGB(190,100,255),Magenta=Color3.fromRGB(235,80,200),Blue=Color3.fromRGB(80,130,255),Cyan=Color3.fromRGB(60,200,235),Emerald=Color3.fromRGB(70,215,150),Gold=Color3.fromRGB(240,190,70),Crimson=Color3.fromRGB(235,70,90),Silver=Color3.fromRGB(190,196,215)}
h.AccentOrder={'Violet','Purple','Magenta','Blue','Cyan','Emerald','Gold','Crimson','Silver'}
-- one switch for how rich the visuals are
function h:SetQuality(q)
 q=tostring(q or'High')
 h.Quality=q
 local low=q=='Low'
 local bal=q=='Balanced'
 pcall(function()h:SetPerformance(low)end)
 h.IntroFx=not(low or bal)
 h.TypeFx=not low
 pcall(function()h:SetKodFx(not low and not bal)end)
 if q=='Ultra'then pcall(function()h:SetBackdropFx(true)end)h.AvatarSpin=0.28 else h.AvatarSpin=0.18 end
end
--KODUI_EXTRAS_END
--KODUI_ANIM_BEGIN
do
local function fx()return not(instantUI()or h.Performance==true)end
local function slideUp(el,delay,dist)
 if not el or not el.Parent then return end
 local p0=el.Position
 el.Position=UDim2.new(p0.X.Scale,p0.X.Offset,p0.Y.Scale,p0.Y.Offset+(dist or 18))
 task.delay(delay,function()
  if el.Parent then tween(el,{Position=p0},0.5,Enum.EasingStyle.Back)end
 end)
end
-- children of a page rise one after another
local function cascade(list,maxn,step)
 if not fx()or not list then return end
 local n=0
 for _,c in ipairs(list:GetChildren())do
  if (c:IsA('Frame')or c:IsA('GuiButton'))and n<(maxn or 10)then
   n=n+1
   local sc=c:FindFirstChild('KodUIPop')
   if not sc then sc=create('UIScale',{Name='KodUIPop',Parent=c})end
   sc.Scale=0.93
   task.delay(n*(step or 0.04),function()
    if sc.Parent then tween(sc,{Scale=1},0.45,Enum.EasingStyle.Back)end
   end)
  end
 end
end
i.cascade=cascade
---------------------------------------------------------------- loader finish: glowing bar head, flash, ring
do
 local base=i.runLoader
 function i.runLoader(self,ac)
  base(self,ac)
  pcall(function()
   if not fx()then return end
   local layer=self.Gui:FindFirstChild('KodLoader')
   local card=layer and layer:FindFirstChild('Card')
   if not card then return end
   local pct=card:FindFirstChild('Percent')
   if not pct then return end
   local head=create('ImageLabel',{Name='ProgHead',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromOffset(26,189),Size=UDim2.fromOffset(50,30),BackgroundTransparency=1,Image=v.Glow,ImageColor3=Color3.new(1,1,1),ImageTransparency=0.25,ScaleType=Enum.ScaleType.Fit,ZIndex=56,Active=false,Parent=card})
   head:SetAttribute(i.ATTR_NO_THEME,true)
   local mark=0
   pct:GetPropertyChangedSignal('Text'):Connect(function()
    local n=tonumber(pct.Text:match('%d+'))or 0
    head.Position=UDim2.fromOffset(26+288*math.clamp(n/100,0,1),189)
    local m=math.floor(n/25)
    if m>mark then mark=m i.pop(pct,1.25,0.35)end
    if n>=100 and head.Parent then
     tween(head,{ImageTransparency=1,Size=UDim2.fromOffset(120,60)},0.5)
     local fl=create('Frame',{Name='Flash',Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=0.55,BorderSizePixel=0,ZIndex=58,Active=false,Parent=card})
     addCorner(fl,UDim.new(0,18))
     tween(fl,{BackgroundTransparency=1},0.6)
     pcall(i.ring,card,u.Accent)
    end
   end)
  end)
 end
end
---------------------------------------------------------------- notice: staggered entrance
do
 local base=i.discordNotice
 function i.discordNotice(win,opts,done)
  local close,refs=base(win,opts,done)
  pcall(function()
   if not fx()or not refs or not refs.Card then return end
   local k=0
   for _,nm in ipairs({'Invite','Pulse','Join','Continue'})do
    local el=refs.Card:FindFirstChild(nm)
    if el then slideUp(el,0.55+k*0.1,20)k=k+1 end
   end
  end)
  return close,refs
 end
end
---------------------------------------------------------------- window intro: light wipe, sidebar and page cascade
do
 local base=aa._playIntro
 function aa:_playIntro(...)
  base(self,...)
  pcall(function()
   if not fx()then return end
   local host=self.Body or self.Root
   if host then
    local wipe=create('Frame',{Name='IntroWipe',Position=UDim2.fromScale(-0.5,0),Size=UDim2.fromScale(0.4,1),BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=0.82,BorderSizePixel=0,ZIndex=200,Active=false,Parent=host})
    create('UIGradient',{Transparency=i.bandSeq(0.4),Parent=wipe})
    tween(wipe,{Position=UDim2.fromScale(1.2,0)},1.1,Enum.EasingStyle.Quint)
    task.delay(1.3,function()if wipe.Parent then wipe:Destroy()end end)
   end
   for k,t in ipairs(self.Tabs or{})do
    if t._button then
     local sc=t._button:FindFirstChild('KodUIPop')
     if not sc then sc=create('UIScale',{Name='KodUIPop',Parent=t._button})end
     sc.Scale=0.7
     task.delay(0.35+k*0.06,function()if sc.Parent then tween(sc,{Scale=1},0.5,Enum.EasingStyle.Back)end end)
    end
   end
   local first=self.Tabs and self.Tabs[1]
   if first then cascade(first.List,10,0.06)end
  end)
 end
end
---------------------------------------------------------------- tab change: cards cascade in
do
 local base=aa.SelectTab
 if type(base)=='function'then
  function aa:SelectTab(tab,...)
   local r=base(self,tab,...)
   if self._introDone then pcall(function()cascade(tab and tab.List,9,0.035)end)end
   return r
  end
 end
end
end
--KODUI_ANIM_END
--KODUI_HUBCARD_BEGIN
do
local SILV=Color3.fromRGB(214,218,230)
local function pingCol(n)return n<=120 and Color3.fromRGB(110,255,150)or(n<=220 and Color3.fromRGB(255,214,90)or Color3.fromRGB(255,95,95))end
local function fpsCol(n)return n>=50 and Color3.fromRGB(110,255,150)or(n>=30 and Color3.fromRGB(255,214,90)or Color3.fromRGB(255,95,95))end
---------------------------------------------------------------- creator card (hold the top button for 5s)
function i.hubCard(win)
 local gui=win.Gui
 local old=gui:FindFirstChild('KodHubCard')
 if old then old:Destroy()end
 local code=i.discordCode(h.DiscordInvite)
 local W0,H0=380,452
 local fin=false
 local layer=create('Frame',{Name='KodHubCard',Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=70,Active=true,Parent=gui})
 local dim=create('TextButton',{Name='Dim',Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.fromRGB(5,3,10),BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Text='',ZIndex=70,Parent=layer})
 local card=create('CanvasGroup',{Name='Card',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,30),Size=UDim2.fromOffset(W0,H0),BackgroundColor3=u.Background,BorderSizePixel=0,GroupTransparency=1,ZIndex=71,Parent=layer})
 addCorner(card,UDim.new(0,18))
 local stroke=addStroke(card,Color3.new(1,1,1),0,2)
 i.spinStroke(stroke)
 local okS,sz=pcall(function()return gui.AbsoluteSize end)
 local fit=1
 if okS and typeof(sz)=='Vector2'and sz.X>0 then fit=math.clamp(math.min((sz.X-20)/W0,(sz.Y-20)/H0),0.5,1.1)end
 local scale=create('UIScale',{Scale=fit*0.88,Parent=card})
 local glow=create('ImageLabel',{Name='Glow',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0,70),Size=UDim2.fromOffset(340,190),BackgroundTransparency=1,Image=v.Glow,ImageColor3=u.Accent,ImageTransparency=0.55,ScaleType=Enum.ScaleType.Fit,ZIndex=72,Active=false,Parent=card})
 glow:SetAttribute(i.ATTR_NO_THEME,true)
 i.loop(glow,TweenInfo.new(2.4,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{ImageTransparency=0.82,Size=UDim2.fromOffset(390,215)})
 if not instantUI()then
  i.lightBeams(card,72,3,0.94,36)
  i.risingDots(card,73,14,false)
 end
 local logo=i.logoPic(card,{Name='Logo',AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,14),Size=UDim2.fromOffset(170,96),ImageTransparency=1,ZIndex=74})
 i.logoShine(logo,1,2.2)
 i.loop(logo,TweenInfo.new(2.6,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{Position=UDim2.new(0.5,0,0,20)})
 local title=createLabel({Name='Title',Position=UDim2.fromOffset(20,114),Size=UDim2.new(1,-40,0,26),Text=string.upper(tostring(win.Title or'KOD HUB')),TextSize=21,FontFace=w.Bold,TextXAlignment=Enum.TextXAlignment.Center,ZIndex=74,Active=false,Parent=card})
 local sub=createLabel({Name='Sub',Position=UDim2.fromOffset(20,142),Size=UDim2.new(1,-40,0,16),Text='Created by '..tostring(h.CreatorName)..' \u{2022} '..tostring(h.HubTagline),TextSize=13,FontFace=w.Medium,TextColor3=SILV,TextXAlignment=Enum.TextXAlignment.Center,ZIndex=74,Active=false,Parent=card})
 local disc=createLabel({Name='DiscordCount',Position=UDim2.fromOffset(20,160),Size=UDim2.new(1,-40,0,14),Text='discord.gg/'..code,TextSize=12,FontFace=w.Regular,TextColor3=u.Muted,TextXAlignment=Enum.TextXAlignment.Center,ZIndex=74,Active=false,Parent=card})
 -- live info tiles
 local tiles={}
 local function tile(k,label,x0,y0)
  local f=create('Frame',{Name='Tile'..label,Position=UDim2.fromOffset(x0,y0),Size=UDim2.fromOffset(164,38),BackgroundColor3=u.Surface2,BackgroundTransparency=0.25,BorderSizePixel=0,ZIndex=73,Active=false,Parent=card})
  addCorner(f,UDim.new(0,9))
  addStroke(f,u.Stroke,0.3,1)
  local l1=createLabel({Position=UDim2.fromOffset(10,3),Size=UDim2.new(1,-20,0,12),Text=string.upper(label),TextSize=9,FontFace=w.Bold,TextColor3=u.Muted,ZIndex=75,Active=false,Parent=f})
  local l2=createLabel({Position=UDim2.fromOffset(10,16),Size=UDim2.new(1,-20,0,18),Text='-',TextSize=13,FontFace=w.Bold,TextColor3=u.Text,ZIndex=75,Active=false,Parent=f})
  l2:SetAttribute('KodUINoTr',true)
  tiles[label]=l2
  return l2
 end
 tile(1,'Game',18,186) tile(2,'Players',198,186)
 tile(3,'Ping',18,230) tile(4,'FPS',198,230)
 tile(5,'Memory',18,274) tile(6,'Session',198,274)
 local ex='unknown'
 pcall(function()if identifyexecutor then ex=tostring((identifyexecutor()))end end)
 local meta=createLabel({Name='Meta',Position=UDim2.fromOffset(20,318),Size=UDim2.new(1,-40,0,14),Text=ex..'  \u{2022}  '..(x and'Mobile'or'PC')..'  \u{2022}  Account '..tostring(g.AccountAge)..' days',TextSize=11,FontFace=w.Regular,TextColor3=u.Muted,TextXAlignment=Enum.TextXAlignment.Center,ZIndex=74,Active=false,Parent=card})
 task.spawn(function()
  local nm
  pcall(function()nm=game:GetService('MarketplaceService'):GetProductInfo(game.PlaceId).Name end)
  if tiles.Game and tiles.Game.Parent then tiles.Game.Text=tostring(nm or('Place '..tostring(game.PlaceId)))end
 end)
 local t0=os.clock()
 i.statsSub(function(S)
  if fin or not layer.Parent then error('gone')end
  tiles.Ping.Text=S.ping..' ms'tiles.Ping.TextColor3=pingCol(S.ping)
  tiles.FPS.Text=tostring(S.fps)tiles.FPS.TextColor3=fpsCol(S.fps)
  pcall(function()tiles.Memory.Text=math.floor(game:GetService('Stats'):GetTotalMemoryUsageMb()+0.5)..' MB'end)
  pcall(function()tiles.Players.Text=#f:GetPlayers()..' / '..tostring(f.MaxPlayers)end)
  local el=math.floor(os.clock()-t0+(os.clock()-(h._startedAt or t0)))
  local sec=math.floor(os.clock()-(h._startedAt or t0))
  tiles.Session.Text=string.format('%02d:%02d:%02d',math.floor(sec/3600),math.floor(sec/60)%60,sec%60)
 end)
 -- buttons
 local function button(name,x0,y0,w0,h0,text,primary,size)
  local bt=create('TextButton',{Name=name,Position=UDim2.fromOffset(x0,y0),Size=UDim2.fromOffset(w0,h0),BackgroundColor3=primary and Color3.new(1,1,1)or u.Surface2,BorderSizePixel=0,AutoButtonColor=false,Text='',ClipsDescendants=true,ZIndex=74,Parent=card})
  addCorner(bt,UDim.new(0,10))
  local st
  if primary then i.accentGrad(bt,0,nil)else st=addStroke(bt,u.Stroke,0,1)end
  local l=createLabel({Size=UDim2.fromScale(1,1),Text=text,TextSize=size or 12,FontFace=w.Bold,TextColor3=primary and Color3.new(1,1,1)or u.Text,TextXAlignment=Enum.TextXAlignment.Center,ZIndex=76,Active=false,Parent=bt})
  l:SetAttribute('KodUINoTr',true)
  if primary then
   local sh=create('Frame',{Size=UDim2.fromScale(0.45,1),Position=UDim2.fromScale(-0.5,0),BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=0.7,BorderSizePixel=0,ZIndex=75,Active=false,Parent=bt})
   create('UIGradient',{Transparency=i.bandSeq(0.3),Parent=sh})
   i.loop(sh,TweenInfo.new(1.6,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,false,1.2),{Position=UDim2.fromScale(1.05,0)})
  end
  bt.MouseEnter:Connect(function()if st then tween(st,{Color=u.Accent},0.12)end tween(bt,{Size=UDim2.fromOffset(w0+4,h0+2)},0.12)end)
  bt.MouseLeave:Connect(function()if st then tween(st,{Color=u.Stroke},0.15)end tween(bt,{Size=UDim2.fromOffset(w0,h0)},0.15)end)
  return bt,l
 end
 local join=button('Join',18,344,344,42,'JOIN DISCORD',true,15)
 local bPlace=button('CopyPlace',18,394,108,30,'Copy Place ID',false,11)
 local bJob=button('CopyJob',136,394,108,30,'Copy Job ID',false,11)
 local bLink=button('CopyLink',254,394,108,30,'Copy invite',false,11)
 local cont=create('TextButton',{Name='Continue',AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,426),Size=UDim2.fromOffset(160,22),BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Text='Close',TextSize=12,FontFace=w.Medium,TextColor3=u.Muted,ZIndex=74,Parent=card})
 local xb=create('TextButton',{Name='Close',AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-10,0,10),Size=UDim2.fromOffset(28,28),BackgroundColor3=u.Surface2,BackgroundTransparency=0.4,BorderSizePixel=0,AutoButtonColor=false,Text='x',TextSize=14,TextColor3=u.Muted,ZIndex=75,Parent=card})
 addCorner(xb,UDim.new(1,0))
 local function close()
  if fin then return end
  fin=true
  win._noticeActive=false
  tween(scale,{Scale=fit*0.94},0.25,Enum.EasingStyle.Quint)
  tween(card,{GroupTransparency=1,Position=UDim2.new(0.5,0,0.5,-12)},0.25,Enum.EasingStyle.Quint)
  tween(dim,{BackgroundTransparency=1},0.3)
  task.delay(0.36,function()layer:Destroy()end)
 end
 local function copy(txt,what)
  local okk=false
  pcall(function()okk=h:Copy(txt,true)==true end)
  if okk then pcall(function()h:Notify({Title='Copied',Content=what,Type='Success',Duration=2.5})end)end
 end
 join.MouseButton1Click:Connect(function()
  i.burst(join,Color3.new(1,1,1),14,true)
  local _,okj=i.joinDiscord(code)
  if okj then pcall(function()h:Notify({Title='Discord',Content='Invite copied: discord.gg/'..code,Type='Success'})end)end
 end)
 bPlace.MouseButton1Click:Connect(function()copy(tostring(game.PlaceId),'Place ID '..tostring(game.PlaceId))end)
 bJob.MouseButton1Click:Connect(function()copy(tostring(game.JobId),'Server JobId copied')end)
 bLink.MouseButton1Click:Connect(function()copy('https://discord.gg/'..code,'discord.gg/'..code)end)
 cont.MouseButton1Click:Connect(close)
 xb.MouseButton1Click:Connect(close)
 dim.MouseButton1Click:Connect(close)
 -- entrance
 win._noticeActive=true
 tween(dim,{BackgroundTransparency=0.3},0.35)
 tween(card,{GroupTransparency=0,Position=UDim2.fromScale(0.5,0.5)},0.5,Enum.EasingStyle.Quint)
 tween(scale,{Scale=fit},0.6,Enum.EasingStyle.Back)
 logo.Size=UDim2.fromOffset(130,74)
 tween(logo,{ImageTransparency=0,Size=UDim2.fromOffset(170,96)},0.7,Enum.EasingStyle.Back)
 if not instantUI()then
  i.letters(title,{Delay=0.3,Stagger=0.05})
  i.typeText(sub,sub.Text,60,0.8)
  local k=0
  for _,el in ipairs({'TileGame','TilePlayers','TilePing','TileFPS','TileMemory','TileSession','Join','CopyPlace','CopyJob','CopyLink'})do
   local o=card:FindFirstChild(el)
   if o then
    local p0=o.Position
    o.Position=UDim2.new(p0.X.Scale,p0.X.Offset,p0.Y.Scale,p0.Y.Offset+16)
    task.delay(0.45+k*0.06,function()if o.Parent then tween(o,{Position=p0},0.45,Enum.EasingStyle.Back)end end)
    k=k+1
   end
  end
 end
 pcall(i.burst,card,u.Accent,24)
 task.spawn(function()
  local okb,body=pcall(function()return i.tr.http('https://discord.com/api/v10/invites/'..code..'?with_counts=true')end)
  if not okb or not body then return end
  local okj,j=pcall(function()return e:JSONDecode(body)end)
  if not okj or type(j)~='table'then return end
  local m,o=tonumber(j.approximate_member_count),tonumber(j.approximate_presence_count)
  if m and disc.Parent then disc.Text=tostring(m)..' members'..(o and('  \u{2022}  '..tostring(o)..' online')or'')disc.TextColor3=SILV end
 end)
 task.delay(240,close)
 return close,{Sub=sub,Title=title,Card=card}
end
function i.hubInfo(win)return i.hubCard(win)end
if not h._startedAt then h._startedAt=os.clock()end
---------------------------------------------------------------- body light sweep, logo glitch, tab icon fallback
do
 local base=aa._playIntro
 function aa:_playIntro(...)
  base(self,...)
  if self._lightsDone then return end
  self._lightsDone=true
  pcall(function()
   local host=self.Body or self.Root
   if not host then return end
   local clip=create('Frame',{Name='KodSweepClip',Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,ClipsDescendants=true,ZIndex=150,Active=false,Parent=host})
   local band=create('Frame',{Name='KodSweep',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(-0.3,0.5),Size=UDim2.fromScale(0.2,1.8),Rotation=16,BackgroundColor3=Color3.fromRGB(235,225,255),BackgroundTransparency=0.9,BorderSizePixel=0,ZIndex=150,Active=false,Parent=clip})
   band:SetAttribute(i.ATTR_NO_THEME,true)
   create('UIGradient',{Transparency=i.bandSeq(0.5),Parent=band})
   task.spawn(function()
    task.wait(2.5)
    while clip.Parent and not self._destroyed do
     if self.Open and not self.Minimized and h.Performance~=true and not instantUI()then
      band.Position=UDim2.fromScale(-0.3,0.5)
      tween(band,{Position=UDim2.fromScale(1.3,0.5)},2.2,Enum.EasingStyle.Sine)
     end
     task.wait(6.5+math.random()*3)
    end
   end)
  end)
  -- logo glitch: a quick chromatic split every few seconds
  task.spawn(function()
   task.wait(4)
   while not self._destroyed do
    local lg=self._logo
    if lg and lg.Parent and self.Open and not self.Minimized and h.Performance~=true and not instantUI()then
     pcall(function()
      local ghosts={}
      for k,col in ipairs({Color3.fromRGB(90,230,255),Color3.fromRGB(255,80,200)})do
       local gh=create('ImageLabel',{Name='KodGlitch',AnchorPoint=lg.AnchorPoint,Position=lg.Position,Size=lg.Size,BackgroundTransparency=1,Image=lg.Image,ImageColor3=col,ImageTransparency=0.45,ScaleType=lg.ScaleType,ZIndex=lg.ZIndex+1,Active=false,Parent=lg.Parent})
       gh:SetAttribute(i.ATTR_NO_THEME,true)
       ghosts[k]=gh
      end
      for step=1,3 do
       local dx=(math.random()-0.5)*8
       ghosts[1].Position=UDim2.new(lg.Position.X.Scale,lg.Position.X.Offset+dx,lg.Position.Y.Scale,lg.Position.Y.Offset)
       ghosts[2].Position=UDim2.new(lg.Position.X.Scale,lg.Position.X.Offset-dx,lg.Position.Y.Scale,lg.Position.Y.Offset+1)
       task.wait(0.05)
      end
      for _,gh in ipairs(ghosts)do gh:Destroy()end
     end)
    end
    task.wait(5+math.random()*4)
   end
  end)
 end
 local tbase=aa.Tab
 function aa:Tab(...)
  local t=tbase(self,...)
  pcall(function()
   task.delay(1.2,function()
    local ic=t and t._icon
    if ic and ic.Parent and(ic.Image==''or ic.Image==nil)then
     ic.Visible=true
     if not setIcon(ic,'layout-grid')then setIcon(ic,'circle')end
    end
   end)
  end)
  return t
 end
end
end
--KODUI_HUBCARD_END
--KODUI_VFXDATA_BEGIN
i.vfxData={
Healing={Title="Healing aura",Desc="Soft rising heal sparkles and glow",BaseScale=1.0,BurstEvery=0,Parts={{Size={4.52,4.83,2},CF={1,0,0,0,1,0,0,0,1,0,0,0},
  Emitters={{Name="ParticleEmitter",Texture="rbxassetid://16878181512",Color={0,0.251,1,0.251,1,0.251,1,0.251},Size={0,0,0.1317,0.3109,1,0},Lifetime={0.5,1.25},Rate=15,Speed={1,1},ZOffset=2,Brightness=15,EmitCount=8},
   {Name="ParticleEmitter",Texture="rbxassetid://16879834064",Color={0,0.251,1,0.251,1,0.251,1,0.251},Size={0,0,0.1305,0.1554,1,0},Lifetime={0.5,1.25},Rate=15,Speed={1,1},ZOffset=2,Orientation=1,Brightness=25,EmitCount=8},
   {Name="ParticleEmitter",Texture="rbxassetid://12072054746",Color={0,0.251,1,0.251,1,0.251,1,0.251},Size={0,0,0.0703,0.2591,1,0},Lifetime={0.5,1.25},Rate=15,Speed={1,1},Rotation={-5,5},ZOffset=2,Brightness=15,EmitCount=8},
   {Name="ParticleEmitter",Texture="rbxassetid://6430908053",Color={0,0.251,1,0.251,1,0.251,1,0.251},Size={0,3,1,3},Transparency={0,1,0.1843,0.8756,1,1},Lifetime={0.5,1.25},Rate=15,Speed={1,1},Rotation={-5,5},LightEmission=1,ZOffset=5,Brightness=0.2,EmitCount=10}},
  Atts={{CF={1,0,0,0,1,0,0,0,1,0,-2.5,0},Emitters={{Name="ParticleEmitter",Texture="rbxassetid://16877946118",Color={0,0.251,1,0.251,1,0.251,1,0.251},Size={0,0,0.1,0.5,0.2,1,0.3,1.5,0.4,2,0.5,2.5,0.6,3,0.7,3.5,0.8,4,0.9,4.5,1,5},Transparency={0,0,1,1},Lifetime={0.5,1},Rate=5,Speed={0.001,0.001},Rotation={-360,360},LightEmission=1,Orientation=3,EmitCount=4}}}},
  Lights={}},
}},
PinkBlue={Title="Pink and Blue",Desc="Pulsing rings, shockwaves and fireflies with impact bursts",BaseScale=1.0,BurstEvery=2.6,Parts={{Size={4.29,5.4072,3.17},CF={1,0,0,0,1,0,0,0,1,0,0,0},
  Emitters={{Name="Wiggly Ball",Texture="rbxassetid://14004161351",Color={0,0.369,0.463,1,0.5164,1,0.333,1,1,0.369,0.463,1},Size={0,0.25,1,0},Lifetime={0.2,0.6},Rate=16,Speed={2,5},Rotation={-360,360},Drag=1,FlipbookLayout=2,FlipbookMode=1,Brightness=6},
   {Name="Wiggly Ball",Texture="rbxassetid://14004161351",Color={0,0.369,0.463,1,1,0.369,0.463,1},Size={0,0.25,1,0},Lifetime={0.2,0.6},Rate=16,Speed={2,5},Rotation={-360,360},Drag=1,FlipbookLayout=2,FlipbookMode=1,Brightness=6},
   {Name="Fireflies 2",Texture="rbxassetid://87790026409442",Color={0,0.369,0.463,1,1,0.369,0.463,1},Size={0,1.5,1,1.5},Lifetime={0.5,1},Rate=2,Speed={1,3},RotSpeed={-15,15},Rotation={-360,360},Drag=1,LightEmission=1,ZOffset=4,FlipbookLayout=3,FlipbookMode=1,FlipbookFramerate={10,20},Brightness=0.5},
   {Name="Fireflies 2",Texture="rbxassetid://87790026409442",Color={0,0.369,0.463,1,0.5164,1,0.333,1,1,0.369,0.463,1},Size={0,1.5,1,1.5},Lifetime={0.5,1},Rate=2,Speed={1,3},RotSpeed={-15,15},Rotation={-360,360},Drag=1,LightEmission=1,ZOffset=4,FlipbookLayout=3,FlipbookMode=1,FlipbookFramerate={10,20},Brightness=0.5}},
  Atts={{CF={1,0,0,0,1,0,0,0,1,0,-3,0},Emitters={{Name="Circle49",Texture="rbxassetid://16878135657",Color={0,0.369,0.463,1,0.5164,1,0.333,1,1,0.369,0.463,1},Size={0,5.3551,1,4.3511},Transparency={0,1,0.5,0,1,1},Lifetime={2,2},Rate=3,Speed={0.0048,0.0048},RotSpeed={0.5,0.5},Rotation={-0.1,0.1},LockedToPart=true,ZOffset=-0.001,Orientation=3,FlipbookMode=1,FlipbookFramerate={15,15},Brightness=5},
    {Name="Circle49",Texture="rbxassetid://16878135657",Color={0,0.369,0.463,1,0.5164,1,0.333,1,1,0.369,0.463,1},Size={0,5.8907,1,5.3551},Transparency={0,1,0.5,0,1,1},Lifetime={2,2},Rate=3,Speed={0.0048,0.0048},RotSpeed={0.5,0.5},Rotation={-0.1,0.1},LockedToPart=true,ZOffset=-0.002,Orientation=3,FlipbookMode=1,FlipbookFramerate={15,15},Brightness=0.5},
    {Name="Simple Jagged Circle",Texture="rbxassetid://92606481798283",Color={0,0.369,0.463,1,1,0.369,0.463,1},Size={0,2.6776,1,2.5102},Transparency={0,1,0.5,0,1,1},Lifetime={2,2},Rate=3,Speed={0.0025,0.0025},LockedToPart=true,Orientation=3,FlipbookMode=1,FlipbookFramerate={15,15},Brightness=6},
    {Name="Simple Jagged Circle",Texture="rbxassetid://92606481798283",Color={0,0.369,0.463,1,0.5164,1,0.333,1,1,0.369,0.463,1},Size={0,2.6776,1,2.3429},Transparency={0,1,0.5,0,1,1},Lifetime={2,2},Rate=3,Speed={0.0025,0.0025},LockedToPart=true,Orientation=3,FlipbookMode=1,FlipbookFramerate={15,15},Brightness=0.5},
    {Name="Glowing Symbol Outline",Texture="rbxassetid://14221329252",Color={0,0.369,0.463,1,1,0.369,0.463,1},Size={0,1.6065,1,1.6065},Transparency={0,1,0.5,0,1,1},Lifetime={2,2},Rate=3,Speed={0.0025,0.0025},RotSpeed={5,5},Rotation={-360,360},LockedToPart=true,Orientation=3,FlipbookMode=1,FlipbookFramerate={15,15},Brightness=6},
    {Name="Circle49",Texture="rbxassetid://16878135657",Color={0,0.369,0.463,1,1,0.369,0.463,1},Size={0,6.6927,1,6.0843},Transparency={0,1,0.5,0,1,1},Lifetime={2,2},Rate=3,Speed={0.0055,0.0055},RotSpeed={0.5,0.5},Rotation={-0.1,0.1},LockedToPart=true,ZOffset=-0.003,Orientation=3,FlipbookMode=1,FlipbookFramerate={15,15},Brightness=5}}},
   {CF={1,0,0,0,1,0,0,0,1,0,0,0},Emitters={{Name="Mirrored Shockwave",Texture="rbxassetid://17000896359",Color={0,0.369,0.463,1,0.5164,1,0.333,1,1,0.369,0.463,1},Size={0,4.2,1,4.4375},Transparency={0,1,0.15,0,0.5,0,0.85,0,1,1},Lifetime={1,1},Rate=2,Speed={0,0},Rotation={-90,-90},FlipbookLayout=2,FlipbookMode=1,Brightness=6},
    {Name="Mirrored Shockwave",Texture="rbxassetid://17000896359",Color={0,0.369,0.463,1,1,0.369,0.463,1},Size={0,4.2,1,4.4375},Transparency={0,1,0.15,0,0.5,0,0.85,0,1,1},Lifetime={0.9,0.9},Rate=2,Speed={0,0},Rotation={90,90},FlipbookLayout=2,FlipbookMode=1,Brightness=6},
    {Name="Basic Blurry Spec",Texture="rbxassetid://77024587778878",Color={0,0.369,0.463,1,0.5164,1,0.333,1,1,0.369,0.463,1},Size={0,6,1,6.625},Transparency={0,1,0.15,0,0.5,0,0.85,0,1,1},Lifetime={1.05,1.05},Rate=2,Speed={0,0},Rotation={-90,-90},LightEmission=1,ZOffset=4,FlipbookMode=1,Brightness=0.035},
    {Name="Fire55",Texture="rbxassetid://17062535921",Color={0,0.369,0.463,1,1,0.369,0.463,1},Size={0,5,1,5},Transparency={0,1,0.15,0,0.5,0,0.85,0,1,1},Lifetime={2,2},Rate=1,Speed={0,0},ZOffset=-1,Orientation=1,FlipbookLayout=2,FlipbookMode=1,Brightness=5},
    {Name="Fire55",Texture="rbxassetid://17062535921",Color={0,0.369,0.463,1,0.5164,1,0.333,1,1,0.369,0.463,1},Size={0,6,1,6},Transparency={0,1,0.15,0,0.5,0,0.85,0,1,1},Lifetime={2,2},Rate=1,Speed={0,0},ZOffset=-1.1,Orientation=1,FlipbookLayout=2,FlipbookMode=1,Brightness=6}}}},
  Lights={{Brightness=1,Range=8,Color={0.9333,0.6078,1},Enabled=true,At={0,0,0}},{Brightness=1,Range=11,Color={0.3882,0.6314,1},Enabled=true,At={0,0,0}}}},
{Size={3,3,3},CF={1,0,0,0,1,0,0,0,1,0,0,0},
  Emitters={},
  Atts={{CF={1,0,0,0,1,0,0,0,1,0,0,0},Emitters={{Name="Impact4822",Texture="rbxassetid://16997086012",Color={0,0.369,0.463,1,0.5164,1,0.333,1,1,0.369,0.463,1},Size={0,3,0.1,3.5044,0.2,3.6655,0.3,3.7694,0.4,3.8432,0.5,3.8974,0.6,3.9373,0.7,3.9661,0.8,3.9854,0.9,3.9966,1,4},Lifetime={0.1513,0.1513},Rate=0,Speed={0,0},Rotation={-360,360},FlipbookLayout=2,FlipbookMode=1,Brightness=6,EmitCount=1},
    {Name="Impact4822",Texture="rbxassetid://16997086012",Color={0,0.369,0.463,1,1,0.369,0.463,1},Size={0,3,0.1,3.5044,0.2,3.6655,0.3,3.7694,0.4,3.8432,0.5,3.8974,0.6,3.9373,0.7,3.9661,0.8,3.9854,0.9,3.9966,1,4},Lifetime={0.1815,0.1815},Rate=0,Speed={0,0},Rotation={-360,360},ZOffset=-0.1,FlipbookLayout=2,FlipbookMode=1,Brightness=6,EmitCount=1},
    {Name="Basic Blurry Spec",Texture="rbxassetid://77024587778878",Color={0,0.369,0.463,1,0.5164,1,0.333,1,1,0.369,0.463,1},Size={0,2.42,0.1,3.6406,0.2,4.0306,0.3,4.282,0.4,4.4606,0.5,4.5917,0.6,4.6884,0.7,4.7579,0.8,4.8048,0.9,4.8318,1,4.84},Lifetime={0.045,0.045},Rate=0,Speed={0,0},LightEmission=1,ZOffset=0.1,FlipbookMode=1,EmitCount=1},
    {Name="Star158",Texture="rbxassetid://13271628051",Color={0,0.369,0.463,1,0.5164,1,0.333,1,1,0.369,0.463,1},Size={0,4,1,0},Lifetime={0.12,0.12},Rate=0,Speed={0,0},LightEmission=1,ZOffset=-0.4,Squash={0,-5,1,-5},FlipbookMode=1,EmitCount=1},
    {Name="Basic Blurry Spec",Texture="rbxassetid://77024587778878",Color={0,0.369,0.463,1,0.5164,1,0.333,1,1,0.369,0.463,1},Size={0,4,0.1,5.0088,0.2,5.3311,0.3,5.5388,0.4,5.6864,0.5,5.7948,0.6,5.8747,0.7,5.9321,0.8,5.9709,0.9,5.9932,1,6},Transparency={0,0.6245,1,1},Lifetime={1.1,1.1},Rate=0,Speed={0,0},LightEmission=1,ZOffset=-0.2,FlipbookMode=1,Brightness=0.5,EmitCount=1},
    {Name="Impact512",Texture="rbxassetid://12402888086",Color={0,0.369,0.463,1,0.5164,1,0.333,1,1,0.369,0.463,1},Size={0,5.0625,1,0},Lifetime={0.1,0.1},Rate=0,Speed={0,0},Rotation={-360,360},FlipbookMode=1,Brightness=6,EmitCount=1},
    {Name="Wiggly Ball",Texture="rbxassetid://14004161351",Color={0,0.369,0.463,1,0.5164,1,0.333,1,1,0.369,0.463,1},Size={0,0.3125,1,0},Lifetime={0.4,1},Rate=0,Speed={5,15},Rotation={-360,360},SpreadAngle={-360,360},Acceleration={0,-5,0},Drag=5,FlipbookLayout=2,FlipbookMode=1,Brightness=6,EmitCount=6},
    {Name="Wiggly Ball",Texture="rbxassetid://14004161351",Color={0,0.369,0.463,1,1,0.369,0.463,1},Size={0,0.3125,1,0},Lifetime={0.4,1},Rate=0,Speed={5,15},Rotation={-360,360},SpreadAngle={-360,360},Acceleration={0,-5,0},Drag=5,FlipbookLayout=2,FlipbookMode=1,Brightness=6,EmitCount=6},
    {Name="Spec37",Texture="rbxassetid://16879834064",Color={0,0.369,0.463,1,1,0.369,0.463,1},Size={0,0.2,1,0},Lifetime={0.3,0.6},Rate=0,Speed={10,20},Rotation={90,90},SpreadAngle={-360,360},Acceleration={0,-5,0},Drag=5,LightEmission=1,Orientation=2,FlipbookMode=1,Brightness=3,EmitCount=6},
    {Name="Spec37",Texture="rbxassetid://16879834064",Color={0,0.369,0.463,1,0.5164,1,0.333,1,1,0.369,0.463,1},Size={0,0.2,1,0},Lifetime={0.3,0.6},Rate=0,Speed={10,20},Rotation={90,90},SpreadAngle={-360,360},Acceleration={0,-5,0},Drag=5,LightEmission=1,Orientation=2,FlipbookMode=1,Brightness=3,EmitCount=6},
    {Name="Smoother Fading Slash",Texture="rbxassetid://13412718273",Color={0,0.369,0.463,1,0.5164,1,0.333,1,1,0.369,0.463,1},Size={0,1,0.1,1.3217,0.2,1.6252,0.3,1.9084,0.4,2.1689,0.5,2.4035,0.6,2.6081,0.7,2.7775,0.8,2.9046,0.9,2.9804,1,3},Transparency={0,0,1,1},Lifetime={0.3,0.7},Rate=0,Speed={0.0005,0.0005},SpreadAngle={-360,360},ZOffset=-0.2,Orientation=3,FlipbookLayout=2,FlipbookMode=1,Brightness=6,EmitCount=3},
    {Name="Smoother Fading Slash",Texture="rbxassetid://13412718273",Color={0,0.369,0.463,1,1,0.369,0.463,1},Size={0,1,0.1,1.3217,0.2,1.6252,0.3,1.9084,0.4,2.1689,0.5,2.4035,0.6,2.6081,0.7,2.7775,0.8,2.9046,0.9,2.9804,1,3},Transparency={0,0,1,1},Lifetime={0.3,0.7},Rate=0,Speed={0.0005,0.0005},SpreadAngle={-360,360},ZOffset=-0.2,Orientation=3,FlipbookLayout=2,FlipbookMode=1,Brightness=6,EmitCount=3}}}},
  Lights={}},
}},
Astral={Title="Astral burst",Desc="Circular impact bursts in waves",BaseScale=0.7,BurstEvery=2.2,Parts={{Size={2,2,2},CF={1,0,0,0,1,0,0,0,1,0,0,0},
  Emitters={},
  Atts={{CF={1,0,0,0,1,0,0,0,1,0,0,0},Emitters={{Name="circleFlipbook2",Texture="rbxassetid://126034245450101",Color={0,0.973,1,0.455,0.257,0.973,1,0.455,0.42,0.376,0.471,1,1,0.22,0.165,1},Size={0,8.1807,0.0667,8.9435,0.1333,9.5765,0.2,10.0972,0.2667,10.5211,0.3333,10.8619,0.4,11.1323,0.4667,11.3439,0.5333,11.5081,0.6,11.6356,0.6667,11.7373,0.7333,11.8242,0.8,11.9078,0.8667,12.0007,0.9333,12.1166,1,12.2711},Lifetime={0.5,0.5},Rate=0,Speed={0.0014,0.0014},Rotation={-360,360},Orientation=3,FlipbookLayout=2,FlipbookMode=1,Brightness=6,EmitCount=1,EmitDelay=0.015},
    {Name="circleFlipbook2",Texture="rbxassetid://126034245450101",Color={0,0.973,1,0.455,0.257,0.973,1,0.455,0.42,0.376,0.471,1,1,0.22,0.165,1},Size={0,6.8173,0.0667,7.8343,0.1333,8.6783,0.2,9.3726,0.2667,9.9377,0.3333,10.3922,0.4,10.7527,0.4667,11.0349,0.5333,11.2538,0.6,11.4238,0.6667,11.5593,0.7333,11.6752,0.8,11.7867,0.8667,11.9106,0.9333,12.0651,1,12.2711},Lifetime={0.7,0.7},Rate=0,Speed={0.0014,0.0014},Rotation={-360,360},ZOffset=-0.01,Orientation=3,FlipbookLayout=2,FlipbookMode=1,Brightness=0.15,EmitCount=1,EmitDelay=0.015},
    {Name="Thin blurred expanding",Texture="rbxassetid://15014002418",Color={0,0.973,1,0.455,0.257,0.973,1,0.455,0.42,0.376,0.471,1,1,0.22,0.165,1},Size={0,11.9774,0.0667,13.0942,0.1333,14.0209,0.2,14.7833,0.2667,15.4039,0.3333,15.9029,0.4,16.2988,0.4667,16.6087,0.5333,16.849,0.6,17.0357,0.6667,17.1845,0.7333,17.3118,0.8,17.4343,0.8667,17.5703,0.9333,17.7399,1,17.9661},Lifetime={0.4,0.4},Rate=0,Speed={0.0014,0.0014},Rotation={-360,360},ZOffset=-0.02,Orientation=3,FlipbookLayout=2,FlipbookMode=1,Brightness=6,EmitCount=1,EmitDelay=0.015},
    {Name="Circular Smack",Texture="rbxassetid://18140248952",Color={0,0.973,1,0.455,0.257,0.973,1,0.455,0.42,0.376,0.471,1,1,0.22,0.165,1},Size={0,9.6158,0.0667,9.6901,0.1333,9.7617,0.2,9.8305,0.2667,9.8961,0.3333,9.9585,0.4,10.0172,0.4667,10.072,0.5333,10.1224,0.6,10.168,0.6667,10.2083,0.7333,10.2425,0.8,10.2698,0.8667,10.2893,0.9333,10.3001,1,10.3026},Lifetime={0.295,0.295},Rate=0,Speed={0.0014,0.0014},Rotation={-360,360},ZOffset=0.01,Orientation=3,FlipbookLayout=2,FlipbookMode=1,Brightness=8,EmitCount=1,EmitDelay=0.015},
    {Name="Impact13",Texture="rbxassetid://16892226410",Color={0,0.973,1,0.455,0.257,0.973,1,0.455,0.42,0.376,0.471,1,1,0.22,0.165,1},Size={0,13.6346,0.0667,13.63,0.1333,13.5986,0.2,13.5152,0.2667,13.3561,0.3333,13.0983,0.4,12.7193,0.4667,12.197,0.5333,11.5089,0.6,10.6323,0.6667,9.5435,0.7333,8.218,0.8,6.6298,0.8667,4.7511,0.9333,2.552,1,0},Lifetime={0.06,0.08},Rate=0,Speed={0.0021,0.0021},Rotation={-360,360},ZOffset=0.002,Orientation=3,FlipbookMode=1,Brightness=6,EmitCount=2,EmitDelay=0.015},
    {Name="Circular Smack",Texture="rbxassetid://18140248952",Color={0,0.973,1,0.455,0.257,0.973,1,0.455,0.42,0.376,0.471,1,1,0.22,0.165,1},Size={0,11.6877,0.0667,11.7781,0.1333,11.8651,0.2,11.9487,0.2667,12.0285,0.3333,12.1043,0.4,12.1757,0.4667,12.2422,0.5333,12.3035,0.6,12.359,0.6667,12.4079,0.7333,12.4495,0.8,12.4827,0.8667,12.5065,0.9333,12.5196,1,12.5226},Lifetime={0.295,0.295},Rate=0,Speed={0.0017,0.0017},Rotation={-360,360},LightEmission=0.2,ZOffset=6,FlipbookLayout=2,FlipbookMode=1,Brightness=8.5,EmitCount=1,EmitDelay=0.015}}},
   {CF={1,0,0,0,1,0,0,0,1,0,0,0},Emitters={{Name="Flare120New",Texture="rbxassetid://91924863141962",Color={0,0.973,1,0.455,0.145,0.376,0.471,1,1,0.22,0.165,1},Size={0,13.6346,1,9.0329},Lifetime={0.06,0.06},Rate=0,Speed={0.0014,0.0014},LightEmission=0.2,ZOffset=8,Squash={0,-3,1,-3},FlipbookMode=1,Brightness=6,EmitCount=1,EmitDelay=0.015},
    {Name="Basic Blurry Spec",Texture="rbxassetid://77024587778878",Color={0,0.973,1,0.455,0.145,0.376,0.471,1,1,0.22,0.165,1},Size={0,25.9057,1,25.9057},Lifetime={0.045,0.045},Rate=0,Speed={0.0014,0.0014},Rotation={-360,360},LightEmission=1,ZOffset=8,FlipbookMode=1,EmitCount=1,EmitDelay=0.015},
    {Name="Impact587",Texture="rbxassetid://16034321024",Color={0,0.973,1,0.455,0.145,0.376,0.471,1,1,0.22,0.165,1},Size={0,17.7249,0.0667,17.9976,0.1333,18.2703,0.2,18.543,0.2667,18.8157,0.3333,19.0884,0.4,19.3611,0.4667,19.6338,0.5333,19.9065,0.6,20.1792,0.6667,20.4518,0.7333,20.7245,0.8,20.9972,0.8667,21.2699,0.9333,21.5426,1,21.8153},Transparency={0,0,1,1},Lifetime={0.5,0.8},Rate=0,Speed={0.0014,0.0014},RotSpeed={0,3},Rotation={-360,360},FlipbookMode=1,Brightness=1.5,EmitCount=2,EmitDelay=0.015},
    {Name="Unfinished fade",Texture="rbxassetid://13452273491",Color={0,0.973,1,0.455,0.145,0.376,0.471,1,1,0.22,0.165,1},Size={0,13.6346,1,13.6346},Lifetime={1.35,1.35},Rate=0,Speed={0.0014,0.0014},Rotation={-360,360},ZOffset=-0.03,Orientation=3,FlipbookLayout=2,FlipbookMode=1,Brightness=0.35,EmitCount=1,EmitDelay=0.015},
    {Name="Basic Blurry Spec",Texture="rbxassetid://77024587778878",Color={0,0.973,1,0.455,0.145,0.376,0.471,1,1,0.22,0.165,1},Size={0,17.7249,1,17.7249},Transparency={0,0,1,1},Lifetime={0.65,0.65},Rate=0,Speed={0.0014,0.0014},Rotation={-360,360},LightEmission=1,ZOffset=-0.035,Orientation=3,FlipbookMode=1,Brightness=0.25,EmitCount=1,EmitDelay=0.015},
    {Name="Ground22",Texture="rbxassetid://100448991779680",Color={0,0.973,1,0.455,0.145,0.376,0.471,1,1,0.22,0.165,1},Size={0,12.2711,0.0667,13.932,0.1333,14.3412,0.2,14.5699,0.2667,14.7144,0.3333,14.8105,0.4,14.8757,0.4667,14.9202,0.5333,14.9504,0.6,14.9704,0.6667,14.9832,0.7333,14.991,0.8,14.9952,0.8667,14.9972,0.9333,14.9979,1,14.998},Transparency={0,0,0.6775,0,1,1},Lifetime={0.8,1.2},Rate=0,Speed={0.0014,0.0014},Rotation={-360,360},ZOffset=-0.04,Orientation=3,FlipbookMode=1,Brightness=0.2,EmitCount=2,EmitDelay=0.015},
    {Name="Impact145",Texture="rbxassetid://18765326355",Color={0,0.973,1,0.455,0.145,0.376,0.471,1,1,0.22,0.165,1},Size={0,12.2711,0.0667,13.932,0.1333,14.3412,0.2,14.5699,0.2667,14.7144,0.3333,14.8105,0.4,14.8757,0.4667,14.9202,0.5333,14.9504,0.6,14.9704,0.6667,14.9832,0.7333,14.991,0.8,14.9952,0.8667,14.9972,0.9333,14.9979,1,14.998},Transparency={0,0,1,1},Lifetime={0.8,1.3},Rate=0,Speed={0.0014,0.0014},RotSpeed={25,40},Rotation={-360,360},ZOffset=-0.06,Orientation=3,FlipbookMode=1,Brightness=0.67,EmitCount=2,EmitDelay=0.015},
    {Name="Impact21",Texture="rbxassetid://16892247104",Color={0,0.973,1,0.455,0.145,0.376,0.471,1,1,0.22,0.165,1},Size={0,16.3615,0.0667,16.6342,0.1333,16.9069,0.2,17.1796,0.2667,17.4522,0.3333,17.7249,0.4,17.9976,0.4667,18.2703,0.5333,18.543,0.6,18.8157,0.6667,19.0884,0.7333,19.3611,0.8,19.6338,0.8667,19.9065,0.9333,20.1792,1,20.4518},Transparency={0,0,1,1},Lifetime={0.7,1.1},Rate=0,Speed={0.0014,0.0014},Rotation={-360,360},ZOffset=-0.1,FlipbookMode=1,Brightness=0.6,EmitCount=2,EmitDelay=0.015},
    {Name="Impact208",Texture="rbxassetid://13312871240",Color={0,0.973,1,0.455,1,0.22,0.165,1},Size={0,18,1,18},Transparency={0,0,0.7223,0,1,1},Lifetime={0.9,0.9},Rate=0,Speed={0.0014,0.0014},Rotation={-360,360},ZOffset=-0.11,Orientation=3,FlipbookMode=1,EmitCount=1,EmitDelay=0.015},
    {Name="Wiggly Ball",Texture="rbxassetid://14004161351",Color={0,0.973,1,0.455,0.145,0.376,0.471,1,1,0.22,0.165,1},Size={0,0.5,1,0},Lifetime={0.3,1.5},Rate=0,Speed={20,50},Rotation={-360,360},SpreadAngle={0,180},Acceleration={0,6,0},Drag=6.5,EmissionDirection=3,FlipbookLayout=2,FlipbookFramerate={10,25},FlipbookStartRandom=true,Brightness=6,EmitCount=25,EmitDelay=0.015},
    {Name="Wiggly Ball",Texture="rbxassetid://14004161351",Color={0,0.973,1,0.455,0.145,0.376,0.471,1,1,0.22,0.165,1},Size={0,0.5,1,0},Lifetime={0.4,1.6},Rate=0,Speed={20,50},Rotation={-360,360},SpreadAngle={0,180},Acceleration={0,6,0},Drag=6.5,EmissionDirection=3,ZOffset=-0.1,FlipbookLayout=2,FlipbookFramerate={10,25},FlipbookStartRandom=true,Brightness=0.25,EmitCount=25,EmitDelay=0.015},
    {Name="Wiggly Ball",Texture="rbxassetid://14004161351",Color={0,0.973,1,0.455,0.145,0.376,0.471,1,1,0.22,0.165,1},Size={0,0.5,1,0},Lifetime={0.4,1.6},Rate=0,Speed={40,70},Rotation={90,90},SpreadAngle={0,180},Acceleration={0,2,0},Drag=6.5,EmissionDirection=3,ZOffset=-0.1,Orientation=2,Squash={0,1,1,1.5839},FlipbookLayout=2,FlipbookFramerate={10,25},FlipbookStartRandom=true,Brightness=0.25,EmitCount=15,EmitDelay=0.015},
    {Name="Wiggly Ball",Texture="rbxassetid://14004161351",Color={0,0.973,1,0.455,0.145,0.376,0.471,1,1,0.22,0.165,1},Size={0,0.5,1,0},Lifetime={0.3,1.5},Rate=0,Speed={40,70},Rotation={90,90},SpreadAngle={0,180},Acceleration={0,2,0},Drag=6.5,EmissionDirection=3,Orientation=2,Squash={0,1,1,1.5839},FlipbookLayout=2,FlipbookFramerate={10,25},FlipbookStartRandom=true,Brightness=6,EmitCount=15,EmitDelay=0.015},
    {Name="Wiggly Ball",Texture="rbxassetid://14004161351",Color={0,0.973,1,0.455,1,0.973,1,0.455},Size={0,0.5,1,0},Lifetime={0.3,0.7},Rate=0,Speed={40,70},Rotation={90,90},SpreadAngle={0,180},Acceleration={0,2,0},Drag=6.5,EmissionDirection=3,Orientation=2,Squash={0,1,1,1.5839},FlipbookLayout=2,FlipbookFramerate={10,25},FlipbookStartRandom=true,Brightness=6,EmitCount=15,EmitDelay=0.015},
    {Name="Wiggly Ball",Texture="rbxassetid://14004161351",Color={0,0.973,1,0.455,1,0.973,1,0.455},Size={0,0.5,1,0},Lifetime={0.3,0.7},Rate=0,Speed={40,70},Rotation={-360,360},SpreadAngle={0,180},Acceleration={0,6,0},Drag=6.5,EmissionDirection=3,FlipbookLayout=2,FlipbookFramerate={10,25},FlipbookStartRandom=true,Brightness=6,EmitCount=15,EmitDelay=0.015},
    {Name="Basic Blurry Spec",Texture="rbxassetid://77024587778878",Color={0,0.376,0.471,1,1,0.22,0.165,1},Size={0,17,0.0667,17.2667,0.1333,17.5333,0.2,17.8,0.2667,18.0667,0.3333,18.3333,0.4,18.6,0.4667,18.8667,0.5333,19.1333,0.6,19.4,0.6667,19.6667,0.7333,19.9333,0.8,20.2,0.8667,20.4667,0.9333,20.7333,1,21},Transparency={0,0,1,1},Lifetime={1.5,1.5},Rate=0,Speed={0.0014,0.0014},Rotation={-360,360},ZOffset=-0.15,FlipbookMode=1,Brightness=0.4,EmitCount=1,EmitDelay=0.015},
    {Name="Wiggly Ball",Texture="rbxassetid://14004161351",Color={0,0.973,1,0.455,1,0.973,1,0.455},Size={0,0.5,1,0},Lifetime={0.2,0.5},Rate=0,Speed={5,100},Rotation={90,90},SpreadAngle={-45,45},Acceleration={0,2,0},Drag=8,Orientation=2,Squash={0,1,1,1.5839},FlipbookLayout=2,FlipbookFramerate={10,25},FlipbookStartRandom=true,Brightness=6,EmitCount=15,EmitDelay=0.015},
    {Name="Wiggly Ball",Texture="rbxassetid://14004161351",Color={0,0.973,1,0.455,0.145,0.376,0.471,1,1,0.22,0.165,1},Size={0,0.5,1,0},Lifetime={0.2,0.5},Rate=0,Speed={5,100},Rotation={90,90},SpreadAngle={-45,45},Acceleration={0,2,0},Drag=8,Orientation=2,Squash={0,1,1,1.5839},FlipbookLayout=2,FlipbookFramerate={10,25},FlipbookStartRandom=true,Brightness=6,EmitCount=15,EmitDelay=0.015},
    {Name="Smoke33",Texture="rbxassetid://16867492882",Color={0,0.973,1,0.455,0.145,0.376,0.471,1,1,0.22,0.165,1},Size={0,5,1,7.25},Transparency={0,0,0.5467,0,1,1},Lifetime={0.4,1.6},Rate=0,Speed={5,55},Rotation={-360,360},SpreadAngle={0,180},Acceleration={0,-5,0},Drag=5.5,EmissionDirection=3,ZOffset=-1.1,FlipbookLayout=2,FlipbookMode=1,FlipbookFramerate={10,25},Brightness=0.25,EmitCount=10,EmitDelay=0.015},
    {Name="Smoke33",Texture="rbxassetid://16867492882",Color={0,0.973,1,0.455,0.145,0.376,0.471,1,1,0.22,0.165,1},Size={0,5,1,7.25},Transparency={0,0,0.5467,0,1,1},Lifetime={0.4,1.6},Rate=0,Speed={5,55},Rotation={-360,360},SpreadAngle={0,180},Acceleration={0,-5,0},Drag=5.5,EmissionDirection=3,ZOffset=-1.05,FlipbookLayout=2,FlipbookMode=1,FlipbookFramerate={10,25},Brightness=0.5,EmitCount=10,EmitDelay=0.015},
    {Name="Smoke33",Texture="rbxassetid://16867492882",Color={0,0.973,1,0.455,0.145,0.376,0.471,1,1,0.22,0.165,1},Size={0,5,1,7.25},Transparency={0,0,1,1},Lifetime={0.4,1.6},Rate=0,Speed={5,55},Rotation={-360,360},SpreadAngle={-50,50},Acceleration={0,-5,0},Drag=5.5,ZOffset=-2,FlipbookLayout=2,FlipbookMode=1,FlipbookFramerate={10,25},EmitCount=5,EmitDelay=0.015},
    {Name="Smoke33",Texture="rbxassetid://16867492882",Color={0,0.973,1,0.455,0.145,0.376,0.471,1,1,0.22,0.165,1},Size={0,5,1,7.25},Transparency={0,0,1,1},Lifetime={0.4,1.6},Rate=0,Speed={5,55},Rotation={-360,360},SpreadAngle={-50,50},Acceleration={0,-5,0},Drag=5.5,ZOffset=-1.9,FlipbookLayout=2,FlipbookMode=1,FlipbookFramerate={10,25},Brightness=0.25,EmitCount=5,EmitDelay=0.015}}},
   {CF={1,0,0,0,1,0,0,0,1,0,0,0},Emitters={{Name="Impact40",Texture="rbxassetid://16892332741",Color={0,0.973,1,0.455,0.257,0.973,1,0.455,0.42,0.376,0.471,1,1,0.22,0.165,1},Size={0,27.2691,0.0667,25.4512,0.1333,23.6332,0.2,21.8153,0.2667,19.9974,0.3333,18.1794,0.4,16.3615,0.4667,14.5435,0.5333,12.7256,0.6,10.9077,0.6667,9.0897,0.7333,7.2718,0.8,5.4538,0.8667,3.6359,0.9333,1.8179,1,0},Lifetime={0.07,0.07},Rate=0,Speed={0.0016,0.0016},Rotation={-360,360},ZOffset=5,FlipbookMode=1,Brightness=6,EmitCount=1,EmitDelay=0},
    {Name="Impact471",Texture="rbxassetid://10357935135",Color={0,0.973,1,0.455,0.257,0.973,1,0.455,0.42,0.376,0.471,1,1,0.22,0.165,1},Size={0,27.2691,0.0667,25.4512,0.1333,23.6332,0.2,21.8153,0.2667,19.9974,0.3333,18.1794,0.4,16.3615,0.4667,14.5435,0.5333,12.7256,0.6,10.9077,0.6667,9.0897,0.7333,7.2718,0.8,5.4538,0.8667,3.6359,0.9333,1.8179,1,0},Transparency={0,0,1,1},Lifetime={0.1,0.1},Rate=0,Speed={0.0021,0.0021},Rotation={-360,360},ZOffset=-0.07,Orientation=3,FlipbookMode=1,Brightness=6,EmitCount=1,EmitDelay=0},
    {Name="Impact30",Texture="rbxassetid://16892282672",Color={0,0.973,1,0.455,0.257,0.973,1,0.455,0.42,0.376,0.471,1,1,0.22,0.165,1},Size={0,27.2691,0.0667,25.4512,0.1333,23.6332,0.2,21.8153,0.2667,19.9974,0.3333,18.1794,0.4,16.3615,0.4667,14.5435,0.5333,12.7256,0.6,10.9077,0.6667,9.0897,0.7333,7.2718,0.8,5.4538,0.8667,3.6359,0.9333,1.8179,1,0},Lifetime={0.165,0.165},Rate=0,Speed={0.0016,0.0016},Rotation={-360,360},ZOffset=-4,FlipbookMode=1,Brightness=6,EmitCount=1,EmitDelay=0}}}},
  Lights={}},
}},
Lightning={Title="Lightning orb",Desc="A crackling energy orb around you",BaseScale=0.4,BurstEvery=0,Parts={{Size={10.34,10.34,10.34},CF={1,0,0,0,1,0,0,0,1,0,0,0},
  Emitters={{Name="ParticleEmitter",Texture="rbxassetid://17005520147",Color={0,0.275,0.467,1,1,0.275,0.467,1},Size={0,2.7573,1,2.7573},Transparency={0,1,0.2192,0,0.7366,0,1,1},Lifetime={1,2},Rate=200,Speed={0.0007,0.0007},Rotation={-360,360},LightEmission=1,LockedToPart=true,Orientation=3,Shape=1,ShapeStyle=1,FlipbookLayout=3,FlipbookMode=1},
   {Name="ParticleEmitter",Texture="rbxassetid://17005520147",Color={0,0.275,0.467,1,1,0.275,0.467,1},Size={0,2.7573,1,2.7573},Transparency={0,1,0.2192,0,0.7366,0,1,1},Lifetime={1,2},Rate=200,Speed={0.0007,0.0007},Rotation={-360,360},LightEmission=-1,LockedToPart=true,ZOffset=-0.01,Orientation=3,Shape=1,ShapeStyle=1,FlipbookLayout=3,FlipbookMode=1,Brightness=0.5},
   {Name="ParticleEmitter",Texture="rbxassetid://17005933398",Color={0,0.275,0.467,1,1,0.275,0.467,1},Size={0,2,1,2},Transparency={0,1,0.2192,0,0.7366,0,1,1},Lifetime={1,2},Rate=200,Speed={0.0007,0.0007},Rotation={-360,360},LightEmission=-1,LockedToPart=true,ZOffset=-0.02,Orientation=3,Shape=1,ShapeStyle=1,FlipbookLayout=2,FlipbookMode=1,Brightness=3}},
  Atts={{CF={1,0,0,0,1,0,0,0,1,0,0,0},Emitters={{Name="ParticleEmitter",Texture="rbxassetid://17005844682",Color={0,0.275,0.467,1,1,0.275,0.467,1},Size={0,8.6,1,8.6},Lifetime={0.1,0.1},Rate=12,Speed={0.0007,0.0007},Rotation={-360,360},LightEmission=1,LockedToPart=true,ZOffset=1,ShapeStyle=1,FlipbookLayout=2,FlipbookMode=1,Brightness=4},
    {Name="ParticleEmitter",Texture="rbxassetid://17005871351",Color={0,0.275,0.467,1,1,0.275,0.467,1},Size={0,8.6,1,8.6},Lifetime={0.5,0.5},Rate=12,Speed={0.0007,0.0007},Rotation={-360,360},LightEmission=-0.4,LockedToPart=true,ShapeStyle=1,FlipbookLayout=2,FlipbookMode=1,Brightness=0.5}}}},
  Lights={{Brightness=1,Range=15,Color={0.3255,0.6745,1},Enabled=true}}},
}},
Gravity={Title="Gravity field",Desc="Stylized floor shockwaves, sparks and smoke",BaseScale=0.3,BurstEvery=0,Parts={{Size={28,20.19,28},CF={1,0,0,0,1,0,0,0,1,0,0,0},
  Emitters={{Name="Spec34",Texture="rbxassetid://16879828729",Color={0,0.392,0.31,1,1,0.392,0.31,1},Size={0,3,1,0},Lifetime={0.1,0.4},Rate=100,Speed={40,60},Rotation={90,90},Drag=-10,LightEmission=0.2,EmissionDirection=4,Orientation=2,Squash={0,0.7,1,0.7},Shape=3,Brightness=10},
   {Name="Spec34",Texture="rbxassetid://16879828729",Color={0,0.392,0.31,1,1,0.392,0.31,1},Size={0,3,1,0},Lifetime={0.1,0.4},Rate=100,Speed={40,60},Rotation={90,90},Drag=-10,EmissionDirection=4,ZOffset=-0.1,Orientation=2,Squash={0,0.7,1,0.7},Shape=3,Brightness=3},
   {Name="Spec34",Texture="rbxassetid://16879828729",Color={0,0.392,0.31,1,1,0.392,0.31,1},Size={0,3,1,0},Lifetime={0.1,0.4},Rate=100,Speed={40,60},Rotation={90,90},Drag=-10,EmissionDirection=4,ZOffset=-0.2,Orientation=2,Squash={0,0.7,1,0.7},Shape=3,Brightness=0.1},
   {Name="Stylized Smoke65 fading",Texture="rbxassetid://16867354344",Color={0,0.392,0.31,1,1,0.392,0.31,1},Size={0,3.125,1,6.25},Transparency={0,1,0.1658,0.6066,1,1},Lifetime={0.2,0.56},Rate=100,Speed={20,40},Rotation={-360,360},Drag=-4,EmissionDirection=4,ZOffset=-5,Shape=3,FlipbookLayout=2,FlipbookMode=1,Brightness=2},
   {Name="Stylized Smoke65 fading",Texture="rbxassetid://16867354344",Color={0,0.392,0.31,1,1,0.392,0.31,1},Size={0,3.125,1,6.25},Transparency={0,1,0.1658,0.6066,1,1},Lifetime={0.2,0.56},Rate=100,Speed={20,40},Rotation={-360,360},Drag=-4,EmissionDirection=4,ZOffset=-5.1,Shape=3,FlipbookLayout=2,FlipbookMode=1,Brightness=0.1}},
  Atts={{CF={1,0,0,0,1,0,0,0,1,0,0,0},Emitters={{Name="Basic Blurry Spec",Texture="rbxassetid://77024587778878",Color={0,0.392,0.31,1,1,0.392,0.31,1},Size={0,25,1,25},Transparency={0,1,0.5,0,1,1},Lifetime={1,1},Rate=2,Speed={0,0},LightEmission=1,ZOffset=20,Brightness=0.03},
    {Name="Basic Blurry Spec",Texture="rbxassetid://77024587778878",Color={0,0.392,0.31,1,1,0.392,0.31,1},Size={0,25,1,25},Transparency={0,1,0.5,0.8,1,1},Lifetime={1,1},Rate=2,Speed={0,0},ZOffset=-5},
    {Name="Basic Blurry Spec",Texture="rbxassetid://77024587778878",Color={0,0.392,0.31,1,1,0.392,0.31,1},Size={0,22,0.1,22,0.2,22,0.3,22,0.4,22,0.5,22,0.6,22,0.7,22,0.8,22,0.9,22,1,22},Lifetime={0.03,0.03},Rate=35,Speed={0,0},LightEmission=1,ZOffset=21,Squash={0,0.2,1,0.3375},Brightness=0.19},
    {Name="Flare300New",Texture="rbxassetid://100545368205823",Color={0,0.392,0.31,1,1,0.392,0.31,1},Size={0,21,1,21},Transparency={0,1,0.5,0,1,1},Lifetime={0.5,0.5},Rate=3,Speed={0,0},LightEmission=1,ZOffset=20,Brightness=0.05},
    {Name="Rainbow6",Texture="rbxassetid://96288653875185",Color={0,0.392,0.31,1,1,0.392,0.31,1},Size={0,23,0.1,23,0.2,23,0.3,23,0.4,23,0.5,23,0.6,23,0.7,23,0.8,23,0.9,23,1,23},Transparency={0,1,0.5,0,1,1},Lifetime={0.5,0.5},Rate=3,Speed={0,0},LightEmission=1,ZOffset=20,Brightness=0.3},
    {Name="Shorter impact 2",Texture="rbxassetid://14379744080",Color={0,0.392,0.31,1,1,0.392,0.31,1},Size={0,15,0.1,15,0.2,15,0.3,15,0.4,15,0.5,15,0.6,15,0.7,15,0.8,15,0.9,15,1,15},Transparency={0,1,0.5,0,1,1},Lifetime={0.095,0.095},Rate=15,Speed={0,0},Rotation={88,92},LightEmission=1,ZOffset=5,Squash={0,1.35,1,-3},FlipbookLayout=2,FlipbookMode=1,Brightness=5},
    {Name="Basic Blurry Spec",Texture="rbxassetid://77024587778878",Color={0,0.392,0.31,1,1,0.392,0.31,1},Size={0,45,1,45},Transparency={0,1,0.5,0,1,1},Lifetime={1,1},Rate=2,Speed={0,0},LightEmission=1,ZOffset=23,Brightness=0.01}}},
   {CF={1,0,0,0,1,0,0,0,1,0,-9.554,0},Emitters={{Name="Impact6222",Texture="rbxassetid://71570654111653",Color={0,0.392,0.31,1,1,0.392,0.31,1},Size={0,11.3577,0.1,12.5707,0.2,13.7165,0.3,14.7871,0.4,15.7729,0.5,16.6618,0.6,17.4383,0.7,18.0821,0.8,18.566,0.9,18.855,1,18.9295},Transparency={0,0,0.8269,0,1,1},Lifetime={0.2,0.4},Speed={0.0008,0.0008},Rotation={-360,360},Orientation=3,FlipbookLayout=2,FlipbookMode=1,Brightness=5},
    {Name="Impact6122",Texture="rbxassetid://115257157082446",Color={0,0.392,0.31,1,1,0.392,0.31,1},Size={0,11.3577,0.1,12.5707,0.2,13.7165,0.3,14.7871,0.4,15.7729,0.5,16.6618,0.6,17.4383,0.7,18.0821,0.8,18.566,0.9,18.855,1,18.9295},Transparency={0,0,1,1},Lifetime={0.2,0.4},Speed={0.0008,0.0008},Rotation={-360,360},Orientation=3,FlipbookLayout=2,FlipbookMode=1,Brightness=5},
    {Name="Impact8",Texture="rbxassetid://16880024457",Color={0,0.392,0.31,1,1,0.392,0.31,1},Size={0,11,1,11},Transparency={0,0,0.8269,0,1,1},Lifetime={0.2,0.4},Rate=10,Speed={0.0008,0.0008},Rotation={-360,360},Orientation=3,FlipbookLayout=2,FlipbookMode=1,Brightness=6},
    {Name="circleFlipbook2",Texture="rbxassetid://126034245450101",Color={0,0.392,0.31,1,1,0.392,0.31,1},Size={0,10,0.1,10.801,0.2,11.5576,0.3,12.2646,0.4,12.9156,0.5,13.5025,0.6,14.0153,0.7,14.4405,0.8,14.76,0.9,14.9508,1,15},Transparency={0,0,0.8269,0,1,1},Lifetime={0.2,0.4},Rate=5,Speed={4,15},RotSpeed={-25,25},Rotation={-360,360},Orientation=3,FlipbookLayout=2,FlipbookMode=1,Brightness=4},
    {Name="Basic Blurry Spec",Texture="rbxassetid://77024587778878",Color={0,0.392,0.31,1,1,0.392,0.31,1},Size={0,31,1,31},Lifetime={0.02,0.02},Rate=30,Speed={0.001,0.001},LightEmission=1,Orientation=3,Brightness=0.15},
    {Name="circleFlipbook2",Texture="rbxassetid://126034245450101",Color={0,0.392,0.31,1,1,0.392,0.31,1},Size={0,10,0.1,10.9885,0.2,11.9175,0.3,12.7805,0.4,13.5693,0.5,14.274,0.6,14.8821,0.7,15.3779,0.8,15.7414,0.9,15.9498,1,16},Transparency={0,0,0.8269,0,1,1},Lifetime={0.2,0.4},Rate=7,Speed={0.001,0.001},Rotation={-360,360},Orientation=3,FlipbookLayout=2,FlipbookMode=1,Brightness=3}}},
   {CF={1,0,0,0,1,0,0,0,1,0,-9.5758,0},Emitters={{Name="Ground10",Texture="rbxassetid://70743228513511",Color={0,0.392,0.31,1,1,0.392,0.31,1},Size={0,25,1,25},Transparency={0,0,1,1},Lifetime={0.2,0.3},Rate=15,Speed={0.0011,0.0011},Rotation={-360,360},Orientation=3,FlipbookMode=1}}},
   {CF={1,0,0,0,1,0,0,0,1,0,-9.5648,0},Emitters={{Name="Impact6222",Texture="rbxassetid://71570654111653",Color={0,0.392,0.31,1,1,0.392,0.31,1},Size={0,15,0.1,16.6021,0.2,18.1153,0.3,19.5292,0.4,20.8311,0.5,22.0051,0.6,23.0306,0.7,23.8809,0.8,24.52,0.9,24.9017,1,25},Transparency={0,0,0.8269,0,1,1},Lifetime={0.2,0.4},Speed={0.001,0.001},Rotation={-360,360},Orientation=3,FlipbookLayout=2,FlipbookMode=1,Brightness=0.1},
    {Name="Impact6122",Texture="rbxassetid://115257157082446",Color={0,0.392,0.31,1,1,0.392,0.31,1},Size={0,15,0.1,16.6021,0.2,18.1153,0.3,19.5292,0.4,20.8311,0.5,22.0051,0.6,23.0306,0.7,23.8809,0.8,24.52,0.9,24.9017,1,25},Transparency={0,0,1,1},Lifetime={0.2,0.4},Speed={0.001,0.001},Rotation={-360,360},Orientation=3,FlipbookLayout=2,FlipbookMode=1,Brightness=0.1},
    {Name="Impact6222",Texture="rbxassetid://71570654111653",Color={0,0.392,0.31,1,1,0.392,0.31,1},Size={0,11.3577,0.1,12.5707,0.2,13.7165,0.3,14.7871,0.4,15.7729,0.5,16.6618,0.6,17.4383,0.7,18.0821,0.8,18.566,0.9,18.855,1,18.9295},Transparency={0,0,0.8269,0,1,1},Lifetime={0.2,0.4},Rate=16,Speed={0.0008,0.0008},Rotation={-360,360},ZOffset=-2,Orientation=1,Squash={0,1,1,1},FlipbookLayout=2,FlipbookMode=1,Brightness=1.87},
    {Name="Impact6222",Texture="rbxassetid://71570654111653",Color={0,0.392,0.31,1,1,0.392,0.31,1},Size={0,11.3577,0.1,12.5707,0.2,13.7165,0.3,14.7871,0.4,15.7729,0.5,16.6618,0.6,17.4383,0.7,18.0821,0.8,18.566,0.9,18.855,1,18.9295},Transparency={0,0,0.5454,0.3005,1,1},Lifetime={0.2,0.4},Rate=16,Speed={0.0008,0.0008},Rotation={-360,360},ZOffset=-3,Squash={0,1,1,1},FlipbookLayout=2,FlipbookMode=1,Brightness=0.3},
    {Name="Shorter impact 2",Texture="rbxassetid://14379744080",Color={0,0.392,0.31,1,1,0.392,0.31,1},Size={0,16,1,16},Transparency={0,1,0.5,0,1,1},Lifetime={0.095,0.095},Rate=15,Speed={0,0},Rotation={88,92},ZOffset=30,Squash={0,1.5,1,1.5},FlipbookLayout=2,FlipbookMode=1,Brightness=1.5},
    {Name="circleFlipbook2",Texture="rbxassetid://126034245450101",Color={0,0.392,0.31,1,1,0.392,0.31,1},Size={0,10,0.1,10.9613,0.2,11.8692,0.3,12.7175,0.4,13.4987,0.5,14.2031,0.6,14.8184,0.7,15.3285,0.8,15.712,0.9,15.941,1,16},Transparency={0,0,0.8269,0,1,1},Lifetime={0.2,0.4},Rate=5,Speed={4,15},RotSpeed={-25,25},Rotation={-360,360},Orientation=3,FlipbookLayout=2,FlipbookMode=1,Brightness=0.7},
    {Name="Impact6222",Texture="rbxassetid://71570654111653",Color={0,0.404,0.565,1,1,0.404,0.565,1},Size={0,11.3577,0.1,12.5707,0.2,13.7165,0.3,14.7871,0.4,15.7729,0.5,16.6618,0.6,17.4383,0.7,18.0821,0.8,18.566,0.9,18.855,1,18.9295},Transparency={0,0,0.8269,0,1,1},Lifetime={0.2,0.4},Rate=16,Speed={0.0008,0.0008},Rotation={-360,360},LightEmission=1,ZOffset=-2,Orientation=1,Squash={0,1,1,1},FlipbookLayout=2,FlipbookMode=1,Brightness=0.2}}}},
  Lights={{Brightness=1.5,Range=31,Color={0.5961,0.4353,1},Enabled=true}}},
{Size={28,0.001,28},CF={1,0,0,0,1,0,0,0,1,0,-10.0945,0},
  Emitters={{Name="Star102",Texture="rbxassetid://17391818367",Color={0,0.392,0.31,1,1,0.392,0.31,1},Size={0,0.6875,0.066,0,0.1345,0.6562,0.2279,0,0.2827,0.625,0.3711,0,0.4359,0.75,0.5616,0,0.6289,0.7188,0.7036,0,0.7746,0.7812,0.8655,0,0.9527,0.9375,1,0},Lifetime={0.2,0.54},Rate=60,Speed={5,130},SpreadAngle={-15,15},Acceleration={0,-50,0},Drag=6,Shape=3,FlipbookMode=1,Brightness=5},
   {Name="Star102",Texture="rbxassetid://17391818367",Color={0,0.392,0.31,1,1,0.392,0.31,1},Size={0,0.6875,0.066,0,0.1345,0.6562,0.2279,0,0.2827,0.625,0.3711,0,0.4359,0.75,0.5616,0,0.6289,0.7188,0.7036,0,0.7746,0.7812,0.8655,0,0.9527,0.9375,1,0},Lifetime={0.2,0.54},Rate=60,Speed={5,130},SpreadAngle={-15,15},Acceleration={0,-50,0},Drag=6,LightEmission=1,ZOffset=1,Shape=3,FlipbookMode=1,Brightness=15}},
  Atts={},
  Lights={}},
}},
}
--KODUI_VFXDATA_END
--KODUI_VFX_BEGIN
do
h.VfxSize=1
h.VfxIntensity=1
h.VfxTint='Original'
h._vfxWanted={}
h._vfxHandles={}
i.vfxOrder={'Healing','PinkBlue','Astral','Lightning','Gravity'}
i.vfxTints={Original=false,Accent='accent',Purple=0.76,Pink=0.88,Cyan=0.5,Blue=0.6,Green=0.33,Gold=0.12,Red=0.0,White='white'}
i.vfxTintOrder={'Original','Accent','Purple','Pink','Cyan','Blue','Green','Gold','Red','White'}
local function toast(t,c,ty)pcall(function()h:Notify({Title=t,Content=c,Type=ty or'Info',Duration=4})end)end
---------------------------------------------------------------- builders
local function setEnum(o,prop,enName,val)
 local ok,items=pcall(function()return Enum[enName]:GetEnumItems()end)
 if ok and type(items)=='table'then
  for _,it in ipairs(items)do
   if it.Value==val then pcall(function()o[prop]=it end)return end
  end
 end
end
local function seqPoints(flat,stride)
 local pts,last={},-1
 for j=1,#flat,stride do
  local t=math.clamp(flat[j],0,1)
  if t>last+1e-5 and #pts<20 then table.insert(pts,{t,j})last=t end
 end
 return pts
end
local function nseq(flat,mul)
 mul=mul or 1
 local pts=seqPoints(flat,2)
 local kp={}
 if #pts==0 then return NumberSequence.new(mul)end
 if pts[1][1]>0 then table.insert(kp,NumberSequenceKeypoint.new(0,flat[pts[1][2]+1]*mul))end
 for _,p in ipairs(pts)do table.insert(kp,NumberSequenceKeypoint.new(p[1],flat[p[2]+1]*mul))end
 if pts[#pts][1]<1 then table.insert(kp,NumberSequenceKeypoint.new(1,flat[pts[#pts][2]+1]*mul))end
 return NumberSequence.new(kp)
end
local function tinted(r,gc,bc,tint)
 local c=Color3.new(r,gc,bc)
 if tint==nil or tint==false then return c end
 local ok,res=pcall(function()
  local hh,ss,vv=c:ToHSV()
  if tint=='white'then return Color3.new(vv,vv,vv)end
  local th=tint
  if tint=='accent'then th=u.Accent:ToHSV()end
  local ns=ss<0.12 and ss or math.max(ss,0.62)
  return Color3.fromHSV(th,ns,vv)
 end)
 return ok and res or c
end
local function cseq(flat,tint)
 if not flat or #flat<4 then return ColorSequence.new(Color3.new(1,1,1))end
 local pts=seqPoints(flat,4)
 local kp={}
 local function col(j)return tinted(flat[j+1],flat[j+2],flat[j+3],tint)end
 if pts[1][1]>0 then table.insert(kp,ColorSequenceKeypoint.new(0,col(pts[1][2])))end
 for _,p in ipairs(pts)do table.insert(kp,ColorSequenceKeypoint.new(p[1],col(p[2])))end
 if pts[#pts][1]<1 then table.insert(kp,ColorSequenceKeypoint.new(1,col(pts[#pts][2])))end
 return ColorSequence.new(kp)
end
local function cfFrom(c,s)
 return CFrame.new(c[10]*s,c[11]*s,c[12]*s,c[1],c[2],c[3],c[4],c[5],c[6],c[7],c[8],c[9])
end
function i.vfxScale(char,hrp)
 local s=1
 pcall(function()
  local hum=char:FindFirstChildOfClass('Humanoid')
  local dist=hrp.Size.Y/2+2
  if hum and hum.RigType==Enum.HumanoidRigType.R15 then dist=hrp.Size.Y/2+hum.HipHeight
  else
   local leg=char:FindFirstChild('Left Leg')
   if leg then dist=hrp.Size.Y/2+leg.Size.Y end
  end
  s=dist/3
 end)
 return math.clamp(s,0.35,8)
end
local function mkEmitter(spec,parent,s,intensity,tint,handle)
 local e=Instance.new('ParticleEmitter')
 e.Name=spec.Name or'Emitter'
 local function P(k,v)pcall(function()e[k]=v end)end
 if spec.Texture then P('Texture',spec.Texture)end
 P('Color',cseq(spec.Color,i.vfxTints[tint]))
 P('Size',nseq(spec.Size or{0,1,1,1},s))
 if spec.Transparency then P('Transparency',nseq(spec.Transparency,1))end
 if spec.Squash then P('Squash',nseq(spec.Squash,1))end
 local lt=spec.Lifetime or{5,10}
 P('Lifetime',NumberRange.new(lt[1],lt[2]))
 local sp=spec.Speed or{5,5}
 P('Speed',NumberRange.new(sp[1]*s,sp[2]*s))
 local rt=spec.Rotation or{0,0}
 P('Rotation',NumberRange.new(rt[1],rt[2]))
 local rs=spec.RotSpeed or{0,0}
 P('RotSpeed',NumberRange.new(rs[1],rs[2]))
 local sa=spec.SpreadAngle or{0,0}
 P('SpreadAngle',Vector2.new(sa[1],sa[2]))
 local ac=spec.Acceleration or{0,0,0}
 P('Acceleration',Vector3.new(ac[1]*s,ac[2]*s,ac[3]*s))
 P('Drag',spec.Drag or 0)
 P('LightEmission',spec.LightEmission or 0)
 P('LightInfluence',spec.LightInfluence or 0)
 P('LockedToPart',spec.LockedToPart==true)
 P('ZOffset',spec.ZOffset or 0)
 P('Brightness',spec.Brightness or 1)
 P('TimeScale',spec.TimeScale or 1)
 P('VelocityInheritance',spec.VelocityInheritance or 0)
 P('ShapePartial',spec.ShapePartial or 1)
 P('WindAffectsDrag',spec.WindAffectsDrag==true)
 P('FlipbookStartRandom',spec.FlipbookStartRandom==true)
 local ff=spec.FlipbookFramerate or{1,1}
 P('FlipbookFramerate',NumberRange.new(ff[1],ff[2]))
 setEnum(e,'EmissionDirection','NormalId',spec.EmissionDirection or 1)
 setEnum(e,'Orientation','ParticleOrientation',spec.Orientation or 0)
 setEnum(e,'Shape','ParticleEmitterShape',spec.Shape or 0)
 setEnum(e,'ShapeStyle','ParticleEmitterShapeStyle',spec.ShapeStyle or 0)
 setEnum(e,'ShapeInOut','ParticleEmitterShapeInOut',spec.ShapeInOut or 0)
 setEnum(e,'FlipbookLayout','ParticleFlipbookLayout',spec.FlipbookLayout or 0)
 setEnum(e,'FlipbookMode','ParticleFlipbookMode',spec.FlipbookMode or 0)
 local rate=spec.Rate or 20
 P('Rate',rate*intensity)
 P('Enabled',rate>0)
 e.Parent=parent
 if rate>0 then
  table.insert(handle.Rated,{e=e,rate=rate})
 elseif spec.EmitCount then
  table.insert(handle.Bursts,{e=e,count=spec.EmitCount,delay=spec.EmitDelay or 0})
 end
 return e
end
function i.vfxBuild(key,char)
 local data=i.vfxData[key]
 if not data or not char then return nil end
 local hrp=char:FindFirstChild('HumanoidRootPart')or char.PrimaryPart
 if not hrp then return nil end
 local s=i.vfxScale(char,hrp)*(data.BaseScale or 1)*(h.VfxSize or 1)
 local lowq=h.Performance==true or h.Quality=='Low'
 local intensity=(h.VfxIntensity or 1)*(lowq and 0.5 or 1)
 local folder=Instance.new('Folder')
 folder.Name='KodVfx_'..key
 folder.Parent=char
 local handle={Key=key,Folder=folder,Rated={},Bursts={},Dead=false,Intensity=intensity}
 for n,ps in ipairs(data.Parts)do
  local part=Instance.new('Part')
  part.Name='Fx'..n
  part.Transparency=1
  part.CanCollide=false
  part.CanTouch=false
  part.CanQuery=false
  part.Massless=true
  part.CastShadow=false
  part.Anchored=false
  part.Size=Vector3.new(math.max(ps.Size[1]*s,0.05),math.max(ps.Size[2]*s,0.05),math.max(ps.Size[3]*s,0.05))
  part.Parent=folder
  local wd=Instance.new('Weld')
  wd.Part0=hrp
  wd.Part1=part
  wd.C0=cfFrom(ps.CF,s)
  wd.Parent=part
  for _,spec in ipairs(ps.Emitters)do mkEmitter(spec,part,s,intensity,h.VfxTint,handle)end
  for _,at in ipairs(ps.Atts)do
   local att=Instance.new('Attachment')
   att.CFrame=cfFrom(at.CF,s)
   att.Parent=part
   for _,spec in ipairs(at.Emitters)do mkEmitter(spec,att,s,intensity,h.VfxTint,handle)end
  end
  for _,lt in ipairs(ps.Lights)do
   local pl=Instance.new('PointLight')
   pl.Brightness=lt.Brightness or 1
   pl.Range=math.clamp((lt.Range or 8)*s,1,60)
   pl.Color=tinted(lt.Color[1],lt.Color[2],lt.Color[3],i.vfxTints[h.VfxTint])
   pl.Shadows=false
   pl.Enabled=lt.Enabled~=false
   pl.Parent=part
  end
 end
 function handle:Burst()
  if self.Dead then return end
  for _,bt in ipairs(self.Bursts)do
   task.delay(bt.delay,function()
    if not self.Dead and bt.e.Parent then pcall(function()bt.e:Emit(math.max(1,math.floor(bt.count*math.min(self.Intensity,1.5)+0.5)))end)end
   end)
  end
 end
 function handle:Destroy()
  self.Dead=true
  pcall(function()self.Folder:Destroy()end)
 end
 if #handle.Bursts>0 then
  task.delay(0.4,function()handle:Burst()end)
  if(data.BurstEvery or 0)>0 then
   task.spawn(function()
    while not handle.Dead and folder.Parent do
     task.wait(data.BurstEvery)
     if h.Performance~=true then handle:Burst()end
    end
   end)
  end
 end
 return handle
end
---------------------------------------------------------------- management (survives respawn)
local function dropHandle(key)
 local hd=h._vfxHandles[key]
 if hd then pcall(function()hd:Destroy()end)h._vfxHandles[key]=nil end
end
local function spawnAll()
 local ch=g.Character
 if not ch then return end
 for _,key in ipairs(i.vfxOrder)do
  if h._vfxWanted[key]and not h._vfxHandles[key]then
   local ok,hd=pcall(i.vfxBuild,key,ch)
   if ok then h._vfxHandles[key]=hd else log('vfx '..key..' failed: '..tostring(hd))end
  end
 end
end
local function hookRespawn()
 if h._vfxHooked then return end
 h._vfxHooked=true
 local cn=g.CharacterAdded:Connect(function(ch)
  for k in pairs(h._vfxHandles)do h._vfxHandles[k]=nil end
  task.spawn(function()
   ch:WaitForChild('HumanoidRootPart',10)
   task.wait(1)
   spawnAll()
  end)
 end)
 table.insert(h._cleanup,function()
  pcall(function()cn:Disconnect()end)
  for k in pairs(h._vfxHandles)do dropHandle(k)end
  h._vfxHooked=false
 end)
end
function h:SetBodyEffect(key,on)
 if not i.vfxData[key]then return false end
 hookRespawn()
 dropHandle(key)
 h._vfxWanted[key]=on~=false or nil
 if on==false then h._vfxWanted[key]=nil end
 if h._vfxWanted[key]then spawnAll()end
 return true
end
function h:ClearBodyEffects()
 for k in pairs(h._vfxWanted)do h._vfxWanted[k]=nil end
 for k in pairs(h._vfxHandles)do dropHandle(k)end
end
function h:RebuildBodyEffects()
 for k in pairs(h._vfxHandles)do dropHandle(k)end
 spawnAll()
end
function h:BodyEffectBurst()
 local n=0
 for _,hd in pairs(h._vfxHandles)do pcall(function()hd:Burst()end)n=n+1 end
 return n
end
function h:SetBodyEffectStyle(size,intensity,tint)
 if size then h.VfxSize=math.clamp(size,0.2,3)end
 if intensity then h.VfxIntensity=math.clamp(intensity,0.1,3)end
 if tint and i.vfxTints[tint]~=nil then h.VfxTint=tint end
 h:RebuildBodyEffects()
end
---------------------------------------------------------------- avatar studio (visual only, client side)
local function myChar()
 local c=g.Character
 return c and c:FindFirstChildOfClass('Humanoid'),c
end
local function loadAsset(id)
 local ok,objs=pcall(function()return game:GetObjects('rbxassetid://'..tostring(id))end)
 if ok and type(objs)=='table'and objs[1]then return objs[1]end
 local ok2,m=pcall(function()return game:GetService('InsertService'):LoadAsset(id)end)
 if ok2 and m then return m:GetChildren()[1]end
 return nil
end
local SCALES={'BodyHeightScale','BodyWidthScale','BodyDepthScale','HeadScale','BodyProportionScale','BodyTypeScale'}
local function lookFromChar(char)
 local look={Accessories={},Meshes={},Scales={}}
 for _,c in ipairs(char:GetChildren())do
  if c:IsA('Accessory')then table.insert(look.Accessories,c:Clone())
  elseif c:IsA('Shirt')then look.Shirt=c:Clone()
  elseif c:IsA('Pants')then look.Pants=c:Clone()
  elseif c:IsA('ShirtGraphic')then look.Graphic=c:Clone()
  elseif c:IsA('BodyColors')then look.BodyColors=c:Clone()
  elseif c:IsA('BasePart')then
   if c:IsA('MeshPart')then look.Meshes[c.Name]={c.MeshId,c.TextureID}
   elseif c.Name=='Head'then
    local sm=c:FindFirstChildOfClass('SpecialMesh')
    if sm then look.HeadMesh={sm.MeshId,sm.TextureId,sm.Scale,sm.MeshType}end
   end
  end
 end
 local head=char:FindFirstChild('Head')
 local face=head and head:FindFirstChildOfClass('Decal')
 if face then look.Face=face.Texture end
 local hum=char:FindFirstChildOfClass('Humanoid')
 if hum then
  for _,n in ipairs(SCALES)do
   local nv=hum:FindFirstChild(n)
   if nv and nv:IsA('NumberValue')then look.Scales[n]=nv.Value end
  end
 end
 return look
end
local function lookFromDesc(desc)
 local look={Accessories={},Meshes={},Scales={}}
 local bc=Instance.new('BodyColors')
 pcall(function()
  bc.HeadColor3=desc.HeadColor bc.TorsoColor3=desc.TorsoColor
  bc.LeftArmColor3=desc.LeftArmColor bc.RightArmColor3=desc.RightArmColor
  bc.LeftLegColor3=desc.LeftLegColor bc.RightLegColor3=desc.RightLegColor
 end)
 look.BodyColors=bc
 if desc.Shirt and desc.Shirt>0 then look.Shirt=loadAsset(desc.Shirt)end
 if desc.Pants and desc.Pants>0 then look.Pants=loadAsset(desc.Pants)end
 if desc.GraphicTShirt and desc.GraphicTShirt>0 then look.Graphic=loadAsset(desc.GraphicTShirt)end
 if desc.Face and desc.Face>0 then
  local fd=loadAsset(desc.Face)
  if fd and fd:IsA('Decal')then look.Face=fd.Texture end
 end
 local ok,list=pcall(function()return desc:GetAccessories(true)end)
 if ok and type(list)=='table'then
  for n,ac in ipairs(list)do
   if n>24 then break end
   local obj=loadAsset(ac.AssetId)
   if obj and obj:IsA('Accessory')then table.insert(look.Accessories,obj)end
  end
 end
 pcall(function()
  look.Scales.BodyHeightScale=desc.HeightScale
  look.Scales.BodyWidthScale=desc.WidthScale
  look.Scales.BodyDepthScale=desc.DepthScale
  look.Scales.HeadScale=desc.HeadScale
  look.Scales.BodyProportionScale=desc.ProportionScale
  look.Scales.BodyTypeScale=desc.BodyTypeScale
 end)
 return look
end
local function applyLook(look,hum,char)
 pcall(function()hum:RemoveAccessories()end)
 for _,c in ipairs(char:GetChildren())do
  if c:IsA('Shirt')or c:IsA('Pants')or c:IsA('ShirtGraphic')or c:IsA('BodyColors')then c:Destroy()end
 end
 if look.BodyColors then look.BodyColors:Clone().Parent=char end
 if look.Shirt then look.Shirt:Clone().Parent=char end
 if look.Pants then look.Pants:Clone().Parent=char end
 if look.Graphic then look.Graphic:Clone().Parent=char end
 for _,ac in ipairs(look.Accessories)do
  pcall(function()hum:AddAccessory(ac:Clone())end)
 end
 local head=char:FindFirstChild('Head')
 if head and look.Face then
  local fd=head:FindFirstChildOfClass('Decal')
  if fd then fd.Texture=look.Face end
 end
 for name,m in pairs(look.Meshes)do
  local mp=char:FindFirstChild(name)
  if mp and mp:IsA('MeshPart')then
   pcall(function()mp.MeshId=m[1]mp.TextureID=m[2]end)
  end
 end
 if head and look.HeadMesh then
  local sm=head:FindFirstChildOfClass('SpecialMesh')
  if sm then pcall(function()sm.MeshId=look.HeadMesh[1]sm.TextureId=look.HeadMesh[2]sm.Scale=look.HeadMesh[3]end)end
 end
 for n,v in pairs(look.Scales)do
  local nv=hum:FindFirstChild(n)
  if nv and nv:IsA('NumberValue')and v then nv.Value=v end
 end
end
function i.avatarSnapshot()
 if i._myLook then return end
 local hum,char=myChar()
 if hum and char then i._myLook=lookFromChar(char)end
end
function h:WearAvatar(userId)
 userId=tonumber(userId)
 if not userId then return false,'invalid id'end
 local hum,char=myChar()
 if not hum then return false,'no character'end
 i.avatarSnapshot()
 local ok,desc=pcall(function()return f:GetHumanoidDescriptionFromUserId(userId)end)
 if not ok or not desc then return false,'could not load that avatar'end
 local look=lookFromDesc(desc)
 applyLook(look,hum,char)
 return true
end
function h:CopyAvatarFrom(plr)
 if not plr then return false,'pick a player'end
 local hum,char=myChar()
 if not hum then return false,'no character'end
 i.avatarSnapshot()
 local tchar=plr.Character
 if tchar and tchar:FindFirstChildOfClass('Humanoid')then
  applyLook(lookFromChar(tchar),hum,char)
  return true
 end
 return h:WearAvatar(plr.UserId)
end
function h:RestoreAvatar()
 local hum,char=myChar()
 if not hum then return false,'no character'end
 if not i._myLook then return false,'nothing to restore'end
 applyLook(i._myLook,hum,char)
 return true
end
function h:SetBodyScale(which,percent)
 local hum=myChar()
 if not hum then return false,'no character'end
 if hum.RigType~=Enum.HumanoidRigType.R15 then return false,'body scale needs an R15 avatar'end
 local map={Height={'BodyHeightScale'},Width={'BodyWidthScale','BodyDepthScale'},Head={'HeadScale'}}
 local ok=false
 for _,n in ipairs(map[which]or{})do
  local nv=hum:FindFirstChild(n)
  if nv and nv:IsA('NumberValue')then nv.Value=math.clamp(percent/100,0.3,2.5)ok=true end
 end
 return ok
end
i.skinTones={Pale=Color3.fromRGB(246,230,210),Light=Color3.fromRGB(234,184,146),Tan=Color3.fromRGB(205,145,100),Brown=Color3.fromRGB(150,95,60),Dark=Color3.fromRGB(88,58,40),Purple=Color3.fromRGB(160,110,230),Silver=Color3.fromRGB(190,196,215),Green=Color3.fromRGB(100,200,120),Blue=Color3.fromRGB(90,150,235),Red=Color3.fromRGB(220,80,80)}
i.skinOrder={'Pale','Light','Tan','Brown','Dark','Purple','Silver','Green','Blue','Red'}
function h:SetSkinTone(name)
 local hum,char=myChar()
 local c=i.skinTones[name]
 if not hum or not c then return false end
 i.avatarSnapshot()
 local bc=char:FindFirstChildOfClass('BodyColors')
 if not bc then bc=Instance.new('BodyColors')bc.Parent=char end
 pcall(function()
  bc.HeadColor3=c bc.TorsoColor3=c bc.LeftArmColor3=c bc.RightArmColor3=c bc.LeftLegColor3=c bc.RightLegColor3=c
 end)
 return true
end
---------------------------------------------------------------- profile tab UI
function i.profileStudio(win,tab)
 local listP={}
 local pick
 local typed=''
 local function playerList()
  local names,map={},{}
  for _,p in ipairs(f:GetPlayers())do
   if p~=g then
    local nm=p.DisplayName..' (@'..p.Name..')'
    table.insert(names,nm)map[nm]=p
   end
  end
  table.sort(names)
  if #names==0 then names={'(no other players)'}end
  listP=map
  return names
 end
 local function run(fn,okMsg)
  task.spawn(function()
   local ok,res,err=pcall(fn)
   if ok and res then toast('Avatar',okMsg,'Success')
   else toast('Avatar',tostring(ok and(err or'failed')or res),'Error')end
  end)
 end
 local box=tab:Box({Name='Avatar studio',Icon='user'})
 box:Paragraph({Title='Visual only',Desc='Changes are client side: only you see them, and they reset when you respawn.'})
 box:Input({Name='Wear any avatar',Desc='Type a username or a User ID',Placeholder='username or id',Callback=function(t)typed=tostring(t or'')end})
 box:Button({Name='Wear this avatar',Icon='shirt',Callback=function()
  run(function()
   local uid=tonumber(typed)
   if not uid then
    if typed==''then return false,'type a username or id first'end
    local ok,res=pcall(function()return f:GetUserIdFromNameAsync(typed)end)
    if not ok then return false,'user not found'end
    uid=res
   end
   toast('Avatar','Loading avatar... this can take a few seconds')
   return h:WearAvatar(uid)
  end,'Avatar applied')
 end})
 local dd=box:Dropdown({Name='Players in this server',Options=playerList(),Default=nil,Callback=function(v)pick=listP[type(v)=='table'and v[1]or v]end})
 box:Button({Name='Refresh player list',Icon='refresh-cw',Callback=function()
  pcall(function()dd:Refresh(playerList())end)
 end})
 box:Button({Name='Copy selected player avatar',Icon='copy',Callback=function()
  run(function()return h:CopyAvatarFrom(pick)end,'Avatar copied')
 end})
 box:Button({Name='Restore my avatar',Icon='undo-2',Callback=function()
  run(function()return h:RestoreAvatar()end,'Restored')
 end})
 box:Dropdown({Name='Skin tone',Options=i.skinOrder,Callback=function(v)h:SetSkinTone(type(v)=='table'and v[1]or v)end})
 box:Slider({Name='Height',Min=60,Max=160,Step=5,Suffix='%',Default=100,OnRelease=true,Callback=function(v)
  if not h:SetBodyScale('Height',v)then toast('Avatar','Body scale needs an R15 avatar','Warning')end
 end})
 box:Slider({Name='Width',Min=60,Max=160,Step=5,Suffix='%',Default=100,OnRelease=true,Callback=function(v)h:SetBodyScale('Width',v)end})
 box:Slider({Name='Head size',Min=60,Max=200,Step=5,Suffix='%',Default=100,OnRelease=true,Callback=function(v)h:SetBodyScale('Head',v)end})
 local fx=tab:Box({Name='Body effects',Icon='sparkles'})
 fx:Paragraph({Title='VFX auras',Desc='Effects fit your body size automatically (R6, R15 and scaled avatars). They come back after you respawn.'})
 for _,key in ipairs(i.vfxOrder)do
  local data=i.vfxData[key]
  fx:Toggle({Name=data.Title,Desc=data.Desc,Default=false,Flag='KodVfx_'..key,Callback=function(v)h:SetBodyEffect(key,v==true)end})
 end
 fx:Dropdown({Name='Effect color',Options=i.vfxTintOrder,Default='Original',Flag='KodVfxTint',Callback=function(v)
  v=type(v)=='table'and v[1]or v
  if v and v~=h.VfxTint then h:SetBodyEffectStyle(nil,nil,v)end
 end})
 fx:Slider({Name='Effect size',Min=30,Max=250,Step=10,Suffix='%',Default=100,OnRelease=true,Flag='KodVfxSize',Callback=function(v)h:SetBodyEffectStyle(v/100,nil,nil)end})
 fx:Slider({Name='Effect density',Min=20,Max=250,Step=10,Suffix='%',Default=100,OnRelease=true,Flag='KodVfxDensity',Callback=function(v)h:SetBodyEffectStyle(nil,v/100,nil)end})
 fx:Button({Name='Burst now',Icon='zap',Callback=function()
  if h:BodyEffectBurst()==0 then toast('Effects','Turn on an effect first','Warning')end
 end})
 fx:Button({Name='Turn off all effects',Icon='x',Callback=function()h:ClearBodyEffects()end})
end
do
 local base=aa._buildPlayerTab
 function aa:_buildPlayerTab(tab)
  base(self,tab)
  local ok,err=pcall(i.profileStudio,self,tab)
  if not ok then log('avatar studio failed: '..tostring(err))
   pcall(function()h:Notify({Title='Avatar studio',Content='Could not build: '..tostring(err),Type='Error',Duration=6})end)
  end
 end
end
end
--KODUI_VFX_END





 do local aj={'No key system, no checkpoints',
'Instant access every time you play','Supports future updates'}local ak=
'KodUI/premium.json'local function isFreeUser(al)local am=h._getKeyStatus()
if al._premium and al._premium.ShowWithoutKey then return not am.Premium end
return am.HasKey and not am.Premium end local function readLastShown()local al,
am=pcall(function()if type(isfile)=='function'and isfile(ak)then return
tonumber(e:JSONDecode(readfile(ak)).LastShown)end end)return al and am or nil
end local function writeLastShown(al)pcall(function()if type(writefile)~=
'function'then return end if type(isfolder)=='function'and type(makefolder)==
'function'and not isfolder('KodUI')then makefolder('KodUI')end
writefile(ak,e:JSONEncode({LastShown=al}))end)end function h:IsPremium()return h
._getKeyStatus().Premium==true end function h:GetKeyStatus()return h.
_getKeyStatus()end function aa:_premiumClicked(al)local am=self._premium if not
am then return end h:Copy(am.Link)safeCall(am.OnClick,al)end function aa:
ShowPremium(al)local am=self._premium if not am or self._destroyed then return
nil end local an={}if am.Text then table.insert(an,tostring(am.Text))table.
insert(an,'')end for ao,ap in ipairs(am.Perks)do table.insert(an,'\u{2022}  '..
tostring(ap))end if am.Price then table.insert(an,'')table.insert(an,tostring(am
.Price))end safeCall(am.OnShown,al or'manual')return h:Popup({Title=am.Title,
Icon='crown',Content=table.concat(an,'\n'),Buttons={{Title='Not now',Variant=
'Tertiary'},{Title=am.ButtonText or'Get Premium',Icon='crown',Variant='Primary',
Callback=function()self:_premiumClicked(al or'popup')end}}})end function aa:
_setupPremium(al)local am=al.Premium if am==false then return end am=type(am)==
'table'and am or{}local an=type(al.Home)=='table'and al.Home or{}local ao=(type(
al.Membership)=='table'and al.Membership)or(type(an.Key)=='table'and an.Key)or{}
local ap=am.Link or ao.PremiumLink if type(ap)~='string'or ap==''then return end
self._premium={Link=ap,Title=am.Title or'Go Premium',Text=am.Text,Perks=type(am.
Perks)=='table'and am.Perks or aj,Price=am.Price,ButtonText=am.ButtonText,
ShowWithoutKey=am.ShowWithoutKey==true,OnClick=am.OnClick,OnShown=am.OnShown}if
am.HeaderButton~=false then local aq=self:HeaderButton({Icon='crown',Tooltip=
'Get Premium',Callback=function()self:ShowPremium('header')end})aq.Frame.Visible
=isFreeUser(self)task.spawn(function()while not self._destroyed and aq.Frame.
Parent do aq.Frame.Visible=isFreeUser(self)task.wait(3)end end)end if am.Popup~=
false then local aq=math.max(tonumber(am.PopupDelay)or 600,5)local ar=tonumber(
am.Cooldown)or 86400 task.delay(aq,function()if self._destroyed or not
isFreeUser(self)then return end local as=readLastShown()local at=os.time()if as
and at-as<ar then return end writeLastShown(at)self:ShowPremium('timer')end)end
end function K:PremiumBanner(al)local am=normalizeOptions(al,{Title='Text',Name=
'Text',Content='Text'})local an=self.Window local ao=create('Frame',{Size=UDim2.
new(1,0,0,i.ROW_HEIGHT),BackgroundColor3=u.Surface2,BorderSizePixel=0,
LayoutOrder=self:_nextOrder(),Parent=self.List})ao:SetAttribute(i.ATTR_NO_DRAG,
true)addCorner(ao)local ap=addStroke(ao,u.Accent,1)ap.Transparency=0.6
createIcon(ao,'crown',u.Accent,UDim2.new(0,14,0.5,0))local aq=createLabel({Name=
'Title',Position=UDim2.fromOffset(40,0),Size=UDim2.new(1,-150,1,0),Text=
tostring(am.Text or'Premium: no key system, instant access'),TextSize=13,Parent=
ao})local ar=create('TextButton',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.
new(1,-10,0.5,0),Size=UDim2.fromOffset(0,26),AutomaticSize=Enum.AutomaticSize.X,
BackgroundColor3=u.Accent,BorderSizePixel=0,Text='',AutoButtonColor=false,Parent
=ao})ar:SetAttribute(i.ATTR_NO_DRAG,true)addCorner(ar,UDim.new(0,6))addPadding(
ar,12,12)createLabel({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X
,Text=tostring(am.ButtonText or'Get Premium'),TextSize=12,TextColor3=u.
AccentDark,TextTruncate=Enum.TextTruncate.None,Parent=ar})ar.MouseButton1Click:
Connect(function()if am.Link then h:Copy(am.Link)elseif an._premium then an:
ShowPremium('banner')end end)local as={}function as:SetText(at)setTranslated(aq,
'Text',tostring(at))end local at=registerElement(self,am,as,ao,'PremiumBanner')
local function refresh()local au=h._getKeyStatus()local av=not au.Premium and(au
.HasKey or am.ShowWithoutKey==true)ao.Visible=as.Visible~=false and av end
refresh()task.spawn(function()while ao.Parent and not an._destroyed do task.
wait(3)refresh()end end)return at end K.CreatePremiumBanner=K.PremiumBanner end
function aa:SetFooter(opts)
 local o=opts
 if type(o)~='table'then o={Left=o~=nil and tostring(o)or''}end
 if self._footer then self._footer.Destroy()end
 local H=math.clamp(tonumber(o.Height)or 24,18,40)
 local body=self.Body
 local f=create('Frame',{Name='Footer',AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,0),Size=UDim2.new(1,0,0,H),BackgroundColor3=u.Surface,BorderSizePixel=0,ZIndex=6,Parent=body})
 addCorner(f,UDim.new(0,C.WindowRadius))
 create('Frame',{Name='Square',Size=UDim2.new(1,0,0,C.WindowRadius),BackgroundColor3=u.Surface,BorderSizePixel=0,ZIndex=6,Parent=f})
 create('Frame',{Name='Line',Size=UDim2.new(1,0,0,1),BackgroundColor3=u.Stroke,BorderSizePixel=0,ZIndex=7,Parent=f})
 local left=createLabel({Name='Left',Position=UDim2.fromOffset(12,1),Size=UDim2.new(0.6,-12,1,-1),Text=tostring(o.Left or''),TextSize=12,FontFace=w.Regular,TextColor3=u.Muted,ZIndex=7,Parent=f})
 local right=create('Frame',{Name='Right',AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-12,0,1),Size=UDim2.new(0,0,1,-1),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,ZIndex=7,Parent=f})
 create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,4),VerticalAlignment=Enum.VerticalAlignment.Center,Parent=right})
 local rt=createLabel({Name='RightText',Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=tostring(o.Right or''),TextSize=12,FontFace=w.Regular,TextColor3=u.Muted,TextTruncate=Enum.TextTruncate.None,LayoutOrder=1,ZIndex=7,Parent=right})
 local ra=createLabel({Name='RightAccent',Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=tostring(o.Accent or''),TextSize=12,FontFace=w.Bold,TextColor3=u.Accent,TextTruncate=Enum.TextTruncate.None,LayoutOrder=2,ZIndex=7,Parent=right})
 local reserved={}
 local function reserve(obj,target)
  if not obj then return end
  local oldY=obj.Size.Y.Offset
  local function fix()
   if self._footer==nil or self._footer.Frame~=f then return end
   local sz=obj.Size
   if sz.Y.Offset~=target then obj.Size=UDim2.new(sz.X.Scale,sz.X.Offset,sz.Y.Scale,target)end
  end
  fix()
  table.insert(reserved,{obj=obj,old=oldY,conn=obj:GetPropertyChangedSignal('Size'):Connect(fix)})
 end
 local F={Frame=f}
 reserve(self._sidebar,-(16+H))
 reserve(self.Content,-H)
 function F.SetLeft(t)left.Text=tostring(t or'')end
 function F.SetRight(t,a)rt.Text=tostring(t or'')if a~=nil then ra.Text=tostring(a)end end
 function F.SetAccent(a)ra.Text=tostring(a or'')end
 function F.Destroy()
  self._footer=nil
  for _,r in ipairs(reserved)do
   r.conn:Disconnect()
   local sz=r.obj.Size
   r.obj.Size=UDim2.new(sz.X.Scale,sz.X.Offset,sz.Y.Scale,r.old)
  end
  f:Destroy()
 end
 if type(o.Update)=='function'then
  task.spawn(function()
   local rate=math.max(tonumber(o.UpdateRate)or 1,0.25)
   while f.Parent do
    local ok,l,r,a=pcall(o.Update)
    if ok then if l~=nil then F.SetLeft(l)end if r~=nil then F.SetRight(r,a)end end
    task.wait(rate)
   end
  end)
 end
 self._footer=F
 return F
end
function aa:SetSidebarCollapsed(aj)self._sidebarCollapsed=aj==true self:
_setCompact(self._autoCompact==true or self._sidebarCollapsed,self._introDone==
true)end function aa:ToggleSidebar()self:SetSidebarCollapsed(not self._compact)
end function aa:IsSidebarCollapsed()return self._compact==true end function aa:
Popup(aj)return h:Popup(aj)end do local function startLoop(aj,ak,al,am,an)local
ao={Running=true}function ao:Stop()ao.Running=false end ao.Disconnect=ao.Stop if
type(al)~='function'then ao.Running=false return ao end table.insert(ak,ao)task.
spawn(function()local ap=0 while ao.Running and not aj._destroyed do local aq,ar
=xpcall(al,captureError)if not aq then ap+=1 ao.Errors=ap if ap==1 or ap%100==0
then reportError(an or'a loop',ar)end end if not ao.Running or aj._destroyed
then break end local as=am if type(as)=='function'then local at,au=pcall(as)as=
at and au or 0 end as=tonumber(as)or 0 if as>0 then task.wait(as)else task.wait(
)end end ao.Running=false local aq=table.find(ak,ao)if aq then table.remove(ak,
aq)end end)return ao end function aa:Loop(aj,ak,al)if type(aj)~='function'then
log('Loop needs a function, but got a '..typeof(aj)..'.')end return startLoop(
self,self._loops,aj,ak,al and('loop "'..tostring(al)..'"')or nil)end function aa
:Connect(aj,ak)assert(aj and type(ak)=='function',i.LOG_PREFIX..
'Connect needs a signal and a function')local al=aj:Connect(function(...)if not
self._destroyed then runProtected('a connected event',ak,...)end end)table.
insert(self._connections,al)return al end function aa:Spawn(aj,...)local ak=task
.spawn(runProtected,'a spawned task',aj,...)self:OnDestroy(function()if
coroutine.status(ak)~='dead'then pcall(task.cancel,ak)end end)return ak end aa.
OnUnload=aa.OnDestroy local aj={_destroyed=false}local ak={}function h:Loop(al,
am)local an=h.Windows[#h.Windows]if an then return an:Loop(al,am)end local ao=
startLoop(aj,ak,al,am)table.insert(h._cleanup,function()ao:Stop()end)return ao
end function h:Connect(al,am)local an=h.Windows[#h.Windows]if an then return an:
Connect(al,am)end local ao=al:Connect(function(...)safeCall(am,...)end)table.
insert(h._cleanup,function()ao:Disconnect()end)return ao end function h:OnUnload
(al)if type(al)=='function'then table.insert(h._cleanup,al)end end function h:
GetValues()local al={}for am,an in pairs(h.Flags)do if type(an.Get)=='function'
then local ao,ap=pcall(an.Get,an)if ao then al[am]=ap end end end return al end
function h:SetValues(al)if type(al)~='table'then return end for am,an in pairs(
al)do h:SetValue(am,an)end end end do local function isTruthy(aj)if type(aj)==
'table'then return next(aj)~=nil elseif type(aj)=='string'then return aj~=''
elseif type(aj)=='number'then return aj~=0 end return aj~=nil and aj~=false end
local function matches(aj,ak)if ak==nil then return isTruthy(aj)end if type(ak)
=='table'then for al,am in ipairs(ak)do if matches(aj,am)then return true end
end return false end if type(aj)=='table'then return table.find(aj,ak)~=nil end
if typeof(aj)=='EnumItem'and type(ak)=='string'then return aj.Name==ak end
return aj==ak end local function flagValue(aj,ak)local al=aj.Flags[ak]or h.Flags
[ak]if al and type(al.Get)=='function'then local am,an=pcall(al.Get,al)if am
then return an end elseif al==nil then aj._missingDependencies=aj.
_missingDependencies or{}if not aj._missingDependencies[ak]then aj.
_missingDependencies[ak]=true task.delay(3,function()if not aj._destroyed and aj
.Flags[ak]==nil and h.Flags[ak]==nil then log((
[[DependsOn uses the Flag "%s", but no element has that Flag. Check the spelling.]]
):format(tostring(ak)))end end)end end return nil end local function evaluate(aj
,ak)if type(ak)=='function'then local al,am=pcall(ak)return al and am and true
or false elseif type(ak)=='string'then return isTruthy(flagValue(aj,ak))elseif
type(ak)=='table'then if ak.Flag~=nil then local al=matches(flagValue(aj,ak.Flag
),ak.Value)if ak.Not then al=not al end return al end for al,am in ipairs(ak)do
if not evaluate(aj,am)then return false end end end return true end function aa:
_queueDependencies()if self._dependencyQueued or self._destroyed or#self.
_dependents==0 then return end self._dependencyQueued=true task.defer(function()
self._dependencyQueued=false if not self._destroyed then self:
_refreshDependencies()end end)end function aa:_refreshDependencies()for aj,ak in
ipairs(table.clone(self._dependents))do if not ak._destroyed and type(ak.
SetVisible)=='function'then local al=evaluate(self,ak._dependsOn)if ak.
_dependencyShown~=al then ak._dependencyShown=al ak:SetVisible(al)end end end
end end function K:Clear()local aj=self.Window if not aj or not self.List then
return 0 end local ak={}for al,am in ipairs(aj._elements)do local an=am._frame
if not am._destroyed and am._type~='KeyInfo'and typeof(an)=='Instance'and an:
IsDescendantOf(self.List)then table.insert(ak,am)end end for al,am in ipairs(ak)
do am:Destroy()end return#ak end i.BUTTON_ROW_STYLES={Primary='Accent',Danger=
'Error'}function K:ButtonRow(aj)local ak=type(aj)=='table'and aj or{}local al=ak
.Buttons if type(al)~='table'then al={}for am,an in ipairs(ak)do table.insert(al
,an)end end local am=math.max(#al,1)local an=8 local ao=create('Frame',{Size=
UDim2.new(1,0,0,i.ROW_HEIGHT),BackgroundTransparency=1,LayoutOrder=self:
_nextOrder(),Parent=self.List})ao:SetAttribute(i.ATTR_NO_DRAG,true)create(
'UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.
SortOrder.LayoutOrder,Padding=UDim.new(0,an),Parent=ao})local ap={Buttons={}}for
aq,ar in ipairs(al)do if type(ar)=='string'then ar={Name=ar}end local as=ar.Name
or ar.Title or('Button '..aq)local at=i.BUTTON_ROW_STYLES[ar.Style]local au=
create('TextButton',{Name='Button'..aq,Size=UDim2.new(1/am,-an*(am-1)/am,1,0),
BackgroundColor3=at and u[at]or u.Surface2,BackgroundTransparency=at and 0.12 or
0,BorderSizePixel=0,Text='',AutoButtonColor=false,ClipsDescendants=true,
LayoutOrder=aq,Parent=ao})au:SetAttribute(i.ATTR_NO_DRAG,true)addCorner(au)local
av=addStroke(au,at and u[at]or u.Stroke,1)if at then av.Transparency=0.4 au.
MouseEnter:Connect(function()if x then return end tween(au,{
BackgroundTransparency=0},0.12)tween(av,{Transparency=0},0.12)end)au.MouseLeave:
Connect(function()tween(au,{BackgroundTransparency=0.12},0.25)tween(av,{
Transparency=0.4},0.25)end)else bindHoverStroke(au,av)end i.bindPress(au)i.buttonFx(au) local aw=create(
'Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size
=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,
Parent=au})create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,
VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.
LayoutOrder,Padding=UDim.new(0,6),Parent=aw})local ax=at and u.AccentDark or u.
Text if ar.Icon then local ay=createIcon(aw,ar.Icon,at and u.AccentDark or u.
Accent,UDim2.new())ay.AnchorPoint=Vector2.zero ay.LayoutOrder=1 i.hoverIcon(au,ay,'wiggle')end local ay=
createLabel({Name='Title',Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.
AutomaticSize.X,Text=tostring(as),TextSize=13,TextColor3=ax,TextXAlignment=Enum.
TextXAlignment.Center,TextTruncate=Enum.TextTruncate.None,LayoutOrder=2,Parent=
aw})local function fitLabel()local az=au.AbsoluteSize.X-20-(ar.Icon and 22 or 0)
if az>0 and ay.TextBounds.X>az then ay.AutomaticSize=Enum.AutomaticSize.None ay.
Size=UDim2.new(0,az,1,0)ay.TextTruncate=Enum.TextTruncate.AtEnd else ay.
AutomaticSize=Enum.AutomaticSize.X ay.Size=UDim2.new(0,0,1,0)ay.TextTruncate=
Enum.TextTruncate.None end end au:GetPropertyChangedSignal('AbsoluteSize'):
Connect(fitLabel)task.defer(fitLabel)au.MouseButton1Click:Connect(function()if
ap.Locked then return end ripple(au,at and u.AccentDark or u.Accent)i.burst(au,at and u.AccentDark or u.Accent,10,true)i.ring(au,at and u.AccentDark or u.Accent)
runProtected(('Button "%s"'):format(tostring(as)),ar.Callback)end)ap.Buttons[aq]
={Frame=au,SetText=function(az,aA)setTranslated(ay,'Text',tostring(aA))fitLabel(
)end,SetCallback=function(az,aA)ar.Callback=aA end}end function ap:GetButton(aq)
return ap.Buttons[aq]end function ap:SetButtonText(aq,ar)local as=ap.Buttons[aq]
if as then as:SetText(ar)end end return registerElement(self,{Name=ak.Name,
DependsOn=ak.DependsOn,Tooltip=ak.Tooltip,Locked=ak.Locked,LockedReason=ak.
LockedReason},ap,ao,'ButtonRow')end K.Buttons=K.ButtonRow function K:TextArea(aj
)local ak=normalizeOptions(aj,{Title='Name',Description='Desc',PlaceholderText=
'Placeholder',CurrentValue='Default',Value='Default'})local al=math.max(
tonumber(ak.Height)or 84,40)local am=math.max(tonumber(ak.MaxHeight)or 220,al)
local an=tonumber(ak.MaxLength)local ao=create('Frame',{Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=u.Surface2,BorderSizePixel=0
,LayoutOrder=self:_nextOrder(),Parent=self.List})ao:SetAttribute(i.ATTR_NO_DRAG,
true)local ap=styleCard(ao)addPadding(ao,14,14,11,12)create('UIListLayout',{
SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,6),Parent=ao})
createLabel({Name='Title',Size=UDim2.new(1,0,0,14),Text=ak.Name or'Text',
LayoutOrder=1,Parent=ao})if ak.Desc then createLabel({Name='Desc',Size=UDim2.
new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Text=tostring(ak.Desc),TextSize=
12,FontFace=w.Regular,TextColor3=u.Muted,TextWrapped=true,TextTruncate=Enum.
TextTruncate.None,LayoutOrder=2,Parent=ao})end local aq=create('ScrollingFrame',
{Size=UDim2.new(1,0,0,al),BackgroundColor3=u.Surface,BorderSizePixel=0,
CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,
ScrollBarThickness=3,ScrollBarImageColor3=u.Muted,ScrollingDirection=Enum.
ScrollingDirection.Y,LayoutOrder=3,Parent=ao})addCorner(aq,UDim.new(0,6))local
ar=addStroke(aq)addPadding(aq,8,8,6,6)local function clampLength(as)as=tostring(
as or'')if an and#as>an then return as:sub(1,an)end return as end local as=
create('TextBox',{Size=UDim2.new(1,0,0,al-12),AutomaticSize=Enum.AutomaticSize.Y
,BackgroundTransparency=1,Text='',PlaceholderText=tostring(ak.Placeholder or''),
PlaceholderColor3=u.Muted,TextColor3=u.Text,TextSize=13,FontFace=ak.Monospace
and i.MONO_FONT or w.Regular,TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,MultiLine=true,
ClearTextOnFocus=false,Parent=aq})as.Text=clampLength(ak.Default)local function 
fitBox()local at=as.TextBounds.Y+14 aq.Size=UDim2.new(1,0,0,math.clamp(at,al,am)
)end as:GetPropertyChangedSignal('Text'):Connect(function()local at=clampLength(
as.Text)if at~=as.Text then as.Text=at return end if as:IsFocused()then
safeCall(ak.OnChanged,as.Text)if(tonumber(as.CursorPosition)or-1)>=#as.Text then
task.defer(function()aq.CanvasPosition=Vector2.new(0,math.max(aq.
AbsoluteCanvasSize.Y-aq.AbsoluteWindowSize.Y,0))end)end end end)as:
GetPropertyChangedSignal('TextBounds'):Connect(fitBox)task.defer(fitBox)as.
Focused:Connect(function()tween(ar,{Color=u.StrokeHover},0.15)end)as.FocusLost:
Connect(function()tween(ar,{Color=u.Stroke},0.15)safeCall(ak.Callback,as.Text)
end)local at={}function at:Set(au,av)as.Text=clampLength(au)flashStroke(ap)if
not av then safeCall(ak.Callback,as.Text)end end function at:Get()return as.Text
end function at:SetPlaceholder(au)as.PlaceholderText=tostring(au)end function at
:Focus()as:CaptureFocus()end function at:Clear()at:Set('')end return
registerElement(self,ak,at,ao,'TextArea')end do local aj={}h.Utils=aj function
aj.GetCharacter(ak)ak=ak or g return ak and ak.Character or nil end function aj.
GetHumanoid(ak)local al=aj.GetCharacter(ak)return al and al:
FindFirstChildOfClass('Humanoid')or nil end function aj.GetRoot(ak)local al=aj.
GetCharacter(ak)if not al then return nil end return al:FindFirstChild(
'HumanoidRootPart')or al.PrimaryPart end function aj.IsAlive(ak)local al=aj.
GetHumanoid(ak)return al~=nil and al.Health>0 end function aj.GetPlayers(ak)
local al={}for am,an in ipairs(f:GetPlayers())do if not(ak and an==g)then table.
insert(al,an)end end return al end function aj.GetPlayer(ak)if typeof(ak)==
'Instance'then return ak end ak=string.lower(tostring(ak or''))if ak==''then
return nil end local al for am,an in ipairs(f:GetPlayers())do local ao,ap=string
.lower(an.Name),string.lower(an.DisplayName or an.Name)if ao==ak or ap==ak then
return an end if not al and(ao:sub(1,#ak)==ak or ap:sub(1,#ak)==ak)then al=an
end end return al end function aj.GetClosestPlayer(ak)ak=type(ak)=='table'and ak
or{}local al=aj.GetRoot()if not al then return nil end local am,an=nil,tonumber(
ak.MaxDistance)or math.huge for ao,ap in ipairs(f:GetPlayers())do local aq=ap~=g
and not(ak.TeamCheck and ap.Team~=nil and ap.Team==g.Team)and(ak.AliveCheck==
false or aj.IsAlive(ap))if aq then local ar=aj.GetRoot(ap)if ar then local as=(
ar.Position-al.Position).Magnitude if as<an then am,an=ap,as end end end end
return am,am and an or nil end function aj.Teleport(ak,al)local am=aj.GetRoot()
if not am then return false end local an if typeof(ak)=='CFrame'then an=ak
elseif typeof(ak)=='Vector3'then an=CFrame.new(ak)elseif typeof(ak)=='Instance'
then if ak:IsA('Player')then local ao=aj.GetRoot(ak)an=ao and ao.CFrame elseif
ak:IsA('BasePart')then an=ak.CFrame elseif ak:IsA('Model')then an=ak:GetPivot()
end end if not an then return false end if typeof(al)=='Vector3'then an*=CFrame.
new(al)elseif typeof(al)=='CFrame'then an*=al end local ao=am.Parent local ap=
pcall(function()if ao and ao:IsA('Model')then ao:PivotTo(an)else am.CFrame=an
end end)return ap end function aj.Rejoin()local ak=game:GetService(
'TeleportService')if#f:GetPlayers()<=1 then return pcall(ak.Teleport,ak,game.
PlaceId,g)end return pcall(ak.TeleportToPlaceInstance,ak,game.PlaceId,game.JobId
,g)end function aj.ServerHop(ak)ak=type(ak)=='table'and ak or{}local al=ak.
Lowest==true local am,an=pcall(function()local am=(
[[https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100&excludeFullGames=true]]
):format(game.PlaceId,al and'Asc'or'Desc')return e:JSONDecode(game:HttpGet(am)).
data end)if not am or type(an)~='table'then return false,
'could not load the server list'end local ao={}for ap,aq in ipairs(an)do if
type(aq)=='table'and aq.id~=game.JobId then local ar,as=tonumber(aq.playing),
tonumber(aq.maxPlayers)if ar and as and ar<as then table.insert(ao,aq.id)end end
end if#ao==0 then return false,'no other servers found'end local ap=game:
GetService('TeleportService')local aq=al and ao[1]or ao[math.random(#ao)]return
pcall(ap.TeleportToPlaceInstance,ap,game.PlaceId,aq,g)end local ak function aj.
AntiAFK(al)if al==false then if ak then ak:Disconnect()ak=nil end return false
end if ak then return true end local am,an=pcall(function()local am=game:
GetService('VirtualUser')return g.Idled:Connect(function()pcall(function()am:
CaptureController()am:ClickButton2(Vector2.zero)end)end)end)if not am or not an
then return false end ak=an table.insert(h._cleanup,function()aj.AntiAFK(false)
end)return true end function aj.GetExecutor()return getExecutorName()end
function aj.FormatNumber(al,am)al=tonumber(al)or 0 local an={'','K','M','B','T',
'Qd','Qn'}local ao,ap=1,math.abs(al)while ap>=1000 and ao<#an do ap/=1000 ao+=1
end local aq=string.format('%.'..math.clamp(tonumber(am)or 1,0,4)..'f',ap)if aq:
find('%.')then aq=aq:gsub('0+$',''):gsub('%.$','')end return(al<0 and'-'or'')..
aq..an[ao]end function aj.FormatTime(al)al=math.max(math.floor(tonumber(al)or 0)
,0)local am,an,ao=al//3600,(al%3600)//60,al%60 if am>0 then return string.
format('%d:%02d:%02d',am,an,ao)end return string.format('%d:%02d',an,ao)end h.
GetExecutor=function()return getExecutorName()end end K.CreateButtonRow=K.
ButtonRow K.CreateTextArea=K.TextArea K.CreateStat=K.Stat K.CreateImage=K.Image
K.CreateCode=K.Code K.CreateSpace=K.Space table.insert(h._themeListeners,
function()for aj in pairs(ai)do if not aj._destroyed then aj:_rerender()end end
end)do function h:OnError(aj)if type(aj)~='function'then return{Disconnect=
function()end}end table.insert(h._errorListeners,aj)return{Disconnect=function()
local ak=table.find(h._errorListeners,aj)if ak then table.remove(h.
_errorListeners,ak)end end}end function h:GetErrors()return table.clone(h.Errors
)end function h:ClearErrors()table.clear(h.Errors)end function h:
SetErrorNotifications(aj)h.ErrorNotifications=aj~=false end function h:Try(aj,ak
,...)if type(aj)=='function'then return runProtected('your code',aj,ak,...)end
return runProtected(tostring(aj),ak,...)end function h:ReportError(aj,ak)return
reportError(tostring(aj or'your code'),{Error=ak,Traceback=debug.traceback(nil,2
)or''})end local aj=h.Utils function aj.WaitForCharacter(ak)local al=os.clock()+
(tonumber(ak)or 10)repeat local am=g and g.Character if am and am:
FindFirstChildOfClass('Humanoid')and(am:FindFirstChild('HumanoidRootPart')or am.
PrimaryPart)then return am end task.wait(0.1)until os.clock()>al return nil end
function aj.OnCharacter(ak)if type(ak)~='function'or not g then return{
Disconnect=function()end}end local al local am=pcall(function()al=g.
CharacterAdded:Connect(function(am)runProtected('a character callback',ak,am)end
)end)if g.Character then task.spawn(runProtected,'a character callback',ak,g.
Character)end local an={Disconnect=function()if al then al:Disconnect()al=nil
end end}if am then table.insert(h._cleanup,an.Disconnect)end return an end local 
function dataPath(ak)local al=tostring(ak or'data'):gsub('[^%w%-_ ]','')if al==
''then al='data'end return'KodUI/data/'..al..'.json'end function aj.SaveData
(ak,al)if type(writefile)~='function'then return false,
"your executor can't write files"end local am,an=pcall(function()if type(
isfolder)=='function'and type(makefolder)=='function'then if not isfolder(
'KodUI')then makefolder('KodUI')end if not isfolder('KodUI/data')
then makefolder('KodUI/data')end end writefile(dataPath(ak),e:JSONEncode(al)
)end)if not am then log('SaveData failed: '..tostring(an))end return am,not am
and tostring(an)or nil end function aj.LoadData(ak,al)if type(readfile)~=
'function'then return al end local am=dataPath(ak)if type(isfile)=='function'and
not isfile(am)then am=am:gsub('^KodUI/','NeoxHub/')if not isfile(am)then
return al end end local an,ao=pcall(function()return e:JSONDecode(readfile(am))
end)if not an then log('LoadData could not read '..tostring(ak)..
', using the default instead')return al end return ao end function aj.Debounce(
ak,al)local am=false al=tonumber(al)or 0.5 return function(...)if am then return
end am=true task.delay(al,function()am=false end)return ak(...)end end function
K:SetBadge(ak)if ak==nil or ak==false or ak==''or ak==0 then self._badgeText=nil
else self._badgeText=tostring(ak)end if not self._badge and self._badgeText then
local al=create('Frame',{Name='Badge',AnchorPoint=Vector2.new(1,0.5),Position=
UDim2.new(1,-8,0.5,0),Size=UDim2.fromOffset(0,16),AutomaticSize=Enum.
AutomaticSize.X,BackgroundColor3=u.Accent,BackgroundTransparency=0.82,
BorderSizePixel=0,ZIndex=2,Parent=self._button})addCorner(al,UDim.new(1,0))
addPadding(al,6,6)self._badgeLabel=createLabel({Size=UDim2.new(0,0,1,0),
AutomaticSize=Enum.AutomaticSize.X,Text='',TextSize=10,FontFace=w.Bold,
TextColor3=u.Accent,TextTruncate=Enum.TextTruncate.None,ZIndex=2,Parent=al})self
._badge=al al:GetPropertyChangedSignal('AbsoluteSize'):Connect(function()self:
_fitBadge()end)end if self._badge then if self._badgeText then self._badgeLabel.
Text=self._badgeText end self._badge.Visible=self._badgeText~=nil and not self.
Window._compact self:_fitBadge()end return self end function K:GetBadge()return
self._badgeText end function K:_fitBadge()local ak=self._label if not ak then
return end local al=0 if self._badge and self._badge.Visible then local am=self.
Window.Scale and self.Window.Scale.Scale or 1 al=self._badge.AbsoluteSize.X/math
.max(am,0.01)+6 end ak.Size=UDim2.new(1,-(self._labelX+8+al),1,0)end function K:
AccentPicker(ak)local al=normalizeOptions(ak,{Title='Name',Description='Desc'})
local am=al.Callback return self:ColorPicker({Name=al.Name or'Accent colour',
Desc=al.Desc,Default=al.Default or u.Accent,Flag=al.Flag,Callback=function(an)h:
SetAccent(an)safeCall(am,an)end})end K.CreateAccentPicker=K.AccentPicker local
ak={'TopRight','BottomRight','TopLeft','BottomLeft','Top','Bottom'}function aa:
GetNotificationHistory()local al={}for am,an in ipairs(self._notifyHistory or{})
do al[am]=table.clone(an)end return al end function aa:ClearNotificationHistory(
)self._notifyHistory={}end function aa:ShowNotificationHistory(al)al=math.clamp(
tonumber(al)or 8,1,50)local am={}for an,ao in ipairs(self._notifyHistory or{})do
if an>al then break end local ap=os.date('%H:%M',ao.Time)..'  '..ao.Title if ao.
Content~=''then ap..=': '..ao.Content end table.insert(am,ap)end return self:
Dialog({Title='Recent notifications',Content=#am>0 and table.concat(am,'\n')or
'No notifications yet.',Buttons={{Title='Clear',Callback=function()self:
ClearNotificationHistory()end},{Title='Close',Variant='Primary'}}})end function K:Settings(al)
 local am=normalizeOptions(al,{})
 local an=tostring(am.FlagPrefix or'KodUI')
 local ao=self
 local ap=self.Window
 local aq=type(am.Titles)=='table'and am.Titles or{}
 local grouped=am.SubTabs~=false
 local pA,pE,pI,pD
 if grouped then
  pA,pE,pI,pD=ao:SubTabs({Tabs={aq.Appearance or'Appearance',aq.Effects or'Effects',aq.Interface or'Interface',aq.Data or'Data'}})
 else
  pA,pE,pI,pD=ao,ao,ao,ao
 end
 local function box(page,name,icon)
  if grouped then return page:Box({Name=name,Icon=icon})end
  page:Section(name)
  return page
 end
 if am.Interface~=false then
  -- Appearance
  if am.Accent~=false then
   local b=box(pA,'Colors','palette')
   if am.Accent~=false then b:AccentPicker({Flag=an..'Accent'})end
  end
  if am.Effects~=false then
   local b=box(pA,'Background','image')
   b:Toggle({Name='Background image',Desc='Tinted with your theme color',Default=h.BackdropEnabled~=false,Flag=an..'Backdrop',Callback=function(v)h:SetBackdropEnabled(v)end})
   b:Toggle({Name='Background effects',Desc='Glow, shine and particles on the image',Default=h.BackdropFx~=false,Flag=an..'BackdropFx',Callback=function(v)h:SetBackdropFx(v)end})
   b:Dropdown({Name='Background fit',Options={'Fill','Corner'},Default=h.BackdropMode=='cover'and'Fill'or'Corner',Flag=an..'BackdropMode',Callback=function(v)h:SetBackdropMode((v=='Fill'or v=='Fill (crop)')and'cover'or'auto')end})
   b:Toggle({Name='Color glow',Desc='Soft gradients and light sweep',Default=h.Washes~=false,Flag=an..'Washes',Callback=function(v)h:SetWashes(v)end})
   b:Toggle({Name='Extra glow effects',Desc='Aurora, sparkles and glow on the sidebar',Default=h.KodFx~=false,Flag=an..'KodFx',Callback=function(v)h:SetKodFx(v)end})
   b:Slider({Name='Background opacity',Min=0,Max=100,Step=5,Suffix='%',Default=math.floor((1-(h.BackdropTransparency or 0.55))*100+0.5),Flag=an..'BackdropOpacity',Callback=function(v)h:SetBackdrop(nil,1-v/100)end})
   b:Slider({Name='Panel transparency',Min=0,Max=70,Step=5,Suffix='%',Default=math.floor((h.CardAlpha or 0)*100+0.5),Flag=an..'CardAlpha',Callback=function(v)h:SetCardAlpha(v/100)end})
  end
  if am.Scale~=false then
   local b=box(pA,'Size','scaling')
   b:Slider({Name='Interface size',Min=50,Max=150,Step=5,Suffix='%',Default=math.floor(ap:GetScale()*100+0.5),Flag=an..'Scale',OnRelease=true,Callback=function(ar)ap:SetScale(ar/100)end})
  end
  -- Effects
  if am.Effects~=false then
   local b=box(pE,'Motion','sparkles')
   b:Toggle({Name='Animations',Default=h.Animations,Flag=an..'Animations',Callback=function(v)h:SetAnimations(v)end})
   b:Toggle({Name='Particles',Default=h.Particles,Flag=an..'Particles',Callback=function(v)h:SetParticles(v)end})
   b:Toggle({Name='Click ripples',Desc='Ring where you click',Default=h.ClickFx~=false,Flag=an..'ClickFx',Callback=function(v)h.ClickFx=v end})
   b:Toggle({Name='Card spotlight',Desc='Glow follows your cursor',Default=h.CardSpot~=false,Flag=an..'CardSpot',Callback=function(v)h.CardSpot=v end})
   b:Slider({Name='Animation speed',Min=40,Max=250,Step=10,Suffix='%',Default=math.floor((h.AnimSpeed or 1)*100+0.5),Flag=an..'AnimSpeed',Callback=function(v)h:SetAnimSpeed(v/100)end})
   b:Toggle({Name='Cursor trail',Desc='Fading dots follow your pointer (PC)',Default=h.CursorTrail==true,Flag=an..'CursorTrail',Callback=function(v)h:SetCursorTrail(v)end})
   b:Toggle({Name='Performance mode',Desc='Turns off heavy effects for low-end devices',Default=h.Performance==true,Flag=an..'Performance',Callback=function(v)h:SetPerformance(v)end})
   b:Toggle({Name='Auto performance',Desc='Enable it automatically when FPS is low',Default=h.AutoPerformance~=false,Flag=an..'AutoPerf',Callback=function(v)h:SetAutoPerformance(v)end})
   local c=box(pE,'Sound','volume-2')
   c:Toggle({Name='Sounds',Default=h.SoundsEnabled,Flag=an..'Sounds',Callback=function(v)h:SetSounds(v)end})
   c:Slider({Name='Sound volume',Min=0,Max=100,Step=5,Suffix='%',Default=math.floor((h.SoundVolume or 1)*100+0.5),Flag=an..'SoundVolume',Callback=function(v)h:SetSoundVolume(v/100)end})
  end
  -- Interface
  if(am.Keybind~=false and not x)or am.Notifications~=false then
   local b=box(pI,'Controls','keyboard')
   if am.Keybind~=false and not x then b:Keybind({Name='Show / hide key',Default=ap.Keybind and ap.Keybind.Name or'RightControl',Flag=an..'ToggleKey',OnChanged=function(ar)if ar then ap:SetKeybind(ar)end end})end
   if am.Notifications~=false then b:Dropdown({Name='Notification position',Options=ak,Default=ap._notifyHost and ap._notifyHost.Position or ak[1],Flag=an..'NotifyPosition',Callback=function(ar)if type(ar)=='string'then ap:SetNotificationPosition(ar)end end})end
  end
  if am.Sidebar~=false or am.Anonymous~=false or am.History~=false then
   local b=box(pI,'Window','layout-dashboard')
   if am.Sidebar~=false then b:Toggle({Name='Compact sidebar',Default=ap:IsSidebarCollapsed(),Flag=an..'CompactSidebar',Callback=function(ar)ap:SetSidebarCollapsed(ar)end})end
   if am.Anonymous~=false then b:Toggle({Name='Hide my name and avatar',Default=false,Flag=an..'Anonymous',Callback=function(ar)ap:SetAnonymous(ar)end})end
   if am.History~=false then b:Button({Name='Recent notifications',Callback=function()ap:ShowNotificationHistory()end})end
  end
  if am.Floating~=false then
   local b=box(pI,'Intro and effects','sparkles')
   b:Toggle({Name='Intro light effects',Desc='Beams, particles and sweep on the loader and notices',Default=h.IntroFx~=false,Flag=an..'IntroFx',Callback=function(v)h.IntroFx=v end})
   b:Toggle({Name='Typing text effects',Desc='Typewriter and letter-by-letter animations',Default=h.TypeFx~=false,Flag=an..'TypeFx',Callback=function(v)h.TypeFx=v end})
   b:Toggle({Name='Discord notice on start',Desc='Show the Discord invite after loading',Default=h.DiscordNotice~=false,Flag=an..'DiscordNotice',Callback=function(v)h.DiscordNotice=v end})
   b:Button({Name='Replay intro',Desc='Shows the loader again',Callback=function()pcall(function()h:ShowLoader()end)end})
   b:Button({Name='Creator info',Desc='Opens the KOD HUB creator card',Callback=function()local wn=h.Windows[#h.Windows]if wn then pcall(i.hubInfo,wn)end end})
   b=box(pI,'Quality and tones','palette')
   b:Dropdown({Name='Quality preset',Desc='Low = lightest, Ultra = every effect',Options={'Low','Balanced','High','Ultra'},Default=h.Quality or'High',Flag=an..'Quality',Callback=function(v)if type(v)=='string'then h:SetQuality(v)end end})
   b:Dropdown({Name='Accent tone',Desc='Quick color presets for the whole interface',Options=h.AccentOrder,Default='Violet',Flag=an..'AccentPreset',Callback=function(v)local c=type(v)=='string'and h.AccentPresets[v]if c then h:SetAccent(c)end end})
   b:Slider({Name='FPS widget size',Min=70,Max=160,Step=10,Suffix='%',Default=math.floor((h.StatsScale or 1)*100+0.5),Flag=an..'StatsScale',OnRelease=true,Callback=function(v)h:SetStatsStyle(v/100,nil)end})
   b:Slider({Name='FPS widget opacity',Min=40,Max=100,Step=5,Suffix='%',Default=math.floor((h.StatsOpacity or 0.9)*100+0.5),Flag=an..'StatsOpacity',Callback=function(v)h:SetStatsStyle(nil,v/100)end})
   b=box(pI,'Extras','star')
   b:Toggle({Name='Welcome message',Desc='Greets you when the interface opens',Default=h.WelcomeToast~=false,Flag=an..'WelcomeToast',Callback=function(v)h.WelcomeToast=v end})
   b:Toggle({Name='Low FPS alert',Desc='Suggests Performance mode when the game stays laggy',Default=h.LagAlert~=false,Flag=an..'LagAlert',Callback=function(v)h.LagAlert=v end})
   b:Button({Name='Hide everything',Desc='Panic button: hides all KodUI screens. PC: press End to bring it back. Mobile: returns by itself after 8 seconds',Callback=function()h:Panic(true,x and 8 or nil)end})
   b=box(pI,'FPS and ping','activity')
   b:Toggle({Name='FPS / ping widget',Desc='Movable live graph. Tap it to shrink or expand',Default=h.StatsWidget~=false,Flag=an..'StatsWidget',Callback=function(v)h:SetStatsWidget(v)end})
   b:Button({Name='Reset widget position',Desc='Moves the FPS / ping panel back to the top-left corner',Callback=function()h:ResetStatsWidget()end})
   b=box(pI,'Floating buttons','pin')
   b:Toggle({Name='Lock position',Desc='Stop dragging the floating buttons',Default=ap._floatLocked==true,Flag=an..'FloatLock',Callback=function(v)ap:SetFloatingLocked(v)end})
   b:Slider({Name='Floating button size',Min=60,Max=160,Step=10,Suffix='%',Default=math.floor((ap._floatScale or 1)*100+0.5),Flag=an..'FloatScale',OnRelease=true,Callback=function(v)ap:SetFloatingScale(v/100)end})
   b:Toggle({Name='Show floating buttons',Default=not ap._floatHidden,Flag=an..'FloatShow',Callback=function(v)ap:SetFloatingVisible(v)end})
   b:ButtonRow({{Name='Reset positions',Icon='rotate-ccw',Callback=function()ap:ResetFloatingPositions()ap:Notify({Title='Floating buttons',Content='Positions reset.',Duration=2.5})end},{Name='Unpin all',Icon='pin-off',Callback=function()local n=ap:ClearFloating()ap:Notify({Title='Floating buttons',Content=n..' button(s) removed.',Duration=2.5})end}})
  end
 end
 -- Data
 if am.Configs~=false then pD:ConfigManager({Name=aq.Configs or'Configs'})end
 if am.Server~=false then
  local b=box(pD,'Server','server')
  b:ButtonRow({{Name='Rejoin',Icon='refresh-cw',Callback=function()h.Utils.Rejoin()end},{Name='Server hop',Icon='shuffle',Callback=function()h.Utils.ServerHop()end}})
 end
 if am.Reset~=false or am.Unload~=false then
  local b=box(pD,'Script','terminal')
  if am.Reset~=false then b:Button({Name='Reset appearance',Callback=function()pcall(function()h:SetAnimations(true)h:SetParticles(true)h:SetBackdropEnabled(true)h:SetSounds(true)h:SetSoundVolume(1)h:SetTheme('Default')ap:SetScale(1)end)ap:Notify({Title='Settings',Content='Appearance reset to defaults.',Duration=3})end})end
  if am.Unload~=false then b:Button({Name='Unload '..tostring(ap._titleLabel and ap._titleLabel.Text or i.LIB_NAME),Style='Danger',Confirm='Click again to unload',Callback=function()ap:Destroy()end})end
 end
 return ao
end
function aa:SettingsTab(al)local am=normalizeOptions(al,{Title='Name'})local an=
self:Tab({Name=am.Name or'Settings',Icon=am.Icon or'settings',Section=am.Section
,Badge=am.Badge})an:Settings(am)return an end local al={discord={'Discord',
'logo-discord'},youtube={'YouTube','logo-youtube'},instagram={'Instagram',
'logo-instagram'},tiktok={'TikTok','music-2'},twitter={'X','logo-x'},x={'X',
'logo-x'},github={'GitHub','logo-github'},twitch={'Twitch','logo-twitch'},
facebook={'Facebook','logo-facebook'},telegram={'Telegram','logo-telegram'},
reddit={'Reddit','logo-reddit'},whatsapp={'WhatsApp','logo-whatsapp'},pinterest=
{'Pinterest','logo-pinterest'},threads={'Threads','logo-threads'},linkedin={
'LinkedIn','linkedin'},roblox={'Roblox','gamepad-2'},kofi={'Ko-fi','coffee'},
patreon={'Patreon','heart-handshake'},paypal={'PayPal','wallet'},website={
'Website','globe'}}local am={['discord.gg']='discord',['discord.com']='discord',
['youtube.com']='youtube',['youtu.be']='youtube',['instagram.com']='instagram',[
'tiktok.com']='tiktok',['twitter.com']='twitter',['x.com']='x',['github.com']=
'github',['twitch.tv']='twitch',['facebook.com']='facebook',['fb.com']=
'facebook',['t.me']='telegram',['telegram.me']='telegram',['reddit.com']=
'reddit',['wa.me']='whatsapp',['whatsapp.com']='whatsapp',['pinterest.com']=
'pinterest',['threads.net']='threads',['linkedin.com']='linkedin',['roblox.com']
='roblox',['ko-fi.com']='kofi',['patreon.com']='patreon',['paypal.me']='paypal',
['paypal.com']='paypal'}local function detectSocial(an,ao,ap)local aq=type(an)==
'string'and an:lower():gsub('[%s%-_]','')or nil if aq and al[aq]then return aq
end aq=type(ao)=='string'and ao:lower():gsub('[%s%-_]','')or nil if aq and al[aq
]then return aq end if type(ap)=='string'then local ar=ap:lower():gsub('^%a+://'
,''):match('^[^/%?#:]+')or''while ar~=''do if am[ar]then return am[ar]end local
as=ar:find('%.')if not as then break end ar=ar:sub(as+1)end end return'website'
end local function normalizeSocials(an)local ao=an if type(ao)=='table'and type(
ao.Links)=='table'then ao=ao.Links end local ap={}if type(ao)~='table'then
return ap end local aq={}for ar,as in pairs(ao)do if type(ar)=='string'and type(
as)=='string'and al[ar:lower():gsub('[%s%-_]','')]then table.insert(aq,{Type=ar,
Link=as})end end table.sort(aq,function(ar,as)return ar.Type<as.Type end)for ar,
as in ipairs(ao)do if type(as)=='string'then as={Link=as}end if type(as)==
'table'then local at=as.Link or as.Url or as.URL or as[2]if type(at)=='string'
and at~=''then table.insert(aq,{Type=as.Type,Name=as.Name or as.Title or as[1],
Link=at,Icon=as.Icon})end end end for ar,as in ipairs(aq)do local at=al[
detectSocial(as.Type,as.Name,as.Link)]table.insert(ap,{Name=tostring(as.Name or
at[1]),Link=as.Link,Icon=as.Icon or at[2]})end return ap end local function 
formatAmount(an)local ao=tostring(math.floor(tonumber(an)or 0))local ap=ao:
reverse():gsub('(%d%d%d)','%1,'):reverse()return(ap:gsub('^,',''))end local 
function createInfoCard(an,ao,ap,aq,ar)local as=create('Frame',{Size=UDim2.new(1
,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=u.Surface2,
BorderSizePixel=0,LayoutOrder=ao,Parent=an})as:SetAttribute(i.ATTR_NO_DRAG,true)
styleCard(as)addPadding(as,14,14,12,14)create('UIListLayout',{SortOrder=Enum.
SortOrder.LayoutOrder,Padding=UDim.new(0,10),Parent=as})local at=create('Frame',
{Size=UDim2.new(1,0,0,20),BackgroundTransparency=1,LayoutOrder=1,Parent=as})
createIcon(at,aq,u.Accent,UDim2.new(0,0,0.5,0))local au=createLabel({Name=
'Title',Position=UDim2.fromOffset(24,0),Size=UDim2.new(1,-24,1,0),Text=ap,
TextSize=14,Parent=at})local av if ar and ar~=''then av=createLabel({Name='Text'
,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Text=ar,TextSize=12,
FontFace=w.Regular,TextColor3=u.Muted,TextWrapped=true,TextTruncate=Enum.
TextTruncate.None,LayoutOrder=2,Parent=as})end return as,au,av end local 
function createButtonGrid(an,ao,ap)local aq=math.max(1,math.min(ap,x and 2 or 3)
)local ar=create('Frame',{Name='Buttons',Size=UDim2.new(1,0,0,0),AutomaticSize=
Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=ao,Parent=an})create(
'UIGridLayout',{CellSize=UDim2.new(1/aq,-math.ceil(8*(aq-1)/aq),0,34),
CellPadding=UDim2.fromOffset(8,8),SortOrder=Enum.SortOrder.LayoutOrder,Parent=ar
})return ar end local function createGridButton(an,ao,ap,aq,ar,as,at)local au=
create('TextButton',{BackgroundColor3=as and u.Accent or u.Surface,
BackgroundTransparency=as and 0.1 or 0,BorderSizePixel=0,Text='',AutoButtonColor
=false,LayoutOrder=ao,Parent=an})au:SetAttribute(i.ATTR_NO_DRAG,true)addCorner(
au,UDim.new(0,8))local av=as and u.AccentDark or u.Text local aw=10 if aq then
createIcon(au,aq,as and u.AccentDark or u.Accent,UDim2.new(0,10,0.5,0))aw=32 end
local ax=0 if ar and ar~=''then local ay=createLabel({AnchorPoint=Vector2.new(1,
0.5),Position=UDim2.new(1,-10,0.5,0),Size=UDim2.fromOffset(0,16),AutomaticSize=
Enum.AutomaticSize.X,Text=ar,TextSize=11,FontFace=w.Bold,TextColor3=as and u.
AccentDark or u.Muted,TextTruncate=Enum.TextTruncate.None,Parent=au})ax=math.
max(28,#ar*7)ay.TextXAlignment=Enum.TextXAlignment.Right end createLabel({
Position=UDim2.fromOffset(aw,0),Size=UDim2.new(1,-(aw+10+(ax>0 and ax+6 or 0)),1
,0),Text=ap,TextSize=12,TextColor3=av,Parent=au})au.MouseEnter:Connect(function(
)if x then return end tween(au,{BackgroundTransparency=as and 0 or 0.35},0.12)
end)au.MouseLeave:Connect(function()tween(au,{BackgroundTransparency=as and 0.1
or 0},0.2)end)au.MouseButton1Click:Connect(at)return au end local function 
buildSocialsCard(an,ao,ap)local aq=type(ap)=='table'and ap or{}local ar=
normalizeSocials(ap)if#ar==0 then log(
[[Socials needs at least one link, like { YouTube = "https://youtube.com/@you" }]]
)return nil end local as,at=createInfoCard(an,ao,tostring(aq.Title or'Community'
),aq.Icon or'users-round',aq.Text)local au={Links=ar,Frame=as}local av local 
function render()if av then av:Destroy()end av=createButtonGrid(as,3,#au.Links)
for aw,ax in ipairs(au.Links)do createGridButton(av,aw,ax.Name,ax.Icon,nil,false
,function()h:Copy(ax.Link)safeCall(aq.OnClick,ax)end)end end render()function au
:SetLinks(aw)local ax=normalizeSocials(aw)if#ax==0 then log(
'SetLinks needs at least one link')return false end au.Links=ax render()return
true end function au:AddLink(aw,ax)local ay=normalizeSocials({type(aw)=='table'
and aw or{Name=ax,Link=aw}})if#ay==0 then return false end table.insert(au.Links
,ay[1])render()return true end function au:SetTitle(aw)at.Text=tostring(aw)end
return as,au end local an={{'paypal','wallet'},{'ko%-?fi','coffee'},{
'buymeacoffee','coffee'},{'coffee','coffee'},{'patreon','heart-handshake'},{
'stripe','credit-card'},{'card','credit-card'},{'bitcoin','logo-bitcoin'},{'btc'
,'logo-bitcoin'},{'ethereum','coins'},{'eth','coins'},{'usdt','coins'},{'tether'
,'coins'},{'litecoin','coins'},{'ltc','coins'},{'solana','coins'},{'crypto',
'coins'}}local function donationIcon(ao)if ao.Icon then return ao.Icon end local
ap=(tostring(ao.Name or'')..' '..tostring(ao.Network or'')..' '..tostring(ao.
Link or'')):lower()for aq,ar in ipairs(an)do if ap:find(ar[1])then return ar[2]
end end if ao.Address then return'wallet'end if ao.Link then return'hand-coins'
end return'heart'end local function amountText(ao,ap)if ao==nil or ao==''then
return nil end if type(ao)=='number'then local aq=math.floor(ao)local ar=aq==ao
and tostring(aq)or string.format('%.2f',ao)return tostring(ap or'$')..ar end
return tostring(ao)end local function normalizeDonations(ao)local ap=type(ao)==
'table'and ao or{}local aq={}for ar,as in ipairs(ap.Options or ap.Tiers or ap)do
if type(as)=='table'then local at={Name=tostring(as.Name or as.Title or'Donate')
,Amount=as.Amount or as.Price,Link=as.Link or as.Url or as.URL,Address=as.
Address or as.Wallet,Network=as.Network,Icon=as.Icon,Callback=as.Callback,
Primary=as.Primary==true}if as.Robux or as.AssetId or as.GamePassId then log((
[[donation option "%s": Robux donations aren't supported. Use Link (PayPal, Ko-fi...) or Address (crypto).]]
):format(at.Name))end if at.Link or at.Address or type(at.Callback)=='function'
then table.insert(aq,at)else log((
'donation option "%s" needs Link, Address or Callback'):format(at.Name))end end
end return ap,aq end function aa:_donate(ao,ap)ap=ap or{}if ao.Link or ao.
Address then local aq=h:Copy(ao.Link or ao.Address,true)if aq then local ar if
ao.Address then ar=(ao.Network and(tostring(ao.Network)..' address')or
'Wallet address')..' copied'else ar=ao.Name..' link copied'end self:Notify({
Title=ar,Content=tostring(ap.Thanks or(ao.Address and
'Paste it in your wallet app. Thanks for the support.'or
'Open it in your browser. Thanks for the support.')),Type='Success',Icon='heart'
,Duration=6})end end if type(ao.Callback)=='function'then runProtected((
'donation option "%s"'):format(ao.Name),ao.Callback,ao)end safeCall(ap.OnClick,
ao)end local function buildDonationCard(ao,ap,aq,ar)local as,at=
normalizeDonations(ar)if#at==0 then log(
[[Donations needs at least one option, like { Name = "PayPal", Link = "https://paypal.me/you" }]]
)return nil end local au,av,aw=createInfoCard(ap,aq,tostring(as.Title or
'Support the creator'),as.Icon or'heart',as.Text or
'Donations are optional and help keep the script updated.')local ax={Options=at,
Frame=au}local ay,az,aA,aB local aC=tostring(as.Currency or'$')function ax:
SetGoal(aD,aE,L)if type(aD)=='table'then aD,aE,L=aD.Current,aD.Target,aD.Label
end if aD==nil and aE==nil then if ay then ay.Visible=false end return true end
aE=tonumber(aE)or(ax._target)if not aE or aE<=0 then log(
'SetGoal needs a target above 0')return false end ax._target=aE aD=math.max(0,
tonumber(aD)or 0)if not ay then ay=create('Frame',{Name='Goal',Size=UDim2.new(1,
0,0,24),BackgroundTransparency=1,LayoutOrder=3,Parent=au})aB=createLabel({Size=
UDim2.new(0.45,-4,0,14),Text='Goal',TextSize=12,TextColor3=u.Text,Parent=ay})az=
createLabel({AnchorPoint=Vector2.new(1,0),Position=UDim2.fromScale(1,0),Size=
UDim2.new(0.55,0,0,14),Text='',TextSize=12,FontFace=w.Regular,TextColor3=u.Muted
,TextXAlignment=Enum.TextXAlignment.Right,Parent=ay})local M=create('Frame',{
Position=UDim2.fromOffset(0,19),Size=UDim2.new(1,0,0,5),BackgroundColor3=u.
Surface3,BorderSizePixel=0,Parent=ay})addCorner(M,UDim.new(1,0))aA=create(
'Frame',{Size=UDim2.fromScale(0,1),BackgroundColor3=u.Accent,BorderSizePixel=0,
Parent=M})addCorner(aA,UDim.new(1,0))end if L~=nil then aB.Text=tostring(L)end
ay.Visible=true az.Text=aC..formatAmount(aD)..' / '..aC..formatAmount(aE)aA.Size
=UDim2.fromScale(math.clamp(aD/aE,0,1),1)ax.Goal={Current=aD,Target=aE,Label=aB.
Text}return true end local aD=type(as.Goal)=='table'and as.Goal or nil if aD
then aC=tostring(aD.Prefix or aC)ax:SetGoal(aD.Current,aD.Target,aD.Label or
'Goal')end local aE local function render()if aE then aE:Destroy()end aE=
createButtonGrid(au,4,#ax.Options)for L,M in ipairs(ax.Options)do local N=
amountText(M.Amount,as.Currency)or(M.Address and'Copy'or nil)createGridButton(aE
,L,M.Name,donationIcon(M),N,M.Primary,function()ao:_donate(M,as)end)end end
render()function ax:SetOptions(L)local M,N=normalizeDonations({Options=L})if#N==
0 then log('SetOptions needs at least one donation option')return false end ax.
Options=N render()return true end function ax:AddOption(L)local M,N=
normalizeDonations({Options={L}})if#N==0 then return false end table.insert(ax.
Options,N[1])render()return true end function ax:SetTitle(L)av.Text=tostring(L)
end function ax:SetText(L)if aw then aw.Text=tostring(L)end end return au,ax end
function aa:_buildCommunity(ao)local ap=self._homeShown or function()return true
end local aq=self._homeOrderOf or function(aq,ar)return ar end local ar=self.
_socialsOptions if ar~=nil and ar~=false and ap('Socials')and not(type(ar)==
'table'and ar.ShowOnHome==false)then self._socialsCard,self.Socials=
buildSocialsCard(ao,aq('Socials',3),ar)end local as=self._donationOptions if as
~=nil and as~=false and ap('Donations')and not(type(as)=='table'and as.
ShowOnHome==false)then self._donationCard,self.Donations=buildDonationCard(self,
ao,aq('Donations',4),as)end end function aa:_setupDonations()local ao=self.
_donationOptions if type(ao)~='table'or ao.HeaderButton==false then return end
local ap,aq=normalizeDonations(ao)if#aq==0 then return end self._donationHeader=
self:HeaderButton({Icon=ao.Icon or'heart',Tooltip=tostring(ao.Title or
'Support the creator'),Callback=function()self:ShowDonations()end})end function
aa:ShowDonations()local ao=self._donationCard if ao and ao.Parent and self.Home
then if not self.Open then self:Toggle(true)end if self._showHomePage then self.
_showHomePage(1)end self:SelectTab(self.Home)task.defer(function()local ap=self.
Home.List if ao.Parent and ap then local aq=self.Scale and self.Scale.Scale or 1
local ar=(ao.AbsolutePosition.Y-ap.AbsolutePosition.Y)/math.max(aq,0.01)ap.
CanvasPosition=Vector2.new(0,math.max(0,ap.CanvasPosition.Y+ar-8))end end)return
true end local ap,aq=normalizeDonations(self._donationOptions)if#aq==0 then
return false end local ar={}for as,at in ipairs(aq)do if as>3 then break end
local au=amountText(at.Amount,ap.Currency)table.insert(ar,{Title=au and(at.Name
..'  '..au)or at.Name,Variant=at.Primary and'Primary'or nil,Callback=function()
self:_donate(at,ap)end})end table.insert(ar,{Title='Later'})self:Dialog({Title=
tostring(ap.Title or'Support the creator'),Content=tostring(ap.Text or
'Donations are optional and help keep the script updated.'),Icon=ap.Icon or
'heart',Buttons=ar})return true end function K:Socials(ao)local ap,aq=
buildSocialsCard(self.List,self:_nextOrder(),ao)if not ap then return nil end
return registerElement(self,{Name=type(ao)=='table'and ao.Title or'Community'},
aq,ap,'Socials')end function K:Donations(ao)local ap,aq=buildDonationCard(self.
Window,self.List,self:_nextOrder(),ao)if not ap then return nil end return
registerElement(self,{Name=type(ao)=='table'and ao.Title or'Support the creator'
},aq,ap,'Donations')end local function shortLink(ao)local ap=tostring(ao):gsub(
'^https?://',''):gsub('^www%.',''):gsub('/$','')return ap end local function 
createActionRow(ao,ap,aq,ar,as)local at=ap.Desc and i.ROW_HEIGHT_DESC or i.
ROW_HEIGHT local au,av=createCard(ao,'TextButton',at)bindHoverStroke(au,av)
createIcon(au,aq,u.Accent,UDim2.new(0,14,0.5,0))local aw=30 local ax if ar and
ar~=''then ax=createLabel({AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-
14,0.5,0),Size=UDim2.fromOffset(0,16),AutomaticSize=Enum.AutomaticSize.X,Text=ar
,TextSize=12,FontFace=w.Bold,TextColor3=u.Muted,TextTruncate=Enum.TextTruncate.
None,Parent=au})aw=math.max(30,#ar*8+20)else createIcon(au,'copy',u.Muted,UDim2.
new(1,-30,0.5,0))end local ay,az=createTitleBlock(au,ap.Name,ap.Desc,aw)for aA,
aB in ipairs({ay,az})do aB.Position+=UDim2.fromOffset(26,0)aB.Size-=UDim2.
fromOffset(26,0)end au.MouseButton1Click:Connect(as)return au,ay,az,ax end
function K:SocialLink(ao,ap)if type(ao)=='string'and type(ap)=='string'then ao={
Name=ao,Link=ap}elseif type(ao)=='string'then ao={Link=ao}end local aq=type(ao)
=='table'and ao or{}local ar=normalizeSocials({aq})if#ar==0 then log(
[[SocialLink needs a Link, like Tab:SocialLink("https://youtube.com/@you")]])
return nil end local as=ar[1]local at={Name=as.Name,Desc=aq.Desc or aq.
Description or(aq.ShowLink~=false and shortLink(as.Link)or nil)}local au={Link=
as.Link}local av,aw,ax=createActionRow(self,at,as.Icon,nil,function()h:Copy(au.
Link)safeCall(aq.Callback or aq.OnClick,au.Link)end)function au:SetLink(ay)au.
Link=tostring(ay)if ax and aq.Desc==nil and aq.ShowLink~=false then ax.Text=
shortLink(au.Link)end end function au:Get()return au.Link end function au:
SetTitle(ay)aw.Text=tostring(ay)end return registerElement(self,{Name=as.Name,
Flag=aq.Flag},au,av,'SocialLink')end function K:DonateButton(ao)local ap=type(ao
)=='table'and ao or{}local aq,ar=normalizeDonations({Options={ap},Thanks=ap.
Thanks,OnClick=ap.OnClick,Currency=ap.Currency})if#ar==0 then return nil end
local as=ar[1]local at=amountText(as.Amount,aq.Currency)or(as.Address and'Copy'
or nil)local au=self.Window local av,aw=createActionRow(self,{Name=as.Name,Desc=
ap.Desc or ap.Description},donationIcon(as),at or'',function()au:_donate(as,aq)
end)local ax={Option=as}function ax:SetTitle(ay)aw.Text=tostring(ay)end return
registerElement(self,{Name=as.Name},ax,av,'DonateButton')end function K:
Membership(ao)return self:KeyInfo(ao)end function K:Changelog(ao)local ap=type(
ao)=='table'and(ao.Entries or ao)or{}local aq={Entries={}}local ar=create(
'Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,LayoutOrder=self:_nextOrder(),Parent=self.List})create(
'UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,C.
Spacing),Parent=ar})local as=0 function aq:Add(at,au)if type(at)~='table'then
return false end as+=1 createChangelogCard(ar,au and-as or as,at)table.insert(aq
.Entries,au and 1 or#aq.Entries+1,at)return true end function aq:Clear()for at,
au in ipairs(ar:GetChildren())do if au:IsA('GuiObject')then au:Destroy()end end
aq.Entries={}end for at,au in ipairs(ap)do aq:Add(au)end return registerElement(
self,{Name='Changelog'},aq,ar,'Changelog')end function K:Welcome(ao)local ap=
type(ao)=='table'and ao or{}local aq=create('Frame',{Size=UDim2.new(1,0,0,58),
BackgroundColor3=u.Surface2,BorderSizePixel=0,LayoutOrder=self:_nextOrder(),
Parent=self.List})aq:SetAttribute(i.ATTR_NO_DRAG,true)styleCard(aq)local ar=
create('ImageLabel',{Position=UDim2.fromOffset(12,11),Size=UDim2.fromOffset(36,
36),BackgroundColor3=u.Surface,BorderSizePixel=0,Parent=aq})addCorner(ar,UDim.
new(0,8))task.spawn(function()local as,at=pcall(function()return f:
GetUserThumbnailAsync(g.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.
Size100x100)end)if as and at and ar.Parent then ar.Image=at end end)local as=ap.
Greeting if as==nil then local at=tonumber(os.date('%H'))or 12 as='Good '..(at<
12 and'morning'or(at<18 and'afternoon'or'evening'))..'.'end local at=
createLabel({Position=UDim2.fromOffset(58,11),Size=UDim2.new(1,-72,0,18),Text=
tostring(ap.Text or ap.Welcome or'Hello, ')..g.DisplayName,TextSize=15,Parent=aq
})local au=createLabel({Position=UDim2.fromOffset(58,30),Size=UDim2.new(1,-72,0,
16),Text=tostring(as),TextSize=13,FontFace=w.Regular,TextColor3=u.Muted,Parent=
aq})local av={}function av:SetGreeting(aw)au.Text=tostring(aw)end function av:
SetTitle(aw)at.Text=tostring(aw)end return registerElement(self,{Name='Welcome'}
,av,aq,'Welcome')end local ao={FPS={'activity','FPS'},Ping={'wifi','Ping'},
Executor={'terminal','Executor'},Game={'gamepad-2','Game'},Region={'globe',
'Your region'},Time={'clock','Time of day'},Players={'users','Players'},Uptime={
'timer','Session'}}function K:SystemStats(ap)local aq=type(ap)=='table'and ap or
{}local ar=aq.Stats or(#aq>0 and aq)or{'FPS','Ping','Executor','Game','Region',
'Time'}local as=self.Window local at=create('Frame',{Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=self:
_nextOrder(),Parent=self.List})create('UIGridLayout',{CellSize=UDim2.new(0.5,-4,
0,62),CellPadding=UDim2.fromOffset(8,8),SortOrder=Enum.SortOrder.LayoutOrder,
Parent=at})local au={}for av,aw in ipairs(ar)do local ax=ao[aw]if ax then au[aw]
=createStatTile(at,av,ax[1],ax[2])else log((
[[SystemStats has no stat "%s". Use FPS, Ping, Executor, Game, Region, Time, Players or Uptime.]]
):format(tostring(aw)))end end if au.Executor then au.Executor.Text=
getExecutorName()end if au.Game then au.Game.Text='Loading'task.spawn(function()
local av=getGameName()if au.Game.Parent then au.Game.Text=av end end)end if au.
Region then au.Region.Text='Loading'fetchRegion(function(av)if au.Region.Parent
then au.Region.Text=av end end,aq.RegionCity==false)end local av=0 local aw=os.
clock()as:_listen('Render',function()av+=1 end)local ax=self._rootTab or self
task.spawn(function()while not as._destroyed and at.Parent do if as.Open and as.
CurrentTab==ax and at.Visible then if au.FPS then au.FPS.Text=tostring(av)end if
au.Ping then local ay,az=pcall(function()return math.floor(g:GetNetworkPing()*
1000)end)au.Ping.Text=(ay and az or 0)..' ms'end if au.Time then au.Time.Text=os
.date(aq.TimeFormat or'%H:%M')end if au.Players then au.Players.Text=#f:
GetPlayers()..' / '..f.MaxPlayers end if au.Uptime then local ay=math.floor(os.
clock()-aw)au.Uptime.Text=string.format('%d:%02d',math.floor(ay/60),ay%60)end
end av=0 task.wait(1)end end)return registerElement(self,{Name='System stats'},{
Values=au},at,'SystemStats')end K.CreateSocials=K.Socials K.CreateDonations=K.
Donations K.Donate=K.Donations K.CreateSocialLink=K.SocialLink K.
CreateDonateButton=K.DonateButton K.CreateMembership=K.Membership K.
CreateChangelog=K.Changelog K.CreateWelcome=K.Welcome K.CreateSystemStats=K.
SystemStats K.CreateSettings=K.Settings function K:SetVisible(ap)ap=ap~=false
self._userHidden=not ap local aq=self.Window local ar=self._section local as=ap
and(ar==nil or ar.Opened or aq._compact)self._button:SetAttribute(i.ATTR_HIDDEN,
not as)if aq._introDone then self._button.Visible=as end if ar and ar.
_refreshCount then ar:_refreshCount()end if not ap and aq.CurrentTab==self then
for at,au in ipairs(aq.Tabs)do if au~=self and not au._userHidden then aq:
SelectTab(au)break end end elseif aq.CurrentTab then aq:_placeIndicator(aq.
CurrentTab)end return self end function K:Hide()return self:SetVisible(false)end
function K:Show()return self:SetVisible(true)end function K:IsVisible()return
not self._userHidden end function K:IsSelected()return self.Window.CurrentTab==
self end function K:SetIcon(ap)if self._icon then if ap==nil or ap==false then
self._icon.Visible=false else setIcon(self._icon,ap)self._icon.Visible=true end
end return self end function K:Destroy()local ap=self.Window if self._destroyed
then return end self._destroyed=true if ap._outLayer then ap:_settleTransition()
end local aq=table.find(ap.Tabs,self)if aq then table.remove(ap.Tabs,aq)end if
self._section then local ar=table.find(self._section.Tabs,self)if ar then table.
remove(self._section.Tabs,ar)end if self._section._refreshCount then self.
_section:_refreshCount()end end for ar,as in pairs(ap.Flags)do local at=as._tab
if at==self or(at and at._rootTab==self)then ap.Flags[ar]=nil if h.Flags[ar]==as
then h.Flags[ar]=nil end end end if ap.CurrentTab==self then ap.CurrentTab=nil
if ap.Indicator then ap.Indicator.Parent=ap.TabList ap.Indicator.Visible=false
end for ar,as in ipairs(ap.Tabs)do if not as._userHidden then ap:SelectTab(as)
break end end end if self._button then self._button:Destroy()end if self._page
then self._page:Destroy()end end function aa:GetTab(ap)for aq,ar in ipairs(self.
Tabs)do if ar.Name==ap then return ar end end local aq=string.lower(tostring(ap
or''))for ar,as in ipairs(self.Tabs)do if string.lower(as.Name)==aq then return
as end end return nil end function aa:GetCurrentTab()return self.CurrentTab end
function aa:OnTabChanged(ap)if type(ap)~='function'then return{Disconnect=
function()end}end self._tabListeners=self._tabListeners or{}table.insert(self.
_tabListeners,ap)return{Disconnect=function()local aq=table.find(self.
_tabListeners,ap)if aq then table.remove(self._tabListeners,aq)end end}end
function K:Build()local ap=self._lazyBuild if ap then self._lazyBuild=nil
runProtected(('building tab "%s"'):format(tostring(self.Name)),ap,self)end
return self end function K:IsBuilt()return self._lazyBuild==nil end function aa:
BuildAllTabs()for ap,aq in ipairs(table.clone(self.Tabs))do aq:Build()end end
local ap=aa._runSearch function aa:_runSearch(aq,...)if type(aq)=='string'and aq
:gsub('%s','')~=''then self:BuildAllTabs()end return ap(self,aq,...)end function
K:SetLocked(aq,ar)self._locked=aq==true self._lockedReason=ar local as=self.
_locked and 0.55 or 0 if self._label then self._label.TextTransparency=as end if
self._icon then self._icon.ImageTransparency=as end if not self._lockIcon and
self._locked and self._button then self._lockIcon=create('ImageLabel',{Name=
'LockIcon',AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),Size=
UDim2.fromOffset(12,12),BackgroundTransparency=1,ImageColor3=u.Muted,ZIndex=2,
Parent=self._button})setIcon(self._lockIcon,'lock')end if self._lockIcon then
self._lockIcon.Visible=self._locked and not self.Window._compact end return self
end function K:Lock(aq)return self:SetLocked(true,aq)end function K:Unlock()
return self:SetLocked(false)end function K:IsLocked()return self._locked==true
end local aq=aa.SelectTab function aa:SelectTab(ar,...)if type(ar)=='string'then
ar=self:GetTab(ar)or ar end if type(ar)=='table'and ar._locked then if self.
_introDone then self:Notify({Title=tostring(ar.Name or'Tab')..' is locked',
Content=tostring(ar._lockedReason or"This tab isn't available right now."),Type=
'Warning',Icon='lock',Duration=4})end return nil end if type(ar)=='table'and ar.
_lazyBuild then ar:Build()end local as=self.CurrentTab local at=aq(self,ar,...)
local au=self.CurrentTab if au~=as and au then for av,aw in ipairs(table.clone(
self._tabListeners or{}))do runProtected('OnTabChanged',aw,au,as)end if self.
_rememberKey and self._rememberReady and au.Name then h.Utils.SaveData(self.
_rememberKey,{Tab=au.Name})end end return at end function aa:_restoreTab()if not
self._rememberKey then return end local ar=h.Utils.LoadData(self._rememberKey,
nil)local as=type(ar)=='table'and ar.Tab and self:GetTab(ar.Tab)if as and not as
._userHidden and self.CurrentTab~=as then self:SelectTab(as)end self.
_rememberReady=true end function h:OnFlagChanged(ar,as)if type(ar)~='string'or
type(as)~='function'then log('OnFlagChanged needs a flag name and a function')
return{Disconnect=function()end}end h._flagListeners=h._flagListeners or{}local
at=h._flagListeners[ar]or{}h._flagListeners[ar]=at local au={Listener=as,
Connections={}}table.insert(at,au)local av=h.Flags[ar]if av and av.OnChanged
then au.Connections[av]=av:OnChanged(as)end return{Disconnect=function()local aw
=table.find(at,au)if aw then table.remove(at,aw)end for ax,ay in pairs(au.
Connections)do if ay and ay.Disconnect then ay.Disconnect()end end au.
Connections={}end}end function aa:OnFlagChanged(ar,as)return h:OnFlagChanged(ar,
as)end local function playerLabel(ar,as)if as and ar.DisplayName and ar.
DisplayName~=ar.Name then return ar.DisplayName..' (@'..ar.Name..')'end return
ar.Name end function K:PlayerDropdown(ar)local as=normalizeOptions(ar,{Title=
'Name',Description='Desc'})local at=as.IncludeSelf==true local au=as.
DisplayNames~=false local av={}local function buildList()local aw={}av={}local
ax=f:GetPlayers()table.sort(ax,function(ay,az)return string.lower(ay.Name)<
string.lower(az.Name)end)for ay,az in ipairs(ax)do if at or az~=g then local aA=
playerLabel(az,au)av[aA]=az.Name table.insert(aw,aA)end end return aw end local
aw=as.Callback local ax local function findByName(ay)for az,aA in ipairs(f:
GetPlayers())do if aA.Name==ay then return aA end end return nil end local 
function toPlayers(ay)if type(ay)=='table'then local az={}for aA,aB in ipairs(ay
)do local aC=findByName(av[aB]or aB)if aC then table.insert(az,aC)end end return
az end if ay==nil then return nil end return findByName(av[ay]or ay)end local ay
=table.clone(as)ay.Options=buildList()ay.Name=as.Name or(as.Multi and'Players'or
'Player')ay.Search=as.Search~=false ay.Callback=function(az)if aw then aw(
toPlayers(az),az)end end ax=self:Dropdown(ay)if not ax then return nil end local 
function refresh()if ax._destroyed then return end ax:Refresh(buildList(),true)
end local az=self.Window az:Connect(f.PlayerAdded,function()task.defer(refresh)
end)az:Connect(f.PlayerRemoving,function()task.defer(refresh)end)function ax:
GetPlayer()return toPlayers(ax:Get())end ax.GetPlayers=ax.GetPlayer function ax:
RefreshPlayers()refresh()end return ax end local ar={Info='Text',Success=
'Success',Warning='Warning',Error='Error',Muted='Muted'}function K:Console(as)
local at=normalizeOptions(as,{Title='Name'})local au=math.clamp(tonumber(at.
MaxLines)or 100,5,500)local av=math.clamp(tonumber(at.Height)or 160,80,600)local
aw=at.Timestamps~=false local ax=create('Frame',{Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=u.Surface2,BorderSizePixel=0
,LayoutOrder=self:_nextOrder(),Parent=self.List})ax:SetAttribute(i.ATTR_NO_DRAG,
true)styleCard(ax)addPadding(ax,12,12,10,12)create('UIListLayout',{SortOrder=
Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,8),Parent=ax})local ay=create(
'Frame',{Size=UDim2.new(1,0,0,20),BackgroundTransparency=1,LayoutOrder=1,Parent=
ax})createIcon(ay,at.Icon or'terminal',u.Muted,UDim2.new(0,0,0.5,0))local az=
createLabel({Position=UDim2.fromOffset(24,0),Size=UDim2.new(1,-120,1,0),Text=
tostring(at.Name or'Console'),TextSize=13,Parent=ay})local function headerButton
(aA,aB,aC)local aD=create('TextButton',{AnchorPoint=Vector2.new(1,0.5),Position=
UDim2.new(1,aB,0.5,0),Size=UDim2.fromOffset(46,20),BackgroundColor3=u.Surface,
BorderSizePixel=0,Text='',AutoButtonColor=false,Parent=ay})aD:SetAttribute(i.
ATTR_NO_DRAG,true)addCorner(aD,UDim.new(0,6))createLabel({Size=UDim2.fromScale(1
,1),Text=aA,TextSize=11,TextColor3=u.Muted,TextXAlignment=Enum.TextXAlignment.
Center,Parent=aD})aD.MouseButton1Click:Connect(aC)return aD end local aA=create(
'ScrollingFrame',{Size=UDim2.new(1,0,0,av),BackgroundColor3=u.Surface,
BorderSizePixel=0,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.
Y,ScrollBarThickness=3,ScrollBarImageColor3=u.Muted,ScrollBarImageTransparency=
0.55,ScrollingDirection=Enum.ScrollingDirection.Y,LayoutOrder=2,Parent=ax})aA:
SetAttribute(i.ATTR_NO_DRAG,true)addCorner(aA,UDim.new(0,6))addStroke(aA)
addPadding(aA,8,8,6,6)create('UIListLayout',{SortOrder=Enum.SortOrder.
LayoutOrder,Padding=UDim.new(0,2),Parent=aA})local aB=createLabel({Size=UDim2.
new(1,0,0,16),Text=tostring(at.EmptyText or'Nothing logged yet.'),TextSize=12,
FontFace=w.Regular,TextColor3=u.Muted,LayoutOrder=0,Parent=aA})local aC={Lines={
}}local aD={}local aE=0 local function scrollToEnd()task.defer(function()if aA.
Parent then aA.CanvasPosition=Vector2.new(0,math.max(0,aA.AbsoluteCanvasSize.Y))
end end)end function aC:Log(L,M)M=ar[M]and M or'Info'L=tostring(L)aE+=1 local N=
aw and os.date('%H:%M:%S')or nil table.insert(aC.Lines,{Text=L,Type=M,Time=N})aB
.Visible=false local O=createLabel({Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.
AutomaticSize.Y,Text=(N and(N..'  ')or'')..L,TextSize=12,FontFace=i.MONO_FONT or
w.Regular,TextColor3=u[ar[M] ],TextWrapped=true,TextTruncate=Enum.TextTruncate.
None,LayoutOrder=aE,Parent=aA})table.insert(aD,O)while#aD>au do table.remove(aD,
1):Destroy()table.remove(aC.Lines,1)end if at.AutoScroll~=false then
scrollToEnd()end return aC end aC.Add=aC.Log aC.Print=aC.Log function aC:Info(L)
return aC:Log(L,'Info')end function aC:Success(L)return aC:Log(L,'Success')end
function aC:Warn(L)return aC:Log(L,'Warning')end function aC:Error(L)return aC:
Log(L,'Error')end function aC:Clear()for L,M in ipairs(aD)do M:Destroy()end aD={
}aC.Lines={}aB.Visible=true return aC end function aC:GetText()local L={}for M,N
in ipairs(aC.Lines)do table.insert(L,(N.Time and(N.Time..'  ')or'')..N.Text)end
return table.concat(L,'\n')end function aC:SetTitle(L)az.Text=tostring(L)end
headerButton('Clear',0,function()aC:Clear()end)headerButton('Copy',-52,function(
)h:Copy(aC:GetText())end)return registerElement(self,{Name=at.Name or'Console'},
aC,ax,'Console')end local as={Success='Success',Warning='Warning',Error='Error',
Info='Accent',Idle='Muted'}function K:Status(at)local au=normalizeOptions(at,{
Title='Name',Description='Desc'})local av=i.rowH(self,au.Desc)local aw=createCard(self,'Frame',av)local ax=createTitleBlock(aw,au.
Name or'Status',au.Desc,150)local ay=create('Frame',{AnchorPoint=Vector2.new(1,
0.5),Position=UDim2.new(1,-14,0.5,0),Size=UDim2.fromOffset(0,22),AutomaticSize=
Enum.AutomaticSize.X,BackgroundColor3=u.Surface,BorderSizePixel=0,Parent=aw})
addCorner(ay,UDim.new(1,0))addPadding(ay,9,10)create('UIListLayout',{
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,Padding=UDim.new(0,6),Parent=ay})local az=create(
'Frame',{Size=UDim2.fromOffset(7,7),BorderSizePixel=0,LayoutOrder=1,Parent=ay})
addCorner(az,UDim.new(1,0))local aA=createLabel({Size=UDim2.fromOffset(0,22),
AutomaticSize=Enum.AutomaticSize.X,Text='',TextSize=12,TextTruncate=Enum.
TextTruncate.None,LayoutOrder=2,Parent=ay})local aB={}function aB:SetStatus(aC,
aD)aD=as[aD]and aD or(aB.Type or'Idle')aB.Status=tostring(aC)aB.Type=aD aA.Text=
aB.Status az.BackgroundColor3=u[as[aD] ]aA.TextColor3=aD=='Idle'and u.Muted or u
.Text return aB end function aB:Get()return aB.Status,aB.Type end function aB:
SetTitle(aC)ax.Text=tostring(aC)end aB:SetStatus(au.Status or au.Text or'Idle',
au.Type or'Idle')return registerElement(self,au,aB,aw,'Status')end function aj.
FindPlayer(at)return aj.GetPlayer(at)end function aj.GetPlayerNames(at)local au=
{}for av,aw in ipairs(f:GetPlayers())do if at or aw~=g then table.insert(au,aw.
Name)end end table.sort(au,function(av,aw)return string.lower(av)<string.lower(
aw)end)return au end function aj.Distance(at,au)local function position(av)if
typeof(av)=='Vector3'then return av elseif typeof(av)=='CFrame'then return av.
Position elseif typeof(av)=='Instance'then if av:IsA('Player')then local aw=aj.
GetRoot(av)return aw and aw.Position elseif av:IsA('Model')then local aw=av.
PrimaryPart or av:FindFirstChild('HumanoidRootPart')return aw and aw.Position
elseif av:IsA('BasePart')then return av.Position end end return nil end local av
,aw=position(at),position(au or g)if not av or not aw then return math.huge end
return(av-aw).Magnitude end function aj.ServerInfo()local at,au=pcall(function()
return math.floor(g:GetNetworkPing()*1000)end)local av,aw=pcall(function()return
math.floor(workspace.DistributedGameTime)end)return{PlaceId=game.PlaceId,JobId=
game.JobId,Players=#f:GetPlayers(),MaxPlayers=f.MaxPlayers,Ping=at and au or 0,
Uptime=av and aw or 0}end function aj.CopyJobId()return h:Copy(game.JobId)end
function aj.JoinServer(at,au)if type(at)~='string'or at==''then log(
'JoinServer needs a JobId')return false end local av,aw=pcall(function()game:
GetService('TeleportService'):TeleportToPlaceInstance(tonumber(au)or game.
PlaceId,at,g)end)if not av then log('JoinServer failed: '..tostring(aw))end
return av end function aj.HttpGet(at)local au,av=pcall(function()return game:
HttpGet(at)end)if au then return true,av end return false,tostring(av)end
function aj.JSONEncode(at)local au,av=pcall(e.JSONEncode,e,at)return au and av
or nil end function aj.JSONDecode(at)local au,av=pcall(e.JSONDecode,e,at)return
au and av or nil end local at={Toggle=true,Button=true,Slider=true,Dropdown=true
,Input=true,Keybind=true,ColorPicker=true,Label=true,Paragraph=true,Section=true
,Divider=true,Space=true,Stepper=true,Progress=true,Select=true,TextArea=true,
Code=true,Stat=true,Image=true,ButtonRow=true,Status=true,Console=true,
PlayerDropdown=true,SocialLink=true,DonateButton=true,Socials=true,Donations=
true,Group=true}function K:AddElements(au)local av={}if type(au)~='table'then
log([[AddElements needs a list, like { { Type = "Toggle", Name = "Fly" } }]])
return av end for aw,ax in ipairs(au)do local ay=type(ax)=='table'and(ax.Type or
ax.Element)if not(ay and at[ay])then log((
'AddElements item %d has no valid Type (got %s)'):format(aw,tostring(ay)))else
local az=table.clone(ax)az.Type=nil az.Element=nil local aA=az.Elements az.
Elements=nil local aB if ay=='Section'or ay=='Divider'or ay=='Space'then aB=self
[ay](self,az.Name or az.Title or az.Text or az.Size)else aB=self[ay](self,az)end
if ay=='Group'and aB and type(aA)=='table'then aB:AddElements(aA)end av[aw]=aB
if type(az.Flag)=='string'then av[az.Flag]=aB end end end return av end function
aa:BindKey(au,av,aw)aw=type(aw)=='table'and aw or{}local function resolve(ax)if
typeof(ax)=='EnumItem'then return ax end local ay,az=pcall(function()return Enum
.KeyCode[tostring(ax)]end)return ay and az or nil end local ax=resolve(au)if not
ax or type(av)~='function'then log(
[[BindKey needs a key like "F" or Enum.KeyCode.F and a function]])return{
Disconnect=function()end,SetKey=function()end}end local ay={Key=ax,Enabled=true}
local az=self:Connect(b.InputBegan,function(az,aA)if not ay.Enabled or az.
KeyCode~=ay.Key then return end if aA and not aw.IgnoreGameProcessed then return
end if b:GetFocusedTextBox()then return end runProtected(('key %s'):format(ay.
Key.Name),av,ay.Key)end)local aA if type(aw.OnRelease)=='function'then aA=self:
Connect(b.InputEnded,function(aB)if ay.Enabled and aB.KeyCode==ay.Key then
runProtected(('key %s release'):format(ay.Key.Name),aw.OnRelease,ay.Key)end end)
end function ay:SetKey(aB)local aC=resolve(aB)if aC then ay.Key=aC end return aC
~=nil end function ay:SetEnabled(aB)ay.Enabled=aB~=false end function ay:
Disconnect()ay.Enabled=false if az and az.Disconnect then az:Disconnect()end if
aA and aA.Disconnect then aA:Disconnect()end end return ay end local function 
matchesGame(au)if type(au)~='table'then au={au}end for av,aw in ipairs(au)do
local ax=tonumber(aw)if ax and(ax==game.PlaceId or ax==game.GameId)then return
true end end return false end function aj.IsGame(au)return matchesGame(au)end
function h:ForGame(au,av)if type(au)~='table'then log(
'ForGame needs a table like { [PlaceId] = function() end }')return nil end for
aw,ax in pairs(au)do if matchesGame(aw)and type(ax)=='function'then return ax(
game.PlaceId)end end if type(av)=='function'then return av(game.PlaceId)end
return nil end local function versionParts(au)local av={}for aw in string.
gmatch(tostring(au or''),'%d+')do table.insert(av,tonumber(aw))end return av end
function aj.CompareVersions(au,av)local aw,ax=versionParts(au),versionParts(av)
for ay=1,math.max(#aw,#ax)do local az,aA=aw[ay]or 0,ax[ay]or 0 if az~=aA then
return az<aA and-1 or 1 end end return 0 end function h:CheckVersion(au)local av
=type(au)=='table'and au or{}if type(av.Url)~='string'or av.Current==nil then
log('CheckVersion needs { Url = "...", Current = "1.0.0" }')return false end
local aw=av.OnResult task.spawn(function()local ax,ay=aj.HttpGet(av.Url)if not
ax then safeCall(aw,false,nil)return end local az=tostring(ay):match('[%d%.]+')
or tostring(ay)local aA=aj.CompareVersions(av.Current,az)<0 if aA and av.Notify
~=false then h:Notify({Title=tostring(av.Title or'Update available'),Content=
tostring(av.Message or('Version '..az..' is out. You have '..tostring(av.Current
)..'.')),Type='Info',Duration=8})end safeCall(aw,aA,az)end)return true end local 
function globalFunction(au)local av,aw=pcall(function()return getgenv()end)local
ax={_G}if av and type(aw)=='table'then table.insert(ax,1,aw)end for ay,az in
ipairs(ax)do local aA=az for aB in tostring(au):gmatch('[^%.]+')do aA=type(aA)==
'table'and aA[aB]or nil end if type(aA)=='function'then return true end end
return false end function aj.Supports(...)local au={}for av,aw in ipairs({...})
do if not globalFunction(aw)then table.insert(au,tostring(aw))end end return#au
==0,au end function h:RequireFunctions(au,av)if type(au)~='table'then au={au}end
local aw,ax=aj.Supports(table.unpack(au))if not aw then h:Notify({Title=
'Executor not supported',Content=tostring(av or('Missing: '..table.concat(ax,
', '))),Type='Warning',Duration=8})end return aw,ax end function aj.Throttle(au,
av)av=tonumber(av)or 0.2 local aw=-math.huge return function(...)local ax=os.
clock()if ax-aw>=av then aw=ax return au(...)end return nil end end function aj.
WaitForPath(au,av,aw)if type(au)=='string'and av==nil then au,av=game,au elseif
type(au)=='string'then aw,av,au=av,au,game end aw=tonumber(aw)or 5 local ax=au
local ay=os.clock()+aw for az in string.gmatch(tostring(av),'[^%.]+')do if ax==
game then local aA,aB=pcall(game.GetService,game,az)if aA and aB then ax=aB
continue end end local aA=ax:FindFirstChild(az)while not aA and os.clock()<ay do
task.wait(0.1)aA=ax:FindFirstChild(az)end if not aA then return nil end ax=aA
end return ax end K.CreateElements=K.AddElements aa.Section=aa.TabSection aa.
CreateSection=aa.TabSection K.Colorpicker=K.ColorPicker K.CreateColorpicker=K.
ColorPicker K.CreatePlayerDropdown=K.PlayerDropdown K.CreateConsole=K.Console K.
CreateStatus=K.Status K.Log=K.Console do i.WINDOW_PARTS={'Logo','Title',
'Subtitle','Search','Profile','KeyHint','SidebarButton','MinimizeButton',
'CloseButton'}local au={}for av,aw in ipairs(i.WINDOW_PARTS)do au[string.lower(
aw)]=aw end function aa:_layoutHeader()local av=-14 for aw,ax in ipairs({self.
_closeButton,self._minimizeButton})do if ax and ax.Visible then ax.Position=
UDim2.new(1,av,0,13)av-=38 end end if self._headerItems then self._headerItems.
Position=UDim2.new(1,av-4,0,18)end end function aa:_enforceParts()local av=self.
_hiddenParts or{}local aw=self._compact==true self._logo.Visible=not av.Logo if
av.Title then self._titleLabel.Visible=false end if av.Subtitle then self.
_subtitleLabel.Visible=false end if self._searchFrame then self._searchFrame.
Visible=not av.Search and not aw end self._profile.Visible=not av.Profile if av.
KeyHint then self._keyChip.Visible=false self._hintLabel.Visible=false end if
self._sidebarButton then self._sidebarButton.Visible=not av.SidebarButton end if
not aw then self._titleLabel.Visible=not av.Title self._subtitleLabel.Visible=
not av.Subtitle end end function aa:_applyParts()local av=self._hiddenParts or{}
local aw=av.Logo and 14 or 78 local ax=av.Subtitle or self._subtitleLabel.Text==
''self._titleLabel.Position=UDim2.fromOffset(aw,ax and 23 or 16)self._titleLabel
.Size=UDim2.new(1,-(aw+4),0,20)self._subtitleLabel.Position=UDim2.fromOffset(aw,
av.Title and 26 or 36)self._subtitleLabel.Size=UDim2.new(1,-(aw+4),0,14)self.
_listTopBase=self._listTopBase or self._listTop self._listTop=(self._searchFrame
and not av.Search)and self._listTopBase or 92 self._listBottom=av.Profile and 8
or 66 if av.Search and self._searchBox and self._searchBox.Text~=''then self.
_searchBox.Text=''end local ay=self._compact and 66 or self._listTop for az,aA
in ipairs({self.TabList,self._searchResults})do if aA then aA.Position=UDim2.
fromOffset(0,ay)aA.Size=UDim2.new(1,0,1,-(ay+self._listBottom))end end self.
_profileName.Position=UDim2.fromOffset(48,av.KeyHint and 16 or 7)if not av.
KeyHint and not self._compact then self._keyChip.Visible=not x self._hintLabel.
Visible=true end if self._closeButton then self._closeButton.Visible=not av.
CloseButton end if self._minimizeButton then self._minimizeButton.Visible=not av
.MinimizeButton end self:_layoutHeader()for az,aA in ipairs(self.Tabs)do self:
_placePageTitle(aA)end self:_enforceParts()end function aa:_placePageTitle(av)
local aw=self._hiddenParts or{}local ax=aw.SidebarButton and i.PAGE_PAD or(i.
PAGE_PAD+36)if av._pageTitle then av._pageTitle.Position=UDim2.fromOffset(ax,18)
av._pageTitle.Size=UDim2.new(1,-(ax+48),0,24)end if av._pageDesc then av.
_pageDesc.Position=UDim2.fromOffset(ax,40)av._pageDesc.Size=UDim2.new(1,-(ax+48)
,0,16)end end function aa:SetPartVisible(av,aw)local ax=au[string.lower(
tostring(av))]if not ax then log(("unknown window part '%s'. Parts: %s"):format(
tostring(av),table.concat(i.WINDOW_PARTS,', ')))return false end self.
_hiddenParts=self._hiddenParts or{}self._hiddenParts[ax]=aw==false or nil self:
_applyParts()return true end function aa:HidePart(av)return self:SetPartVisible(
av,false)end function aa:ShowPart(av)return self:SetPartVisible(av,true)end
function aa:IsPartVisible(av)local aw=au[string.lower(tostring(av))]return aw~=
nil and not(self._hiddenParts and self._hiddenParts[aw])end function aa:GetParts
()return table.clone(i.WINDOW_PARTS)end local av=aa.SetSubtitle function aa:
SetSubtitle(aw)av(self,aw)self:_applyParts()end local aw=aa.Tab local function 
tabWithParts(ax,...)local ay=aw(ax,...)if type(ay)=='table'and ax._hiddenParts
and ax._hiddenParts.SidebarButton then ax:_placePageTitle(ay)end return ay end
for ax,ay in pairs(table.clone(aa))do if ay==aw then aa[ax]=tabWithParts end end
local function readHideList(ax)local ay={}if type(ax)=='string'then ax={ax}end
if type(ax)~='table'then return ay end for az,aA in pairs(ax)do local aB=type(az
)=='number'and aA or(aA==true and az or nil)local aC=aB and au[string.lower(
tostring(aB))]if aC then ay[aC]=true elseif aB then log((
"unknown window part '%s' in Hide. Parts: %s"):format(tostring(aB),table.concat(
i.WINDOW_PARTS,', ')))end end return ay end local function keyFile(ax,ay)local
az=tostring(ax.Folder or'KodUI/Keys')local aA=tostring(ax.FileName or(ay and
ay.Title)or'key')aA=aA:gsub('[^%w%-_]','')if aA==''then aA='key'end return az,az
..'/'..aA..'.txt'end local function readSavedKey(ax)local ay,az=pcall(function()
if type(isfile)=='function'and isfile(ax)then return readfile(ax)end end)if ay
and type(az)=='string'and az~=''then return(az:gsub('^%s+',''):gsub('%s+$',''))
end return nil end local function writeSavedKey(ax,ay,az)pcall(function()if
type(writefile)~='function'then return end if type(makefolder)=='function'and
type(isfolder)=='function'then local aA=''for aB in ax:gmatch('[^/]+')do aA=aA==
''and aB or(aA..'/'..aB)if not isfolder(aA)then makefolder(aA)end end end
writefile(ay,az)end)end local function checkKey(ax,ay)local az=ax.Check or ax.
Validate or ax.Verify if type(az)=='function'then local aA,aB,aC=pcall(az,ay)if
not aA then return false,'Could not check the key. Try again.'end if type(aB)==
'table'then return aB.Valid==true or aB.Success==true,aB.Message end return aB==
true,aC end local aA=ax.Key or ax.Keys if type(aA)=='string'then aA={aA}end for
aB,aC in ipairs(type(aA)=='table'and aA or{})do if ay==tostring(aC)then return
true end end return false end function h:KeySystem(ax,ay)ax=type(ax)=='table'and
ax or{}ay=ay or{}if ay.Theme~=nil then pcall(h.SetTheme,h,ay.Theme)end local az,
aA=keyFile(ax,ay)h._keyFile=aA h._savedKeyUsed=false if ax.SaveKey~=false then
local aB=readSavedKey(aA)if aB and checkKey(ax,aB)then h.Key=aB h._savedKeyUsed=
true safeCall(ax.OnSuccess,aB)return aB end end local aB=create('ScreenGui',{
Name='KodUIKeySystem',IgnoreGuiInset=true,ResetOnSpawn=false,DisplayOrder=1000
,ZIndexBehavior=Enum.ZIndexBehavior.Sibling})pcall(function()if typeof(syn)==
'table'and typeof(syn.protect_gui)=='function'then syn.protect_gui(aB)end end)
local aC=x and 312 or 344 local aD=create('Frame',{Name='Backdrop',Size=UDim2.
fromScale(1,1),BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=0.45,
BorderSizePixel=0,Active=true,Parent=aB})aD:SetAttribute(i.ATTR_NO_THEME,true)
local aE=create('Frame',{Name='Card',Size=UDim2.fromOffset(aC,0),AutomaticSize=
Enum.AutomaticSize.Y,BackgroundColor3=u.Background,BorderSizePixel=0,ZIndex=2,
Parent=aB})addCorner(aE,UDim.new(0,C.WindowRadius+2))addStroke(aE)addPadding(aE,
22,22,20,18)create('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=
UDim.new(0,14),Parent=aE})local L=create('UIScale',{Parent=aE})local function 
fitCard()local M=aB.AbsoluteSize if M.X<=0 or M.Y<=0 then return end local N=
math.max(aE.AbsoluteSize.Y/math.max(L.Scale,0.01),1)L.Scale=math.clamp(math.min(
(M.Y-32)/N,(M.X-24)/aC),0.6,1)local O=Vector2.new(aC,N)*L.Scale aE.Position=
UDim2.fromOffset(math.floor((M.X-O.X)/2),math.floor((M.Y-O.Y)/2))end aB:
GetPropertyChangedSignal('AbsoluteSize'):Connect(fitCard)aE:
GetPropertyChangedSignal('AbsoluteSize'):Connect(fitCard)local M=create('Frame',
{Size=UDim2.new(1,0,0,44),BackgroundTransparency=1,LayoutOrder=1,Parent=aE})
local N=create('Frame',{Size=UDim2.fromOffset(44,44),BackgroundColor3=u.Surface2
,BorderSizePixel=0,Parent=M})addCorner(N,UDim.new(0,12))addStroke(N)local O=
create('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(
0.5,0.5),Size=UDim2.fromOffset(22,22),BackgroundTransparency=1,ImageColor3=u.
Accent,ScaleType=Enum.ScaleType.Fit,Parent=N})if not setIcon(O,ax.Icon or ay.
Icon or'key-round')then setIcon(O,'key-round')end createLabel({Position=UDim2.
fromOffset(56,3),Size=UDim2.new(1,-96,0,20),Text=tostring(ax.Title or ay.Title
or i.LIB_NAME),TextSize=17,FontFace=w.Bold,Parent=M})createLabel({Position=UDim2
.fromOffset(56,25),Size=UDim2.new(1,-96,0,16),Text=tostring(ax.Subtitle or
'Enter your key to continue'),TextSize=13,FontFace=w.Regular,TextColor3=u.Muted,
Parent=M})local P=false local Q if ax.CanClose~=false then local R=create(
'TextButton',{AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,6,0,-4),Size=
UDim2.fromOffset(30,30),BackgroundColor3=u.Surface2,BackgroundTransparency=1,
Text='',AutoButtonColor=false,Parent=M})addCorner(R,UDim.new(0,8))local S=
create('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(
0.5,0.5),Size=UDim2.fromOffset(16,16),BackgroundTransparency=1,ImageColor3=u.
Muted,ScaleType=Enum.ScaleType.Fit,Parent=R})setIcon(S,'x')R.MouseEnter:Connect(
function()tween(R,{BackgroundTransparency=0},0.15)tween(S,{ImageColor3=u.Text},
0.15)end)R.MouseLeave:Connect(function()tween(R,{BackgroundTransparency=1},0.2)
tween(S,{ImageColor3=u.Muted},0.2)end)R.MouseButton1Click:Connect(function()P=
true end)end local R=ax.Note or ax.Desc or ax.Description if R then createLabel(
{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Text=tostring(R),
TextSize=13,FontFace=w.Regular,TextColor3=u.Muted,TextWrapped=true,TextTruncate=
Enum.TextTruncate.None,LayoutOrder=2,Parent=aE})end local S=ax.URL or ax.Url or
ax.Link or ax.KeyLink local T=ax.Steps if T==nil and(S or type(ax.GetKey)==
'function')then T={'Press Get key to copy the link',
'Open it in your browser and finish the steps','Paste your key below and press '
..tostring(ax.SubmitText or'Continue')}end if type(T)=='table'and#T>0 then local
U=create('Frame',{Name='Steps',Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.
AutomaticSize.Y,BackgroundColor3=u.Surface,BorderSizePixel=0,LayoutOrder=3,
Parent=aE})addCorner(U,UDim.new(0,10))addStroke(U)addPadding(U,12,12,11,11)
create('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,8
),Parent=U})for V,W in ipairs(T)do local X=create('Frame',{Size=UDim2.new(1,0,0,
20),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=V,
Parent=U})local Y=create('Frame',{Size=UDim2.fromOffset(20,20),BackgroundColor3=
u.Surface2,BorderSizePixel=0,Parent=X})addCorner(Y,UDim.new(1,0))addStroke(Y)
createLabel({Size=UDim2.fromScale(1,1),Text=tostring(V),TextSize=12,FontFace=w.
Bold,TextColor3=u.Accent,TextXAlignment=Enum.TextXAlignment.Center,Parent=Y})
createLabel({Position=UDim2.fromOffset(30,0),Size=UDim2.new(1,-30,0,20),
AutomaticSize=Enum.AutomaticSize.Y,Text=tostring(W),TextSize=12,FontFace=w.
Regular,TextColor3=u.Text,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,
Parent=X})end end local U=create('Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=
Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=4,Parent=aE})create(
'UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,7),
Parent=U})createLabel({Size=UDim2.new(1,0,0,14),Text=tostring(ax.InputTitle or
'Key'),TextSize=12,FontFace=w.Medium,TextColor3=u.Muted,LayoutOrder=1,Parent=U})
local V=create('Frame',{Size=UDim2.new(1,0,0,42),BackgroundColor3=u.Surface,
BorderSizePixel=0,LayoutOrder=2,Parent=U})addCorner(V,UDim.new(0,9))local W=
addStroke(V)local X,Y=createIcon(V,'key-round',u.Muted,UDim2.new(0,13,0.5,0))
local Z=create('TextBox',{Position=UDim2.fromOffset(40,0),Size=UDim2.new(1,-52,1
,0),BackgroundTransparency=1,Text='',PlaceholderText=tostring(ax.Placeholder or
'Paste your key here'),PlaceholderColor3=u.Muted,TextColor3=u.Text,TextSize=14,
FontFace=w.Regular,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.
TextTruncate.AtEnd,ClearTextOnFocus=false,Parent=V})local _=create('Frame',{Size
=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
Visible=false,LayoutOrder=3,Parent=U})local aF=create('ImageLabel',{Position=
UDim2.fromOffset(0,1),Size=UDim2.fromOffset(14,14),BackgroundTransparency=1,
ScaleType=Enum.ScaleType.Fit,Parent=_})local aG=createLabel({Position=UDim2.
fromOffset(20,0),Size=UDim2.new(1,-20,0,16),AutomaticSize=Enum.AutomaticSize.Y,
Text='',TextSize=12,FontFace=w.Regular,TextColor3=u.Muted,TextWrapped=true,
TextTruncate=Enum.TextTruncate.None,Parent=_})local function setStatus(aH,aI,aJ)
aG.Text=aH or''aG.TextColor3=aI or u.Muted aF.ImageColor3=aI or u.Muted aF.
Visible=setIcon(aF,aJ or'info')_.Visible=aG.Text~=''end local function keyButton
(aH,aI,aJ,aK,aL,aM,aN)local aO=create('TextButton',{Size=UDim2.new(1,0,0,aM),
BackgroundColor3=aL and u.Accent or u.Surface,Text='',AutoButtonColor=false,
LayoutOrder=aI,Parent=aH})addCorner(aO,UDim.new(0,9))local aP=addStroke(aO,aL
and u.Accent or u.Stroke)create('UIListLayout',{FillDirection=Enum.FillDirection
.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Center,
VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.
LayoutOrder,Padding=UDim.new(0,7),Parent=aO})local aQ=createLabel({Size=UDim2.
new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=aJ,TextSize=aL and 14 or 13
,FontFace=w.Bold,TextColor3=aL and u.AccentDark or u.Text,TextTruncate=Enum.
TextTruncate.None,LayoutOrder=aL and 1 or 2,Parent=aO})if aK then local aR=
create('ImageLabel',{Size=UDim2.fromOffset(15,15),BackgroundTransparency=1,
ImageColor3=aL and u.AccentDark or u.Accent,ScaleType=Enum.ScaleType.Fit,
LayoutOrder=aL and 2 or 1,Parent=aO})if not setIcon(aR,aK)then aR:Destroy()end
end aO.MouseEnter:Connect(function()if x then return end if aL then tween(aO,{
BackgroundTransparency=0.12},0.12)else tween(aP,{Color=u.StrokeHover},0.12)
tween(aO,{BackgroundColor3=u.Surface2},0.12)end end)aO.MouseLeave:Connect(
function()if aL then tween(aO,{BackgroundTransparency=0},0.2)else tween(aP,{
Color=u.Stroke},0.2)tween(aO,{BackgroundColor3=u.Surface},0.2)end end)aO.
MouseButton1Click:Connect(function()safeCall(aN)end)return aO,aQ end local aH=
false local aI local aJ=tostring(ax.SubmitText or'Continue')local function 
submit()if aH or Q or P then return end local aK=(Z.Text:gsub('^%s+',''):gsub(
'%s+$',''))if aK==''then setStatus('Type or paste your key first.',u.Warning,
'circle-alert')return end aH=true setStatus('Checking...',u.Muted,
'loader-circle')if aI then aI.Text='Checking...'end task.spawn(function()local
aL,aM=checkKey(ax,aK)aH=false if aI then aI.Text=aJ end if P then return end if
aL then setStatus(aM or'Key accepted.',u.Success,'circle-check')W.Color=u.
Success if ax.SaveKey~=false then writeSavedKey(az,aA,aK)end task.wait(0.35)Q=aK
else setStatus(aM or"That key isn't valid. Check it and try again.",u.Error,
'circle-x')W.Color=u.Error safeCall(ax.OnFail,aK)end end)end local aK,aL=
keyButton(aE,5,aJ,'arrow-right',true,42,submit)aI=aL local aM={}if S or type(ax.
GetKey)=='function'then table.insert(aM,{tostring(ax.GetKeyText or'Get key'),
'link',function()if type(ax.GetKey)=='function'then ax.GetKey()return end if h:
Copy(tostring(S),true)then setStatus('Link copied. Paste it in your browser.',u.
Muted,'copy')else setStatus(tostring(S),u.Muted,'link')end end})end if ax.
Discord then table.insert(aM,{'Discord','discord',function()if h:Copy(tostring(
ax.Discord),true)then setStatus('Discord invite copied.',u.Muted,'copy')else
setStatus(tostring(ax.Discord),u.Muted,'link')end end})end if#aM>0 then local aN
=create('Frame',{Size=UDim2.new(1,0,0,38),BackgroundTransparency=1,LayoutOrder=6
,Parent=aE})create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,
SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,8),Parent=aN})local aO=#
aM for aP,aQ in ipairs(aM)do local aR=keyButton(aN,aP,aQ[1],aQ[2],false,38,aQ[3]
)aR.Size=UDim2.new(1/aO,-math.ceil(8*(aO-1)/aO),0,38)end end if ax.SaveKey~=
false then local aN=create('Frame',{Size=UDim2.new(1,0,0,16),
BackgroundTransparency=1,LayoutOrder=7,Parent=aE})create('UIListLayout',{
FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.
HorizontalAlignment.Center,VerticalAlignment=Enum.VerticalAlignment.Center,
SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,6),Parent=aN})local aO=
create('ImageLabel',{Size=UDim2.fromOffset(12,12),BackgroundTransparency=1,
ImageColor3=u.Muted,ScaleType=Enum.ScaleType.Fit,LayoutOrder=1,Parent=aN})if not
setIcon(aO,'lock')then aO:Destroy()end createLabel({Size=UDim2.new(0,0,1,0),
AutomaticSize=Enum.AutomaticSize.X,Text=tostring(ax.FooterText or
'Your key is remembered on this device'),TextSize=12,FontFace=w.Regular,
TextColor3=u.Muted,TextTruncate=Enum.TextTruncate.None,LayoutOrder=2,Parent=aN})
end local aN=false Z.Focused:Connect(function()aN=true W.Color=u.StrokeHover Y.
ImageColor3=u.Text end)Z.FocusLost:Connect(function(aO)aN=false W.Color=u.Stroke
Y.ImageColor3=u.Muted if aO then submit()end end)Z:GetPropertyChangedSignal(
'Text'):Connect(function()if _.Visible and not aH then _.Visible=false W.Color=
aN and u.StrokeHover or u.Stroke end end)setIcon(aF,'circle-check')aB.Parent=ay.
Parent or getGuiParent()fitCard()task.defer(fitCard)while not Q and not P do
task.wait(0.05)end aB:Destroy()if P then safeCall(ax.OnClose)return nil end h.
Key=Q safeCall(ax.OnSuccess,Q)return Q end function h:ClearSavedKey(ax,ay)local
az=h._keyFile if type(ax)=='table'or type(ay)=='table'then local aA,aB=keyFile(
type(ax)=='table'and ax or{},type(ay)=='table'and ay or nil)az=aB end if not az
then return false end local aA=pcall(function()if type(isfile)=='function'and
isfile(az)then if type(delfile)=='function'then delfile(az)else writefile(az,'')
end end end)return aA end local ax=h.Window local function windowWithExtras(ay,
az)local aA=ay==h and az or ay if type(aA)=='table'and type(aA.KeySystem)==
'table'and aA.KeySystem.Enabled~=false then local aB=h:KeySystem(aA.KeySystem,aA
)if not aB then while true do task.wait(3600)end end end local aB=ax(ay,az)if
type(aB)=='table'and type(aA)=='table'then aB.Key=h.Key local aC=aA.KeySystem if
type(aC)=='table'and aC.Enabled~=false and h._savedKeyUsed and aC.SavedNotice~=
false then h._savedKeyUsed=false task.delay(0.5,function()if not aB._destroyed
then aB:Notify({Title='Key accepted',Content='Using your saved key.',Type=
'Success',Icon='key-round',Duration=4})end end)end local aD=readHideList(aA.Hide
)if next(aD)then aB._hiddenParts=aD end aB:_applyParts()end return aB end for ay
,az in pairs(table.clone(h))do if az==ax then h[ay]=windowWithExtras end end end
do local function fits(au,av)local aw=typeof(av)for ax in string.gmatch(au,
'[^|]+')do if ax=='list'then if aw=='table'and(av[1]~=nil or next(av)==nil)then
return true end elseif ax==aw then return true end end return false end local 
function fromShorthand(au,...)local av=select('#',...)local aw=...if av==0 or(av
==1 and type(aw)~='function')then return nil end local ax,ay={},nil local az=1
for aA=1,av do local aB=select(aA,...)local aC=typeof(aB)if aC=='function'then
if ax.Callback==nil then ax.Callback=aB end elseif aC=='table'and not fits(
'list',aB)then ay=ay or{}for aD,aE in pairs(aB)do if ay[aD]==nil then ay[aD]=aE
end end elseif aB==nil then az+=1 else while au[az]and not fits(au[az][2],aB)do
az+=1 end local aD=au[az]if aD then ax[aD[1] ]=aB az+=1 end end end if ay then
for aA,aB in pairs(ay)do if ax[aA]==nil then ax[aA]=aB end end end return ax end
local au=false local av={__index=function(av,aw)if aw=='Value'and not au and
type(rawget(av,'Get'))=='function'then au=true local ax,ay=pcall(rawget(av,'Get'
),av)au=false if ax then return ay end end return nil end}local aw,ax={'Title',
'string'},{'Desc','string'}local ay={aw,{'Min','number'},{'Max','number'},{
'Value','number'}}local az={aw,{'Placeholder','string'}}i.SHORTHAND={Button={aw,
ax},Toggle={aw,{'Value','boolean'}},Slider=ay,Stepper=ay,Dropdown={aw,{'Values',
'list'},{'Value','string|number|list'}},Input=az,TextArea=az,Keybind={aw,{
'Value','string|EnumItem'}},ColorPicker={aw,{'Value','Color3'}},Paragraph={aw,ax
},Progress={aw,{'Value','number'}},Code={aw,{'Code','string'}},Group={aw,ax}}for
aA,aB in pairs(i.SHORTHAND)do local aC=K[aA]if type(aC)=='function'then local 
function shorthand(aD,...)local aE=fromShorthand(aB,...)local aF if aE then if
aA=='Dropdown'and type(aE.Value)=='table'and aE.Multi==nil then aE.Multi=true
end aF=aC(aD,aE)else aF=aC(aD,...)end if type(aF)=='table'and getmetatable(aF)==
nil and rawget(aF,'Value')==nil and type(rawget(aF,'Get'))=='function'then
setmetatable(aF,av)end return aF end for aD,aE in pairs(table.clone(K))do if aE
==aC then K[aD]=shorthand end end end end local function notifyShorthand(aA,aB,
aC,aD)if type(aA)~='string'or(aB==nil and aC==nil and aD==nil)then return aA end
local aE={Title=aA}local aF={aB,aC,aD}for aG=1,3 do local aH=aF[aG]if type(aH)==
'number'then aE.Duration=aH elseif type(aH)=='string'and aE.Content==nil then aE
.Content=aH elseif type(aH)=='string'then aE.Type=aH end end return aE end local
aA=aa.Notify aa.Notify=function(aB,aC,aD,aE,aF)return aA(aB,notifyShorthand(aC,
aD,aE,aF))end local aB=h.Notify h.Notify=function(aC,aD,aE,aF,aG)return aB(aC,
notifyShorthand(aD,aE,aF,aG))end local aC=h.Window local function 
windowShorthand(aD,aE,aF)if aD==h then if type(aE)=='string'then aE={Title=aE,
Author=type(aF)=='string'and aF or nil}end return aC(aD,aE)end if type(aD)==
'string'then return aC({Title=aD,Author=type(aE)=='string'and aE or nil})end
return aC(aD,aE)end for aD,aE in pairs(table.clone(h))do if aE==aC then h[aD]=
windowShorthand end end end local au={'Notify','Confirm','Dialog','Prompt',
'Popup','SetTheme','AddTheme','GetValue','SetValue','GetValues','SetValues',
'Copy','Destroy','Unload','Loop','Connect','OnUnload','OnError','GetErrors',
'ClearErrors','SetLanguage','SetLocalization','Translate','GetFlag','GetThemes',
'GetLanguage','SetErrorNotifications','Try','ReportError','PreloadIcons',
'LoadFont','SetAccent','GetAccent','SetFont','SetKeySource','GetKeyStatus',
'IsPremium','OnFlagChanged','ForGame','CheckVersion','RequireFunctions'}for av,
aw in ipairs(au)do local ax=h[aw]if type(ax)=='function'then h[aw]=function(ay,
...)if ay~=h then return ax(h,ay,...)end return ax(ay,...)end end end local 
function guardMethods(av,aw)for ax,ay in pairs(av)do if type(ax)=='string'and
type(ay)=='function'and ax:sub(1,1)~='_'then av[ax]=function(az,...)if type(az)
~='table'or getmetatable(az)~=av then error((
[[%s%s.%s(...) was called with a dot. Write %s:%s(...) with a colon instead.]]):
format(i.LOG_PREFIX,aw,ax,aw,ax),2)end return ay(az,...)end end end end
guardMethods(K,'Tab')guardMethods(aa,'Window')end end installFeatures()return h
