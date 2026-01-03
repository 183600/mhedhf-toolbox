function isNightMode()
  local configuration = activity.getResources().getConfiguration();
  return configuration.uiMode+1==configuration.UI_MODE_NIGHT_YES or configuration.uiMode-1==configuration.UI_MODE_NIGHT_YES or configuration.uiMode==configuration.UI_MODE_NIGHT_YES
end
--布局表中调用
import "android.graphics.Typeface"
function 字体(t)
  return nil
end
function 转波纹(e)
  import 'android.content.res.ColorStateList'
  return (activity.Resources.getDrawable(activity.obtainStyledAttributes({android.R.attr.selectableItemBackground})
  .getResourceId(0,0)).setColor(ColorStateList(int[0].class{int{}},int{e}))
  .setColor(ColorStateList(int[0].class{int{}},int{e})))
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
  导航栏=0xFF191919
  对话框iop=0xFF212121
  activity.setTheme(android.R.style.Theme_Material)
 else
  导航栏=0xFFFFFFFF
  对话框iop=0xFFFFFFFF
end
activity.getWindow().setNavigationBarColor(导航栏)

function 加载(链接)
  应用内浏览=io.open("/data/data/"..activity.getPackageName().."/是否应用内打开.xml"):read("*a")
  if 应用内浏览=="打开" then
    写入文件("/data/data/"..activity.getPackageName().."/链接传递.xml",链接)
    打开页面('Browser',翻译背景LinearLayout)
   else
    import "android.content.Intent"
    import "android.net.Uri"
    url=链接
    viewIntent = Intent("android.intent.action.VIEW",Uri.parse(url))
    activity.startActivity(viewIntent)
  end
  -- print(链接)
