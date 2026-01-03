micalcul={
    LinearLayout;
    orientation="vertical";--重力属性
    layout_width='fill';--图片高度
    layout_height='wrap';--图片高度
    --  layout_gravity='center';
    gravity='center';

    {
      TextView;--文本控件
      --layout_marginTop='-25dp';--布局顶距
      layout_marginRight='0dp';--布局左距
      layout_width='fill';--文本宽度
      layout_height='0%h';--文本高度
      Typeface=字体("Product2");
      textColor='#FF000000';--文字颜色
      text="- 三角函数 -";--显示的文字，设置标题
      textSize='0sp';--文字大小
      layout_gravity='center';
      gravity='center';
    };

    {
      LinearLayout;
      orientation="vertical";--重力属性
      layout_height='wrap';--图片高度
      layout_width='fill';--图片高度
      layout_marginTop='0%h';--布局顶距
      layout_gravity='center';
      gravity='center';

      {
        TextView;--文本控件
        --layout_marginTop='-25dp';--布局顶距
        layout_marginRight='0dp';--布局左距
        layout_width='85%w';--文本宽度
        layout_height='5%h';--文本高度
        textColor='#FF000000';--文字颜色
        Typeface=字体("Product2");
        text="";--显示的文字，设置标题
        textSize='25sp';--文字大小
        layout_gravity='center';
        gravity='center';
        visibility=8,
      };
      {
        EditText;--文本控件
        layout_marginLeft='0%w';--布局左距
        layout_marginRight='0%w';--布局左距
        layout_width='85%w';--文本宽度
        layout_height='8%h';--文本高度
        textColor='#FF000000';--文字颜色
        background='#00000000';
        Typeface=字体("Product2");
        text="";--显示文字
        textSize='22.5sp';--文字大小
        layout_gravity='center';
        gravity='center';
        id="misan",
        singleLine=true,
        hint="输入数值";
        inputType="numberSigned|numberDecimal",
        layout_margin='0dp';--布局左距         
      };
    };

    {
      TextView;--文本控件
      --layout_marginTop='-25dp';--布局顶距
      layout_margin='3%w';--布局左距
      layout_width='fill';--文本宽度
      layout_height='26%h';--文本高度
      textColor='#FF000000';--文字颜色
      Typeface=字体("Product2");
      text="结果将会显示在此处";--显示的文字，设置标题
      textSize='15sp';--文字大小
      layout_gravity='center';
      id="bdx结果排列",
      gravity='center';
      visibility=0,
    };

    {
      LinearLayout;
      orientation="horizontal";--重力属性
      layout_height='0%h';--图片高度
      layout_width='fill';--图片高度
      layout_marginTop='0%h';--布局顶距
      layout_gravity='center';
      gravity='center';
      {
        TextView;--文本控件
        --layout_marginTop='-25dp';--布局顶距
        layout_marginRight='0dp';--布局左距
        layout_width='40%w';--文本宽度
        layout_height='0%h';--文本高度
        textColor='#FF000000';--文字颜色
        text="比较";--显示的文字，设置标题
        textSize='0sp';--文字大小
        Typeface=字体("Product2");
        layout_gravity='center';
        gravity='center';
        id="bdxbj",
        visibility=4,

      };

      {
        TextView;--文本控件
        --layout_marginTop='-25dp';--布局顶距
        layout_marginRight='0dp';--布局左距
        layout_width='0%w';--文本宽度
        layout_height='0%h';--文本高度
        textColor='#FF000000';--文字颜色
        text="返回";--显示的文字，设置标题
        textSize='0sp';--文字大小
        layout_gravity='center';
        Typeface=字体("Product2");
        gravity='center';
        id="bdxcancel",
      };
    },
  };

  比大小tc=AlertDialog.Builder(this)
  .setView(loadlayout(micalcul))
  .setTitle("三角函数")--设置标题 
  .setNegativeButton("关闭",nil)--设置否认按钮
  show比大小tc=比大小tc.show()


  bdxbj.onClick=function ()
    --bijiaodaxiao({tostring(bdxnuminpit.text)})
  end

  misan .addTextChangedListener({
    onTextChanged=function()
      if misan.text==nil or misan.text=="" then
        bdx结果排列.text="结果将会显示在此处"
       else
        if pcall(function()bdx结果排列.text="余弦(cos) = "..tostring(math.cos(tonumber(misan.text))).."\n正弦(sin) = "..tostring(math.sin(math.rad(tonumber(misan.text)))).."\n正切(tan) = "..tostring(math.tan(tonumber(misan.text))).."\n反余弦(acos) = "..tostring(math.acos(tonumber(misan.text))).."\n反正弦(sin) = "..tostring(math.asin((tonumber(misan.text)))).."\n反正切(tan) = "..tostring(math.atan(tonumber(misan.text))) end) then
         else
          bdx结果排列.text="结果将会显示在此处"
        end
      end
    end})

  bdx结果排列.onLongClick=function ()
    if bdx结果排列.text=="结果将会显示在此处" or ((bdx结果排列.text==nil or bdx结果排列.text=="")) then
     else
      复制文本(tostring(bdx结果排列.text))
      print ("已复制运算结果")
    end
    return true
  end
