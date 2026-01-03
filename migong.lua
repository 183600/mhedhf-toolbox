require "import"
import "android.app.*"
import "android.os.*"
import "android.util.*"
import "android.view.*"
import "android.content.*"
import "android.graphics.*"
import "java.io.File"
import "android.graphics.Paint"
import "android.app.AlertDialog"
import "java.io.FileOutputStream"
import "android.view.SurfaceView"
import "android.graphics.Bitmap"
import "com.nirenr.Color"
import "android.graphics.Color"
import "android.R$menu"
import "android.content.Intent"
import "android.net.Uri"
--布局表中调用
import "android.graphics.Typeface"
function 字体(t)
  return nil
end
activity.setTitle('迷宫生成')
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)--设置md主题
Tool2bar=
  {
    LinearLayout;
    id='mToolbar';
    layout_width='fill';--布局宽度
    layout_height="56dp";
    orientation="vertical";
    background=io.open("/data/data/"..activity.getPackageName().."/顶栏颜色储存.xml"):read("*a");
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
          textColor=io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a");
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
--迷宫生成算法：https://github.com/joewing/maze
--修改成Androlua：落叶似秋

--初始化迷宫
function init_maze(width, height)
  local result = {}
  for y = 0, height - 1 do
    for x = 0, width - 1 do
      result[y * width + x] = 1
    end
    result[y * width + 0] = 0
    result[y * width + width - 1] = 0
  end
  for x = 0, width - 1 do
    result[0 * width + x] = 0
    result[(height - 1) * width + x] = 0
  end
  return result
end

-- 画迷宫
function draw_maze(canvas,maze, width, height)

  local x1,y1,rectW,rectH=0,0,10,10
  local paint=Paint()
  paint.setColor(Color.BLACK)

  for y = 0, height - 1 do
    for x = 0, width - 1 do
      if maze[y * width + x] == 0 then

        x1=x1+rectW
       else
        --画矩形
        canvas.drawRect(x1,y1,x1+rectW,y1+rectH,paint)
        x1=x1+rectW
      end
    end
    y1=y1+rectH
    x1=0
  end
end

-- 从x,y打通路
function carve_maze(maze, width, height, x, y)
  local r = math.random(0, 3)
  maze[y * width + x] = 0
  for i = 0, 3 do
    local d = (i + r) % 4
    local dx = 0
    local dy = 0
    if d == 0 then
      dx = 1
     elseif d == 1 then
      dx = -1
     elseif d == 2 then
      dy = 1
     else
      dy = -1
    end
    local nx = x + dx
    local ny = y + dy
    local nx2 = nx + dx
    local ny2 = ny + dy
    if maze[ny * width + nx] == 1 then
      if maze[ny2 * width + nx2] == 1 then
        maze[ny * width + nx] = 0
        carve_maze(maze, width, height, nx2, ny2)
      end
    end
  end
end

--以下为Android绘图相关
local surface = SurfaceView(activity)

local callback=SurfaceHolder_Callback{
  surfaceChanged=function(holder,format,width,height)
  end,
  surfaceCreated=function(holder)

    --local width=surface.getWidth()-1
    -- local height=surface.getHeight()-1
    -- 迷宫的高宽，都必须为奇数
    local width = 73
    local height = 73


    local maze = init_maze(width, height)
    carve_maze(maze, width, height, 2, 2)
    maze[width + 2] = 0
    maze[(height - 2) * width + width - 3] = 0


    canvas=sfh.lockCanvas()
    canvas.drawColor(Color.WHITE)
    draw_maze(canvas,maze,width,height)

    if canvas~=nil then
      sfh.unlockCanvasAndPost(canvas)
    end
  end,
  surfaceDestroyed=function(holder)
  end
}
sfh=surface.getHolder()
sfh.addCallback(callback)
activity.setContentView(surface)

--菜单
function onCreateOptionsMenu(menu)
 -- menu.add("保存")
  menu.add("关于")
end
function onOptionsItemSelected(item)
  -- print("你选择了:"..item.Title)
  if item.Title=="关于" then
    --普通对话框
    AlertDialog.Builder(this)
    .setTitle("关于")
    .setMessage("迷宫生成算法：https://github.com/joewing/maze \n修改成Androlua：落叶似秋")
    .setPositiveButton("确定",{onClick=function(v)
      end})
    .show()
  end
  
end

