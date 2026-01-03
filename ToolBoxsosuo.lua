require "import"
import "android.widget.*"
import "android.view.*"
--import "mods.tabfunc"
activity.setTheme(android.R.style.Theme_DeviceDefault_Light)
activity.ActionBar.hide()
function 搜索列表(name,name2)
--[[字符串转大写
内容大写=string.upper(text.Text)
--字符串转小写
内容小写=string.lower(text.Text)
  for k,v in ipairs(name) do --遍历
    if v:find(tostring(内容大写))then--如果表的一项的内容包含(find)就怎么怎么样  
      adp.add{wz=v}--添加一行
    end
  end
for k,v in ipairs(name) do --遍历
    if v:find(tostring(内容小写))then--如果表的一项的内容包含(find)就怎么怎么样
      adp.add{wz=v}--添加一行
    end
  end]]
for k,v in ipairs(name) do --遍历
    if v:find(tostring(text.Text))then--如果表的一项的内容包含(find)就怎么怎么样
      adp.add{wz="("..tostring(name2)..") "..v,wz2=v}--添加一行
    end
  end
end
--defer
import "java.io.File"
function 写入文件(路径,内容)
  f=File(tostring(File(tostring(路径)).getParentFile())).mkdirs()
  io.open(tostring(路径),"w"):write(tostring(内容)):close()
end
function 文件是否存在(id)
  return File(id).exists()
end
if 文件是否存在("/data/data/"..activity.getPackageName().."/夜间模式.xml")==false then
  写入文件("/data/data/"..activity.getPackageName().."/夜间模式.xml","关闭")--#c7ffffff
 else
end
夜间模式=io.open("/data/data/"..activity.getPackageName().."/夜间模式.xml"):read("*a")
if 夜间模式=="打开" then
  背景=0xFF191919
  背景2="#FF191919"
  卡片="#FF212121"
  底栏="#FF191919"
  文字=0xFFffffff
  顶栏部件=0xFFffffff
  强调色=文字
  顶栏顶栏="#FF191919"
  文字123=0xFFffffff
 else
  背景=0xFFFAFAFA
  卡片="#FFF0F0F0"
  背景2="#FFFAFAFA"
  底栏="#FFffffff"
  文字=0xff2c2c2c
  文字123=0x8e000000
  强调色=0xff424242
  顶栏部件=io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")
  顶栏顶栏=io.open("/data/data/"..activity.getPackageName().."/顶栏颜色储存.xml"):read("*a")
end
import "android.graphics.drawable.ColorDrawable"
function activity背景颜色(color)
  _window = activity.getWindow();
  _window.setBackgroundDrawable(ColorDrawable(color));
  _wlp = _window.getAttributes();
  _wlp.gravity = Gravity.BOTTOM;
  _wlp.width = WindowManager.LayoutParams.MATCH_PARENT;
  _wlp.height = WindowManager.LayoutParams.MATCH_PARENT;--WRAP_CONTENT
  _window.setAttributes(_wlp);
end
--该函数需设置布局后使用

--调用例子
activity背景颜色(背景)
function 波纹(id,颜色)
  import "android.content.res.ColorStateList"local attrsArray = {android.R.attr.selectableItemBackgroundBorderless}
  local typedArray =activity.obtainStyledAttributes(attrsArray)
  ripple=typedArray.getResourceId(0,0)
  Pretend=activity.Resources.getDrawable(ripple)
  Pretend.setColor(ColorStateList(int[0].class{int{}},int{颜色}))
  id.setBackground(Pretend.setColor(ColorStateList(int[0].class{int{}},int{颜色})))
