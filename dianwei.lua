
st=(loadlayout({
  ScrollView,
  layout_width="fill",
    FillViewport=true,
  OverScrollMode=1,
backgroundColor=背景3,
layout_height="fill",
id='单位换算背景LinearLayout';
{
  LinearLayout,
  orientation="vertical",
  layout_width="fill",
    layout_height="fill",

  {
    LinearLayout,
        --elevation=a.int.topElevation.."dp",
    layout_width="fill",
    orientation="vertical",
          {
      LinearLayout;--线性布局
      id='标题栏承载器';
      layout_width='fill';--布局宽度
      Orientation='vertical';--布局方向
    };
    {
      CardView,
      layout_width="fill",
      layout_height="56dp",
      cardElevation="0dp",
      radius="8dp";
      --layout_marginTop='0dp';
      layout_margin="16dp";
      Elevation="0dp";
      background=卡片;
      --  layout_weight=1,
      {
        LinearLayout;
        -- layout_weight="1";
        layout_height="wrap_content";
        orientation="horizontal";
        layout_width="fill";
        background=卡片;
        {
          CardView;
          radius="0dp";
          layout_weight="1";
          layout_margin="0dp";
          Elevation="0dp";
          layout_width="fill";
          layout_height="wrap_content";
          background=卡片;
          --  background="#FFF0F0F0";
          {
            EditText;
            layout_height="56dp";
            layout_width="match_parent";
            layout_margin="0dp";
            Typeface=字体("Product2");
            --InputType="number";--设置只可输入数字
            background=卡片;
            gravity="center";
            textColor=文字;
            hintTextColor=文字123;
            id="要换算的单位m";
            text="米",
            -- InputType="number";--设置只可输入数字
            hint="要换算的单位";
            textSize="16dp",
          };
        };
        {
          LinearLayout;
          gravity="center";
          layout_width="56dp";
          layout_height="56dp";
          background=卡片;
          id="切换";
          {
            ImageView;
            layout_height="28dp";
            src="fanyi/img/recording_change.png";
            --id="Sideslip1";
            -- colorFilter=io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a");
            layout_width="25dp";
          };
          onClick=function()
            换算后的=换算后的单位m.text
            要换算的=要换算的单位m.text
            要换算的单位m.text=换算后的
            换算后的单位m.text=要换算的
          end,
        };
        {
          CardView;
          radius="0dp";
          layout_weight="1";
          layout_margin="0dp";
          Elevation="0dp";
          layout_width="fill";
          -- layout_marginTop='0dp';
          layout_height="wrap_content";
          background=卡片;
          {
            EditText;
            layout_height="56dp";
            layout_width="match_parent";
            layout_margin="0dp";
            Typeface=字体("Product2");
            background=卡片;
            --   InputType="number";--设置只可输入数字
            gravity="center";
            textColor=文字;
            hintTextColor=文字123;
            text="厘米",
            id="换算后的单位m";
            --InputType="number";--设置只可输入数字
            hint="换算后的单位";
            textSize="16dp",
          };
        };
      };
    };
    {
      CardView,
      layout_width="match_parent",
      layout_height="56dp",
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
        hint="要转换的内容",
        padding="16dp",
        text="5",
        inputType="number",
        layout_width="fill",
        Typeface=字体("Product");
        textColor=文字;
        hintTextColor=文字123;
        id="phone_number",
        singleLine=true,
        -- gravity="right|center",
        --  ems=11,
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
          要换算的单位=URLEncoder.encode(要换算的单位m.text)
          换算后的单位=URLEncoder.encode(换算后的单位m.text)
          链接="https://api.jisuapi.com/unitconvert/convert?appkey=669ae211c1468c30&from="..要换算的单位.."&to="..换算后的单位.."&amount="..内容
          Http.get(链接,function(c2,n2)
            -- if c==200 then
            结果=n2:match([[camount":(.-)}]])
            结果=结果..换算后的单位m.text
            结果m.text=("换算结果："..结果)
            换算比例=n2:match([[rate":(.-),"camount]])
            换算比例m.text=("换算比例："..换算比例)
            要换算的单位符号=n2:match([[tosymbol":"(.-)"]])
            要换算的单位符号m.text=("要换算的单位符号："..要换算的单位符号)
            换算后的单位符号=n2:match([[fromsymbol":"(.-)"]])
            换算后的单位符号m.text=("换算后的单位符号："..换算后的单位符号)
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
        layout_height="56dp",
        cardElevation="0dp",
        radius="8dp";
        --layout_marginTop='0dp';
        layout_margin="16dp";
        Elevation="0dp";
        background=卡片;
        onClick=function()
          复制文本(结果)
        end,
        {
          TextView,
          id="结果m",
          textColor=强调色,
          Typeface=字体("Product");
          textSize="18dp",
          text="换算结果:",
          padding="16dp",
          -- textIsSelectable=true,
        },
      };
      {
        CardView,
        layout_width="fill",
        --layout_height="56dp",
        cardElevation="0dp",
        radius="8dp";
        --layout_marginTop='0dp';
        layout_margin="16dp";
        Elevation="0dp";
        background=卡片;
        --[[ onClick=function()
          复制文本(卡类型)
        end,]]
        {
          LinearLayout;
          -- layout_weight="1";
          layout_height="wrap_content";
          orientation="vertical";
          layout_width="fill";
          background=卡片;
          {
            LinearLayout;
            layout_height="56dp",
            {
              RelativeLayout;
              layout_width="fill";
              --  layout_height="10%h";
              layout_marginTop="-8dp";
              layout_marginLeft="-8dp";
              layout_marginRight="-8dp";
              layout_marginBottom="-8dp";
              style="?android:attr/borderlessButtonStyle";
              {
                TextView,
                textColor=强调色,
                Typeface=字体("Product");
                textSize="18dp",
                text="更多内容",
                padding="16dp",
                textIsSelectable=true,
              },

              {
                ImageView;
                layout_height="28dp";
                src="png/kadb.png";
                id="kadb";
                colorFilter=文字;
                -- colorFilter=io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a");
                layout_width="25dp";
                layout_height="56dp",
                layout_marginRight="12dp";
                layout_alignParentRight=true;

              };
              onClick=function()
                if 更多内容显示=="打开" then
                  更多内容显示="关闭"

                  --设置X轴上的旋转角度
                  kadb.setRotationX(0)
                  --控件不可视
                  更多内容m.setVisibility(View.INVISIBLE)
                  --设置高度
                  linearParams = 更多内容m.getLayoutParams()
                  linearParams.height =0
                  更多内容m.setLayoutParams(linearParams)
                 else

                  --设置X轴上的旋转角度
                  kadb.setRotationX(180)
                  更多内容显示="打开"
                  更多内容m.setVisibility(View.VISIBLE)
                  --同理设置高度
                  linearParams = 更多内容m.getLayoutParams()
                  linearParams.height =更多内容高
                  更多内容m.setLayoutParams(linearParams)
                end
              end
            },
          },
          {
            LinearLayout;
            -- layout_weight="1";
            layout_height="wrap_content";
            orientation="vertical";
            layout_width="fill";
            background=卡片;
            id="更多内容m",
            {
              TextView,
              id="换算比例m",
              textColor=强调色,
              Typeface=字体("Product");
              textSize="16dp",
              text="换算比例:",
              padding="16dp",
              paddingTop='0dp';
              layout_marginTop="0dp";
              onClick=function()
                复制文本(换算比例)
              end,
            },
            {
              TextView,
              id="要换算的单位符号m",
              textColor=强调色,
              Typeface=字体("Product");
              textSize="16dp",
              text="要换算的单位符号:",
              padding="16dp",
              onClick=function()
                复制文本(要换算的单位符号)
              end,
            },
            {
              TextView,
              id="换算后的单位符号m",
              textColor=强调色,
              Typeface=字体("Product");
              textSize="16dp",
              text="换算后的单位符号:",
              padding="16dp",
              onClick=function()
                复制文本(换算后的单位符号)
              end,
            },
          },
        },
      };
      --[[      {
      CardView,
      layout_width="fill",
      --layout_height="56dp",
      cardElevation="0dp",
      radius="8dp";
      --layout_marginTop='0dp';
      layout_margin="16dp";
      Elevation="0dp";
      background=卡片;
      onClick=function() 
        复制文本(运营商)
        end,
      {
        TextView,
        id="运营商m",
        textColor=强调色,
            Typeface=字体("Product");
        textSize="16dp",
        text="运营商:",
        padding="16dp",
        textIsSelectable=true,
      },
    };
         {
      CardView,
      layout_width="fill",
      --layout_height="56dp",
      cardElevation="0dp",
      radius="8dp";
      --layout_marginTop='0dp';
      layout_margin="16dp";
      Elevation="0dp";
      background=卡片;
      onClick=function() 
        复制文本(区号)
        end,
      {
        TextView,
        id="区号m",
         textColor=强调色,
            Typeface=字体("Product");
        textSize="16dp",
        text="区号:",
        padding="16dp",
        textIsSelectable=true,
      },
    };
           {
      CardView,
      layout_width="fill",
      --layout_height="56dp",
      cardElevation="0dp",
      radius="8dp";
      --layout_marginTop='0dp';
      layout_margin="16dp";
      Elevation="0dp";
      background=卡片;    
      onClick=function() 
        复制文本(邮编)
        end,
      {
        TextView,
        id="邮编m",
        textColor=强调色,
            Typeface=字体("Product");
        textSize="16dp",
       -- onClick="复制内容",
        text="邮编:",
        padding="16dp",
        textIsSelectable=true,
      },
    };]]
    },
  },
},
}
))
标题栏承载器.addView(loadlayout(获取标题栏("单位换算",单位换算背景LinearLayout,返回数据,true)))--添加控件
添加页面到主页(st)--添加控件
--分类查看工具背景外=分类查看工具背景外
波纹(phone_query,0xFF7F7F7F)
波纹(切换,0xFF7F7F7F)
import "android.graphics.drawable.ColorDrawable"
import "android.graphics.drawable.GradientDrawable"

--导入包
import "android.content.Context"

function getwh(view)
  view.measure(View.MeasureSpec.makeMeasureSpec(0,View.MeasureSpec.UNSPECIFIED),View.MeasureSpec.makeMeasureSpec(0,View.MeasureSpec.UNSPECIFIED));
  height =view.getMeasuredHeight();
  width =view.getMeasuredWidth();
  return height
end
更多内容高=getwh(更多内容m)
更多内容显示="关闭"
--控件不可视
更多内容m.setVisibility(View.INVISIBLE)
--设置高度
linearParams = 更多内容m.getLayoutParams()
linearParams.height =0
更多内容m.setLayoutParams(linearParams)
