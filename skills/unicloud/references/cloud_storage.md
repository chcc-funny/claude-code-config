# Unicloud - Cloud Storage

**Pages:** 13

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/ext-storage/price.html

**Contents:**
- # 费用说明
  - # CDN费用
  - # 存储费用
  - # 图片处理费用
  - # 音视频处理费用
  - # 文件处理费用
  - # 机器智能审核-图片视频鉴黄费用

uniCloud扩展存储费用由存储费用和CDN费用两部分组成，其中CDN费用相比业内价格，有巨大优势。

uniCloud扩展存储CDN费用，按从CDN节点流出的下行流量（单位GB）阶梯计费，当月按账户维度进行阶梯累进（以自然月为一个累计周期）。

如果你的CDN每月消耗量大于200TB，欢迎联系 bd@dcloud.io 进行定制。

对比serverless厂商提供的内置云存储，uniCloud扩展存储CDN流量费用至少便宜33%，有明显的价格优势：

对比传统云厂商提供的CDN产品，uniCloud扩展存储CDN流量也有明显的价格优势：

比云厂商的按量计费便宜，仅为传统按量的1/3：

大多数业务运营中，费用大头是CDN费用，存储费用比重并不大，但DCloud依然帮开发者争取到了业内极具性价比的存储价格，如下是和uniCloud各云厂商内置存储的价格对比：

注意：只有用到了音视频转码时才会计费，开启音视频转码功能需要进 扩展存储技术交流群 申请发送文字：我想申请开通扩展存储音视频转码功能，我的转码类型是“普通转码（H.264）”

不同编码方式，音视频转码（包含普通转码、锐智转码、倍速转码、音视频拼接等）定价如下：

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/storage/

云存储提供稳定、安全、低成本、简单易用的云端存储服务，支持任意数量和形式的非结构化数据存储，例如图片、文档、音频、视频、文件等。

开发者使用uniCloud的云存储，无需再像传统模式那样单独去购买存储空间、CDN映射、流量采购等；

uniCloud的云存储分为内置存储和扩展存储：

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/storage/authentication

**Contents:**
- # 名词解释
- # 云函数接口
  - # uniCloud.customAuth
  - # auth.createTicket
  - # auth.getUserInfo
- # 客户端接口
  - # uniCloud.customAuth
  - # auth.signInWithTicket
  - # auth.getLoginState
  - # auth.getUserInfo

本功能的主要作用是前端删除云存储的文件，并不推荐这种用法。

腾讯云提供了一套自己的用户权限，这套系统和uni-id不同，不支持编程，不能用于业务系统的真实账户。仅用于云存储的前端管理。

在腾讯云的概念里，默认情况下所有用户都是通过匿名登录访问云存储的，自定义登录提供了在云端区分用户身份的能力。开启腾讯云自定义登录后，每个用户会在腾讯云的后台有一个身份标记，从前端上传文件到云存储时，腾讯云会自动给文件加入这个标记。如果同时在云存储权限配置里配置了仅创建者可写，则前端可以直接删除这个云存储，删除时腾讯云会自动校验文件上传者的userId和当前用户的userId一致时才允许删除。

在微信小程序云的开发中，自定义登录还可以用于前端操作数据库。

但因为腾讯云提供的这套方案不够灵活和完善，uniCloud单独做了uni-id用于完善的账户体系，单独做了clientDB，用于完善快捷的前端操作数据库。

所以目前腾讯云的自定义登录功能，在uniCloud中的价值只剩下前端删除云存储。DCloud不建议开发者这么用，前端直传云存储不需要腾讯云自定义登录，而删除云存储，还是应该在云端进行。

重要：自HBuilderX 2.9.12起，此接口由uniCloud.auth调整为uniCloud.customAuth，短时间内仍会兼容uniCloud.auth

示例源码如下，请查看 pre > code 标签中的内容

云端根据用户id创建票据用于客户端登录到对应的云厂商

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

任何方式登录成功后，可以调用 getUserInfo 获得用户的身份信息。

示例源码如下，请查看 pre > code 标签中的内容

重要：自HBuilderX 2.9.12起，此接口由uniCloud.auth调整为uniCloud.customAuth，短时间内仍会兼容uniCloud.auth

示例源码如下，请查看 pre > code 标签中的内容

使用云函数接口createTicket返回的票据进行登录，详细描述参考登录流程

示例源码如下，请查看 pre > code 标签中的内容

开发者可以通过 getLoginState() 来获取当前的登录状态，调用 getLoginState() 后，SDK 会识别本地是否有登录状态，如果有，则会尝试刷新登录状态，若刷新登录状态成功，则会返回新的登录状态，否则返回 undefined。

示例源码如下，请查看 pre > code 标签中的内容

任何方式登录成功后，可以调用 getUserInfo 获得用户的身份信息。

示例源码如下，请查看 pre > code 标签中的内容

uniCloud允许开发者使用特定的登录凭据Ticket对用户进行身份认证。开发者可以使用服务端 SDK来创建Ticket，并且将Ticket传入到应用内，然后调用signInWithTicket()获得登录态。

登录uniCloud控制台uniCloud控制台 ，在自定义登录中，点击“生成并下载”

注意：重复生成私钥会使之前生成的私钥失效，并导致用户登录状态失效

获取私钥文件（credentials.json）之后，放在需要生成Ticket的云函数内index.js同级即可

服务端 SDK内置了生成Ticket的接口，开发者需要提供一个自定义的customUserId作为用户的唯一身份标识。Ticket有效期为5分钟，过期则失效。

每个用户的customUserId不能相同，每次用户重新登录时，原有的登录态将会失效。

