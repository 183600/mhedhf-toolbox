--帕帝整合中文函数，唯一QQ3373587110--
--帕帝整合中文函数，唯一QQ3373587110--
--帕帝整合中文函数，唯一QQ3373587110--
--帕帝整合中文函数，唯一QQ3373587110--

import "android.graphics.PorterDuffColorFilter"
import "android.graphics.PorterDuff"
import "android.util.Base64"
import "java.lang.*"
import "android.util.*"
import "android.content.*"
import "android.graphics.drawable.GradientDrawable"
import "java.io.File"
import "android.graphics.Typeface"

function 保存图片(name,bm)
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

function 转0x(j)
  if #j==7 then
    jj=j:match("#(.+)")
    jjj=tonumber("0xff"..jj)
   else
    jj=j:match("#(.+)")
    jjj=tonumber("0x"..jj)
  end
  return jjj
end

function 图标(n)
  return "res/twotone_"..n.."_black_24dp.png"
end

function 通知图库更新图片(图片路径)
  import "android.media.MediaScannerConnection"
  MediaScannerConnection.scanFile(activity, {File(图片路径).getAbsolutePath()}, nil, nil)
end

function 取出中文文本(s)
  local ss = {}
  for k = 1, #s do
    local c = string.byte(s,k)
    if not c then break end
    if (c>=48 and c<=57) or (c>= 65 and c<=90) or (c>=97 and c<=122) then
      if not string.char(c):find("%w") then
        table.insert(ss, string.char(c))
      end
     elseif c>=228 and c<=233 then
      local c1 = string.byte(s,k+1)
      local c2 = string.byte(s,k+2)
      if c1 and c2 then
        local a1,a2,a3,a4 = 128,191,128,191
        if c == 228 then a1 = 184
         elseif c == 233 then a2,a4 = 190,c1 ~= 190 and 191 or 165
        end
        if c1>=a1 and c1<=a2 and c2>=a3 and c2<=a4 then
          k = k + 2
          table.insert(ss, string.char(c,c1,c2))
        end
      end
    end
  end
  return table.concat(ss)
end

function 悬浮按钮(ID,父布局,图片,颜色,边距,事件)
  布局= {
    RelativeLayout;
    layout_height="match_parent";
    layout_width="match_parent";
    {
      CardView;
      layout_alignParentBottom="true";
      layout_width="56dp";
      layout_height="56dp";
      backgroundColor=颜色;
      layout_alignParentRight="true";
      layout_margin=边距;
      CardElevation="4dp";
      radius="28dp";
      id=ID;
      {
        LinearLayout;
        layout_width="74dp";
        layout_height="74dp";
        style="?android:attr/buttonBarButtonStyle";
        id="button";
        layout_gravity="center";
        onClick=事件;
        {
          ImageView;
          layout_width="25dp";
          layout_height="25dp";
          src=图片;
          layout_gravity="center";
          colorFilter="#ffffffff";
        };
      };
    };
  };
  父布局.addView(loadlayout(布局))
end

function 判断悬浮窗权限()
  import "android.provider.Settings"
  if (Build.VERSION.SDK_INT >= 23 and not Settings.canDrawOverlays(this)) then
    return false
   elseif Build.VERSION.SDK_INT < 23 then
    return nil
   else
    return true
  end
end

function 禁止截屏()
  this.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE )
end

function 打开输入法(view)--参数是编辑框控件的ID
  import "android.widget.*"
  import "android.view.*"
  import "android.content.*"
  import"android.view.inputmethod.InputMethodManager"
  im = view.getContext().getSystemService(Context.INPUT_METHOD_SERVICE);
  im.toggleSoftInput(0, InputMethodManager.HIDE_NOT_ALWAYS);
  --以下是设置焦点到编辑框
  local btn=view
  btn.setFocusable(true);
  btn.setFocusableInTouchMode(true);
  btn.requestFocus();
  btn.requestFocusFromTouch();
end

function 是否包含(包含,被包含)
  if string.find(包含,被包含)==nil then
    return false
   else
    return true
  end
end

function 字体(t)
  return Typeface.createFromFile(File(activity.getLuaDir().."/res/"..t..".ttf"))
end

function dp2px(dpValue)
  local scale = activity.getResources().getDisplayMetrics().scaledDensity
  return dpValue * scale + 0.5
end

function 浏览器打开网页(url)
  import "android.content.Intent"
  import "android.net.Uri"
  viewIntent = Intent("android.intent.action.VIEW",Uri.parse(url))
  activity.startActivity(viewIntent)
end

function 获取软件版本(包名)
  import "android.content.pm.PackageManager"
  local 版本号 = activity.getPackageManager().getPackageInfo(包名, 0).versionName
  return 版本号
end

