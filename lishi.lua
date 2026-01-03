require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
--import "layout"
function 复制文本(t)
  --先导入包
  import "android.content.*"
  activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(t)
  if t=="" then
   else
    print("已复制")
  end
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
  背景2="#FFFAFAFA"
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
end
import "java.io.File"
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
--activity.ActionBar.hide()
--activity.setContentView(loadlayout(layout))
--标题
activity.setTitle('历史上的今天')
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
import "mods.tabfunc"--存储功能
itemc=
{
  LinearLayout,
  orientation="horizontal",
  layout_width="fill",
  -- layout_height='56dp';
  --id="fpll",
  background=背景2,

  {
    CardView;
    layout_margin='16dp';
    --  layout_marginTop='3dp';
    layout_gravity='center';
    -- layout_marginLeft="0%w";
    Elevation='0';
    layout_width='fill';
    layout_height='wrap_content';
    radius='8dp';
    CardBackgroundColor=卡片;
    {
      LinearLayout;
      orientation="vertical";
      id='按钮';
      -- padding="16dp",
      layout_width='fill';
      {
        TextView;
        text="标题";
        id="标题";
        textSize="24sp";
        textColor=文字;
        Typeface=字体("Product2");
        paddingBottom="0",
        padding="16dp",
        -- textIsSelectable=true,
      };

      {
        CardView;
        layout_margin='10dp';
        --  layout_marginTop='3dp';
        layout_gravity='center';
        -- layout_marginLeft="0%w";
        Elevation='0';
        layout_width='fill';
        layout_height='wrap_content';
        radius='4dp';
        CardBackgroundColor=卡片;
        {
          ImageView;
          id="图片";
          layout_width="match_parent";
          scaleType="centerCrop";
        };
      };
      {
        TextView;
        text=内容wqwe;
        id="内容wqwe";
        textSize="16sp";
        textColor=文字;
        Typeface=字体("Product2");
        paddingTop="0dp",
        padding="16dp",
        -- textIsSelectable=true,
      };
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
          colorFilter=0xFFffffff;
          layout_width="25dp";
        };
      };


    };

  };
  {--滚动布局下必须有线性竖直布局
    LinearLayout,
    orientation="vertical",
    layout_width="fill",
    layout_height="fill",
    background=背景2,
    {
      CardView;--卡片控件
      layout_width="fill";
      elevation="2dp";
      radius="0dp";--4dp
      id="vngggggg";
      --Background="#fffefefe";
      CardBackgroundColor=深色;
      layout_margin="0dp";--10dp
      layout_gravity="center";
      layout_height="fill";
      background=背景2,
      {--添加一个list布局，这个时候list是空的，还没有匹配数据
        --仅仅是在屏幕布局内开辟一块大空间作为list布局
        GridView;
        fastScrollEnabled=true;
        layout_width="fill";
        background=背景2,
        layout_height="fill";--高度需要更苦list多少进行计算，或者自己根据自己的不同写表达式
        --这里是分割线的意思
        numColumns=1;--每排显示网格数
        id="list3";
        --background="#ff4285f4",
      };
    };
  };

};
activity.setContentView(loadlayout(uuuu))
--一个小list模板已搭建好了，下面开始匹配数据

