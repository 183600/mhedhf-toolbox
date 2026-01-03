activity.setTitle("保存桌面壁纸")--标题

--布局表
layout={
  RelativeLayout;
  layout_height="fill";
  layout_width="fill";
  id='保存桌面壁纸背景LinearLayout';
    {
    CardView;
    layout_width="match_parent";
    layout_height="wrap_content";
   -- layout_gravity="left";
    layout_margin="5dp";
    radius="0dp";
    Elevation="1000000000000dp"; 
    CardBackgroundColor=0x00000000;
    --layout_marginTop="24dp";
  {
    LinearLayout;
    id='mToolbar';
        layout_width='fill';--布局宽度
    layout_margin="5dp";
    layout_height="56dp";
    orientation="vertical";
  --  background=io.open("/data/data/"..activity.getPackageName().."/顶栏颜色储存.xml"):read("*a");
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
                {
          ImageView;
          layout_height="28dp";
          src="png/__ic_fltbtn.png";
          id="Sideslip";
         colorFilter="#ffffffff";   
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
          text="保存桌面壁纸";
          textColor=0xffffffff;
          layout_gravity="center";
          textSize="18sp";
          Typeface=字体("Product");
          id="标题";
        };
      };

      {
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
          src="png/qwe.png";
                    id="bc";
          colorFilter="#ffffffff";
          layout_width="25dp";
        };
      };
    

    };
 };
  };
  {
    ImageView;
    id="drc";
    scaleType="fitXY";
    layout_height="fill";
    layout_alignParentBottom="true";
    layout_width="fill";
  };

};

st=(loadlayout(layout))
添加页面到主页(st)--添加控件


--将桌面壁纸保存到sdcard所使用的模块
function SavePicture(name,bm)
  if bm then
    --bm为图片对象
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
import"android.view.animation.*"

--动画展示顶栏，暗示可隐藏（并没有什么用）
--mToolbar.setAnimation(TranslateAnimation(0,0,-mToolbar.LayoutParams.height,0).setDuration(500).setFillAfter(true))





--设置"获取"按钮的单机事件
--function hq.onClick(v)
  wallpaperManager = WallpaperManager.getInstance(this);
  --获取壁纸图片
  wallpaperDrawable = wallpaperManager.getDrawable();
  --绘制缓存
  drc.setDrawingCacheEnabled(true);
  --设置图片
  drc.setImageDrawable(wallpaperDrawable);
--end



--设置"保存按钮的单击事件
function bc.onClick(v)
  --获取ImageView的图片
  drc.setDrawingCacheEnabled(true);
  bm=drc.getDrawingCache();
picture="/sdcard/Asd box/picture/"
时间=os.date("%Y-%m-%d %H:%M:%S")
  --设置保存路径(好像不能保存在sdcard内的文件夹里)
  name=picture..时间.."桌面壁纸.png"

  --执行保存模块
  print("保存成功！".."\n".."路径:"..name)
  SavePicture(name,bm)


end
Sideslip.onClick=function(v)
  隐藏控件(保存桌面壁纸背景LinearLayout)
  end
波纹(Sideslip,0xFF7F7F7F)
波纹(bc,0xFF7F7F7F)
