require "import"
import "android.view.animation.AlphaAnimation"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
--import "layout"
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
picture="/sdcard/Asd box/picture/"
   activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
import "java.io.File"
--布局表中调用
import "android.graphics.Typeface"
function 字体(t)
  return nil
end
activity.setContentView(loadlayout"jietu/layout")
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

--。sz.background=ly(0xFF00C4FF)
--.background=ly(0xFF00C4FF)
local sdk = Build.VERSION.SDK_INT
if sdk >= 19 then
  local lp = chenjin.getLayoutParams()
  lp.height =activity.getResources().getDimensionPixelSize(luajava.bindClass("com.android.internal.R$dimen")().status_bar_height )
  chenjin.setLayoutParams(lp)
  activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS);
else
  chenjin.setVisibility(View.GONE)
end

local fd=io.open(picture)
if fd == nil then
  os.execute("mkdir "..picture)
end


tp.onClick=function()
  import "android.content.Intent"
  local intent= Intent(Intent.ACTION_PICK)
  intent.setType("image/*")
  this.startActivityForResult(intent,1)  
end

function onActivityResult(requestCode,resultCode,intent)
   if intent then
     bit=nil
     uri=tostring(intent.getData())--轉成字符串
    if uri:match("file://(.+)") then--判斷是否有file://
     fileSrc=uri:gsub("file://","")
     bit =BitmapFactory.decodeFile(fileSrc)       
   print(fileSrc,bit)
     tp.setImageBitmap(bit)
    -- image.setImageBitmap(loadbitmap(uri:gsub("file://","")))--有就直接替換file://為空並且設置為圖片
    else--沒有file://就讀取uri獲得bitmap直接設置
    local cursor =this.getContentResolver ().query(intent.getData(), nil, nil, nil, nil)
    cursor.moveToFirst()
    local idx = cursor.getColumnIndex(MediaStore.Images.ImageColumns.DATA)
    fileSrc = cursor.getString(idx)
    --fileSrc回调路径路径
     bit =BitmapFactory.decodeFile(fileSrc)   
    tp.setImageBitmap(bit)
  end
    zbg=bit.height
    zbk=bit.width
    y=bit.getPixel(zbk/2,zbg/2)
    r.backgroundColor=y
    
import "com.nirenr.Color"
import "android.graphics.Color"
menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

end
end
function shot()
  card.setVisibility(View.GONE)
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
  card.setVisibility(View.VISIBLE)
end
function bc()
  local model_time=tostring(os.date("%Y-%m-%d-%H:%M"))
      local mz=model_time.."带壳截图.png"
      hh(mz)
      print("已保存到"..picture)
end
function ysjb()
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
r.background=g
end

function szbj()
  bj={"渐变","粉红","白","靛蓝色","青绿色","青色","酸橙色","亮蓝","深紫"}
  AlertDialog.Builder(this)
  .setTitle("颜色")
  .setItems(bj,{onClick=function(l,v)
      dm={
        "0xFFE91E63",
        "0xFFFFFFFF",
        "0xFF3F51B5",
        "0xFF009688",
        "0xFF0097A7",
        "0xFFCDDC39",
        "0xFF03A9F4",
        "0xFF673AB7"
      }
    if bit ~= nil then
       for i=1,#dm do      
        if v==i then        
          r.backgroundColor=tonumber(dm[i])
          break
        end
     
     end
   if v==0 then
   ysjb()  
   end
 else
 print("请选择图片")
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
Sideslip.onClick=function(v)
  activity.finish()
--相当于FusionAPP的退出页面与退出程序 
  end
activity.ActionBar.hide()
波纹(Sideslip,0xFF7F7F7F)
波纹(sz,0xFF7F7F7F)

import "com.nirenr.Color"
import "android.graphics.Color"
menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
sz.onClick=function()
  pop=PopupMenu(activity,menu2)
  import "android.graphics.PixelFormat"
  menu=pop.Menu
  menu.add("保存图片").onMenuItemClick=function() 
    bc() 
  end
  menu.add("分享").onMenuItemClick=function()
    hh("123.png")
    fx()
  end
  menu.add("设置背景颜色").onMenuItemClick=function()
    szbj()
  end
  menu.add("捐赠作者").onMenuItemClick=function()
    url="mqqwpa://im/chat?chat_type=wpa&uin="..tostring(2579988653)
    activity.startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(url)))
end
  pop.show()
end