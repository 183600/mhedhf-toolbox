require "import"
import "android.widget.*"
import "android.view.*"
import "android.widget.EditText"
import "android.R$menu"
import "android.widget.LinearLayout"
import "android.app.AlertDialog"
import "android.content.Intent"
import "java.lang.String"
import "android.widget.Button"
import "android.graphics.drawable.GradientDrawable"
import "android.R$id"
import "android.net.Uri"
import "android.widget.CardView"
import "com.androlua.R$drawable"
import "android.R$drawable"
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
--activity.setTheme(android.R.style.Theme_Holo)

--标题
activity.setTitle('随机数生成')
x=false
activity.ActionBar.setDisplayHomeAsUpEnabled(true)--true打开,false关闭
onOptionsItemSelected=function()--点击事件
  activity.finish()--关闭当前窗口
end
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

activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
import "mods.tabfunc"--存储功能
ty= {
  ScrollView,
  layout_width="fill",
  --onTouchListener=overScrollLike(),
  {
    LinearLayout;
    orientation="vertical";
    layout_width="fill";
    layout_height="fill";
    --  layout_height="200dp";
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
            text="摩斯电码手电筒";
            textColor=顶栏部件;
            layout_gravity="center";
            textSize="18sp";
            Typeface=字体("Product");
            id="标题";
          };
        };


      };

    };
    {
      CardView;
      layout_width="fill";
      layout_height="fill";
      layout_gravity="left";
      layout_margin="0dp";
      radius="0dp";
      Elevation="0dp";
      background=背景2;
      {
        LinearLayout;
        orientation="vertical";
        layout_width="fill";
        layout_height="fill";
                {
          CardView,
          layout_width="fill",
          -- layout_height="56dp",
          cardElevation="0dp",
          radius="8dp";
          --layout_marginTop='0dp';
          layout_margin="16dp";
          Elevation="0dp";
          background=卡片;
          --  layout_weight=1
          {
            LinearLayout;
            orientation="vertical";
            layout_width='fill';--布局宽度
            {
              EditText,
              textSize="16dp",
              backgroundColor=0,
              hint="明文",
              padding="16dp",
              layout_width="fill",
              Typeface=字体("Product");
              textColor=文字;
              hintTextColor=文字123;
              id="明文",
              singleLine=true,
              gravity="center";
              text="GUDOVE",
            },
          };
        };
                {
          CardView;--卡片控件
          id="generate0";
          layout_gravity="center";
          -- layout_weight=1,
          CardElevation='3dp';--卡片阴影
          layout_width='60dp';--卡片宽度
          layout_height='60dp';--卡片高
          radius='30dp';--卡片圆角
          layout_margin='20dp';--卡片圆角
          CardBackgroundColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");--卡片背景颜色--#F17F42
          {
            LinearLayout;
            orientation="horizontal";
            layout_gravity="center";
            Gravity="center",
            id="bc0";
            {
              ImageView;
              layout_margin="10dp";
              -- layout_marginLeft="36dp";
              layout_width="27dp";
              ColorFilter=0xffffffff;--给图标上色
              layout_gravity="center";
              src="png/arrow_downward_black.png";
              layout_height="27dp";
            };
          };
        };
        {
          CardView,
          layout_width="fill",
          -- layout_height="56dp",
          cardElevation="0dp",
          radius="8dp";
          --layout_marginTop='0dp';
          layout_margin="16dp";
          Elevation="0dp";
          background=卡片;
          --  layout_weight=1
          {
            LinearLayout;
            orientation="vertical";
            layout_width='fill';--布局宽度
            {
              EditText,
              textSize="16dp",
              backgroundColor=0,
              hint="摩斯电码",
              padding="16dp",
              layout_width="fill",
              Typeface=字体("Product");
              textColor=文字;
              hintTextColor=文字123;
              id="摩斯电码",
              singleLine=true,
              gravity="center";
              text=" --. ..- -.. --- ...- .",
            },
            {
              CardView;
              layout_width='fill';--布局宽度
              layout_height='fill';--布局高度
              CardBackgroundColor=0;
              elevation='0dp';
              {
                TextView;
                textColor=文字123;
                text='每个字符输出时间';
                layout_gravity='left|center';
                textSize="16sp";
                layout_margin='16dp';
              };

              {
                TextView;
                textColor=文字123;
                text='500毫秒';
                id='生成数量显示';
                layout_gravity='right|center';
                layout_margin='16dp';
                textSize="16sp";
              };
            };
            {
              SeekBar;
              id='生成数量';
              layout_margin='5dp';
              layout_marginTop='0dp';
              layout_marginBottom='15dp';
              layout_width='-1';--布局宽度
              layout_weight="1",
            };
          };
        };
        {
          CardView;--卡片控件
          id="generate";
          layout_gravity="center";
          -- layout_weight=1,
          CardElevation='3dp';--卡片阴影
          layout_width='60dp';--卡片宽度
          layout_height='60dp';--卡片高
          radius='30dp';--卡片圆角
          layout_margin='20dp';--卡片圆角
          CardBackgroundColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");--卡片背景颜色--#F17F42
          {
            LinearLayout;
            orientation="horizontal";
            layout_gravity="center";
            Gravity="center",
            id="bc";
            {
              ImageView;
              layout_margin="10dp";
              -- layout_marginLeft="36dp";
              layout_width="27dp";
              ColorFilter=0xffffffff;--给图标上色
              layout_gravity="center";
              src="png/qwe.png";
              layout_height="27dp";
            };
          };
        };
        {
          LinearLayout;
          -- layout_weight=1,
          layout_gravity="center";
          Gravity='center';
          layout_width="fill",
          {
            CardView,
            layout_width="fill",
            layout_margin="16dp";
            -- layout_height="26%h",
            cardElevation="0dp",
            radius="8dp";
            layout_gravity="center";
            --layout_weight=1,
            Elevation="0dp";
            background=卡片;
            {
              LinearLayout;
              layout_width="fill";
              layout_height="fill";
              --layout_weight=1,
              layout_gravity="center";
              -- Gravity='center';
              {
                TextView;
                text="待使用";
                textColor=文字;
                hintTextColor=文字123;
                --gravity="center";
                layout_gravity="center";
                layout_width="fill";
                layout_height="fill";
                padding="16dp",
                textSize="18sp";
                --[[ ellipsize='marquee',
            Selected=true,
            singleLine=true;--设置单行输入]]
                --    layout_margin="60dp";
                layout_height="fill";
                Typeface=字体("Product2");
                id="数字显示";
                textIsSelectable=true,
              };
            };
          };
        };

      };
    };
    {
      TextView,
      layout_marginTop="5%h",
      text="感谢@GSY提供思路\n@dingyi提供部分代码",
      --  layout_height="6%h",
      textColor=文字123,
      Typeface=字体("Product");
      layout_width="fill",
      textSize='14sp';
      gravity="center|top",
    },
  };
};
activity.setContentView(loadlayout(ty))
生成数量.setMax(999)
生成数量.setProgress(499)
生成数量qwe=500
--绑定监听
生成数量.setOnSeekBarChangeListener{
  onStartTrackingTouch=function()
    --开始拖动
  end,
  onStopTrackingTouch=function()
    --停止拖动
  end,
  onProgressChanged=function()
    --状态改变
    生成数量qwe=生成数量.getProgress()+1
    生成数量显示.text=生成数量qwe.."毫秒"
  end}