Ticket一般在验证了用户名密码成功之后下发

示例源码如下，请查看 pre > code 标签中的内容

创建Ticket之后，开发者应将Ticket发送至客户端，然后使用客户端SDK提供的 signInWithTicket() 登录uniCloud：

示例源码如下，请查看 pre > code 标签中的内容

uniCloud允许开发者使用匿名登录的方式进行静默授权，可以避免强制登录。在匿名状态下可正常的调用uniCloud的资源，开发者同时可以配合安全规则针对匿名用户制定对应的访问限制。

匿名用户如果要重新使用开发者提供的身份登录，可以调用auth.signInWithTicket来进行。参考

目前uniCloud支持将匿名用户转化为正式用户，此转正用户将会继承匿名用户在云端创建的资源，流程如下：

示例源码如下，请查看 pre > code 标签中的内容

当登录态失效时，会触发这个事件，开发者可以在这个事件回调内，尝试重新登录 uniCloud。

示例源码如下，请查看 pre > code 标签中的内容

JS SDK 会在登录态生效期间，自动刷新和维护短期访问令牌（access token），每次成功刷新时会触发此事件。

对于两种登录态并存（uniCloud、自身业务登录态）的应用，这个事件可以用于同步登录态之间的状态。

示例源码如下，请查看 pre > code 标签中的内容

shouldRefreshAccessToken 接收一个 callback 函数，并且会在刷新短期访问令牌前调用此 callback 函数，根据返回值决定是否要刷新短期访问令牌。

对于两种登录态并存（uniCloud、自身业务登录态）的应用，可以在 callback 内判断自身业务登录态是否失效，从而决定是否续期 uniCloud 的短期访问令牌。

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (js):
```js
const auth = uniCloud.customAuth()
```

Example 2 (js):
```js
const auth = uniCloud.customAuth()
```

Example 3 (js):
```js
auth.createTicket(String uid, Object options)
```

