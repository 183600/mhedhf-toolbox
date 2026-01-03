require "import"
--require "Pretend"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
picture="/sdcard/Asd box/picture/"
--[[import "res.strings"
import "mods.func"]]

function 提示(内容)
  ToastLayout={
    CardView;
    layout_height="56dp";
    cardElevation="0dp",
    {
      TextView;
      background="#FFFF005B";
      padding="8dp";
      textSize="15sp";
      TextColor="#ffffffff";
      gravity="center";
      text="提示出错";
      id="text";
    };
  };
  toast=Toast.makeText(activity,内容,Toast.LENGTH_SHORT)--.setView(loadlayout(ToastLayout))
  -- text.Text=tostring(内容)
  toast.show()
end


activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
--载入页面("layout/shell_screenshot")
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
  背景2="#FFFAFAFA"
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

import "android.graphics.Bitmap"
import "android.view.WindowManager"
import "android.widget.PopupMenu"
import "android.widget.FrameLayout"
import "java.io.FileOutputStream"
import "java.io.File"
import "android.net.Uri"
import "android.content.Intent"
import "android.graphics.PorterDuff"
import "android.graphics.PorterDuffColorFilter"
import "android.content.res.ColorStateList"
import "android.graphics.BitmapFactory"
import "android.provider.MediaStore"
import "android.renderscript.Element"
import "android.renderscript.Allocation"
import "android.renderscript.RenderScript"
import "android.graphics.Bitmap"
import "android.renderscript.ScriptIntrinsicBlur"
import "android.graphics.Matrix"

function 高斯模糊(tp,radius1,radius2)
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
  return(blurAndZoom(activity,tp,radius1,radius2))
end
function 获取布局(图片)
  return {
    FrameLayout,
    id="r3";
    layout_width="fill",
    layout_height="fill",
    {
      FrameLayout;
      id="r2";
      layout_width="fill",
      layout_height="fill",
      {
        ImageView;
        scaleType="fitXY";
        layout_width="fill",
        layout_height="fill",
        id="bm2";
      --  adjustViewBounds=true,
      };
      {
        LinearLayout;
        orientation="vertical";
        layout_height="-1",
        layout_width="-1";
        id="r";
        {
          LinearLayout;
          layout_width="fill";
          id="chenjin";
        };
        {
          LinearLayout,
          background="png/t.png",
          layout_gravity="center";
          layout_height="100%h";
          layout_width="95%w";
          {
            LinearLayout;
            layout_width="95%w";
            layout_height="100%h";
            gravity="center";
            background="png/z.png";
            id="e";
            {
              ImageView;
              scaleType="fitXY";
              layout_height="67.5%h";
              layout_width="64%w";
              id="tp";
              adjustViewBounds=true,
            };
          };
        };
      },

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
        --  background=卡片;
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
            background="#80000000";
            {
              CardView;
              layout_margin="16dp";
              -- layout_marginTop="0dp";
              layout_gravity='center';
              CardElevation='-1';
              layout_width='fill';
              layout_height='24dp';
              CardBackgroundColor='#00000000';
              radius='8dp';
              --   background="#80000000";
              id="设置图片按钮";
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
                textColor=0xFFffffff;
                text='设置图片';
                textSize='17sp';
              };
              {
                ImageView;
                src='png/chevron_right.png';
                layout_width='25dp';
                layout_height='25dp';
                layout_gravity='right|center';
                layout_margin='8dp';
                ColorFilter=0xFFffffff;--给图标上色
                id="设置图片";
              };
            };
            {
              CardView;
              layout_margin="16dp";
              -- layout_marginTop="0dp";
              layout_gravity='center';
              CardElevation='-1';
              layout_width='fill';
              layout_height='24dp';
              CardBackgroundColor='#00000000';
              radius='8dp';
              --   background="#80000000";
              id="设置背景按钮";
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
                textColor=0xFFffffff;
                text='设置背景';
                textSize='17sp';
              };
              {
                ImageView;
                src='png/chevron_right.png';
                layout_width='25dp';
                layout_height='25dp';
                layout_gravity='right|center';
                layout_margin='8dp';
                ColorFilter=0xFFffffff;--给图标上色
                id="设置背景";
              };
            };
            {
              CardView;
              layout_gravity="bottom|right";
              radius="30dp";
              layout_margin="24dp",
              layout_width="60dp";
              BackgroundColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");--卡片背景颜色--#F17F42
              layout_height="60dp";
              --  layout_marginRight="20dp";
              CardElevation='3dp';--卡片阴影
              id="fltBtn";
              {
                LinearLayout;
                style="?android:attr/buttonBarButtonStyle";
                layout_gravity="center";
                layout_width="74dp";
                layout_height="74dp";
                id="menu_father",
                onClick=function(l,v)
                  pop=PopupMenu(activity,l)
                  import "android.graphics.PixelFormat"
                  menu=pop.Menu
                  menu.add("保存图片").onMenuItemClick=function()
                    task(1,保存分享)
                    -- bc()
                  end
                  menu.add("分享").onMenuItemClick=function()
                    hh("123.png")
                    fx()
                  end
                  menu.add("设置背景颜色").onMenuItemClick=function()
                    szbj()
                  end
                  menu.add("开启旧版").onMenuItemClick=function()
                    activity.newActivity('jietu/main')
                  end
                  pop.show()
                end,
                {
                  ImageView;
                  src="png/ic_dots_vertical.png";
                  ColorFilter="#FFFFFFFF",
                  layout_gravity="center";
                  layout_width="27dp";
                  layout_height="27dp";
                };
              };
            };
          };
        };
      };
    };

  };
