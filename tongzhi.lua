require "import"
import "android.widget.*"
import "android.view.*"
import "android.widget.EditText"
import "android.R$menu"
import "android.widget.LinearLayout"
import "android.app.AlertDialog"
import "android.content.Intent"
import "java.lang.String"
import "android.widget.Button"
import "android.graphics.drawable.GradientDrawable"
import "android.R$id"
import "android.net.Uri"
import "android.widget.CardView"
import "com.androlua.R$drawable"
import "android.R$drawable"
import "java.io.File"
x=1
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
--标题
activity.setTitle('二维码工具')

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
  强调色=文字
  顶栏顶栏="#FF191919"
  文字123=0xFFffffff
  QWE=卡片
 else
  QWE=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")
  背景=0xFFFAFAFA
  卡片="#FFF0F0F0"
  背景2="#FFFAFAFA"
  底栏="#FFffffff"
  文字=0xff2c2c2c
  文字123=0x8e000000
  强调色=0xff424242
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
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
import "mods.tabfunc"--存储功能
dlz=
{
  LinearLayout;
  orientation='vertical';
  layout_width='fill';
  layout_height='fill';
  -- background='#FFFFFFFF';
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
      background=顶栏顶栏;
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

  {
    LinearLayout;
    orientation='horizontal';
    layout_width='fill';
    layout_height='0dp';
    {
      LinearLayout;
      orientation='horizontal';
      layout_width='60%w';
      layout_height='0dp';
      background='#FFFFFFFF';
      {
        TextView;
        id='jdt';
        textColor='0xFF2E2C43';
        textSize='0';
        layout_width='15%w';
        layout_height='fill';
        gravity="center";
        text='生成';
      };
      {
        TextView;
        id='jdt0';
        textColor='0xFF2E2C43';
        textSize='0';
        layout_width='15%w';
        layout_height='fill';
        gravity="center";
        text='识别';
      };
    };
    {
      TextView;
      layout_weight='0';
      layout_height='fill';
    };

  };
  {
    LinearLayout;
    orientation='vertical';
    layout_width='fill';
    layout_height='0dp';
    background='#FFEEEEEE';
  };
  {
    LinearLayout;
    orientation='vertical';
    layout_width='fill';
    layout_height='fill';
    layout_margin="0";
    --background='#FFFFFFFF';
    {
      HorizontalScrollView,
      layout_width="fill";
      layout_height="44dp";
      -- background=io.open("/data/data/"..activity.getPackageName().."/顶栏颜色储存.xml"):read("*a");
      {
        LinearLayout;
        --layout_width="fill";
        layout_height="44dp";
        -- background=io.open("/data/data/"..activity.getPackageName().."/顶栏颜色储存.xml"):read("*a");
        --layout_gravity="center";
        orientation="horizontal";
        {
          LinearLayout;
          layout_weight="1";
          layout_height="fill";
          background="#00000000";
          {
            CardView,
            cardElevation="0dp",
            layout_height="32dp";
            radius="16dp";
            layout_gravity="center";
            layout_margin="6dp";
            background=卡片;
            {
              LinearLayout;
              id="window1";
              gravity="center";
              layout_width="fill";
              layout_height="fill";

              {
                TextView;
                text="生成";
                layout_margin="5dp";
                layout_marginLeft="15dp";
                layout_marginRight="15dp";
                layout_gravity="center";
                Typeface=字体("Product2");
                id="tittle0";
                textSize="15sp";
              };
            };
          };
        };
        {
          LinearLayout;
          layout_weight="1";
          layout_height="fill";
          background="#00000000";
          {
            CardView,
            cardElevation="0dp",
            layout_height="32dp";
            radius="16dp";
            layout_gravity="center";
            layout_margin="6dp";
            background=卡片;
            {
              LinearLayout;
              id="window0";
              gravity="center";
              layout_width="fill";
              layout_height="fill";

              {
                TextView;
                text="读取";
                layout_margin="5dp";
                layout_marginLeft="15dp";
                layout_marginRight="15dp";
                Typeface=字体("Product2");
                id="tittle1";
                textSize="15sp";
              };
            };
          };
        };

      };
    };
    {
      FrameLayout;
      layout_height="fill";
      layout_width="fill";
      {
        PageView;
        id='hd';
        pages={

          {
            LinearLayout;
            layout_height="fill";
            orientation="vertical";
            layout_width="fill";

            {
              CardView,
              layout_width="match_parent",
              layout_height="56dp",
              cardElevation="0dp",
              radius="8dp";
              --  layout_marginTop='0dp';
              layout_margin="16dp";
              Elevation="0dp";
              background=卡片;
              {
                EditText;
                layout_height="56dp",
                id="ed";
                gravity='left|center';
                textColor=文字;
                hintTextColor=文字123;
                --     padding="16dp",
                --layout_height="56dp";
                Hint='二维码的内容';--设置编辑框为空时的提示文字
                background=卡片;
                textColor=文字;
                hintTextColor=文字123;
                layout_width="fill";
              };
            };


            {
              ImageView;
              id="img";
              --  colorFilter=0x55ffffff;
              layout_width="fill";
              layout_weight="3";
            };

            {
              CardView;--卡片控件
              id="floatbuttonm";
              layout_gravity="right|center";
              -- layout_gravity='bottom|right';--子控件在父布局中的对齐方式
              CardElevation='3dp';--卡片阴影
              layout_margin='24dp';--卡片阴影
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
                  src="png/syvg.png";--获得当前网页的图标   ;
                  layout_height="27dp";
                };
              };
            };

          };
          {
            FrameLayout;
            layout_height="fill";
            layout_width="fill";
            {
              LinearLayout;
              layout_height="fill";
              orientation="vertical";
              layout_width="fill";
              {
                CardView,
                layout_width="fill",
                --layout_height="56dp",
                cardElevation="0dp",
                radius="8dp";
                layout_margin="16dp";
                Elevation="0dp";
                background=卡片;
                {
                  TextView,
                  id="识别结果m",
                  textColor=文字,
                  Typeface=字体("Product");
                  textSize="16dp",
                  text="识别结果:",
                  padding="16dp",
                  textIsSelectable=true,
                },
              };
                    {
                CardView;
                layout_margin="16dp";
                layout_gravity='center';
                CardElevation='-1';
                layout_width='fill';
                background=卡片;
                layout_height='56dp';
                radius='8dp';
                -- id="选择图片";
                {
                  LinearLayout;
                  layout_width="fill";
                  orientation="horizontal";
                  id='重试';
                  layout_gravity='center';
                  layout_height='56dp';
                  {
                    CardView;
                    layout_margin='16dp';
                    -- layout_marginTop='0dp';
                    layout_gravity='center';
                    CardElevation='-1';
                    layout_width='fill';
                    CardBackgroundColor='#00000000';
                    layout_height='56dp';
                    radius='8dp';
                    {
                      TextView;
                      layout_width='fill';
                      layout_height='fill';
                      --  layout_marginLeft='52dp';
                      Gravity='center';
                      textColor=文字;
                      text='重试';
                      textSize='17sp';
                    };
                  };
                };

              };
              {
                CardView;
                layout_margin="16dp";
                layout_gravity='center';
                CardElevation='-1';
                layout_width='fill';
                background=卡片;
                layout_height='56dp';
                radius='8dp';
                 id="访问当前链接2";
                {
                  LinearLayout;
                  layout_width="fill";
                  orientation="horizontal";
                  id='访问当前链接';
                  layout_gravity='center';
                  layout_height='56dp';
                  {
                    CardView;
                    layout_margin='16dp';
                    -- layout_marginTop='0dp';
                    layout_gravity='center';
                    CardElevation='-1';
                    layout_width='fill';
                    CardBackgroundColor='#00000000';
                    layout_height='56dp';
                    radius='8dp';
                    {
                      TextView;
                      layout_width='fill';
                      layout_height='fill';
                      --  layout_marginLeft='52dp';
                      Gravity='center';
                      textColor=文字;
                      text='访问当前链接';
                      textSize='17sp';
                    };
                  };
                };
              };     
            };
            {
              LinearLayout;
              layout_height="fill";
              orientation="vertical";
              layout_width="fill";
              gravity="center";
              background=背景2;
              id="背景tyu";
              {
                CardView;
                layout_width="25%h";
                layout_height="52dp";
                radius="26dp";
                background=卡片;
                Elevation="0dp";
                layout_gravity="center";
                {
                  LinearLayout;
                  layout_height="fill";
                  orientation="horizontal";
                  layout_width="fill";
                  gravity="center";
                  id="plus";
                  {
                    TextView,
                    id="text",
                    textColor=文字;
                    textSize="14sp",
                    Typeface=字体("Product2");
                    layout_marginLeft="3dp";
                    layout_gravity="left|center",
                    text="选择图片"
                  },
                };
              };
            };
          };
        };
      };

    };
  };
};
activity.setContentView(loadlayout(dlz))
--导入包
import "android.content.Context"
w=activity.width
h=activity.height
function getwh(view)
  view.measure(View.MeasureSpec.makeMeasureSpec(0,View.MeasureSpec.UNSPECIFIED),View.MeasureSpec.makeMeasureSpec(0,View.MeasureSpec.UNSPECIFIED));
  height =view.getMeasuredHeight();
  width =view.getMeasuredWidth();
  return height
