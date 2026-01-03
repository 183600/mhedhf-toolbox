require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"

activity.setTheme(android.R.style.Theme_DeviceDefault_Light)--设置md主题
activity.setTitle("文字加密解密")
w=activity.width
h=activity.height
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
    顶栏顶栏="#FF191919"
    文字123=0xFFffffff
   else
    背景=0xFFFAFAFA
    卡片="#FFF0F0F0"
    底栏="#FFffffff"
    文字=0xff2c2c2c 
    文字123=0x8e000000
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

function 复制文本(data)
  --先导入包
  import "android.content.*"
  activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(data)
  print("已复制")
end
import "android.util.Base64"
import "java.lang.*"
import "android.util.*"
import "android.content.*"
function encode(data)--编码
  local Base64=luajava.bindClass("android.util.Base64")
  return Base64.encodeToString(String(data).getBytes(),Base64.NO_WRAP);
end

function decode(data)--解码
  local Base64=luajava.bindClass("android.util.Base64")
  return String(Base64.decode(data,Base64.DEFAULT)).toString()
end

import "java.lang.String"
import "javax.crypto.Cipher"
import "javax.crypto.spec.IvParameterSpec"
import "javax.crypto.spec.SecretKeySpec"
import "android.util.Base64"
import "java.net.URLEncoder"

function string2byte(str)
  --return String(str).getBytes()
  local b={}
  for i=1,string.len(str) do
    table.insert(b,string.byte(string.sub(str,i,i)))
  end
  return b
end


--参考：https://blog.csdn.net/qq_35973977/article/details/77711669

--偏移量
VIPARA = "1234567876543210"; --AES 为16bytes. DES 为8bytes
--ECB无偏移量，CBC、OFB、CFB、CFB8等有偏移量

--[[
_mode={
  DECRYPT_MODE,
  PRIVATE_KEY,
  PUBLIC_KEY,
  SECRET_KEY,
  UNWRAP_MODE,
  WRAP_MODE
}
--]]


--编码方式
CODE_TYPE = "UTF-8";
-- String CODE_TYPE = "GBK";

--填充类型
AES_TYPE = "AES/ECB/PKCS5Padding";
--AES_TYPE = "AES/CBC/PKCS5Padding";
--String AES_TYPE = "AES/ECB/PKCS7Padding";
--此类型 加密内容,密钥必须为16字节的倍数位,否则抛异常,需要字节补全再进行加密
-- String AES_TYPE = "AES/ECB/NoPadding";
--java 不支持ZeroPadding
--String AES_TYPE = "AES/CBC/ZeroPadding";

--私钥
AES_KEY="1111222233334444"; --AES固定格式为128/192/256 bits.即：16/24/32bytes。DES固定格式为128bits，即8bytes。

--字符补全
--String[] consult = new String[]{"0","1","2","3","4","5","6","7","8","9","A","B","C","D","E","F","G"};
consult = {"0","1","2","3","4","5","6","7","8","9","A","B","C","D","E","F","G"};


--加密
function encrypt(cleartext,AES_KEY)--string
  --加密方式： AES128(CBC/PKCS5Padding) + Base64, 私钥：1111222233334444
  local zeroIv = IvParameterSpec(String(VIPARA).getBytes());
  --两个参数，第一个为私钥字节数组， 第二个为加密方式 AES或者DES
  local key = SecretKeySpec(String(AES_KEY).getBytes(), "AES");
  --实例化加密类，参数为加密方式，要写全
  local cipher = Cipher.getInstance(AES_TYPE); --PKCS5Padding比PKCS7Padding效率高，PKCS7Padding可支持IOS加解密
  --初始化，此方法可以采用三种方式，按加密算法要求来添加。（1）无第三个参数（2）第三个参数为SecureRandom random = new SecureRandom();中random对象，随机数。(AES不可采用这种方法)（3）采用此代码中的IVParameterSpec
  --加密时使用:ENCRYPT_MODE;  解密时使用:DECRYPT_MODE;
  --cipher.init(Cipher.ENCRYPT_MODE, key); --CBC类型的可以在第三个参数传递偏移量zeroIv,ECB没有偏移量
  cipher.init(Cipher.ENCRYPT_MODE, key,zerolv); --偏移量好像并无效果
  --加密操作,返回加密后的字节数组，然后需要编码。主要编解码方式有Base64, HEX, UUE,7bit等等。此处看服务器需要什么编码方式
  local encryptedData = cipher.doFinal(String(cleartext).getBytes());
  local result= Base64.encodeToString(encryptedData,1)
  return result
end

--解密
function decrypt(encrypted,AES_KEY) --string
  local byteMi = Base64.decode(String(encrypted).getBytes(),1);
  local zeroIv = IvParameterSpec(String(VIPARA).getBytes());
  local key = SecretKeySpec(String(AES_KEY).getBytes(), "AES");
  local cipher = Cipher.getInstance(AES_TYPE);
  --与加密时不同MODE:Cipher.DECRYPT_MODE
  cipher.init(Cipher.DECRYPT_MODE, key,zerolv); --CBC类型的可以在第三个参数传递偏移量zeroIv,ECB没有偏移量
  local decryptedData = cipher.doFinal(byteMi);
  local result = String(decryptedData, CODE_TYPE);
  return result
end





import "java.io.FileInputStream"
import "java.io.BufferedInputStream"
import "java.io.FileOutputStream"
import "android.content.Context"
import "javax.crypto.CipherOutputStream"


--加密文件
function encryptFile(int,out,AES_KEY)--string string string 输入、输出文件、密钥
  local key = SecretKeySpec(String(AES_KEY).getBytes(), "AES");
  local cipher = Cipher.getInstance(AES_TYPE);
  cipher.init(Cipher.ENCRYPT_MODE, key);
  local cipherOutputStream = CipherOutputStream( FileOutputStream(out), cipher);
  local bufferedInputStream = BufferedInputStream( FileInputStream(int));
  local buffer = byte[1024];
  local bufferLength=0
  while bufferLength ~= -1 do
    cipherOutputStream.write(buffer, 0, bufferLength);
    bufferLength = bufferedInputStream.read(buffer)
  end
  bufferedInputStream.close();
  cipherOutputStream.close();
end


