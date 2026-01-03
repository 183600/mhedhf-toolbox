require "import"
import "android.widget.*"
import "android.view.*"
--argb0x="argb0x"
activity.setTitle('取色器')
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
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

--最后一版，完美不滑动PageView解决方案，不影响源PageView使用，无限使用等
--有问题联系QQ2187778735(dingyi)
function NoScrollPageView()

  return luajava.override(luajava.bindClass("android.widget.PageView"),{

    onInterceptTouchEvent=function(super,event)

      return false

    end,

    onTouchEvent=function(super,event)

      return false

    end

  })
end

--全局变量
w=activity.width
h=activity.height
bmp=nil
--导入包
import "android.content.Context"

function getwh(view)
  view.measure(View.MeasureSpec.makeMeasureSpec(0,View.MeasureSpec.UNSPECIFIED),View.MeasureSpec.makeMeasureSpec(0,View.MeasureSpec.UNSPECIFIED));
  height =view.getMeasuredHeight();
  width =view.getMeasuredWidth();
  return height
end
function 提示(内容)
  print(内容)
  --[[shamrock={
    LinearLayout;
    id="toastb";
    {
      TextView;
      padding="8dp";
      background="#12B8F6";
      textSize="15sp";
      TextColor="#ffffffff";
      layout_width="100%w";
      layout_height="40dp";
      gravity="center";
      text="提示出错";
      id="text_ts";
    };
  };
  local toast=Toast.makeText(activity,"内容",Toast.LENGTH_SHORT).setView(loadlayout(shamrock))
  --LENGTH_SHORT     2s
  --LENGTH_LONG      3.5s
  toast.setGravity(Gravity.BOTTOM,0, 0)
  --Gravity.BOTTOM   底部
  --Gravity.CENTER   中部
  --Gravity.TOP      顶部
  text_ts.Text=tostring(内容)
  toast.show()]]
