require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
--import "layout"
activity.setTitle('短链接生成')
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
--activity.setContentView(loadlayout(layout))
平台="百度"
x=false
activity.ActionBar.setDisplayHomeAsUpEnabled(true)--true打开,false关闭
onOptionsItemSelected=function()--点击事件
  activity.finish()--关闭当前窗口
end
activity.getWindow().setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_PAN)
require "import"
import "http"
function GetShortUrl(mode,longurl)
  --suo
  local cjson = require "cjson"
  if mode=="suo" then
    body=http.get("http://suo.im/api.php?format=json&url="..longurl)
    local data = cjson.decode(body)
    body=(data["url"])
    return body
  elseif mode=="ft12" then
    body=http.get("http://api.ft12.com/api.php?format=json&url="..longurl)
    local data = cjson.decode(body)
    body=(data["url"])
    return body
    --百度
  elseif mode=="百度" then
    local retTable = {}
    retTable["url"] = longurl
    local jsonStr = cjson.encode(retTable)
    body=http.post("http://dwz.cn/admin/create" , jsonStr)
    local data = cjson.decode(body)
    body=(data["ShortUrl"])
    return body
    --新浪
  elseif mode=="新浪" or mode=="t.cn" then
    body=http.get("http://api.t.sina.com.cn/short_url/shorten.json?source=2815391962&url_long="..longurl)
    local data = cjson.decode(body)
    body=(data[1]["url_short"])
    return body
    --kks
  elseif mode=="kks" then
    body=http.get("http://api.kks.me/api.php?format=json&url="..longurl)
    local data = cjson.decode(body)
    body=(data["url"])
    return body
    --rrd
  elseif mode=="rrd" then
    body=http.get("http://api.rrd.me/api.php?format=json&url="..longurl)
    local data = cjson.decode(body)
    body=(data["url"])
    return body
  else
    print ("接口类型错误")
  end
end
import "java.io.File"
--布局表中调用
import "android.graphics.Typeface"
function 字体(t)
  return Typeface.createFromFile(File(activity.getLuaDir().."/res/"..t..".ttf"))
