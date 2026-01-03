require "import"
import "android.widget.*"
import "android.view.*"
import "mods.tabfunc"--存储功能
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
x=false
activity.ActionBar.setDisplayHomeAsUpEnabled(true)--true打开,false关闭
onOptionsItemSelected=function()--点击事件
  activity.finish()--关闭当前窗口
end
--标题
activity.setTitle('设置')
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
  activity.setTheme(android.R.style.Theme_Material)
 else
  背景=0xFFFAFAFA
  卡片="#FFF0F0F0"
  底栏="#FFffffff"
  文字=0xFF212121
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
状态栏颜色=顶栏顶栏
状态栏高度=activity.getResources().getDimensionPixelSize(luajava.bindClass("com.android.internal.R$dimen")().status_bar_height)
状态栏遮罩色="#70000000"
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
st=
{
  LinearLayout;--线性布局
  Orientation='vertical';--布局方向
  layout_width='fill';--布局宽度
  layout_height='fill';--布局高度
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
    ScrollView,--纵向滚动
    layout_width='fill';--宽
    layout_height='fill';--高
    id="qrhv";
    {
      LinearLayout;--线性布局
      Orientation='vertical';--布局方向
      layout_width='fill';--布局宽度
      layout_height='fill';--布局高度

      {
        CardView;
        layout_margin='2dp';
        layout_marginTop='3dp';
        layout_gravity='center';
        CardElevation='-1';
        layout_width='96%w';
        CardBackgroundColor='#00000000';
        layout_height='45dp';
        radius='8dp';
        -- CardBackgroundColor='#9fffffff';
        id='gfwz';
        {
          ImageView;
          src='png/tbs.png';
          layout_width='25dp';
          layout_height='25dp';
          layout_gravity='left|center';
          layout_margin='8dp';
          ColorFilter=文字;--给图标上色
        };
        {
          TextView;
          -- layout_width='wrap';
          layout_height='fill';
          layout_marginLeft='52dp';
          Gravity='left|center';
          textColor=文字;
          text='应用内浏览';
          textSize='17sp';
        };
        {
          Switch;
          layout_gravity='right|center';
          id="网页加载使用内部浏览器";
          layout_marginRight='6dp';
        };
      };

      {
        CardView;
        layout_margin='2dp';
        layout_marginTop='3dp';
        layout_gravity='center';
        CardElevation='-1';
        layout_width='96%w';
        layout_height='45dp';
        CardBackgroundColor='#00000000';
        radius='8dp';
        -- CardBackgroundColor='#9fffffff';
        id='隐藏侧滑栏顶部标题Card';
        {
          ImageView;
          src='png/qwetyi.png';
          layout_width='25dp';
          layout_height='25dp';
          layout_gravity='left|center';
          layout_margin='8dp';
          ColorFilter=文字;--给图标上色
        };
        {
          TextView;
          -- layout_width='wrap';
          layout_height='fill';
          layout_marginLeft='52dp';
          Gravity='left|center';
          textColor=文字;
          text='隐藏侧滑栏顶部标题';
          textSize='17sp';
        };
        {
          Switch;
          layout_gravity='right|center';
          id="隐藏侧q";
          layout_marginRight='6dp';
        };
      };
      {
        CardView;
        layout_margin='2dp';
        layout_marginTop='3dp';
        layout_gravity='center';
        CardElevation='-1';
        layout_width='96%w';
        layout_height='45dp';
        CardBackgroundColor='#00000000';
        radius='8dp';
        -- CardBackgroundColor='#9fffffff';
        id='顶栏诗句';
        {
          ImageView;
          src='png/qwetyi.png';
          layout_width='25dp';
          layout_height='25dp';
          layout_gravity='left|center';
          layout_margin='8dp';
          ColorFilter=文字;--给图标上色
        };
        {
          TextView;
          -- layout_width='wrap';
          layout_height='fill';
          layout_marginLeft='52dp';
          Gravity='left|center';
          textColor=文字;
          text='隐藏顶栏诗句';
          textSize='17sp';
        };
        {
          Switch;
          layout_gravity='right|center';
          id="顶栏诗句Switch";
          layout_marginRight='6dp';
        };
      };
      {
        CardView;
        layout_margin='2dp';
        layout_marginTop='3dp';
        layout_gravity='center';
        CardElevation='-1';
        layout_width='96%w';
        layout_height='45dp';
        CardBackgroundColor='#00000000';
        radius='8dp';
        -- CardBackgroundColor='#9fffffff';
        id='把工具页面当做主页';
        {
          ImageView;
          src='png/home_black.png';
          layout_width='25dp';
          layout_height='25dp';
          layout_gravity='left|center';
          layout_margin='8dp';
          ColorFilter=文字;--给图标上色
        };
        {
          TextView;
          -- layout_width='wrap';
          layout_height='fill';
          layout_marginLeft='52dp';
          Gravity='left|center';
          textColor=文字;
          text='把工具页面当做主页';
          textSize='17sp';
        };
        {
          Switch;
          layout_gravity='right|center';
          id="把工具页面当做主页Switch";
          layout_marginRight='6dp';
        };
      };
      {
        CardView;
        layout_margin='2dp';
        layout_marginTop='3dp';
        layout_gravity='center';
        CardElevation='-1';
        layout_width='96%w';
        layout_height='45dp';
        CardBackgroundColor='#00000000';
        radius='8dp';
        -- CardBackgroundColor='#9fffffff';
        id='顶栏诗句';
        {
          ImageView;
          src='png/qwetyi.png';
          layout_width='25dp';
          layout_height='25dp';
          layout_gravity='left|center';
          layout_margin='8dp';
          ColorFilter=文字;--给图标上色
        };
        {
          TextView;
          -- layout_width='wrap';
          layout_height='fill';
          layout_marginLeft='52dp';
          Gravity='left|center';
          textColor=文字;
          text='隐藏底栏';
          textSize='17sp';
        };
        {
          Switch;
          layout_gravity='right|center';
          id="隐藏底栏Switch";
          layout_marginRight='6dp';
        };
      };
 
      {
        CardView;
        layout_margin='2dp';
        layout_marginTop='3dp';
        layout_gravity='center';
        CardElevation='-1';
        layout_width='96%w';
        CardBackgroundColor='#00000000';
        layout_height='45dp';
        radius='8dp';
        -- CardBackgroundColor='#9fffffff';
        id='gfwz';
        {
          ImageView;
          src='png/black.png';
          layout_width='25dp';
          layout_height='25dp';
          layout_gravity='left|center';
          layout_margin='8dp';
          ColorFilter=文字;--给图标上色
        };
        {
          TextView;
          -- layout_width='wrap';
          layout_height='fill';
          layout_marginLeft='52dp';
          Gravity='left|center';
          textColor=文字;
          text='跟随系统夜间模式';
          textSize='17sp';
        };
        {
          Switch;
          layout_gravity='right|center';
          id="跟随系统夜间模式Switch";
          layout_marginRight='6dp';
        };
      };

      --[[ {
    CardView;
    layout_margin='2dp';
    layout_marginTop='3dp';
    layout_gravity='center';
    CardElevation='-1';
    layout_width='96%w';
    layout_height='45dp';
    CardBackgroundColor='#00000000';
    radius='8dp';
    -- CardBackgroundColor='#9fffffff';
    id='顶栏诗句';
    {
      ImageView;
      src='fanyi/img/recording_change.png';
      layout_width='25dp';
      layout_height='25dp';
      layout_gravity='left|center';
      layout_margin='8dp';
      ColorFilter=文字;--给图标上色
    };
    {
      TextView;
      -- layout_width='wrap';
      layout_height='fill';
      layout_marginLeft='52dp';
      Gravity='left|center';
      textColor=文字;
      text='标题随页面变换';
      textSize='17sp';
    };
    {
      Switch;
      layout_gravity='right|center';
      id="标题随页面变换Switch";
      layout_marginRight='6dp';
    };
  };]]
      {
        CardView;
        layout_margin='2dp';
        layout_marginTop='3dp';
        layout_gravity='center';
        CardElevation='-1';
        layout_width='96%w';
        CardBackgroundColor='#00000000';
        layout_height='45dp';
        radius='8dp';
        id='关于';
        {
          ImageView;
          src='png/lou.png';
          layout_width='25dp';
          layout_height='25dp';
          layout_gravity='left|center';
          layout_margin='8dp';
          ColorFilter=文字;--给图标上色
        };
        {
          TextView;
          -- layout_width='wrap';
          layout_height='fill';
          layout_marginLeft='52dp';
          Gravity='left|center';
          textColor=文字;
          text='关于';
          textSize='17sp';
        };
        --[[ {
              ImageView;
              src='imgs/right.png';
              layout_width='25dp';
              layout_height='25dp';
              layout_gravity='right|center';
              layout_margin='8dp';
              ColorFilter=0xFF212121;--给图标上色
            };]]
      };
    };
  };
};
activity.setContentView(loadlayout(st))
import "java.io.File"
function 写入文件(路径,内容)
  f=File(tostring(File(tostring(路径)).getParentFile())).mkdirs()
  io.open(tostring(路径),"w"):write(tostring(内容)):close()
