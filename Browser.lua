me=
{
  LinearLayout;
  layout_height="fill";
  orientation="vertical";
  layout_width="fill";
  id='浏览器背景LinearLayout';
  background=背景3,
    {
      LinearLayout;--线性布局
      id='标题栏承载器';
      layout_width='fill';--布局宽度
      Orientation='vertical';--布局方向
    };
  {
    RelativeLayout;
    layout_height="fill";
    layout_width="fill";
    {
      LuaWebView;
      layout_height="fill";
      layout_width="fill";
      id="pweb";
    };
  };
};
st=(loadlayout(me))
标题栏承载器.addView(loadlayout(获取标题栏("浏览器",浏览器背景LinearLayout,返回数据,true)))--添加控件
添加页面到主页(st)--添加控件
pweb.loadUrl(io.open("/data/data/"..activity.getPackageName().."/链接传递.xml"):read("*a"))--加载网页
--LuaWebView的各项设置，其实可以忽略不设置
pweb.getSettings().setDisplayZoomControls(false); --隐藏自带的右下角缩放控件
pweb.getSettings().setSupportZoom(true); --支持网页me缩放
pweb.getSettings().setDomStorageEnabled(true); --dom储存数据
pweb.getSettings().setDatabaseEnabled(true); --数据库
pweb.getSettings().setAppCacheEnabled(true); --启用缓存
pweb.getSettings().setUseWideViewPort(true);
pweb.getSettings().setAllowFileAccess(true);--允许访问文件
pweb.getSettings().setBuiltInZoomControls(true); --支持缩放
pweb.getSettings().setLoadWithOverviewMode(true);
pweb.getSettings().setLoadsImagesAutomatically(true);--图片自动加载
pweb.getSettings().setSaveFormData(true); --保存表单数据，就是输入框的内容，但并不是全部输入框都会储存
pweb.getSettings().setAllowContentAccess(true); --允许访问内容
pweb.getSettings().setJavaScriptEnabled(true); --支持js脚本
pweb.getSettings().supportMultipleWindows() --设置多窗口
pweb.getSettings().setUseWideViewPort(true) --图片自适应
pweb.getSettings().setAcceptThirdPartyCookies(true) --接受第三方cookie
pweb.getSettings().setOffscreenPreRaster(true) --设置预绘制
--  pweb.getSettings().setCacheMode(webView.getSettings().LOAD_CACHE_ELSE_NETWORK);--设置缓存加载方式
-- pweb.getSettings().setLayoutAlgorithm(webView.getSettings().LayoutAlgorithm.SINGLE_COLUMN)--支持重新布局
pweb.getSettings().setRenderPriority(HIGH)--设置高渲染率
pweb.setLayerType(View.LAYER_TYPE_HARDWARE,nil);--硬件加速
pweb.getSettings().setPluginsEnabled(true)--支持插件
-- pweb.getSettings().setMixedContentMode(webView.getSettings().MIXED_CONTENT_COMPATIBILITY_MODE); --允许https中加载http资源
--activity.setTitle(pweb.getTitle())
pweb.getSettings().setUserAgentString("Mozilla/5.0 (Linux; Android 7.1.1; OD105 Build/NMF26F; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/53.0.2785.49 Mobile MQQBrowser/6.2 TBS/043409 Safari/537.36 MicroMessenger/6.5.13.1100 NetType/WIFI Language/zh_CN");
--导入V4
import "android.widget.*"
import "android.support.v4.widget.*"

--By:烧

--记得到网页加载完毕看看

--对了,链接是别人帮寒歌收集的,欢迎你们打一千字草稿,寒歌应该会采纳
--什么时候更新我布吉岛

--[[常用API
--设置下拉刷新监听事件
sr.setOnRefreshListener(this);
--设置进度条的颜色
sr.setColorSchemeColors(Color.RED,Color.BLUE,Color.GREEN);
--设置圆形进度条大小
sr.setSize(SwipeRefreshLayout.LARGE);
--设置进度条背景颜色
sr.setProgressBackgroundColorSchemeColor(Color.DKGRAY);
--设置下拉多少距离之后开始刷新数据
sr.setDistanceToTriggerSync(50);
]]







进度条=
{
  ProgressBar;
  layout_width="-1",
  layout_height="4dp",
  --layout_marginTop="0dp";
  id="Progress",
  --长形进度条
  style="?android:attr/progressBarStyleHorizontal";
};
pweb.addView(loadlayout(进度条))
import "android.graphics.PorterDuffColorFilter"
import "android.graphics.PorterDuff"

