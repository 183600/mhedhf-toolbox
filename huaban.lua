import "android.graphics.Color"
import "android.graphics.Matrix"
import "android.graphics.Paint"
import "android.graphics.Canvas"
import "android.R"
import "android.graphics.BitmapFactory"
import "android.graphics.Bitmap"
layout={
  LinearLayout;
  orientation="vertical";
  background=背景3,
  id='画板背景LinearLayout';
  layout_height="-1";
  layout_width="fill";
          {
      LinearLayout;--线性布局
      id='标题栏承载器';
      layout_width='fill';--布局宽度
      Orientation='vertical';--布局方向
    };
  {
    ImageView;
    --layout_marginTop='';--布局顶距
    id="imgView",
    layout_height="-1";
    layout_width="fill";
    layout_weight="1";
  };
 --[[ {
    LinearLayout;
    layout_width="fill";
    layout_height="64dp";
 BackgroundColor="#ffffffff";
    gravity="center";
    orientation="horizontal";
    layout_marginBottom="0dp";
    layout_gravity="center|bottom";
    id="底栏";
    {
      CardView;
      Elevation='0';
      layout_width='168dp';
      layout_height='50dp';
      radius='12dp';
      Elevation="3dp";
      layout_gravity="center";
      CardBackgroundColor="#ffffffff";
      layout_margin="14dp";
      {
        LinearLayout;
        layout_width="fill";
        {
          LinearLayout;
          -- layout_width=w/4;
          layout_weight="1";
          layout_height="fill";
          background="#00000000";
          {
            LinearLayout;
            id="window0";
            gravity="center";
            orientation="vertical",
            layout_width="fill";
            layout_height="fill";
            {
              ImageView;
              src="png/edit_black.png";
              layout_height="24dp";
              id="收藏";
              --padding="10dp";
              layout_width="24dp";
             layout_margin="32dp";
      ColorFilter=文字;--给图标上色
              --找不到图标的老铁可以去酷安了解一下IconsLua+
              layout_gravity="center",
            };
          };
        };
        {
          LinearLayout;
          -- layout_width=w/4;
          layout_weight="1";
          layout_height="fill";
          background="#00000000";
          {
            LinearLayout;
            id="window1";
            gravity="center";
            orientation="vertical",
            layout_width="fill";
            layout_height="fill";
            {
              ImageView;
              src="png/eraser_black.png";
              layout_height="24dp";
              id="工具";
              --padding="10dp";
              layout_width="24dp";
             layout_margin="32dp";
           ColorFilter=文字;--给图标上色
              --找不到图标的老铁可以去酷安了解一下IconsLua+
              layout_gravity="center",
            };
          };
        };
        {
          LinearLayout;
          -- layout_width=w/4;
          layout_weight="1";
          layout_height="fill";
          background="#00000000";
          {
            LinearLayout;
            id="window2";
            gravity="center";
            orientation="vertical",
            layout_width="fill";
            layout_height="fill";
            {
              ImageView;
              src="png/build_black.png";
              layout_height="24dp";
              id="ROM2";
              --padding="10dp";
              layout_width="24dp";
              layout_margin="32dp";
                 ColorFilter=文字;--给图标上色
              --找不到图标的老铁可以去酷安了解一下IconsLua+
              layout_gravity="center",
            };
          };
        };
      };
    };
  };]]
};
st=(loadlayout(layout))
标题栏承载器.addView(loadlayout(获取标题栏("画板",画板背景LinearLayout,返回数据,true)))--添加控件
添加页面到主页(st)--添加控件
--分类查看工具背景外=分类查看工具背景外
import "android.graphics.Paint"
function GF_p(hg)
  return LuaDrawable(function(c,p,d)
    c_c,p_p,d_d = c,p,d
    p.setAntiAlias(true)
    p.setStrokeJoin(Paint.Join.ROUND)
    p.setStrokeCap(Paint.Cap.ROUND)
    p.setColor(0xff000000)
    p.setStyle(p.Style.STROKE)
    c.drawRGB(0xff,0xff,0xff)
    p.setStrokeWidth(10)
    if hg~=nil and #hg>=1 then
      for v=1,#hg do
      --画线
c.drawLine(hg[v][1],hg[v][2],hg[v][3],hg[v][4],p)
      end
    end
  end)
end

local t_y={}
local f_u = GF_p(t_y)
imgView.setImageDrawable(f_u)



local mm_={}
local mc_={}
Sideslip右.addView(loadlayout({
      LinearLayout;
            gravity="center";
      layout_width="56dp";
      layout_height="56dp";
    }))
menu左.addView(loadlayout({
      LinearLayout;
            gravity="center";
      layout_width="56dp";
      layout_height="56dp";
      id="menu2";
      Background=转波纹(文字);
      {
        ImageView;
        layout_height="28dp";
        src="png/undo_black.png";
        --  id="Sideslip1";
        colorFilter=文字;
        -- colorFilter=io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a");
        layout_width="25dp";
      };
    }))
menu2.onClick=function()
  if #t_y==0 then
    else
  for u=1,mc_[1] do
    table.remove(t_y,#t_y)
  end
  table.remove(mc_,1)
  d_d.invalidateSelf()
  end
end
--[[清空.onClick=function()
  table.clear(t_y)
  d_d.invalidateSelf()
end]]


function imgView.OnTouchListener(v,e)
  local ljpe = e.getAction()
  switch(ljpe)
   case MotionEvent.ACTION_DOWN
    x1,y1 = e.getX(),e.getY()
   case MotionEvent.ACTION_MOVE
    x2,y2 = e.getX(),e.getY()
    table.insert(t_y,{x1,y1,x2,y2})--画线
    table.insert(mm_,{x1,y1,x2,y2})
    x1,y1 = e.getX(),e.getY()
    d_d.invalidateSelf()--刷新画布
   case MotionEvent.ACTION_UP
    --print(dump(mm_))
    table.insert(mc_,#mm_)
    table.clear(mm_)
  end
  return true
end
--[[imgView.setOnTouchListener{
  onTouch=function(v,event)
    if event.action==0 then
      x1 = event.getX()
      y1 = event.getY()
     elseif event.action==2 then
      x2 = event.getX()
      y2 = event.getY()
      canvas.drawLine(x1, y1, x2, y2, paint)
      x1 = x2
      y1 = y2
      imgView.setImageBitmap(bitmapcopy)
    end
    return true
  end
}]]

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
function savepng(bm,name)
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
function 保存分享()
  --  bit.fullScroll(ScrollView.FOCUS_DOWN);
view=imgView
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
        savepng(bmp,--[[tostring(ed.getText())..]]sdcard..model_time.."文字转图.png")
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
menu.onClick=function()
pop=PopupMenu(activity,menu5)
menu=pop.Menu
menu.add("清空").onMenuItemClick=function(a)
  table.clear(t_y)
  d_d.invalidateSelf()   
  end
menu.add("保存").onMenuItemClick=function(a)
  task(1,保存分享)
  end
  pop.show()--显示@音六站长～
  end