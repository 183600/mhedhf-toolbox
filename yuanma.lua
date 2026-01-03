require "import"
import "android.widget.*"
import "android.view.*"
import "android.widget.EditText"
import "android.R$menu"
import "android.widget.LinearLayout"
import "android.app.AlertDialog"
import "android.content.Intent"
import "java.lang.String"
import "android.widget.Button"
import "android.graphics.drawable.GradientDrawable"
import "android.R$id"
import "android.net.Uri"
import "android.widget.CardView"
import "com.androlua.R$drawable"
import "android.R$drawable"
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
--activity.setTheme(android.R.style.Theme_Holo)
import "java.io.File"
function 写入文件(路径,内容)
  f=File(tostring(File(tostring(路径)).getParentFile())).mkdirs()
  io.open(tostring(路径),"w"):write(tostring(内容)):close()
end
function 加载(链接)
  应用内浏览=io.open("/data/data/"..activity.getPackageName().."/是否应用内打开.xml"):read("*a")
  if 应用内浏览=="打开" then
    写入文件("/data/data/"..activity.getPackageName().."/链接传递.xml",链接)
    activity.newActivity('Browser')
   else
    import "android.content.Intent"
    import "android.net.Uri"
    url=链接
    viewIntent = Intent("android.intent.action.VIEW",Uri.parse(url))
    activity.startActivity(viewIntent)
  end
  -- print(链接)
end
--标题
activity.setTitle('网页取源')
x=false
activity.ActionBar.setDisplayHomeAsUpEnabled(true)--true打开,false关闭
onOptionsItemSelected=function()--点击事件
  activity.finish()--关闭当前窗口
end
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
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
import "mods.tabfunc"--存储功能
ty=
{
  LinearLayout;
  orientation="vertical";
  --  layout_height="200dp";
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
          text="网页取源";
          textColor=顶栏部件;
          layout_gravity="center";
          textSize="18sp";
          Typeface=字体("Product");
          id="标题";
        };
      };


    };

  };
  {
    CardView;
    layout_width="match_parent";
    layout_height="wrap_content";
    layout_gravity="left";
    layout_margin="44dp";
    id="CardView";
    {
      LinearLayout;
      layout_width="match_parent";
      layout_height="wrap_content";
      orientation="vertical";
         {
          CardView;
          radius="8dp";
          layout_width="match_parent";
        layout_margin="30dp";
        Elevation="0dp";
        layout_height="wrap_content";
        background=卡片;
      {
        EditText;
        layout_height="match_parent";
        layout_width="match_parent";
        layout_margin="30dp";
        Typeface=字体("Product2");
        background=卡片;
        id="edit";
        textColor=文字;
        hintTextColor=文字123;
       -- radius="8dp";
        hint="网页链接";
      };
    };
        {
          CardView;
          layout_width="160dp";
          layout_height="44dp";
          radius="22dp";
          background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
          layout_margin="30dp";
          layout_marginTop='0dp';
          id="generate";
          Elevation="1dp";
          layout_gravity="center";
                   {
                LinearLayout;
                layout_height="fill";
                layout_width="fill";
                id="bc";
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
            Text="开始";
            textColor=0xffffffff;
           -- BackgroundDrawable=activity.Resources.getDrawable(ripples).setColor(ColorStateList(int[0].class{int{}},int{bwz}));
          };
        };
        };
    };
  };
};
activity.setContentView(loadlayout(ty))

generate.onClick=function()
  if #edit.text==0 then
    print("没有内容")
  else
      加载("view-source:"..edit.text)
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
Sideslip.onClick=function(v)
  activity.finish()
--相当于FusionAPP的退出页面与退出程序 
  end
activity.ActionBar.hide()
波纹(Sideslip,0xFF7F7F7F)
波纹(bc,0xFF7F7F7F)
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
控件边框(CardView,dp2px("8"),"#00000000","#FFE0E0E0")--id，度数，内框透明，边框颜色
import "android.graphics.drawable.ColorDrawable"
import "android.graphics.drawable.GradientDrawable"
if 夜间模式=="打开" then
  
  else
  import "com.nirenr.Color"
import "android.graphics.Color"
Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

  end