end
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
import "mods.tabfunc"--存储功能
dingyi={
  LinearLayout;
  layout_width="fill";
  layout_height="fill";
  orientation="vertical";
  -- background=背景色,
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
      background=顶栏顶栏;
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
    HorizontalScrollView,
    layout_width="fill";
    layout_height="44dp";
    -- background=io.open("/data/data/"..activity.getPackageName().."/顶栏颜色储存.xml"):read("*a");
    {
      LinearLayout;
      --layout_width="fill";
      layout_height="44dp";
      -- background=io.open("/data/data/"..activity.getPackageName().."/顶栏颜色储存.xml"):read("*a");
      --layout_gravity="center";
      orientation="horizontal";
      {
        LinearLayout;
        layout_weight="1";
        layout_height="fill";
        background="#00000000";
        {
          CardView,
          cardElevation="0dp",
          layout_height="32dp";
          radius="16dp";
          layout_gravity="center";
          layout_margin="6dp";
          background=卡片;
          {
            LinearLayout;
            id="window1";
            gravity="center";
            layout_width="fill";
            layout_height="fill";

            {
              TextView;
              text="图片取色";
              layout_margin="5dp";
              layout_marginLeft="15dp";
              layout_marginRight="15dp";
              layout_gravity="center";
              Typeface=字体("Product2");
              id="tittle0";
              textSize="15sp";
            };
          };
        };
      };
      {
        LinearLayout;
        layout_weight="1";
        layout_height="fill";
        background="#00000000";
        {
          CardView,
          cardElevation="0dp",
          layout_height="32dp";
          radius="16dp";
          layout_gravity="center";
          layout_margin="6dp";
          background=卡片;
          {
            LinearLayout;
            id="window0";
            gravity="center";
            layout_width="fill";
            layout_height="fill";

            {
              TextView;
              text="调色板";
              layout_margin="5dp";
              layout_marginLeft="15dp";
              layout_marginRight="15dp";
              Typeface=字体("Product2");
              id="tittle1";
              textSize="15sp";
            };
          };
        };
      };
      {
        LinearLayout;
        layout_weight="1";
        layout_height="fill";
        background="#00000000";
        {
          CardView,
          cardElevation="0dp",
          layout_height="32dp";
          radius="16dp";
          layout_gravity="center";
          layout_margin="6dp";
          background=卡片;
          {
            LinearLayout;
            id="window2";
            gravity="center";
            layout_width="fill";
            layout_height="fill";

            {
              TextView;
              text="MD配色参考";
              layout_margin="5dp";
              layout_marginLeft="15dp";
              layout_marginRight="15dp";
              layout_gravity="center";
              Typeface=字体("Product2");
              id="tittle2";
              textSize="15sp";
            };
          };
        };
      };
    };
  };
  {
    FrameLayout;
    layout_height="fill";
    layout_width="fill";
    {
      NoScrollPageView;--滑动窗体
      id="slide";
      -- layout_height="fill",
      pages={--生成窗体布局
        {
          ScrollView,--纵向滚动
          layout_width='fill';--宽
          layout_height='fill';--高
          --background="mklsghdhdu";
          id="qrhv";
          {
            LinearLayout;
            layout_width="fill";
            layout_height="fill";
            orientation="vertical";

            {
              LinearLayout;
              layout_width="fill";
              --layout_height="25%w";
              orientation="horizontal";
              background=背景色,
              --  gravity="center";
              {
                LinearLayout;
                layout_width="fill";
                layout_weight="1";
                layout_width="-1";
                {
                  CardView;
                  layout_width="120dp";
                  layout_height="42dp";
                  layout_marginTop="4dp";
                  CardElevation='0';
                  --layout_gravity="Left|center";
                  layout_marginLeft="5dp";
                  background="#00000000";
                  radius="21dp";
                  --  id="a1";
                  {
                    CardView;
                    layout_width="fill";
                    layout_height="fill";
                    --layout_marginTop="4dp";
                    CardElevation='0';
                    --layout_gravity="Left|center";
                    -- layout_marginLeft="5dp";
                    background="#00000000";
                    radius="21dp";
                    id="a1";
                    {
                      Button;--按钮控件
                      text='颜色预览区';--显示的文本
                      textSize='15sp';--文字大小
                      textColor='#FFFFFFFF';--文本颜色
                      background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
                      Typeface=字体("Product2");
                      layout_width='fill';--按钮宽度
                      layout_height='fill';--按钮高度
                      style='?android:attr/buttonBarButtonStyle';--安卓5
                      id='a2';
                    };
                  };
                };
                {
                  CardView;
                  layout_width="100dp";
                  layout_height="42dp";
                  layout_marginTop="4dp";
                  CardElevation='0';
                  --layout_gravity="Left|center";
                  layout_marginLeft="5dp";
                  background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
                  radius="21dp";
                  id="选择图片p";
                  {
                    Button;--按钮控件
                    text='选择图片';--显示的文本
                    textSize='15sp';--文字大小
                    textColor='#FFFFFFFF';--文本颜色
                    background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
                    Typeface=字体("Product2");
                    layout_width='fill';--按钮宽度
                    layout_height='fill';--按钮高度
                    style='?android:attr/buttonBarButtonStyle';--安卓5
                    id='选择图片';
                  };
                };
              };
              {
                LinearLayout;
                layout_width="64dp";
                layout_height="42dp";
                orientation="vertical";
                layout_gravity="right|center";
                gravity="center";
                {
                  LinearLayout;
                  layout_width="64dp";
                  layout_height="42dp";
                  orientation="vertical";
                  layout_gravity="right|center";
                  gravity="center";
                  id="a4";
                  {
                    ImageView;
                    layout_gravity="center";
                    layout_width="27dp";
                    ColorFilter=文字;--给图标上色
                    -- layout_gravity="center";
                    src="fanyi/img/trans_copy_normal.png";--获得当前网页的图标   ;
                    layout_height="27dp";
                  };
                };
              };
            };
            {
              LinearLayout,
              layout_height="fill",
              layout_width="fill",
              orientation="vertical",
              id="tv2",
              background=背景色,
              {
                FrameLayout,
                layout_height=h/2,
                layout_width="fill",
                id="aa",
                {
                  TextView,
                  text='';--显示的文本  长按选择图片
                  layout_gravity="center";--重力属性
                  id="提示文字",
                  textSize='20sp';--文字大小
                };
                {
                  LinearLayout,
                  layout_height=h/2,
                  layout_width="fill",
                  -- background="#ffeeaa",
                  {
                    ImageView;
                    layout_height=h/2,
                    layout_width="fill",
                    id="iv",
                  },
                },
                {
                  LinearLayout,
                  layout_height=h/2,
                  layout_width="fill",
                  Gravity="center",
                  id="ll",
                  {
                    TextView,
                    layout_height="200",
                    layout_width="200",
                    id="tv",
                  },
                },

              },


              {
                LinearLayout,
                layout_height="fill",
                layout_width="fill",
                orientation="vertical",
                id="tv3",
                {
                  SeekBar,
                  layout_width="fill",
                  layout_marginTop='75dp';--布局顶距
                  id="sbx",
                },
                {
                  SeekBar,
                  layout_marginTop="15dp",
                  layout_width="fill",
                  id="sby",
                },

              },
            },
          },
        },
      {
  ScrollView,
  layout_width="fill",
  layout_height="wrap",
  FillViewport=true,
  OverScrollMode=1,
        {
          LinearLayout;
          orientation="vertical";
          layout_width="fill";
          layout_height="fill";
          --  gravity="center";
          {
            CardView;
            id="卡片图2";
            layout_margin="15dp";
            radius="8dp",
            elevation="0dp",
            layout_width="fill";
            layout_height="30%w";
            layout_gravity="center",
            {
              CardView;
              id="卡片图";
              radius="8dp",
              elevation="0dp",
              layout_width="fill";
              layout_height="30%w";
              layout_gravity="center",
            };
          };
          {
            TextView;
            layout_margin="0dp";
            --textSize="16sp";
            id="颜色文本";
            Typeface=字体("Product2");
            layout_gravity="center",
            textColor=文字123;
            -- textColor=左侧栏项目色;
          };
          {
            CardView;
            layout_margin='15dp';
            layout_gravity='center';
            CardElevation='0';
            layout_width='fill';
            layout_height='wrap';
            background=卡片;
            radius='8dp';
            {
              LinearLayout;
              orientation="vertical";
              layout_width="fill";
              layout_height="fill";
              {
                SeekBar;
                id="拖动一";
                layout_margin="15dp";
                layout_width="match";
                layout_gravity="center",
                layout_height="wrap";
              };
              {
                SeekBar;
                id="拖动二";
                layout_margin="15dp";
                layout_width="match";
                layout_gravity="center",
                layout_height="wrap";
              };
              {
                SeekBar;
                id="拖动三";
                layout_margin="15dp";
                layout_width="match";
                layout_gravity="center",
                layout_height="wrap";
              };
              {
                SeekBar;
                id="拖动四";
                layout_margin="15dp";
                layout_width="match";
                layout_gravity="center",
                layout_height="wrap";
              };
              {
                SeekBar;
                id="拖动五";
                layout_margin="15dp";
                layout_width="match";
                layout_gravity="center",
                layout_height="wrap";
              };
            };
          };
          {
            CardView;
            layout_width="120dp";
            layout_height="44dp";
            radius="22dp";
            background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
            layout_margin="30dp";
            layout_marginTop='0dp';
            Elevation="2dp";
            layout_gravity="center";
            {
              LinearLayout;
              layout_width="fill";
              layout_height="fill";
              orientation="horizontal";
              id="generate";
              {
                ImageView;
                layout_margin="8dp";
                layout_marginLeft="12dp";
                layout_width="27dp";
                ColorFilter=0xffffffff;--给图标上色
                layout_gravity="center";
                --layougravity="center";
                src="fanyi/img/trans_copy_normal.png";--获得当前网页的图标   ;
                layout_height="27dp";
              };
              {
                TextView;

                textSize="16sp";
                --   paddingRight="16dp";
                layout_marginLeft="12dp";
                Typeface=字体("Product");
                --paddingTop="8dp";
                layout_marginLeft="12dp";
                gravity="center";
                Text="复制";
                textColor=0xffffffff;
                layout_gravity="center";
              };
            };
          };
        };
      };
        {
          RelativeLayout;
          layout_width="-1";
          background=backgroundc;
          layout_height="-1";

          {
            LinearLayout;
            layout_width="-1";
            layout_height="-1";
            orientation="vertical";

            {
              GridView;
              id="lv";
              layout_width="-1";
              layout_height="-1";
            };
          };

        };
      };
    },

  }
}
activity.setContentView(loadlayout(dingyi))
function 控件边框(id,r,t,y)
  import "android.graphics.Color"
  InsideColor = Color.parseColor(t)
  import "android.graphics.drawable.GradientDrawable"
  drawable = GradientDrawable()
  drawable.setShape(GradientDrawable.RECTANGLE)
  --设置填充色
  drawable.setColor(InsideColor)
  --设置圆角 : 左上 右上 右下 左下
  drawable.setCornerRadii({r, r, r, r, r, r, r, r});
  --设置边框 : 宽度4.8 颜色
  drawable.setStroke(2, Color.parseColor(y))
  id.setBackgroundDrawable(drawable)