--修改ProgressBar颜色
-- Progress.IndeterminateDrawable.setColorFilter(PorterDuffColorFilter(0xffff0000,PorterDuff.Mode.SRC_ATOP))
--需要web.dex，稍微有点麻烦，详见视频教程

--删除进度条
pweb.removeView(pweb.getChildAt(0))
--导包
import "com.lua.*"
--进度改变事件
pweb.setWebChromeClient(LuaWebChrome(LuaWebChrome.IWebChrine{
  onProgressChanged=function(view, newProgress)
    --事件
    --控件可视
    Progress.setVisibility(View.VISIBLE)
    Progress.progress=newProgress

  end,
}));
--状态监听
pweb.setWebViewClient{
  shouldOverrideUrlLoading=function(view,url)
    --Url即将跳转

  end,
  onPageStarted=function(view,url,favicon)
    --网页加载
    标题.text=('加载中...')
    --控件可视
    --Progress.setVisibility(View.VISIBLE)
  end,
  onPageFinished=function(view,url)
    --网页加载完成
    --控件不可视
    Progress.setVisibility(View.INVISIBLE)
    --网页加载完毕后自动隐藏
    --refresh.setRefreshing(false)
    import "android.widget.LinearLayout"
    import "android.content.Context"
    import "android.R$menu"
    import "android.R$id"
    import "android.net.Uri"
    import "android.view.View"
    import "com.androlua.LuaWebView"
    import "android.content.Intent"
    标题.text=(pweb.getTitle())
    --activity.getActionBar().setSubtitle(Uri.parse(pweb.url).authority)
  end}
Sideslip.onClick=function(v)
  if(pweb.canGoBack())then
    pweb.goBack()--网页后退
   else
    隐藏控件(浏览器背景LinearLayout)
  end
end
Sideslip.onLongClick=function()
  import "android.content.Context"
  --导入包
  vibrator = activity.getSystemService(Context.VIBRATOR_SERVICE)
  vibrator.vibrate( long{0,60} ,-1)
  --{等待时间,振动时间,等待时间,振动时间,…}
  --{0,1000,500,1000,500,1000}
  --别忘了申明权限
隐藏控件(浏览器背景LinearLayout)
  end
function onKeyDown(code,event)
  if string.find(tostring(event),"KEYCODE_BACK") ~= nil then
    if(pweb.canGoBack())then
      pweb.goBack()--网页后退
     else
      隐藏控件(浏览器背景LinearLayout)
    end
    return true
  end
end
menu.onClick=function()
  --悬浮按钮点击时执行的事件
  pop=PopupMenu(activity,menu2)
  menu=pop.Menu
  menu.add("复制链接").onMenuItemClick=function(a)
    --先导入包
    import "android.content.*"
    activity.getSystemService(Context.CLIPBOARD_SERVICE).setText(pweb.getUrl())
    print("已复制")
  end
  menu.add("用浏览器打开").onMenuItemClick=function(a)
    import "android.content.Intent"
    import "android.net.Uri"
    url=pweb.getUrl()
    viewIntent = Intent("android.intent.action.VIEW",Uri.parse(url))
    activity.startActivity(viewIntent)
  end
  menu.add("刷新网页").onMenuItemClick=function(a)
    pweb.loadUrl(pweb.getUrl())--加载网页
  end
  menu.add("网页源码").onMenuItemClick=function(a)
    pweb.loadUrl("view-source:"..pweb.getUrl())--加载网页
  end
  menu.add("分享网页").onMenuItemClick=function(a)
    import "android.content.*"

    text=pweb.getUrl()
    intent=Intent(Intent.ACTION_SEND);
    intent.setType("text/plain");
    intent.putExtra(Intent.EXTRA_SUBJECT, "分享");
    intent.putExtra(Intent.EXTRA_TEXT, text);
    intent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
    activity.startActivity(Intent.createChooser(intent,"分享到:"));
  end
  pop.show()--显示@音六站长～
end
--pweb.removeView(pweb.getChildAt(0))
if 夜间模式=="打开" then
  pweb.addView(loadlayout{
    LinearLayout,
    id="overlay",
    layout_width="fill",
    layout_height=32552732*6,
    orientation="vertical",
    backgroundColor="#7a000000",
  })
 end
