require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
ys,ll,yw=...
function dp2px(dpValue)
  local scale = activity.getResources().getDisplayMetrics().scaledDensity
  return dpValue * scale + 0.5
end

--defer
import "java.io.File"
function 写入文件(路径,内容)
  f=File(tostring(File(tostring(路径)).getParentFile())).mkdirs()
  io.open(tostring(路径),"w"):write(tostring(内容)):close()
end
function 文件是否存在(id)
  return File(id).exists()
end
if 文件是否存在("/data/data/"..activity.getPackageName().."/夜间模式.xml")==false then
  写入文件("/data/data/"..activity.getPackageName().."/夜间模式.xml","关闭")--#c7ffffff
 else
end
夜间模式=io.open("/data/data/"..activity.getPackageName().."/夜间模式.xml"):read("*a")
  if 夜间模式=="打开" then
    背景=0xFF191919
    背景2="#FF191919"
    卡片="#FF212121"
    底栏="#FF191919"
    文字=0xFFffffff
    顶栏部件=0xFFffffff
    强调色=文字
    顶栏顶栏="#FF191919"
    文字123=0xFFffffff
   else
    背景=0xFFFAFAFA
    卡片="#FFF0F0F0"
    背景2="#FFFAFAFA"
    底栏="#FFffffff"
    文字=0xff2c2c2c 
    文字123=0x8e000000
    强调色=0xff424242
      顶栏部件=io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")
    顶栏顶栏=io.open("/data/data/"..activity.getPackageName().."/顶栏颜色储存.xml"):read("*a")
  end
import "android.graphics.drawable.ColorDrawable"
function activity背景颜色(color)
  _window = activity.getWindow();
  _window.setBackgroundDrawable(ColorDrawable(color));
  _wlp = _window.getAttributes();
  _wlp.gravity = Gravity.BOTTOM;
  _wlp.width = WindowManager.LayoutParams.MATCH_PARENT;
  _wlp.height = WindowManager.LayoutParams.MATCH_PARENT;--WRAP_CONTENT
  _window.setAttributes(_wlp);
end
--该函数需设置布局后使用

--调用例子
 activity背景颜色(背景)
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
import "mods.tabfunc"--存储功能
ty=
{
  LinearLayout;
  layout_width="fill";
  layout_height="fill";
 -- background=backgroundc;
  orientation="vertical";
        {
      FrameLayout,
      layout_width=-1,
      layout_height=状态栏高度;
      {
        TextView;
        layout_height=状态栏高度;
        layout_width="-1";
        background=状态栏颜色;
        -- text="ASD ToolBox";
      };
      {
        TextView;
        layout_height=状态栏高度;
        layout_width="-1";
        background=状态栏遮罩色;
      };
    };
  {
    LinearLayout;
    id='mToolbar';
    layout_width='fill';--布局宽度
    layout_height="56dp";
    orientation="vertical";
    background=顶栏顶栏;
    {
      LinearLayout;
      layout_width="fill";
      orientation="horizontal";
      layout_height="56dp";
      -- elevation="3dp";       
      {
        LinearLayout;
        gravity="center";
        layout_width="56dp";
        layout_height="56dp";
        id="Sideslip";
        {
          ImageView;
          layout_height="28dp";
          src="png/__ic_fltbtn.png";
          id="Sideslip1";
          colorFilter=0xFFffffff;
          -- colorFilter=io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a");
          layout_width="25dp";
        };
      };
      {
        LinearLayout;
        layout_height="fill";
        layout_weight="1";
        orientation="horizontal";
        {
          TextView;
          text=ys.." "..yw;
          textColor=顶栏部件;
          layout_gravity="center";
          textSize="18sp";
          Typeface=字体("Product");
          id="标题";
        };
      };

    --[[  {
        LinearLayout;
        gravity="center";
        layout_width="55dp";
        layout_height="55dp";
        id="menu";
          {
        LinearLayout;
        layout_gravity="right";
        layout_width="0dp";
        layout_height="0dp";
        id="menu2";
      };
        {
          ImageView;
          layout_height="25dp";
          src="png/ic_dots_vertical.png";
          id="menu1";
          colorFilter="#ff000000";
          layout_width="25dp";
        };
      };]]
    

    };

  };
  {
    ListView;
    id="lv";
    layout_width="fill";
    layout_height="fill";
   DividerHeight=0;
   background=背景2,
  };
};


import "android.graphics.drawable.ColorDrawable"
import "com.androlua.LuaAdapter"
import "com.androlua.LuaDrawable"

















activity.setContentView(loadlayout(ty))