end
w=activity.width
h=activity.height
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
import "mods.tabfunc"--存储功能
sosuo=
{
  LinearLayout;--线性布局
  Orientation='vertical';--布局方向
  layout_width='fill';--布局宽度
  layout_height='fill';--布局高度
        {
      FrameLayout,
      layout_width=-1,
      layout_height=状态栏高度;
      {
        TextView;
        layout_height=状态栏高度;
        layout_width="-1";
        background=状态栏颜色;
        -- text="ASD ToolBox";
      };
      {
        TextView;
        layout_height=状态栏高度;
        layout_width="-1";
        background=状态栏遮罩色;
      };
    };
  {
    LinearLayout;
    id='mToolbar';
    layout_width='fill';--布局宽度
    layout_height="56dp";
    orientation="vertical";
    {
      LinearLayout;
      layout_width="fill";
      orientation="horizontal";
      layout_height="56dp";
      -- elevation="3dp";       
      background="#00000000";
      {
        LinearLayout;
        gravity="center";
        layout_width="56dp";
        layout_height="56dp";
        id="Sideslip";
        {
          ImageView;
          layout_height="28dp";
          src="png/__ic_fltbtn.png";
          colorFilter=0xFFffffff;
          id="Sideslip1";
          layout_width="25dp";
        };
      };
      {
        LinearLayout;
        layout_height="fill";
        layout_weight="1";
        orientation="horizontal";
        {
          EditText;--编辑框控件
          text="";
          textColor=io.open("/data/data/"..activity.getPackageName().."/顶栏标题颜色储存.xml"):read("*a");
          hintTextColor=文字123;
          Hint='搜索功能...';--设置编辑框为空时的提示文字
          --  textColor=0xFF33A7AA;
          layout_weight="1";
          singleLine=true;--设置单行输入
          layout_gravity="center";
          textSize="18sp";
          background="#00000000";
          Typeface=字体("Product");
          id="text";
        };
      };

      {
        LinearLayout;
        gravity="center";
        layout_width="0dp";
        layout_height="0dp";
        id="menu2";
      };

    };

    {
      LinearLayout;
      elevation="6dp";
      layout_height="0dp";
      layout_width="36%w";
      layout_gravity="center";
      layout_marginTop="-0dp";
      {
        LinearLayout;
        id="huat";
        layout_height="0%h";
        layout_width="18%w";
        background="#FF018577";
      };

    };
    {
      Button;
      layout_width="fill";
      layout_marginTop="0%w";
      layout_height="0";
      layout_gravity="center_horizontal";
      backgroundColor="#FFDCDCDC";
      style="?android:attr/borderlessButtonStyle";
    };
  };
  {--滚动布局下必须有线性竖直布局
    LinearLayout,
    orientation="vertical",
    layout_width="fill",
    layout_height="fill",
    background=背景2,
    --id="swipeRefreshLayout";
    {
      CardView;--卡片控件
      layout_width="fill";
      elevation="4dp";
      radius="0dp";--4dp
      id="vngggggg";
      --Background="#fffefefe";
      layout_margin="0dp";--10dp  
      layout_gravity="center";
      background=背景2,
      layout_height="fill";

      {--添加一个list布局，这个时候list是空的，还没有匹配数据
        --仅仅是在屏幕布局内开辟一块大空间作为list布局
        GridView;--网格视图
        fastScrollEnabled=true;
        layout_width="fill";
        numColumns=2;--每排显示网格数
        layout_height="fill";--高度需要更苦list多少进行计算，或者自己根据自己的不同写表达式
        --这里是分割线的意思
        background=背景2,
        -- dividerHeight="0";
        id="list";
        layout_margin='16dp';
        verticalSpacing="16dp";
        horizontalSpacing="16dp";
        --background="#ff4285f4",
      };
    };
  };
};
activity.setContentView(loadlayout(sosuo))
item=
{
  CardView;
  Elevation='0';
  layout_width='fill';
  layout_height='48dp';
  radius='6dp';
  CardBackgroundColor=卡片;
        {
      TextView,
      id="wz2",
      textColor=文字;
      textSize="0sp",
      Typeface=字体("Product2");
      --layout_margin="10dp",
      --layout_width="fill",
      -- layout_width="304dp",
      --textIsSelectable=true,
      -- layout_marginLeft="3dp";
      layout_gravity="center",
    },

  {
    LinearLayout,
    orientation="horizontal",
    layout_width="fill",
    layout_height='fill';
    id='按钮';
    --  style="?android:attr/buttonBarButtonStyle";
    --  backgroundResource=ripple,
    gravity="center",  
      {
      TextView,
      id="wz",
      textColor=文字;
      textSize="14sp",
      Typeface=字体("Product2");
      --layout_margin="10dp",
      --layout_width="fill",
      -- layout_width="304dp",
      --textIsSelectable=true,
      -- layout_marginLeft="3dp";
      layout_gravity="center",
    },

  },
}