--[[数字显示.onClick=function()
  --先导入包
  import "android.content.*"
  activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(数字显示.Text)
  print("已复制")
end
数字显示.onLongClick=function()
  --先导入包
  import "android.content.*"
  activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(数字显示.Text)
  print("已复制")
end]]
--生成数量qwe=1
generate.onClick=function()
  数字显示.text="输出中"
  a=摩斯电码.text
     --CameraManager 是系统服务之一,专门用于 检测 和 打开相机,以及 获取相机设备特性。
      import 'android.hardware.camera2.CameraManager'
      import 'android.hardware.camera2.CameraCharacteristics'
      import 'android.content.Context'
      --获取CameraManager,相机管理器
      mCameraManager=activity.getSystemService(Context.CAMERA_SERVICE)
  for i=1 , utf8.len(a) do
    内容=(utf8.sub(a,i,i))
    if 内容=="-" then
       mCameraManager.setTorchMode(mCameraManager.getCameraIdList()[0],true)
      数字显示.text=[[输出"-"中]]
      Thread.sleep(生成数量qwe)
      --关闭后置的闪关灯
      -- mCameraManager.setTorchMode(mCameraManager.getCameraIdList()[0],false)
     else--if 内容=="." then
      --关闭后置的闪关灯
      mCameraManager.setTorchMode(mCameraManager.getCameraIdList()[0],false)
      数字显示.text=[[输出"."中]]
      Thread.sleep(生成数量qwe)
    end
  end
  --关闭后置的闪关灯
  mCameraManager.setTorchMode(mCameraManager.getCameraIdList()[0],false)
  数字显示.text="输出完成"
  task(1000,function()
    数字显示.text="待使用"

  end)
end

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
波纹(bc0,0xFF7F7F7F)
波纹(bc,0xFF7F7F7F)
--波纹(数字显示,0xFF7F7F7F)
function 拖动条颜色(id,颜色)
  id.ProgressDrawable.setColorFilter(PorterDuffColorFilter(颜色,PorterDuff.Mode.SRC_ATOP))
  --修改SeekBar滑块颜色
  id.Thumb.setColorFilter(PorterDuffColorFilter(颜色,PorterDuff.Mode.SRC_ATOP))
