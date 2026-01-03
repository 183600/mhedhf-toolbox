翻译类型=io.open("/data/data/"..activity.getPackageName().."/翻译.xml"):read("*a")
if 翻译类型=="Google翻译" then
  targettext="英语"
  text="Google翻译"
  小图标="fanyi/img/volume_up_black.png"
 else
  targettext="英文"
  text="有道翻译"
  小图标="fanyi/img/trans_full_screen_normal"
end
状态栏颜色=顶栏顶栏
状态栏高度=activity.getResources().getDimensionPixelSize(luajava.bindClass("com.android.internal.R$dimen")().status_bar_height)
状态栏遮罩色="#70000000"
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
--import "mods.tabfunc"--存储功能
layout=
{
  LinearLayout,
  orientation="vertical",
  layout_width="fill",
  layout_height="fill",
  Gravity="center|top",
  background=背景3;
  id='翻译背景LinearLayout';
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
      layout_marginBottom='12dp';
      {
        LinearLayout,
        orientation="horizontal",
        layout_width="fill",
        layout_height="48dp",
        --  elevation="3dp",
        --  background="#FF00BCD5",
        id="title",
        {
          LinearLayout,
          layout_weight="2",
          Gravity="center",
          layout_height="48dp",
          backgroundColor=背景;
          {
            LinearLayout,
            layout_width="fill",
            Gravity="center",
            layout_height="48dp",
            backgroundColor=背景;
            {
              TextView;
              layout_width="fill",
              layout_height="48dp",
              Gravity="center",
              textColor=文字,
              text="中文",
              textSize="15",
              id="source",
            },
          };
        };
        {
          LinearLayout,
          --   layout_weight="1",
          Gravity="center",
          layout_height="48dp",
          layout_width="48dp",
          backgroundColor=背景;
          {
            LinearLayout,
            layout_width="0",
            layout_height="48dp",
            layout_weight="1",
            Gravity="center",
            id="conversion2",
            {
              ImageView,
              src="fanyi/img/recording_change",
              layout_width="25dp",
              layout_height="25dp",
              -- ColorFilter="#ffffff",
              id="conversion",
            },
          },
        },
        {
          LinearLayout,
          layout_weight="2",
          Gravity="center",
          layout_height="48dp",
          backgroundColor=背景;
          {
            LinearLayout,
            layout_width="fill",
            Gravity="center",
            layout_height="48dp",
            backgroundColor=背景;
            {
              TextView,
              --  layout_width="0",
              layout_height="48dp",
              -- layout_weight="1",
              Gravity="center",
              layout_width="fill",
              textColor=文字,
              text=targettext,
              textSize="15",
              id="target",
            },
          },
        },
      },
      {
        CardView;
        radius="8dp";
        layout_width="match_parent";
        layout_margin="0dp";
        Elevation="0dp";
        layout_height="wrap_content";
        background=卡片;
        layout_margin="16dp";
        layout_marginTop="0dp";
        {
          EditText,
          layout_width="fill",
          layout_height="26%h",
          background="#00000000",
          hint="要翻译的内容";
          Typeface=字体("Product2");
          textColor=文字;
          hintTextColor=文字123;
          Gravity="top",
          padding="16dp",
          textSize="18sp";
          id="edit",
        },
      };
      {
        CardView;--卡片控件
        id="翻译floatbuttonm";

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
          id="显示";
          {
            ImageView;
            layout_margin="10dp";
            -- layout_marginLeft="36dp";
            layout_width="27dp";
            ColorFilter=0xffffffff;--给图标上色
            layout_gravity="center";
            src="fanyi/img/g_translate_black.png";--获得当前网页的图标   ;
            layout_height="27dp";
          };
        };
      };
      {
        CardView,
        layout_width="match_parent",
        layout_height="28%h",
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
          layout_height="28%h",
          {
            LinearLayout,
            orientation="horizontal",
            layout_width="fill",
            layout_height="44dp",
            layout_margin="8dp";
            --background="#ccaaee",
            Gravity="center|left",
            {
              TextView,
              layout_height="44dp",
              layout_width="54%w",
              Gravity="left",
              paddingLeft="40",
              textColor="#808080",
              text="",
              textSize="18sp",
            },
            {
              ImageView,
              src=小图标,
              layout_width="0",
              layout_height="23dp",
              layout_marginBottom="0dp",
              layout_weight="1",
              ColorFilter=文字;--给图标上色
              id="FullScreen",
            },
            {
              ImageView,
              src="fanyi/img/trans_copy_normal",
              layout_width="0",
              layout_marginBottom="0dp",
              layout_height="23dp",
              layout_weight="1",
              ColorFilter=文字;--给图标上色
              id="copy",
            },
            {
              ImageView,
              src="fanyi/img/ic_share_app",
              layout_width="0",
              layout_marginBottom="0dp",
              layout_height="23dp",
              layout_weight="1",
              ColorFilter=文字;--给图标上色
              id="share",
            },
          },
          {
            TextView,
            layout_height="match_parent",
            layout_width="match_parent",
            -- Gravity="left",
            --paddingLeft="40",
            --hint="已翻译的内容会显示在这里";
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
st=(loadlayout(layout))
标题栏承载器.addView(loadlayout(获取标题栏("翻译",翻译背景LinearLayout,返回数据,true)))--添加控件
添加页面到主页(st)--添加控件
--分类查看工具背景外=分类查看工具背景外



--最好是单词翻译，句子翻译会不准确
--结果跟有道翻译官完全准确
--翻译类型tran_type
--[[
自动检       AUTO
中译英       ZH_CN2EN
中译日       ZH_CN2JA
中译韩       ZH_CN2KR
中译法       ZH_CN2FR
中译俄       ZH_CN2RU
中译西       ZH_CN2SP
]]

--这是本人(@yuxuan)独立做的翻译软件,用于自用
--接下来会继续完善其他翻译(百度翻译,搜狗翻译,谷歌翻译,文言文翻译,等其他翻译接口)
--代码仅作参考,如有bug，请自行修改


function 有道翻译(content,tran_type)
  edText = edit.Text:match"^%s*(.-)%s*$"
  if edText ~= "" then
    url="http://m.youdao.com/translate"
    data="inputtext="..content.."&type="..tran_type
    body,cookie,code,headers=http.post(url,data)
    for v in body:gmatch('<ul id="translateResult">(.-)</ul>') do
      v=v:match('<li>(.-)</li>')
      v=v:match"^%s*(.-)%s*$"
      return v
    end
   else
    result.Text = ""
    设置hint(result,"18sp","输入内容为空,请重新输入...")
  end
end


function 设置hint(id,size,str)
  id.hint=str
  --[[import "android.text.Spanned"
  import "android.text.SpannableString"
  import "android.text.style.AbsoluteSizeSpan"
  s = SpannableString(str);
  textSize = AbsoluteSizeSpan(size,true);
  s.setSpan(textSize,0,s.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
  id.setHint(s);]]
end


function 提示(内容)
  ToastLayout={
    CardView;
    layout_height="56dp";
    cardElevation="0dp",
    {
      TextView;
      background="#FFFF005B";
      padding="8dp";
      textSize="15sp";
      TextColor="#ffffffff";
      gravity="center";
      text="提示出错";
      id="text";
    };
  };
  toast=Toast.makeText(activity,内容,Toast.LENGTH_SHORT)--.setView(loadlayout(ToastLayout))
  -- text.Text=tostring(内容)
  toast.show()
end

function print(text)
  if(tostring(text):find"error") then
    --普通对话框
    qweasd=AlertDialog.Builder(this)
    .setTitle("出现错误")
    .setMessage(tostring(text))
    --.setNeutralButton("中立",nil)
    .setNegativeButton("确定",nil)
    .show()
    message=qweasd.findViewById(android.R.id.message)
    message.TextIsSelectable=true
   else
    local shamrock={
      LinearLayout;
      id="toastb";
      layout_width="100%w";
      {
        TextView;
        padding="8dp";
        BackgroundColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
        textSize="15sp";
        TextColor="#ffffffff";
        layout_width="100%w";
        --  layout_height="44dp";
        padding="14dp",
        gravity="center";
        text="提示出错";
        id="text_ts";
        ellipsize='end';
      };
    };
    local toast=Toast.makeText(activity,tostring(text),Toast.LENGTH_SHORT).setView(loadlayout(shamrock))
    --LENGTH_SHORT     2s
    --LENGTH_LONG      3.5s
    toast.setGravity(Gravity.BOTTOM,0, 0)
    --Gravity.BOTTOM   底部
    --Gravity.CENTER   中部
    --Gravity.TOP      顶部
    text_ts.Text=tostring(text)
    toast.show()
  end
end


function 检测内容是否为空(str,tran_type)
  conText = edit.Text:match"^%s*(.-)%s*$"
  if conText ~= "" then
    result.Text = 有道翻译(str,tran_type)
   else
    result.Text = ""
    --print("未输入内容")
    --设置hint(result,"18sp","输入内容为空,请重新输入...")
  end
end


function 复制文本(str)
  import "android.content.*"
  activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(str)
  提示("已复制")
end

function 分享文本(str)
  import "android.content.Intent"
  intent = Intent(Intent.ACTION_SEND);
  intent.setType("text/plain");
  intent.putExtra(Intent.EXTRA_TEXT,str);
  activity.startActivityForResult(intent, 0)
end


function 翻译()
  a = source.getText()
  b = target.getText()

  if a=="自动检测" or b=="自动检测" then
    翻译类型="AUTO"
    检测内容是否为空(edit.Text,翻译类型)

   elseif a=="中文" and b=="英文" then
    翻译类型="ZH_CN2EN"
    检测内容是否为空(edit.Text,翻译类型)
   elseif a=="中文" and b=="日文" then
    翻译类型="ZH_CN2JA"
    检测内容是否为空(edit.Text,翻译类型)
   elseif a=="中文" and b=="韩文" then
    翻译类型="ZH_CN2KR"
    检测内容是否为空(edit.Text,翻译类型)
   elseif a=="中文" and b=="法文" then
    翻译类型="ZH_CN2FR"
    检测内容是否为空(edit.Text,翻译类型)
   elseif a=="中文" and b=="俄文" then
    翻译类型="ZH_CN2RU"
    检测内容是否为空(edit.Text,翻译类型)
   elseif a=="中文" and b=="西班牙文" then
    翻译类型="ZH_CN2SP"
    检测内容是否为空(edit.Text,翻译类型)


   elseif a=="英文" and b=="中文" then
    翻译类型="EN2ZH_CN"
    检测内容是否为空(edit.Text,翻译类型)
   elseif a=="日文" and b=="中文" then
    翻译类型="JA2ZH_CN"
    检测内容是否为空(edit.Text,翻译类型)
   elseif a=="韩文" and b=="中文" then
    翻译类型="KR2ZH_CN"
    检测内容是否为空(edit.Text,翻译类型)
   elseif a=="法文" and b=="中文" then
    翻译类型="FR2ZH_CN"
    检测内容是否为空(edit.Text,翻译类型)
   elseif a=="俄文" and b=="中文" then
    翻译类型="RU2ZH_CN"
    检测内容是否为空(edit.Text,翻译类型)
   elseif a=="西班牙文" and b=="中文" then
    翻译类型="SP2ZH_CN"
    检测内容是否为空(edit.Text,翻译类型)

   elseif a=="日文" and b=="英文" then
    rel = 有道翻译(edit.Text,"JA2ZH_CN")
    翻译类型="ZH_CN2EN"
    检测内容是否为空(rel,翻译类型)
   elseif a=="日文" and b=="日文" then
    rel = 有道翻译(edit.Text,"JA2ZH_CN")
    翻译类型="ZH_CN2JA"
    检测内容是否为空(rel,翻译类型)
   elseif a=="日文" and b=="韩文" then
    rel = 有道翻译(edit.Text,"JA2ZH_CN")
    翻译类型="ZH_CN2KR"
    检测内容是否为空(rel,翻译类型)
   elseif a=="日文" and b=="法文" then
    rel = 有道翻译(edit.Text,"JA2ZH_CN")
    翻译类型="ZH_CN2FR"
    检测内容是否为空(rel,翻译类型)
   elseif a=="日文" and b=="俄文" then
    rel = 有道翻译(edit.Text,"JA2ZH_CN")
    翻译类型="ZH_CN2RU"
    检测内容是否为空(rel,翻译类型)
   elseif a=="日文" and b=="西班牙文" then
    rel = 有道翻译(edit.Text,"JA2ZH_CN")
    翻译类型="ZH_CN2SP"
    检测内容是否为空(rel,翻译类型)

   elseif a=="韩文" and b=="英文" then
    rel = 有道翻译(edit.Text,"KR2ZH_CN")
    翻译类型="ZH_CN2EN"
    检测内容是否为空(rel,翻译类型)
   elseif a=="韩文" and b=="日文" then
    rel = 有道翻译(edit.Text,"KR2ZH_CN")
    翻译类型="ZH_CN2JA"
    检测内容是否为空(rel,翻译类型)
   elseif a=="韩文" and b=="韩文" then
    rel = 有道翻译(edit.Text,"KR2ZH_CN")
    翻译类型="ZH_CN2KR"
    检测内容是否为空(rel,翻译类型)
   elseif a=="韩文" and b=="法文" then
    rel = 有道翻译(edit.Text,"KR2ZH_CN")
    翻译类型="ZH_CN2FR"
    检测内容是否为空(rel,翻译类型)
   elseif a=="韩文" and b=="俄文" then
    rel = 有道翻译(edit.Text,"KR2ZH_CN")
    翻译类型="ZH_CN2RU"
    检测内容是否为空(rel,翻译类型)
   elseif a=="韩文" and b=="西班牙文" then
    rel = 有道翻译(edit.Text,"KR2ZH_CN")
    翻译类型="ZH_CN2SP"
    检测内容是否为空(rel,翻译类型)


   elseif a=="法文" and b=="英文" then
    rel = 有道翻译(edit.Text,"FR2ZH_CN")
    翻译类型="ZH_CN2EN"
    检测内容是否为空(rel,翻译类型)
   elseif a=="法文" and b=="日文" then
    rel = 有道翻译(edit.Text,"FR2ZH_CN")
    翻译类型="ZH_CN2JA"
    检测内容是否为空(rel,翻译类型)
   elseif a=="法文" and b=="韩文" then
    rel = 有道翻译(edit.Text,"FR2ZH_CN")
    翻译类型="ZH_CN2KR"
    检测内容是否为空(rel,翻译类型)
   elseif a=="法文" and b=="法文" then
    rel = 有道翻译(edit.Text,"FR2ZH_CN")
    翻译类型="ZH_CN2FR"
    检测内容是否为空(rel,翻译类型)
   elseif a=="法文" and b=="俄文" then
    rel = 有道翻译(edit.Text,"FR2ZH_CN")
    翻译类型="ZH_CN2RU"
    检测内容是否为空(rel,翻译类型)
   elseif a=="法文" and b=="西班牙文" then
    rel = 有道翻译(edit.Text,"FR2ZH_CN")
    翻译类型="ZH_CN2SP"
    检测内容是否为空(rel,翻译类型)


   elseif a=="俄文" and b=="英文" then
    rel = 有道翻译(edit.Text,"RU2ZH_CN")
    翻译类型="ZH_CN2EN"
    检测内容是否为空(rel,翻译类型)
   elseif a=="俄文" and b=="日文" then
    rel = 有道翻译(edit.Text,"RU2ZH_CN")
    翻译类型="ZH_CN2JA"
    检测内容是否为空(rel,翻译类型)
   elseif a=="俄文" and b=="韩文" then
    rel = 有道翻译(edit.Text,"RU2ZH_CN")
    翻译类型="ZH_CN2KR"
    检测内容是否为空(rel,翻译类型)
   elseif a=="俄文" and b=="法文" then
    rel = 有道翻译(edit.Text,"RU2ZH_CN")
    翻译类型="ZH_CN2FR"
    检测内容是否为空(rel,翻译类型)
   elseif a=="俄文" and b=="俄文" then
    rel = 有道翻译(edit.Text,"RU2ZH_CN")
    翻译类型="ZH_CN2RU"
    检测内容是否为空(rel,翻译类型)
   elseif a=="俄文" and b=="西班牙文" then
    rel = 有道翻译(edit.Text,"RU2ZH_CN")
    翻译类型="ZH_CN2SP"
    检测内容是否为空(rel,翻译类型)

   elseif a=="西班牙文" and b=="英文" then
    rel = 有道翻译(edit.Text,"SP2ZH_CN")
    翻译类型="ZH_CN2EN"
    检测内容是否为空(rel,翻译类型)
   elseif a=="西班牙文" and b=="日文" then
    rel = 有道翻译(edit.Text,"SP2ZH_CN")
    翻译类型="ZH_CN2JA"
    检测内容是否为空(rel,翻译类型)
   elseif a=="西班牙文" and b=="韩文" then
    rel = 有道翻译(edit.Text,"SP2ZH_CN")
    翻译类型="ZH_CN2KR"
    检测内容是否为空(rel,翻译类型)
   elseif a=="西班牙文" and b=="法文" then
    rel = 有道翻译(edit.Text,"SP2ZH_CN")
    翻译类型="ZH_CN2FR"
    检测内容是否为空(rel,翻译类型)
   elseif a=="西班牙文" and b=="俄文" then
    rel = 有道翻译(edit.Text,"SP2ZH_CN")
    翻译类型="ZH_CN2RU"
    检测内容是否为空(rel,翻译类型)
   elseif a=="西班牙文" and b=="西班牙文" then
    rel = 有道翻译(edit.Text,"SP2ZH_CN")
    翻译类型="ZH_CN2SP"
    检测内容是否为空(rel,翻译类型)
  end
end


--设置hint(edit,12,"在此输入要翻译的文本...")

显示.onClick=function()
  if 翻译类型=="Google翻译" then
    task(1,function()
      if edit.Text=="" then
        print("未输入内容")
       else
        SourceLanguage=TranslationDatabase[source.Text]
        TargetLanguage=TranslationDatabase[target.Text]
        GoogleTranslation(edit.Text,SourceLanguage,TargetLanguage)
      end
    end)
   else
    翻译()
  end
end

copy.onClick=function()
  复制文本(result.Text)
end


conversion2.onClick=function()
  c=target.getText()
  d=source.getText()

  source.setText(c)
  target.setText(d)
  翻译()
end


share.onClick=function()
  分享文本(result.Text)
end

import "android.media.MediaPlayer"
function ReadingAloud(str,Language)
  str=tostring(str)
  tk = getTk(str)
  textlen = utf8.len(str)
  VoiceUrl = "https://translate.google.cn/translate_tts?ie=UTF-8&q="..str.."&tl="..Language.."&total=1&idx=0&textlen="..textlen.."&tk="..tk.."&client=webapp"
  mediaPlayer = MediaPlayer()
  mediaPlayer.reset()
  mediaPlayer.setDataSource(VoiceUrl)
  mediaPlayer.prepare()
  mediaPlayer.setLooping(false)
  mediaPlayer.start()
end
FullScreen.onClick=function()

  activity.newActivity("fanyi/FullScreen",{result.Text})

end

source.onClick=function()

  activity.newActivity("fanyi/Source")

end

target.onClick=function()

  activity.newActivity("fanyi/Target")
end

function onResult(name,...)
  返回参数=...
  if name=="Source" then
    source.setText(返回参数)
    翻译()
   elseif name=="Target" then
    target.setText(返回参数)
    翻译()
  end
end
menu.onClick=function(v)
  --悬浮按钮点击时执行的事件
  pop=PopupMenu(activity,menu2)
  menu=pop.Menu
  menu.add("关于").onMenuItemClick=function(a)
    --普通对话框
    AlertDialog.Builder(this)
    .setTitle("关于")
    .setMessage("服务由"..text.."提供")
    .setNegativeButton("确定",nil)
    .show()
  end
  pop.show()--显示@音六站长～
end
--activity.ActionBar.hide()
波纹(显示,0xFF7F7F7F)
波纹(FullScreen,0xFF7F7F7F)
波纹(copy,0xFF7F7F7F)
波纹(share,0xFF7F7F7F)
波纹(conversion2,0xFF7F7F7F)
波纹(source,0xFF7F7F7F)
波纹(target,0xFF7F7F7F)