Example 4 (js):
```js
auth.createTicket(String uid, Object options)
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/storage/dev.html

**Contents:**
- # 概述
  - # 文件权限
  - # 目录支持
- # 客户端API
  - # uploadFile(Object object)
    - # 请求参数
    - # 响应参数
    - # 示例代码
  - # getTempFileURL(Object object)
    - # 请求参数

阿里云、腾讯云、支付宝云均支持设置文件权限。

腾讯云和阿里云支持设置云存储的文件权限。当上传的文件不希望被其他人访问时（比如身份证照片），需配置权限：

uniCloud支付宝云版支持云存储的文件夹权限，可以通过创建私有权限的文件夹，来保证改文件夹下的所有文件无法被公开读取，而必须通过uniCloud.getTempFileURL获取的临时URL来进行访问。

扩展存储 扩展存储支持文件级别的公有、私有权限设置，详见updateFileStatus

支付宝云和腾讯云支持以上传时指定的cloudPath作为文件路径进行文件存储。

阿里云在HBuilderX 3.8.5及之后版本支持以上传时指定的cloudPath作为文件路径进行文件存储，需要在上传时指定参数cloudPathAsRealPath: true来启用目录支持。为兼容旧版阿里云表现cloudPathAsRealPath默认为false。对于客户端和本地云函数此调整在HBuilderX 3.8.5及之后的版本生效，对于云端云函数此调整自2023年6月17日生效。

阿里云在cloudPathAsRealPath为false时传的文件都存储在cloudstorage目录下，2023年6月17日起访问uniCloud web控制台云存储页面可以看到目录结构。需要注意cloudPathAsRealPath为true时，云函数使用同样的cloudPath上传文件会覆盖旧文件，客户端使用同样的cloudPath则会报policy_does_not_allow_file_overwrite。

在uni-app前端进行云存储的操作（不是在云函数里操作），包括在前端上传、删除文件。

腾讯云支持配置云存储权限，需搭配腾讯云自定义登录使用，详情：自定义登录

支付宝云与阿里云不支持控制前端访问云储存的权限

云存储客户端api内部会使用uni.request、uni.uploadFile来发送请求，如果有这两个接口写拦截器务必准确区分要拦截的内容

客户端上传文件到云函数、云函数再上传文件到云存储，这样的过程会导致文件流量带宽耗费较大。所以一般上传文件都是客户端直传。

支付宝云、阿里云、腾讯云的单文件大小限制为5GB

支付宝小程序开发工具上传文件到腾讯云时可能会返回失败，请以真机为准

各个小程序平台运行时，网络相关的 API 在使用前需要配置域名白名单。参考

腾讯云使用自定义登录的方式确定用户身份。以下以默认权限”所有用户可读，仅创建者及管理员可写“为例进行讲解

默认情况下用户以匿名身份登录（为了方便暂时称此身份为“匿名用户A”）

匿名用户A身份过期之后再次获取的身份并不是”匿名用户A“（暂记为”匿名用户B“），这时匿名用户B是没有权限覆盖匿名用户A上传的文件的。

如果使用了自定义登录，那么云存储就可以确定用户身份，这时候用户可以覆盖自己上传的文件，删除同理。

示例源码如下，请查看 pre > code 标签中的内容

在客户端把文件的fileid转换为临时URL。临时URL有有效期限制，避免其他人获取URL后可以持续访问该文件。

若fileid对应的文件权限是公共权限，则此时获取到的URL是永久的。

自HBuilderX 3.1.0起阿里云也支持此接口，但仅为抹平和腾讯云的接口差异。因为阿里云的云存储不支持权限控制。

自HBuilderX 4.76版本起阿里云云存储支持权限控制。

示例源码如下，请查看 pre > code 标签中的内容

阿里云迁移服务空间后，旧云存储url需要通过此接口获取新服务空间的cdn链接

通过ui界面选择文件（图片/视频）并直接上传到云存储。

同时提供了选择回调事件，方便对选择后的图片进行压缩等二次处理，然后再上传。

此接口根据type不同接收兼容性也略有差异

onChooseFile(Object OnChooseFileRes)

选择图片的回调事件。方便对选择后的图片进行压缩、裁剪等二次处理，然后再上传。

示例源码如下，请查看 pre > code 标签中的内容

如果onChooseFile回调有返回值，此返回值会用来替换实际选择的文件，用以上传。可以在此回调内对文件进行额外的处理，通过在onChooseFile内返回一个promise来阻塞上传，在此期间可以对文件进行额外处理。

示例源码如下，请查看 pre > code 标签中的内容

OnUploadProgress(Object OnUploadProgressRes)

OnUploadProgressRes结构如下

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

注意：仅腾讯云支持此API，且使用时，需搭配腾讯云提供的自定义登录和权限设置使用；阿里云、支付宝云不支持此API。

不建议使用此API。删除云存储文件是一个高危操作，应该由云函数进行权限校验后由云函数来删除云存储的文件。

示例源码如下，请查看 pre > code 标签中的内容

某些场景下需要使用客户端未关联的服务空间的云存储，此时可以通过uniCloud.init 方法获取对应空间的实例用于上传文件

示例源码如下，请查看 pre > code 标签中的内容

在云函数中操作云存储文件（不是在前端），包括在云函数里上传、删除云存储文件。

如果是从客户端上传文件，一般不建议先把文件从客户端上传到云函数，再由云函数上传到云存储，而是建议客户端直传云存储。详见：https://uniapp.dcloud.io/uniCloud/storage?id=uploadfile

HBuilderX 3.1.0之前版本如使用阿里云，请在客户端通过uniCloud.uploadFile进行上传

uploadFileOptions参数说明

示例源码如下，请查看 pre > code 标签中的内容

getTempFileURLOptions参数说明

示例源码如下，请查看 pre > code 标签中的内容

删除云存储文件是高危操作，不建议在客户端操作，而建议在云函数中操作。

deleteFileOptions参数说明

示例源码如下，请查看 pre > code 标签中的内容

云函数下载已上传至云存储的文件到云函数代码空间内。阿里云直接使用http请求url下载即可，无需使用downloadFile接口。

downloadFileOptions参数说明

示例源码如下，请查看 pre > code 标签中的内容

阿里云迁移服务空间后，旧云存储url需要通过此接口获取新服务空间的cdn链接

阿里云商用版目前仍可使用此功能，但是未来可能会进行计费

使用阿里云作为服务商时，云存储支持直接使用restful api对资源进行处理，下表列出支持的操作类型。

如果你的数据库及云函数使用腾讯云，也是可以使用阿里云云存储的。详细用法参考：连接多个服务空间

使用腾讯云作为服务商时，云存储通过数据万象提供图片缩放、图片水印等计算功能。

数据万象是腾讯云的一个按量计费产品，月初生成上个月的账单，并从账号余额中扣除相关费用。故若在腾讯云中使用图片缩放、图片水印等功能，首先需保证账号余额充足，否则可能会触发账号级停服风险！

说明：数据万象月初产生的账单，会从uniCloud账号余额中自动扣除，相关费用及单价完全和腾讯云保持一致，具体可参考数据万象 - 计费方式 。

**Examples:**

Example 1 (javascript):
```javascript
//前端代码
uni.chooseImage({
  count: 1,
  success(res) {
    console.log(res);
    if (res.tempFilePaths.length > 0) {
      let filePath = res.tempFilePaths[0]
      //进行上传操作

      // promise方式
      const result = await uniCloud.uploadFile({
        filePath: filePath,
        cloudPath: 'a.jpg',
        onUploadProgress: function(progressEvent) {
          console.log(progressEvent);
          var percentCompleted = Math.round(
            (progressEvent.loaded * 100) / progressEvent.total
          );
        }
      });

      // callback方式，与promise方式二选一即可
      uniCloud.uploadFile({
        filePath: filePath,
        cloudPath: 'a.jpg',
        onUploadProgress: function(progressEvent) {
          console.log(progressEvent);
          var percentCompleted = Math.round(
            (progressEvent.loaded * 100) / progressEvent.total
          );
        },
        success() {},
        fail() {},
        complete() {}
      });

    }
  }
});
```

Example 2 (javascript):
```javascript
//前端代码
uni.chooseImage({
  count: 1,
  success(res) {
    console.log(res);
    if (res.tempFilePaths.length > 0) {
      let filePath = res.tempFilePaths[0]
      //进行上传操作

      // promise方式
      const result = await uniCloud.uploadFile({
        filePath: filePath,
        cloudPath: 'a.jpg',
        onUploadProgress: function(progressEvent) {
          console.log(progressEvent);
          var percentCompleted = Math.round(
            (progressEvent.loaded * 100) / progressEvent.total
          );
        }
      });

      // callback方式，与promise方式二选一即可
      uniCloud.uploadFile({
        filePath: filePath,
        cloudPath: 'a.jpg',
        onUploadProgress: function(progressEvent) {
          console.log(progressEvent);
          var percentCompleted = Math.round(
            (progressEvent.loaded * 100) / progressEvent.total
          );
        },
        success() {},
        fail() {},
        complete() {}
      });

    }
  }
});
```

Example 3 (javascript):
```javascript
// 客户端获取临时文件示例源码
// promise方式
uniCloud.getTempFileURL({
		fileList: ['cloud://test-28farb/a.png']
	})
	.then(res => {});

