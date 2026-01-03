require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
扫描路径=...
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
activity.setTitle('空文件清理')
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
import "mods.tabfunc"--存储功能
itemc={
  LinearLayout,
  orientation="horizontal",
  layout_width="fill",
  -- layout_height='44dp';
  --id="fpll",
  background=背景2;
  {
    ImageView;
    -- src=图标;
    layout_width='0dp';
    layout_height='56dp';
    layout_gravity='left|center';
    layout_margin='0dp';
    layout_marginLeft='0dp';
    id='菜cd单';
    ColorFilter=0xff2c2c2c;--设置图片着色
    onClick=function()
    end
  };
  {
    LinearLayout;
    layout_width="fill";
    layout_height="52dp";
    orientation="vertical";
    layout_marginLeft="14dp";
    {
      TextView;
      id="srct";
      -- layout_height="40dp";
      layout_width="fill";
      Typeface=字体("Product2");
      textColor=文字,
      gravity="left|bottom",
      textSize="15sp",
      textIsSelectable=true,
    };
    {
      TextView;
      id="srcb";
      -- layout_height="40dp";
      layout_width="fill";
      Typeface=字体("Product2");
      textColor=文字123,
      gravity="left",
      layout_marginTop="6dp";
      textSize="12.5sp",
      textIsSelectable=true,
    };

  };

}
uuuu=
{
  FrameLayout,
  layout_width='fill';--布局宽度
  layout_height='fill';--布局高度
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

      {
        CardView;--卡片控件
        layout_width="fill";
        elevation="2dp";
        radius="0dp";--4dp
        id="vngggggg";
        --Background="#fffefefe";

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
          id="list3";
        };
      };
    };
  };
  {
    CardView;
    --    layout_width="120dp";
    layout_height="44dp";
    radius="22dp";
    background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
    layout_margin="40dp";
    layout_marginTop='0dp';
    Elevation="4dp";
    layout_gravity="center|bottom";
    {
      LinearLayout;
      layout_width="fill";
      layout_height="fill";
      orientation="horizontal";
      id="generate";
      {
        ImageView;
        layout_margin="8dp";
        layout_marginLeft="12dp";
        layout_width="27dp";
        ColorFilter=0xffffffff;--给图标上色
        layout_gravity="center";
        --layougravity="center";
        src="png/delete_black.png";
        layout_height="27dp";
      };
      {
        TextView;
        textSize="16sp";
        --   paddingRight="16dp";
        layout_margin="10dp";
        Typeface=字体("Product");
        --paddingTop="8dp";
        layout_marginLeft="12dp";
        gravity="center";
        Text="扫描中...";
        id="扫描中";
        textColor=0xffffffff;
        layout_gravity="center";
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
aw3={}
mmp={}
function 取文件名(path)
  return path:match(".+/(.+)$")
end

function find(catalog,name)
  --h("ok")
  local n=0
  local l=0
  local t=os.clock()
  local ret={}
  require "import"
  import "java.io.File"
  import "java.lang.String"

  --圆形旋转样式
  dialog5= ProgressDialog(this)
  dialog5.setProgressStyle(ProgressDialog.STYLE_SPINNER)
  --dialog5.setTitle("Loading...")
  --设置进度条的形式为圆形转动的进度条
  dialog5.setMessage("正在扫描中")
  dialog5.setCancelable(true)--设置是否可以通过点击Back键取消
  dialog5.setCanceledOnTouchOutside(false)--设置在点击Dialog外是否取消Dialog进度条
  dialog5.setOnCancelListener{
    onCancel=function(l)

    end}
  --取消对话框监听事件
  dialog5.show()

  function FindFile(catalog,name)
  
    local name=tostring(name)
    local ls=catalog.listFiles() or File{}
    for 次数=0,#ls-1 do
      --local 目录=tostring(ls[次数])
      local f=ls[次数]
      if f.isDirectory() then--如果是文件夹则继续匹配
        FindFile(f,name)
       else--如果是文件则
        n=n+1
        if n%1000==0 then
          --print(n,os.clock()-t)
        end
        路径=""..tostring(f)
        路径=tostring(路径)
       -- collectgarbage("count")
        --判断是否是空文件
        if File(路径).length()==0 then
          if 取文件名(路径.."")==".nomedia" then
           else
            --  print(路径)
            table.insert(aw3,取文件名(路径..""))
            table.insert(mmp,路径.."")
            l=l+1
          end
        end
      end
      luajava.clear(f)
    end
  end
  FindFile(catalog,name)
   
  --扫描中.Text="共扫描了"..tostring(n).."个文件，其中有"..tostring(n).."文件是空文件。"
  扫描中.Text="删除"..tostring(l).."个空文件"
  dialog5.hide()
  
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
list3.Adapter=yuxuan_adpqy

end

import "java.io.File"

catalog=File(扫描路径)
name=""
--thread(find,catalog,name)
find(catalog,name)

--"当前为"..io.open("/data/data/"..activity.getPackageName().."/主页链接.xml"):read("*a")

x=false
activity.ActionBar.setDisplayHomeAsUpEnabled(true)--true打开,false关闭
onOptionsItemSelected=function()--点击事件
  activity.finish()--关闭当前窗口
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
generate.onClick=function(v)
  for k,v in ipairs(mmp) do --遍历
    os.remove(v)
  end
  print("删除成功")
end
activity.ActionBar.hide()
波纹(Sideslip,0xFF7F7F7F)
波纹(generate,0xFF7F7F7F)

import "com.nirenr.Color"
import "android.graphics.Color"
if 夜间模式=="打开" then

 else
  import "com.nirenr.Color"
  import "android.graphics.Color"
  --menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
  Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

end