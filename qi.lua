require"import"
 import "android.view.Gravity"
import "com.androlua.LuaAdapter"
import "android.graphics.Paint"
import "com.androlua.R$string"
import "android.R$string"
import "android.webkit.WebSettings$TextSize"
import "com.androlua.LuaDrawable"
import "android.R$id"
import "android.widget.TextView"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
import "com.androlua.LuaDrawable"
import "android.graphics.Paint"
import "android.app.*"
import "android.os.*"

function 递归打印(表,是否显示表的值)
  local str
  if 是否显示表的值 then
    str=缩进..tostring(表).."={\n"
   else
    str=缩进.."{\n"
  end
  缩进=缩进.."  "
  local tablestr={}
  for k,v in pairs(表)
    if type(v)=="table" then
      table.insert(tablestr,递归打印(v,是否显示表的值))
     else
      if type(v)=="java.lang.Class" then
        str=str..缩进..tostring(k).."="..v.getSimpleName()..",\n"
       else
        str=str..缩进..tostring(k).."="..tostring(v)..",\n"
      end
    end
  end
  for k,v in pairs(tablestr)
    str=str..v
  end
  缩进=string.sub(缩进,1,-3)
  str=str..缩进.."},\n"
  return str
end
function 打印表 (表,是否显示表的值)
  if 表==nil then
    return "nil"
   else
    if type(表)~="table" then
      return type(表).."\n"
    end
  end
  缩进=""
  return string.sub(递归打印(表,是否显示表的值),1,-3).."\n"
end

w=activity.width
activity.setContentView(loadlayout("wuzqi"))
item={
  TextView,
  layout_width=w/15,
  layout_height=w/15,
  TextSize="0",
  Gravity="center",
  id="tv",
}
data={}
adp=LuaAdapter(activity,data,item)
grid.setAdapter(adp)

pos={}
for i=0,15*15-1 do
  table.insert(data,{tv=""})
  local x=i%15
  local y=i//15
  table.insert(pos,{
    x=x,
    y=y,
    x1=x+y,--斜坐标
    y1=x-y,
    value="0",
  })
end
--给五子棋画个UI框
ItemWH=w/15
InitBoardDrawable=LuaDrawable(function(mCanvas,mPaint,mDrawable)

  mPaint1 = Paint();
  mPaint1.setStrokeWidth(2)
  mPaint1.setAntiAlias(true)
  mPaint1.setStyle(Paint.Style.STROKE)
  mPaint1.setColor(0x88000000)
  mPaint1.setTextSize(20)

  zby={"a","b","c","d","e","f","g","h","i","j","k","l","m","n","o"}

  mCanvas.drawColor(0xFFF7E7B6)

  for i=0,14 do
    --横线
    mCanvas.drawLine(ItemWH/2,ItemWH/2+i*ItemWH,w-ItemWH/2,ItemWH/2+i*ItemWH,mPaint1)
    --竖线
    mCanvas.drawLine(ItemWH/2+i*ItemWH,ItemWH/2,ItemWH/2+i*ItemWH,w-ItemWH/2,mPaint1)

    mCanvas.drawText(tostring(i+1),ItemWH/2+i*ItemWH-8,ItemWH/3,mPaint1)

    mCanvas.drawText(zby[i+1],ItemWH/3-8,ItemWH/2+i*ItemWH+8,mPaint1)
  end
  mPaint1.setStyle(Paint.Style.FILL)
  mCanvas.drawCircle(w/2, w/2, ItemWH/8, mPaint1)
  mCanvas.drawCircle(ItemWH/2+3*ItemWH, ItemWH/2+3*ItemWH, ItemWH/8, mPaint1)
  mCanvas.drawCircle(ItemWH/2+11*ItemWH, ItemWH/2+3*ItemWH, ItemWH/8, mPaint1)
  mCanvas.drawCircle(ItemWH/2+3*ItemWH, ItemWH/2+11*ItemWH, ItemWH/8, mPaint1)
  mCanvas.drawCircle(ItemWH/2+11*ItemWH, ItemWH/2+11*ItemWH, ItemWH/8, mPaint1)
end)
grid.background=InitBoardDrawable
--黑棋子背景
BlackPieceDrawable=LuaDrawable(function(mCanvas,mPaint,mDrawable)
  mPaint1 = Paint();
  mPaint1.setStrokeWidth(20)
  mPaint1.setAntiAlias(true)
  mPaint1.setStyle(Paint.Style.FILL)
  mPaint1.setColor(0xff000000)
  mCanvas.drawCircle(ItemWH/2, ItemWH/2, ItemWH/3.5, mPaint1)
end)
--白棋子背景
WhitePieceDrawable=LuaDrawable(function(mCanvas,mPaint,mDrawable)
  mPaint1 = Paint();
  mPaint1.setStrokeWidth(20)
  mPaint1.setAntiAlias(true)
  mPaint1.setStyle(Paint.Style.FILL)
  mPaint1.setColor(0xffffffff)
  mCanvas.drawCircle(ItemWH/2, ItemWH/2, ItemWH/3.5, mPaint1)
end)
function 判断是否五子连珠(p)
  x=p%15--列坐标
  y=p//15--行坐标
  x1=x+y--斜坐标1
  y1=x-y--斜坐标2
  strx=""
  stry=""
  strx1=""
  stry1=""
  for k,v in pairs(pos)
    if v.x==x then
      strx=strx..v.value
    end
    if v.y==y then
      stry=stry..v.value
    end
    if v.x1==x1 then
      strx1=strx1..v.value
    end
    if v.y1==y1 then
      stry1=stry1..v.value
    end
  end
  if string.find(strx,"11111")~=nil or string.find(stry,"11111")~=nil or string.find(strx1,"11111")~=nil or string.find(stry1,"11111")~=nil then
    return 1
  end
  if string.find(strx,"22222")~=nil or string.find(stry,"22222")~=nil or string.find(strx1,"22222")~=nil or string.find(stry1,"22222")~=nil then
    return 2
  end
  return 0
end
a=true--黑子先行
grid.onItemClick=function(l,v,p,i)
  --轮流下棋的逻辑
  if pos[i].value=="0" then--如果这个位置没下过棋
    if a then--如果是黑子
      pos[i].value="1"
      v.background=BlackPieceDrawable
     else--如果是白子
      pos[i].value="2"
      v.background=WhitePieceDrawable
    end
    a=not(a)
    判断=判断是否五子连珠(p)
    if 判断==1 then
      print("黑子胜")
    end
    if 判断==2 then
      print("白子胜")
    end
    tstv.Text="坐标：("..tostring(x)..","..tostring(y)..","..tostring(x1)..","..tostring(y1)..")"
    tstv.Text=tstv.Text.."\nstrx="..strx
    tstv.Text=tstv.Text.."\nstry="..stry
    tstv.Text=tstv.Text.."\nstrx1="..strx1
    tstv.Text=tstv.Text.."\nstry1="..stry1
   else--如果这个位置下过棋
    print("emm…这里下过了哦！请把您的眼睛捐给需要的人！")
  end
end
