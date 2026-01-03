require "import"
import "android.widget.*"
import "android.view.*"
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
import "mods.tabfunc"--存储功能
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
function 写入文件(路径,内容)
  f=File(tostring(File(tostring(路径)).getParentFile())).mkdirs()
  io.open(tostring(路径),"w"):write(tostring(内容)):close()
end
import "java.io.File"
function 主题(标题栏颜色,主页标题栏标题颜色,标题栏部件颜色,其他组件强调色)
  if 夜间模式=="打开" then

   else
    import "com.nirenr.Color"
    import "android.graphics.Color"
    mToolbar.setBackgroundColor(Color.parseColor(标题栏颜色));
    Sideslip1.setColorFilter(Color.parseColor(标题栏部件颜色))
    标题.setTextColor(Color.parseColor(标题栏部件颜色))
  end
  activity.result{"变更"}
  activity.finish()
  写入文件("/data/data/"..activity.getPackageName().."/主页小标题颜色.xml",主页小标题颜色)
  写入文件("/data/data/"..activity.getPackageName().."/顶栏颜色储存.xml",标题栏颜色)
  写入文件("/data/data/"..activity.getPackageName().."/顶栏标题颜色储存.xml",主页标题栏标题颜色)
  写入文件("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml",其他组件强调色)
  写入文件("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml",标题栏部件颜色)
end
--标题
activity.setTitle('主题设置')
require "import"
import "android.app.AlertDialog"
import "android.widget.*"
import "android.view.*"
import "android.graphics.PorterDuffColorFilter"
import "android.graphics.PorterDuff"
状态栏颜色=顶栏顶栏
状态栏高度=activity.getResources().getDimensionPixelSize(luajava.bindClass("com.android.internal.R$dimen")().status_bar_height)
状态栏遮罩色="#70000000"
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
InputLayout={
  LinearLayout;
  orientation="vertical";--重力属性
  Focusable=true,--可聚焦
  FocusableInTouchMode=true,--可聚焦在触摸模式下，可变色

  {
    EditText;--编辑框控件
    id="edit";
    layout_width='86%w';--编辑框宽度
    layout_marginTop='8dp';--布局顶距
    layout_gravity="center",--重力属性
    Hint='#开头的十六进制颜色';--设置编辑框为空时的提示文字
  };
};