zyba=tonumber(ll)
--状态栏颜色(zyba)
mln=ll:match("0xFF(.+)")
zybs='#'..mln
zybw=tonumber("0x3F"..ll:match("0xFF(.+)"))

--设置视图("layout/tools-viewmdcolor")

ztskp={
  LinearLayout;
  layout_width="-1";
  layout_height="-2";
  orientation="vertical";
  onClick=function()end;
  {
    CardView;
    CardElevation="0dp";
    CardBackgroundColor="#FFE0E0E0";
    Radius="8dp";
    layout_width="-1";
    layout_height="128dp";
    layout_margin="16dp";
    layout_marginTop="8dp";
    layout_marginBottom="8dp";
    {
      CardView;
      CardElevation="0dp";
      CardBackgroundColor=backgroundc;
      Radius=dp2px(8)-2;
      layout_margin="2px";
      layout_width="-1";
      layout_height="-1";
      {
        LinearLayout;
        layout_width="-1";
        layout_height="-1";
        gravity="bottom";
        onClick=function()
          Snakebar("已复制颜色 "..bz.Text)
          复制文本(bz.Text)
        end;
        background=zybs;
        {
          RelativeLayout;
          layout_width="-1";
          layout_height="-2";
          {
            TextView;
            layout_height="-1";
            layout_width="-1";
            textColor="#ffffffff";
            textSize="14sp";
            gravity="right|bottom";
            text="基本色";
            layout_margin="16dp";
     Typeface=字体("Product");
            id="jbs";
          };
          {
            TextView;
            textColor="#ffffffff";
            textSize="16sp";
            layout_height="-1";
            gravity="left|bottom";
            layout_width="-1";
            layout_margin="16dp";
       Typeface=字体("Product");
            id="bz";
          };
          {
            LinearLayout;
            layout_height="-1";
            layout_width="-1";
            id="ripped";
          };
        };
      };
    };
  };
};

