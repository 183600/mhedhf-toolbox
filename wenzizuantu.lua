require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
import "java.io.*"
import "android.graphics.*"
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)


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
if 文件是否存在("/data/data/"..activity.getPackageName().."/文字转图提醒.xml")==false then
  写入文件("/data/data/"..activity.getPackageName().."/文字转图提醒.xml","关闭")--#c7ffffff
  import "android.app.AlertDialog"
  --[[普通对话框
  AlertDialog.Builder(this)
  .setTitle("提示")
  .setMessage("输入空格可以制作纯色图。") 
  --.setNeutralButton("中立",nil)
  .setNegativeButton("确定",nil)
  .show()]]
 else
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

--调用例子
activity背景颜色(背景)
--bitmp=...
--activity.setContentView(loadlayout"emojlay")
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
import "mods.tabfunc"--存储功能
返回数据=...
布局=
{
  LinearLayout;
  orientation="vertical";
  -- background="#FFFFFFFF";
  layout_height="fill";
  layout_width="fill";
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
    background=顶栏顶栏,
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
          text=返回数据;
          textColor=顶栏部件,
          layout_gravity="center";
          textSize="18sp";
          Typeface=字体("Product");
          id="标题";
        };
      };


    };

  };
  {
    FrameLayout,
    layout_width=-1,
    layout_height=-1,
    layout_weight=1,
    {
      ScrollView;
      verticalScrollBarEnabled=true;
      id="bit";
      --  layout_marginTop="2%h";
      OverScrollMode=2;
      --  layout_weight=1,
      layout_height="fill";
      layout_width="fill";
      {
        LinearLayout;
        orientation="vertical";
        gravity="top|center";
        layout_height="fill";
        layout_width="fill";
        {
          CardView;
          radius="8dp";
          layout_width="match_parent";
          -- layout_margin="0dp";
          Elevation="0dp";
          -- layout_height="64dp";
          background=卡片;
          layout_margin="16dp";
          --    layout_marginTop="0dp";
          {
            FrameLayout;
            --  orientation="vertical";
            id="jj";
            layout_width="fill";
            background="#ffffffff";
            layout_height="128dp";
            -- gravity="center";
            {
              ImageView;
              layout_height="fill";
              layout_width="fill";
              id="jjImageView";
            };
            {
              LinearLayout;
              gravity="center";
              -- layout_gravity="center";
              layout_height="fill";
              layout_width="fill";
              {
                TextView;
                gravity="center";
                layout_width="fill";
                id="texqt";
                textColor="#000000";
                -- hintTextColor="#000000";
                textSize="20sp";
                --   layout_gravity="center";
                layout_marginTop="0dp";
                Hint="要生成的文字";
                Typeface=字体("Product");
              };
            };
          };
        };
        {
          LinearLayout;
          orientation="vertical";
          gravity="top|center";
          layout_height="fill";
          layout_width="fill";
          {
            LinearLayout;
            id="文字";
            layout_width="match_parent",
            orientation="vertical";
            {
              CardView,
              layout_width="match_parent",
              -- layout_height="56dp",
              cardElevation="0dp",
              radius="8dp";
              --  layout_marginTop='0dp';
              layout_margin="16dp";
              Elevation="0dp";
              background=卡片;
              {
                EditText;
                id="ed";
                --   layout_height="56dp",
                --  layout_marginTop="3%h";
                layout_width="fill";
                Hint="请输入你想说的话";
                background=卡片;
                layout_width="fill";
                textSize="17sp";
                Typeface=字体("Product");
                padding='18dp';
                textColor=文字;
                hintTextColor=文字123;
                --layout_height="-2";
              };
            };
          {
            CardView,
            layout_width="match_parent",
            layout_height="56dp",
            cardElevation="0dp",
            radius="8dp";
            layout_marginTop='0dp';
            layout_margin="16dp";
            Elevation="0dp";
            background=卡片;

            {
              TextView;
              -- layout_width='wrap';
              layout_height='fill';
              layout_margin='18dp';
              Gravity='left|center';
              --  layout_gravity="left|center";
              textColor=文字;
              text='文本居中';
              textSize='17sp';
            };
            {
              Switch;
              layout_gravity='right|center';
              id="tec";
              layout_marginRight='8dp';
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
                text='字号：20sp';
                layout_marginLeft='18dp';
                layout_margin='8dp';
                id="tsize";
              };
              {
                SeekBar;
                layout_margin='8dp';
                layout_marginTop="0dp";
                id='seek';
                layout_width='fill';--布局宽度
                max="60";
                progress="20";
              },
            },
          },

          {
            CardView;
            layout_margin='16dp';
            -- layout_marginTop='0dp';
            layout_gravity='center';
            CardElevation='-1';
            layout_width='fill';
            --CardBackgroundColor='#00000000';
            layout_height='56dp';
            radius='8dp';
            BackgroundColor=卡片;
            id='romasd';
            layout_marginTop="0dp";
            {
              ImageView;
              src="png/format_color_text_black.png";
              layout_width='25dp';
              layout_height='25dp';
              layout_gravity='left|center';
              layout_margin='8dp';
              ColorFilter=文字;--给图标上色
            };
            {
              EditText;
              layout_width='-1';
              layout_height='fill';
              layout_marginLeft='52dp';
              Gravity='left|center';
              textColor=文字;
              hintTextColor=文字123;
              singleLine=true;--设置单行输入
              hint="文字色 例:#ffff0000",
              id="文字色",
              backgroundColor=0,
              Typeface=字体("Product2");
              textSize='16dp';
            };
            {
              LinearLayout;
              orientation="vertical";
              gravity="center";
              layout_height="56dp";
              layout_width="56dp";
              layout_gravity='right|center';
              BackgroundColor=卡片;
              layout_marginRight="56dp";
              {
                LinearLayout;
                orientation="vertical";
                gravity="center";
                layout_height="56dp";
                layout_width="56dp";
                layout_gravity='right|center';
                id='文字色按钮';
                {
                  ImageView;
                  src='png/qwe.png';
                  layout_width='25dp';
                  layout_height='25dp';
                  --  layout_gravity='right|center';
                  -- layout_margin='8dp';
                  ColorFilter=文字;--给图标上色             
                };
              };
            };
            {
              Button;
              layout_width="2";
              layout_marginTop="-0%w";
              layout_height="fill";
              --  layout_gravity="center_horizontal";
              backgroundColor="#FFDCDCDC";
              layout_gravity='right|center';
              layout_marginRight="56dp";
              style="?android:attr/borderlessButtonStyle";
            };
            {
              LinearLayout;
              orientation="vertical";
              gravity="center";
              layout_height="56dp";
              layout_width="56dp";
              layout_gravity='right|center';
              BackgroundColor=卡片;
              {
                LinearLayout;
                orientation="vertical";
                gravity="center";
                layout_height="56dp";
                layout_width="56dp";
                layout_gravity='right|center';
                id='取色器';
                {
                  ImageView;
                  src='png/colorize_black.png';
                  layout_width='25dp';
                  layout_height='25dp';
                  -- layout_gravity='right|center';
                  --  layout_margin='8dp';
                  ColorFilter=文字;--给图标上色
                };
              };
            };
          };
          };
          {
            CardView;
            layout_margin='16dp';
            -- layout_marginTop='0dp';
            layout_gravity='center';
            CardElevation='-1';
            layout_width='fill';
            --CardBackgroundColor='#00000000';
            layout_height='56dp';
            radius='8dp';
            BackgroundColor=卡片;
            id='romasd';
            layout_marginTop="0dp";
            {
              ImageView;
              src="png/style_black.png";
              layout_width='25dp';
              layout_height='25dp';
              layout_gravity='left|center';
              layout_margin='8dp';
              ColorFilter=文字;--给图标上色
            };
            {
              TextView;
              -- layout_width='wrap';
              layout_height='fill';
              layout_marginLeft='52dp';
              Gravity='left|center';
              textColor=文字;
              text="设置背景";
              Typeface=字体("Product2");
              textSize='17sp';
            };
            {
              ImageView;
              src='png/chevron_right.png';
              layout_width='25dp';
              layout_height='25dp';
              layout_gravity='right|center';
              layout_margin='8dp';
              ColorFilter=0xFF212121;--给图标上色]]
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
                text='高度：120dp';
                layout_marginLeft='18dp';
                layout_margin='8dp';
                id="高度调整显示";
              };
              {
                SeekBar;
                layout_margin='8dp';
                layout_marginTop="0dp";
                id='高度调整';
                layout_width='fill';--布局宽度
                --[[  max="60";
                progress="20";]]
              },
            },
          },
          {
            LinearLayout;
            orientation="horizontal";
            layout_gravity="center";
            Gravity="center",
            layout_width='60dp';--卡片宽度
            layout_height='60dp';--卡片高
            layout_margin='20dp';--卡片圆角
            layout_gravity="right|bottom";
            --   id="fx";
            {
              ImageView;
              layout_margin="10dp";
              -- layout_marginLeft="36dp";
              layout_width="27dp";
              ColorFilter=0xffffffff;--给图标上色
              layout_gravity="center";
              --    src="png/qwe.png";
              layout_height="27dp";
            };
          };
        };
      };
    };
    {
      CardView;--卡片控件
      id="generate";
      layout_gravity="right|bottom";
      -- layout_weight=1,
      CardElevation='3dp';--卡片阴影
      layout_width='60dp';--卡片宽度
      layout_height='60dp';--卡片高
      radius='30dp';--卡片圆角
      layout_margin='20dp';--卡片圆角
      CardBackgroundColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");--卡片背景颜色--#F17F42
      {
        LinearLayout;
        orientation="horizontal";
        layout_gravity="center";
        Gravity="center",
        id="fx";
        {
          ImageView;
          layout_margin="10dp";
          -- layout_marginLeft="36dp";
          layout_width="27dp";
          ColorFilter=0xffffffff;--给图标上色
          layout_gravity="center";
          src="png/qwe.png";
          layout_height="27dp";
        };
      };
    };
  };
};
activity.setContentView(loadlayout(布局))
function 控件隐藏(控件ID)
  --设置高度
  linearParams = 控件ID.getLayoutParams()
  linearParams.height =0
  控件ID.setLayoutParams(linearParams)