end
function dp2px(dpValue)
  local scale = activity.getResources().getDisplayMetrics().scaledDensity
  return dpValue * scale + 0.5
end
控件边框(卡片图2,dp2px("8"),"#00000000","#FFE0E0E0")--id，度数，内框透明，边框颜色
require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
import "android.provider.MediaStore"
import "android.content.Intent"
import "android.graphics.BitmapFactory"
import "android.provider.MediaStore"
import "android.graphics.BitmapFactory"
import "android.provider.MediaStore"
import "java.lang.Integer"
import "android.graphics.BitmapFactory"
import "android.graphics.Paint"
import "com.androlua.LuaDrawable"
import "android.content.Intent"
import "android.graphics.drawable.ColorDrawable"
import "android.graphics.Bitmap"
import "android.graphics.Canvas"
import "android.graphics.Rect"
import "android.content.Intent"
--[[function 取颜色亮度(color)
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
end]]


--初始化坐标
zbx=w/2
zby=h/4

--bmp
bmp=Bitmap.createBitmap(w,h/2,Bitmap.Config.ARGB_4444)

--视图

--长按选择图片
选择图片.onClick=function()
  intent= Intent(Intent.ACTION_PICK)
  intent.setType("image/*")
  this.startActivityForResult(intent,1)
end

