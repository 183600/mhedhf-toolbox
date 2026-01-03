require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
--隐藏状态栏
activity.getWindow().setFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN, WindowManager.LayoutParams.FLAG_FULLSCREEN);
--导航栏
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_NAVIGATION)

颜色="#FF000000"
import "java.io.File"
--布局表中调用
import "android.graphics.Typeface"
function 字体(t)
  return nil
end
kksosoks=
{
  LinearLayout;
  gravity="center";
  layout_width="fill";
  layout_height="fill";
  id="背景";
  background=颜色;
  {
    LinearLayout;
    Focusable=true,
    FocusableInTouchMode=true,
    orientation="vertical";
    layout_width="fill";
    layout_height="fill";
    gravity="center";
    id="背景2";
    {
      LinearLayout;
      gravity="center";
      layout_width="fill";
      --  layout_height="fill";
      -- layout_weight="1";
      orientation="horizontal";
      {
        TextView;
        textSize="64sp";
        id="asp3";
        text="加载中";
        Typeface=字体("Product");
        gravity="center";
        textColor=(0x48ffffff);
      };
      {
        TextView;
        textSize="80sp";
        id="asp";
        Typeface=字体("Product2");
        text="00:00";
        gravity="center";
        textColor=(0xffdbdbdb);
      };
      {
        TextView;
        gravity="center";
        Typeface=字体("Product2");
        id="asp29";
        text=":";
        textSize="80sp";
        textColor=(0x48ffffff);
      };
      {
        TextView;
        gravity="center";
        Typeface=字体("Product2");
        id="asp2";
        text="0";
        textSize="80sp";
        textColor=(0x48ffffff);
      };

    };
      {
      LinearLayout;
      gravity="center";
      layout_width="fill";
      --  layout_height="fill";
      -- layout_weight="1";
      orientation="horizontal";
    {
      TextView;
      textSize="32sp";
      --  id="asp3";
      text="加载中";
      id="日期";
      Typeface=字体("Product");
      gravity="center";
      textColor=(0x48ffffff);
    };
  };
  };
};
activity.setTheme(android.R.style.Theme_DeviceDefault_Light_NoActionBar)
activity.setContentView(loadlayout(kksosoks))



activity.setRequestedOrientation(0)





function mb()
  if tonumber(os.date("%H"))>=tonumber("24") then
    asp3.setText("半夜")
   elseif tonumber(os.date("%H"))>=tonumber("19") then
    asp3.setText("晚上")
   elseif tonumber(os.date("%H"))>=tonumber("17") then
    asp3.setText("傍晚")
   elseif tonumber(os.date("%H"))>=tonumber("14") then
    asp3.setText("下午")
   elseif tonumber(os.date("%H"))>=tonumber("12") then
    asp3.setText("中午")
   elseif tonumber(os.date("%H"))>=tonumber("10") then
    asp3.setText("上午")
   elseif tonumber(os.date("%H"))>=tonumber("7") then
    asp3.setText("早上")
   elseif tonumber(os.date("%H"))<=tonumber("5") then
    asp3.setText("清晨")
  end
  asp.setText(os.date("%H:%M"))
  asp2.setText(os.date("%S"))
  modeltime=tostring(os.date("%Y-%m-%d"))
  日期.setText(modeltime)
  --本地时间总和

end


--线程函数
function ap()
  --调用主线程函数

  require "import"

  --Thread.sleep(1000)--延迟1000毫秒
  while( true ) do

    Thread.sleep(1000)--延迟1000毫秒
    call("mb")
  end





end

thread(ap)
asp3.getPaint().setFakeBoldText(true)
asp.getPaint().setFakeBoldText(true)
asp2.getPaint().setFakeBoldText(true)

白="打开"
背景.onClick=function()
  import "android.animation.ObjectAnimator"
  import "android.animation.ArgbEvaluator"
  import "android.animation.ValueAnimator"
  import "android.graphics.Color"

  if 白=="打开" then
    白="关闭"
    view=背景
    color1 = 0xFF000000;
    color2 = 0xFFFAFAFA;
    colorAnim = ObjectAnimator.ofInt(view,"backgroundColor",{color1, color2})
    colorAnim.setDuration(600)
    colorAnim.setEvaluator(ArgbEvaluator())
    colorAnim.setRepeatCount(0)
    --colorAnim.setRepeatMode(ValueAnimator.REVERSE)
    colorAnim.start()
    asp3.textColor=0xff3d3d3d
    asp.textColor=0xff3d3d3d
    asp2.textColor=0xff3d3d3d
    asp29.textColor=0xff3d3d3d
    日期.textColor=0xff3d3d3d
    -- 背景.setBackgroundColor(Color.parseColor("#FFFFFFFF"));
   else
    白="打开"
    view=背景
    color1 = 0xFFFAFAFA;
    color2 = 0xFF000000;
    colorAnim = ObjectAnimator.ofInt(view,"backgroundColor",{color1, color2})
    colorAnim.setDuration(600)
    colorAnim.setEvaluator(ArgbEvaluator())
    colorAnim.setRepeatCount(0)
    --colorAnim.setRepeatMode(ValueAnimator.REVERSE)
    colorAnim.start()
    asp3.textColor=0x48ffffff
    asp.textColor=0xffdbdbdb
    asp2.textColor=0x48ffffff
    asp29.textColor=0x48ffffff
    日期.textColor=0x48ffffff
    --背景.setBackgroundColor(Color.parseColor("#FF000000"));
  end
end

function 切换()
  task(3000,function()
    数=math.random(1,5)
    --print(数)
    if 数==1 then
      背景2.setGravity(Gravity.TOP);
      -- 背景.setGravity(Gravity.TOP_HORIZONTAL | Gravity.TOP_VERTICAL);
     elseif 数==2 then
      背景2.setGravity(Gravity.CENTER_HORIZONTAL | Gravity.CENTER_VERTICAL);
     elseif 数==3 then
      背景2.setGravity(Gravity.BOTTOM);
     elseif 数==4 then
      背景2.setGravity(Gravity.LEFT);
     elseif 数==5 then
      背景2.setGravity(Gravity.RIGHT);
    end
    切换()
  end)
end
切换() 