end
if 返回数据=="纯色图生成" then
  控件隐藏(文字)
end
高度调整.setMax(640)
高度调整.setProgress(120)
--bm.setImageBitmap(bitmp)
--bm.setImageBitmap(loadbitmap(bitmp))
--sdcard=Environment.getExternalStorageDirectory().getAbsolutePath().."/"
sdcard="/sdcard/Asd box/picture/"
texqt.getPaint().setTypeface(Typeface.DEFAULT_BOLD) --字体加粗

--使弹出的输入法不影响布局
activity.getWindow().setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_PAN);




function Sharing(path)
  import "android.webkit.MimeTypeMap"
  import "android.content.Intent"
  import "android.net.Uri"
  import "java.io.File"
  FileName=tostring(File(path).Name)
  ExtensionName=FileName:match("%.(.+)")
  Mime=MimeTypeMap.getSingleton().getMimeTypeFromExtension(ExtensionName)
  intent = Intent();
  intent.setAction(Intent.ACTION_SEND);
  intent.setType(Mime);
  file = File(path);
  uri = Uri.fromFile(file);
  intent.putExtra(Intent.EXTRA_STREAM,uri);
  intent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
  activity.startActivity(Intent.createChooser(intent, "分享到:"));
end






function savepng(bitmap,name,质量)
  local f=File(sdcard..name)
  local path=BufferedOutputStream(FileOutputStream(f))
  bitmap.compress(Bitmap.CompressFormat.JPEG,质量,path)