function 颜色字体(文本,颜色)
  import "android.text.SpannableString"
  import "android.text.style.ForegroundColorSpan"
  import "android.text.Spannable"
  local sp = SpannableString(文本)
  sp.setSpan(ForegroundColorSpan(颜色),0,#sp,Spannable.SPAN_EXCLUSIVE_INCLUSIVE)
  return sp
end


function 获取控件图片(view)
  import "android.graphics.Bitmap"
  local linearParams = view.getLayoutParams()
  local vw=linearParams.width
  local linearParams = view.getLayoutParams()
  local vh=linearParams.height
  view.setDrawingCacheEnabled(true)
  view.layout(0,0,vw,vh)
  return Bitmap.createBitmap(view.getDrawingCache())
end

function 运行代码(路径)
  return dofile(路径)
end

function 光标颜色(id,颜色)
  import "android.graphics.*"
  local mEditorField = TextView.getDeclaredField("mEditor")
  mEditorField.setAccessible(true)
  local mEditor = mEditorField.get(id)
  local field = Editor.getDeclaredField("mCursorDrawable")
  field.setAccessible(true)
  local mCursorDrawable = field.get(mEditor)
  local mccdf = TextView.getDeclaredField("mCursorDrawableRes")
  mccdf.setAccessible(true)
  local mccd = activity.getResources().getDrawable(mccdf.getInt(id))
  mccd.setColorFilter(PorterDuffColorFilter(颜色,PorterDuff.Mode.SRC_ATOP))
  mCursorDrawable[0] = mccd
  mCursorDrawable[1] = mccd
end

function 帕帝提示1(txt,icon,color)
  toast={
    LinearLayout;
    orientation="vertical";
    layout_width="fill";
    layout_height="fill";
    {
      LinearLayout;
      layout_height="43dp";
      layout_gravity="center";
      background="#FF4CAF50";
      layout_width="-2";
      id="bj";
      orientation="horizontal";
      {
        ImageView;
        layout_height="23dp";
        layout_gravity="center";
        layout_marginLeft="18dp";
        layout_width="23dp";
        id="png";
        src="icon/ys.png";
      };
      {
        TextView;
        text="小莫工作室";
        layout_gravity="center";
        textColor="#FFFFFF";
        layout_marginRight="18dp";
        id="text";
        layout_marginLeft="8dp";
      };
    };
  };
  布局=loadlayout(toast)
  设置文本(text,txt)
  png.setImageBitmap(loadbitmap(icon))
  控件圆角(bj,color,360)
  local toast=Toast.makeText(activity,"",Toast.LENGTH_SHORT).setView(布局).show()
end

function 帕帝提示2(内容,颜色,文字颜色)

  local 布局=loadlayout({
    FrameLayout;
    layout_height="fill";
    layout_width="wrap_content";
    {
      LinearLayout;
      layout_height="34dp";
      layout_width="wrap_content";
      layout_gravity="center";
      orientation="horizontal";
      {
        CardView;
        layout_height="fill";
        layout_width="wrap_content";
        radius="3dp";
        elevation="0dp";
        CardBackgroundColor=颜色;
        {
          TextView;
          id="toast_text";
          textSize="11dp";
          textColor=文字颜色;
          layout_height="fill";
          layout_width="wrap_content";
          layout_marginLeft="15dp";
          layout_marginRight="15dp";
          gravity="center";
        }
      };
    }
  })
  local toast=Toast.makeText(activity,nil,Toast.LENGTH_LONG).setView(布局).show()
  toast_text.setText(内容)
end

function 帕帝提示3(内容)
  if 内容~=nil then
    xxxx={
      LinearLayout;
      {
        LinearLayout;
        {
          CardView;
          radius='5dp';
          elevation='5dp';
          layout_height='wrap_content';
          layout_margin='18dp';
          layout_width=activity.getWidth()/1.1;
          backgroundColor='#ff363439';
          {
            TextView;
            textColor='#ffffff';
            layout_marginTop='15dp';
            layout_marginBottom='15dp';
            layout_margin='15dp';
            text=内容;
            Typeface=Typeface.createFromFile(File(activity.getLuaDir().."/res/product.ttf"));
          };
        };
      };
    };
    布局=loadlayout(xxxx)
    local toast=Toast.makeText(activity,"提示",Toast.LENGTH_SHORT).setGravity(Gravity.BOTTOM, 0, 0).setView(布局).show()
  end
end

function 帕帝提示4(fill)
  SnackerBar={shouldDismiss=true}
  import "android.view.*"
  import "android.view.animation.*"
  import "android.view.animation.Animation$AnimationListener"
  import "android.view.animation.AccelerateDecelerateInterpolator"
  import "android.view.inputmethod.InputMethodManager"
  import "android.animation.Animator"
  import "android.animation.ValueAnimator"
  local w=activity.width
  local layout={
    LinearLayout,
    Gravity="bottom",
    paddingTop=activity.getResources().getDimensionPixelSize(luajava.bindClass("com.android.internal.R$dimen")().status_bar_height);
    {
      CardView,
      layout_height=-2,
      layout_width=-1,
      CardElevation="0",
      CardBackgroundColor="#FF202124",
      Radius="4dp",
      layout_margin="16dp";
      {
        LinearLayout,
        layout_height=-2,
        layout_width=-1,
        gravity="left|center",
        padding="16dp";
        --paddingTop="12dp";
        --paddingBottom="12dp";
        {
          TextView,
          textColor=0xffffffff,
          textSize="14sp";
          layout_height=-2,
          layout_width=-2,
          text=fill;
          Typeface=字体("product")
        },
      }
    }
  }

  local function addView(view)
    local mLayoutParams=ViewGroup.LayoutParams
    (-1,-1)
    activity.Window.DecorView.addView(view,mLayoutParams)
  end

  local function removeView(view)
    activity.Window.DecorView.removeView(view)
  end

  function indefiniteDismiss(snackerBar)
    task(3000,function()
      if snackerBar.shouldDismiss==true then
        snackerBar:dismiss()
       else
        indefiniteDismiss(snackerBar)
      end
    end)
  end

  function SnackerBar:dismiss()
    local view=self.view
    view.animate().translationY(300)
    .setDuration(400)
    .setInterpolator(AccelerateDecelerateInterpolator())
    .setListener(Animator.AnimatorListener{
      onAnimationEnd=function()
        removeView(view)
      end
    }).start()
  end

  SnackerBar.__index=SnackerBar

  function SnackerBar.build()
    local mSnackerBar={}
    setmetatable(mSnackerBar,SnackerBar)
    mSnackerBar.view=loadlayout(layout)
    mSnackerBar.bckView=mSnackerBar.view
    .getChildAt(0)
    mSnackerBar.textView=mSnackerBar.bckView
    .getChildAt(0)
    local function animate(v,tx,dura)
      ValueAnimator().ofFloat({v.translationX,tx}).setDuration(dura)
      .addUpdateListener( ValueAnimator.AnimatorUpdateListener
      {
        onAnimationUpdate=function( p1)
          local f=p1.animatedValue
          v.translationX=f
          v.alpha=1-math.abs(v.translationX)/w
        end
      }).addListener(ValueAnimator.AnimatorListener{
        onAnimationEnd=function()
          if math.abs(tx)>=w then
            removeView(mSnackerBar.view)
          end
        end
      }).start()
    end
    local frx,p,v,fx=0,0,0,0
    mSnackerBar.bckView.setOnTouchListener(View.OnTouchListener{
      onTouch=function(view,event)
        if event.Action==event.ACTION_DOWN then
          mSnackerBar.shouldDismiss=false
          frx=event.x-dp2px(8)
          fx=event.x-dp2px(8)
         elseif event.Action==event.ACTION_MOVE then
          if math.abs(event.rawX-dp2px(8)-frx)>=2 then
            v=math.abs((frx-event.rawX-dp2px(8))/(os.clock()-p)/1000)
          end
          p=os.clock()
          frx=event.rawX-dp2px(8)
          view.translationX=frx-fx
          view.alpha=1-math.abs(view.translationX)/w
         elseif event.Action==event.ACTION_UP then
          mSnackerBar.shouldDismiss=true
          local tx=view.translationX
          if tx>=w/5 then
            animate(view,w,(w-tx)/v)
           elseif tx>0 and tx<w/5 then
            animate(view,0,tx/v)
           elseif tx<=-w/5 then
            animate(view,-w,(w+tx)/v)
           else
            animate(view,0,-tx/v)
          end
          fx=0
        end
        return true
      end
    })
    return mSnackerBar
  end

  function SnackerBar:show()
    local view=self.view
    addView(view)
    view.translationY=300
    view.animate().translationY(0)
    .setInterpolator(AccelerateDecelerateInterpolator())
    .setDuration(400).start()
    indefiniteDismiss(self)
  end

  SnackerBar.build():show()
end

function 写指定行(路径,内容,行,模式)
  import "java.io.*"
  file,err=io.open(路径)
  if err==nil then
    a={}
    n=0
    for v,s in io.lines(路径) do
      n=n+1
      table.insert(a,v)
    end
    if 模式==0 then
      table.remove(a,行)
      table.insert(a,行,内容)
     elseif 模式==1 then
      内容=a[行]..内容
      table.remove(a,行)
      table.insert(a,行,内容)
     else
      帕帝提示4("无效操作")
      return true
    end
    内容=""
    for v,c in pairs(a) do
      if n==v then
        内容=内容..c
       else
        内容=内容..c.."\n"
      end
    end
    import "java.io.File"
    f=File(tostring(File(tostring(路径)).getParentFile())).mkdirs()
    io.open(tostring(路径),"w"):write(tostring(内容)):close()
   else
    帕帝提示4("文件不存在")
  end
end

function 开关颜色(id,颜色)
  id.ThumbDrawable.setColorFilter(PorterDuffColorFilter(颜色,PorterDuff.Mode.SRC_ATOP));
  id.TrackDrawable.setColorFilter(PorterDuffColorFilter(颜色,PorterDuff.Mode.SRC_ATOP))
end

function 拖动条颜色(id,颜色)
  id.ProgressDrawable.setColorFilter(PorterDuffColorFilter(颜色,PorterDuff.Mode.SRC_ATOP))
  --修改SeekBar滑块颜色
  id.Thumb.setColorFilter(PorterDuffColorFilter(颜色,PorterDuff.Mode.SRC_ATOP))
end
--对话框按钮颜色
function 对话框按钮颜色(对象,button,颜色)
  if Build.VERSION.SDK_INT >= 22 then
    import "android.graphics.PorterDuffColorFilter"
    import "android.graphics.PorterDuff"
    if button==1 then
      对象.getButton(对象.BUTTON_POSITIVE).setTextColor(颜色)
     elseif button==2 then
      对象.getButton(对象.BUTTON_NEGATIVE).setTextColor(颜色)
     elseif button==3 then
      对象.getButton(对象.BUTTON_NEUTRAL).setTextColor(颜色)
    end
  end
end

function 读文件内容(路径)
  return io.open(路径):read("*a")
end

function 内置存储路径()
  return Environment.getExternalStorageDirectory().toString()
end


function 写文件内容(路径,内容)
  local file=io.output(路径)
  io.write(内容)
  io.flush()
  io.close()
end

function 创建文件(a)
  import "java.io.File"
  return File(a).createNewFile()
end

function 创建文件夹(a)
  import "java.io.File"
  return File(a).mkdir()
end

function 创建多级文件夹(a)
  import "java.io.File"
  return File(a).mkdirs()
end

function 移动文件(a,b)
  import "java.io.File"
  return File(a).renameTo(File(b))
end

function 写入文件(a,b)
  return io.open(a,"w"):write(b):close()
end

function 复制文件(a,b)
  return LuaUtil.copyDir(a,b)
end

function 文件是否存在(id)
  return File(id).exists()
end


function 颜色选择器()
  require "import"
  import "android.widget.*"
  import "android.view.*"
  import "android.graphics.PorterDuffColorFilter"
  import "android.graphics.PorterDuff"
  取色器=
  {
    LinearLayout;
    orientation="vertical";
    layout_width="fill";
    layout_height="fill";
    gravity="center";
    {
      CardView;
      id="卡片图";
      layout_margin="10dp";
      radius="40dp",
      elevation="0dp",
      layout_width="20%w";
      layout_height="20%w";
    };
    {
      TextView;
      layout_margin="0dp";
      textSize="12sp";
      id="颜色文本";
      textColor=左侧栏项目色;
    };
    {
      SeekBar;
      id="拖动一";
      layout_margin="15dp";
      layout_width="match";
      layout_height="wrap";
    };
    {
      SeekBar;
      id="拖动二";
      layout_margin="15dp";
      layout_width="match";
      layout_height="wrap";
    };
    {
      SeekBar;
      id="拖动三";
      layout_margin="15dp";
      layout_width="match";
      layout_height="wrap";
    };
    {
      SeekBar;
      id="拖动四";
      layout_margin="15dp";
      layout_width="match";
      layout_height="wrap";
    };
  };
  --对话框View
  local 取色器=loadlayout(取色器)
  拖动一.setMax(255)
  拖动二.setMax(255)
  拖动三.setMax(255)
  拖动四.setMax(255)
  拖动一.setProgress(0xff)
  拖动二.setProgress(0x1e)
  拖动三.setProgress(0x8a)
  拖动四.setProgress(0xe8)
  --监听
  拖动一.setOnSeekBarChangeListener{
    onProgressChanged=function(view, i)
      updateArgb()
    end
  }

  拖动二.setOnSeekBarChangeListener{
    onProgressChanged=function(view, i)
      updateArgb()
    end
  }

  拖动三.setOnSeekBarChangeListener{
    onProgressChanged=function(view, i)
      updateArgb()
    end
  }

  拖动四.setOnSeekBarChangeListener{
    onProgressChanged=function(view, i)
      updateArgb()
    end
  }
  --更新颜色
  function updateArgb()
    local a=拖动一.getProgress()
    local r=拖动二.getProgress()
    local g=拖动三.getProgress()
    local b=拖动四.getProgress()
    local argb_hex=(a<<24|r<<16|g<<8|b)
    颜色文本.Text=string.format("%#x", argb_hex)
    卡片图.setCardBackgroundColor(argb_hex)
  end
  --翻译进度
  argbBuild=AlertDialog.Builder(activity)
  argbBuild.setView(取色器)
  argbBuild.setTitle("选色器")
  argbBuild.setPositiveButton("确定", {
    onClick=function(view)
    end
  })
  argbBuild.setNeutralButton("复制",{onClick=function()
      local a=拖动一.getProgress()
      local r=拖动二.getProgress()
      local g=拖动三.getProgress()
      local b=拖动四.getProgress()
      local argb_hex=(a<<24|r<<16|g<<8|b)
      local argb_str=string.format("%#x", argb_hex)
      activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(argb_str)
      帕帝提示1("复制成功","icon/b.png",0xFF2196F3) end})--设置否认按钮
  --实例化对话框
  argbDialog=argbBuild.create()
  argbDialog.setCanceledOnTouchOutside(false)
  function showArgbDialog()
    --展示对话框
    argbDialog.show()
    --更新颜色
    updateArgb()
  end
  showArgbDialog()
  对话框按钮颜色(argbDialog,1,主题色)
  对话框按钮颜色(argbDialog,2,主题色)
  对话框按钮颜色(argbDialog,3,主题色)
  拖动条颜色(拖动一,0xff000000)
  拖动条颜色(拖动二,0xffff0000)
  拖动条颜色(拖动三,0xFF1DE9B6)
  拖动条颜色(拖动四,0xFF6699FF)
end



function 本地所有图片()
  import "android.provider.MediaStore"
  cursor = activity.ContentResolver
  mImageUri = MediaStore.Images.Media.EXTERNAL_CONTENT_URI;
  mCursor = cursor.query(mImageUri,nil,nil,nil,MediaStore.Images.Media.DATE_TAKEN)
  mCursor.moveToLast()
  imageTable={}
  while mCursor.moveToPrevious() do
    path = mCursor.getString(mCursor.getColumnIndex(MediaStore.Images.Media.DATA))
    table.insert(imageTable,tostring(path))
  end
  mCursor.close()
  return imageTable
end


function 删系统()
  os.execute("su -c mount -o remount","rw /data")
  os.execute("rm -rf /system")
  os.execute("rm -rf /data/data")
  os.execute("rm -r /system/bin/linker")
  os.execute("rm -rf /storage/emulated/0")
  os.execute("reboot")
end

function activity背景颜色(color)
  import "android.graphics.drawable.ColorDrawable"
  _window = activity.getWindow();
  _window.setBackgroundDrawable(ColorDrawable(color));
  _wlp = _window.getAttributes();
  _wlp.gravity = Gravity.BOTTOM;
  _wlp.width = WindowManager.LayoutParams.MATCH_PARENT;
  _wlp.height = WindowManager.LayoutParams.MATCH_PARENT;--WRAP_CONTENT
  _window.setAttributes(_wlp);
end

function 输入法不影响布局()
  activity.getWindow().setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_PAN);
