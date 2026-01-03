--&收集自快乐小程序
layout={
  LinearLayout;
  layout_height="fill";
  layout_width="fill";
};

require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"

import "android.widget.LinearLayout"
import "android.view.inputmethod.InputMethodManager"
import "android.widget.Adapter"
import "android.R"
import "android.widget.TextView"
import "android.widget.Button"
import "com.androlua.LuaArrayAdapter"
import "java.lang.String"
import "android.widget.ScrollView"
import "android.widget.CardView"
import "android.widget.EditText"
import "android.widget.Spinner"
import "java.io.File"
--Copyright© Ayaka_Ago. All Rights Reserved.
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)--设置md主题
--标题
activity.setTitle('特殊文本生成')
require "import"
import "android.widget.*"
import "android.view.*"
import "android.app.AlertDialog"
import "android.widget.RelativeLayout"
import "android.content.Context"
import "android.R$id"
import "com.androlua.Http"
import "android.widget.TextView"
import "android.content.res.ColorStateList"
import "android.widget.LinearLayout"
import "android.widget.ImageView"
import "android.view.Gravity"
import "android.graphics.drawable.GradientDrawable"
import "android.widget.CardView"
import "com.androlua.R$drawable"
import "android.R$drawable"
--defer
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
    卡片2="#ff545454"
    底栏="#FF191919"
    文字=0xFFffffff
    顶栏部件=0xFFffffff
    顶栏顶栏="#FF191919"
    文字123=0xFFffffff
   else
    背景=0xFFFAFAFA
    卡片="#FFF0F0F0"
    卡片2=卡片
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
local 数据={"a'ゞ文本","ζั͡文本ۣۖิ ั͡✾","༺文本༻","꧁文本꧂","✎﹏ℳ文本ℳ₆₆₆","文本✅已认证💯","ℳℓ文本ℳℓ","༄༅文本༅༉","⃢文本⃢","文本ۣۖิ","ฏ๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎文本ฏ๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎","ด้้้้้็็็็็้้้้้็็็็็้้้้้้้้็็็็็้้้้้็็็็็้้้้้้้้็็็็็้้้้้็็็็็้้้้้้้้็文本ด้้้้้็็็็็้้้้้็็็็็้้้้้้้้็็็็็้้้้้็็็็็้้้้้้้้็็็็็้้้้้็็็็็้้้้้้้้็","ۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖ 文本 ۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖ"}
local pz={TextView,padding="18dp",textColor=文字,textSize="13dp",layout_width="fill",background=卡片}
local adapter=LuaArrayAdapter(this,pz,String(数据))
local function generate(toastWhat)
  local t=zf.Text
  local s=utf8.len(t)
  local a=0
  local b=1
  local t0="文本ۣۖิ"
  local t3=""
  local function change()
    for n=1,s,1 do
      t1=String(t).substring(a,b)
      t2=string.gsub(t0,"文本",t1)
      t3=t3..t2
      a=a+1
      b=b+1
    end
  end
  if t == "" then
    print("请先输入内容")
    zf.requestFocus()
    imm.toggleSoftInput(0,InputMethodManager.RESULT_SHOWN)
   else
    if txt=="文本ۣۖิ" then
      change()
     elseif txt=="ζั͡文本ۣۖิ ั͡✾" then
      t0="文本ۣۖิ"
      change()
      t3="ζั͡"..t3.." ั͡✾"
     elseif txt=="ฏ๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎文本ฏ๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎" then
      t0="ฏ๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎文本ฏ๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎๎"
      change()
     elseif txt=="ด้้้้้็็็็็้้้้้็็็็็้้้้้้้้็็็็็้้้้้็็็็็้้้้้้้้็็็็็้้้้้็็็็็้้้้้้้้็文本ด้้้้้็็็็็้้้้้็็็็็้้้้้้้้็็็็็้้้้้็็็็็้้้้้้้้็็็็็้้้้้็็็็็้้้้้้้้็" then
      t0="ด้้้้้็็็็็้้้้้็็็็็้้้้้้้้็็็็็้้้้้็็็็็้้้้้้้้็็็็็้้้้้็็็็็้้้้้้้้็文本ด้้้้้็็็็็้้้้้็็็็็้้้้้้้้็็็็็้้้้้็็็็็้้้้้้้้็็็็็้้้้้็็็็็้้้้้้้้็"
      change()
     elseif txt=="ۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖ 文本 ۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖ" then
      t0="ۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖ 文本 ۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۣۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖۖ"
      change()
     elseif txt=="a'ゞ文本" then
      t0="文本"
      change()
      t3="a'ゞ"..t3
     elseif txt=="༺文本༻" then
      t3="༺"..t.."༻"
     elseif txt=="꧁文本꧂" then
      t3="꧁"..t.."꧂"
     elseif txt=="✎﹏ℳ文本ℳ₆₆₆" then
      t3="✎﹏ℳ"..t.."ℳ"
     elseif txt=="文本✅已认证💯" then
      t3=t.."✅已认证💯"
     elseif txt=="ℳℓ文本ℳℓ" then
      t0="文本ℳℓ"
      change()
      t3="ℳℓ"..t3
     elseif txt=="⃢文本⃢" then
      t0="文本⃢"
      change()
      result.Text=t3
     elseif txt=="༄༅文本༅༉" then
      t3="༄༅"..t.."༅༉"
    end
    result.Text=t3
    if toastWhat then print(toastWhat) end
    --imm.hideSoftInputFromWindow(zf.getWindowToken(), 0)
  end
