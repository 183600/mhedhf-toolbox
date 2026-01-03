
num=5
yayuntype=1
type2=1

st=(loadlayout({
    ScrollView,
    layout_width="fill",
    --onTouchListener=overScrollLike(),
    background=背景3,
    layout_height="fill",
    id='藏头诗生成背景LinearLayout';
    {
  LinearLayout,
  orientation="vertical",
  layout_width='fill';--布局宽度
                        layout_height='fill';--布局高度
  {
    LinearLayout,
    backgroundColor=背景遮挡色,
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
            TextView;
            layout_height="56dp";
            layout_width="match_parent";
            layout_margin="0dp";
            Typeface=字体("Product2");
            --InputType="number";--设置只可输入数字
            background=卡片;
            gravity="center";
            textColor=文字;
            hintTextColor=文字123;
            id="藏头";
            text="藏头",
            -- InputType="number";--设置只可输入数字
            --  hint="要换算的单位";
            textSize="16dp",
            onClick=function()
              pop=PopupMenu(activity,藏头)
              menu=pop.Menu
              menu.add("藏头").onMenuItemClick=function(a)
                藏头.text="藏头"
                type2=1
              end
              menu.add("藏尾").onMenuItemClick=function(a)
                藏头.text="藏尾"
                type2=2
              end
             --[[ menu.add("藏中").onMenuItemClick=function(a)
                藏头.text="藏中"
                type=3
              end
              menu.add("递增").onMenuItemClick=function(a)
                藏头.text="递增"
                type=4
              end
              menu.add("递减").onMenuItemClick=function(a)
                藏头.text="递减"
                type=5
              end]]

              pop.show()--显示@音六站长～

            end
          };
        };

         --[[  {
          Button;
          layout_width="2";
          layout_marginTop="-0%w";
          layout_height="fill";
          layout_gravity="center_horizontal";
          backgroundColor="#FFDCDCDC";
          style="?android:attr/borderlessButtonStyle";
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
            TextView;
            layout_height="56dp";
            layout_width="match_parent";
            layout_margin="0dp";
            Typeface=字体("Product2");
            background=卡片;
            --   InputType="number";--设置只可输入数字
            gravity="center";
            textColor=文字;
            hintTextColor=文字123;
            text="双句一压",
            id="双句一压";
            --InputType="number";--设置只可输入数字
            hint="换算后的单位";
            textSize="16dp",
            onClick=function()
              pop=PopupMenu(activity,双句一压)
              menu=pop.Menu
              menu.add("双句一压").onMenuItemClick=function(a)
                双句一压.text="双句一压"
                yayuntype=1
              end
              menu.add("双句押韵").onMenuItemClick=function(a)
                双句一压.text="双句押韵"
                yayuntype=2
              end
              menu.add("一三四押").onMenuItemClick=function(a)
                双句一压.text="一三四押"
                yayuntype=3
              end
              pop.show()--显示@音六站长～

            end
          };
        };]]
        {
          Button;
          layout_width="2";
          layout_marginTop="-0%w";
          layout_height="fill";
          layout_gravity="center_horizontal";
          backgroundColor="#FFDCDCDC";
          style="?android:attr/borderlessButtonStyle";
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
            TextView;
            layout_height="56dp";
            layout_width="match_parent";
            layout_margin="0dp";
            Typeface=字体("Product2");
            background=卡片;
            --   InputType="number";--设置只可输入数字
            gravity="center";
            textColor=文字;
            hintTextColor=文字123;
            text="五言",
            id="五言";
            --InputType="number";--设置只可输入数字
            hint="换算后的单位";
            textSize="16dp",
            onClick=function()
              pop=PopupMenu(activity,五言)
              menu=pop.Menu
              menu.add("五言").onMenuItemClick=function(a)
                五言.text="五言"
                num=5
              end
              menu.add("七言").onMenuItemClick=function(a)
                五言.text="七言"
                num=7
              end
              pop.show()--显示@音六站长～

            end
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
        hint="包含的内容",
        padding="16dp",
        text="包含的内容",
        -- inputType="number",
        layout_width="fill",
        Typeface=字体("Product");
        textColor=文字;
        hintTextColor=文字123;
        id="phone_number",
        singleLine=true,
        -- gravity="right|center",
        ems=11,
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
         -- 链接="http://route.showapi.com/950-1?showapi_appid=155&num="..num.."&type="..type.."&yayuntype="..yayuntype.."&key="..内容
          链接="http://www.shicimingju.com/cangtoushi/index.html"
          Http.post(链接,"kw="..内容.."&zishu="..num.."&position="..type2,function(c2,content)
            结果m.text=""




            -- if c==200 then        
            结果=content:match([[      </div>
            </div>
        </form>
        <div class="line2"></div>(.-)   </div>
</div>
<div  id="main_right">]])
            for t,c in 结果:gmatch([[        <div class="card" style="padding: 10px">
  (.-)
        </div>
        <div class="line3"></div>]]) do
              -- t=string.gsub(t,"&nbsp;"," ")
              --print(t)
              qwet=""
              for i=1 , utf8.len(t) do
                if utf8.sub(t,i,i)=="<" then
                 elseif utf8.sub(t,i,i)=="b" then
                 elseif utf8.sub(t,i,i)=="r" then
                 elseif utf8.sub(t,i,i)==">" then
                 elseif utf8.sub(t,i,i)==" " then
                 else
                  qwet=(qwet..utf8.sub(t,i,i))
                end
              end

              if #结果m.text==0 then
                结果m.text=(qwet.."")
               else
                结果m.text=(结果m.text.."\n\n"..qwet.."")

              end
            end
            --结果m.text=(结果2.."")

          end)
        end
      end,
    };
  };

    {
      LinearLayout,
      orientation="vertical",
      layout_width="fill",
      {
        CardView,
        layout_width="fill",
        --layout_height="28%h",
        cardElevation="0dp",
        radius="8dp";
        --layout_marginTop='0dp';
        layout_margin="16dp";
        Elevation="0dp";
        background=卡片;
       --[[ onClick=function()
          复制文本(结果m.text)
        end,]]
        {
          ScrollView,
          layout_width="fill",
          --onTouchListener=overScrollLike(),
          --  layout_weight=1,
          {
            TextView,
            id="结果m",
            textColor=强调色,
            Typeface=字体("Product");
            textSize="18dp",
            --  text="换算结果:",
            padding="16dp",
            textIsSelectable=true,
          },
        };
      },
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
}))
标题栏承载器.addView(loadlayout(获取标题栏("藏头诗生成",藏头诗生成背景LinearLayout,返回数据,true)))--添加控件
添加页面到主页(st)--添加控件
--分类查看工具背景外=分类查看工具背景外

波纹(phone_query,0xFF7F7F7F)
--波纹(双句一压,0xFF7F7F7F)
波纹(藏头,0xFF7F7F7F)
波纹(五言,0xFF7F7F7F)