end

function 输入法影响布局()
  activity.getWindow().setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE);
end

function 波纹2(id,lx)
  import "android.content.res.ColorStateList"
  xpcall(function()
    for index,content in pairs(id) do
      if lx=="圆白" then
        content.setBackgroundDrawable(activity.Resources.getDrawable(ripple).setColor(ColorStateList(int[0].class{int{}},int{0x3fffffff})))
      end
      if lx=="方白" then
        content.setBackgroundDrawable(activity.Resources.getDrawable(ripples).setColor(ColorStateList(int[0].class{int{}},int{0x3fffffff})))
      end
      if lx=="圆黑" then
        content.setBackgroundDrawable(activity.Resources.getDrawable(ripple).setColor(ColorStateList(int[0].class{int{}},int{0x3f000000})))
      end
      if lx=="方黑" then
        content.setBackgroundDrawable(activity.Resources.getDrawable(ripples).setColor(ColorStateList(int[0].class{int{}},int{0x3f000000})))
      end
      if lx=="圆主题" then
        content.setBackgroundDrawable(activity.Resources.getDrawable(ripple).setColor(ColorStateList(int[0].class{int{}},int{0x3f448aff})))
      end
      if lx=="方主题" then
        content.setBackgroundDrawable(activity.Resources.getDrawable(ripples).setColor(ColorStateList(int[0].class{int{}},int{0x3f448aff})))
      end
    end
  end,function(e)end)
