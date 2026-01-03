function 提示(e)
print(e)
  end
  import "android.app.ActionBar"
import "android.graphics.drawable.ColorDrawable"

import "android.graphics.Bitmap"
import "java.io.FileOutputStream"
import "java.io.File"
import "android.content.Intent"
import "android.provider.MediaStore"
import "android.graphics.BitmapFactory"
import "android.graphics.Canvas"
import "android.graphics.Paint"

st=(loadlayout(
{
LinearLayout;
  layout_height="fill";
  orientation="vertical";
  layout_width="fill";
  background=背景3,
  id='图片拼接背景LinearLayout';
  {
  LinearLayout;--线性布局
    id='标题栏承载器';
    layout_width='fill';--布局宽度
    Orientation='vertical';--布局方向
    };
    --[[ {
    LinearLayout;
 --   BackgroundColor=returntheme();
    layout_height="0";
    layout_width="fill";
    elevation="2dp";
    id="status_bar";
  };]]

  {
  GridView;
    layout_marginTop="3dp",--布局顶距
    layout_width="fill";
    id="grid";
    numColumns=3;
    layout_height="fill";
    };
  }))
  标题栏承载器.addView(loadlayout(获取标题栏("图片拼接",图片拼接背景LinearLayout,返回数据,true,"png/qwe.png")))--添加控件
