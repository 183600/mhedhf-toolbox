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
--布局表中调用
import "android.graphics.Typeface"
function 字体(t)
  return nil
end
状态栏颜色=顶栏顶栏
状态栏高度=activity.getResources().getDimensionPixelSize(luajava.bindClass("com.android.internal.R$dimen")().status_bar_height)
状态栏遮罩色="#70000000"
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
layout={
  LinearLayout,
  orientation="vertical",
  layout_width="fill",
  layout_height="fill",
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
          src="img/__ic_fltbtn.png";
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
          text="目标语言选择";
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
    ListView,
    layout_width="fill",
    layout_height="fill",
    id="list",
    fastScrollEnabled=true;
    dividerHeight="0",
  },
}


items=
{
    LinearLayout,
    orientation="horizontal",
    layout_width="fill",
    --layout_height="24dp",
{
  TextView,
  layout_width="fill",
  layout_height="24dp",
  layout_margin="10dp",
  Gravity="center|left",
 paddingLeft="40dp",
  textColor="#808080",
  textSize="15",
  id="name"
},
}
activity.setContentView(loadlayout(layout))

maxText={"中文","英文","日文","韩文","法文","俄文","西班牙文"}


数据={}

for i=1,#maxText do
  table.insert(数据,{name=maxText[i]})
end

adp=LuaAdapter(activity,数据,items)
list.setAdapter(adp)

list.setOnItemClickListener(AdapterView.OnItemClickListener{
  onItemClick=function(parent,v,pos,id)
    activity.result{maxText[pos+1]}
    activity.finish()
  end
})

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
--activity.ActionBar.hide()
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








