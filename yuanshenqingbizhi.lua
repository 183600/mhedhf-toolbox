require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
import "java.io.*"
import "android.graphics.*"
function setBgImg(bitmap)
  resour=activity.getBaseContext().getResources();
  --//设置桌面背景
  activity.setWallpaper(bitmap);
end

--渐变
import "android.graphics.drawable.GradientDrawable"


function 纵渐变(left_jb,right_jb,id)
  drawable = GradientDrawable(GradientDrawable.Orientation.BOTTOM_TOP,{
    right_jb,--底色
    left_jb,--顶色
  });
  id.setBackgroundDrawable(drawable)
end
--隐藏状态栏
activity.getWindow().setFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN, WindowManager.LayoutParams.FLAG_FULLSCREEN);
--导航栏
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_NAVIGATION)
import "android.renderscript.Element"
import "android.renderscript.Allocation"
import "android.renderscript.RenderScript"
import "android.graphics.Bitmap"
import "android.renderscript.ScriptIntrinsicBlur"
import "android.graphics.Matrix"

function 高斯模糊(id,tp,radius1,radius2)
  function blur( context, bitmap, blurRadius)
    renderScript = RenderScript.create(context);
    blurScript = ScriptIntrinsicBlur.create(renderScript, Element.U8_4(renderScript));
    inAllocation = Allocation.createFromBitmap(renderScript, bitmap);
    outputBitmap = bitmap;
    outAllocation = Allocation.createTyped(renderScript, inAllocation.getType());
    blurScript.setRadius(blurRadius);
    blurScript.setInput(inAllocation);
    blurScript.forEach(outAllocation);
    outAllocation.copyTo(outputBitmap);
    inAllocation.destroy();
    outAllocation.destroy();
    renderScript.destroy();
    blurScript.destroy();
    return outputBitmap;
  end
  function zoomBitmap(bitmap,scale)
    w = bitmap.getWidth();
    h = bitmap.getHeight();
    matrix = Matrix();
    matrix.postScale(scale, scale);
    bitmap = Bitmap.createBitmap(bitmap, 0, 0, w, h, matrix, true);
    return bitmap;
  end
  function blurAndZoom(context,bitmap,blurRadius,scale)
    return zoomBitmap(blur(context,zoomBitmap(bitmap, 1 / scale), blurRadius), scale);
  end
  id.setImageBitmap(blurAndZoom(activity,tp,radius1,radius2))
end

w=activity.width
h=activity.height
function onActivityResult(requestCode,resultCode,intent)
  if intent then
    --  activity.recreate()--重构activity
    import "android.provider.MediaStore"
    import "android.graphics.BitmapFactory"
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
      bm.setImageBitmap(ActivityResultBitmap)
      zbg=ActivityResultBitmap.height
      zbk=ActivityResultBitmap.width
      y=ActivityResultBitmap.getPixel(zbk/2,zbg/2)
      jj.backgroundColor=y

      --调用渐变函数
      纵渐变(0x00000000,y,淡化阴影)

      -- 状态栏遮罩.backgroundColor=y
      --高斯模糊(状态栏遮罩,ActivityResultBitmap,16,2)
    end
  end
  return true
end
function getwh(view)
  view.measure(View.MeasureSpec.makeMeasureSpec(0,View.MeasureSpec.UNSPECIFIED),View.MeasureSpec.makeMeasureSpec(0,View.MeasureSpec.UNSPECIFIED));
  height =view.getMeasuredHeight();
  width =view.getMeasuredWidth();
  return width,height