function 绘制()
  myLuaDrawable=LuaDrawable(function(mCanvas,mPaint,mDrawable)

      --画笔属性
      mPaint.setAntiAlias(true)
      mPaint.setStyle(Paint.Style.STROKE)

      --外圆
      mPaint.setStrokeWidth(15)
      mPaint.setColor(外圆)
      mCanvas.drawCircle(100, 100, 90, mPaint);

      --内圆
      mPaint.setStrokeWidth(20)
      mPaint.setColor(内圆)
      mCanvas.drawCircle(100, 100, 75, mPaint);

      --十字架
      mPaint.setStrokeWidth(3)
      mPaint.setColor(十字架)
      mCanvas.drawLine(100, 0+35, 100, 200-35,mPaint);
      mCanvas.drawLine(0+35, 100, 200-35, 100,mPaint);

    end)
return myLuaDrawable
    --tv.background=myLuaDrawable

  end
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
--图片选择回调
function onActivityResult(requestCode,resultCode,intent)
  if intent then
    -- 提示(intent)

    cursor =activity.getContentResolver ().query(intent.getData(), nil, nil, nil, nil)
    cursor.moveToFirst()
    idx = cursor.getColumnIndex(MediaStore.Images.ImageColumns.DATA)
    fileSrc = cursor.getString(idx)
    --图片选择后的bitmap格式
    bitmap =BitmapFactory.decodeFile(fileSrc)

    --获取选择后的bitmap宽高
    bitw=bitmap.getWidth()
    bith=bitmap.getHeight()

    --图片如果过大,等比缩小到刚好适配
    function 等比无限缩小()
      while (true) do
        if bitw > w or bith > h/2 then
          bitw=bitw/1.1
          bith=bith/1.1
         else
          break
        end
      end
    end

    --等比修改后,bitmap宽高适配
    等比无限缩小()

    --将图片绘制到bmp中心
    rect=Rect(w/2-bitw/2,h/4-bith/2,bitw + w/2-bitw/2,bith+h/4-bith/2)

    --创建画布
    bmp=Bitmap.createBitmap(w,h/2,Bitmap.Config.ARGB_4444)

    mCanvas=Canvas(bmp)
    mPaint=Paint()
    mCanvas.drawBitmap(bitmap,nil, rect, mPaint);

    --显示
    iv.ImageBitmap=bmp
    提示文字.text=""
    
  xpcall(function()
y=bmp.getPixel(bitw/2,bith/2)
if 取颜色亮度(y) then
     -- c=0xFFffffff
     外圆=0x7fFFFFFF
     内圆=0xFFFFFFFF
     十字架=0xFFFFFFFF
     else
      --c=0xff2c2c2c
     外圆=0x7f000000
     内圆=0xFF888888
     十字架=0xFFA5A5A5
    end
          end,function(e)
    外圆=0x7f000000
     内圆=0xFF888888
     十字架=0xFFA5A5A5  
    end)
    
    tv.background=绘制()
    
    --提示(mCanvas)
   else
    --提示("未选择图片")
  end
end


--导入包
import "android.content.Context"

--设置大小(100)

function getwh(view)
  view.measure(View.MeasureSpec.makeMeasureSpec(0,View.MeasureSpec.UNSPECIFIED),View.MeasureSpec.makeMeasureSpec(0,View.MeasureSpec.UNSPECIFIED));
  height =view.getMeasuredHeight();
  width =view.getMeasuredWidth();
  return height
end