--解密文件
function decryptFile(int,out,AES_KEY) --string string string 输入、输出文件、密钥
  local key = SecretKeySpec(String(AES_KEY).getBytes(), "AES");
  local cipher = Cipher.getInstance(AES_TYPE);
  cipher.init(Cipher.DECRYPT_MODE, key);
  local cipherOutputStream = CipherOutputStream( FileOutputStream(out), cipher);
  local bufferedInputStream =BufferedInputStream( FileInputStream(int));
  local buffer = byte[1024];
  local bufferLength=0
  while bufferLength ~= -1 do
    cipherOutputStream.write(buffer, 0, bufferLength);
    bufferLength = bufferedInputStream.read(buffer)
  end
  bufferedInputStream.close();
  cipherOutputStream.close();
end







import "java.net.URLDecoder"
import "java.net.URLEncoder"
--菜单
function onCreateOptionsMenu(menu)
  --menu.add("保存")
  menu.add("关于")
end
function onOptionsItemSelected(item)
  -- print("你选择了:"..item.Title)
  if item.Title=="关于" then
    --普通对话框
    AlertDialog.Builder(this)
    .setTitle("关于")
    .setMessage("Copyright© Ayaka_Ago. All Rights Reserved./n加解密函数由 凌云(3116817790) 开源")
    .setPositiveButton("确定",{onClick=function(v)
      end})
    .show()
  end

end
import "java.io.File"

--Copyright© Ayaka_Ago. All Rights Reserved.
--加解密函数由 凌云(3116817790) 开源

local minicrypto = {}--RC4加解密算法(lua实现)
local insert, concat, modf, tostring,char = table.insert, table.concat, math.modf,tostring, string.char
local function numberToBinStr(x)
  local ret = {}
  while x~=1 and x~=0 do
    insert(ret, 1, x%2)
    x=modf(x/2)
  end
  insert(ret, 1, x)
  for i = 1, 8 - #ret do
    insert(ret, 1, 0)
  end
  return concat(ret)
end
local function computeBinaryKey(str)
  local t = {}
  for i = #str, 1, -1 do
    insert(t, numberToBinStr(str:byte(i,i)))
  end
  return concat(t)
end
local binaryKeys = setmetatable({}, {__mode = "k"})
local function binaryKey(key)
  local v = binaryKeys[key]
  if v == nil then
    v = computeBinaryKey(key)
    binaryKeys[key] = v
  end
  return v