// callback方式，与promise方式二选一
uniCloud.getTempFileURL({
	fileList: ['cloud://test-28farb/a.png'],
	success() {},
	fail() {},
	complete() {}
});
```

Example 4 (javascript):
```javascript
// 客户端获取临时文件示例源码
// promise方式
uniCloud.getTempFileURL({
		fileList: ['cloud://test-28farb/a.png']
	})
	.then(res => {});

// callback方式，与promise方式二选一
uniCloud.getTempFileURL({
	fileList: ['cloud://test-28farb/a.png'],
	success() {},
	fail() {},
	complete() {}
});
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/storage.html

**Contents:**
- # 概述
  - # 文件权限
  - # 目录支持
- # 客户端API
  - # uploadFile(Object object)
    - # 请求参数
    - # 响应参数
    - # 示例代码
  - # getTempFileURL(Object object)
    - # 请求参数

阿里云、腾讯云、支付宝云均支持设置文件权限。

腾讯云和阿里云支持设置云存储的文件权限。当上传的文件不希望被其他人访问时（比如身份证照片），需配置权限：

uniCloud支付宝云版支持云存储的文件夹权限，可以通过创建私有权限的文件夹，来保证改文件夹下的所有文件无法被公开读取，而必须通过uniCloud.getTempFileURL获取的临时URL来进行访问。

扩展存储 扩展存储支持文件级别的公有、私有权限设置，详见updateFileStatus

支付宝云和腾讯云支持以上传时指定的cloudPath作为文件路径进行文件存储。

阿里云在HBuilderX 3.8.5及之后版本支持以上传时指定的cloudPath作为文件路径进行文件存储，需要在上传时指定参数cloudPathAsRealPath: true来启用目录支持。为兼容旧版阿里云表现cloudPathAsRealPath默认为false。对于客户端和本地云函数此调整在HBuilderX 3.8.5及之后的版本生效，对于云端云函数此调整自2023年6月17日生效。

阿里云在cloudPathAsRealPath为false时传的文件都存储在cloudstorage目录下，2023年6月17日起访问uniCloud web控制台云存储页面可以看到目录结构。需要注意cloudPathAsRealPath为true时，云函数使用同样的cloudPath上传文件会覆盖旧文件，客户端使用同样的cloudPath则会报policy_does_not_allow_file_overwrite。

在uni-app前端进行云存储的操作（不是在云函数里操作），包括在前端上传、删除文件。

腾讯云支持配置云存储权限，需搭配腾讯云自定义登录使用，详情：自定义登录

支付宝云与阿里云不支持控制前端访问云储存的权限

云存储客户端api内部会使用uni.request、uni.uploadFile来发送请求，如果有这两个接口写拦截器务必准确区分要拦截的内容

客户端上传文件到云函数、云函数再上传文件到云存储，这样的过程会导致文件流量带宽耗费较大。所以一般上传文件都是客户端直传。

支付宝云、阿里云、腾讯云的单文件大小限制为5GB

支付宝小程序开发工具上传文件到腾讯云时可能会返回失败，请以真机为准

各个小程序平台运行时，网络相关的 API 在使用前需要配置域名白名单。参考

腾讯云使用自定义登录的方式确定用户身份。以下以默认权限”所有用户可读，仅创建者及管理员可写“为例进行讲解

默认情况下用户以匿名身份登录（为了方便暂时称此身份为“匿名用户A”）

匿名用户A身份过期之后再次获取的身份并不是”匿名用户A“（暂记为”匿名用户B“），这时匿名用户B是没有权限覆盖匿名用户A上传的文件的。

如果使用了自定义登录，那么云存储就可以确定用户身份，这时候用户可以覆盖自己上传的文件，删除同理。

示例源码如下，请查看 pre > code 标签中的内容

在客户端把文件的fileid转换为临时URL。临时URL有有效期限制，避免其他人获取URL后可以持续访问该文件。

若fileid对应的文件权限是公共权限，则此时获取到的URL是永久的。

自HBuilderX 3.1.0起阿里云也支持此接口，但仅为抹平和腾讯云的接口差异。因为阿里云的云存储不支持权限控制。

自HBuilderX 4.76版本起阿里云云存储支持权限控制。

示例源码如下，请查看 pre > code 标签中的内容

阿里云迁移服务空间后，旧云存储url需要通过此接口获取新服务空间的cdn链接

通过ui界面选择文件（图片/视频）并直接上传到云存储。

同时提供了选择回调事件，方便对选择后的图片进行压缩等二次处理，然后再上传。

此接口根据type不同接收兼容性也略有差异

onChooseFile(Object OnChooseFileRes)

选择图片的回调事件。方便对选择后的图片进行压缩、裁剪等二次处理，然后再上传。

示例源码如下，请查看 pre > code 标签中的内容

如果onChooseFile回调有返回值，此返回值会用来替换实际选择的文件，用以上传。可以在此回调内对文件进行额外的处理，通过在onChooseFile内返回一个promise来阻塞上传，在此期间可以对文件进行额外处理。

示例源码如下，请查看 pre > code 标签中的内容

OnUploadProgress(Object OnUploadProgressRes)

OnUploadProgressRes结构如下

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

注意：仅腾讯云支持此API，且使用时，需搭配腾讯云提供的自定义登录和权限设置使用；阿里云、支付宝云不支持此API。

不建议使用此API。删除云存储文件是一个高危操作，应该由云函数进行权限校验后由云函数来删除云存储的文件。

示例源码如下，请查看 pre > code 标签中的内容

某些场景下需要使用客户端未关联的服务空间的云存储，此时可以通过uniCloud.init 方法获取对应空间的实例用于上传文件