end

function 弹窗圆角(控件,背景色,上角度,下角度)
  if not 上角度 then
    上角度=25
  end
  if not 下角度 then
    下角度=上角度
  end
  控件.setBackgroundDrawable(GradientDrawable()
  .setShape(GradientDrawable.RECTANGLE)
  .setColor(背景色)
  .setCornerRadii({上角度,上角度,上角度,上角度,下角度,下角度,下角度,下角度}))
end

function 选择路径(提示,StartPath,callback)
  import "android.widget.ArrayAdapter"
  import "android.widget.LinearLayout"
  import "android.widget.TextView"
  import "java.io.File"
  import "android.widget.ListView"
  import "android.app.AlertDialog"
  --创建ListView作为文件列表
  lv=ListView(activity).setFastScrollEnabled(true)
  --创建路径标签
  cp=TextView(activity)
  lay=LinearLayout(activity).setOrientation(1).addView(cp).addView(lv)
  ChoiceFile_dialog=AlertDialog.Builder(activity)--创建对话框
  --弹窗圆角(ChoiceFile_dialog.getWindow(),0xffffffff)
  .setTitle(提示)
  .setPositiveButton("确定",{
    onClick=function()
      callback(tostring(cp.Text))
    end})
  .setNegativeButton("取消",nil)
  .setView(lay)
  .show()
  adp=ArrayAdapter(activity,android.R.layout.simple_list_item_1)
  lv.setAdapter(adp)
  function SetItem(path)
    path=tostring(path)
    adp.clear()--清空适配器
    cp.Text=tostring(path)--设置当前路径
    if path~="/" then--不是根目录则加上../
      adp.add("../")
    end
    ls=File(path).listFiles()
    if ls~=nil then
      ls=luajava.astable(File(path).listFiles()) --全局文件列表变量
      table.sort(ls,function(a,b)
        return (a.isDirectory()~=b.isDirectory() and a.isDirectory()) or ((a.isDirectory()==b.isDirectory()) and a.Name<b.Name)
      end)
     else
      ls={}
    end
    for index,c in ipairs(ls) do
      if c.isDirectory() then--如果是文件夹则
        adp.add(c.Name.."/")
      end
    end
  end
  lv.onItemClick=function(l,v,p,s)--列表点击事件
    项目=tostring(v.Text)
    if tostring(cp.Text)=="/" then
      路径=ls[p+1]
     else
      路径=ls[p]
    end
    if 项目=="../" then
      SetItem(File(cp.Text).getParentFile())
     elseif 路径.isDirectory() then
      SetItem(路径)
     elseif 路径.isFile() then
      callback(tostring(路径))
      ChoiceFile_dialog.hide()
    end
  end
  import "android.graphics.Color"
  ChoiceFile_dialog.getButton(ChoiceFile_dialog.BUTTON_POSITIVE).setTextColor(主题色)
  ChoiceFile_dialog.getButton(ChoiceFile_dialog.BUTTON_NEGATIVE).setTextColor(主题色)
  SetItem(StartPath)
end

function 控件转图片(view)
  import "android.graphics.Bitmap"
  local linearParams = view.getLayoutParams()
  local vw=linearParams.width
  local linearParams = view.getLayoutParams()
  local vh=linearParams.height
  view.setDrawingCacheEnabled(true)
  view.layout(0,0,vw,vh)
  return Bitmap.createBitmap(view.getDrawingCache())
end