end
local function initialize_state(key)
  local S = {}; for i = 0, 255 do S[i] = i end
  key = binaryKey(key)
  local j = 0
  for i = 0, 255 do
    local idx = (i % #key) +1
    j = (j + S[i] + tonumber(key:sub(idx, idx))) % 256
    S[i], S[j] = S[j], S[i]
  end
  S.i = 0
  S.j = 0
  return S
end
local function encrypt_one(state, byt)
  state.i = (state.i+1) % 256
  state.j = (state.j + state[state.i]) % 256
  state[state.i], state[state.j] = state[state.j], state[state.i]
  local K = state[(state[state.i] + state[state.j]) % 256]
  return K ~ byt
end
function minicrypto.encrypt(text, key)
  local state = initialize_state(key)
  local encrypted = {}
  for i = 1, #text do
    encrypted[i] = ("%02X"):format(encrypt_one(state, text:byte(i,i)))
  end
  return concat(encrypted)
end
function minicrypto.decrypt(text, key)
  local state = initialize_state(key)
  local decrypted = {}
  for i = 1, #text, 2 do
    insert(decrypted, char(encrypt_one(state, tonumber(text:sub(i, i+1), 16))))
  end
  return concat(decrypted)
end
activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS)
import "mods.tabfunc"--存储功能
--[[function onNewIntent(intent)
  print(tostring(intent.getData()))
end
import "android.graphics.*"
import "android.net.Uri"
 
 
import "android.content.ContentResolver";
import "android.content.Context";
import "android.content.Intent";
--import "android.content.Intent.ShortcutIconResource";
import "android.database.Cursor";
import "android.net.Uri";
import "android.os.Build";
import "android.os.Parcelable";
 
 
--调用代码
icon = Intent.ShortcutIconResource.fromContext(this,R.drawable.icon)

shortcut = Intent("com.android.launcher.action.INSTALL_SHORTCUT");
shortcut.putExtra(Intent.EXTRA_SHORTCUT_NAME,'bbbb');
shortcut.putExtra(Intent.EXTRA_SHORTCUT_ICON_RESOURCE,icon);
shortcut.putExtra("duplicate",false);
intent = Intent(Intent.ACTION_MAIN);
intent.addCategory(Intent.CATEGORY_LAUNCHER);
intent.setData(Uri.parse("bbbb"))
intent.setClass(this,import"com.androlua.Main");
shortcut.putExtra(Intent.EXTRA_SHORTCUT_INTENT,intent);
this.sendBroadcast(shortcut)]]
this.setContentView(loadlayout({
  LinearLayout,
  orientation="vertical",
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
    background=顶栏顶栏;
    {
      LinearLayout;
      layout_width="fill";
      orientation="horizontal";
      layout_height="56dp";
      -- elevation="3dp";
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
          id="Sideslip1";
          colorFilter=0xffffffff;
          -- colorFilter=io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a");
          layout_width="25dp";
        };
      };
      {
        LinearLayout;
        layout_height="fill";
        layout_weight="1";
        orientation="horizontal";
        {
          TextView;
          text=activity.Title;
          textColor=顶栏部件;
          layout_gravity="center";
          textSize="18sp";
          Typeface=字体("Product");
          id="标题";
        };
      };

      --[[  {
        LinearLayout;
        gravity="center";
        layout_width="55dp";
        layout_height="55dp";
        id="menu";
          {
        LinearLayout;
        layout_gravity="right";
        layout_width="0dp";
        layout_height="0dp";
        id="menu2";
      };
        {
          ImageView;
          layout_height="25dp";
          src="png/ic_dots_vertical.png";
          id="menu1";
          colorFilter="#ff000000";
          layout_width="25dp";
        };
      };]]


    };

  };
  {
    HorizontalScrollView,
    layout_width="fill";
    layout_height="33dp";
    {
      LinearLayout;
      --layout_width="fill";
      layout_height="33dp";
      background="#00000000";
      id="window0";
      --layout_gravity="center";
      orientation="horizontal";
      {
        LinearLayout;
        layout_weight="1";
        layout_height="fill";
        background="#00000000";
        {
          CardView,
          cardElevation="0dp",
          layout_height="32dp";
          radius="16dp";
          layout_gravity="center";
          layout_margin="6dp";
          background=卡片;
          {
            LinearLayout;
            id="window1";
            gravity="center";
            layout_width="fill";
            layout_height="fill";

            {
              TextView;
              text="RC4";
              layout_margin="5dp";
              layout_marginLeft="15dp";
              layout_marginRight="15dp";
              layout_gravity="center";
              Typeface=字体("Product2");
              id="tittle0";
              textSize="15sp";
            };
          };
        };
      };
      {
        LinearLayout;
        layout_weight="1";
        layout_height="fill";
        background="#00000000";
        {
          CardView,
          cardElevation="0dp",
          layout_height="32dp";
          radius="16dp";
          layout_gravity="center";
          layout_margin="6dp";
          background=卡片;
          {
            LinearLayout;
            id="window2";
            gravity="center";
            layout_width="fill";
            layout_height="fill";

            {
              TextView;
              text="MD5";
              layout_margin="5dp";
              layout_marginLeft="15dp";
              layout_marginRight="15dp";
              Typeface=字体("Product2");
              id="tittle1";
              textSize="15sp";
            };
          };
        };
      };
      {
        LinearLayout;
        layout_weight="1";
        layout_height="fill";
        background="#00000000";
        {
          CardView,
          cardElevation="0dp",
          layout_height="32dp";
          radius="16dp";
          layout_gravity="center";
          layout_margin="6dp";
          background=卡片;
          {
            LinearLayout;
            id="window3";
            gravity="center";
            layout_width="fill";
            layout_height="fill";

            {
              TextView;
              text="AES";
              layout_margin="5dp";
              layout_marginLeft="15dp";
              layout_marginRight="15dp";
              Typeface=字体("Product2");
              id="tittle2";
              textSize="15sp";
            };
          };
        };
      };
      {
        LinearLayout;
        layout_weight="1";
        layout_height="fill";
        background="#00000000";
        {
          CardView,
          cardElevation="0dp",
          layout_height="32dp";
          radius="16dp";
          layout_gravity="center";
          layout_margin="6dp";
          background=卡片;
          {
            LinearLayout;
            id="window4";
            gravity="center";
            layout_width="fill";
            layout_height="fill";

            {
              TextView;
              text="URL";
              layout_margin="5dp";
              layout_marginLeft="15dp";
              layout_marginRight="15dp";
              Typeface=字体("Product2");
              id="tittle3";
              textSize="15sp";
            };
          };
        };
      };
      {
        LinearLayout;
        layout_weight="1";
        layout_height="fill";
        background="#00000000";
        {
          CardView,
          cardElevation="0dp",
          layout_height="32dp";
          radius="16dp";
          layout_gravity="center";
          layout_margin="6dp";
          background=卡片;
          {
            LinearLayout;
            id="window5";
            gravity="center";
            layout_width="fill";
            layout_height="fill";

            {
              TextView;
              text="Base64";
              layout_margin="5dp";
              layout_marginLeft="15dp";
              layout_marginRight="15dp";
              Typeface=字体("Product2");
              id="tittle4";
              textSize="15sp";
            };
          };
        };
      };
          {
        LinearLayout;
        layout_weight="1";
        layout_height="fill";
        background="#00000000";
        {
          CardView,
          cardElevation="0dp",
          layout_height="32dp";
          radius="16dp";
          layout_gravity="center";
          layout_margin="6dp";
          background=卡片;
          {
            LinearLayout;
            id="window6";
            gravity="center";
            layout_width="fill";
            layout_height="fill";

            {
              TextView;
              text="摩斯电码";
              layout_margin="5dp";
              layout_marginLeft="15dp";
              layout_marginRight="15dp";
              Typeface=字体("Product2");
              id="tittle5";
              textSize="15sp";
            };
          };
        };
      };
    };
  };
  {
    LinearLayout;
    elevation="6dp";
    layout_height="2dp";
    layout_width="36%w";
    layout_gravity="center";
    layout_marginTop="-0dp";
    {
      LinearLayout;
      id="huat";
      layout_height="0%h";
      layout_width="11%w";
      background="#FF018577";
    };
  };
  {
    PageView;--滑动窗体
    id="slide";
    layout_width="fill";
    layout_height="fill";
    pages={--生成窗体布局

      {
        LinearLayout,
        orientation="vertical",
        padding="18dp",
        layout_width="fill",
        {
          CardView;
          radius="8dp";
          layout_width="match_parent";
          layout_margin="0dp";
          Elevation="0dp";
          layout_height="wrap_content";
          background=卡片;
          layout_marginBottom="18dp",
          {
            EditText,
            layout_width="fill",
            layout_height="fill",
            backgroundColor=0,
            textSize="16dp",
            textColor=文字,
            id="from",
            Typeface=字体("Product2");
            gravity="top",
            minLines=6,
            hint="输入要加密/解密的内容",
            padding="16dp",
            hintTextColor=文字123,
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
          {
            EditText,
            layout_width="fill",
            textSize="16dp",
            backgroundColor=0,
            -- gravity="top",
            Typeface=字体("Product2");
            textColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a"),
            id="pass",
            paddingLeft="16dp",
            layout_height="48dp";
            hint="输入密钥",
            hintTextColor=文字123,
            -- hintTextColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")
            --hintTextColor=Color.LTGRAY,
          },
        };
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
            background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
            --  id="加密";
            layout_gravity="center";
            {
              LinearLayout;
              layout_height="fill";
              layout_width="fill";
              id="解密";
              Gravity='center';
              onClick=function()
                if pcall(function() resul.text=minicrypto.decrypt(from.text,pass.text) end) then else
                  print("请输入密钥") end
              end,
              {
                ImageView;
                layout_margin="10dp";
                -- layout_marginLeft="36dp";
                layout_width="27dp";
                ColorFilter=0xffffffff;--给图标上色
                layout_gravity="center";
                src="png/vpn_key_black.png";
                layout_height="27dp";
              };

            };
          };
          {
            CardView;

            -- layout_gravity='bottom|right';--子控件在父布局中的对齐方式
            CardElevation='3dp';--卡片阴影
            layout_width='60dp';--卡片宽度
            layout_height='60dp';--卡片高
            radius='30dp';--卡片圆角     
            layout_margin="12dp",
            layout_marginLeft="28dp",
            background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
            --  id="加密";
            layout_gravity="center";
            {
              LinearLayout;
              layout_height="fill";
              layout_width="fill";
              id="加密";
              Gravity='center';
              onClick=function()
                if pcall(function() resul.text=minicrypto.encrypt(from.text,pass.text) end) then else
                  print("请输入密钥") end
              end,
              {
                ImageView;
                layout_margin="10dp";
                -- layout_marginLeft="36dp";
                layout_width="27dp";
                ColorFilter=0xffffffff;--给图标上色
                layout_gravity="center";
                src="png/lock_black.png";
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
          layout_height="match_parent";
          background=卡片;
          -- layout_margin="18dp",
          id="resulCardView",
          {
            LinearLayout,
            orientation="vertical",
            layout_width="match_parent",
            layout_height="fill",
            {
              LinearLayout,
              orientation="horizontal",
              layout_width="fill",
              layout_height="56dp",
              --background="#ccaaee",
              Gravity="center|left",
              {
                TextView,
                layout_height="56dp",
                layout_width="52%w",
                Gravity="center|left",
                paddingLeft="40",
                textColor="#808080",
                text="",
                textSize="18sp",
              },

              {
                ImageView,
                src="img/trans_full_screen_normal",
                layout_width="0",
                layout_height="23dp",
                layout_weight="1",
                ColorFilter=0xff2c2c2c;--给图标上色
                id="FullScreen",
              },
              {
                ImageView,
                src="img/trans_copy_normal",
                layout_width="0",
                layout_height="23dp",
                layout_weight="1",
                ColorFilter=0xff2c2c2c;--给图标上色
                id="copy",
              },
              {
                ImageView,
                src="fanyi/img/trans_copy_normal",
                layout_width="0",
                layout_height="23dp",
                layout_weight="1",
                ColorFilter=文字;--给图标上色
                id="RC4复制",
                onClick=function()
                  复制文本(resul.text)
                end
              },
            },
            {
              TextView,
              layout_width="fill",
              layout_height="fill",
              textColor=文字,
              --  text="加密/解密后的文本显示在此处",
              textSize="16dp",
              padding="16dp",
              paddingTop='0dp';
              Typeface=字体("Product2");
              id="resul",
              textIsSelectable=true,
            },
          },
        },
      },
      {
        LinearLayout,
        orientation="vertical",
        layout_width="fill",
        layout_height="fill",
        Gravity="center|top",
        {
          CardView;
          layout_width="fill";
          layout_height="fill";
          radius="8dp";          
          CardBackgroundColor=0x00000000;
          layout_margin='0dp';
          -- id="generate";
          Elevation="0dp";
          layout_gravity="center";
          {
            LinearLayout,
            orientation="vertical",
            layout_width="fill",
            layout_height="fill",
            Gravity="center|top",

            {
              EditText,
              layout_width="fill",
              layout_height="26%h",
              background="#00000000",
              hint="要加密的内容";
              Typeface=字体("Product2");
              layout_margin="0dp";
              textColor=文字,
              hintTextColor=文字123,
              Gravity="top",
              padding="16dp",
              textSize="18sp";
              id="edit",
            },
            {
              CardView;--卡片控件
              id="floatbuttonm";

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
                id="generate";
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
            {
              CardView,
              layout_width="fill",
              layout_height="fill",
              cardElevation="0dp",
              radius="8dp";
              --layout_marginTop='0dp';
              layout_margin="18dp",
              Elevation="0dp";
              background=卡片;
              {
                LinearLayout,
                orientation="vertical",
                layout_width="match_parent",
                layout_height="fill",
                {
                  LinearLayout,
                  orientation="horizontal",
                  layout_width="fill",
                  layout_height="56dp",
                  --background="#ccaaee",
                  Gravity="center|left",
                  {
                    TextView,
                    layout_height="56dp",
                    layout_width="52%w",
                    Gravity="center|left",
                    paddingLeft="40",
                    textColor="#808080",
                    text="",
                    textSize="18sp",
                  },

                  {
                    ImageView,
                    src="img/trans_full_screen_normal",
                    layout_width="0",
                    layout_height="23dp",
                    layout_weight="1",
                    ColorFilter=0xff2c2c2c;--给图标上色
                    id="FullScreen",
                  },
                  {
                    ImageView,
                    src="img/trans_copy_normal",
                    layout_width="0",
                    layout_height="23dp",
                    layout_weight="1",
                    ColorFilter=0xff2c2c2c;--给图标上色
                    id="copy",
                  },
                  {
                    ImageView,
                    src="fanyi/img/trans_copy_normal",
                    layout_width="0",
                    layout_height="23dp",
                    layout_weight="1",
                    ColorFilter=文字;--给图标上色
                    id="share",
                    onClick=function()
                      复制文本(resultresult.text)
                    end
                  },
                },
                {
                  TextView,
                  layout_height="match_parent",
                  layout_width="match_parent",
                  --Gravity="center|left",
                  --paddingLeft="40",
                  padding="16dp",
                  paddingTop='0dp';
                  Typeface=字体("Product2");
                  textColor=文字,
                  textIsSelectable=true,
                  textSize="18sp",
                  id="resultresult",
                },
              },
            },
          },
        },
      };
























      --[[ {
        ScrollView,
        layout_width="fill",]]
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
          layout_height="22%h";
          background=卡片;
          layout_margin="18dp",
          {
            EditText,
            layout_width="fill",
            layout_height="fill",
            backgroundColor=0,
            textSize="16dp",
            textColor=文字色,
            id="fromAES",
            Typeface=字体("Product2");
            gravity="top",
            minLines=6,
            hint="输入要加密/解密的内容",
            padding="16dp",
           hintTextColor=文字123,
          },
        },
        {
          CardView;
          radius="8dp";
          layout_width="match_parent";
          layout_margin="18dp";
          layout_marginTop="0dp";
          Elevation="0dp";
          layout_height="wrap_content";
          background=卡片;
          {
            EditText,
            layout_width="fill",
            textSize="16dp",
            backgroundColor=0,
            -- gravity="top",
            Typeface=字体("Product2");
            textColor=文字,
            id="passAES",
            paddingLeft="16dp",
            layout_height="48dp";
            hint="输入密钥",
            hintTextColor=文字123,
            -- hintTextColor=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")
            --hintTextColor=Color.LTGRAY,
          },
        };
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
            background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
            --  id="加密";
            layout_gravity="center";
            {
              LinearLayout;
              layout_height="fill";
              layout_width="fill";
              id="解密AES";
              Gravity='center';
              onClick=function()
                if #passAES.Text==16 then
                  --测试

                  str=fromAES.Text

                  key=passAES.Text --16bytes(十六个字符)

                  b=decrypt(str,key)--解密
                  resulAES.Text=b
                 else
                  print("密钥必须为16个字符")

                end
              end,
              {
                ImageView;
                layout_margin="10dp";
                -- layout_marginLeft="36dp";
                layout_width="27dp";
                ColorFilter=0xffffffff;--给图标上色
                layout_gravity="center";
                src="png/vpn_key_black.png";
                layout_height="27dp";
              };
            };
          };
          {
            CardView;

            -- layout_gravity='bottom|right';--子控件在父布局中的对齐方式
            CardElevation='3dp';--卡片阴影
            layout_width='60dp';--卡片宽度
            layout_height='60dp';--卡片高
            radius='30dp';--卡片圆角     
            layout_margin="12dp",
            layout_marginLeft="44dp",
            background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
            --  id="加密";           
            layout_gravity="center";
            {
              LinearLayout;
              layout_height="fill";
              layout_width="fill";
              id="加密AES";
              Gravity='center';
              onClick=function()
                if #passAES.Text==16 then
                  --测试

                  str=fromAES.Text

                  key=passAES.Text --16bytes(十六个字符)

                  a=encrypt(str,key)--加密
                  resulAES.Text=a
                 else
                  print("密钥必须为16个字符")

                end
              end,
              {
                ImageView;
                layout_margin="10dp";
                -- layout_marginLeft="36dp";
                layout_width="27dp";
                ColorFilter=0xffffffff;--给图标上色
                layout_gravity="center";
                src="png/lock_black.png";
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
          layout_height="match_parent";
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
              layout_height="56dp",
              --background="#ccaaee",
              Gravity="center|left",
              {
                TextView,
                layout_height="56dp",
                layout_width="52%w",
                Gravity="center|left",
                paddingLeft="40",
                textColor="#808080",
                text="",
                textSize="18sp",
              },

              {
                ImageView,
                src="img/trans_full_screen_normal",
                layout_width="0",
                layout_height="23dp",
                layout_weight="1",
                ColorFilter=0xff2c2c2c;--给图标上色
                id="FullScreen",
              },
              {
                ImageView,
                src="img/trans_copy_normal",
                layout_width="0",
                layout_height="23dp",
                layout_weight="1",
                ColorFilter=0xff2c2c2c;--给图标上色
                id="copy",
              },
              {
                ImageView,
                src="fanyi/img/trans_copy_normal",
                layout_width="0",
                layout_height="23dp",
                layout_weight="1",
                ColorFilter=文字;--给图标上色
                id="AES复制",
                onClick=function()
                  复制文本(resulAES.text)
                end
              },
            },
            {
              TextView,
              layout_width="fill",
              textColor=文字,
              -- text="加密/解密后的文本显示在此处",
              textSize="16dp",
              padding="16dp",
              layout_height="fill",
              Typeface=字体("Product2");
              id="resulAES",
              textIsSelectable=true,
            },
          },
        },
      },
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
            EditText,
            layout_width="fill",
            backgroundColor=0,
            layout_height="fill",
            textSize="16dp",
            textColor=文字色,
            id="fromURL",
            Typeface=字体("Product2");
            gravity="top",
            minLines=6,
            hint="输入要编码/解码的内容",
            padding="16dp",
            hintTextColor=文字123,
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
            background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
            --  id="加密";
            layout_gravity="center";
            {
              LinearLayout;
              layout_height="fill";
              layout_width="fill";
              id="解密URL";
              Gravity='center';
              onClick=function()

                str=fromURL.Text

                b=URLDecoder.decode(str)
                resulURL.Text=b

              end,
              {
                ImageView;
                layout_margin="10dp";
                -- layout_marginLeft="36dp";
                layout_width="27dp";
                ColorFilter=0xffffffff;--给图标上色
                layout_gravity="center";
                src="png/vpn_key_black.png";
                layout_height="27dp";
              };
            };
          };
          {
            CardView;

            -- layout_gravity='bottom|right';--子控件在父布局中的对齐方式
            CardElevation='3dp';--卡片阴影
            layout_width='60dp';--卡片宽度
            layout_height='60dp';--卡片高
            radius='30dp';--卡片圆角     
            layout_margin="12dp",
            layout_marginLeft="44dp",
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

                str=fromURL.Text

                a=URLEncoder.encode(str)
                resulURL.Text=a


              end,
              {
                ImageView;
                layout_margin="10dp";
                -- layout_marginLeft="36dp";
                layout_width="27dp";
                ColorFilter=0xffffffff;--给图标上色
                layout_gravity="center";
                src="png/lock_black.png";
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
              layout_height="56dp",
              --background="#ccaaee",
              Gravity="center|left",
              {
                TextView,
                layout_height="56dp",
                layout_width="52%w",
                Gravity="center|left",
                paddingLeft="40",
                textColor="#808080",
                text="",
                textSize="18sp",
              },

              {
                ImageView,
                src="img/trans_full_screen_normal",
                layout_width="0",
                layout_height="23dp",
                layout_weight="1",
                ColorFilter=0xff2c2c2c;--给图标上色
                id="FullScreen",
              },
              {
                ImageView,
                src="img/trans_copy_normal",
                layout_width="0",
                layout_height="23dp",
                layout_weight="1",
                ColorFilter=0xff2c2c2c;--给图标上色
                id="copy",
              },
              {
                ImageView,
                src="fanyi/img/trans_copy_normal",
                layout_width="0",
                layout_height="23dp",
                layout_weight="1",
                ColorFilter=文字;--给图标上色
                id="URL复制",
                onClick=function()
                  复制文本(resulURL.text)
                end
              },
            },
            {
              TextView,
              layout_width="fill",
              textColor=文字,
              --  text="编码/解码后的文本显示在此处",
              layout_height="fill",
              textSize="16dp",
              padding="16dp",
              paddingTop='0dp';
              Typeface=字体("Product2");
              id="resulURL",
              textIsSelectable=true,
            },
          },
        },
      },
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
            EditText,
            layout_width="fill",
            backgroundColor=0,
            layout_height="fill",
            textSize="16dp",
            textColor=文字,
            id="fromBase64",
            Typeface=字体("Product2");
            gravity="top",
            minLines=6,
            hint="输入要编码/解码的内容",
            padding="16dp",
            hintTextColor=文字123,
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
            background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
            --  id="加密";
            layout_gravity="center";
            {
              LinearLayout;
              layout_height="fill";
              layout_width="fill";
              id="解密Base64";
              Gravity='center';
              onClick=function()

                str=fromBase64.Text

                b=decode(str)
                resulBase64.Text=b

              end,
              {
                ImageView;
                layout_margin="10dp";
                -- layout_marginLeft="36dp";
                layout_width="27dp";
                ColorFilter=0xffffffff;--给图标上色
                layout_gravity="center";
                src="png/vpn_key_black.png";
                layout_height="27dp";
              };
            };
          };
          {
            CardView;

            -- layout_gravity='bottom|right';--子控件在父布局中的对齐方式
            CardElevation='3dp';--卡片阴影
            layout_width='60dp';--卡片宽度
            layout_height='60dp';--卡片高
            radius='30dp';--卡片圆角     
            layout_margin="12dp",
            layout_marginLeft="44dp",
            background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
            --  id="加密";           
            layout_gravity="center";
            {
              LinearLayout;
              layout_height="fill";
              layout_width="fill";
              id="加密Base64";
              Gravity='center';
              onClick=function()

                str=fromBase64.Text

                a=encode(str)
                resulBase64.Text=a


              end,
              {
                ImageView;
                layout_margin="10dp";
                -- layout_marginLeft="36dp";
                layout_width="27dp";
                ColorFilter=0xffffffff;--给图标上色
                layout_gravity="center";
                src="png/lock_black.png";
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
              layout_height="56dp",
              --background="#ccaaee",
              Gravity="center|left",
              {
                TextView,
                layout_height="56dp",
                layout_width="52%w",
                Gravity="center|left",
                paddingLeft="40",
                textColor="#808080",
                text="",
                textSize="18sp",
              },

              {
                ImageView,
                src="img/trans_full_screen_normal",
                layout_width="0",
                layout_height="23dp",
                layout_weight="1",
                ColorFilter=0xff2c2c2c;--给图标上色
                id="FullScreen",
              },
              {
                ImageView,
                src="img/trans_copy_normal",
                layout_width="0",
                layout_height="23dp",
                layout_weight="1",
                ColorFilter=0xff2c2c2c;--给图标上色
                id="copy",
              },
              {
                ImageView,
                src="fanyi/img/trans_copy_normal",
                layout_width="0",
                layout_height="23dp",
                layout_weight="1",
                ColorFilter=文字;--给图标上色
                id="Base64复制",
                onClick=function()
                  复制文本(resulBase64.text)
                end
              },
            },
            {
              TextView,
              layout_width="fill",
              textColor=文字,
              --text="编码/解码后的文本显示在此处",
              layout_height="fill",
              textSize="16dp",
              padding="16dp",
              paddingTop='0dp';
              Typeface=字体("Product2");
              id="resulBase64",
              textIsSelectable=true,
              hintTextColor=文字123,
            },
          },
        },
      },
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
            EditText,
            layout_width="fill",
            backgroundColor=0,
            layout_height="fill",
            textSize="16dp",
            textColor=文字,
            id="from摩斯电码",
            Typeface=字体("Product2");
            gravity="top",
            minLines=6,
            hint="输入要编码/解码的内容",
            padding="16dp",
            hintTextColor=文字123,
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
            background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
            --  id="加密";
            layout_gravity="center";
            {
              LinearLayout;
              layout_height="fill";
              layout_width="fill";
              id="解密摩斯电码";
              Gravity='center';
              onClick=function()

                str=fromBase64.Text

                b=decode(str)
                resulBase64.Text=b

              end,
              {
                ImageView;
                layout_margin="10dp";
                -- layout_marginLeft="36dp";
                layout_width="27dp";
                ColorFilter=0xffffffff;--给图标上色
                layout_gravity="center";
                src="png/vpn_key_black.png";
                layout_height="27dp";
              };
            };
          };
          {
            CardView;

            -- layout_gravity='bottom|right';--子控件在父布局中的对齐方式
            CardElevation='3dp';--卡片阴影
            layout_width='60dp';--卡片宽度
            layout_height='60dp';--卡片高
            radius='30dp';--卡片圆角     
            layout_margin="12dp",
            layout_marginLeft="44dp",
            background=io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a");
            --  id="加密";           
            layout_gravity="center";
            {
              LinearLayout;
              layout_height="fill";
              layout_width="fill";
              id="加密摩斯电码";
              Gravity='center';
              onClick=function()

                str=fromBase64.Text

                a=encode(str)
                resulBase64.Text=a


              end,
              {
                ImageView;
                layout_margin="10dp";
                -- layout_marginLeft="36dp";
                layout_width="27dp";
                ColorFilter=0xffffffff;--给图标上色
                layout_gravity="center";
                src="png/lock_black.png";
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
          layout_height="fill",
          background=卡片;
          layout_margin="18dp",
          id="resul摩斯电码CardView",
          {
            LinearLayout,
            orientation="vertical",
            layout_width="match_parent",
            layout_height="fill",
            {
              LinearLayout,
              orientation="horizontal",
              layout_width="fill",
              layout_height="56dp",
              --background="#ccaaee",
              Gravity="center|left",
              {
                TextView,
                layout_height="56dp",
                layout_width="52%w",
                Gravity="center|left",
                paddingLeft="40",
                textColor="#808080",
                text="",
                textSize="18sp",
              },

              {
                ImageView,
                src="img/trans_full_screen_normal",
                layout_width="0",
                layout_height="23dp",
                layout_weight="1",
                ColorFilter=0xff2c2c2c;--给图标上色
                id="FullScreen",
              },
              {
                ImageView,
                src="img/trans_copy_normal",
                layout_width="0",
                layout_height="23dp",
                layout_weight="1",
                ColorFilter=0xff2c2c2c;--给图标上色
                id="copy",
              },
              {
                ImageView,
                src="fanyi/img/trans_copy_normal",
                layout_width="0",
                layout_height="23dp",
                layout_weight="1",
                ColorFilter=文字;--给图标上色
                id="摩斯电码复制",
                onClick=function()
                  复制文本(resul摩斯电码.text)
                end
              },
            },
            {
              TextView,
              layout_width="fill",
              textColor=文字,
              --text="编码/解码后的文本显示在此处",
              layout_height="fill",
              textSize="16dp",
              padding="16dp",
              paddingTop='0dp';
              Typeface=字体("Product2");
              id="resul摩斯电码",
              textIsSelectable=true,
              hintTextColor=文字123,
            },
          },
        },
      },
    },

  };

}))
function 波纹(id,颜色)
  import "android.content.res.ColorStateList"local attrsArray = {android.R.attr.selectableItemBackgroundBorderless}
  local typedArray =activity.obtainStyledAttributes(attrsArray)
  ripple=typedArray.getResourceId(0,0)
  Pretend=activity.Resources.getDrawable(ripple)
  Pretend.setColor(ColorStateList(int[0].class{int{}},int{颜色}))
  id.setBackground(Pretend.setColor(ColorStateList(int[0].class{int{}},int{颜色})))
