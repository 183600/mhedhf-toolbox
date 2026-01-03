itemc={
  LinearLayout,
  orientation="horizontal",
  layout_width="fill",
  -- layout_height='44dp';
  --id="fpll",
  {
    ImageView;
    -- src=图标;
    layout_width='0dp';
    layout_height='56dp';
    layout_gravity='left|center';
    layout_margin='0dp';
    layout_marginLeft='0dp';
    id='菜cd单';
    ColorFilter=0xff2c2c2c;--设置图片着色
    onClick=function()
    end
  };
  {
    LinearLayout;
    layout_width="fill";
    layout_height="52dp";
    orientation="vertical";
    layout_marginLeft="14dp";
    {
      TextView;
      id="srct";
      -- layout_height="40dp";
      layout_width="fill";
      Typeface=字体("Product2");
      textColor=0xff2c2c2c,
      gravity="left|bottom",
      textSize="15sp",
    };
    {
      TextView;
      id="srcb";
      -- layout_height="40dp";
      layout_width="fill";
      Typeface=字体("Product2");
      textColor="#808080",
      gravity="left",
      layout_marginTop="6dp";
      textSize="12.5sp",
    };

  };

}
uuuu=
{
  LinearLayout;--线性布局
  Orientation='vertical';--布局方向
  layout_width='fill';--布局宽度
  layout_height='fill';--布局高度
  id='短链接生成背景LinearLayout';
  background=背景3,
          {
      LinearLayout;--线性布局
      id='标题栏承载器';
      layout_width='fill';--布局宽度
      Orientation='vertical';--布局方向
    };
  {
    LinearLayout,
    orientation="vertical",
    --padding="18dp",
    layout_width="fill",
    {
      CardView;
      radius="8dp";
      layout_width="match_parent";
      Elevation="0dp";
      layout_height="28%h",
      background=卡片;
      layout_margin="18dp",
      {
        LinearLayout,
        orientation="vertical",
        layout_width="match_parent",
        layout_height="fill",
   
        {
          EditText,
          layout_width="fill",
          backgroundColor=0,
          layout_height="fill",
          textSize="18sp",
       --   paddingTop='0dp';
          textColor=文字色,
          id="fromURL",
          textColor=文字;
        hintTextColor=文字123;
          Typeface=字体("Product2");
          gravity="top",
          minLines=6,
          hint="长链接",
          padding="16dp",
       --   hintTextColor=次要文字色,
        },
      },
    },
    {
      LinearLayout,
      orientation="horizontal",
      -- layout_width="fill",
      Gravity='center';
      layout_gravity="center";

      {
        CardView;

        -- layout_gravity='bottom|right';--子控件在父布局中的对齐方式
        CardElevation='3dp';--卡片阴影
        layout_width='60dp';--卡片宽度
        layout_height='60dp';--卡片高
        radius='30dp';--卡片圆角   
        layout_margin="12dp",
     --   layout_marginLeft="44dp",
        background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
        --  id="加密";         
        layout_gravity="center";
        {
          LinearLayout;
          layout_height="fill";
          layout_width="fill";
          id="加密URL";
          Gravity='center';
          onClick=function()
            import "java.net.URLEncoder"
内容23=URLEncoder.encode(fromURL.text)
              链接="http://api.ft12.com/api.php?url="..内容23.."&apikey=wlhIfplTRWFgjOVCbJ@ddd"
 
--使用Http访问该网站，获取网页源码
Http.get(链接,nil,'utf8',nil,function(状态码,网页源码)
  --判断返回状态码，确定网站的正常运行
  if 状态码 ==200 then

    resulURL.setText(网页源码)
   else
      end
end)

          end,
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
    };
    {
      CardView;
      radius="8dp";
      layout_width="match_parent";
      Elevation="0dp";
      layout_height="28%h",
      background=卡片;
      layout_margin="18dp",
      id="resulAESCardView",
      {
        LinearLayout,
        orientation="vertical",
        layout_width="match_parent",
        layout_height="fill",
        {
          LinearLayout,
          orientation="horizontal",
          layout_width="fill",
          layout_height="56dp",
          layout_margin="8dp";
          --background="#ccaaee",
          Gravity="center|left",
          {
            TextView,
            layout_height="56dp",
            layout_width="52%w",
            Gravity="center|left",
            paddingLeft="40",
            textColor="#808080",
            text="",
            textSize="18sp",
          },

          {
            ImageView,
            src="img/trans_full_screen_normal",
            layout_width="0",
            layout_height="23dp",
            layout_weight="1",
            ColorFilter=0xff2c2c2c;--给图标上色
            id="FullScreen",
          },
          {
            ImageView,
            src="img/trans_copy_normal",
            layout_width="0",
            layout_height="23dp",
            layout_weight="1",
            ColorFilter=0xff2c2c2c;--给图标上色
            id="copy",
          },
          {
            ImageView,
            src="fanyi/img/trans_copy_normal",
            layout_width="0",
            layout_height="23dp",
            layout_weight="1",
            ColorFilter=文字;--给图标上色
            id="URL复制",
            onClick=function()
              复制文本(resulURL.text)
            end
          },
        },
        {
          TextView,
          layout_width="fill",
          textColor=文字色,
         -- hint="短链接",
          backgroundColor=0,
          gravity="top",
          layout_height="fill",
          textSize="16dp",
          padding="16dp",
          textColor=文字;
        hintTextColor=文字123;
          paddingTop='0dp';
          Typeface=字体("Product2");
          id="resulURL",
          --  textIsSelectable=true,
        },
      },
    },
  },

};
st=(loadlayout(uuuu))
标题栏承载器.addView(loadlayout(获取标题栏("短链接生成",短链接生成背景LinearLayout,返回数据)))--添加控件
添加页面到主页(st)--添加控件
--分类查看工具背景外=分类查看工具背景外
