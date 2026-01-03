require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
import "com.michael.NoScrollListView"--导入可以嵌套在Scrollview里的列表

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

function 加载(链接)
  写入文件("/data/data/"..activity.getPackageName().."/链接传递.xml",链接)
  activity.newActivity('Browser')
  -- print(链接)
end
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
--activity.ActionBar.hide()
--activity.setContentView(loadlayout(layout))
--标题
activity.setTitle('应用操作')
app,包名,pkg,uid,pkg1,应用名称=...
--图标=pkg.loadIcon(pm); --获取程序图标
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
import "mods.tabfunc"--存储功能

import "android.graphics.drawable.GradientDrawable"
function 弹窗圆角(控件,背景色,上角度,下角度)
  if not 上角度 then
    上角度=dp2px("8")
  end
  if not 下角度 then
    下角度=上角度
  end
  控件.setBackgroundDrawable(GradientDrawable()
  .setShape(GradientDrawable.RECTANGLE)
  .setColor(背景色)
  .setCornerRadii({上角度,上角度,上角度,上角度,下角度,下角度,下角度,下角度}))
end
--布局表中调用
import "android.graphics.Typeface"
function 字体(t)
  return Typeface.createFromFile(File(activity.getLuaDir().."/res/"..t..".ttf"))
end
function savePicture(fileName,bitmap)
  local f,e=pcall(function ()
    out = FileOutputStream(File(tostring(fileName)))
    bitmap.compress(Bitmap.CompressFormat.PNG,100, out)
    out.flush()
    out.close()
  end)
  if e then
    print(e)
    return false
   else
    return true
  end
end
function SavePicture2(path,bitm)
  if bitm then
    import "java.io.FileOutputStream"
    import "java.io.File"
    import "android.graphics.Bitmap"
    path=tostring(path)
    file = File(path)
    out = FileOutputStream(file)
    bitm.compress(Bitmap.CompressFormat.PNG,90, out)
    out.flush()
    out.close()
    print("保存成功："..path)
    return true
   else
    return false
  end
end
import "android.graphics.Bitmap"

function 获取控件图片(view)
  local linearParams = view.getLayoutParams()
  local vw=linearParams.width
  local linearParams = view.getLayoutParams()
  local vh=linearParams.height
  view.setDrawingCacheEnabled(true)
  view.layout(0,0,vw,vh)
  return Bitmap.createBitmap(view.getDrawingCache())
end
function Sharing(path)
  import "android.webkit.MimeTypeMap"
  import "android.content.Intent"
  import "android.net.Uri"
  import "java.io.File"
  FileName=tostring(File(path).Name)
  ExtensionName=FileName:match("%.(.+)")
  Mime=MimeTypeMap.getSingleton().getMimeTypeFromExtension(ExtensionName)
  intent = Intent()
  intent.setAction(Intent.ACTION_SEND)
  intent.setType(Mime)
  file = File(path)
  uri = Uri.fromFile(file)
  intent.putExtra(Intent.EXTRA_STREAM,uri)
  intent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
  activity.startActivity(Intent.createChooser(intent, "分享到:"))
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
function dp2px(dpValue)
  local scale = activity.getResources().getDisplayMetrics().scaledDensity
  return dpValue * scale + 0.5
end
import "android.content.pm.PackageManager"
pm = activity.getPackageManager();
local 图标 = pm.getApplicationInfo(tostring(包名),0)
--local 图标 = 图标.loadIcon(pm);
local pkg = activity.getPackageManager().getPackageInfo(包名, 0);
--local 图标 = pkg.loadIcon(pm);
local 应用名称 = pkg.applicationInfo.loadLabel(activity.getPackageManager())
local 版本号 = activity.getPackageManager().getPackageInfo(包名, 0).versionName
local 最后更新时间 = activity.getPackageManager().getPackageInfo(包名, 0).lastUpdateTime
local cal = Calendar.getInstance();
cal.setTimeInMillis(最后更新时间);
local 最后更新时间 = cal.getTime().toLocaleString()
function getLaunchClass(packname)
  import "android.R$id"
  import "android.R$menu"
  import "android.app.AlertDialog"
  import "android.R$layout"
  import "android.content.Intent"
  import "android.icu.util.Calendar"
  import "java.util.Calendar"
  import "android.widget.TextView"
  import "android.widget.LinearLayout"
  import "com.androlua.LuaAdapter"
  import "android.widget.ImageView"
  local resolveIntent = Intent(Intent.ACTION_MAIN, nil)
  resolveIntent.addCategory(Intent.CATEGORY_LAUNCHER)
  resolveIntent.setPackage(packname)
  local resolveinfoList = pm.queryIntentActivities(resolveIntent, 0)
  pcall(function ()
    resolveinfo = resolveinfoList.iterator().next()
  end)
  if resolveinfo~=nil then
    return resolveinfo.activityInfo.name
   else
    return "无启动类，该应用可能没有用户界面。"
  end