end
波纹(解密,0xFF7F7F7F)
波纹(加密,0xFF7F7F7F)
波纹(解密AES,0xFF7F7F7F)
波纹(加密AES,0xFF7F7F7F)
波纹(解密URL,0xFF7F7F7F)
波纹(加密URL,0xFF7F7F7F)
波纹(解密Base64,0xFF7F7F7F)
波纹(加密Base64,0xFF7F7F7F)
波纹(解密摩斯电码,0xFF7F7F7F)
波纹(加密摩斯电码,0xFF7F7F7F)
波纹(RC4复制,0xFF7F7F7F)
波纹(AES复制,0xFF7F7F7F)
波纹(URL复制,0xFF7F7F7F)
波纹(Base64复制,0xFF7F7F7F)
波纹(摩斯电码复制,0xFF7F7F7F)
波纹(share,0xFF7F7F7F)
波纹(window1,0xFF7F7F7F)
波纹(window2,0xFF7F7F7F)
波纹(window3,0xFF7F7F7F)
波纹(window4,0xFF7F7F7F)
波纹(window5,0xFF7F7F7F)
波纹(window6,0xFF7F7F7F)
波纹(generate,0xFF7F7F7F)
x=false
activity.ActionBar.setDisplayHomeAsUpEnabled(true)--true打开,false关闭
onOptionsItemSelected=function()--点击事件
  activity.finish()--关闭当前窗口
