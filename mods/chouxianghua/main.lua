require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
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
夜间模式=io.open("/data/data/"..activity.getPackageName().."/夜间模式.xml"):read("*a")
if 夜间模式=="打开" then
  导航栏=0xFF191919
 else
  导航栏=0xFFFFFFFF
end
activity.getWindow().setNavigationBarColor(导航栏)

--布局表中调用
import "android.graphics.Typeface"
function 字体(t)
  return nil
end
import "android.graphics.PorterDuffColorFilter"
import "android.graphics.PorterDuff"
import "android.view.animation.Animation$AnimationListener"
import "android.view.animation.AlphaAnimation"
import "android.view.ViewAnimationUtils"
import "android.view.animation.AnimationSet"
import "android.view.animation.TranslateAnimation"
import "android.graphics.BitmapFactory"
import "android.view.animation.LayoutAnimationController"
import "android.view.animation.DecelerateInterpolator"
import "android.animation.ObjectAnimator"
import "android.animation.AnimatorSet"
import "android.graphics.drawable.GradientDrawable"
import "android.graphics.drawable.ColorDrawable"
activity.setTitle("抽象话生成")
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
edrawable = GradientDrawable()
edrawable.setShape(GradientDrawable.RECTANGLE)
edrawable.setColor(0xffffffff)
--edrawable.setCornerRadii({dp2px(8),dp2px(8),dp2px(8),dp2px(8),dp2px(8),dp2px(8),dp2px(8),dp2px(8)});
edrawable.setStroke(2, 0x21212121,0,0)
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
import "func"
状态栏颜色=顶栏顶栏
状态栏高度=activity.getResources().getDimensionPixelSize(luajava.bindClass("com.android.internal.R$dimen")().status_bar_height)
状态栏遮罩色="#70000000"
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
activity.setContentView(loadlayout({
  LinearLayout;
  layout_height="-1";
  layout_width="-1";
  id="_root";
  --background="#FFFFFFFF";
  orientation="vertical";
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
--[[  {
    TextView;
    layout_height="10dp";
    Visibility=4,
  };]]
  {
    CardView;
    radius="8dp";
    layout_width="match_parent";
    layout_margin="0dp";
    Elevation="0dp";
    layout_height="wrap_content";
    background=卡片;
    layout_margin="16dp";
   -- layout_marginTop="0dp";
    {
      EditText,
      layout_width="fill",
      layout_height="26%h",
      background="#00000000",
      hint="要转换的字符";
      Typeface=字体("Product2");
      textColor=文字;
      hintTextColor=文字123;
      Gravity="top",
      padding="16dp",
      textSize="18sp";
      id="edit",
    },
  };
  {
    RelativeLayout;
    focusable=true;
    --[[ layout_width="-1";
    layout_height="-2";]]
    layout_width="0";
    layout_height="0";
    focusableInTouchMode=true;
    layout_marginLeft="16dp";
    layout_marginRight="16dp";
    {
      TextView;
      layout_width="-1";
      layout_height="48dp";
      backgroundDrawable=edrawable;
      layout_marginTop="8dp";
    };
    {
      EditText;
      textColor=returntheme();
      textSize="14sp";
      gravity="center|left";
      SingleLine=true;
      layout_width="-1";
      layout_height="48dp";
      id="username";
      background="#00212121";
      layout_margin="8dp";
      padding="8dp";
      layout_marginTop="8dp";
    };
    {
      TextView;
      textColor=0xff000000;
      text="转换字符";
      textSize="14sp";
      padding="8dp";
      paddingTop=0;
      paddingBottom=0;
      layout_margin="8dp";
      layout_width="-2";
      layout_height="-2";
      id="username_hint";
      background="#FFFFFFFF";
      layout_marginTop="8dp";
      layout_alignBaseline="username";
    };
  };

  {
    CardView;
    layout_width="-1";
    layout_height="-2";
    radius="8dp";
    background=卡片;
    layout_marginTop="8dp";
    layout_marginLeft="16dp";
    layout_marginRight="16dp";
    layout_marginBottom="8dp";
    Elevation="0dp";
    foreground=转波纹色(0x40000000);
    id="button";
    {
      TextView;
      layout_width="-1";
      layout_height="-1";
      textSize="16sp";
      paddingRight="21dp";
      paddingLeft="21dp";
      paddingTop="12dp";
      paddingBottom="12dp";
      Text="转换";
      textColor=returntheme();

      gravity="center";

    };
  };
  {
    CardView;
    CardElevation="0dp";
    background=卡片;
    Radius="8dp";
    layout_width="-1";
    layout_height="wrap";
    layout_margin="16dp";
    {
      CardView;
      CardElevation="0dp";
      CardBackgroundColor=0;
      Radius=dp2px(8)-2;
      layout_margin="2px";
      layout_width="-1";
      layout_height="-1";
      {
        LinearLayout;
        layout_width="-1";
        layout_height="-1";

        padding="16dp";
        {
          CheckBox;
          text="'我'转为'👴'",
          id="p1",
          textColor=returntheme(),
        };
        {
          CheckBox;
          text="'大'转为'带'",
          id="p2",
          textColor=returntheme(),
        };
      };
    };
  };
  {
    CardView;
    CardElevation="0dp";
    background=卡片;
    Radius="8dp";
    layout_width="-1";
    layout_height="28%h";
    layout_margin="16dp";
    {
      CardView;
      CardElevation="0dp";
      CardBackgroundColor=0;
      Radius=dp2px(8)-2;
      layout_margin="2px";
      layout_width="-1";
      layout_height="-1";
      {
        LinearLayout;
        layout_width="-1";
        layout_height="-1";
        orientation="vertical";
        {
          LinearLayout,
          orientation="horizontal",
          layout_width="fill",
          layout_height="44dp",
          layout_margin="8dp";
          --background="#ccaaee",
          Gravity="center|left",
          {
            TextView,
            layout_height="44dp",
            layout_width="54%w",
            Gravity="left",
            paddingLeft="40",
            textColor="#808080",
            text="",
            textSize="18sp",
          },
          {
            ImageView,
            --src=小图标,
            layout_width="0",
            layout_height="23dp",
            layout_marginBottom="0dp",
            layout_weight="1",
            ColorFilter=文字;--给图标上色
            id="FullScreen",
          },
          {
            ImageView,
            src="img/trans_copy_normal",
            layout_width="0",
            layout_marginBottom="0dp",
            layout_height="23dp",
            layout_weight="1",
            ColorFilter=文字;--给图标上色
            id="copy",
          },
          {
            ImageView,
            src="img/ic_share_app",
            layout_width="0",
            layout_marginBottom="0dp",
            layout_height="23dp",
            layout_weight="1",
            ColorFilter=文字;--给图标上色
            id="share",
          },
        },
        --[[    {
          TextView;
          text="结果";
          textColor=returntheme();
          textSize="13sp";
          gravity="center|left";
        };]]
        {
          TextView;
          text="",
          textColor=returntheme();
          textSize="14sp";
          textIsSelectable=true,
          id="result",
          padding="16dp";
          paddingTop='0dp';
          gravity="center|left";
          --   layout_marginTop="12dp";
        };
      };
    };
  };

}))