取色器=
{
  LinearLayout;
  orientation="vertical";
  layout_width="fill";
  layout_height="fill";
  gravity="center";
  --[[ {
    TextView;
    layout_gravity="center";
    --textSize="12sp";
    id="输入十六进制颜色代码";
    text='点击输入十六进制颜色代码';
    --textColor=左侧栏项目色;
  };]]
  {
    CardView;
    id="卡片图";
    layout_margin="10dp";
    radius="12%w",
    elevation="0dp",
    layout_width="24%w";
    layout_height="24%w";
  };
  {
    TextView;
    layout_margin="0dp";
    textSize="12sp";
    id="颜色文本";
    textColor=左侧栏项目色;
  };
  {
    TextView;
    layout_margin="0dp";
    textSize="12sp";
    id="原颜色";
    textColor=左侧栏项目色;
  };
  {
    SeekBar;
    id="拖动一";
    layout_margin="15dp";
    layout_width="match";
    layout_height="wrap";
  };
  {
    SeekBar;
    id="拖动二";
    layout_margin="15dp";
    layout_width="match";
    layout_height="wrap";
  };
  {
    SeekBar;
    id="拖动三";
    layout_margin="15dp";
    layout_width="match";
    layout_height="wrap";
  };
  {
    SeekBar;
    id="拖动四";
    layout_margin="15dp";
    layout_width="match";
    layout_height="wrap";
  };
};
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
    BackgroundColor=顶栏顶栏;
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
      --[[ {
        TextView;
        textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
        text='主题选择';
        layout_margin='8dp';
        layout_marginLeft="16dp";
        --id='颜色设置提示文字';
      };]]
      {
        CardView;
        layout_margin='16dp';
        layout_marginBottom='0dp';
        layout_gravity='center';
        CardElevation='-1';
        layout_width='fill';
        layout_height='45dp';
        --   CardBackgroundColor='#00000000';
        radius='8dp';
        -- CardBackgroundColor='#9fffffff';
        background=卡片;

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
          text='暗色模式';
          textSize='17sp';
        };
        {
          Switch;
          layout_gravity='right|center';
          id="夜间模式Switch";
          layout_marginRight='6dp';
        };
      };
      {
        CardView;
        layout_margin='2dp';
        layout_marginTop='0dp';
        layout_gravity='center';
        CardElevation='-1';
        layout_width='96%w';
        CardBackgroundColor='#00000000';
        layout_height='45dp';
        radius='8dp';
        id='默认主题';
        {
          ImageView;
          src='png/palette_black.png';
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
          text='MD2(默认)';
          textSize='17sp';
        };
        {
          ImageView;
          src='imgs/right.png';
          layout_width='25dp';
          layout_height='25dp';
          layout_gravity='right|center';
          layout_margin='8dp';
          ColorFilter=文字;--给图标上色
        };
        onClick=function()
          主页小标题颜色="#8e000000"
          标题栏颜色="#FFFAFAFA"
          其他组件强调色="#FF33A7AA"
          标题栏部件颜色="#FF4B4B4B"
          主页标题栏标题颜色="#FF33A7AA"
          主题(标题栏颜色,主页标题栏标题颜色,标题栏部件颜色,其他组件强调色)
        end
      };
      {
        CardView;
        layout_margin='2dp';
        layout_marginTop='0dp';
        layout_gravity='center';
        CardElevation='-1';
        layout_width='96%w';
        CardBackgroundColor='#00000000';
        layout_height='45dp';
        radius='8dp';
        id='默认主题';
        {
          ImageView;
          src='png/palette_black.png';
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
          text='MD2蓝';
          textSize='17sp';
        };
        {
          ImageView;
          src='imgs/right.png';
          layout_width='25dp';
          layout_height='25dp';
          layout_gravity='right|center';
          layout_margin='8dp';
          ColorFilter=文字;--给图标上色
        };
        onClick=function()
          主页小标题颜色="#8e000000"
          标题栏颜色="#FFFAFAFA"
          其他组件强调色="#FF448aff"
          标题栏部件颜色="#FF448aff"
          主页标题栏标题颜色="#FF448aff"
          主题(标题栏颜色,主页标题栏标题颜色,标题栏部件颜色,其他组件强调色)
        end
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
        id='木函主题';
        {
          ImageView;
          src='png/palette_black.png';
          layout_width='25dp';
          layout_height='25dp';
          layout_gravity='left|center';
          layout_margin='8dp';
          ColorFilter="#ff7abd9a";--给图标上色
        };
        {
          TextView;
          -- layout_width='wrap';
          layout_height='fill';
          layout_marginLeft='52dp';
          Gravity='left|center';
          textColor=文字;
          text='仿一个木函';
          textSize='17sp';
        };
        {
          ImageView;
          src='imgs/right.png';
          layout_width='25dp';
          layout_height='25dp';
          layout_gravity='right|center';
          layout_margin='8dp';
          ColorFilter=文字;--给图标上色
        };
        onClick=function()
          主页小标题颜色="#9fffffff"
          标题栏颜色="#ff7abd9a"
          其他组件强调色="#ff7abd9a"
          标题栏部件颜色="#ffffffff"
          主页标题栏标题颜色="#ffffffff"
          主题(标题栏颜色,主页标题栏标题颜色,标题栏部件颜色,其他组件强调色)
        end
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
        id='蓝色2';
        {
          ImageView;
          src='png/palette_black.png';
          layout_width='25dp';
          layout_height='25dp';
          layout_gravity='left|center';
          layout_margin='8dp';
          ColorFilter=0xff6386c6;--给图标上色
        };
        {
          TextView;
          -- layout_width='wrap';
          layout_height='fill';
          layout_marginLeft='52dp';
          Gravity='left|center';
          textColor=文字;
          text='蓝色';
          textSize='17sp';
        };
        {
          ImageView;
          src='imgs/right.png';
          layout_width='25dp';
          layout_height='25dp';
          layout_gravity='right|center';
          layout_margin='8dp';
          ColorFilter=文字;--给图标上色
        };
        onClick=function()
          主页小标题颜色="#9fffffff"
          标题栏颜色="#ff6386c6"
          其他组件强调色="#ffef7584"
          标题栏部件颜色="#ffffffff"
          主页标题栏标题颜色="#ffffffff"
          主题(标题栏颜色,主页标题栏标题颜色,标题栏部件颜色,其他组件强调色)
        end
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
        id='蓝色';
        {
          ImageView;
          src='png/palette_black.png';
          layout_width='25dp';
          layout_height='25dp';
          layout_gravity='left|center';
          layout_margin='8dp';
          ColorFilter="#FF448aff";--给图标上色
        };
        {
          TextView;
          -- layout_width='wrap';
          layout_height='fill';
          layout_marginLeft='52dp';
          Gravity='left|center';
          textColor=文字;
          text='天蓝色';
          textSize='17sp';
        };
        {
          ImageView;
          src='imgs/right.png';
          layout_width='25dp';
          layout_height='25dp';
          layout_gravity='right|center';
          layout_margin='8dp';
          ColorFilter=文字;--给图标上色
        };
        onClick=function()
          主页小标题颜色="#9fffffff"
          标题栏颜色="#FF448aff"
          其他组件强调色="#FF448aff"
          标题栏部件颜色="#ffffffff"
          主页标题栏标题颜色="#ffffffff"
          主题(标题栏颜色,主页标题栏标题颜色,标题栏部件颜色,其他组件强调色)
        end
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
        id='红色';
        {
          ImageView;
          src='png/palette_black.png';
          layout_width='25dp';
          layout_height='25dp';
          layout_gravity='left|center';
          layout_margin='8dp';
          ColorFilter=0xFFF44336;--给图标上色
        };
        {
          TextView;
          -- layout_width='wrap';
          layout_height='fill';
          layout_marginLeft='52dp';
          Gravity='left|center';
          textColor=文字;
          text='红色';
          textSize='17sp';
        };
        {
          ImageView;
          src='imgs/right.png';
          layout_width='25dp';
          layout_height='25dp';
          layout_gravity='right|center';
          layout_margin='8dp';
          ColorFilter=文字;--给图标上色
        };
        onClick=function()
          主页小标题颜色="#9fffffff"
          标题栏颜色="#FFF44336"
          其他组件强调色="#FFF44336"
          标题栏部件颜色="#ffffffff"
          主页标题栏标题颜色="#ffffffff"
          主题(标题栏颜色,主页标题栏标题颜色,标题栏部件颜色,其他组件强调色)
        end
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
        id='灰色';
        {
          ImageView;
          src='png/palette_black.png';
          layout_width='25dp';
          layout_height='25dp';
          layout_gravity='left|center';
          layout_margin='8dp';
          ColorFilter=0xFF455A64;--给图标上色
        };
        {
          TextView;
          -- layout_width='wrap';
          layout_height='fill';
          layout_marginLeft='52dp';
          Gravity='left|center';
          textColor=文字;
          text='深灰';
          textSize='17sp';
        };
        {
          ImageView;
          src='imgs/right.png';
          layout_width='25dp';
          layout_height='25dp';
          layout_gravity='right|center';
          layout_margin='8dp';
          ColorFilter=文字;--给图标上色
        };
        onClick=function()
          主页小标题颜色="#9fffffff"
          -- 写入文件("/data/data/"..activity.getPackageName().."/顶栏诗句.xml","打开")
          标题栏颜色="#FF455A64"
          其他组件强调色="#FF2196F3"
          标题栏部件颜色="#ffffffff"
          主页标题栏标题颜色="#ffffffff"
          主题(标题栏颜色,主页标题栏标题颜色,标题栏部件颜色,其他组件强调色)
        end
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
        id='灰色';
        {
          ImageView;
          src='png/palette_black.png';
          layout_width='25dp';
          layout_height='25dp';
          layout_gravity='left|center';
          layout_margin='8dp';
          ColorFilter=0xFFECEFF1;--给图标上色
        };
        {
          TextView;
          -- layout_width='wrap';
          layout_height='fill';
          layout_marginLeft='52dp';
          Gravity='left|center';
          textColor=文字;
          text='浅灰';
          textSize='17sp';
        };
        {
          ImageView;
          src='imgs/right.png';
          layout_width='25dp';
          layout_height='25dp';
          layout_gravity='right|center';
          layout_margin='8dp';
          ColorFilter=文字;--给图标上色
        };
        onClick=function()
          主页小标题颜色="#8e000000"
          标题栏颜色="#FFF0F0F0"
          其他组件强调色="#FF2196F3"
          标题栏部件颜色="#ff000000"
          主页标题栏标题颜色="#ff000000"
          主题(标题栏颜色,主页标题栏标题颜色,标题栏部件颜色,其他组件强调色)
        end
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
        id='黄色';
        {
          ImageView;
          src='png/palette_black.png';
          layout_width='25dp';
          layout_height='25dp';
          layout_gravity='left|center';
          layout_margin='8dp';
          ColorFilter=0xFFFDD835;--给图标上色
        };
        {
          TextView;
          -- layout_width='wrap';
          layout_height='fill';
          layout_marginLeft='52dp';
          Gravity='left|center';
          textColor=文字;
          text='黄色';
          textSize='17sp';
        };
        {
          ImageView;
          src='imgs/right.png';
          layout_width='25dp';
          layout_height='25dp';
          layout_gravity='right|center';
          layout_margin='8dp';
          ColorFilter=文字;--给图标上色
        };
        onClick=function()
          主页小标题颜色="#9fffffff"
          标题栏颜色="#FFFDD835"
          其他组件强调色="#FFFDD835"
          标题栏部件颜色="#ffffffff"
          主页标题栏标题颜色="#ffffffff"
          主题(标题栏颜色,主页标题栏标题颜色,标题栏部件颜色,其他组件强调色)
        end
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
        id='灰色';
        {
          ImageView;
          src='png/palette_black.png';
          layout_width='25dp';
          layout_height='25dp';
          layout_gravity='left|center';
          layout_margin='8dp';
          ColorFilter=0xFF212121;--给图标上色
        };
        {
          TextView;
          -- layout_width='wrap';
          layout_height='fill';
          layout_marginLeft='52dp';
          Gravity='left|center';
          textColor=文字;
          text='黑色';
          textSize='17sp';
        };
        {
          ImageView;
          src='imgs/right.png';
          layout_width='25dp';
          layout_height='25dp';
          layout_gravity='right|center';
          layout_margin='8dp';
          ColorFilter=文字;--给图标上色
        };
        onClick=function()
          主页小标题颜色="#9fffffff"
          --写入文件("/data/data/"..activity.getPackageName().."/顶栏诗句.xml","打开")
          标题栏颜色="#FF000000"
          其他组件强调色="#FF000000"
          标题栏部件颜色="#ffffffff"
          主页标题栏标题颜色="#ffffffff"
          主题(标题栏颜色,主页标题栏标题颜色,标题栏部件颜色,其他组件强调色)
        end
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
        id='鸭绿';
        {
          ImageView;
          src='png/palette_black.png';
          layout_width='25dp';
          layout_height='25dp';
          layout_gravity='left|center';
          layout_margin='8dp';
          ColorFilter=0xff009788;--给图标上色
        };
        {
          TextView;
          -- layout_width='wrap';
          layout_height='fill';
          layout_marginLeft='52dp';
          Gravity='left|center';
          textColor=文字;
          text='鸭绿';
          textSize='17sp';
        };
        {
          ImageView;
          src='imgs/right.png';
          layout_width='25dp';
          layout_height='25dp';
          layout_gravity='right|center';
          layout_margin='8dp';
          ColorFilter=文字;--给图标上色
        };
        onClick=function()
          主页小标题颜色="#9fffffff"
          标题栏颜色="#ff009788"
          其他组件强调色="#ff009788"
          标题栏部件颜色="#ffffffff"
          主页标题栏标题颜色="#ffffffff"
          主题(标题栏颜色,主页标题栏标题颜色,标题栏部件颜色,其他组件强调色)
        end
      };
      --[[{
        TextView;
        textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
        text='颜色设置(部分重启生效)';
        layout_margin='8dp';
        layout_marginLeft="16dp";
        id='颜色设置提示文字';
      };]]
      {
        CardView;
        layout_margin='16dp';
        layout_marginTop='0dp';
        layout_gravity='center';
        CardElevation='-1';
        layout_width='fill';
        --  layout_height='45dp';
        --   CardBackgroundColor='#00000000';
        radius='8dp';
        -- CardBackgroundColor='#9fffffff';
        background=卡片;
        {
          LinearLayout;--线性布局
          Orientation='vertical';--布局方向
          layout_width='fill';--布局宽度
          layout_height='fill';--布局高度
          {
            CardView;
            layout_gravity='center';
            CardElevation='-1';
            layout_width='fill';
            layout_height='45dp';
            CardBackgroundColor='#00000000';
            radius='8dp';
            -- CardBackgroundColor='#9fffffff';
            --  background=卡片;
            {
              ImageView;
              src='png/image_black.png';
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
              text='设置图片为背景';
              textSize='17sp';
            };
            {
              Switch;
              layout_gravity='right|center';
              id="设置图片为背景Switch";
              layout_marginRight='6dp';
            };
          };
          {
            CardView;
            layout_gravity='center';
            CardElevation='-1';
            layout_width='fill';
            layout_height='45dp';
            CardBackgroundColor='#00000000';
            radius='8dp';
            id='设置背景图片';
            {
              ImageView;
              src='png/image_black.png';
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
              text='设置背景图片';
              textSize='17sp';
            };
            {
              ImageView;
              src='png/right.png';
              layout_width='25dp';
              layout_height='25dp';
              layout_gravity='right|center';
              layout_margin='8dp';
              ColorFilter=0xFF212121;--给图标上色
            };
          };
        };
      };
      {
        CardView,
        layout_width="match_parent",
        -- layout_height="30%h",
        cardElevation="0dp",
        layout_marginTop='3dp';
        radius="8dp";
        --layout_marginTop='0dp';
        layout_margin="16dp";
        Elevation="0dp";
        background=卡片;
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
            layout_width='92%w';
            layout_height='45dp';
            radius='8dp';
            CardBackgroundColor='#00000000';
            id='顶栏颜色';

            {
              ImageView;
              src='png/palette_black.png';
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
              text='标题栏颜色';
              textSize='17sp';
            };
            {
              ImageView;
              src='imgs/right.png';
              layout_width='25dp';
              layout_height='25dp';
              layout_gravity='right|center';
              layout_margin='8dp';
              ColorFilter=文字;--给图标上色
            };
            onClick=function()
              --对话框View
              local 取色器=loadlayout(取色器)
              拖动一.setMax(255)
              拖动二.setMax(255)
              拖动三.setMax(255)
              拖动四.setMax(255)
              拖动一.setProgress(0xff)
              拖动二.setProgress(0x1e)
              拖动三.setProgress(0x8a)
              拖动四.setProgress(0xe8)
              --监听
              拖动一.setOnSeekBarChangeListener{
                onProgressChanged=function(view, i)
                  updateArgb()
                end
              }

              拖动二.setOnSeekBarChangeListener{
                onProgressChanged=function(view, i)
                  updateArgb()
                end
              }

              拖动三.setOnSeekBarChangeListener{
                onProgressChanged=function(view, i)
                  updateArgb()
                end
              }

              拖动四.setOnSeekBarChangeListener{
                onProgressChanged=function(view, i)
                  updateArgb()
                end
              }
              --更新颜色
              function updateArgb()
                local a=拖动一.getProgress()
                local r=拖动二.getProgress()
                local g=拖动三.getProgress()
                local b=拖动四.getProgress()
                local argb_hex=(a<<24|r<<16|g<<8|b)
                颜色文本.Text=string.format("%#x", argb_hex)
                卡片图.setCardBackgroundColor(argb_hex)
              end
              --翻译进度
              argbBuild=AlertDialog.Builder(activity)
              argbBuild.setView(取色器)
              argbBuild.setTitle("标题栏颜色设置")
              argbBuild.setPositiveButton("设置", {
                onClick=function(view)
                  --[[local a=拖动一.getProgress()
    local r=拖动二.getProgress()
    local g=拖动三.getProgress()
    local b=拖动四.getProgress()
    local argb_hex=(a<<24|r<<16|g<<8|b)
    local argb_str=string.format("%#x", argb_hex)
    activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(argb_str)]]
                  --字符串替换
                  颜色=string.gsub(颜色文本.Text,"0x","#",1)
                  --[[import "android.animation.ObjectAnimator"
                  import "android.animation.ArgbEvaluator"
                  import "android.animation.ValueAnimator"
                  import "android.graphics.Color"
                  view=mToolbar
                  color1 = io.open("/data/data/"..activity.getPackageName().."/顶栏颜色储存.xml"):read("*a");
                  color2 = 颜色文本.Text;
                  colorAnim = ObjectAnimator.ofInt(view,"backgroundColor",{color1, color2})
                  colorAnim.setDuration(600)
                  colorAnim.setEvaluator(ArgbEvaluator())
                  colorAnim.setRepeatCount(0)
                  --colorAnim.setRepeatMode(ValueAnimator.REVERSE)
                  colorAnim.start()
                  --asp3.textColor=0xff3d3d3d]]
                  activity.result{"变更"}
                  activity.finish()
                  写入文件("/data/data/"..activity.getPackageName().."/顶栏颜色储存.xml",颜色)
                end
              })
              argbBuild.setNegativeButton("取消",{onClick=function()

                end})--设置否认按钮
              argbBuild.setNeutralButton("默认",{onClick=function()
                  --[[ import "android.animation.ObjectAnimator"
                  import "android.animation.ArgbEvaluator"
                  import "android.animation.ValueAnimator"
                  import "android.graphics.Color"
                  view=mToolbar
                  color1 = io.open("/data/data/"..activity.getPackageName().."/顶栏颜色储存.xml"):read("*a");
                  color2 = 0xFFFAFAFA;
                  colorAnim = ObjectAnimator.ofInt(view,"backgroundColor",{color1, color2})
                  colorAnim.setDuration(600)
                  colorAnim.setEvaluator(ArgbEvaluator())
                  colorAnim.setRepeatCount(0)
                  --colorAnim.setRepeatMode(ValueAnimator.REVERSE)
                  colorAnim.start()]]
                  activity.result{"变更"}
                  activity.finish()
                  写入文件("/data/data/"..activity.getPackageName().."/顶栏颜色储存.xml","#FFFAFAFA")
                end})--设置否认按钮
              --实例化对话框
              argbDialog=argbBuild.create()
              argbDialog.setCanceledOnTouchOutside(false)
              function showArgbDialog()
                原颜色.text="原颜色为"..io.open("/data/data/"..activity.getPackageName().."/顶栏颜色储存.xml"):read("*a")

                --展示对话框
                argbDialog.show()
                --更新颜色
                updateArgb()
              end
              showArgbDialog()

            end

          };
          {
            CardView;
            layout_margin='2dp';
            layout_marginTop='3dp';
            layout_gravity='center';
            CardElevation='-1';
            layout_width='92%w';
            layout_height='45dp';
            radius='8dp';
            CardBackgroundColor='#00000000';
            id='顶栏标题颜色';
            {
              ImageView;
              src='png/palette_black.png';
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
              text='主页标题栏标题颜色';
              textSize='17sp';
            };
            {
              ImageView;
              src='imgs/right.png';
              layout_width='25dp';
              layout_height='25dp';
              layout_gravity='right|center';
              layout_margin='8dp';
              ColorFilter=文字;--给图标上色
            };
            onClick=function()

              --对话框View
              local 取色器=loadlayout(取色器)
              拖动一.setMax(255)
              拖动二.setMax(255)
              拖动三.setMax(255)
              拖动四.setMax(255)
              拖动一.setProgress(0xff)
              拖动二.setProgress(0x1e)
              拖动三.setProgress(0x8a)
              拖动四.setProgress(0xe8)
              --监听
              拖动一.setOnSeekBarChangeListener{
                onProgressChanged=function(view, i)
                  updateArgb()
                end
              }

              拖动二.setOnSeekBarChangeListener{
                onProgressChanged=function(view, i)
                  updateArgb()
                end
              }

              拖动三.setOnSeekBarChangeListener{
                onProgressChanged=function(view, i)
                  updateArgb()
                end
              }

              拖动四.setOnSeekBarChangeListener{
                onProgressChanged=function(view, i)
                  updateArgb()
                end
              }

              --更新颜色
              function updateArgb()
                local a=拖动一.getProgress()
                local r=拖动二.getProgress()
                local g=拖动三.getProgress()
                local b=拖动四.getProgress()
                local argb_hex=(a<<24|r<<16|g<<8|b)
                颜色文本.Text=string.format("%#x", argb_hex)
                卡片图.setCardBackgroundColor(argb_hex)
              end
              --翻译进度
              argbBuild=AlertDialog.Builder(activity)
              argbBuild.setView(取色器)
              argbBuild.setTitle("主页标题栏标题颜色")
              argbBuild.setPositiveButton("设置", {
                onClick=function(view)
                  --[[local a=拖动一.getProgress()
    local r=拖动二.getProgress()
    local g=拖动三.getProgress()
    local b=拖动四.getProgress()
    local argb_hex=(a<<24|r<<16|g<<8|b)
    local argb_str=string.format("%#x", argb_hex)
    activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(argb_str)]]
                  activity.result{"变更"}
                  activity.finish()
                  --字符串替换
                  颜色=string.gsub(颜色文本.Text,"0x","#",1)
                  写入文件("/data/data/"..activity.getPackageName().."/顶栏标题颜色储存.xml",颜色)
                end
              })
              argbBuild.setNegativeButton("取消",{onClick=function()

                end})--设置否认按钮
              argbBuild.setNeutralButton("默认",{onClick=function()
                  activity.result{"变更"}
                  activity.finish()
                  写入文件("/data/data/"..activity.getPackageName().."/顶栏标题颜色储存.xml","#FF33A7AA")
                end})--设置否认按钮
              --实例化对话框
              argbDialog=argbBuild.create()
              argbDialog.setCanceledOnTouchOutside(false)
              function showArgbDialog()
                原颜色.text="原颜色为"..io.open("/data/data/"..activity.getPackageName().."/顶栏标题颜色储存.xml"):read("*a")
                --展示对话框
                argbDialog.show()
                --更新颜色
                updateArgb()
              end
              showArgbDialog()

            end
          };
          {
            CardView;
            layout_margin='2dp';
            layout_marginTop='3dp';
            layout_gravity='center';
            CardElevation='-1';
            layout_width='92%w';
            layout_height='45dp';
            radius='8dp';
            CardBackgroundColor='#00000000';
            id='顶栏部件颜色';
            {
              ImageView;
              src='png/palette_black.png';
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
              text='标题栏部件颜色';
              textSize='17sp';
            };
            {
              ImageView;
              src='imgs/right.png';
              layout_width='25dp';
              layout_height='25dp';
              layout_gravity='right|center';
              layout_margin='8dp';
              ColorFilter=文字;--给图标上色
            };
            onClick=function()

              --对话框View
              local 取色器=loadlayout(取色器)
              拖动一.setMax(255)
              拖动二.setMax(255)
              拖动三.setMax(255)
              拖动四.setMax(255)
              拖动一.setProgress(0xff)
              拖动二.setProgress(0x1e)
              拖动三.setProgress(0x8a)
              拖动四.setProgress(0xe8)
              --监听
              拖动一.setOnSeekBarChangeListener{
                onProgressChanged=function(view, i)
                  updateArgb()
                end
              }

              拖动二.setOnSeekBarChangeListener{
                onProgressChanged=function(view, i)
                  updateArgb()
                end
              }

              拖动三.setOnSeekBarChangeListener{
                onProgressChanged=function(view, i)
                  updateArgb()
                end
              }

              拖动四.setOnSeekBarChangeListener{
                onProgressChanged=function(view, i)
                  updateArgb()
                end
              }

              --更新颜色
              function updateArgb()
                local a=拖动一.getProgress()
                local r=拖动二.getProgress()
                local g=拖动三.getProgress()
                local b=拖动四.getProgress()
                local argb_hex=(a<<24|r<<16|g<<8|b)
                颜色文本.Text=string.format("%#x", argb_hex)
                卡片图.setCardBackgroundColor(argb_hex)
              end
              --翻译进度
              argbBuild=AlertDialog.Builder(activity)
              argbBuild.setView(取色器)
              argbBuild.setTitle("标题栏部件颜色设置")
              argbBuild.setPositiveButton("设置", {
                onClick=function(view)
                  --[[local a=拖动一.getProgress()
    local r=拖动二.getProgress()
    local g=拖动三.getProgress()
    local b=拖动四.getProgress()
    local argb_hex=(a<<24|r<<16|g<<8|b)
    local argb_str=string.format("%#x", argb_hex)
    activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(argb_str)]]
                  activity.result{"变更"}
                  activity.finish()
                  --字符串替换
                  颜色=string.gsub(颜色文本.Text,"0x","#",1)
                  写入文件("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml",颜色)
                end
              })
              argbBuild.setNegativeButton("取消",{onClick=function()

                end})--设置否认按钮
              argbBuild.setNeutralButton("默认",{onClick=function()
                  activity.result{"变更"}
                  activity.finish()
                  写入文件("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml","#ff2c2c2c")
                end})--设置否认按钮
              --实例化对话框
              argbDialog=argbBuild.create()
              argbDialog.setCanceledOnTouchOutside(false)
              function showArgbDialog()
                原颜色.text="原颜色为"..io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")
                --展示对话框
                argbDialog.show()
                --更新颜色
                updateArgb()
              end
              showArgbDialog()

            end
          };
          {
            CardView;
            layout_margin='2dp';
            layout_marginTop='3dp';
            layout_gravity='center';
            CardElevation='-1';
            layout_width='92%w';
            layout_height='45dp';
            radius='8dp';
            CardBackgroundColor='#00000000';
            id='其他组件强调色';
            {
              ImageView;
              src='png/palette_black.png';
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
              text='其他组件强调色';
              textSize='17sp';
            };
            {
              ImageView;
              src='imgs/right.png';
              layout_width='25dp';
              layout_height='25dp';
              layout_gravity='right|center';
              layout_margin='8dp';
              ColorFilter=文字;--给图标上色
            };
            onClick=function()

              --对话框View
              local 取色器=loadlayout(取色器)
              拖动一.setMax(255)
              拖动二.setMax(255)
              拖动三.setMax(255)
              拖动四.setMax(255)
              拖动一.setProgress(0xff)
              拖动二.setProgress(0x1e)
              拖动三.setProgress(0x8a)
              拖动四.setProgress(0xe8)
              --监听
              拖动一.setOnSeekBarChangeListener{
                onProgressChanged=function(view, i)
                  updateArgb()
                end
              }

              拖动二.setOnSeekBarChangeListener{
                onProgressChanged=function(view, i)
                  updateArgb()
                end
              }

              拖动三.setOnSeekBarChangeListener{
                onProgressChanged=function(view, i)
                  updateArgb()
                end
              }

              拖动四.setOnSeekBarChangeListener{
                onProgressChanged=function(view, i)
                  updateArgb()
                end
              }
              --更新颜色
              function updateArgb()
                local a=拖动一.getProgress()
                local r=拖动二.getProgress()
                local g=拖动三.getProgress()
                local b=拖动四.getProgress()
                local argb_hex=(a<<24|r<<16|g<<8|b)
                颜色文本.Text=string.format("%#x", argb_hex)
                卡片图.setCardBackgroundColor(argb_hex)
              end
              --[[ 输入十六进制颜色代码.onClick=function()
      AlertDialog.Builder(this)
      .setTitle("设置颜色")--设置标题
      .setView(loadlayout(InputLayout))--设置布局
      .setPositiveButton("确定",function(v)--设置积极按钮
           颜色=edit.text
          写入文件("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml",颜色)
      end)
      .setNegativeButton("取消",nil)--设置消极按钮
      .show()--显示弹窗
      end]]
              --翻译进度
              argbBuild=AlertDialog.Builder(activity)
              argbBuild.setView(取色器)
              argbBuild.setTitle("其他组件强调色设置")
              argbBuild.setPositiveButton("设置", {
                onClick=function(view)
                  --[[local a=拖动一.getProgress()
    local r=拖动二.getProgress()
    local g=拖动三.getProgress()
    local b=拖动四.getProgress()
    local argb_hex=(a<<24|r<<16|g<<8|b)
    local argb_str=string.format("%#x", argb_hex)
    activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(argb_str)]]
                  --颜色设置提示文字.textColor=颜色文本.Text
                  activity.result{"变更"}
                  activity.finish()
                  --字符串替换
                  颜色=string.gsub(颜色文本.Text,"0x","#",1)
                  写入文件("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml",颜色)
                end
              })
              argbBuild.setNegativeButton("取消",{onClick=function()

                end})--设置否认按钮
              argbBuild.setNeutralButton("默认",{onClick=function()
                  activity.result{"变更"}
                  activity.finish()
                  写入文件("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml","#FF33A7AA")
                end})--设置否认按钮
              --实例化对话框
              argbDialog=argbBuild.create()
              argbDialog.setCanceledOnTouchOutside(false)
              function showArgbDialog()
                原颜色.text="原颜色为"..io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")
                --展示对话框
                argbDialog.show()
                --更新颜色
                updateArgb()
              end
              showArgbDialog()

            end
          };
        };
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

