require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
import "layout"
import "com.lua.game.GameView"
activity.setTitle('AndroLua+')
--activity.setTheme(android.R.style.Theme_Holo_Light)
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
--activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS);--沉浸状态栏
activity.ActionBar.hide()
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
夜间模式=io.open("/data/data/"..activity.getPackageName().."/夜间模式.xml"):read("*a")
if 夜间模式=="打开" then
  导航栏=0xFF191919
 else
  导航栏=0xFFFFFFFF
end
activity.getWindow().setNavigationBarColor(导航栏)

rla=RelativeLayout(activity)
activity.setContentView(rla)
game=GameView(activity)
game.初始化()

game.添加图片(loadbitmap("plane.png"))
game.添加图片(loadbitmap("explosion.png"))
game.添加图片(loadbitmap("yellow_bullet.png"))
game.添加图片(loadbitmap("blue_bullet.png"))
game.添加图片(loadbitmap("small.png"))
game.添加图片(loadbitmap("middle.png"))
game.添加图片(loadbitmap("big.png"))
game.添加图片(loadbitmap("bomb_award.png"))
game.添加图片(loadbitmap("bullet_award.png"))
game.添加图片(loadbitmap("pause1.png"))
game.添加图片(loadbitmap("pause2.png"))
game.添加图片(loadbitmap("bomb.png"))

game.开始游戏()
rla.addView(game)