end
import "android.graphics.drawable.BitmapDrawable"
import "android.graphics.Color"
import "android.content.res.ColorStateList"
import "android.graphics.PorterDuff"
import "android.graphics.ColorFilter"
import "android.graphics.PorterDuffColorFilter"
import "com.nirenr.Color"
import "android.graphics.Color"
拖动条颜色(生成数量,Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")))

if 夜间模式=="打开" then
 else
  Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

end
local a =
{
  ["a"]=".-",
  ["b"]="-...",
  ["c"]="-.-.",
  ["d"]="-..",
  ["e"]=".",
  ["f"]="..-.",
  ["g"]="--.",
  ["h"]="....",
  ["i"]="..",
  ["j"]=".---",
  ["k"]="-.-",
  ["l"]=".-..",
  ["m"]="--",
  ["n"]="-.",
  ["o"]="---",
  ["p"]=".--.",
  ["q"]="--.-",
  ["r"]=".-.",
  ["s"]="...",
  ["t"]="-",
  ["u"]="..-",
  ["v"]="...-",
  ["w"]=".--",
  ["x"]="-..-",
  ["y"]="-.--",
  ["z"]="--..",
  ["A"]=".-",
  ["B"]="-...",
  ["C"]="-.-.",
  ["D"]="-..",
  ["E"]=".",
  ["F"]="..-.",
  ["G"]="--.",
  ["H"]="....",
  ["I"]="..",
  ["J"]=".---",
  ["K"]="-.-",
  ["L"]=".-..",
  ["M"]="--",
  ["N"]="-.",
  ["O"]="---",
  ["P"]=".--.",
  ["Q"]="--.-",
  ["R"]=".-.",
  ["S"]="...",
  ["T"]="-",
  ["U"]="..-",
  ["V"]="...-",
  ["W"]=".--",
  ["X"]="-..-",
  ["Y"]="-.--",
  ["Z"]="--..",
  ["1"]=".----",
  ["2"]="..---",
  ["3"]="...--",
  ["4"]="....-",
  ["5"]=".....",
  ["6"]="-....",
  ["7"]="--...",
  ["8"]="---..",
  ["9"]="----.",
  ["0"]="-----",
  ["."]=".-.-.-",
  [":"]="---...",
  [","]="--..--",
  [";"]="-.-.-.",
  ["?"]="..--..",
  ["="]="-...-",
  [" "]="..--.--",
  ["'"]=".----.",
  ["/"]="-..-.",
  ["!"]="-.-.--",
  ["-"]="-....-",
  ["_"]="..--.-",
  ['"']=".-..-.",
  ["("]="-.--.",
  ["%"]="..-.....",
  [")"]="-.--.-",
  ["+"]="..--.--",
}

local b =
{
  [".-"]="a",
  ["-..."]="b",
  ["-.-."]="c",
  ["-.."]="d",
  ["."]="e",
  ["..-."]="f",
  ["--."]="g",
  ["...."]="h",
  [".."]="i",
  [".---"]="j",
  ["-.-"]="k",
  [".-.."]="l",
  ["--"]="m",
  ["-."]="n",
  ["---"]="o",
  [".--."]="p",
  ["--.-"]="q",
  [".-."]="r",
  ["..."]="s",
  ["-"]="t",
  ["..-"]="u",
  ["...-"]="v",
  [".--"]="w",
  ["-..-"]="x",
  ["-.--"]="y",
  ["--.."]="z",
  [".-"]="A",
  ["-..."]="B",
  ["-.-."]="C",
  ["-.."]="D",
  ["."]="E",
  ["..-."]="F",
  ["--."]="G",
  ["...."]="H",
  [".."]="I",
  [".---"]="J",
  ["-.-"]="K",
  [".-.."]="L",
  ["--"]="M",
  ["-."]="N",
  ["---"]="O",
  [".--."]="P",
  ["--.-"]="Q",
  [".-."]="R",
  ["..."]="S",
  ["-"]="T",
  ["..-"]="U",
  ["...-"]="V",
  [".--"]="W",
  ["-..-"]="X",
  ["-.--"]="Y",
  ["--.."]="Z",
  [".----"]="1",
  ["..---"]="2",
  ["...--"]="3",
  ["....-"]="4",
  ["....."]="5",
  ["-...."]="6",
  ["--..."]="7",
  ["---.."]="8",
  ["----."]="9",
  ["-----"]="0",
  [".-.-.-"]=".",
  ["---..."]=":",
  ["--..--"]=",",
  ["-.-.-."]=";",
  ["..--.."]="?",
  ["-...-"]="=",
  ["..--.--"]=" ",
  [".----."]="'",
  ["-..-."]="/",
  ["-.-.--"]="!",
  ["-....-"]="-",
  ["..--.-"]="_",
  [".-..-."]='"',
  ["-.--."]="(",
  ["..-....."]="%",
  ["-.--.-"]=")",
  ["..--.--"]="+",
}
import "android.text.TextWatcher"

bc0.onClick=function()
  --if #from.text~=0 then
    pcall(function()
      local h = ""
      local i = " "
      local c = 明文.Text
      local d = #c
      for e=1,d do
        local f = string.sub(c,e,e)
        local g = a[f]
        h =table.concat({h,i,g})
        摩斯电码.setText(h)
      end
      o()
    end)
  -- else
    --print("输入为空！")
 -- end
end
