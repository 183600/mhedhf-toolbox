require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
import "com.michael.NoScrollListView"--导入可以嵌套在Scrollview里的列表
import "mods.func"--存储功能
activity.ActionBar.hide()
--activity.setContentView(loadlayout(layout))
--标题
--activity.setTitle('ASD工具箱')
--picsave="/sdcard/download/alitao/web_picture/" --注意后面有个/才是文件夹
picture="/sdcard/Mhedhf box/picture/"
audio="/sdcard/Mhedhf box/audio/"
backup="/sdcard/Mhedhf box/Chronicle export/"
apk="/sdcard/Mhedhf box/apk/"
webapp="/sdcard/Mhedhf box/webapp/"
Base64="/sdcard/Mhedhf box/Base64/"
Android="/sdcard/Android/data/com.androlua.w/cache/"
File(audio).mkdirs()--如果只创建一级文件夹，请改为mkdir
File(picture).mkdir()
File(backup).mkdir()
File(apk).mkdir()
File(webapp).mkdir()
File(Base64).mkdir()
File(Android).mkdirs()
if 文件是否存在("/data/data/"..activity.getPackageName().."/源码提醒.xml")==false then
  写入文件("/data/data/"..activity.getPackageName().."/源码提醒.xml","打开")

  --普通对话框
  AlertDialog.Builder(this)
  .setTitle("提示")
  .setMessage("这是一个开源的软件，要不要获取源码？")
  .setPositiveButton("获取",{onClick=function(v)
      加载("http://www.iyuji.cn/iyuji/s/RWlIQnNReFJrWmxONjREaWEvR2hBUT09/1580171453352562")
      print("下载链接里面是带有源码的")
  end})
  --.setNeutralButton("中立",nil)
  .setNegativeButton("取消",nil)
  .show()
 else
end
if 文件是否存在("/data/data/"..activity.getPackageName().."/是否应用内打开.xml")==false then
  写入文件("/data/data/"..activity.getPackageName().."/是否应用内打开.xml","打开")
 else
end
if 文件是否存在("/data/data/"..activity.getPackageName().."/首次启用进入关于.xml")==false then
  写入文件("/data/data/"..activity.getPackageName().."/首次启用进入关于.xml","打开")
  activity.newActivity('guan')
 else
end

if 文件是否存在("/data/data/"..activity.getPackageName().."/顶栏颜色储存.xml")==false then
  写入文件("/data/data/"..activity.getPackageName().."/顶栏颜色储存.xml","#FFFAFAFA")
 else
end
if 文件是否存在("/data/data/"..activity.getPackageName().."/顶栏标题颜色储存.xml")==false then
  写入文件("/data/data/"..activity.getPackageName().."/顶栏标题颜色储存.xml","#FF33A7AA")
 else
end
if 文件是否存在("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml")==false then
  写入文件("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml","#FF4B4B4B")
 else
end
if 文件是否存在("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml")==false then
  写入文件("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml","#FF33A7AA")
 else
end
if 文件是否存在("/data/data/"..activity.getPackageName().."/隐藏侧滑栏顶部标题.xml")==false then
  写入文件("/data/data/"..activity.getPackageName().."/隐藏侧滑栏顶部标题.xml","关闭")
 else
end
if 文件是否存在("/data/data/"..activity.getPackageName().."/顶栏诗句.xml")==false then
  写入文件("/data/data/"..activity.getPackageName().."/顶栏诗句.xml","关闭")
 else
end
if 文件是否存在("/data/data/"..activity.getPackageName().."/把工具页面当做主页.xml")==false then
  写入文件("/data/data/"..activity.getPackageName().."/把工具页面当做主页.xml","关闭")
 else
end
if 文件是否存在("/data/data/"..activity.getPackageName().."/主页小标题颜色.xml")==false then
  写入文件("/data/data/"..activity.getPackageName().."/主页小标题颜色.xml","#8e000000")--#c7ffffff
 else
end
if 文件是否存在("/data/data/"..activity.getPackageName().."/翻译.xml")==false then
  写入文件("/data/data/"..activity.getPackageName().."/翻译.xml","有道翻译")--#c7ffffff
 else
end
if 文件是否存在("/data/data/"..activity.getPackageName().."/隐藏底栏.xml")==false then
  写入文件("/data/data/"..activity.getPackageName().."/隐藏底栏.xml","关闭")--#c7ffffff
 else
end
if 文件是否存在("/data/data/"..activity.getPackageName().."/是否隐藏返回上一级按钮.xml")==false then
  写入文件("/data/data/"..activity.getPackageName().."/是否隐藏返回上一级按钮.xml","关闭")--#c7ffffff
 else
end
if 文件是否存在("/data/data/"..activity.getPackageName().."/跟随系统夜间模式.xml")==false then
  写入文件("/data/data/"..activity.getPackageName().."/跟随系统夜间模式.xml","打开")--#c7ffffff
 else
end
if 文件是否存在("/data/data/"..activity.getPackageName().."/搜索历史.xml")==false then
  写入文件("/data/data/"..activity.getPackageName().."/搜索历史.xml","")--#c7ffffff
 else
end
if 文件是否存在("/data/data/"..activity.getPackageName().."/图片背景.xml")==false then
  写入文件("/data/data/"..activity.getPackageName().."/图片背景.xml","关闭")--#c7ffffff
 else
end
if 文件是否存在("/data/data/"..activity.getPackageName().."/是否设置图片为背景.xml")==false then
  写入文件("/data/data/"..activity.getPackageName().."/是否设置图片为背景.xml","关闭")--#c7ffffff
 else
end
--写入文件("/data/data/"..activity.getPackageName().."/图片背景.xml","/storage/emulated/0/WoodenLetter/picture/wallpaper/727205227_wallpaper.png")--#c7ffffff

if 文件是否存在("/data/data/"..activity.getPackageName().."/夜间模式.xml")==false then
  写入文件("/data/data/"..activity.getPackageName().."/夜间模式.xml","关闭")--#c7ffffff
 else
end
if 文件是否存在("/sdcard/Mhedhf box/主页图片.png")==false then
  写入文件("/sdcard/Mhedhf box/主页图片.png",[[]])
 else
end
if 文件是否存在("/sdcard/Mhedhf box/运行代码.lua")==false then
  写入文件("/sdcard/Mhedhf box/运行代码.lua",[[--运行代码
require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
activity.setTitle('运行代码')
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
]])
 else
