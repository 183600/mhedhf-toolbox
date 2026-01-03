require "import"
import "android.widget.*"
import "android.view.*"
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
activity.ActionBar.hide()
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
  文字123="#9fffffff"
 else
  背景=0xFFFAFAFA
  背景2="#FFFAFAFA"
  卡片="#FFF0F0F0"
  底栏="#FFffffff"
  文字=0xff2c2c2c
  文字123=io.open("/data/data/"..activity.getPackageName().."/主页小标题颜色.xml"):read("*a")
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
function 波纹(id,颜色)
  import "android.content.res.ColorStateList"local attrsArray = {android.R.attr.selectableItemBackgroundBorderless}
  local typedArray =activity.obtainStyledAttributes(attrsArray)
  ripple=typedArray.getResourceId(0,0)
  Pretend=activity.Resources.getDrawable(ripple)
  Pretend.setColor(ColorStateList(int[0].class{int{}},int{颜色}))
  id.setBackground(Pretend.setColor(ColorStateList(int[0].class{int{}},int{颜色})))
end
w=activity.width
h=activity.height
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
import "mods.tabfunc"--存储功能
sosuo=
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
      background="#00000000";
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
          colorFilter=0xFFffffff;
          id="Sideslip1";
          layout_width="25dp";
        };
      };
      {
        LinearLayout;
        layout_height="fill";
        layout_weight="1";
        orientation="horizontal";
        {
          EditText;--编辑框控件
          text="";
          textColor=顶栏部件;
          Hint='垃圾名称';--设置编辑框为空时的提示文字
          --  textColor=0xFF33A7AA;
          textColor=顶栏部件;
          hintTextColor=文字123;
          layout_weight="1";
          layout_gravity="center";
          singleLine=true;--设置单行输入
          textSize="18sp";
          background="#00000000";
          Typeface=字体("Product");
          id="EditText";
        };
      };

      {
        LinearLayout;
        gravity="center";
        layout_width="0dp";
        layout_height="0dp";
        id="menu2";
      };

    };

    {
      LinearLayout;
      elevation="6dp";
      layout_height="0dp";
      layout_width="36%w";
      layout_gravity="center";
      layout_marginTop="-0dp";
      {
        LinearLayout;
        id="huat";
        layout_height="0%h";
        layout_width="18%w";
        background="#FF018577";
      };

    };
    {
      Button;
      layout_width="fill";
      layout_marginTop="0%w";
      layout_height="0";
      layout_gravity="center_horizontal";
      backgroundColor="#FFDCDCDC";
      style="?android:attr/borderlessButtonStyle";
    };
  };
  {--滚动布局下必须有线性竖直布局
    LinearLayout,
    orientation="vertical",
    layout_width="fill",
    layout_height="fill",
    background=背景2,
    --id="swipeRefreshLayout";
    {
      CardView;--卡片控件
      layout_width="fill";
      elevation="4dp";
      radius="0dp";--4dp
      id="vngggggg";
      --Background="#fffefefe";
      background=背景2,
      layout_margin="0dp";--10dp
      layout_gravity="center";
      layout_height="fill";
                  {--滚动布局下必须有线性竖直布局
          LinearLayout,
          orientation="vertical",
          gravity="center";
          layout_width="fill",
          layout_height="fill",
          id="收藏2";
                  {
            ImageView;
            src="png/web_512x512.png";
            layout_height="111dp";            
            --padding="10dp";
            layout_width="111dp";
            layout_margin="0dp";
            ColorFilter=0xff8b8b8b;--给图标上色
            --找不到图标的老铁可以去酷安了解一下IconsLua+
            layout_gravity="center",
          };
             {
            TextView;
            text="未找到结果";
            id="tittled";
            textColor=0xff8b8b8b;--给图标上色
            textSize="22dp";
          };
        };
      {--添加一个list布局，这个时候list是空的，还没有匹配数据
        --仅仅是在屏幕布局内开辟一块大空间作为list布局
        ListView;
        fastScrollEnabled=true;
        layout_width="fill";
        layout_height="fill";--高度需要更苦list多少进行计算，或者自己根据自己的不同写表达式
        --这里是分割线的意思
        dividerHeight="0";
        id="list";
        background=背景2,
        --background="#ff4285f4",
      };
    };
  };
};
activity.setContentView(loadlayout(sosuo))
itemc={
  LinearLayout,
  orientation="horizontal",
  layout_width="fill",
  layout_height='56dp';
  --id="fpll",
  {
    CardView;
    layout_margin='16dp';
    --  layout_marginTop='3dp';
    layout_gravity='center';
    -- layout_marginLeft="4%w";
    Elevation='0';
    layout_width='fill';
    layout_height='44dp';
    radius='8dp';
   background=卡片;
    id='按钮';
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
        };
      };
    };


  },
}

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
--activity.ActionBar.hide()
波纹(Sideslip,0xFF7F7F7F)
--波纹(menu,0xFF7F7F7F)

import "com.nirenr.Color"
import "android.graphics.Color"
--menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
--Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

--创建一个空的列表为datas(列表就是可以存放多个数据的意思)
datas={}

--创建了三个有数据的列表
aic={}
aw3={}
mmp={}
--"当前为"..io.open("/data/data/"..activity.getPackageName().."/主页链接.xml"):read("*a")

--循环添加匹配有数据的列表到--nj只是一个变量，你可以用其他变量代替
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
list.Adapter=yuxuan_adpqy

--程序启动事件
import "java.awt.event.*"
EditText.addTextChangedListener{
  onTextChanged=function(s)

    --创建一个空的列表为datas(列表就是可以存放多个数据的意思)
    datas={}

    --创建了三个有数据的列表
    aic={}
    aw3={}
    mmp={}
    if not(EditText.text=="") then
      搜索内容=EditText.text

      Http.get("https://www.metalgearjoe.cn/mn/search?search="..搜索内容,nil,"UTF-8",nil,function(code,content,cookie,header)
        content=content:match([[<div id="searchOverlay">
	<div id="results">(.-)</div>
</div>]])
        if content:find"noResults" then
                  --控件不可视
list.setVisibility(View.INVISIBLE)
        --  table.insert(aw3,[[没有找到您要的结果，我们在努力添加]])

          --循环添加匹配有数据的列表到--nj只是一个变量，你可以用其他变量代替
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
          list.Adapter=yuxuan_adpqy
         else
          for t,c in content:gmatch(">(.-)</div>") do

            t=string.gsub(t,"&nbsp;"," ")
            --取字符串右边
            t=t:match([[
            (.+)]])
            table.insert(aw3,t)
            -- table.insert(mmp,t:match(" [(.+)]"))

          end
            --循环添加匹配有数据的列表到--nj只是一个变量，你可以用其他变量代替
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
list.setVisibility(View.VISIBLE)
            --将小项目匹配给大list
            list.Adapter=yuxuan_adpqy
        end
      end)

    end
  end
}
--[[list.onItemLongClick=function(parent,v,pos,id)
  print("已复制")
  --列表项目被长按
     -- qwe=v.Tag.srcb.Text
    --先导入包
import "android.content.*"
activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(qwe)
    
  end]]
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
--activity.ActionBar.hide()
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