end





function 保存分享()
  bit.fullScroll(ScrollView.FOCUS_DOWN);
  view=jj
  view.destroyDrawingCache();
  view.setDrawingCacheEnabled(true);
  view.buildDrawingCache();
  bmp = view.getDrawingCache();
  cg=
  {
    CardView,
    layout_width="fill",
    layout_height="36dp",
    --  background="#b6000000",
    backgroundColor=背景;
    id="yuxuanpop",
    {
      ScrollView,
      layout_width="fill",
      layout_height="wrap",
      {
        LinearLayout;
        -- layout_height="fill";
        orientation="vertical";
        layout_width="fill";
        gravity="center";--重力
        backgroundColor="#00000000";--背景色
        {
          CardView;
          layout_width="160dp";
          layout_height="44dp";
          radius="22dp";
          background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
          layout_margin="30dp";
          --  layout_marginTop='0dp';
          Elevation="1dp";
          layout_gravity="center";
          {
            LinearLayout;
            layout_height="fill";
            layout_width="fill";
            id="保存J100";
            Gravity='center';
            {
              TextView;

              textSize="16sp";
              --   paddingRight="16dp";
              -- paddingLeft="16dp";
              Typeface=字体("Product");
              --paddingTop="8dp";
              layout_gravity="center";
              -- paddingBottom="8dp";
              Text="保存(JPEG，100)";
              textColor=0xffffffff;
              -- BackgroundDrawable=activity.Resources.getDrawable(ripples).setColor(ColorStateList(int[0].class{int{}},int{bwz}));
            };
          };
        };

        {
          CardView;
          layout_width="160dp";
          layout_height="44dp";
          radius="22dp";
          background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
          layout_margin="30dp";
          layout_marginTop='0dp';
          Elevation="1dp";
          layout_gravity="center";
          {
            LinearLayout;
            layout_height="fill";
            layout_width="fill";
            id="保存J95";
            Gravity='center';
            {
              TextView;

              textSize="16sp";
              --   paddingRight="16dp";
              -- paddingLeft="16dp";
              Typeface=字体("Product");
              --paddingTop="8dp";
              layout_gravity="center";
              -- paddingBottom="8dp";
              Text="保存(JPEG，95)";
              textColor=0xffffffff;
              -- BackgroundDrawable=activity.Resources.getDrawable(ripples).setColor(ColorStateList(int[0].class{int{}},int{bwz}));
            };
          };
        };

        {
          CardView;
          layout_width="160dp";
          layout_height="44dp";
          radius="22dp";
          background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
          layout_margin="30dp";
          layout_marginTop='0dp';
          Elevation="1dp";
          layout_gravity="center";
          {
            LinearLayout;
            layout_height="fill";
            layout_width="fill";
            id="保存J80";
            Gravity='center';
            {
              TextView;

              textSize="16sp";
              --   paddingRight="16dp";
              -- paddingLeft="16dp";
              Typeface=字体("Product");
              --paddingTop="8dp";
              layout_gravity="center";
              -- paddingBottom="8dp";
              Text="保存(JPEG，80)";
              textColor=0xffffffff;
              -- BackgroundDrawable=activity.Resources.getDrawable(ripples).setColor(ColorStateList(int[0].class{int{}},int{bwz}));
            };
          };
        };

        {
          CardView;
          layout_width="160dp";
          layout_height="44dp";
          radius="22dp";
          background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
          layout_margin="30dp";
          layout_marginTop='0dp';
          Elevation="1dp";
          layout_gravity="center";
          {
            LinearLayout;
            layout_height="fill";
            layout_width="fill";
            id="保存J70";
            Gravity='center';
            {
              TextView;

              textSize="16sp";
              --   paddingRight="16dp";
              -- paddingLeft="16dp";
              Typeface=字体("Product");
              --paddingTop="8dp";
              layout_gravity="center";
              -- paddingBottom="8dp";
              Text="保存(JPEG，70)";
              textColor=0xffffffff;
              -- BackgroundDrawable=activity.Resources.getDrawable(ripples).setColor(ColorStateList(int[0].class{int{}},int{bwz}));
            };
          };
        };

        {
          CardView;
          layout_width="160dp";
          layout_height="44dp";
          radius="22dp";
          background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
          layout_margin="30dp";
          layout_marginTop='0dp';
          Elevation="1dp";
          layout_gravity="center";
          {
            LinearLayout;
            layout_height="fill";
            layout_width="fill";
            id="保存J50";
            Gravity='center';
            {
              TextView;

              textSize="16sp";
              --   paddingRight="16dp";
              -- paddingLeft="16dp";
              Typeface=字体("Product");
              --paddingTop="8dp";
              layout_gravity="center";
              -- paddingBottom="8dp";
              Text="保存(JPEG，50)";
              textColor=0xffffffff;
              -- BackgroundDrawable=activity.Resources.getDrawable(ripples).setColor(ColorStateList(int[0].class{int{}},int{bwz}));
            };
          };
        };
        {
          CardView;
          layout_width="160dp";
          layout_height="44dp";
          radius="22dp";
          background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
          layout_margin="30dp";
          layout_marginTop='0dp';
          Elevation="1dp";
          layout_gravity="center";
          {
            LinearLayout;
            layout_height="fill";
            layout_width="fill";
            id="分享";
            Gravity='center';
            {
              TextView;

              textSize="16sp";
              --   paddingRight="16dp";
              -- paddingLeft="16dp";
              Typeface=字体("Product");
              --paddingTop="8dp";
              layout_gravity="center";
              -- paddingBottom="8dp";
              Text="分享(JPEG，70)";
              textColor=0xffffffff;
              -- BackgroundDrawable=activity.Resources.getDrawable(ripples).setColor(ColorStateList(int[0].class{int{}},int{bwz}));
            };
          };
        };
        {
          CardView;
          layout_width="160dp";
          layout_height="44dp";
          radius="22dp";
          background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
          layout_margin="30dp";
          layout_marginTop='0dp';
          Elevation="1dp";
          layout_gravity="center";
          {
            LinearLayout;
            layout_height="fill";
            layout_width="fill";
            id="返回";
            Gravity='center';
            {
              TextView;

              textSize="16sp";
              --   paddingRight="16dp";
              -- paddingLeft="16dp";
              Typeface=字体("Product");
              --paddingTop="8dp";
              layout_gravity="center";
              -- paddingBottom="8dp";
              Text="返回";
              textColor=0xffffffff;
              -- BackgroundDrawable=activity.Resources.getDrawable(ripples).setColor(ColorStateList(int[0].class{int{}},int{bwz}));
            };
          };
        };
      };
    };
  };
  -- activity.setContentView(loadlayout(cg))

  import "android.graphics.drawable.*"
  import "android.graphics.drawable.GradientDrawable"
  import "android.view.animation.TranslateAnimation"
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
  --修复bug,千万不能删
  pop.setBackgroundDrawable(BitmapDrawable(loadbitmap("1.jpg")))
  --设置pop可获得焦点
  pop.setFocusable(true)
  --设置pop可触摸
  pop.setTouchable(true)
  --设置弹窗显示位置
  pop.showAtLocation(view,Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL,0,0)



  --上升动画
  --相关参数，请自行手册查询
  --定义动画,500为上升高度
  yuxuandh3=TranslateAnimation(0,0,activity.height,0)
  --动画时间，也就是上升动画的快慢
  yuxuandh3.setDuration(230)
  --动画开始执行
  yuxuanpop.startAnimation(yuxuandh3);
  --动画结束回调
  波纹(返回,0xFF7F7F7F)
  波纹(保存J100,0xFF7F7F7F)
  波纹(保存J95,0xFF7F7F7F)
  波纹(保存J80,0xFF7F7F7F)
  波纹(保存J70,0xFF7F7F7F)
  波纹(保存J50,0xFF7F7F7F)
  波纹(分享,0xFF7F7F7F)
  function 执行动画并保存(质量)
    yuxuandh4=TranslateAnimation(0,0,0,activity.height)
    yuxuandh4.setDuration(230)
    yuxuanpop.startAnimation(yuxuandh4);
    import "android.view.animation.Animation$AnimationListener"
    yuxuandh4.setAnimationListener(AnimationListener{
      onAnimationEnd=function()
        pop.dismiss()
        model_time=tostring(os.date("%Y-%m-%d-%H:%M"))
        savepng(bmp,--[[tostring(ed.getText())..]]model_time.."文字转图.png",质量)
        print("保存好了")
        --  Sharing(sdcard.."jccg.png")
      end})
  end
  保存J100.onClick=function()
    执行动画并保存(100)
  end
  保存J95.onClick=function()
    执行动画并保存(95)
  end
  保存J80.onClick=function()
    执行动画并保存(80)
  end
  保存J70.onClick=function()
    执行动画并保存(95)
  end
  保存J50.onClick=function()
    执行动画并保存(50)
  end
  分享.onClick=function()
    yuxuandh4=TranslateAnimation(0,0,0,activity.height)
    yuxuandh4.setDuration(230)
    yuxuanpop.startAnimation(yuxuandh4);
    import "android.view.animation.Animation$AnimationListener"
    yuxuandh4.setAnimationListener(AnimationListener{
      onAnimationEnd=function()
        pop.dismiss()
        model_time=tostring(os.date("%Y-%m-%d-%H:%M"))
        savepng(bmp,--[[tostring(ed.getText())..]]model_time.."文字转图.png",70)
        Sharing(sdcard..--[[tostring(ed.getText())..]]model_time.."文字转图.png")
      end})
  end
  返回.onClick=function()
    yuxuandh4=TranslateAnimation(0,0,0,activity.height)
    yuxuandh4.setDuration(230)
    yuxuanpop.startAnimation(yuxuandh4);
    import "android.view.animation.Animation$AnimationListener"
    yuxuandh4.setAnimationListener(AnimationListener{
      onAnimationEnd=function()
        pop.dismiss()
      end})
  end