--程序启动事件
import "java.awt.event.*"
text.addTextChangedListener{
  onTextChanged=function(s)
    if not(text.text=="") then
      adp=LuaAdapter(activity,item)--创建适配器
      adp.clear()--清空适配器
      搜索列表(日常应用,"日常应用")
      搜索列表(极客应用,"极客应用")
      搜索列表(第三方应用,"第三方应用")
      搜索列表(有趣应用,"有趣应用")
      搜索列表(图片应用,"图片应用")
      搜索列表(图片应用,"计算应用")
      搜索列表(其他应用,"其他应用")
      list.setAdapter(adp)--设置适配器
    end

  end
}

Sideslip.onClick=function(v)
  activity.finish()
  --相当于FusionAPP的退出页面与退出程序
end
波纹(Sideslip,0xFF7F7F7F)
--波纹(find,0xFF7F7F7F)

--天生自带混淆的代码~
function 写入文件(路径,内容)
  f=File(tostring(File(tostring(路径)).getParentFile())).mkdirs()
  io.open(tostring(路径),"w"):write(tostring(内容)):close()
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
  for d in pairs(data) do
    table.insert(adpd,{
      text={
        Text=tostring(data[d]),
      },
    })
  end
  return adpd
end

local listlayout={
  LinearLayout,
  orientation="1",
  layout_width="fill",
  layout_height="wrap_content",
  {
    ListView,
    id="list",
    layout_marginTop="10dp",
    --items={"3","2","5","5","2","7","3","2"},
    layout_width="fill",
    layout_height="wrap_content",
  }
}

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