end
夜间模式=io.open("/data/data/"..activity.getPackageName().."/夜间模式.xml"):read("*a")
if 夜间模式=="打开" then
边框="#27ffffff"
背景3="#ed191919"
  背景=0xFF191919
  背景2="#FF191919"
  卡片="#FF212121"
  底栏="#FF191919"
  文字=0xFFffffff
  强调色=文字
  小标题="#9fffffff"
  顶栏顶栏="#FF191919"
  顶栏部件=0xFFffffff
  activity.setTheme(android.R.style.Theme_Material)
 else
 边框="#FFF0F0F0"
 背景3="#edFAFAFA"
  背景=0xFFFAFAFA
  背景2="#FFFAFAFA"
  卡片="#FFF0F0F0"
  底栏="#FFffffff"
  文字=0xff2c2c2c
  强调色=0xff424242
  小标题=io.open("/data/data/"..activity.getPackageName().."/主页小标题颜色.xml"):read("*a")
  顶栏部件=io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")
  顶栏顶栏=io.open("/data/data/"..activity.getPackageName().."/顶栏颜色储存.xml"):read("*a")
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
end
function 输入对话框(标题,HINT,点击事件,中立按钮,中立按钮点击事件,输入框初始文字)
  import "android.app.AlertDialog"
  function 关闭对话框()
    dl.dismiss()
  end
  --输入对话框
  InputLayout={
    LinearLayout;
    orientation="vertical";
    Focusable=true,
    FocusableInTouchMode=true,
    BackgroundColor=对话框iop;
    --[[ {
      TextView;
      id="Prompt",
      textSize="15sp",
      layout_marginTop="10dp";
      layout_marginLeft="3dp",
      layout_width="80%w";
      layout_gravity="center",
      text="输入路径:";
    };]]
    {
      TextView;
      layout_width="fill";
      id="标题b";
      --  gravity="center";
      textColor=文字;--卡片背景颜色--#F17F42
      layout_height="fill";
      textSize="18sp";
      --onClick=关闭对话框;
      padding="20dp";
      paddingBottom="0dp";
    };
    {
      EditText;
      hint=HINT;
       text=输入框初始文字;
      layout_marginTop="22dp";
      layout_marginBottom="22dp";
      layout_margin="10dp";
      layout_width="fill";
      layout_gravity="center",
      id="edit";
      Typeface=字体("Product");
      --  cursorVisible=false;--隐藏编辑框光标,设置为true则显示
    };
    {
      FrameLayout;
      layout_width="fill";
      {
        LinearLayout;
        --layout_gravity="end";
        {
          CardView;--卡片控件
          id="floatbuttonm";
          --  layout_gravity="right|bottom";
          CardElevation='0dp';--卡片阴影
          --adjustViewBounds=true,
          -- layout_margin="24dp",
          layout_width='-2';--卡片宽度
          layout_height='-2';--卡片高
          radius='3dp';--卡片圆角
          CardBackgroundColor=0;--卡片背景颜色--#F17F42
          -- Gravity="center",
          layout_marginRight="10dp";
          layout_marginTop="10dp";
          layout_marginBottom="14dp";
          layout_marginLeft="12dp";
          {
            TextView;
            layout_width="fill";
            id="bu0";
            gravity="center";
            text="中立";
            textColor=文字;--卡片背景颜色--#F17F42
            layout_height="fill";
            textSize="14sp";
            --  onClick=中立按钮点击事件;
            paddingRight="16dp";
            paddingLeft="16dp";
            paddingTop="10dp";
            paddingBottom="10dp";
          };
        };
      };
      {
        LinearLayout;
        layout_gravity="end";
        --layout_width="fill";
        {
          CardView;--卡片控件
          id="floatbuttonm";
          --  layout_gravity="right|bottom";
          CardElevation='0dp';--卡片阴影
          --adjustViewBounds=true,
          -- layout_margin="24dp",
          layout_width='-2';--卡片宽度
          layout_height='-2';--卡片高
          radius='3dp';--卡片圆角
          CardBackgroundColor=0;--卡片背景颜色--#F17F42
          -- Gravity="center",
          layout_marginRight="10dp";
          layout_marginTop="10dp";
          layout_marginBottom="14dp";
          {
            TextView;
            layout_width="fill";
            id="bu1";
            gravity="center";
            text="取消";
            textColor=文字;--卡片背景颜色--#F17F42
            layout_height="fill";
            textSize="14sp";
            onClick=关闭对话框;
            paddingRight="16dp";
            paddingLeft="16dp";
            paddingTop="10dp";
            paddingBottom="10dp";
          };
        };
        {
          CardView;--卡片控件
          id="floatbuttonm";
          --  layout_gravity="right|bottom";
          CardElevation='4dp';--卡片阴影
          --adjustViewBounds=true,
          -- layout_margin="24dp",
          layout_width='-2';--卡片宽度
          layout_height='-2';--卡片高
          radius='3dp';--卡片圆角
          CardBackgroundColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");--卡片背景颜色--#F17F42
          -- Gravity="center",
          layout_marginRight="18dp";
          layout_marginTop="10dp";
          layout_marginBottom="14dp";
          {
            TextView;
            layout_width="fill";
            id="bu2";
            gravity="center";
            text="确定";
            textColor="#ffffff";
            layout_height="fill";
            textSize="14sp";
            --onClick=点击事件;
            paddingRight="16dp";
            paddingLeft="16dp";
            paddingTop="10dp";
            paddingBottom="10dp";
          };
        };
      };
    };
  };
  tDialog=AlertDialog.Builder(this)
  --.setTitle(标题)
  .setView(loadlayout(InputLayout))
  --[[  .setPositiveButton("确定",{onClick=点击事件})
  .setNeutralButton(中立按钮,{onClick=中立按钮点击事件})
  .setNegativeButton("取消",nil)]]
  标题b.text=标题
  dl=tDialog.show()
  p=dl.getWindow().getAttributes();
  p.width=(activity.Width);
  dl.getWindow().setAttributes(p);
  -- DialogButtonFilter(tDialog,1,io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a"))
  import "android.graphics.PorterDuffColorFilter"
  import "android.graphics.PorterDuff"
  --修改编辑框颜色
  edit.getBackground().setColorFilter(PorterDuffColorFilter(转0x(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")),PorterDuff.Mode.SRC_ATOP));
  波纹(bu1,0xFF7F7F7F)
  波纹(bu2,0xFF7F7F7F)
  波纹(bu0,0xFF7F7F7F)
  --设置加粗
  bu1.getPaint().setFakeBoldText(true)
  --设置加粗
  标题b.getPaint().setFakeBoldText(true)
  --设置加粗
  bu0.getPaint().setFakeBoldText(true)
  --设置加粗
  bu2.getPaint().setFakeBoldText(true)
  if 中立按钮=="" then
    --控件不可视
    bu0.setVisibility(View.INVISIBLE)
   else
    bu0.text=中立按钮
  end
  bu2.onClick=function()
    点击事件()
    if 中立按钮=="" then
      关闭对话框()
    end
  end
  bu0.onClick=function()
    中立按钮点击事件()
    if 中立按钮=="" then
      关闭对话框()
    end
  end
end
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

function 波纹(id,颜色)
  import "android.content.res.ColorStateList"local attrsArray = {android.R.attr.selectableItemBackgroundBorderless}
  local typedArray =activity.obtainStyledAttributes(attrsArray)
  ripple=typedArray.getResourceId(0,0)
  Pretend=activity.Resources.getDrawable(ripple)
  Pretend.setColor(ColorStateList(int[0].class{int{}},int{颜色}))
  id.setBackground(Pretend.setColor(ColorStateList(int[0].class{int{}},int{颜色})))
end
function DialogButtonFilter(dialog,button,WidgetColor)
  if Build.VERSION.SDK_INT >= 21 then
    import "android.graphics.PorterDuffColorFilter"
    import "android.graphics.PorterDuff"
    if button==1 then
      dialog.getButton(dialog.BUTTON_POSITIVE).setTextColor(WidgetColor)
     elseif button==2 then
      dialog.getButton(dialog.BUTTON_NEGATIVE).setTextColor(WidgetColor)
     elseif button==3 then
      dialog.getButton(dialog.BUTTON_NEUTRAL).setTextColor(WidgetColor)
    end
  end
end
--第一个参数为对话框的变量
--第二个参数为1时，则修改POSITIVE按钮颜色,为二则修改NEGATIVE按钮颜色,为三则修改NEUTRAL按钮颜色
--第三个参数为要修改成的颜色
import "java.io.File"
function 写入文件(路径,内容)
  f=File(tostring(File(tostring(路径)).getParentFile())).mkdirs()
  io.open(tostring(路径),"w"):write(tostring(内容)):close()
end
function isNightMode()
  local configuration = activity.getResources().getConfiguration();
  return configuration.uiMode+1==configuration.UI_MODE_NIGHT_YES or configuration.uiMode-1==configuration.UI_MODE_NIGHT_YES or configuration.uiMode==configuration.UI_MODE_NIGHT_YES
end
跟随系统夜间模式=io.open("/data/data/"..activity.getPackageName().."/跟随系统夜间模式.xml"):read("*a")
if 跟随系统夜间模式=="打开" then
  if isNightMode() then
    --这里是变深色的代码
    --print("这里是变深色的代码")
    写入文件("/data/data/"..activity.getPackageName().."/夜间模式.xml","打开")
   else
    --这里是变浅色的代码
    --print("这里是变浅色的代码")
    写入文件("/data/data/"..activity.getPackageName().."/夜间模式.xml","关闭")
  end
end
--[[function 判断是否隐藏返回上一级按钮()
  是否隐藏返回上一级按钮=io.open("/data/data/"..activity.getPackageName().."/夜间模式.xml"):read("*a")
if 是否隐藏返回上一级按钮=="打开" then
--控件不可视
Sideslip.setVisibility(View.INVISIBLE)
 else
  end
end
xpcall(function()
 -- thread(判断是否隐藏返回上一级按钮)
 task(3000,function()
   判断是否隐藏返回上一级按钮()
   end)
          end,function(e)
      
    end)]]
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
function 获取标题栏(标题内容,id,数据记录,是否显示菜单,右上角按钮图标)
  if 是否显示菜单 then
    菜单按钮高度="56dp"
    else
    菜单按钮高度="0dp"
    end
  return {
    LinearLayout;
    layout_width="fill";
    --orientation="horizontal";
    layout_height="56dp";
    -- elevation="3dp";
    {
      LinearLayout;
      gravity="center";
      layout_width="56dp";
      layout_height="56dp";
      id="Sideslip";
      Background=转波纹(文字);
      onClick=function()
        隐藏控件(id)
      end;
      {
        ImageView;
        layout_height="28dp";
        src="png/__ic_fltbtn.png";
        id="Sideslip图标";
        --  id="Sideslip1";
        colorFilter=文字;
        -- colorFilter=io.o图标pen("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a");
        layout_width="25dp";
      };
    };
  
    {
    LinearLayout;
    id="Sideslip右";
    };
    {
      LinearLayout;
      layout_height="fill";
      --layout_width="fill";
      layout_weight="1";
      orientation="horizontal";
      gravity="center";
      {
        TextView;
        text=标题内容;
        textColor=文字;
        layout_gravity="center";
        textSize="18sp";
        id="标题";
        singleLine=true;--设置单行显示
      };
    };
    {
    LinearLayout;
    id="menu左";
    layout_height="56dp";
    };
    {
      FrameLayout;
            layout_width="56dp";
      layout_height=菜单按钮高度;
      id="menu";
      Background=转波纹(文字);
      --orientation="vertical";
                {
        LinearLayout;
        layout_gravity="right";
        layout_width="0dp";
        layout_height="0dp";
        id="menu5";
      };
          {
      LinearLayout;
      layout_gravity="center|right";
      gravity="center";
      layout_width="fill";
      layout_height="fill";
      {
        ImageView;
        layout_height="28dp";
        src=右上角按钮图标 or "png/__ic_fltbtn2.png";
        --  id="Sideslip1";
        colorFilter=文字;
        -- colorFilter=io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a");
        layout_width="25dp";
        id="右上角按钮图标2";
      };
      };
    };
  };
end
function 添加按钮(Sideslip右,menu左,id2,src)
  
  Sideslip右.addView(loadlayout({
      LinearLayout;
            gravity="center";
      layout_width="56dp";
      layout_height="56dp";
    }))
menu左.addView(loadlayout({
      LinearLayout;
            gravity="center";
      layout_width="56dp";
      layout_height="56dp";
      id=id2;
      Background=转波纹(文字);
      {
        ImageView;
        layout_height="28dp";
        src=src;
        --  id="Sideslip1";
        colorFilter=文字;
        -- colorFilter=io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a");
        layout_width="25dp";
      };
    }))
  end
function 隐藏控件(控件ID)
  --控件隐藏
  控件ID.setVisibility(View.GONE)
end
function 显示控件(控件ID)
  --控件可视
  控件ID.setVisibility(View.VISIBLE)
end
function 打开页面(文件名称,控件ID,标题)
  if 控件ID then   
    显示控件(控件ID)
    else
    import(文件名称)
    end
  end
function 添加页面到主页(布局)
  主页.addView(布局)
  end
  function 复制文本(data)
  --先导入包
  import "android.content.*"
  activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(data)
  print("已复制")
end