--"当前为"..io.open("/data/data/"..activity.getPackageName().."/主页链接.xml"):read("*a")
--链接="https://api.jisuapi.com/todayhistory/query?appkey=669ae211c1468c30&month=1&day=2"
链接="https://lishishangdejintian.51240.com/"
月=tostring(os.date("%m"))
日=tostring(os.date("%d"))
--print(月..日)
--[=[Http.get(链接,function(c2,n2)--post
  --创建一个空的列表为datas(列表就是可以存放多个数据的意思)
  datas={}

  --创建了三个有数据的列表
  aic={}
  aw3={}
  mmpw={}
  --import "cjson"
  for t,c in n2:gmatch([[<li>(.-)</a>]]) do
    if t==[[<a href="//tel.51240.com/" target="_blank">固定电话查询]] then
     elseif t==[[<a href="//laohuangli.51240.com/" target="_blank">老黄历]] then
     elseif t==[[<a href="//qqjiazhi.51240.com/" target="_blank">QQ价值评估]] then
     elseif t==[[<a href="//weixingditu.51240.com/" target="_blank">卫星地图]] then
     elseif(t:find"货币汇率兑换") then
     elseif(t:find"在线闹钟") then
     elseif(t:find"IP地址查询") then
     elseif(t:find"在线翻译") then
     elseif(t:find"手机号码查询") then
     elseif(t:find"身份证查询") then
     else
      日期=t:match([[(.-)年]]).."年"
      编码=t:match([[href='/(.-)__]])
      t=t.."qwe"
      内容2=t:match([[target='_blank'>(.-)qwe]])
      --字符串替换
      内容2=string.gsub(内容2,"&nbsp;"," ")
      链接2m="https://lishishangdejintian.51240.com/"..编码.."__lishishangdejintianchaxun/"

      Http.get(链接2m,function(c,n)

        内容3=n:match([[<div class="neirong">(.-) </div>]])
      end)
      table.insert(aw3,日期.." "..内容2)
      table.insert(mmpw,链接2m)

      -- print(内容2)
    end
    --table.insert(aw3,t)
    -- print(t)
  end

  --循环添加匹配有数据的列表到
  --nj只是一个变量，你可以用其他变量代替
  --在lua中#用来测长度，所以#aw,因为aw里面有3个数据，所以#aw=3
  --就相当于  for  1,3   do
  for nj=1,#aw3 do
    --给空的datas添加所有的数据
    --格式为  table.insert(空列表名称,{id=数据列表[nj]})
    table.insert(datas,{标题=aw3[nj],内容wqwe=mmpw[nj],图片=aic[nj]})
  end
  --
  --创建适配器，将datas里面的数据匹配给itemc小项目
  yuxuan_adpqy=LuaAdapter(activity,datas,itemc)

  --将小项目匹配给大list
  list3.Adapter=yuxuan_adpqy
end)]=]

tab={}
Http.get("http://www.todayonhistory.com/index.php",nil,nil,nil,function(code,content)
  if code==200 then
    --创建适配器，将datas里面的数据匹配给itemc小项目
    yuxuan_adpqy=LuaAdapter(activity,datas,itemc)
    --     content=content:gmatch([[&nbsp;—&nbsp;●&nbsp;</i></span>(.-)li class="circler]])
    content=content:gmatch([[&nbsp;—&nbsp;●&nbsp;</i></span>(.-)<li class="]])
    for i in content do
      local time=i:match("<span>(.-)年")
      local title=i:match([[title="(.-)"]])
      local img=i:match([[original="(.-)"]])
      local url=i:match([[<a href="(.-)"]])
      tab[title]=url
      if img~=nil then
        if img:find("http://www.todayonhistory.com") then

          yuxuan_adpqy.add{标题=time,内容wqwe=title,图片=img}
          --  adp.add{k1=time,k2=img,k3=title}
         else
          yuxuan_adpqy.add{标题=time,内容wqwe=title,图片="http://www.todayonhistory.com"..img}
          -- adp.add{k1=time,k2="http://www.todayonhistory.com"..img,k3=title}
        end
       else
        --  table.insert(datas,{标题=time,内容wqwe=title,图片="h"})

        -- adp.add{k1=time,k3=title,k2="h"}
      end
    end


    --将小项目匹配给大list
    list3.Adapter=yuxuan_adpqy
    --  adp.notifyDataSetChanged()
   else
    print("网络未连接")
  end
end)

function 复制文本(t)
  --先导入包
  import "android.content.*"
  activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(t)
  if t=="" then
   else
    print("已复制")
  end
end

list3.setOnItemClickListener(AdapterView.OnItemClickListener{
  onItemClick=function(parent,v,pos,id)
    加载(tab[v.Tag.内容wqwe.Text])
  end,
})
--[[list3.setOnItemLongClickListener(AdapterView.OnItemLongClickListener{
  onItemLongClick=function(parent, v, pos,id)
    pop=PopupMenu(activity,v.Tag.按钮)
    menu=pop.Menu
    menu.add("保存图片").onMenuItemClick=function(a)
    end
    pop.show()--显示@音六站长～
  end})]]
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
menu.onClick=function()
  --悬浮按钮点击时执行的事件
  pop=PopupMenu(activity,menu2)
  menu=pop.Menu
  menu.add("切换日期").onMenuItemClick=function(a)
    print("不支持切换")
  end
  pop.show()--显示@音六站长～
end
activity.ActionBar.hide()
波纹(Sideslip,0xFF7F7F7F)
波纹(menu,0xFF7F7F7F)
if 夜间模式=="打开" then
 else
  import "com.nirenr.Color"
  import "android.graphics.Color"
  menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
  Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

end