--初始化x轴seekbar属性
sbx.setMax(w-1);
sbx.setProgress(w/2);

--x轴seekbar监听
sbx.setOnSeekBarChangeListener{
  onStartTrackingTouch=function()
    --开始拖动
    标题.text="X轴修改"
  end,
  onStopTrackingTouch=function()
    --停止拖动
    标题.text=activity.Title
  end,
  onProgressChanged=function(SeekBar,progress)

    zbx=progress

    

    mColor = bmp.getPixel(zbx, zby)
    argb0x=Integer.toHexString(mColor)
    argb=("0x"..(argb0x))
    -- a1.setBackgroundDrawable(ColorDrawable(int(argb)))
    a2.setBackgroundDrawable(ColorDrawable(int(argb)))
    a2.setText(tostring(argb))
   -- y=bmp.getPixel(bitw/2,bith/2)
    if 取颜色亮度(tostring(argb)) then
     -- c=0xFFffffff
     外圆=0x7fFFFFFF
     内圆=0xFFFFFFFF
     十字架=0xFFFFFFFF
     else
      --c=0xff2c2c2c
     外圆=0x7f000000
     内圆=0xFF888888
     十字架=0xFFA5A5A5
    end
  --刷新
  tv.background=绘制()
  tv.setTranslationX(progress-w/2)
    if argb==0x0 then
      --提示("不要移动超出此区域")
    end

  end
}

--初始化y轴seekbar属性
sby.setMax((h/2)-1);
sby.setProgress(h/4);

--y轴seekbar监听
sby.setOnSeekBarChangeListener{
  onStartTrackingTouch=function()
    --开始拖动
    标题.text="Y轴修改"
  end,
  onStopTrackingTouch=function()
    --停止拖动
    标题.text=activity.Title
  end,
  onProgressChanged=function(SeekBar,progress)

    tv.setTranslationY(progress-h/4)

    zby=progress

    mColor = bmp.getPixel(zbx,zby)

    argb0x=Integer.toHexString(mColor)
    argb=("0x"..(argb0x))

    -- a1.setBackgroundDrawable(ColorDrawable(int(argb)))
    a2.setBackgroundDrawable(ColorDrawable(int(argb)))
    a2.setText(tostring(argb))
        if 取颜色亮度(tostring(argb)) then
     -- c=0xFFffffff
     外圆=0x7fFFFFFF
     内圆=0xFFFFFFFF
     十字架=0xFFFFFFFF
     else
      --c=0xff2c2c2c
     外圆=0x7f000000
     内圆=0xFF888888
     十字架=0xFFA5A5A5
    end
  --刷新
  tv.background=绘制()
    tv.setTranslationY(progress-h/4)
    --mToolbar.setBackgroundDrawable(ColorDrawable(int(argb)))
    if argb==0x0 then
      提示("不要移动超出此区域")
    end

  end
}

aa.onTouch=function(v,e)
  --获取手指点击的位置，不管是滑动，长按，点击，都会调用这个事件
  ex=e.getX()-40 --感觉getX的方法获取的坐标准一些，你也可以试试改成getRawX
  ey=e.getY()-40
  if e.x>0 and e.x<w*0.2 then
    --[[ print("右滑 x"..e.x.." y "..e.y)
 sby.progress=e.y
      sbx.progress=e.x
      tv.setTranslationY(ey-w/2)
      zby=e.y

      mColor = bmp.getPixel(zbx,zby)

      argb0x=Integer.toHexString(mColor)
      argb=("0x"..(argb0x))

      -- a1.setBackgroundDrawable(ColorDrawable(int(argb)))
      a2.setBackgroundDrawable(ColorDrawable(int(argb)))
      a2.setText(tostring(argb))
      --mToolbar.setBackgroundDrawable(ColorDrawable(int(argb)))
      if argb==0x0 then
        提示("不要移动超出此区域")
      end

      zbx=e.x

      tv.setTranslationX(ex-w/2)

      mColor = bmp.getPixel(zbx, zby)
      argb0x=Integer.toHexString(mColor)
      argb=("0x"..(argb0x))
      -- a1.setBackgroundDrawable(ColorDrawable(int(argb)))
      a2.setBackgroundDrawable(ColorDrawable(int(argb)))
      a2.setText(tostring(argb))

      if argb==0x0 then
        提示("不要移动超出此区域")
      end
]]
   else
    if ex<0 then
     else
      if ey<0 then
       else
        sby.progress=ey
        sbx.progress=ex
        
        zby=ey

        mColor = bmp.getPixel(zbx,zby)

        argb0x=Integer.toHexString(mColor)
        argb=("0x"..(argb0x))

        -- a1.setBackgroundDrawable(ColorDrawable(int(argb)))
        a2.setBackgroundDrawable(ColorDrawable(int(argb)))
        a2.setText(tostring(argb))
        --mToolbar.setBackgroundDrawable(ColorDrawable(int(argb)))
        if argb==0x0 then
          提示("不要移动超出此区域")
        end

        zbx=ex

        

        mColor = bmp.getPixel(zbx, zby)
        argb0x=Integer.toHexString(mColor)
        argb=("0x"..(argb0x))
        -- a1.setBackgroundDrawable(ColorDrawable(int(argb)))
        a2.setBackgroundDrawable(ColorDrawable(int(argb)))
        a2.setText(tostring(argb))
