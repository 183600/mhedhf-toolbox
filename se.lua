require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"

import "com.androlua.*"
import "android.graphics.*"
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
activity.ActionBar.hide()
--隐藏状态栏
activity.getWindow().setFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN, WindowManager.LayoutParams.FLAG_FULLSCREEN);
--导航栏
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_NAVIGATION)

--布局表中调用
import "android.graphics.Typeface"
import "android.graphics.Typeface"
import "java.io.File"
import "android.view.Gravity"
import "android.view.MotionEvent"
import "android.graphics.Paint"
import "com.androlua.LuaDrawable"
import "android.util.TypedValue"
import "android.os.Build"
import "android.widget.TextView"
import "android.R$id"
import "android.widget.LinearLayout"
import "android.widget.FrameLayout"

--仿一个木函尺子功能，代码有点乱。
--想做个吸附功能

--各种单位之间转换函数
function dpTopx(sdp)
  import "android.util.TypedValue"
  dm=this.getResources().getDisplayMetrics()
  types={px=0,dp=1,sp=2,pt=3,["in"]=4,mm=5}
  n,ty=sdp:match("^(%-?[%.%d]+)(%a%a)$")
  return TypedValue.applyDimension(types[ty],tonumber(n),dm)
end
mm=dpTopx("1mm")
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

activity.setContentView(loadlayout({
  FrameLayout,
  layout_height="fill";
  layout_width="fill";



  {
    LinearLayout;
    orientation="vertical";
    layout_height="fill";
    layout_width="fill";
    Gravity="center|top",
    {
      TextView;
      layout_height="300",
      layout_width="fill",
      layout_marginLeft="30",
      Typeface=字体("Product");
      id="tv",
    };
  },


  {
    LinearLayout,
    layout_height="fill",
    layout_width="fill",
    Gravity="center",
    {
      TextView,
      layout_height="300",
      layout_width="300",
      text=tostring(0),
      Gravity="center",
      Typeface=字体("Product");
      textColor="#ffffff",
      textSize="60",
      id="tv4",
    },
  },



  {
    LinearLayout,
    layout_height="fill",
    layout_width="fill",
    Gravity="center",
    {
      TextView,
      layout_height="300",
      layout_width="300",
      text=tostring(0),
      Gravity="center",
      Typeface=字体("Product");
      paddingTop="150",
      paddingLeft="150",
      textColor="#ffffff",
      textSize="30",
      id="tv5",
    },
  },



  {
    LinearLayout,
    orientation="vertical",
    layout_height="fill",
    layout_width="fill",
    id="tv2",
    {
      LinearLayout,
      layout_height="fill",
      layout_width=mm*2,
      Gravity="center",
      layout_marginLeft="30"+mm,
      id="tv3",
      {
        TextView,
        layout_height="fill",
      Typeface=字体("Product");
        layout_width="4",
        background="#808080",
      },
    },

  },



}))



--横屏模式
activity.setRequestedOrientation(0);







myLuaDrawable=LuaDrawable(function(mCanvas,mPaint,mDrawable)

  --画笔属性
  mPaint.setColor(0xFF9C9A9D)
  mPaint.setAntiAlias(true)
  mPaint.setStrokeWidth(2)
  mPaint.setStyle(Paint.Style.FILL)
  mPaint.setStrokeCap(Paint.Cap.ROUND)
  mPaint.setTextSize(28)


  MaxPx=mDrawable.getBounds().right-30

  MaxMm=math.ceil(MaxPx/100)



  --mCanvas.drawColor(0xffffeeaa)




  for i=0,MaxMm*10 do

    if i%10==0 then

      mCanvas.drawLine(mm*i+mm,0,mm*i+mm,80,mPaint)


      mCanvas.drawText(tostring(math.modf(i/10)),(mm*i+mm)-mm/2 ,120, mPaint)

     elseif i%5==0 then

      mCanvas.drawLine(mm*i+mm,0,mm*i+mm,60,mPaint)

     else

      mCanvas.drawLine(mm*i+mm,0,mm*i+mm,40,mPaint)

    end

  end




end)



--绘制的Drawble设置成控件背景
tv.background=myLuaDrawable





tv2.onTouch=function(v,e)

  a=e.getAction()&255

  switch a

   case MotionEvent.ACTION_DOWN


   case MotionEvent.ACTION_MOVE

    moveX=e.getX()

    tv3.setTranslationX(moveX)

    --print("≈"..math.floor(moveX/mw).."mm")

    a=math.floor((moveX/mm)/10)

    --向上取整
    tv4.Text=tostring(math.floor((moveX/mm)/10))

    --向上取整
    tv5.Text=tostring(math.floor(moveX/mm)-a*10)


   case MotionEvent.ACTION_UP

  end

  return true
end





myLuaDrawable2=LuaDrawable(function(mCanvas,mPaint,mDrawable)

  --画笔属性
  mPaint.setColor(0xFF636562)
  mPaint.setAntiAlias(true)
  mPaint.setStrokeWidth(20)
  mPaint.setStyle(Paint.Style.STROKE)

  --mCanvas.drawColor(0xffffeeaa)

  mCanvas.drawCircle(150, 150, 100, mPaint);

  mPaint.setColor(0xFF9C9A9D)
  mPaint.setStyle(Paint.Style.FILL)

  mCanvas.drawCircle(150, 150, 95, mPaint);

end)



--绘制的Drawble设置成控件背景
tv4.background=myLuaDrawable2


myLuaDrawable3=LuaDrawable(function(mCanvas,mPaint,mDrawable)

  --画笔属性
  mPaint.setColor(0xFF434542)
  mPaint.setAntiAlias(true)
  mPaint.setStrokeWidth(20)
  mPaint.setStyle(Paint.Style.FILL)

  mCanvas.drawCircle(225, 225, 50, mPaint);

end)

tv5.background=myLuaDrawable3
