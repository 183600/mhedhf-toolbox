require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
import "java.io.File"
import "android.content.Intent"
import "android.provider.MediaStore"
import "android.graphics.BitmapFactory"
import "android.content.Intent"
import "android.net.Uri"
import "android.content.pm.PackageManager"
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
import "bin"
import "padi"
import "MyEditText"
--activity.setTheme(R.AndLua5)
activity.setTitle("网页转应用")


--调用例子
activity背景颜色(背景)
夜间模式=io.open("/data/data/"..activity.getPackageName().."/夜间模式.xml"):read("*a")
if 夜间模式=="打开" then
  导航栏=0xFF191919
 else
  导航栏=0xFFFFFFFF
end
activity.getWindow().setNavigationBarColor(导航栏)


--设置标题栏颜色
import "android.graphics.drawable.ColorDrawable"
--activity.ActionBar.setBackgroundDrawable(ColorDrawable(0xFF3F51B5))

--设置状态栏颜色
--activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS).setStatusBarColor(0xFF3F51B5);


import "java.io.File"
File("/sdcard/Android/data/com.padi.nb/data/WebPageApplication/").mkdirs()
状态栏颜色=顶栏顶栏
状态栏高度=activity.getResources().getDimensionPixelSize(luajava.bindClass("com.android.internal.R$dimen")().status_bar_height)
--if "A"<"B" then
状态栏遮罩色="#70000000"
--end
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
mains={
  FrameLayout;
  {
    LinearLayout;
    layout_height="fill";
    layout_width="fill";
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
            src="__ic_fltbtn.png";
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
            --  Typeface=字体("Product");
            id="标题";
          };
        };

        {
          LinearLayout;
          gravity="center";
          layout_width="55dp";
          layout_height="55dp";
          id="运行代码";
          {
            ImageView;
            layout_height="28dp";
            src="png/play_arrow_black.png";
            colorFilter=0xFFffffff;
            id="运行代码123";
            layout_width="28dp";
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
            src="ic_dots_vertical.png";
            id="menu1";
            colorFilter=0xFFffffff;
            layout_width="25dp";
          };
        };


      };

    };
    {
      ScrollView,
      layout_width="fill",
      layout_height="wrap",
      FillViewport=true,
      OverScrollMode=1,
      -- VerticalScrollBarEnabled=false,
      {
        LinearLayout;
        layout_height="fill";
        layout_width="fill";
        orientation="vertical";
        layout_margin="8dp";
        {
          RelativeLayout;
          layout_marginTop="10dp";
          layout_width="fill";
          {
            ImageView;
            layout_centerHorizontal="true";
            id="apptp";
            src="icon.png";
            layout_height="80dp";
            layout_width="80dp";
          };
        };

        {
          CardView,
          layout_width="match_parent",
          --layout_height="56dp",
          cardElevation="0dp",
          radius="8dp";
          --    layout_marginTop='0dp';
          layout_margin="8dp";
          Elevation="0dp";
          background=卡片;
          {
            LinearLayout;
            layout_height="fill";
            layout_width="fill";
            orientation="vertical";
            --[[   {
        TextView;
        textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
        text='基本信息';
        layout_marginBottom='0';
        layout_margin="16dp";
        --id='颜色设置提示文字';
      };]]
            {
              EditText;
              Hint="软件名称";
              id="软件名称";
              -- Typeface=字体("Product");
              textColor=文字;
              hintTextColor=文字123;
              backgroundColor=0,
              --layout_marginLeft="20dp";
              --layout_marginRight="20dp";
              layout_width="fill";
              padding="18dp",
              --  layout_marginTop="8dp";
            };
            {
              EditText;
              Hint="软件版本名";
              Text="1.0";
              id="软件版本";
              textColor=文字;
              hintTextColor=文字123;
              backgroundColor=0,
              --layout_marginLeft="20dp";
              --layout_marginRight="20dp";
              layout_width="fill";
              padding="18dp",
            };
                   {
              EditText;
              Hint="软件版本号";
              Text="1";
              id="软件版本号";
              textColor=文字;
              hintTextColor=文字123;
              backgroundColor=0,
              --layout_marginLeft="20dp";
              --layout_marginRight="20dp";
              layout_width="fill";
              padding="18dp",
            };
            {
              EditText;
              Hint="软件包名";
              id="软件包名";
              textColor=文字;
              hintTextColor=文字123;
              backgroundColor=0,
              --layout_marginLeft="20dp";
              --layout_marginRight="20dp";
              layout_width="fill";
              padding="18dp",
            };
          };
        };

        {
          CardView,
          layout_width="match_parent",
          --layout_height="56dp",
          cardElevation="0dp",
          radius="8dp";
          layout_marginTop='16dp';
          layout_margin="8dp";
          Elevation="0dp";
          background=卡片;
          {
            LinearLayout;
            layout_height="fill";
            layout_width="fill";
            orientation="vertical";
            {
              EditText;
              Hint="网页链接";
              id="网页链接";
              textColor=文字;
              hintTextColor=文字123;
              backgroundColor=0,
              --layout_marginLeft="20dp";
              --layout_marginRight="20dp";
              layout_width="fill";
              padding="18dp",
            };
            {
              EditText;
              Hint="javascript";
              id="javascript";
              textColor=文字;
              hintTextColor=文字123;
              backgroundColor=0,
              --layout_marginLeft="20dp";
              --layout_marginRight="20dp";
              layout_width="fill";
              padding="18dp",
            };
          };
        };
        {
          CardView;
          layout_margin='8dp';
          -- layout_marginTop='0dp';
          layout_gravity='center';
          CardElevation='-1';
          layout_width='fill';
          --CardBackgroundColor='#00000000';
          --  layout_height='56dp';
          radius='8dp';
          BackgroundColor=卡片;
          id='romasd';
          layout_marginTop='16dp';
          {
            LinearLayout;
            layout_height="fill";
            layout_width="fill";
            orientation="vertical";
            {
              CardView,
              layout_width="match_parent",
              layout_height="56dp",
              cardElevation="0dp",
              radius="8dp";
              --  layout_marginTop='16dp';
              --  layout_margin="8dp";
              Elevation="0dp";
              background=卡片;
              {
                ImageView;
                src="png/palette_black.png";
                layout_width='25dp';
                layout_height='25dp';
                layout_gravity='left|center';
                layout_margin='18dp';
                ColorFilter=文字;--给图标上色
              };
              {
                EditText;
                layout_width='-1';
                layout_height='fill';
                layout_marginLeft='52dp';
                Gravity='left|center';
                textColor=文字;
                hintTextColor=文字123;
                singleLine=true;--设置单行输入
                hint="标题栏颜色 例:0xffff0000",
                id="标题栏颜色",
                backgroundColor=0,
                --   Typeface=字体("Product2");
                textSize='16dp';
              };
              --[[ {
            LinearLayout;
            orientation="vertical";
            gravity="center";
            layout_height="56dp";
            layout_width="56dp";
            layout_gravity='right|center';
            BackgroundColor=卡片;
            layout_marginRight="56dp";
            {
              LinearLayout;
              orientation="vertical";
              gravity="center";
              layout_height="56dp";
              layout_width="56dp";
              layout_gravity='right|center';
              id='文字色按钮';
              {
                ImageView;
                src='png/qwe.png';
                layout_width='25dp';
                layout_height='25dp';
                --  layout_gravity='right|center';
                -- layout_margin='8dp';
                ColorFilter=文字;--给图标上色             
              };
            };
          };]]
              --[=[    {
                Button;
                layout_width="2";
                layout_marginTop="-0%w";
                layout_height="fill";
                --  layout_gravity="center_horizontal";
                backgroundColor="#FFDCDCDC";
                layout_gravity='right|center';
                layout_marginRight="56dp";
                style="?android:attr/borderlessButtonStyle";
              };
              {
                LinearLayout;
                orientation="vertical";
                gravity="center";
                layout_height="56dp";
                layout_width="56dp";
                layout_gravity='right|center';
                BackgroundColor=卡片;
                {
                  LinearLayout;
                  orientation="vertical";
                  gravity="center";
                  layout_height="56dp";
                  layout_width="56dp";
                  layout_gravity='right|center';
                  id='取色器';
                  {
                    ImageView;
                    src='png/colorize_black.png';
                    layout_width='25dp';
                    layout_height='25dp';
                    -- layout_gravity='right|center';
                    --  layout_margin='8dp';
                    ColorFilter=文字;--给图标上色
                  };
                };
              };
            };
            {
              Button;
              layout_width="fill";
              layout_marginTop="-0%w";
              layout_height="2";
              layout_gravity="center_horizontal";
              backgroundColor="#FFDCDCDC";
              style="?android:attr/borderlessButtonStyle";
              --   layout_marginRight="56dp";
            };
            {
              CardView,
              layout_width="match_parent",
              layout_height="56dp",
              cardElevation="0dp",
              radius="8dp";
              --  layout_marginTop='16dp';
              --  layout_margin="8dp";
              Elevation="0dp";
              background=卡片;
              {
                ImageView;
                src="png/palette_black.png";
                layout_width='25dp';
                layout_height='25dp';
                layout_gravity='left|center';
                layout_margin='18dp';
                ColorFilter=文字;--给图标上色
              };
              {
                EditText;
                layout_width='-1';
                layout_height='fill';
                layout_marginLeft='52dp';
                Gravity='left|center';
                textColor=文字;
                hintTextColor=文字123;
                singleLine=true;--设置单行输入
                hint="标题栏部件颜色 例:0xffff0000",
                id="标题栏部件颜色",
                backgroundColor=0,
                --   Typeface=字体("Product2");
                textSize='16dp';
              };
              --[[ {
            LinearLayout;
            orientation="vertical";
            gravity="center";
            layout_height="56dp";
            layout_width="56dp";
            layout_gravity='right|center';
            BackgroundColor=卡片;
            layout_marginRight="56dp";
            {
              LinearLayout;
              orientation="vertical";
              gravity="center";
              layout_height="56dp";
              layout_width="56dp";
              layout_gravity='right|center';
              id='文字色按钮';
              {
                ImageView;
                src='png/qwe.png';
                layout_width='25dp';
                layout_height='25dp';
                --  layout_gravity='right|center';
                -- layout_margin='8dp';
                ColorFilter=文字;--给图标上色             
              };
            };
          };]]
              {
                Button;
                layout_width="2";
                layout_marginTop="-0%w";
                layout_height="fill";
                --  layout_gravity="center_horizontal";
                backgroundColor="#FFDCDCDC";
                layout_gravity='right|center';
                layout_marginRight="56dp";
                style="?android:attr/borderlessButtonStyle";
              };
              {
                LinearLayout;
                orientation="vertical";
                gravity="center";
                layout_height="56dp";
                layout_width="56dp";
                layout_gravity='right|center';
                BackgroundColor=卡片;
                {
                  LinearLayout;
                  orientation="vertical";
                  gravity="center";
                  layout_height="56dp";
                  layout_width="56dp";
                  layout_gravity='right|center';
                  id='取色器';
                  {
                    ImageView;
                    src='png/colorize_black.png';
                    layout_width='25dp';
                    layout_height='25dp';
                    -- layout_gravity='right|center';
                    --  layout_margin='8dp';
                    ColorFilter=文字;--给图标上色
                  };
                };
              };]=]
            };
          };
        };
        {
          CardView,
          layout_width="match_parent",
          --   layout_height="56dp",
          cardElevation="0dp",
          radius="8dp";
          layout_marginTop='16dp';
          layout_margin="8dp";
          Elevation="0dp";
          background=卡片;
          {
            LinearLayout;
            layout_height="fill";
            layout_width="fill";
            orientation="vertical";
            {
              CardView,
              layout_width="match_parent",
              layout_height="56dp",
              cardElevation="0dp",
              radius="8dp";
              --   layout_marginTop='16dp';
              --  layout_margin="8dp";
              Elevation="0dp";
              background=卡片;
              {
                TextView;
                -- layout_width='wrap';
                layout_height='fill';
                layout_margin='18dp';
                Gravity='left|center';
                --  layout_gravity="left|center";
                textColor=文字;
                text='隐藏标题栏';
                textSize='17sp';
              };
              {
                Switch;
                layout_gravity='right|center';
                id="tec";
                layout_marginRight='8dp';
              };
            };
            {
              CardView,
              layout_width="match_parent",
              layout_height="56dp",
              cardElevation="0dp",
              radius="8dp";
              --  layout_marginTop='16dp';
              --  layout_margin="8dp";
              Elevation="0dp";
              background=卡片;
              {
                TextView;
                -- layout_width='wrap';
                layout_height='fill';
                layout_margin='18dp';
                Gravity='left|center';
                --  layout_gravity="left|center";
                textColor=文字;
                text='标题栏显示阴影';
                textSize='17sp';
              };
              {
                Switch;
                layout_gravity='right|center';
                id="标题栏显示阴影tec";
                layout_marginRight='8dp';
              };
            };
            {
              CardView,
              layout_width="match_parent",
              layout_height="56dp",
              cardElevation="0dp",
              radius="8dp";
              --  layout_marginTop='16dp';
              --  layout_margin="8dp";
              Elevation="0dp";
              background=卡片;
              {
                TextView;
                -- layout_width='wrap';
                layout_height='fill';
                layout_margin='18dp';
                Gravity='left|center';
                --  layout_gravity="left|center";
                textColor=文字;
                text='横屏';
                textSize='17sp';
              };
              {
                Switch;
                layout_gravity='right|center';
                id="横屏Switch";
                layout_marginRight='8dp';
              };
            };
            {
              CardView,
              layout_width="match_parent",
              layout_height="56dp",
              cardElevation="0dp",
              radius="8dp";
              --  layout_marginTop='16dp';
              --  layout_margin="8dp";
              Elevation="0dp";
              background=卡片;
              {
                TextView;
                -- layout_width='wrap';
                layout_height='fill';
                layout_margin='18dp';
                Gravity='left|center';
                --  layout_gravity="left|center";
                textColor=文字;
                text='暗色模式';
                textSize='17sp';
              };
              {
                Switch;
                layout_gravity='right|center';
                id="暗色模式tec";
                layout_marginRight='8dp';
              };
            };
          };
        };

        {
          LinearLayout;
          orientation="horizontal";
          layout_gravity="center";
          Gravity="center",
          layout_width='60dp';--卡片宽度
          layout_height='60dp';--卡片高
          layout_margin='20dp';--卡片圆角
          layout_gravity="right|bottom";
          --   id="fx";
          {
            ImageView;
            layout_margin="10dp";
            -- layout_marginLeft="36dp";
            layout_width="27dp";
            ColorFilter=0xffffffff;--给图标上色
            layout_gravity="center";
            --    src="png/qwe.png";
            layout_height="27dp";
          };
        };
      };
    };
  };
  {
    CardView;
    --layout_alignParentBottom="true";
    layout_width="60dp";
    layout_height="60dp";
    backgroundColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
    layout_gravity="bottom|right";
    --layout_alignParentRight="true";
    layout_margin="24dp";
    CardElevation="3dp";
    radius="30dp";
    {
      LinearLayout;
      layout_width="74dp";
      layout_height="74dp";
      style="?android:attr/buttonBarButtonStyle";
      id="打包";
      layout_gravity="center";
      onClick=function()end;
      {
        ImageView;
        layout_width="25dp";
        layout_height="25dp";
        src="qwe.png";
        layout_gravity="center";
        colorFilter="#ffffffff";
      };
    };
  };
};

