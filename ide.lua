
itemc={
  LinearLayout,
  orientation="horizontal",
  layout_width="fill",
  -- layout_height='44dp';
  --id="fpll",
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
      textColor=0xff2c2c2c,
      gravity="left|bottom",
      textSize="15sp",
    };
    {
      TextView;
      id="srcb";
      -- layout_height="40dp";
      layout_width="fill";
      Typeface=字体("Product2");
      textColor="#808080",
      gravity="left",
      layout_marginTop="6dp";
      textSize="12.5sp",
    };

  };

}
uuuu=
{
  LinearLayout;--线性布局
  Orientation='vertical';--布局方向
  layout_width='fill';--布局宽度
  layout_height='fill';--布局高度
  id='Lua代码调试背景LinearLayout';
  background=背景3,
            {
      LinearLayout;--线性布局
      id='标题栏承载器';
      layout_width='fill';--布局宽度
      Orientation='vertical';--布局方向
    };
  {--滚动布局下必须有线性竖直布局
    FrameLayout,
    --  orientation="vertical",
    layout_width="fill",
    layout_height="fill",
    {
      LuaEditor;
      text=[[--运行代码
require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
activity.setTitle('运行代码')
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
]];
      id="ler";
      --给lua编辑框设置文字颜色
      --[[用 lua解密工具 提取自 @Ayaka_Ago 的 快乐程序
      StringColor=文字;--字符串色
      KeywordColor=文字;--保留关键字色
      UserwordColor=文字;--用户词色
      BasewordColor=文字;--基本词色
      CommentColor=文字;--注释色]]
      --HighlightColor=文字;--选中文字背景色 暂时不可用
      --background="#FFF0F0F0";
      -- Typeface=字体("Product2");
    };
    {
      CardView,
      layout_width="fill",
      --layout_height="56dp",
      --cardElevation="0dp",
      radius="5dp";
      -- layout_marginTop='0dp';
      layout_margin="16dp";
      Elevation="0dp";
      id="代码错误提示CardView",
      CardBackgroundColor="0x85000000";
      {
        TextView,
        id="代码错误提示",
        textColor="0xffffffff",
        Typeface=字体("Product");
        textSize="16dp",
        text="代码有误:",
        padding="16dp",
        textIsSelectable=true,
      },
    };
  };

};
st=(loadlayout(uuuu))
标题栏承载器.addView(loadlayout(获取标题栏("Lua代码调试",Lua代码调试背景LinearLayout,返回数据,true)))--添加控件
添加页面到主页(st)--添加控件
--分类查看工具背景外=分类查看工具背景外
返间内容=...
 if 返间内容==null then
 else
 --ler.text=返间内容
 end
--一个小list模板已搭建好了，下面开始匹配数据
function ChoiceFile(StartPath,callback)
  --创建ListView作为文件列表
  lv=ListView(activity).setFastScrollEnabled(true)
  --创建路径标签
  cp=TextView(activity)
  lay=LinearLayout(activity).setOrientation(1).addView(cp).addView(lv)
  ChoiceFile_dialog=AlertDialog.Builder(activity)--创建对话框
  .setTitle("选择文件")
  .setView(lay)
  --.setNeutralButton("输入路径",nil)--设置中立按钮
  .setNegativeButton("取消",nil)--设置否认按钮
  .setNeutralButton("默认",{onClick=function(v)
      luapath="/sdcard/Asd box/运行代码.lua"
      标题.text="Lua代码调试"
      ler.text=io.open(luapath):read("*a")

    end})
  .show()

  adp=ArrayAdapter(activity,android.R.layout.simple_list_item_1)
  lv.setAdapter(adp)
  function SetItem(path)
    path=tostring(path)
    adp.clear()--清空适配器
    cp.Text=tostring(path)--设置当前路径
    if path~="/" then--不是根目录则加上../
      adp.add("../")
    end
    ls=File(path).listFiles()
    if ls~=nil then
      ls=luajava.astable(File(path).listFiles()) --全局文件列表变量
      table.sort(ls,function(a,b)
        return (a.isDirectory()~=b.isDirectory() and a.isDirectory()) or ((a.isDirectory()==b.isDirectory()) and a.Name<b.Name)
      end)
     else
      ls={}
    end
    for index,c in ipairs(ls) do
      if c.isDirectory() then--如果是文件夹则
        adp.add(c.Name.."/")
       else--如果是文件则
        adp.add(c.Name)
      end
    end
  end
  lv.onItemClick=function(l,v,p,s)--列表点击事件
    项目=tostring(v.Text)
    if tostring(cp.Text)=="/" then
      路径=ls[p+1]
     else
      路径=ls[p]
    end

    if 项目=="../" then
      SetItem(File(cp.Text).getParentFile())
     elseif 路径.isDirectory() then
      SetItem(路径)
     elseif 路径.isFile() then
      callback(tostring(路径))
      ChoiceFile_dialog.hide()
    end

  end

  SetItem(StartPath)
end
添加按钮(Sideslip右,menu左,"运行代码2","png/play_arrow_black.png")
运行代码2.onClick=function(v)
  --activity.newActivity(luapath)
  local src = ler.getText()
  src = src.toString()
  if luapath:find("%.aly$") then
    src = "return " .. src
  end
  local _, data = loadstring(src)

  if data then
    local _, _, line, data = data:find(".(%d+).(.+)")
    ler.gotoLine(tonumber(line))
    import "android.app.AlertDialog"
    --普通对话框
    qweasd=AlertDialog.Builder(this)
    .setTitle("代码有误")
    .setMessage(tostring(line .. ":" .. data))
    --.setNeutralButton("中立",nil)
    .setNegativeButton("确定",nil)
    .show()
    message=qweasd.findViewById(android.R.id.message)
    message.TextIsSelectable=true
    -- Toast.makeText(activity, line .. ":" .. data, Toast.LENGTH_SHORT ).show()
    return true
   elseif b then
   else
    activity.newActivity(luapath)
  end
end
Sideslip.onClick=function(v)
  ChoiceFile("/sdcard/",function(c)
    luapath=c
    标题.text=c
    ler.text=io.open(c):read("*a")

  end)
  --相当于FusionAPP的退出页面与退出程序
end

menu.onClick=function()
  --悬浮按钮点击时执行的事件
  pop=PopupMenu(activity,menu5)
  menu=pop.Menu
  menu.add("追加").onMenuItemClick=function(a)
    ler.paste()
  end
  menu.add("搜索").onMenuItemClick=function(a)
    ler.search()
  end
  menu.add("追加").onMenuItemClick=function(a)
    ler.paste()
  end
  menu.add("对齐").onMenuItemClick=function(a)
    ler.format()
  end
  menu.add("撤销").onMenuItemClick=function(a)
    ler.undo()
  end
  menu.add("重做").onMenuItemClick=function(a)
    ler.redo()
  end
  menu.add("跳转").onMenuItemClick=function(a)
    ler.gotoLine()
  end
  menu.add("保存").onMenuItemClick=function(a)
    写入文件(luapath,ler.text)
  end
  pop.show()--显示@音六站长～
end

luapath="/sdcard/Asd box/运行代码.lua"
function 保存内容()
  task(800,function()
      写入文件(luapath,ler.text)   
    保存内容()
  end)
end
保存内容()
--控件不可视
代码错误提示CardView.setVisibility(View.INVISIBLE)
--ler.setKeywordColor("0xffffffff")
--ler.setEdtPreviewTextSize(1)
--设置的图片也可以输入路径
Sideslip图标.setImageBitmap(loadbitmap("png/folder_open_black.png"))