footerview =loadlayout(ztskp)
footerview.setLayoutParams(AbsListView.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,ViewGroup.LayoutParams.WRAP_CONTENT--[[dp2px(120)--[[+dp(56)]]))
lv.addHeaderView(footerview)

bz.setText(zybs)

   --[[ fh.setColorFilter(0xff212121)
    bt.setTextColor(0xff212121)
    jbs.setTextColor(0xff212121)
    bz.setTextColor(0xff212121)
  ]]

mml={
  LinearLayout;
  layout_width="-1";
  layout_height="-1";
  {
    CardView;
    CardElevation="0dp";
    CardBackgroundColor="#FFE0E0E0";
    Radius="8dp";
    layout_width="-1";
    layout_height="-2";
    layout_margin="16dp";
    layout_marginTop="8dp";
    layout_marginBottom="8dp";
    {
      CardView;
      CardElevation="0dp";
      CardBackgroundColor=backgroundc;
      Radius=dp2px(8)-2;
      layout_margin="2px";
      layout_width="-1";
      layout_height="-1";
      {
        LinearLayout;
        layout_width="-1";
        layout_height="72dp";
        gravity="left|center";
        id="ym";
        {
          TextView;
          layout_width="-1";
          layout_height="-1";
          textColor="#ff212121";
          textSize="16sp";
          padding="16dp";
          layout_weight="1";
          gravity="left|center";
          id="dm";
        Typeface=字体("Product");
        };
        {
          TextView;
          layout_width="-1";
          layout_height="-1";
          textColor="#ff212121";
          textSize="12sp";
          padding="8dp";
          layout_weight="1";
          gravity="right|top";
          id="md";
          Typeface=字体("Product");
        };
      };
    };
  };
};

adp=LuaAdapter(activity,mml)
function 添加项目(nr,sz)
  local zsml=nr:match("0xFF(.+)")
  local zsll='#'..zsml
  if sz=="50" or sz=="100" or sz=="200" or sz=="300" or sz=="400" or sz=="500" or sz=="600" or sz=="700" or sz=="800" or sz=="900" then
    if tonumber(sz)>=500 then
      zs=0xffffffff
     else
      zs=0xff212121
    end
   else
    if sz=="A100" or sz=="A200" then
      zs=0xff212121
     else
      zs=0xffffffff
    end
  end
  if sz=="500" then
    sz="基本色 500"
   elseif sz=="700" then
    sz="基本色深色 700"
   elseif sz=="A200" then
    sz="强调色 A200"
  end
  adp.add{
    dm={text=zsll,textColor=zs},
    ym={Background=ColorDrawable(tonumber(nr))},
    md={text=sz,textColor=zs}
  }
end

if ys=="红色" then
  添加项目("0xFFFFEBEE","50")
  添加项目("0xFFFFCDD2","100")
  添加项目("0xFFEF9A9A","200")
  添加项目("0xFFE57373","300")
  添加项目("0xFFEF5350","400")
  添加项目("0xFFF44336","500")
  添加项目("0xFFE53935","600")
  添加项目("0xFFD32F2F","700")
  添加项目("0xFFC62828","800")
  添加项目("0xFFB71C1C","900")
  添加项目("0xFFFF8A80","A100")
  添加项目("0xFFFF5252","A200")
  添加项目("0xFFFF1744","A400")
  添加项目("0xFFD50000","A700")
end
if ys=="粉色" then
  添加项目("0xFFFCE4EC","50")
  添加项目("0xFFF8BBD0","100")
  添加项目("0xFFF48FB1","200")
  添加项目("0xFFF06292","300")
  添加项目("0xFFEC407A","400")
  添加项目("0xFFE91E63","500")
  添加项目("0xFFD81B60","600")
  添加项目("0xFFC2185B","700")
  添加项目("0xFFAD1457","800")
  添加项目("0xFF880E4F","900")
  添加项目("0xFFFF80AB","A100")
  添加项目("0xFFFF4081","A200")
  添加项目("0xFFF50057","A400")
  添加项目("0xFFC51162","A700")
end
if ys=="紫色" then
  添加项目("0xFFF3E5F5","50")
  添加项目("0xFFE1BEE7","100")
  添加项目("0xFFCE93D8","200")
  添加项目("0xFFBA68C8","300")
  添加项目("0xFFAB47BC","400")
  添加项目("0xFF9C27B0","500")
  添加项目("0xFF8E24AA","600")
  添加项目("0xFF7B1FA2","700")
  添加项目("0xFF6A1B9A","800")
  添加项目("0xFF4A148C","900")
  添加项目("0xFFEA80FC","A100")
  添加项目("0xFFE040FB","A200")
  添加项目("0xFFD500F9","A400")
  添加项目("0xFFAA00FF","A700")
end
if ys=="深紫" then
  添加项目("0xFFEDE7F6","50")
  添加项目("0xFFD1C4E9","100")
  添加项目("0xFFB39DDB","200")
  添加项目("0xFF9575CD","300")
  添加项目("0xFF7E57C2","400")
  添加项目("0xFF673AB7","500")
  添加项目("0xFF5E35B1","600")
  添加项目("0xFF512DA8","700")
  添加项目("0xFF4527A0","800")
  添加项目("0xFF311B92","900")
  添加项目("0xFFB388FF","A100")
  添加项目("0xFF7C4DFF","A200")
  添加项目("0xFF651FFF","A400")
  添加项目("0xFF6200EA","A700")
end
if ys=="靛蓝" then
  添加项目("0xFFE8EAF6","50")
  添加项目("0xFFC5CAE9","100")
  添加项目("0xFF9FA8DA","200")
  添加项目("0xFF7986CB","300")
  添加项目("0xFF5C6BC0","400")
  添加项目("0xFF3F51B5","500")
  添加项目("0xFF3949AB","600")
  添加项目("0xFF303F9F","700")
  添加项目("0xFF283593","800")
  添加项目("0xFF1A237E","900")
  添加项目("0xFF8C9EFF","A100")
  添加项目("0xFF536DFE","A200")
  添加项目("0xFF3D5AFE","A400")
  添加项目("0xFF304FFE","A700")
end
if ys=="蓝色" then
  添加项目("0xFFE3F2FD","50")
  添加项目("0xFFBBDEFB","100")
  添加项目("0xFF90CAF9","200")
  添加项目("0xFF64B5F6","300")
  添加项目("0xFF42A5F5","400")
  添加项目("0xFF2196F3","500")
  添加项目("0xFF1E88E5","600")
  添加项目("0xFF1976D2","700")
  添加项目("0xFF1565C0","800")
  添加项目("0xFF0D47A1","900")
  添加项目("0xFF82B1FF","A100")
  添加项目("0xFF448AFF","A200")
  添加项目("0xFF2979FF","A400")
  添加项目("0xFF2962FF","A700")
end
if ys=="亮蓝" then
  添加项目("0xFFE1F5FE","50")
  添加项目("0xFFB3E5FC","100")
  添加项目("0xFF81D4FA","200")
  添加项目("0xFF4FC3F7","300")
  添加项目("0xFF29B6F6","400")
  添加项目("0xFF03A9F4","500")
  添加项目("0xFF039BE5","600")
  添加项目("0xFF0288D1","700")
  添加项目("0xFF0277BD","800")
  添加项目("0xFF01579B","900")
  添加项目("0xFF80D8FF","A100")
  添加项目("0xFF40C4FF","A200")
  添加项目("0xFF00B0FF","A400")
  添加项目("0xFF0091EA","A700")
end
if ys=="青色" then
  添加项目("0xFFE0F7FA","50")
  添加项目("0xFFB2EBF2","100")
  添加项目("0xFF80DEEA","200")
  添加项目("0xFF4DD0E1","300")
  添加项目("0xFF26C6DA","400")
  添加项目("0xFF00BCD4","500")
  添加项目("0xFF00ACC1","600")
  添加项目("0xFF0097A7","700")
  添加项目("0xFF00838F","800")
  添加项目("0xFF006064","900")
  添加项目("0xFF84FFFF","A100")
  添加项目("0xFF18FFFF","A200")
  添加项目("0xFF00E5FF","A400")
  添加项目("0xFF00B8D4","A700")
end
if ys=="鸭绿" then
  添加项目("0xFFE0F2F1","50")
  添加项目("0xFFB2DFDB","100")
  添加项目("0xFF80CBC4","200")
  添加项目("0xFF4DB6AC","300")
  添加项目("0xFF26A69A","400")
  添加项目("0xFF009688","500")
  添加项目("0xFF00897B","600")
  添加项目("0xFF00796B","700")
  添加项目("0xFF00695C","800")
  添加项目("0xFF004D40","900")
  添加项目("0xFFA7FFEB","A100")
  添加项目("0xFF64FFDA","A200")
  添加项目("0xFF1DE9B6","A400")
  添加项目("0xFF00BFA5","A700")
end
if ys=="绿色" then
  添加项目("0xFFE8F5E9","50")
  添加项目("0xFFC8E6C9","100")
  添加项目("0xFFA5D6A7","200")
  添加项目("0xFF81C784","300")
  添加项目("0xFF66BB6A","400")
  添加项目("0xFF4CAF50","500")
  添加项目("0xFF43A047","600")
  添加项目("0xFF388E3C","700")
  添加项目("0xFF2E7D32","800")
  添加项目("0xFF1B5E20","900")
  添加项目("0xFFB9F6CA","A100")
  添加项目("0xFF69F0AE","A200")
  添加项目("0xFF00E676","A400")
  添加项目("0xFF00C853","A700")
end
if ys=="亮绿" then
  添加项目("0xFFF1F8E9","50")
  添加项目("0xFFDCEDC8","100")
  添加项目("0xFFC5E1A5","200")
  添加项目("0xFFAED581","300")
  添加项目("0xFF9CCC65","400")
  添加项目("0xFF8BC34A","500")
  添加项目("0xFF7CB342","600")
  添加项目("0xFF689F38","700")
  添加项目("0xFF558B2F","800")
  添加项目("0xFF33691E","900")
  添加项目("0xFFCCFF90","A100")
  添加项目("0xFFB2FF59","A200")
  添加项目("0xFF76FF03","A400")
  添加项目("0xFF64DD17","A700")
end
if ys=="青柠" then
  添加项目("0xFFF9FBE7","50")
  添加项目("0xFFF0F4C3","100")
  添加项目("0xFFE6EE9C","200")
  添加项目("0xFFDCE775","300")
  添加项目("0xFFD4E157","400")
  添加项目("0xFFCDDC39","500")
  添加项目("0xFFC0CA33","600")
  添加项目("0xFFAFB42B","700")
  添加项目("0xFF9E9D24","800")
  添加项目("0xFF827717","900")
  添加项目("0xFFF4FF81","A100")
  添加项目("0xFFEEFF41","A200")
  添加项目("0xFFC6FF00","A400")
  添加项目("0xFFAEEA00","A700")
end
if ys=="黄色" then
  添加项目("0xFFFFFDE7","50")
  添加项目("0xFFFFF9C4","100")
  添加项目("0xFFFFF59D","200")
  添加项目("0xFFFFF176","300")
  添加项目("0xFFFFEE58","400")
  添加项目("0xFFFFEB3B","500")
  添加项目("0xFFFDD835","600")
  添加项目("0xFFFBC02D","700")
  添加项目("0xFFF9A825","800")
  添加项目("0xFFF57F17","900")
  添加项目("0xFFFFFF8D","A100")
  添加项目("0xFFFFFF00","A200")
  添加项目("0xFFFFEA00","A400")
  添加项目("0xFFFFD600","A700")
end
if ys=="琥珀" then
  添加项目("0xFFFFF8E1","50")
  添加项目("0xFFFFECB3","100")
  添加项目("0xFFFFE082","200")
  添加项目("0xFFFFD54F","300")
  添加项目("0xFFFFCA28","400")
  添加项目("0xFFFFC107","500")
  添加项目("0xFFFFB300","600")
  添加项目("0xFFFFA000","700")
  添加项目("0xFFFF8F00","800")
  添加项目("0xFFFF6F00","900")
  添加项目("0xFFFFE57F","A100")
  添加项目("0xFFFFD740","A200")
  添加项目("0xFFFFC400","A400")
  添加项目("0xFFFFAB00","A700")
end
if ys=="橙色" then
  添加项目("0xFFFFF3E0","50")
  添加项目("0xFFFFE0B2","100")
  添加项目("0xFFFFCC80","200")
  添加项目("0xFFFFB74D","300")
  添加项目("0xFFFFA726","400")
  添加项目("0xFFFF9800","500")
  添加项目("0xFFFB8C00","600")
  添加项目("0xFFF57C00","700")
  添加项目("0xFFEF6C00","800")
  添加项目("0xFFE65100","900")
  添加项目("0xFFFFD180","A100")
  添加项目("0xFFFFAB40","A200")
  添加项目("0xFFFF9100","A400")
  添加项目("0xFFFF6D00","A700")
end
if ys=="深橙" then
  添加项目("0xFFFBE9E7","50")
  添加项目("0xFFFFCCBC","100")
  添加项目("0xFFFFAB91","200")
  添加项目("0xFFFF8A65","300")
  添加项目("0xFFFF7043","400")
  添加项目("0xFFFF5722","500")
  添加项目("0xFFF4511E","600")
  添加项目("0xFFE64A19","700")
  添加项目("0xFFD84315","800")
  添加项目("0xFFBF360C","900")
  添加项目("0xFFFF9E80","A100")
  添加项目("0xFFFF6E40","A200")
  添加项目("0xFFFF3D00","A400")
  添加项目("0xFFDD2C00","A700")
end
if ys=="棕色" then
  添加项目("0xFFEFEBE9","50")
  添加项目("0xFFD7CCC8","100")
  添加项目("0xFFBCAAA4","200")
  添加项目("0xFFA1887F","300")
  添加项目("0xFF8D6E63","400")
  添加项目("0xFF795548","500")
  添加项目("0xFF6D4C41","600")
  添加项目("0xFF5D4037","700")
  添加项目("0xFF4E342E","800")
  添加项目("0xFF3E2723","900")
end
if ys=="灰色" then
  添加项目("0xFFFAFAFA","50")
  添加项目("0xFFF5F5F5","100")
  添加项目("0xFFEEEEEE","200")
  添加项目("0xFFE0E0E0","300")
  添加项目("0xFFBDBDBD","400")
  添加项目("0xFF9E9E9E","500")
  添加项目("0xFF757575","600")
  添加项目("0xFF616161","700")
  添加项目("0xFF424242","800")
  添加项目("0xFF212121","900")
end
if ys=="蓝灰" then
  添加项目("0xFFECEFF1","50")
  添加项目("0xFFCFD8DC","100")
  添加项目("0xFFB0BEC5","200")
  添加项目("0xFF90A4AE","300")
  添加项目("0xFF78909C","400")
  添加项目("0xFF607D8B","500")
  添加项目("0xFF546E7A","600")
  添加项目("0xFF455A64","700")
  添加项目("0xFF37474F","800")
  添加项目("0xFF263238","900")
end

lv.Adapter=adp
lv.onItemClick=function(l,v,p,i)
  xm=v.Tag.dm.Text
  print("已复制颜色 "..xm)  
  --先导入包
import "android.content.*"
activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(xm)
end
function 波纹(id,颜色)
  import "android.content.res.ColorStateList"local attrsArray = {android.R.attr.selectableItemBackgroundBorderless}
  local typedArray =activity.obtainStyledAttributes(attrsArray)
  ripple=typedArray.getResourceId(0,0)
  Pretend=activity.Resources.getDrawable(ripple)
  Pretend.setColor(ColorStateList(int[0].class{int{}},int{颜色}))
  id.setBackground(Pretend.setColor(ColorStateList(int[0].class{int{}},int{颜色})))
end
Sideslip.onClick=function(v)
  activity.finish()
--相当于FusionAPP的退出页面与退出程序 
  end
activity.ActionBar.hide()
波纹(Sideslip,0xFF7F7F7F)
--波纹(menu,0xFF7F7F7F)

import "com.nirenr.Color"
import "android.graphics.Color"
--menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
if 夜间模式=="打开" then
  
  else
  import "com.nirenr.Color"
import "android.graphics.Color"
--menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

  end