if 取颜色亮度(tostring(argb)) then
     -- c=0xFFffffff
     外圆=0x7fFFFFFF
     内圆=0xFFFFFFFF
     十字架=0xFFFFFFFF
     else
      --c=0xff2c2c2c
     外圆=0x7f000000
     内圆=0xFF888888
     十字架=0xFFA5A5A5
    end
  --刷新
  tv.background=绘制()
  tv.setTranslationY(ey-w/2)
  tv.setTranslationX(ex-w/2)
        if argb==0x0 then
          提示("不要移动超出此区域")
        end


      end
    end
  end



end

a4.onClick=function()
  if argb0x==nil then
    print("未取色")
   else
    pop=PopupMenu(activity,a4)
    menu=pop.Menu
    menu.add("#"..argb0x).onMenuItemClick=function(a)
      --先导入包
      import "android.content.*"
      activity.getSystemService(Context.CLIPBOARD_SERVICE).setText("#"..argb0x)
      提示("复制成功")
    end
    menu.add(argb).onMenuItemClick=function(a)
      import "android.content.*"
      activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(argb)
      提示("复制成功")
    end
    menu.add(mColor.."").onMenuItemClick=function(a)
      import "android.content.*"
      activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(mColor.."")
      提示("复制成功")
    end

    if argb=="0" then
     else
     menu.add(string.format("%d",argb)).onMenuItemClick=function(a)
      import "android.content.*"
      activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(string.format("%d",argb))
      提示("复制成功")
    end
      Xe="#"..string.sub(argb,5,10);--年
      menu.add(Xe).onMenuItemClick=function(a)
        import "android.content.Context"
        activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(qwe2)
        print("已复制到剪贴板")
      end
    end
    pop.show()--显示
  end
end

function 波纹(id,颜色)
  import "android.content.res.ColorStateList"local attrsArray = {android.R.attr.selectableItemBackgroundBorderless}
  local typedArray =activity.obtainStyledAttributes(attrsArray)
  ripple=typedArray.getResourceId(0,0)
  Pretend=activity.Resources.getDrawable(ripple)
  Pretend.setColor(ColorStateList(int[0].class{int{}},int{颜色}))
  id.setBackground(Pretend.setColor(ColorStateList(int[0].class{int{}},int{颜色})))
end