end

hd.setOnPageChangeListener(PageView.OnPageChangeListener{
  onPageScrolled=function(a,b,c)
    if c==0 then
      mToolbar.setBackgroundColor(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏颜色储存.xml"):read("*a")));
      if a==0 then
        --标题.text="图片取色"
        -- activity.Title="图片取色"
        tittle0.setTextColor(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")))
        tittle1.setTextColor(0xff3d3d3d)
       elseif a==1 then
        --标题.text="调色板"
        -- activity.Title="调色板"
        tittle0.setTextColor(0xff3d3d3d)
        tittle1.setTextColor(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")))
      end
    end
  end})
--按钮切换界面
window1.onClick=function()
  hd.showPage(0)
end
window0.onClick=function()
  hd.showPage(1)
end
function 波纹(id,颜色)
  import "android.content.res.ColorStateList"local attrsArray = {android.R.attr.selectableItemBackgroundBorderless}
  local typedArray =activity.obtainStyledAttributes(attrsArray)
  ripple=typedArray.getResourceId(0,0)
  Pretend=activity.Resources.getDrawable(ripple)
  Pretend.setColor(ColorStateList(int[0].class{int{}},int{颜色}))
  id.setBackground(Pretend.setColor(ColorStateList(int[0].class{int{}},int{颜色})))
end

波纹(window0,0xFF7F7F7F)--0xFF7F7F7F
波纹(window1,0xFF7F7F7F)--0xFF7F7F7F
ed.addTextChangedListener{
  onTextChanged=function(s)
    if ed.text=="" then
      -- tb=MainActivity.Create2DCode("0")
      img.setImageBitmap(nil)
      --  print("没有内容")
     else
      tb=MainActivity.Create2DCode(ed.text)
      img.setImageBitmap(tb)
    end
  end
}
--页面1
require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
import "com.my.sc.*"
import "android.text.TextUtils"
function SavePicture(bm,name)
  if bm then
    import "java.io.FileOutputStream"
    import "java.io.File"
    import "android.graphics.Bitmap"
    name=tostring(name)
    f = File(name)
    out = FileOutputStream(f)
    bm.compress(Bitmap.CompressFormat.PNG,90, out)
    out.flush()
    out.close()
    return true
   else
    return false
  end
end
--[[sc.onClick=function()
--  if not TextUtils.isEmpty(ed.text) then
    tb=MainActivity.Create2DCode(ed.text)
    img.setImageBitmap(tb)
  --end
end]]
bc.onClick=function()
  if tb~=nil then
    picture="/sdcard/Asd box/picture/"
    bol=SavePicture(tb,picture..os.date("%Y%m%d%H%M%S")..".png")
    if bol then
      print("保存成功")
     else
      print("保存失败")
    end
  end
end
function onDestroy()
  if tb~=nil then
    tb.recycle()
  end
end


x=false
activity.ActionBar.setDisplayHomeAsUpEnabled(true)--true打开,false关闭
onOptionsItemSelected=function()--点击事件
  activity.finish()--关闭当前窗口
end
Sideslip.onClick=function(v)
  activity.finish()
  --相当于FusionAPP的退出页面与退出程序
end
import "android.app.AlertDialog"
访问当前链接.onClick=function()
--列表对话框
AlertDialog.Builder(this)
.setTitle("选择链接")
.setItems(链接列表,{onClick=function(l,v) 
    加载(链接列表[v+1])
    end})
.setNegativeButton("取消",nil)
.show()
  end
activity.ActionBar.hide()
波纹(Sideslip,0xFF7F7F7F)
波纹(plus,0xFF7F7F7F)
波纹(bc,0xFF7F7F7F)
波纹(重试,0xFF7F7F7F)
波纹(访问当前链接,0xFF7F7F7F)
import "com.nirenr.Color"
import "android.graphics.Color"
--menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
--Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
--导入识别类
import "android.net.Uri"
import "android.content.Intent"
import "cn.hugo.android.scanner.decode.BitmapDecoder"
import "UriToFilePath"
string.gkeepUrl=function(str)
  local strurltab={}
  for i,v in string.gfind(str,"https?://[-A-Za-z0-9+&@#/%?=~_|!:,.;]+[-A-Za-z0-9+&@#/%=~_|]") do
    strurltab[#strurltab+1]=string.sub(str,i,v)
  end
  return strurltab
end
--返回的是table，该方式支持保留多个链接

识别=function()
  ChooseFile("jpg",function(path,uri)
    --print(path)
    pic2=path
    --开始识别二维码
    saom=BitmapDecoder(Result)
    nr=saom.getRawResult(loadbitmap(pic2))
    if nr~=nil then
      --控件不可视
      背景tyu.setVisibility(View.INVISIBLE)
      识别结果m.text="识别结果:"..nr.toString()
      链接列表=nr.toString():gkeepUrl()
      if #链接列表==0 then
              --控件不可视
      访问当前链接2.setVisibility(View.INVISIBLE)
        end
     else
      print("没有发现图中有二维码或条形码")
    end
  end)
end
plus.onClick=识别
重试.onClick=识别
if 夜间模式=="打开" then

 else
  import "com.nirenr.Color"
  import "android.graphics.Color"
  --menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
  Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

end