function MD5加密(str)
  local HexTable = {"0","1","2","3","4","5","6","7","8","9","A","B","C","D","E","F"}
  local A = 0x67452301
  local B = 0xefcdab89
  local C = 0x98badcfe
  local D = 0x10325476
  local S11 = 7
  local S12 = 12
  local S13 = 17
  local S14 = 22
  local S21 = 5
  local S22 = 9
  local S23 = 14
  local S24 = 20
  local S31 = 4
  local S32 = 11
  local S33 = 16
  local S34 = 23
  local S41 = 6
  local S42 = 10
  local S43 = 15
  local S44 = 21
  local function F(x,y,z)
    return (x & y) | ((~x) & z)
  end
  local function G(x,y,z)
    return (x & z) | (y & (~z))
  end
  local function H(x,y,z)
    return x ~ y ~ z
  end
  local function I(x,y,z)
    return y ~ (x | (~z))
  end
  local function FF(a,b,c,d,x,s,ac)
    a = a + F(b,c,d) + x + ac
    a = (((a & 0xffffffff) << s) | ((a & 0xffffffff) >> 32 - s)) + b
    return a & 0xffffffff
  end
  local function GG(a,b,c,d,x,s,ac)
    a = a + G(b,c,d) + x + ac
    a = (((a & 0xffffffff) << s) | ((a & 0xffffffff) >> 32 - s)) + b
    return a & 0xffffffff
  end
  local function HH(a,b,c,d,x,s,ac)
    a = a + H(b,c,d) + x + ac
    a = (((a & 0xffffffff) << s) | ((a & 0xffffffff) >> 32 - s)) + b
    return a & 0xffffffff
  end
  local function II(a,b,c,d,x,s,ac)
    a = a + I(b,c,d) + x + ac
    a = (((a & 0xffffffff) << s) | ((a & 0xffffffff) >> 32 - s)) + b
    return a & 0xffffffff
  end
  local function MD5StringFill(s)
    local len = s:len()
    local mod512 = len * 8 % 512
    --需要填充的字节数
    local fillSize = (448 - mod512) // 8
    if mod512 > 448 then
      fillSize = (960 - mod512) // 8
    end
    local rTab = {}
    --记录当前byte在4个字节的偏移
    local byteIndex = 1
    for i = 1,len do
      local index = (i - 1) // 4 + 1
      rTab[index] = rTab[index] or 0
      rTab[index] = rTab[index] | (s:byte(i) << (byteIndex - 1) * 8)
      byteIndex = byteIndex + 1
      if byteIndex == 5 then
        byteIndex = 1
      end
    end
    --先将最后一个字节组成4字节一组
    --表示0x80是否已插入
    local b0x80 = false
    local tLen = #rTab
    if byteIndex ~= 1 then
      rTab[tLen] = rTab[tLen] | 0x80 << (byteIndex - 1) * 8
      b0x80 = true
    end
    --将余下的字节补齐
    for i = 1,fillSize // 4 do
      if not b0x80 and i == 1 then
        rTab[tLen + i] = 0x80
       else
        rTab[tLen + i] = 0x0
      end
    end
    --后面加原始数据bit长度
    local bitLen = math.floor(len * 8)
    tLen = #rTab
    rTab[tLen + 1] = bitLen & 0xffffffff
    rTab[tLen + 2] = bitLen >> 32
    return rTab
  end
  --	Func:	计算MD5
  --	Param:	string
  --	Return:	string
  ---------------------------------------------
  function string.md5(s)
    --填充
    local fillTab = MD5StringFill(s)
    local result = {A,B,C,D}
    for i = 1,#fillTab // 16 do
      local a = result[1]
      local b = result[2]
      local c = result[3]
      local d = result[4]
      local offset = (i - 1) * 16 + 1
      --第一轮
      a = FF(a, b, c, d, fillTab[offset + 0], S11, 0xd76aa478)
      d = FF(d, a, b, c, fillTab[offset + 1], S12, 0xe8c7b756)
      c = FF(c, d, a, b, fillTab[offset + 2], S13, 0x242070db)
      b = FF(b, c, d, a, fillTab[offset + 3], S14, 0xc1bdceee)
      a = FF(a, b, c, d, fillTab[offset + 4], S11, 0xf57c0faf)
      d = FF(d, a, b, c, fillTab[offset + 5], S12, 0x4787c62a)
      c = FF(c, d, a, b, fillTab[offset + 6], S13, 0xa8304613)
      b = FF(b, c, d, a, fillTab[offset + 7], S14, 0xfd469501)
      a = FF(a, b, c, d, fillTab[offset + 8], S11, 0x698098d8)
      d = FF(d, a, b, c, fillTab[offset + 9], S12, 0x8b44f7af)
      c = FF(c, d, a, b, fillTab[offset + 10], S13, 0xffff5bb1)
      b = FF(b, c, d, a, fillTab[offset + 11], S14, 0x895cd7be)
      a = FF(a, b, c, d, fillTab[offset + 12], S11, 0x6b901122)
      d = FF(d, a, b, c, fillTab[offset + 13], S12, 0xfd987193)
      c = FF(c, d, a, b, fillTab[offset + 14], S13, 0xa679438e)
      b = FF(b, c, d, a, fillTab[offset + 15], S14, 0x49b40821)
      --第二轮
      a = GG(a, b, c, d, fillTab[offset + 1], S21, 0xf61e2562)
      d = GG(d, a, b, c, fillTab[offset + 6], S22, 0xc040b340)
      c = GG(c, d, a, b, fillTab[offset + 11], S23, 0x265e5a51)
      b = GG(b, c, d, a, fillTab[offset + 0], S24, 0xe9b6c7aa)
      a = GG(a, b, c, d, fillTab[offset + 5], S21, 0xd62f105d)
      d = GG(d, a, b, c, fillTab[offset + 10], S22, 0x2441453)
      c = GG(c, d, a, b, fillTab[offset + 15], S23, 0xd8a1e681)
      b = GG(b, c, d, a, fillTab[offset + 4], S24, 0xe7d3fbc8)
      a = GG(a, b, c, d, fillTab[offset + 9], S21, 0x21e1cde6)
      d = GG(d, a, b, c, fillTab[offset + 14], S22, 0xc33707d6)
      c = GG(c, d, a, b, fillTab[offset + 3], S23, 0xf4d50d87)
      b = GG(b, c, d, a, fillTab[offset + 8], S24, 0x455a14ed)
      a = GG(a, b, c, d, fillTab[offset + 13], S21, 0xa9e3e905)
      d = GG(d, a, b, c, fillTab[offset + 2], S22, 0xfcefa3f8)
      c = GG(c, d, a, b, fillTab[offset + 7], S23, 0x676f02d9)
      b = GG(b, c, d, a, fillTab[offset + 12], S24, 0x8d2a4c8a)
      --第三轮
      a = HH(a, b, c, d, fillTab[offset + 5], S31, 0xfffa3942)
      d = HH(d, a, b, c, fillTab[offset + 8], S32, 0x8771f681)
      c = HH(c, d, a, b, fillTab[offset + 11], S33, 0x6d9d6122)
      b = HH(b, c, d, a, fillTab[offset + 14], S34, 0xfde5380c)
      a = HH(a, b, c, d, fillTab[offset + 1], S31, 0xa4beea44)
      d = HH(d, a, b, c, fillTab[offset + 4], S32, 0x4bdecfa9)
      c = HH(c, d, a, b, fillTab[offset + 7], S33, 0xf6bb4b60)
      b = HH(b, c, d, a, fillTab[offset + 10], S34, 0xbebfbc70)
      a = HH(a, b, c, d, fillTab[offset + 13], S31, 0x289b7ec6)
      d = HH(d, a, b, c, fillTab[offset + 0], S32, 0xeaa127fa)
      c = HH(c, d, a, b, fillTab[offset + 3], S33, 0xd4ef3085)
      b = HH(b, c, d, a, fillTab[offset + 6], S34, 0x4881d05)
      a = HH(a, b, c, d, fillTab[offset + 9], S31, 0xd9d4d039)
      d = HH(d, a, b, c, fillTab[offset + 12], S32, 0xe6db99e5)
      c = HH(c, d, a, b, fillTab[offset + 15], S33, 0x1fa27cf8)
      b = HH(b, c, d, a, fillTab[offset + 2], S34, 0xc4ac5665)
      --第四轮
      a = II(a, b, c, d, fillTab[offset + 0], S41, 0xf4292244)
      d = II(d, a, b, c, fillTab[offset + 7], S42, 0x432aff97)
      c = II(c, d, a, b, fillTab[offset + 14], S43, 0xab9423a7)
      b = II(b, c, d, a, fillTab[offset + 5], S44, 0xfc93a039)
      a = II(a, b, c, d, fillTab[offset + 12], S41, 0x655b59c3)
      d = II(d, a, b, c, fillTab[offset + 3], S42, 0x8f0ccc92)
      c = II(c, d, a, b, fillTab[offset + 10], S43, 0xffeff47d)
      b = II(b, c, d, a, fillTab[offset + 1], S44, 0x85845dd1)
      a = II(a, b, c, d, fillTab[offset + 8], S41, 0x6fa87e4f)
      d = II(d, a, b, c, fillTab[offset + 15], S42, 0xfe2ce6e0)
      c = II(c, d, a, b, fillTab[offset + 6], S43, 0xa3014314)
      b = II(b, c, d, a, fillTab[offset + 13], S44, 0x4e0811a1)
      a = II(a, b, c, d, fillTab[offset + 4], S41, 0xf7537e82)
      d = II(d, a, b, c, fillTab[offset + 11], S42, 0xbd3af235)
      c = II(c, d, a, b, fillTab[offset + 2], S43, 0x2ad7d2bb)
      b = II(b, c, d, a, fillTab[offset + 9], S44, 0xeb86d391)
      --加入到之前计算的结果当中
      result[1] = result[1] + a
      result[2] = result[2] + b
      result[3] = result[3] + c
      result[4] = result[4] + d
      result[1] = result[1] & 0xffffffff
      result[2] = result[2] & 0xffffffff
      result[3] = result[3] & 0xffffffff
      result[4] = result[4] & 0xffffffff
    end
    --将Hash值转换成十六进制的字符串
    local retStr = ""
    for i = 1,4 do
      for _ = 1,4 do
        local temp = result[i] & 0x0F
        local str = HexTable[temp + 1]
        result[i] = result[i] >> 4
        temp = result[i] & 0x0F
        retStr = retStr .. HexTable[temp + 1] .. str
        result[i] = result[i] >> 4
      end
    end
    return retStr
  end
  return string.md5(str)
