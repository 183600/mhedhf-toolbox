require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
import "http"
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
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
import "mods.tabfunc"--存储功能
layout=
{
  LinearLayout,
  orientation="vertical",
  layout_width="fill",
  layout_height="fill",
  Gravity="center|top",
  background=顶栏顶栏;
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
    layout_height="fill";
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
          text="QQ头像获取";
          layout_marginLeft="6sp";
          textColor=顶栏部件;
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
         src="png/ic_dots_vertical.png";
          id="menu1";
          colorFilter=0xFFffffff;
          layout_width="25dp";
        };
      };

    };
    {
      CardView;
      layout_width="fill";
      layout_height="fill";
      radius="8dp";
      layout_margin='0dp';
      -- id="generate";
      Elevation="0dp";
      id="背景qwe",
      backgroundColor=背景;
      layout_gravity="center";
      {
        LinearLayout,
        orientation="vertical",
        layout_width="fill",
        layout_height="fill",
        Gravity="center|top",
        backgroundColor=背景;

        {
          CardView;
          radius="8dp";
          layout_width="match_parent";
          layout_margin="0dp";
          Elevation="0dp";
          layout_height="wrap_content";
          background=卡片;
          layout_margin="16dp";
       --   layout_marginTop="0dp";
          {
            EditText,
            layout_width="fill",
            layout_height="26%h",
            background="#00000000",
            hint="QQ号";
            Typeface=字体("Product2");
            textColor=文字;
            hintTextColor=文字123;
            Gravity="top",
            padding="16dp",
            textSize="18sp";
            id="edit",
          },
        };
        {
          CardView;--卡片控件
          id="floatbuttonm";

          -- layout_gravity='bottom|right';--子控件在父布局中的对齐方式
          CardElevation='3dp';--卡片阴影
          layout_width='60dp';--卡片宽度
          layout_height='60dp';--卡片高
          radius='30dp';--卡片圆角   
          CardBackgroundColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");--卡片背景颜色--#F17F42
          {
            LinearLayout;
            orientation="horizontal";
            layout_gravity="center";
            Gravity="center",
            id="显示";
            {
              ImageView;
              layout_margin="10dp";
              -- layout_marginLeft="36dp";
              layout_width="27dp";
              ColorFilter=0xffffffff;--给图标上色
              layout_gravity="center";
              src="png/qwe.png";--获得当前网页的图标   ;
              layout_height="27dp";
            };
          };
        };
        {
          CardView,
          layout_width="match_parent",
          -- layout_height="28%h",
          cardElevation="0dp",
          radius="8dp";
          --layout_marginTop='0dp';
          layout_margin="16dp";
          Elevation="0dp";
          background=卡片;
          {
            LinearLayout,
            orientation="vertical",
            layout_width="match_parent",
            --  layout_height="28%h",
            {
              LinearLayout,
              orientation="horizontal",
              layout_width="fill",
              layout_height="44dp",
              --background="#ccaaee",
              layout_margin="8dp";
              Gravity="center|left",
              {
                TextView,
                layout_height="44dp",
                layout_width="52%w",
                Gravity="left",
                paddingLeft="40",
                textColor="#808080",
                text="",
                textSize="18sp",
              },
              {
                ImageView,
               -- src="png/trans_full_screen_normal",
                layout_width="0",
                layout_height="23dp",
                layout_marginBottom="0dp",
                layout_weight="1",
                ColorFilter=文字;--给图标上色
                id="FullScreen",
              },
              {
                ImageView,
                src="fanyi/img/trans_copy_normal.png",
                layout_width="0",
                layout_marginBottom="0dp",
                layout_height="23dp",
                layout_weight="1",
                ColorFilter=文字;--给图标上色
                id="copy",
              },
              {
                ImageView,
                src="png/syvg.png",
                layout_width="0",
                layout_marginBottom="0dp",
                layout_height="25dp",
                layout_weight="1",
                ColorFilter=文字;--给图标上色
                id="share",
              },
            },
            {
              CardView,
              layout_width="match_parent",
              -- layout_height="28%h",
              cardElevation="0dp",
              radius="8dp";
              --layout_marginTop='0dp';
              layout_height="22%h",
              layout_margin="14dp";
              Elevation="0dp";
              layout_gravity="center";--重力
              background=卡片;
              {
                ImageView;
                --  src="http://q.qlogo.cn/headimg_dl?dst_uin="..lj.."&spec=640&img_type=jpg";
                layout_height="22%h",
                --  layout_margin="14dp";
                layout_width="fill";
                id="cgpng";
                layout_gravity="center";--重力
              };
            };
          },
        },
      },
    },
  };
};
activity.setContentView(loadlayout(layout))


显示.onClick=function()
  local m=edit.Text
  local api="http://q.qlogo.cn/headimg_dl?dst_uin="..m.."&spec=640&img_type=jpg"
  local wx=api

  if edit.Text == "" or #edit.Text < 5 or #edit.Text > 10 then
    edit.Error="请输入"
   else
    Http.get(wx,nil,"utf8",nil,function(code,content,cookie,header)
      if(code==200 and content)then
        lj= edit.text
        cgpng.setImageBitmap(loadbitmap("http://q.qlogo.cn/headimg_dl?dst_uin="..lj.."&spec=640&img_type=jpg"))
      end
    end)
  end
end

function 复制文本(str)
  import "android.content.*"
  activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(str)
  print("已复制")
end
copy.onClick=function()
  if #edit.text==0 then
    edit.Error="请输入"
  else
  m=edit.Text
  复制文本("http://q.qlogo.cn/headimg_dl?dst_uin="..m.."&spec=640&img_type=jpg")
end
end
picture="/Asd box/picture/"
share.onClick=function()
  if #edit.text==0 then
    edit.Error="请输入"
  else
  print"正在调用系统下载..."
  import "android.content.Context"
  import "android.net.Uri"

  downloadManager=activity.getSystemService(Context.DOWNLOAD_SERVICE);
  url=Uri.parse("http://q.qlogo.cn/headimg_dl?dst_uin="..lj.."&spec=640&img_type=jpg");
  request=DownloadManager.Request(url);
  request.setAllowedNetworkTypes(DownloadManager.Request.NETWORK_MOBILE|DownloadManager.Request.NETWORK_WIFI);
  request.setDestinationInExternalPublicDir(picture,"QQ头像获取"..lj..".jpg");
  request.setNotificationVisibility(DownloadManager.Request.VISIBILITY_VISIBLE_NOTIFY_COMPLETED);
  downloadManager.enqueue(request);
end

end


activity.ActionBar.hide()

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
波纹(menu,0xFF7F7F7F)
波纹(share,0xFF7F7F7F)
波纹(copy,0xFF7F7F7F)
波纹(显示,0xFF7F7F7F)
menu.onClick=function(v)
  --悬浮按钮点击时执行的事件
  pop=PopupMenu(activity,menu2)
  menu=pop.Menu
  menu.add("关于").onMenuItemClick=function(a)
    --普通对话框
    AlertDialog.Builder(this)
    .setTitle("关于")
    .setMessage("API由q.qlogo.cn提供")
    .setNegativeButton("确定",nil)
    .show()
  end
  pop.show()--显示@音六站长～
end
--activity.ActionBar.hide()

import "com.nirenr.Color"
import "android.graphics.Color"
if 夜间模式=="打开" then
 else
  import "com.nirenr.Color"
  import "android.graphics.Color"
  menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
  Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

end