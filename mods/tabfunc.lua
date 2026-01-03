import "mods/Base64"
import "mods/ying"
import "http"

function 运行代码含读取文件(路径)
  loadstring(io.open(activity.getLuaDir().."/"..路径):read("*a"))()
  end
function 运行代码(text)
  if text~=nil then
    loadstring(text)()
   else
    print("点击了错误的项目")
  end
end
--print("error")
function createShortcut(m)
  import "android.view.animation.Animation$AnimationListener"
  import "android.graphics.BitmapFactory"
  import "android.content.Context"
  import "android.content.Intent"
  import "android.app.NotificationManager"
  import "android.widget.LinearLayout"
  import "android.content.IntentFilter"
  import "android.net.Uri"
  import "android.content.ComponentName"
  import "android.content.IntentSender"
  import "android.content.ServiceConnection"
  import "android.content.pm.ShortcutInfo"
  import "android.content.pm.ShortcutManager"
  import "android.graphics.drawable.Icon"
  import "android.content.ComponentName"
  local intent = Intent("android.intent.action.MAIN");
  intent.addCategory("android.intent.category.DEFAULT");
  intent.setComponent(ComponentName(activity.getPackageName(),"com.androlua.Main"));
  intent.setData(Uri.parse(""..tostring(m)))
  if (Build.VERSION.SDK_INT >= 22) then
    intent.addFlags(524288);
    intent.addFlags(0x08000000);
  end
  if (Build.VERSION.SDK_INT >= 26) then
    xpcall(function()
      activity.getSystemService("shortcut").requestPinShortcut(ShortcutInfo.Builder(activity, m).setIcon(Icon.createWithResource(activity,R.drawable.icon)).setShortLabel(m).setIntent(intent).build(),nil);
      end,function(e)
      print("添加快捷方式出错")
    end)
   else
    local intent2 = Intent("com.android.launcher.action.INSTALL_SHORTCUT");
    local fromContext = Intent.ShortcutIconResource.fromContext(activity, 0x7f010000);
    intent2.putExtra("android.intent.extra.shortcut.NAME", m);
    intent2.putExtra("android.intent.extra.shortcut.INTENT", intent);
    intent2.putExtra("duplicate", 0);
    intent2.putExtra("android.intent.extra.shortcut.ICON_RESOURCE", fromContext);
    intent2.putExtra("android.intent.extra.shortcut.ICON", BitmapFactory.decodeResource(activity.getApplicationContext().getResources(),R.drawable.icon));
    activity.sendBroadcast(intent2);
    print("已添加快捷方式")
  end
end
状态栏颜色=顶栏顶栏
状态栏高度=activity.getResources().getDimensionPixelSize(luajava.bindClass("com.android.internal.R$dimen")().status_bar_height)
状态栏遮罩色="#70000000"
日常应用={
  "查快递",
  "时间屏幕",
  "阅文",
  "图颜文",
  -- "垃圾分类查询",
  "历史上的今天",
  "做决定",
  "汉语词典",
  "新华字典",
  "单位换算",
  "日期推算",
  --  "记事本",
  "记事本",
  "记事本2",
  --"汇率转换",
  "空文件清理",
  "随机数生成",
  "翻译",
  "在线工具",
}
计算应用={
  "幂运算",
  "三角函数",
  "弧度角度转换",
  "进制转换",
  }
其他应用={
  "计算工具",
  "尺子",
  "指南针",
  --"一言",
}
极客应用={
  "网页转应用",
  "短链接生成",
  "归属地查询",
  "Lua代码调试",
  "生成卡密系统",
  "网页取源",
  "引流神器",
  "布局助手",
  "Shell命令执行",
  "文字加密解密",
  "查看手机信息",
  "应用管理",
  --"IP地址查询",
  "分贝仪",
  "视频取音频",
  "ROM仓库",
}
第三方应用={
  "AV号、BV号互转",
  --分割线
  "QQ靓号注册",
  "QQ蓝色说说制作",
}
图片应用={
  "文字转图",
  "表情制作",
  "取色器",
  "保存桌面壁纸",
  "二维码工具",
  "图片转Base64",
  "氢壁纸",
  "原生氢壁纸",
  "图片拼接",
  "应用宣传图制作",
  "九宫格切图",
  "图片转链接",
  "纯色图生成",
}
有趣应用={
  "藏头诗生成",
  "简体/繁体/火星文转换",
  "震动器",
  "贪吃蛇",
  "文字转语音",
  "打字板",
  "特殊文本生成",
  "迷宫生成",
  "抽象话生成",
  "画板",
  "狗屁不通文章生成器",
  "营销号文章生成器",
  "支付宝语音生成",
  "飞机大战",
  "摩斯电码手电筒",
}
ROM={"ViperOS","AIM","NitrogenOS","SudaMod","AEX","Resurrectionremix","LineageOS","Mokee","第三方Flyme","Flyme","Pixelexperience","MIUI原版","MIUI香港版","MIUI俄罗斯版","MIUI波兰版","MIUI意大利版","MIUI国际版","MIUI历史包","SereinOS","SuperiorOS","Havoc-OS","AOSiP","dotOS","Cosmic-OS","SlimRom","XPerience","DarkNess OS","aicp OS","魔趣 OS","Suda OS","RR OS","极光ROM"}
在线工具={"表情包制作","网页源代码查看","Mikutap","解锁小米手机","网页制作","解密工具","QQAPI智能调用系统","网址缩短","火星文转换器","藏头诗生成","拆字","拷贝兔","logo制作","2048","质感图标生成器","在线取色器","BING","历史地图","PDCICONS","草料二维码","在线电脑","小日历","烟花模拟器","百度云盘搜索引擎","图宝","编程源码","账号解封","QQ网名生成","签名在线生成","小视频","图片压缩","图片放大","最火帽子制作","泼辣修图","在线PS","临时网盘","网址缩短","PDF格式转换","文件转换器","表情包制作","装逼截图","装逼神器","装逼图片生成","文字转二维码","彩色二维码生成","艺术字体生成","书法字体转换器","小说素材生成","QQ强行聊天","阴阳历转换","快递单号查询","微信个性昵称生成","windows93","滑稽"}

