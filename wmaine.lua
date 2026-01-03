require"import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
activity.setTitle("应用管理")
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)

Android="/sdcard/Android/data/com.androlua.w/cache/"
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
  背景3=0xFF191919
  卡片="#FF212121"
  底栏="#FF191919"
  文字=0xFFffffff
  顶栏部件=0xFFffffff
  顶栏顶栏="#FF191919"
  文字123=0xFFffffff
  activity.setTheme(android.R.style.Theme_Material)
 else
  背景=0xFFFAFAFA
  背景2="#FFffffff"
  背景3=0xfff0f0f0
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
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
import "mods.tabfunc"--存储功能
--layout,别忘了添加
activity.setContentView(loadlayout"ppdhhv")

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
    --print("保存成功："..path)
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
itemc={
  LinearLayout,
  orientation="horizontal",
  layout_width="fill",
  layout_height='44dp';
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
layout=
{
  LinearLayout;
  layout_width="fill",
  -- layout_height='95dp';
  --onTouchListener=点击监听,--动画效果
  {
    CardView;
    --  layout_margin='16dp';
    --  layout_marginTop='3dp';
    layout_gravity='center';
    -- layout_marginLeft="0%w";
    Elevation='0';
    layout_width='fill';
    layout_height='90dp';
    radius='6dp';
    CardBackgroundColor=0x00000000;

    {
      LinearLayout;
      BackgroundColor=0x00000000;
      {
        LinearLayout;
        BackgroundColor=0x00000000;
        {
          LinearLayout;
          layout_width="1";
          layout_height="1";
          {
            ImageView;
            id="iv2";
            layout_width="128";
            layout_height="128";
            layout_gravity='center';
            -- layout_margin="4sp";
            --layout_margin="8sp";
            --src="1.png";
          };
        };
        {
          ImageView;
          id="iv";
          layout_width="42sp";
          layout_height="42sp";
          layout_gravity='center';
          layout_margin="4sp";
          --layout_margin="8sp";
          src="1.png";
        };
        {
          TextView;
          text="你好";
          layout_marginLeft="8sp";
          textSize="16sp";
          --layout_width="fill",
          --  layout_gravity='center';
          layout_gravity="center";
          id="tv";
          textColor=文字;
          Typeface=字体("Product2");
        };
        gravity="left|top";
        layout_gravity="left|top";
        orientation="horizontal";
      };
      {
        TextView;
        layout_marginLeft="12sp";
        id="tv1";
        gravity="left|center";
        layout_gravity='left|center';
        Typeface=字体("Product2");
        textSize="12sp";
        textColor="#ff777777";
        text="你好";
      };
      layout_width="-1";
      orientation="vertical";
      gravity="left|center";
      layout_gravity='left|center';
    };
  };
};
adp2=LuaAdapter(activity,layout)


import "android.content.pm.PackageManager"
pm = activity.getPackageManager();
applist=pm.getInstalledPackages(0);--获取本机所有安装程序信息table
应用名称列表={}
图标列表={}
包名列表={}
“app”列表={}
--循环操作
a=0
while a~=#applist do
  app=tostring(applist[a])--读取table
  包名=app:match(" (.-)}")--截取包名
  pkg=pm.getApplicationInfo(tostring(包名),0)
  uid=pkg.uid --获取程序uid
  pkg1=pm.getPackageInfo(tostring(包名),0);
  应用名称=pkg1.applicationInfo.loadLabel(activity.getPackageManager())--获取应用名称
  图标=pkg.loadIcon(pm); --获取程序图标
  --列表={图标,应用名称,包名,图标}
  table.insert(应用名称列表,应用名称)
  图标列表[应用名称]=图标
  包名列表[应用名称]=包名
  “app”列表[应用名称]=app
  --table.insert(图标列表,图标)
  --获取更多应用信息请参考手册
  adp2.add{iv=图标,tv=应用名称,tv1=包名,iv2=图标}--添加到列表
  a=a+1--uid
end
listview.Adapter=adp2--显示在列表
listview.fastScrollEnabled=true--设置是否显示快速滑块
listview.onItemClick=function(adp,view,pos,id)--(parent, v, pos,id)--列表点击事件
  应用名称=view.Tag.tv.text
  app=“app”列表[应用名称]
  包名=包名列表[应用名称]
  pkg=pm.getApplicationInfo(tostring(包名),0)
  uid=pkg.uid --获取程序uid
  pkg1=pm.getPackageInfo(tostring(包名),0);
  图标=pkg.loadIcon(pm); --获取程序图标
  SavePicture2(Android..应用名称..".png",获取控件图片(view.Tag.iv2))
  activity.newActivity("yingyongchakan",{app,包名,pkg,uid,pkg1,应用名称})
end

--菜单
function onCreateOptionsMenu(menu)
  --menu.add("保存")
  menu.add("统计")
end
function onOptionsItemSelected(item)
  -- print("你选择了:"..item.Title)
  if item.Title=="统计" then
    --普通对话框
    AlertDialog.Builder(this)
    .setTitle("统计")
    .setMessage("一共有"..#applist.."个应用")
    .setPositiveButton("确定",{onClick=function(v)
      end})
    .show()
  end

end








function GetAppInfo(包名)
  import "android.content.pm.PackageManager"
  local pm = activity.getPackageManager();
  local 图标 = pm.getApplicationInfo(tostring(包名),0)
  local 图标 = 图标.loadIcon(pm);
  local pkg = activity.getPackageManager().getPackageInfo(包名, 0);
  local 应用名称 = pkg.applicationInfo.loadLabel(activity.getPackageManager())
  local 版本号 = activity.getPackageManager().getPackageInfo(包名, 0).versionName
  local 最后更新时间 = activity.getPackageManager().getPackageInfo(包名, 0).lastUpdateTime
  local cal = Calendar.getInstance();
  cal.setTimeInMillis(最后更新时间);
  local 最后更新时间 = cal.getTime().toLocaleString()
  return 包名,版本号,最后更新时间,图标,应用名称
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
波纹(Sideslip搜素栏,0xFF7F7F7F)
波纹(menu,0xFF7F7F7F)
波纹(menu真的菜单,0xFF7F7F7F)
menu.onClick=function(v)
  --输入对话框（自定义布局对话框，带输入框的）
  InputLayout={
    LinearLayout;
    orientation="vertical";--重力属性
    Focusable=true,--可聚焦
    FocusableInTouchMode=true,--可聚焦在触摸模式下，可变色

    {
      EditText;--编辑框控件
      id="text";
      layout_width='86%w';--编辑框宽度
      layout_marginTop='8dp';--布局顶距
      layout_gravity="center",--重力属性
      Hint='搜索...';--设置编辑框为空时的提示文字
    };
  };

  AlertDialog.Builder(this)
  .setTitle("搜索")--设置标题
  .setView(loadlayout(InputLayout))--设置布局
  .setPositiveButton("确定",function(v)--设置积极按钮

    adp=LuaAdapter(activity,items)--创建适配器
    adp.clear()--清空适配器
    for k,v in ipairs(maxText) do --遍历
      if v:find(tostring(text.Text))then--如果表的一项的内容包含(find)就怎么怎么样
        adp.add{name=v}--添加一行
      end
    end
    list.setAdapter(adp)--设置适配器
  end)
  .setNegativeButton("取消",nil)--设置消极按钮
  --.show()--显示弹窗
  --控件可视
  搜素栏.setVisibility(View.VISIBLE)
  import "android.view.animation.*"
  --设置动画的属性
  透明动画=AlphaAnimation(0,1)
  透明动画.setDuration(120)--设置动画时间
  透明动画.setFillAfter(true)--设置动画后停留位置
  透明动画.setRepeatCount(0)--设置无限循环
  --绑定动画
  -- 搜素栏.startAnimation(透明动画)
end
--控件不可视
搜素栏.setVisibility(View.INVISIBLE)
Sideslip搜素栏.onClick=function()
  --控件不可视
  搜素栏.setVisibility(View.INVISIBLE)

  listview.Adapter=adp2--恢复之前的列表
  text搜素栏.Text=""
end

menu搜素栏.onClick=function()
  adp=LuaAdapter(activity,layout)--创建适配器
  adp.clear()--清空适配器
  for k,v in ipairs(应用名称列表) do --遍历
    if v:find(tostring(text搜素栏.Text))then--如果表的一项的内容包含(find)就怎么怎么样
      adp.add{tv=v,iv=图标列表[v],iv2=图标列表[v],tv1=包名列表[v]}--添加一行
    end
  end
  listview.setAdapter(adp)--设置适配器
end
import "com.nirenr.Color"
import "android.graphics.Color"
--menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
if 夜间模式=="打开" then

 else
  import "com.nirenr.Color"
  import "android.graphics.Color"
  menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
  Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
  menu1真的菜单.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

end
menu真的菜单.onClick=function()
  pop=PopupMenu(activity,menu2真的菜单)
  menu=pop.Menu
  menu.add("统计").onMenuItemClick=function(a)
   import "android.app.AlertDialog"
    --普通对话框
    AlertDialog.Builder(this)
    .setTitle("统计")
    .setMessage("一共有"..#applist.."个应用")
    .setPositiveButton("确定",{onClick=function(v)
      end})
    .show()
  end
  pop.show()--显示@音六站长～
  end