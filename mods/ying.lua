function 引流神器()
  --列表对话框（列表项目名称自定义）
  items={}--定义一个布局为l列表单个项目布局，名字为itemc
  --给空的items添加所有的数据
  --格式为  table.insert(空列表名称,"列表名称")
  table.insert(items,"王者荣耀引流")
  table.insert(items,"领QB引流")
  table.insert(items,"QQ红包引流")
  table.insert(items,"自定义")

  import "android.util.Base64"
  import "java.util.Base64"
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
  activity.getWindow().setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE|WindowManager.LayoutParams.SOFT_INPUT_STATE_HIDDEN)
end