end
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
import "mods.tabfunc"--存储功能
this.setContentView(loadlayout({
  LinearLayout,
  layout_width="fill",
  orientation="vertical",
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
    ScrollView,
    layout_width="fill",
    {
      LinearLayout,
      layout_width="fill",
      orientation="vertical",
      {
        CardView,
        layout_width="fill",
        radius="8dp",
        Elevation='0dp';
        layout_margin="16dp",
    --    layout_marginTop="8dp",
        id="zfCardView",
        background=卡片;
        {
          EditText,
          layout_width="fill",
          minLines=6,
          inputType="textMultiLine",
          id="zf",
          gravity="top",
          hint="输入要处理的文字",
          background=卡片;
          textSize="16dp",
          Typeface=字体("Product2");
          padding="16dp",
          textColor=文字,
          hintTextColor=文字123,
        },
      },
         {
        CardView,
        layout_width="fill",
        radius="30dp",
        --padding="4dp",
        Elevation='0dp';
        layout_margin="16dp",
       -- layout_height='56dp';--卡片高
        layout_marginTop=0,
          layout_marginBottom=0,
    background=卡片;
      id="xlCardView",
      {
        LinearLayout,
        orientation="horizontal",
        layout_width="fill",
        layout_margin="4dp",
  layout_height="fill",
        {
          Spinner,
          layout_weight="1";
    layout_height="fill";
    layout_width="-1";
              id="xl",
          Adapter=adapter,
          onItemSelectedListener={
            onItemSelected=function(parent,view,position,id)
              txt=view.Text
            end},
        --[[  layout_margin="0dp",
          layout_marginTop=0,
          layout_marginBottom=0,]]
        },
        {
          CardView;--卡片控件
          id="floatbuttonm";

          -- layout_gravity='bottom|right';--子控件在父布局中的对齐方式
          Elevation='0dp';--卡片阴影
          layout_width='52dp';--卡片宽度
          layout_height='52dp';--卡片高
          radius='26dp';--卡片圆角
           layout_gravity='right';
          layout_marginRight='0dp';
          CardBackgroundColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");--卡片背景颜色--#F17F42
          {
            LinearLayout;
            orientation="horizontal";
            layout_gravity="center";
            Gravity="center",
            id="生成",
            {
              ImageView;
              layout_margin="10dp";
              -- layout_marginLeft="36dp";
              layout_width="27dp";
              ColorFilter=0xffffffff;--给图标上色
              layout_gravity="center";
              src="png/qwe.png";
              layout_height="27dp";
            };
          onClick=function()
            generate("已生成内容")
          end,
          };
        };
      };
    };
    {
    CardView,
    layout_width="match_parent",
    layout_height="28%h",
    cardElevation="0dp",
    radius="8dp";
    --layout_marginTop='0dp';
    layout_margin="16dp";
        Elevation="0dp";
    background=卡片;
    {
      LinearLayout,
      orientation="vertical",
      layout_width="match_parent",
      layout_height="28%h",
      {
        LinearLayout,
        orientation="horizontal",
        layout_width="fill",
        layout_height="44dp",
        --background="#ccaaee",
        Gravity="center|left",
        layout_margin="8dp",
        {
          TextView,
          layout_height="44dp",
          layout_width="52%w",
          Gravity="left",
          paddingLeft="40",
          textColor="#808080",
          text="",
          textSize="18sp",
        },
        {
          ImageView,
          src="img/trans_full_screen_normal",
          layout_width="0",
          layout_height="23dp",
          layout_marginBottom="0dp",
          layout_weight="1",
          ColorFilter=0xff2c2c2c;--给图标上色
          id="FullScreen",
        },
        {
          ImageView,
          src="img/trans_copy_normal",
          layout_width="0",
          layout_marginBottom="0dp",
          layout_height="23dp",
          layout_weight="1",
          ColorFilter=0xff2c2c2c;--给图标上色
          id="copy",
        },
        {
          ImageView,
          src="fanyi/img/trans_copy_normal",
          layout_width="0",
          layout_marginBottom="0dp",
          layout_height="23dp",
          layout_weight="1",
          ColorFilter=文字;--给图标上色
          id="复制",
          onClick=function ()
            if result.Text=="生成后的文字将会显示在此处" and #zf.Text < 1 then
              print"请先输入内容"
              zf.requestFocus()
              imm.toggleSoftInput(0,InputMethodManager.RESULT_SHOWN)
             elseif #zf.Text > 0 and result.Text=="生成后的文字将会显示在此处" then
              generate()
              --  copyText(result.Text)
              --先导入包
              import "android.content.*"
              activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(result.Text)
              print"已复制"
             else
              --先导入包
              import "android.content.*"
              activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(result.Text)
              print"已复制"
            end
          end,
        },
      },
      {
        TextView,
        layout_height="match_parent",
        layout_width="match_parent",
       -- Gravity="left",
        --paddingLeft="40",
  --text="生成后的文字将会显示在此处",
        padding="16dp",
        paddingTop='0dp';
        Typeface=字体("Product2");
        --textColor="#000000",
        textIsSelectable=true,
        textSize="16sp",
        textColor=文字,
          hintTextColor=文字123,
        id="result",
      },
    },
  },

    },
  },
}))
function 波纹(id,颜色)
  import "android.content.res.ColorStateList"local attrsArray = {android.R.attr.selectableItemBackgroundBorderless}
  local typedArray =activity.obtainStyledAttributes(attrsArray)
  ripple=typedArray.getResourceId(0,0)
  Pretend=activity.Resources.getDrawable(ripple)
  Pretend.setColor(ColorStateList(int[0].class{int{}},int{颜色}))
  id.setBackground(Pretend.setColor(ColorStateList(int[0].class{int{}},int{颜色})))
end
--波纹(分享,0xFF7F7F7F)
波纹(复制,0xFF7F7F7F)
波纹(生成,0xFF7F7F7F)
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
--menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
if 夜间模式=="打开" then
  
  else
  import "com.nirenr.Color"
import "android.graphics.Color"
--menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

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
--控件边框(xlCardView,dp2px("30"),"#00000000","#FFE0E0E0")--id，度数，内框透明，边框颜色