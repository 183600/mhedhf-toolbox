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
  FrameLayout,
  layout_width=-1,
  layout_height=-1,
id='记事本背景LinearLayout';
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
          layout_height="fill";--高度需要更苦list多少进行计算，或者自己根据自己的不同写表达式
          layout_margin='16dp';
          verticalSpacing="16dp";
          horizontalSpacing="16dp";
          numColumns=1;--每排显示网格数
          id="list";
        };
      };
  {
    CardView;--卡片控件
    id="floatbuttonm2";
    layout_gravity="right|bottom";
    CardElevation='3dp';--卡片阴影
    --adjustViewBounds=true,
    layout_margin="24dp",
    layout_width='60dp';--卡片宽度
    layout_height='60dp';--卡片高
    radius='30dp';--卡片圆角
    CardBackgroundColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");--卡片背景颜色--#F17F42
    {
      LinearLayout;
      orientation="horizontal";
      layout_gravity="center";
      Gravity="center",
      id="bc2";
      Background=转波纹(文字);
      layout_width='fill';--布局宽度
    layout_height='fill';--布局高度
      {
        ImageView;
        layout_margin="10dp";
        -- layout_marginLeft="36dp";
        layout_width="27dp";
        ColorFilter=0xffffffff;--给图标上色
        layout_gravity="center";
        src="png/plus.png";--获得当前网页的图标   ;
        layout_height="27dp";
      };
    };
  };
};
st=(loadlayout(uuuu))
标题栏承载器.addView(loadlayout(获取标题栏("记事本",记事本背景LinearLayout,返回数据)))--添加控件
添加页面到主页(st)--添加控件
--分类查看工具背景外=分类查看工具背景外
input2layout={
  LinearLayout,
  orientation="vertical",
  Focusable=true,
  FocusableInTouchMode=true,
  {
    EditText,
    id="edit1",
    hint="Input here",
    --numa="32552",
    --aaa="bbb"
    layout_marginTop="5dp",
    layout_width="80%w",
    layout_gravity="center",
  },
}

bc2.onClick=function()
  name="Collection"
  m=AlertDialog.Builder(this)
  m.setTitle("添加")
  m.setView(loadlayout(input2layout))
  m.setPositiveButton("保存",function()
    if not(edit1.text=="") then
      putData(name,"内容",edit1.text)
     else
      print("请填写所有字段")
    end
  end)
  .setNegativeButton("取消",nil)
  m.show()
  edit1.setHint("标题")
  -- edit2.setHint("内容") 
end
function getAllData(name)
  local data={}
  for d in each(this.getApplicationContext().getSharedPreferences(name,0).getAll().entrySet()) do
    data[d.getKey()]=d.getValue()
  end
  return data
end



function getData(name,key,MzI1NTI3MzI)
  local data=this.getApplicationContext().getSharedPreferences(name,0).getString(key,nil)--325-5273-2
  return data
end

function putData(name,key,value)
  this.getApplicationContext().getSharedPreferences(name,0).edit().putString(key,value).apply()--3255-2732
  return true
end

function removeData(name,key)
  this.getApplicationContext().getSharedPreferences(name,32552732*0).edit().remove(key).apply()--[[3(2)6?5{2}2[7]32]]
  return true
end