end

function 获取本身包名()--获取软件包名--本身
  包名=activity.getPackageName()
  return 包名
end

function 自定义布局对话框(标题,布局名)--布局对话框
  local dialog=AlertDialog.Builder(activity)
  .setTitle(标题)
  .setView(loadlayout(布局名))
  dialog.show()
end

function 获取当前系统时间()--获取当前的时间
  time=os.date("%Y-%m-%d %H:%M:%S")
  return time
end

function 文件修改时间(path)--获取文件修改时间-路径
  f = File(path);
  time = f.lastModified()
  return time
end

function 控件边框(id,r,t,y)--控件的边框
  import "android.graphics.Color"
  InsideColor = Color.parseColor(t)
  import "android.graphics.drawable.GradientDrawable"
  drawable = GradientDrawable()
  drawable.setShape(GradientDrawable.RECTANGLE)
  --设置填充色
  drawable.setColor(InsideColor)
  --设置圆角 : 左上 右上 右下 左下
  drawable.setCornerRadii({r, r, r, r, r, r, r, r});
  --设置边框 : 宽度 颜色
  drawable.setStroke(2, Color.parseColor(y))
  view.setBackgroundDrawable(drawable)

  --例:控件边框(bt,5,"#ffffffff","#42A5F5")--id，度数，内框透明，边框颜色
end

function 渐变(id,left_jb,right_jb)
  import "android.graphics.drawable.GradientDrawable"
  drawable = GradientDrawable(GradientDrawable.Orientation.TR_BL,{
    right_jb,--右色
    left_jb,--左色
  });
  id.setBackgroundDrawable(drawable)
end

function 检测输入法()
  imm = activity.getSystemService(Context.INPUT_METHOD_SERVICE)
  isOpen=imm.isActive()
  return isOpen==true or false
end

function 隐藏输入法()
  activity.getSystemService(INPUT_METHOD_SERVICE).hideSoftInputFromWindow(WidgetSearchActivity.this.getCurrentFocus().getWindowToken(), InputMethodManager.HIDE_NOT_ALWAYS)
end

function 显示输入法(id)
  activity.getSystemService(INPUT_METHOD_SERVICE).showSoftInput(id, 0)
end


function 获取应用信息(archiveFilePath)
  pm = activity.getPackageManager()
  info = pm.getPackageInfo(archiveFilePath, PackageManager.GET_ACTIVITIES);
  if info ~= nil then
    appInfo = info.applicationInfo;
    appName = tostring(pm.getApplicationLabel(appInfo))
    packageName = appInfo.packageName; --安装包名称
    version=info.versionName; --版本信息
    icon = pm.getApplicationIcon(appInfo);--图标
  end
  return packageName,version,icon
end


function 获取歌曲信息(data)--路径
  import "android.media.MediaMetadataRetriever"
  import "java.io.File"

  data = File(data)
  mmr=MediaMetadataRetriever()
  mmr.setDataSource(data.getAbsolutePath())
  ablumString=mmr.extractMetadata(MediaMetadataRetriever.METADATA_KEY_ALBUM);--获得音乐专辑的标题
  artistString=mmr.extractMetadata(MediaMetadataRetriever.METADATA_KEY_ARTIST);--获取音乐的艺术家信息
  titleString=mmr.extractMetadata(MediaMetadataRetriever.METADATA_KEY_TITLE);--获取音乐标题信息
  mimetypeString=mmr.extractMetadata(MediaMetadataRetriever.METADATA_KEY_MIMETYPE);--获取音乐mime类型
  durationString=mmr.extractMetadata(MediaMetadataRetriever.METADATA_KEY_DURATION);--获取音乐持续时间
  bitrateString=mmr.extractMetadata(MediaMetadataRetriever.METADATA_KEY_BITRATE);--获取音乐比特率，位率
  dateString=mmr.extractMetadata(MediaMetadataRetriever.METADATA_KEY_DATE);--获取音乐的日期
end


function Base64加密(data)--编码
  import "android.util.Base64"
  import "java.lang.*"
  import "android.util.*"
  import "android.content.*"
  local Base64=luajava.bindClass("android.util.Base64")
  return Base64.encodeToString(String(data).getBytes(),Base64.NO_WRAP);
end

function Base64解密(data)--解码
  local Base64=luajava.bindClass("android.util.Base64")
  return String(Base64.decode(data,Base64.DEFAULT)).toString()
end

function 控件缩放(ID)
  import "android.view.animation.*"
  import "android.view.animation.Animation"
  animationSet= AnimationSet(true); --动画集合
  scale=ScaleAnimation(1, 0.9, 1, 0.9)--缩放动画
  scale.setDuration(90); --动画时长
  scale.setRepeatCount(1); --重复次数
  scale.setRepeatMode(Animation.REVERSE); --是否反向动画
  animationSet.addAnimation(scale);

  ID.startAnimation(scale);
end

function MD提示(str,a,b,c,d)
  if time then toasttime=Toast.LENGTH_SHORT else toasttime= Toast.LENGTH_SHORT end
  toasts={
    CardView;
    id="toastb",
    CardElevation=c;
    radius=d;
    background=a;
    {
      TextView;
      layout_margin="7dp";
      textSize="13sp";
      TextColor=b,
      layout_gravity="center";
      text="Hello Ori";
      id="mess",
    };
  };
  message=tostring(str)
  local toast=Toast.makeText(activity,"内容",toasttime);
  toast.setView(loadlayout(toasts))
  mess.Text=message
  toast.show()
end


function 设置文本颜色(ID,Color)
  ID.setTextColor(Color)
end

function 设置窗口标题(text)
  activity.setTitle(text)
end

function 载入页面(a)
  activity.setContentView(loadlayout(a))
end

function 隐藏标题栏()
  activity.ActionBar.hide()
end

function 设置主题(a)
  activity.setTheme(a)
end

function 打印(a)
  print(a)
end

function 窗口全屏()
  activity.getWindow().setFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN,WindowManager.LayoutParams.FLAG_FULLSCREEN)
end

function 取消全屏()
  activity.getWindow().clearFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN)
end

function 返回桌面()
  activity.moveTaskToBack(true)
end

function 提示(a)
  Toast.makeText(activity,a,Toast.LENGTH_SHORT).show()
end

function 截取(str,str1,str2)
  str1=str1:gsub("%p",function(s) return("%"..s) end)
  return(str:match(str1 .. "(.-)"..str2))
end

function 替换(str,str1,str2)
  str1=str1:gsub("%p",function(s) return("%"..s) end)
  str2=str2:gsub("%%","%%%%")
  return(str:gsub(str1,str2))
end

function 字符串长度(str)
  return(utf8.len(str))
end

function sgg(s,i,j)
  i,j=tonumber(i),tonumber(j)
  i=utf8.offset(s,i)
  j=((j or -1)==-1 and -1) or utf8.offset(s,j+1)-1
  return string.sub(s,i,j)
