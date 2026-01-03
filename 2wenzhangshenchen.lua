模板=[[标题:
语气词！主体定语和主2体事件！原因竟然是...
内容:
主体竟然不能与主2体事件，这究竟是怎么回事呢？主体相信大家很熟悉吧，但是不能与主2体事件是怎么回事呢？下面就让小编带着大家一起去了解吧。
主体不能与主2体事件，其实就是主2体不能与主体事件。大家也可能会感到很惊讶，主体为什么定语与主2体事件。
这些就是主体为什么定语与主2体事件的全部内容了。大家有什么想法呢，欢迎在评论区里与小编留言互动哦~我们下期再见！]]
layout=

{
  ScrollView,
  layout_width="fill",
  layout_height="fill",
  FillViewport=true,
  OverScrollMode=1,
  id='营销号文章生成器背景LinearLayout';
  background=背景3,
  {
    LinearLayout,
    orientation="vertical",
    layout_width="fill",
    layout_height="fill",
    Gravity="center|top",
    {
      LinearLayout;
      id='mToolbar';
      layout_width='fill';--布局宽度
      layout_height="fill";
      orientation="vertical";
          {
      LinearLayout;--线性布局
      id='标题栏承载器';
      layout_width='fill';--布局宽度
      Orientation='vertical';--布局方向
    };
        {
          LinearLayout,
          orientation="vertical",
          layout_width="fill",
          layout_height="fill",
          Gravity="center|top",
                    {
            LinearLayout,
            orientation="horizontal",
            layout_width="fill",
            -- Weight="1",
            {
              CardView,
              layout_width="match_parent",
              --layout_height="56dp",
              -- layout_weight="1",
              cardElevation="0dp",
              radius="6dp";
              --    layout_marginTop='0dp';
              layout_margin="16dp";
              Elevation="0dp";
              background=卡片;
              {
                EditText,
                textSize="16dp",
                backgroundColor=0,
                hint="主体",
                padding="16dp",
                --inputType="number",
                layout_width="fill",
                Typeface=字体("Product");
                textColor=文字;
                hintTextColor=文字123;
                id="主体",
                singleLine=true,
                gravity="center";
                text="榴莲",
              },
            },
          };
          {
            LinearLayout,
            orientation="horizontal",
            layout_width="fill",
            -- Weight="1",
            {
              CardView,
              -- layout_width="match_parent",
              --layout_height="56dp",
              layout_weight="1",
              cardElevation="0dp",
              radius="6dp";
              layout_marginTop='0dp';
              layout_margin="16dp";
              Elevation="0dp";
              background=卡片;
              {
                EditText,
                textSize="16dp",
                backgroundColor=0,
                hint="语气词",
                padding="16dp",
              --  inputType="number",
                layout_width="fill",
                Typeface=字体("Product");
                textColor=文字;
                hintTextColor=文字123;
                id="语气词",
                singleLine=true,
                gravity="center";
                text="震惊",
              },
            },
            {
              CardView,
              -- layout_width="match_parent",
              --layout_height="56dp",
              layout_weight="1",
              cardElevation="0dp",
              radius="6dp";
              layout_marginLeft='0dp';
              layout_marginTop='0dp';
              layout_margin="16dp";
              Elevation="0dp";
              background=卡片;
              {
                EditText,
                textSize="16dp",
                backgroundColor=0,
                hint="定语",
                padding="16dp",
                --inputType="number",
                layout_width="fill",
                Typeface=字体("Product");
                textColor=文字;
                hintTextColor=文字123;
                id="定语",
                singleLine=true,
                gravity="center";
                text="竟然不能和",
              },
            },
          };
          {
            LinearLayout,
            orientation="horizontal",
            layout_width="fill",
            -- Weight="1",
            {
              CardView,
              -- layout_width="match_parent",
              --layout_height="56dp",
              layout_weight="1",
              cardElevation="0dp",
              radius="6dp";
              layout_marginTop='0dp';
              layout_margin="16dp";
              Elevation="0dp";
              background=卡片;
              {
                EditText,
                textSize="16dp",
                backgroundColor=0,
                hint="主体2",
                padding="16dp",
               -- inputType="number",
                layout_width="fill",
                Typeface=字体("Product");
                textColor=文字;
                hintTextColor=文字123;
                id="主休",
                singleLine=true,
                gravity="center";
                text="袜子",
              },
            },
            {
              CardView,
              -- layout_width="match_parent",
              --layout_height="56dp",
              layout_weight="1",
              cardElevation="0dp",
              radius="6dp";
              layout_marginLeft='0dp';
              layout_margin="16dp";
              Elevation="0dp";
              layout_marginTop='0dp';
              background=卡片;
              id="qweasd",
              {
                EditText,
                textSize="16dp",
                backgroundColor=0,
                hint="事件",
                padding="16dp",
              --  inputType="number",
                layout_width="fill",
                Typeface=字体("Product");
                textColor=文字;
                hintTextColor=文字123;
                id="事件",
                singleLine=true,
                gravity="center";
                text="一起吃",
              },
            },
          };
          {
            CardView;--卡片控件
            id="floatbuttonm";

            -- layout_gravity='bottom|right';--子控件在父布局中的对齐方式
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
              id="按钮";
              {
                ImageView;
                layout_margin="10dp";
                -- layout_marginLeft="36dp";
                layout_width="27dp";
                ColorFilter=0xffffffff;--给图标上色
                layout_gravity="center";
                src="png/qwe.png";--获得当前网页的图标   ;
                layout_height="27dp";
              };
            };
          };
          {
            CardView,
            layout_width="match_parent",
            layout_height="fill",
            cardElevation="0dp",
            radius="8dp";
            --layout_marginTop='0dp';
            layout_margin="16dp";
            Elevation="0dp";
            background=卡片;
            {
              LinearLayout,
              orientation="vertical",
              layout_width="match_parent",
              --  layout_height="28%h",
              {
                LinearLayout,
                orientation="horizontal",
                layout_width="fill",
                layout_height="44dp",
                layout_marginTop="8dp";
                layout_marginRight="8dp";
                --background="#ccaaee",
                Gravity="center|left",
                {
                  TextView,
                  layout_height="44dp",
                  layout_width="52%w",
                  Gravity="left",
                  paddingLeft="40",
                  textColor="#808080",
                  text="",
                  textSize="18sp",
                },
                {
                  ImageView,
                  -- src="png/trans_full_screen_normal",
                  layout_width="0",
                  layout_height="23dp",
                  layout_marginBottom="0dp",
                  layout_weight="1",
                  ColorFilter=文字;--给图标上色
                  id="FullScreen",
                },
                {
                  ImageView,
                  -- src="png/syvg.png",
                  layout_width="0",
                  layout_marginBottom="0dp",
                  layout_height="25dp",
                  layout_weight="1",
                  ColorFilter=文字;--给图标上色
                  id="share",
                },
                {
                  ImageView,
                  src="fanyi/img/trans_copy_normal.png",
                  layout_width="0",
                  layout_marginBottom="0dp",
                  layout_height="23dp",
                  layout_weight="1",
                  ColorFilter=文字;--给图标上色
                  id="copy",
                },
              },
              {
                TextView,
                layout_height="match_parent",
                layout_width="match_parent",
                -- Gravity="left",
                --paddingLeft="40",
                --  hint="\n\n\n\n\n\n\n\n\n\n";
                padding="16dp",
                paddingTop='0dp';
                Typeface=字体("Product2");
                textColor=文字,
                textIsSelectable=true,
                textSize="18sp",
                id="result",
              },
            },
          },
        },
      },
    };
  };
st=(loadlayout(layout))
标题栏承载器.addView(loadlayout(获取标题栏("营销号文章生成器",营销号文章生成器背景LinearLayout,返回数据,true)))--添加控件
添加页面到主页(st)--添加控件
--分类查看工具背景外=分类查看工具背景外
import "java.net.URLEncoder"
按钮.onClick=function()
  主体2=主体.text
  语气词2=语气词.text
  定语2=定语.text
  主休3=主休.text
  事件2=事件.text
  local 结果 = string.gsub(模板,"主体",主体2)
  local 结果 = string.gsub(结果,"语气词",语气词2)
  local 结果 = string.gsub(结果,"定语",定语2)
  local 结果 = string.gsub(结果,"主2体",主休3)
  local 结果 = string.gsub(结果,"事件",事件2)
  result.text=结果
end

function 复制文本(str)
  import "android.content.*"
  activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(str)
  print("已复制")
end
copy.onClick=function()
  复制文本(result.text)
end
--[[share.onClick=function()

end]]



--波纹(share,0xFF7F7F7F)
波纹(copy,0xFF7F7F7F)
波纹(按钮,0xFF7F7F7F)
--activity.ActionBar.hide()
