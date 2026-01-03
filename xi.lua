require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
import "android.provider.Settings$Secure"
import "com.androlua.util.RootUtil"
import "android.widget.AdapterView"
import "android.widget.CardView"
import "android.graphics.drawable.GradientDrawable$Orientation"
import "android.widget.TextView"
import "android.graphics.ColorFilter"
import "android.os.StatFs"
import "com.androlua.LuaAdapter"
import "android.widget.LinearLayout"
import "android.widget.ListView"
import "android.os.Build"
import "android.os.Environment"
import "android.text.format.Formatter"
import "android.widget.NumberPicker$Formatter"
import "java.util.Formatter"
import "java.util.logging.Formatter"
import "android.widget.ImageView"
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

activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
--activity.ActionBar.hide()
--activity.setContentView(loadlayout(layout))
--标题
activity.setTitle('设备信息')
device_model = Build.MODEL
version_xtbb = Build.VERSION.RELEASE
version_cpxh = Build.PRODUCT
version_bbxx = Build.DISPLAY
version_cpmc = Build.PRODUCT
version_xtdz = Build.BRAND
version_sbcs = Build.DEVICE
version_kfdh = Build.VERSION.CODENAME
version_sdk = Build.VERSION.SDK
version_cpu = Build.CPU_ABI
version_yjlx = Build.HARDWARE
version_zjdz = Build.HOST
version_id = Build.ID
version_rom = Build.MANUFACTURER
import "android.provider.Settings$Secure"
android_id = Secure.getString(activity.getContentResolver(), Secure.ANDROID_ID)

packinfo=this.getPackageManager().getPackageInfo(this.getPackageName(),((32552732/2/2-8183)/10000-6-231)/9)
version=tostring(packinfo.versionName)
versioncode=tostring(packinfo.versionCode)
--判断是否获取Root
import "com.androlua.util.RootUtil"
local root = RootUtil()
if root.haveRoot()==true then
  pint=("已Root")
 else
  pint=("未Root")
end
import "java.io.File"
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
import "mods.tabfunc"--存储功能
--[[import "android.content.Context"
wifi = activity.Context.getSystemService(Context.WIFI_SERVICE)
WiFi状态=(wifi.getWifiState())
wifiManager=activity.Context.getSystemService(Context.WIFI_SERVICE);
wifiInfo=wifiManager.getConnectionInfo();
网络信号强度=(wifiInfo.getRssi())
wifiManager=activity.Context.getSystemService(Context.WIFI_SERVICE);
wifiInfo=wifiManager.getConnectionInfo();
Mac地址=(wifiInfo.getMacAddress())]]
itemc=
{
  LinearLayout;
  -- id="card1";
  layout_width="fill";
  -- backgroundColor="#FFFFFFFF";
  orientation="horizontal";
  {
    RelativeLayout;
    layout_width="fill";
    layout_height="10%h";
    layout_marginTop="-8dp";
    layout_marginLeft="-8dp";
    layout_marginRight="-8dp";
    layout_marginBottom="-8dp";
    style="?android:attr/borderlessButtonStyle";
    {
      TextView;
      -- text="设备型号";
      textSize="15sp";
      id="srct";
      textColor=文字;
      layout_marginLeft="12dp";
      layout_alignParentLeft=true;
      textIsSelectable=true;
      Typeface=字体("Product");
    };
    {
      TextView;
      --Text="";
      id="srcb";
      textSize="15sp";
      textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
      layout_marginRight="12dp";
      layout_marginTop="0.5%w";
      layout_alignParentRight=true;
      textIsSelectable=true;
      Typeface=字体("Product");
    };
  };
};


uuuu=
{
  LinearLayout;--线性布局
  Orientation='vertical';--布局方向
  layout_width='fill';--布局宽度
  layout_height='fill';--布局高度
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
  {--滚动布局下必须有线性竖直布局
    LinearLayout,
    orientation="vertical",
    layout_width="fill",
    layout_height="fill",
    background=背景2,
    {CardView;--卡片控件
      layout_width="fill";
      elevation="2dp";
      radius="0dp";--4dp
      id="vngggggg";
      --Background="#fffefefe";
      background=背景2,
      layout_margin="0dp";--10dp   
      layout_gravity="center";
      layout_height="fill";
      {--添加一个list布局，这个时候list是空的，还没有匹配数据
        --仅仅是在屏幕布局内开辟一块大空间作为list布局
        ListView;
        fastScrollEnabled=true;
        layout_width="fill";
        layout_height="fill";--高度需要更苦list多少进行计算，或者自己根据自己的不同写表达式
        --这里是分割线的意思
        dividerHeight="0";
        id="listlist";
        background=背景2,
        --background="#ff4285f4",
      };
    };
  };

};
activity.setContentView(loadlayout(uuuu))
--一个小list模板已搭建好了，下面开始匹配数据

--创建一个空的列表为datas(列表就是可以存放多个数据的意思)
datas={}

--创建了三个有数据的列表
aic={}
aw3={"手机型号","安卓版本","产品型号","版本显示","系统定制商","设备参数","开发代号","SDK版本号","CPU类型","硬件类型","主机地址","生产ID","ROM制造商","安卓ID","Root状态"}
mmp={device_model,version_xtbb,version_cpxh,version_bbxx,version_xtdz,version_sbcs,version_kfdh,version_sdk,version_cpu,version_yjlx,version_zjdz,version_id,version_rom,android_id,pint,WiFi状态,网络信号强度,Mac地址}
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
--Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

--将小项目匹配给大list
listlist.Adapter=yuxuan_adpqy
listlist.setOnItemClickListener(AdapterView.OnItemClickListener{
  onClick=function(parent,v,pos,id)
    --列表项目被长按
    qwe=v.Tag.srct.Text
    --先导入包
    import "android.content.*"
    activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(qwe)
    print("已复制")
  end})

if 夜间模式=="打开" then

 else
  import "com.nirenr.Color"
  import "android.graphics.Color"
  --menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
  Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

end