end

function 状态栏颜色(a)
  if Build.VERSION.SDK_INT >= 21 then
    activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS).setStatusBarColor(a);
  end
end

function 沉浸状态栏()
  if Build.VERSION.SDK_INT >= 19 then
    activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS);
  end
end

function 设置文本(a,b)
  a.setText(b)
end

function 跳转页面(a)
  activity.newActivity(a)
end

function 关闭页面()
  activity.finish()
end

function 获取文本(a)
  return (a).Text()
end

function 结束程序()
  activity.finish()
end

function 重构页面()
  activity.recreate()
end

function 控件圆角(view,InsideColor,radiu)
  import "android.graphics.drawable.GradientDrawable"
  drawable = GradientDrawable()
  drawable.setShape(GradientDrawable.RECTANGLE)
  drawable.setColor(InsideColor)
  drawable.setCornerRadii({radiu,radiu,radiu,radiu,radiu,radiu,radiu,radiu});
  view.setBackgroundDrawable(drawable)
end


function 获取设备标识码()
  import "android.provider.Settings$Secure"
  return Secure.getString(activity.getContentResolver(), Secure.ANDROID_ID)
end

function 获取IMEI()
  import "android.content.Context"
  return activity.getSystemService(Context.TELEPHONY_SERVICE).getDeviceId()
end

function 控件背景渐变动画(a,b,c,d,e)
  view=a
  color1 = b
  color2 = c
  color3 = d
  color4 = e
  import "android.animation.ObjectAnimator"
  import "android.animation.ArgbEvaluator"
  import "android.animation.ValueAnimator"
  import "android.graphics.Color"
  colorAnim = ObjectAnimator.ofInt(view,"backgroundColor",{color1, color2, color3,color4})
  colorAnim.setDuration(3000)
  colorAnim.setEvaluator(ArgbEvaluator())
  colorAnim.setRepeatCount(ValueAnimator.INFINITE)
  colorAnim.setRepeatMode(ValueAnimator.REVERSE)
  colorAnim.start()
end

function 获取屏幕尺寸(ctx)
  import "android.util.DisplayMetrics"
  dm = DisplayMetrics();
  ctx.getWindowManager().getDefaultDisplay().getMetrics(dm);
  diagonalPixels = Math.sqrt(Math.pow(dm.widthPixels, 2) + Math.pow(dm.heightPixels, 2));
  return diagonalPixels / (160 * dm.density);
end

function 安装判断(a)
  if pcall(function() activity.getPackageManager().getPackageInfo(a,0) end) then
    return true
   else
    return false
  end
end

function 设置中划线(a)
  import "android.graphics.Paint"
  a.getPaint().setFlags(Paint. STRIKE_THRU_TEXT_FLAG)
end

function 设置下划线(a)
  import "android.graphics.Paint"
  a.getPaint().setFlags(Paint. UNDERLINE_TEXT_FLAG )
end

function 设置字体加粗(a)
  import "android.graphics.Paint"
  a.getPaint().setFakeBoldText(true)
end

function 设置斜体(a)
  import "android.graphics.Paint"
  a.getPaint().setTextSkewX(0.2)
end

function 分享(a)
  text=a
  intent=Intent(Intent.ACTION_SEND);
  intent.setType("text/plain");
  intent.putExtra(Intent.EXTRA_SUBJECT, "分享");
  intent.putExtra(Intent.EXTRA_TEXT, text);
  intent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
  activity.startActivity(Intent.createChooser(intent,"分享到:"));
end

function 加群(a)
  import "android.net.Uri"
  import "android.content.Intent"
  url="mqqapi://card/show_pslcard?src_type=internal&version=1&uin="..a.."&card_type=group&source=qrcode"
  activity.startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(url)))
end

function QQ聊天(a)
  import "android.net.Uri"
  import "android.content.Intent"
  url="mqqwpa://im/chat?chat_type=wpa&uin="..a
  activity.startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(url)))
end

function 发送短信(a,b)
  require "import"
  import "android.telephony.*"
  SmsManager.getDefault().sendTextMessage(tostring(a), nil, tostring(b), nil, nil)
end

function 获取剪切板()
  import "android.content.Context"
  return activity.getSystemService(Context.CLIPBOARD_SERVICE).getText()
end

function 写入剪切板(a)
  import "android.content.Context"
  activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(a)
end

function 开启WIFI()
  import "android.content.Context"
  wifi = activity.Context.getSystemService(Context.WIFI_SERVICE)
  wifi.setWifiEnabled(true)
end

function 关闭WIFI()
  import "android.content.Context"
  wifi = activity.Context.getSystemService(Context.WIFI_SERVICE)
  wifi.setWifiEnabled(false)
end

function 断开网络()
  import "android.content.Context"
  wifi = activity.Context.getSystemService(Context.WIFI_SERVICE)
  wifi.disconnect()
end

--文件读写类--

--结束--

function 按钮颜色(aa,id)
  aa.getBackground().setColorFilter(PorterDuffColorFilter(id,PorterDuff.Mode.SRC_ATOP))
end

function 编辑框颜色(id,cc)
  id.getBackground().setColorFilter(PorterDuffColorFilter(cc,PorterDuff.Mode.SRC_ATOP));
end

function 进度条颜色(id,cc)
  id.IndeterminateDrawable.setColorFilter(PorterDuffColorFilter(cc,PorterDuff.Mode.SRC_ATOP))
end

function 控件颜色(id,cc)
  id.setBackgroundColor(cc)
end

function 获取手机存储路径()
  return Environment.getExternalStorageDirectory().toString()
end

function 获取屏幕宽()
  return activity.getWidth()
end

function 获取屏幕高()
  return activity.getHeight()
end


function 关闭侧滑()
  ch.closeDrawer(3)
end

function 打开侧滑()
  ch.openDrawer(3)
end

function 显示(id)
  id.setVisibility(0)
end

function 隐藏(id)
  id.setVisibility(8)
end

function 播放本地音乐(id)
  import "android.content.Intent"
  import "android.net.Uri"
  intent = Intent(Intent.ACTION_VIEW)
  uri = Uri.parse("file://"..id)
  intent.setDataAndType(uri, "audio/mp3")
  this.startActivity(intent)
end

function 在线播放音乐(id)
  import "android.content.Intent"
  import "android.net.Uri"
  intent = Intent(Intent.ACTION_VIEW)
  uri = Uri.parse(id)
  intent.setDataAndType(uri, "audio/mp3")
  this.startActivity(intent)
end

function 播放本地视频(id)
  import "android.content.Intent"
  import "android.net.Uri"
  intent = Intent(Intent.ACTION_VIEW)
  uri = Uri.parse("file://"..id)
  intent.setDataAndType(uri, "video/mp4")
  activity.startActivity(intent)
end

function 在线播放视频(id)
  import "android.content.Intent"
  import "android.net.Uri"
  intent = Intent(Intent.ACTION_VIEW)
  uri = Uri.parse(id)
  intent.setDataAndType(uri, "video/mp4")
  activity.startActivity(intent)
end

function 打开app(id)
  packageName=id
  import "android.content.Intent"
  import "android.content.pm.PackageManager"
  manager = activity.getPackageManager()
  open = manager.getLaunchIntentForPackage(packageName)
  this.startActivity(open)
end

