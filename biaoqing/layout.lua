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

--调用例子
 activity背景颜色(背景)
--布局表中调用
import "android.graphics.Typeface"
function 字体(t)
  return Typeface.createFromFile(File(activity.getLuaDir().."/res/"..t..".ttf"))
end
状态栏颜色=顶栏顶栏
状态栏高度=activity.getResources().getDimensionPixelSize(luajava.bindClass("com.android.internal.R$dimen")().status_bar_height)
状态栏遮罩色="#70000000"
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
--import "mods.tabfunc"--存储功能
layout={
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
          src="abc_ic_ab_back_mtrl_am_alpha.png";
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
          text="表情制作";
          textColor=顶栏部件;
          layout_gravity="center";
          textSize="18sp";
          Typeface=字体("Product");
          id="标题";
        };
      };

   {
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
          src="abc_ic_menu_moreoverflow_mtrl_alpha.png";
          id="menu1";
          colorFilter=0xFFffffff;
          layout_width="25dp";
        };
      };
    

    };

  };
{
  LinearLayout;
  layout_height="fill";
  orientation="vertical";
  layout_width="fill";
  id="grid2";
  {
    GridView;
  --  layout_marginTop="2%h";
    id="grid";
    verticalSpacing="0dp";
 --   background=背景;
    fastScrollEnabled=true;
    horizontalSpacing="0dp";
    layout_height="fill";
    numColumns=2;
    layout_width="fill";
    gravity="center";
  };
};
};

--创建自定义项目视图
item={
  LinearLayout;
  gravity="center";
  layout_width="fill";
  layout_height="fill";
  --background="#FFFFFFFF";

  {
    CardView;
    radius="8dp";
    CardElevation="0dp";
    layout_margin="8dp";
    layout_width="fill";
    layout_height="fill";
    background="#FFFFFFFF";
    {
      LinearLayout;
      gravity="center";
      orientation="vertical";
      layout_width="fill";
      layout_height="fill";
      {
        LinearLayout;
        layout_height="20%h";
        layout_width="49%w";
        gravity="center";
        {
          ImageView;
          id="img";
          layout_width="fill";
          scaleType="fitCenter";
          layout_height="fill";
        };
      },
      {
        LinearLayout;
        layout_height="-2";
        layout_width="50%w";
        gravity="center";
        {
          TextView;
          id="bt";
          gravity="center";
          textSize="15sp";
          textColor="#FF000000";
          layout_width="fill";
          layout_gravity="end";
        };
      };
    };
  };
}


item1={
  LinearLayout;
  gravity="center";
  layout_width="33%w";
  layout_height="33%w";
  --background="#FFFFFFFF";

  {
    CardView;
    radius="0dp";
    CardElevation="0dp";
    layout_width="fill";
    layout_gravity="center";
    layout_height="fill";
    layout_margin="8dp";
    background="#FFF0F0F0";
    {
      LinearLayout;
      gravity="center";
      orientation="vertical";
      layout_width="fill";
      layout_height="fill";
      {
        LinearLayout;
        layout_height="32%w";
        layout_width="32%w";
        gravity="center";
        {
          ImageView;
          id="img";
          layout_width="fill";
          scaleType="fitCenter";
          layout_height="fill";
        };
      },
      {
        LinearLayout;
        layout_height="0";-- -2
        layout_width="0";-- 50%w
        gravity="center";
        {
          TextView;
          id="bt";
          gravity="center";
         -- textSize="15sp";
          textColor="#FF000000";
          layout_width="0";
        --  layout_gravity="end";
        };
      };
    };
  };
}