示例源码如下，请查看 pre > code 标签中的内容

在云函数中操作云存储文件（不是在前端），包括在云函数里上传、删除云存储文件。

如果是从客户端上传文件，一般不建议先把文件从客户端上传到云函数，再由云函数上传到云存储，而是建议客户端直传云存储。详见：https://uniapp.dcloud.io/uniCloud/storage?id=uploadfile

HBuilderX 3.1.0之前版本如使用阿里云，请在客户端通过uniCloud.uploadFile进行上传

uploadFileOptions参数说明

示例源码如下，请查看 pre > code 标签中的内容

getTempFileURLOptions参数说明

示例源码如下，请查看 pre > code 标签中的内容

删除云存储文件是高危操作，不建议在客户端操作，而建议在云函数中操作。

deleteFileOptions参数说明

示例源码如下，请查看 pre > code 标签中的内容

云函数下载已上传至云存储的文件到云函数代码空间内。阿里云直接使用http请求url下载即可，无需使用downloadFile接口。

downloadFileOptions参数说明

示例源码如下，请查看 pre > code 标签中的内容

阿里云迁移服务空间后，旧云存储url需要通过此接口获取新服务空间的cdn链接

阿里云商用版目前仍可使用此功能，但是未来可能会进行计费

使用阿里云作为服务商时，云存储支持直接使用restful api对资源进行处理，下表列出支持的操作类型。

如果你的数据库及云函数使用腾讯云，也是可以使用阿里云云存储的。详细用法参考：连接多个服务空间

使用腾讯云作为服务商时，云存储通过数据万象提供图片缩放、图片水印等计算功能。

数据万象是腾讯云的一个按量计费产品，月初生成上个月的账单，并从账号余额中扣除相关费用。故若在腾讯云中使用图片缩放、图片水印等功能，首先需保证账号余额充足，否则可能会触发账号级停服风险！

说明：数据万象月初产生的账单，会从uniCloud账号余额中自动扣除，相关费用及单价完全和腾讯云保持一致，具体可参考数据万象 - 计费方式 。

**Examples:**

Example 1 (javascript):
```javascript
//前端代码
uni.chooseImage({
  count: 1,
  success(res) {
    console.log(res);
    if (res.tempFilePaths.length > 0) {
      let filePath = res.tempFilePaths[0]
      //进行上传操作

      // promise方式
      const result = await uniCloud.uploadFile({
        filePath: filePath,
        cloudPath: 'a.jpg',
        onUploadProgress: function(progressEvent) {
          console.log(progressEvent);
          var percentCompleted = Math.round(
            (progressEvent.loaded * 100) / progressEvent.total
          );
        }
      });

      // callback方式，与promise方式二选一即可
      uniCloud.uploadFile({
        filePath: filePath,
        cloudPath: 'a.jpg',
        onUploadProgress: function(progressEvent) {
          console.log(progressEvent);
          var percentCompleted = Math.round(
            (progressEvent.loaded * 100) / progressEvent.total
          );
        },
        success() {},
        fail() {},
        complete() {}
      });

    }
  }
});
```

Example 2 (javascript):
```javascript
//前端代码
uni.chooseImage({
  count: 1,
  success(res) {
    console.log(res);
    if (res.tempFilePaths.length > 0) {
      let filePath = res.tempFilePaths[0]
      //进行上传操作

      // promise方式
      const result = await uniCloud.uploadFile({
        filePath: filePath,
        cloudPath: 'a.jpg',
        onUploadProgress: function(progressEvent) {
          console.log(progressEvent);
          var percentCompleted = Math.round(
            (progressEvent.loaded * 100) / progressEvent.total
          );
        }
      });

      // callback方式，与promise方式二选一即可
      uniCloud.uploadFile({
        filePath: filePath,
        cloudPath: 'a.jpg',
        onUploadProgress: function(progressEvent) {
          console.log(progressEvent);
          var percentCompleted = Math.round(
            (progressEvent.loaded * 100) / progressEvent.total
          );
        },
        success() {},
        fail() {},
        complete() {}
      });

    }
  }
});
```

Example 3 (javascript):
```javascript
// 客户端获取临时文件示例源码
// promise方式
uniCloud.getTempFileURL({
		fileList: ['cloud://test-28farb/a.png']
	})
	.then(res => {});

// callback方式，与promise方式二选一
uniCloud.getTempFileURL({
	fileList: ['cloud://test-28farb/a.png'],
	success() {},
	fail() {},
	complete() {}
});
```

Example 4 (javascript):
```javascript
// 客户端获取临时文件示例源码
// promise方式
uniCloud.getTempFileURL({
		fileList: ['cloud://test-28farb/a.png']
	})
	.then(res => {});

// callback方式，与promise方式二选一
uniCloud.getTempFileURL({
	fileList: ['cloud://test-28farb/a.png'],
	success() {},
	fail() {},
	complete() {}
});
```

---

## # uni扩展存储

**URL:** https://doc.dcloud.net.cn/uniCloud/ext-storage/intro.html

**Contents:**
- # uni扩展存储
- # 产品优势
  - # 价格更便宜
  - # 功能更强大
- # 常见问题

因阿里云、腾讯云等serverless厂商未针对uniCloud服务空间提供CDN流量包的销售，uniCloud内置云存储的CDN费用，常被开发者吐槽。

为帮助开发者降低费用，DCloud联合业内其它主流CDN厂商，单独提供了价格更便宜、功能更强大的uniCloud扩展存储。

uniCloud扩展存储相比uniCloud内置云存储，最大的优势就是：价格更便宜、功能更强大。

