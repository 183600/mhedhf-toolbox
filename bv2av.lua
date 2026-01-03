uuuu=
{
  LinearLayout;--线性布局
  Orientation='vertical';--布局方向
  layout_width='fill';--布局宽度
  layout_height='fill';--布局高度
  id='转换页背景LinearLayout';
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
          hint=传入数据.hint,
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
      id="双按钮外LinearLayout";
      {
        CardView;

        -- layout_gravity='bottom|right';--子控件在父布局中的对齐方式
        CardElevation='3dp';--卡片阴影
        layout_width='60dp';--卡片宽度
        layout_height='60dp';--卡片高
        radius='30dp';--卡片圆角
        layout_margin="12dp",
        background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
        --  id="加密";
        layout_gravity="center";
        {
          LinearLayout;
          layout_height="fill";
          layout_width="fill";
          id="双按钮中的第一个LinearLayout";
          Gravity='center';

          {
            TextView;
            text="转AV";
            textColor=0xffffffff;
            layout_gravity="center";
            gravity="center";
            textSize="16sp";
            Typeface=字体("Product");
          };
          onClick=传入数据.双按钮中的第一个的点击事件 or function()end
        };
      };
      {
        CardView;

        -- layout_gravity='bottom|right';--子控件在父布局中的对齐方式
        CardElevation='3dp';--卡片阴影
        layout_width='60dp';--卡片宽度
        layout_height='60dp';--卡片高
        radius='30dp';--卡片圆角
        layout_margin="12dp",
        layout_marginLeft="44dp",
        background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
        --  id="加密";    
        layout_gravity="center";
        {
          LinearLayout;
          layout_height="fill";
          layout_width="fill";
          id="双按钮中的第二个LinearLayout";
          Gravity='center';

          {
            TextView;
            text="转BV";
            textColor=0xffffffff;
            layout_gravity="center";
            gravity="center";
            textSize="16sp";
            Typeface=字体("Product");
          };
          onClick=传入数据.双按钮中的第二个的点击事件 or function()end,
        };
      };
    };
    {
      LinearLayout,
      orientation="horizontal",
      -- layout_width="fill",
      Gravity='center';
      layout_gravity="center";
      id="单按钮外LinearLayout";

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
          id="单按钮LinearLayout";
          Gravity='center';
          onClick=传入数据.单按钮的点击事件 or function()end,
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
标题栏承载器.addView(loadlayout(获取标题栏(传入数据.标题,转换页背景LinearLayout,返回数据)))--添加控件
添加页面到主页(st)--添加控件
--分类查看工具背景外=分类查看工具背景外

--波纹(复制,0xFF7F7F7F)
波纹(URL复制,0xFF7F7F7F)
--波纹(解密URL,0xFF7F7F7F)
if 传入数据.是否为双按钮模式 then
  隐藏控件(单按钮外LinearLayout)
  波纹(双按钮中的第一个LinearLayout,0xFF7F7F7F)
  波纹(双按钮中的第二个LinearLayout,0xFF7F7F7F)
 else
  隐藏控件(双按钮外LinearLayout)
  波纹(单按钮LinearLayout,0xFF7F7F7F)
end