end
import "java.io.*"
file,err=io.open("/data/data/"..activity.getPackageName().."/是否应用内打开.xml")
if err==nil then
  应用内浏览=io.open("/data/data/"..activity.getPackageName().."/是否应用内打开.xml"):read("*a")
  if 应用内浏览=="打开" then
    网页加载使用内部浏览器.setChecked(true)
   else
    网页加载使用内部浏览器.setChecked(false)
  end
 else

end
网页加载使用内部浏览器.setOnCheckedChangeListener{
  onCheckedChanged=function(g,c)
    if c==true then
      --print("已开启")
      写入文件("/data/data/"..activity.getPackageName().."/是否应用内打开.xml","打开")
     else
      写入文件("/data/data/"..activity.getPackageName().."/是否应用内打开.xml","关闭")
    end
  end}
function 波纹(id,颜色)
  import "android.content.res.ColorStateList"local attrsArray = {android.R.attr.selectableItemBackgroundBorderless}
  local typedArray =activity.obtainStyledAttributes(attrsArray)
  ripple=typedArray.getResourceId(0,0)
  Pretend=activity.Resources.getDrawable(ripple)
  Pretend.setColor(ColorStateList(int[0].class{int{}},int{颜色}))
  id.setBackground(Pretend.setColor(ColorStateList(int[0].class{int{}},int{颜色})))
