import "java.io.*"
import "android.graphics.*"

返回数据=...
布局=
{
  LinearLayout;
  orientation="vertical";
  -- background="#FFFFFFFF";
  layout_height="fill";
  layout_width="fill";
  id='纯色图生成背景LinearLayout';
  background=背景3,
          {
      LinearLayout;--线性布局
      id='标题栏承载器';
      layout_width='fill';--布局宽度
      Orientation='vertical';--布局方向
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
        {
          LinearLayout;
          --orientation="vertical";
          background="#ffff0000";
          layout_height="72dp";
          layout_width="72dp";
          id="结果5";
        };
      };
        {
          LinearLayout;
          orientation="vertical";
          gravity="top|center";
          layout_height="fill";
          layout_width="fill";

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
              EditText;
              layout_width='-1';
              layout_height='fill';
              layout_marginLeft='52dp';
              Gravity='left|center';
              textColor=文字;
              hintTextColor=文字123;
              singleLine=true;--设置单行输入
              hint="背景色 例:#ffff0000",
              id="背景色",
              backgroundColor=0,
              Typeface=字体("Product2");
              textSize='16dp';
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
                FrameLayout;
                layout_width="fill";
                {
                  LinearLayout;--线性布局
                  Orientation='horizontal';--布局方向
                  layout_width='fill';--布局宽度
                  {
                    TextView;
                    textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
                    text='高度：120px';
                    layout_marginLeft='18dp';
                    layout_margin='8dp';
                    id="高度调整显示";
                  };
                };
                {
                  LinearLayout;--线性布局
                  Orientation='horizontal';--布局方向
                  -- layout_width='fill';--布局宽度
                  gravity="right";
                  layout_gravity="right";
                  {
                    TextView;
                    textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
                    text='输入';
                    paddingRight='18dp';
                    padding='8dp';
                    id="高度调整输入";
                  };
                };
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
                FrameLayout;
                layout_width="fill";
                {
                  LinearLayout;--线性布局
                  Orientation='horizontal';--布局方向
                  layout_width='fill';--布局宽度
                  {
                    TextView;
                    textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
                    text='宽度：120px';
                    layout_marginLeft='18dp';
                    layout_margin='8dp';
                    id="宽度调整显示";
                  };
                };
                {
                  LinearLayout;--线性布局
                  Orientation='horizontal';--布局方向
                  -- layout_width='fill';--布局宽度
                  gravity="right";
                  layout_gravity="right";
                  {
                    TextView;
                    textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
                    text='输入';
                    paddingRight='18dp';
                    padding='8dp';
                    id="宽度调整输入";
                  };
                };
              };
              {
                SeekBar;
                layout_margin='8dp';
                layout_marginTop="0dp";
                id='宽度调整';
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
        layout_width='0';--卡片宽度
        layout_height='0';--卡片高
        id="结果3";
      };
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
st=(loadlayout(布局))
标题栏承载器.addView(loadlayout(获取标题栏("纯色图生成",营销号文章生成器背景LinearLayout,返回数据,true)))--添加控件
添加页面到主页(st)--添加控件
--分类查看工具背景外=分类查看工具背景外
背景色.Text="#ffff0000"
function 修改()
  --设置宽度
linearParams = 结果5.getLayoutParams()
linearParams.width =宽度i
结果5.setLayoutParams(linearParams)
--同理设置高度
linearParams = 结果5.getLayoutParams()
linearParams.height =高度i
结果5.setLayoutParams(linearParams)
结果5.setBackgroundColor(Color.parseColor(背景色.Text));
end
function 控件隐藏(控件ID)
  --设置高度
  linearParams = 控件ID.getLayoutParams()
  linearParams.height =0
  控件ID.setLayoutParams(linearParams)
end
if 返回数据=="纯色图生成" then
  控件隐藏(文字)
end
高度调整.setMax(3839)
高度调整.setProgress(599)
高度i=599
宽度调整.setMax(3839)
宽度调整.setProgress(799)
宽度i=799
--bm.setImageBitmap(bitmp)
--bm.setImageBitmap(loadbitmap(bitmp))
--sdcard=Environment.getExternalStorageDirectory().getAbsolutePath().."/"
sdcard="/sdcard/Asd box/picture/"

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
  --bit.fullScroll(ScrollView.FOCUS_DOWN);
  --结果3.addView(加载结果())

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
  修改()
  viewy=结果5
  viewy.destroyDrawingCache();
  viewy.setDrawingCacheEnabled(true);
  viewy.buildDrawingCache();
  bmp = viewy.getDrawingCache();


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





fx.onClick=function(view)
  task(1,保存分享)
end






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
    高度调整显示.setText(tostring("高度："..高度调整.getProgress()+1 .."px"))
    高度i=高度调整.getProgress()+1
  修改()
  end,
  onStopTrackingTouch=function()
    --停止拖动
  end,}
宽度调整.setOnSeekBarChangeListener{
  onStartTrackingTouch=function()
    --开始拖动
  end,
  onProgressChanged=function()
    --状态改变
    宽度调整显示.setText(tostring("宽度："..宽度调整.getProgress()+1 .."px"))
    宽度i=宽度调整.getProgress()+1
  修改()
  end,
  onStopTrackingTouch=function()
    --停止拖动
  end,}
取色器.onClick=function(v)
  运行代码(runfunc("取色器"))
  --activity.newActivity('quse')
end
波纹(fx,0xFF7F7F7F)
波纹(取色器,0xFF7F7F7F)

import "com.nirenr.Color"
import "android.graphics.Color"
--menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
--Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
--tec.setChecked(true)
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
拖动条颜色(宽度调整,Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")))
波纹2({宽度调整输入,高度调整输入},"方",0xFF7F7F7F)
宽度调整输入.onClick=function()
  输入对话框("宽度调整",
  "图片宽度 单位px",
  function()
    if #edit.text==0 then
      print("没有内容")
     elseif edit.text=="0" then
      print("不能为0")
     else
      --状态改变
      宽度调整.Progress=tonumber(edit.text)
      宽度调整显示.setText(tostring("宽度："..edit.text .."px"))
      宽度i=tonumber(edit.text)
  修改()
    end
  end,
  "",
  function(v)end)
end
高度调整输入.onClick=function()
  输入对话框("宽度调整",
  "图片宽度 单位px",
  function()
    if #edit.text==0 then
      print("没有内容")
     elseif edit.text=="0" then
      print("不能为0")
     else
      --状态改变
      高度调整.Progress=tonumber(edit.text)
      高度调整显示.setText(tostring("高度："..edit.text .."px"))
      高度i=tonumber(edit.text)
  修改()
    end
  end,
  "",
  function(v)end)
end