local input2layout={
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
  {
    EditText,
    id="edit2",
    --ccc="ddd",
    --numb="732",
    --eee="fff",
    hint="Input here",
    layout_margiTop="5dp",
    layout_width="80%w",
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
      TextView,
      id="text",
      Typeface=字体("Product2");
      textSize="16sp",
      layout_margin="10dp",
      layout_width="fill",
      layout_width="70%w",
      layout_gravity="center",
    },
  }

  local adpd=adapterData(values)
  local items=LuaAdapter(this,adpd,item)

  local dlb=AlertDialog.Builder(this)
  dlb.setTitle(title)
  local dl
  if #keys>0 then
    dlb.setView(loadlayout(listlayout))
    list.setDividerHeight(0)
    list.Adapter=items
    list.onItemClick=function(adp,view,position,id)--3255273 2
      AlertDialog.Builder(this)
      .setTitle(values[id])
      .setMessage(keys[id])
      .setPositiveButton("确定",function()
      end)
      .setNeutralButton("操作",function()
        items={"分享记事","导出记事","导出记事为网页","复制内容","字数统计"}
        AlertDialog.Builder(this)
        .setTitle("")
        .setNegativeButton("",nil)
        .setItems(items,{onClick=function(l,v)
            if v==0 then
              import "android.content.*"

              text=values[id]..keys[id]
              intent=Intent(Intent.ACTION_SEND);
              intent.setType("text/plain");
              intent.putExtra(Intent.EXTRA_SUBJECT, "分享");
              intent.putExtra(Intent.EXTRA_TEXT, text);
              intent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
              activity.startActivity(Intent.createChooser(intent,"分享到:"));
            end
            if v==1 then
              写入文件(backup..values[id]..".xml",keys[id])
              print("已保存")
            end
            if v==2 then
              写入文件(backup..values[id]..".html","<title>"..values[id].."</title>\n <style>a{COLOR: #000000; TEXT-DECORATION: none}</style>\n"..keys[id].."<br>\n ")
              print("已保存")
            end
            if v==3 then
              --先导入包
              import "android.content.*"
              activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(keys[id])
              print("已复制")
            end
            if v==4 then
              AlertDialog.Builder(this)
              .setTitle("字数统计")
              .setMessage("共"..#keys[id].."字")
              .setPositiveButton("确定",function()
              end)
              .show()
            end
          end})
        .show()
      end)
      .setNegativeButton("",nil)
      .show()
      if dl then
        dl.dismiss()
      end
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
      edit1.setHint("标题")
      edit2.setHint("链接")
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
          print("该链接已存在")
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
  dl=dlb.show()
end
list.setOnItemLongClickListener(AdapterView.OnItemLongClickListener{
  onItemLongClick=function(parent, v, pos,id)
    pop=PopupMenu(activity,v.Tag.wz)
      menu=pop.Menu
      menu.add("收藏").onMenuItemClick=function(a)
if not getData("功能收藏",v.Tag.wz2.Text) then
            putData("功能收藏",v.Tag.wz2.Text,v.Tag.wz2.Text)
            --    showDataDialog2("功能收藏","记事本")
            print("已收藏")
            activity.result{"变更"}
            --控件可视
            --list.setVisibility(View.VISIBLE)
           else
            print("该功能已存在")
          end
      end
   --[[ menu.add("发送至桌面").onMenuItemClick=function(a)
createShortcut(v.Tag.wz2.Text)
      end]]
      pop.show()--显示@音六站长～
  end
})


function 引流神器()
  --列表对话框（列表项目名称自定义）
  items={}--定义一个布局为l列表单个项目布局，名字为itemc
  --给空的items添加所有的数据
  --格式为  table.insert(空列表名称,"列表名称")
  table.insert(items,"王者荣耀引流")
  table.insert(items,"领QB引流")
  table.insert(items,"QQ红包引流")
  table.insert(items,"自定义")


  AlertDialog.Builder(this)
  .setTitle("引流神器 V1.0.0")--设置标题
  --给列表对话框设置点击事件
  .setItems(items,{onClick=function(l,v)
      --注：与创建有数据的列表项目名称必须一样
      if items[v+1]=="王者荣耀引流" then
        InputLayout={
          LinearLayout;
          orientation="vertical";
          Focusable=true,
          FocusableInTouchMode=true,
          {
            TextView;
            id="Prompt",
            textSize="15sp",
            layout_marginTop="10dp";
            layout_marginLeft="3dp",
            layout_width="80%w";
            layout_gravity="center",
            text="输入要跳转的链接地址:";
          };
          {
            EditText;
            hint="输入";
            layout_marginTop="5dp";
            layout_width="80%w";
            layout_gravity="center",
            id="edit";
          };
        };
        AlertDialog.Builder(this)
        .setTitle("请输入跳转链接")
        .setView(loadlayout(InputLayout))
        .setPositiveButton("确定", function()
          import "android.util.Base64"
          import "android.net.Uri"
          import "android.content.Intent"
          function base64(text)
            local base64Text=Base64.encodeToString(String(text).getBytes(),Base64.DEFAULT)
            return base64Text
          end
          function qqShare(分享ID,跳转链接,预览图链接,图片链接,标题,描述)
            local shareId=分享ID
            local jumpUrl=base64(跳转链接)
            local previewImgUrl=base64(预览图链接)
            local imgUrl=base64(图片链接)
            local title=base64(标题)
            local description=base64(描述)
            local mqqapi="mqqapi://share/to_fri?file_type=news&src_type=web&version=1&share_id="..shareId.."&url="..jumpUrl.."&previewimageUrl="..previewImgUrl.."&image_url="..imgUrl.."&title="..title.."&description="..description.."&callback_type=scheme&thirdAppDsplayName=UVE&app_name=UVE&cflag=0&shareType=0"
            activity.startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(mqqapi)))
          end

          local 分享ID=1104466820
          local 跳转链接=edit.text
          local 预览图链接="https://ws1.sinaimg.cn/large/006N1muNly1g1izhzc4cqj3068068abf.jpg"
          local 图片链接="https://ws1.sinaimg.cn/large/006N1muNly1g1izhzc4cqj3068068abf.jpg "
          local 标题="王者荣耀"
          local 描述="点击抽取皮肤钻石百分百中奖"
          qqShare(分享ID,跳转链接,预览图链接,图片链接,标题,描述)
        end)
        .setNeutralButton("取消", nil)
        .show()
       elseif items[v+1]=="领QB引流" then
        InputLayout={
          LinearLayout;
          orientation="vertical";
          Focusable=true,
          FocusableInTouchMode=true,
          {
            TextView;
            id="Prompt",
            textSize="15sp",
            layout_marginTop="10dp";
            layout_marginLeft="3dp",
            layout_width="80%w";
            layout_gravity="center",
            text="输入要跳转的链接地址:";
          };
          {
            EditText;
            hint="输入";
            layout_marginTop="5dp";
            layout_width="80%w";
            layout_gravity="center",
            id="edit";
          };
        };
        AlertDialog.Builder(this)
        .setTitle("请输入跳转链接")
        .setView(loadlayout(InputLayout))
        .setPositiveButton("确定", function()
          import "android.util.Base64"
          import "android.net.Uri"
          import "android.content.Intent"
          function base64(text)
            local base64Text=Base64.encodeToString(String(text).getBytes(),Base64.DEFAULT)
            return base64Text
          end
          function qqShare(分享ID,跳转链接,预览图链接,图片链接,标题,描述)
            local shareId=分享ID
            local jumpUrl=base64(跳转链接)
            local previewImgUrl=base64(预览图链接)
            local imgUrl=base64(图片链接)
            local title=base64(标题)
            local description=base64(描述)
            local mqqapi="mqqapi://share/to_fri?file_type=news&src_type=web&version=1&share_id="..shareId.."&url="..jumpUrl.."&previewimageUrl="..previewImgUrl.."&image_url="..imgUrl.."&title="..title.."&description="..description.."&callback_type=scheme&thirdAppDsplayName=UVE&app_name=UVE&cflag=0&shareType=0"
            activity.startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(mqqapi)))
          end

          local 分享ID=1101685683
          local 跳转链接=edit.text
          local 预览图链接="https://img.alicdn.com/bao/uploaded/i1/T1aiVpXoBHXXb1upjX.jpg"
          local 图片链接="https://img.alicdn.com/bao/uploaded/i1/T1aiVpXoBHXXb1upjX.jpg "
          local 标题="最新活动"
          local 描述="百分百中奖免费抽QB"
          qqShare(分享ID,跳转链接,预览图链接,图片链接,标题,描述)
        end)
        .setNeutralButton("取消", nil)
        .show()

       elseif items[v+1]=="QQ红包引流" then
        InputLayout={
          LinearLayout;
          orientation="vertical";
          Focusable=true,
          FocusableInTouchMode=true,
          {
            TextView;
            id="Prompt",
            textSize="15sp",
            layout_marginTop="10dp";
            layout_marginLeft="3dp",
            layout_width="80%w";
            layout_gravity="center",
            text="输入要跳转的链接地址:";
          };
          {
            EditText;
            hint="输入";
            layout_marginTop="5dp";
            layout_width="80%w";
            layout_gravity="center",
            id="edit";
          };
        };
        AlertDialog.Builder(this)
        .setTitle("请输入:")
        .setView(loadlayout(InputLayout))
        .setPositiveButton("确定", function()
          import "android.util.Base64"
          import "android.net.Uri"
          import "android.content.Intent"
          function base64(text)
            local base64Text=Base64.encodeToString(String(text).getBytes(),Base64.DEFAULT)
            return base64Text
          end
          function qqShare(分享ID,跳转链接,预览图链接,图片链接,标题,描述)
            local shareId=分享ID
            local jumpUrl=base64(跳转链接)
            local previewImgUrl=base64(预览图链接)
            local imgUrl=base64(图片链接)
            local title=base64(标题)
            local description=base64(描述)
            local mqqapi="mqqapi://share/to_fri?file_type=news&src_type=web&version=1&share_id="..shareId.."&url="..jumpUrl.."&previewimageUrl="..previewImgUrl.."&image_url="..imgUrl.."&title="..title.."&description="..description.."&callback_type=scheme&thirdAppDsplayName=UVE&app_name=UVE&cflag=0&shareType=0"
            activity.startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(mqqapi)))
          end

          local 分享ID=1101685683
          local 跳转链接=edit.text
          local 预览图链接="https://ww1.sinaimg.cn/large/007iUjdily1g1rswi80vgj30bb0dfwep.jpg"
          local 图片链接="https://ww1.sinaimg.cn/large/007iUjdily1g1rswi80vgj30bb0dfwep.jpg "
          local 标题="[QQ红包]发红包啦！"
          local 描述="赶紧点击拆开吧"
          qqShare(分享ID,跳转链接,预览图链接,图片链接,标题,描述)
        end)
        .setNeutralButton("取消", nil)
        .show()
       elseif items[v+1]=="自定义" then
        InputLayout={
          LinearLayout;
          orientation="vertical";
          Focusable=true,
          FocusableInTouchMode=true,
          {
            EditText;
            hint="输入分享ID,不填则默认手机腾讯网";
            layout_marginTop="5dp";
            layout_width="80%w";
            layout_gravity="center",
            id="edit";
          };
          {
            EditText;
            hint="输入要跳转的链接地址:";
            layout_marginTop="5dp";
            layout_width="80%w";
            layout_gravity="center",
            id="edit1";
          };
          {
            EditText;
            hint="输入预览图的链接地址:";
            layout_marginTop="5dp";
            layout_width="80%w";
            layout_gravity="center",
            id="edit2";
          };
          {
            EditText;
            hint="输入图片的链接地址:";
            layout_marginTop="5dp";
            layout_width="80%w";
            layout_gravity="center",
            id="edit3";
          };
          {
            EditText;
            hint="输入标题:";
            layout_marginTop="5dp";
            layout_width="80%w";
            layout_gravity="center",
            id="edit4";
          };
          {
            EditText;
            hint="输入描述:";
            layout_marginTop="5dp";
            layout_width="80%w";
            layout_gravity="center",
            id="edit5";
          };
        };

        AlertDialog.Builder(this)
        .setTitle("请输入:")
        .setView(loadlayout(InputLayout))
        .setPositiveButton("GO", function()
          import "android.util.Base64"
          import "android.net.Uri"
          import "android.content.Intent"
          function base64(text)
            local base64Text=Base64.encodeToString(String(text).getBytes(),Base64.DEFAULT)
            return base64Text
          end
          function qqShare(分享ID,跳转链接,预览图链接,图片链接,标题,描述)
            local shareId=分享ID
            local jumpUrl=base64(跳转链接)
            local previewImgUrl=base64(预览图链接)
            local imgUrl=base64(图片链接)
            local title=base64(标题)
            local description=base64(描述)
            local mqqapi="mqqapi://share/to_fri?file_type=news&src_type=web&version=1&share_id="..shareId.."&url="..jumpUrl.."&previewimageUrl="..previewImgUrl.."&image_url="..imgUrl.."&title="..title.."&description="..description.."&callback_type=scheme&thirdAppDsplayName=UVE&app_name=UVE&cflag=0&shareType=0"
            activity.startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(mqqapi)))
          end

          if edit.text=="" or nil then
            edit.text=""
          end
          local 分享ID=edit.text
          local 跳转链接=edit1.text
          local 预览图链接=edit2.text
          local 图片链接=edit3.text
          local 标题=edit4.text
          local 描述=edit5.text
          qqShare(分享ID,跳转链接,预览图链接,图片链接,标题,描述)
        end)
        .setNeutralButton("取消", nil)
        .show()
      end
    end})
  .show()--显示弹窗
end
list.onItemClick=function(parent, v, pos,id)
  --webView.loadUrl(keys[id])
  -- 加载网(keys[id])
  文本=v.Tag.wz2.Text
  --文本=文本:match([[) (.-)]])
  运行代码(runfunc(文本))
end
import "com.nirenr.Color"
import "android.graphics.Color"
t=顶栏顶栏
mToolbar.setBackgroundColor(Color.parseColor(t));
if 夜间模式=="打开" then

 else
  import "com.nirenr.Color"
  import "android.graphics.Color"
  --menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
  Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

end