end
function isNightMode()
  local configuration = activity.getResources().getConfiguration();
  return configuration.uiMode+1==configuration.UI_MODE_NIGHT_YES or configuration.uiMode-1==configuration.UI_MODE_NIGHT_YES or configuration.uiMode==configuration.UI_MODE_NIGHT_YES
end
跟随系统夜间模式=io.open("/data/data/"..activity.getPackageName().."/跟随系统夜间模式.xml"):read("*a")
if 跟随系统夜间模式=="打开" then
  if isNightMode() then
    --这里是变深色的代码
    --print("这里是变深色的代码")
    写入文件("/data/data/"..activity.getPackageName().."/夜间模式.xml","打开")
   else
    --这里是变浅色的代码
    --print("这里是变浅色的代码")
    写入文件("/data/data/"..activity.getPackageName().."/夜间模式.xml","关闭")
  end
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
import "mods.tabfunc"--存储功能
--SDK版本 = tonumber(Build.VERSION.SDK)



--导入包
import "android.content.Context"

function getwh(view)
  view.measure(View.MeasureSpec.makeMeasureSpec(0,View.MeasureSpec.UNSPECIFIED),View.MeasureSpec.makeMeasureSpec(0,View.MeasureSpec.UNSPECIFIED));
  height =view.getMeasuredHeight();
  width =view.getMeasuredWidth();
  return height
end



w=activity.width
h=activity.height
primaryc= 顶栏部件
--function 沉浸状态栏()
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
--end

--import "com.michael.NoScrollListView"--导入可以嵌套在Scrollview里的列表
--点击桌面上的快捷方式之后执行的事件
--另外这个快捷方式是要权限的
function onNewIntent(intent)
  -- print(tostring(intent.getData()))
  --写入文件("/data/data/"..activity.getPackageName().."/是否隐藏返回上一级按钮.xml","打开")
  运行代码(runfunc(tostring(intent.getData())))
  if (runfunc(tostring(intent.getData())):find"activity.newActivity") then
    activity.finish()
  end
end
--加载("http://qv0yo.haodejixie.cn/Tools/Pinyin/?&rand=9d29566a0abff3ed09d1843045002736")
是否设置图片为背景=io.open("/data/data/"..activity.getPackageName().."/是否设置图片为背景.xml"):read("*a")
function 取颜色亮度(color)
  local r=utf8.sub(color,3,4)
  local g=utf8.sub(color,5,6)
  local b=utf8.sub(color,7,8)
  function toint(e)--封装函数
    import 'java.lang.Long'
    return Long.parseLong(e, 16)
  end
  local grayLevel = toint(r) * 0.299 + toint(g) * 0.587 + toint(b) * 0.114;--RGB 模式转换成 YUV 模式，而 Y 是明亮度（灰阶），因此只需要获得 Y 的值而判断他是否足够亮就可以了
  if (grayLevel <= 192) then
    return true --黑
   else
    return false--白
  end
end
function 取小数点后面的n位(d,n)
  import "java.math.BigDecimal"
  b = BigDecimal(d)
  return b.setScale(n,BigDecimal.ROUND_HALF_UP).doubleValue()
end
--来源：Androlua官方2群--作者：@小白呀
--print(取小数点后面的n位(1.123456789,0))--取1.123457
--取小数点后面的n位(需要取的数值,要保留小数点后的几位)
--四舍五入法
--如果为1.0000000默认1.0
--是否设置图片为背景="打开"
if 是否设置图片为背景=="打开" then
  背景qwe="/sdcard/Mhedhf box/主页图片.png"
  背景qwe2="#00000000"
  Bitmap2=loadbitmap(背景qwe)
  zbg=取小数点后面的n位(Bitmap2.height/2,1)
  zbk=取小数点后面的n位(Bitmap2.width/2,1)
  y=Bitmap2.getPixel(zbk,zbg)
  xpcall(function()
    if 取颜色亮度(y) then
      --判断图片比较暗
      主页文字颜色=0xff2c2c2c
      主页卡片颜色=0x9cffffff
      主页底栏颜色="#c4ffffff"
      主页文字颜色2=0x9cffffff
     else
      --判断图片比较亮
      主页文字颜色=0xFFffffff
      主页卡片颜色=0x9c000000
      主页底栏颜色="#c4000000"
      主页文字颜色2=0xff8b8b8b
    end
    end,function(e)
    --判断错误执行的事件
    主页文字颜色=0xff2c2c2c
    主页卡片颜色=0x9cffffff
    主页底栏颜色="#c4ffffff"
    主页文字颜色2=0x9cffffff
  end)
 else
  背景qwe=背景2
  背景qwe2=背景2
  主页文字颜色=文字
  主页文字颜色2=0xff8b8b8b
  主页卡片颜色=卡片
  主页底栏颜色=底栏