end

local 启动类=getLaunchClass(包名)
local 内部版本号 = activity.getPackageManager().getPackageInfo(包名, 0).versionCode
function openApp(pm)
  local f,e=pcall(function ()
    this.startActivity(this.getPackageManager().getLaunchIntentForPackage(pm)
    .addFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP))
  end)
  if e then
    print ("未安装该应用")
  end
end
--安装包路径
安装包路径=pm.getApplicationInfo(包名,64).sourceDir
应用类型=string.sub(安装包路径,0,6)
if 应用类型:find("d")then
  应用类型="用户应用"
 elseif 应用类型:find("s")then
  应用类型="系统应用"
 else
  应用类型="未知"
end
itemc={
  LinearLayout,
  orientation="horizontal",
  layout_width="fill",
  layout_height='52dp';
  --id="fpll",
  {
    ImageView;
    layout_height="24dp";
    id="srcf";
    --padding="10dp";
    layout_width="24dp";
    layout_margin="12dp";
    ColorFilter=文字;--设置图片着色
    --找不到图标的老铁可以去酷安了解一下IconsLua+
    layout_gravity="center",
  };
  {
    TextView,
    id="srct",
    textColor="#ff000000";
    textSize="14sp",
    layout_margin="10dp",
    textColor=文字;
    --layout_width="fill",
    layout_width="304dp",
    --textIsSelectable=true,
    layout_marginLeft="3dp";
    layout_gravity="center",
  },
  {
    TextView,
    id="srcb",
    --textColor="#ff000000";
    textSize="0sp",
    textColor=文字;
    --layout_margin="0dp",
    --layout_width="fill",
    layout_width="304dp",
    --textIsSelectable=true,
    layout_marginLeft="3dp";
    layout_gravity="center",
  },
}






应用操作= {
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
          -- colorFilter=0xFFffffff;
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
    layout_height="wrap",
    FillViewport=true,
    OverScrollMode=1,
    -- VerticalScrollBarEnabled=false,

    {--滚动布局下必须有线性竖直布局
      LinearLayout,
      orientation="vertical",
      layout_width="fill",
      layout_height="fill",
      BackgroundColor=背景2;

      {
        LinearLayout;
        layout_width="fill",
        --  layout_height='81dp';
        {
          CardView,
          layout_width="fill",
          layout_height='81dp';
          cardElevation="0dp",
          radius="8dp";
          --layout_marginTop='0dp';
          layout_margin="16dp";
          Elevation="0dp";
          background=卡片;
          {
            LinearLayout;
            {
              LinearLayout;
              {
                TextView;
                text=应用名称;
                layout_marginLeft="16sp";
                textSize="18sp";
                textColor=文字123;
                --layout_width="fill",
                --  layout_gravity='center';
                ellipsize='marquee',
                Selected=true,
                singleLine=true;--设置单行显示
                id="tv";
                layout_width="fill";
                Typeface=字体("Product2");
              };
              {
                TextView;
                layout_marginLeft="11dp";
                id="tv1";
                textColor=文字123;
                layout_gravity='center';
                Typeface=字体("Product2");
                textSize="16sp";
                --  layout_width="fill";
                textColor="#ff777777";
                text=包名;
                ellipsize='marquee',
                Selected=true,
                singleLine=true;--设置单行显示
              };

              orientation="vertical";
            };
            --layout_width="-1";
            orientation="horizontal";
            gravity="left|center";
            layout_gravity='left|center';
          };
        };
      };
      {
        CardView,
        layout_width="fill",
        --layout_height="56dp",
        cardElevation="0dp",
        radius="8dp";
        layout_marginTop='0dp';
        layout_margin="16dp";
        Elevation="0dp";
        background=卡片;
        --  background=背景2,
        {--添加一个list布局，这个时候list是空的，还没有匹配数据
          --仅仅是在屏幕布局内开辟一块大空间作为list布局
          NoScrollListView;
          fastScrollEnabled=true;
          layout_width="fill";
          background=卡片,
          layout_height="fill";--高度需要更苦list多少进行计算，或者自己根据自己的不同写表达式
          --这里是分割线的意思
          --numColumns=2;--每排显示网格数
          id="应用操作list";
          --background="#ffffffff",
          DividerHeight=0;
        };
      };
      {
        CardView,
        layout_width="fill",
        --layout_height="56dp",
        cardElevation="0dp",
        radius="8dp";
        layout_marginTop='0dp';
        layout_margin="16dp";
        Elevation="0dp";
        background=卡片;
        --  background=背景2,
        {--添加一个list布局，这个时候list是空的，还没有匹配数据
          --仅仅是在屏幕布局内开辟一块大空间作为list布局
          NoScrollListView;
          fastScrollEnabled=true;
          layout_width="fill";
          background=卡片,
          layout_height="fill";--高度需要更苦list多少进行计算，或者自己根据自己的不同写表达式
          --这里是分割线的意思
          --numColumns=2;--每排显示网格数
          id="应用操作list2";
          --background="#ffffffff",
          DividerHeight=0;
        };
      };
    };
  };
};




