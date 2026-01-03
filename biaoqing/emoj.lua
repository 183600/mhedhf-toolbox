require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
import "java.io.*"
import "android.graphics.*"

--activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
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
   else
    背景=0xFFFAFAFA
    卡片="#FFF0F0F0"
    底栏="#FFffffff"
    文字=0xff2c2c2c 
    文字123=0x8e000000
      顶栏部件=io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")
    顶栏顶栏=io.open("/data/data/"..activity.getPackageName().."/顶栏颜色储存.xml"):read("*a")
  end
夜间模式=io.open("/data/data/"..activity.getPackageName().."/夜间模式.xml"):read("*a")
if 夜间模式=="打开" then
  导航栏=0xFF191919
 else
  导航栏=0xFFFFFFFF
end
activity.getWindow().setNavigationBarColor(导航栏)

--调用例子
 activity背景颜色(背景)
 状态栏颜色=顶栏顶栏
状态栏高度=activity.getResources().getDimensionPixelSize(luajava.bindClass("com.android.internal.R$dimen")().status_bar_height)
状态栏遮罩色="#70000000"
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
--import "mods.tabfunc"--存储功能
--布局表中调用
import "android.graphics.Typeface"
function 字体(t)
  return nil
end
bitmp=...
activity.setContentView(loadlayout"emojlay")


--bm.setImageBitmap(bitmp)
bm.setImageBitmap(loadbitmap(bitmp))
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






function savepng(bitmap,name)
  local f=File(sdcard..name)
  local path=BufferedOutputStream(FileOutputStream(f))
  bitmap.compress(Bitmap.CompressFormat.JPEG,50,path)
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
    id="yuxuanpop",
    {
      LinearLayout;
      layout_height="fill";
      orientation="vertical";
      layout_width="fill";
      gravity="center";--重力
      backgroundColor="#00000000";--背景色

      {
        CardView;
        layout_width="160dp";
        layout_height="44dp";
        radius="8dp";
        background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
        layout_margin="30dp";
        layout_marginTop='0dp';
        Elevation="1dp";
        layout_gravity="center";
        {
          LinearLayout;
          layout_height="fill";
          layout_width="fill";
          id="保存";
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
            Text="保存";
            textColor=0xffffffff;
            -- BackgroundDrawable=activity.Resources.getDrawable(ripples).setColor(ColorStateList(int[0].class{int{}},int{bwz}));
          };
        };
      };
      {
        CardView;
        layout_width="160dp";
        layout_height="44dp";
        radius="8dp";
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
            Text="分享";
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
  波纹(保存,0xFF7F7F7F)
  波纹(分享,0xFF7F7F7F)
  保存.onClick=function()
    yuxuandh4=TranslateAnimation(0,0,0,activity.height)
    yuxuandh4.setDuration(230)
    yuxuanpop.startAnimation(yuxuandh4);
    import "android.view.animation.Animation$AnimationListener"
    yuxuandh4.setAnimationListener(AnimationListener{
      onAnimationEnd=function()
        pop.dismiss()
        model_time=tostring(os.date("%Y-%m-%d-%H:%M"))
        savepng(bmp,tostring(ed.getText())..model_time.."表情制作.png")
        --  Sharing(sdcard.."jccg.png")
      end})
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
        savepng(bmp,tostring(ed.getText())..model_time.."表情制作.png")
        Sharing(sdcard..tostring(ed.getText())..model_time.."表情制作.png")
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
    text.Text=tostring(ed.getText())
  end}

fx.onClick=function(view)
  task(1,保存分享)
end

tec.onClick=function(view)
  if tec.isChecked() then
    text.setGravity(Gravity.CENTER_HORIZONTAL | Gravity.CENTER_VERTICAL);
   else
    text.setGravity(Gravity.TOP);
  end
  text.setText(text.getText())
end





seek.setOnSeekBarChangeListener{
  onStartTrackingTouch=function()
    --开始拖动
  end,
  onProgressChanged=function()
    --状态改变
    tsize.setText(tostring("字号："..seek.getProgress().."sp"))
    text.setTextSize(tonumber(seek.getProgress())) --设置字体大小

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
--activity.ActionBar.hide()
波纹(Sideslip,0xFF7F7F7F)
波纹(fx,0xFF7F7F7F)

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

拖动条颜色(seek,Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")))
if 夜间模式=="打开" then
    else
  import "com.nirenr.Color"
import "android.graphics.Color"
--menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

  end