function 波纹(id,颜色)
  import "android.content.res.ColorStateList"local attrsArray = {android.R.attr.selectableItemBackgroundBorderless}
  local typedArray =activity.obtainStyledAttributes(attrsArray)
  ripple=typedArray.getResourceId(0,0)
  Pretend=activity.Resources.getDrawable(ripple)
  Pretend.setColor(ColorStateList(int[0].class{int{}},int{颜色}))
  id.setBackground(Pretend.setColor(ColorStateList(int[0].class{int{}},int{颜色})))
end
--[[波纹(其他组件颜色,0xFF7F7F7F)--0xFF7F7F7F
波纹(顶栏部件颜色,0xFF7F7F7F)
波纹(顶栏颜色,0xFF7F7F7F)]]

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
if 夜间模式=="打开" then

 else
  import "com.nirenr.Color"
  import "android.graphics.Color"
  Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

end
if 夜间模式=="打开" then
  夜间模式Switch.setChecked(true)
 else
  夜间模式Switch.setChecked(false)
end

夜间模式Switch.setOnCheckedChangeListener{
  onCheckedChanged=function(g,c)
    if c==true then
      --print("已开启")
      写入文件("/data/data/"..activity.getPackageName().."/夜间模式.xml","打开")
     else
      写入文件("/data/data/"..activity.getPackageName().."/夜间模式.xml","关闭")
    end
    activity.result{"变更"}
    activity.finish()
  end}