end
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
  activity.setTheme(android.R.style.Theme_Material)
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
状态栏高度=activity.getResources().getDimensionPixelSize(luajava.bindClass("com.android.internal.R$dimen")().status_bar_height)
布局=
{
  FrameLayout;
  {
    LinearLayout;
    orientation="vertical";
    -- background="#FFFFFFFF";
    layout_height="fill";
    layout_width="fill";
    {
      FrameLayout;
      layout_height="fill";
      layout_width="fill";
      id="背景";

      {
        FrameLayout;
        --orientation="vertical";
        id="jj";
        layout_width="fill";
        -- background="#ffffffff";
        layout_height="fill";
        --   gravity="center";
        {
          ImageView;
          id="bm2";
          layout_width="fill";
          --   src="/storage/emulated/0/DCIM/Camera/IMG_20200405_092155.jpg";
          layout_height="fill";
          scaleType="centerCrop";
        };
        {
          LinearLayout;
          layout_height="fill";
          layout_width="fill";
          orientation="vertical";

          --[[  {
              LinearLayout;
              orientation="vertical";
              background="#63000000";
              layout_height=状态栏高度;
              layout_width="fill";
              id="状态栏遮罩";
              Elevation="3dp";
            };
          ]]
          {
            CardView;
            radius="0dp";
            -- layout_margin="16dp";
            layout_height="32%h";
            layout_width="fill";
            Elevation="0dp";
            id="j2";
            background=卡片;
            {
              ImageView;
              id="bm";
              layout_width="fill";
              --   src="/storage/emulated/0/DCIM/Camera/IMG_20200405_092155.jpg";
              --layout_height="wrap_content";
              scaleType="center";
            };
            {
              FrameLayout;
              --  layout_height="fill";
              layout_width="fill";
              layout_gravity="bottom";
              -- gravity="bottom";
              {
                LinearLayout;
                layout_height="48dp";
                layout_width="fill";
                id="淡化阴影";
                layout_gravity="bottom";
              };
              {
                LinearLayout;
                layout_height="6dp";
                layout_width="fill";
                id="阴影向上";
                layout_gravity="bottom";
              };
            };
          };
          {
            LinearLayout;
            layout_height="6dp";
            layout_width="fill";
            id="阴影";
            layout_gravity="bottom";
          };
          {
            LinearLayout;
            gravity="center";
            -- layout_gravity="center";
            layout_height="0";
            layout_width="0";
            {
              TextView;
              gravity="center";
              layout_width="fill";
              id="text";
              textColor="#000000";
              hintTextColor="#000000";
              textSize="20sp";
              --   layout_gravity="center";
              layout_marginTop="0dp";
              Hint="亲，记个仇吧！";
              Typeface=字体("Product");
            };
          };
        };
      };
      {
        LinearLayout;
        orientation="vertical";
        layout_gravity="bottom";
        gravity="bottom|center";
        layout_height="wrap_content";
        layout_width="fill";

          --  gravity="bottom|center";
          {
            LinearLayout;
            orientation="vertical";
            layout_gravity="bottom";
            gravity="bottom|center";
            --  layout_height="fill";
            layout_width="fill";
            layout_height="-1";
            background=卡片;
            Elevation='0dp';            
        {
          ScrollView,
          layout_width="fill",
          layout_height="wrap_content",
          layout_gravity="bottom";
            {
              LinearLayout;
              orientation="vertical";
              layout_gravity="bottom";
              gravity="bottom|center";
              layout_height="wrap_content";
              layout_width="fill";
              background=卡片;
              {
                CardView;
                layout_margin="16dp";
                -- layout_marginTop="0dp";
                layout_gravity='center';
                CardElevation='-1';
                layout_width='fill';
                layout_height='24dp';
                --CardBackgroundColor='#00000000';
                radius='8dp';
                background=卡片;
                id="阴影设置按钮";
                --  id='阴影设置';
                --[[ {
                  ImageView;
                  src='png/home_black.png';
                  layout_width='25dp';
                  layout_height='25dp';
                  layout_gravity='left|center';
                  layout_margin='8dp';
                  ColorFilter=文字;--给图标上色
                };]]
                {
                  TextView;
                  -- layout_width='wrap';
                  layout_height='fill';
                  layout_marginLeft='12dp';
                  Gravity='left|center';
                  textColor=文字;
                  text='阴影设置';
                  textSize='17sp';
                };
                {
                  TextView;
                  layout_gravity='right|center';
                  id="阴影设置";
                  text='普通阴影(向下)';
                  textColor=文字;
                  --   textSize='12sp';
                  layout_marginRight='6dp';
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
                layout_margin="10dp";
                layout_marginTop="0dp";
                {
                  LinearLayout;--线性布局
                  Orientation='horizontal';--布局方向
                  layout_width='fill';--布局宽度
                  layout_height='fill';--布局高度
                  {
                    TextView;
                    textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
                    text='顶距：';
                    layout_marginLeft='12dp';
                    id="tsize";
                  };
                  {
                    SeekBar;
                    layout_margin='8dp';
                    layout_marginTop="0dp";
                    id='高度';
                    layout_width='fill';--布局宽度
                    max="160";
                    progress="0";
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
                layout_margin="10dp";
                layout_marginTop="0dp";
                {
                  LinearLayout;--线性布局
                  Orientation='horizontal';--布局方向
                  layout_width='fill';--布局宽度
                  layout_height='fill';--布局高度
                  {
                    TextView;
                    textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
                    text='主图高度：15';
                    layout_marginLeft='12dp';
                    id="主图高度tsize";
                  };
                  {
                    SeekBar;
                    layout_margin='8dp';
                    layout_marginTop="0dp";
                    id='主图高度';
                    layout_width='fill';--布局宽度
                    max=activity.height;
                    --  progress="0";
                  },
                },
              },
              {
                LinearLayout;
                orientation="horizontal";
                layout_width='fill';--布局宽度
                layout_height='fill';--布局高度
                layout_gravity="bottom";
                gravity="right";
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
                    id="选择图片";
                    {
                      ImageView;
                      layout_margin="10dp";
                      -- layout_marginLeft="36dp";
                      layout_width="27dp";
                      ColorFilter=0xffffffff;--给图标上色
                      layout_gravity="center";
                      src="png/image_black.png";
                      layout_height="27dp";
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
                  layout_marginLeft="10dp";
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
          };
        };
      };
    };
  };
};
activity.setContentView(loadlayout(布局))
--导入包
import "android.content.Context"

function getwh(view)
  view.measure(View.MeasureSpec.makeMeasureSpec(0,View.MeasureSpec.UNSPECIFIED),View.MeasureSpec.makeMeasureSpec(0,View.MeasureSpec.UNSPECIFIED));
  height =view.getMeasuredHeight();
  width =view.getMeasuredWidth();
  return height
end
j2高=getwh(j2)
--主图高度.setProgress(j2高)
--activity.setContentView(loadlayout"emojlay")


--bm.setImageBitmap(bitmp)
--bm.setImageBitmap(loadbitmap(bitmp))
--sdcard=Environment.getExternalStorageDirectory().getAbsolutePath().."/"
sdcard="/sdcard/Mhedhf box/picture/"
text.getPaint().setTypeface(Typeface.DEFAULT_BOLD) --字体加粗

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
  --  bit.fullScroll(ScrollView.FOCUS_DOWN);
  --bm.setImageBitmap(圆形图片(获取控件图片(j2)))
  view=jj
  view.destroyDrawingCache();
  view.setDrawingCacheEnabled(true);
  view.buildDrawingCache();
  bmp = view.getDrawingCache();
  pop=PopupMenu(activity,fx)
  menu=pop.Menu
  menu.add("保存").onMenuItemClick=function(a)


    --bmp=获取控件图片(jj)
    cg=
    {
      CardView,
      layout_width="fill",
      layout_height="36dp",
      --  background="#b6000000",
      backgroundColor=背景2;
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
    -- 波纹(分享,0xFF7F7F7F)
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
  menu.add("分享").onMenuItemClick=function(a)
    model_time=tostring(os.date("%Y-%m-%d-%H:%M"))
    savepng(bmp,--[[tostring(ed.getText())..]]model_time.."文字转图.png",70)
    Sharing(sdcard..--[[tostring(ed.getText())..]]model_time.."文字转图.png")
  end
  menu.add("设置为壁纸").onMenuItemClick=function(a)
    if pcall(setBgImg,bmp) then
      print("设置成功")
     else
      print("设置失败")
    end
  end
  pop.show()--显示@音六站长～
end

--[[ed.addTextChangedListener{
  onTextChanged=function(s)
    text.Text=tostring(ed.getText())
  end}]]

fx.onClick=function(view)
  task(1,保存分享)
end
选择图片.onClick=function()
  --导入包
  import "android.content.Context"
  import "android.content.Intent"
  local intent= Intent(Intent.ACTION_PICK)
  intent.setType("image/*")
  this.startActivityForResult(intent, 1)

end

--[[tec.setOnCheckedChangeListener{
  onCheckedChanged=function(g,c)
    if c==true then
      --控件可视
      状态栏遮罩.setVisibility(View.VISIBLE)
     else
      --控件不可视
      状态栏遮罩.setVisibility(View.INVISIBLE)
    end
  end}
]]



高度.setOnSeekBarChangeListener{
  onStartTrackingTouch=function()
    --开始拖动
  end,
  onProgressChanged=function()
    --状态改变
    tsize.setText(tostring("顶距："..高度.getProgress().."px"))
    --  text.setTextSize(tonumber(高度.getProgress())) --设置字体大小
    j2.setTranslationY(高度.getProgress())
    淡化阴影.setTranslationY(高度.getProgress())
    阴影.setTranslationY(高度.getProgress())
    阴影向上.setTranslationY(高度.getProgress())
  end,
  onStopTrackingTouch=function()
    --停止拖动
  end,}

function dp2px(dpValue)
  local scale = activity.getResources().getDisplayMetrics().scaledDensity
  return dpValue * scale + 0.5
end

主图高度.setOnSeekBarChangeListener{
  onStartTrackingTouch=function()
    --开始拖动
  end,
  onProgressChanged=function()
    --状态改变
    主图高度tsize.setText(tostring("主图高度："..主图高度.getProgress()+j2高.."px"))
    --设置高度
    linearParams = j2.getLayoutParams()
    linearParams.height = dp2px(主图高度.getProgress())
    j2.setLayoutParams(linearParams)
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

activity.ActionBar.hide()
波纹(选择图片,0xFF7F7F7F)
波纹(fx,0xFF7F7F7F)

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

拖动条颜色(主图高度,Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")))
--拖动条颜色(模糊程度,Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")))
拖动条颜色(高度,Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")))
if 夜间模式=="打开" then
 else
  import "com.nirenr.Color"
  import "android.graphics.Color"
  --menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
  -- Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

end

--调用渐变函数
纵渐变(0x45000000,0x00000000,阴影)

--调用渐变函数
纵渐变(0x00000000,0x45000000,阴影向上)
阴影设置按钮.onClick=function()
  pop=PopupMenu(activity,阴影设置)
  menu=pop.Menu
  menu.add("普通阴影(向上)").onMenuItemClick=function(a)
    --控件可视
    阴影向上.setVisibility(View.VISIBLE)
    --控件不可视
    淡化阴影.setVisibility(View.INVISIBLE)
    --控件不可视
    阴影.setVisibility(View.INVISIBLE)
    阴影设置.Text="普通阴影(向上)"
  end
  menu.add("普通阴影(向下)").onMenuItemClick=function(a)
    --控件可视
    阴影.setVisibility(View.VISIBLE)
    --控件不可视
    淡化阴影.setVisibility(View.INVISIBLE)
    --控件不可视
    阴影向上.setVisibility(View.INVISIBLE)
    阴影设置.Text="普通阴影(向下)"
  end
  menu.add("淡化阴影").onMenuItemClick=function(a)
    --控件可视
    淡化阴影.setVisibility(View.VISIBLE)
    --控件不可视
    阴影.setVisibility(View.INVISIBLE)
    --控件不可视
    阴影向上.setVisibility(View.INVISIBLE)
    阴影设置.Text="淡化阴影"
  end
  menu.add("无").onMenuItemClick=function(a)
    --控件不可视
    淡化阴影.setVisibility(View.INVISIBLE)
    --控件不可视
    阴影.setVisibility(View.INVISIBLE)
    --控件不可视
    阴影向上.setVisibility(View.INVISIBLE)
    阴影设置.Text="无"
  end
  pop.show()--显示@音六站长～
end
--控件可视
阴影.setVisibility(View.VISIBLE)
--控件不可视
淡化阴影.setVisibility(View.INVISIBLE)
--控件不可视
阴影向上.setVisibility(View.INVISIBLE)