uniCloud扩展存储CDN费用采用阶梯计价模式，起步价是0.12元/GB，起步就比uniCloud内置云存储的按量计费便宜1/3。随着每月消耗CDN流量的增加，uniCloud扩展存储的价格可比uniCloud内置云存储便宜50%以上。

uniCloud云存储同样比传统云厂商的CDN便宜，即使你目前的后端业务未使用uniCloud，也可以基于性价比考虑，将对象存储及CDN先迁移到uniCloud扩展存储。

如果你需要存储类似身份证照片等敏感文件时，uniCloud内置存储就有点不太友好。腾讯云虽支持文件权限，但易用性欠缺；阿里云直接不支持私有存储。

uniCloud扩展存储支持文件级别的权限设置，可以精准设置具体文件的公开、私有访问权限，详见修改文件状态。

扩展存储不支持当前端托管使用，只适合当云存储使用

是的，因为扩展存储是延迟计费，可能会出现账户欠费的情况，因此需要缴纳保证金，如果之前开通其他uniCloud服务、且已缴纳过保证金，则无需再缴纳保证金。

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/storage/policy-tcb.html

**Contents:**
- # 简介
- # 安全规则示例
- # 配置说明
- # 云存储操作类型
- # 表达式
  - # 变量
  - # 运算符

本文档是腾讯云自定义登录的配套权限说明问题。uniCloud中并不推荐这种用法，详见。

如需在前端直接删除云存储，那么为了数据安全，需要一套权限规则，开发者可以在uniCloud web控制台上自定义安全规则，限制客户端对云存储的访问权限。本文档主要介绍如何配置安全规则以及表达式的相关说明。

示例源码如下，请查看 pre > code 标签中的内容

开发者可以在uniCloud控制台设置云存储权限。如下图所示，可以使用默认的四条规则，也可以点击切换到安全规则自行配置JSON格式的权限规则。

表达式是伪代码的语句，配置的时候不能过长。

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (text):
```text
// 云存储
// 所有人可读，仅创建者可写
{
  "read": true,
  "write": "resource.openid == auth.uid"
}
// 非匿名用户可读，仅创建者可写
{
  "read": "auth.loginType != 'ANONYMOUS'",
  "write": "resource.openid == auth.uid"
}
```

Example 2 (unknown):
```unknown
// 云存储
// 所有人可读，仅创建者可写
{
  "read": true,
  "write": "resource.openid == auth.uid"
}
// 非匿名用户可读，仅创建者可写
{
  "read": "auth.loginType != 'ANONYMOUS'",
  "write": "resource.openid == auth.uid"
}
```

Example 3 (text):
```text
//云存储
{
  "read": "resource.openid == auth.uid", //仅创建者可读
  "write": "resource.openid == auth.uid" //仅创建者可写
}
```

