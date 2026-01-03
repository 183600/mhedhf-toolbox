require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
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

import "java.io.File"
function 写入文件(路径,内容)
  f=File(tostring(File(tostring(路径)).getParentFile())).mkdirs()
  io.open(tostring(路径),"w"):write(tostring(内容)):close()
end
function 加载(链接)
  写入文件("/data/data/"..activity.getPackageName().."/链接传递.xml",链接)
  activity.newActivity('Browser')
  -- print(链接)
end
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
--activity.ActionBar.hide()
--activity.setContentView(loadlayout(layout))
--标题
activity.setTitle('文字转语音')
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
    FrameLayout,
    layout_width=-1,
    layout_height=-1,
    layout_weight=1,
    {
      ScrollView,--纵向滚动
      layout_width='fill';--宽
      layout_height='fill';--高
      {
        LinearLayout;--线性布局
        Orientation='vertical';--布局方向
        layout_width='fill';--布局宽度
        layout_height='fill';--布局高度
        {
          CardView;
          radius="8dp";
          layout_width="match_parent";
          layout_margin="0dp";
          Elevation="0dp";
          layout_height="wrap_content";
          background=卡片;
          layout_margin="16dp";
          -- layout_marginTop="0dp";
          {
            EditText,
            layout_width="fill",
            layout_height="26%h",
            background="#00000000",
            hint="内容";
            Typeface=字体("Product2");
            Gravity="top",
            padding="16dp",
            textSize="18sp";
            textColor=文字;
        hintTextColor=文字123;
            id="edit",
          },
        };
        {
          CardView;
          radius="8dp";
          layout_width="match_parent";
          -- layout_margin="0dp";
          Elevation="0dp";
          -- layout_height="64dp";
          background=卡片;
          layout_margin="16dp";
          layout_marginTop="0dp";
          {
            LinearLayout;--线性布局
            Orientation='vertical';--布局方向
            layout_width='fill';--布局宽度
            layout_height='fill';--布局高度
            {
              TextView;
              textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
              text='发音人选择';
              layout_margin='8dp';
            };
            {
              HorizontalScrollView,
              layout_width="fill";
              layout_height="52dp";
              layout_gravity="center";
              -- layout_marginLeft="16dp";
              {
                LinearLayout,
                orientation="horizontal",
                layout_width="fill",
                layout_height="52dp";
                {
                  CardView;
                  -- layout_width="120dp";
                  layout_height="fill";
                  radius="22dp";
                  background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
                  layout_margin="4dp";
                  --   layout_marginTop='0dp';   
                  Elevation="2dp";
                  layout_gravity="center";
                  {
                    LinearLayout;
                    layout_width="fill";
                    layout_height="fill";
                    orientation="horizontal";
                    id="女声";
                    {
                      ImageView;
                      layout_margin="8dp";
                      layout_marginLeft="12dp";
                      layout_width="27dp";
                      ColorFilter=0xffffffff;--给图标上色
                      layout_gravity="center";
                      --layougravity="center";
                      src="png/account_circle_black.png";--获得当前网页的图标   ;
                      layout_height="27dp";
                    };
                    {
                      TextView;

                      textSize="16sp";
                      --   paddingRight="16dp";
                      layout_marginLeft="12dp";
                      Typeface=字体("Product");
                      --paddingTop="8dp";
                      layout_margin="12dp";
                      gravity="center";
                      Text="女声";
                      textColor=0xffffffff;
                      layout_gravity="center";
                    };
                    onClick=function(v)
                      发音人="0"
                    end
                  };
                };
                {
                  CardView;
                  -- layout_width="120dp";
                  layout_height="fill";
                  radius="22dp";
                  background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
                  layout_margin="4dp";
                  --   layout_marginTop='0dp';   
                  Elevation="2dp";
                  layout_gravity="center";
                  {
                    LinearLayout;
                    layout_width="fill";
                    layout_height="fill";
                    orientation="horizontal";
                    id="男声";
                    {
                      ImageView;
                      layout_margin="8dp";
                      layout_marginLeft="12dp";
                      layout_width="27dp";
                      ColorFilter=0xffffffff;--给图标上色
                      layout_gravity="center";
                      --layougravity="center";
                      src="png/account_circle_black.png";--获得当前网页的图标   ;
                      layout_height="27dp";
                    };
                    {
                      TextView;

                      textSize="16sp";
                      --   paddingRight="16dp";
                      layout_marginLeft="12dp";
                      Typeface=字体("Product");
                      --paddingTop="8dp";
                      layout_margin="12dp";
                      gravity="center";
                      Text="男声";
                      textColor=0xffffffff;
                      layout_gravity="center";
                    };
                    onClick=function(v)
                      发音人="1"
                    end
                  };
                };
                {
                  CardView;
                  --layout_width="120dp";
                  layout_height="fill";
                  radius="22dp";
                  background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
                  layout_margin="4dp";
                  --   layout_marginTop='0dp';   
                  Elevation="2dp";
                  layout_gravity="center";
                  {
                    LinearLayout;
                    layout_width="fill";
                    layout_height="fill";
                    orientation="horizontal";
                    id="度逍遥";
                    {
                      ImageView;
                      layout_margin="8dp";
                      layout_marginLeft="12dp";
                      layout_width="27dp";
                      ColorFilter=0xffffffff;--给图标上色
                      layout_gravity="center";
                      --layougravity="center";
                      src="png/account_circle_black.png";--获得当前网页的图标   ;
                      layout_height="27dp";
                    };
                    {
                      TextView;

                      textSize="16sp";
                      --   paddingRight="16dp";
                      layout_marginLeft="12dp";
                      Typeface=字体("Product");
                      --paddingTop="8dp";
                      layout_margin="12dp";
                      gravity="center";
                      Text="度逍遥";
                      textColor=0xffffffff;
                      layout_gravity="center";
                    };
                    onClick=function(v)
                      发音人="3"
                    end
                  };
                };
                {
                  CardView;
                  --layout_width="120dp";
                  layout_height="fill";
                  radius="22dp";
                  background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
                  layout_margin="4dp";
                  --   layout_marginTop='0dp';   
                  Elevation="2dp";
                  layout_gravity="center";
                  {
                    LinearLayout;
                    layout_width="fill";
                    layout_height="fill";
                    orientation="horizontal";
                    id="度丫丫";
                    {
                      ImageView;
                      layout_margin="8dp";
                      layout_marginLeft="12dp";
                      layout_width="27dp";
                      ColorFilter=0xffffffff;--给图标上色
                      layout_gravity="center";
                      --layougravity="center";
                      src="png/account_circle_black.png";--获得当前网页的图标   ;
                      layout_height="27dp";
                    };
                    {
                      TextView;

                      textSize="16sp";
                      --   paddingRight="16dp";
                      layout_marginLeft="12dp";
                      Typeface=字体("Product");
                      --paddingTop="8dp";
                      layout_margin="12dp";
                      gravity="center";
                      Text="度丫丫";
                      singleLine=true,--设置单行输入
                      textColor=0xffffffff;
                      layout_gravity="center";
                    };
                    onClick=function(v)
                      发音人="4"
                    end
                  };
                };
              };
            };
          };
        };
        {
          CardView;
          radius="8dp";
          layout_width="match_parent";
          -- layout_margin="0dp";
          Elevation="0dp";
          -- layout_height="64dp";
          background=卡片;
          layout_margin="16dp";
          layout_marginTop="0dp";
          {
            LinearLayout;--线性布局
            Orientation='vertical';--布局方向
            layout_width='fill';--布局宽度
            layout_height='fill';--布局高度
            {
              TextView;
              textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
              text='语速';
              layout_margin='8dp';
            };
            {
              SeekBar;
              layout_margin='8dp';
              layout_marginTop="0dp";
              id='语速';
              layout_width='fill';--布局宽度
            },
          },
        },
        {
          CardView;
          radius="8dp";
          layout_width="match_parent";
          -- layout_margin="0dp";
          Elevation="0dp";
          -- layout_height="64dp";
          background=卡片;
          layout_margin="16dp";
          layout_marginTop="0dp";
          {
            LinearLayout;--线性布局
            Orientation='vertical';--布局方向
            layout_width='fill';--布局宽度
            layout_height='fill';--布局高度
            {
              TextView;
              textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
              text='音调';
              layout_margin='8dp';
            };
            {
              SeekBar;
              layout_margin='8dp';
              layout_marginTop="0dp";
              id='音调';
              layout_width='fill';--布局宽度
            },
          },
        },
      };
    };
  };
  {
    CardView;--卡片控件
    id="floatbuttonm";
    layout_gravity="right|bottom";
    CardElevation='3dp';--卡片阴影
    --adjustViewBounds=true,
    layout_margin="24dp",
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
        src="png/qwe.png";--获得当前网页的图标   ;
        layout_height="27dp";
      };
    };
  };
}
activity.setContentView(loadlayout(uuuu))
--一个小list模板已搭建好了，下面开始匹配数据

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
波纹(女声,0xFF7F7F7F)
波纹(男声,0xFF7F7F7F)
波纹(度逍遥,0xFF7F7F7F)
波纹(度丫丫,0xFF7F7F7F)
波纹(bc,0xFF7F7F7F)
发音人="0"
import "com.nirenr.Color"
import "android.graphics.Color"
--menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
--Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
音调.setMax(15)
语速.setMax(15)
音调.setProgress(5)
语速.setProgress(5)
音调m=5
语速m=5
import "android.graphics.drawable.BitmapDrawable"
import "android.graphics.Color"
import "android.content.res.ColorStateList"
import "android.graphics.PorterDuff"
import "android.graphics.ColorFilter"
import "android.graphics.PorterDuffColorFilter"
function 拖动条颜色(id,颜色)
  id.ProgressDrawable.setColorFilter(PorterDuffColorFilter(颜色,PorterDuff.Mode.SRC_ATOP))
  --修改SeekBar滑块颜色
  id.Thumb.setColorFilter(PorterDuffColorFilter(颜色,PorterDuff.Mode.SRC_ATOP))
