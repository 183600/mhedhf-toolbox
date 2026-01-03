require "import"
import "android.widget.*"
import "android.view.*"

import "android.hardware.Sensor"
import "android.widget.LinearLayout"
import "android.R$menu"
import "android.R$id"
import "android.widget.TextView"
import "android.content.Context"
import "android.hardware.SensorEventListener"
import "android.app.AlertDialog"
import "com.androlua.Ticker"
import "android.location.GpsStatus$Listener"
import "android.net.sip.SipSession$Listener"
import "android.net.sip.SipAudioCall$Listener"
import "android.R$layout"
import "android.hardware.SensorManager"
import "android.graphics.drawable.GradientDrawable"
import "com.androlua.R$drawable"
import "android.R$drawable"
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

activity.setTitle('指南针')
x=false
activity.ActionBar.setDisplayHomeAsUpEnabled(true)--true打开,false关闭
onOptionsItemSelected=function()--点击事件
  activity.finish()--关闭当前窗口
end
import "java.io.File"
--菜单
function onCreateOptionsMenu(menu)
  --menu.add("保存")
  menu.add("关于")
end
function onOptionsItemSelected(item)
  -- print("你选择了:"..item.Title)
  if item.Title=="关于" then
    --普通对话框
    AlertDialog.Builder(this)
    .setTitle("关于")
    .setMessage("收集自快乐小程序")
    .setPositiveButton("确定",{onClick=function(v)
      end})
    .show()
  end

end
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
import "mods.tabfunc"--存储功能
--&收集自快乐小程序
layout=
{
  LinearLayout;
  orientation="vertical";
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
      --   background=状态栏遮罩色;
    };
  };
  {
    LinearLayout;
    orientation="vertical";
    layout_width="fill";
    layout_height="fill";
    id="coe",
    gravity="center";

    {
      TextView;
      id="dir";
      Typeface=字体("Product");
      layout_width="fill";
      textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
      layout_height="7%h";
      textSize="25dp";
      gravity="center";
      text="南";
    };
    {


      LinearLayout;
      id="cors";
      orientation="vertical";
      layout_width="70%w";
      gravity="center";
      layout_height="70%w";
      {
        LinearLayout;
        layout_gravity="center";
        orientation="vertical";
        id="cor";
        layout_width="50%w";
        gravity="start";
        layout_height="50%w";
        {
          TextView;
          layout_gravity="center";
          textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
          id="n";
          textSize="20dp";
          gravity="center";
          Typeface=字体("Product");
          text="N";
        };
        {
          LinearLayout;
          layout_width="fill";
          layout_marginTop="6%h";
          layout_height="8%h";
          {
            TextView;
            id="w";
            textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
            paddingLeft="6dp";
            textSize="20dp";
            gravity="left";
            text="W";
            Typeface=字体("Product");
          };
          {
            TextView;
            layout_width="16.5%w";
            layout_marginLeft="9%w";
            textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
            layout_height="8%h";
            textSize="27dp";
            Typeface=字体("Product");
            gravity="center";
            text="";
          };
          {
            TextView;
            layout_marginRight="6dp";
            id="e";
            layout_marginLeft="11%w";
            textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
            textSize="20dp";
            Typeface=字体("Product");
            layout_width="6%w";
            gravity="right";
            text="E";
          };
        };
        {
          TextView;
          layout_gravity="center";
          layout_marginTop="6%h";
          textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
          id="s";
          Typeface=字体("Product");
          textSize="20dp";
          gravity="center";
          text="S";

        };
      };

    };
    {
      TextView;
      id="deg";
      textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
      layout_height="8%h";
      textSize="27dp";
      gravity="center";
      Typeface=字体("Product");
      text="0°";
    };
  };
};

activity.setContentView(loadlayout(layout))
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

import "android.content.Context"
import "android.hardware.SensorManager"
import "android.hardware.SensorEventListener"
import "android.hardware.Sensor"
dirs=""
FPS=50
磁场=0
传感器 = activity.getSystemService(Context.SENSOR_SERVICE)
local 磁场传感器 = 传感器.getDefaultSensor(Sensor.TYPE_ORIENTATION)
传感器.registerListener(SensorEventListener({
  onSensorChanged=function(event)
    磁场 = event.values[0]
  end,nil}), 磁场传感器, SensorManager.SENSOR_DELAY_NORMAL)
function CircleButton(view,InsideColor,radiu,da,db)
  import "android.graphics.drawable.GradientDrawable"
  drawable = GradientDrawable()
  drawable.setShape(GradientDrawable.RECTANGLE)
  drawable.setStroke(10,转0x(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")),da,db)
  drawable.setColor(InsideColor)
  drawable.setCornerRadii({radiu,radiu,radiu,radiu,radiu,radiu,radiu,radiu});
  drawable.setGradientType(1)
  view.setBackgroundDrawable(drawable)
end
角度=activity.getWidth()
控件id=cor
控件颜色=0x00000000
CircleButton(控件id,控件颜色,角度,2,2)
CircleButton(cors,控件颜色,角度,(activity.getWidth()*0.8)/2,10)
tick=Ticker()
tick.Period=1000/FPS
tick.onTick=function()
  if 磁场>165 and 磁场<195 then
    dirs="南"
   elseif 磁场>195 and 磁场<255 then
    dirs="西南"
   elseif 磁场>255 and 磁场<285 then
    dirs="西"
   elseif 磁场>285 and 磁场<345 then
    dirs="西北"
   elseif 磁场>345 or 磁场<15 then
    dirs="北"
   elseif 磁场>15 and 磁场<75 then
    dirs="东北"
   elseif 磁场>75 and 磁场<105 then
    dirs="东"
   elseif 磁场>105 and 磁场<165 then
    dirs="东南"
  end
  dir.setText(dirs)
  cors.setRotation(360-磁场)
  w.setRotation(磁场)
  s.setRotation(磁场)
  n.setRotation(磁场)
  e.setRotation(磁场)
  deg.setText(tostring(tointeger(磁场).."°"))
  -- deg.setText(磁场)
  --Toast.makeText(activity,tostring(磁场.."°"),Toast.LENGTH_SHORT).show()
end
tick.start()
activity.ActionBar.hide()