end
yuxuan=
{
  DrawerLayout;--侧滑布局
  id='侧滑布局';
  {
    LinearLayout;--线性布局
    Orientation='vertical';--布局方向
    layout_width='fill';--布局宽度
    layout_height='fill';--布局高度
    background=背景qwe,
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
      FrameLayout;--线性布局
      layout_width='fill';--布局宽度
      layout_height='fill';--布局高度
      id='主页';
      {
        LinearLayout;--线性布局
        Orientation='vertical';--布局方向
        layout_width='fill';--布局宽度
        layout_height='fill';--布局高度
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
              layout_width="32dp";
              layout_height="32dp";
              layout_margin="12dp";
              gravity="center";
              orientation="vertical";
              -- onClick=function()_drawer.openDrawer(Gravity.LEFT)end;
              id="Sideslip";
              {
                TextView;
                layout_width="18.8dp";
                layout_height="2.2dp";
                BackgroundColor=primaryc;
                id="_menu_1";
              };
              {
                TextView;
                layout_width="18.8dp";
                layout_height="2.2dp";
                BackgroundColor=primaryc;
                layout_marginTop="6";
                id="_menu_2";
              };
              {
                TextView;
                layout_width="18.8dp";
                layout_height="2.2dp";
                BackgroundColor=primaryc;
                layout_marginTop="6";
                id="_menu_3";
              };
            };

            {
              LinearLayout;
              layout_height="wrap_content";
              layout_weight="1";
              layout_gravity='left|center';
              orientation="vertical";
              id="标题按钮";
              {
                TextView;
                text="Mhedhf工具箱";
                textColor=io.open("/data/data/"..activity.getPackageName().."/顶栏标题颜色储存.xml"):read("*a");
                layout_gravity="left";
                textSize="18sp";
                layout_marginTop="0dp";
                Typeface=字体("Product2");
                id="标题";
                --  paddingleft="32dp";
              };
              {
                TextView;
                text="没有语录";
                textColor=小标题;
                layout_gravity="left";
                textSize="12sp";
                ellipsize='marquee',
                Selected=true,
                singleLine=true;--设置单行显示
                layout_marginTop="0dp";
                Typeface=字体("Product");
                id="小标题";
                -- paddingleft="32dp";
              };
            };

            {
              LinearLayout;
              gravity="center";
              layout_width="32dp";
              layout_margin="12dp";
              layout_height="32dp";
              id="menu0";
              {
                ImageView;
                layout_height="25dp";
                src="png/mmm.png";
                id="menu01";
                colorFilter=0xFFffffff;
                layout_width="25dp";
              };
            };

            {
              LinearLayout;
              gravity="center";
              layout_width="0dp";
              layout_height="0dp";
              id="menu2";
            };

          };

          {
            LinearLayout;
            elevation="6dp";
            layout_height="0dp";
            layout_width="36%w";
            layout_gravity="center";
            layout_marginTop="-0dp";
            {
              LinearLayout;
              id="huat";
              layout_height="0%h";
              layout_width="18%w";
              background="#FF018577";
            };

          };
          {
            Button;
            layout_width="fill";
            layout_marginTop="0%w";
            layout_height="0";
            layout_gravity="center_horizontal";
            backgroundColor="#FFDCDCDC";
            style="?android:attr/borderlessButtonStyle";
          };
        };
        --[[  {
      FrameLayout;
      layout_height="fill";
      layout_width="fill";]]
        {
          PageView;--滑动窗体
          id="slide";
          -- layout_height="fill",
          layout_weight="1";
          layout_height="-1";
          layout_width="-1";
          pages={--生成窗体布局
            {--滚动布局下必须有线性竖直布局
              LinearLayout,
              orientation="vertical",
              layout_width="fill",
              layout_height="fill",
              --id="swipeRefreshLayout";
              {
                CardView;--卡片控件
                layout_width="fill";
                elevation="0dp";
                radius="0dp";--4dp
                id="vngggggg";
                --Background="#fffefefe";
                background=背景qwe2,
                layout_margin="0dp";--10dp
                layout_gravity="center";
                layout_height="fill";

                {--添加一个list布局，这个时候list是空的，还没有匹配数据
                  --仅仅是在屏幕布局内开辟一块大空间作为list布局
                  GridView;--网格视图
                  fastScrollEnabled=true;
                  layout_width="fill";
                  numColumns=2;--每排显示网格数
                  layout_height="fill";--高度需要更苦list多少进行计算，或者自己根据自己的不同写表达式
                  --这里是分割线的意思
                  -- dividerHeight="0";
                  --  background=背景2,
                  id="yuxuan_list";
                  layout_margin='8dp';
                  verticalSpacing="16dp";
                  horizontalSpacing="16dp";
                  padding="8dp";
                  clipToPadding=false;
                  ScrollBarStyle=ScrollView.SCROLLBARS_OUTSIDE_OVERLAY;
                  --background="#ff4285f4",
                };
              };
            };
            {--滚动布局下必须有线性竖直布局
              LinearLayout,
              orientation="vertical",
              layout_width="fill",
              layout_height="fill",

              {
                CardView;--卡片控件
                layout_width="fill";
                elevation="0dp";
                radius="0dp";--4dp
                id="vngggggg";
                --Background="#fffefefe";
                background=背景qwe2,
                layout_margin="0dp";--10dp
                layout_gravity="center";
                layout_height="fill";
                {--滚动布局下必须有线性竖直布局
                  LinearLayout,
                  orientation="vertical",
                  gravity="center";
                  layout_width="fill",
                  layout_height="fill",
                  id="收藏2";
                  {
                    ImageView;
                    src="png/ic_star_outline.png";
                    layout_height="146dp";
                    --padding="10dp";
                    layout_width="146dp";
                    layout_margin="0dp";
                    ColorFilter=主页文字颜色2;--给图标上色
                    --找不到图标的老铁可以去酷安了解一下IconsLua+
                    layout_gravity="center",
                  };
                  {
                    TextView;
                    text="没有收藏(ー_ー)";
                    id="tittled";
                    textColor=主页文字颜色2;--给图标上色
                    textSize="20dp";
                  };
                },
                {--添加一个list布局，这个时候list是空的，还没有匹配数据
                  --仅仅是在屏幕布局内开辟一块大空间作为list布局
                  GridView;
                  fastScrollEnabled=true;
                  layout_width="fill";
                  layout_height="fill";--高度需要更苦list多少进行计算，或者自己根据自己的不同写表达式
                  --这里是分割线的意思
                  numColumns=2;--每排显示网格数
                  id="list";
                  layout_margin='8dp';
                  verticalSpacing="16dp";
                  horizontalSpacing="16dp";
                  padding="8dp";
                  clipToPadding=false;
                  ScrollBarStyle=ScrollView.SCROLLBARS_OUTSIDE_OVERLAY;
                  -- background=背景2,
                };
              };
            };
          };
        };
        {
          LinearLayout;
          layout_width="fill";
          layout_height="56dp";
          background=主页底栏颜色,
          layout_gravity="center";
          orientation="horizontal";
          Elevation="10dp";
          layout_marginBottom="0dp";
          layout_gravity="center|bottom";
          id="底栏";
          {
            TextView;
            layout_height="0dp";
            -- id="ROM2";
            --padding="10dp";
            layout_width="0dp";
            layout_margin="0dp";
            --    ColorFilter=0xff2c2c2c;--给图标上色
            --找不到图标的老铁可以去酷安了解一下IconsLua+
            layout_gravity="center",
          };
          {
            LinearLayout;
            -- layout_width=w/4;
            layout_weight="1";
            layout_height="fill";
            background="#00000000";
            {
              LinearLayout;
              id="window1";
              gravity="center";
              orientation="vertical",
              layout_width="fill";
              layout_height="fill";
              {
                ImageView;
                src="png/package_variant_black.png";
                layout_height="28dp";
                id="工具";
                --padding="10dp";
                layout_width="28dp";
                layout_margin="0dp";
                -- ColorFilter=0xff2c2c2c;--给图标上色
                --找不到图标的老铁可以去酷安了解一下IconsLua+
                layout_gravity="center",
              };
            };
          };
          {
            LinearLayout;
            -- layout_width=w/4;
            layout_weight="1";
            layout_height="fill";
            background="#00000000";
            {
              LinearLayout;
              id="window0";
              gravity="center";
              orientation="vertical",
              layout_width="fill";
              layout_height="fill";
              {
                ImageView;
                src="png/home.png";
                layout_height="28dp";
                id="收藏";
                --padding="10dp";
                layout_width="28dp";
                layout_margin="0dp";
                -- ColorFilter=0xff2c2c2c;--给图标上色
                --找不到图标的老铁可以去酷安了解一下IconsLua+
                layout_gravity="center",
              };
            };
          };
          --[[ {
        LinearLayout;
        -- layout_width=w/4;
        layout_weight="1";
        layout_height="fill";
        background="#00000000";
        {
          LinearLayout;
          id="window3";
          gravity="center";
          orientation="vertical",
          layout_width="fill";
          layout_height="fill";
          {
            ImageView;
            src="png/tbs.png";
            layout_height="24dp";
            id="网页";
            --padding="10dp";
            layout_width="24dp";
            layout_margin="0dp";
            -- ColorFilter=0xff2c2c2c;--给图标上色
            --找不到图标的老铁可以去酷安了解一下IconsLua+
            layout_gravity="center",
          };
          {
            TextView;
            text="网页";
            id="tittle3";
            textSize="13sp";
          };
        };
      };]]
        };
      };
    };
  };
    {
      --左侧滑栏布局
      LinearLayout;--线性布局
      Orientation='vertical';--布局方向
      layout_gravity='start';--重力属性
      layout_width='fill';--布局宽度
      layout_height='fill';--布局高度
      background=背景2;--布局背景颜色(或者图片路径)
      --  elevation="33dp";
      --gravity='center';--设置居中
      {
        ScrollView,
        layout_width="fill",
        layout_height="wrap",
        FillViewport=true,
        OverScrollMode=1,
        --  elevation="33dp";
        {
          --左侧滑栏布局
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
            TextView;--文本控件
            layout_width='wrap';--文本宽度
            layout_height='wrap';--文本高度
            -- Gravity='center';--重力属性
            layout_margin="28dp";
            id="Mhedhf工具箱",
            Typeface=字体("Product");
            layout_marginLeft="18dp";
            textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
            text='Mhedhf工具箱';--显示的文本
            textSize='22sp';--文本大小
          };
          {
            Button;
            layout_width="fill";
            layout_marginTop="-0%w";
            layout_height="2";
            layout_gravity="center_horizontal";
            backgroundColor="#FFDCDCDC";
            style="?android:attr/borderlessButtonStyle";
          };
          {
            CardView;--卡片控件
            layout_width="fill";
            elevation="0dp";
            radius="0dp";--4dp
            id="vngggggg";
            --Background="#fffefefe";
            CardBackgroundColor=背景2;
            layout_margin="0dp";--10dp
            layout_gravity="center";
            layout_height="fill";
            {
              --左侧滑栏布局
              LinearLayout;--线性布局
              Orientation='vertical';--布局方向
              layout_width='fill';--布局宽度
              layout_height='fill';--布局高度
              background="#FFFAFAFA";--布局背景颜色(或者图片路径)
              {--添加一个list布局，这个时候list是空的，还没有匹配数据
                --仅仅是在屏幕布局内开辟一块大空间作为list布局
                NoScrollListView;
                -- layout_width="fill";
                --layout_marginTop="1dp";
                fastScrollEnabled=true;
                layout_marginLeft="0dp";
                --layout_height="fill";--高度需要更苦list多少进行计算，或者自己根据自己的不同写表达式
                --这里是分割线的意思
                dividerHeight="0";
                id="list4";
                background=背景2,
                --background="#ff4285f4",
              };
              {
                Button;
                layout_width="fill";
                layout_marginTop="-0%w";
                layout_height="2";
                layout_gravity="center_horizontal";
                backgroundColor="#FFDCDCDC";
                style="?android:attr/borderlessButtonStyle";
              };
              {--添加一个list布局，这个时候list是空的，还没有匹配数据
                --仅仅是在屏幕布局内开辟一块大空间作为list布局
                NoScrollListView;
                -- layout_width="fill";
                --layout_marginTop="1dp";
                fastScrollEnabled=true;
                layout_marginLeft="0dp";
                layout_height="fill";--高度需要更苦list多少进行计算，或者自己根据自己的不同写表达式
                --这里是分割线的意思
                dividerHeight="0";
                background=背景2,
                id="list3";
                --background="#ff4285f4",
              };
            };
          };
        };
      };
    };
};