end
--yuxuan制作
--第一个版本。用于测试布局适配问题，请截图至群中，以便修改
import "android.text.Html"
import "bmob"
chengmi={
  --底层布局
  LinearLayout,
  orientation="vertical";
  layout_width="fill",
  layout_height="fill",
 -- background="#ffffffff",
  id="background",
    {
    LinearLayout;
    id='mToolbar';
    layout_width='fill';--布局宽度
    layout_height="56dp";
    orientation="vertical";
    background=io.open("/data/data/"..activity.getPackageName().."/顶栏颜色储存.xml"):read("*a");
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
          text="短链接生成";
          textColor=io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a");
          layout_gravity="center";
          textSize="18sp";
          Typeface=字体("Product");
          id="标题";
        };
      };

    

    };

  };
  {
    LinearLayout; 
    layout_height="wrap_content";
    {
      ImageView;--图片控件
      layout_marginTop="0dp";
      layout_marginLeft="0%w";
      src='drawable/left.png';--图片路径
      layout_width='0dp';--图片宽度
      layout_height='28dp';--图片宽度
      id="back";
    }; 
    {
      TextView,
      text="短链接生成 - 百度";
layout_gravity="center";
      --layout_width="fill";
      Typeface=字体("Product2");
     layout_height="wrap_content";
    --  layout_marginTop="0dp";
      textSize="15sp";
 --     layout_marginLeft="0%w";
--     - backgroundColor="#FFFFFFFF";
   --   textColor="#FF000000";
    --  layout_marginBottom="0dp";
      id="title"
    };
  };

  {
    ScrollView,--纵向滚动
    layout_width='fill';--宽
    layout_height='fill';--高     
    --输入框1
    {
      --卡片内容布局
      LinearLayout,
      orientation="vertical",
      layout_width="fill",
      layout_height="-1",
      {
        TextView,
        text="长链接";
        layout_marginTop="2%w";
        gravity="left|center";
        layout_width="match_parent";
      Typeface=字体("Product2");
        textSize="0";
        layout_marginLeft="5%w";
        backgroundColor="#FFFFFFFF";
        textColor="#FF000000";
      };
      {
        LinearLayout,
        orientation="vertical",
        layout_width="fill",
        layout_height="28%h",
           {
          CardView;--卡片控件
          id='card';
          layout_margin='3%w';--卡片边距
          elevation='4dp';--阴影属性
          layout_width='fill';--卡片宽度
          CardBackgroundColor='#FFFFFFFF';--卡片背景颜色
          layout_height='fill';--卡片高度
          radius='5dp';--卡片圆角
          {
            EditText;
            layout_marginTop="0%w"; 
            layout_width="fill";
            focusable="true";
            focusableInTouchMode="true";
            layout_height="fill",
      Typeface=字体("Product2");
            textSize="15sp";
            id="edit";
            layout_marginLeft="3%w";
            textColor="#000000";
            text="";
          --  inputType="textEmailAddress";
            hint="请输入长链接";
          };
               };
      };
      --输入框2
      {
        LinearLayout,
        orientation="vertical",
        layout_width="fill",
        layout_height="24%h",
        {
          TextView,
          --text="短链接获取";
      Typeface=字体("Product2");
          gravity="left|center";
          layout_width="fill";
          textSize="0";
          layout_marginLeft="5%w";
          backgroundColor="#FFFFFFFF";
          textColor="#FF000000";
        };
        {
          CardView;--卡片控件
          layout_margin='3%w';--卡片边距
          elevation='4dp';--阴影属性
          layout_marginLeft="3%w";
          layout_marginRight="3%w";
          layout_width='-1';--卡片宽度
          CardBackgroundColor='#FFFFFFFF';--卡片背景颜色
          radius='5dp';--卡片圆角
          {
            EditText; 
            layout_width="-1";
            textSize="15sp";
            id="edit1";
            background="#00000000";
            hintTextColor="#FF9b9b9b";
            textColor="#000000";
      Typeface=字体("Product2");
            layout_marginLeft="3%w";
            hint="短链接输出";
            Focusable=false;
          --  inputType="textEmailAddress";
            singleLine=true;
          };
        };
      },
      {
        Button;
        layout_marginLeft="3%w";
        layout_marginTop="-20%w";
        layout_marginRight="3%w";
        text="生成"; 
        id="generate"; 
      Typeface=字体("Product2");
        textSize="16sp";
        textColor="#FFFFFFFF";
        layout_width="200dp";
        layout_height="40dp";
        layout_gravity="center";
      };
      {
        Button;
        layout_marginTop="6%w";
       -- layout_marginRight="4%w";
        text="复制"; 
        id="copy";
        textSize="16sp";
      Typeface=字体("Product2");
        textColor="#FFFFFFFF";
        layout_width="200dp";
        layout_height="40dp";
        layout_gravity="center";
      };
    },
  },
}
activity.setContentView(loadlayout(chengmi))
--控件圆角
function CircleButton(view,InsideColor,radiu)
  import "android.graphics.drawable.GradientDrawable"
  drawable = GradientDrawable() 
  drawable.setShape(GradientDrawable.RECTANGLE) 
  drawable.setColor(InsideColor)
  drawable.setCornerRadii({radiu,radiu,radiu,radiu,radiu,radiu,radiu,radiu});
  view.setBackgroundDrawable(drawable)
end
角度=10
控件id=generate
控件颜色=0xFF018577
CircleButton(控件id,控件颜色,角度)

function CircleButton(view,InsideColor,radiu)
  import "android.graphics.drawable.GradientDrawable"
  drawable = GradientDrawable() 
  drawable.setShape(GradientDrawable.RECTANGLE) 
  drawable.setColor(InsideColor)
  drawable.setCornerRadii({radiu,radiu,radiu,radiu,radiu,radiu,radiu,radiu});
  view.setBackgroundDrawable(drawable)
