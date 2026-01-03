require "import"
import "android.widget.*"
import "android.view.*"
import "android.app.AlertDialog"
import "android.widget.RelativeLayout"
import "android.content.Context"
import "android.R$id"
import "com.androlua.Http"
import "android.widget.TextView"
import "android.content.res.ColorStateList"
import "android.widget.LinearLayout"
import "android.widget.ImageView"
import "android.view.Gravity"
import "android.graphics.drawable.GradientDrawable"
import "android.widget.CardView"
import "com.androlua.R$drawable"
import "android.R$drawable"
import "java.io.File"
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
--标题
activity.setTitle('加载中...')
夜间模式=io.open("/data/data/"..activity.getPackageName().."/夜间模式.xml"):read("*a")
if 夜间模式=="打开" then
  背景=0xFF191919
  背景2="#FF191919"
  卡片=0xFF212121
  底栏="#FF191919"
  文字=0xFFffffff
  小标题="#9fffffff"
  顶栏顶栏="#FF191919"
  顶栏部件=0xFFffffff
  activity.setTheme(android.R.style.Theme_Material)
 else
  背景=0xFFFAFAFA
  背景2="#FFFAFAFA"
  卡片=0xFFF0F0F0
  底栏="#FFffffff"
  文字=0xff2c2c2c
  小标题=io.open("/data/data/"..activity.getPackageName().."/主页小标题颜色.xml"):read("*a")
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
--顶栏渐变
import "android.graphics.drawable.GradientDrawable"
function 渐变(left_jb,right_jb,id)
  drawable = GradientDrawable(GradientDrawable.Orientation.TR_BL,{
    right_jb,--右色
    left_jb,--左色
  });
  id.setBackgroundDrawable(drawable)
