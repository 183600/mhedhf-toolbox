require "import"
import "android.widget.*"
import "android.view.*"
import "android.widget.LinearLayout"
import "android.widget.TextView"
import "android.app.AlertDialog"
import "android.text.InputType"
import "android.R$array"
import "android.app.VoiceInteractor$Prompt"
import "android.view.View$OnFocusChangeListener"
import "android.widget.Button"
import "android.R$id"
import "com.androlua.LuaEditor"
import "android.widget.EditText"
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
activity.setTitle("生成卡密系统")
x=false
activity.ActionBar.setDisplayHomeAsUpEnabled(true)--true打开,false关闭
onOptionsItemSelected=function()--点击事件
  activity.finish()--关闭当前窗口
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
  顶栏顶栏="#FF191919"
  文字123=0xFFffffff
 else
  背景=0xFFFAFAFA
  卡片="#FFF0F0F0"
  底栏="#FFffffff"
  文字=0xff2c2c2c
  文字123=0x8e000000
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
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
import "mods.tabfunc"--存储功能
activity.setContentView(loadlayout({
  LinearLayout;
  layout_height="fill";
  orientation="vertical";
  layout_width="fill";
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
          text=activity.Title;
          textColor=顶栏部件;
          layout_gravity="center";
          textSize="18sp";
          Typeface=字体("Product");
          id="标题";
        };
      };


    };

  };
  {
    CardView,
    layout_width="match_parent",
    layout_height="52dp",
    cardElevation="0dp",
    radius="8dp";
    --layout_marginTop='0dp';
    layout_margin="18dp";
    Elevation="0dp";
    backgroundColor=卡片;
    {
      LinearLayout;
      layout_width="fill";
      layout_gravity="center";
      gravity="center";
      {
        TextView;
        id="buge";
        textSize="22sp";
        Typeface=字体("Product2");
        text="个数:100";
        textColor=文字;
      };
      --[[{
      TextView;
      textSize="25";
      text="丨";
      Typeface=字体("Product2");
    };]]
      {
        TextView;
        id="buwe";
        textSize="22sp";
        text=" 位数:9";
        Typeface=字体("Product2");
        textColor=文字;
      };
    };
  };
  {
    CardView;--卡片控件
    id="floatbuttonm";
    layout_gravity="center";
    -- layout_gravity='bottom|right';--子控件在父布局中的对齐方式
    CardElevation='3dp';--卡片阴影
    layout_width='60dp';--卡片宽度
    layout_height='60dp';--卡片高
    radius='30dp';--卡片圆角    
    CardBackgroundColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");--卡片背景颜色--#F17F42
    {
      LinearLayout;
      orientation="horizontal";
      layout_gravity="center";
      Gravity="center",
      id="bs";
      {
        ImageView;
        layout_margin="10dp";
        -- layout_marginLeft="36dp";
        layout_width="27dp";
        ColorFilter=0xffffffff;--给图标上色
        layout_gravity="center";
        src="png/qwe.png";--获得当前网页的图标   ;
        layout_height="27dp";
      };
    };
  };
  {
    CardView,
    layout_width="match_parent",
    layout_height="match_parent",
    cardElevation="0dp",
    radius="8dp";
    --layout_marginTop='0dp';
    layout_margin="18dp";
    Elevation="0dp";
    backgroundColor=卡片;
    {
      LuaEditor;
      text="待生成";
      id="ler";
      background=卡片;
      textColor=文字;
      Typeface=字体("Product2");
    };
  };
}
))



--[[
思路君
*百无聊赖ing*
]]--





--函数:输出一个卡密
--此处感谢君莫笑(q:3354701475)大佬的修改
function rand(len)
  local array = {"0","1","2","3","4","5","6","7","8","9","0","1","2","3","4","5","6","7","8","9","0","1","2","3","4","5","6","7","8","9","0","1","2","3","4","5","6","7","8","9","a","b","c","d","e","f","g","h","i","j","k","l","m","n","o","p","q","r","s","t","u","v","w","x","y","z","A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","X","Y","Z"}
  --表里有4个0~9(不然都是字母,*滑稽*),a~z,A~Z
  local str = ""
  for i = 1, len do
    local num = math.random(1, #array)--取一个随机数
    str = str .. array[num]
  end
  return str
end



local ge=100--个数
local we=9--位数


bs.onClick=function(v)
  local kami ={}--建立空表
  kl=""
  for i= 1, ge do
    kami[i]=rand(we)--写入数据
  end
  for p= 1, ge do
    kl=kl..kami[p].."\n"
  end
  ler.Text=kl
end



buge.onClick=function(v)
  bugebj={
    LinearLayout;
    orientation="vertical";
    Focusable=true,
    FocusableInTouchMode=true,
    {
      TextView;
      id="Prompt",
      textSize="20sp",
      layout_marginTop="10dp";
      layout_marginLeft="3dp",
      layout_width="80%w";
      Typeface=字体("Product2");
      layout_gravity="center",
      text="生成的卡密个数:";
    };
    {
      EditText;
      hint="输入";
      layout_marginTop="5dp";
      Typeface=字体("Product2");
      layout_width="80%w";
      layout_gravity="center";
      InputType="number";
      id="edit";
    };
  };

  AlertDialog.Builder(this)
  .setView(loadlayout(bugebj))
  .setPositiveButton("确定",{
    onClick=function(v)
      if #edit.text==0 then
        print("不能为0")
       else
        ge=edit.Text
        buge.Text="个数："..ge
      end
    end})
  .setNegativeButton("取消",nil)
  .show()
  import "android.view.View$OnFocusChangeListener"
  edit.setOnFocusChangeListener(OnFocusChangeListener{
    onFocusChange=function(v,hasFocus)
      if hasFocus then
        Prompt.setTextColor(0xFD009688)
      end
    end})
end

buwe.onClick=function(v)
  buwebj={
    LinearLayout;
    orientation="vertical";
    Focusable=true,
    FocusableInTouchMode=true,
    {
      TextView;
      id="Prompt",
      textSize="20sp",
      layout_marginTop="10dp";
      layout_marginLeft="3dp",
      layout_width="80%w";
      layout_gravity="center",
      Typeface=字体("Product2");
      text="单个卡密的位数:";
    };
    {
      EditText;
      hint="输入";
      layout_marginTop="5dp";
      layout_width="80%w";
      Typeface=字体("Product2");
      layout_gravity="center";
      InputType="number";
      id="weedit";
    --  text=buwe.Text;
    };
  };

  AlertDialog.Builder(this)
  .setView(loadlayout(buwebj))
  .setPositiveButton("确定",{
    onClick=function(v)
      if #edit.text==0 then
        print("不能为0")
       else
        we=weedit.Text
        buwe.Text="位数："..we..""
      end
    end})
  .setNegativeButton("取消",nil)
  .show()
  import "android.view.View$OnFocusChangeListener"
  weedit.setOnFocusChangeListener(OnFocusChangeListener{
    onFocusChange=function(v,hasFocus)
      if hasFocus then
        Prompt.setTextColor(0xFD009688)
      end
    end})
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
波纹(bs,0xFF7F7F7F)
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