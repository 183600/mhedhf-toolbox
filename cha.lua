function 显示内容(列表2)
            --创建一个空的列表为datas(列表就是可以存放多个数据的意思)
            datas={}

            --创建了三个有数据的列表
            aic={}
            --"当前为"..io.open("/data/data/"..activity.getPackageName().."/主页链接.xml"):read("*a")

            --循环添加匹配有数据的列表到
            --nj只是一个变量，你可以用其他变量代替
            --在lua中#用来测长度，所以#aw,因为aw里面有3个数据，所以#aw=3
            --就相当于  for  1,3   do
            for nj=1,#(传入数据.列表) do
                            --给空的datas添加所有的数据
              --格式为  table.insert(空列表名称,{id=数据列表[nj]})
              table.insert(datas,{近义词m={text=(传入数据.列表)[nj]..":"..(列表2)[nj]}})
                        end
            --
            --table.insert(datas,{图标=aw3菜单2[nj],标题={text=mmpqwe2[nj]}})
            --创建适配器，将datas里面的数据匹配给itemc小项目
            yuxuan_adpqy=LuaAdapter(activity,datas,itemc)

            --将小项目匹配给大list
            list7.Adapter=yuxuan_adpqy
end
st=(loadlayout({
  LinearLayout,
  orientation="vertical",
  layout_width='fill';--布局宽度
  layout_height="fill";
  id='查询页背景LinearLayout';
  backgroundColor=背景3,
  {
    LinearLayout;--线性布局
    id='标题栏承载器';
    layout_width='fill';--布局宽度
    Orientation='vertical';--布局方向
  };
  {
    LinearLayout,
    --backgroundColor=背景遮挡色,
    --elevation=a.int.topElevation.."dp",
    layout_width="fill",
    orientation="vertical",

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
        hint=传入数据.hint,
        padding="16dp",
        --inputType="number",
        layout_width="fill",
        Typeface=字体("Product");
        textColor=文字;
        hintTextColor=文字123;
        id="phone_number",
        --singleLine=true,
        -- gravity="right|center",
        --ems=11,
      },
    },


  },
  {
    CardView;--卡片控件
    id="查询页floatbuttonm";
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
      onClick=传入数据.事件
    };
  };
        {--添加一个list布局，这个时候list是空的，还没有匹配数据
          --仅仅是在屏幕布局内开辟一块大空间作为list布局
          ListView;
          -- layout_width="fill";
          --layout_marginTop="1dp";
          fastScrollEnabled=true;
layout_margin="16dp";
          --layout_height="fill";--高度需要更苦list多少进行计算，或者自己根据自己的不同写表达式
          --这里是分割线的意思
          dividerHeight="0";
          id="list7";
          background=背景2,
          --background="#ff4285f4",
        };
}))
标题栏承载器.addView(loadlayout(获取标题栏(传入数据.标题,查询页背景LinearLayout,返回数据)))--添加控件
添加页面到主页(st)--添加控件
--分类查看工具背景外=分类查看工具背景外
波纹(phone_query,0xFF7F7F7F)
itemc={
  TextView,
  id="近义词m",
  textColor=强调色,
  Typeface=字体("Product");
  textSize="16dp",
  -- onClick="复制内容",
  text="近义词:",
  padding="14dp",
  textIsSelectable=true,
  onClick=function()
    复制文本(近义词)
  end,
}
--创建一个空的列表为datas(列表就是可以存放多个数据的意思)
datas={}

--创建了三个有数据的列表
aic={}
--"当前为"..io.open("/data/data/"..activity.getPackageName().."/主页链接.xml"):read("*a")

--循环添加匹配有数据的列表到
--nj只是一个变量，你可以用其他变量代替
--在lua中#用来测长度，所以#aw,因为aw里面有3个数据，所以#aw=3
--就相当于  for  1,3   do
for nj=1,#(传入数据.列表) do
  --给空的datas添加所有的数据
  --格式为  table.insert(空列表名称,{id=数据列表[nj]})
  table.insert(datas,{近义词m={text=(传入数据.列表)[nj]..":"}})
end
--
--table.insert(datas,{图标=aw3菜单2[nj],标题={text=mmpqwe2[nj]}})
--创建适配器，将datas里面的数据匹配给itemc小项目
yuxuan_adpqy=LuaAdapter(activity,datas,itemc)

--将小项目匹配给大list
list7.Adapter=yuxuan_adpqy