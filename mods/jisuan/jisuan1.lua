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
      layout_height='8%h';--文本高度--8%h
      textColor='#FF000000';--文字颜色
      text="- 幂运算 -";--显示的文字，设置标题
      textSize='0sp';--文字大小---15sp
      layout_gravity='center';
      gravity='center';
      Typeface=字体("Product2");
    };

    {
      LinearLayout;
      orientation="horizontal";--重力属性
      layout_height='wrap';--图片高度
      layout_width='fill';--图片高度
      layout_marginTop='0%h';--布局顶距
      layout_gravity='center';
      gravity='center';

      {
        EditText;--文本控件
        layout_marginLeft='0%w';--布局左距
        layout_marginRight='0%w';--布局左距
        layout_width='25%w';--文本宽度
        layout_height='20%w';--文本高度
        textColor='#FF000000';--文字颜色
        background='#00000000';
        Typeface=字体("Product2");
        text="1";--显示文字
        singleLine=true,
        textSize='22.5sp';--文字大小
        layout_gravity='center';
        gravity='center';
        id="miyi",
        --hint="1";
        inputType="numberSigned|numberDecimal",
        layout_margin='0dp';--布局左距         
      };

      {
        EditText;--文本控件
        layout_margin='0%w';--布局左距
        layout_marginRight='0%w';--布局左距
        layout_width='15%w';--文本宽度
        layout_height='15%w';--文本高度
        textColor='#FF000000';--文字颜色
        background='#00000000';
        text="2";--显示文字
        --hint="2";
        textSize='17sp';--文字大小
        Typeface=字体("Product2");
        layout_gravity='center|top';
        gravity='center';
        id="mier",
        singleLine=true,
        inputType="numberSigned|numberDecimal",
        layout_margin='0dp';--布局左距         
      };
      {
        TextView;--文本控件
        --layout_marginTop='-25dp';--布局顶距
        layout_marginRight='0dp';--布局左距
        layout_width='15%w';--文本宽度
        layout_height='20%w';--文本高度
        textColor='#FF000000';--文字颜色
        text="=";--显示的文字，设置标题
        Typeface=字体("Product2");
        textSize='25sp';--文字大小
        layout_gravity='center';
        gravity='center';
      };
      {
        TextView;--文本控件
        layout_marginLeft='0%w';--布局左距
        layout_marginRight='0%w';--布局左距
        layout_width='30%w';--文本宽度
        Typeface=字体("Product2");
        layout_height='20%w';--文本高度
        textColor='#FF000000';--文字颜色
        background='#00000000';
        text="1";--显示文字
        textSize='22.5sp';--文字大小
        layout_gravity='center';
        gravity='center';
        id="misan",
        singleLine=true,
        --hint="1";
        --  inputType="numberDecimal",
        layout_margin='0dp';--布局左距         
      };
    };

    {
      TextView;--文本控件
      --layout_marginTop='-25dp';--布局顶距
      layout_margin='0%h';--布局左距
      layout_width='fill';--文本宽度
      layout_height='10%h';--文本高度
      textColor='#FF000000';--文字颜色
      text="注意此处不是乘法运算";--显示的文字，设置标题
      textSize='15sp';--文字大小
      layout_gravity='center';
      id="bdx结果排列",
      gravity='center';
      Typeface=字体("Product2");
      visibility=0,
    };

    {
      LinearLayout;
      orientation="horizontal";--重力属性
      layout_height='8%h';--图片高度
      layout_width='fill';--图片高度
      layout_marginTop='0%h';--布局顶距
      layout_gravity='center';
      gravity='center';
      {
        TextView;--文本控件
        --layout_marginTop='-25dp';--布局顶距
        layout_marginRight='0dp';--布局左距
        layout_width='40%w';--文本宽度
        layout_height='5%h';--文本高度
        textColor='#FF000000';--文字颜色
        Typeface=字体("Product2");
        text="比较";--显示的文字，设置标题
        textSize='17sp';--文字大小
        layout_gravity='center';
        gravity='center';
        id="bdxbj",
        visibility=4,

      };

      {
        TextView;--文本控件
        --layout_marginTop='-25dp';--布局顶距
        layout_marginRight='0dp';--布局左距
        layout_width='40%w';--文本宽度
        layout_height='0%h';--文本高度--5%h
        textColor='#FF000000';--文字颜色
        Typeface=字体("Product2");
        text="返回";--显示的文字，设置标题
        textSize='0sp';--文字大小--17sp
        layout_gravity='center';
        gravity='center';
        id="bdxcancel",
      };
    },
  };

  比大小tc=AlertDialog.Builder(this)
  .setView(loadlayout(micalcul))
  .setTitle("幂运算")--设置标题 
  .setNegativeButton("关闭",nil)--设置否认按钮
  show比大小tc=比大小tc.show()
  -- bdxcancel.onClick=function ()
  --show比大小tc.dismiss()
  -- end 

  bdxbj.onClick=function ()
    --bijiaodaxiao({tostring(bdxnuminpit.text)})
  end

  miyi .addTextChangedListener({
    onTextChanged=function()
      --  if not ((miyi.text==nil or miyi.text=="") and (mier.text==nil or mier.text=="")) then
      if pcall(function ()
          几次幂结果=(tostring(math.pow(tonumber(miyi.text),tonumber(mier.text))))
          二次幂结果=(tostring(math.pow(tonumber(miyi.text),2)))
        end) then
        misan.text=几次幂结果
        开平方后结果=math.sqrt(tonumber(misan.text))
        if 二次幂结果~=几次幂结果 and tonumber(mier.text)~=2 then
          bdx结果排列.text=tonumber(miyi.text).."的2次幂 = "..二次幂结果.."\n"..misan.text.."开平方后结果 = "..开平方后结果
         else
          bdx结果排列.text=misan.text.." 开平方后 = "..开平方后结果
        end
      end
      --end
    end})

  mier .addTextChangedListener({
    onTextChanged=function()
      -- if not ((miyi.text==nil or miyi.text=="") and (mier.text==nil or mier.text=="")) then
      if pcall(function ()
          几次幂结果=(tostring(math.pow(tonumber(miyi.text),tonumber(mier.text))))
          二次幂结果=(tostring(math.pow(tonumber(miyi.text),2)))
        end) then
        misan.text=几次幂结果
        开平方后结果=math.sqrt(tonumber(misan.text))
        if 二次幂结果~=几次幂结果 and tonumber(mier.text)~=2 then
          bdx结果排列.text=tonumber(miyi.text).."的2次幂 = "..二次幂结果.."\n"..misan.text.."开平方后结果 = "..开平方后结果
         else
          bdx结果排列.text=misan.text.."开平方后 = "..开平方后结果
        end
      end
      -- end
    end})

  bdx结果排列.onLongClick=function ()
    if bdx结果排列.text=="注意此处不是乘法运算" or ((miyi.text==nil or miyi.text=="") or (mier.text==nil or mier.text=="")) then
     else
      复制文本(tostring(bdx结果排列.text))
      print ("已复制运算结果")
    end
    return true
  end