end
activity.setContentView(loadlayout(获取布局("png/z.png")))
local attrsArray = {android.R.attr.selectableItemBackgroundBorderless}
local typedArray =activity.obtainStyledAttributes(attrsArray)
ripple=typedArray.getResourceId(0,0)
function mmp(颜色)
  return ColorStateList(
  int[0].class{int{}},
  int{颜色})
end
function ly(颜色)
  local bck=Button(activity).background
  bck.setColor(mmp(颜色))
  return bck
end


local sdk = Build.VERSION.SDK_INT
if sdk >= 19 then
  local lp = chenjin.getLayoutParams()
  lp.height =activity.getResources().getDimensionPixelSize(luajava.bindClass("com.android.internal.R$dimen")().status_bar_height )
  chenjin.setLayoutParams(lp)
  activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS);
 else
  chenjin.setVisibility(View.GONE)
end

--[[local fd=io.open("/sdcard/轻工具箱/带壳截图/")
if fd == nil then
  os.execute("mkdir /mnt/sdcard/轻工具箱/带壳截图/")
end]]


--[[tp.onClick=function()
  import "android.content.Intent"
  local intent= Intent(Intent.ACTION_PICK)
  intent.setType("image/*")
  this.startActivityForResult(intent,1)
end]]

w=activity.width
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

      if 图片接收模式=="修改内容" then
        ActivityResultBitmap2=ActivityResultBitmap
        tp.setImageBitmap(ActivityResultBitmap2)
        zbg=ActivityResultBitmap.height
        zbk=ActivityResultBitmap.width
        y=ActivityResultBitmap.getPixel(zbk/2,zbg/2)
        -- r.backgroundColor=y
        r2.backgroundColor=y
        --  r3.backgroundColor=y
        bm2.setImageBitmap(高斯模糊(ActivityResultBitmap,25,2))
       else
        --activity.setContentView(loadlayout(获取布局("png/z.png")))
        tp2.setImageBitmap(ActivityResultBitmap)
      end
    end



    return true
  end
end
function shot()
  fltBtn.setVisibility(View.GONE)
  view =activity.getWindow().getDecorView();
  display=activity.getWindowManager().getDefaultDisplay();
  view.layout(0, 0, display.getWidth(), display.getHeight());
  view.setDrawingCacheEnabled(true)
  --允许当前窗口保存缓存信息，这样getDrawingCache()方法才会返回一个Bitmap
  bmp = Bitmap.createBitmap(view.getDrawingCache());
  return bmp
end

function fx()
  intent = Intent();
  intent.setAction(Intent.ACTION_SEND);
  intent.putExtra(Intent.EXTRA_STREAM,picture.."123.png");
  intent.setType("image/png");
  activity.startActivity(Intent.createChooser(intent,"分享图片"));
