require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"

--import "layout"
import "java.io.File"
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
function 加载(链接)
  写入文件("/data/data/"..activity.getPackageName().."/链接传递.xml",链接)
  activity.newActivity('Browser')
  -- print(链接)
end
function 复制文本(data)
  --先导入包
  import "android.content.*"
  activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(data)
  print("已复制")
end
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
--activity.ActionBar.hide()
--activity.setContentView(loadlayout(layout))
--标题
activity.setTitle('应用宣传图制作')
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
import "mods.tabfunc"--存储功能
itemc={
  LinearLayout,
  orientation="horizontal",
  layout_width="fill",
  -- layout_height='44dp';
  --id="fpll",
  {
    ImageView;
    -- src=图标;
    layout_width='0dp';
    layout_height='56dp';
    layout_gravity='left|center';
    layout_margin='0dp';
    layout_marginLeft='0dp';
    id='菜cd单';
    ColorFilter=0xff2c2c2c;--设置图片着色
    onClick=function()
    end
  };
  {
    LinearLayout;
    layout_width="fill";
    layout_height="52dp";
    orientation="vertical";
    layout_marginLeft="14dp";
    {
      TextView;
      id="srct";
      -- layout_height="40dp";
      layout_width="fill";
      Typeface=字体("Product2");
      textColor=0xff2c2c2c,
      gravity="left|bottom",
      textSize="15sp",
    };
    {
      TextView;
      id="srcb";
      -- layout_height="40dp";
      layout_width="fill";
      Typeface=字体("Product2");
      textColor="#808080",
      gravity="left",
      layout_marginTop="6dp";
      textSize="12.5sp",
    };

  };

}
uuuu=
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
    CardView;
    layout_margin='16dp';
    -- layout_marginTop='0dp';
    layout_gravity='center';
    CardElevation='-1';
    layout_width='fill';
    --CardBackgroundColor='#00000000';
    layout_height='56dp';
    radius='8dp';
    BackgroundColor=卡片;    
        {
      LinearLayout;
      layout_width="fill";
      orientation="horizontal";
      id='竖版制作';
      layout_gravity='center';
    layout_height='56dp';
    {
      CardView;
      layout_margin='16dp';
      -- layout_marginTop='0dp';
      layout_gravity='center';
      CardElevation='-1';
      layout_width='fill';
      CardBackgroundColor='#00000000';
      layout_height='56dp';
      radius='8dp';
     -- BackgroundColor=卡片;
    --  id='竖版制作';
      {
        ImageView;
        src="png/stay_current_portrait_black.png";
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
        text="竖版制作";
        Typeface=字体("Product2");
        textSize='17sp';
      };
      {
        ImageView;
        src='png/chevron_right.png';
        layout_width='25dp';
        layout_height='25dp';
        layout_gravity='right|center';
        layout_margin='8dp';
        ColorFilter=0xFF212121;--给图标上色]]
      };
    };
  };
};
  {
    CardView;
    layout_margin='16dp';
    layout_marginTop='0dp';
    layout_gravity='center';
    CardElevation='-1';
    layout_width='fill';
    --CardBackgroundColor='#00000000';
    layout_height='56dp';
    radius='8dp';
    BackgroundColor=卡片;
    --id='横版制作';
            {
      LinearLayout;
      layout_width="fill";
      orientation="horizontal";
      id='横版制作';
      layout_gravity='center';
    layout_height='56dp';
    {
      CardView;
      layout_margin='16dp';
      -- layout_marginTop='0dp';
      layout_gravity='center';
      CardElevation='-1';
      layout_width='fill';
      CardBackgroundColor='#00000000';
      layout_height='56dp';
      radius='8dp';
   --   BackgroundColor=卡片;
    --  id='竖版制作';
      {
        ImageView;
        src="png/stay_current_landscape_black.png";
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
        text="横版制作";
        Typeface=字体("Product2");
        textSize='17sp';
      };
      {
        ImageView;
        src='png/chevron_right.png';
        layout_width='25dp';
        layout_height='25dp';
        layout_gravity='right|center';
        layout_margin='8dp';
        ColorFilter=0xFF212121;--给图标上色]]
      };
    };
  };
};
};
activity.setContentView(loadlayout(uuuu))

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
竖版制作.onClick=function(v)
  activity.newActivity("mods/xuancuantu/shu.lua")
  end
横版制作.onClick=function(v)
  activity.newActivity("mods/xuancuantu/heng.lua")
  end
activity.ActionBar.hide()
波纹(Sideslip,0xFF7F7F7F)
波纹(竖版制作,0xFF7F7F7F)

波纹(横版制作,0xFF7F7F7F)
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