end
角度=10
控件id=copy
控件颜色=0xFF018577
CircleButton(控件id,控件颜色,角度)

function CircleButton(view,InsideColor,radiu)
  drawable = GradientDrawable() 
  drawable.setShape(GradientDrawable.RECTANGLE) 
  drawable.setColor(InsideColor)
  drawable.setCornerRadii({radiu,radiu,radiu,radiu,radiu,radiu,radiu,radiu});
  view.setBackgroundDrawable(drawable)
end
角度=10
控件id=edit
控件颜色=0x00000000
CircleButton(控件id,控件颜色,角度)
function 输入框动画(id,位置Z,位置Y,起始点,动画时间)
  import "android.view.animation.*"--导入
  import "java.lang.Math"--导入
  import "com.androlua.Ticker"--导入
  --当有参数反馈时，则自动进行下列动画
  t=Ticker()
  t.Period=0
  t.start()
  t.onTick=function()
    t.stop()--停止
    --扩散原理和我发的揭露动画原理相同，利用圆形扩散
    animator = ViewAnimationUtils.createCircularReveal(id,位置Z,位置Y,起始点,id.getWidth()); 
    animator.setInterpolator(AccelerateInterpolator());
    animator.setDuration(700); 
    animator.start(); 
  end
end
back.onClick=function()
  退出页面()
end
generate.onClick=function()
  edit1.setText("")
  长链接=tostring(edit.getText())
  结果=(GetShortUrl(平台,长链接))
  local dl=ProgressDialog.show(activity,nil,'正在转换中，请稍后...')
  dl.show()
  local a=0
  local tt=Ticker()
  tt.start()
  tt.onTick=function() 
    a=a+1
    if a==3 then
      dl.dismiss()
      tt.stop()
      if 长链接 ~= "" and 结果 == "" then
        print("生成失败，请重新尝试")
      end
      if 长链接 ~= "" and 结果 ~= "" then
        edit1.setText(结果)
        print("已成功生成短链接") 
      end
      if 长链接 == "" then
        print("请输入长链接")
      end
    end
  end
end
copy.onClick=function()
  if 结果=="" or 结果==nil then
    print("您还没有生成短链接")
  else
    复制文本(结果)
    print("已为您将结果复制到剪切板")
  end
end

title.onClick=function()
  items={}
  --显示内容
  table.insert(items,"短网址 - suo")
  table.insert(items,"短网址 - ft12")
  table.insert(items,"短网址 - 百度")
  table.insert(items,"短网址 - 新浪")
  table.insert(items,"短网址 - kks")
  table.insert(items,"短网址 - rrd")
  AlertDialog.Builder(this)
  .setItems(items,{onClick=function(l,v) 
      if items[v+1]=="短网址 - suo" then
        平台="suo"
        function 设置文本(id,文本)
          id.setText(文本)
        end
        设置文本(title,"短链接生成 - suo")
      end
      if items[v+1]=="短网址 - ft12" then
        平台="ft12"
        function 设置文本(id,文本)
          id.setText(文本)
        end
        设置文本(title,"短链接生成 - f12")
      end
      if items[v+1]=="短网址 - 百度" then
        平台="百度"
        function 设置文本(id,文本)
          id.setText(文本)
        end
        设置文本(title,"短链接生成 - 百度")
      end
      if items[v+1]=="短网址 - 新浪" then
        平台="新浪"
        function 设置文本(id,文本)
          id.setText(文本)
        end
        设置文本(title,"短链接生成 - 新浪")
      end
      if items[v+1]=="短网址 - kks" then
        平台="kks"
        function 设置文本(id,文本)
          id.setText(文本)
        end
        设置文本(title,"短链接生成 - kks")
      end
      if items[v+1]=="短网址 - rrd" then
        平台="rrd"
        function 设置文本(id,文本)
          id.setText(文本)
        end
        设置文本(title,"短链接生成 - rrd")
      end
    end})
  .show()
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
--波纹(menu,0xFF7F7F7F)

import "com.nirenr.Color"
import "android.graphics.Color"
Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))