end


function hh(mz)
  local bd=shot()
  local f=File(picture..mz)
  f.createNewFile();
  local fd=FileOutputStream(f);
  if bd.compress(Bitmap.CompressFormat.PNG,90,fd)~=nil then
    fd.close();
  end
  fltBtn.setVisibility(View.VISIBLE)
end
function bc()
  local mz=os.time()..".png"
  fltBtn.setVisibility(View.GONE)
  hh(mz)
  提示("已保存到 "..picture..mz)
  fltBtn.setVisibility(View.VISIBLE)

end
function ysjb(bit)
  import "android.graphics.drawable.GradientDrawable"

  for u=1,100 do
    jjb=bit.getPixel(zbk/2-u,zbg/2-u)
    jjbb=bit.getPixel(zbk-u,zbg-u)
    if y~=jjb and y~=jjbb and jjbb~=jjb then
      break
    end
  end
  g=GradientDrawable(GradientDrawable.Orientation.BOTTOM_TOP,
  {jb,jjb,jjbb})
  r2.background=g
end

function szbj()
  bj={"渐变","自动汲取颜色","粉红","白","靛蓝色","青绿色","青色","酸橙色","亮蓝","深紫"}
  AlertDialog.Builder(this)
  .setTitle("颜色")
  .setItems(bj,{onClick=function(l,v)
   --控件不可视
bm2.setVisibility(View.INVISIBLE)
      dm={
        y,
        "0xFFE91E63",
        "0xFFFFFFFF",
        "0xFF3F51B5",
        "0xFF009688",
        "0xFF0097A7",
        "0xFFCDDC39",
        "0xFF03A9F4",
        "0xFF673AB7"
      }
      if ActivityResultBitmap ~= nil then
        for i=1,#dm do
          if v==i then
           -- r.backgroundColor=tonumber(dm[i])
            r2.backgroundColor=tonumber(dm[i])
           -- r3.backgroundColor=tonumber(dm[i])
            break
          end

        end
        if v==0 then
          ysjb(ActivityResultBitmap)
        end
       else
        提示("请选择图片")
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
activity.ActionBar.hide()
波纹(menu_father,0xFF7F7F7F)

import "java.io.File"
--布局表中调用
import "android.graphics.Typeface"
function 字体(t)
  return Typeface.createFromFile(File(activity.getLuaDir().."/res/"..t..".ttf"))
end








































sdcard="/sdcard/Asd box/picture/"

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






--[[function savepng(bitmap,name)
  local f=File(sdcard..name)
  local path=BufferedOutputStream(FileOutputStream(f))
  bitmap.compress(Bitmap.CompressFormat.JPEG,50,path)
end]]
function savepng(bm,name,质量)
  if bm then
    import "java.io.FileOutputStream"
    import "java.io.File"
    import "android.graphics.Bitmap"
    name=tostring(name)
    f = File(name)
    out = FileOutputStream(f)
    bm.compress(Bitmap.CompressFormat.PNG,质量, out)
    out.flush()
    out.close()
    return true
   else
    return false
  end
end
function 保存分享()
  --  bit.fullScroll(ScrollView.FOCUS_DOWN);
  view=r2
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
              Text="保存(PNG，100)";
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
              Text="保存(PNG，95)";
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
              Text="保存(PNG，80)";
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
              Text="保存(PNG，70)";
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
              Text="保存(PNG，50)";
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
              Text="分享(PNG，70)";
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
        savepng(bmp,--[[tostring(ed.getText())..]]sdcard..model_time.."文字转图.png",质量)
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

设置图片按钮.onClick=function()
  图片接收模式="修改内容"
  import "android.content.Intent"
  local intent= Intent(Intent.ACTION_PICK)
  intent.setType("image/*")
  this.startActivityForResult(intent,1)

end
设置背景按钮.onClick=function()
  pop2=PopupMenu(activity,设置背景)
  menu=pop2.Menu
  menu.add("高斯模糊").onMenuItemClick=function(a)
--控件可视
bm2.setVisibility(View.VISIBLE)
  end
  menu.add("设置为颜色").onMenuItemClick=function(a)
szbj()
  end
  pop2.show()--显示@音六站长～
end