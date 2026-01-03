require "import"
--require "Pretend"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
--import "mods.func"
import "json"
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
activity.Title="一言"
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
 activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
import "mods.tabfunc"--存储功能
hjjjj=  {
    LinearLayout,
    orientation="vertical",
    layout_width="fill",
    layout_height="fill",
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
           -- colorFilter=0xFFffffff;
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
  ScrollView,
  layout_width="fill",
  layout_height="wrap",
  FillViewport=true,
  OverScrollMode=1,
  -- VerticalScrollBarEnabled=false,
  {
    LinearLayout,
    orientation="vertical",
    layout_width="fill",
    layout_height="fill",

    {
      LinearLayout,
      orientation="vertical",
      layout_width="fill",
      gravity="center",
      layout_gravity="center";
      --  layout_height="38%h",
      {
        CardView;
        layout_height="wrap";
        layout_width="fill";
        layout_gravity="center";
        -- layout_margin="2.5%w",
        cardElevation="0dp";
        background=卡片;
        layout_margin="16dp";
        radius="8dp",
        {
          LinearLayout,
          orientation="vertical",
          layout_width="fill",
          gravity="center",
          layout_gravity="center";
          layout_height="fill",
          {
            LinearLayout;
            orientation='horizontal';--重力属性
            layout_width='fill';--布局宽度
            layout_height='5%h';--布局高度
            layout_gravity="center";
            gravity="center";
            BackgroundColor='#00000000';
            layout_marginTop="2%w";
            {
              TextView;
              -- layout_marginLeft="2.5%h",
              layout_height="fill";
              layout_width="49%w";
              gravity="center|left",
              layout_gravity="center|left",
               textColor=文字123;
              text="一言";
              BackgroundColor='#00000000';
            };
            {
              TextView,
              text="由 rainss.cn 提供",
              layout_height="fill",
                textColor=文字123;
              layout_width="wrap",
              gravity="center|right",
              layout_gravity="center|right",
            },
            {
              ImageView;
              layout_height="fill";
              layout_marginLeft="1%w",
              src="drawable/info.png",
              layout_width="2.75%h";
              ColorFilter=0xFF676767,
              layout_gravity="center|right",
              BackgroundColor='#00000000';
              visibility=8,
            };
          },
          {
            LinearLayout,
            orientation="vertical",
            --layout_marginTop="2%h";
            layout_width="fill",
            layout_height="match",
            layout_gravity="center",
            gravity="center",
            layout_margin="2.5%h";
            onClick=function(v) end,
            --  onTouchListener=点击监听,
            {
              TextView;
              layout_width="fill";
              id="yiyantext",
              layout_gravity="center",
              gravity="center|left",
              layout_height="wrap",
              textSize="15sp";
              text=" ",
              background="#00000000";
              textColor=文字;
            };
          },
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
              src="fanyi/img/recording_change",
              layout_width="0",
              layout_height="23dp",
              layout_weight="1",
              ColorFilter=文字;--给图标上色
              id="获取一条一言",
              onClick=function(v)
                获取一言()
                -- 原波纹(v,0xffffffff)
              end,
            },
            {
              ImageView,
              src="fanyi/img/trans_copy_normal",
              layout_width="0",
              layout_height="23dp",
              layout_weight="1",
              ColorFilter=文字;--给图标上色
              id="yiyanCopy",
              onClick=function(v)
                --  原波纹(v,0xffffffff)
                写入剪贴板(yiyantext.text)
                提示("已复制内容")
              end,
            },
          },
   
        },
      },
    },
    {
      LinearLayout,
      orientation="vertical",
      layout_width="fill",
      gravity="center",
      layout_gravity="center";
      -- layout_height="38%h",
      {
        CardView;
        layout_height="wrap";
        layout_width="fill";
        layout_gravity="center";
        -- layout_margin="2.5%w",
        cardElevation="0dp";
        background=卡片;
        layout_margin="16dp";
        radius="8dp",
        {
          LinearLayout,
          orientation="vertical",
          layout_width="fill",
          gravity="center",
          layout_gravity="center";
          layout_height="fill",
          {
            LinearLayout;
            orientation='horizontal';--重力属性
            layout_width='fill';--布局宽度
            layout_height='5%h';--布局高度
            layout_gravity="center";
            gravity="center";
            BackgroundColor='#00000000';
            layout_marginTop="2%w";
            {
              TextView;
              -- layout_marginLeft="2.5%h",
              layout_height="5%h";
              layout_width="52%w";
              gravity="center|left",
              layout_gravity="center|left",
               textColor=文字123;
              text="古诗词";
              BackgroundColor='#00000000';
            };
            {
              TextView,
              text="由 gushi.ci 提供",
              layout_height="fill",
                textColor=文字123;
              layout_width="wrap",
              gravity="center|right",
              layout_gravity="center|right",
            },
            {
              ImageView;
              layout_height="fill";
              layout_marginLeft="1%w",
              src="drawable/info.png",
              layout_width="2.75%h";
              ColorFilter=0xFF676767,
              layout_gravity="center|right",
              BackgroundColor='#00000000';
              visibility=8,
            };
          },

          {
            LinearLayout,
            orientation="vertical",
            layout_width="fill",
            layout_height="wrap",
            layout_gravity="center",
            gravity="center",
            layout_margin="2.5%h";
            id="gushiContent",
            onClick=function() end,
            --  onTouchListener=点击监听,
            {
              TextView;
              layout_width="fill";
              textSize="14sp";
              layout_gravity="center",
              gravity="center",
              layout_height="wrap",
              text=" ",
              -- layout_margin="1%w",
              textColor=文字;
            };
            {
              TextView;
              layout_gravity="center",
              gravity="center",
              layout_width="fill";
              layout_margin="1.5%w",
              textSize="13.5sp";
              textColor=文字123;
              text=" ",
              layout_height="wrap",
            };
            {
              TextView;
              layout_width="fill";
              textSize="15sp";
              text=" ",
              textColor=文字;
              layout_gravity="center",
              gravity="center",
            };
          },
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
              src="fanyi/img/recording_change",
              layout_width="0",
              layout_height="23dp",
              layout_weight="1",
              ColorFilter=文字;--给图标上色
              id="获取一条",
              onClick=function(v)
                --  原波纹(v,0xffffffff)
                getAncientPoetry(true)
              end,
            },
            {
              ImageView,
              src="fanyi/img/trans_copy_normal",
              layout_width="0",
              layout_height="23dp",
              layout_weight="1",
              ColorFilter=文字;--给图标上色
              id="gushiCopy",
              onClick=function(v)
                --   原波纹(v,0xffffffff)
                写入剪贴板("《"..gushiContent.getChildAt(0).text.."》\n"..gushiContent.getChildAt(1).text.."\n"..gushiContent.getChildAt(2).text)
                提示("已复制内容")
              end,
            },
          },
        },
      },
    },
    {
      LinearLayout,
      orientation="vertical",
      layout_width="fill",
      gravity="center",
      layout_gravity="center";
      -- layout_height="38%h",
      {
        CardView;
        layout_height="wrap";
        layout_width="fill";
        layout_gravity="center";
        -- layout_margin="2.5%w",
        cardElevation="0dp";
        background=卡片;
        layout_margin="16dp";
        radius="8dp",
        {
          LinearLayout,
          orientation="vertical",
          layout_width="fill",
          gravity="center",
          layout_gravity="center";
          layout_height="fill",
          {
            LinearLayout;
            orientation='horizontal';--重力属性
            layout_width='fill';--布局宽度
            layout_height='5%h';--布局高度
            layout_gravity="center";
            gravity="center";
            BackgroundColor='#00000000';
            layout_marginTop="2%w";
            {
              TextView;
              -- layout_marginLeft="2.5%h",
              layout_height="fill";
              layout_width="49%w";
              gravity="center|left",
              layout_gravity="center|left",
             textColor=文字123;
              text="毒鸡汤";
              BackgroundColor='#00000000';
            };
            {
              TextView,
              text="由 nows.fun 提供",
              layout_height="fill",
                textColor=文字123;
              layout_width="wrap",
              gravity="center|right",
              layout_gravity="center|right",
            },
            {
              ImageView;
              layout_height="fill";
              layout_marginLeft="1%w",
              src="drawable/info.png",
              layout_width="2.75%h";
              ColorFilter=0xFF676767,
              layout_gravity="center|right",
              BackgroundColor='#00000000';
              visibility=8,
            };
          },
          {
            LinearLayout,
            orientation="vertical",
            --layout_marginTop="2%h";
            layout_width="fill",
            layout_height="match",
            layout_gravity="center",
            gravity="center",
            layout_margin="2.5%h";
            onClick=function(v) end,
            -- onTouchListener=点击监听,
            {
              TextView;
              layout_width="fill";
              id="dujiContent",
              layout_gravity="center",
              gravity="center|left",
              layout_height="wrap",
              textSize="15sp";
              text=" ",
              background="#00000000";
              textColor=文字;
            };
          },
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
              textColor=文字,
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
              src="fanyi/img/recording_change",
              layout_width="0",
              layout_height="23dp",
              layout_weight="1",
              ColorFilter=文字;--给图标上色
              id="获取一条毒鸡汤",
              onClick=function(v)
                获取毒鸡汤()
                --原波纹(v,0xffffffff)
              end,
            },
            {
              ImageView,
              src="fanyi/img/trans_copy_normal",
              layout_width="0",
              layout_height="23dp",
              layout_weight="1",
              ColorFilter=文字;--给图标上色
              id="dujiCopy",
              onClick=function(v)
                --  原波纹(v,0xffffffff)
                写入剪贴板(dujiContent.text)
                提示("已复制内容")
              end,
            },
          },

        },
      },
    },
    {
      TextView,
      layout_marginTop="5%h",
      text="请勿频繁获取内容\n此页面来自@Ayaka_Ago",
      layout_height="6%h",
      textColor=文字123,
      layout_width="fill",
      gravity="center|top",
    },
  },
},
}