--on_pickedup=日常应用..极客应用..第三方应用..有趣应用..其他应用
function runfunc(v)

  local tabfunc={}
  --if qwe==1 then
  tabfunc["计算工具"]=[[activity.newActivity('jisuan')]]--已被加入
  tabfunc["翻译"]=[[打开页面('fanyi/main',翻译背景LinearLayout)]]--已被加入
  tabfunc["尺子"]=[[activity.newActivity('se')]]--已被加入
  tabfunc["指南针"]=[[activity.newActivity('zhi')]]--已被加入
  tabfunc["特殊文本生成"]=[[activity.newActivity('wen')]]--已被加入
  tabfunc["文字加密解密"]=[[activity.newActivity('rc4')]]--已被加入
  tabfunc["迷宫生成"]=[[activity.newActivity('migong')]]--已被加入
  tabfunc["记事本"]=[[showDataDialog("Collection","记事本")]]--已被加入
  tabfunc["保存桌面壁纸"]=[[打开页面('bizhi',保存桌面壁纸背景LinearLayout)]]--已被加入
  tabfunc["贪吃蛇"]=[[activity.newActivity('shi')]]--已被加入
  tabfunc["查看手机信息"]=[[activity.newActivity('xi')]]--已被加入
  tabfunc["应用管理"]=[[activity.newActivity('wmaine')]]--ying/applist--已被加入
  tabfunc["取色器"]=[[activity.newActivity('quse')]]--已被加入

  --  tabfunc["bilibili工具"]=[[activity.newActivity('bilibili2')]]

  tabfunc["Shell命令执行"]=[[输入对话框("Shell命令执行",
  "输入命令...",
  function()
    if #edit.text==0 then
    print("没有内容")
  else
os.execute(edit.Text)
end
  end,
  "",
  function(v)end)]]--已被加入
  tabfunc["查快递"]=[[输入对话框("查快递",
  "订单号",
  function()
if #edit.text==0 then
    print("没有内容")
  else
  链接=("https://m.kuaidihelp.com/express/queryResult?word="..edit.text.."+")
     加载(链接)
     end
  end,
  "",
  function(v)end)]]--已被加入
  tabfunc["时间屏幕"]=[[activity.newActivity('dujit')]]--已被加入
  tabfunc["阅文"]=[[activity.newActivity('one')]]--已被加入
  tabfunc["引流神器"]=[[引流神器()]]--已被加入
  tabfunc["随机数生成"]=[[activity.newActivity('tianchi')]]--已被加入
  tabfunc["图颜文"]=[[activity.newActivity('tuyuanwen')]]--已被加入
  --tabfunc["计算器"]=[[activity.newActivity('jisuan')]]
  tabfunc["二维码工具"]=[[activity.newActivity('tongzhi')]]--已被加入
  tabfunc["日期推算"]=[[activity.newActivity('riqi2')]]--已被加入
  tabfunc["打字板"]=[[activity.newActivity('dazi')]]--已被加入
  tabfunc["生成卡密系统"]=[[activity.newActivity('km')]]--已被加入
  tabfunc["垃圾分类查询"]=[[activity.newActivity('lj')]]--已被加入
  tabfunc["网页取源"]=[[输入对话框("网页取源",
  "网页链接",
  function()
if #edit.text==0 then
    print("没有内容")
  else
  加载("view-source:"..edit.text)
     end
  end,
  "",
  function(v)end]]--已被加入
  tabfunc["Lua代码调试"]=[[打开页面('ide',Lua代码调试背景LinearLayout)]]--已被加入
  tabfunc["布局助手"]=[[activity.newActivity('buju/main')]]--已被加入
  tabfunc["归属地查询"]=[==[传入数据={标题="归属地查询",
    列表={"归属地","卡类型","运营商","区号","邮编"},
    hint="输入手机号码",
    事件=function (v)
      if #phone_number.text==0 then
        print("没有内容")
       else
        链接="http://www.sjgsd.com/n/?q="..phone_number.text.."&s=200318"
        Http.get(链接,function(c,n)
          if c==200 then
            归属地=n:match([[归属地：</span>(.-)<br />]])
            卡类型=n:match([[卡类型：</span>(.-)<br />]])
            运营商=n:match([[运营商：</span>(.-)<br />]])
            区号=n:match([[区号：</span>(.-)<br />]])
            邮编=n:match([[邮编：</span>(.-)<br />]])
            列表2={归属地,卡类型,运营商,区号,邮编}
显示内容(列表2)
           else
            print("查询失败")
          end
        end)
      end
    end,
  }
  打开页面('cha',查询页背景LinearLayout)]==]--已被加入
  tabfunc["文字转语音"]=[[activity.newActivity('zhuan')]]--已被加入
  tabfunc["震动器"]=[[activity.newActivity("zhen")]]--已被加入
  tabfunc["做决定"]=[[打开页面("jue",做决定背景LinearLayout)]]--已被加入
  tabfunc["表情制作"]=[[activity.newActivity("biaoqing/main")]]--已被加入
  --tabfunc["一言"]=[[activity.newActivity("a_brief_remark.lua")]]--已被加入
  tabfunc["短链接生成"]=[=[传入数据={
    标题="短链接生成",
    hint=[[长链接]],
    是否为双按钮模式=false,
    单按钮的点击事件=function()
      import "java.net.URLEncoder"
      内容23=URLEncoder.encode(fromURL.text)
      链接="http://api.ft12.com/api.php?url="..内容23.."&apikey=13522821932@d214e382381538d86178ff3aa4e462f6"

      --使用Http访问该网站，获取网页源码
      Http.get(链接,nil,'utf8',nil,function(状态码,网页源码)
        --判断返回状态码，确定网站的正常运行
        if 状态码 ==200 then

          resulURL.setText(网页源码)
         else
        end
      end)
    end,
  }
  打开页面("bv2av",转换页背景LinearLayout)]=]--已被加入
  tabfunc["网页转应用"]=[[activity.newActivity("mods/wangyezhuanyingyong/main.lua")]]--已被加入 activity.newActivity("mods/wangyezhuanyingyong/main.lua")
  tabfunc["新华字典"]=[==[传入数据={标题="新华字典",
    hint="要查询的字",
    列表={"拼音","部首","笔画","结构","笔顺","英文","五笔"},
    事件=function (v)
      if #phone_number.text==0 then
        print("没有内容")
       else
        import "java.net.URLEncoder"
        内容=URLEncoder.encode(phone_number.text)
        链接="https://www.zdic.net/hans/"..内容
        Http.get(链接,function(c,n)
          if c==200 then
            拼音=n:match([[<p><span class="z_ts2">拼音</span> <span class="z_d song">(.-)<span]])
            注音=n:match([[<p><span class="z_ts2">注音</span> <span class="z_d song">(.-)<span]])
            拼音=(拼音.."注音："..注音)
            部首=n:match([[" target="_blank">  (.-)</a></p>]])
            笔画=n:match([[总笔画</span>  (.-)</p>]])
            部外=n:match([[部外</span>  (.-)</p>]])
            --统一码=n:match([[<p><span class="z_ts3">统一码</span> (.-)<span class="z_ts2">笔顺</span>]])
            print(拼音,部首,笔画,结构,笔顺)
            列表2={拼音,部首,笔画,"","","",""}
            显示内容(列表2)

           else
            print("查询失败")
          end
        end)
        链接2="https://api.jisuapi.com/zidian/word?appkey=669ae211c1468c30&word="..内容
        Http.get(链接2,function(c2,n2)
          -- if c==200 then
          结构=n2:match([[jiegou":"(.-)"]])
          笔顺=n2:match([[bishun":"(.-)"]])
          英文=n2:match('english":(.-),"explain')
          五笔=n2:match([[wubi":"(.-)"]])
          a=n2:match('content":"(.-)"')
          -- 解释m.text=("解释："..解释)
          -- a="啊♂啊啊♂"
          解释="解释:"
          for i=1 , utf8.len(a) do
            if utf8.sub(a,i,i)=="n" then
             elseif utf8.sub(a,i,i)==[[\]] then
             else
              解释=解释..utf8.sub(a,i,i)
            end
            -- print(utf8.sub(a,i,i))
          end
          列表2={拼音,部首,笔画,结构,笔顺,英文,五笔}
          显示内容(列表2)
          --统一码=("统一码："..n2)
          --[[  else
              print("查询失败")
            end]]
        end)
      end
    end,
  }
  打开页面('cha',查询页背景LinearLayout)]==]--已被加入
  tabfunc["单位换算"]=[[打开页面("dianwei")]]--已被加入
  tabfunc["汉语词典"]=[==[传入数据={标题="汉语词典",
    hint="要查询的词",
    列表={"拼音","内容","例子","出自","近义词","反义词"},
    事件=function (v)
if #phone_number.text==0 then
          print("没有内容")
         else
          import "java.net.URLEncoder"
          内容=URLEncoder.encode(phone_number.text)          
          链接2="https://api.jisuapi.com/cidian/word?appkey=669ae211c1468c30&word="..内容
          Http.get(链接2,function(c2,n2)
            -- if c==200 then
            拼音=n2:match([[pinyin":"(.-)"]])
                        出自=n2:match([[comefrom":(.-),]])
           if 出自=="null" then
              出自="无出自"
                          end
            近义词=n2:match([[jin":"(.-)"]])
           if 近义词=="" then
              近义词="无反义词"
                          end
            反义词=n2:match([[fan":"(.-)"]])
            if 反义词=="" then
              反义词="无反义词"
                          end
            a=n2:match([[example":"(.-)"]])
            --例子m.text=("例子："..例子)
                        if a then
例子="例子:\n    "
            for i=1 , utf8.len(a) do
              if utf8.sub(a,i,i)=="<" then
                elseif utf8.sub(a,i,i)==[[>]] then
                elseif utf8.sub(a,i,i)==[[<]] then
                elseif utf8.sub(a,i,i)==[[l]] then
                elseif utf8.sub(a,i,i)==[[i]] then
                elseif utf8.sub(a,i,i)==[[p]] then
                elseif utf8.sub(a,i,i)==[[\]] then
                elseif utf8.sub(a,i,i)==[[/]] then
                elseif utf8.sub(a,i,i)==[[b]] then
                elseif utf8.sub(a,i,i)==[[r]] then
                例子=例子.."\n"
                else
                例子=例子..utf8.sub(a,i,i)
                end
             -- print(utf8.sub(a,i,i))
            end
          end

            a=n2:match([[<\/p>","content":"(.-)”<\/p><\/li>","comefrom]])
           -- a=a:match([[(.-)]])
            --内容2.text=("内容："..内容)
            内容="内容:\n"
                 for i=1 , utf8.len(a) do
              if utf8.sub(a,i,i)=="<" then
           --     例子=例子.."\n"
                elseif utf8.sub(a,i,i)==[[>]] then
                elseif utf8.sub(a,i,i)==[[<]] then
                elseif utf8.sub(a,i,i)==[[l]] then
                elseif utf8.sub(a,i,i)==[[i]] then
                elseif utf8.sub(a,i,i)==[[p]] then                
                elseif utf8.sub(a,i,i)==[[\]] then
                elseif utf8.sub(a,i,i)==[[/]] then
                else
                内容=内容..utf8.sub(a,i,i)
                end
             -- print(utf8.sub(a,i,i))
            end
列表2={拼音,内容,例子,出自,近义词,反义词}
显示内容(列表2)
            --其他信息m.text=("统一码："..n2)
            --[[  else-
              print("查询失败")
            end]]
          end)
        end
    end,
  }
  打开页面('cha',查询页背景LinearLayout)]==]--已被加入
  tabfunc["简体/繁体/火星文转换"]=[[打开页面("huoxinwen",简体繁体火星文转换背景LinearLayout)]]--已被加入
  tabfunc["图片转Base64"]=[[图片转Base64()]]--已被加入
  tabfunc["藏头诗生成"]=[[打开页面("cangtoushi",藏头诗生成背景LinearLayout)]]--已被加入
  --tabfunc["汇率转换"]=[[打开页面("huilu")]]--已被加入
  tabfunc["历史上的今天"]=[[activity.newActivity("lishi")]]--已被加入
  tabfunc["抽象话生成"]=[[activity.newActivity("mods/chouxianghua/main.lua")]]--已被加入
  tabfunc["文字转图"]=[[activity.newActivity("wenzizuantu",{"文字转图"})]]--已被加入
  tabfunc["IP地址查询"]=[[activity.newActivity("ipcha")]]--已被加入
  -- tabfunc["视频嗅探"]=[[activity.newActivity("shiping")]]--已被加入
  tabfunc["氢壁纸"]=[[activity.newActivity("qingbizhi")]]--已被加入
  tabfunc["原生氢壁纸"]=[[activity.newActivity("yuanshenqingbizhi")]]--已被加入
  tabfunc["画板"]=[[打开页面("huaban",画板背景LinearLayout)]]--已被加入
  tabfunc["狗屁不通文章生成器"]=[[activity.newActivity("mods/wenzhangshenchen/main.lua")]]--已被加入
  tabfunc["图片拼接"]=[[打开页面("image_mosaic",图片拼接背景LinearLayout)]]--已被加入
  tabfunc["分贝仪"]=[[activity.newActivity("decibel_meter")]]--已被加入
  tabfunc["空文件清理"]=[[空文件清理()]]--已被加入
  tabfunc["营销号文章生成器"]=[[打开页面("2wenzhangshenchen",营销号文章生成器背景LinearLayout)]]--已被加入
  tabfunc["记事本2"]=[[打开页面("jishiben",记事本背景LinearLayout)]]--已被加入
  tabfunc["应用宣传图制作"]=[[activity.newActivity("mods/xuancuantu/main.lua")]]--已被加入
  tabfunc["飞机大战"]=[[activity.newActivity("mods/feiji/main.lua")]]--已被加入
  tabfunc["摩斯电码手电筒"]=[[activity.newActivity("shoudian")]]--已被加入
  tabfunc["九宫格切图"]=[[九宫格切图来自QK工具箱2()]]--已被加入
  tabfunc["视频取音频"]=[[视频取音频()]]--已被加入
  tabfunc["图片转链接"]=[[图片转链接()]]--已被加入
  tabfunc["在线工具"]=[[activity.newActivity('mods/fenglei',{"在线工具"})]]--已被加入
  tabfunc["ROM仓库"]=[[activity.newActivity('mods/fenglei',{"ROM仓库"})]]--已被加入
  tabfunc["纯色图生成"]=[[打开页面('cunsetu')]]--已被加入
tabfunc["幂运算"]=[[运行代码含读取文件("mods/jisuan/jisuan1.lua")]]--已被加入
  tabfunc["三角函数"]=[[运行代码含读取文件("mods/jisuan/jisuan2.lua")]]--已被加入
  tabfunc["弧度角度转换"]=[[运行代码含读取文件("mods/jisuan/jisuan3.lua")]]--已被加入
  tabfunc["进制转换"]=[[打开页面("jinzhi",进制转换背景LinearLayout)]]--已被加入
  --分割线
  tabfunc["AV号、BV号互转"]=[=[传入数据={
    标题="AV号、BV号互转",
    hint=[[AV号或BV号，不加"av"或"bv"]],
    是否为双按钮模式=true,
    双按钮中的第一个的点击事件=function()
            内容23=fromURL.text
            链接="https://api.bilibili.com/x/web-interface/archive/stat?bvid="..内容23

            --使用Http访问该网站，获取网页源码
            Http.get(链接,function(状态码,网页源码)
              --判断返回状态码，确定网站的正常运行
              -- if 状态码 ==200 then
              --   复制文本(网页源码)
              封面链接=网页源码:match([[aid":(.-),]])
              resulURL.setText(封面链接)
              --   cgpng.setImageBitmap(loadbitmap(封面链接))
              -- else
              --end
            end)
          end,
          双按钮中的第二个的点击事件=function()
            内容23=fromURL.text
            链接="https://api.bilibili.com/x/web-interface/view?aid="..内容23

            --使用Http访问该网站，获取网页源码
            Http.get(链接,function(状态码,网页源码)
              --判断返回状态码，确定网站的正常运行
              -- if 状态码 ==200 then
              --   复制文本(网页源码)
              封面链接=网页源码:match([[data":{"bvid":"(.-)"]])
              resulURL.setText(封面链接)
              --   cgpng.setImageBitmap(loadbitmap(封面链接))
              -- else
              --end
            end)


          end,
    }
    打开页面("bv2av",转换页背景LinearLayout)]=]--已被加入
  --分割线
  tabfunc["QQ靓号注册"]=[[加载("https://ssl.zc.qq.com/v3/index-chs.html?type=3")]]--已被加入
  tabfunc["QQ蓝色说说制作"]=[[输入对话框("QQ蓝色说说制作",
  "输入要制作的内容...",
  function()
 if #edit.text==0 then
    print("没有内容")
  else
  --先导入包
import "android.content.*"
activity.getSystemService(Context.CLIPBOARD_SERVICE).setText("{uin:0,nick:"..edit.Text..",who:1}")
print("已复制")
end
  end,
  "",
  function(v)end)]]--已被加入
  --end
  return tabfunc[v]

end
function 图片转链接()
  local intent= Intent(Intent.ACTION_PICK)
  intent.setType("image/*")
  this.startActivityForResult(intent, 1)
  --选择图片回调
  function onActivityResult(requestCode,resultCode,intent)
    if intent then
      local cursor =this.getContentResolver ().query(intent.getData(), nil, nil, nil, nil)
      cursor.moveToFirst()
      local idx = cursor.getColumnIndex(MediaStore.Images.ImageColumns.DATA)
      local filepath = cursor.getString(idx)
      import "java.io.File"
      --   import "data/user"
      --[[local a2,b2,c2 = http.upload("https://apis.yum6.cn/api/5bd828881f92b",filepath)
      import "android.content.*"
            activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(a)]]
      local a,b,c = http.upload("http://pic.sogou.com/pic/upload_pic.jsp",{name="pic_path",filename="icon.png"},{file=filepath})
      if c==200 then
        --普通对话框
        qweasd=AlertDialog.Builder(this)
        .setTitle("成功")
        .setMessage("图片链接:"..tostring(a))
        --.setNeutralButton("中立",nil)
        .setNegativeButton("确定",nil)
        .setPositiveButton("复制",{onClick=function()
            import "android.content.*"
            activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(a)
        end})--设置积极按钮
        .show()
        message=qweasd.findViewById(android.R.id.message)
        message.TextIsSelectable=true
       else
        print("上传失败")
      end
    end
  end
end
function bilibili视频下载点击事件()
  if #edit.text==0 then
    print("没有内容")
   else
    if(edit.text:find"http") then
      --[=[  bilibilijx=("https://www.bilibilijj.com/video/"..edit.text:match([[https://www.bilibili.com/video/BV(.-)/?redirectFrom=h5]]))
   加载(bilibilijx)]=]




      内容23=edit.text:match([[https://www.bilibili.com/video/(.-)/?redirectFrom=h5]])
      链接="https://api.bilibili.com/x/web-interface/view?aid="..内容23

      --使用Http访问该网站，获取网页源码
      Http.get(链接,function(状态码,网页源码)
        --判断返回状态码，确定网站的正常运行
        -- if 状态码 ==200 then
        --   复制文本(网页源码)
        封面链接=网页源码:match([[aid":(.-),]])
        --
        --  resulURL.setText(封面链接)
        --   cgpng.setImageBitmap(loadbitmap(封面链接))
        -- else
        --end
        bilibilijx=("https://www.bilibilijj.com/video/av"..封面链接)
        加载(bilibilijx)
      end)

     elseif(edit.text:find"BV") then
      内容23=edit.text
      链接="https://api.bilibili.com/x/web-interface/view?aid="..内容23

      --使用Http访问该网站，获取网页源码
      Http.get(链接,function(状态码,网页源码)
        --判断返回状态码，确定网站的正常运行
        -- if 状态码 ==200 then
        --   复制文本(网页源码)
        封面链接=网页源码:match([[aid":(.-),]])
        --
        --  resulURL.setText(封面链接)
        --   cgpng.setImageBitmap(loadbitmap(封面链接))
        -- else
        --end
        bilibilijx=("https://www.bilibilijj.com/video/av"..封面链接)
        加载(bilibilijx)
      end)

     else
      -- if String(edit.text).startsWith("av") then --如果用户输入了av号
      bilibilijx=("https://www.bilibilijj.com/video/"..edit.text)
      --[[  else
    bilibilijx=("https://www.bilibilijj.com/video/av"..edit.text)
  end]]
      加载(bilibilijx)
    end
  end
end
--导入包
import "android.media.MediaPlayer"

local 音频播放器=MediaPlayer()
function 播放音频(路径)
  音频播放器.reset()
  .setDataSource(路径)
  .prepare()
  .start()
  .setOnCompletionListener({
    onCompletion=function()
      -- print("播放完毕")
  end})
end
function 空文件清理()
  输入对话框("输入路径",
  "路径",
  function()
    activity.newActivity("kongwenjian",{edit.Text})
  end,
  "",
  function(v)end,
  "/sdcard/"
  )

end
function QQ空间代码()
  --普通对话框
  qweasd=AlertDialog.Builder(this)
  .setTitle("QQ空间代码")
  .setMessage([[锁：[em]e10001[/em]
竖屏手机：[em]e10002[/em]
横屏手机：[em]e10003[/em]
电脑：[em]e10004[/em]
手机：[em]e10005[/em]
相册图标：[em]e10006[/em]
连接图标：[em]e10007[/em]
平板：[em]e10008[/em]
红大锁：[em]e10009[/em]
蜡烛：[em]e10010[/enm]
红小锁：[em]e10011[/em]
玫瑰：[em]e10012[/em]
手表：[em]e10013[/em]
飞机：[em]e10014[/em]
奶嘴瓶：[em]e10015[/em]
QQ音乐图标：[em]e10016/em]
赞图标：[em]e10017[/em]
井号：[em]e10018[/em]
大奶嘴瓶：[em]e10019[/em]
小飞机：[em]e10020[/em]
定位图标：[em]e10021[/em]
相机图标：[em]e10022[/em]
相册图标：[em]e10023[/em]
宽手机：[em]e10024[/em]
手机：[em]e10025[/em]
手表：[em]e10026[/em]
电脑：[em]e10027[/em]
手机山寨：[em]e10028[/em]
返回图标：[em]e10029[/em]
点亮赞图标：[em]e10030[/em]
连接图标小：[em]e10031[/em]
地图标记：[em]e10032[/em]
红包小图标：[em]e10033[/em]
@图标：[em]e10035[/em]
联系人图标：[em]e10036[/em]
赞加圆缺图标：[em]e10037[/em]
返回加圆缺图标：[em]e10038[/em]
橙色赞：[em]e10039[/em]
红包图标2：[em]e10040[/em]
礼包图标：[em]e1004[/em]
红锁加圆缺：[em]e10042[/em]
空间点赞:{uin:1417244240,nick:BIAO、小苹果、开心果、你好我很好、下雨天、如果、永不言弃、物是人非、至死不渝、九霄云外、克达林、永远、离开、爱是你我、拥抱、我的爱、?是她、⊙﹏⊙离不开你、か不从心、今生无悔、olive、 ,who:1}等80238人觉得很赞
多人打赏红包:[em]e10033[/em]{uin:123,nick:188023人打赏了红包,who:1}
LoL英雄赞:{uin:1314,nick:疾风剑豪，暴走萝莉，圣枪游侠，暗裔剑魔，冰霜女巫，德玛西亚之翼，皮城执法官，唤潮鲛姬，影流之主，蜘蛛女皇，虚空掠夺者，傲之追猎者，荆棘之兴，暗黑元首，皎月女神，未来守护者，诺克萨斯之手，战争之影，荣耀行刑官，仙灵女巫，爆破鬼才，无双剑姬，凛冬之怒，机械先驱，深海泰坦，惩戒之箭，雷霆咆哮，潮汐海灵，法外狂徒，九尾妖狐，龙血武姬，远古巫灵，光辉女郎，深渊巨口，放逐之刃，刀锋之影，虚空先知，曙光女神，德玛西亚之力，狂暴之心，暗影之拳，掘墓者，金属大师，探险家，战争之王，酒桶，野兽之灵，狂野女猎手，大发明家，水晶先锋，魔蛇之拥，机械公敌，暗夜猎手，盲僧，复仇焰魂，齐天大圣，发条魔灵，德玛西亚皇子，荒漠屠夫，不详之刃，蒸汽机器人，皮城女警，宝石骑士，风暴之怒，刀锋意志，琴瑟仙女，虚空行者，祖安狂人，恶魔小丑，冰晶凤凰，披甲龙龟，殇之木乃伊，虚空恐惧，死亡颂唱者，时光守护者，堕落天使，武器大师，寒冰射手，赏金猎人，雪人骑士，嗜血猎手，麦林炮手，迅捷斥候，众星之子，流浪法师，牛头酋长，无极剑圣，审判天使，末日使者，猩红收割者，诡术妖姬，德邦总管，卡牌大师，哨兵之殇，黑暗之女,等117位LOL英雄觉得很赞}
现代名人赞:{uin:1314,nick:习近平、李克强、张德江、俞正声、刘云山、王岐山、张高丽、马凯、王沪宁、刘延东、刘奇葆、许其亮、孙春兰、孙政才、李建国、李源潮、汪洋、张春贤、范长龙、孟建柱、赵乐际、胡春华、栗战书、郭金龙、韩正 、杜青林、赵洪祝、杨晶、王胜俊、陈昌智、严隽琪、王晨、沈跃跃、吉炳轩、张平、向巴平措、艾更·依明巴海、万鄂湘、张宝文、陈竺 、常万全、杨洁篪、郭声琨、王勇、周强、曹建明、令计划、韩启德、帕巴拉·格列朗杰、董建华、万钢、林文漪、罗富和、何厚铧、张庆黎、李海峰、苏荣、陈元、卢展工、周小川、王家瑞、王正伟、马飚、齐续春、陈晓光、马培华、刘晓峰、王钦敏、马化腾等14亿人觉得很赞}
发消息对方看不见代码:జ్ఞాًॣॣ ॣ(在这里打字)]])
  --.setPositiveButton("积极",{onClick=function(v) print"点击了积极按钮"end})
  --.setNeutralButton("中立",nil)
  .setNegativeButton("关闭",nil)
  .show()
  message=qweasd.findViewById(android.R.id.message)
  message.TextIsSelectable=true
end
function 视频取音频()
  import "android.content.Intent"
  local intent= Intent(Intent.ACTION_PICK)
  intent.setType("video/*")
  this.startActivityForResult(intent,1)
  function onActivityResult(requestCode,resultCode,intent)
    if intent then
      local cursor =this.getContentResolver ().query(intent.getData(), nil, nil, nil, nil)
      cursor.moveToFirst()
      import "android.provider.MediaStore"
      local idx = cursor.getColumnIndex(MediaStore.Images.ImageColumns.DATA)
      local fileSrc = cursor.getString(idx)
      获取(fileSrc)
    end
  end
end
function 获取(filepath)
  import "android.media.MediaExtractor"
  import "android.media.MediaCodec"
  import "android.util.Log"
  import "android.media.MediaFormat"
  import "java.nio.ByteBuffer"
  import "android.media.MediaMuxer"
  保存路径="/sdcard/Asd box/audio/"..os.date("%Y%m%d%H%M%S")..".mp3"
  extractor = MediaExtractor();
  audioTrack = -1;
  hasAudio = false;
  extractor.setDataSource(filepath)
  for i = 1,extractor.getTrackCount()-1 do
    trackFormat = extractor.getTrackFormat(i)
    mime = trackFormat.getString(MediaFormat.KEY_MIME)
    if (String(mime).startsWith("audio/")) then
      audioTrack = i
      hasAudio = true
      break
    end
  end
  if (hasAudio) then
    extractor.selectTrack(audioTrack)
    mediaMuxer = MediaMuxer(保存路径,MediaMuxer.OutputFormat.MUXER_OUTPUT_MPEG_4);
    trackFormat = extractor.getTrackFormat(audioTrack)
    writeAudioIndex = mediaMuxer.addTrack(trackFormat)
    mediaMuxer.start()
    byteBuffer = ByteBuffer.allocate(trackFormat.getInteger(MediaFormat.KEY_MAX_INPUT_SIZE));
    bufferInfo = MediaCodec.BufferInfo()
    extractor.readSampleData(byteBuffer, 0)
    if (extractor.getSampleFlags() == MediaExtractor.SAMPLE_FLAG_SYNC) then
      extractor.advance()
    end
    while (true) do
      readSampleSize = extractor.readSampleData(byteBuffer, 0);
      --Log.e("hero","---读取音频数据，当前读取到的大小-----：：："..readSampleSize);
      if (readSampleSize < 0) then
        break;
      end

      bufferInfo.size = readSampleSize;
      bufferInfo.flags = extractor.getSampleFlags();
      bufferInfo.offset = 0;
      bufferInfo.presentationTimeUs = extractor.getSampleTime();
      --Log.e("hero","----写入音频数据---当前的时间戳：：："..extractor.getSampleTime());

      mediaMuxer.writeSampleData(writeAudioIndex, byteBuffer, bufferInfo);
      extractor.advance();
    end
    mediaMuxer.release();
    extractor.release();

  end
  print("保存至/sdcard/Asd box/audio/")
end

import "android.provider.MediaStore"
function 九宫格切图来自QK工具箱2()
  local intent= Intent(Intent.ACTION_PICK)
  intent.setType("image/*")
  this.startActivityForResult(intent, 1)
  function onActivityResult(requestCode,resultCode,intent)
    if intent then
      local cursor =this.getContentResolver ().query(intent.getData(), nil, nil, nil, nil)
      cursor.moveToFirst()
      local idx = cursor.getColumnIndex(MediaStore.Images.ImageColumns.DATA)
      local filepath = cursor.getString(idx)
      --
      local suiji = os.date("%Y-%m-%d %H:%M:%S").."九宫格切图"
      import "java.io.File"
      File("/sdcard/Asd box/picture/"..suiji).mkdir()
      import "android.graphics.Bitmap"
      local a = loadbitmap(filepath)
      local si = 3
      local wi = a.getWidth()
      local he = a.getHeight()
      local wii= wi/si
      local hee= he/si
      local b = {}
      for j=0,2 do
        for i=0,2 do
          table.insert(b,Bitmap.createBitmap(a,wii*i,hee*j,wii,hee))
        end
      end
      import "java.io.FileOutputStream"
      b[1].compress(Bitmap.CompressFormat.PNG,90,FileOutputStream(File(tostring("/sdcard/Asd box/picture/"..suiji.."/1.png"))))
      b[2].compress(Bitmap.CompressFormat.PNG,90,FileOutputStream(File(tostring("/sdcard/Asd box/picture/"..suiji.."/2.png"))))
      b[3].compress(Bitmap.CompressFormat.PNG,90,FileOutputStream(File(tostring("/sdcard/Asd box/picture/"..suiji.."/3.png"))))
      b[4].compress(Bitmap.CompressFormat.PNG,90,FileOutputStream(File(tostring("/sdcard/Asd box/picture/"..suiji.."/4.png"))))
      b[5].compress(Bitmap.CompressFormat.PNG,90,FileOutputStream(File(tostring("/sdcard/Asd box/picture/"..suiji.."/5.png"))))
      b[6].compress(Bitmap.CompressFormat.PNG,90,FileOutputStream(File(tostring("/sdcard/Asd box/picture/"..suiji.."/6.png"))))
      b[7].compress(Bitmap.CompressFormat.PNG,90,FileOutputStream(File(tostring("/sdcard/Asd box/picture/"..suiji.."/7.png"))))
      b[8].compress(Bitmap.CompressFormat.PNG,90,FileOutputStream(File(tostring("/sdcard/Asd box/picture/"..suiji.."/8.png"))))
      b[9].compress(Bitmap.CompressFormat.PNG,90,FileOutputStream(File(tostring("/sdcard/Asd box/picture/"..suiji.."/9.png"))))
      print("保存至/sdcard/Asd box/picture/"..suiji.."/")
      --
    end
  end
end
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
      按钮={Background=波纹2(0xFF7F7F7F)}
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
  dl=dlb.show()
  p=dl.getWindow().getAttributes();
  p.width=(activity.Width);
  dl.getWindow().setAttributes(p);
end
--runfunc(v)
--on_pickedup={"计算工具","翻译","尺子","指南针","特殊文本生成","文字加密解密","迷宫生成","眼跳测吉凶","QQ工具","记事本","保存桌面壁纸","贪吃蛇","查看手机信息","应用管理","取色器","和平精英画质修改","bilibili工具","网易云去广告","Shell命令执行","查快递","生成卡密系统","时间屏幕","阅文","引流神器","随机数生成","图颜文","二维码工具","日期推算","打字板","带壳截图","垃圾分类查询","网页取源","Lua代码调试","布局助手","归属地查询","文字转语音","震动器","做决定","表情制作","一言","短链接生成","网页转应用","字典","单位换算","汉语词典","简体/繁体/火星文转换","图片转Base64","藏头诗生成","汇率转换","历史上的今天"}