Example 4 (unknown):
```unknown
//云存储
{
  "read": "resource.openid == auth.uid", //仅创建者可读
  "write": "resource.openid == auth.uid" //仅创建者可写
}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/storage/authentication.html

**Contents:**
- # 名词解释
- # 云函数接口
  - # uniCloud.customAuth
  - # auth.createTicket
  - # auth.getUserInfo
- # 客户端接口
  - # uniCloud.customAuth
  - # auth.signInWithTicket
  - # auth.getLoginState
  - # auth.getUserInfo

本功能的主要作用是前端删除云存储的文件，并不推荐这种用法。

腾讯云提供了一套自己的用户权限，这套系统和uni-id不同，不支持编程，不能用于业务系统的真实账户。仅用于云存储的前端管理。

在腾讯云的概念里，默认情况下所有用户都是通过匿名登录访问云存储的，自定义登录提供了在云端区分用户身份的能力。开启腾讯云自定义登录后，每个用户会在腾讯云的后台有一个身份标记，从前端上传文件到云存储时，腾讯云会自动给文件加入这个标记。如果同时在云存储权限配置里配置了仅创建者可写，则前端可以直接删除这个云存储，删除时腾讯云会自动校验文件上传者的userId和当前用户的userId一致时才允许删除。

在微信小程序云的开发中，自定义登录还可以用于前端操作数据库。

但因为腾讯云提供的这套方案不够灵活和完善，uniCloud单独做了uni-id用于完善的账户体系，单独做了clientDB，用于完善快捷的前端操作数据库。

所以目前腾讯云的自定义登录功能，在uniCloud中的价值只剩下前端删除云存储。DCloud不建议开发者这么用，前端直传云存储不需要腾讯云自定义登录，而删除云存储，还是应该在云端进行。

重要：自HBuilderX 2.9.12起，此接口由uniCloud.auth调整为uniCloud.customAuth，短时间内仍会兼容uniCloud.auth

示例源码如下，请查看 pre > code 标签中的内容

云端根据用户id创建票据用于客户端登录到对应的云厂商

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

任何方式登录成功后，可以调用 getUserInfo 获得用户的身份信息。

示例源码如下，请查看 pre > code 标签中的内容

重要：自HBuilderX 2.9.12起，此接口由uniCloud.auth调整为uniCloud.customAuth，短时间内仍会兼容uniCloud.auth

示例源码如下，请查看 pre > code 标签中的内容

使用云函数接口createTicket返回的票据进行登录，详细描述参考登录流程

示例源码如下，请查看 pre > code 标签中的内容

开发者可以通过 getLoginState() 来获取当前的登录状态，调用 getLoginState() 后，SDK 会识别本地是否有登录状态，如果有，则会尝试刷新登录状态，若刷新登录状态成功，则会返回新的登录状态，否则返回 undefined。

示例源码如下，请查看 pre > code 标签中的内容

任何方式登录成功后，可以调用 getUserInfo 获得用户的身份信息。

示例源码如下，请查看 pre > code 标签中的内容

uniCloud允许开发者使用特定的登录凭据Ticket对用户进行身份认证。开发者可以使用服务端 SDK来创建Ticket，并且将Ticket传入到应用内，然后调用signInWithTicket()获得登录态。

登录uniCloud控制台uniCloud控制台 ，在自定义登录中，点击“生成并下载”

注意：重复生成私钥会使之前生成的私钥失效，并导致用户登录状态失效

获取私钥文件（credentials.json）之后，放在需要生成Ticket的云函数内index.js同级即可

服务端 SDK内置了生成Ticket的接口，开发者需要提供一个自定义的customUserId作为用户的唯一身份标识。Ticket有效期为5分钟，过期则失效。

每个用户的customUserId不能相同，每次用户重新登录时，原有的登录态将会失效。

Ticket一般在验证了用户名密码成功之后下发

示例源码如下，请查看 pre > code 标签中的内容

创建Ticket之后，开发者应将Ticket发送至客户端，然后使用客户端SDK提供的 signInWithTicket() 登录uniCloud：

示例源码如下，请查看 pre > code 标签中的内容

uniCloud允许开发者使用匿名登录的方式进行静默授权，可以避免强制登录。在匿名状态下可正常的调用uniCloud的资源，开发者同时可以配合安全规则针对匿名用户制定对应的访问限制。

匿名用户如果要重新使用开发者提供的身份登录，可以调用auth.signInWithTicket来进行。参考

目前uniCloud支持将匿名用户转化为正式用户，此转正用户将会继承匿名用户在云端创建的资源，流程如下：

示例源码如下，请查看 pre > code 标签中的内容

当登录态失效时，会触发这个事件，开发者可以在这个事件回调内，尝试重新登录 uniCloud。

示例源码如下，请查看 pre > code 标签中的内容

JS SDK 会在登录态生效期间，自动刷新和维护短期访问令牌（access token），每次成功刷新时会触发此事件。

对于两种登录态并存（uniCloud、自身业务登录态）的应用，这个事件可以用于同步登录态之间的状态。

示例源码如下，请查看 pre > code 标签中的内容

shouldRefreshAccessToken 接收一个 callback 函数，并且会在刷新短期访问令牌前调用此 callback 函数，根据返回值决定是否要刷新短期访问令牌。

对于两种登录态并存（uniCloud、自身业务登录态）的应用，可以在 callback 内判断自身业务登录态是否失效，从而决定是否续期 uniCloud 的短期访问令牌。

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (js):
```js
const auth = uniCloud.customAuth()
```

Example 2 (js):
```js
const auth = uniCloud.customAuth()
```

Example 3 (js):
```js
auth.createTicket(String uid, Object options)
```

Example 4 (js):
```js
auth.createTicket(String uid, Object options)
```

---

## # uni-cdn

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-cdn/intro.html

**Contents:**
- # uni-cdn
- # 产品优势
- # 业务开通
- # 使用方式

CDN一直是各种App、小程序的费用消耗大头。单个开发者，因用量有限，很难直接从云厂商拿到低价折扣。

DCloud聚合所有DCloud开发者资源，跟业内云厂商合作，拿到了极具性价比的CDN资源，这就是uni-cdn。

uni-cdn的最大优势就是价格便宜，相比业内主流的云厂商官方报价：

uni-cdn基于uniCloud扩展存储封装而来，开通方式参考uniCloud扩展存储 - 开通指南。

如果你已经使用了uniCloud，或已经有一个服务空间，则在该空间下开通云存储-扩展存储，即可使用uni-cdn。

如果你的后端尚未使用uniCloud，你可以开通一个免费的阿里云、支付宝小程云的服务空间，然后在该免费空间下开通扩展存储，即可使用uni-cdn。

不管你的业务后端是否已使用uniCloud，你都可以基于uniCloud web控制台 ，对CDN文件进行上传、下载、获取连接等操作。

如果你已开始使用uniCloud，则你可以基于uniCloud API对文件进行上传、删除等管理操作，详见：开发指南

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/faq/storage.html

**Contents:**
- # 云存储相关问题
  - # 云存储文件无法访问，图片、apk等文件无法下载 || 控制台获取文件报错 Access Denied
  - # 空间过期停服或账号欠费停服，续费或充值后服务恢复，但云存储仍无法访问
  - # 如何查询云存储哪些文件访问较多，消耗流量较大？
  - # 还没有使用，就多了几次读写次数
  - # 云存储的CDN费用感觉有点贵，有没有更好的方案？

前往服务空间详情查看cdn相关资源用量是否超上限，可通过以下方案解决：

停服恢复后，云存储cdn访问恢复大约需要10分钟左右

可开启“cdn安全策略”，开启后支持查看前一日topUrl、topIp、topReferer，文档：https://doc.dcloud.net.cn/uniCloud/storage/cdn-security-policy.html

云存储的读写次数，并不一定是针对文件的，以下操作也会被计算读写次数：

为帮助开发者降低费用，DCloud联合业内其它主流CDN厂商，单独提供了价格更便宜、功能更强大的uniCloud扩展存储，详见文档 。

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/storage

云存储提供稳定、安全、低成本、简单易用的云端存储服务，支持任意数量和形式的非结构化数据存储，例如图片、文档、音频、视频、文件等。

开发者使用uniCloud的云存储，无需再像传统模式那样单独去购买存储空间、CDN映射、流量采购等；

uniCloud的云存储分为内置存储和扩展存储：

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/ext-storage/service.html

**Contents:**
- # 业务开通
- # 业务充值
  - # 充值保证金
  - # 充值余额
- # 服务协议

扩展存储是延迟计费的，使用前需要先充值200元保证金，用于欠费的担保。保证金是账号级的、可在不同业务间复用，若你在使用其他uniCloud服务时 ，已充值保证金，则无需重复充值。

在uniCloud web控制台前往【费用中心】-【按量余额充值】充值保证金（若保证金账户余额≥200元则无需充值）

在uniCloud web控制台前往【费用中心】-【按量余额充值】充值扩展存储余额

七牛云提供了服务等级协议（SLA），以七牛云官网标准协议为准。

存储服务等级协议：https://www.qiniu.com/agreements/sla/kodo

CDN服务等级协议：https://www.qiniu.com/agreements/sla/fusion

七牛云用户协议：https://www.qiniu.com/agreements/user-agreement

隐私政策：https://www.qiniu.com/agreements/privacy-right

如果您购买了七牛云版的uniCloud扩展存储的，且七牛云未满足其承诺的服务标准，则可以索赔。

DCloud将负责为您协调七牛云的赔偿。赔偿标准和相关规定见上述服务等级协议。

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/storage/cdn-security-policy.html

**Contents:**
- # CDN安全策略
- # 简介
- # 功能对比
- # Referer防盗链
  - # 如何配置Referer防盗链
  - # 各平台小程序默认Referer
  - # App中Referer防盗链
- # UA黑/白名单
  - # 如何配置UA黑/白名单
  - # 注意事项

本功能仅阿里云、支付宝云服务空间支持。配置路径：进入uniCloud控制台 --> 服务空间详情 --> 云存储 --> 空间内置存储-->参数配置

云存储及前端网页托管上传的文件在对外分发后，只需知道文件的http链接，公网上是可以随意访问的。这可能会造成CDN流量被刷、有价值的图片视频被盗链，导致资金损失。

为提升CDN资源的访问安全性，系统支持配置Referer防盗链、IP黑/白名单、UA黑/白名单来实现对访客身份的识别和过滤，从而限制访问CDN资源的用户。

注意： 阿里云的访问报表功能有开通门槛：当前账号下所有服务空间昨日 CDN 流量大于 1MB 时，可申请开通报表。访问报表存在一天延迟，开通当天的数据将在次日生成。 其中，CDN流量包含云存储及绑定自定义域名的前端网页托管。 而支付宝云对此功能无使用限制，无需满足流量条件，即可直接查看访问报表。访问报表同样存在一天延迟。

Referer防盗链，是基于HTTP请求头中Referer字段来设置访问控制规则，实现对访客的身份识别和过滤，防止资源被非法盗用。

配置Referer黑白名单后，CDN会根据配置的规则识别请求身份，允许或拒绝访问请求。允许访问请求，CDN会返回资源链接；拒绝访问请求，CDN会返回403响应码。

访问Referer防盗链项，点击编辑按钮来配置规则。您可根据业务需求，设置Referer黑名单或白名单。

例如，你的web网站地址为 abc.com，那么可以设定白名单为 abc.com，那么除了这个网站，其他来源请求都会被禁止访问cdn。

如果您的应用是小程序，可将小程序平台默认Referer配置到白名单规则中，以允许访问资源。

注意：如果您启用了白名单，又没有填写上述网址，那么这些小程序将无法访问您的cdn。

App中请求cdn时的referer为空。也不支持指定。如果已设置黑/白名单则在App中无法访问资源。

如需支持App访问，请务必开启高级配置中的允许通过浏览器地址栏直接访问资源URL，即允许空Referer访问CDN资源。

此时空Referer及命中黑/白名单规则的请求可正常访问资源。

在App中，如需指定某App才能访问cdn，不是通过referer，而是通过userAgent，具体见下一节。

User-Agent是HTTP请求头的一部分，包含用户访问时所使用的操作系统及版本、浏览器类型及版本等标识信息。

配置UA黑/白名单后，用户请求资源时，CDN将获取用户请求时HTTP请求头中的User-Agent字段，同配置中的黑/白名单进行匹配来实现对访客身份的识别和过滤，保证只从您允许的客户端UA才能访问cdn。

访问UA黑/白名单项，点击编辑按钮来配置规则。

uni-app的app端，有默认UA，也可以自定义UA。

如需指定某个特殊UA才能访问cdn，需在manifest.json中配置。详见App的默认UA和自定义UA教程

通过识别客户端IP来过滤用户请求，拦截特定IP的访问或者仅允许特定IP的访问，可以用来解决恶意IP盗刷、攻击等问题。

访问IP黑/白名单项，点击编辑按钮来配置规则。

通过访问报表功能，您可以查询云存储及前端网页托管的访问统计数据；通过分析数据，便于了解业务运行状况。

访问报表统计并展示了用户访问最多的Referer、URL和IP三项数据，您可以根据报表数据及业务需求来配置相应的访问控制规则以提高CDN的安全性。

因为http头其实是可以伪造的，所以使用referer和ua没有那么绝对的安全。

ip虽然是不可伪造的，但面对海量用户无法配置ip白名单。

一般在配置referer和ua后，需继续通过查看报表，发现可疑的ip并禁封。

另外，CDN节点处理恶意访问请求的过程中需要消耗CPU处理资源，CDN节点响应恶意请求4xx状态码的过程中需要消耗流量带宽资源，因此命中安全策略被拒绝的请求仍会产生请求数及响应4xx状态码产生的CDN流量费用。

这是行业现状，也是业内cdn通行的安全防护措施。uniCloud已将阿里云cdn的所有安全策略均透传出来。

---
