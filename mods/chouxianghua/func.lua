require "import"
import "android.widget.*"
import "android.view.*"
function dp2px(dpValue)
  local scale = activity.getResources().getDisplayMetrics().scaledDensity
  return dpValue * scale + 0.5
end

function 转波纹色(颜色)
  import "android.content.res.ColorStateList"
  ripple = activity.obtainStyledAttributes({android.R.attr.selectableItemBackgroundBorderless}).getResourceId(0,0)
  ripples = activity.obtainStyledAttributes({android.R.attr.selectableItemBackground}).getResourceId(0,0)
  return (activity.Resources.getDrawable(ripples).setColor(ColorStateList(int[0].class{int{}},int{颜色})))
end

function px2dp(pxValue)
  local scale = activity.getResources().getDisplayMetrics().scaledDensity
  return pxValue / scale + 0.5
end

function px2sp(pxValue)
  local scale = activity.getResources().getDisplayMetrics().scaledDensity;
  return pxValue / scale + 0.5
end

function sp2px(spValue)
  local scale = activity.getResources().getDisplayMetrics().scaledDensity
  return spValue * scale + 0.5
end
function 读取文件(p)
  return io.open(p):read("*a")
end

function returntheme()
  return io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")
end