end




ed.addTextChangedListener{
  onTextChanged=function(s)
    texqt.Text=tostring(ed.getText())
  end}

fx.onClick=function(view)
  task(1,保存分享)
end

tec.setOnCheckedChangeListener{
  onCheckedChanged=function(g,c)
    if c==true then
      --print("已开启")
      texqt.setGravity(Gravity.CENTER_HORIZONTAL | Gravity.CENTER_VERTICAL);
     else
      texqt.setGravity(Gravity.TOP);
    end
  end}




seek.setOnSeekBarChangeListener{
  onStartTrackingTouch=function()
    --开始拖动
  end,
  onProgressChanged=function()
    --状态改变
    tsize.setText(tostring("字号："..seek.getProgress().."sp"))
    texqt.setTextSize(tonumber(seek.getProgress())) --设置字体大小

  end,
  onStopTrackingTouch=function()
    --停止拖动
  end,}
function dp2px(dpValue)
  local scale = activity.getResources().getDisplayMetrics().scaledDensity
  return dpValue * scale + 0.5
end

高度调整.setOnSeekBarChangeListener{
  onStartTrackingTouch=function()
    --开始拖动
  end,
  onProgressChanged=function()
    --状态改变
    高度调整显示.setText(tostring("高度："..高度调整.getProgress().."dp"))
    --设置高度
    linearParams = jj.getLayoutParams()
    linearParams.height = dp2px(高度调整.getProgress())
    jj.setLayoutParams(linearParams)
    -- texqt.setTextSize(tonumber(seek.getProgress())) --设置字体大小
  end,
  onStopTrackingTouch=function()
    --停止拖动
  end,}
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
import "mods.tabfunc"--存储功能
取色器.onClick=function(v)
  --运行代码(runfunc("取色器"))
  activity.newActivity('quse')
