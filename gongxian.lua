itemc={
  LinearLayout,
  orientation="horizontal",
  layout_width="fill",
  -- layout_height='44dp';
  --id="fpll",
  background=背景2;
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
      textColor=文字,
      gravity="left|bottom",
      textSize="15sp",
    };
    {
      TextView;
      id="srcb";
      -- layout_height="40dp";
      layout_width="fill";
      Typeface=字体("Product2");
      textColor=文字123,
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
  background=背景3,
  id='贡献者名册背景LinearLayout';
  {
    LinearLayout;--线性布局
    id='标题栏承载器';
    layout_width='fill';--布局宽度
    Orientation='vertical';--布局方向
  };
  {--添加一个list布局，这个时候list是空的，还没有匹配数据
    --仅仅是在屏幕布局内开辟一块大空间作为list布局
    ListView;
    fastScrollEnabled=true;
    layout_width="fill";
    layout_height="fill";--高度需要更苦list多少进行计算，或者自己根据自己的不同写表达式
    --这里是分割线的意思
    dividerHeight="0";
    id="list3";
  };
};
st=(loadlayout(uuuu))
标题栏承载器.addView(loadlayout(获取标题栏("贡献者名册",贡献者名册背景LinearLayout,返回数据)))--添加控件
添加页面到主页(st)--添加控件
--分类查看工具背景外=分类查看工具背景外
--一个小list模板已搭建好了，下面开始匹配数据

--创建一个空的列表为datas(列表就是可以存放多个数据的意思)
datas={}

--创建了三个有数据的列表
aic={}
aw3={"Ayaka_Ago","MUK","我爱学java","小绵羊233qq:1935528751","JIJI Down","FALua手册","橙米(橙米工具箱开发者)及yuxuan","思路君(q:3354701475)","我爱我愿","落叶似秋","ALua手册","旧时忆(MIUI boom开发者)","meiriyikan.cn","yuxuan","小白菜","QQ32552732","橙米(橙米工具箱开发者)","Pretend°","m.wufazhuce.com","夏雨qwq","QK工具箱2(作者为GQYK)"}
mmp={"开发工具、内置浏览器部分功能、计算器部分功能、特殊文本生成、RC4加解密等","开发手册、ui、部分代码","收藏夹部分代码","功能搜索","bilibili视频解析下载工具","部分功能的代码","短链接生成","生成卡密系统","查快递等","迷宫生成","Shell执行-常用命令列表","ROM仓库内容","阅文的API","翻译","超级搜索中的弹窗","记事本,主页的收藏夹","主页","主页(AppLua中的顶栏模板)","图颜文API","主页收藏功能部分代码","部分功能"}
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
    v=pos
    print("末开发跳转功能")
  end
})