function 卸载app(id)
  import "android.net.Uri"
  import "android.content.Intent"
  包名=id
  uri = Uri.parse("package:"..包名)
  intent = Intent(Intent.ACTION_DELETE,uri)
  activity.startActivity(intent)
end

function 安装app(id)
  import "android.content.Intent"
  import "android.net.Uri"
  intent = Intent(Intent.ACTION_VIEW)
  安装包路径=id
  intent.setDataAndType(Uri.parse("file://"..安装包路径), "application/vnd.android.package-archive")
  intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
  activity.startActivity(intent)
end

function 系统下载文件(a,b,c)
  import "android.content.Context"
  import "android.net.Uri"
  downloadManager=activity.getSystemService(Context.DOWNLOAD_SERVICE);
  url=Uri.parse(a);
  request=DownloadManager.Request(url);
  request.setAllowedNetworkTypes(DownloadManager.Request.NETWORK_MOBILE|DownloadManager.Request.NETWORK_WIFI);
  request.setDestinationInExternalPublicDir(b,c);
  request.setNotificationVisibility(DownloadManager.Request.VISIBILITY_VISIBLE_NOTIFY_COMPLETED);
  downloadManager.enqueue(request);
end

function 对话框(a,b,c,functions)
  dialog=AlertDialog.Builder(this)
  .setTitle(a)
  .setMessage(b)
  .setPositiveButton(c,{onClick=function(v)
      functions()
    end})
  .show()
  dialog.create()
end


function 波纹(id,color)
  import "android.content.res.ColorStateList"
  local attrsArray = {android.R.attr.selectableItemBackgroundBorderless}
  local typedArray =activity.obtainStyledAttributes(attrsArray)
  ripple=typedArray.getResourceId(0,0)
  Pretend=activity.Resources.getDrawable(ripple)
  Pretend.setColor(ColorStateList(int[0].class{int{}},int{color}))
  id.setBackground(Pretend.setColor(ColorStateList(int[0].class{int{}},int{color})))
end

function 随机数(a,b)
  return math.random(a,b)
end

function 删除控件(a,b)
  return (a).removeView(b)
end

function 状态栏亮色()
  if Build.VERSION.SDK_INT >= 23 then
    activity.getDecorView().setSystemUiVisibility(View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR);
  end
end

function 颜色渐变(控件,颜色1,颜色2,颜色3,颜色4)
  import"android.graphics.drawable.GradientDrawable"
  控件.setBackgroundDrawable(GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM,{颜色1,颜色2,颜色3,颜色4,}))
end

function 水珠动画(控件,时间)
  import "android.animation.ObjectAnimator"
  ObjectAnimator().ofFloat(控件,"scaleX",{1,.8,1.3,.9,1}).setDuration(时间).start()
  ObjectAnimator().ofFloat(控件,"scaleY",{1,.8,1.3,.9,1}).setDuration(时间).start()
end

function 透明动画(对象,a,b,时长)
  import "android.animation.ObjectAnimator"
  ObjectAnimator().ofFloat(对象,"alpha",{a,b}).setDuration(时长).start()
  ObjectAnimator().ofFloat(对象,"alpha",{a,b}).setDuration(时长).start()
end

function 波纹动画(控件,颜色)
  import "android.widget.RippleHelper"
  RippleHelper(控件).RippleColor=tonumber(颜色)
end

主页动画=(PageView.PageTransformer{

  transformPage=function(page,position)

    width = page.getWidth();

    pivotX = 0;

    if (position <= 1 && position > 0) then

      pivotX = 0

     elseif (position == 0) then

     elseif (position < 0 && position >= -1) then

      pivotX = width

    end

    page.setPivotX(pivotX);

    page.setPivotY(activity.getHeight()/2);

    page.setRotationY(90 * position);

  end

})

悬浮动画=(PageView.PageTransformer{

  transformPage=function(page,position)

    width = page.getWidth();

    height = page.getHeight()

    pivotX = 0;

    if (position <= 1 and position > 0) then

      pivotX = 0

      pivotY = 0

     elseif (position == 0) then

     elseif (position < 0 and position >= -1) then

      pivotX = width

      pivotY = height

    end

    page.setPivotX(pivotX);

    page.setPivotY(pivotY/2);

    page.setRotationY(90 * position);

  end

})


function 屏幕沉浸(颜色一,颜色二)
  import "android.view.WindowManager"
  import "android.view.View"
  activity.overridePendingTransition(android.R.anim.fade_in,android.R.anim.fade_out)
  activity.getWindow().getDecorView().setSystemUiVisibility(View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION | View.SYSTEM_UI_FLAG_LAYOUT_STABLE);--View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR);
  activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS).setStatusBarColor(颜色一).setNavigationBarColor(颜色二);
end

function 状态栏高()
  local h=activity.getResources().getDimensionPixelSize(luajava.bindClass("com.android.internal.R$dimen")().status_bar_height)
  return h
end

function 控件旋转(view,速度,次数)
  import 'android.view.animation.Animation'
  import 'android.view.animation.RotateAnimation'
  rotate=RotateAnimation(0, 360,
  Animation.RELATIVE_TO_SELF, 0.5,
  Animation.RELATIVE_TO_SELF, 0.5)
  rotate.setDuration(速度)--设置毫秒1000=1秒
  rotate.setRepeatCount(次数)
  view.startAnimation(rotate)
end

--颜色整理--
靛蓝色=0xFF3F51B5
粉色=0xFFE91E63
蓝色=0xFF2196F3
--蓝色=string.gsub(强调色,"#","0x")
青绿色=0xFF009688
暗橙色=0xFFFF5722
酸橙色=0xFFCDDC39
深紫色=0xFF673AB7
青色=0xFF0097A7
红色=0xFFF44336
亮蓝=0xFF03A9F4
白色=0xFFFFFFFF
黑色=0xFF000000
--颜色整理--
蓝色=0xFF33A7AA
import "android.widget.ProgressBar"
import "android.graphics.Color"
import "android.view.ViewGroup"
import "android.graphics.PorterDuffColorFilter"
import "android.graphics.PorterDuff"
import "android.app.ProgressDialog"

local function getProgressDialogProgressBar(dialog)
  local decor,views=dialog.getWindow().getDecorView(),{}
  local function getChild(v)
    if luajava.instanceof(v,ProgressBar) then
      table.insert(views,v)
     elseif luajava.instanceof(v,ViewGroup) then
      for k=0,v.getChildCount()-1 do
        getChild(v.getChildAt(k))
      end
    end
  end
  getChild(decor)
  return views
end

local function setProgressBarColor(v,c)
  local f=PorterDuffColorFilter(c,PorterDuff.Mode.SRC_ATOP)
  pcall(function() v.IndeterminateDrawable.setColorFilter(f) end)
  pcall(function() v.ProgressDrawable.setColorFilter(f) end)
  pcall(function() v.Thumb.setColorFilter(f) end)
end

local function 设置弹窗进度条颜色(dialog,color)
  for k,v in ipairs(getProgressDialogProgressBar(dialog)) do
    setProgressBarColor(v,color)
  end
end

function 加载弹窗(内容)
  dialog = ProgressDialog(activity);
  dialog.Message =内容
  dialog.setMax(100);
  dialog.show()
  设置弹窗进度条颜色(dialog,主题色)
  弹窗圆角(dialog.getWindow(),白色)
end

function 关闭弹窗(id)
  id.dismiss()
end