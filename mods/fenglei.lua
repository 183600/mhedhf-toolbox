function 显示分类查看工具页面()
uuuu={
  FrameLayout,
  layout_width=-1,
  layout_height=-1,
  id='分类查看工具背景外';
  {
    LinearLayout;--线性布局
    Orientation='vertical';--布局方向
    layout_width='fill';--布局宽度
    layout_height='fill';--布局高度
    background=背景3,

    {
      LinearLayout;--线性布局
      id='标题栏承载器';
      layout_width='fill';--布局宽度
      Orientation='vertical';--布局方向
    };
    {--添加一个list布局，这个时候list是空的，还没有匹配数据
      --仅仅是在屏幕布局内开辟一块大空间作为list布局
      GridView;
      fastScrollEnabled=true;
      layout_width="fill";
      layout_margin='8dp';
      verticalSpacing="16dp";
      horizontalSpacing="16dp";
      padding="8dp";
      clipToPadding=false;
      ScrollBarStyle=ScrollView.SCROLLBARS_OUTSIDE_OVERLAY;
      layout_height="fill";--高度需要更苦list多少进行计算，或者自己根据自己的不同写表达式
      --这里是分割线的意思
      numColumns=2;--每排显示网格数
      id="list3";
      --background="#ff4285f4",
    };

  };
    {
      LinearLayout;--线性布局
      id='floatbuttonm外';
layout_gravity="right|bottom";
layout_margin="24dp",
  {
    CardView;--卡片控件
    id="floatbuttonm";
        CardElevation='3dp';--卡片阴影
layout_margin="6dp",
    --adjustViewBounds=true,
        layout_width='60dp';--卡片宽度
    layout_height='60dp';--卡片高
    radius='30dp';--卡片圆角
    CardBackgroundColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");--卡片背景颜色--#F17F42
    {
      LinearLayout;
      orientation="horizontal";
      layout_gravity="center";
      Gravity="center",
      id="bc";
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
};
};
if 分类查看工具背景外 then
  显示控件(分类查看工具背景外)
分类查看工具页标题.text=返回数据
 else
  st=(loadlayout(uuuu))
  标题栏承载器.addView(loadlayout(获取标题栏(返回数据,分类查看工具背景外,返回数据,true,"png/playlist_add_black.png")))--添加控件
分类查看工具页标题=标题
  添加页面到主页(st)
    页面列表["分类查看工具"]=true
  --分类查看工具背景外=分类查看工具背景外
end
itemc=
{
  LinearLayout,
  orientation="horizontal",
  layout_width="fill",
  layout_height='fill';
  {
    CardView;
    Elevation='0';
    layout_width='fill';
    layout_height='48dp';
    radius='6dp';
    CardBackgroundColor=主页卡片颜色;
    {
      LinearLayout,
      orientation="horizontal",
      layout_width="fill",
      layout_height='fill';
      id='按钮';
      --  style="?android:attr/buttonBarButtonStyle";
      --  backgroundResource=ripple,
      Background=波纹2(0xFF7F7F7F);
      gravity="center",
      {
        TextView,
        id="srct",
        textColor=主页文字颜色;
        textSize="14sp",
        Typeface=字体("Product2");
        --layout_margin="10dp",
        --layout_width="fill",
        -- layout_width="304dp",
        --textIsSelectable=true,
        -- layout_marginLeft="3dp";
        layout_gravity="center",
      },
    };
  },
}
itemc2={
  LinearLayout,
  orientation="horizontal",
  layout_width="fill",
  layout_height='fill';
  {
    CardView;
    Elevation='0';
    layout_width='fill';
    layout_height='48dp';
    radius='6dp';
    CardBackgroundColor=主页卡片颜色;
    {
      LinearLayout,
      orientation="horizontal",
      layout_width="fill",
      layout_height='fill';
      id='按钮';
      --  style="?android:attr/buttonBarButtonStyle";
      --  backgroundResource=ripple,
      -- gravity="center",
      {
        TextView,
        id="srct",
        textColor=主页文字颜色;
        textSize="14sp",
        Typeface=字体("Product2");
        layout_width="fill",
        layout_height='fill';
        layout_weight="1";
        layout_gravity="center",
        gravity="center",
      },

      {
        CheckBox;
        id="icd";
        focusable=false;
        clickable=false;
        focusableInTouchMode=false;
        layout_gravity="right|center";
      };
    },
  },
}
--"当前为"..io.open("/data/data/"..activity.getPackageName().."/主页链接.xml"):read("*a")
--function 设置默认列表点击事件()
function dp2px(dpValue)
  local scale = activity.getResources().getDisplayMetrics().scaledDensity
  return dpValue * scale + 0.5
end

--list3.paddingBottom=(dp2px(84))
function 设置收藏点击事件()
  待操作列表={}
  list3.setOnItemLongClickListener(AdapterView.OnItemLongClickListener{
    onItemLongClick=function(parent, v, pos,id)end})
  list3.setOnItemClickListener(AdapterView.OnItemClickListener{
    onItemClick=function(v,o,i,d)
      views=(o.Tag.按钮)--模拟点击
      -- print(d)
      if o.Tag.icd.Checked then
        o.Tag.icd.Checked=false
        for k,v in ipairs(待操作列表) do --遍历
          if o.Tag.srct.Text==v then--如果表的一项的内容包含(find)就怎么怎么样
            table.remove(待操作列表,k)
          end
        end
       else
        o.Tag.icd.Checked=true
        table.insert(待操作列表,o.Tag.srct.Text)
      end
    end
  })
  加载列表y(itemc2)
  --控件可视
  floatbuttonm.setVisibility(View.VISIBLE)
  import "android.view.animation.*"
  --设置动画的属性
  缩放动画=ScaleAnimation(0,1,0,1,Animation.RELATIVE_TO_SELF,0.5,Animation.RELATIVE_TO_SELF,0.5)
  缩放动画.setDuration(122)--设置动画时间
  缩放动画.setFillAfter(true)--设置动画后停留位置
  缩放动画.setRepeatCount(0)--设置无限循环
  --绑定动画
  floatbuttonm外.startAnimation(缩放动画)

end
Sideslip.onClick=function(v)
  if 状态=="打开" then
    隐藏控件(分类查看工具背景外)
   else
    状态="打开"
    设置普通点击事件()
  end
end
状态="打开"
menu.onClick=function(v)
  --activity.newActivity('mods/fenglei0',{返回数据})
  if 状态=="打开" then
    状态="关闭"
    设置收藏点击事件()
   else
    状态="打开"
    设置普通点击事件()
  end
end
function 设置普通点击事件()
  --控件不可视
  floatbuttonm.setVisibility(View.INVISIBLE)
  list3.setOnItemClickListener(AdapterView.OnItemClickListener{
    onItemClick=function(parent,v,pos,id)
      -- v=pos
      views=(v.Tag.按钮)--模拟点击

      import "android.graphics.Color"
      --local oldBackground=views.getBackground()
      -- views.setBackgroundColor(Color.parseColor("#30000000"));
      task(1,function()
        if 返回数据=="在线工具" then
          v=pos+1
          --print(aw2[pos])
          if v==1 then
            加载("http://www.doutula.com/zz/list/")
          end
          if v==2 then
            加载("http://mk.mkblog.cn/home/html.php")
          end
          v=v+1
          if v==4 then
            加载("https://static.hfi.me/mikutap/")
          end
          v=v+3
          if v==8 then
            加载("http://www.miui.com/unlock/index.html")
          end
          v=v+3
          if v==12 then
            加载("https://api.uixsj.cn/qqapi/")
          end
          if v==13 then
            加载("http://www.cmd5.com/")
          end
          v=v+1
          if v==15 then
            加载("https://api.uixsj.cn/qqapi/")
          end
          if v==16 then
            加载("http://suo.im/")
          end
          if v==17 then
            加载("http://m.fzlft.com/#http://m.fzlft.com/")
          end
          if v==18 then
            加载("http://m.shicimingju.com/cangtoushi/index.html")
          end
          if v==19 then
            加载("https://chaizi.51240.com/")
          end
          if v==20 then
            加载("https://cp.ifval.com/")
          end
          v=v+1
          if v==22 then
            加载("https://www.logoaa.com/")
          end
          if v==23 then
            加载("http://cdn.games.imlianpu.com/platform/2048/index.html")
          end
          v=v+1
          if v==25 then
            加载("https://pandecheng.coding.me/Icon-Generator/")
          end
          if v==26 then
            加载("http://www.runoob.com/tags/html-colorpicker.html")
          end
          if v==27 then
            加载("http://cn.bing.com")
          end
          if v==28 then
            加载("https://www.ageeye.cn/")
          end
          if v==29 then
            加载("https://pandecheng.ooo/pdcicons/#home")
          end
          if v==30 then
            加载("https://cli.im/mob")
          end
          if v==31 then
            加载("http://lab.mkblog.cn/webos/")
          end
          if v==32 then
            加载("http://yun.rili.cn/wnl/m/index.html")
          end
          if v==33 then
            items={"全屏模式","普通模式"}
            AlertDialog.Builder(this)
            .setTitle("")
            .setItems(items,{onClick=function(l,v)
                if v==0 then
                  加载("https://pandecheng.coding.me/firework-simulator-v2/")
                end
                if v==1 then
                  加载("https://pandecheng.coding.me/firework-simulator-v2/")
                end
            end})
            .show()
          end
          if v==34 then
            加载("https://m.soyunpan.com/")
          end
          if v==35 then
            加载("http://uzoo.cn/100001")
          end
          if v==36 then
            加载("http://www.iyuji.cn/iyuji/s/Z2JLUXprRzlZV2EwTlR0YXI3NEVYdz09/1548352158617500")
          end
          if v==37 then
            items={"解封QQ群","解封QQ空间","QQ空间认证"}
            AlertDialog.Builder(this)
            .setTitle("账号解封")
            .setNegativeButton("取消",nil)
            .setItems(items,{onClick=function(l,v)
                if v==0 then
                  加载("http://kf.qq.com/self_help/qq_group_status.html?_wv=1031")
                end
                if v==1 then
                  加载("https://kf.qq.com/touch/")
                end
                if v==2 then
                  加载("https://h5.qzone.qq.com/brand/apply/index")
                end

            end})
            .show()

          end
          if v==38 then
            加载("http://www.qqwangming.net")
          end
          if v==39 then
            加载("http://www.yishuzi.com")
          end
          if v==40 then
            加载("http://page.yy.com/svmob/d/?edition=1")
          end
          if v==41 then
            加载("http://optimizilla.com/zh/")
          end
          if v==42 then
            加载("http://bigjpg.com/")
          end
          if v==43 then
            加载("http://mt.uupt.com/cap.html")
          end
          if v==44 then
            加载("http://www.polaxiong.com/editor")
          end
          if v==45 then
            加载("https://m.kantu.com/")
          end
          if v==46 then
            加载("https://send.firefox.com/")
          end
          if v==47 then
            加载("https://www.chaidu.com/App/Web/Url-Shortener/")
          end
          if v==48 then
            加载("https://smallpdf.com/cn/")
          end
          if v==49 then
            加载("https://cn.office-converter.com/")
          end
          if v==50 then
            加载("https://www.52doutu.cn/diy/")
          end
          if v==51 then
            加载("http://sc.appbs.cn/")
          end
          if v==52 then
            加载("http://deepba.com/")
          end
          if v==53 then
            加载("http://m.daohangtx.com/m/tools/detail/zhuangbi/")
          end
          if v==54 then
            加载("http://m.chaxuntu.com/erweima/")
          end
          if v==55 then
            加载("http://www.it399.com/m/qrcode.jsp")
          end
          if v==56 then
            加载("http://www.zitiweb.com/")
          end
          if v==57 then
            加载("http://m.diyiziti.com/")
          end
          if v==58 then
            加载("http://www.xuanpai.com/")
          end
          if v==59 then
            加载("http://m.daohangtx.com/m/tools/detail/qqqiangliao/")
          end
          if v==60 then
            加载("http://tools.2345.com/m/yyl/")
          end
          if v==61 then
            加载("http://m.daohangtx.com/m/tools/detail/kuaidi/")
          end
          if v==62 then
            加载("http://service.tangdaoya.com/tdyapp/mobile/nickname/index.php")
          end
          if v==63 then
            加载("http://www.windows93.net/")
          end
          if v==64 then
            加载("http://tool.uixsj.cn/doge/")
          end
         elseif 返回数据=="ROM仓库" then
          v=pos
          if v==0 then
            加载("https://viper-os.com/")
          end
          if v==1 then
            加载("https://sourceforge.net/projects/aimroms/?source=directory")
          end
          if v==2 then
            加载("https://sourceforge.net/projects/nitrogen-project/?source=directory")
          end
          if v==3 then
            加载("https://sudamod.download/z2_plus")
          end
          if v==4 then
            加载("https://downloads.aospextended.com/")
          end
          if v==5 then
            加载("https://sourceforge.net/projects/resurrectionremix/files/capricorn/")
          end
          if v==6 then
            加载("https://download.lineageos.org/")
          end
          if v==7 then
            加载("https://download.mokeedev.com/")
          end
          if v==8 then
            加载("http://www.7to.cn/zhuanti/2018/Flyme5_17/index.html")
          end
          if v==9 then
            加载("https://www.flyme.cn/firmware.html")
          end
          if v==10 then
            加载("https://download.pixelexperience.org")
          end
          if v==11 then
            加载("https://www.miui.com/getrom.php?m=yes&app=true")
          end
          if v==12 then
            加载("http://hk.miui.com/download.html")
          end
          if v==13 then
            加载("https://miui.su/download")
          end
          if v==15 then
            加载("https://miuipolska.pl/download/")
          end
          if v==16 then
            加载("http://www.miui.it/download-miui/")
          end
          if v==17 then
            加载("http://en.miui.com/download.html")
          end
          if v==18 then
            加载("http://www.miui.com/thread-12949460-1-1.html")
          end
          if v==19 then
            加载("https://sourceforge.net/projects/sereinos/files/")
          end
          if v==20 then
            加载("https://sourceforge.net/projects/superioros/files/")
          end
          if v==21 then
            加载("https://sourceforge.net/projects/havoc-os/files/")
          end
          if v==22 then
            加载("https://sourceforge.net/projects/illusionproject/files/")
          end
          if v==23 then
            加载("https://sourceforge.net/projects/dotos-2-x/files/?source=navbar")
            end if v==24 then
            加载("https://sourceforge.net/projects/cosmic-os/files/")
          end
          if v==25 then
            加载("https://slimroms.org/#/download")
          end
          if v==26 then
            加载("http://thexperienceproject.com/?reqp=1&reqr=")
          end
          if v==27 then
            加载("https://sourceforge.net/projects/teamdarkness/files/DarkNess-reDefined/")
          end
          if v==28 then
            加载("http://dwnld.aicp-rom.com/")
          end
          if v==29 then
            加载("https://download.mokeedev.com/")
          end
          if v==30 then
            加载("https://sudamod.download/")
          end
          if v==31 then
            加载("https://sourceforge.net/projects/resurrectionremix/files/")
          end
          if v==32 then
            加载("https://m.weibo.cn/u/5272025033?uid=5272025033&luicode=10000011&lfid=100103type%3D1%26q%3D%E6%9E%81%E5%85%89%20ROM%26t%3D0")
          end
         else
          运行代码(runfunc(v.Tag.srct.Text))
        end
        task(20,function()
          --views.setBackgroundDrawable(oldBackground)
          --  views.setBackgroundColor(Color.parseColor("#00ffffff"))
        end)
      end)
    end
  })
  list3.setOnItemLongClickListener(AdapterView.OnItemLongClickListener{
    onItemLongClick=function(parent, v, pos,id)
      import "android.content.Context"
      --导入包
      vibrator = activity.getSystemService(Context.VIBRATOR_SERVICE)
      vibrator.vibrate( long{0,40} ,-1)
      --{等待时间,振动时间,等待时间,振动时间,…}
      --{0,1000,500,1000,500,1000}
      --别忘了申明权限
      --加一个判断，我懒得写那两个的收藏
      if 返回数据=="在线工具" then
       elseif 返回数据=="ROM仓库" then
       else
        qwe=2
        --事件
        --print(v.Tag.srct.Text)
        --[[普通对话框
      AlertDialog.Builder(this)
      .setTitle("提示")
      .setMessage("确定要将此功能添加到收藏中吗？")
      .setPositiveButton("确定",{onClick=function()
          if not getData("功能收藏",v.Tag.srct.Text) then
            putData("功能收藏",v.Tag.srct.Text,v.Tag.srct.Text)
            --    showDataDialog2("功能收藏","记事本")
            print("已收藏")
            activity.result{"变更"}
            --控件可视
            --list.setVisibility(View.VISIBLE)
           else
            print("该功能已存在")
          end
        end})
      --.setNeutralButton("中立",nil)
      .setNegativeButton("取消",nil)
      .show()]]
        pop=PopupMenu(activity,v.Tag.srct)
        menu=pop.Menu
        menu.add("收藏").onMenuItemClick=function(a)
          if not getData("功能收藏",v.Tag.srct.Text) then
            putData("功能收藏",v.Tag.srct.Text,v.Tag.srct.Text)
            --    showDataDialog2("功能收藏","记事本")
            print("已收藏")
            activity.result{"变更"}
            --控件可视
            --list.setVisibility(View.VISIBLE)
           else
            print("该功能已存在")
          end
        end
        menu.add("发送至桌面").onMenuItemClick=function(a)
          createShortcut(v.Tag.srct.Text)
        end
        --[=[ menu.add("查看源码").onMenuItemClick=function(a)
        内容=runfunc(v.Tag.srct.Text)
        if (内容:find"activity.newActivity") then
          --内容=内容:match([[activity.newActivity(.-)]])
       -- 内容=内容.."iop"
          local 内容 = string.gsub(内容,"activity.newActivity('","")
         -- local 内容 = string.gsub(内容,[[')]],"")
      --   内容=内容:match([[(.-)')]])
          activity.newActivity('ide',{内容})
         else
          activity.newActivity('ide',{内容})
        end
      end]=]
        pop.show()--显示@音六站长～
      end
      views=(v.Tag.按钮)--模拟点击

      import "android.graphics.Color"
      --local oldBackground=views.getBackground()
      --  views.setBackgroundColor(Color.parseColor("#30000000"));
      task(20,function()
        --views.setBackgroundDrawable(oldBackground)
        -- views.setBackgroundColor(Color.parseColor("#00ffffff"))
      end)
    end
  })
  加载列表y(itemc)
end

--一个小list模板已搭建好了，下面开始匹配数据

--创建一个空的列表为datas(列表就是可以存放多个数据的意思)
datas={}


function 加载列表y(布局)
  yuxuan_adpqy=LuaAdapter(activity,datas,布局)
  yuxuan_adpqy.clear()--清空适配器
  function 加载列表()
    --循环添加匹配有数据的列表到
    --nj只是一个变量，你可以用其他变量代替
    --在lua中#用来测长度，所以#aw,因为aw里面有3个数据，所以#aw=3
    --就相当于  for  1,3   do
    for nj=1,#aw3 do
      --给空的datas添加所有的数据
      --格式为  table.insert(空列表名称,{id=数据列表[nj]})
      table.insert(datas,{srct=aw3[nj],srcf=aic[nj],srcb=mmp[nj],按钮={Background=波纹2(0xFF7F7F7F)}})
    end
    --
    --创建适配器，将datas里面的数据匹配给itemc小项目
    yuxuan_adpqy=LuaAdapter(activity,datas,布局)

    --将小项目匹配给大list
    list3.Adapter=yuxuan_adpqy
  end
  function 加载列表整合(name,标题)
    -- aw3.add{srct=标题,按钮2={BackgroundDrawable=drawable}}--添加一行
    for k,v in ipairs(name) do --遍历
      aw3.add{srct=v,按钮={Background=波纹2(0xFF7F7F7F)}}--添加一行
    end
  end
  --创建了三个有数据的列表
  aic={}
  mmp={"导出为xml","导出导入 添加 删改","导出为xml","当前为"}
  --控件不可视
  --控件ID.setVisibility(View.INVISIBLE)
  if 返回数据=="日常应用" then
    aw3=日常应用
    加载列表()
   elseif 返回数据=="极客应用" then
    aw3=极客应用
    加载列表()
   elseif 返回数据=="图片应用" then
    aw3=图片应用
    加载列表()
   elseif 返回数据=="有趣应用" then
    aw3=有趣应用
    加载列表()
   elseif 返回数据=="第三方应用" then
    aw3=第三方应用
    加载列表()
    elseif 返回数据=="计算应用" then
    aw3=计算应用
    加载列表()
   elseif 返回数据=="其他应用" then
    aw3=其他应用
    加载列表()
   elseif 返回数据=="ROM仓库" then
    aw3=ROM
    加载列表()
   elseif 返回数据=="在线工具" then
    aw3=在线工具
    加载列表()
   elseif 返回数据=="全部应用" then
    -- aw3={}
    aw3=LuaAdapter(activity,布局)--创建适配器
    aw3.clear()--清空适配器
    加载列表整合(日常应用,"日常应用")
    加载列表整合(极客应用,"极客应用")
    加载列表整合(有趣应用,"有趣应用")
    加载列表整合(第三方应用,"第三方应用")
    加载列表整合(其他应用,"其他应用")
    加载列表整合(图片应用,"图片应用")
    --将小项目匹配给大list
    list3.Adapter=aw3
    --加载列表()
  end
end

function onResult(name,...)
  返回参数=...
  if 返回参数=="变更" then
    activity.result{"变更"}
  end
end
if 返回数据=="在线工具" then
  --控件不可视
  menu.setVisibility(View.INVISIBLE)
 elseif 返回数据=="ROM仓库" then
  --控件不可视
  menu.setVisibility(View.INVISIBLE)
end
--[[L=1
list3.setOnScrollListener{
  onScrollStateChanged=function(l,s)
if tonumber(s)<tonumber(L) then
  print("已收藏")
  end
if tonumber(s)==tonumber(L) then
  print("已收藏2")
  end
L=s
  end}]]
--[[function qwe2()
  task(1,function()
    
   qwe2()
   end)
  end]]
设置普通点击事件()
bc.onClick=function()
  for k,v in ipairs(待操作列表) do --遍历
    --createShortcut(v)          
    if not getData("功能收藏",v) then
      putData("功能收藏",v,v)
      --    showDataDialog2("功能收藏","记事本")
      activity.result{"变更"}
      --控件可视
      --list.setVisibility(View.VISIBLE)
     else
      print("该功能已存在")
    end
  end
  if #待操作列表==0 then
   else
    print("已收藏")
  end
end
function onKeyDown(code,event)
  if string.find(tostring(event),"KEYCODE_BACK") ~= nil then
    if 状态=="打开" then
      activity.finish()
     else
      状态="打开"
      设置普通点击事件()
    end
    return true
  end
end
end