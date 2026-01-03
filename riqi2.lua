require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"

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
    文字123=0xFFffffff
   else
    背景=0xFFFAFAFA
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
function 复制文本(data)
  --先导入包
  import "android.content.*"
  activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(data)
  print("已复制")
end
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
--activity.ActionBar.hide()
--activity.setContentView(loadlayout(layout))
--标题
activity.setTitle('日期推算')
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
import "mods.tabfunc"--存储功能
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
  {
    LinearLayout,
    orientation="vertical",
    --padding="18dp",
    layout_width="fill",
    {
      CardView;
      radius="8dp";
      layout_width="match_parent";
      Elevation="0dp";
      layout_height="22%h",
      background=卡片;
      layout_margin="18dp",
      {
        LinearLayout,
        orientation="vertical",
        layout_width="match_parent",
        layout_height="fill",
     
        {
          EditText,
          layout_width="fill",
          backgroundColor=0,
          layout_height="fill",
          textSize="16dp",
       --   paddingTop='0dp';
          textColor=文字色,
          id="日期",
          textColor=文字;
        hintTextColor=文字123;
          Typeface=字体("Product2");
          gravity="top",
          minLines=6,
          hint="YYYY-MM-DD格式的日期",
          padding="16dp",
       --   hintTextColor=次要文字色,
        },
      },
    },
       {
          CardView;
          radius="8dp";
          layout_width="match_parent";
          layout_margin="18dp",
          layout_marginTop="0dp";
          Elevation="0dp";
          layout_height="wrap_content";
          background=卡片;
          {
            EditText,
            layout_width="fill",
            textSize="16dp",
            backgroundColor=0,
            -- gravity="top",
            Typeface=字体("Product2");
            textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a"),
            id="推算天数",
            paddingLeft="16dp",
            layout_height="48dp";
            hint="推算天数",
            hintTextColor=文字123,
            -- hintTextColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")
            --hintTextColor=Color.LTGRAY,
          },
        };
    {
      LinearLayout,
      orientation="horizontal",
      -- layout_width="fill",
      Gravity='center';
      layout_gravity="center";
      {
        CardView;

        -- layout_gravity='bottom|right';--子控件在父布局中的对齐方式
        CardElevation='3dp';--卡片阴影
        layout_width='60dp';--卡片宽度
        layout_height='60dp';--卡片高
        radius='30dp';--卡片圆角   
        layout_margin="12dp",
        background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
        --  id="加密";
        layout_gravity="center";
        {
          LinearLayout;
          layout_height="fill";
          layout_width="fill";
          id="向前";
          Gravity='center';
          onClick=function()
            if #fromURL.text==0 then
              print("没有内容")
             else
              resulURL.text=string.format("%d",fromURL.text)
            end
          end,
              {
          TextView;
          text="向前";
          textColor=0xffffffff;
          layout_gravity="center";
          gravity="center";
          textSize="16sp";
          Typeface=字体("Product");          
        };      
        };
      };
      {
        CardView;

        -- layout_gravity='bottom|right';--子控件在父布局中的对齐方式
        CardElevation='3dp';--卡片阴影
        layout_width='60dp';--卡片宽度
        layout_height='60dp';--卡片高
        radius='30dp';--卡片圆角   
        layout_margin="12dp",
        layout_marginLeft="44dp",
        background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
        --  id="加密";         
        layout_gravity="center";
        {
          LinearLayout;
          layout_height="fill";
          layout_width="fill";
          id="向后";
          Gravity='center';
          onClick=function()
            if #resulURL.text==0 then
              print("没有内容")
             else
              fromURL.text=string.format("%#x",resulURL.text)
            end


          end,
           {
          TextView;
          text="向后";
          textColor=0xffffffff;
          layout_gravity="center";
          gravity="center";
          textSize="16sp";
          Typeface=字体("Product");          
        };       
        };
      };
    };
    {
      CardView;
      radius="8dp";
      layout_width="match_parent";
      Elevation="0dp";
      layout_height="28%h",
      background=卡片;
      layout_margin="18dp",
      id="resulAESCardView",
      {
        LinearLayout,
        orientation="vertical",
        layout_width="match_parent",
        layout_height="fill",
        {
          LinearLayout,
          orientation="horizontal",
          layout_width="fill",
          layout_height="56dp",
          --background="#ccaaee",
          Gravity="center|left",
          {
            TextView,
            layout_height="56dp",
            layout_width="52%w",
            Gravity="center|left",
            paddingLeft="40",
            textColor="#808080",
            text="",
            textSize="18sp",
          },

          {
            ImageView,
            src="img/trans_full_screen_normal",
            layout_width="0",
            layout_height="23dp",
            layout_weight="1",
            ColorFilter=0xff2c2c2c;--给图标上色
            id="FullScreen",
          },
          {
            ImageView,
            src="img/trans_copy_normal",
            layout_width="0",
            layout_height="23dp",
            layout_weight="1",
            ColorFilter=0xff2c2c2c;--给图标上色
            id="copy",
          },
          {
            ImageView,
            src="fanyi/img/trans_copy_normal",
            layout_width="0",
            layout_height="23dp",
            layout_weight="1",
            ColorFilter=文字;--给图标上色
            id="URL复制",
            onClick=function()
              复制文本(resulURL.text)
            end
          },
        },
        {
          TextView,
          layout_width="fill",
          textColor=文字色,
       --   hint="十进制",
          backgroundColor=0,
          gravity="top",
          layout_height="fill",
          textSize="16dp",
          padding="16dp",
          textColor=文字;
        hintTextColor=文字123;
          paddingTop='0dp';
          Typeface=字体("Product2");
          id="resulURL",
          --  textIsSelectable=true,
        },
      },
    },
  },

};
activity.setContentView(loadlayout(uuuu))
function dateChange(time,dayChange)
  if string.len(time)==10 and string.match(time,"%d%d%d%d%-%d%d%-%d%d") then
    local year=string.sub(time,0,4);--年
    local month=string.sub(time,6,7);--月
    local daye=string.sub(time,9,10);--日
    local time=os.time({year=year, month=month, day=daye})+dayChange*86400 --一天86400秒
    return os.date('%Y',time).."-"..os.date('%m',time).."-"..os.date('%d',time)
  else
    return "出现错误\n1.请输入YYYY-MM-DD格式的日期\n2.年份如果不足4位数的话，前面要加0。\n3.月和日如果不走两位数的话，前面也要加0。"
  end
end
向前.onClick=function(v)
  resulURL.text=dateChange(日期.text,-推算天数.text)
  end
向后.onClick=function(v)
  resulURL.text=dateChange(日期.text,推算天数.text)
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
--波纹(复制,0xFF7F7F7F)
波纹(URL复制,0xFF7F7F7F)
波纹(向前,0xFF7F7F7F)
波纹(向后,0xFF7F7F7F)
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