end

function dp2px(dpValue)
  local scale = activity.getResources().getDisplayMetrics().scaledDensity
  return dpValue * scale + 0.5
end
--控件边框(from,dp2px("8"),"#00000000","#FFE0E0E0")--id，度数，内框透明，边框颜色
--控件边框(resulAESCardView,dp2px("8"),"#00000000","#FFE0E0E0")--id，度数，内框透明，边框颜色
--按钮切换界面
window1.onClick=function()
  slide.showPage(0)
end
window2.onClick=function()
  slide.showPage(1)
end
window3.onClick=function()
  slide.showPage(2)
end
window4.onClick=function()
  slide.showPage(3)
end
window5.onClick=function()
  slide.showPage(4)
end
window6.onClick=function()
  slide.showPage(5)
end
--设置滑动条&字体颜色
appp=activity.getWidth()
local kuan=appp/5.5
slide.setOnPageChangeListener(PageView.OnPageChangeListener{
  onPageScrolled=function(a,b,c)
    huat.setX(kuan*(b+a))
    if c==0 then
      if a==0 then
        tittle0.setTextColor(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")))
        tittle1.setTextColor(0xFF7F7F7F)
        tittle2.setTextColor(0xFF7F7F7F)
        tittle3.setTextColor(0xFF7F7F7F)
        tittle4.setTextColor(0xFF7F7F7F)
        tittle5.setTextColor(0xFF7F7F7F)
       elseif a==1 then
        tittle0.setTextColor(0xFF7F7F7F)
        tittle1.setTextColor(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")))
        tittle2.setTextColor(0xFF7F7F7F)
        tittle3.setTextColor(0xFF7F7F7F)
        tittle4.setTextColor(0xFF7F7F7F)
        tittle5.setTextColor(0xFF7F7F7F)
       elseif a==2 then
        tittle0.setTextColor(0xFF7F7F7F)
        tittle1.setTextColor(0xFF7F7F7F)
        tittle2.setTextColor(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")))
        tittle3.setTextColor(0xFF7F7F7F)
        tittle4.setTextColor(0xFF7F7F7F)
        tittle5.setTextColor(0xFF7F7F7F)
       elseif a==3 then
        tittle0.setTextColor(0xFF7F7F7F)
        tittle1.setTextColor(0xFF7F7F7F)
        tittle2.setTextColor(0xFF7F7F7F)
        tittle3.setTextColor(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")))
        tittle4.setTextColor(0xFF7F7F7F)
        tittle5.setTextColor(0xFF7F7F7F)
       elseif a==4 then
        tittle0.setTextColor(0xFF7F7F7F)
        tittle1.setTextColor(0xFF7F7F7F)
        tittle2.setTextColor(0xFF7F7F7F)
        tittle3.setTextColor(0xFF7F7F7F)
        tittle4.setTextColor(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")))
        tittle5.setTextColor(0xFF7F7F7F)
        elseif a==5 then
        tittle0.setTextColor(0xFF7F7F7F)
        tittle1.setTextColor(0xFF7F7F7F)
        tittle2.setTextColor(0xFF7F7F7F)
        tittle3.setTextColor(0xFF7F7F7F)
        tittle4.setTextColor(0xFF7F7F7F)
        tittle5.setTextColor(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/其他部件强调色储存.xml"):read("*a")))
      end
    end
  end})
function 字符md5值(str)
  import "java.security.MessageDigest"
  import "android.text.TextUtils"
  import "java.lang.StringBuffer"
  sb=StringBuffer();
  import "java.lang.Byte"
  md5=MessageDigest.getInstance("md5")
  import "java.lang.Byte"
  bytes =md5.digest(String(str).getBytes())
  result=""
  by=luajava.astable(bytes)
  for k,n in ipairs(by) do
    import "java.lang.Integer"
    temp = Integer.toHexString(n & 255);

    if #temp == 1 then
      sb.append("0")
    end
    sb.append(temp);
  end
  return sb
end
generate.onClick=function()
  resultresult.Text=(字符md5值(edit.text))
end

Sideslip.onClick=function(v)
  activity.finish()
  --相当于FusionAPP的退出页面与退出程序
end
activity.ActionBar.hide()
波纹(Sideslip,0xFF7F7F7F)
-- 波纹(bc,0xFF7F7F7F)
--波纹(menu,0xFF7F7F7F)

import "com.nirenr.Color"
import "android.graphics.Color"
--menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
--Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

local a =
{
  ["a"]=".-",
  ["b"]="-...",
  ["c"]="-.-.",
  ["d"]="-..",
  ["e"]=".",
  ["f"]="..-.",
  ["g"]="--.",
  ["h"]="....",
  ["i"]="..",
  ["j"]=".---",
  ["k"]="-.-",
  ["l"]=".-..",
  ["m"]="--",
  ["n"]="-.",
  ["o"]="---",
  ["p"]=".--.",
  ["q"]="--.-",
  ["r"]=".-.",
  ["s"]="...",
  ["t"]="-",
  ["u"]="..-",
  ["v"]="...-",
  ["w"]=".--",
  ["x"]="-..-",
  ["y"]="-.--",
  ["z"]="--..",
  ["A"]=".-",
  ["B"]="-...",
  ["C"]="-.-.",
  ["D"]="-..",
  ["E"]=".",
  ["F"]="..-.",
  ["G"]="--.",
  ["H"]="....",
  ["I"]="..",
  ["J"]=".---",
  ["K"]="-.-",
  ["L"]=".-..",
  ["M"]="--",
  ["N"]="-.",
  ["O"]="---",
  ["P"]=".--.",
  ["Q"]="--.-",
  ["R"]=".-.",
  ["S"]="...",
  ["T"]="-",
  ["U"]="..-",
  ["V"]="...-",
  ["W"]=".--",
  ["X"]="-..-",
  ["Y"]="-.--",
  ["Z"]="--..",
  ["1"]=".----",
  ["2"]="..---",
  ["3"]="...--",
  ["4"]="....-",
  ["5"]=".....",
  ["6"]="-....",
  ["7"]="--...",
  ["8"]="---..",
  ["9"]="----.",
  ["0"]="-----",
  ["."]=".-.-.-",
  [":"]="---...",
  [","]="--..--",
  [";"]="-.-.-.",
  ["?"]="..--..",
  ["="]="-...-",
  [" "]="..--.--",
  ["'"]=".----.",
  ["/"]="-..-.",
  ["!"]="-.-.--",
  ["-"]="-....-",
  ["_"]="..--.-",
  ['"']=".-..-.",
  ["("]="-.--.",
  ["%"]="..-.....",
  [")"]="-.--.-",
  ["+"]="..--.--",
}

local b =
{
  [".-"]="a",
  ["-..."]="b",
  ["-.-."]="c",
  ["-.."]="d",
  ["."]="e",
  ["..-."]="f",
  ["--."]="g",
  ["...."]="h",
  [".."]="i",
  [".---"]="j",
  ["-.-"]="k",
  [".-.."]="l",
  ["--"]="m",
  ["-."]="n",
  ["---"]="o",
  [".--."]="p",
  ["--.-"]="q",
  [".-."]="r",
  ["..."]="s",
  ["-"]="t",
  ["..-"]="u",
  ["...-"]="v",
  [".--"]="w",
  ["-..-"]="x",
  ["-.--"]="y",
  ["--.."]="z",
  [".-"]="A",
  ["-..."]="B",
  ["-.-."]="C",
  ["-.."]="D",
  ["."]="E",
  ["..-."]="F",
  ["--."]="G",
  ["...."]="H",
  [".."]="I",
  [".---"]="J",
  ["-.-"]="K",
  [".-.."]="L",
  ["--"]="M",
  ["-."]="N",
  ["---"]="O",
  [".--."]="P",
  ["--.-"]="Q",
  [".-."]="R",
  ["..."]="S",
  ["-"]="T",
  ["..-"]="U",
  ["...-"]="V",
  [".--"]="W",
  ["-..-"]="X",
  ["-.--"]="Y",
  ["--.."]="Z",
  [".----"]="1",
  ["..---"]="2",
  ["...--"]="3",
  ["....-"]="4",
  ["....."]="5",
  ["-...."]="6",
  ["--..."]="7",
  ["---.."]="8",
  ["----."]="9",
  ["-----"]="0",
  [".-.-.-"]=".",
  ["---..."]=":",
  ["--..--"]=",",
  ["-.-.-."]=";",
  ["..--.."]="?",
  ["-...-"]="=",
  ["..--.--"]=" ",
  [".----."]="'",
  ["-..-."]="/",
  ["-.-.--"]="!",
  ["-....-"]="-",
  ["..--.-"]="_",
  [".-..-."]='"',
  ["-.--."]="(",
  ["..-....."]="%",
  ["-.--.-"]=")",
  ["..--.--"]="+",
}
import "android.text.TextWatcher"

加密摩斯电码.onClick=function()
  --if #from.text~=0 then
    pcall(function()
      local h = ""
      local i = " "
      local c = from摩斯电码.Text
      local d = #c
      for e=1,d do
        local f = string.sub(c,e,e)
        local g = a[f]
        h =table.concat({h,i,g})
        resul摩斯电码.setText(h)
      end
      o()
    end)
  -- else
    --print("输入为空！")
 -- end
end

解密摩斯电码.onClick=function()
  --if #from.text~=0 then
    pcall(function()
      local h = ""
      local i = " "
      local c = from摩斯电码.Text

      local d = String(c:match(" (.+)")).split(i)
      for e=0,#d-1 do
        if b[d[e]] == nil then
         else
          local g = b[d[e]]
          h = h..g
          resul摩斯电码.setText(h)
        end
      end
      o()

    end)
   --else
   -- print("输入为空！")
 -- end
end
function o()
  
end
function TextChanged(v)
  return TextWatcher{
    onTextChanged=function(n)
      o()
    end}
end

--from.addTextChangedListener(TextChanged(from))
if 夜间模式=="打开" then
  
  else
  import "com.nirenr.Color"
import "android.graphics.Color"
--menu1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))
Sideslip1.setColorFilter(Color.parseColor(io.open("/data/data/"..activity.getPackageName().."/顶栏部件颜色储存.xml"):read("*a")))

  end