import "android.text.SpannableString"
import "android.text.style.ForegroundColorSpan"
import "android.text.Spannable"
sp = SpannableString("抽象话生成")
sp.setSpan(ForegroundColorSpan(0xffffffff),0,#sp,Spannable.SPAN_EXCLUSIVE_INCLUSIVE)
activity.getActionBar().setTitle(sp)
activity.getActionBar().setElevation(2)
activity.getActionBar().setDisplayHomeAsUpEnabled(true)
import "android.graphics.drawable.ColorDrawable"
--activity.getActionBar().setBackgroundDrawable(ColorDrawable(returntheme()))

function onOptionsItemSelected(item)
  switch (item.getItemId())
   case android.R.id.home
    this.finish();
    return false;
  end
end

button.onClick=function()
  username.setFocusable(false);
  username.setFocusableInTouchMode(true);
  if #(edit.Text)==0 then
    提示("还没有输入文字呢")
   else
    local json=import "json"
    local Mytable=json.decode(读取文件(activity.getLuaDir("emoji.json")))
    Mytext=tostring(edit.getText())
    for k,v in pairs(Mytable) do
      Mytext=utf8.gsub(Mytext,tostring(k),tostring(v))
      Mytext=tostring(Mytext)
    end
    if p1.isChecked() then
      Mytext=Mytext:gsub("我","👴")
    end
    if p2.isChecked() then
      Mytext=Mytext:gsub("大","带")
    end
    result.setText(Mytext)
    print("生成成功")
  end
end

edit.setOnFocusChangeListener({
  onFocusChange=function(v,hasFocus)
    if hasFocus then
      username_hint.setTextColor(0xff000000)
      if edit.text=="" then
        username_hint.startAnimation(TranslateAnimation(0,0,0,-dp2px(48/2)).setDuration(100).setFillAfter(true))
      end
     else
      username_hint.setTextColor(0xff000000)
      if #edit.Text==0 then
        username_hint.startAnimation(TranslateAnimation(0,0,-dp2px(48/2),0).setDuration(100).setFillAfter(true))
       else
        username_hint.setTextColor(0xff000000)
      end

    end
  end})


for k,v ipairs({p1,p2}) do
  --  v.ButtonDrawable.setColorFilter(PorterDuffColorFilter(returntheme(),PorterDuff.Mode.SRC_ATOP));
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

menu.onClick=function()
  --悬浮按钮点击时执行的事件
  pop=PopupMenu(activity,menu2)
  menu=pop.Menu
  menu.add("关于").onMenuItemClick=function(a)
    AlertDialog.Builder(this)
    .setTitle("关于")
    .setMessage("词库来自：https://github.com/gaowanliang/NMSL/blob/master/src/data/emoji.json\n目前仅支持中文转换\n更新时间:2020-1-25")
    .setNegativeButton("取消",nil)
    .show()
  end
  pop.show()--显示@音六站长～
end


function 提示(内容)
  ToastLayout={
    CardView;
    layout_height="56dp";
    cardElevation="0dp",
    {
      TextView;
      background="#FFFF005B";
      padding="8dp";
      textSize="15sp";
      TextColor="#ffffffff";
      gravity="center";
      text="提示出错";
      id="text";
    };
  };
  toast=Toast.makeText(activity,内容,Toast.LENGTH_SHORT)--.setView(loadlayout(ToastLayout))
  -- text.Text=tostring(内容)
  toast.show()
end

function 复制文本(str)
  import "android.content.*"
  activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(str)
  提示("已复制")
end

function 分享文本(str)
  import "android.content.Intent"
  intent = Intent(Intent.ACTION_SEND);
  intent.setType("text/plain");
  intent.putExtra(Intent.EXTRA_TEXT,str);
  activity.startActivityForResult(intent, 0)
end

copy.onClick=function()
  复制文本(result.Text)
end

share.onClick=function()
  分享文本(result.Text)
end
activity.ActionBar.hide()
波纹(Sideslip,0xFF7F7F7F)
波纹(menu,0xFF7F7F7F)
波纹(copy,0xFF7F7F7F)
波纹(share,0xFF7F7F7F)

import "com.nirenr.Color"
import "android.graphics.Color"
if 夜间模式=="打开" then

 else
  import "com.nirenr.Color"
  import "android.graphics.Color"
  menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
  Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

end