item={
  LinearLayout,
  orientation="horizontal",
  layout_width="fill",
  background=背景2,
  --[[id="fpll",
    {
      ImageView;
      src="png/package_variant_black.png";
      layout_width='24dp';
      layout_height='24dp';
      layout_gravity='left|center';
      layout_margin='10dp';
      layout_marginLeft='5dp';
      id='srcf';
      ColorFilter=0xff2c2c2c;--设置图片着色
      onClick=function()
      end
    };]]
  {
    TextView,
    id="srct",
    textColor=文字;
    textSize="14sp",
    background=背景2,
    layout_margin="10dp",
    --layout_width="fill",
    layout_width="304dp",
    --textIsSelectable=true,
    layout_marginLeft="3dp";
    layout_gravity="center",
  },
}

itemc=

{
  LinearLayout,
  orientation="horizontal",
  layout_width="fill",
  layout_height='56dp';
  --id="fpll",
  background=背景qwe2,
  {
    CardView;
    layout_margin='16dp';
    --  layout_marginTop='3dp';
    layout_gravity='center';
    -- layout_marginLeft="0%w";
    Elevation='0';
    layout_width='fill';
    layout_height='44dp';
    radius='8dp';
    CardBackgroundColor=主页卡片颜色;
    {
      LinearLayout,
      orientation="horizontal",
      layout_width="fill",
      layout_height='44dp';
      id='按钮';
      {
        ImageView;
        -- src=图标;
        layout_width='14dp';
        layout_height='44dp';
        layout_gravity='left|center';
        layout_margin='0dp';
        layout_marginLeft='0dp';
        id='菜cd单';
        ColorFilter=0xff444444;--设置图片着色
        onClick=function()
        end
      };
      {
        TextView,
        id="srct",
        textColor=主页文字颜色;
        textSize="14sp",
        Typeface=字体("Product2");
        --layout_margin="10dp",
        --layout_width="fill",
        -- layout_width="304dp",
        --textIsSelectable=true,
        layout_marginLeft="3dp";
        layout_gravity="left|center",
      },

    },
  },
}
--[[item={
  LinearLayout,
  orientation="horizontal",
  layout_width="fill",
  --layout_height='48dp';
  --id="fpll",
  background=背景qwe2,
    id='按钮';
    {
      LinearLayout,
      orientation="vertical",
      layout_width="fill",
      layout_height='fill';
      --BackgroundColor=卡片;
      id='收藏按钮';
      {
        ImageView;
        --  src=图标;
        layout_width='31dp';
        layout_height='31dp';
        layout_gravity='left|center';
        layout_margin='10dp';
        -- layout_marginLeft='14dp';
        id='菜cd单';
        ColorFilter=主页文字颜色;--设置图片着色
        onClick=function()
        end
      };
      {
        TextView,
        id="text",
        textColor=主页文字颜色;
        textSize="20sp",
        Typeface=字体("Product2");
        --layout_margin="10dp",
        --layout_width="fill",
        -- layout_width="304dp",
        --textIsSelectable=true,
        layout_marginLeft="10dp";
        layout_gravity="left|center",
      },

    },

}]]
item={
  LinearLayout,
  orientation="horizontal",
  layout_width="fill",
  layout_height='48dp';
  --id="fpll",
  background=背景qwe2,
  {
    CardView;
    --layout_margin='16dp';
    --  layout_marginTop='3dp';
    layout_gravity='center';
    -- layout_marginLeft="4%w";
    Elevation='0';
    layout_width='fill';
    layout_height='fill';
    radius='6dp';
    CardBackgroundColor=主页卡片颜色;
    id='按钮';
    {
      LinearLayout,
      orientation="horizontal",
      layout_width="fill",
      layout_height='fill';
      --BackgroundColor=卡片;
      id='收藏按钮';
      {
        ImageView;
        --  src=图标;
        layout_width='24dp';
        layout_height='24dp';
        layout_gravity='left|center';
        layout_margin='10dp';
        -- layout_marginLeft='14dp';
        id='菜cd单';
        ColorFilter=主页文字颜色;--设置图片着色
        onClick=function()
        end
      };
      {
        TextView,
        id="text",
        textColor=主页文字颜色;
        textSize="14sp",
        Typeface=字体("Product2");
        --layout_margin="10dp",
        --layout_width="fill",
        -- layout_width="304dp",
        --textIsSelectable=true,
        layout_marginLeft="3dp";
        layout_gravity="left|center",
      },

    },

  },
}