end
--波纹(关于,0xFF7F7F7F)--0xFF7F7F7F
关于.onClick=function()
  -- 写入文件("/data/data/"..activity.getPackageName().."/功能数量.xml",#on_pickedup)
  activity.newActivity('guan')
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
--Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
import "java.io.*"
file,err=io.open("/data/data/"..activity.getPackageName().."/顶栏诗句.xml")
if err==nil then
  cggghhh=io.open("/data/data/"..activity.getPackageName().."/隐藏侧滑栏顶部标题.xml"):read("*a")
  if cggghhh=="打开" then
    隐藏侧q.setChecked(true)
   else
    隐藏侧q.setChecked(false)
  end
 else

end
隐藏侧q.setOnCheckedChangeListener{
  onCheckedChanged=function(g,c)
    if c==true then
      --print("已开启")
      写入文件("/data/data/"..activity.getPackageName().."/隐藏侧滑栏顶部标题.xml","打开")
     else
      写入文件("/data/data/"..activity.getPackageName().."/隐藏侧滑栏顶部标题.xml","关闭")
    end
    activity.result{"变更"}
    activity.finish()
  end}

if err==nil then
  隐藏侧滑栏顶部标题=io.open("/data/data/"..activity.getPackageName().."/顶栏诗句.xml"):read("*a")
  if 隐藏侧滑栏顶部标题=="打开" then
    顶栏诗句Switch.setChecked(true)
   else
    顶栏诗句Switch.setChecked(false)
  end
 else

end
顶栏诗句Switch.setOnCheckedChangeListener{
  onCheckedChanged=function(g,c)
    if c==true then
      --print("已开启")
      写入文件("/data/data/"..activity.getPackageName().."/顶栏诗句.xml","打开")
     else
      写入文件("/data/data/"..activity.getPackageName().."/顶栏诗句.xml","关闭")
    end
    activity.result{"变更"}
    activity.finish()
  end}
if err==nil then
  把工具页面当做主页=io.open("/data/data/"..activity.getPackageName().."/把工具页面当做主页.xml"):read("*a")
  if 把工具页面当做主页=="打开" then
    把工具页面当做主页Switch.setChecked(true)
   else
    把工具页面当做主页Switch.setChecked(false)
  end
 else

end
把工具页面当做主页Switch.setOnCheckedChangeListener{
  onCheckedChanged=function(g,c)
    if c==true then
      --print("已开启")
      写入文件("/data/data/"..activity.getPackageName().."/把工具页面当做主页.xml","打开")
     else
      写入文件("/data/data/"..activity.getPackageName().."/把工具页面当做主页.xml","关闭")
    end
  end}
if err==nil then
  隐藏底栏=io.open("/data/data/"..activity.getPackageName().."/隐藏底栏.xml"):read("*a")
  if 隐藏底栏=="打开" then
    隐藏底栏Switch.setChecked(true)
   else
    隐藏底栏Switch.setChecked(false)
  end
 else

end
隐藏底栏Switch.setOnCheckedChangeListener{
  onCheckedChanged=function(g,c)
    if c==true then
      --print("已开启")
      写入文件("/data/data/"..activity.getPackageName().."/隐藏底栏.xml","打开")
     else
      写入文件("/data/data/"..activity.getPackageName().."/隐藏底栏.xml","关闭")
    end
    activity.result{"变更"}
    activity.finish()
  end}
if err==nil then
  是否启动时更新=io.open("/data/data/"..activity.getPackageName().."/是否启动时更新.xml"):read("*a")
  if 是否启动时更新=="打开" then
    是否启动时更新Switch.setChecked(true)
   else
    是否启动时更新Switch.setChecked(false)
  end
 else

end
是否启动时更新Switch.setOnCheckedChangeListener{
  onCheckedChanged=function(g,c)
    if c==true then
      --print("已开启")
      写入文件("/data/data/"..activity.getPackageName().."/是否启动时更新.xml","打开")
     else
      写入文件("/data/data/"..activity.getPackageName().."/是否启动时更新.xml","关闭")
    end
  end}
if err==nil then
  跟随系统夜间模式=io.open("/data/data/"..activity.getPackageName().."/跟随系统夜间模式.xml"):read("*a")
  if 跟随系统夜间模式=="打开" then
    跟随系统夜间模式Switch.setChecked(true)
   else
    跟随系统夜间模式Switch.setChecked(false)
  end
 else

end
跟随系统夜间模式Switch.setOnCheckedChangeListener{
  onCheckedChanged=function(g,c)
    if c==true then
      --print("已开启")
      写入文件("/data/data/"..activity.getPackageName().."/跟随系统夜间模式.xml","打开")
     else
      写入文件("/data/data/"..activity.getPackageName().."/跟随系统夜间模式.xml","关闭")
    end
  end}

if 夜间模式=="打开" then

 else
  import "com.nirenr.Color"
  import "android.graphics.Color"
  --menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
  Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

end