activity.setContentView(loadlayout(应用操作))
Android="/sdcard/Android/data/com.androlua.w/cache/"
--图标=loadbitmap(图标)
--iv2.setImageBitmap(pkg.loadIcon(pm).getBitmap())
--[[  local dl=AlertDialog.Builder(activity)
  --.setTitle("应用操作")
  .setView(loadlayout(应用操作))
  .setNegativeButton("取消",nil)
  .show()
  dl.create()
  弹窗圆角(dl.getWindow(),0xffffffff)

  if 夜间模式=="打开" then
    DialogButtonFilter(dl,2,文字)
    dl.getWindow().setBackgroundDrawable(ColorDrawable(背景));
   else
    --设置对话框外的背景
    dl.getWindow().setDimAmount(0.5)
  end]]
--local 图标 = pm.getApplicationInfo(tostring(包名),0)
-- local 图标 = 图标.loadIcon(pm);
--iv2.setImageBitmap(loadbitmap(获取控件图片(view.Tag.iv).loadIcon(pm).getBitmap()))
tv.getPaint().setFakeBoldText(true)

import "android.view.animation.AlphaAnimation"

--设置动画的属性
透明动画=AlphaAnimation(0,1)
透明动画.setDuration(180)--设置动画时间
透明动画.setFillAfter(true)--设置动画后停留位置
透明动画.setRepeatCount(0)--设置无限循环
--绑定动画
--dddd.startAnimation(透明动画)

--一个小list模板已搭建好了，下面开始匹配数据

--创建一个空的列表为datas(列表就是可以存放多个数据的意思)
datas={}

--创建了三个有数据的列表
aic={"png/open_in_browser_black.png","png/delete_black.png","png/archive_black.png","png/share_black.png","png/lou.png","png/image_black.png","png/error_black.png"}
aw3={"打开应用","卸载应用","提取安装包","分享应用","应用信息","提取图标","弹出未响应对话框"}
mmp={"导出为xml","导出导入 添加 删改","导出为xml","当前为"}
--"当前为"..io.open("/data/data/"..activity.getPackageName().."/主页链接.xml"):read("*a")

--循环添加匹配有数据的列表到
--nj只是一个变量，你可以用其他变量代替
--在lua中#用来测长度，所以#aw,因为aw里面有3个数据，所以#aw=3
--就相当于  for  1,3   do
for nj=1,#aw3 do
  --给空的datas添加所有的数据
  --格式为  table.insert(空列表名称,{id=数据列表[nj]})
  table.insert(datas,{srct=aw3[nj],srcf=aic[nj],srcb=mmp[nj]})
end
--
--创建适配器，将datas里面的数据匹配给itemc小项目
yuxuan_adpqy=LuaAdapter(activity,datas,itemc)

--将小项目匹配给大list
应用操作list.Adapter=yuxuan_adpqy

