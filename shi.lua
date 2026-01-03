require 'import'
import 'android.view.*'
import 'android.widget.*'
import 'android.graphics.*'
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)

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
  文字123=0x8bffffff
  activity.setTheme(android.R.style.Theme_Material)
 else
  背景=0xFFFAFAFA
  背景2="#FFFAFAFA"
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
function random(...)
  math.randomseed(tonumber(string.reverse(os.clock()))*100000)
  return math.random(...)
end

activity.Title= '贪吃蛇'

local W=activity.Width
local H=activity.Height
local bmp=Bitmap.createBitmap(W,H,Bitmap.Config.RGB_565)
local g=Canvas(bmp)
local pen=Paint()
local w=W/24
local m=23
local x=1
local y=1
local rect={}
local _rect={}
local n=4
rect[1]=Rect(w,w,w,w)
_rect[1]={x=1,y=1}

function p()
  X=random(0,m)
  Y=random(0,m)
  _Rect=Rect(X*w,Y*w,(X+1)*w-1,(Y+1)*w-1)
end

p()
local f=0
local m_x=0
local m_y=0
function tick()
  g=holder.lockCanvas()

  --如果画布尚未创建
  if not g then
    return
  end

  --如果超过屏幕
  x=x+m_x
  y=y+m_y
  if x>m then
    x=0
   elseif x<0 then
    x=m
   elseif y>m then
    y=0
   elseif y<0 then
    y=m
  end

  --移动蛇体位置
  local rectangle=Rect(x*w,y*w,(x+1)*w-1,(y+1)*w-1)
  table.insert (rect,1,rectangle)
  table.insert (_rect,1,{x=x,y=y})
  rect[n+1]= nil
  _rect[n+1]= nil

  --如果遇到食物
  if x==X and y==Y then
    n=n+1
    p()
    f=f+10
    tm.Interval=math.max(tm.Interval-2,20)
    标题.text= '得分：' ..f
  end

  --如果遇到自己
  recth=_rect[1]
  for r=5,#rect do
    if recth.x==_rect[r].x and recth.y==_rect[r].y then
      n=r
      rect[n]=nil
      f=0
      标题.text= '得分：' ..f
     elseif n<r then
      rect[r]=nil
    end
  end

  --绘制蛇和食物
  g.drawColor(背景)
  for k,rectangle in ipairs (rect) do
    g.drawRect(rectangle,pen)
  end
  g.drawRect(_Rect,pen)
  g.drawLine(0,W,W,W,pen)
  holder.unlockCanvasAndPost(ca)
end

tm=Ticker()
tm.Interval=200
tm.Enabled= true
tm.onTick=tick

function up()
  if st~='d' then
    m_x,m_y=0,-1
    st='u'
  end
end

function down()
  if st~='u' then
    m_x,m_y=0,1
    st='d'
  end
end

function left()
  if st~='r' then
    m_x,m_y=-1,0
    st='l'
  end
end

function right()
  if st~='l' then
    m_x,m_y=1,0
    st='r'
  end
end

--构建布局
layout={
  LinearLayout;
  layout_width="fill";
  layout_height="fill";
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
    SurfaceView;
    id="sureface";
    layout_width="fill";
    layout_height="fill";
    layout_weight=1;
  --  background=背景2;
  };
  {
    FrameLayout;
    {
      Button;
      text="↑";
      onClick="up";
      layout_gravity="center";
    };
    layout_width="fill";
  };
  {
    FrameLayout;
    {
      LinearLayout;
      {
        Button;
        text="←";
        onClick="left";
      };
      {
        Button;
        text="↓";
        onClick="down";
      };
      {
        Button;
        text="→";
        onClick="right";
      };
      layout_gravity="center";
    };
    layout_width="fill";
  };
  orientation="vertical";
};

activity.setContentView(layout)
callback=SurfaceHolder.Callback{
  surfaceChanged=function(holder,format,width,height)
  end,
  surfaceCreated=function(holder)
    ca=holder.lockCanvas()

    --如果没有启动定时器则启动
    if not tm.isRun() then
      tm.start()
      right()
    end
    holder.unlockCanvasAndPost(ca)
  end,
  surfaceDestroyed=function(holder)
  end
}
holder=sureface.getHolder()
holder.addCallback(callback)

function onStart()
  tm.Enabled=true
end

function onStop()
  tm.Enabled=false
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
if 夜间模式=="打开" then
  
  else
  import "com.nirenr.Color"
import "android.graphics.Color"
--menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

  end