添加页面到主页(st)--添加控件
--分类查看工具背景外=分类查看工具背景外
添加按钮(Sideslip右,menu左,"menux","png/plus.png")
menu.onClick=function()
          if #data==0 then
            提示("请添加图片")
           elseif #data<2 then
            提示("至少添加2张图片")
           elseif #data>=2 then
            local h=0
            local w=0
            local hw={}
            pop=PopupMenu(activity,menu5)
            menu=pop.Menu
            menu.add("纵向拼接").onMenuItemClick=function(a)
              for k,v in ipairs(data) do
                src=BitmapFactory.decodeFile(v.img)
                h=h+src.getHeight()
                w=w+src.getWidth()
                hw[k]=src.getWidth()
                src.recycle()
              end
              table.sort(hw)
              w=hw[#hw]
              bmp = Bitmap.createBitmap(w, h, src.getConfig());
              paint = Paint();
              canvas = Canvas(bmp);
              h=0
              w=0
              for k,v in ipairs(data) do
                w=0
                src=BitmapFactory.decodeFile(v.img)
                h=h+src.getHeight()
                canvas.drawBitmap(src,w,h-src.getHeight(),paint)
                src.recycle()
              end
              local suiji = os.date("%Y-%m-%d %H:%M:%S")
              SavePicture("/sdcard/Asd box/picture/"..suiji..".png",bmp)

            end
            menu.add("横向拼接").onMenuItemClick=function(a)
              -- w=0
              for k,v in ipairs(data) do
                src=BitmapFactory.decodeFile(v.img)
                --   src.width=3000
                --  src.setWidth(3000)
                h=h+src.getHeight()
                w=w+src.getWidth()
                hw[k]=src.getHeight()
                src.recycle()
              end
              table.sort(hw)
              h=hw[#hw]
              bmp = Bitmap.createBitmap(w, h, src.getConfig());
              paint = Paint();
              canvas = Canvas(bmp);
              h=0
              w=0
              hw={}
              for k,v in ipairs(data) do
                h=0
                src=BitmapFactory.decodeFile(v.img)
                w=w+src.getWidth()
                canvas.drawBitmap(src,w-src.getWidth(),h,paint)
                src.recycle()
              end
              local suiji = os.date("%Y-%m-%d %H:%M:%S")
              SavePicture("/sdcard/Asd box/picture/"..suiji..".png",bmp)
            end           
          pop.show()--显示@音六站长～
          end
        end
menux.onClick=function()
local intent= Intent(Intent.ACTION_PICK)
  intent.setType("image/*")
  this.startActivityForResult(intent, 1)
  function onActivityResult(requestCode,resultCode,intent)
  if intent then
    local cursor =this.getContentResolver ().query(intent.getData(), nil, nil, nil, nil)
      cursor.moveToFirst()
      local idx = cursor.getColumnIndex(MediaStore.Images.ImageColumns.DATA)
      local fileSrc = cursor.getString(idx)
      adp.add{img=fileSrc}
      bit=nil
      bit =BitmapFactory.decodeFile(fileSrc)
      end
    end
  end
  menu.onClick=function()
if #data==0 then
  提示("请添加图片")
   elseif #data<2 then
    提示("至少添加2张图片")
   elseif #data>=2 then
    local h=0
    local w=0
    local hw={}
    pop=PopupMenu(activity,menu2)
    local menu=pop.Menu
    menu.add("纵向拼接").onMenuItemClick=function(a)
    for k,v in ipairs(data) do
      src=BitmapFactory.decodeFile(v.img)
        h=h+src.getHeight()
        w=w+src.getWidth()
        hw[k]=src.getWidth()
        src.recycle()
        end
        table.sort(hw)
      w=hw[#hw]
      bmp = Bitmap.createBitmap(w, h, src.getConfig());
      paint = Paint();
      canvas = Canvas(bmp);
      h=0
      w=0
      for k,v in ipairs(data) do
      w=0
        src=BitmapFactory.decodeFile(v.img)
        h=h+src.getHeight()
        canvas.drawBitmap(src,w,h-src.getHeight(),paint)
        src.recycle()
        end
        local suiji = os.date("%Y-%m-%d %H:%M:%S")
      SavePicture("/sdcard/Asd box/picture/"..suiji..".png",bmp)

      end
      menu.add("横向拼接").onMenuItemClick=function(a)
    -- w=0
      for k,v in ipairs(data) do
      src=BitmapFactory.decodeFile(v.img)
        --   src.width=3000
        --  src.setWidth(3000)
        h=h+src.getHeight()
        w=w+src.getWidth()
        hw[k]=src.getHeight()
        src.recycle()
        end
        table.sort(hw)
      h=hw[#hw]
      bmp = Bitmap.createBitmap(w, h, src.getConfig());
      paint = Paint();
      canvas = Canvas(bmp);
      h=0
      w=0
      hw={}
      for k,v in ipairs(data) do
      h=0
        src=BitmapFactory.decodeFile(v.img)
        w=w+src.getWidth()
        canvas.drawBitmap(src,w-src.getWidth(),h,paint)
        src.recycle()
        end
        local suiji = os.date("%Y-%m-%d %H:%M:%S")
      SavePicture("/sdcard/Asd box/picture/"..suiji..".png",bmp)
      end
      pop.show()--显示@音六站长～
    end
  end,
  function SavePicture(name,bm)
dialog = ProgressDialog.show(this,"","正在拼接中")
task(function(name,bm)
require "import"
  --import "mods.func"
  if bm then
  name=tostring(name)
    f = File(name)
    out = FileOutputStream(f)
    bm.compress(Bitmap.CompressFormat.PNG,90, out)
    out.flush()
    out.close()
    return name
   else
    return false
    end

    end,name,bm,function(e)
    提示("已保存到"..e)
    dialog.dismiss()
    end)
  end
  data={}
  adp=LuaAdapter(activity,data,{
  LinearLayout;
  gravity="center";
  {
  AbsoluteLayout;
  id="bc";
  layout_width="30%w";
  layout_height="30%w";
  {
  ImageView;
  layout_x="0dp";
  layout_y="0dp";
  id="img";
  layout_width="fill";
  layout_height="fill";
  };
  {
  CardView;
  layout_height="50dp";
  layout_y="80dp";
  radius="25dp";
  layout_width="50dp";
  layout_x="80dp";
  {
  TextView;
  textColor="#ffffff";
  gravity="left";
  text="x";
  textSize="20dp";
  paddingLeft="15dp";
  background="#8F8F8F";
  layout_width="fill";
  layout_height="fill";
  };
  };
  };
  })



  grid.Adapter=adp

  grid.onItemLongClick=function(parent,v,pos,id)
  adp.remove(pos)
  end