波纹(a4,0xFF7F7F7F)
波纹(aa,0xFF7F7F7F)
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
import "android.graphics.PorterDuffColorFilter"
import "android.graphics.PorterDuff"
拖动一.setMax(255)
拖动二.setMax(255)
拖动三.setMax(255)
拖动四.setMax(255)
拖动五.setMax(255)
拖动一.setProgress(0xff)
拖动二.setProgress(0x1e)
拖动三.setProgress(0x8a)
拖动四.setProgress(0xe8)
拖动五.setProgress(0xff)
--监听
拖动一.setOnSeekBarChangeListener{
  onStartTrackingTouch=function()
    --开始拖动
    标题.text="Alpha"
  end,
  onStopTrackingTouch=function()
    --停止拖动
    标题.text=activity.Title
    mToolbar.setBackgroundColor(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏颜色储存.xml"):read("*a")));
  end,
  onProgressChanged=function(view, i)
    updateArgb()
  end
}

拖动二.setOnSeekBarChangeListener{
  onStartTrackingTouch=function()
    --开始拖动
    标题.text="Red"
  end,
  onStopTrackingTouch=function()
    --停止拖动
    标题.text=activity.Title
    mToolbar.setBackgroundColor(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏颜色储存.xml"):read("*a")));
  end,
  onProgressChanged=function(view, i)
    updateArgb()
  end
}

拖动三.setOnSeekBarChangeListener{
  onStartTrackingTouch=function()
    --开始拖动
    标题.text="Green"
  end,
  onStopTrackingTouch=function()
    --停止拖动
    标题.text=activity.Title
    mToolbar.setBackgroundColor(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏颜色储存.xml"):read("*a")));
  end,
  onProgressChanged=function(view, i)
    updateArgb()
  end
}

拖动四.setOnSeekBarChangeListener{
  onStartTrackingTouch=function()
    --开始拖动
    标题.text="Blue"
  end,
  onStopTrackingTouch=function()
    --停止拖动
    标题.text=activity.Title
    mToolbar.setBackgroundColor(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏颜色储存.xml"):read("*a")));
  end,
  onProgressChanged=function(view, i)

    updateArgb()
  end
}
拖动五.setOnSeekBarChangeListener{
  onStartTrackingTouch=function()
    --开始拖动
    标题.text="灰色调节器"
  end,
  onStopTrackingTouch=function()
    --停止拖动
    标题.text=activity.Title
    mToolbar.setBackgroundColor(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏颜色储存.xml"):read("*a")));
  end,
  onProgressChanged=function(view, i)
    qew=拖动五.getProgress()
    --拖动一.setProgress(qew)
    拖动二.setProgress(qew)
    拖动三.setProgress(qew)
    拖动四.setProgress(qew)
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
  mToolbar.setBackgroundColor(argb_hex)
end

generate.onClick=function()

  --[[local a=拖动一.getProgress()
    local r=拖动二.getProgress()
    local g=拖动三.getProgress()
    local b=拖动四.getProgress()
    local argb_hex=(a<<24|r<<16|g<<8|b)
    local argb_str=string.format("%#x", argb_hex)
    activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(argb_str)]]
  qwe=颜色文本.text
  qwe2=string.gsub(颜色文本.Text,"0x","#",1)
  pop=PopupMenu(activity,generate)
  menu=pop.Menu
  menu.add(qwe).onMenuItemClick=function(a)
    import "android.content.Context"
    activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(颜色文本.text)
    print("已复制到剪贴板")
  end
  menu.add(qwe2).onMenuItemClick=function(a)
    import "android.content.Context"
    activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(qwe2)
    print("已复制到剪贴板")
  end
  if qwe=="0" then
   else
    Xe="#"..string.sub(qwe,5,10);
    menu.add(Xe).onMenuItemClick=function(a)
      import "android.content.Context"
      activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(qwe2)
      print("已复制到剪贴板")
    end
  end
  pop.show()--显示@音六站长～

end
function 拖动条颜色(id,颜色)
  id.ProgressDrawable.setColorFilter(PorterDuffColorFilter(颜色,PorterDuff.Mode.SRC_ATOP))
  --修改SeekBar滑块颜色
  id.Thumb.setColorFilter(PorterDuffColorFilter(颜色,PorterDuff.Mode.SRC_ATOP))
end
拖动条颜色(拖动一,文字)
拖动条颜色(拖动二,0xFFF44236)
拖动条颜色(拖动三,0xFF4CB050)
拖动条颜色(拖动四,0xFF2196F3)
拖动条颜色(拖动五,0xFF888888)
拖动条颜色(sbx,Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")))
拖动条颜色(sby,Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")))
function showArgbDialog()
  --展示对话框
  --   argbDialog.show()
  --更新颜色
  updateArgb()
end
showArgbDialog()

slide.setOnPageChangeListener(PageView.OnPageChangeListener{
  onPageScrolled=function(a,b,c)
    if c==0 then
      mToolbar.setBackgroundColor(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏颜色储存.xml"):read("*a")));
      if a==0 then
        tittle0.setTextColor(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")))
        tittle1.setTextColor(0xFF7F7F7F)
        tittle2.setTextColor(0xFF7F7F7F)
       elseif a==1 then
        tittle0.setTextColor(0xFF7F7F7F)
        tittle1.setTextColor(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")))
        tittle2.setTextColor(0xFF7F7F7F)
       elseif a==2 then
        tittle0.setTextColor(0xFF7F7F7F)
        tittle1.setTextColor(0xFF7F7F7F)
        tittle2.setTextColor(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")))
      end
    end
  end})

--按钮切换界面
window1.onClick=function()
  slide.showPage(0)
end
window0.onClick=function()
  slide.showPage(1)
end
window2.onClick=function()
  slide.showPage(2)
end
波纹(window0,0xFF7F7F7F)--0xFF7F7F7F
波纹(window1,0xFF7F7F7F)--0xFF7F7F7F
波纹(window2,0xFF7F7F7F)--0xFF7F7F7F
波纹(选择图片,0xFF7F7F7F)--0xFF7F7F7F
波纹(generate,0xFF7F7F7F)--0xFF7F7F7F
--导入包
import "android.content.Context"

function getwh(view)
  view.measure(View.MeasureSpec.makeMeasureSpec(0,View.MeasureSpec.UNSPECIFIED),View.MeasureSpec.makeMeasureSpec(0,View.MeasureSpec.UNSPECIFIED));
  height =view.getMeasuredHeight();
  width =view.getMeasuredWidth();
  return height
end

require "import"
--import "mods.muk"

--activity.setContentView(loadlayout("layout/tools-mdcolor"))
function dp2px(dpValue)
  local scale = activity.getResources().getDisplayMetrics().scaledDensity
  return dpValue * scale + 0.5
end

--波纹({fh},"圆主题")

mml={
  LinearLayout;
  layout_width="-1";
  layout_height="-2";
  orientation="vertical";
  {
    CardView;
    CardElevation="0dp";
    CardBackgroundColor=卡片;
    Radius="8dp";
    layout_width="-1";
    layout_height="-2";
    layout_margin="16dp";
    layout_marginTop="8dp";
    layout_marginBottom="8dp";
    {
      LinearLayout;
      layout_width="-1";
      gravity="left|center";
      layout_height="-1";
      {
        CardView;
        radius="24dp";
        layout_width="48dp";
        layout_height="48dp";
        layout_margin="16dp";
        elevation="1dp";
        {
          TextView;
          layout_width="-1";
          layout_height="-1";
          id="yb";
          Typeface=字体("Product");
        };
      };
      {
        LinearLayout;
        layout_width="-1";
        layout_height="-1";
        orientation="vertical";
        gravity="left|center";
        {
          TextView;
          textSize="16sp";
          layout_height="-2";
          layout_width="-1";
          layout_marginTop="16dp";
          layout_marginLeft="16dp";
          layout_marginRight="16dp";
          id="bt";
          Typeface=字体("Product");
        };
        {
          TextView;
          textColor="#ff424242";
          textSize="14sp";
          layout_height="-2";
          layout_width="-1";
          layout_marginTop="4dp";
          layout_marginBottom="16dp";
          layout_marginLeft="16dp";
          layout_marginRight="16dp";
          id="nr";
          Typeface=字体("Product");
        };
        {
          TextView;
          layout_height="0";
          layout_width="0";
          id="ys";
          Typeface=字体("Product");
        };
      };
    };
  };
};

adp=LuaAdapter(activity,mml)
import "android.graphics.drawable.ColorDrawable"
import "com.androlua.LuaAdapter"
import "com.androlua.LuaDrawable"
function 添加项目(bt,yw,ysn)
  adp.add{
    bt={text=bt,textColor=tonumber(ysn)},
    yb={Background=ColorDrawable(tonumber(ysn))},
    nr={text=yw,textColor=tonumber(ysn)},
    ys=ysn
  }
end

添加项目("红色","Red","0xFFF44336")
添加项目("粉色","Pink","0xFFE91E63")
添加项目("紫色","Purple","0xFF9C27B0")
添加项目("深紫","Deep Purple","0xFF673AB7")
添加项目("靛蓝","Indigo","0xFF3F51B5")
添加项目("蓝色","Blue","0xFF2196F3")
添加项目("亮蓝","Light Blue","0xFF03A9F4")
添加项目("青色","Cyan","0xFF00BCD4")
添加项目("鸭绿","Teal","0xFF009688")
添加项目("绿色","Green","0xFF4CAF50")
添加项目("亮绿","Light Green","0xFF8BC34A")
添加项目("青柠","Lime","0xFFCDDC39")
添加项目("黄色","Yello","0xFFFFEB3B")
添加项目("琥珀","Amber","0xFFFFC107")
添加项目("橙色","Orange","0xFFFF9800")
添加项目("深橙","Deep Orange","0xFFFF5722")
添加项目("棕色","Brown","0xFF795548")
添加项目("灰色","Grey","0xFF9E9E9E")
添加项目("蓝灰","Blue Grey","0xFF607D8B")

lv.Adapter=adp
lv.onItemClick=function(l,v,p,i)
  activity.newActivity("tools-viewmdcolor",{v.Tag.bt.Text,v.Tag.ys.Text,v.Tag.nr.Text})
end
控件边框(a1,dp2px("21"),"#00000000","#FFE0E0E0")--id，度数，内框透明，边框颜色
