包名=this.getPackageManager().getPackageInfo(this.getPackageName(),((32552732/2/2-8183)/10000-6-231)/9)
版本=tostring(包名.versionName)
版本号=tonumber(包名.versionCode)

全部功能列表={}
function 添加列表(name)
  for k,v in ipairs(name) do --遍历
    table.insert(全部功能列表,v)
  end
end
添加列表(日常应用)
添加列表(极客应用)
添加列表(第三方应用)
添加列表(有趣应用)
添加列表(图片应用)
添加列表(计算应用)
添加列表(其他应用)
功能数量=#全部功能列表
itemc={
  LinearLayout,
  orientation="horizontal",
  layout_width="fill",
  layout_height='48dp';
  --id="fpll",
  {
    ImageView;
    -- src=图标;
    layout_width='14dp';
    layout_height='48dp';
    layout_gravity='left|center';
    layout_margin='0dp';
    layout_marginLeft='0dp';
    id='菜cd单';
    ColorFilter=0xFF33A7AA;--设置图片着色
    onClick=function()
    end
  };
  {
    TextView,
    id="srct",
    textColor=文字;
    textSize="14sp",
    layout_margin="10dp",
    Typeface=字体("Product2");
    --layout_width="fill",
    layout_width="304dp",
    --textIsSelectable=true,
    layout_marginLeft="3dp";
    layout_gravity="center",
  },
  {
    TextView,
    id="srcb",
    --textColor="#ff000000";
    textSize="0sp",
    Typeface=字体("Product2");
    --layout_margin="0dp",
    --layout_width="fill",
    layout_width="304dp",
    --textIsSelectable=true,
    layout_marginLeft="3dp";
    layout_gravity="center",
  },
}
uuuu=
{
  LinearLayout;--线性布局
  Orientation='vertical';--布局方向
  layout_width='fill';--布局宽度
  layout_height='fill';--布局高度
  background=背景3,
  id='关于背景LinearLayout';
          {
      LinearLayout;--线性布局
      id='标题栏承载器';
      layout_width='fill';--布局宽度
      Orientation='vertical';--布局方向
    };
    {
      ScrollView,
      layout_width="fill",
      layout_height="wrap",
      FillViewport=true,
      OverScrollMode=1,
      {--滚动布局下必须有线性竖直布局
        LinearLayout,
        orientation="vertical",
        layout_width="fill",
        layout_height="fill",
        {
          CardView;--卡片控件
          layout_width="fill";
          elevation="0dp";
          radius="8dp";
          id="ooo";
          padding="20dp";
          background=卡片;
          layout_margin="20dp";--10dp
          --    layout_marginTop="5dp";--10dp
          layout_gravity="center";
          layout_height="wrap_content";
          {
            LinearLayout;
            layout_margin="20dp";--10dp
            Orientation='vertical';
            layout_width='fill';
            layout_height='fill';
            {
              CardView;
              layout_gravity="center";
              layout_width='72dp';
              layout_height='72dp';
              id="icon";
              elevation="0dp";
              CardBackgroundColor='#00000000';
              {
                LinearLayout;
                layout_width='72dp';
                layout_height='72dp';
                background='icon.png';
                layout_gravity='center';
                elevation="3dp";
              };
            };
            {
              TextView;
              layout_width='wrap';
              layout_height='wrap';
              Gravity='center';
              layout_marginTop="10dp";--10dp
              layout_gravity='center';
              Typeface=字体("Product2");
              -- layout_margin='13dp';
              textColor='#FF000000';
              text="Mhedhf工具箱";
              id="Mhedhf工具箱";
              textSize='20sp';
              textColor=文字;
            };

            {
              TextView;
              layout_width='wrap';
              layout_height='wrap';
              Gravity='center';
              layout_marginTop="10dp";--10dp
              layout_gravity='center';
              Typeface=字体("Product");
              -- layout_margin='13dp';
              textColor='#FF000000';
              text="版本名:V"..版本;
              -- textSize='20sp';
              textColor=文字;
              id="版本名";
            };
            {
              TextView;
              layout_width='wrap';
              layout_height='wrap';
              Gravity='center';
              layout_marginTop="10dp";--10dp
              layout_gravity='center';
              Typeface=字体("Product");
              -- layout_margin='13dp';
              textColor='#FF000000';
              text="本应用由一名小学生制作";
              -- textSize='20sp';
              textColor=文字;
              id="qweetgh";
            };
            --[[
            {
              TextView;
              layout_width='wrap';
              layout_height='wrap';
              Gravity='center';
              layout_marginTop="10dp";--10dp  
              layout_gravity='center';
              Typeface=字体("Product");
              -- layout_margin='13dp';
              textColor='#FF000000';
              text="功能数量:"..功能数量.."(不包含网页)";
              -- textSize='20sp';
              textColor=文字;
            };]]
          };
        };
        {
          CardView;--卡片控件
          layout_width="fill";
          elevation="0dp";
          radius="8dp";
          id="ooo2";
          padding="20dp";
          background=卡片;
          layout_margin="20dp";--10dp
          layout_marginTop="0dp";--10dp
          layout_gravity="center";
          layout_height="wrap_content";
          {
            LinearLayout;
            layout_margin="14dp";--10dp
            Orientation='vertical';
            layout_width='fill';
            layout_height='fill';
            {
              TextView;
              layout_width='wrap';
              layout_height='wrap';
              Gravity='center';
              --    layout_marginTop="10dp";--10dp
              --  layout_gravity='center';
              Typeface=字体("Product");
              -- layout_margin='13dp';
              textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
              text="功能数量";
              id="功能数量";
              textSize='18sp';
              textColor=文字;
            };
            {
              TextView;
              layout_width='wrap';
              layout_height='wrap';
              Gravity='center';
              layout_marginTop="6dp";--10dp
              --  layout_gravity='center';
              Typeface=字体("Product");
              -- layout_margin='13dp';
              textColor='#FF000000';
              text="主功能数量:"..功能数量;
              -- textSize='20sp';
              textColor=文字;
            };
            {
              TextView;
              layout_width='wrap';
              layout_height='wrap';
              Gravity='center';
              layout_marginTop="6dp";--10dp
              --  layout_gravity='center';
              Typeface=字体("Product");
              -- layout_margin='13dp';
              textColor='#FF000000';
              text="ROM数量:"..#ROM;
              -- textSize='20sp';
              textColor=文字;
            };
            {
              TextView;
              layout_width='wrap';
              layout_height='wrap';
              Gravity='center';
              layout_marginTop="6dp";--10dp
              --  layout_gravity='center';
              Typeface=字体("Product");
              -- layout_margin='13dp';
              textColor='#FF000000';
              text="在线工具数量:"..#在线工具;
              -- textSize='20sp';
              textColor=文字;
            };
            {
              TextView;
              layout_width='wrap';
              layout_height='wrap';
              Gravity='center';
              layout_marginTop="6dp";--10dp
              --  layout_gravity='center';
              Typeface=字体("Product");
              -- layout_margin='13dp';
              textColor='#FF000000';
              text="总数量:"..#在线工具+#ROM+功能数量;
              -- textSize='20sp';
              textColor=文字;
            };
          };
        };

        {
          CardView;--卡片控件
          layout_width="fill";
          elevation="0dp";
          radius="8dp";
          id="ooo4";
          padding="20dp";
          background=卡片;
          layout_margin="20dp";--10dp
          layout_marginTop="0dp";--10dp
          layout_gravity="center";
          layout_height="wrap_content";
          {
            CardView,
            layout_width="match_parent",
            --  layout_height="56dp",
            cardElevation="0dp",
            radius="8dp";
            --  layout_marginTop='16dp';
            --  layout_margin="8dp";
            Elevation="0dp";
            CardBackgroundColor=0x00000000;
            {
              LinearLayout;
              --layout_margin="14dp";--10dp
              Orientation='vertical';
              layout_width='fill';
              layout_height='fill';
              {
                TextView;
                layout_width='wrap';
                layout_height='wrap';
                Gravity='center';
                --    layout_marginTop="10dp";--10dp
                --  layout_gravity='center';
                Typeface=字体("Product");
                -- layout_margin='13dp';
                textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
                text="开发相关";
                id="开发相关";
                textSize='18sp';
                padding="16dp",
                paddingBottom="0",
                textColor=文字;
              };
              {
                TextView,
                id="qwe",
                --textColor="#ff000000";
                textSize="0sp",
                Typeface=字体("Product2");
                --layout_margin="0dp",
                --layout_width="fill",
                layout_width="0dp",
                layout_marginLeft="0dp";
                layout_gravity="top",
              },
              {--添加一个list布局，这个时候list是空的，还没有匹配数据
                --仅仅是在屏幕布局内开辟一块大空间作为list布局
                NoScrollListView;
                fastScrollEnabled=true;
                layout_width="fill";
                layout_height="fill";--高度需要更苦list多少进行计算，或者自己根据自己的不同写表达式
                --这里是分割线的意思
                dividerHeight="0";
                id="list4";
                --background="#ff4285f4",
              };
            };
          };
        };
        {
          CardView;--卡片控件
          layout_width="fill";
          elevation="0dp";
          radius="8dp";
          id="ooo5";
          padding="20dp";
          background=卡片;
          layout_margin="20dp";--10dp
          layout_marginTop="0dp";--10dp
          layout_gravity="center";
          layout_height="wrap_content";
          {
            CardView,
            layout_width="match_parent",
            --  layout_height="56dp",
            cardElevation="0dp",
            radius="8dp";
            --  layout_marginTop='16dp';
            --  layout_margin="8dp";
            Elevation="0dp";
            CardBackgroundColor=0x00000000;
            {
              LinearLayout;
              --layout_margin="14dp";--10dp
              Orientation='vertical';
              layout_width='fill';
              layout_height='fill';
              {
                TextView;
                layout_width='wrap';
                layout_height='wrap';
                Gravity='center';
                --    layout_marginTop="10dp";--10dp
                --  layout_gravity='center';
                Typeface=字体("Product");
                -- layout_margin='13dp';
                textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
                text="软件相关";
                id="软件相关";
                textSize='18sp';
                padding="16dp",
                paddingBottom="0",
                textColor=文字;
              };
              {
                TextView,
                --  id="qwe",
                --textColor="#ff000000";
                textSize="0sp",
                Typeface=字体("Product2");
                --layout_margin="0dp",
                --layout_width="fill",
                layout_width="0dp",
                layout_marginLeft="0dp";
                layout_gravity="top",
              },
              {--添加一个list布局，这个时候list是空的，还没有匹配数据
                --仅仅是在屏幕布局内开辟一块大空间作为list布局
                NoScrollListView;
                fastScrollEnabled=true;
                layout_width="fill";
                layout_height="fill";--高度需要更苦list多少进行计算，或者自己根据自己的不同写表达式
                --这里是分割线的意思
                dividerHeight="0";
                id="list3";
                --background="#ff4285f4",
              };
            };
          };
        };
        {
          CardView;--卡片控件
          layout_width="fill";
          elevation="0dp";
          radius="8dp";
          id="ooo3";
          padding="20dp";
          background=卡片;
          layout_margin="20dp";--10dp
          layout_marginTop="0dp";--10dp
          layout_gravity="center";
          layout_height="wrap_content";
          {
            CardView,
            layout_width="match_parent",
            --  layout_height="56dp",
            cardElevation="0dp",
            radius="8dp";
            --  layout_marginTop='16dp';
            --  layout_margin="8dp";
            Elevation="0dp";
            CardBackgroundColor=0x00000000;
            {
              LinearLayout;
              --  layout_margin="14dp";--10dp
              Orientation='vertical';
              layout_width='fill';
              layout_height='fill';
              {
                TextView;
                layout_width='wrap';
                layout_height='wrap';
                Gravity='center';
                --    layout_marginTop="10dp";--10dp
                --  layout_gravity='center';
                Typeface=字体("Product");
                -- layout_margin='13dp';
                textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
                text="优质软件";
                id="二改";
                textSize='18sp';
                textColor=文字;
                padding="16dp",
              };
              {
                TextView;
                layout_width='wrap';
                layout_height='wrap';
                -- Gravity='center';
                layout_marginTop="-22dp";--10dp
                --  layout_gravity='center';
                Typeface=字体("Product");
                -- layout_margin='13dp';
                textColor='#FF000000';
                text=[[闲言是一个看段子，刷冷知识，做壁纸，聊天交友的软件
百度一下“闲言”App，或者应用商店搜索“闲言”即可下载
官网链接 https://www.agyer.xyz/app ]];
                textIsSelectable=true,
                textColor=文字;
                padding="16dp",
              };
              {
                TextView;
                layout_width='wrap';
                layout_height='wrap';
                Gravity='right';
                layout_gravity="right";
                layout_marginTop="-22dp";--10dp
                --  layout_gravity='center';
                Typeface=字体("Product");
                -- layout_margin='13dp';
                textColor='#FF000000';
                --text="下载Ashang工具箱";
                padding="16dp",
                id="Ashang工具箱u";
                -- textSize='20sp';
                textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
              };
            };
          };
        };
      };
    };
  };
st=(loadlayout(uuuu))
标题栏承载器.addView(loadlayout(获取标题栏("关于",关于背景LinearLayout,返回数据)))--添加控件
添加页面到主页(st)--添加控件
--分类查看工具背景外=分类查看工具背景外
function 控件边框(id,r,t,y,宽度)
  import "android.graphics.Color"
  InsideColor = Color.parseColor(t)
  import "android.graphics.drawable.GradientDrawable"
  drawable = GradientDrawable()
  drawable.setShape(GradientDrawable.RECTANGLE)
  --设置填充色
  drawable.setColor(InsideColor)
  --设置圆角 : 左上 右上 右下 左下
  drawable.setCornerRadii({r, r, r, r, r, r, r, r});
  --设置边框 : 宽度4.8 颜色
  drawable.setStroke(宽度, Color.parseColor(y))
  id.setBackgroundDrawable(drawable)
end
function dp2px(dpValue)
  local scale = activity.getResources().getDisplayMetrics().scaledDensity
  return dpValue * scale + 0.5
end
控件边框(ooo,dp2px("8"),"#00000000",边框,dp2px("2"))--id，度数，内框透明，边框颜色
--控件边框(vngggggg,dp2px("8"),"#00000000","#FFF0F0F0",dp2px("2"))--id，度数，内框透明，边框颜色
控件边框(ooo2,dp2px("8"),"#00000000",边框,dp2px("2"))--id，度数，内框透明，边框颜色
控件边框(ooo3,dp2px("8"),"#00000000",边框,dp2px("2"))--id，度数，内框透明，边框颜色
控件边框(ooo4,dp2px("8"),"#00000000",边框,dp2px("2"))--id，度数，内框透明，边框颜色
控件边框(ooo5,dp2px("8"),"#00000000",边框,dp2px("2"))--id，度数，内框透明，边框颜色

--一个小list模板已搭建好了，下面开始匹配数据

--创建一个空的列表为datas(列表就是可以存放多个数据的意思)
datas={}

--创建了三个有数据的列表
aic={}
aw3={"分享应用","检查更新","本应用源码及历史版本","用户协议","隐私政策"}
mmp={"导出导入 添加 删改","导出为xml","当前为"}
--"当前为"..io.open("/data/data/"..activity.getPackageName().."/主页链接.xml"):read("*a")

--循环添加匹配有数据的列表到
--nj只是一个变量，你可以用其他变量代替
--在lua中#用来测长度，所以#aw,因为aw里面有3个数据，所以#aw=3
--就相当于  for  1,3   do
for nj=1,#aw3 do
  --给空的datas添加所有的数据
  --格式为  table.insert(空列表名称,{id=数据列表[nj]})
  table.insert(datas,{srct=aw3[nj],srcf=aic[nj],srcb=mmp[nj]})
end
--
--创建适配器，将datas里面的数据匹配给itemc小项目
yuxuan_adpqy=LuaAdapter(activity,datas,itemc)

--将小项目匹配给大list
list3.Adapter=yuxuan_adpqy
list3.setOnItemClickListener(AdapterView.OnItemClickListener{
  onItemClick=function(parent,v,pos,id)
    v=pos+1
    --[[  if v==0 then
              packinfo=this.getPackageManager().getPackageInfo(this.getPackageName(),((32552732/2/2-8183)/10000-6-231)/9)
    version=tostring(packinfo.versionName)
    AlertDialog.Builder(this)
    .setTitle("基本信息")
    .setMessage("当前版本:"..version--[[.."\n普通功能数量:"..#aw.."\n网页功能数量:"..#aw2)
    .setPositiveButton("确定",function()
    end)
    .show()
            end]]

    v=v+2
    v=v+2
    if v==5 then

      --分享文字
      text="Mhedhf工具箱下载链接http://www.iyuji.cn/iyuji/s/RWlIQnNReFJrWmxONjREaWEvR2hBUT09/1580171453352562"
      intent=Intent(Intent.ACTION_SEND);
      intent.setType("text/plain");
      intent.putExtra(Intent.EXTRA_SUBJECT, "分享");
      intent.putExtra(Intent.EXTRA_TEXT, text);
      intent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
      activity.startActivity(Intent.createChooser(intent,"分享到:"));
    end
    if v==6 then
      -- 加载("http://www.iyuji.cn/iyuji/s/RWlIQnNReFJrWmxONjREaWEvR2hBUT09/1580171453352562")
      local packinfo = this.getPackageManager().getPackageInfo(this.getPackageName(),((32552732/2/2-8183)/10000-6-231)/9)
      local appinfo = this.getPackageManager().getApplicationInfo(this.getPackageName(),0)
      local versionName = tostring(packinfo.versionName)-- 版本名（cc.nowtime）
      local 当前版本 = tonumber(packinfo.versionCode)-- 版本号（10010）

      --当前版本=GetAppInfo(activity.getPackageName())
      链接="http://www.iyuji.cn/iyuji/s/RWlIQnNReFJrWmxONjREaWEvR2hBUT09/1586522577559474"
      Http.get(链接,function(c,n)
        n=n:match('<div class="vp_text" id="content">(.-)</div>')
        版本号=string.match(n,"版本号(.-)版本号")
        下载链接=string.match(n,"下载链接(.-)下载链接")
        --print(版本名,下载链接,版本)
        import "android.app.AlertDialog"
        if tonumber(当前版本)<tonumber(版本号) then
          --普通对话框
          AlertDialog.Builder(this)
          .setTitle("发现新版本")
          .setMessage("当前版本:"..当前版本.."\n最新版本:"..版本号)
          .setPositiveButton("更新",{onClick=function(v)
              加载(下载链接)
            end})
          .setNeutralButton("复制链接",{onClick=function(v)
              复制文本(下载链接)
            end})

          --.setNeutralButton("中立",nil)
          .setNegativeButton("取消",nil)
          .show()
         else
          print("未发现更新")
        end
      end)
    end
    if v==7 then
      加载("http://www.iyuji.cn/iyuji/s/RWlIQnNReFJrWmxONjREaWEvR2hBUT09/1580171453352562")
    end
    if v==8 then
      import "android.app.AlertDialog"
      --普通对话框
      qweasd=AlertDialog.Builder(this)
      .setTitle("用户协议")
      .setMessage([[下载或使用该应用程序，此条款将自动适用于您——因此，请确保在使用该应用程序之前仔细阅读这些条款。

qwe12345678致力于确保该应用程序尽可能有用和高效。因此，我保留随时对应用程序进行更改或对其服务收费的权利。如果没有向您明确说明您支付的费用，我永远不会向您收取应用程序或其服务费用。

Mhdhhf工具箱存储并处理您提供给我的个人数据，以便提供我的服务。确保您的手机和对应用程序的访问安全是您的责任。因此，我建议您不要给您的手机越狱或root您的手机，这是删除软件限制和设备官方操作系统所施加的限制的过程。它可能会使您的手机容易受到恶意软件/病毒/恶意程序的攻击，从而损害您手机的安全功能，并且可能意味着Mhdhhf工具箱无法正常运行或根本无法运行。

您应该意识到，qwe12345678在某些情况下不承担任何责任。应用程序的某些功能要求应用程序具有活动的internet连接。连接可以是Wi-Fi，也可以由您的移动网络提供商提供，但如果您无法访问Wi-Fi，并且您没有任何剩余的数据空间，则qwe12345678无法对应用程序无法完全正常工作承担责任。

如果您在Wi-Fi区域外使用该应用程序，您应该记住，您与移动网络提供商的协议条款仍然适用。因此，您的移动提供商可能会向您收取访问应用程序时连接期间的数据成本或其他第三方费用。在使用该应用程序时，您将承担任何此类费用，包括漫游数据费用，前提是您在不关闭数据漫游的情况下在您的母国（即地区或国家）之外使用该应用程序。如果您不是正在使用应用程序的设备的付款人，请注意，我假设您已收到付款人使用该应用程序的许可。

同样，qwe12345678也不能总是对你使用应用程序的方式负责，也就是说，你需要确保你的设备保持充电状态——如果电池用完了，你不能打开它来使用服务，qwe12345678不能承担责任。

关于qwe12345678对您使用该应用程序的责任，当您使用该应用程序时，请务必记住，尽管我努力确保它在任何时候都是更新和正确运行的，但我依赖第三方向我提供信息，以便我可以向您提供信息。qwe12345678对于您因完全依赖应用程序的此功能而遭受的任何直接或间接损失，概不负责。

在某个时候，我可能希望更新应用程序。应用程序的需求可能会发生变化，并且如果您想继续使用该应用程序，则需要下载更新。 qwe12345678不保证应用程序将始终更新，使其与您相关和或与您设备上安装的版本可以使用。但是，您保证在提供给您时始终接受该应用程序的更新。我也可能停止提供该应用程序，并且可以在不通知您终止的情况下随时终止其使用。除非我另行告知，否则在任何终止后，（a）这些条款授予您的权利和许可将终止；（b）您必须停止使用该应用程序，并且（如果需要）将其从设备中删除。

本条款和条件的变更

我可能会不时更新我的条款和条件。因此，建议您定期查看此页以了解更改。如有任何更改，我会在本页公布新的条款和条件。

这些条款和条件自2020-04-28起生效。

联系我们

如果您对我的隐私政策有任何疑问或建议，请随时通过zhongwenjia2009@163.com 与我联系。


此条款和条件页面是由 应用隐私政策生成器 生成的。]])
      --.setNeutralButton("中立",nil)
      .setNegativeButton("确定",nil)
      .show()
      message=qweasd.findViewById(android.R.id.message)
      message.TextIsSelectable=true
    end
    if v==9 then
      import "android.app.AlertDialog"
      --普通对话框
      qweasd=AlertDialog.Builder(this)
      .setTitle("隐私政策")
      .setMessage([[
qwe12345678开发了该开源的应用程序Mhdhhf工具箱。该服务由qwe12345678提供，旨在安装并使用。

我对您使用Mhdhhf工具箱的隐私政策做出规定，并解释了我如何收集，保护和披露您因使用我的服务而产生的信息。

如果您选择使用我提供的服务，则表示您同意收集和使用与此政策相关的信息。我收集的个人信息用于提供和改进服务。除非本隐私政策中另有说明，否则我不会与任何人一起使用或分享您的信息。

除非本隐私政策另有规定，否则本隐私政策中使用的术语与我们的条款和条件具有相同的含义，可在Mhdhhf工具箱中访问。

信息收集与使用

为了获得更好的体验，在使用我们的服务时，我可能会要求您向我们提供某些个人身份信息。 我请求的信息将保留在您的设备上，不会被我以任何方式收集。

记录数据

当您使用我的服务时，如果应用程序出现错误，我会通过第三方数据统计在您的手机上收集数据和信息。该日志数据可能包含以下信息，例如：您的设备Internet协议（ IP）地址，设备名称，操作系统版本，使用我的服务时应用的配置，您使用该服务的时间和日期以及其他统计信息。

Cookies

Cookies是具有少量数据的文件，通常用作匿名唯一标识符。 这些信息将从您访问的网站发送到浏览器，并存储在设备的内存中。

本应用未明确使用这些Cookies。但是，该应用程序可能使用第三方代码和使用带有Cookies的库来收集信息并改善其服务。 您可以选择接受还是拒绝这些Cookies，并知道何时将Cookies发送到您的设备。 如果您选择拒绝我们的Cookies，则可能无法使用本服务的部分功能。

服务供应商

我可能由于以下原因雇用第三方公司和个人：

促进我们的服务质量；
代表我们提供服务；
提供与服务相关的服务；
帮助我们分析如何使用我们的服务。
我想通知此服务的用户，这些第三方有权访问您的个人信息。原因是代表我们执行分配给他们的任务。但是，他们有义务不出于任何其他目的披露或使用该信息。

安全

我很重视您对我们提供您的个人信息的信任，因此我们正在努力使用商业上可接受的方法来保护它。但是请记住，没有一种通过互联网传输的方法，或者说电子存储的方法是100%安全可靠的，我不能保证它的绝对安全性。

到其他网站的链接

此服务可能包含指向其他网站的链接。如果你点击第三方链接，你将被引导到该网站。注意，这些外部站点不是由我操作的。因此，我强烈建议您查看这些网站的隐私策略。我对任何第三方网站或服务的内容、隐私政策或做法没有控制权，也不承担任何责任。

儿童隐私

这些服务不面向13岁以下的青少年。我不会有意收集13岁以下儿童的个人身份信息。如果我发现13岁以下的儿童向我提供了个人信息，我会立即从我们的服务器中删除这些信息。 如果您是父母或监护人，并且知道您的孩子向我提供了个人信息，请与我联系，以便我能够采取必要的措施。

本隐私政策的变更

我可能会不时更新我们的隐私政策。因此，建议您定期查看此页以了解更改。如有任何更改，我会在本页公布新的隐私政策。

该政策自2020-04-26起生效。

联系我们

如果您对我的隐私政策有任何疑问或建议，请随时通过zhongwenjia2009@163.com与我联系。


此隐私政策页面是在 privacypolicytemplate.net 创建的，并由 应用隐私政策生成器 生成。]])
      --.setNeutralButton("中立",nil)
      .setNegativeButton("确定",nil)
      .show()
      message=qweasd.findViewById(android.R.id.message)
      message.TextIsSelectable=true
    end

  end
})
function QQ群(h)
  url="mqqapi://card/show_pslcard?src_type=internal&version=1&uin="..h.."&card_type=group&source=qrcode"
  activity.startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(url)))
end
Ashang工具箱u.onClick=function(v)
  if pcall(function() activity.getPackageManager().getPackageInfo("words.leisure.wallpapermaker",0) end) then
    Ashang工具箱u.text="打开闲言";
    packageName="words.leisure.wallpapermaker"
    import "android.content.Intent"
    import "android.content.pm.PackageManager"
    manager = activity.getPackageManager()
    open = manager.getLaunchIntentForPackage(packageName)
    this.startActivity(open)
   else
    加载("https://www.agyer.xyz/app/")
  end
end
--波纹(Ashang工具箱u,0xFF7F7F7F)
波纹2({Ashang工具箱u},"方",0xFF7F7F7F)
Mhedhf工具箱.getPaint().setFakeBoldText(true)
功能数量.getPaint().setFakeBoldText(true)
二改.getPaint().setFakeBoldText(true)
Ashang工具箱u.getPaint().setFakeBoldText(true)
开发相关.getPaint().setFakeBoldText(true)
软件相关.getPaint().setFakeBoldText(true)
import "android.graphics.Paint"
--设置下划线
--Ashang工具箱u.getPaint().setFlags(Paint.UNDERLINE_TEXT_FLAG)
Mhedhf工具箱.onLongClick=function()
  --事件
  --ASD工具箱.Text="安德洛卢阿"
  import "android.content.Context"
  --导入包
  vibrator = activity.getSystemService(Context.VIBRATOR_SERVICE)
  vibrator.vibrate( long{0,60} ,-1)
  --{等待时间,振动时间,等待时间,振动时间,…}
  --{0,1000,500,1000,500,1000}
  --别忘了申明权限
  文字旋转()
end
旋转程度=0
function 文字旋转()
  task(1,function()
    旋转程度=旋转程度+2
    --设置X轴上的旋转角度
    Mhedhf工具箱.setRotationX(旋转程度)
    Mhedhf工具箱.setRotationY(旋转程度)
    --设置X轴上的旋转角度
    版本名.setRotationX(旋转程度)
    --设置X轴上的旋转角度
    qweetgh.setRotationY(旋转程度)
    Mhedhf工具箱.Text="Mhedhf工具箱"..tostring(旋转程度).."°"
    文字旋转()
  end)
end
if pcall(function() activity.getPackageManager().getPackageInfo("words.leisure.wallpapermaker",0) end) then
  Ashang工具箱u.text="打开闲言";
 else
  Ashang工具箱u.text="下载闲言";
end

--一个小list模板已搭建好了，下面开始匹配数据

--创建一个空的列表为datas(列表就是可以存放多个数据的意思)
datas={}

--创建了三个有数据的列表
aic={}
aw3={"联系作者","贡献者名册","官方Q群","开源许可","用户反馈"}
mmp={"导出导入 添加 删改","导出为xml","当前为"}
--"当前为"..io.open("/data/data/"..activity.getPackageName().."/主页链接.xml"):read("*a")

--循环添加匹配有数据的列表到
--nj只是一个变量，你可以用其他变量代替
--在lua中#用来测长度，所以#aw,因为aw里面有3个数据，所以#aw=3
--就相当于  for  1,3   do
for nj=1,#aw3 do
  --给空的datas添加所有的数据
  --格式为  table.insert(空列表名称,{id=数据列表[nj]})
  table.insert(datas,{srct=aw3[nj],srcf=aic[nj],srcb=mmp[nj]})
end
--
--创建适配器，将datas里面的数据匹配给itemc小项目
yuxuan_adpqy=LuaAdapter(activity,datas,itemc)

--将小项目匹配给大list
list4.Adapter=yuxuan_adpqy
list4.setOnItemClickListener(AdapterView.OnItemClickListener{
  onItemClick=function(parent,v,pos,id)
    v=pos+1
    --[[  if v==0 then
              packinfo=this.getPackageManager().getPackageInfo(this.getPackageName(),((32552732/2/2-8183)/10000-6-231)/9)
    version=tostring(packinfo.versionName)
    AlertDialog.Builder(this)
    .setTitle("基本信息")
    .setMessage("当前版本:"..version--[[.."\n普通功能数量:"..#aw.."\n网页功能数量:"..#aw2)
    .setPositiveButton("确定",function()
    end)
    .show()
            end]]
    if v==1 then
      pop=PopupMenu(activity,qwe)
      menu=pop.Menu
      menu.add("QQ").onMenuItemClick=function(a)
        if pcall(function() activity.getPackageManager().getPackageInfo("com.tencent.mobileqq",0) end) then
          url="mqqapi://card/show_pslcard?src_type=internal&source=sharecard&version=1&uin=3025385472"
          activity.startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(url)))
         else
          print("未安装")
        end
      end
      menu.add("酷安").onMenuItemClick=function(a)
        if pcall(function() activity.getPackageManager().getPackageInfo("com.coolapk.market",0) end) then
          url="http://www.coolapk.com/u/1910517"
          activity.startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(url)))
         else
          print("未安装")
        end
      end
      pop.show()--显示@音六站长～

    end
    if v==2 then
      打开页面('gongxian',贡献者名册背景LinearLayout)
      --进入子页面('')
    end
    if v==3 then
      --调用
      if pcall(function() activity.getPackageManager().getPackageInfo("com.tencent.mobileqq",0) end) then
        QQ群("798400036")
       else
        print("未安装")
      end
    end
    if v==4 then
      activity.newActivity('st/kaiyuan')
    end
    if v==5 then
      import "android.content.Intent"
      import "android.net.Uri"
      url="https://support.qq.com/embed/141328/"
      viewIntent = Intent("android.intent.action.VIEW",Uri.parse(url))
      activity.startActivity(viewIntent)
    end
  end
})