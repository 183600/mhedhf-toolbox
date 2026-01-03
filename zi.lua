require "import"
import "android.widget.*"
import "android.view.*"
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)

--import "layout"
import "java.io.File"
function 复制文本(t)
  --先导入包
  import "android.content.*"
  activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(t)
  if t=="" then
   else
    print("已复制")
  end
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
  强调色=文字
  顶栏顶栏="#FF191919"
  文字123=0xFFffffff
 else
  背景=0xFFFAFAFA
  卡片="#FFF0F0F0"
  底栏="#FFffffff"
  文字=0xff2c2c2c
  文字123=0x8e000000
  强调色=0xff424242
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
function 运行代码(text)
  if text~=nil then
    loadstring(text)()
   else
    -- print("点击了错误的项目")
  end
end
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
import "mods.tabfunc"--存储功能
this.setContentView(loadlayout({
  LinearLayout,
  orientation="vertical",
  {
    LinearLayout,
    backgroundColor=背景遮挡色,
    --elevation=a.int.topElevation.."dp",
    layout_width="fill",
    orientation="vertical",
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
            text="新华字典";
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
      CardView,
      layout_width="match_parent",
      --layout_height="56dp",
      cardElevation="0dp",
      radius="8dp";
      --    layout_marginTop='0dp';
      layout_margin="16dp";
      Elevation="0dp";
      background=卡片;
      {
        EditText,
        textSize="16dp",
        backgroundColor=0,
        hint="要查询的字",
        text="我",
        padding="16dp",
        --   inputType="number",
        layout_width="fill",
        Typeface=字体("Product");
        textColor=文字;
        hintTextColor=文字123;
        id="phone_number",
        --  singleLine=true,
        -- gravity="right|center",
        ems=0,
      },
    },


  },
  {
    CardView;--卡片控件
    id="floatbuttonm";
    layout_gravity="center";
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
      id="phone_query";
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
      onClick=function (v)
        if #phone_number.text==0 then
          print("没有内容")
         else
          import "java.net.URLEncoder"
          内容=URLEncoder.encode(phone_number.text)
          链接="https://www.zdic.net/hans/"..内容
          Http.get(链接,function(c,n)
            if c==200 then
              拼音=n:match([[<p><span class="z_ts2">拼音</span> <span class="z_d song">(.-)<span]])
              拼音2.text=("拼音："..拼音)
              注音=n:match([[<p><span class="z_ts2">注音</span> <span class="z_d song">(.-)<span]])
              拼音2.text=(拼音2.text.."(注音："..注音..")")
              部首=n:match([[" target="_blank">  (.-)</a></p>]])
              部首2qwe.text=("部首："..部首)
              笔画=n:match([[总笔画</span>  (.-)</p>]])
              笔画2.text=("笔画："..笔画)
              部外=n:match([[部外</span>  (.-)</p>]])
              笔画2.text=(笔画2.text.."(部外："..笔画..")")
              统一码=n:match([[<p><span class="z_ts3">统一码</span> (.-)<span class="z_ts2">笔顺</span>]])
              其他信息m.text=("统一码："..统一码)
            
             else
              print("查询失败")
           end
          end)
          链接2="https://api.jisuapi.com/zidian/word?appkey=669ae211c1468c30&word="..内容
          Http.get(链接2,function(c2,n2)
            -- if c==200 then
            结构=n2:match([[jiegou":"(.-)"]])
            结构m.text=("结构："..结构)
            笔顺=n2:match([[bishun":"(.-)"]])
            笔顺m.text=("笔顺："..笔顺)
            英文=n2:match('english":(.-),"explain')
            英文m.text=("英文："..英文)
            五笔=n2:match([[wubi":"(.-)"]])
            五笔m.text=("五笔："..五笔.."(86)")
            a=n2:match('content":"(.-)"')
            -- 解释m.text=("解释："..解释)
            -- a="啊♂啊啊♂"
            解释m.text="解释:"
            for i=1 , utf8.len(a) do
              if utf8.sub(a,i,i)=="n" then
               elseif utf8.sub(a,i,i)==[[\]] then
               else
                解释m.text=解释m.text..utf8.sub(a,i,i)
              end
              -- print(utf8.sub(a,i,i))
            end
            --其他信息m.text=("统一码："..n2)
            --[[  else
              print("查询失败")
            end]]
          end)
        end
      end,
    };
  };
  {
    ScrollView,
    layout_width="fill",
    --onTouchListener=overScrollLike(),
    layout_weight=1,
    {
      LinearLayout,
      orientation="vertical",
      layout_width="fill",
      {
        CardView,
        layout_width="fill",
        --layout_height="56dp",
        cardElevation="0dp",
        radius="8dp";
        --  layout_marginTop='8dp';
        layout_margin="16dp";
        Elevation="0dp";
        background=卡片;
        {
          LinearLayout,
          orientation="vertical",
          layout_width="fill",
          {
            TextView,
            id="拼音2",
            textColor=强调色,
            Typeface=字体("Product");
            textSize="16dp",
            text="拼音:",
            padding="14dp",
            textIsSelectable=true,
            onClick=function()
              复制文本(拼音)
            end,
          },
          {
            TextView,
            id="部首2qwe",
            textColor=强调色,
            Typeface=字体("Product");
            textSize="16dp",
            text="部首:",
            padding="14dp",
            textIsSelectable=true,
            onClick=function()
              复制文本(部首)
            end,
          },
          {
            TextView,
            id="笔画2",
            textColor=强调色,
            Typeface=字体("Product");
            textSize="16dp",
            text="笔画:",
            padding="14dp",
            textIsSelectable=true,
            onClick=function()
              复制文本(笔画)
            end,
          },
          {
            TextView,
            id="其他信息m",
            textColor=强调色,
            Typeface=字体("Product");
            textSize="16dp",
            -- onClick="复制内容",
            text="统一码:",
            padding="14dp",
            textIsSelectable=true,
            onClick=function()
              复制文本(统一码)
            end,
          },
          {
            TextView,
            id="结构m",
            textColor=强调色,
            Typeface=字体("Product");
            textSize="16dp",
            -- onClick="复制内容",
            text="结构:",
            padding="14dp",
            textIsSelectable=true,
            onClick=function()
              复制文本(结构)
            end,
          },
          {
            TextView,
            id="笔顺m",
            textColor=强调色,
            Typeface=字体("Product");
            textSize="16dp",
            -- onClick="复制内容",
            text="笔顺:",
            padding="14dp",
            textIsSelectable=true,
            onClick=function()
              复制文本(笔顺)
            end,
          },
          {
            TextView,
            id="五笔m",
            textColor=强调色,
            Typeface=字体("Product");
            textSize="16dp",
            -- onClick="复制内容",
            text="五笔:",
            padding="14dp",
            textIsSelectable=true,
            onClick=function()
              复制文本(五笔)
            end,
          },
          {
            TextView,
            id="解释m",
            textColor=强调色,
            Typeface=字体("Product");
            textSize="16dp",
            -- onClick="复制内容",
            text="解释:",
            padding="14dp",
            textIsSelectable=true,
            onClick=function()
              复制文本(解释)
            end,
          },
          {
            TextView,
            id="英文m",
            textColor=强调色,
            Typeface=字体("Product");
            textSize="16dp",
            -- onClick="复制内容",
            text="英文:",
            padding="14dp",
            textIsSelectable=true,
            onClick=function()
              复制文本(英文)
            end,
          },
        },
      };

    },
  },
}))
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
波纹(phone_query,0xFF7F7F7F)

import "android.graphics.drawable.ColorDrawable"
import "android.graphics.drawable.GradientDrawable"
if 夜间模式=="打开" then

 else
  import "com.nirenr.Color"
  import "android.graphics.Color"
  --menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
  Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

end
--[[phone_number.addTextChangedListener{
  onTextChanged=function(s)
    if #phone_number.text==1 then
      elseif #phone_number.text==0 then
      else
--按位置捕获字符串
phone_number.text=string.sub(phone_number.text,1,1)
      end
    end}]]