end
--渐变(0xFFFA9371,0xFFFA58B1,toolbarParent)
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
import "mods.tabfunc"--存储功能
Http.get("http://m.wufazhuce.com/",function(code,content)
  if code==200 then
    一言=content:match([[<p%sclass="text%pcontent%pshort"%sid="quote">(.-)</p>]])
    一图=content:match([[<div%sclass="home%pimg"%sstyle="background%pimage:url%p(.-)%p">]])
    一言标题=(content:match([[<meta property="og:title" content="(.-)" />
<meta property="og:image" content="http://image.wufazhuce.com/]])):match("「ONE · 一个」(.+)")
    摄影作者=content:match([[</span>摄影 | (.-)</p>
	<p class="day">]])
    目标链接=content:match([[<meta property="og:url" content="(.-)" />
<meta property="og:title" content="「ONE · 一个」]])
    时间=os.date("Nov.%Y年%m月%d日")
    YL=
    {
      RelativeLayout;
      layout_width='fill';--布局宽度
      layout_height='fill';--布局高度
      {
        ImageView;--图片控件
        src='by.png';--图片路径
        layout_width='fill';--图片宽度
        layout_height='70dp';--图片高度
        scaleType='fitXY';--图片显示类型
      };
      {
        LinearLayout;
        layout_width='fill';--宽
        layout_height='fill';--高
        {
          LinearLayout;
          orientation='vertical';--重力属性
          layout_width='fill';--布局宽度
          layout_height='fill';--布局高度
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
            background=顶栏顶栏;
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
                  text=activity.Title;
                  textColor=顶栏部件;
                  layout_gravity="center";
                  textSize="18sp";
                  Typeface=字体("Product");
                  id="标题";
                };
              };

              --[[  {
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
          src="png/ic_dots_vertical.png";
          id="menu1";
          colorFilter="#ff000000";
          layout_width="25dp";
        };
      };]]


            };

          };
          {
            CardView;--卡片控件
            layout_margin='10dp';--卡片边距
            elevation='10dp';--阴影属性
            layout_width='fill';--卡片宽度
            layout_height='wrap';--卡片高度
            radius='8dp';--卡片圆角
            layout_Gravity='center';--重力属性(
            {
              ImageView;--图片控件
              src=一图;--图片路径
              layout_width='fill';--图片宽度
              layout_height='fill';--图片高度
              scaleType='fitXY';--图片显示类型
              id="ml";
            };
          };
          {
            CardView;--卡片控件
            layout_margin='10dp';--卡片边距
            elevation='0dp';--阴影属性
            layout_width='fill';--卡片宽度
            layout_height='wrap';--卡片高度
            radius='0dp';--卡片圆角
            layout_Gravity='center';--重力属性(
            background="#00000000",
            {
              TextView;--文本控件
              layout_width='fill';--文本宽度
              layout_height='fill';--文本高度
              layout_Gravity='center';--重力属性(
              textColor=文字;--文本颜色
              text=一言;--显示的文本
              textSize='15dp';--文本大小
              id="ml1";
              Typeface=字体("Product2");
            };
          };
          {
            CardView;--卡片控件
            layout_margin='10dp';--卡片边距
            elevation='0dp';--阴影属性
            layout_width='fill';--卡片宽度
            layout_height='wrap';--卡片高度
            radius='0dp';--卡片圆角
            layout_Gravity='center';--重力属性(
            background="#00000000",
            {
              TextView;--文本控件
              layout_width='fill';--文本宽度
              layout_height='fill';--文本高度
              layout_Gravity='center';--重力属性(
              textColor=文字;--文本颜色
              text=时间;--显示的文本
              textSize='15dp';--文本大小
              id="t";
              Typeface=字体("Product");
            };
          }
        }
      }
    }
    activity.setContentView(loadlayout(YL))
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
    波纹(Sideslip,0xFF7F7F7F)
    --波纹(menu,0xFF7F7F7F)

    import "com.nirenr.Color"
    import "android.graphics.Color"
    if 夜间模式=="打开" then

     else
      import "com.nirenr.Color"
      import "android.graphics.Color"
      --menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
      Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

    end
    t.TextIsSelectable=true
    function SavePicture(name,bm)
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
    --标题
    标题.text=("图颜文("..一言标题..")")
    --  webView.addView(loadlayout())
    -- 设置顶栏标题("图颜文("..一言标题..")")
    ml.onClick=function()
      items={"保存图片","复制图片链接"}
      gbvvvv=AlertDialog.Builder(this)
      gbvvvv.setTitle("")
      gbvvvv.setNegativeButton("",nil)
      gbvvvv.setItems(items,{onClick=function(l,v)
          if v==0 then
            picture="/sdcard/Asd box/picture/"
            import "android.view.WindowManager"
            print("图片已保存")
            model_time=tostring(os.date("%Y-%m-%d-%H:%M"))
            Http.download(一图,picture..model_time..".png",function(a)
            end)
          end
          if v==1 then
            --先导入包
            import "android.content.*"
            activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(一图)
            print("文本已复制")
          end

        end})
      显示=gbvvvv.show()
    end
    ml1.onClick=function()
      --先导入包
      import "android.content.*"
      activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(一言)
      print("文本已复制")
    end
  end

  --波纹函数
  function 波纹(id,颜色)
    import "android.content.res.ColorStateList"
    local attrsArray = {android.R.attr.selectableItemBackgroundBorderless}
    local typedArray =activity.obtainStyledAttributes(attrsArray)
    ripple=typedArray.getResourceId(0,0)
    Pretend=activity.Resources.getDrawable(ripple)
    Pretend.setColor(ColorStateList(int[0].class{int{}},int{颜色}))
    id.setBackground(Pretend.setColor(ColorStateList(int[0].class{int{}},int{颜色})))end
  波纹(ml1,0xFF7F7F7F)
  --波纹(t,0xFF7F7F7F)
end)
--print("无法获取图文内容")
-- refresh.setRefreshing(false)
activity.ActionBar.hide()
