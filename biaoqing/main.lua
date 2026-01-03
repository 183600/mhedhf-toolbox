require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
import "java.io.File"
import "android.graphics.drawable.Drawable"
import "android.graphics.drawable.BitmapDrawable"
夜间模式=io.open("/data/data/"..activity.getPackageName().."/夜间模式.xml"):read("*a")
if 夜间模式=="打开" then
  导航栏=0xFF191919
 else
  导航栏=0xFFFFFFFF
end
activity.getWindow().setNavigationBarColor(导航栏)
import "layout"

activity.setContentView(layout)



--获取表情包文件夹内文件table
Panda=luajava.astable(File(tostring(activity.getLuaDir("res/Panda"))).listFiles())
Mushroom=luajava.astable(File(tostring(activity.getLuaDir("res/Mushroom"))).listFiles())
Other=luajava.astable(File(tostring(activity.getLuaDir("res/Other"))).listFiles())

function 表情列表(emojx)
  grid.setNumColumns(3) --修改gardView列数为3
  data1={}
  adp1=LuaAdapter(activity,data1,item1)
  for k,v in pairs(emojx) do
    if tostring(v):find(".using")==nil then
      adp1.add{img=loadbitmap(tostring(v)),bt=v}
    end
  end
  grid.Adapter=adp1
end


--创建项目数组，主页面列表
data={}
adp=LuaAdapter(activity,data,item)
--[[adp.add{img=loadbitmap(tostring(Panda[13])),bt="熊猫头"}
adp.add{img=loadbitmap(tostring(Mushroom[1])),bt="蘑菇头"}
adp.add{img=loadbitmap(tostring(Other[1])),bt="其他"}
adp.add{img="gaoxiao.png",bt="本地"}]]
--设置适配器
grid.Adapter=adp

--项目被单击
grid.onItemClick=function(l,v,p,i)
 --[[ if grid.getNumColumns()==2 then --获取列数判断是主界面还是表情选择界面
    if v.Tag.bt.Text=="熊猫头" then
      emojx=Panda
      
     elseif v.Tag.bt.Text=="蘑菇头" then
      emojx=Mushroom
      表情列表(emojx)
     elseif v.Tag.bt.Text=="其他" then
      emojx=Other
      表情列表(emojx)
     elseif v.Tag.bt.Text=="本地" then
      emojx=本地
    end    
   else  ]]
   -- bitmp=v.Tag.img.Drawable.getBitmap()
    activity.newActivity("emoj",{v.Tag.bt.Text})
  --end
end

emojx=Panda
表情列表(emojx)
--[[
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS).setStatusBarColor(0xFFFFFFFF);
activity.getWindow().getDecorView().setSystemUiVisibility(View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR);
]]

--丁小六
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
波纹(menu,0xFF7F7F7F)
import "UriToFilePath"
menu.onClick=function(v)
    --悬浮按钮点击时执行的事件
pop=PopupMenu(activity,menu2)
menu=pop.Menu
menu.add("本地图片").onMenuItemClick=function(a)
  ChooseFile("jpg",function(path,uri)
  activity.newActivity("emoj",{path})
  end)
  end
menu.add("关于").onMenuItemClick=function(a)
     AlertDialog.Builder(this)
    .setTitle("关于")
    .setMessage("内容来自一个木函，由pandecheng提供。")
     .setNegativeButton("确定",nil)
    .show()
  end
  pop.show()--显示@音六站长～
  end
import "com.nirenr.Color"
import "android.graphics.Color"
import "android.graphics.drawable.ColorDrawable"
import "android.graphics.drawable.GradientDrawable"
if 夜间模式=="打开" then
  
  else
  import "com.nirenr.Color"
import "android.graphics.Color"
menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

  end