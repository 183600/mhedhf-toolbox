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

--标题
activity.setTitle('日期推算')
x=false
activity.ActionBar.setDisplayHomeAsUpEnabled(true)--true打开,false关闭
onOptionsItemSelected=function()--点击事件
  activity.finish()--关闭当前窗口
end

import "java.io.File"

function dateChange(time,dayChange)
  if string.len(time)==10 and string.match(time,"%d%d%d%d%-%d%d%-%d%d") then
    local year=string.sub(time,0,4);--年
    local month=string.sub(time,6,7);--月
    local daye=string.sub(time,9,10);--日
    local time=os.time({year=year, month=month, day=daye})+dayChange*86400 --一天86400秒
    return os.date('%Y',time).."-"..os.date('%m',time).."-"..os.date('%d',time)
  else
    return "出现错误\n1.请输入YYYY-MM-DD格式的日期\n2.年份如果不足4位数的话，前面要加0。\n3.月和日如果不走两位数的话，前面也要加0。"
  end
end
ty=
{
  LinearLayout;
  orientation="vertical";
  --  layout_height="200dp";

  {
    LinearLayout;
    id='mToolbar';
    layout_width='fill';--布局宽度
    layout_height="56dp";
    orientation="vertical";
    background=io.open("/data/data/"..activity.getPackageName().."/顶栏颜色储存.xml"):read("*a");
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
          text="日期推算";
          textColor=io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a");
          layout_gravity="center";
          textSize="18sp";
          Typeface=字体("Product");
          id="标题";
        };
      };

      {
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
      };


    };

  };
  {
    CardView;
    layout_width="match_parent";
    layout_height="wrap_content";
    layout_gravity="left";
    id="CardView";
    layout_margin="44dp";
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
        background="#FFF0F0F0";
        {
          EditText;
          layout_height="match_parent";
          layout_width="match_parent";
          layout_margin="30dp";
          Typeface=字体("Product2");
          background="#FFF0F0F0";
          id="edit";
          -- radius="8dp";
          hint="YYYY-MM-DD格式的日期";
        };
      };
      {
        CardView;
        radius="8dp";
        layout_width="match_parent";
        layout_margin="30dp";
        Elevation="0dp";
        layout_marginTop='0dp';
        layout_height="wrap_content";
        background="#FFF0F0F0";
        {
          EditText;
          layout_height="match_parent";
          layout_width="match_parent";
          layout_margin="30dp";
          Typeface=字体("Product2");
          background="#FFF0F0F0";
          id="edit2";
          -- radius="8dp";
          hint="向后的推算天数";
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
          Text="推算";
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
    --普通对话框
  AlertDialog.Builder(this)
  .setTitle("推算结果")
  .setMessage("结果:"..dateChange(edit.text,edit2.text))
  .setPositiveButton("复制",{onClick=function(v)
      --先导入包
      import "android.content.*"
      activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(dateChange(edit.text,edit2.text))
    end})
  --.setNeutralButton("中立",nil)
  .setNegativeButton("取消",nil)
  .show()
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
波纹(menu,0xFF7F7F7F)
波纹(bc,0xFF7F7F7F)

import "com.nirenr.Color"
import "android.graphics.Color"
menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
menu.onClick=function()
  --悬浮按钮点击时执行的事件
  pop=PopupMenu(activity,menu2)
  menu=pop.Menu
  menu.add("声明").onMenuItemClick=function(a)
    AlertDialog.Builder(this)
    .setTitle("声明")
    .setMessage("本功能的技术部分由 JIJI Down 提供，点击下方按钮访问JIJI Down 官网")
    .setPositiveButton("GO",{onClick=function(v)
        this.startActivity(Intent(Intent.ACTION_VIEW,Uri.parse("https://www.bilibilijj.com")))
      end})
    .setNegativeButton("取消",nil)
    .show()
  end
  pop.show()--显示@音六站长～
end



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