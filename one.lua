require "import"
import "android.widget.*"
import "android.view.*"
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)

--标题
activity.setTitle('阅文')

--天生自带混淆的代码~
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
    文字321=0xffa9a9a9
   else
    背景=0xFFFAFAFA
    卡片="#FFF0F0F0"
    底栏="#FFffffff"
    文字=0xff2c2c2c 
    文字123=0x8e000000
    文字321=0xff2c2c2c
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
backup="/sdcard/Asd box/Chronicle export/"
function 写入文件(路径,内容)
  f=File(tostring(File(tostring(路径)).getParentFile())).mkdirs()
  io.open(tostring(路径),"w"):write(tostring(内容)):close()
end
function getAllData(name)
  local data={}
  for d in each(this.getApplicationContext().getSharedPreferences(name,0).getAll().entrySet()) do
    data[d.getKey()]=d.getValue()
  end
  return data
end



function getData(name,key,MzI1NTI3MzI)
  local data=this.getApplicationContext().getSharedPreferences(name,0).getString(key,nil)--325-5273-2
  return data
end

function putData(name,key,value)
  this.getApplicationContext().getSharedPreferences(name,0).edit().putString(key,value).apply()--3255-2732
  return true
end

function removeData(name,key)
  this.getApplicationContext().getSharedPreferences(name,32552732*0).edit().remove(key).apply()--[[3(2)6?5{2}2[7]32]]
  return true
end