activity.setContentView(loadlayout(mains))
隐藏标题栏="开启"
tec.setChecked(true)
tec.setOnCheckedChangeListener{
  onCheckedChanged=function(g,c)
    if c==true then
      --print("已开启")
      隐藏标题栏="开启"
     else
      隐藏标题栏="关闭"
    end
  end}
标题栏显示阴影="关闭"
标题栏显示阴影tec.setOnCheckedChangeListener{
  onCheckedChanged=function(g,c)
    if c==true then
      --print("已开启")
      标题栏显示阴影="开启"
     else
      标题栏显示阴影="关闭"
    end
  end}
横屏="关闭"
横屏Switch.setOnCheckedChangeListener{
  onCheckedChanged=function(g,c)
    if c==true then
      --print("已开启")
      横屏="开启"
     else
      横屏="关闭"
    end
  end}
暗色模式="关闭"
暗色模式tec.setOnCheckedChangeListener{
  onCheckedChanged=function(g,c)
    if c==true then
      --print("已开启")
      暗色模式="开启"
     else
      暗色模式="关闭"
    end
  end}


--配置文件内容
local init=[[
appname="软件名称"
appver="版本名"
packagename="包名"
appcode="软件版本号"
appsdk="15"
debugmode=true
user_permission={
    "INTERNET",
  "WRITE_EXTERNAL_STORAGE",
}

]]
local layout2=[[
{
  LinearLayout;
  orientation="vertical";
  layout_width="fill";
  layout_height="fill";
  {
    LuaWebView;
    layout_width="fill";
    layout_height="fill";
    id="浏览器";
  };
};
]]
function 配置文件()
  local appname = 软件名称.Text
  local appbanben = 软件版本.Text
  local appbaoming = 软件包名.Text
  local 软件版本号2 = 软件版本号.Text
  local url = 网页链接.Text
  local js = javascript.Text

  if 暗色模式=="开启" then
    主题2=[[Theme_Material]]
   else
    主题2=[[Theme_DeviceDefault_Light]]
  end
  local main=[=[
require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
import "layout"
--import "padi"

activity.setTheme(android.R.style.]=]..主题2..[=[)
activity.setTitle("软件名称")
activity.setContentView(loadlayout(layout))

--activity背景颜色(白色)

import "android.app.AlertDialog"
function print(text)
  if(tostring(text):find"error") then
    --普通对话框
    qweasd=AlertDialog.Builder(this)
    .setTitle("出现错误(ー_ー)!!")
    .setMessage(tostring(text))
    --.setNeutralButton("中立",nil)
    .setNegativeButton("确定",nil)
    .show()
    message=qweasd.findViewById(android.R.id.message)
    message.TextIsSelectable=true
   else
    local shamrock={
      LinearLayout;
      id="toastb";
      layout_width="100%w";
      {
        TextView;
        padding="8dp";
        BackgroundColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
        textSize="15sp";
        TextColor="#ffffffff";
        layout_width="100%w";
        --  layout_height="44dp";
        padding="14dp",
        gravity="center";
        text=[["提示"这个功能出错了]];
        id="text_ts";
        ellipsize='end';
        Typeface=字体("Product");
      };
    };
    local toast=Toast.makeText(activity,tostring(text),Toast.LENGTH_SHORT).setView(loadlayout(shamrock))
    --LENGTH_SHORT     2s
    --LENGTH_LONG      3.5s
    toast.setGravity(Gravity.BOTTOM,0, 0)
    --Gravity.BOTTOM   底部
    --Gravity.CENTER   中部
    --Gravity.TOP      顶部
    text_ts.Text=tostring(text)
    toast.show()
  end
end
浏览器.loadUrl("链接1")
浏览器.setWebViewClient({
  onPageFinished=function()
    浏览器.loadUrl('javascript:var hm=document.createElement("script");hm.src="http://libs.baidu.com/jquery/2.0.0/jquery.min.js";var s=document.getElementsByTagName("title")[0]; s.parentNode.insertBefore(hm,s);'..网页加载完毕执行Js)
  end
})

function onKeyDown(c,e)
  if c==4 then
    if 浏览器.canGoBack() then
      浏览器.goBack()
     else
      activity.finish()
    end
  end
end

function onCreateOptionsMenu(menu)
  menu.add("刷新网页").onMenuItemClick=function(a)
    浏览器.loadUrl(浏览器.getUrl())
  end
  menu.add("复制链接").onMenuItemClick=function(a)
    import "android.content.*"
    activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(浏览器.getUrl())
    print("复制成功")
  end
  menu.add("浏览器打开").onMenuItemClick=function(a)
    import "android.content.Intent"
    import "android.net.Uri"
    viewIntent = Intent("android.intent.action.VIEW",Uri.parse(浏览器.getUrl()))
    activity.startActivity(viewIntent)
  end
  menu.add("退出").onMenuItemClick=function(a)
    activity.finish()
  end
end

]=]
  -- print(main)
  local inits = string.gsub(init,"软件名称",appname)
  local inits = string.gsub(inits,"版本名",appbanben)
  local inits = string.gsub(inits,"包名",appbaoming)
  local inits = string.gsub(inits,"软件版本号",软件版本号2)
  io.open("/sdcard/Android/data/com.padi.nb/data/WebPageApplication/init.lua","w"):write(inits):close()
  local mains = string.gsub(main,"链接1",url)
  local mains = string.gsub(mains,"网页加载完毕执行Js",'[['..js..']]')
  local mains = string.gsub(mains,"软件名称",appname)


  -- mains=mains..main2
  if 隐藏标题栏=="开启" then
    mains=mains.."\n activity.ActionBar.hide()"
  end
  if 标题栏显示阴影=="关闭" then
    mains=mains.."\n activity.ActionBar.setElevation(0)"
  end
  if 横屏=="开启" then
    mains=mains.."\n activity.setRequestedOrientation(0);"
  end
  if 标题栏颜色.text=="" then
   else
    mains=mains..[[
--设置ActionBar背景颜色
import "android.graphics.drawable.ColorDrawable"
activity.ActionBar.setBackgroundDrawable(ColorDrawable(]]..标题栏颜色.text..[[))]]
  end
  io.open("/sdcard/Android/data/com.padi.nb/data/WebPageApplication/main.lua","w"):write(mains):close()
  io.open("/sdcard/Android/data/com.padi.nb/data/WebPageApplication/layout.aly","w"):write(layout2):close()
  --this.newActivity('/sdcard/Android/data/com.padi.nb/data/WebPageApplication/main.lua')
 -- LuaUtil.copyDir(activity.getLuaDir().."/res/product.ttf","/sdcard/Android/data/com.padi.nb/data/WebPageApplication/res/product.ttf")