activity.setContentView(hjjjj)
function 写入剪贴板(文本)
  --先导入包
  import "android.content.*"
  activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(文本)
end
function 提示(文本)
  print(文本)
end
function getAncientPoetry(shouldPrintIfFalse,isOnCreate)
  Http.get("https://api.gushi.ci/all.json",function(code,cont)
    if code == 200 then
      gushiContent.getChildAt(2).text=((json.decode(tostring(cont)))["content"])
      gushiContent.getChildAt(0).text=((json.decode(tostring(cont)))["origin"])
      gushiContent.getChildAt(1).text=((json.decode(tostring(cont)))["author"])
      gushiCopy.setVisibility(0)
     else
      if shouldPrintIfFalse~=false then
        提示("无法获取古诗内容 "..code)
      end
      if gushiContent.getChildAt(0).text==" " then
        gushiCopy.setVisibility(8)
      end
      if isOnCreate then
        gushiContent.getChildAt(2).text=" "
        gushiContent.getChildAt(0).text=" "
        gushiContent.getChildAt(1).text="无法获取古诗词内容"
      end
    end
  end)
end

function 获取一言(shouldPrintIfFalse,isOnCreate)
  Http.get("https://v1.hitokoto.cn/",nil,"utf8",nil,function(code,content)
    if code==200 then
      cjson=require "json"
      content=cjson.decode(content)
      text=content["hitokoto"]
      by=content["from"]
      yiyantext.setText(tostring(text.."\n---"..by))
      yiyanCopy.setVisibility(0)
     else
      if shouldPrintIfFalse~=false then
        提示("无法获取一言内容 "..code)
      end
      if yiyantext.text=="无法获取一言内容" or yiyantext.text==" " then
        yiyanCopy.setVisibility(8)
      end
      if isOnCreate then
        yiyantext.setText("无法获取一言内容")
      end
    end
  end)
