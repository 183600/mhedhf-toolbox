--function 查看(内容,标题,ID)
内容=返回数据[1]
标题=返回数据[2]
ID=返回数据[3]
--print(ID)
uuuu=
{
  LinearLayout;--线性布局
  Orientation='vertical';--布局方向
  layout_width='fill';--布局宽度
  layout_height='fill';--布局高度
  id='记事本内容查看背景LinearLayout';
  background=背景3,
          {
      LinearLayout;--线性布局
      id='标题栏承载器';
      layout_width='fill';--布局宽度
      Orientation='vertical';--布局方向
    };
  {
    TextView,
    layout_width="fill",
    id="字数显示",
    textColor=文字123,
    -- hint="短链接",
    backgroundColor=0,
    gravity="right|center",
    -- layout_height="fill",
    -- textSize="16dp",
    --padding="16dp",
    --textColor=文字;
    -- hintTextColor=文字123;
    padding='10dp';
    paddingBottom='0dp';
    Typeface=字体("Product2");
    -- id="resulURL",
    text="共"..tostring(#内容).."字";
    textIsSelectable=true,
  },
  {
    ScrollView,
    layout_width="fill",
    layout_height="wrap",
    FillViewport=true,
    OverScrollMode=1,
    {
      LinearLayout,
      orientation="vertical",
      --padding="18dp",
      layout_width="fill",
      {
        EditText,
        layout_width="fill",
        textColor=文字,
        -- hint="短链接",
        backgroundColor=0,
        gravity="top",
        layout_height="fill",
        textSize="16dp",
        padding="16dp",
        textColor=文字;
        hintTextColor=文字123;
        -- paddingTop='0dp';
        Typeface=字体("Product2");
        id="resulURL",
        text=内容;
        textIsSelectable=true,
      },
    },
  };
}
st=(loadlayout(uuuu))
标题栏承载器.addView(loadlayout(获取标题栏("标题",记事本内容查看背景LinearLayout,返回数据,true)))--添加控件
添加页面到主页(st)--添加控件
--分类查看工具背景外=分类查看工具背景外
添加按钮(Sideslip右,menu左,"menu3","png/qwe.png")
resulURL.addTextChangedListener{
  onTextChanged=function(s)
    字数显示.text="共"..tostring(#resulURL.text).."字"
    if (resulURL.text)==(内容) then
      --控件不可视
      menu1.setVisibility(View.INVISIBLE)
     else
      --控件可视
      menu1.setVisibility(View.VISIBLE)
    end
  end}
function 保存()
  name="Collection"
  local data=getAllData(name)
  local keys=listKeys(data)
  local values=listValues(data)
  removeData(name,keys[ID])
  putData(name,resulURL.text,标题.text)--32552732
  activity.result{"变更"}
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


menu.onClick=function()
  pop=PopupMenu(activity,menu5)
  menu=pop.Menu
  menu.add("分享").onMenuItemClick=function(a)
    保存()
    import "android.content.*"
    text=values[id]..keys[id]
    intent=Intent(Intent.ACTION_SEND);
    intent.setType("text/plain");
    intent.putExtra(Intent.EXTRA_SUBJECT, "分享");
    intent.putExtra(Intent.EXTRA_TEXT, text);
    intent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
    activity.startActivity(Intent.createChooser(intent,"分享到:"));
  end
  menu.add("导出").onMenuItemClick=function(a)
    保存()
    写入文件(backup..values[id]..".txt",keys[id])
    print("已导出")
  end
  menu.add("导出为html页面").onMenuItemClick=function(a)
    保存()
    写入文件(backup..values[id]..".html","<title>"..values[id].."</title>\n <style>a{COLOR: #000000; TEXT-DECORATION: none}</style>\n"..keys[id].."<br>\n ")
    print("已导出")
  end
  menu.add("复制").onMenuItemClick=function(a)
    保存()
    --先导入包
    import "android.content.*"
    activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(keys[id])
    print("已复制")
  end
  pop.show()--显示@音六站长～
end
menu3.onClick=function()
  name="Collection"
  local data=getAllData(name)
  local keys=listKeys(data)
  local values=listValues(data)
  
 removeData(name,keys[ID])
  putData(name,resulURL.text,标题.text)--32552732
 activity.result{"变更"}
  print("已保存")
end