end

拖动条颜色(音调,Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")))
拖动条颜色(语速,Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")))
--绑定监听
音调.setOnSeekBarChangeListener{
  onStartTrackingTouch=function()
    --开始拖动
  end,
  onStopTrackingTouch=function()
    --停止拖动
  end,
  onProgressChanged=function()
    --状态改变
    音调m=音调.getProgress()
  end}
--绑定监听
语速.setOnSeekBarChangeListener{
  onStartTrackingTouch=function()
    --开始拖动
  end,
  onStopTrackingTouch=function()
    --停止拖动
  end,
  onProgressChanged=function()
    --状态改变
    语速m=语速.getProgress()
  end}
bc.onClick=function(v)
  if #edit.text==0 then
    print("没有内容")
   else
    文本=("http://tts.baidu.com/text2audio?idx=1&cuid=baidu_speech_demo&cod=2&ctp=1&pdt=1&lan=zh&spd="..语速m.."&per="..发音人.."&pit="..音调m.."&vol=5&ie=UTF-8&tex="..edit.text)

    cg=

    {
      CardView,
      layout_width="fill",
      layout_height="36dp",
      background="#fffafafa",
      id="yuxuanpop",

      {
        LinearLayout;
        layout_height="fill";
        orientation="vertical";
        layout_width="fill";
        --  gravity="center";--重力
        background="#ff000000",

        {
          LinearLayout;
          --  id='mToolbar';
          layout_width='fill';--布局宽度
          layout_height="56dp";
          orientation="vertical";
          background="#ff000000",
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
              id="Sideslipp";
              {
                ImageView;
                layout_height="28dp";
                src="png/__ic_fltbtn.png";
                --  id="Sideslip1";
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
                text="播放";
                textColor=0xFFffffff;
                layout_gravity="center";
                textSize="18sp";
                Typeface=字体("Product");
                -- id="标题";
              };
            };

            {
              LinearLayout;
              gravity="center";
              layout_width="55dp";
              layout_height="55dp";
              id="menuqwe";
              {
                LinearLayout;
                layout_gravity="right";
                layout_width="0dp";
                layout_height="0dp";
                id="menu2qwe";
              };
              {
                ImageView;
                layout_height="25dp";
                src="png/ic_dots_vertical.png";
                id="menu1qwe";
            colorFilter=0xFFffffff;
                layout_width="25dp";
              };
            };


          };

        };
        {
          LuaWebView;
          layout_height="fill";
          layout_width="fill";
          id="pweb";
          background="#ff000000",
        };

      };

    },


    import "android.graphics.drawable.*"
    --定义一个弹窗为PopupWindow类型的弹窗
    pop=PopupWindow(activity)
    --给弹窗一个自定义布局
    pop.setContentView(loadlayout(cg))
    --修复bug,千万不能删除
    pop.setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE)
    --设置显示宽度
    pop.setWidth(activity.width)
    --设置显示高度
    pop.setHeight(activity.height)
    --点击PopupWindow外面区域  true为消失
    pop.setOutsideTouchable(false)
    import "android.graphics.drawable.GradientDrawable"
    import "android.view.animation.TranslateAnimation"

    --修复bug,千万不能删
    pop.setBackgroundDrawable(BitmapDrawable(loadbitmap("1.jpg")))
    --设置pop可获得焦点
    pop.setFocusable(true)
    --设置pop可触摸
    pop.setTouchable(true)
    --设置弹窗显示位置
    pop.showAtLocation(view,Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL,0,0)



    pweb.loadUrl(文本)--加载网页
    function 关闭对话框()
      yuxuandh4=TranslateAnimation(0,0,0,activity.height)
      yuxuandh4.setDuration(150)
      yuxuanpop.startAnimation(yuxuandh4);
      import "android.view.animation.Animation$AnimationListener"
      yuxuandh4.setAnimationListener(AnimationListener{
        onAnimationEnd=function()
          pop.dismiss()
        end})

    end
    Sideslipp.onClick=function(v)
      关闭对话框()
    end
    menuqwe.onClick=function()
      --悬浮按钮点击时执行的事件
      pop=PopupMenu(activity,menu2qwe)
      menu=pop.Menu
      menu.add("下载音频").onMenuItemClick=function(a)
        import "http"
        --输入对话框（自定义布局对话框，带输入框的）
        InputLayout={
          LinearLayout;
          orientation="vertical";--重力属性
          Focusable=true,--可聚焦
          FocusableInTouchMode=true,--可聚焦在触摸模式下，可变色

          {
            EditText;--编辑框控件
            id="edit";
            layout_width='86%w';--编辑框宽度
            layout_marginTop='8dp';--布局顶距
            layout_gravity="center",--重力属性
            Hint='文件名';--设置编辑框为空时的提示文字
          };
        };

        AlertDialog.Builder(this)
        .setTitle("下载音频")--设置标题
        .setView(loadlayout(InputLayout))--设置布局
        .setPositiveButton("确定",function(v)--设置积极按钮
          --download函数和get函数类似，用于下载文件，参数为请求的网址，保存文件的路径与cookie
          http.download(文本,"/sdcard/Asd box/audio/"..edit.Text..".mp3")
        end)
        .setNeutralButton("当前时间",function(v)--设置积极按钮
          当前时间=os.date("%Y-%m-%d-%H-%M-%S")
          --download函数和get函数类似，用于下载文件，参数为请求的网址，保存文件的路径与cookie
          http.download(文本,"/sdcard/Asd box/audio/"..当前时间..".mp3")
        end)
        .setNegativeButton("取消",nil)--设置消极按钮
        .show()--显示弹窗


      end
      menu.add("复制链接").onMenuItemClick=function(a)
        import "android.content.*"
        activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(文本)
      end
      pop.show()--显示@音六站长～
    end
    波纹(Sideslipp,0xFF7F7F7F)
    --[[先导入包
  import "android.content.*"
  activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(文本)]]
  end
end
if 夜间模式=="打开" then
  
  else
  import "com.nirenr.Color"
import "android.graphics.Color"
--menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

  end