应用操作list.setOnItemClickListener(AdapterView.OnItemClickListener{
  onItemClick=function(parent,v,pos,id)
    文本=v.Tag.srct.Text
    -- dl.dismiss()
    if 文本 == "分享应用" then
      文件路径="/storage/emulated/0/Asd box/apk/"..应用名称..".apk"
      LuaUtil.copyDir(安装包路径,"/storage/emulated/0/Mhedhf box/apk/"..应用名称..".apk")
      --  print("提取成功")
      Sharing(文件路径)
    end
    if 文本 == "提取安装包" then
      LuaUtil.copyDir(安装包路径,"/storage/emulated/0/Mhedhf box/apk/"..应用名称..".apk")
      print("提取成功")
    end
    if 文本 == "提取图标" then
      --  SavePicture2("/storage/emulated/0/Asd box/picture/"..应用名称..".png",获取控件图片(view.Tag.iv))
      LuaUtil.copyDir(Android..应用名称..".png","/storage/emulated/0/Mhedhf box/picture/"..应用名称..".png")
      print("提取成功")
      -- SavePicture("/storage/emulated/0/Asd box/picture/",图标)
    end
    if 文本 == "卸载应用" then
      import "android.net.Uri"
      import "android.content.Intent"
      uri = Uri.parse("package:"..包名)
      intent = Intent(Intent.ACTION_DELETE,uri)
      activity.startActivity(intent)
    end
    if 文本 == "打开应用" then
      packageName=包名
      import "android.content.Intent"
      import "android.content.pm.PackageManager"
      manager = activity.getPackageManager()
      open = manager.getLaunchIntentForPackage(packageName)
      this.startActivity(open)
    end
    if 文本 == "应用信息" then

      --普通对话框
      qweasd=AlertDialog.Builder(this)
      .setTitle("应用信息")
      .setMessage("应用名称:"..应用名称.."\n\n包名:"..包名.."\n\n版本名:"..版本号.."\n\n最后更新时间:"..最后更新时间.."\n\n内部版本号:"..内部版本号.."\n\n启动类:"..启动类.."\n\n安装包路径:"..安装包路径.."\n\n应用类型:"..应用类型)
      .setNegativeButton("取消",nil)
      .show()
      message=qweasd.findViewById(android.R.id.message)
      message.TextIsSelectable=true
    end
    if 文本 == "弹出未响应对话框" then

      --普通对话框
      qweasd=AlertDialog.Builder(this)
      -- .setTitle("应用信息")
      .setMessage(应用名称.." 未响应。\n\n要将其关闭吗?")
      .setPositiveButton("确定",{onClick=function(v)
        end})
      .setNegativeButton("等待",nil)
      .show()
      message=qweasd.findViewById(android.R.id.message)
      message.TextIsSelectable=true
    end
  end})

--一个小list模板已搭建好了，下面开始匹配数据

--创建一个空的列表为datas(列表就是可以存放多个数据的意思)
datas={}

--创建了三个有数据的列表
aic={"png/open_in_browser_black.png","png/delete_black.png","png/archive_black.png","png/share_black.png","png/lou.png","png/image_black.png"}
aw3={"打开应用","卸载应用","提取安装包","分享应用","应用信息","提取图标"}
mmp={"导出为xml","导出导入 添加 删改","导出为xml","当前为"}
--"当前为"..io.open("/data/data/"..activity.getPackageName().."/主页链接.xml"):read("*a")

--循环添加匹配有数据的列表到
--nj只是一个变量，你可以用其他变量代替
--在lua中#用来测长度，所以#aw,因为aw里面有3个数据，所以#aw=3
--就相当于  for  1,3   do
for nj=1,#aw3 do
  --给空的datas添加所有的数据
  --格式为  table.insert(空列表名称,{id=数据列表[nj]})
  table.insert(datas,{srct=aw3[nj],srcf=aic[nj],srcb=mmp[nj]})
end
--
--创建适配器，将datas里面的数据匹配给itemc小项目
yuxuan_adpqy=LuaAdapter(activity,datas,itemc)

--将小项目匹配给大list
--应用操作list.Adapter=yuxuan_adpqy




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
--[[function onStop()
  --print(c)
  --使用File类
  import "java.io.File"--导入File类
  File(Android..应用名称..".png").delete()
end]]

function onKeyDown(code,event)
  if string.find(tostring(event),"KEYCODE_BACK") ~= nil then
    --使用File类
    import "java.io.File"--导入File类
    File(Android..应用名称..".png").delete()
    activity.finish()
    return true
  end
end