itemc2=
{
  LinearLayout,
  orientation="horizontal",
  layout_width="fill",
  layout_height='48dp';
  --id="fpll",
  id="背景",
  {
    ImageView;
    layout_height="24dp";
    id="srcf";
    --padding="10dp";
    layout_width="24dp";
    layout_margin="12dp";
    layout_marginLeft="18dp";
    ColorFilter=文字;--给图标上色
    --找不到图标的老铁可以去酷安了解一下IconsLua+
    layout_gravity="center",
  };
  {
    TextView,
    id="srct",
    textColor=文字;
    textSize="14sp",
    layout_margin="10dp",
    Typeface=字体("Product2");
    --layout_width="fill",
    layout_width="304dp",
    --textIsSelectable=true,
    layout_marginLeft="10dp";
    layout_gravity="center",

  },
  {
    TextView,
    id="srcb",
    --textColor="#ff000000";
    textSize="0sp",
    --layout_margin="0dp",
    --layout_width="fill",
    layout_width="304dp",
    --textIsSelectable=true,
    layout_marginLeft="3dp";
    layout_gravity="center",
  },
}
function 波纹2(颜色)
  import "android.content.res.ColorStateList"local attrsArray = {android.R.attr.selectableItemBackgroundBorderless}
  local typedArray =activity.obtainStyledAttributes(attrsArray)
  ripple=typedArray.getResourceId(0,0)
  Pretend=activity.Resources.getDrawable(ripple)
  Pretend.setColor(ColorStateList(int[0].class{int{}},int{颜色}))
  --  id.setBackground(Pretend.setColor(ColorStateList(int[0].class{int{}},int{颜色})))
  return Pretend.setColor(ColorStateList(int[0].class{int{}},int{颜色}))
end
activity.setContentView(loadlayout(yuxuan))
Mhedhf工具箱.getPaint().setFakeBoldText(true)
标题.getPaint().setFakeBoldText(true)
function 转0x(j)
  if #j==7 then
    jj=j:match("#(.+)")
    jjj=tonumber("0xff"..jj)
   else
    jj=j:match("#(.+)")
    jjj=tonumber("0x"..jj)
  end
  return jjj
end
function dp2px(dpValue)
  local scale = activity.getResources().getDisplayMetrics().scaledDensity
  return dpValue * scale + 0.5
end