end
activity.ActionBar.hide()
波纹(Sideslip,0xFF7F7F7F)
波纹(fx,0xFF7F7F7F)
波纹(取色器,0xFF7F7F7F)
波纹(文字色按钮,0xFF7F7F7F)

import "com.nirenr.Color"
import "android.graphics.Color"
--menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
--Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
tec.setChecked(true)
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

拖动条颜色(高度调整,Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")))
拖动条颜色(seek,Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")))
if 夜间模式=="打开" then
 else
  import "com.nirenr.Color"
  import "android.graphics.Color"
  --menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
  Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

end
文字色按钮.onClick=function()
  if 文字色.text=="" then
    texqt.setTextColor(Color.parseColor("#000000"))
   else
    texqt.setTextColor(Color.parseColor(文字色.text))
  end
  --    texqt.sethintTextColor(Color.parseColor(文字色.text))
end
romasd.onClick=function()
  pop=PopupMenu(activity,romasd)
  menu=pop.Menu
  menu.add("设置为纯色").onMenuItemClick=function(a)
    --输入对话框（自定义布局对话框，带输入框的）
    InputLayout={
      LinearLayout;
      orientation="horizontal";--重力属性
      Focusable=true,--可聚焦
      FocusableInTouchMode=true,--可聚焦在触摸模式下，可变色
      layout_height="fill";
      layout_width="fill";
      {
        EditText;--编辑框控件
        id="text";
        -- layout_width='86%w';--编辑框宽度
        layout_width="-1";
        layout_margin='8dp';--布局边距
        layout_gravity="center",--重力属性
        Hint='背景色 例:#ffff0000';--设置编辑框为空时的提示文字
        layout_weight="1";
      };
      {
        Button;
        layout_width="72dp";
        text="取色器";
        id="取色器";
        gravity='center';--默认居中
        textColor="#FFffffff";
        onClick=function()
          activity.newActivity('quse')
        end
      };
    };

    AlertDialog.Builder(this)
    .setTitle("设置背景色")--设置标题
    .setView(loadlayout(InputLayout))--设置布局
    .setPositiveButton("确定",function(v)--设置积极按钮
      jjImageView.setBackgroundColor(Color.parseColor(text.Text));
    end)
    .setNegativeButton("取消",nil)--设置消极按钮
    .show()--显示弹窗
  end
  menu.add("设置为图片").onMenuItemClick=function(a)
    --[[import "UriToFilePath"
ChooseFile("jpg",function(path,uri)
  print(uri)
  --设置的图片也可以输入路径
jj.setImageBitmap(loadbitmap(path))
  end)]]
    --[[ import "android.content.Intent"
    local intent= Intent(Intent.ACTION_PICK)
    intent.setType("image/*")
    this.startActivityForResult(intent, 1)]]
    -------
    print("暂时不支持")
  end
  pop.show()--显示@音六站长～
end
--[[w=activity.width
h=activity.height
function onActivityResult(requestCode,resultCode,intent)
  if intent then
    bit=nil
    uri=tostring(intent.getData())--轉成字符串

    local cursor=this.getContentResolver ().query(intent.getData(), nil, nil, nil, nil)
    cursor.moveToFirst()
    local curcoulumn=cursor.getColumnIndex(MediaStore.Images.ImageColumns.DATA)
    local curstring=cursor.getString(curcoulumn)
    ActivityResultBitmap=BitmapFactory.decodeFile(curstring)
    if ActivityResultBitmap then
      if ActivityResultBitmap.width>w then
        local o,i=ActivityResultBitmap.width,ActivityResultBitmap.height
        local s=w/o
        ActivityResultBitmap=Bitmap.createScaledBitmap(ActivityResultBitmap,o*s,i*s,false)
      end

      jjImageView.setImageBitmap(ActivityResultBitmap)
     
    end
  end
  return true
end]]