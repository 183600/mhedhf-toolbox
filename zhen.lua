require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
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

import "java.io.File"
function 写入文件(路径,内容)
  f=File(tostring(File(tostring(路径)).getParentFile())).mkdirs()
  io.open(tostring(路径),"w"):write(tostring(内容)):close()
end
function 加载(链接)
  写入文件("/data/data/"..activity.getPackageName().."/链接传递.xml",链接)
  activity.newActivity('Browser')
  -- print(链接)
end
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
--activity.ActionBar.hide()
--activity.setContentView(loadlayout(layout))
--标题
activity.setTitle('震动器')
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
import "mods.tabfunc"--存储功能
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
    FrameLayout,
    layout_width=-1,
    layout_height=-1,
    layout_weight=1,
    {
      ScrollView,--纵向滚动
      layout_width='fill';--宽
      layout_height='fill';--高
      {
        LinearLayout;--线性布局
        Orientation='vertical';--布局方向
        layout_width='fill';--布局宽度
        layout_height='fill';--布局高度
   {
          CardView;
          radius="8dp";
          layout_width="match_parent";
          -- layout_margin="0dp";
          Elevation="0dp";
          -- layout_height="64dp";
          background=卡片;
          layout_margin="16dp";
         -- layout_marginTop="0dp";
          -- layout_marginTop="0dp";
          layout_marginBottom="0dp";
          {
            LinearLayout;--线性布局
            Orientation='vertical';--布局方向
            layout_width='fill';--布局宽度
            layout_height='fill';--布局高度
            {
              CardView;
              layout_width='fill';--布局宽度
              layout_height='fill';--布局高度
              CardBackgroundColor=0;
              elevation='0dp';
              {
                TextView;
                textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
                text='按秒震动';
                layout_gravity='left|center';
                textSize="16sp";
                layout_margin='20dp';
              };
              {
                TextView;
                 textColor=文字123;
                text='当前为10秒';
                id='震动时间显示按秒震动';
                layout_gravity='right|center';
                layout_margin='20dp';
              };
            };
            {
              SeekBar;
              layout_margin='8dp';
              layout_marginTop="14dp";
              layout_marginBottom="14dp";
              id='按秒震动';
              layout_width='fill';--布局宽度
            },
            {
              CardView;--卡片控件
              id="floatbuttonm";
              layout_gravity="right|center";
              CardElevation='3dp';--卡片阴影
              --adjustViewBounds=true,
              layout_margin="24dp",
              layout_width='60dp';--卡片宽度
              layout_height='60dp';--卡片高
              radius='30dp';--卡片圆角
              CardBackgroundColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");--卡片背景颜色--#F17F42
              {
                LinearLayout;
                orientation="horizontal";
                layout_gravity="center";
                Gravity="center",
                id="bc按秒震动";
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
          },
        },
        {
          CardView;
          radius="8dp";
          layout_width="match_parent";
          -- layout_margin="0dp";
          Elevation="0dp";
          -- layout_height="64dp";
          background=卡片;
          layout_margin="16dp";         
          layout_marginBottom="0dp";
          {
            LinearLayout;--线性布局
            Orientation='vertical';--布局方向
            layout_width='fill';--布局宽度
            layout_height='fill';--布局高度
            {
              CardView;
              layout_width='fill';--布局宽度
              layout_height='fill';--布局高度
              CardBackgroundColor=0;
              elevation='0dp';
              {
                TextView;
                textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
                text='按毫秒震动';
                textSize="16sp";
                layout_gravity='left|center';
                layout_margin='20dp';
              };
              {
                TextView;
            textColor=文字123;
                text='当前为4000毫秒';
                id='震动时间显示';
                layout_gravity='right|center';
                layout_margin='20dp';
              };
            };
            {
              SeekBar;
              layout_margin='8dp';
              layout_marginTop="14dp";
              layout_marginBottom="14dp";
              id='音调';
              layout_width='fill';--布局宽度
            },
            {
              CardView;--卡片控件
              id="floatbuttonm";
              layout_gravity="right|center";
              CardElevation='3dp';--卡片阴影
              --adjustViewBounds=true,
              layout_margin="24dp",
              layout_width='60dp';--卡片宽度
              layout_height='60dp';--卡片高
              radius='30dp';--卡片圆角
              CardBackgroundColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");--卡片背景颜色--#F17F42
              {
                LinearLayout;
                orientation="horizontal";
                layout_gravity="center";
                Gravity="center",
                id="bc";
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
          },
        },
     
            {
          CardView;
          layout_width="160dp";
          layout_height="44dp";
          radius="22dp";
          background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
          layout_margin="30dp";
         -- layout_marginTop='0dp';
         -- id="generate";
          Elevation="3dp";
          layout_gravity="right|center";
                   {
                LinearLayout;
                layout_height="fill";
                layout_width="fill";
                id="无限震动";
                Gravity='center';
                    {
            TextView;
            
            textSize="16sp";
         --   paddingRight="16dp";
           -- paddingLeft="16dp";
            Typeface=字体("Product");
            --paddingTop="8dp";
            layout_gravity="center";
           -- paddingBottom="8dp";
            Text="无限震动";
            textColor=0xffffffff;
           -- BackgroundDrawable=activity.Resources.getDrawable(ripples).setColor(ColorStateList(int[0].class{int{}},int{bwz}));
          };
        };
        };
      };

    };
  };

}
activity.setContentView(loadlayout(uuuu))
--一个小list模板已搭建好了，下面开始匹配数据

function 波纹(id,颜色)
  import "android.content.res.ColorStateList"local attrsArray = {android.R.attr.selectableItemBackgroundBorderless}
  local typedArray =activity.obtainStyledAttributes(attrsArray)
  ripple=typedArray.getResourceId(0,0)
  Pretend=activity.Resources.getDrawable(ripple)
  Pretend.setColor(ColorStateList(int[0].class{int{}},int{颜色}))
  id.setBackground(Pretend.setColor(ColorStateList(int[0].class{int{}},int{颜色})))
end
function 无限震动m()
  import "android.content.Context"
  --导入包
  vibrator = activity.getSystemService(Context.VIBRATOR_SERVICE)
  vibrator.vibrate( long{0,1000} ,-1)
  --{等待时间,振动时间,等待时间,振动时间,…}
  --{0,1000,500,1000,500,1000}
  --别忘了申明权限
  task(800,function()
  --延迟之后执行的事件
  无限震动m()
end)
  end
Sideslip.onClick=function(v)
  activity.finish()
  --相当于FusionAPP的退出页面与退出程序
end
activity.ActionBar.hide()
波纹(Sideslip,0xFF7F7F7F)
波纹(bc,0xFF7F7F7F)
波纹(bc按秒震动,0xFF7F7F7F)
波纹(无限震动,0xFF7F7F7F)
import "com.nirenr.Color"
import "android.graphics.Color"
--menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
--Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
音调.setMax(7999)
音调.setProgress(3999)
按秒震动.setMax(119)
按秒震动.setProgress(40)
音调m按秒震动=120
import "android.graphics.drawable.BitmapDrawable"
import "android.graphics.Color"
import "android.content.res.ColorStateList"
import "android.graphics.PorterDuff"
import "android.graphics.ColorFilter"
import "android.graphics.PorterDuffColorFilter"
function 拖动条颜色(id,颜色)
  id.ProgressDrawable.setColorFilter(PorterDuffColorFilter(颜色,PorterDuff.Mode.SRC_ATOP))
  --修改SeekBar滑块颜色
  id.Thumb.setColorFilter(PorterDuffColorFilter(颜色,PorterDuff.Mode.SRC_ATOP))
end

拖动条颜色(音调,Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")))
拖动条颜色(按秒震动,Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")))

--绑定监听
音调.setOnSeekBarChangeListener{
  onStartTrackingTouch=function()
    --开始拖动
  end,
  onStopTrackingTouch=function()
    --停止拖动
  end,
  onProgressChanged=function()
    --状态改变
    音调m=音调.getProgress()+1
    震动时间显示.text="当前为"..音调m.."毫秒"
  end}
--绑定监听
按秒震动.setOnSeekBarChangeListener{
  onStartTrackingTouch=function()
    --开始拖动
  end,
  onStopTrackingTouch=function()
    --停止拖动
  end,
  onProgressChanged=function()
    --状态改变
    音调m按秒震动=按秒震动.getProgress()+1
    震动时间显示按秒震动.text="当前为"..音调m按秒震动.."秒"
  end}

bc.onClick=function(v)
  import "android.content.Context"
  --导入包
  vibrator = activity.getSystemService(Context.VIBRATOR_SERVICE)
  vibrator.vibrate( long{0,音调.getProgress()+1} ,-1)
  --{等待时间,振动时间,等待时间,振动时间,…}
  --{0,1000,500,1000,500,1000}
  --别忘了申明权限
end
bc按秒震动.onClick=function(v)
  import "android.content.Context"
  --导入包
  vibrator = activity.getSystemService(Context.VIBRATOR_SERVICE)
  vibrator.vibrate( long{0,按秒震动.getProgress()+1*1000} ,-1)
  --{等待时间,振动时间,等待时间,振动时间,…}
  --{0,1000,500,1000,500,1000}
  --别忘了申明权限
end
无限震动.onClick=function(v)
  无限震动m()
end
if 夜间模式=="打开" then
  
  else
  import "com.nirenr.Color"
import "android.graphics.Color"
--menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

  end