end

function 获取毒鸡汤(shouldPrintIfFalse,isOnCreate)
  Http.get("http://www.nows.fun/",nil,"utf8",nil,function(code,content)
    if code==200 then
      yiyanResult=content:match([[2rem;">(.-)</span>]])
      dujiContent.setText(tostring(yiyanResult))
      dujiCopy.setVisibility(0)
     else
      if shouldPrintIfFalse~=false then
        提示("无法获取毒鸡汤内容 "..code)
      end
      if dujiContent.text=="无法获取毒鸡汤内容" or dujiContent.text==" " then
        dujiCopy.setVisibility(8)
      end
      if isOnCreate then
        dujiContent.setText("无法获取毒鸡汤内容")
      end
    end
  end)
end

getAncientPoetry(false,true)
获取一言(false,true)
获取毒鸡汤(false,true)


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
波纹(获取一条毒鸡汤,0xFF7F7F7F)
波纹(dujiCopy,0xFF7F7F7F)
波纹(获取一条,0xFF7F7F7F)
波纹(gushiCopy,0xFF7F7F7F)
波纹(获取一条一言,0xFF7F7F7F)
波纹(yiyanCopy,0xFF7F7F7F)
import "android.graphics.drawable.ColorDrawable"
import "android.graphics.drawable.GradientDrawable"
if 夜间模式=="打开" then
  
  else
  import "com.nirenr.Color"
import "android.graphics.Color"
--menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

  end