是否设置图片为背景=io.open("/data/data/"..activity.getPackageName().."/是否设置图片为背景.xml"):read("*a")

if 是否设置图片为背景=="打开" then
  设置图片为背景Switch.setChecked(true)
 else
  设置图片为背景Switch.setChecked(false)
end

设置图片为背景Switch.setOnCheckedChangeListener{
  onCheckedChanged=function(g,c)
    if c==true then
      --print("已开启")
      图片存储=io.open("/sdcard/Mhedhf box/主页图片.png"):read("*a")
    if 图片存储=="" then
      print("未设置图片")
    设置图片为背景Switch.setChecked(false)
      else
      写入文件("/data/data/"..activity.getPackageName().."/是否设置图片为背景.xml","打开")
   activity.result{"变更"}
    activity.finish()
   end
     else
      写入文件("/data/data/"..activity.getPackageName().."/是否设置图片为背景.xml","关闭")
   activity.result{"变更"}
    activity.finish()
    end
  end}

设置背景图片.onClick=function()
  import "android.content.Intent"
  local intent= Intent(Intent.ACTION_PICK)
  intent.setType("image/*")
  this.startActivityForResult(intent,1)

end

--回调
function onActivityResult(requestCode,resultCode,intent)
  if intent then
    local cursor =this.getContentResolver ().query(intent.getData(), nil, nil, nil, nil)
    cursor.moveToFirst()
    import "android.provider.MediaStore"
    local idx = cursor.getColumnIndex(MediaStore.Images.ImageColumns.DATA)
    fileSrc = cursor.getString(idx)
    bit=nil
    --fileSrc回调路径路径
    import "android.graphics.BitmapFactory"
   -- bit =BitmapFactory.decodeFile(fileSrc)
    --  iv.setImageBitmap(bit)
    LuaUtil.copyDir(fileSrc,"/sdcard/Mhedhf box/主页图片.png")
  activity.result{"变更"}
    activity.finish()
  end
end--nirenr