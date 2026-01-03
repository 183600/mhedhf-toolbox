require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
--这个需要系统SDK19以上才能用
if Build.VERSION.SDK_INT >= 19 then
  activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS);
end
import "java.io.File"
--布局表中调用
import "android.graphics.Typeface"
function 字体(t)
  return nil
end
--颜色="#FF000000"
kksosoks={
  LinearLayout;
  Focusable=true,
  FocusableInTouchMode=true,
  background=颜色;
 {
  LinearLayout;
  gravity="center";
  layout_width="fill";
  layout_height="fill";
  orientation="horizontal";
 
  {
    TextView;
    textSize="100sp";
    id="asp";
    Hint="长按设置文字";
      Typeface=字体("Product2");
    gravity="center";
textColor=(0xff464646);
  };

};

};

activity.setTheme(android.R.style.Theme_DeviceDefault_Light_NoActionBar)
activity.setContentView(loadlayout(kksosoks))



activity.setRequestedOrientation(0)

--asp3.getPaint().setFakeBoldText(true)
asp.getPaint().setFakeBoldText(true)
--asp2.getPaint().setFakeBoldText(true)
asp.onLongClick=function()

              --输入对话框
InputLayout={
  LinearLayout;
  orientation="vertical";
  Focusable=true,
  FocusableInTouchMode=true,
  {
    TextView;
    id="Prompt",
    textSize="15sp",
    layout_marginTop="10dp";
    layout_marginLeft="3dp",
    layout_width="80%w";
    layout_gravity="center",
    text="输入:";
  };
  {
    EditText;
    hint="输入";
    layout_marginTop="5dp";
      Typeface=字体("Product2");
    layout_width="80%w";
    layout_gravity="center",
    id="edit";
  };
};

AlertDialog.Builder(this)
.setTitle("设置文字")
.setView(loadlayout(InputLayout))
.setPositiveButton("设置",{onClick=function(v) 
    asp.setText(edit.Text)
    end})
.setNegativeButton("取消",nil)
.show()
import "android.view.View$OnFocusChangeListener"
edit.setOnFocusChangeListener(OnFocusChangeListener{
  onFocusChange=function(v,hasFocus)
    if hasFocus then
      Prompt.setTextColor(0xFD009688)
    end
  end})
 
  end