import "android.graphics.drawable.GradientDrawable"
ch_item_checked_background = GradientDrawable()
.setShape(GradientDrawable.RECTANGLE)
.setColor(转0x(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a"))-0xde000000)
.setCornerRadii({0,0,dp2px(24),dp2px(24),dp2px(24),dp2px(24),0,0});

把工具页面当做主页=io.open("/data/data/"..activity.getPackageName().."/把工具页面当做主页.xml"):read("*a")
if 把工具页面当做主页=="打开" then
  slide.showPage(0)
end
--小标题.setVisibility(View.GONE)
--小标题.getPaint().setFakeBoldText(true)
--标题.getPaint().setFakeBoldText(true)
--一个小list模板已搭建好了，下面开始匹配数据

--创建一个空的列表为datas(列表就是可以存放多个数据的意思)
datas2={}

--创建了三个有数据的列表
aic={"png/package_variant_black.png","png/home.png"}
aw3={"分类","主页"}
mmp={"导出为xml","导出导入 添加 删改","导出为xml","当前为"}
--"当前为"..io.open("/data/data/"..activity.getPackageName().."/主页链接.xml"):read("*a")

--循环添加匹配有数据的列表到
--nj只是一个变量，你可以用其他变量代替
--在lua中#用来测长度，所以#aw,因为aw里面有3个数据，所以#aw=3
--就相当于  for  1,3   do
for nj=1,#aw3 do
  --给空的datas添加所有的数据
  --格式为  table.insert(空列表名称,{id=数据列表[nj]})
  table.insert(datas2,{srct=aw3[nj],srcf=aic[nj],srcb=mmp[nj]})
end
--
--创建适配器，将datas里面的数据匹配给itemc小项目
yuxuan_adpqyg=LuaAdapter(activity,datas2,itemc2)

--将小项目匹配给大list
list4.Adapter=yuxuan_adpqyg
--创建一个空的列表为datas(列表就是可以存放多个数据的意思)
datas={}

--创建了三个有数据的列表
aic={"png/palette_black.png","png/settings.png","png/lou.png"}
aw3={"主题","设置","关于"}
mmp={"导出为xml","导出导入 添加 删改","导出为xml","当前为"}
--"当前为"..io.open("/data/data/"..activity.getPackageName().."/主页链接.xml"):read("*a")

--循环添加匹配有数据的列表到
--nj只是一个变量，你可以用其他变量代替
--在lua中#用来测长度，所以#aw,因为aw里面有3个数据，所以#aw=3
--就相当于  for  1,3   do
for nj=1,#aw3 do
  --给空的datas添加所有的数据
  --格式为  table.insert(空列表名称,{id=数据列表[nj]})
  table.insert(datas,{srct=aw3[nj],srcf=aic[nj],srcb=mmp[nj]})
end
--
--创建适配器，将datas里面的数据匹配给itemc小项目
yuxuan_adpqy=LuaAdapter(activity,datas,itemc2)

--将小项目匹配给大list
list3.Adapter=yuxuan_adpqy
--datas[1]={srct="b"}
--设置滑动条&字体颜色
appp=activity.getWidth()
local kuan=appp/5.5
slide.setOnPageChangeListener(PageView.OnPageChangeListener{
  onPageScrolled=function(a,b,c)
    huat.setX(kuan*(b+a))
    -- datas2[1]={背景="b"}
    if c==0 then
      if a==0 then
        工具.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")))
        收藏.setColorFilter(主页文字颜色)
        --ROM2.setColorFilter(主页文字颜色)

       elseif a==1 then
        工具.setColorFilter(主页文字颜色)
        收藏.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")))
      end
    end
end})

function dp2px(dpValue)
  local scale = activity.getResources().getDisplayMetrics().scaledDensity
  return dpValue * scale + 0.5
end

--原工程一言修复打包错误
import"json"
--程序启动时会执行的事件
json=require ("json") --解析json字符
local url="https://api.gushi.ci/shuqing/aiqing.json"
--sj(m,"txt":"","state",m)
Http.get(url,nil,"utf8",nil,function(code,content,cookie,header)
  if(code==200 and content)then
    local json=json.decode(content)
    -- print(dump(json))--输出json字符
    --print(json.txt)
    sj=json.content
    ly=json.origin
    zz=json.author

    小标题.text=(sj)
   else
    --print("获取语录异常"..code)
    local aword={
      "夜雨清无寐，秋虫响易哀。",
      "夜雨潇潇至，天寒拥敝裘。",
      "夜半山雨来，梦觉还复息。",
      "夜帐不知雨，晓街初见泥。",
      "隔窗知夜雨，芭蕉先有声。",
      "银烛秋光冷画屏，轻罗小扇扑流萤。",
      "君问归期未有期，巴山夜雨涨秋池。",
      "世事漫随流水，算来一梦浮生。",
      "寒雨连江夜入吴，平明送客楚山孤。",
      "微雨眼明处，春信著南枝。",
      "云深不见山，雨密还遮树。",
      "忽讶微云得急雨，纵妨明月有清风。",
      "桃李春风一杯酒，江湖夜雨十年灯。",
      "一夜雨声凉到梦，万荷叶上送秋来。",
      "楚江微雨里，建业暮钟时。",
      "垂死病中惊坐起，谈笑风生又一年。",
      "连宵不寝听微雨，错喜檐花滴数行。",
      "日暮微雨中，州城带秋色。",
      "雨打江南树，一夜花开无数。",
      "与君同船渡，达岸各自归。",
      "相寻梦里路，飞雨落花中。",
      "不知何处雨，此间已觉凉。",
      "时有落花至，远随流水香。",
      "不摇香已乱，无风花自飞。",
      "不识朝云行雨处，空随春梦到人间。",
      "疏影横斜水清浅，暗香浮动月黄昏。",
      "江城如画里，山晚望晴空。",
      "落花人独立，微雨燕双飞。",
      "梦长梦短俱是梦，年来年去是何年。",
      "可怜日暮嫣香落，嫁与春风不用媒。",
      "最是人间留不住，朱颜辞镜花辞树。",
      "壮年听雨客舟中，江阔云低，断雁叫西风。",
      "十年旧约江南梦，独听寒山半夜钟。",
      "日暮酒醒人已远，满天风雨下西楼。",
      "浮天水送无穷树，带雨云埋一半山。",
      "晚泊孤舟古祠下，满川风雨看潮生。",
      "海棠未雨，梨花先雪，一半春休。",
      "落尽梨花春又了。满地残阳，翠色和烟老。",
      "飞絮飞花何处是，层冰积雪摧残，疏疏一树五更寒。" }
    local rand=math.random(#aword-#aword+1,#aword)
    -- activity.getActionBar().setSubtitle(aword[rand])
    小标题.text=(aword[rand])
    -- print("256")
  end
end)


import "com.nirenr.Color"
import "android.graphics.Color"

--menu01.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
--menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
--Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
--按钮切换界面
window0.onClick=function()
  slide.showPage(1)
end
window1.onClick=function()
  slide.showPage(0)
end

--[[网页2.onClick=function()
  activity.newActivity('mods/fenglei',{"在线工具"})
end
用户反馈.onClick=function()
  import "android.content.Intent"
  import "android.net.Uri"
  url="https://support.qq.com/embed/141328/"
  viewIntent = Intent("android.intent.action.VIEW",Uri.parse(url))
  activity.startActivity(viewIntent)
end
romasd.onClick=function()
  activity.newActivity('mods/fenglei',{"ROM仓库"})
end]]
menu0.onClick=function()
  activity.newActivity('ToolBoxsosuo')
end

隐藏侧滑栏顶部标题=io.open("/data/data/"..activity.getPackageName().."/隐藏侧滑栏顶部标题.xml"):read("*a")
if 隐藏侧滑栏顶部标题=="打开" then
  --控件隐藏
  ASD工具箱.setVisibility(View.GONE)
end
Sideslip.onClick=function()
  --打开侧滑
  侧滑布局.openDrawer(3)
end
波纹(window0,0xFF7F7F7F)--0xFF7F7F7F
波纹(window1,0xFF7F7F7F)--0xFF7F7F7F
--波纹(window2,0xFF7F7F7F)
--波纹(window3,0xFF7F7F7F)
波纹(menu0,0xFF7F7F7F)
波纹(Sideslip,0xFF7F7F7F)

list4.setOnItemClickListener(AdapterView.OnItemClickListener{
  onItemClick=function(parent,v,pos,id)
    侧滑布局.closeDrawer(3)
    slide.showPage(pos)
  end
})
import "android.graphics.drawable.GradientDrawable"
--侧滑滑动事件
侧滑布局.setDrawerListener(DrawerLayout.DrawerListener{
  onDrawerSlide=function(v,z)
    --侧滑滑动事件
    local k=侧滑布局.isDrawerOpen(3)
    if k==false then
      dz=z*180
     else
      dz=-z*180
    end
    --与标题栏图标联动
    Sideslip.Rotation=dz
    _menu_1.Rotation=z*45
    _menu_2.scaleX=1-z/3.8
    _menu_3.Rotation=-z*45
    _menu_1.scaleX=1-z/2.4
    _menu_1.setTranslationY(z*3.2)
    _menu_1.setTranslationX(z*8.)
    _menu_3.scaleX=1-z/2.4
    _menu_3.setTranslationY(-z*3.2)
    _menu_3.setTranslationX(z*8)
end})

ch_item_checked_background = GradientDrawable()
.setShape(GradientDrawable.RECTANGLE)
--.setColor(转0x(primaryc)-0xde000000)
--.setCornerRadii({0,0,dp2px(24),dp2px(24),dp2px(24),dp2px(24),0,0});

--创建一个空的列表为datas(列表就是可以存放多个数据的意思)
datas={}

--创建了三个有数据的列表 --别忘在下面和搜索页面添加！！！ --别忘在下面和搜索页面添加！！！ --别忘在下面和搜索页面添加！！！ --别忘在下面和搜索页面添加！！！ --别忘在下面和搜索页面添加！！！ --别忘在下面和搜索页面添加！！！
aic={"png/wb_sunny_black.png","png/settings_ethernet_black.png","png/tag_faces_black.png","png/adb_black.png","png/burst_mode_black.png","png/apps_black.png","png/__ic_fltbtn2.png","png/apps_black.png","png/tbs.png","png/archive_black.png"}
分类列表={"日常应用","极客应用","有趣应用","第三方应用","图片应用","计算应用","其他应用","全部应用","在线工具","ROM仓库"}
mmp={"导出为xml","导出导入 添加 删改","导出为xml","当前为"}
--"当前为"..io.open("/data/data/"..activity.getPackageName().."/主页链接.xml"):read("*a")

--循环添加匹配有数据的列表到
--nj只是一个变量，你可以用其他变量代替
--在lua中#用来测长度，所以#aw,因为aw里面有3个数据，所以#aw=3
--就相当于  for  1,3   do
for nj=1,#分类列表 do
  --给空的datas添加所有的数据
  --格式为  table.insert(空列表名称,{id=数据列表[nj]})
  table.insert(datas,{text=分类列表[nj],菜cd单=aic[nj],srcb=mmp[nj],收藏按钮={Background=波纹2(0xFF7F7F7F)}})
end
--创建适配器，将datas里面的数据匹配给itemc小项目
yuxuan_adp=LuaAdapter(activity,datas,item)
--将小项目匹配给大list
yuxuan_list.Adapter=yuxuan_adp
import "mods/fenglei"
yuxuan_list.setOnItemClickListener(AdapterView.OnItemClickListener{
  onItemClick=function(parent,v,pos,id) --别忘在下面和搜索页面添加！！！ --别忘在下面和搜索页面添加！！！ --别忘在下面和搜索页面添加！！！ --别忘在下面和搜索页面添加！！！
    views=(v.Tag.按钮)--模拟点击
    qwe=1
    import "android.graphics.Color"
    --local oldBackground=views.getBackground()
    -- views.setBackgroundColor(Color.parseColor("#30000000"));
    task(1,function()
      返回数据=v.Tag.text.text
      显示分类查看工具页面()
    end)
    task(20,function()
      --views.setBackgroundDrawable(oldBackground)
      --views.setBackgroundColor(Color.parseColor("#00ffffff"))
    end)
  end,
})


export="/sdcard/Asd box/Chronicle export/"
websave="/sdcard/Asd Browser/web_archive/"
backup="/sdcard/Asd Browser/backup/"
File(export).mkdirs()--如果只创建一级文件夹，请改为mkdir
--File(picture).mkdir()
--File(backup).mkdir()

function showDataDialog2(name,title,jdpuk)

  local data=getAllData(name)
  local keys=listKeys(data)
  local values=listValues(data)
  --[[if name=="历史记录" then
    图标="timelap.png"
  else]]
  图标="png/hjjwr.png"
  --end
  item=
  {
    CardView;
    Elevation='0';
    layout_width='fill';
    layout_height='48dp';
    radius='6dp';
    CardBackgroundColor=主页卡片颜色;
    {
      LinearLayout,
      orientation="horizontal",
      layout_width="fill",
      layout_height='fill';
      id='按钮';
      --  style="?android:attr/buttonBarButtonStyle";
      --  backgroundResource=ripple,
      gravity="center",
      {
        TextView,
        id="text",
        textColor=主页文字颜色;
        textSize="14sp",
        Typeface=字体("Product2");
        --layout_margin="10dp",
        --layout_width="fill",
        -- layout_width="304dp",
        --textIsSelectable=true,
        -- layout_marginLeft="3dp";
        layout_gravity="center",
      },

    },
  }
  local adpd=adapterData(values)
  local items=LuaAdapter(this,adpd,item)

  local dlb=AlertDialog.Builder(this)
  dlb.setTitle(title)
  local dl
  if #keys>0 then
    --list.setDividerHeight(0)
    list.Adapter=items
    list.onItemClick=function(adp,v,position,id)--3255273 2
      --webView.loadUrl(keys[id])
      qwe=1
      views=(v.Tag.按钮)--模拟点击

      import "android.graphics.Color"
      --local oldBackground=views.getBackground()
      -- views.setBackgroundColor(Color.parseColor("#30000000"));
      task(1,function()
        运行代码(runfunc(keys[id]))
      end)
      task(20,function()
        --views.setBackgroundDrawable(oldBackground)
        --  views.setBackgroundColor(Color.parseColor("#00ffffff"))
      end)
    end
    list.onItemLongClick=function(adp,v,pos,id)--325 52732
      import "android.content.Context"
      --导入包
      vibrator = activity.getSystemService(Context.VIBRATOR_SERVICE)
      vibrator.vibrate( long{0,40} ,-1)
      --{等待时间,振动时间,等待时间,振动时间,…}
      --{0,1000,500,1000,500,1000}
      --别忘了申明权限
      qwe=1
      views=(v.Tag.按钮)--模拟点击

      import "android.graphics.Color"
      --local oldBackground=views.getBackground()
      -- views.setBackgroundColor(Color.parseColor("#30000000"));
      task(1,function()
        --普通对话框
        AlertDialog.Builder(this)
        .setTitle("提示")
        .setMessage("确定要将此功能从收藏中删除吗？")
        .setPositiveButton("确定",{onClick=function()
            removeData("功能收藏",keys[id])
            items.remove(pos)
            table.remove(keys,id)
            table.remove(values,id)
            print("已删除")
            if #keys==0 then
              --控件可视
              收藏2.setVisibility(View.VISIBLE)
              --控件可视
              tittled.setVisibility(View.VISIBLE)
              import "android.view.animation.Animation"
              import "android.view.animation.ScaleAnimation"
              --设置动画的属性
              缩放动画=ScaleAnimation(0,1,0,1,Animation.RELATIVE_TO_SELF,0.5,Animation.RELATIVE_TO_SELF,0.5)
              缩放动画.setDuration(150)--设置动画时间
              缩放动画.setFillAfter(true)--设置动画后停留位置
              --缩放动画.setRepeatCount(-1)--设置无限循环
              --绑定动画
              收藏2.startAnimation(缩放动画)
            end
        end})
        --.setNeutralButton("中立",nil)
        .setNegativeButton("取消",nil)
        .show()
      end)
      task(500,function()
        --views.setBackgroundDrawable(oldBackground)
        --   views.setBackgroundColor(Color.parseColor("#00ffffff"))
      end)

    end
    --控件不可视
    收藏2.setVisibility(View.INVISIBLE)
    --控件不可视
    tittled.setVisibility(View.INVISIBLE)
   else
    --控件不可视
    -- list.setVisibility(View.INVISIBLE)

  end
  -- dlb.设置积极按钮("添加收藏",function()addDataDialog(name,"加入收藏",webView.getTitle(),webView.getUrl())
  --  end)
end
--putData("功能收藏","功能收藏","功能收藏")
showDataDialog2("功能收藏","记事本")

import "com.nirenr.Color"
import "android.graphics.Color"
--mToolbar.setBackgroundColor(Color.parseColor(t));



list3.setOnItemClickListener(AdapterView.OnItemClickListener{
  onItemClick=function(parent,v,pos,id)
    侧滑布局.closeDrawer(3)
    if pos == 0 then
      activity.newActivity('st/Theme')
    end
    if pos == 1 then
      activity.newActivity('st/st')
    end
    if pos == 2 then
      -- 写入文件("/data/data/"..activity.getPackageName().."/功能数量.xml",#on_pickedup)
      打开页面('guan',关于背景LinearLayout)
    end
  end
})
if 夜间模式=="打开" then
 else
  -- 侧滑布局.setScrimColor(0xff191919)
  import "com.nirenr.Color"
  import "android.graphics.Color"
  menu01.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
  --Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

end
隐藏底栏=io.open("/data/data/"..activity.getPackageName().."/隐藏底栏.xml"):read("*a")

if 隐藏底栏=="打开" then
  --设置高度
  linearParams = 底栏.getLayoutParams()
  linearParams.height =0
  底栏.setLayoutParams(linearParams)
end
顶栏诗句=io.open("/data/data/"..activity.getPackageName().."/顶栏诗句.xml"):read("*a")


if 顶栏诗句=="打开" then
  --控件隐藏
  小标题.setVisibility(View.GONE)
 else
  标题按钮.onClick=function()

    --普通对话框
    qweasd=AlertDialog.Builder(this)
    .setTitle("信息")
    .setMessage("内容:"..sj.."\n《"..ly.."》\n作者:"..zz.."")
    .setNegativeButton("关闭",nil)
    --[[.setNeutralButton("保存",{onClick=function(v)
     if not getData("记事本",sj) then
          putData("记事本",sj.."","内容:"..sj.."《"..ly.."》\n作者:"..zz.."")
       print("已保存")
         else
          print("该内容已存在")
                  end
     end})]]
    .show()
    message=qweasd.findViewById(android.R.id.message)
    message.TextIsSelectable=true
  end
end

function onResult(name,...)
  返回参数=...
  if 返回参数=="变更" then
    activity.recreate()--重构activity
  end
end
function dp2px(dpValue)
  local scale = activity.getResources().getDisplayMetrics().scaledDensity
  return dpValue * scale + 0.5
end

更多内容高=dp2px(56)

参数=0
function onKeyDown(code,event)
  if string.find(tostring(event),"KEYCODE_BACK") ~= nil then
    if 参数+2 > tonumber(os.time()) then
      activity.finish()
     else
      Toast.makeText(activity,"再按一次返回键退出" , Toast.LENGTH_SHORT )
      .show()
      参数=tonumber(os.time())
    end
    return true
  end
end

--aw3[1].背景["setBackgroundColor"]=(Color.parseColor("#FF232931"));
页面列表={}