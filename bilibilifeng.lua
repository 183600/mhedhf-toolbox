封面链接=""
--导入jsoup库
--import'org.jsoup.*'
--import "layout"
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
          hint=[[AV号，不加"av"]],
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
            --[=[ if(fromURL.text:find"av") then
              内容23=fromURL.text:match([[av(.-)]])
             elseif(fromURL.text:find"AV") then
             内容23=fromURL.text:match([[AV(.-)]])
             else]=]
            内容23=fromURL.text
            -- end
            链接="https://api.bilibili.com/x/web-interface/view?aid="..内容23

            --使用Http访问该网站，获取网页源码
            Http.get(链接,function(状态码,网页源码)
              --判断返回状态码，确定网站的正常运行
              -- if 状态码 ==200 then
            --复制文本(网页源码)
              封面链接=网页源码:match([[pic":"(.-)"]])
              -- resulURL.setText(封面)
              cgpng.setImageBitmap(loadbitmap(封面链接))
              -- else
              --end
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
            src="fanyi/img/trans_copy_normal.png",
            layout_width="0",
            layout_marginBottom="0dp",
            layout_height="23dp",
            layout_weight="1",
            ColorFilter=文字;--给图标上色
            id="copy",
          },
          {
            ImageView,
            src="png/syvg.png",
            layout_width="0",
            layout_marginBottom="0dp",
            layout_height="25dp",
            layout_weight="1",
            ColorFilter=文字;--给图标上色
            id="share",
          },
        },
        {
          CardView,
          layout_width="match_parent",
          -- layout_height="28%h",
          cardElevation="0dp",
          radius="8dp";
          --layout_marginTop='0dp';
          layout_height="match_parent",
          layout_margin="14dp";
          Elevation="0dp";
          layout_gravity="center";--重力
          background=卡片;
          {
            ImageView;
            --  src="http://q.qlogo.cn/headimg_dl?dst_uin="..lj.."&spec=640&img_type=jpg";
            layout_height="22%h",
            --  layout_margin="14dp";
            layout_width="fill";
            id="cgpng";
            layout_gravity="center";--重力
          };
        };
      },
    },
  },

};
st=(loadlayout(uuuu))
标题栏承载器.addView(loadlayout(获取标题栏(传入数据.标题,转换页背景LinearLayout,返回数据,true)))--添加控件
添加页面到主页(st)--添加控件
--分类查看工具背景外=分类查看工具背景外

波纹(copy,0xFF7F7F7F)
波纹(share,0xFF7F7F7F)
波纹(加密URL,0xFF7F7F7F)
--波纹(解密URL,0xFF7F7F7F)

share.onClick=function()
  if #封面链接==0 then
       else
    print"正在调用系统下载..."
    import "android.content.Context"
    import "android.net.Uri"

    downloadManager=activity.getSystemService(Context.DOWNLOAD_SERVICE);
    url=Uri.parse(封面链接);
    request=DownloadManager.Request(url);
    request.setAllowedNetworkTypes(DownloadManager.Request.NETWORK_MOBILE|DownloadManager.Request.NETWORK_WIFI);
    request.setDestinationInExternalPublicDir(picture,"QQ头像获取"..lj..".jpg");
    request.setNotificationVisibility(DownloadManager.Request.VISIBILITY_VISIBLE_NOTIFY_COMPLETED);
    downloadManager.enqueue(request);
  end

end
copy.onClick=function()
  if #封面链接==0 then
      else
  m=edit.Text
  复制文本("http://q.qlogo.cn/headimg_dl?dst_uin="..m.."&spec=640&img_type=jpg")
end
end