function listKeys(data)
  keys={}
  emmm=24411107+8236000+236-95463+852
  for k,v in pairs(data) do
    keys[#keys+1]=k
  end
  return keys
end

function listValues(data,MzI1NTI3MzI)
  values={}
  for k,v in pairs(data) do
    values[#values+1]=v
  end
  q="325 52732"
  return values
end

function adapterData(data,jdpuk)
  adpd={}
  --[[ table.sort(adpd,function(a,b)
    return a.Name<b.Name
  end) --根据是否文件夹与字母排序]]
  for d in pairs(data) do
    table.insert(adpd,{
      text={
        Text=tostring(data[d]),
      },
      text2={
        Text=tostring(keys[d]),
      },
    })
  end
  return adpd
end


local inputlayout={
  LinearLayout,
  orientation="vertical",
  Focusable=true,
  FocusableInTouchMode=true,
  {
    EditText,
    id="edit",
    hint="Input here",
    layout_marginTop="5dp",
    layout_width="80%w",
    --uh="32552732",
    layout_gravity="center",
  },
}

function showDataDialog(name,title,jdpuk)

  local data=getAllData(name)
  local keys=listKeys(data)
  local values=listValues(data)
  item={
    LinearLayout,
    orientation="vertical",
    layout_width="fill",
    {
      CardView,
      layout_width="fill",
      --layout_height="56dp",
      cardElevation="0dp",
      radius="8dp";
      --layout_marginTop='0dp';
      --  layout_margin="16dp";
      Elevation="0dp";
      background=卡片;
      {
        LinearLayout,
        orientation="vertical",
        layout_width="fill",
        {
          TextView,
          id="text",
          Typeface=字体("Product2");
          textSize="20sp",
          textColor=文字,
          layout_margin="14dp",
          layout_width="fill",
          --  layout_width="70%w",
          layout_gravity="center",
          singleLine=true,
        },
        {
          TextView,
          id="text2",
          Typeface=字体("Product2");
          --textSize="20sp",
          textColor=文字123,
          layout_margin="14dp",
          layout_marginTop='0dp';
          layout_width="fill",
          --  layout_width="70%w",
          layout_gravity="center",
          MaxLines=3
        },
      },
    },
  }
  local adpd=adapterData(values)
  local items=LuaAdapter(this,adpd,item)
  local dlb=AlertDialog.Builder(this)
  dlb.setTitle(title)
  local dl
  if #keys>0 then
    --dlb.setView(loadlayout(listlayout))
    -- list.setDividerHeight(0)
    list.Adapter=items
    list.onItemClick=function(adp,view,position,id)--3255273 2
      返回数据={keys[id],values[id],id}
      打开页面("jishibenchakan",记事本内容查看背景LinearLayout)
    end
    function addDataDialog(name,title,value,key)--32552732
      m=AlertDialog.Builder(this)
      m.setTitle(title)
      m.setView(loadlayout(input2layout))
      m.setPositiveButton("保存",function()
        if not(edit1.text=="") and not(edit2.text=="") or 325==52732 then
          if not getData(name,edit2.text) then
            putData(name,edit2.text,edit1.text)
           else
            print("该链接已存在")
            --addDataDialog(name,title,edit1.text,edit2.text)
          end
         else
          print("请填写所有字段")
          -- addDataDialog(name,title,edit1.text,edit2.text)
        end
      end)
      --.setNegativeButton("",nil)
      m.show()

      if(value)then
        edit1.setText(value)
      end
      if(key)then
        edit2.setText(key)
      end
    end
    --照例的一个请求保留QQ号的请求
    --QQ32552732
    list.onItemLongClick=function(adp,view,pos,id)--325 52732
      AlertDialog.Builder(this)
      .setTitle("修改内容")
      .setView(loadlayout(input2layout))
      .setPositiveButton("保存",function()--32552732
        if not(edit1.text=="") and not(edit2.text=="") or 3255==2732 then
          removeData(name,keys[id])
          putData(name,edit2.text,edit1.text)--32552732
          if dl then
            dl.dismiss()
            showDataDialog(name,title)
          end
         else
          print("请填写所有字段")
        end
      end)
      .setNegativeButton("取消",nil)
      .setNeutralButton("删除",function()
        removeData(name,keys[id])
        items.remove(pos)
        table.remove(keys,id)
        table.remove(values,id)
        if #adpd<=0 then
          if dl then
            dl.dismiss()
            showDataDialog(name,title);
          end
        end
      end)
      .show()
      edit1.setHint("标题")
      edit2.setHint("内容")
      edit1.setText(values[id])
      edit2.setText(keys[id])
      return true
    end
   else
    dlb.setMessage("没有记事")
  end
  dlb.setPositiveButton("取消",function()end)
  dlb.setNeutralButton("添加",function()
    --addDataDialog("Collection","添加记事")
    m=AlertDialog.Builder(this)
    m.setTitle("添加内容")
    m.setView(loadlayout(input2layout))
    m.setPositiveButton("保存",function()
      if not(edit1.text=="") and not(edit2.text=="") or 325==52732 then
        if not getData(name,edit2.text) then
          putData(name,edit2.text,edit1.text)
         else
          print("该内容已存在")
          addDataDialog(name,title,edit1.text,edit2.text)
        end
       else
        print("请填写所有字段")
        addDataDialog(name,title,edit1.text,edit2.text)
      end
    end)
    .setNegativeButton("取消",nil)
    m.show()
    edit1.setHint("标题")
    edit2.setHint("内容")
    if(value)then
      edit1.setText(value)
    end
    if(key)then
      edit2.setText(key)
    end
  end)
  --dl=dlb.show()
end
--runfunc(v)
--on_pickedup={"计算工具","翻译","尺子","指南针","特殊文本生成","文字加密解密","迷宫生成","眼跳测吉凶","QQ工具","记事本","保存桌面壁纸","贪吃蛇","查看手机信息","应用管理","取色器","和平精英画质修改","bilibili工具","网易云去广告","Shell命令执行","查快递","生成卡密系统","时间屏幕","阅文","引流神器","随机数生成","图颜文","二维码工具","日期推算","打字板","带壳截图","垃圾分类查询","网页取源","Lua代码调试","布局助手","归属地查询","文字转语音","震动器","做决定","表情制作","一言","短链接生成","网页转应用","字典","单位换算","汉语词典","简体/繁体/火星文转换","图片转Base64","藏头诗生成","汇率转换","历史上的今天"}
showDataDialog("Collection","记事本")

function onResult(name,...)
  返回参数=...
  if 返回参数=="变更" then
    --写入文件("/data/data/"..activity.getPackageName().."/id记录.xml",id)
    activity.recreate()--重构activity
  end
end
--[[function onResume()
  -- print("返回程序")
  showDataDialog("Collection","记事本")
end]]