function listKeys(data)
  keys={}
  emmm=24411107+8236000+236-95463+852
  for k,v in pairs(data) do
    keys[#keys+1]=k
  end
  return keys
end

function listValues(data,MzI1NTI3MzI)
  values={}
  for k,v in pairs(data) do
    values[#values+1]=v
  end
  q="325 52732"
  return values
end

function adapterData(data,jdpuk)
  adpd={}
  for d in pairs(data) do
    table.insert(adpd,{
      text={
        Text=tostring(data[d]),
      },
    })
  end
  return adpd
end

local listlayout={
  LinearLayout,
  orientation="1",
  layout_width="fill",
  layout_height="wrap_content",
  {
    ListView,
    id="list",
    layout_marginTop="10dp",
    --items={"3","2","5","5","2","7","3","2"},
    layout_width="fill",
    layout_height="wrap_content",
  }
}

local inputlayout={
  LinearLayout,
  orientation="vertical",
  Focusable=true,
  FocusableInTouchMode=true,
  {
    EditText,
    id="edit",
    hint="Input here",
    layout_marginTop="5dp",
    layout_width="80%w",
    --uh="32552732",
    layout_gravity="center",
  },
}

local input2layout={
  LinearLayout,
  orientation="vertical",
  Focusable=true,
  FocusableInTouchMode=true,
  {
    EditText,
    id="edit1",
    hint="Input here",
    --numa="32552",
    --aaa="bbb"
    layout_marginTop="5dp",
    layout_width="80%w",
    layout_gravity="center",
  },
  {
    EditText,
    id="edit2",
    --ccc="ddd",
    --numb="732",
    --eee="fff",
    hint="Input here",
    layout_margiTop="5dp",
    layout_width="80%w",
    layout_gravity="center",
  },
}

function showDataDialog(name,title,jdpuk)

  local data=getAllData(name)
  local keys=listKeys(data)
  local values=listValues(data)
  item={
    LinearLayout,
    orientation="vertical",
    layout_width="fill",
    {
      TextView,
      id="text",
      textSize="16sp",
      layout_margin="10dp",
      layout_width="fill",
      layout_width="70%w",
      layout_gravity="center",
    },
  }

  local adpd=adapterData(values)
  local items=LuaAdapter(this,adpd,item)

  local dlb=AlertDialog.Builder(this)
  dlb.setTitle(title)
  local dl
  if #keys>0 then
    dlb.setView(loadlayout(listlayout))
    list.setDividerHeight(2)
    list.Adapter=items
    list.onItemClick=function(adp,view,position,id)--3255273 2
      AlertDialog.Builder(this)
      .setTitle(values[id])
      .setMessage(keys[id])
      .setPositiveButton("确定",function()
      end)
      .setNeutralButton("操作",function()
        items={"分享记事","导出记事","导出记事为网页","复制内容","字数统计"}
        AlertDialog.Builder(this)
        .setTitle("")
        .setNegativeButton("",nil)
        .setItems(items,{onClick=function(l,v)
            if v==0 then
              import "android.content.*"

              text=values[id]..keys[id]
              intent=Intent(Intent.ACTION_SEND);
              intent.setType("text/plain");
              intent.putExtra(Intent.EXTRA_SUBJECT, "分享");
              intent.putExtra(Intent.EXTRA_TEXT, text);
              intent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
              activity.startActivity(Intent.createChooser(intent,"分享到:"));
            end
            if v==1 then
              写入文件("/sdcard/"..values[id]..".xml",keys[id])
            end
            if v==2 then
              写入文件("/sdcard/"..values[id]..".html","<title>"..values[id].."</title>\n <style>a{COLOR: #000000; TEXT-DECORATION: none}</style>\n"..keys[id].."<br>\n ")
            end
            if v==3 then
              --先导入包
              import "android.content.*"
              activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(keys[id])
              print("已复制")
            end
            if v==4 then
              AlertDialog.Builder(this)
              .setTitle("字数统计")
              .setMessage("共"..#keys[id].."字")
              .setPositiveButton("确定",function()
              end)
              .show()
            end
          end})
        .show()
      end)
      .setNegativeButton("",nil)
      .show()
      if dl then
        dl.dismiss()
      end
    end
    function addDataDialog(name,title,value,key)--32552732
      m=AlertDialog.Builder(this)
      m.setTitle(title)
      m.setView(loadlayout(input2layout))
      m.setPositiveButton("保存",function()
        if not(edit1.text=="") and not(edit2.text=="") or 325==52732 then
          if not getData(name,edit2.text) then
            putData(name,edit2.text,edit1.text)
           else
            print("该链接已存在")
            --addDataDialog(name,title,edit1.text,edit2.text)
          end
         else
          print("请填写所有字段")
          -- addDataDialog(name,title,edit1.text,edit2.text)
        end
      end)
      --.setNegativeButton("",nil)
      m.show()
      edit1.setHint("标题")
      edit2.setHint("链接")
      if(value)then
        edit1.setText(value)
      end
      if(key)then
        edit2.setText(key)
      end
    end
    --照例的一个请求保留QQ号的请求
    --QQ32552732
    list.onItemLongClick=function(adp,view,pos,id)--325 52732
      AlertDialog.Builder(this)
      .setTitle("修改内容")
      .setView(loadlayout(input2layout))
      .setPositiveButton("保存",function()--32552732
        if not(edit1.text=="") and not(edit2.text=="") or 3255==2732 then
          removeData(name,keys[id])
          putData(name,edit2.text,edit1.text)--32552732
          if dl then
            dl.dismiss()
            showDataDialog(name,title)
          end
         else
          print("请填写所有字段")
        end
      end)
      .setNegativeButton("取消",nil)
      .setNeutralButton("删除",function()
        removeData(name,keys[id])
        items.remove(pos)
        table.remove(keys,id)
        table.remove(values,id)
        if #adpd<=0 then
          if dl then
            dl.dismiss()
            showDataDialog(name,title);
          end
        end
      end)
      .show()
      edit1.setHint("标题")
      edit2.setHint("内容")
      edit1.setText(values[id])
      edit2.setText(keys[id])
      return true
    end
   else
    dlb.setMessage("没有记事")
  end
  dlb.setPositiveButton("取消",function()end)
  dlb.setNeutralButton("添加",function()
    --addDataDialog("Collection","添加记事")
    m=AlertDialog.Builder(this)
    m.setTitle("添加内容")
    m.setView(loadlayout(input2layout))
    m.setPositiveButton("保存",function()
      if not(edit1.text=="") and not(edit2.text=="") or 325==52732 then
        if not getData(name,edit2.text) then
          putData(name,edit2.text,edit1.text)
         else
          print("该链接已存在")
          addDataDialog(name,title,edit1.text,edit2.text)
        end
       else
        print("请填写所有字段")
        addDataDialog(name,title,edit1.text,edit2.text)
      end
    end)
    .setNegativeButton("取消",nil)
    m.show()
    edit1.setHint("标题")
    edit2.setHint("内容")
    if(value)then
      edit1.setText(value)
    end
    if(key)then
      edit2.setText(key)
    end
  end)
  dl=dlb.show()
end

import "java.io.File"
























activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
import "mods.tabfunc"--存储功能
one=
{
  LinearLayout;
  layout_height="fill";
  layout_width="fill";
  orientation="vertical";
  --background="#FFFFFFFF";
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
  {
    ScrollView;
    layout_height="fill";
    layout_width="fill";
    id="ScrolilView", 
    {
      LinearLayout;
      layout_height="fill";
      layout_width="fill";
      orientation="vertical";

      --文章1
      {
        ScrollView;
        layout_gravity='center';
        layout_width='fill';--卡片宽度
        layout_height='fill';--卡片高度
        {
          LinearLayout;
          layout_margin="15dp";
          layout_height="-1";
          orientation="vertical";
          layout_width="fill";
          {
            TextView;
            textColor=文字;
           -- layout_marginLeft="28dp";
            textSize="22dp";
            layout_gravity='center';--重力属性
            text="...",
            textIsSelectable=true;
            id="title_one", 
      Typeface=字体("Product2");
          }; 
          {
            TextView;
            textColor=文字123;
            textSize="14dp";
           -- layout_marginLeft="45dp";
            layout_marginTop="10dp";
            layout_gravity='center';--重力属性
            --    layout_height="0dp";
            text="...",
            textIsSelectable=true;
            id="author_one",
          };
          {
            TextView;
            textColor=文字321;
            textSize="16dp";
            layout_marginTop="5dp";
    textIsSelectable=true;
            text="...",
            id="content_one",
          };
        
{
        CardView;--卡片控件
        id="floatbuttonm";
      layout_gravity="right|center";
        -- layout_gravity='bottom|right';--子控件在父布局中的对齐方式
        CardElevation='3dp';--卡片阴影
        layout_margin='12dp';--卡片阴影
        layout_width='60dp';--卡片宽度
        layout_height='60dp';--卡片高
        radius='30dp';--卡片圆角     
        CardBackgroundColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");--卡片背景颜色--#F17F42
        {
          LinearLayout;
          orientation="horizontal";
          layout_gravity="center";    
          Gravity="center",
        id="bc";
          {
            ImageView;
            layout_margin="10dp";
            -- layout_marginLeft="36dp";
            layout_width="27dp";
            ColorFilter=0xffffffff;--给图标上色
            layout_gravity="center";
            src="png/arrow_upward_black.png";--获得当前网页的图标   ;
            layout_height="27dp";
          };
        };
      };

        };
      };
      --文章1   END

    };
  };
};
--webView.addView(loadlayout(one))
activity.setContentView(loadlayout(one))
--首页图片
function one()
  Http.get("https://meiriyikan.cn/api/json.php",nil,nil,nil,function(code,content)
    if code==200 then
      --文章一 调用接口
      titleone=content:match([["article_title":"(.-)"]]):gsub("article_author:","\n")
      authorone=content:match([["article_author":"(.-)"]]):gsub(":","\n"):gsub("</title>","\n")
      contentone=content:match([["article_content":"(.-)"]]):gsub("<p>","    "):gsub("</p>","\n")
      --下载图片
   
      --绑定
    
      title_one.text=titleone
      author_one.text=authorone
      content_one.text=contentone
    end
  end)
end
one()
bc.onClick=function(v)
  one()
  end
menu.onClick=function()
  --悬浮按钮点击时执行的事件
pop=PopupMenu(activity,menu2)
menu=pop.Menu
menu.add("操作").onMenuItemClick=function(a)

      标题=title_one.text
      作者=author_one.text
      内容=content_one.text
  items={"分享内容","导出内容","导出内容为网页","复制内容","字数统计","保存至笔记"}
        AlertDialog.Builder(this)
        .setTitle("")
        .setNegativeButton("",nil)
        .setItems(items,{onClick=function(l,v)
            if v==0 then
              import "android.content.*"

              text=标题.."("..作者..")"..内容
              intent=Intent(Intent.ACTION_SEND);
              intent.setType("text/plain");
              intent.putExtra(Intent.EXTRA_SUBJECT, "分享");
              intent.putExtra(Intent.EXTRA_TEXT, text);
              intent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
              activity.startActivity(Intent.createChooser(intent,"分享到:"));
            end
            if v==1 then
              写入文件(backup..标题.."("..作者..")"..".xml",内容)
            print("已保存")
            end
            if v==2 then
              写入文件(backup..标题.."("..作者..")"..".html","<title>"..标题.."("..作者..")".."</title>\n <style>a{COLOR: #000000; TEXT-DECORATION: none}</style>\n"..内容.."<br>\n ")
            print("已保存")
            end
            if v==3 then
              --先导入包
              import "android.content.*"
              activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(标题.."("..作者..")"..内容)
              print("已复制")
            end
            if v==4 then
              AlertDialog.Builder(this)
              .setTitle("字数统计")
              .setMessage("共"..#内容.."字")
              .setPositiveButton("确定",function()
              end)
              .show()
            end
          if v==5 then
            putData("Collection",内容,标题.."("..作者..")")
            print("已保存")
            end
          end})
        .show()
  end
  pop.show()--显示@音六站长～
  end

--字体样式
title_one.getPaint().setFakeBoldText(true) --标题加粗
--title_two.getPaint().setFakeBoldText(true)
x=false
activity.ActionBar.setDisplayHomeAsUpEnabled(true)--true打开,false关闭
onOptionsItemSelected=function()--点击事件
  activity.finish()--关闭当前窗口
end
import "android.widget.TextView"
import "java.io.File"
import "android.widget.ListView"
import "com.androlua.Http"
import "android.R$menu"
import "android.widget.EditText"
import "android.widget.LinearLayout"
import "com.androlua.LuaAdapter"
import "org.w3c.dom.Text"
import "android.content.Context"
import "android.content.Intent"
import "android.R$id"
import "android.app.AlertDialog"
import "android.widget.ScrollView"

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
波纹(bc,0xFF7F7F7F)

import "com.nirenr.Color"
import "android.graphics.Color"
if 夜间模式=="打开" then
  
  else
  import "com.nirenr.Color"
import "android.graphics.Color"
--menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

  end