--  LuaUtil.copyDir(activity.getLuaDir().."/padi.lua","/sdcard/Android/data/com.padi.nb/data/WebPageApplication/padi.lua")

end
--local layout2=[[

--配置文件内容

apptp.onClick=function()
  local intent= Intent(Intent.ACTION_PICK)
  intent.setType("image/*")
  this.startActivityForResult(intent, 1)
  --选择图片回调
  function onActivityResult(requestCode,resultCode,intent)
    if intent then
      local cursor =this.getContentResolver ().query(intent.getData(), nil, nil, nil, nil)
      cursor.moveToFirst()
      local idx = cursor.getColumnIndex(MediaStore.Images.ImageColumns.DATA)
      local fileSrc = cursor.getString(idx)
      LuaUtil.copyDir(fileSrc,"/sdcard/Android/data/com.padi.nb/data/WebPageApplication/icon.png")
      bit=nil
      local bit =BitmapFactory.decodeFile("/sdcard/Android/data/com.padi.nb/data/WebPageApplication/icon.png")
      apptp.setImageBitmap(bit)
    end
  end
end





打包.onClick=function()
  local appname = 软件名称.Text
  local appbanben = 软件版本.Text
  local 软件版本号2 = 软件版本号.Text
  local appbaoming = 软件包名.Text
  local url = 网页链接.Text
  local js = javascript.Text
  if appname == "" then print("请输入软件名称")
   elseif appbanben == "" then print("请输入软件版本")
   elseif 软件版本号2 == "" then print("请输入软件版本号")
   elseif appbaoming == "" then print("请输入软件包名")
   elseif url == "" then print("请输入网页链接")
   elseif "javascript:"..js == "" then print("请输入javascript")
   else
    配置文件()
    bin("/sdcard/Android/data/com.padi.nb/data/WebPageApplication/")
  end
end




function onCreateOptionsMenu(menu)
  menu.add("联系作者").onMenuItemClick=function(a)
    QQ聊天(3373587110)
  end
  menu.add("交流群").onMenuItemClick=function(a)
    加群(725857383)
  end
  menu.add("退出").onMenuItemClick=function(a)
    activity.finish()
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
menu.onClick=function(v)
  --悬浮按钮点击时执行的事件
  pop=PopupMenu(activity,menu2)
  menu=pop.Menu
  menu.add("联系作者").onMenuItemClick=function(a)
    QQ聊天(3373587110)
  end
  menu.add("交流群").onMenuItemClick=function(a)
    加群(725857383)
  end
  --[[  menu.add("退出").onMenuItemClick=function(a)
    activity.finish()
  end]]
  pop.show()--显示@音六站长～
end
--[[取色器.onClick=function(v)
  --运行代码(runfunc("取色器"))
  activity.newActivity('quse')
end]]
运行代码.onClick=function(v)
  配置文件()
  activity.newActivity('/sdcard/Android/data/com.padi.nb/data/WebPageApplication/main.lua')
end
activity.ActionBar.hide()
波纹(Sideslip,0xFF7F7F7F)
波纹(menu,0xFF7F7F7F)
波纹(运行代码,0xFF7F7F7F)
--波纹(取色器,0xFF7F7F7F)
--波纹(文字色按钮,0xFF7F7F7F)

import "com.nirenr.Color"
import "android.graphics.Color"
if 夜间模式=="打开" then

 else
  import "com.nirenr.Color"
  import "android.graphics.Color"
  menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
  Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
  运行代码123.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
end
