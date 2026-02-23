# Unicloud - Cloud Functions

**Pages:** 45

---

## # uni云开发软件版

**URL:** https://doc.dcloud.net.cn/uniCloud/software/index.html

**Contents:**
- # uni云开发软件版
- # 背景
- # 产品特征
- # 案例

uniCloud官网 自2020年推出，主打全栈+serverless云。

虽然serverless有很多优势，如弹性扩容、免运维。但很多开发者因为自身IT政策、历史资产、serverless的灵活性限制而无法使用uniCloud。

DCloud于2024年对外发布了uni云开发软件，它的产品形态变成了一个服务器软件，不再绑定serverless云，所以产品名称也去掉了cloud。开发者可以把这套软件安装在自己的服务器使用。

uni云开发软件版本质上是一个内置了uniCloud API和相关功能的定制Node Runtime。

安装好uni云开发软件版后，就可以运行uniCloud的云函数、云对象。uni-app也可以访问uni云开发软件版的服务器，实现云端一体的高效开发。

实际上DCloud的系统，很多都是运行在uni云开发软件版上的，比如 uniCloud.dcloud.net.cn 、dev.dcloud.net.cn 。

从开发工具、API、生态各维度，uni云开发软件版和serverless模式没有差别。开发者基于serverless版编写的uniCloud项目源码，可以平滑部署到软件版，前端uni-app代码、后端云函数、云对象等代码，均无需修改。

相比serverless模式，软件版多了运维的工作：

而如上工作，serverless版均无需进行，serverless版通过服务空间的概念，将云函数、云存储、云数据库、前端网页托管统一封装，开发者可一键开通所有业务。所有的运维、安全工作都由serverless云厂商处理。

相比serverless版，软件版的优势也不少：

存储方面，uni云开发软件版目前支持如下存储方案：

数据库方面，uni云开发软件版仅支持MongoDB，支持本地服务器上安装的MongoDB，也支持在云厂商购买单独的MongoDB实例。

未来serverless版升级后，软件版也会升级

综上，可见uni云开发软件版的适用的开发者是：

所以，uni云开发软件版仅面向企业开发者销售。售价详见

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-sec-check.html

**Contents:**
- # uni-sec-check 公共模块
- # 使用前必看
- # 配置
- # API
  - # 创建实例
  - # 检测文本
  - # 检测图片
  - # 检测音频
- # 微信检测结果异步通知示例
- # 1.x升级2.x指南

uni-sec-check是一个开源公共模块，用于帮助开发者进行内容安全检测，包括图片鉴黄和文字违规检测。在各种需要用户上传图片或录入文字到数据库的场景中，内容安全检测是非常必要的。通过使用该模块，您可以有效降低内容违规风险。”

本模块设计了provider概念，计划集成多家提供内容安全服务的供应商。

即目前只有微信内容安全检测一个provider

uni-sec-check公共模块仅能在云函数/云对象内使用。如果您不了解公共模块，请参阅 本插件依赖uni-open-bridge-common，且版本需≥1.1.2

插件市场地址：https://ext.dcloud.net.cn/plugin?name=uni-sec-check

uni-sec-check 自身没有配置文件，Ta依赖 uni-open-bridge 的配置 点击查看uni-open-bridge配置

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

在微信公众平台「开发」-「开发设置」-「消息推送」中，启用消息服务，提前保存好EncodingAESKey与token等信息。（此处不涉及微信验证服务器，请自行参考微信文档）

新建云函数（需开启云函数URL化）用于接收微信服务器通知消息，示例代码如下（代码仅供参考，未处理异常）：

示例源码如下，请查看 pre > code 标签中的内容

由于依赖了uni-open-bridge，2.0版本不会向下兼容，请按照以下步骤升级：

步骤一：在uni-config-center中创建配置文件

为了升级到uni-sec-check的V2版本，您需要在uni-config-center中创建uni-id目录，并创建config.json配置文件。如果该文件已经存在，请忽略此步骤。

配置文件的路径为uniCloud/cloudfunctions/common/uni-config-center/uni-id/config.json。

创建内容安全检测模块实例UniSecCheck增加必传参数requestId，示例如下

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (js):
```js
const uniSecCheck = new UniSecCheck({
	provider: 'mp-weixin',
	requestId: this.getUniCloudRequestId(), // 云函数内则写 context.requestId 云对象内则写 this.getUniCloudRequestId()
  // appId: '__UNI__XXX'
});
```

Example 2 (js):
```js
const uniSecCheck = new UniSecCheck({
	provider: 'mp-weixin',
	requestId: this.getUniCloudRequestId(), // 云函数内则写 context.requestId 云对象内则写 this.getUniCloudRequestId()
  // appId: '__UNI__XXX'
});
```

Example 3 (js):
```js
// 引入uni-sec-check公共模块
const UniSecCheck = require('uni-sec-check');
// 初始化实例
const uniSecCheck = new UniSecCheck({
	provider: 'mp-weixin',
	requestId: this.getUniCloudRequestId(), // 云函数内则写 context.requestId 云对象内则写 this.getUniCloudRequestId()
});
const checkRes = await uniSecCheck.textSecCheck({
	content: '', // 文本内容，不可超过500KB
	openid: '', // 用户的小程序openid
	scene: 2, // 场景值
	version: 2, // 接口版本号
});
console.log('checkRes: ', checkRes);
```

Example 4 (js):
```js
// 引入uni-sec-check公共模块
const UniSecCheck = require('uni-sec-check');
// 初始化实例
const uniSecCheck = new UniSecCheck({
	provider: 'mp-weixin',
	requestId: this.getUniCloudRequestId(), // 云函数内则写 context.requestId 云对象内则写 this.getUniCloudRequestId()
});
const checkRes = await uniSecCheck.textSecCheck({
	content: '', // 文本内容，不可超过500KB
	openid: '', // 用户的小程序openid
	scene: 2, // 场景值
	version: 2, // 接口版本号
});
console.log('checkRes: ', checkRes);
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/concepts/database.html

uniCloud 提供了 2 种类型的 nosql 数据库。

uniCloud阿里云版的云数据库就是 MongoDB 的 serverless版；uniCloud腾讯云版的云数据库是兼容 MongoDB 的自研数据库；uniCloud支付宝云版的云数据库是兼容部分 MongoDB 语法的自研数据库；

数据库中的每条记录都是一个 JSON 格式的对象。

一个数据库可以有多个集合（相当于关系型数据中的表），集合可看做一个 JSON 数组，数组中的每个对象就是一条记录，记录的格式是 JSON 对象。

MongoDB的传统操作方法还是比较复杂，uniCloud提供了更多简单操作数据库的方案，包括类似 SQL 的 JQL 语法、clientDB等技术。

在uniCloud中，云数据库、MongoDB数据库，这些概念一般都是指这个数据库，更多云数据库介绍参考。

同时针对支付宝云和阿里云专门推出了扩展数据库，扩展数据库在 ​​性能上限、成本控制、功能自由度​​ 和 ​​容灾能力​​ 上全面领先空间内置数据库，尤其适合需要 ​​弹性扩展、高并发处理、自动化运维​​ 或 ​​多云架构​​ 的企业级场景，具体可参考。

redis 是一种可以运行在内存中的键值对数据库，它的能力没有MongoDB强大，但由于可运行在内存中，它的性能远超常规数据库。

redis 也使用 json 方式 key/value 键值对存储数据。更多文档参考

如果开发者需要其他数据库，比如 MySQL、ElasticSearch、数据湖，这些数据库没有在uniCloud的服务空间内置，云函数中通过 Node.js 的 api 可以访问这些远程数据库。

如果是业务方面的 MySQL，建议通过 uniCloud web 控制台数据导入或通过云函数将 MySQL 数据导入到 uniCloud 的云数据库中，这样速度比连接远程 MySQL 数据库要更快， 并且可以使用 JQL、clientDB 等一系列 uniCloud 提供的数据库操作技术，uniCloud 庞大的生态如 uni-id、uni-admin 也都只支持 uniCloud 云数据库。

如果是 es搜索、大数据分析，则应该通过云函数中 nodejs API 远程连接这些数据库使用。

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/cf-functions.html

**Contents:**
- # 简介
- # 云函数的分类
- # 客户端和云函数的通信
  - # clientDB方式
  - # 云对象方式
  - # 普通云函数callFunction方式
  - # 云函数URL化方式
  - # 云函数请求中的中间状态通知通道
  - # uniCloud响应体规范
    - # HBuilderX 3.6.10及之后版本的错误规范

云函数是运行在云端的 JavaScript 代码，是基于 Node.js 的扩展。

在常规的 Node API 基础上，uniCloud的云函数环境内置了uniCloud对象，这个对象内置了网络、数据库等各种API。开发者未学习过 Node.js 也没有关系，只需要看uniCloud的文档，掌握这个uniCloud对象的API即可。

每个云函数是一个js包，在云函数被调用时，由 serverless 调度系统分配硬件资源启动一个 node 环境来运行这个云函数。

在HBuilderX中可以新建云函数（HBuilderX 3.4 同时可以新建云对象）。

每个云函数是一个目录，其中普通云函数有index.js入口文件，云对象的入口文件则是index.obj.js。

一个最简单的云函数只需要这个入口js文件，在里面编写代码即可。当然也可以在这个js中require该云函数目录下的其他js、json文件。

云函数的配置文件和 npm规范 相同，在云函数目录下可新建一个 package.json 来存放配置。uniCloud云函数扩展了 package.json，增加了一些特有的配置项。详见

云函数启动后实例会保留一段时间（如15分钟），超过保留期后若该云函数一直没有被再调用，那这个实例会被释放。所以云函数有冷启动的概念。不过由于js实例的启动要比php和java更快，所以js更适合serverless方式。

云函数有若干子概念，包括 普通云函数、云对象、公共模块、clientDB的action云函数、uniCloud扩展库。

HBuilderX中uniCloud项目的云函数均在项目的uniCloud/cloudfunctions目录下，目录结构如下：

uni-app客户端和传统服务器通信时，使用uni.request的ajax请求方式。uniCloud下不再使用它，有更好的云端一体的通信方式。

uniCloud体系里，客户端和服务端的云函数通信，有4种方式：

云函数是uniCloud的基础，本质上 clientDB 和 云对象 都是建立在云函数上针对特定场景的优化。

clientDB分API方式和组件方式，此处使用API方式来演示

示例源码如下，请查看 pre > code 标签中的内容

由于篇幅较长，学习clientDB需另见文档clientDB

如果客户端使用uni-app开发，且向uniCloud服务空间的请求主要是为了操作云数据库（无论增删改查），那么推荐使用clientDB方式，由uni-app客户端直接操作云数据库。

如果操作数据库的同时，还需要同时执行一些云端逻辑：HBuilderX 3.6.11以前使用action云函数；从HBuilderX 3.6.11开始，推荐使用数据库触发器替代action云函数。

云对象和clientDB最大的区别，是云对象把数据库操作（以及其他逻辑）封装在云对象的方法里面。

它无法像clientDB那样无需开发服务器代码，它仍需在客户端和云端分别写代码。但它的应用场景不受限制。上文中不适用clientDB的情况，都可以使用云对象解决。

云端云对象代码，云对象名称：testco，有一个sum方法

示例源码如下，请查看 pre > code 标签中的内容

然后在客户端的js中，import这个testco对象，调用它的sum方法

示例源码如下，请查看 pre > code 标签中的内容

在HBuilderX 3.5.2之前，需要URL化和定时运行时，只能使用普通云函数；在HBuilderX 3.5.2+，云对象也支持了URL化和定时运行。

官方不推荐开发者使用云函数，有相关需求推荐使用云对象替代云函数。

目前官方还未提供基于云对象的router模式的框架，有相关需求可以使用三方框架。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

由于篇幅较长，需另见文档云函数callfunction方式

可以让云函数/云对象生成一个HTTP URL。这样非uni-app应用，可以通过ajax请求和云函数/云对象通信。

在 uniCloud Web控制台进行URL化配置。

云函数在执行期间可以将中间状态发送给客户端，详情参考：云函数请求中的中间状态通知通道

uniCloud响应体规范（uniCloud response format），是DCloud制定的、服务器给客户端返回json数据的一种建议格式。

云对象、clientDB、uni-id公共模块均支持此规范。

uniCloud服务器给客户端返回的数据格式一般是json，但json的格式具体是什么没有约定。比如返回错误码，是叫code还是叫errCode？错误内容是message还是errMsg？内容的国际化如何处理？

如果没有一套统一的格式，在客户端将无法编写有效的网络拦截器，无法统一处理错误。

另外，如果不同的插件，云端返回的数据格式千差万别，那使用者整合这些插件也会非常麻烦。国际化更无法落地。

为此DCloud推出了uniCloud响应体规范。

为了与uni-app前端的API错误回调风格统一，uniCloud响应体规范定义的云端返回信息（尤其是报错时）应包含errCode和errMsg。

示例源码如下，请查看 pre > code 标签中的内容

errCode在成功时应返回数字0,失败时应返回一个以插件id开头的“字符串”，每个单词以连字符（-）分割。做出这样的规定是为了防止不同插件之间出现重复错误码

以'uni-id-account-banned'错误码为例，uni-id为插件id，account-banned为错误缩写。

如果业务开发的代码并不发布插件市场，那么为了避免下载了一个市场的插件产生冲突，推荐使用不包含“-”的字符串来做errCode（插件市场的所有插件ID必须包含“-”）。

后续uniCloud会提供自动根据errCode对errMsg进行国际化处理的功能，开发者仅需保证云函数返回值满足uniCloud响应体规范即可。

errMsg用于存放具体错误信息，包括展示给开发者、终端用户的错误信息

除此之外响应体规范还包含newToken字段，用于token的自动续期（云对象接收含有newToken的响应后会自动更新storage内存储的uni_id_token及uni_id_token_expired，此行为新增于HBuilderX 3.4.13）。开发者仅在自行调用uni-id-common的checkToken等会产生新token的接口时才需要返回新token，uni-app客户端和uni-id-co之间会自动管理token及续期。

示例源码如下，请查看 pre > code 标签中的内容

HBuilderX内使用代码块returnu可以快速输入以下代码（HBuilderX 3.4.0及以上版本）:

示例源码如下，请查看 pre > code 标签中的内容

云函数支持 js 和 nodejs 的标准API，如console.log()、setTimeout()，另见nodejs官网 。nodejs版本，详见云函数运行环境

除了标准API外，云函数环境中内置了uniCloud对象，扩展了一批新API，实际开发中更常用的是uniCloud的扩展API。见下：

云函数调用uniCloud接口时（包括请求云函数、云对象、云存储等）可能存在抛出错误的场景，此时会抛出uniCloud标准的错误对象（以下记为uniCloudError），uniCloudError包含以下属性

另外uniCloudError对象上还有code属性和message属性，两者均不推荐使用。

云函数中支持访问本服务空间下的、或经授权的其他服务空间下的，数据库。

云函数中如需要请求其他http服务，则使用uniCloud.httpclient。无需额外依赖，就可以请求任何 HTTP 和 HTTPS 协议的 Web 服务。uniCloud.httpclient返回的是一个urllib实例 。

uniCloud.httpclient.request(URL,requestOptions)

默认情况下request接口不会处理返回的数据，即不传dataType参数时会返回buffer类型的数据，如需自动解析json格式的返回结果，需要将dataType设置为"json"

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

为简化http请求的调用uniCloud新增了uni.request调用方法类似的http请求接口uniCloud.request。

示例源码如下，请查看 pre > code 标签中的内容

实际业务中常有使用云函数发送formdata类型数据的需求，比如微信小程序提供的一些服务端接口（图片内容安全检测、识别图片二维码等），可以参考以下示例进行发送

示例源码如下，请查看 pre > code 标签中的内容

云函数无法作为websocket服务器使用，如有相关需求可以尝试使用uni-push 2.0实现，参考：uni-push 2.0。

本章节内容介绍云函数如何作为websocket客户端使用。为简化调用方式uniCloud新增了uni.connectSocket方法类似的接口uniCloud.connectSocket。

调用此接口返回SocketTask对象，见下一章节介绍

监听 WebSocket 接受到服务器的消息事件

WebSocket 接受到服务器的消息事件的回调函数

WebSocket 连接打开事件的回调函数

WebSocket 连接关闭事件的回调函数

以下云函数示例代码，从websocket服务器获取消息拼接后返回给客户端，如果遇到错误会抛出错误

示例源码如下，请查看 pre > code 标签中的内容

由于存在单实例多并发的情况，实例级的uniCloud对象，和每个请求request是一对多的关系。

这也造成了与请求相关的上下文，比如客户端信息，需要通过请求来获取。

为了更好的管理请求和请求相关的上下文，uniCloud提供了下面一批API。

示例源码如下，请查看 pre > code 标签中的内容

如没有配置单实例多并发，数组里只会返回一项内容。配置后可能会多项，正在并发的所有请求的requestId都会返回。

当返回多项时，在uniCloud对象上无法明确当前请求是数组中的哪一个。所以提供了其他方法来获取当前请求：

HBuilderX 4.21版本客户端上传clientInfo信息时不会将所有信息都传到云端。具体字段白名单如下：'appId', 'appLanguage', 'appName', 'appVersion', 'appVersionCode', 'appWgtVersion', 'browserName', 'browserVersion', 'deviceBrand', 'deviceId', 'deviceModel', 'deviceType', 'osName', 'osVersion', 'romName', 'romVersion', 'ua', 'hostName', 'hostVersion', 'uniPlatform', 'uniRuntimeVersion', 'uniRuntimeVersionCode', 'uniCompilerVersion', 'uniCompilerVersionCode'。如需让客户端上传更多clientInfo字段到云端，可以使用客户端api：uniCloud.setCustomClientInfo

同理，考虑到单实例多并发，uniCloud.getClientInfos()获取客户端信息也是一个数组。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如未开启单实例多并发，那么数组只有1项。单实例多并发场景下返回正在并发的所有请求的客户端信息列表。

getClientInfos返回的信息，是在客户端的uni.getSystemInfo 的基础之上，增加了一些额外的信息。

除了getSystemInfo返回字段外，还包含以下信息

除了uniCloud.getClientInfos()API，在云函数context和云对象this中，也可以直接获取当前客户端信息。

同上，为了兼容并发场景，获取云端信息uniCloud.getCloudInfos()返回的也是数组。

示例源码如下，请查看 pre > code 标签中的内容

除了uniCloud.getCloudInfos()API，在云函数context和云对象this中，也可以直接获取当前请求的云端信息。

上述3个API，都因为单实例多并发而被设计成数组方式。实际上，大多数开发者并不使用单实例多并发。

在不考虑单实例多并发时，也可以直接使用uniCloud的getRequestList、getClientInfos、getCloudInfos方法中第一个数组项。

或者在云对象的this和云函数的context里获取相关上下文信息也可以。

uniCloud的api中，有些api对应的实现，其代码体积较大，且这些功能并不是每一个云函数都会使用。为了方便开发者控制云函数的体积，设计了uniCloud扩展库的概念。

开发者可以对云函数目录点右键，管理公共模块和扩展库依赖，在其中选择要加载的扩展库。这个可视化界面对应的数据在云函数目录下的 package.json 内的extensions字段下。

注意：未引用扩展库的，使用uniCloud相应api时会报错。

以下是一个开启了redis扩展库的云函数package.json示例，注意此文件不支持注释，下方示例中的注释仅为演示

示例源码如下，请查看 pre > code 标签中的内容

云函数支持公共模块。多个云函数/云对象的共享部分，可以抽离为公共模块，然后被多个云函数引用。由于篇幅较长，详见

云函数的运行环境是 Node.js，因此我们可以使用 npm 安装第三方依赖。

注意：阿里云目前仅支持全量上传云函数（整个node_modules文件夹全部上传，会在上传前自动在本地安装依赖，不会直接使用云函数目录下的node_modules），因此提醒开发者精简依赖，否则可能会每次上传时间很慢，影响开发体验。并且太大的npm库影响云函数的运行性能。

腾讯云、支付宝云会在上传云函数后自动安装需要的npm依赖。

由于云函数环境缺少一些系统级依赖，而部分npm依赖安装时会针对不同平台进行编译安装，导致无法正常编译。

以下为已知无法在云端云函数环境中运行的npm依赖：

用法同客户端调用云函数，仍然是uniCloud.callfunction，但不支持callback形式。

示例源码如下，请查看 pre > code 标签中的内容

由于调用方不是uni-app客户端，云函数的context、云对象的this.getClientInfo等API无法获取客户端信息，包括 uni-id-token。

可以在云函数互调时手动传递 token ，或者校验调用来源（source）为云函数（function）时不验证用户 token。

云函数/云对象互相调用时调用方会通过公网访问被调用方，访问速度不如直接将逻辑放在调用方执行。使用前请确保你确实需要此功能。

HBuilderX 3.4.0版本之前云函数右键本地运行时，里面的代码再次callFunction会调用云端的云函数而不是本地云函数，此bug后续版本已修复。

除了调用三方云函数，事实上云函数还可以递归调用自己。

当一个云函数实例的资源不能满足需求，或超时时间不够用时。比如要给10万个用户发送短信，而短信发送接口一次调用最多支持50个手机号码，这样最少需要调用2000次接口才能完成；而一个云函数实例完成不了2000次接口的调用。这种场景就可以使用云函数递归调用，分解任务实现。

示例源码如下，请查看 pre > code 标签中的内容

注意：如果不小心把递归云函数写成死循环，就把云函数的内容全部删除，重新上传覆盖即可

在支付宝云与腾讯云服务空间的云函数内支持获取同账号下其他服务空间的uniCloud实例，参考：一个应用访问多个服务空间，并使用此实例调用对应服务空间的云函数。

示例源码如下，请查看 pre > code 标签中的内容

serverless是动态分配计算资源的，由此会引发的出一批特有概念：冷启动、实例、并发请求、无状态、伪全局变量。

基于云函数按需执行的特点, 函数在不被触发的时候, 计算资源是不被激活的。

当一个云函数初次被触发时，其完整过程如下：

函数被调用时，执行这些完整步骤的过程称作冷启动, 冷启动的耗时一般在一秒左右。

一个云函数实例冷启动后，serverless调度中心会保留这个实例一定时间。在实例保留期间，客户端再次请求云函数，不会触发冷启动，速度会更快。实例的详细定义见下

云函数实例和执行进程都被复用的情况下称之为热启动, 热启动性能要好非常多，因为它只有一个步骤：

如果一个云函数实例长时间没有被再次调用，则该计算实例会被回收；后续再次调用该云函数时，就会再次触发云函数的冷启动。

直观的体验表现为：隔了很久不用的云函数，第一次用就会比较慢，然后立即访问第二次，则很快，毫秒级响应。

注：冷启动虽慢但也不会超过1.5秒，如超过1.5秒应该是云函数写的有问题或网络有问题。

三家云厂商仍然在优化冷启动问题。目前给开发者的建议是：

实例，指云函数的一个执行环境，可以简单的理解为一个node进程。

每次客户端发起请求（request）时，serverless的调度中心会查看已启动、且空闲的实例，分配一个实例来接收这个请求。如果没有空闲实例，则新起一个实例。

新起一个实例需要一定时间，也即上文说的冷启动问题。详见冷启动

一个实例启动后，一般在1秒内就会完成请求，但serverless调度中心会保留这个实例一定时间（时间见上一节）。在实例保留期间，客户端再次请求云函数，不会触发冷启动。

也就是说，在实例保留期间，1个实例会接受多个客户端请求。

请求（request），指一次连接云函数的网络请求。不同请求有不同的上下文信息（比如客户端UA）。

所以想要获取客户端信息，一定注意不是在实例的全局对象上获取，而是需要在请求的上下文中获取。详见

在uniCloud阿里云版与支付宝小程序版中还提供了1个实例的多并发请求配置，即同一时间多个请求可以并发执行。 也就是同一时间的请求发到云函数时，没有配置单实例多并发会新开一个云函数实例，配置了单实例多并发则不会新开实例，在一个实例中增加并发。 详见单实例多并发。

一个云函数，可以同时存在多个实例。比如cf1云函数，如未配置单实例多并发，10个请求同时达到云函数，就会开10个实例。

不管开了多少实例，云函数的计费是按请求计费的。实例响应请求后到保留期结束之间，如果不发生新请求是不会计费的。

因为实例可能第一次启动，也可能已经启动，所以云函数中的js全局变量其实是伪全局变量。也就是云函数是无状态的。

在云对象中，写在module.exports = {}之前，云函数写在exports.main = async (event, context) => {}之前的变量定义，是伪全局变量。

以如下代码为例，count作为全局变量，当多次调用该云函数时，可能会出现变量累加的情况。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

上面2个示例中，实例未复用时，也就是冷启动时，count的值每次都是0；若实例被复用，则可能返回1、2、3等各种意外情况。

当然，可以用这个方法来获知一个实例被重用了多少次请求。

require由于存在缓存，也存在同样的问题。尽量不要直接修改require返回的内容。

uniCloud全局对象也是跨请求的，与请求相关的内容不应该挂载到uniCloud全局对象上。

由于上节提到的，uniCloud全局对象是实例级的、跨请求的，1个实例内uniCloud只会在冷启动时进行一次初始化。

所以与请求相关的上下文，比如客户端信息，需要通过请求来获取。

为了让开发者清晰的了解实例和请求的关系，uniCloud提供了如下方案。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果是uniCloud私有云， 如果想获取与请求相关的信息，比如这次请求的客户端UA，或云函数环境信息，无法直接在uniCloud全局对象中获取。

云函数入口入参包含一个event和一个context，这两个参数和请求相关，每次有新请求到云函数实例时就会有一个新的event对象和一个新的context对象

云对象的this和event、context类似，每个请求都对应一个单独的this。

默认情况下云函数仅支持单实例单并发，即同一时间一个实例仅可为一个请求服务（不同请求同一时间访问会被分派到不同实例进行处理）。不过在uniCloud web控制台中，阿里云可以通过修改云函数单实例并发度，可以修改云函数同一时间最多能处理多少请求。

当实例并发度设置为1时，需要创建3个实例来处理这3个请求，每个实例分别处理1个请求。而每开启一个实例都会引发云函数冷启动；

当云函数的实例并发度设置为10时（即1个实例可以同时处理10个请求），只需要创建1个实例就能处理这3个请求。这样后面2个并发请求不会有因云函数实例创建带来的冷启动问题。

相关文档：云函数实例及部分变量说明 、云函数的无状态

云函数详情页面配置单实例并发度即可，支持1-100之间的数值

旧版本uni-id公共模块指uni-id-common推出之前的版本。详见

示例源码如下，请查看 pre > code 标签中的内容

不同于旧版uni-id公共模块，新版uni-id-common不可直接require后使用，必须使用createInstance方法

开启单实例多并发后的全局变量复用并非一定是坏的结果，如果你很了解此行为，也可以对此进行有效的利用

例：ip-filter 中就利用云函数全局缓存一些ip访问信息来限制单ip访问频率，可以下载示例项目体验一下

受单实例多并发的影响，云函数全局存放与本次请求有关的信息会造成混乱。因此uniCloud提供了根据当前requestId获取客户端信息和云端信息。参考以下文档

云函数是运行在云端的代码，运行环境由云服务器弹性调配，这是和传统Node.js应用很大的区别。

换言之，云函数每次执行的宿主环境（可简单理解为虚拟机或服务器硬件）可能相同，也可能不同，因此传统Node.js开发中将部分信息存储本地硬盘或内存的方案就不再适合。

所以，不建议使用node的fs文件系统相关的API。建议通过云数据库、云存储、redis的方案替代。

书写云函数时应注意async、await的使用，nodejs有内置模块util可以将符合error-first形式callback的函数转换为promise形式，详情参考 ，比如以下示例：

示例源码如下，请查看 pre > code 标签中的内容

如果想在云函数内使用回调形式可以让云函数返回一个promise，如以下示例：

示例源码如下，请查看 pre > code 标签中的内容

腾讯云因为按 GBS 对云函数计费，在 node12 时，尤其要注意，如果未有效终止云函数，会一直计费

云函数运行在 node 环境中。可以使用 node api process.version 获取 node 版本。

node版本可以在云函数的package.json文件的cloudfunction-config->runtime字段进行配置，详情参考：云函数package.json

支付宝云云端云函数使用的时区是UTC+8。

阿里云和腾讯云云端云函数使用的时区是UTC+0，而不是 UTC+8，在云函数中使用时间时需特别注意。

云函数在HBuilderX本地运行时，时区则是电脑的时区，很可能是 UTC+8。建议统一使用时间戳，可以规避时区问题。

云函数除了代码，还有配置。在uniCloud web控制台 可以配置；在HBuilderX项目中，云函数根目录的package.json也是存放配置的地方。

云函数运行内存为单个云函数实例使用的内存。

支付宝云云函数默认运行内存512MB，阿里云正式版默认512MB，腾讯云云函数默认运行内存大小为256MB

计算云函数GBs资源消耗时腾讯云会以此内存*运行时间（100ms为阶梯向上取整）得到消耗量。阿里云会以实际运行时间计算GBs，不会按100ms阶梯向上取整

阿里云一般场景（比如包含数据库访问时）不建议将内存配置为128MB。如果开发起见遇到数据库响应缓慢，在排除索引等因素的影响后可以检查下是不是云函数内存配置为了128MB，如果是建议调整为256MB

腾讯云个人版及入门版套餐自2025年8月31日起云函数运行内存固定为256MB，不支持修改，详见相关公告

支付宝云定时任务触发最大支持3小时超时时间（需开启异步超时），非定时触发时超时时间为180秒，客户端请求云函数如果超出180秒云函数断开连接后会停止运行。

阿里云定时任务触发最大支持7200秒超时时间，非定时触发时超时时间为120秒，客户端请求云函数如果超出120秒云函数断开连接后会停止运行。

腾讯云定时任务触发最大支持900秒超时时间。非定时触发时超时时间为60秒，客户端请求云函数时如果超出30秒云函数断开链接后会继续运行，最大能运行到配置的超时时间。

如果超时时间仍然不够用，可以参考云函数递归调用，连续执行多个云函数处理一个任务详情查看

本地云函数默认超时为10秒，超时后云函数会停止运行。

修改超时时间可以在HBuilderX的设置->运行设置->云函数本地运行配置 超时时间中修改，单位为秒。

serverless默认是没有固定的服务器IP的，因为有很多服务器资源在后台供随时调用，每次调用到哪个服务器、哪个ip都不固定。

但一些三方系统，要求配置固定ip白名单，比如微信公众号的js sdk，此时只能提供固定ip地址。

腾讯云199元/月以上的套餐，提供了云函数的固定出口ip，在uniCloud Web控制台 ，创建付费的腾讯云服务空间，选择一个云函数，在云函数的详情界面可以开启固定出口ip。开启后界面上会显示可用的固定ip。拿着这个ip去需要固定ip的界面（如微信公众号管理界面）配置即可。

示例源码如下，请查看 pre > code 标签中的内容

阿里云必须使用uniCloud.httpProxyForEip发送请求才会固定出口ip，其原理是通过代理请求获得固定出口IP的能力。IP为轮转不固定，因此三方服务要求使用白名单时开发者需要将代理服务器可能的IP均加入到白名单中，见下方代理服务器列表。此外对于代理的域名有限制，当前仅持weixin.qq.com泛域名。若开发者有其他域名代理需求，发送邮件到service@dcloud.io申请，邮件模板参考：申请解除限制邮件模板。

示例源码如下，请查看 pre > code 标签中的内容

如需在获取微信公众号access_token场景使用，请将上述ip配置到微信公众平台 -> 基本配置 -> IP白名单内，相关链接：微信公众平台

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

注意，此接口以application/x-www-form-urlencoded格式发送数据而不是multipart/form-data

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

以application/json格式post数据

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

HBuilderX 3.0版本之前，package.json只是一个标准的package.json，安装依赖或公共模块才需要。HBuilderX 3.0及以上版本，package.json也可以用来配置云函数。

uniCloud web控制台提供了很多云函数的设置，比如内存大小、url化、定时触发等，从HBuilderX 3.0起，在云函数的package.json里也可以编写这些设置。

开发者在本地编写云函数的设置，上传云函数，这些设置会自动在云端生效。（本地不生效）

在云端设置了非默认参数后，HBuilderX下载云函数到本地时，也会自动把设置项放入package.json中下载下来。

package.json是一个标准json文件，不可带注释。下面是一个package.json示例。

示例源码如下，请查看 pre > code 标签中的内容

其中cloudfunction-config字段是云函数配置，支持的配置如下

示例源码如下，请查看 pre > code 标签中的内容

阿里云：Nodejs12、Nodejs14、Nodejs16、Nodejs18、Nodejs20，默认Nodejs16

腾讯云：Nodejs8（即将下线，不推荐使用）、Nodejs12、Nodejs16、Nodejs18，默认Nodejs16

支付宝云：Nodejs16、Nodejs18，默认Nodejs18

阿里云Nodejs8已终止支持：终止支持阶段一：禁止新建（2024年06月01日）；终止支持阶段二：禁止新建和更新（2024年09月01日）。终止支持不影响函数继续运行。建议您及时升级。

使用腾讯云Nodejs12及以上版本时，务必仔细阅读此文档：keepRunningAfterReturn

支付宝云与阿里云定时触发的cron表达式不支持代表年的第七位，但是在package.json内配置时仍需将第七位设置为*。

在web控制台配置trigger请参考：定时触发

package.json内统一了支付宝云、腾讯云、阿里云三家厂商的配置，三个平台都需要配置为如下形式

示例源码如下，请查看 pre > code 标签中的内容

阿里云、腾讯云nodejs8在云函数return之后其余逻辑会被冻结不再执行。腾讯云nodejs12表现恰好相反，云函数return之后还会等待其余逻辑执行后才会将此云函数实例空闲出来。

示例源码如下，请查看 pre > code 标签中的内容

如果此云函数运行在阿里云或腾讯云nodejs8，setTimeout里面的console.log不会在本次云函数调用执行，但是可能在云函数实例再次被复用时继续执行。

如果此云函数运行在腾讯云nodejs12，setTimeout里面的console.log会在本次云函数调用内，同样的本次云函数**计费时间（与云函数GBs指标相关）**也会按照最终执行完成的时间计算（5000ms+return耗时）。但是前端无需等待5秒即可收到响应。注意：如果有未断开的长连接（例如：redis连接）会导致云函数一直运行到配置的超时时间

当在云函数package.json内的cloudfunction-config内配置了keepRunningAfterReturn: false时，可以改变腾讯云nodejs12的表现，云函数return之后将不再继续执行，未断开的长连接也不会增加云函数实际运行时间，云函数return后长连接也不会被中断，简单来说其表现和腾讯云nodejs8一致。

将上述示例中的setTimeout换成网络请求、调用其他云函数或数据库请求同理，如果在阿里云或腾讯云nodejs8直接return会导致网络请求可能无法发送（即使成功发送也是在下一次云函数实例被复用的时候），这是与传统开发不太一样的地方。

示例源码如下，请查看 pre > code 标签中的内容

由于redis需要和服务器建立连接，此连接会阻止云函数结束执行。如果没有云函数return之后还需要继续执行的需求，可以简单的在cloudfunction-config内配置keepRunningAfterReturn: false。这样redis的连接并不会中断，下次请求来时依然可以使用之前建立的连接。

如果需要return之后继续执行，那么需要在使用完毕后断开redis连接，调用redis.quit()方法即可断开连接。需要注意的是断开连接后之前建立的连接将不再可用，下个请求到来时需要使用uniCloud.redis()方法重新建立连接。

如未按照上述说明进行操作，redis连接将会一直占用云函数实例，导致云厂商持续计算云函数执行时间，可能会导致消耗大量云资源而产生额外费用

务必确定自己已理解此文档内容，因未按照文档说明使用导致的额外计费DCloud不承担任何责任

HBuilderX 2.9版本，uniCloud提供了cloudfunctions_init.json来方便开发者快速进行云函数的初始化操作。

注意：HBuilderX 3.0.0版本起不再使用cloudfunctions_init.json来初始化云函数。改为使用在云函数目录下通过package.json进行配置，具体见上个章节

不再使用cloudfunctions_init.json，内容被分散到每个云函数的package.json的cloudfunction-config字段下

package.json是一个标准json文件，不可带注释。下面是一个package.json示例

示例源码如下，请查看 pre > code 标签中的内容

cloudfunction-config说明如下

示例源码如下，请查看 pre > code 标签中的内容

HBuilderX 3.0.0之前版本，请继续阅读下面文档

cloudfunctions_init.json形式如下

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (unknown):
```unknown
|——— cloudfunctions               云函数目录
|   │───common                    云函数公用模块目录 详情
|   |   └──hello-common           云函数公用模块
|   |      │──index.js            公用模块代码
|   |      └──package.json        公用模块package.json
|   │───uni-clientDB-actions      （推荐用数据库触发器替代action云函数）
|   │      └──new_action.js       clientDB action代码 详情
|   │───function-name             云函数目录
|   │     │──index.js             云函数代码
|   │     └──package.json         包含云函数的配置信息，如url化、定时设置、可用内存等内容 详情
|   └───object-name               云对象目录
|         │──index.obj.js         云对象代码
|         └──package.json         包含云对象的配置信息，可用内存等内容 详情
```

Example 2 (js):
```js
// 客户端js直接操作云数据库，查询list表的数据。无需服务器代码
const db = uniCloud.database() // 获取云数据库的引用
db.collection('list').get()
  .then((res)=>{
    // res 为数据库查询结果
  }).catch((err)=>{
    console.log(err);
  })
```

Example 3 (js):
```js
// 客户端js直接操作云数据库，查询list表的数据。无需服务器代码
const db = uniCloud.database() // 获取云数据库的引用
db.collection('list').get()
  .then((res)=>{
    // res 为数据库查询结果
  }).catch((err)=>{
    console.log(err);
  })
```

Example 4 (js):
```js
module.exports = {
	sum(a, b) {
		// 此处省略a和b的有效性校验
		return a + b
	}
}
```

---

## # 开发指南

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-rpia/mobile-verify/dev.html

**Contents:**
- # 开发指南
- # 添加 uni-cloud-verify 扩展库依赖
- # API
  - # 获取uni认证管理对象
  - # 响应公共字段
  - # 获取手机号二要素认证结果
  - # 获取手机号三要素（简版）认证结果
  - # 获取手机号三要素认证（详版）结果
- # 外部系统通过http方式调用接口

在需要调用此API的云函数或云对象右键，添加依赖

勾选 uni-cloud-verify 扩展库依赖

云端在操作前，需要先获取 uniVerifyManager 对象实例，然后再通过 uniVerifyManager.xxx 调用对应的API

示例源码如下，请查看 pre > code 标签中的内容

你可以在调用 extStorageManager.mobile2EleVerify 前执行一些自己的业务逻辑，判断用户是否有权限执行此API等等

示例源码如下，请查看 pre > code 标签中的内容

响应字段如下，响应通用字段已省略，详细见响应公共字段

示例源码如下，请查看 pre > code 标签中的内容

你可以在调用 extStorageManager.mobile3EleVerify 前执行一些自己的业务逻辑，判断用户是否有权限执行此API等等

示例源码如下，请查看 pre > code 标签中的内容

响应字段如下，响应通用字段已省略，详细见响应公共字段

示例源码如下，请查看 pre > code 标签中的内容

接口名：mobile3EleVerifyPro

你可以在调用 extStorageManager.mobile3EleVerifyPro 前执行一些自己的业务逻辑，判断用户是否有权限执行此API等等

手机号三要素认证（详版）比手机号三要素认证（简版）在响应参数 reasonType 上有区别，以下是详版专属返回的类型

因此详版优势为：在认证不一致时，会有更多的提示信息，方便用户排查问题。

示例源码如下，请查看 pre > code 标签中的内容

响应字段如下，响应通用字段已省略，详细见响应公共字段

示例源码如下，请查看 pre > code 标签中的内容

在弹窗的窗口中选择云对象，输入名称 uni-cloud-verify-co

示例源码如下，请查看 pre > code 标签中的内容

注意：请修改变量apiKey的值为你的通讯密钥

如果你自己有更好的安全验证逻辑，可自行修改 _before 内的逻辑

示例源码如下，请查看 pre > code 标签中的内容

假设复制的路径是：https://xxxxxxxxxx.next.bspapp.com/http/uni-cloud-verify-co

请求手机号三要素认证（简版）的完整http请求地址为：

示例源码如下，请查看 pre > code 标签中的内容

请求手机号三要素认证（详版）的完整http请求地址为：

示例源码如下，请查看 pre > code 标签中的内容

请求手机号二要素认证的完整http请求地址为：

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (js):
```js
const uniVerifyManager = uniCloud.getUniVerifyManager({
	provider: "univerify"
});
```

Example 2 (js):
```js
const uniVerifyManager = uniCloud.getUniVerifyManager({
	provider: "univerify"
});
```

Example 3 (js):
```js
const uniVerifyManager = uniCloud.getUniVerifyManager({
	provider: "univerify"
});
let verifyRes = await uniVerifyManager.mobile2EleVerify({
	realName: "姓名",
	mobile: "手机号",
});
console.log('认证结果: ', verifyRes.data);
```

Example 4 (js):
```js
const uniVerifyManager = uniCloud.getUniVerifyManager({
	provider: "univerify"
});
let verifyRes = await uniVerifyManager.mobile2EleVerify({
	realName: "姓名",
	mobile: "手机号",
});
console.log('认证结果: ', verifyRes.data);
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/cf-functions

**Contents:**
- # 简介
- # 云函数的分类
- # 客户端和云函数的通信
  - # clientDB方式
  - # 云对象方式
  - # 普通云函数callFunction方式
  - # 云函数URL化方式
  - # 云函数请求中的中间状态通知通道
  - # uniCloud响应体规范
    - # HBuilderX 3.6.10及之后版本的错误规范

云函数是运行在云端的 JavaScript 代码，是基于 Node.js 的扩展。

在常规的 Node API 基础上，uniCloud的云函数环境内置了uniCloud对象，这个对象内置了网络、数据库等各种API。开发者未学习过 Node.js 也没有关系，只需要看uniCloud的文档，掌握这个uniCloud对象的API即可。

每个云函数是一个js包，在云函数被调用时，由 serverless 调度系统分配硬件资源启动一个 node 环境来运行这个云函数。

在HBuilderX中可以新建云函数（HBuilderX 3.4 同时可以新建云对象）。

每个云函数是一个目录，其中普通云函数有index.js入口文件，云对象的入口文件则是index.obj.js。

一个最简单的云函数只需要这个入口js文件，在里面编写代码即可。当然也可以在这个js中require该云函数目录下的其他js、json文件。

云函数的配置文件和 npm规范 相同，在云函数目录下可新建一个 package.json 来存放配置。uniCloud云函数扩展了 package.json，增加了一些特有的配置项。详见

云函数启动后实例会保留一段时间（如15分钟），超过保留期后若该云函数一直没有被再调用，那这个实例会被释放。所以云函数有冷启动的概念。不过由于js实例的启动要比php和java更快，所以js更适合serverless方式。

云函数有若干子概念，包括 普通云函数、云对象、公共模块、clientDB的action云函数、uniCloud扩展库。

HBuilderX中uniCloud项目的云函数均在项目的uniCloud/cloudfunctions目录下，目录结构如下：

uni-app客户端和传统服务器通信时，使用uni.request的ajax请求方式。uniCloud下不再使用它，有更好的云端一体的通信方式。

uniCloud体系里，客户端和服务端的云函数通信，有4种方式：

云函数是uniCloud的基础，本质上 clientDB 和 云对象 都是建立在云函数上针对特定场景的优化。

clientDB分API方式和组件方式，此处使用API方式来演示

示例源码如下，请查看 pre > code 标签中的内容

由于篇幅较长，学习clientDB需另见文档clientDB

如果客户端使用uni-app开发，且向uniCloud服务空间的请求主要是为了操作云数据库（无论增删改查），那么推荐使用clientDB方式，由uni-app客户端直接操作云数据库。

如果操作数据库的同时，还需要同时执行一些云端逻辑：HBuilderX 3.6.11以前使用action云函数；从HBuilderX 3.6.11开始，推荐使用数据库触发器替代action云函数。

云对象和clientDB最大的区别，是云对象把数据库操作（以及其他逻辑）封装在云对象的方法里面。

它无法像clientDB那样无需开发服务器代码，它仍需在客户端和云端分别写代码。但它的应用场景不受限制。上文中不适用clientDB的情况，都可以使用云对象解决。

云端云对象代码，云对象名称：testco，有一个sum方法

示例源码如下，请查看 pre > code 标签中的内容

然后在客户端的js中，import这个testco对象，调用它的sum方法

示例源码如下，请查看 pre > code 标签中的内容

在HBuilderX 3.5.2之前，需要URL化和定时运行时，只能使用普通云函数；在HBuilderX 3.5.2+，云对象也支持了URL化和定时运行。

官方不推荐开发者使用云函数，有相关需求推荐使用云对象替代云函数。

目前官方还未提供基于云对象的router模式的框架，有相关需求可以使用三方框架。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

由于篇幅较长，需另见文档云函数callfunction方式

可以让云函数/云对象生成一个HTTP URL。这样非uni-app应用，可以通过ajax请求和云函数/云对象通信。

在 uniCloud Web控制台进行URL化配置。

云函数在执行期间可以将中间状态发送给客户端，详情参考：云函数请求中的中间状态通知通道

uniCloud响应体规范（uniCloud response format），是DCloud制定的、服务器给客户端返回json数据的一种建议格式。

云对象、clientDB、uni-id公共模块均支持此规范。

uniCloud服务器给客户端返回的数据格式一般是json，但json的格式具体是什么没有约定。比如返回错误码，是叫code还是叫errCode？错误内容是message还是errMsg？内容的国际化如何处理？

如果没有一套统一的格式，在客户端将无法编写有效的网络拦截器，无法统一处理错误。

另外，如果不同的插件，云端返回的数据格式千差万别，那使用者整合这些插件也会非常麻烦。国际化更无法落地。

为此DCloud推出了uniCloud响应体规范。

为了与uni-app前端的API错误回调风格统一，uniCloud响应体规范定义的云端返回信息（尤其是报错时）应包含errCode和errMsg。

示例源码如下，请查看 pre > code 标签中的内容

errCode在成功时应返回数字0,失败时应返回一个以插件id开头的“字符串”，每个单词以连字符（-）分割。做出这样的规定是为了防止不同插件之间出现重复错误码

以'uni-id-account-banned'错误码为例，uni-id为插件id，account-banned为错误缩写。

如果业务开发的代码并不发布插件市场，那么为了避免下载了一个市场的插件产生冲突，推荐使用不包含“-”的字符串来做errCode（插件市场的所有插件ID必须包含“-”）。

后续uniCloud会提供自动根据errCode对errMsg进行国际化处理的功能，开发者仅需保证云函数返回值满足uniCloud响应体规范即可。

errMsg用于存放具体错误信息，包括展示给开发者、终端用户的错误信息

除此之外响应体规范还包含newToken字段，用于token的自动续期（云对象接收含有newToken的响应后会自动更新storage内存储的uni_id_token及uni_id_token_expired，此行为新增于HBuilderX 3.4.13）。开发者仅在自行调用uni-id-common的checkToken等会产生新token的接口时才需要返回新token，uni-app客户端和uni-id-co之间会自动管理token及续期。

示例源码如下，请查看 pre > code 标签中的内容

HBuilderX内使用代码块returnu可以快速输入以下代码（HBuilderX 3.4.0及以上版本）:

示例源码如下，请查看 pre > code 标签中的内容

云函数支持 js 和 nodejs 的标准API，如console.log()、setTimeout()，另见nodejs官网 。nodejs版本，详见云函数运行环境

除了标准API外，云函数环境中内置了uniCloud对象，扩展了一批新API，实际开发中更常用的是uniCloud的扩展API。见下：

云函数调用uniCloud接口时（包括请求云函数、云对象、云存储等）可能存在抛出错误的场景，此时会抛出uniCloud标准的错误对象（以下记为uniCloudError），uniCloudError包含以下属性

另外uniCloudError对象上还有code属性和message属性，两者均不推荐使用。

云函数中支持访问本服务空间下的、或经授权的其他服务空间下的，数据库。

云函数中如需要请求其他http服务，则使用uniCloud.httpclient。无需额外依赖，就可以请求任何 HTTP 和 HTTPS 协议的 Web 服务。uniCloud.httpclient返回的是一个urllib实例 。

uniCloud.httpclient.request(URL,requestOptions)

默认情况下request接口不会处理返回的数据，即不传dataType参数时会返回buffer类型的数据，如需自动解析json格式的返回结果，需要将dataType设置为"json"

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

为简化http请求的调用uniCloud新增了uni.request调用方法类似的http请求接口uniCloud.request。

示例源码如下，请查看 pre > code 标签中的内容

实际业务中常有使用云函数发送formdata类型数据的需求，比如微信小程序提供的一些服务端接口（图片内容安全检测、识别图片二维码等），可以参考以下示例进行发送

示例源码如下，请查看 pre > code 标签中的内容

云函数无法作为websocket服务器使用，如有相关需求可以尝试使用uni-push 2.0实现，参考：uni-push 2.0。

本章节内容介绍云函数如何作为websocket客户端使用。为简化调用方式uniCloud新增了uni.connectSocket方法类似的接口uniCloud.connectSocket。

调用此接口返回SocketTask对象，见下一章节介绍

监听 WebSocket 接受到服务器的消息事件

WebSocket 接受到服务器的消息事件的回调函数

WebSocket 连接打开事件的回调函数

WebSocket 连接关闭事件的回调函数

以下云函数示例代码，从websocket服务器获取消息拼接后返回给客户端，如果遇到错误会抛出错误

示例源码如下，请查看 pre > code 标签中的内容

由于存在单实例多并发的情况，实例级的uniCloud对象，和每个请求request是一对多的关系。

这也造成了与请求相关的上下文，比如客户端信息，需要通过请求来获取。

为了更好的管理请求和请求相关的上下文，uniCloud提供了下面一批API。

示例源码如下，请查看 pre > code 标签中的内容

如没有配置单实例多并发，数组里只会返回一项内容。配置后可能会多项，正在并发的所有请求的requestId都会返回。

当返回多项时，在uniCloud对象上无法明确当前请求是数组中的哪一个。所以提供了其他方法来获取当前请求：

HBuilderX 4.21版本客户端上传clientInfo信息时不会将所有信息都传到云端。具体字段白名单如下：'appId', 'appLanguage', 'appName', 'appVersion', 'appVersionCode', 'appWgtVersion', 'browserName', 'browserVersion', 'deviceBrand', 'deviceId', 'deviceModel', 'deviceType', 'osName', 'osVersion', 'romName', 'romVersion', 'ua', 'hostName', 'hostVersion', 'uniPlatform', 'uniRuntimeVersion', 'uniRuntimeVersionCode', 'uniCompilerVersion', 'uniCompilerVersionCode'。如需让客户端上传更多clientInfo字段到云端，可以使用客户端api：uniCloud.setCustomClientInfo

同理，考虑到单实例多并发，uniCloud.getClientInfos()获取客户端信息也是一个数组。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如未开启单实例多并发，那么数组只有1项。单实例多并发场景下返回正在并发的所有请求的客户端信息列表。

getClientInfos返回的信息，是在客户端的uni.getSystemInfo 的基础之上，增加了一些额外的信息。

除了getSystemInfo返回字段外，还包含以下信息

除了uniCloud.getClientInfos()API，在云函数context和云对象this中，也可以直接获取当前客户端信息。

同上，为了兼容并发场景，获取云端信息uniCloud.getCloudInfos()返回的也是数组。

示例源码如下，请查看 pre > code 标签中的内容

除了uniCloud.getCloudInfos()API，在云函数context和云对象this中，也可以直接获取当前请求的云端信息。

上述3个API，都因为单实例多并发而被设计成数组方式。实际上，大多数开发者并不使用单实例多并发。

在不考虑单实例多并发时，也可以直接使用uniCloud的getRequestList、getClientInfos、getCloudInfos方法中第一个数组项。

或者在云对象的this和云函数的context里获取相关上下文信息也可以。

uniCloud的api中，有些api对应的实现，其代码体积较大，且这些功能并不是每一个云函数都会使用。为了方便开发者控制云函数的体积，设计了uniCloud扩展库的概念。

开发者可以对云函数目录点右键，管理公共模块和扩展库依赖，在其中选择要加载的扩展库。这个可视化界面对应的数据在云函数目录下的 package.json 内的extensions字段下。

注意：未引用扩展库的，使用uniCloud相应api时会报错。

以下是一个开启了redis扩展库的云函数package.json示例，注意此文件不支持注释，下方示例中的注释仅为演示

示例源码如下，请查看 pre > code 标签中的内容

云函数支持公共模块。多个云函数/云对象的共享部分，可以抽离为公共模块，然后被多个云函数引用。由于篇幅较长，详见

云函数的运行环境是 Node.js，因此我们可以使用 npm 安装第三方依赖。

注意：阿里云目前仅支持全量上传云函数（整个node_modules文件夹全部上传，会在上传前自动在本地安装依赖，不会直接使用云函数目录下的node_modules），因此提醒开发者精简依赖，否则可能会每次上传时间很慢，影响开发体验。并且太大的npm库影响云函数的运行性能。

腾讯云、支付宝云会在上传云函数后自动安装需要的npm依赖。

由于云函数环境缺少一些系统级依赖，而部分npm依赖安装时会针对不同平台进行编译安装，导致无法正常编译。

以下为已知无法在云端云函数环境中运行的npm依赖：

用法同客户端调用云函数，仍然是uniCloud.callfunction，但不支持callback形式。

示例源码如下，请查看 pre > code 标签中的内容

由于调用方不是uni-app客户端，云函数的context、云对象的this.getClientInfo等API无法获取客户端信息，包括 uni-id-token。

可以在云函数互调时手动传递 token ，或者校验调用来源（source）为云函数（function）时不验证用户 token。

云函数/云对象互相调用时调用方会通过公网访问被调用方，访问速度不如直接将逻辑放在调用方执行。使用前请确保你确实需要此功能。

HBuilderX 3.4.0版本之前云函数右键本地运行时，里面的代码再次callFunction会调用云端的云函数而不是本地云函数，此bug后续版本已修复。

除了调用三方云函数，事实上云函数还可以递归调用自己。

当一个云函数实例的资源不能满足需求，或超时时间不够用时。比如要给10万个用户发送短信，而短信发送接口一次调用最多支持50个手机号码，这样最少需要调用2000次接口才能完成；而一个云函数实例完成不了2000次接口的调用。这种场景就可以使用云函数递归调用，分解任务实现。

示例源码如下，请查看 pre > code 标签中的内容

注意：如果不小心把递归云函数写成死循环，就把云函数的内容全部删除，重新上传覆盖即可

在支付宝云与腾讯云服务空间的云函数内支持获取同账号下其他服务空间的uniCloud实例，参考：一个应用访问多个服务空间，并使用此实例调用对应服务空间的云函数。

示例源码如下，请查看 pre > code 标签中的内容

serverless是动态分配计算资源的，由此会引发的出一批特有概念：冷启动、实例、并发请求、无状态、伪全局变量。

基于云函数按需执行的特点, 函数在不被触发的时候, 计算资源是不被激活的。

当一个云函数初次被触发时，其完整过程如下：

函数被调用时，执行这些完整步骤的过程称作冷启动, 冷启动的耗时一般在一秒左右。

一个云函数实例冷启动后，serverless调度中心会保留这个实例一定时间。在实例保留期间，客户端再次请求云函数，不会触发冷启动，速度会更快。实例的详细定义见下

云函数实例和执行进程都被复用的情况下称之为热启动, 热启动性能要好非常多，因为它只有一个步骤：

如果一个云函数实例长时间没有被再次调用，则该计算实例会被回收；后续再次调用该云函数时，就会再次触发云函数的冷启动。

直观的体验表现为：隔了很久不用的云函数，第一次用就会比较慢，然后立即访问第二次，则很快，毫秒级响应。

注：冷启动虽慢但也不会超过1.5秒，如超过1.5秒应该是云函数写的有问题或网络有问题。

三家云厂商仍然在优化冷启动问题。目前给开发者的建议是：

实例，指云函数的一个执行环境，可以简单的理解为一个node进程。

每次客户端发起请求（request）时，serverless的调度中心会查看已启动、且空闲的实例，分配一个实例来接收这个请求。如果没有空闲实例，则新起一个实例。

新起一个实例需要一定时间，也即上文说的冷启动问题。详见冷启动

一个实例启动后，一般在1秒内就会完成请求，但serverless调度中心会保留这个实例一定时间（时间见上一节）。在实例保留期间，客户端再次请求云函数，不会触发冷启动。

也就是说，在实例保留期间，1个实例会接受多个客户端请求。

请求（request），指一次连接云函数的网络请求。不同请求有不同的上下文信息（比如客户端UA）。

所以想要获取客户端信息，一定注意不是在实例的全局对象上获取，而是需要在请求的上下文中获取。详见

在uniCloud阿里云版与支付宝小程序版中还提供了1个实例的多并发请求配置，即同一时间多个请求可以并发执行。 也就是同一时间的请求发到云函数时，没有配置单实例多并发会新开一个云函数实例，配置了单实例多并发则不会新开实例，在一个实例中增加并发。 详见单实例多并发。

一个云函数，可以同时存在多个实例。比如cf1云函数，如未配置单实例多并发，10个请求同时达到云函数，就会开10个实例。

不管开了多少实例，云函数的计费是按请求计费的。实例响应请求后到保留期结束之间，如果不发生新请求是不会计费的。

因为实例可能第一次启动，也可能已经启动，所以云函数中的js全局变量其实是伪全局变量。也就是云函数是无状态的。

在云对象中，写在module.exports = {}之前，云函数写在exports.main = async (event, context) => {}之前的变量定义，是伪全局变量。

以如下代码为例，count作为全局变量，当多次调用该云函数时，可能会出现变量累加的情况。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

上面2个示例中，实例未复用时，也就是冷启动时，count的值每次都是0；若实例被复用，则可能返回1、2、3等各种意外情况。

当然，可以用这个方法来获知一个实例被重用了多少次请求。

require由于存在缓存，也存在同样的问题。尽量不要直接修改require返回的内容。

uniCloud全局对象也是跨请求的，与请求相关的内容不应该挂载到uniCloud全局对象上。

由于上节提到的，uniCloud全局对象是实例级的、跨请求的，1个实例内uniCloud只会在冷启动时进行一次初始化。

所以与请求相关的上下文，比如客户端信息，需要通过请求来获取。

为了让开发者清晰的了解实例和请求的关系，uniCloud提供了如下方案。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果是uniCloud私有云， 如果想获取与请求相关的信息，比如这次请求的客户端UA，或云函数环境信息，无法直接在uniCloud全局对象中获取。

云函数入口入参包含一个event和一个context，这两个参数和请求相关，每次有新请求到云函数实例时就会有一个新的event对象和一个新的context对象

云对象的this和event、context类似，每个请求都对应一个单独的this。

默认情况下云函数仅支持单实例单并发，即同一时间一个实例仅可为一个请求服务（不同请求同一时间访问会被分派到不同实例进行处理）。不过在uniCloud web控制台中，阿里云可以通过修改云函数单实例并发度，可以修改云函数同一时间最多能处理多少请求。

当实例并发度设置为1时，需要创建3个实例来处理这3个请求，每个实例分别处理1个请求。而每开启一个实例都会引发云函数冷启动；

当云函数的实例并发度设置为10时（即1个实例可以同时处理10个请求），只需要创建1个实例就能处理这3个请求。这样后面2个并发请求不会有因云函数实例创建带来的冷启动问题。

相关文档：云函数实例及部分变量说明 、云函数的无状态

云函数详情页面配置单实例并发度即可，支持1-100之间的数值

旧版本uni-id公共模块指uni-id-common推出之前的版本。详见

示例源码如下，请查看 pre > code 标签中的内容

不同于旧版uni-id公共模块，新版uni-id-common不可直接require后使用，必须使用createInstance方法

开启单实例多并发后的全局变量复用并非一定是坏的结果，如果你很了解此行为，也可以对此进行有效的利用

例：ip-filter 中就利用云函数全局缓存一些ip访问信息来限制单ip访问频率，可以下载示例项目体验一下

受单实例多并发的影响，云函数全局存放与本次请求有关的信息会造成混乱。因此uniCloud提供了根据当前requestId获取客户端信息和云端信息。参考以下文档

云函数是运行在云端的代码，运行环境由云服务器弹性调配，这是和传统Node.js应用很大的区别。

换言之，云函数每次执行的宿主环境（可简单理解为虚拟机或服务器硬件）可能相同，也可能不同，因此传统Node.js开发中将部分信息存储本地硬盘或内存的方案就不再适合。

所以，不建议使用node的fs文件系统相关的API。建议通过云数据库、云存储、redis的方案替代。

书写云函数时应注意async、await的使用，nodejs有内置模块util可以将符合error-first形式callback的函数转换为promise形式，详情参考 ，比如以下示例：

示例源码如下，请查看 pre > code 标签中的内容

如果想在云函数内使用回调形式可以让云函数返回一个promise，如以下示例：

示例源码如下，请查看 pre > code 标签中的内容

腾讯云因为按 GBS 对云函数计费，在 node12 时，尤其要注意，如果未有效终止云函数，会一直计费

云函数运行在 node 环境中。可以使用 node api process.version 获取 node 版本。

node版本可以在云函数的package.json文件的cloudfunction-config->runtime字段进行配置，详情参考：云函数package.json

支付宝云云端云函数使用的时区是UTC+8。

阿里云和腾讯云云端云函数使用的时区是UTC+0，而不是 UTC+8，在云函数中使用时间时需特别注意。

云函数在HBuilderX本地运行时，时区则是电脑的时区，很可能是 UTC+8。建议统一使用时间戳，可以规避时区问题。

云函数除了代码，还有配置。在uniCloud web控制台 可以配置；在HBuilderX项目中，云函数根目录的package.json也是存放配置的地方。

云函数运行内存为单个云函数实例使用的内存。

支付宝云云函数默认运行内存512MB，阿里云正式版默认512MB，腾讯云云函数默认运行内存大小为256MB

计算云函数GBs资源消耗时腾讯云会以此内存*运行时间（100ms为阶梯向上取整）得到消耗量。阿里云会以实际运行时间计算GBs，不会按100ms阶梯向上取整

阿里云一般场景（比如包含数据库访问时）不建议将内存配置为128MB。如果开发起见遇到数据库响应缓慢，在排除索引等因素的影响后可以检查下是不是云函数内存配置为了128MB，如果是建议调整为256MB

腾讯云个人版及入门版套餐自2025年8月31日起云函数运行内存固定为256MB，不支持修改，详见相关公告

支付宝云定时任务触发最大支持3小时超时时间（需开启异步超时），非定时触发时超时时间为180秒，客户端请求云函数如果超出180秒云函数断开连接后会停止运行。

阿里云定时任务触发最大支持7200秒超时时间，非定时触发时超时时间为120秒，客户端请求云函数如果超出120秒云函数断开连接后会停止运行。

腾讯云定时任务触发最大支持900秒超时时间。非定时触发时超时时间为60秒，客户端请求云函数时如果超出30秒云函数断开链接后会继续运行，最大能运行到配置的超时时间。

如果超时时间仍然不够用，可以参考云函数递归调用，连续执行多个云函数处理一个任务详情查看

本地云函数默认超时为10秒，超时后云函数会停止运行。

修改超时时间可以在HBuilderX的设置->运行设置->云函数本地运行配置 超时时间中修改，单位为秒。

serverless默认是没有固定的服务器IP的，因为有很多服务器资源在后台供随时调用，每次调用到哪个服务器、哪个ip都不固定。

但一些三方系统，要求配置固定ip白名单，比如微信公众号的js sdk，此时只能提供固定ip地址。

腾讯云199元/月以上的套餐，提供了云函数的固定出口ip，在uniCloud Web控制台 ，创建付费的腾讯云服务空间，选择一个云函数，在云函数的详情界面可以开启固定出口ip。开启后界面上会显示可用的固定ip。拿着这个ip去需要固定ip的界面（如微信公众号管理界面）配置即可。

示例源码如下，请查看 pre > code 标签中的内容

阿里云必须使用uniCloud.httpProxyForEip发送请求才会固定出口ip，其原理是通过代理请求获得固定出口IP的能力。IP为轮转不固定，因此三方服务要求使用白名单时开发者需要将代理服务器可能的IP均加入到白名单中，见下方代理服务器列表。此外对于代理的域名有限制，当前仅持weixin.qq.com泛域名。若开发者有其他域名代理需求，发送邮件到service@dcloud.io申请，邮件模板参考：申请解除限制邮件模板。

示例源码如下，请查看 pre > code 标签中的内容

如需在获取微信公众号access_token场景使用，请将上述ip配置到微信公众平台 -> 基本配置 -> IP白名单内，相关链接：微信公众平台

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

注意，此接口以application/x-www-form-urlencoded格式发送数据而不是multipart/form-data

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

以application/json格式post数据

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

HBuilderX 3.0版本之前，package.json只是一个标准的package.json，安装依赖或公共模块才需要。HBuilderX 3.0及以上版本，package.json也可以用来配置云函数。

uniCloud web控制台提供了很多云函数的设置，比如内存大小、url化、定时触发等，从HBuilderX 3.0起，在云函数的package.json里也可以编写这些设置。

开发者在本地编写云函数的设置，上传云函数，这些设置会自动在云端生效。（本地不生效）

在云端设置了非默认参数后，HBuilderX下载云函数到本地时，也会自动把设置项放入package.json中下载下来。

package.json是一个标准json文件，不可带注释。下面是一个package.json示例。

示例源码如下，请查看 pre > code 标签中的内容

其中cloudfunction-config字段是云函数配置，支持的配置如下

示例源码如下，请查看 pre > code 标签中的内容

阿里云：Nodejs12、Nodejs14、Nodejs16、Nodejs18、Nodejs20，默认Nodejs16

腾讯云：Nodejs8（即将下线，不推荐使用）、Nodejs12、Nodejs16、Nodejs18，默认Nodejs16

支付宝云：Nodejs16、Nodejs18，默认Nodejs18

阿里云Nodejs8已终止支持：终止支持阶段一：禁止新建（2024年06月01日）；终止支持阶段二：禁止新建和更新（2024年09月01日）。终止支持不影响函数继续运行。建议您及时升级。

使用腾讯云Nodejs12及以上版本时，务必仔细阅读此文档：keepRunningAfterReturn

支付宝云与阿里云定时触发的cron表达式不支持代表年的第七位，但是在package.json内配置时仍需将第七位设置为*。

在web控制台配置trigger请参考：定时触发

package.json内统一了支付宝云、腾讯云、阿里云三家厂商的配置，三个平台都需要配置为如下形式

示例源码如下，请查看 pre > code 标签中的内容

阿里云、腾讯云nodejs8在云函数return之后其余逻辑会被冻结不再执行。腾讯云nodejs12表现恰好相反，云函数return之后还会等待其余逻辑执行后才会将此云函数实例空闲出来。

示例源码如下，请查看 pre > code 标签中的内容

如果此云函数运行在阿里云或腾讯云nodejs8，setTimeout里面的console.log不会在本次云函数调用执行，但是可能在云函数实例再次被复用时继续执行。

如果此云函数运行在腾讯云nodejs12，setTimeout里面的console.log会在本次云函数调用内，同样的本次云函数**计费时间（与云函数GBs指标相关）**也会按照最终执行完成的时间计算（5000ms+return耗时）。但是前端无需等待5秒即可收到响应。注意：如果有未断开的长连接（例如：redis连接）会导致云函数一直运行到配置的超时时间

当在云函数package.json内的cloudfunction-config内配置了keepRunningAfterReturn: false时，可以改变腾讯云nodejs12的表现，云函数return之后将不再继续执行，未断开的长连接也不会增加云函数实际运行时间，云函数return后长连接也不会被中断，简单来说其表现和腾讯云nodejs8一致。

将上述示例中的setTimeout换成网络请求、调用其他云函数或数据库请求同理，如果在阿里云或腾讯云nodejs8直接return会导致网络请求可能无法发送（即使成功发送也是在下一次云函数实例被复用的时候），这是与传统开发不太一样的地方。

示例源码如下，请查看 pre > code 标签中的内容

由于redis需要和服务器建立连接，此连接会阻止云函数结束执行。如果没有云函数return之后还需要继续执行的需求，可以简单的在cloudfunction-config内配置keepRunningAfterReturn: false。这样redis的连接并不会中断，下次请求来时依然可以使用之前建立的连接。

如果需要return之后继续执行，那么需要在使用完毕后断开redis连接，调用redis.quit()方法即可断开连接。需要注意的是断开连接后之前建立的连接将不再可用，下个请求到来时需要使用uniCloud.redis()方法重新建立连接。

如未按照上述说明进行操作，redis连接将会一直占用云函数实例，导致云厂商持续计算云函数执行时间，可能会导致消耗大量云资源而产生额外费用

务必确定自己已理解此文档内容，因未按照文档说明使用导致的额外计费DCloud不承担任何责任

HBuilderX 2.9版本，uniCloud提供了cloudfunctions_init.json来方便开发者快速进行云函数的初始化操作。

注意：HBuilderX 3.0.0版本起不再使用cloudfunctions_init.json来初始化云函数。改为使用在云函数目录下通过package.json进行配置，具体见上个章节

不再使用cloudfunctions_init.json，内容被分散到每个云函数的package.json的cloudfunction-config字段下

package.json是一个标准json文件，不可带注释。下面是一个package.json示例

示例源码如下，请查看 pre > code 标签中的内容

cloudfunction-config说明如下

示例源码如下，请查看 pre > code 标签中的内容

HBuilderX 3.0.0之前版本，请继续阅读下面文档

cloudfunctions_init.json形式如下

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (unknown):
```unknown
|——— cloudfunctions               云函数目录
|   │───common                    云函数公用模块目录 详情
|   |   └──hello-common           云函数公用模块
|   |      │──index.js            公用模块代码
|   |      └──package.json        公用模块package.json
|   │───uni-clientDB-actions      （推荐用数据库触发器替代action云函数）
|   │      └──new_action.js       clientDB action代码 详情
|   │───function-name             云函数目录
|   │     │──index.js             云函数代码
|   │     └──package.json         包含云函数的配置信息，如url化、定时设置、可用内存等内容 详情
|   └───object-name               云对象目录
|         │──index.obj.js         云对象代码
|         └──package.json         包含云对象的配置信息，可用内存等内容 详情
```

Example 2 (js):
```js
// 客户端js直接操作云数据库，查询list表的数据。无需服务器代码
const db = uniCloud.database() // 获取云数据库的引用
db.collection('list').get()
  .then((res)=>{
    // res 为数据库查询结果
  }).catch((err)=>{
    console.log(err);
  })
```

Example 3 (js):
```js
// 客户端js直接操作云数据库，查询list表的数据。无需服务器代码
const db = uniCloud.database() // 获取云数据库的引用
db.collection('list').get()
  .then((res)=>{
    // res 为数据库查询结果
  }).catch((err)=>{
    console.log(err);
  })
```

Example 4 (js):
```js
module.exports = {
	sum(a, b) {
		// 此处省略a和b的有效性校验
		return a + b
	}
}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/cf-database.html

**Contents:**
- # 获取集合的引用
  - # 集合 Collection
  - # 记录 Record / Document
  - # 查询筛选指令 Query Command
  - # 字段更新指令 Update Command
- # 新增文档
- # 查询文档
  - # 添加查询条件
  - # 获取查询数量
  - # 设置记录数量

云函数中支持对云数据库的全部功能的操作。本章节主要讲解如何在云函数内通过传统api操作数据库，如需在云函数内使用JQL语法操作数据库，请参考：云函数内使用JQL语法

示例源码如下，请查看 pre > code 标签中的内容

通过 db.collection(name) 可以获取指定集合的引用，在集合上可以进行以下操作

查询及更新指令用于在 where 中指定字段需满足的条件，指令可通过 db.command 对象取得。

通过 db.collection(collectionName).doc(docId) 可以获取指定集合上指定 _id 的记录的引用，在记录上可以进行以下操作

doc(docId)方法的参数只能是字符串，即数据库默认的_id字段。

如需要匹配多个_id的记录，应使用where方法。可以在where方法里用in指令匹配一个包含_id的数组。

新增文档时数据库会自动生成_id字段，也可以自行将_id设置为其他值

如果你熟悉SQL，可查询mongodb与sql语句对照表 进行学习。

方法1： collection.add(data)

示例源码如下，请查看 pre > code 标签中的内容

方法2： collection.doc().set(data)

也可通过 set 方法新增一个文档，需先取得文档引用再调用 set 方法。 如果文档不存在，set 方法会创建一个新文档。

示例源码如下，请查看 pre > code 标签中的内容

支持 where()、limit()、skip()、orderBy()、get()、field()、count() 等操作。

只有当调用get()时才会真正发送查询请求。

limit，即返回记录的最大数量，默认值为100，也就是不设置limit的情况下默认返回100条数据。limit最大为1000条。

如果使用JQL语法传入getTree参数以返回树形数据也受上面的规则限制，不过此时limit方法仅对根节点生效（大量数据建议使用分层加载，不要使用getTree一次返回所有数据）

支付宝云中，使用where查询时，如果传入的参数是一个对象，将按照字段的值进行相等匹配，包含字段顺序。

示例源码如下，请查看 pre > code 标签中的内容

注意： 聚合操作中不能使用where，需使用match，关于聚合操作的更多介绍，详见

设置过滤条件，where 可接收对象作为参数，表示筛选出拥有和传入对象相同的 key-value 的文档。比如筛选出所有类型为计算机的、内存为 8g 的商品：

示例源码如下，请查看 pre > code 标签中的内容

如果要表达更复杂的查询，可使用高级查询指令，比如筛选出所有内存大于 8g 的计算机商品：

示例源码如下，请查看 pre > code 标签中的内容

where 还可以使用正则表达式来查询文档，比如一下示例查询所有name字段以ABC开头的用户

示例源码如下，请查看 pre > code 标签中的内容

mongoDB内按照数组内的值查询可以使用多种写法，以下面的数据为例

示例源码如下，请查看 pre > code 标签中的内容

如果想查询arr内第一个元素的name为item-1的记录可以使用如下写法

示例源码如下，请查看 pre > code 标签中的内容

如果想查询arr内某个元素的name为item-1的记录（可以是数组内的任意一条name为item-1）可以使用如下写法

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

collection.skip(value)

示例源码如下，请查看 pre > code 标签中的内容

注意：数据量很大的情况下，skip性能会很差，尽量使用其他方式替代，参考：skip性能优化

collection.orderBy(field, orderType)

如果需要对嵌套字段排序，需要用 "点表示法" 连接嵌套字段，比如 style.color 表示字段 style 里的嵌套字段 color。

同时也支持按多个字段排序，多次调用 orderBy 即可，多字段排序时的顺序会按照 orderBy 调用顺序先后对多个字段排序

示例源码如下，请查看 pre > code 标签中的内容

从查询结果中，过滤掉不需要的字段，或者指定要返回的字段。

示例源码如下，请查看 pre > code 标签中的内容

查询指令以dbCmd.开头，包括等于、不等于、大于、大于等于、小于、小于等于、in、nin、and、or。

示例源码如下，请查看 pre > code 标签中的内容

表示字段等于某个值。eq 指令接受一个字面量 (literal)，可以是 number, boolean, string, object, array。

事实上在uniCloud的数据库中，等于有两种写法。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

注意 eq 指令有更大的灵活性，可以用于表示字段等于某个对象的情况，比如：

示例源码如下，请查看 pre > code 标签中的内容

字段不等于。neq 指令接受一个字面量 (literal)，可以是 number, boolean, string, object, array。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

筛选出内存为 8g 或 16g 的计算机商品：

示例源码如下，请查看 pre > code 标签中的内容

筛选出内存不是 8g 或 16g 的计算机商品：

示例源码如下，请查看 pre > code 标签中的内容

如筛选出内存大于 4g 小于 32g 的计算机商品：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

表示需满足所有指定条件中的至少一个。如筛选出价格小于 4000 或在 6000-8000 之间的计算机：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果要跨字段 “或” 操作：(如筛选出内存 8g 或 cpu 3.2 ghz 的计算机)

示例源码如下，请查看 pre > code 标签中的内容

例如下面可以筛选出 version 字段开头是 "数字+s" 的记录，并且忽略大小写：

示例源码如下，请查看 pre > code 标签中的内容

假设数据表class内有以下数据，可以使用下面两种方式查询数组内包含指定值

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

collection.doc(_id).remove()

示例源码如下，请查看 pre > code 标签中的内容

collection.where().remove()

示例源码如下，请查看 pre > code 标签中的内容

示例：判断删除成功或失败，打印删除的记录数量

示例源码如下，请查看 pre > code 标签中的内容

使用腾讯云时更新方法必须搭配doc、where方法使用，db.collection('test').update()会报如下错误：param should have required property 'query'

collection.doc().update(Object data)

未使用set、remove更新操作符的情况下，此方法不会删除字段，仅将更新数据和已有数据合并。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

更新数组时，已数组下标作为key即可，比如以下示例将数组arr内下标为1的值修改为 uniCloud

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

collection.doc().set()

此方法会覆写已有字段，需注意与update表现不同，比如以下示例执行set之后follow字段会被删除

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

此接口仅会操作一条数据，有多条数据匹配的情况下会只更新匹配的第一条并返回

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

注意：只可确定数组内只会被匹配到一个的时候使用

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

更新指令。用于设定字段等于指定值。这种方法相比传入纯 JS 对象的好处是能够指定字段等于一个对象：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

更新指令。用于指示字段自增某个值，这是个原子操作，使用这个操作指令而不是先读数据、再加、再写回的好处是：

在文章阅读数+1、收藏+1等很多场景会用到它。如给收藏的商品数量加一：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

请注意并没有直接提供减法操作符，如果要实现减法，仍通过inc实现。比如上述字段减1，

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

请注意没有直接提供除法操作符，如果要实现除法，仍通过mul实现。比如上述字段除以10，

示例源码如下，请查看 pre > code 标签中的内容

更新指令。用于表示删除某个字段。如某人删除了自己一条商品评价中的评分：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

向数组尾部追加元素，支持传入单个元素或数组

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

向数组头部添加元素，支持传入单个元素或数组。使用同push

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

注意：如果需要对类型为地理位置的字段进行搜索，一定要建立地理位置索引。

用于表示地理位置点，用经纬度唯一标记一个点，这是一个特殊的数据存储类型。

签名：Point(longitude: number, latitude: number)

示例源码如下，请查看 pre > code 标签中的内容

用于表示地理路径，是由两个或者更多的 Point 组成的线段。

签名：LineString(points: Point[])

示例源码如下，请查看 pre > code 标签中的内容

用于表示地理上的一个多边形（有洞或无洞均可），它是由一个或多个闭环 LineString 组成的几何图形。

由一个环组成的 Polygon 是没有洞的多边形，由多个环组成的是有洞的多边形。对由多个环（LineString）组成的多边形（Polygon），第一个环是外环，所有其他环是内环（洞）。

签名：Polygon(lines: LineString[])

示例源码如下，请查看 pre > code 标签中的内容

签名：MultiPoint(points: Point[])

示例源码如下，请查看 pre > code 标签中的内容

用于表示多个地理路径 LineString 的集合。

签名：MultiLineString(lines: LineString[])

示例源码如下，请查看 pre > code 标签中的内容

用于表示多个地理多边形 Polygon 的集合。

签名：MultiPolygon(polygons: Polygon[])

示例源码如下，请查看 pre > code 标签中的内容

按从近到远的顺序，找出字段值在给定点的附近的记录。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

找出字段值在指定 Polygon / MultiPolygon 内的记录，无排序

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

若想要在地图上展示自定义的POI信息，试试 unicloud-map 云端一体组件，该组件将前端地图组件与云端数据库无缝连接，只需写一个<unicloud-map>组件，即可从数据库中获取附近的POI信息并在地图上呈现。无论是静态还是动态的POI，甚至更多自定义功能，都轻松实现。让地图开发变得愉快又高效。

下载地址：https://ext.dcloud.net.cn/plugin?name=unicloud-map

文档地址：https://uniapp.dcloud.net.cn/uniCloud/unicloud-map.html

通过从数据库获取POI数据，并通过公共模块 uni-map-common 内的路线规划API，计算路线、距离、时间

事务通常用来在某个数据库操作失败之后进行回滚。

事务因为要锁行，是有时间限制的。从事务开始到事务提交/回滚，时间不可超过10秒。另外注意：如果多条事务同时处理同一行数据，可能存在写冲突，进而导致失败。

阿里云不支持此用法，请换成startTransaction以使用事务

发起事务。与startTransaction作用类似，接收参数类型不同

runTransaction 的形式如下：

示例源码如下，请查看 pre > code 标签中的内容

runTransaction返回一个Promise，此Promise.resolve的结果为callback事务执行函数的返回值，reject 的结果为事务执行过程中抛出的异常或者是 transaction.rollback 传入的值

事务执行函数由开发者传入，函数接收一个参数 transaction，其上提供 collection 方法和 rollback 方法。collection 方法用于取数据库集合记录引用进行操作，rollback 方法用于在不想继续执行事务时终止并回滚事务。

事务执行函数必须为 async 异步函数或返回 Promise 的函数，当事务执行函数返回时，uniCloud 会认为用户逻辑已完成，自动提交（commit）事务，因此务必确保用户事务逻辑完成后才在 async 异步函数中返回或 resolve Promise。

事务执行函数可能会被执行多次，在内部发现事务冲突时会自动重复执行，如果超过设定的执行次数上限，会报错退出。

在事务执行函数中发生的错误，都会认为事务执行失败而抛错。

事务执行函数返回的值会作为 runTransaction 返回的 Promise resolve 的值，在函数中抛出的异常会作为 runTransaction 返回的 Promise reject 的值，如果事务执行函数中调用了 transaction.rollback，则传入 rollback 函数的值会作为 runTransaction 返回的 Promise reject 的值。

事务操作时为保障效率和并发性，只允许进行单记录操作，不允许进行批量操作，但可以在一个事务进行多次数据库操作。

示例源码如下，请查看 pre > code 标签中的内容

发起事务。与runTransaction作用类似，接收参数类型不同

startTransaction 形式如下

示例源码如下，请查看 pre > code 标签中的内容

返回一个Promise，此Promise resolve的结果为事务操作对象（注意这里与runTransaction的区别），其上可通过 collection API 操作数据库，通过 commit（使用startTransaction需要主动commit） 或 rollback 来结束或终止事务。

事务操作时为保障效率和并发性，只允许进行单记录操作，不允许进行批量操作，但可以在一个事务进行多次数据库操作。

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (js):
```js
const db = uniCloud.database();
// 获取 `user` 集合的引用
const collection = db.collection('user');
```

Example 2 (js):
```js
const db = uniCloud.database();
// 获取 `user` 集合的引用
const collection = db.collection('user');
```

Example 3 (js):
```js
// 单条插入数据
let res = await collection.add({
  name: 'Ben'
})
// 批量插入数据
let res = await collection.add([{
  name: 'Alex'
},{
  name: 'Ben'
},{
  name: 'John'
}])
```

Example 4 (js):
```js
// 单条插入数据
let res = await collection.add({
  name: 'Ben'
})
// 批量插入数据
let res = await collection.add([{
  name: 'Alex'
},{
  name: 'Ben'
},{
  name: 'John'
}])
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/clientdb

**Contents:**
- # clientDB简介
- # 对比：传统与clientDB云端协同的开发效率
  - # 传统开发方式:
  - # clientDB的开发方式:
- # clientDB图解
- # clientDB前端API
- # 客户端事件
  - # 刷新token
  - # 错误处理
- # JQL语法

自HBuilderX 2.9.5起支持在客户端直接使用uniCloud.databaseForJQL()方式获取数据库引用，即在前端直接操作数据库，这个功能被称为clientDB

HBuilderX 2.9.5以前的用户如使用过clientDB，在升级后请将clientDB的前端库和云函数删除，新版已经在前端和云端内置了clientDB

大白话：传统的数据库操作只能在服务端实现，因为他在前端使用有安全问题。而uniCloud的云数据库有表结构(DB Schema)他通过简单的js表达式，配置了：各种角色权限的账号是否可以读取和写入某种规范的数据等，解决了在前端操作的安全问题；因此uniCloud的云数据库可以直接在前端调用。

使用clientDB的好处：不用写服务器代码了！

1个应用开发的一半的工作量，就此直接省去。

当然使用clientDB需要扭转传统后台开发观念，不再编写服务端代码，直接在前端操作数据库。但是为了数据安全，需要在数据库上配置DB Schema。

在DB Schema中，配置数据操作的权限和字段值域校验规则，阻止前端不恰当的数据读写。详见：DB Schema

如果需要数据库操作之前或之后，云端执行关联逻辑（比如获取文章详情后，文章阅读量+1），clientDB提供了数据库触发器（从HBuilderX 3.6.11开始）。 在不支持数据库触发器的低版本，使用action云函数

传统云端分离的开发方式，共计：64行代码。

总结：基于uniCloud云端协同的开发方式，不需要写js代码，不需要写服务端的代码。直接在视图模板中写6行代码，即可完成传统开发方式需要64行代码才能完成的效果。且不仅仅是代码量的问题。整个开发过程的体验，提高了完全不止10倍的开发效率。

clientDB的前端，有两种用法，可以用js API操作云数据库，也可以使用<unicloud-db>组件。

js API可以执行所有数据库操作。<unicloud-db>组件是js API的再封装，进一步简化查询等常用数据库操作的代码量。

以下文章重点介绍clientDB的js API。至于组件的用法，另见文档。

clientDB的客户端部分主要负责提供API，允许前端编写数据库操作指令，以及处理一些客户端不太方便表示的字段，比如用户ID（详情看下面语法扩展部分）

clientDB支持传统的nosql查询语法，并新增了jql查询语法。jql是一种更易用的查询语法。

这段示例代码，在一个前端页面，直接查询了云数据库的list表，并且指定了name字段值为hello-uni-app的查询条件，then里的res即为返回的查询结果。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

前端操作数据库的语法与云函数一致，但有以下限制（使用jql语法时也一样）：

clientDB有两种方式获取数据库引用uniCloud.database()和uniCloud.databaseForJQL()（新增于HBuilderX 3.6.7）。

强烈推荐使用databaseForJQL接口，和云端jql扩展库返回结构一致，方便代码复用

database接口和databaseForJQL有以下不同点

示例源码如下，请查看 pre > code 标签中的内容

如果使用databaseForJQL接口，res结构如下

示例源码如下，请查看 pre > code 标签中的内容

透传uni-id自动刷新的token给客户端

HBuilderX 3.2.11及以上版本，clientDB会自动将刷新的token及过期时间保存在storage内。

示例源码如下，请查看 pre > code 标签中的内容

全局clientDB错误事件，HBuilderX 3.0.0起支持。

示例源码如下，请查看 pre > code 标签中的内容

clientDB使用JQL在客户端编写查询语句，关于JQL语法请参考：JQL语法

**Examples:**

Example 1 (js):
```js
// 获取db引用
const db = uniCloud.databaseForJQL() //代码块为cdb
db.collection('list')
  .where({
    name: "hello-uni-app" //传统MongoDB写法，不是jql写法。实际开发中推荐使用jql写法
  }).get()
  .then((res)=>{
    // res 为数据库查询结果
  }).catch((err)=>{
    console.log(err.code); // 打印错误码
		console.log(err.message); // 打印错误内容
  })
```

Example 2 (js):
```js
// 获取db引用
const db = uniCloud.databaseForJQL() //代码块为cdb
db.collection('list')
  .where({
    name: "hello-uni-app" //传统MongoDB写法，不是jql写法。实际开发中推荐使用jql写法
  }).get()
  .then((res)=>{
    // res 为数据库查询结果
  }).catch((err)=>{
    console.log(err.code); // 打印错误码
		console.log(err.message); // 打印错误内容
  })
```

Example 3 (js):
```js
// 获取db引用
const db = uniCloud.databaseForJQL() //代码块为cdb
db.collection('list')
	.where('name=="hello-uni-app"')
	.get()
	.then((res)=>{
    // res 为数据库查询结果
	}).catch((err)=>{
		console.log(err.code); // 打印错误码
		console.log(err.message); // 打印错误内容
  })
```

Example 4 (js):
```js
// 获取db引用
const db = uniCloud.databaseForJQL() //代码块为cdb
db.collection('list')
	.where('name=="hello-uni-app"')
	.get()
	.then((res)=>{
    // res 为数据库查询结果
	}).catch((err)=>{
		console.log(err.code); // 打印错误码
		console.log(err.message); // 打印错误内容
  })
```

---

## # 计费模式

**URL:** https://doc.dcloud.net.cn/uniCloud/sms/price.html

**Contents:**
- # 计费模式
- # 资源包
- # 按量计费
- # 配套uniCloud成本

注意：资源包自购买之日起1年内有效，过期销毁资源，不支持延期和退款，建议根据业务情况，选择合适的资源包。

另外，如您有大宗采购需求，欢迎点此 沟通特价折扣。

但在实际使用中需要依赖uniCloud云服务。如使用uniCloud阿里云商业版，每条大约需要多花0.0000139元，几乎可以忽略不计。您也可以粗略认为每条短信的费用为0.0360139元/条。费用计算规则如下：

短信业务涉及费用的部分主要是云函数/云对象的使用量、调用次数、和出网流量(如：使用uni-id-co或自定义的云函数/云对象来发送短信)。 接下来，我们对不同资源，分别进行费用评估。

我们按照uniCloud官网列出的按量计费 规则，可以简单得出如下公式：

云函数/云对象费用 = 资源使用量 * 0.000110592 + 调用次数 * 0.0133 / 10000 + 出网流量 * 0.8

按照如上公式，其短信业务云函数每天的费用为：

示例源码如下，请查看 pre > code 标签中的内容

结论：如果你的短信业务平均每天发送条数为10000条，使用阿里云正式版云服务空间后，对应云函数每天大概消耗0.139元，对比之前的短信费用，平均每次调用多花0.0000139元，几乎可忽略不计。

特别注意：短信成功回执最长延迟为72小时。

**Examples:**

Example 1 (text):
```text
云函数费用（天） = 资源使用量 * 0.000110592  + 调用次数 * 0.0133 / 10000 + 出网流量 * 0.8
			  = 云函数内存（单位为G） * 云函数平均单次执行时长（单位为秒） * 调用次数 + 调用次数 * 0.0133 / 10000 + 出网流量 * 0.8
			  = 0.5G * 0.2S * 10000 * 0.000110592 + 10000 * 0.0133/10000 + 10000 * 2 * 0.8 / (1024 * 1024) 
			  = 0.110592 + 0.0133 + 0.0152587890625
			  = 0.1391507890625（元）
			  ≈ 0.139（元）
```

Example 2 (unknown):
```unknown
云函数费用（天） = 资源使用量 * 0.000110592  + 调用次数 * 0.0133 / 10000 + 出网流量 * 0.8
			  = 云函数内存（单位为G） * 云函数平均单次执行时长（单位为秒） * 调用次数 + 调用次数 * 0.0133 / 10000 + 出网流量 * 0.8
			  = 0.5G * 0.2S * 10000 * 0.000110592 + 10000 * 0.0133/10000 + 10000 * 2 * 0.8 / (1024 * 1024) 
			  = 0.110592 + 0.0133 + 0.0152587890625
			  = 0.1391507890625（元）
			  ≈ 0.139（元）
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/cloud-obj

**Contents:**
- # 云对象
- # 背景和优势
- # 快速上手
  - # 创建云对象
  - # 客户端调用
- # 云对象的API
  - # 获取客户端信息
  - # 获取云端信息
  - # 获取客户端token
  - # 获取当前调用的方法名

20年前，restful接口开发开始流行，服务器编写接口，客户端调用接口，传输json。

云对象，服务器编写API，客户端调用API，不再开发传输json的接口。思路更清晰、代码更精简。

比如服务端编写一个云对象todo，该对象有add、get、remove、update等方法。客户端的js则可以直接import这个todo云对象，直接调用add等方法。

HBuilderX中在uniCloud/cloudfunctions目录新建云函数，选择类型为云对象，起名为todo。打开云对象入口index.obj.js，添加一个add方法。

示例源码如下，请查看 pre > code 标签中的内容

然后在客户端的js中，import这个todo对象，调用它的add方法

示例源码如下，请查看 pre > code 标签中的内容

可以看到云对象的代码非常清晰，代码行数也只有33行。

而同样的逻辑，使用传统的接口方式则需要更多代码，见下：

示例源码如下，请查看 pre > code 标签中的内容

以上传统开发需要68行代码，对比云对象的33行代码，不但工作量大，而且逻辑也不如云对象清晰。

_注：以上例子仅用于方便初学者理解。实际开发中对于简单的数据库操作，使用clientDB在前端直接操作数据库是更简单、代码更少的方案，都不需要写云端代码。

云对象，其实是对云函数的封装。和创建云函数一样，在uniCloud/cloudfunctions目录右键新建云函数，选择云对象类型，输入云对象名称创建云对象，此处以云对象todo为例，创建的云对象包含一个index.obj.js。

示例源码如下，请查看 pre > code 标签中的内容

默认云对象模板是不包含任何方法的，我们为此对象添加一个add方法作为示例。

示例源码如下，请查看 pre > code 标签中的内容

至此云对象todo已经有了一个可以访问的方法了。接下来看如何使用客户端调用此云对象内的方法

客户端通过uniCloud.importObject方法获取云对象的实例，并可以通过此实例调用云对象内的方法。用法如下

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

实际业务中需要考虑错误捕获，调用方式有两种：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

云对象作为云函数的一种，可以调用所有node的API和uniCloud的API。

uniCloud有众多API，另见：uniCloud的API清单

除上述API之外，云对象的this对象还有一批专用方法来获取当前请求的上下文信息。

与云函数入参时的context不同，云对象没有context。它通过this对象挂载的几个内置方法来获取上下文信息。请注意开发者避免在this上挂载同名方法。

HBuilderX 3.4.9起此接口可获取所有客户端getSystemInfo返回的客户端信息，完整字段列表参考：getSystemInfo

示例源码如下，请查看 pre > code 标签中的内容

getClientInfo返回的信息，是在客户端的uni.getSystemInfo 的基础之上，增加了一些额外的信息。

除了getSystemInfo返回字段外，还包含以下信息

getClientInfo().source，返回云函数调用来源，它的值域为：

示例源码如下，请查看 pre > code 标签中的内容

云对象自动管理uni-id的token。开发者无需手动管理。如果不了解uni-id，请参考

示例源码如下，请查看 pre > code 标签中的内容

获取的token是一个加密的字符串，如需解开token，拿到用户的uid、role、permission，则需要导入 uni-id-common 公共模块调用 checkToken 方法。详见

本方法主要用于在_before等拦截器方法里，判断客户端上传的信息进行处理，比如发现客户端调用的是a方法时，执行一段特殊逻辑。详见下文的预处理。

示例源码如下，请查看 pre > code 标签中的内容

在云对象的普通方法里，参数可以直接获取。本方法主要用于在__before等拦截器方法里，判断客户端上传的信息进行处理。详见下文的预处理。

示例源码如下，请查看 pre > code 标签中的内容

this.getUniCloudRequestId()

示例源码如下，请查看 pre > code 标签中的内容

仅可在云对象url化时使用，如何使用云对象的url化请参考：云对象url化

示例源码如下，请查看 pre > code 标签中的内容

httpInfo为集成请求格式的对象，结构如下

示例源码如下，请查看 pre > code 标签中的内容

使用GET请求https://${云对象Url化域名}/${触发路径}/${云对象方法名}?a=1&b=2，云对象接收到的event为

示例源码如下，请查看 pre > code 标签中的内容

使用POST请求https://${云对象Url化域名}/${触发路径}/${云对象方法名}，云对象接收到的event.body为请求发送的数据，uni.request默认content-type为application/json

示例源码如下，请查看 pre > code 标签中的内容

注意：所有_开头的方法都是私有方法，客户端不可访问。也就是客户端调用云对象时不能调用_开头的方法。

目前有3个内置特殊方法：_before、_after、_timing

云对象内可以创建一个特殊的方法_before，用来在调用常规方法之前进行预处理，一般用于拦截器、统一的身份验证、参数校验等。

以下示例的逻辑是，当客户端调用todo云对象的add方法时，会先执行_before方法中的逻辑，判断为add方法时校验了客户端token，校验失败则直接报错返回客户端，校验通过继续执行add方法。

示例源码如下，请查看 pre > code 标签中的内容

与预处理_before对应的是后处理_after。云对象内可以创建一个特殊的方法_after用来再加工处理本次调用方法的返回结果或者抛出的错误

示例源码如下，请查看 pre > code 标签中的内容

在 uniCloud web控制台可以配置定时任务。给一个云对象配置后，将定时执行该云对象的内置方法 _timing

云对象返回给客户端的数据，包括正常数据和错误对象。

理论上，开发者可以使用任意方式返回正确状态下的数据格式，返回字符串、json对象都可以。

但在错误处理时，推荐使用uniCloud响应体规范，以方便客户端统一拦截错误。

在云对象内部报错时，比如方法名错误等非开发者代码返回的错误，会自动使用uniCloud响应体规范抛出错误对象。

开发者代码在主动报错时，比如参数校验错误，由于不能直接写入错误对象（e），则需要按照uniCloud响应体规范在返回的json对象中加入errCode和errMsg。

uni-app框架在拿到云对象的响应结果后，会识别其中是否包含errCode和errMsg，然后自动创建报错对象（e），策略如下：

也就是说，开发者的前端代码调用云对象时，需要try catch或者then catch。不报错时，在try里或then()的res里直接返回结果，报错时在catch (e) {}里拿到错误对象e。

不管是系统错误（如网络问题、云函数超时问题），还是开发者业务上的反馈错误，都如此，都是在 catch 中捕获错误。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

客户端通过uniCloud.importObject方法获取云对象的实例。用法如下

示例源码如下，请查看 pre > code 标签中的内容

云函数或云对象内也可以调用同一服务空间内的云对象，用法和客户端调用云对象一致

示例源码如下，请查看 pre > code 标签中的内容

当需要外部系统访问云对象时，可以把云对象封装成一个HTTP的URL。详细用法参考：云对象使用url化

云端或者客户端均有uniCloud.init方法可以获取其他服务空间的uniCloud实例，使用此实例的importObject可以调用其他服务空间的云对象，参考

客户端无论腾讯、阿里或支付宝均支持。云端uniCloud.init方法仅腾讯、支付宝云支持，且仅能获取同账号下的腾讯、支付宝云服务空间的uniCloud实例。

示例源码如下，请查看 pre > code 标签中的内容

一个云对象导出的不同方法之间不能互相调用。比如下面示例中 tryAddTodo 方法内部无法调用 addTodo 方法。

只能将多个方法共享的逻辑放到云对象导出的对象外部来供云对象的方法调用。例如下面抽离公共函数 pureAddTodo ：

示例源码如下，请查看 pre > code 标签中的内容

由于传输层还有上下文环境信息，所以开发者给云对象发送参数时需注意控制参数体积

新增于 HBuilderX 3.4.6，本次调整属于非兼容更新。

背景：每次写客户端联网的代码时，开发者都免不了重复写一堆代码：先调用loading等待框，联网结束后再关闭loading，如果服务器异常则弹出提示。

从HBuilderX 3.4.6起，调用云对象的方法时，默认会自动显示交互/提示界面。

如果默认显示的UI不符合你的需求，你可以通过配置自定义一些交互内容，也可以直接关闭自动显示的交互界面。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

HBuilderX中所有js方法都支持jsdoc+的语法提示系统。

在方法的开头通过/**输入特定格式的注释，在调用这个云对象的方法时就可以看到参数提示。

示例源码如下，请查看 pre > code 标签中的内容

DCloud官方开发了 uni-id-co，这是一个较为复杂的云对象，用于搭配 uni-id-pages 实现云端一体的用户注册登录等功能。该代码开源，可以参考。

uniCloud的服务器和客户端交互，有云函数、云对象、clientDB三种方式。

从云对象发布后，不再推荐使用传统云函数了。

如果是以数据库操作为主，则推荐使用clientDB，开发效率是最高的。

如果服务器端不操作数据库外，或者还有复杂的、不宜公开在前端的逻辑，此时推荐使用云对象。

**Examples:**

Example 1 (js):
```js
// 云对象名：todo
module.exports = {
 add(title, content) {
  title = title.trim()
  content = content.trim()
  if(!title || !content) {
   return {
    errCode: 'INVALID_TODO',
    errMsg: 'TODO标题或内容不可为空'
   }
  }
  // ...其他逻辑
  return {
   errCode: 0,
   errMsg: '创建成功'
  }
 }
}
```

Example 2 (js):
```js
// 云对象名：todo
module.exports = {
 add(title, content) {
  title = title.trim()
  content = content.trim()
  if(!title || !content) {
   return {
    errCode: 'INVALID_TODO',
    errMsg: 'TODO标题或内容不可为空'
   }
  }
  // ...其他逻辑
  return {
   errCode: 0,
   errMsg: '创建成功'
  }
 }
}
```

Example 3 (js):
```js
const todo = uniCloud.importObject('todo') //第一步导入云对象
async function addTodo () {
 try {
  const res = await todo.add('title demo', 'content demo') //导入云对象后就可以直接调用该对象的方法了，注意使用异步await
  uni.showToast({
   title: '创建成功'
  })
 } catch (e) {
  // 符合uniCloud响应体规范 https://uniapp.dcloud.net.cn/uniCloud/cf-functions?id=resformat，自动抛出此错误
  uni.showModal({
   title: '创建失败',
   content: e.errMsg,
   showCancel: false
  })
 }
}
```

Example 4 (js):
```js
const todo = uniCloud.importObject('todo') //第一步导入云对象
async function addTodo () {
 try {
  const res = await todo.add('title demo', 'content demo') //导入云对象后就可以直接调用该对象的方法了，注意使用异步await
  uni.showToast({
   title: '创建成功'
  })
 } catch (e) {
  // 符合uniCloud响应体规范 https://uniapp.dcloud.net.cn/uniCloud/cf-functions?id=resformat，自动抛出此错误
  uni.showModal({
   title: '创建失败',
   content: e.errMsg,
   showCancel: false
  })
 }
}
```

---

## # uni云开发软件版

**URL:** https://doc.dcloud.net.cn/uniCloud/software

**Contents:**
- # uni云开发软件版
- # 背景
- # 产品特征
- # 案例

uniCloud官网 自2020年推出，主打全栈+serverless云。

虽然serverless有很多优势，如弹性扩容、免运维。但很多开发者因为自身IT政策、历史资产、serverless的灵活性限制而无法使用uniCloud。

DCloud于2024年对外发布了uni云开发软件，它的产品形态变成了一个服务器软件，不再绑定serverless云，所以产品名称也去掉了cloud。开发者可以把这套软件安装在自己的服务器使用。

uni云开发软件版本质上是一个内置了uniCloud API和相关功能的定制Node Runtime。

安装好uni云开发软件版后，就可以运行uniCloud的云函数、云对象。uni-app也可以访问uni云开发软件版的服务器，实现云端一体的高效开发。

实际上DCloud的系统，很多都是运行在uni云开发软件版上的，比如 uniCloud.dcloud.net.cn 、dev.dcloud.net.cn 。

从开发工具、API、生态各维度，uni云开发软件版和serverless模式没有差别。开发者基于serverless版编写的uniCloud项目源码，可以平滑部署到软件版，前端uni-app代码、后端云函数、云对象等代码，均无需修改。

相比serverless模式，软件版多了运维的工作：

而如上工作，serverless版均无需进行，serverless版通过服务空间的概念，将云函数、云存储、云数据库、前端网页托管统一封装，开发者可一键开通所有业务。所有的运维、安全工作都由serverless云厂商处理。

相比serverless版，软件版的优势也不少：

存储方面，uni云开发软件版目前支持如下存储方案：

数据库方面，uni云开发软件版仅支持MongoDB，支持本地服务器上安装的MongoDB，也支持在云厂商购买单独的MongoDB实例。

未来serverless版升级后，软件版也会升级

综上，可见uni云开发软件版的适用的开发者是：

所以，uni云开发软件版仅面向企业开发者销售。售价详见

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/jql-runner.html

**Contents:**
- # HBuilderX的JQL数据库管理器

为方便开发者调试查询语句，HBuilderX 3.1.5起内置了JQL查询调试器。用法如下

---

## # 云函数请求中的中间状态通知通道

**URL:** https://doc.dcloud.net.cn/uniCloud/sse-channel.html

**Contents:**
- # 云函数请求中的中间状态通知通道
- # 客户端API
  - # 创建通道
  - # 开启通道
  - # 关闭通道
  - # 通道开启事件
  - # 通道消息事件
  - # 通道消息结束事件
  - # 通道错误事件
  - # 通道关闭事件

云函数在执行长时间任务时客户端无法获取云端任务执行状态，用户无法确定云函数是否还在正常执行，有些用户可能直接放弃等待刷新页面重新执行，从而导致浪费了更多的云函数资源。因此在此场景下需要一个云函数通知客户端发送执行状态或中间结果的通道。

在常规web开发时通过云端向响应流多次写入数据的方式来实现，但是云函数不支持这种用法，因此我们基于uni-push实现了这个替代方案。

使用此功能前需要先开通uni-push 2.0，参考文档：uni-push 2.0

云函数向客户端发送消息时会使用push发送如下格式数据，如果项目中有监听push消息请勿错误的处理此类消息。相关文档请参考：客户端监听推送消息

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

用法：const channel = uniCloud.SSEChannel()

示例源码如下，请查看 pre > code 标签中的内容

用法：await channel.open()

此方法在HBuilderX 3.7.10版本及3.8.0版本使用时vue3版本发行时会报错uni[e] is not a function，如遇到此问题请升级HBuilderX版本

用于关闭消息通道，关闭后将不会收到message和end事件

用法：channel.on('open', () => { console.log('消息通道开启了') })

用法：channel.on('message', (message) => { console.log('收到消息：', message) })

用法：channel.on('end', (message) => { console.log('收到end事件，携带消息：', message) })

用法：channel.on('error', (err) => { console.error('收到错误：', err) })

用法：channel.on('close', () => { console.error('消息通道关闭') })

在收到消息结束事件、错误事件及开发者主动调用close方法后会触发close事件

事件监听可以通过on或addListener方法，事件移除需要使用off或removeListener方法。另外还有removeAllListener方法用于移除指定事件的所有监听器。

示例源码如下，请查看 pre > code 标签中的内容

监听事件和移除事件传入的方法必须是同一个才可以移除指定的监听器，以下为一个正确示例和一个错误示例

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

用法：const channel = uniCloud.deserializeSSEChannel(event.channel)

参数中的event.channel是客户端在callFunction时传递的消息通道对象

用法：await channel.write(message)

用法：await channel.end(message)

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

上述云函数/云对象示例客户端会依次收到message事件和end事件，客户端打印日志如下

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (js):
```js
{
  channel: 'UNI_CLOUD_SSE',
  action: 'message' | 'end',
  seqId: number,
  messageId: number,
  message: any
}
```

Example 2 (js):
```js
{
  channel: 'UNI_CLOUD_SSE',
  action: 'message' | 'end',
  seqId: number,
  messageId: number,
  message: any
}
```

Example 3 (js):
```js
function getType(val) {
  return Object.prototype.toString.call(val).slice(8,-1).toLowerCase()
}
uni.onPushMessage((res) => {
  const payload = res && res.data && res.data.payload
  if(getType(payload)==='object' && payload.channel === 'UNI_CLOUD_SSE'){
    // 收到云函数请求中的中间状态通知通道消息，忽略处理此类消息
    return
  }
})
```

Example 4 (js):
```js
function getType(val) {
  return Object.prototype.toString.call(val).slice(8,-1).toLowerCase()
}
uni.onPushMessage((res) => {
  const payload = res && res.data && res.data.payload
  if(getType(payload)==='object' && payload.channel === 'UNI_CLOUD_SSE'){
    // 收到云函数请求中的中间状态通知通道消息，忽略处理此类消息
    return
  }
})
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/known-issue.html

**Contents:**
- # 数据库
  - # 日期对象
    - # 腾讯云和阿里云云函数的差异
    - # 腾讯云和阿里云web控制台的差异
    - # clientDB
- # 云函数
  - # 异步行为

腾讯云和阿里云在日期处理方面的差异主要体现在对ISOString格式的日期字符串（例：2022-07-01T02:50:11.142Z）入库时。腾讯云在入库时不会进行特殊处理，会以字符串形式存储此字符串，阿里云会将此格式字符串转为日期对象存储。以下代码比较容易理解此问题

示例源码如下，请查看 pre > code 标签中的内容

同为日期对象，在web控制台腾讯云和阿里云展示的格式并不一致。以上述代码中的dateObj字段为例

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

clientDB在存储日期字符串及日期对象时和使用的云厂商表现一致。但是在取出日期对象时会得到ISOString格式的字符串

示例源码如下，请查看 pre > code 标签中的内容

阿里云、腾讯云nodejs8在云函数return之后其余逻辑会被冻结不再执行。腾讯云nodejs12表现恰好相反，云函数return之后还会等待其余逻辑执行后才会将此云函数实例空闲出来。详情见：keepRunningAfterReturn

**Examples:**

Example 1 (js):
```js
// 云函数代码
'use strict';
const db = uniCloud.database()
function getType(val) {
  return Object.prototype.toString.call(val).slice(8, -1).toLowerCase()
}
exports.main = async (event, context) => {
  const addRes = await db.collection('date-test').add({
    dateStr: '2022-07-01T02:50:11.142Z',
    dateObj: new Date()
  })
  const getRes = await db.collection('date-test').doc(addRes.id).get()
  const {
    dateStr,
    dateObj
  } = getRes.data[0]
  console.log(getType(dateStr)) // 腾讯云：string，阿里云：date
  console.log(getType(dateObj)) // 腾讯云：date，阿里云：date
  return {}
};
```

Example 2 (js):
```js
// 云函数代码
'use strict';
const db = uniCloud.database()
function getType(val) {
  return Object.prototype.toString.call(val).slice(8, -1).toLowerCase()
}
exports.main = async (event, context) => {
  const addRes = await db.collection('date-test').add({
    dateStr: '2022-07-01T02:50:11.142Z',
    dateObj: new Date()
  })
  const getRes = await db.collection('date-test').doc(addRes.id).get()
  const {
    dateStr,
    dateObj
  } = getRes.data[0]
  console.log(getType(dateStr)) // 腾讯云：string，阿里云：date
  console.log(getType(dateObj)) // 腾讯云：date，阿里云：date
  return {}
};
```

Example 3 (js):
```js
{
	"dateObj": {
		"$date":1656424298294
	}
}
```

Example 4 (js):
```js
{
	"dateObj": {
		"$date":1656424298294
	}
}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/clientdb.html

**Contents:**
- # clientDB简介
- # 对比：传统与clientDB云端协同的开发效率
  - # 传统开发方式:
  - # clientDB的开发方式:
- # clientDB图解
- # clientDB前端API
- # 客户端事件
  - # 刷新token
  - # 错误处理
- # JQL语法

自HBuilderX 2.9.5起支持在客户端直接使用uniCloud.databaseForJQL()方式获取数据库引用，即在前端直接操作数据库，这个功能被称为clientDB

HBuilderX 2.9.5以前的用户如使用过clientDB，在升级后请将clientDB的前端库和云函数删除，新版已经在前端和云端内置了clientDB

大白话：传统的数据库操作只能在服务端实现，因为他在前端使用有安全问题。而uniCloud的云数据库有表结构(DB Schema)他通过简单的js表达式，配置了：各种角色权限的账号是否可以读取和写入某种规范的数据等，解决了在前端操作的安全问题；因此uniCloud的云数据库可以直接在前端调用。

使用clientDB的好处：不用写服务器代码了！

1个应用开发的一半的工作量，就此直接省去。

当然使用clientDB需要扭转传统后台开发观念，不再编写服务端代码，直接在前端操作数据库。但是为了数据安全，需要在数据库上配置DB Schema。

在DB Schema中，配置数据操作的权限和字段值域校验规则，阻止前端不恰当的数据读写。详见：DB Schema

如果需要数据库操作之前或之后，云端执行关联逻辑（比如获取文章详情后，文章阅读量+1），clientDB提供了数据库触发器（从HBuilderX 3.6.11开始）。 在不支持数据库触发器的低版本，使用action云函数

传统云端分离的开发方式，共计：64行代码。

总结：基于uniCloud云端协同的开发方式，不需要写js代码，不需要写服务端的代码。直接在视图模板中写6行代码，即可完成传统开发方式需要64行代码才能完成的效果。且不仅仅是代码量的问题。整个开发过程的体验，提高了完全不止10倍的开发效率。

clientDB的前端，有两种用法，可以用js API操作云数据库，也可以使用<unicloud-db>组件。

js API可以执行所有数据库操作。<unicloud-db>组件是js API的再封装，进一步简化查询等常用数据库操作的代码量。

以下文章重点介绍clientDB的js API。至于组件的用法，另见文档。

clientDB的客户端部分主要负责提供API，允许前端编写数据库操作指令，以及处理一些客户端不太方便表示的字段，比如用户ID（详情看下面语法扩展部分）

clientDB支持传统的nosql查询语法，并新增了jql查询语法。jql是一种更易用的查询语法。

这段示例代码，在一个前端页面，直接查询了云数据库的list表，并且指定了name字段值为hello-uni-app的查询条件，then里的res即为返回的查询结果。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

前端操作数据库的语法与云函数一致，但有以下限制（使用jql语法时也一样）：

clientDB有两种方式获取数据库引用uniCloud.database()和uniCloud.databaseForJQL()（新增于HBuilderX 3.6.7）。

强烈推荐使用databaseForJQL接口，和云端jql扩展库返回结构一致，方便代码复用

database接口和databaseForJQL有以下不同点

示例源码如下，请查看 pre > code 标签中的内容

如果使用databaseForJQL接口，res结构如下

示例源码如下，请查看 pre > code 标签中的内容

透传uni-id自动刷新的token给客户端

HBuilderX 3.2.11及以上版本，clientDB会自动将刷新的token及过期时间保存在storage内。

示例源码如下，请查看 pre > code 标签中的内容

全局clientDB错误事件，HBuilderX 3.0.0起支持。

示例源码如下，请查看 pre > code 标签中的内容

clientDB使用JQL在客户端编写查询语句，关于JQL语法请参考：JQL语法

**Examples:**

Example 1 (js):
```js
// 获取db引用
const db = uniCloud.databaseForJQL() //代码块为cdb
db.collection('list')
  .where({
    name: "hello-uni-app" //传统MongoDB写法，不是jql写法。实际开发中推荐使用jql写法
  }).get()
  .then((res)=>{
    // res 为数据库查询结果
  }).catch((err)=>{
    console.log(err.code); // 打印错误码
		console.log(err.message); // 打印错误内容
  })
```

Example 2 (js):
```js
// 获取db引用
const db = uniCloud.databaseForJQL() //代码块为cdb
db.collection('list')
  .where({
    name: "hello-uni-app" //传统MongoDB写法，不是jql写法。实际开发中推荐使用jql写法
  }).get()
  .then((res)=>{
    // res 为数据库查询结果
  }).catch((err)=>{
    console.log(err.code); // 打印错误码
		console.log(err.message); // 打印错误内容
  })
```

Example 3 (js):
```js
// 获取db引用
const db = uniCloud.databaseForJQL() //代码块为cdb
db.collection('list')
	.where('name=="hello-uni-app"')
	.get()
	.then((res)=>{
    // res 为数据库查询结果
	}).catch((err)=>{
		console.log(err.code); // 打印错误码
		console.log(err.message); // 打印错误内容
  })
```

Example 4 (js):
```js
// 获取db引用
const db = uniCloud.databaseForJQL() //代码块为cdb
db.collection('list')
	.where('name=="hello-uni-app"')
	.get()
	.then((res)=>{
    // res 为数据库查询结果
	}).catch((err)=>{
		console.log(err.code); // 打印错误码
		console.log(err.message); // 打印错误内容
  })
```

---

## # JQL 常用运算方法

**URL:** https://doc.dcloud.net.cn/uniCloud/jql-operator-example.html

**Contents:**
- # JQL 常用运算方法
- # 数据库运算方法汇总
  - # 完整运算方法列表
  - # 分组运算方法
- # 常用运算方法示例
  - # 算术运算方法
    - # abs
    - # add
    - # ceil
    - # divide

uniCloud的云数据库，提供了一批强大的运算方法。这些方法是数据库执行的，而不是云函数执行的。

这些运算方法是与数据查询搭配使用的，它们可以对字段的值或字段的值的一部分进行运算，将运算后的结果返回给查询请求。

数据库运算方法，提供了比传统SQL更大强大和灵活的查询。可以实现更多功能、可以一次性查询出期待的结果。不必多次查库多次运算，那样不仅代码复杂，而且会造成多次查库性能下降；如果使用计费云空间，使用这些方法还可以减少数据库查询次数。

比如sum()方法，可以对多行记录的某个字段值求和、可以对单行记录的若干字段的值求和，如果字段是一个数组，还可以对数组的各项求和。

为方便书写，JQL内将数据库运算方法的用法进行了简化（相对于原始数据库运算方法写法而言），主要是参数摊平，以字符串方式表达。以下是可以在JQL中使用的数据库运算方法

示例源码如下，请查看 pre > code 标签中的内容

可以通过以下查询将publish_date字段从时间戳转为2021-01-20形式，然后进行按天进行统计

示例源码如下，请查看 pre > code 标签中的内容

上述代码使用add方法将publish_date时间戳转为日期类型，再用dateToString将上一步的日期按照时区'+0800'（北京时间），格式化为4位年-2位月-2位日格式，完整格式化参数请参考dateToString。

示例源码如下，请查看 pre > code 标签中的内容

运算方法中仅数据库字段可以直接去除引号作为变量书写，其他字符串仍要写成字符串形式

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

分组运算方法是专用于统计汇总的数据库运算方法。它也是数据库的方法，而不是js的方法。

groupField内可使用且仅能使用如下运算方法。

以下列举常用的运算方法在 JQL 中的应用

算术表达式对数字执行数学运算。一些算术表达式也可以支持日期算术。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

将数字相加或将数字加在日期上。如果参数中的其中一个值是日期，那么其他值将被视为毫秒数加在该日期上。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

计算给定数字在给定对数底下的 log 值。

示例源码如下，请查看 pre > code 标签中的内容

在计算中使用 $ log_2 $ 来确定表示的值所需的位数 positiveInt：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

计算给定数字在对数底为 10 下的 log 值。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

取模运算，第一个数字是被除数，第二个数字是除数。

示例源码如下，请查看 pre > code 标签中的内容

使用 mod 表达式返回 hours 字段的其余部分除以 tasks 字段：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

使用 multiply 表达式将 price 和 quantity 字段相乘：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

使用 multiply 表达式将 price 和 quantity 字段相乘：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

以下示例计算 p1 和 p2 之间的距离：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

将两个数字相减然后返回差值，或将两个日期相减然后返回相差的毫秒数，或将一个日期减去一个数字返回结果的日期。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回favorites数组中的第一个和最后一个元素：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例集合inventory包含以下文档的集合：

示例源码如下，请查看 pre > code 标签中的内容

以下将dimensions字段作为对象返回：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例集合warehouses包含以下文档：

示例源码如下，请查看 pre > code 标签中的内容

以下示例将instock和ordered数组串联在一起：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

将items数组过滤为仅包含price大于或等于100的文档：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

给定一个值和一个数组，如果值在数组中则返回 true，否则返回 false。

示例源码如下，请查看 pre > code 标签中的内容

判断in_stock数组中是否存在bananas字符串：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

在数组中找出等于给定值的第一个元素的下标，如果找不到则返回 -1。

示例源码如下，请查看 pre > code 标签中的内容

查询数字2在每个items数组中所处的数组索引：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例集合warehouses包含以下文档：

示例源码如下，请查看 pre > code 标签中的内容

在将两个字段连接在一起之前检查instock和ordered字段是否为数组：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

类似 JavaScript Array 上的 map 方法，将给定数组的每个元素按给定转换方法转换后得出新的数组。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

将一个对象转换为数组。方法把对象的每个键值对都变成输出数组的一个元素，元素形如 { k: <key>, v: <value> }

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回一组生成的序列数字。给定开始值、结束值、非零的步长，range 会返回从开始值开始逐步增长、步长为给定步长、但不包括结束值的序列。

示例源码如下，请查看 pre > code 标签中的内容

一名骑自行车的人正计划从旧金山骑车前往集合中列出的每个城市，并希望每25英里停下来休息一下。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

类似 JavaScript 的 reduce 方法，应用一个表达式于数组各个元素然后归一成一个元素。

示例源码如下，请查看 pre > code 标签中的内容

每个文档包含一个discounts数组，其中包含每个项目当前可用的优惠券。 如果每个折扣都可以一次应用于该产品，则可以通过reduce对discounts数组中的每个元素应用以下公式来计算最低价格 （1-折扣）*价格。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

下面的示例favorites以相反的顺序返回一个包含数组元素的数组：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

类似 JavaScritp 的 slice 方法。返回给定数组的指定子集。

示例源码如下，请查看 pre > code 标签中的内容

为每个用户最多返回favorites数组中的前三个元素：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

把二维数组的第二维数组中的相同序号的元素分别拼装成一个新的数组进而组装成一个新的二维数组。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

布尔表达式将其参数表达式计算为布尔值，并返回一个布尔值作为结果。

给定多个表达式，and 仅在所有表达式都返回 true 时返回 true，否则返回 false。

示例源码如下，请查看 pre > code 标签中的内容

判断qty字段是否大于100并小于250：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

给定一个表达式，如果表达式返回 true，则 not 返回 false，否则返回 true。注意表达式不能为逻辑表达式（and、or、nor、not）。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

给定多个表达式，如果任意一个表达式返回 true，则 or 返回 true，否则返回 false。

示例源码如下，请查看 pre > code 标签中的内容

判断qty字段是否大于250或小于200：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

比较表达式返回一个布尔值，除了 cmp，它返回一个数字。

给定两个值，返回其比较值。如果第一个值小于第二个值，返回 -1 如果第一个值大于第二个值，返回 1 如果两个值相等，返回 0。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

匹配两个值，如果相等则返回 true，否则返回 false。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

匹配两个值，如果前者大于后者则返回 true，否则返回 false。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

匹配两个值，如果前者大于或等于后者则返回 true，否则返回 false。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

匹配两个值，如果前者小于后者则返回 true，否则返回 false。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

匹配两个值，如果前者小于或等于后者则返回 true，否则返回 false。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

匹配两个值，如果不相等则返回 true，否则返回 false.

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

计算布尔表达式1，成立返回表达式2，否则返回表达式3。

示例源码如下，请查看 pre > code 标签中的内容

如果 qty 值大于等于250，将discount设置为30，否则设置为20：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

计算给定的表达式，如果表达式结果为 null、undefined 或者不存在，那么返回一个替代值；否则返回原值。

示例源码如下，请查看 pre > code 标签中的内容

如果description字段为空或不存在返回"Unspecified"字符串， 否则返回description字段值：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

根据给定的 switch-case-default 计算返回值。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

给定日期的相关信息，构建并返回一个日期对象。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例集合logmessages包含以下集合。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

该timezone参数也可以通过一个文档字段，而不是硬编码参数提供的。例如：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果集合中带有不可解析的日期字符串，将引发错误 onError，可以用 onError 参数以其原始字符串形式返回无效日期：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果集合中带有null日期字符串，可以使用 onNull 参数返回一个日期：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

根据指定的表达式将日期对象格式化为符合要求的字符串。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回日期字段对应的天数（一个月中的哪一天），是一个介于 1 至 31 之间的数字。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回日期字段对应的天数（一周中的第几天），是一个介于 1（周日）到 7（周六）之间的整数。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回日期字段对应的天数（一年中的第几天），是一个介于 1 到 366 之间的整数。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回日期字段对应的小时数，是一个介于 0 到 23 之间的整数。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回日期字段对应的 ISO 8601 标准的天数（一周中的第几天），是一个介于 1（周一）到 7（周日）之间的整数。

示例源码如下，请查看 pre > code 标签中的内容

从birthday字段中返回一周中的第几天：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回日期字段对应的 ISO 8601 标准的周数（一年中的第几周），是一个介于 1 到 53 之间的整数。

示例集合deliveries包含以下文档：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回日期字段对应的 ISO 8601 标准的天数（一年中的第几天）。

示例集合anniversaries包含以下文档：

示例源码如下，请查看 pre > code 标签中的内容

返回date字段ISO 8601格式的年份。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回日期字段对应的毫秒数，是一个介于 0 到 999 之间的整数。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回日期字段对应的分钟数，是一个介于 0 到 59 之间的整数。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回日期字段对应的月份，是一个介于 1 到 12 之间的整数。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回日期字段对应的秒数，是一个介于 0 到 59 之间的整数，在特殊情况下（闰秒）可能等于 60。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回日期字段对应的周数（一年中的第几周），是一个介于 0 到 53 之间的整数。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

仅JQL字符串内支持，HBuilderX 3.1.0起支持

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

直接返回一个值的字面量，不经过任何解析和处理。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

注意：如果要合并的文档包含相同的字段名称，则结果文档中的字段将会覆盖上次合并的文档中的值。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

先通过 lookup 将两表进行关联，之后使用 mergeObjects 表达式在 replaceRoot 阶段合并两表。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

按照 item 进行分组，mergeObjects 仅接受单个对象操作。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

Set 表达式对数组执行 set 操作，将数组视为 sets。 Set 表达式忽略每个输入数组中的重复条目和元素的顺序。

如果 set 操作返回一个 set，则该操作会过滤掉结果中的重复项，以输出仅包含唯一条目的 array。输出 array 中元素的顺序未指定。

如果集合包含嵌套的 array 元素，则 set 表达式不会下降到嵌套的 array 中，而是在顶层level 处计算 array。

输入一个数组，或者数组字段的表达式。如果数组中所有元素均为真值，那么返回 true，否则返回 false。空数组永远返回 true。 示例集合survey使用以下文档：

示例源码如下，请查看 pre > code 标签中的内容

判断responses数组是否仅包含计算结果为true的值：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

输入一个数组，或者数组字段的表达式。如果数组中任意一个元素为真值，那么返回 true，否则返回 false。空数组永远返回 false。

示例源码如下，请查看 pre > code 标签中的内容

判断responses数组是否包含任何计算结果为true：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

输入两个集合，输出只存在于第一个集合中的元素

示例集合experiments包含以下文档：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

输入两个集合，判断两个集合中包含的元素是否相同（不考虑顺序、去重）

示例集合experiments包含以下文档：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例集合experiments包含以下文档：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

输入两个集合，判断第一个集合是否是第二个集合的子集。

示例集合experiments包含以下文档：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例集合experiments包含以下文档：

示例源码如下，请查看 pre > code 标签中的内容

返回在A数组或B数组或两者中都找到的元素数组：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

字符串表达式（除外 concat）仅对ASCII字符字符串具有明确定义的行为。

concat 行为是明确定义的，与所使用的字符无关。

示例源码如下，请查看 pre > code 标签中的内容

将item字段和description用“-”定界符的字段连接起来：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

在目标字符串中查找子字符串，并返回第一次出现的 UTF-8 的字节索引（从0开始）。如果不存在子字符串，返回 -1

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

在目标字符串中查找子字符串，并返回第一次出现的 UTF-8 的 code point 索引（从0开始）。如果不存在子字符串，返回 -1

示例源码如下，请查看 pre > code 标签中的内容

返回foo每个item字符串中字符串所在的代码点索引：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

按照分隔符分隔数组，并且删除分隔符，返回子字符串组成的数组。如果字符串无法找到分隔符进行分隔，返回原字符串作为数组的唯一元素

示例集合deliveries包含以下文档：

示例源码如下，请查看 pre > code 标签中的内容

通过分割创建字符串数组city字段，使用, 作为分隔符。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

计算并返回指定字符串中 utf-8 编码的字节数量。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

_id: 3 和 _id: 5 的文档每个都包含一个变音符号（分别为 é 和 ñ），需要两个字节进行编码。

_id: 8 的文档包含两个日语字符，每个字符使用三个字节进行编码。

这使得长度大于具有 _id: 3、_id: 5 和 _id: 8 的文档的名称中的字符数。

计算并返回指定字符串的UTF-8 code points 数量。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

对两个字符串在不区分大小写的情况下进行大小比较，并返回比较的结果

示例源码如下，请查看 pre > code 标签中的内容

对quarter字段值与字符串“13q4”进行不区分大小写的比较：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回字符串从指定位置开始的指定长度的子字符串。

不推荐使用，推荐使用substrBytes或substrCP

示例源码如下，请查看 pre > code 标签中的内容

将quarter分为 yearSubstring 和 QuarterSubstring：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回字符串从指定位置开始的指定长度的子字符串。子字符串是由字符串中指定的 UTF-8 字节索引的字符开始，长度为指定的字节数。

示例源码如下，请查看 pre > code 标签中的内容

将quarter（仅包含单字节 US-ASCII 字符）分隔为 yearSubstring 和 QuarterSubstring。

QuarterSubstring 字段表示来自 yearSubstring 之后的指定字节索引的字符串的其余部分。

它是通过使用 strLenBytes 从字符串的长度中减去字节索引来计算的。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回字符串从指定位置开始的指定长度的子字符串。子字符串是由字符串中指定的 UTF-8 字节索引的字符开始，长度为指定的字节数

示例源码如下，请查看 pre > code 标签中的内容

将quarter分隔为 yearSubstring 和 QuarterSubstring。

QuarterSubstring 字段表示来自 yearSubstring 之后的指定字节索引的字符串的其余部分。

它是通过使用 strLenCP 从字符串的长度中减去字节索引来计算的。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回小写item和小写description值：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回大写item和大写description值：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

向数组中添加值，如果数组中已存在该值，不执行任何操作。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

按item字段对文档进行分组，并计算每个分组的平均数量和平均数量。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回指定字段在一组集合的第一条记录对应的值。仅当这组集合是按照某种定义排序（ sort ）后，此操作才有意义。

示例源码如下，请查看 pre > code 标签中的内容

按字段item分组，并计算每个物料的首次销售日期：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回指定字段在一组集合的最后一条记录对应的值。仅当这组集合是按照某种定义排序（ sort ）后，此操作才有意义。

示例源码如下，请查看 pre > code 标签中的内容

按照item和date对文档进行排序，然后按item字段对现在已排序的文档进行分组，并计算每个物料的最后销售日期：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

按字段item分组，并计算每组文件的最大总量和最大数量。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

按item字段对文档进行分组，并计算每次分组的最小数量和最小数量。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回一组中表达式指定列与对应的值，一起组成的数组。

示例源码如下，请查看 pre > code 标签中的内容

按date字段的日期和年份分组，并计算每组的物料清单和销售数量：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

为了计算用户样本的标准差，首先使用sample管道对100个用户进行采样，然后使用stdDevSamp计算样本用户的标准差。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

按照date字段的日期和年份对文档进行分组，并计算每组文档的总数和计数。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

注意：如果要合并的文档包含相同的字段名称，则结果文档中的字段将会覆盖上次合并的文档中的值。

示例源码如下，请查看 pre > code 标签中的内容

按照 item 进行分组，mergeObjects 仅接受单个对象操作。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

在本示例中使用 group 与 groupField，对应 Aggregate 阶段的 $group 与 $project 阶段。

将商品分类 category 字段用 groupBy 进行分组，在 groupField 中使用 sum 表达式对商品数量(goodsNumber)加1，库存(stock)同样也用 sum 表达式计算库存总和。

示例源码如下，请查看 pre > code 标签中的内容

相比于上面 JQL 方式，下面的 Aggregate 就略显复杂一些，但大致逻辑是一致的。

在 Aggregate 第一阶段，按照商品分类进行分组，同时组内添加商品数量(goodsNumber)与库存(stock)字段，计算与上面计算方式一样，将结果传递至下一阶段。

第二阶段中，使用 $project 管道对字段修整，移除 _id 字段，增加 category 字段，保留 goodsNumber, stock 字段，如果使用 JQL 方式将不需要手动对字段修整。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

使用 where 先初步筛选商品金额大于5000的商品，对筛选后的商品按照分类(category)使用 groupBy 分组，在 groupField 中使用 sum 表达式对商品数量(goodsNumber)加1。

示例源码如下，请查看 pre > code 标签中的内容

在阶段一中使用 $match 管道按照商品金额筛选，将结果传递至下一阶段。

第二阶段中使用 $group 管道按照商品分类(category)分组，同时组内添加 goodsNumber 字段，使用 sum 表达式对数量加1。

第三阶段中使用 $project 管道对字段进行修整，移除 _id 字段，添加 category 字段值为上一阶段传递来的商品分类(category)，保留 goodsNumber 字段。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

第一阶段使用 $sort 管道将 goods 表按照 price 倒叙排列，将结果传递到下一阶段。

第二阶段使用 $group 管道按照 category 分组，由于在第一阶段已经按照 price 倒叙排列了，所以在组内添加了 maxGoodsName, maxGoodsPrice 字段使用 $first 表达式来选择第一个文档，及 price 最大的一个表示价格最高的商品，相反，minGoodsName, minGoodsPrice 字段使用 $last 表达式来选择最后一个文档，代表价格最低的商品。

第三阶段使用 $project 管道对数据修整，移除 _id 字段，添加 category 字段值为上一阶段传递来的商品分类(category)，maxGoods 为价格最高的商品，minGoods 为价格最低的商品。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

第一阶段使用 $match 管道筛选某一天的订单，将结果传递至下一阶段

第二阶段使用 $group 管道使用 avg 表达式计算平均客单价

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (js):
```js
{
  "_id": "1",
  "publish_date": 1611141512751,
  "content": "hello uniCloud content 01",
  "content": "hello uniCloud title 01",
}

{
  "_id": "2",
  "publish_date": 1611141512752,
  "content": "hello uniCloud content 02",
  "content": "hello uniCloud title 02",
}

{
  "_id": "3",
  "publish_date": 1611141512753,
  "content": "hello uniCloud content 03",
  "content": "hello uniCloud title 03",
}
```

Example 2 (js):
```js
{
  "_id": "1",
  "publish_date": 1611141512751,
  "content": "hello uniCloud content 01",
  "content": "hello uniCloud title 01",
}

{
  "_id": "2",
  "publish_date": 1611141512752,
  "content": "hello uniCloud content 02",
  "content": "hello uniCloud title 02",
}

{
  "_id": "3",
  "publish_date": 1611141512753,
  "content": "hello uniCloud content 03",
  "content": "hello uniCloud title 03",
}
```

Example 3 (js):
```js
const res = await db.collection('article')
.groupBy('dateToString(add(new Date(0),publish_date),"%Y-%m-%d","+0800") as publish_date_str')
.groupField('count(*) as total')
.get()
```

Example 4 (js):
```js
const res = await db.collection('article')
.groupBy('dateToString(add(new Date(0),publish_date),"%Y-%m-%d","+0800") as publish_date_str')
.groupField('count(*) as total')
.get()
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/concepts/cloudfunction.html

从 HBuilderX 3.4起，新增了云函数的扩展版，云对象。

开发者无需购买、搭建服务器，只需编写代码并部署到云端即可在客户端（App/Web/小程序等）调用，同时云函数之间也可互相调用。

一个云函数的写法与一个在本地定义的 JavaScript 方法无异，代码运行在云端 Node.js 中。当云函数被客户端调用时，定义的代码会被放在 Node.js 运行环境中执行。

开发者可以如在 Node.js 环境中使用 JavaScript 一样在云函数中进行网络请求等操作，也可以使用 node_modules。

但 DCloud提供了 uniCloud对象 内置在云函数/云对象中，开发者使用更多的是 uniCloud 的 api，不了解 node 不影响开发。

HBuilderX 3.0起版本，在uniCloud/cloudfunctions目录右键创建云函数，如下：

在HBuilderX 3.4起，上述界面更新为 新建云函数/云对象。

云对象本质是对云函数的一种封装，可以对象化的方式使用云服务。

HBuilderX 3.0之前版本，项目下没有uniCloud目录，直接在cloudfunctions目录上右键、新建云函数

云函数修改后，可以本地运行。只有上传到云端，方可在云端生效。

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/faq/cf.html

**Contents:**
- # 云函数相关问题
  - # 云函数 和 传统 Node.js 开发有何区别？
  - # 可否通过http url方式访问云函数或云数据库？
  - # 云函数访问时快时慢怎么回事？
  - # 如何控制云函数数量？云函数是否可以按多级目录整理
  - # 云函数通过https访问其他服务器时出现“certificate has expired”
  - # 调用云函数时出现Unauthenticated access is denied
  - # 使用阿里云访问云函数时出现unknow system error
  - # 云函数云端运行默认时区是什么
  - # 定时任务执行失败时是否会重试？重试逻辑是什么？

云函数相当于 Node.js + Serverless + DCloud改进。

总结一下，前端同学即便可熟练编写Node.js代码，但对于DB优化、弹性扩容、攻击防护、灾备处理等方面还是有经验欠缺的，但uniCloud将这些都封装好了，真正做到仅专注业务实现，其它都委托云厂商服务。

另外，在 Node.js 代码实现上，云函数每次执行的宿主环境（可简单理解为虚拟机或服务器硬件）可能相同，也可能不同，因此传统Node.js开发中将部分信息存储本地硬盘或内存的方案就不再适合，建议通过云数据库或云存储的方案替代。

当然还有最重要的一点，在uniCloud中，推荐大量业务使用clientDB，一个应用中写不了太多云函数。

uniCloud提供了云函数URL化，来满足上述需求。详见

云函数对应的资源，如果长时间不使用，会被阿里云或腾讯云平台从内存中释放。一旦被释放，启动云函数时会有一个冷启动的过程。

表现为：隔了很久不用，第一次用就会比较慢，然后立即访问第二次，则很快，毫秒级响应。

冷启动的速度一般不会超过1.5秒，如超过1.5秒应该是云函数写的有问题或网络有问题。

资源回收策略方面，阿里云是15分钟内没有第二次访问的云函数，就会被回收。腾讯云是半小时。

两家云厂商仍然在优化这个问题。目前如果开发者在意这个问题，给开发者的建议是：

因为实际开发中会使用框架而不是真的一个一个开发云函数。

以免费空间的48个云函数举例，一般情况下：

上述几个是官方推荐的几个常用框架所带的云函数，然后开发者自己的代码里，大多数业务使用clientDB开发，不写云函数，或者写了配套的action云函数也不占用云函数数量；如果还需要自己写一些云函数，再加上uni-cloud-router，用这个单路由云函数搞定剩余需求；另外如果有跑批数据的需求可以再来一个云函数。所以无论如何48个云函数都占不满。

uniCloud的每个云函数是一个独立进程，不存在云函数级别的多级目录概念。

每个云函数下可以有子目录，但它们都属于这个云函数的一部分，而不是另一个云函数。

单路由云函数框架不止是官方提供的uni-cloud-router，插件市场有很多类似框架：详见

本章节仅对let's encrypt证书调整进行说明，其他情况请检查对应网站证书是否过期

let's encrypt于2021年9月30日根证书过期并切换到新版根证书。详情参考：DST Root CA X3 Expiration (September 2021) 。此次过期行为引起nodejs8请求使用了let's encrypt证书的网站时出现certificate has expired错误。

将云函数升级到nodejs12，删除旧云函数，配置node版本之后重新上传。详情参考：云函数package.json

（不推荐）使用uniCloud.httpclient.request时使用rejectUnauthorized: false。示例代码如下：

示例源码如下，请查看 pre > code 标签中的内容

如使用腾讯云作为服务商，出现此问题时请检查前端是否有执行clearStorage操作。clearStorage会清理掉腾讯云设置的token，导致请求云函数报错。

检查云函数运行时间是否超出配置的超时时间，优化代码逻辑或配置更长的超时时间

点击uniCloud控制台“紧急报障”，提供spaceId、操作开启固定IP的云函数名称，由DCloud客服提交工单由腾讯云处理。

QPS限流，不区分云函数、云数据库、云存储读写等请求。可能原因及解决方法：

并发限流，包含云函数和云数据库两类请求。可能原因及解决方法：

套餐内某项资源超额限流。可升级套餐或者转为后付费，5分钟内自动恢复。

绑定域名需要在阿里云完成ICP备案，如果域名在其他云厂商，需要在阿里云接入备案才能绑定

云函数请求时，会在header中增加x-client-timestamp:1724819065430参数，时间为客户端本地时间，如果本地时间与北京时间有差异，且较大时，会报这类错误。根本原因：时间戳参与签名，函数签名校验失败。

**Examples:**

Example 1 (js):
```js
const https = require('https')
const httpsAgent = new https.Agent({
  rejectUnauthorized: false
})
await uniCloud.httpclient.request('https://xxx.com/get', {
	httpsAgent
})
```

Example 2 (js):
```js
const https = require('https')
const httpsAgent = new https.Agent({
  rejectUnauthorized: false
})
await uniCloud.httpclient.request('https://xxx.com/get', {
	httpsAgent
})
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/schema.html

**Contents:**
- # DB Schema概述
  - # 如何编写DB Schema
- # Schema的一级节点
- # 字段的属性
  - # 属性列表
  - # 字段类型bsonType
  - # 数组字段类型的子类型arrayType
  - # 默认值defaultValue/forceDefaultValue
  - # foreignKey字段外键
    - # 分表

DB Schema是基于 JSON 格式定义的数据结构的规范。

每张表/集合，都有一个表名.schema.json的文件，来描述表的信息、字段的信息。

一个表的简单schema.json示例如下

示例源码如下，请查看 pre > code 标签中的内容

除schema外jql还支持使用js编写schema扩展，在数据的增删改查时触发相应的触发器，详见：DB schema 扩展

MongoDB支持通过 $jsonSchema 操作符 在插入和更新文档时进行结构验证（非空、类型校验等）， $jsonSchema 支持 JSON Schema的草案4，包括core specification 和validation specification 。uniCloud在MongoDB基础上进行了JSON Schema扩展。

编写DB Schema是uniCloud的数据库开发的重要环节。但必须通过JQL操作数据库才能发挥DB Schema的价值。

所以注意，在云函数中使用传统MongoDB API操作数据库时DB Schema不生效。不管在客户端还是云端，都必须使用JQL操作数据库。

如果你的应用可以通过clientDB完成，那么这样将无需编写服务器代码，整体开发效率会极大提升。客户端操作数据库时必须完全编写DB Schema，尤其权限部分。

如果应用的权限系统比较复杂，使用clientDB不如使用云对象方便，也应该编写好除了权限部分以外的其他的schema。这样联表查询、tree查询、默认值、值域校验等其他功能仍然可以方便使用。

具体来说，如自己在云函数中编写权限控制代码，则需要把DB Schema的权限都设为false，在云函数中将操作角色设为admin（通过setuser API），以跳过schema的权限验证。

当然，云函数中代码控制的权限和DB Schema中的权限也可以混合使用，简单权限交由DB Schema处理，复杂权限再编写代码处理。

所以建议开发者编写好schema，无论云端还是前端操作数据库。最多是云函数处理权限时忽略schema中的权限部分。

在HBuilderX中编写schema，有良好的语法提示和语法校验，还可以本地调试，是更为推荐的schema编写方案。

HBuilderX内创建的schema新建和保存时不会自动上传

HBuilderX中运行前端项目，在控制台选择连接本地云函数，或者本地云函数/云对象直接运行，此时本地编写的schema可直接生效，无需上传。方便编写调试。

web控制台上编辑DB Schema保存后是实时在现网生效的，请注意对现网商用项目的影响。

示例源码如下，请查看 pre > code 标签中的内容

properties里的字段列表，每个字段都有很多可以设置的属性，如下：

如果你阅读过数据库入门文档，那么你的服务空间此时应该有表resume，且里面有一条数据。

我们仍以 resume 表为例，除了_id外，该表有6个业务字段：name, birth_year, tel, email, address, intro。

则resume.schema.json按如下编写。

示例源码如下，请查看 pre > code 标签中的内容

schema保存后，可以通过代码测试。注意在uniCloud web控制台修改数据不受schema限制，只有通过JQL操作数据时schema才生效。

我们在前端测试工程里新加一个按钮“添加数据”

示例源码如下，请查看 pre > code 标签中的内容

可以看到，不符合规则的数据无法通过JQL操作入库。可以依次把各个字段的测试值修正为合法格式测试，直到可以正常入库。

成功后，res会返回新增记录的id，也可以在web控制台看到新增的数据。

失败的提示语也可以通过errorMessage自定义。

成功后，再次点击“添加数据”按钮，会发现重复数据插入。避免这种情况需要设置索引，比如将tel字段设为唯一索引。详见

官方推出了openDB开源数据库规范，包括用户表、文章表、商品表等很多模板表，这些模板表均已经内置DB Schema，可学习参考。详见

示例源码如下，请查看 pre > code 标签中的内容

在上述格式中，除了url外，其他均为非必填。

image键是图片的扩展键，除了基本的宽高像素外，开发者可以自己扩展其他键，比如色位。同理video也可以自行扩展。

以resume表为例，新加一个照片字段photo，设为file类型，定义格式如下（省略了其他老字段）：

示例源码如下，请查看 pre > code 标签中的内容

uni-ui组件库中包含组件：<uni-file-picker> 。该组件和file字段的数据库完美搭配。

组件首先选择文件，并上传到uniCloud云存储，在表单提交后将上传文件的地址写入file字段中。详见：https://ext.dcloud.net.cn/plugin?id=4079

DB Schema定义字段类型为file后，可以通过schema2code工具，直接生成上传表单页面，前端页面包含<uni-file-picker>组件，选择、上传、写库一气呵成。详见：schema2code

一个字段如果bsonType是array，那么它可以进一步通过arrayType指定这个数组里每个数组项目的bsonType，值域仍然是所有的字段类型。

比如一个字段存储了多张图片，那么可以设置bsonType为array，然后进一步设置arrayType为file。

以resume表为例，新加一个照片字段photos，设为file类型，定义格式如下（省略了其他老字段）：

示例源码如下，请查看 pre > code 标签中的内容

defaultValue和forceDefaultValue都是默认值，即新增一行数据记录时，如果字段内容未提供，则按默认值填充该字段内容。但2者也有区别，如下：

在实际开发中，forceDefaultValue常用于设置为当前服务器时间、当前登录用户id、客户端ip等。 这些数据都不能通过前端上传，不安全。过去只能在云端写云函数操作。在schema配置后则可以不用写云函数。使用JQL新增数据记录时会自动补齐这些数据。

defaultValue/forceDefaultValue内可以使用固定值，还可以使用预置变量$env，形式如下：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

以resume表为例，新增一个字段create_time，表示记录的创建时间。

该字段的defaultValue指定为服务器时间。新增记录时，若前端不传该字段，则默认为当前服务器时间。若前端传一个指定的值，则以传的值为准。

示例源码如下，请查看 pre > code 标签中的内容

强制默认值forceDefaultValue，指定为当前服务器时间戳。此时前端传任何值均无效，新增记录时一定会变成当前云端时间。

示例源码如下，请查看 pre > code 标签中的内容

在实际业务中，记录的创建时间不能由客户端篡改，比如强制为云端时间。所以这个场景下必须使用forceDefaultValue。

一个复杂的业务系统，有很多张数据表。表与表之间，存在的数据关联。foreignKey用于描述数据关联关系。

比如一个文章系统，至少需要用户表、文章分类表、文章表、评论表。opendb已经包含了这4张表，可以点击链接看这些表的结构：

我们先不展开描述上面这几张表，首先讲解为什么分表、怎么分表。

因为MongoDB的灵活性，理论上可以在用户表[uni-id-users]中新增一个字段articles，在articles下面通过数组来存放该作者的每一遍文章，然后在该文章中再来一个字段comments，存放该文章的每一条评论。

如下，uni-id-users表的数据内容，假使里面有2个用户，zhangsan和lisi，然后lisi写了1篇文章，这篇文章又被zhangsan评论了1条。

示例源码如下，请查看 pre > code 标签中的内容

可以看出，这个uni-id-users表形成了用户、文章、评论的三层嵌套。

虽然MongoDB可以这么嵌套，但实际业务中不该这样设计。会导致查询性能低下甚至某些查询条件无法实现。

数据库是数字系统的底层，它应该清晰有条理，人、文章、评论以及这3者的关系，都应该清晰且不冗余。

MongoDB的嵌套，更多的适用于不会被单独拎出来查询的、记录条数较少的场景。

比如简历表中的工作经历，就可以嵌套。因为工作经历数量较少、且不会出现单独查工作经历而不查人的情况。

但文章表，是一定需要独立的，因为文章数量会非常多，它会单独搜索；

评论表其实不太有单独搜索的需求，它总是伴随指定文章出现。但因为数量会很多，评论也需要分页查询，嵌套在文章表下不利于分页查询。

所以正确的数据库设计，还是分开这几张表。另外很多文章系统都会有文章分类，比如 社会、教育、娱乐、体育、科技...，所以还需要一个文章分类表。

opendb的这4张表，才是正确的分表设计。

可以看到注册用户都在uni-id-users表中，而文章内容在opendb-news-articles表中。一个用户可能写了很多文章，这些文章不会存入uni-id-users表。

既然有了分表的概念，就存在表与表之间关系的概念了。

比如在文章表中，如何存放文章的作者信息？如何表示这篇文章是哪个用户写的？是存放作者的用户名吗？

实际上，文章表中的作者字段，也就是user_id字段，存放的是用户表中的这个作者的_id字段的值。_id是uniCloud数据库每张表的每个记录都有的唯一字段。

可以看下用户表uni-id-users和文章表opendb-news-articles具体数据，直观感受下：

uni-id-users用户表，还是假使里面有2个作者，zhangsan和lisi

示例源码如下，请查看 pre > code 标签中的内容

opendb-news-articles文章表，里面只有1篇文章，这篇文章是 lisi 写的，所以在字段user_id中存的就是60b9315801033700011ba9ed，这就是uni-id-users表中 lisi 对应的 _id

示例源码如下，请查看 pre > code 标签中的内容

只要user_id这个关联关系映射起来，数据就清晰且完整了。

并不需要在文章表opendb-news-articles存放作者的用户名、昵称、头像、注册时间甚至密码，只需要存它的user_id，就精准、最小冗余的表达数据关系。

当然也有的系统设计为了减少联表查询而在文章表里冗余存放作者昵称和头像，是否使用冗余可以视需求而定，但一定需要用user_id来做数据表的关联。

上面显示的是2个表的数据内容，但回到 DB Schema 中，如何在schema中表达这种关联关系？那就是foreignKey，外键。

文章表opendb-news-articles的 DB Schema 中的user_id字段的描述如下：

示例源码如下，请查看 pre > code 标签中的内容

上面的重点，就在这个foreignKey，它的前半部分是另一张表的表名，中间用.分割，后半部分是另一张表的字段名。

它代表文章表这个user_id字段，在关系上实质指向uni-id-users表的_id字段。也就是文章表的user_id字段里存的值，其实是源自uni-id-users表的_id字段里的值。

注意不要搞反，并不是在uni-id-users表的schema的_id字段里配foreignKey。uni-id-users表的_id字段是原值，不引用自任何地方。而是在其他引用uid的字段来配。

同样，评论表opendb-news-comments 的schema里，

配置foreignKey，除了清晰描述数据关系，它最大的作用是联表查询。

JQL没有像SQL那样提供了join、leftjoin、innerjoin这些语法，只需要配置好数据关系，配好foreignKey，查询时就可以自动联表查询。

在传统关系型数据库中，tree是很难表达的，只有oracle这种商业数据库提供了tree查询。其他关系型数据库需要开发者通过复杂的代码实现tree查询。

在MongoDB中，虽然自身天然支持tree，但实际业务中并不会使用MongoDB的json嵌套方式来描述tree。

比如部门tree，部门可以动态的新增、删除、改名、挪动层级。实际上每个部门，在部门表里的数据仍然是一条独立的行数据记录，并不是一条记录里无限嵌套下去。

如部门表，里面有2条数据，一条数据记录是“总部”，另一条数据记录“一级部门A”

示例源码如下，请查看 pre > code 标签中的内容

除非你的部门就这2个，永远不变。否则就不该使用上面的做法。

示例源码如下，请查看 pre > code 标签中的内容

在"一级部门A"的parent_id中，值为5fe77207974b6900018c6c9c，它其实就是"总部"的_id。

那么在 DB Schema 中如何表达这种关系呢？就要使用parentKey。

部门表opendb-department 的schema中，将字段parent_id的"parentKey"设为"_id"，即指定了数据之间的父子关系，如下：

示例源码如下，请查看 pre > code 标签中的内容

parentKey将数据表不同记录的父子关系描述了出来。一个字段A的属性设置了parentKey并指向另一个字段B，那么这个A的值，就一定等于B的值。

使用parentKey描述了字段父子关系后，就可以通过JQL的getTree方便的做tree查询了。因内容较多，详见

DB Schema提供了一套完善的字段值域描述规则，并且自动进行数据入库校验，不符合规则的数据无法写入数据库。

注意只有要对数据库写入内容时（新增记录或修改记录）才涉及字段值域的校验问题。读与删不涉及。

DB Schema里的字段值域校验系统由4部分组成：

在schema一级节点的required中，可以以数组的方式填入多个字段名称。比如以下示例将name字段设为必填

示例源码如下，请查看 pre > code 标签中的内容

一个字段的required，和字段的其他规则的关系如下：

以下面的代码为例，如果不传name的值可以通过校验；如果传了name则要求name最小长度为2，否则校验失败

示例源码如下，请查看 pre > code 标签中的内容

其中format的url格式补充说明如下：

http:// | https:// | ftp:// 开头, // 后必须包含一个 .(localhost除外)

可以在resume表中增加一个email字段，使用format来约束其格式。

示例源码如下，请查看 pre > code 标签中的内容

例如: 验证手机号 "pattern": "^\\+?[0-9-]{3,20}$"

示例源码如下，请查看 pre > code 标签中的内容

enum，即枚举。一个字段设定了enum后，该字段的合法内容，只能在enum设定的候选数据项中取值。HBuilderX 3.7.13移除校验数据时enum最多只可以枚举500条的限制。

比如给resume表增加一个性别字段，合法值域只能是“0”、“1”、“2”中的一个。

示例源码如下，请查看 pre > code 标签中的内容

字段gender设成这样后，插入或修改的数据如果不是 0 或 1 或 2，就会报错，无法插入或更新数据。

通过schema2code生成前端表单页面时，带有enum的字段会生成 picker 组件。该组件在界面上渲染时会生成“1、2、3”这3个候选的复选框。所以一般不推荐使用简单数组，而是推荐下面的 支持描述的数组。

仍然使用性别字段举例，合法值域只能是“0”、“1”、“2”中的一个。但通过schema2code生成前端表单页面时，该字段会生成uni-data-checkbox组件，该组件在界面上渲染时会生成“未知”、“男”、“女”这3个候选的复选框。

示例源码如下，请查看 pre > code 标签中的内容

这种带描述的方式，让schema可读性提高，同时也让schema2code生成的前端界面可用性更高。

对于候选比较少的情况，schema2code使用需要弹出一次的picker未必合适。如果想在界面中平铺候选，比如 男、女、未知 直接显示在表单中，此时可以在schema的componentForEdit属性中改用uni-data-checkbox组件 来表达性别选择。

一个字段的合法值域，可以是从另一个数据查询而来。也即，在enum中可以配置JQL查询语句。

这种方式需要搭配foreignKey来使用，也就是需要关联另一个表

在opendb中有一个民族表opendb-nation-china ，里面存放了中国的56个民族。

我们要在resume表中加一个民族字段，就应该从这个opendb-nation-china表取值。

在项目根目录uniCloud/database点右键，新建schema，选择opendb-nation-china

这种opendb表的预置数据，需要上传schema到云端，才会添加到数据库中。所以需要对这个opendb-nation-china.schema.json点右键，上传 DB Schema

就可以uniCloud web控制台创建，此时会自动入库数据，但需要对项目根目录uniCloud/database点右键->下载 DB Schema，才可以在本地调试时使用。

设置nation字段的外键"foreignKey": "opendb-nation-china.name"。民族比较简单，这里我们直接取了民族表的汉字名称为关联key，没有取数据库ID。

示例源码如下，请查看 pre > code 标签中的内容

这样客户端如果传上来一个不在opendb-nation-china表里的民族名称，是无法入库的。

通过schema2code生成前端表单页面时，该字段会生成 picker 组件，该组件被点击后，会弹出候选项，这些候选项都是从民族表中查询数据并显示的。

除了普通的二维数据表，enum还支持tree型数据。即enumType为tree。

在opendb中有一个城市表opendb-city-china ，里面存放了中国的各个城市。城市是按 省、市、区 分三级的树形数据。

在resume表中，有一个city字段，其合理的字段规则应该是从opendb-city-china表取值，

设置enumType为"tree"，代表enum里的数据为树形结构，比如下面的例子，代表opendb-city-china表以getTree方式查询。在schema2code时，可自动生成多级级联选择组件，详见

示例源码如下，请查看 pre > code 标签中的内容

是否将字符串两边空格trim掉。仅对string类型字段生效。

trim的优先级，高于字符串的其他验证规则，比如format、pattern、minLength、validateFunction、fileRules。配置trim后，JQL引擎会首先将字符串trim后再交给其他验证系统验证。

配置trim后，schema2code生成的前端页面中的输入框也将自动trim用户的输入内容，然后再提交云端。

以resume表为例，name字段有minLength为2的限制，假使插入name的值为“a ”，由于a后面的空格会先被trim掉，长度变成1，导致这个数据无法被写入数据库。

示例源码如下，请查看 pre > code 标签中的内容

自HBuilderX 3.1.0起，支持schema内配置一级节点fieldRules对字段之间的关系进行约束和校验。当然只校验一个字段也可以。

fieldRules的写法等同JQL的where写法（也可以使用各种数据库运算方法），参考：JQL where

fieldRules内配置如下，数组内可以配置多个rule，每个rule都有rule表达式、错误提示语、运行兼容环境这3部分。

示例源码如下，请查看 pre > code 标签中的内容

rule表达式，是一组js，返回值必须为true或false。返回false则触发提示错误，错误提示显示的是errorMessage的内容。

上述配置中，create_date、end_date为字段名称。schema内也支持写字段操作方法，如add方法。

例：在todo表内可以使用fieldRules限制end_date大于create_date

示例源码如下，请查看 pre > code 标签中的内容

上述示例中，create_date为必填项，只需限制end_date存在时大于create_date即可

当属性配置不满足需求，需要写js函数进行校验时，使用本功能。（当然也可以使用schema.ext.js来替代）

对validateFunction目录右键，还可以上传和下载validateFunction，和uniCloud web控制台进行同步。

示例源码如下，请查看 pre > code 标签中的内容

在HBuilderX中编写好validateFunction后，按Ctrl+u可以快捷上传validateFunction到uniCloud云端。

编写扩展校验函数后，在表结构 schema 中确定要配置的字段，在该字段的validateFunction属性上，配置上面编写的扩展校验函数的名称。

如下例中，当name字段的内容要入库前，就会触发执行 "checkabc" 这个 扩展校验函数 。如果"checkabc"校验没有返回true，则该次数据库操作会失败。

validateFunction 类型为字符串时，云端和客户端同时生效

示例源码如下，请查看 pre > code 标签中的内容

validateFunction 类型为对象时，可配置客户端同不生效，云端仍然生效

示例源码如下，请查看 pre > code 标签中的内容

提示：如果配置了 "client": false 客户端也可以在生成的代码中改为自己的校验函数，此时客户端的校验仍然生效，客户端对应的校验文件目录为 js_sdk/validator/collection， collection为表名，非固定值

扩展校验函数是服务空间级的，一个扩展校验函数可以被这个服务空间下的任意表中的任意字段引用。

扩展校验函数里的代码是可以联网的。一个常见场景是内容的敏感词过滤，可以将内容提交到三方校验服务里，如果校验通过再入库。

不建议在扩展校验函数里编写大量的代码，会影响性能。

扩展校验函数的默认运行环境与普通云函数的环境相同，可以调用云函数里可用的各种API。 * 如果要连接外网，要调用uniCloud.httpclient； * 如果要调用数据库，需使用云函数里操作数据库的方式，即不支持JQL，详见

但是，在schema2code中，扩展校验函数也会被生成到前端页面的校验规则里。

也就是说，如果使用schema2code生成前端页面，那么写扩展校验函数需要多一层注意。

比如调用了uniCloud.httpclient这样在前端并不存在的API时，前端的表单校验会出错。

此时就需要在扩展校验函数中多写一个if判断，避免undefined的问题。

示例源码如下，请查看 pre > code 标签中的内容

schema.ext.js是schema.json的扩展和补充，它可以以编程的方式对数据的增删改查进行监听，然后执行任意操作。所以同样可以用于字段的值域校验。

schema.ext.js与validator function的区别是，validator function是针对某一个字段的控制，返回布尔值。而schema.ext.js是对整个表的自由编程。

schema.ext.js篇幅较长，另见schema.ext.js

数据不符合schema配置的规范时，无法入库，此时会报错。

uniCloud有一些基本错误提示语的格式化，如需自定义错误提示语，就需要使用本功能，根据errorMessage的定义报出错误提示。

errorMessage支持字符串，也支持json object。类型为object时，可定义多个校验提示。

{} 为占位符，可在其中引用已有属性，如title、label等。

示例源码如下，请查看 pre > code 标签中的内容

从示例可以看出，errorMessage支持配一条，也支持根据不同的错误类型配不同的errorMessage。

“数据库中某字段值不能在多条记录中重复”，这个需求一般不是在字段值域校验里实现，而是在数据库索引里配置该字段为唯一索引。详见

可以在web控制台配置索引，db_init.json也可以创建索引。注意如果数据库中多条记录中该字段已经有重复内容，那么设该字段为唯一索引时会报错，需先把重复数据去掉。

DB Schema的数据权限系统，是为JQL设计的，尤其clientDB强依赖这套权限系统。因为客户端是无法信任的，没有缜密的权限系统，会导致客户端任意改动云数据库内容。

在过去，开发者需要在后端写代码来处理权限控制，但实际上有了DB Schema和uni-id后，这种权限控制的后台代码就不用再写了。

只要配好DB Schema的权限，放开让前端写业务即可。配置里声明不能读写的数据，前端就无法读写。

DB Schema的permission规则，分为两部分，一边是对操作数据的指定，一边是对角色的指定，规则中对两者进行关联，匹配则校验通过。

注意：如果登录用户是uni-id的admin角色，即超级管理员，则不受DB Schema的配置限制的，admin角色拥有对所有数据的读写权限。

例如在uniCloud admin等管理端系统，只要使用admin用户登录就可以在前端操作数据库。

在更新云端DB Schema时，如果发现服务空间下没有uni-id公共模块，会自动安装uni-id。如果服务空间已经存在uni-id，则不会再自动安装。此时需要注意及时升级uni-id，避免太老的uni-id有兼容问题。(从HBuilderX 3.5起，改为uni-id-common公共模块)

表级控制，包括增删改查四种权限，分别称为：create、delete、update、read。（注意这里使用的是行业通用的crud命名，与操作数据库的方法add()、remove()、update()、get()在命名上有差异，但表意是相同的）

HBuilderX 3.1.0起还新增了count权限，即是否有权对该表进行统计计数。

所有的操作的默认值均为false。也就是不配置permission代表不能操作数据库（角色为admin用户例外）。

例如一个user表，里面有_id、name、pwd等字段，该表的DB Schema如下，代表前端用户可读（包括游客），但前端非admin用户不可新增、删除、更新数据记录。

示例源码如下，请查看 pre > code 标签中的内容

permission的字段级控制，包括读写两种权限，分别称为：read、write。

也就是对于一个指定的字段，可以控制什么样的角色可以读取该字段内容，什么样的角色可以修改写入字段内容。

以上述的user表为例，假如要限制前端禁止读取age字段，那么按如下配置，在字段age下面再写permission节点，设定read为false。

示例源码如下，请查看 pre > code 标签中的内容

按上述配置，前端查询数据时，如果不包含age字段，仍然可以查询。但如果查询请求包含age字段，该请求会被拒绝，提示无权访问。

子级会继承父级的权限，即需要同时满足父级权限以及本节点权限，方可操作此节点。例如上述schema中如果配置表级read权限为false，在为name设置read权限为true的情况下，name字段仍不可读

如果字段的bsonType配置为password，则clientDB完全不可操作此字段（即使是admin用户也不可以在客户端读写）。

示例源码如下，请查看 pre > code 标签中的内容

DB Schema提供了一个内置变量doc，表示要意图操作的数据记录。并支持用各种表达式来描述指定的记录。

仍然以user表举例，假使该表有个字段叫status表示用户是否被禁用。status是bool值，true代表用户状态正常，false代表被禁用。

然后有个需求，JQL只能查用户状态正常的用户信息，禁用用户信息无法查。那么schema配置如下，表级控制的read节点的值不再是简单的true/false，而是变成一个表达式："doc.status==true"

示例源码如下，请查看 pre > code 标签中的内容

根据这个配置，如JQL查询user表的所有数据，则会报权限校验失败；如JQL查询里在where条件里声明了只查询status字段为true的数据，则查询会放行。

除了上述例子提到的doc变量，事实上DB Schema的权限规则支持很多变量和运算符，可以满足各种配置需求。

我们继续使用user表举例，目前需求如下，前端用户如果登录，那么该用户可以修改自己的name字段。此时需要在schema中配置name字段的permission为"write":"(doc._id == auth.uid)"

示例源码如下，请查看 pre > code 标签中的内容

根据这个配置，如前端应用已经登录，且登录的用户发起修改自己的name的请求，则允许修改。其他修改数据请求则会被拒绝。

要分清 数据权限permission 和 字段值域校验validator 的区别。

在权限规则的变量中只有数据库中的数据doc，并没有前端提交的待入库数据data。所以如果要对待入库的数据data做校验，应该在字段值域validator中校验，而不是在权限permission中校验。

如果想获取和判断目标数据记录doc之外的其他数据，则需要使用get方法，见下一章节。

forceDefaultValue属于数据校验的范畴，在数据写入时生效，但是如果配置forceDefaultValue为{"$env": "uid"}也会进行用户身份的校验，未登录用户不可插入数据。

例如在news表新增一条记录，权限需求是“未登录用户不能创建新闻”，其实不需要在news表的create权限里写auth.uid != null。只需把news表的uid字段的forceDefaultValue设为"$env": "uid"，create权限配置为true即可，未登录用户自然无法创建。当然实际使用时你可能需要更复杂的权限，直接使用true作为权限规则时务必注意

在schema中使用uni-id的permission和role，首先需要在uniCloud admin中创建好权限，然后创建角色并给该角色分配权限，最后创建用户并授权角色。

这样用户登录后，uniCloud会自动分析它的permission和role，在schema里编写的关于permission和role的限制也可以一一对应上，进行有效管理。

admin中创建权限、角色和用户授权，另见文档

权限规则内置了doc变量，但只能用于要操作的数据表的判断，如果要获取其他表的数据做判断就需要get方法了。

权限规则内通过get方法，根据id获取数据库中的数据。get方法接收一个字符串作为参数，字符串形式为database.表名.记录ID

例如有个论坛，要求用户积分大于100分才可以发帖。那么帖子表的create权限应该配成：

示例源码如下，请查看 pre > code 标签中的内容

使用get方法时需要注意get方法的参数必须是唯一确定值，例如schema配置的get权限如下：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

非jql不会走权限校验，jql报了权限校验未通过从以下几点进行检查

schema.json是一个json方式的配置，配置的特点是简单易用，但无法编程。

当出现配置难以满足的需求，比如复杂的数据权限校验规则、复杂的字段值域校验规则，此时应当使用编程的方式来解决。

这就是 scheme.js。每个表都有一个schema.json和一个schema.ext.js（可选）。

在schema.ext.js里可以监听数据的增删改查，可自由做前置校验、前置数据加工或后置加工，可引用扩展库和公共模块。

因篇幅较多，请另见数据库schema.ext.js触发器

再次强调，schema.json和schema.ext.js的生效前提，均是JQL。使用传统MongoDB写法无法执行这些。

DB Schema里有大量的信息，其实有了这些信息，前端将无需自己开发表单维护界面，uniCloud可以自动生成新增、修改、列表、详情的前端页面，以及admin端的列表、新增、修改、删除全套功能。

因内容较长，请另见文档schema2code

**Examples:**

Example 1 (json):
```json
{
	"bsonType": "object", // 固定节点
	"description": "该表的描述",
	"required": [], // 必填字段列表
	"properties": { // 该表的字段清单
		"_id": { // 字段名称，每个表都会带有_id字段
			"description": "ID，系统自动生成"
			// 这里还有很多字段属性可以设置
		},
		"field2": { // 字段2，每个表都会带有_id字段
			"description": ""
			// 这里还有很多字段属性可以设置
		}
	}
}
```

Example 2 (json):
```json
{
	"bsonType": "object", // 固定节点
	"description": "该表的描述",
	"required": [], // 必填字段列表
	"properties": { // 该表的字段清单
		"_id": { // 字段名称，每个表都会带有_id字段
			"description": "ID，系统自动生成"
			// 这里还有很多字段属性可以设置
		},
		"field2": { // 字段2，每个表都会带有_id字段
			"description": ""
			// 这里还有很多字段属性可以设置
		}
	}
}
```

Example 3 (json):
```json
{
	"bsonType": "object", // 固定节点
	"description": "表的描述",
	"required": [], // 必填字段
	"permission": {
		"read": false, // 前端非admin的读取记录权限控制。默认值是false，即可以不写。可以简单的true/false，也可以写表达式
		"create": false, // 前端非admin的新增记录权限控制。默认值是false，即可以不写。可以简单的true/false，也可以写表达式
		"update": false, // 前端非admin的更新记录权限控制。默认值是false，即可以不写。可以简单的true/false，也可以写表达式
		"delete": false, // 前端非admin的删除记录权限控制。默认值是false，即可以不写。可以简单的true/false，也可以写表达式
		"count": false // 前端非admin的求数权限控制。默认值是true，即可以不写。可以简单的true/false，也可以写表达式
	},
	"properties": { // 表的字段清单
		"_id": { // 字段名称，每个表都会带有_id字段
			"description": "ID，系统自动生成"
			// 这里还有很多字段属性可以设置
		}
	},
	"fieldRules":[
		// 字段之间的约束关系。比如字段开始时间小于字段结束时间。也可以只校验一个字段。支持表达式
	]
}
```

Example 4 (json):
```json
{
	"bsonType": "object", // 固定节点
	"description": "表的描述",
	"required": [], // 必填字段
	"permission": {
		"read": false, // 前端非admin的读取记录权限控制。默认值是false，即可以不写。可以简单的true/false，也可以写表达式
		"create": false, // 前端非admin的新增记录权限控制。默认值是false，即可以不写。可以简单的true/false，也可以写表达式
		"update": false, // 前端非admin的更新记录权限控制。默认值是false，即可以不写。可以简单的true/false，也可以写表达式
		"delete": false, // 前端非admin的删除记录权限控制。默认值是false，即可以不写。可以简单的true/false，也可以写表达式
		"count": false // 前端非admin的求数权限控制。默认值是true，即可以不写。可以简单的true/false，也可以写表达式
	},
	"properties": { // 表的字段清单
		"_id": { // 字段名称，每个表都会带有_id字段
			"description": "ID，系统自动生成"
			// 这里还有很多字段属性可以设置
		}
	},
	"fieldRules":[
		// 字段之间的约束关系。比如字段开始时间小于字段结束时间。也可以只校验一个字段。支持表达式
	]
}
```

---

## # uni-pay 2

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-pay/uni-app.html

**Contents:**
- # uni-pay 2
- # 简介
- # uni-pay组成
  - # uni-pay的uni_modules
  - # uni-pay的uni-config-center配置
  - # uni-pay的opendb数据表
- # 示例项目运行教程
- # uni-pay的config-center配置
  - # 完整支付配置示例
  - # 支付回调配置

本文档适用于客户端为 uni-app 且 uni-pay 2.0.0 及以上版本，需 HBuilderX 3.6.5 及以上版本。旧版本文档请访问：uni-pay 1.x 文档

若客户端为 uni-app-x 则请访问：uni-pay-x 文档

支付，重要的变现手段，但开发复杂。在不同端，对接微信支付、支付宝等渠道，前端后端都要写不少代码。

涉及金额可不是小事，生成业务订单、获取收银台、发起支付、支付状态查询、支付异步回调、失败处理、发起退款、退款状态查询、支付统计...众多环节，代码量多，出错率高。

为什么不能有一个开源的、高质量的项目？即可以避免大家重复开发，又可以安心使用，不担心自己从头写产生Bug。

之前uni-pay 1.x版本，仅是一个公共模块，它让开发者无需研究支付宝、微信等支付平台的后端开发、无需为它们编写不同代码，拿来即用，屏蔽差异。

但开发者还是需要自己编写前端页面和云函数，还是有一定的开发难度和工作量的，特别对于新手来说，门槛高、易出错。

uni-pay 2.0 起，补充了前端页面和云对象，让开发者开箱即用。

注意：uni-pay 2 仍内置了uni-pay公共模块，向下兼容uni-pay 1.x，即从uni-pay 1.x可以一键升级到uni-pay 2.x，且不会对你的老项目造成影响。

开发者在项目中引入 uni-pay 后，微信支付、支付宝支付等功能无需自己再开发。由于源码的开放性和层次结构清晰，有二次开发需求也很方便调整。

插件市场地址：https://ext.dcloud.net.cn/plugin?name=uni-pay

代码仓库地址：https://gitcode.com/dcloud/uni-pay.git

注意：线上体验地址用的是阿里云免费版，免费版请求次数有限，如请求失败为正常现象，可直接导入示例项目绑定自己的空间体验。

支付统计（内置于uni-admin的支付统计中）

uni-pay云端一体模板，包含前端页面、云对象、云端公共模块、uni-config-center配置、opendb数据表等内容。以及内置于uni-admin的支付统计报表。

uni-pay的uni_modules 中包含了前端页面、云对象和公共模块，目录结构如下：

示例源码如下，请查看 pre > code 标签中的内容

支付配置不在插件目录中，统一存放在 uniCloud/cloudfunctions/common/uni-config-center/uni-pay/config.js 查看支付配置介绍

支付插件需要创建以下表后才能正常运行，可以右键 database 目录，初始化数据库功能来创建表。

在对接自己的项目之前，建议先跑通示例项目，能跑通示例项目，代表你的配置和证书一定是正确的，然后再将uni-pay集成到你自己的项目中。

开发者在微信和支付宝的支付后台，需要申请开通支付服务，成功后会得到各种凭据，这些凭据要配置在uni-pay的配置中。

这里是微信、支付宝全平台支付配置样例。如果只使用部分支付方式，后续有专门的分渠道章节。

配置文件在 uniCloud/cloudfunctions/common/uni-config-center/uni-pay/config.js

示例源码如下，请查看 pre > code 标签中的内容

如果你对支付配置中各参数如何获取有疑问，请点击获取支付配置帮助

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

当然你也可以全部配置了，这样可以方便自由切换V2和V3

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

格式为 "服务空间ID": "URL化地址"

点击此处进入服务空间列表 ，找到你项目用的服务空间，复制其服务空间ID

点击此处进入服务空间列表 ，找到你项目用的服务空间，点击服务空间名称进入空间详情页，点击左侧菜单【云函数/云对象】- 点击【uni-pay-co】云对象右侧的【详情】按钮

进入详情后，点下面的【复制路径】，复制的内容就是【URL化地址】

上面的配置样例是微信和支付宝全端配置样例。如果只使用一种支付场景，比如微信公众号里的微信支付，可以看下面章节的分渠道支付配置样例。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

对应支付配置的节点是 wxpay.jsapi

示例源码如下，请查看 pre > code 标签中的内容

对应支付配置的节点是 wxpay.mweb

示例源码如下，请查看 pre > code 标签中的内容

对应支付配置的节点是 wxpay.native

示例源码如下，请查看 pre > code 标签中的内容

对应支付配置的节点是 alipay.app

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

对应支付配置的节点是 alipay.native（和PC扫码配置节点一样）

示例源码如下，请查看 pre > code 标签中的内容

对应支付配置的节点是 alipay.native

示例源码如下，请查看 pre > code 标签中的内容

对应支付配置的节点是 appleiap.app

示例源码如下，请查看 pre > code 标签中的内容

配置文件在 uniCloud/cloudfunctions/common/uni-config-center/uni-pay/config.js

对应支付配置的节点是 wxpay-virtual.mp

示例源码如下，请查看 pre > code 标签中的内容

配置文件在 uniCloud/cloudfunctions/common/uni-config-center/uni-pay/config.js

示例源码如下，请查看 pre > code 标签中的内容

配置文件在 uniCloud/cloudfunctions/common/uni-config-center/uni-pay/config.js

对应支付配置的节点是 huawei.app

示例源码如下，请查看 pre > code 标签中的内容

在对接自己的项目之前，建议先跑通示例项目，能跑通示例项目，代表你的配置和证书一定是正确的，然后再将uni-pay集成到你自己的项目中。

示例源码如下，请查看 pre > code 标签中的内容

打开你需要进行支付的页面，一般是业务订单提交之后的页面来展现收银台。

注意：vue3下ref不可以等于组件名，因此这里 ref="pay" 而不能是 ref="uniPay"

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

当用户支付成功后，我们要给用户增加余额或者给业务订单标记支付成功，这些通过异步回调通知来实现的。

提示：异步回调通知写在 uni-pay-co/notify 目录下，在此目录新建2个js文件，分别为 recharge.js、goods.js 文件，同时复制以下代码要你新建的2个js文件里。

示例源码如下，请查看 pre > code 标签中的内容

因为金额 total_fee 是前端传的，因此有被用户篡改的风险，因此需要 判断下total_fee的值是否和你业务订单中的金额一致，如果不一致，直接返回 return false

为什么要你自己创建.js文件，而不是插件默认给你创建好，这是因为后面当插件更新时，你写的代码会被插件更新的代码覆盖（一键合并功能），因此只要插件这里没有文件（而是你自己新建的文件），那么插件更新时，不会覆盖你自己新建的文件内的代码。

最终调用哪个回调逻辑是根据你创建支付订单时，type 参数填的什么，type 如果填 recharge 则支付成功后就会执行 recharge.js 内的代码逻辑。

示例源码如下，请查看 pre > code 标签中的内容

注意：每次修改都需要重新上传云对象uni-pay-co

如果你的业务在uniCloud上，那么可以使用方式一或方式二进行编写自定义回调逻辑。

示例源码如下，请查看 pre > code 标签中的内容

适用场景：业务较为复杂，需写在其他云函数或云对象里的场景。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果你的业务不在uniCloud上，如java或php写的后端服务，uni-pay也可以满足你的支付需求，你只需要使用回调方式三的http接口形式调用你自己系统的回调接口即可。

方式三：使用 await uniCloud.httpclient.request 调用外部http接口

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

通过 let res = await this.$refs.pay.xxx(); 方式调用，详情调用方式参考下方的【前端完整示例代码】

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

uni-pay-co 所有api返回值均满足uniCloud响应体规范

示例源码如下，请查看 pre > code 标签中的内容

uni-pay前端组件和uni-pay-co云对象的方法是一样的。通常情况下，前端直接调用uni-pay组件内的方法即可（组件内会自动调用云对象内的API，无需再手动调用云对象内的API）

支付组件方法形式（收银台弹窗模式）（推荐）

open和createOrder参数是一致的，唯一区别是open会打开收银台，而createOrder不带收银台，直接调用支付。

open如果只有一种支付方式，比如微信小程序内只能用微信支付，则不会弹收银台，而是直接调用支付。

示例源码如下，请查看 pre > code 标签中的内容

与弹窗模式的区别是：跳页面模式是通过 uni.navigateTo 直接跳到收银台页面，而弹窗模式是在原页面弹出收银台。

示例源码如下，请查看 pre > code 标签中的内容

收银台页面源码在 /uni_modules/uni-pay/pages/pay-desk/pay-desk 中

如果你想要自定义收银台样式，建议复制该页面到你的项目pages目录，如/pages/pay-desk/pay-desk，然后在复制的页面上进行修改样式，同时跳转到自定义收银台的代码如下：

示例源码如下，请查看 pre > code 标签中的内容

不带收银台时，provider参数为必传项，代表支付供应商

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

在调用此api前，你应该先创建自己的业务系统订单，并获得订单号 order_no，再把 order_no 当参数传给此api。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

await_notify = true 适合什么场景？

当你下一个页面展示的数据需要依赖支付异步回调内的逻辑执行完成后才可以展示时，需要设置为true。

await_notify = false 适合什么场景？

当你下一个页面展示的数据不需要依赖支付异步回调内的逻辑执行完成后才可以展示时，可以设置为false，设置为false可以加快响应速度。

发起退款默认需要admin权限（基于uni-id用户体系登录），否则会报权限不足或缺少token。查看uni-id介绍

当然，你也可以修改uni-pay-co/config/permission.js这个文件内的权限规则。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

一般情况下，无需调用此方法去主动关闭订单（订单若未支付，则会在一段时间后自动关闭），但你有需要主动关闭订单的场景时，可以使用此api来主动关闭订单。（只有未支付的订单才可以主动关闭）

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

一般情况下，无需调用此api，uni-pay 组件内部已自动调用此api。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

一般用于微信公众号根据网页授权回调返回的code获取用户openid

小程序不需要调用此方法，组件内部已自动静默获取openid

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

IAP 全称：In-App Purchase，是指苹果 App Store 的应用内购买，是苹果为 App 内购买虚拟商品或服务提供的一套交易系统。

适用范围：在 App 内需要付费使用的产品功能或虚拟商品/服务，如游戏道具、电子书、音乐、视频、订阅会员、App的高级功能等需要使用 IAP，而在 App 内购买实体商品（如淘宝购买手机）或者不在 App 内使用的虚拟商品（如充话费）或服务（如滴滴叫车）则不适用于 IAP。

简而言之，苹果规定：适用范围内的虚拟商品或服务，必须使用 IAP 进行购买支付，不允许使用支付宝、微信支付等其它第三方支付方式（包括Apple Pay），也不允许以任何方式（包括跳出App、提示文案等）引导用户通过应用外部渠道购买。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

微信规定上架短剧类目的小程序必须使用微信小程序虚拟支付，不可以使用原先的微信支付

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

微信虚拟支付除了支付API以外，还涉及到查询用户代币余额、扣减用户代币、赠送用户代币等API

但这些API并不适合在前端直接调用，否则会有很大的安全隐患，因此API不在 uni-pay 组件和 uni-pay-co 这个云对象中，而是在 uni-pay 公共模块中，以此方便在任何云函数或云对象内调用

uni-pay基于uni统计2.0新增了支付统计。为您赋能数字化运营。

uni-admin 2.2.0即以上版本已内置支付统计，菜单位置为uni统计 / 支付统计

如果你当前使用的是旧版uni-admin，则需要先更新到新版uni-admin（右键admin项目根目录package.json，从插件市场更新，注意合并时的文件对比，如果不对比直接合并会覆盖你之前写的代码）

同时新建一个空的json文件，复制下面的内容到新建的json文件中，最后去uniCloud控制台的opendb-admin-menus表手动导入json文件

示例源码如下，请查看 pre > code 标签中的内容

在概况栏目中可以直观的看到今日、昨日、前日、本周、本月、本季度、本年度、累计数据。

在今日数据栏目中可以看到更多今日统计数据。

在趋势图栏目中以天维度、月维度、季维度、年维度进行趋势统计。可以直观的看到收入的增长趋势。

可以为您分析指定时间段的支付转化率，同时展示支付转化率趋势图。

可以为您快速筛选高价值用户，高复购率用户。

h5的路由模式必须配置为 history，因为微信公众号登录的回调地址不支持 hash 模式。

同时微信公众号开发调试比较麻烦，麻烦在于网页授权需要添加域名白名单，用localhost或用ip访问本地是无法获取到微信的code的，这样也就无法获取openid，导致无法支付。

当用自定义域名时，还需要在项目根目录添加 vue.config.js 文件，内容如下：

示例源码如下，请查看 pre > code 标签中的内容

微信小程序支付除了配置uni-pay的支付配置外，还需要配置 manifest.json 内的 微信小程序appid，如下图所示。

APP支付除了配置uni-pay的支付配置外，还需要打包时添加支付模块，如下图所示。

同时，还需要打自定义基座（包名需要和开放平台下填写的一致），且你在开放平台下的这个应用必须通过审核才可以。（比如微信开放平台下的APP应用显示通过审核才可以）

示例源码如下，请查看 pre > code 标签中的内容

uni-pay 2 仍内置了uni-pay公共模块，向下兼容uni-pay 1.x，即从uni-pay 1.x可以一键升级到uni-pay 2.x，且不会对你的老项目造成影响。

支付插件需要创建支付相关的表后才能正常运行。查看相关的数据库表

本插件对接的支付渠道是微信和支付宝官方渠道

申请地址 https://pay.weixin.qq.com/index.php/apply/applyment_home/guide_normal

申请指引 https://pay.weixin.qq.com/static/applyment_guide/applyment_index.shtml

申请地址 https://open.alipay.com

申请指引 https://opendocs.alipay.com/common/02asmu

支付账号申请需要企业资质（个体工商户也可以，但不可以是个人资质，需要有营业执照，银行对公账户）。

这是由于云开发的域名没有添加到微信小程序域名白名单导致的，需要去微信小程序后台，添加以下域名到微信小程序域名白名单

示例源码如下，请查看 pre > code 标签中的内容

添加完域名后，一定要重启微信开发者工具，然后去手机微信里删除最近使用的小程序（这一步很关键），最后重新扫二维码进入小程序。

方案二：将云函数的node版本切换成node16（支付宝云默认是node18，而node18不再支持微信支付v2证书pfx的加密算法导致的）

打开微信小程序后台 ，依次点击左侧菜单【流量主】-【支付订单详情页广告】- 关闭广告即可。

**Examples:**

Example 1 (text):
```text
├─uni_modules                                         存放[uni_module](https://uniapp.dcloud.net.cn/plugin/uni_modules.html)规范的插件。
│    ├─其他module
│    └─uni-pay
│        ├─uniCloud
│        │    └─cloudfunctions                        云函数目录
│        │        ├─common                            云端公共模块目录
│        │            └─uni-pay                       uni-pay公共模块
│        │        └─uni-pay-co                        集成调用uni-pay方法的云对象
│        │            ├─common                        公用逻辑
│        │            ├─config                        配置
│        │            │  └─permission.js              调用接口所需的权限配置
│        │            ├─dao                           数据库操作相关API
│        │            ├─lang                          国际化目录
│        │            ├─lib                           基础功能（不建议修改此目录下文件）
│        │            │  ├─alipay.js                  支付宝平台相关API
│        │            │  ├─common.js                  一些通用API
│        │            │  ├─crypto.js                  跨云函数通信加解密API
│        │            │  ├─qrcode.js                  云端生成二维码的插件（来自于npm i qrcode的压缩版）
│        │            │  ├─wxpay.js                   微信支付平台相关API
│        │            ├─middleware                    中间件
│        │            ├─notify                        异步通知逻辑（你自己的异步通知逻辑写在这里）
│        │            ├─service                       云对象方法的服务实现
│        │            └─index.obj.js                  云对象入口文件
│        ├─components                                 组件目录
│        │    └─uni-pay                               uni-pay收银台弹窗组件
│        │        └─uni-pay.vue
│        ├─js_sdk                                     js sdk目录
│        │    └─js_sdk.js
│        ├─pages                                      页面目录
│        │    └─success
│        │        └─success.js                        支付成功结果页
│        ├─static                                     静态资源目录
│        ├─changelog.md                               更新日志
│        ├─package.json                               包管理文件
│        └─readme.md                                  插件自述文件
```

Example 2 (unknown):
```unknown
├─uni_modules                                         存放[uni_module](https://uniapp.dcloud.net.cn/plugin/uni_modules.html)规范的插件。
│    ├─其他module
│    └─uni-pay
│        ├─uniCloud
│        │    └─cloudfunctions                        云函数目录
│        │        ├─common                            云端公共模块目录
│        │            └─uni-pay                       uni-pay公共模块
│        │        └─uni-pay-co                        集成调用uni-pay方法的云对象
│        │            ├─common                        公用逻辑
│        │            ├─config                        配置
│        │            │  └─permission.js              调用接口所需的权限配置
│        │            ├─dao                           数据库操作相关API
│        │            ├─lang                          国际化目录
│        │            ├─lib                           基础功能（不建议修改此目录下文件）
│        │            │  ├─alipay.js                  支付宝平台相关API
│        │            │  ├─common.js                  一些通用API
│        │            │  ├─crypto.js                  跨云函数通信加解密API
│        │            │  ├─qrcode.js                  云端生成二维码的插件（来自于npm i qrcode的压缩版）
│        │            │  ├─wxpay.js                   微信支付平台相关API
│        │            ├─middleware                    中间件
│        │            ├─notify                        异步通知逻辑（你自己的异步通知逻辑写在这里）
│        │            ├─service                       云对象方法的服务实现
│        │            └─index.obj.js                  云对象入口文件
│        ├─components                                 组件目录
│        │    └─uni-pay                               uni-pay收银台弹窗组件
│        │        └─uni-pay.vue
│        ├─js_sdk                                     js sdk目录
│        │    └─js_sdk.js
│        ├─pages                                      页面目录
│        │    └─success
│        │        └─success.js                        支付成功结果页
│        ├─static                                     静态资源目录
│        ├─changelog.md                               更新日志
│        ├─package.json                               包管理文件
│        └─readme.md                                  插件自述文件
```

Example 3 (js):
```js
const fs = require('fs');
const path = require('path')
module.exports = {
	// 统一 - 支付回调地址,格式为 "服务空间ID":"URL化地址"
	"notifyUrl": {
		// 测试环境服务空间-支付回调地址
		"mp-b267e273-19a7-4288-99c7-f6f27f9c5b77": "https://fc-mp-b267e273-19a7-4288-99c7-f6f27f9c5b77.next.bspapp.com/uni-pay-co",
		// 线上环境服务空间-支付回调地址（如果只有一个服务空间，则只需要配置线上环境服务空间即可）
		"mp-499e2a37-0c77-418a-82aa-3e5820ecb057": "https://fc-mp-499e2a37-0c77-418a-82aa-3e5820ecb057.next.bspapp.com/uni-pay-co",
	},
	"notifyKey":"5FB2CD73C7B53918728417C50762E6D45FB2CD73C7B53918728417C50762E6D4", // 跨云函数通信时的加密密钥，建议手动改下，不要使用默认的密钥，长度保持在64位以上即可
	// 微信支付相关
	"wxpay": {
		"enable": true, // 是否启用微信支付
		// 微信 - 小程序支付
		"mp": {
			"appId": "", // 小程序的appid
			"secret": "", // 小程序的secret
			"mchId": "", // 商户id
			"key": "", // v2的api key
			"pfx": fs.readFileSync(__dirname + '/wxpay/apiclient_cert.p12'), // v2需要用到的证书
			"v3Key": "", // v3的api key
			"appCertPath": path.join(__dirname, 'wxpay/apiclient_cert.pem'), // v3需要用到的证书
			"appPrivateKeyPath": path.join(__dirname, 'wxpay/apiclient_key.pem'), // v3需要用到的证书
			"wxpayPublicKeyPath": path.join(__dirname, 'wxpay/pub_key.pem'), // v3需要用到的证书 - 微信支付公钥证书（仅限开启了微信支付公钥的商户，若已开通微信支付平台证书的商户可无视此参数）
			"version": 3, // 启用支付的版本 2代表v2版本 3 代表v3版本
		},
		// 微信 - APP支付
		"app": {
			"appId": "", // app开放平台下的应用的appid
			"secret": "", // app开放平台下的应用的secret
			"mchId": "", // 商户id
			"key": "", // v2的api key
			"pfx": fs.readFileSync(__dirname + '/wxpay/apiclient_cert.p12'), // v2需要用到的证书
			"v3Key": "", // v3的api key
			"appCertPath": path.join(__dirname, 'wxpay/apiclient_cert.pem'), // v3需要用到的证书
			"appPrivateKeyPath": path.join(__dirname, 'wxpay/apiclient_key.pem'), // v3需要用到的证书
			"wxpayPublicKeyPath": path.join(__dirname, 'wxpay/pub_key.pem'), // v3需要用到的证书 - 微信支付公钥证书（仅限开启了微信支付公钥的商户，若已开通微信支付平台证书的商户可无视此参数）
			"version": 3, // 启用支付的版本 2代表v2版本 3 代表v3版本
		},
		// 微信 - 扫码支付
		"native": {
			"appId": "", // 可以是小程序或公众号或app开放平台下的应用的任意一个appid
			"secret": "", // secret
			"mchId": "", // 商户id
			"key": "", // v2的api key
			"pfx": fs.readFileSync(__dirname + '/wxpay/apiclient_cert.p12'), // v2需要用到的证书
			"v3Key": "", // v3的api key
			"appCertPath": path.join(__dirname, 'wxpay/apiclient_cert.pem'), // v3需要用到的证书
			"appPrivateKeyPath": path.join(__dirname, 'wxpay/apiclient_key.pem'), // v3需要用到的证书
			"wxpayPublicKeyPath": path.join(__dirname, 'wxpay/pub_key.pem'), // v3需要用到的证书 - 微信支付公钥证书（仅限开启了微信支付公钥的商户，若已开通微信支付平台证书的商户可无视此参数）
			"version": 3, // 启用支付的版本 2代表v2版本 3 代表v3版本
		},
		// 微信 - 公众号支付
		"jsapi": {
			"appId": "", // 公众号的appid
			"secret": "", // 公众号的secret
			"mchId": "", // 商户id
			"key": "", // v2的api key
			"pfx": fs.readFileSync(__dirname + '/wxpay/apiclient_cert.p12'), // v2需要用到的证书
			"v3Key": "", // v3的api key
			"appCertPath": path.join(__dirname, 'wxpay/apiclient_cert.pem'), // v3需要用到的证书
			"appPrivateKeyPath": path.join(__dirname, 'wxpay/apiclient_key.pem'), // v3需要用到的证书
			"wxpayPublicKeyPath": path.join(__dirname, 'wxpay/pub_key.pem'), // v3需要用到的证书 - 微信支付公钥证书（仅限开启了微信支付公钥的商户，若已开通微信支付平台证书的商户可无视此参数）
			"version": 3, // 启用支付的版本 2代表v2版本 3 代表v3版本
		},
		// 微信 - 手机外部浏览器H5支付
		"mweb": {
			"appId": "", // 可以是小程序或公众号或app开放平台下的应用的任意一个appid
			"secret": "", // secret
			"mchId": "", // 商户id
			"key": "", // v2的api key
			"pfx": fs.readFileSync(__dirname + '/wxpay/apiclient_cert.p12'), // v2需要用到的证书
			"v3Key": "", // v3的api key
			"appCertPath": path.join(__dirname, 'wxpay/apiclient_cert.pem'), // v3需要用到的证书
			"appPrivateKeyPath": path.join(__dirname, 'wxpay/apiclient_key.pem'), // v3需要用到的证书
			"wxpayPublicKeyPath": path.join(__dirname, 'wxpay/pub_key.pem'), // v3需要用到的证书 - 微信支付公钥证书（仅限开启了微信支付公钥的商户，若已开通微信支付平台证书的商户可无视此参数）
			"version": 3, // 启用支付的版本 2代表v2版本 3 代表v3版本
			// 场景信息，必填
			"sceneInfo": {
				"h5_info": {
					"type": "Wap", // 此值固定Wap
					"wap_url": "", // 你的H5首页地址，必须和你发起支付的页面的域名一致。
					"wap_name": "", // 你的H5网站名称
				}
			}
		},
	},
	// 支付宝相关（加签方式选证书模式，加密算法选RSA2）
	"alipay": {
		"enable": true, // 是否启用支付宝支付
		// 支付宝 - 小程序支付配置
		"mp": {
			"appId": "", // 支付宝小程序appid
			"privateKey": "", // 支付宝商户PKCS8格式的私钥
			"appCertPath": path.join(__dirname, 'alipay/appCertPublicKey.crt'), // 支付宝商户公钥路径
			"alipayPublicCertPath": path.join(__dirname, 'alipay/alipayCertPublicKey_RSA2.crt'), // 支付宝公钥路径
			"alipayRootCertPath": path.join(__dirname, 'alipay/alipayRootCert.crt'), // 支付宝根证书路径
		},
		// 支付宝 - APP支付配置
		"app": {
			"appId": "", // 支付宝开放平台下应用的appid
			"privateKey": "", // 支付宝商户PKCS8格式的私钥
			"appCertPath": path.join(__dirname, 'alipay/appCertPublicKey.crt'), // 支付宝商户公钥路径
			"alipayPublicCertPath": path.join(__dirname, 'alipay/alipayCertPublicKey_RSA2.crt'), // 支付宝公钥路径
			"alipayRootCertPath": path.join(__dirname, 'alipay/alipayRootCert.crt'), // 支付宝根证书路径
		},
		// 支付宝 - H5支付配置（包含：网站二维码、手机H5，需申请支付宝当面付接口权限）
		"native": {
			"appId": "", // 支付宝开放平台下应用的appid
			"privateKey": "", // 支付宝商户PKCS8格式的私钥
			"appCertPath": path.join(__dirname, 'alipay/appCertPublicKey.crt'), // 支付宝商户公钥路径
			"alipayPublicCertPath": path.join(__dirname, 'alipay/alipayCertPublicKey_RSA2.crt'), // 支付宝公钥路径
			"alipayRootCertPath": path.join(__dirname, 'alipay/alipayRootCert.crt'), // 支付宝根证书路径
		}
	},
	// ios内购相关
	"appleiap" :{
		// ios内购支付
		"app": {
			"password": "", // App 专用共享密钥，App 专用共享密钥是用于接收此 App 自动续期订阅收据的唯一代码。如果您要将此 App 转让给其他开发者或不想公开主共享密钥，建议使用 App 专用共享密钥。非自动续订场景不需要此参数
			"timeout": 10000, // 请求超时时间，单位：毫秒
			"sandbox": false, // 是否是沙箱环境（本地调试ios走的是沙箱环境，故要设置为true，正式发布后，需要设置为false）
		}
	},
	// 微信虚拟支付
	"wxpay-virtual": {
		// 微信 - 小程序支付
		"mp": {
			"appId": "", // 小程序的appid
			"secret": "",
			"mchId": "", // 商户id
			"offerId": "", // 支付应用ID
			"appKey": "", // 现网AppKey（正式环境）
			"sandboxAppKey": "", // 沙箱AppKey
			"rate": 100, // 代币兑换比例，比如1元兑换100代币，那么这里就是100（需要开通虚拟支付的时候也设置成 1 人民币 = 100 代币）
			"token": "", // 微信小程序通信的token，在开发 - 开发管理 - 消息推送 - Token(令牌)
			"encodingAESKey": "", // 必须43位，微信小程序消息加密密钥，在开发 - 开发管理 - 消息推送 - EncodingAESKey(消息加解密密钥)
			"sandbox": false, // 是否是沙箱环境（注意：沙箱环境异步回调可能有延迟，建议直接正式环境测试）
		}
	},
	// 华为支付
	"huawei": {
		// 华为 - 元服务支付
		"mp": {
			"appId": "", // 应用的appId
			"mchId": "", // 商户号
			"mchAuthId": "", // 商户证书编号
			"mchPrivateKey": "", // 商户私钥内容
			"platformPublicKey": "", // 华为支付公钥
			"clientType": "mp-harmony" // 固定 mp-harmony 请勿修改
		},
		// 华为 - APP支付
		"app": {
			"appId": "", // 应用的appId
			"mchId": "", // 商户号
			"mchAuthId": "", // 商户证书编号
			"mchPrivateKey": "", // 商户私钥内容
			"platformPublicKey": "", // 华为支付公钥
			"clientType": "app-harmony" // 固定 app-harmony 请勿修改
		}
	}
}
```

Example 4 (js):
```js
const fs = require('fs');
const path = require('path')
module.exports = {
	// 统一 - 支付回调地址,格式为 "服务空间ID":"URL化地址"
	"notifyUrl": {
		// 测试环境服务空间-支付回调地址
		"mp-b267e273-19a7-4288-99c7-f6f27f9c5b77": "https://fc-mp-b267e273-19a7-4288-99c7-f6f27f9c5b77.next.bspapp.com/uni-pay-co",
		// 线上环境服务空间-支付回调地址（如果只有一个服务空间，则只需要配置线上环境服务空间即可）
		"mp-499e2a37-0c77-418a-82aa-3e5820ecb057": "https://fc-mp-499e2a37-0c77-418a-82aa-3e5820ecb057.next.bspapp.com/uni-pay-co",
	},
	"notifyKey":"5FB2CD73C7B53918728417C50762E6D45FB2CD73C7B53918728417C50762E6D4", // 跨云函数通信时的加密密钥，建议手动改下，不要使用默认的密钥，长度保持在64位以上即可
	// 微信支付相关
	"wxpay": {
		"enable": true, // 是否启用微信支付
		// 微信 - 小程序支付
		"mp": {
			"appId": "", // 小程序的appid
			"secret": "", // 小程序的secret
			"mchId": "", // 商户id
			"key": "", // v2的api key
			"pfx": fs.readFileSync(__dirname + '/wxpay/apiclient_cert.p12'), // v2需要用到的证书
			"v3Key": "", // v3的api key
			"appCertPath": path.join(__dirname, 'wxpay/apiclient_cert.pem'), // v3需要用到的证书
			"appPrivateKeyPath": path.join(__dirname, 'wxpay/apiclient_key.pem'), // v3需要用到的证书
			"wxpayPublicKeyPath": path.join(__dirname, 'wxpay/pub_key.pem'), // v3需要用到的证书 - 微信支付公钥证书（仅限开启了微信支付公钥的商户，若已开通微信支付平台证书的商户可无视此参数）
			"version": 3, // 启用支付的版本 2代表v2版本 3 代表v3版本
		},
		// 微信 - APP支付
		"app": {
			"appId": "", // app开放平台下的应用的appid
			"secret": "", // app开放平台下的应用的secret
			"mchId": "", // 商户id
			"key": "", // v2的api key
			"pfx": fs.readFileSync(__dirname + '/wxpay/apiclient_cert.p12'), // v2需要用到的证书
			"v3Key": "", // v3的api key
			"appCertPath": path.join(__dirname, 'wxpay/apiclient_cert.pem'), // v3需要用到的证书
			"appPrivateKeyPath": path.join(__dirname, 'wxpay/apiclient_key.pem'), // v3需要用到的证书
			"wxpayPublicKeyPath": path.join(__dirname, 'wxpay/pub_key.pem'), // v3需要用到的证书 - 微信支付公钥证书（仅限开启了微信支付公钥的商户，若已开通微信支付平台证书的商户可无视此参数）
			"version": 3, // 启用支付的版本 2代表v2版本 3 代表v3版本
		},
		// 微信 - 扫码支付
		"native": {
			"appId": "", // 可以是小程序或公众号或app开放平台下的应用的任意一个appid
			"secret": "", // secret
			"mchId": "", // 商户id
			"key": "", // v2的api key
			"pfx": fs.readFileSync(__dirname + '/wxpay/apiclient_cert.p12'), // v2需要用到的证书
			"v3Key": "", // v3的api key
			"appCertPath": path.join(__dirname, 'wxpay/apiclient_cert.pem'), // v3需要用到的证书
			"appPrivateKeyPath": path.join(__dirname, 'wxpay/apiclient_key.pem'), // v3需要用到的证书
			"wxpayPublicKeyPath": path.join(__dirname, 'wxpay/pub_key.pem'), // v3需要用到的证书 - 微信支付公钥证书（仅限开启了微信支付公钥的商户，若已开通微信支付平台证书的商户可无视此参数）
			"version": 3, // 启用支付的版本 2代表v2版本 3 代表v3版本
		},
		// 微信 - 公众号支付
		"jsapi": {
			"appId": "", // 公众号的appid
			"secret": "", // 公众号的secret
			"mchId": "", // 商户id
			"key": "", // v2的api key
			"pfx": fs.readFileSync(__dirname + '/wxpay/apiclient_cert.p12'), // v2需要用到的证书
			"v3Key": "", // v3的api key
			"appCertPath": path.join(__dirname, 'wxpay/apiclient_cert.pem'), // v3需要用到的证书
			"appPrivateKeyPath": path.join(__dirname, 'wxpay/apiclient_key.pem'), // v3需要用到的证书
			"wxpayPublicKeyPath": path.join(__dirname, 'wxpay/pub_key.pem'), // v3需要用到的证书 - 微信支付公钥证书（仅限开启了微信支付公钥的商户，若已开通微信支付平台证书的商户可无视此参数）
			"version": 3, // 启用支付的版本 2代表v2版本 3 代表v3版本
		},
		// 微信 - 手机外部浏览器H5支付
		"mweb": {
			"appId": "", // 可以是小程序或公众号或app开放平台下的应用的任意一个appid
			"secret": "", // secret
			"mchId": "", // 商户id
			"key": "", // v2的api key
			"pfx": fs.readFileSync(__dirname + '/wxpay/apiclient_cert.p12'), // v2需要用到的证书
			"v3Key": "", // v3的api key
			"appCertPath": path.join(__dirname, 'wxpay/apiclient_cert.pem'), // v3需要用到的证书
			"appPrivateKeyPath": path.join(__dirname, 'wxpay/apiclient_key.pem'), // v3需要用到的证书
			"wxpayPublicKeyPath": path.join(__dirname, 'wxpay/pub_key.pem'), // v3需要用到的证书 - 微信支付公钥证书（仅限开启了微信支付公钥的商户，若已开通微信支付平台证书的商户可无视此参数）
			"version": 3, // 启用支付的版本 2代表v2版本 3 代表v3版本
			// 场景信息，必填
			"sceneInfo": {
				"h5_info": {
					"type": "Wap", // 此值固定Wap
					"wap_url": "", // 你的H5首页地址，必须和你发起支付的页面的域名一致。
					"wap_name": "", // 你的H5网站名称
				}
			}
		},
	},
	// 支付宝相关（加签方式选证书模式，加密算法选RSA2）
	"alipay": {
		"enable": true, // 是否启用支付宝支付
		// 支付宝 - 小程序支付配置
		"mp": {
			"appId": "", // 支付宝小程序appid
			"privateKey": "", // 支付宝商户PKCS8格式的私钥
			"appCertPath": path.join(__dirname, 'alipay/appCertPublicKey.crt'), // 支付宝商户公钥路径
			"alipayPublicCertPath": path.join(__dirname, 'alipay/alipayCertPublicKey_RSA2.crt'), // 支付宝公钥路径
			"alipayRootCertPath": path.join(__dirname, 'alipay/alipayRootCert.crt'), // 支付宝根证书路径
		},
		// 支付宝 - APP支付配置
		"app": {
			"appId": "", // 支付宝开放平台下应用的appid
			"privateKey": "", // 支付宝商户PKCS8格式的私钥
			"appCertPath": path.join(__dirname, 'alipay/appCertPublicKey.crt'), // 支付宝商户公钥路径
			"alipayPublicCertPath": path.join(__dirname, 'alipay/alipayCertPublicKey_RSA2.crt'), // 支付宝公钥路径
			"alipayRootCertPath": path.join(__dirname, 'alipay/alipayRootCert.crt'), // 支付宝根证书路径
		},
		// 支付宝 - H5支付配置（包含：网站二维码、手机H5，需申请支付宝当面付接口权限）
		"native": {
			"appId": "", // 支付宝开放平台下应用的appid
			"privateKey": "", // 支付宝商户PKCS8格式的私钥
			"appCertPath": path.join(__dirname, 'alipay/appCertPublicKey.crt'), // 支付宝商户公钥路径
			"alipayPublicCertPath": path.join(__dirname, 'alipay/alipayCertPublicKey_RSA2.crt'), // 支付宝公钥路径
			"alipayRootCertPath": path.join(__dirname, 'alipay/alipayRootCert.crt'), // 支付宝根证书路径
		}
	},
	// ios内购相关
	"appleiap" :{
		// ios内购支付
		"app": {
			"password": "", // App 专用共享密钥，App 专用共享密钥是用于接收此 App 自动续期订阅收据的唯一代码。如果您要将此 App 转让给其他开发者或不想公开主共享密钥，建议使用 App 专用共享密钥。非自动续订场景不需要此参数
			"timeout": 10000, // 请求超时时间，单位：毫秒
			"sandbox": false, // 是否是沙箱环境（本地调试ios走的是沙箱环境，故要设置为true，正式发布后，需要设置为false）
		}
	},
	// 微信虚拟支付
	"wxpay-virtual": {
		// 微信 - 小程序支付
		"mp": {
			"appId": "", // 小程序的appid
			"secret": "",
			"mchId": "", // 商户id
			"offerId": "", // 支付应用ID
			"appKey": "", // 现网AppKey（正式环境）
			"sandboxAppKey": "", // 沙箱AppKey
			"rate": 100, // 代币兑换比例，比如1元兑换100代币，那么这里就是100（需要开通虚拟支付的时候也设置成 1 人民币 = 100 代币）
			"token": "", // 微信小程序通信的token，在开发 - 开发管理 - 消息推送 - Token(令牌)
			"encodingAESKey": "", // 必须43位，微信小程序消息加密密钥，在开发 - 开发管理 - 消息推送 - EncodingAESKey(消息加解密密钥)
			"sandbox": false, // 是否是沙箱环境（注意：沙箱环境异步回调可能有延迟，建议直接正式环境测试）
		}
	},
	// 华为支付
	"huawei": {
		// 华为 - 元服务支付
		"mp": {
			"appId": "", // 应用的appId
			"mchId": "", // 商户号
			"mchAuthId": "", // 商户证书编号
			"mchPrivateKey": "", // 商户私钥内容
			"platformPublicKey": "", // 华为支付公钥
			"clientType": "mp-harmony" // 固定 mp-harmony 请勿修改
		},
		// 华为 - APP支付
		"app": {
			"appId": "", // 应用的appId
			"mchId": "", // 商户号
			"mchAuthId": "", // 商户证书编号
			"mchPrivateKey": "", // 商户私钥内容
			"platformPublicKey": "", // 华为支付公钥
			"clientType": "app-harmony" // 固定 app-harmony 请勿修改
		}
	}
}
```

---

## # 开发指南

**URL:** https://doc.dcloud.net.cn/uniCloud/ext-mongodb/dev.html

**Contents:**
- # 开发指南
- # 在项目中启用扩展数据库
  - # 查看手动升级HBuilderX教程
  - # 设置云函数Nodejs版本教程
  - # 云函数/云对象操作步骤
  - # 验证扩展数据库是否已生效
- # API
  - # 切换数据库实例
  - # 切换数据库
  - # 切换数据库实例和库

扩展数据库作为uniCloud的一个扩展库，使用时需要在云函数或者云数据库中启用。

手动升级 HBuilderX 可享受最新开发版功能，具体操作如下：

云函数设置的Node.js版本需要 ≥ Nodejs16，推荐使用Nodejs18

打开云函数根目录的 package.json 文件，添加以下配置

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

在云函数或云对象中使用扩展数据库，需要进行如下操作：

注意：所有需要使用扩展数据库的云函数/云对象都要重复上面的 1-3 步骤

右键 database 目录，初始化云数据库，如果有如下弹窗出现，且扩展数据库的id和库名正确，代表已生效

扩展数据库已包含内置数据库 拥有的所有API，并且还拥有以下特殊API

注意：需要先在扩展数据库控制台授权空间后，此空间才能使用

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

uniCloud.databaseForNative(options: Options): Promise<Db>

Db 实例是 MongoDB 的数据库对象，提供了对数据库的操作方法。 详细的 API 参考 MongoDB Db Class

示例源码如下，请查看 pre > code 标签中的内容

在首次向不存在的集合中插入数据时，MongoDB 会隐式创建集合。如果要显式创建集合，可以使用 createCollection 方法。

db.createCollection(name: string, options?: CreateCollectionOptions): Promise<Collection>

CreateCollectionOptions

示例源码如下，请查看 pre > code 标签中的内容

db.listCollections(filter?: Document, options?: ListCollectionsOptions): ListCollectionsCursor

ListCollectionsOptions

ListCollectionsCursor

ListCollectionsCursor 是一个游标对象，用于遍历集合列表。它提供了多种方法来处理查询结果，例如 toArray()、forEach() 等。

其他方法和属性可以参考 ListCollectionsCursor

示例源码如下，请查看 pre > code 标签中的内容

collection.createIndex(indexSpec: IndexSpecification, options?: CreateIndexesOptions): Promise<string>

IndexSpecification 是一个对象，定义了索引的字段和排序方式。它的键是要索引的字段名，值是排序方式（1 表示升序，-1 表示降序，2dsphere 表示地理空间索引，2d 表示二维索引等）。

示例源码如下，请查看 pre > code 标签中的内容

collection.listIndexes(options?: ListIndexesOptions): ListIndexesCursor

示例源码如下，请查看 pre > code 标签中的内容

API collection.dropIndex(indexName: string, options?: CommandOperationOptions): Promise<Document>

CommandOperationOptions

示例源码如下，请查看 pre > code 标签中的内容

collection.dropIndexes(options?: CommandOperationOptions): Promise<boolean>

CommandOperationOptions

示例源码如下，请查看 pre > code 标签中的内容

进入uniCloud控制台 ，进入扩展数据库首页

选择对应的数据库，进入详情后，再点击左侧菜单-空间授权管理

进入扩展数据库详情页，点击左侧菜单-性能监控

进入扩展数据库详情页，点击左侧菜单-慢日志查询

注意：扩展数据库没有慢日志限流，此处显示慢日志是为了方便你优化数据库代码，提升系统响应速度

进入扩展数据库详情页，点击左侧菜单-参数设置

进入扩展数据库详情页，点击左侧菜单-IP白名单设置

进入扩展数据库详情页，点击左侧菜单-成员管理，如下图所示

目前各家云中，只有阿里云的数据库API会多返回一个 affectedDocs 字段，比如执行下面的语句

示例源码如下，请查看 pre > code 标签中的内容

该语句执行完后，result 的值在阿里云空间分别为

示例源码如下，请查看 pre > code 标签中的内容

而在其他云空间 result 值为（包括扩展数据库）

示例源码如下，请查看 pre > code 标签中的内容

故建议不要在阿里云空间使用 affectedDocs 字段，这样代码才具备通用性，如果你在项目中使用了 affectedDocs 字段，则需要等价替换为 deleted、updated、data.length

不需要修改，只需要关联扩展数据库的扩展库，并重新上传云函数和JQL的JS扩展即可，详情见在项目中启用扩展数据库

特别注意： 只有阿里云、腾讯云空间的内置数据库可按下方步骤导出导入数据，如果是支付宝云空间，请进入扩展数据库技术交流群 协助迁移数据

进入内置数据库控制台，选择表，点导出，然后使用扩展数据库的数据库可视化管理工具，将导出的json文件导入即可，具体操作如下：

打开 MongoDB Compass 数据库可视化管理工具，选择对应的库，再选择对应的表，没有表就新建表，关于 MongoDB Compass 的操作帮助请点击查看

选择对应的表后，再按下图所示导入第1步导出的JSON文件即可。

**Examples:**

Example 1 (js):
```js
"cloudfunction-config": {
  ...你的其他配置
  "runtime": "Nodejs18",
}
```

Example 2 (js):
```js
"cloudfunction-config": {
  ...你的其他配置
  "runtime": "Nodejs18",
}
```

Example 3 (js):
```js
"cloudfunction-config": {
  ...你的其他配置
  "runtime": "Nodejs16",
}
```

Example 4 (js):
```js
"cloudfunction-config": {
  ...你的其他配置
  "runtime": "Nodejs16",
}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/cloud-obj.html

**Contents:**
- # 云对象
- # 背景和优势
- # 快速上手
  - # 创建云对象
  - # 客户端调用
- # 云对象的API
  - # 获取客户端信息
  - # 获取云端信息
  - # 获取客户端token
  - # 获取当前调用的方法名

20年前，restful接口开发开始流行，服务器编写接口，客户端调用接口，传输json。

云对象，服务器编写API，客户端调用API，不再开发传输json的接口。思路更清晰、代码更精简。

比如服务端编写一个云对象todo，该对象有add、get、remove、update等方法。客户端的js则可以直接import这个todo云对象，直接调用add等方法。

HBuilderX中在uniCloud/cloudfunctions目录新建云函数，选择类型为云对象，起名为todo。打开云对象入口index.obj.js，添加一个add方法。

示例源码如下，请查看 pre > code 标签中的内容

然后在客户端的js中，import这个todo对象，调用它的add方法

示例源码如下，请查看 pre > code 标签中的内容

可以看到云对象的代码非常清晰，代码行数也只有33行。

而同样的逻辑，使用传统的接口方式则需要更多代码，见下：

示例源码如下，请查看 pre > code 标签中的内容

以上传统开发需要68行代码，对比云对象的33行代码，不但工作量大，而且逻辑也不如云对象清晰。

_注：以上例子仅用于方便初学者理解。实际开发中对于简单的数据库操作，使用clientDB在前端直接操作数据库是更简单、代码更少的方案，都不需要写云端代码。

云对象，其实是对云函数的封装。和创建云函数一样，在uniCloud/cloudfunctions目录右键新建云函数，选择云对象类型，输入云对象名称创建云对象，此处以云对象todo为例，创建的云对象包含一个index.obj.js。

示例源码如下，请查看 pre > code 标签中的内容

默认云对象模板是不包含任何方法的，我们为此对象添加一个add方法作为示例。

示例源码如下，请查看 pre > code 标签中的内容

至此云对象todo已经有了一个可以访问的方法了。接下来看如何使用客户端调用此云对象内的方法

客户端通过uniCloud.importObject方法获取云对象的实例，并可以通过此实例调用云对象内的方法。用法如下

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

实际业务中需要考虑错误捕获，调用方式有两种：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

云对象作为云函数的一种，可以调用所有node的API和uniCloud的API。

uniCloud有众多API，另见：uniCloud的API清单

除上述API之外，云对象的this对象还有一批专用方法来获取当前请求的上下文信息。

与云函数入参时的context不同，云对象没有context。它通过this对象挂载的几个内置方法来获取上下文信息。请注意开发者避免在this上挂载同名方法。

HBuilderX 3.4.9起此接口可获取所有客户端getSystemInfo返回的客户端信息，完整字段列表参考：getSystemInfo

示例源码如下，请查看 pre > code 标签中的内容

getClientInfo返回的信息，是在客户端的uni.getSystemInfo 的基础之上，增加了一些额外的信息。

除了getSystemInfo返回字段外，还包含以下信息

getClientInfo().source，返回云函数调用来源，它的值域为：

示例源码如下，请查看 pre > code 标签中的内容

云对象自动管理uni-id的token。开发者无需手动管理。如果不了解uni-id，请参考

示例源码如下，请查看 pre > code 标签中的内容

获取的token是一个加密的字符串，如需解开token，拿到用户的uid、role、permission，则需要导入 uni-id-common 公共模块调用 checkToken 方法。详见

本方法主要用于在_before等拦截器方法里，判断客户端上传的信息进行处理，比如发现客户端调用的是a方法时，执行一段特殊逻辑。详见下文的预处理。

示例源码如下，请查看 pre > code 标签中的内容

在云对象的普通方法里，参数可以直接获取。本方法主要用于在__before等拦截器方法里，判断客户端上传的信息进行处理。详见下文的预处理。

示例源码如下，请查看 pre > code 标签中的内容

this.getUniCloudRequestId()

示例源码如下，请查看 pre > code 标签中的内容

仅可在云对象url化时使用，如何使用云对象的url化请参考：云对象url化

示例源码如下，请查看 pre > code 标签中的内容

httpInfo为集成请求格式的对象，结构如下

示例源码如下，请查看 pre > code 标签中的内容

使用GET请求https://${云对象Url化域名}/${触发路径}/${云对象方法名}?a=1&b=2，云对象接收到的event为

示例源码如下，请查看 pre > code 标签中的内容

使用POST请求https://${云对象Url化域名}/${触发路径}/${云对象方法名}，云对象接收到的event.body为请求发送的数据，uni.request默认content-type为application/json

示例源码如下，请查看 pre > code 标签中的内容

注意：所有_开头的方法都是私有方法，客户端不可访问。也就是客户端调用云对象时不能调用_开头的方法。

目前有3个内置特殊方法：_before、_after、_timing

云对象内可以创建一个特殊的方法_before，用来在调用常规方法之前进行预处理，一般用于拦截器、统一的身份验证、参数校验等。

以下示例的逻辑是，当客户端调用todo云对象的add方法时，会先执行_before方法中的逻辑，判断为add方法时校验了客户端token，校验失败则直接报错返回客户端，校验通过继续执行add方法。

示例源码如下，请查看 pre > code 标签中的内容

与预处理_before对应的是后处理_after。云对象内可以创建一个特殊的方法_after用来再加工处理本次调用方法的返回结果或者抛出的错误

示例源码如下，请查看 pre > code 标签中的内容

在 uniCloud web控制台可以配置定时任务。给一个云对象配置后，将定时执行该云对象的内置方法 _timing

云对象返回给客户端的数据，包括正常数据和错误对象。

理论上，开发者可以使用任意方式返回正确状态下的数据格式，返回字符串、json对象都可以。

但在错误处理时，推荐使用uniCloud响应体规范，以方便客户端统一拦截错误。

在云对象内部报错时，比如方法名错误等非开发者代码返回的错误，会自动使用uniCloud响应体规范抛出错误对象。

开发者代码在主动报错时，比如参数校验错误，由于不能直接写入错误对象（e），则需要按照uniCloud响应体规范在返回的json对象中加入errCode和errMsg。

uni-app框架在拿到云对象的响应结果后，会识别其中是否包含errCode和errMsg，然后自动创建报错对象（e），策略如下：

也就是说，开发者的前端代码调用云对象时，需要try catch或者then catch。不报错时，在try里或then()的res里直接返回结果，报错时在catch (e) {}里拿到错误对象e。

不管是系统错误（如网络问题、云函数超时问题），还是开发者业务上的反馈错误，都如此，都是在 catch 中捕获错误。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

客户端通过uniCloud.importObject方法获取云对象的实例。用法如下

示例源码如下，请查看 pre > code 标签中的内容

云函数或云对象内也可以调用同一服务空间内的云对象，用法和客户端调用云对象一致

示例源码如下，请查看 pre > code 标签中的内容

当需要外部系统访问云对象时，可以把云对象封装成一个HTTP的URL。详细用法参考：云对象使用url化

云端或者客户端均有uniCloud.init方法可以获取其他服务空间的uniCloud实例，使用此实例的importObject可以调用其他服务空间的云对象，参考

客户端无论腾讯、阿里或支付宝均支持。云端uniCloud.init方法仅腾讯、支付宝云支持，且仅能获取同账号下的腾讯、支付宝云服务空间的uniCloud实例。

示例源码如下，请查看 pre > code 标签中的内容

一个云对象导出的不同方法之间不能互相调用。比如下面示例中 tryAddTodo 方法内部无法调用 addTodo 方法。

只能将多个方法共享的逻辑放到云对象导出的对象外部来供云对象的方法调用。例如下面抽离公共函数 pureAddTodo ：

示例源码如下，请查看 pre > code 标签中的内容

由于传输层还有上下文环境信息，所以开发者给云对象发送参数时需注意控制参数体积

新增于 HBuilderX 3.4.6，本次调整属于非兼容更新。

背景：每次写客户端联网的代码时，开发者都免不了重复写一堆代码：先调用loading等待框，联网结束后再关闭loading，如果服务器异常则弹出提示。

从HBuilderX 3.4.6起，调用云对象的方法时，默认会自动显示交互/提示界面。

如果默认显示的UI不符合你的需求，你可以通过配置自定义一些交互内容，也可以直接关闭自动显示的交互界面。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

HBuilderX中所有js方法都支持jsdoc+的语法提示系统。

在方法的开头通过/**输入特定格式的注释，在调用这个云对象的方法时就可以看到参数提示。

示例源码如下，请查看 pre > code 标签中的内容

DCloud官方开发了 uni-id-co，这是一个较为复杂的云对象，用于搭配 uni-id-pages 实现云端一体的用户注册登录等功能。该代码开源，可以参考。

uniCloud的服务器和客户端交互，有云函数、云对象、clientDB三种方式。

从云对象发布后，不再推荐使用传统云函数了。

如果是以数据库操作为主，则推荐使用clientDB，开发效率是最高的。

如果服务器端不操作数据库外，或者还有复杂的、不宜公开在前端的逻辑，此时推荐使用云对象。

**Examples:**

Example 1 (js):
```js
// 云对象名：todo
module.exports = {
 add(title, content) {
  title = title.trim()
  content = content.trim()
  if(!title || !content) {
   return {
    errCode: 'INVALID_TODO',
    errMsg: 'TODO标题或内容不可为空'
   }
  }
  // ...其他逻辑
  return {
   errCode: 0,
   errMsg: '创建成功'
  }
 }
}
```

Example 2 (js):
```js
// 云对象名：todo
module.exports = {
 add(title, content) {
  title = title.trim()
  content = content.trim()
  if(!title || !content) {
   return {
    errCode: 'INVALID_TODO',
    errMsg: 'TODO标题或内容不可为空'
   }
  }
  // ...其他逻辑
  return {
   errCode: 0,
   errMsg: '创建成功'
  }
 }
}
```

Example 3 (js):
```js
const todo = uniCloud.importObject('todo') //第一步导入云对象
async function addTodo () {
 try {
  const res = await todo.add('title demo', 'content demo') //导入云对象后就可以直接调用该对象的方法了，注意使用异步await
  uni.showToast({
   title: '创建成功'
  })
 } catch (e) {
  // 符合uniCloud响应体规范 https://uniapp.dcloud.net.cn/uniCloud/cf-functions?id=resformat，自动抛出此错误
  uni.showModal({
   title: '创建失败',
   content: e.errMsg,
   showCancel: false
  })
 }
}
```

Example 4 (js):
```js
const todo = uniCloud.importObject('todo') //第一步导入云对象
async function addTodo () {
 try {
  const res = await todo.add('title demo', 'content demo') //导入云对象后就可以直接调用该对象的方法了，注意使用异步await
  uni.showToast({
   title: '创建成功'
  })
 } catch (e) {
  // 符合uniCloud响应体规范 https://uniapp.dcloud.net.cn/uniCloud/cf-functions?id=resformat，自动抛出此错误
  uni.showModal({
   title: '创建失败',
   content: e.errMsg,
   showCancel: false
  })
 }
}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-id/cloud-object.html

**Contents:**
- # 云对象（uni-id-co）
  - # 目录说明
  - # 公共响应参数
  - # 适配URL化
  - # API列表
  - # 注册登录和登出
    - # 注册超级管理员
    - # 用户名密码注册用户
    - # 邮箱验证码注册用户
    - # 密码登录

uni-id-co是uni-id-pages的核心云对象，包含了诸多用户相关的接口。作为uni-id体系的一部分，uni-id-co也使用uni-id的配置文件（cloudfunctions/common/uni-config-center/uni-id/config.json）。目前此云对象依赖了一些客户端信息，不支持被其他云函数/云对象调用。已支持url化调用，参考：uni-id-co url化

前端调用云对象uni-id-co内的方法前应先获取云对象的引用，代码如下

示例源码如下，请查看 pre > code 标签中的内容

如调用uni-id-co方法时出现找不到lodash.merge模块的错误，请手动在uni-id-co云对象目录执行npm install。如果是运行客户端的话uniCloud插件会自动给uni-id-co安装缺失的依赖。

示例源码如下，请查看 pre > code 标签中的内容

uni-id-co所有api返回值均满足uniCloud响应体规范

示例源码如下，请查看 pre > code 标签中的内容

自uni-id-pages@1.0.29版本起支持URL化 什么是URL化

示例源码如下，请查看 pre > code 标签中的内容

如果是在 uni-app 之外的应用中调用 URL 化接口，请确保clientInfo中存在以下字段:

假设已在uniCloud 控制台已设置URL化域名PATH，以PATH为/http/uni-id-co为例，演示登录示例：

示例源码如下，请查看 pre > code 标签中的内容

请不要添加 Query 参数，URL化后将忽略 Query 参数

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

接口名：registerUserByEmail

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

两小时内登录失败3次的用户必填图形验证码，如果客户端没有使用uni-id-pages，可以参考uni-id-pages验证码登录页面的相关逻辑。

接口名：loginByWeixinMobile

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

uni-id-pages 1.0.7及之前的版本会将微信的openid存为如下格式

示例源码如下，请查看 pre > code 标签中的内容

可以看到如果存在多个微信小程序应用连接一个uniCloud后台且关联同一个账号，此时只能存储一个小程序的openid。

在uni-id-pages 1.0.8版本对此进行了调整修正，多个DCloud Appid可以对应不同的微信openid。以Appid__UNI_123456为例，openid会在数据库内存储为以下形式：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

uni-id-pages 1.0.7及之前的版本会将QQ的openid以以下形式存储

示例源码如下，请查看 pre > code 标签中的内容

可以看到如果存在多个QQ小程序关联同一个账号，这时候只能存储一个小程序的openid，在uni-id-pages 1.0.8版本对此进行了调整以Appid__UNI_123456为例，openid会在数据库内存储为以下形式

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

此登录同时允许华为账号登录及华为授权手机号登录

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

调用此接口后用户status将会设置为注销状态，需要注意的是目前token不会自动失效，后续会引入redis解决此问题。如果不需要此功能建议手动修改代码。

示例源码如下，请查看 pre > code 标签中的内容

接口名：getSupportedLoginType

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

接口名：bindMobileByUniverify

示例源码如下，请查看 pre > code 标签中的内容

微信小程序对获取手机号的接口进行了安全升级，自 uni-id-co@1.0.25 以上版本开始，支持getPhoneNumber事件回调的动态口令code，同时为了向下兼容保留encryptedData 与 iv参数，建议开发者升级，以增强小程序安全性。

微信小程序的规则是客户端应先使用checkSession接口检测上次获取的sessionKey是否仍有效。

如果有效则直接使用上次存储的sessionKey即可，如果无效应重新调用login接口再次刷新sessionKey。

微信小程序登录、绑定小程序微信账号时会自动更新用户的sessionKey。

接口名：bindMobileByMpWeixin

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如账号只有一个第三方登录方式时，需绑定手机号后在解绑。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

接口名：unbindAlipay 接口形式

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

接口名：unbindHuawei 接口形式

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

在uni-id-pages中默认启用敏感数据加解密，如果开发者没有使用uni-id提供的敏感信息加密功能，请将decryptData参数改为false，返回原始信息

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如未使用uni-push 2.0无需关注此接口。此接口用于更新uni-id-device表的unipush_clientid字段，用于按客户端、用户等维度推送消息

示例源码如下，请查看 pre > code 标签中的内容

此接口用于微信小程序端安全网络的握手，安全网络相关文档请参考：安全网络

一般无需通过uniCloud.importObject方式调用，在客户端调用uniCloud.initSecureNetworkByWeixin()时会通过此接口获取会话相关信息。

此接口会将会话信息存储在opendb-open-data表内，如果在initSecureNetworkByWeixin方法内传递了callLoginByWeixin: true会在存储会话信息的同时执行一次uni-id-co的loginByWeixin方法

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

接口名：authorizeAppLogin

示例源码如下，请查看 pre > code 标签中的内容

接口名：removeAuthorizedApp

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

适合自己有用户系统，同时需要使用依赖UniId的业务，将自身系统的用户账号导入uniId，为其创建一个对应uniId的账号，使得该账号可以使用依赖uniId的系统及功能。 由于此方案的接口不需要密码验证，开发者务必要保证接口只能在服务端调用，同时要求在请求时计算签名来保证安全。

联登相关接口只支持HTTP方式调用，调用时需要携带鉴权签名值，查看URL化请求鉴权签名计算

外部用户注册，注册成功后，uni-id 返回 uid 与 用户 token ，请务必在自身系统中维护好 uid 与 token。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

外部用户修改账号信息，如用户在自身系统内修改了用户信息后，通过此接口同步修改uni-id中用户信息。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

实人认证相关功能建议或问题，可以加入uni-im交流群进行讨论，点此加入

基于实人认证服务实现，实现用户刷脸核验真实身份，完成实名认证。 uni-id-pages已内置实人认证前端页面与云端云对象，了解如在uni-id-pages中使用。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

uni-id-co将validator实例挂载在云对象的this上，在uni-id-co/index.obj.js获取validator实例后可以使用validator实例的mixin方法覆盖或者新增校验规则。

接口形式：validator.mixin(String type, Function handler)。其中type为规则类型（字符串），handler为校验函数

示例源码如下，请查看 pre > code 标签中的内容

服务端uni-id的密钥信息统一在uni-config-center中配置，路径：uni_modules/uni-config-center/uniCloud/cloudfunctions/common/uni-config-center/uni-id/config.json 以下简称：uni-id配置文件，完整的配置信息详情查看

一键登录是运营商提供的、比短信验证码更方便、更安全、更便宜的方案。详见 。

uni-id-pages已全面支持：app、小程序、web（uni-id-pages 版本号1.0.8起），三端的微信登录。

这里的网站应用和公众帐号都是给web应用，接入微信登录功能。但有如下区别：

如果你的应用有多端，实现同一个用户在公众号、小程序、APP、官方网站等不同场景里的身份统一识别、信息同步和行为跟踪 （详情参考：“UnionID关联”功能介绍及运营建议 ） 就需要将小程序、公众帐号绑定到同一个微信开放平台账号下。

示例代码已经在uni-id-pages插件中提供。

手机微信扫码登录 微信开放平台 -> 管理中心 -> 网站应用 -> 选择对应的应用名称，点击查看 -> 开发信息，点击修改 -> 填写授权回调域

基于微信公众号auth登录 登录微信公众号 -> 设置与开发 -> 公众号设置 -> 设置网页授权域名

回调域名，必须接入外网已经备案的URL地址，不然本地没法进行调试，你可以做内网穿透，映射生成一个外网URL地址来进行回调测试。但是那样比较麻烦，这里我们介绍一种基于HBuilderX本地启动一个Web Server进行调试的方法。

注意：mac系统中，非root用户是无法使用小于1024的常用端口的。解决方案打开终端，cd 到 HBuilderX安装目录(默认是Applications目录，执行cd /Applications)，然后执行 sudo ./HBuilderX.app/Contents/MacOS/HBuilderX 输入开机密码，再按回车，此时会以root用户权限重新打开HBuilderX；

如果没有启动80端口而是81等，说明你的端口被占用了。你有两个办法1.关闭可疑程序，或直接重启电脑 2.命令行关闭占用的端口详情查看

为了方便开发调试，uni-id-pages未配置短信登录时，自动启动测试模式；直接使用：123456作为短信验证码即可。

在HBuilderX 3.5之前，DCloud提供了一个公共模块uni-id （注意别和uni-id-common混淆）和一个示例性云函数uni-id-cf（集成在uni-starter和uni-admin中）。

老的公共模块uni-id 是一个大而全的账户管理公共模块，体积太大，不适合被其他云函数引用。比如某个业务云函数需要校验用户token，引用的uni-id公共模块还包含了忘记密码的代码，很浪费资源。

从HBuilder 3.5起，uni-id 和uni-id-cf都将被淘汰，不再更新。老的公共模块uni-id 被拆开，变成了uni-id-common公共模块和uni-id-co云对象。

uni-id-common很精简，只包括token和权限，适合被所有云函数引用。

uni-id-co则是一个更加比uni-id-cf更完善和规范的用户管理的云对象。

然后DCloud推出了uni-id-pages。

目前uni-starter和uni-admin仍然使用老版uni-id 和uni-id-cf，官方正在升级中，将其中的用户管理升级为uni-id-pages。

此次升级做了大幅改动，多数接口自公共模块中移除，改为由uni-id-co实现。仅创建token、刷新token、校验token接口保留在uni-id公共模块内。除接口调整外，uni-id体系（包含uni-id公共模块、uni-id-co）还有以下调整：

uni-id升级为uni-id-co + uni-id-common需要对个别字段进行重命名，直接运行下面的云函数即可重命名改动的字段。另外还需要修改一下索引，删除旧字段的索引，增加新字段的索引。建议在凌晨或其他低峰段操作，避免数据库操作耗时过久影响线上用户，如果有停服逻辑也可对系统短暂停服再操作。（在实际数据测试中，50000条用户记录重命名字段耗时约5秒钟）

示例源码如下，请查看 pre > code 标签中的内容

uni-id-co@1.1.10及以上版本支持使用uni-cloud-s2s进行请求签名验证，uni-cloud-s2s使用方式详见

uni-id-co请求鉴权签名与uni-cloud-s2s不能同时存在，如果存在uni-cloud-s2s，则会优先使用uni-cloud-s2s进行请求签名验证

uni-id-co 在URL化请求时，会对以下 API 进行调用鉴权验证， 在调用 API 时，开发者需要使用请求鉴权密钥（详见配置文件）requestAuthSecret按照 uni-id 的约定方式对请求中的关键数据进行签名值计算， 并将签名值添加到Header请求头的 uni-id-signature 参数中传给 uni-id 进行签名验证，uni-id 会对接收到数据进行签名值计算， 并与接收到的请求签名值进行比对，如果签名值不一致，则视为无效签名，将拒绝本次请求。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (js):
```js
const uniIdCo = uniCloud.importObject('uni-id-co')
```

Example 2 (js):
```js
const uniIdCo = uniCloud.importObject('uni-id-co')
```

Example 3 (text):
```text
├─common 					// 公用逻辑
├─config 					// 配置
│  └─permission.js 			// 调用接口所需的权限配置
├─lang 						// 国际化目录
├─lib 						// 基础功能，不建议修改此目录下文件
│  ├─third-party			// 三方平台接口
│  └─utils					// 基础功能
├─middleware				// 中间件
└─module					// 分模块存放的云对象方法
```

Example 4 (text):
```text
├─common 					// 公用逻辑
├─config 					// 配置
│  └─permission.js 			// 调用接口所需的权限配置
├─lang 						// 国际化目录
├─lib 						// 基础功能，不建议修改此目录下文件
│  ├─third-party			// 三方平台接口
│  └─utils					// 基础功能
├─middleware				// 中间件
└─module					// 分模块存放的云对象方法
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/cf-database

**Contents:**
- # 获取集合的引用
  - # 集合 Collection
  - # 记录 Record / Document
  - # 查询筛选指令 Query Command
  - # 字段更新指令 Update Command
- # 新增文档
- # 查询文档
  - # 添加查询条件
  - # 获取查询数量
  - # 设置记录数量

云函数中支持对云数据库的全部功能的操作。本章节主要讲解如何在云函数内通过传统api操作数据库，如需在云函数内使用JQL语法操作数据库，请参考：云函数内使用JQL语法

示例源码如下，请查看 pre > code 标签中的内容

通过 db.collection(name) 可以获取指定集合的引用，在集合上可以进行以下操作

查询及更新指令用于在 where 中指定字段需满足的条件，指令可通过 db.command 对象取得。

通过 db.collection(collectionName).doc(docId) 可以获取指定集合上指定 _id 的记录的引用，在记录上可以进行以下操作

doc(docId)方法的参数只能是字符串，即数据库默认的_id字段。

如需要匹配多个_id的记录，应使用where方法。可以在where方法里用in指令匹配一个包含_id的数组。

新增文档时数据库会自动生成_id字段，也可以自行将_id设置为其他值

如果你熟悉SQL，可查询mongodb与sql语句对照表 进行学习。

方法1： collection.add(data)

示例源码如下，请查看 pre > code 标签中的内容

方法2： collection.doc().set(data)

也可通过 set 方法新增一个文档，需先取得文档引用再调用 set 方法。 如果文档不存在，set 方法会创建一个新文档。

示例源码如下，请查看 pre > code 标签中的内容

支持 where()、limit()、skip()、orderBy()、get()、field()、count() 等操作。

只有当调用get()时才会真正发送查询请求。

limit，即返回记录的最大数量，默认值为100，也就是不设置limit的情况下默认返回100条数据。limit最大为1000条。

如果使用JQL语法传入getTree参数以返回树形数据也受上面的规则限制，不过此时limit方法仅对根节点生效（大量数据建议使用分层加载，不要使用getTree一次返回所有数据）

支付宝云中，使用where查询时，如果传入的参数是一个对象，将按照字段的值进行相等匹配，包含字段顺序。

示例源码如下，请查看 pre > code 标签中的内容

注意： 聚合操作中不能使用where，需使用match，关于聚合操作的更多介绍，详见

设置过滤条件，where 可接收对象作为参数，表示筛选出拥有和传入对象相同的 key-value 的文档。比如筛选出所有类型为计算机的、内存为 8g 的商品：

示例源码如下，请查看 pre > code 标签中的内容

如果要表达更复杂的查询，可使用高级查询指令，比如筛选出所有内存大于 8g 的计算机商品：

示例源码如下，请查看 pre > code 标签中的内容

where 还可以使用正则表达式来查询文档，比如一下示例查询所有name字段以ABC开头的用户

示例源码如下，请查看 pre > code 标签中的内容

mongoDB内按照数组内的值查询可以使用多种写法，以下面的数据为例

示例源码如下，请查看 pre > code 标签中的内容

如果想查询arr内第一个元素的name为item-1的记录可以使用如下写法

示例源码如下，请查看 pre > code 标签中的内容

如果想查询arr内某个元素的name为item-1的记录（可以是数组内的任意一条name为item-1）可以使用如下写法

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

collection.skip(value)

示例源码如下，请查看 pre > code 标签中的内容

注意：数据量很大的情况下，skip性能会很差，尽量使用其他方式替代，参考：skip性能优化

collection.orderBy(field, orderType)

如果需要对嵌套字段排序，需要用 "点表示法" 连接嵌套字段，比如 style.color 表示字段 style 里的嵌套字段 color。

同时也支持按多个字段排序，多次调用 orderBy 即可，多字段排序时的顺序会按照 orderBy 调用顺序先后对多个字段排序

示例源码如下，请查看 pre > code 标签中的内容

从查询结果中，过滤掉不需要的字段，或者指定要返回的字段。

示例源码如下，请查看 pre > code 标签中的内容

查询指令以dbCmd.开头，包括等于、不等于、大于、大于等于、小于、小于等于、in、nin、and、or。

示例源码如下，请查看 pre > code 标签中的内容

表示字段等于某个值。eq 指令接受一个字面量 (literal)，可以是 number, boolean, string, object, array。

事实上在uniCloud的数据库中，等于有两种写法。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

注意 eq 指令有更大的灵活性，可以用于表示字段等于某个对象的情况，比如：

示例源码如下，请查看 pre > code 标签中的内容

字段不等于。neq 指令接受一个字面量 (literal)，可以是 number, boolean, string, object, array。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

筛选出内存为 8g 或 16g 的计算机商品：

示例源码如下，请查看 pre > code 标签中的内容

筛选出内存不是 8g 或 16g 的计算机商品：

示例源码如下，请查看 pre > code 标签中的内容

如筛选出内存大于 4g 小于 32g 的计算机商品：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

表示需满足所有指定条件中的至少一个。如筛选出价格小于 4000 或在 6000-8000 之间的计算机：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果要跨字段 “或” 操作：(如筛选出内存 8g 或 cpu 3.2 ghz 的计算机)

示例源码如下，请查看 pre > code 标签中的内容

例如下面可以筛选出 version 字段开头是 "数字+s" 的记录，并且忽略大小写：

示例源码如下，请查看 pre > code 标签中的内容

假设数据表class内有以下数据，可以使用下面两种方式查询数组内包含指定值

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

collection.doc(_id).remove()

示例源码如下，请查看 pre > code 标签中的内容

collection.where().remove()

示例源码如下，请查看 pre > code 标签中的内容

示例：判断删除成功或失败，打印删除的记录数量

示例源码如下，请查看 pre > code 标签中的内容

使用腾讯云时更新方法必须搭配doc、where方法使用，db.collection('test').update()会报如下错误：param should have required property 'query'

collection.doc().update(Object data)

未使用set、remove更新操作符的情况下，此方法不会删除字段，仅将更新数据和已有数据合并。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

更新数组时，已数组下标作为key即可，比如以下示例将数组arr内下标为1的值修改为 uniCloud

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

collection.doc().set()

此方法会覆写已有字段，需注意与update表现不同，比如以下示例执行set之后follow字段会被删除

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

此接口仅会操作一条数据，有多条数据匹配的情况下会只更新匹配的第一条并返回

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

注意：只可确定数组内只会被匹配到一个的时候使用

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

更新指令。用于设定字段等于指定值。这种方法相比传入纯 JS 对象的好处是能够指定字段等于一个对象：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

更新指令。用于指示字段自增某个值，这是个原子操作，使用这个操作指令而不是先读数据、再加、再写回的好处是：

在文章阅读数+1、收藏+1等很多场景会用到它。如给收藏的商品数量加一：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

请注意并没有直接提供减法操作符，如果要实现减法，仍通过inc实现。比如上述字段减1，

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

请注意没有直接提供除法操作符，如果要实现除法，仍通过mul实现。比如上述字段除以10，

示例源码如下，请查看 pre > code 标签中的内容

更新指令。用于表示删除某个字段。如某人删除了自己一条商品评价中的评分：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

向数组尾部追加元素，支持传入单个元素或数组

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

向数组头部添加元素，支持传入单个元素或数组。使用同push

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

注意：如果需要对类型为地理位置的字段进行搜索，一定要建立地理位置索引。

用于表示地理位置点，用经纬度唯一标记一个点，这是一个特殊的数据存储类型。

签名：Point(longitude: number, latitude: number)

示例源码如下，请查看 pre > code 标签中的内容

用于表示地理路径，是由两个或者更多的 Point 组成的线段。

签名：LineString(points: Point[])

示例源码如下，请查看 pre > code 标签中的内容

用于表示地理上的一个多边形（有洞或无洞均可），它是由一个或多个闭环 LineString 组成的几何图形。

由一个环组成的 Polygon 是没有洞的多边形，由多个环组成的是有洞的多边形。对由多个环（LineString）组成的多边形（Polygon），第一个环是外环，所有其他环是内环（洞）。

签名：Polygon(lines: LineString[])

示例源码如下，请查看 pre > code 标签中的内容

签名：MultiPoint(points: Point[])

示例源码如下，请查看 pre > code 标签中的内容

用于表示多个地理路径 LineString 的集合。

签名：MultiLineString(lines: LineString[])

示例源码如下，请查看 pre > code 标签中的内容

用于表示多个地理多边形 Polygon 的集合。

签名：MultiPolygon(polygons: Polygon[])

示例源码如下，请查看 pre > code 标签中的内容

按从近到远的顺序，找出字段值在给定点的附近的记录。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

找出字段值在指定 Polygon / MultiPolygon 内的记录，无排序

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

若想要在地图上展示自定义的POI信息，试试 unicloud-map 云端一体组件，该组件将前端地图组件与云端数据库无缝连接，只需写一个<unicloud-map>组件，即可从数据库中获取附近的POI信息并在地图上呈现。无论是静态还是动态的POI，甚至更多自定义功能，都轻松实现。让地图开发变得愉快又高效。

下载地址：https://ext.dcloud.net.cn/plugin?name=unicloud-map

文档地址：https://uniapp.dcloud.net.cn/uniCloud/unicloud-map.html

通过从数据库获取POI数据，并通过公共模块 uni-map-common 内的路线规划API，计算路线、距离、时间

事务通常用来在某个数据库操作失败之后进行回滚。

事务因为要锁行，是有时间限制的。从事务开始到事务提交/回滚，时间不可超过10秒。另外注意：如果多条事务同时处理同一行数据，可能存在写冲突，进而导致失败。

阿里云不支持此用法，请换成startTransaction以使用事务

发起事务。与startTransaction作用类似，接收参数类型不同

runTransaction 的形式如下：

示例源码如下，请查看 pre > code 标签中的内容

runTransaction返回一个Promise，此Promise.resolve的结果为callback事务执行函数的返回值，reject 的结果为事务执行过程中抛出的异常或者是 transaction.rollback 传入的值

事务执行函数由开发者传入，函数接收一个参数 transaction，其上提供 collection 方法和 rollback 方法。collection 方法用于取数据库集合记录引用进行操作，rollback 方法用于在不想继续执行事务时终止并回滚事务。

事务执行函数必须为 async 异步函数或返回 Promise 的函数，当事务执行函数返回时，uniCloud 会认为用户逻辑已完成，自动提交（commit）事务，因此务必确保用户事务逻辑完成后才在 async 异步函数中返回或 resolve Promise。

事务执行函数可能会被执行多次，在内部发现事务冲突时会自动重复执行，如果超过设定的执行次数上限，会报错退出。

在事务执行函数中发生的错误，都会认为事务执行失败而抛错。

事务执行函数返回的值会作为 runTransaction 返回的 Promise resolve 的值，在函数中抛出的异常会作为 runTransaction 返回的 Promise reject 的值，如果事务执行函数中调用了 transaction.rollback，则传入 rollback 函数的值会作为 runTransaction 返回的 Promise reject 的值。

事务操作时为保障效率和并发性，只允许进行单记录操作，不允许进行批量操作，但可以在一个事务进行多次数据库操作。

示例源码如下，请查看 pre > code 标签中的内容

发起事务。与runTransaction作用类似，接收参数类型不同

startTransaction 形式如下

示例源码如下，请查看 pre > code 标签中的内容

返回一个Promise，此Promise resolve的结果为事务操作对象（注意这里与runTransaction的区别），其上可通过 collection API 操作数据库，通过 commit（使用startTransaction需要主动commit） 或 rollback 来结束或终止事务。

事务操作时为保障效率和并发性，只允许进行单记录操作，不允许进行批量操作，但可以在一个事务进行多次数据库操作。

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (js):
```js
const db = uniCloud.database();
// 获取 `user` 集合的引用
const collection = db.collection('user');
```

Example 2 (js):
```js
const db = uniCloud.database();
// 获取 `user` 集合的引用
const collection = db.collection('user');
```

Example 3 (js):
```js
// 单条插入数据
let res = await collection.add({
  name: 'Ben'
})
// 批量插入数据
let res = await collection.add([{
  name: 'Alex'
},{
  name: 'Ben'
},{
  name: 'John'
}])
```

Example 4 (js):
```js
// 单条插入数据
let res = await collection.add({
  name: 'Ben'
})
// 批量插入数据
let res = await collection.add([{
  name: 'Alex'
},{
  name: 'Ben'
},{
  name: 'John'
}])
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-id/cloud-common.html

**Contents:**
- # 概述
- # API列表
  - # 创建uni-id实例
  - # token校验
  - # 主动刷新token
  - # 生成token

云函数公共模块是不同云函数共享代码的一种方式。如果你不了解什么是云函数公共模块，请另读文档公共模块

uni-id-common是uni-id体系中用于token管理的公共模块。

旧版本uni-id公共模块是一个大而全的公共模块，不适用被众多云函数引用。

新版的uni-id-common仅包含token校验、生成及刷新功能。而用户注册、登录、忘记密码等实现都挪到了uni-id-co云对象中。

这样不仅减小了公共模块的体积，也简化了学习成本。

从HBuilderX 3.5起，新建uniCloud项目时，会自动加载 uni-id-common 依赖。也就是 uni-id-common 默认内置在每个项目中。

一般开发者无需了解uni-id-common公共模块的API，直接使用uni-id-pages云端一体页面模板即可。

如果想了解uni-id-common公共模块内部实现，可以阅读本章节。

注意：不同于旧版本uni-id公共模块，uni-id-common必须调用此接口创建实例后才可以调用checkToken等接口

用法：uniID.createInstance(Object CreateInstanceOptions);

CreateInstanceOptions内可以传入云函数context，也可以传入clientInfo参数，作用和context类似。方便在云对象内获取clientInfo后直接传入，什么是云对象？。

示例源码如下，请查看 pre > code 标签中的内容

默认情况下uni-id-common某些接口会自动从全局context内获取客户端的PLATFORM（平台，如：app、h5、mp-weixin）等信息。

在云函数单实例多并发的场景下可能无法正确获取（全局对象会被后面的请求覆盖，可能会导致前面一次请求使用了后面一次请求的PLATFORM信息）。因此推荐在开启云函数单实例多并发后，自行为uni-id传入context。

此外云函数url化时无法获取客户端信息，也需要使用这种方式将客户端信息传入uni-id。

一个校验客户端发起请求（uniCloud.callFunction）自带的uniIdToken，获得用户的uid、token、token的过期时间、角色、权限的API。

这是非常高频且重要的API通常用于换取操作当前云函数的用户Id。

如果你并没有服务端开发经验，可能会想：为什么需要通过token去换取用户Id，而不是让客户端直接传递用户Id更方便？ 这里就涉及到安全问题，有一句话叫做：“前端传递的参数都是不可信任的”。比如：你去银行取款，柜台会要求出示你的身份证来证明你是谁，而不是你直接告诉银行柜台你是谁就管用。否则这是一个极大的安全漏洞。 综上所述：所有服务端操作涉及账户信息相关内容，都需要使用token来获得，而不是使用前端传递的参数。

用法：await uniIDIns.checkToken(String token, Object checkTokenOptions)

uni-id使用jwt生成token，jwt所生成的token包含三部分，其中存储的信息为明文信息，uni-id只根据tokenSecret来校验客户端token是否合法。

角色权限将被缓存在token中，此举能减少或消除checkToken的查库次数（有效节省费用、减少响应时间）

用法：uniIDIns.refreshToken(Object RefreshTokenOptions);

示例源码如下，请查看 pre > code 标签中的内容

用法：uniIDIns.createToken(Object CreateTokenOptions)

**Examples:**

Example 1 (js):
```js
// 云函数代码，传入context
const uniID = require('uni-id-common')
exports.main = async function(event,context) {
  context.APPID = '__UNI__xxxxxxx' // 替换为当前客户端的APPID，通过客户端callFunction请求的场景可以使用context.APPID获取
  context.PLATFORM = 'web' // 替换为当前客户端的平台类型，通过客户端callFunction请求的场景可以使用context.PLATFORM获取
  context.LOCALE = 'zh-Hans' // 替换为当前客户端的语言代码，通过客户端callFunction请求的场景可以使用context.LOCALE获取
  const uniIDIns = uniID.createInstance({ // 创建uni-id实例
    context: context,
    // config: {} // 完整uni-id配置信息，使用config.json进行配置时无需传此参数
  })
  payload = await uniIDIns.checkToken(event.uniIdToken) // 后续使用uniIDIns调用相关接口
  if (payload.code) {
  	return payload
  }
}

// 云对象代码传入clientInfo
const uniID = require('uni-id-common')
module.exports = {
	_before() {
		const clientInfo = this.getClientInfo()
		this.uniID = uniID.createInstance({ // 创建uni-id实例，其上方法同uniID
			clientInfo
		})
	},
	refreshToken() {
		// ...
    // this.uniID.refreshToken()
	}
}
```

Example 2 (js):
```js
// 云函数代码，传入context
const uniID = require('uni-id-common')
exports.main = async function(event,context) {
  context.APPID = '__UNI__xxxxxxx' // 替换为当前客户端的APPID，通过客户端callFunction请求的场景可以使用context.APPID获取
  context.PLATFORM = 'web' // 替换为当前客户端的平台类型，通过客户端callFunction请求的场景可以使用context.PLATFORM获取
  context.LOCALE = 'zh-Hans' // 替换为当前客户端的语言代码，通过客户端callFunction请求的场景可以使用context.LOCALE获取
  const uniIDIns = uniID.createInstance({ // 创建uni-id实例
    context: context,
    // config: {} // 完整uni-id配置信息，使用config.json进行配置时无需传此参数
  })
  payload = await uniIDIns.checkToken(event.uniIdToken) // 后续使用uniIDIns调用相关接口
  if (payload.code) {
  	return payload
  }
}

// 云对象代码传入clientInfo
const uniID = require('uni-id-common')
module.exports = {
	_before() {
		const clientInfo = this.getClientInfo()
		this.uniID = uniID.createInstance({ // 创建uni-id实例，其上方法同uniID
			clientInfo
		})
	},
	refreshToken() {
		// ...
    // this.uniID.refreshToken()
	}
}
```

Example 3 (js):
```js
const {
  token,
  tokenExpired
} = await uniIDIns.refreshToken({
  token: 'xxx'
})
```

Example 4 (js):
```js
const {
  token,
  tokenExpired
} = await uniIDIns.refreshToken({
  token: 'xxx'
})
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/http

**Contents:**
- # 使用场景
- # 操作步骤
  - # 设置云函数 HTTP 访问地址
  - # 绑定自定义域名
    - # 阿里云自定义域名备用抗DDoS CNAME
- # 普通云函数
  - # 通过 HTTP URL 方式访问云函数
  - # 云函数的入参
  - # 云函数url化返回值
- # 云对象使用url化

云函数/云对象URL化 是 uniCloud 为开发者提供的 HTTP 访问服务，让开发者可以通过 HTTP URL 方式访问到云函数或云对象。

云函数自上线就支持URL化。云对象的URL化需HBuilderX 3.5.2+。下文除非特别提到云对象，否则云函数通指普通云函数和云对象。

本文档主要指导您如何在uniCloud web控制台管理和使用云函数URL化。

如果配置某云函数路径为/test，实际访问/test、/test/a、/test/b都会执行此云函数，在云函数内可以使用event.path区分访问来源

2021年5月25日起腾讯云绑定域名CNAME记录值由默认域名调整为腾讯云给定的CNAME域名，已经绑定正常使用的域名无需调整

其中CNAME的值腾讯云需要绑定成功后才能获取到，获取到之后将绑定域名的CNAME解析配置为该记录值。阿里云及支付宝云绑定前便可以获取到CNAME，需先配置解析然后操作绑定。

如需要更高的QPS支持，请发邮件到service@dcloud.io申请，邮件模板参考：申请解除限制邮件模板。若您还没有SSL证书，点此快速获取

申请证书时通常会有下载选项，下载到证书之后找到对应Nginx的证书（包含一个crt文件和一个key文件或者一个pem文件和一个key文件），以文本形式打开crt/pem文件即可看到证书内容，同样的key文件对应着私钥。其他情况请查阅证书颁发者文档。

在腾讯云申请的ssl证书包含一个crt文件和一个key文件，crt的文本内容为证书内容，key文件的内容为私钥

在阿里云申请的ssl证书包含一个pem文件和一个key文件，pem的文本内容为证书内容，key文件的内容为私钥

阿里云callFunction及url化默认域名的网关均具备抗DDoS攻击功能。但阿里云绑定自定义域名后分配的fc-${SpaceID}-custom.next.bspapp.com含有动态服务空间ID的CNAME不具备抗DDoS攻击功能。

因此阿里云提供了备用的CNAME，地址为：ddos-http-custom.next.bspapp.com。该CNAME适用于所有阿里云服务空间，如果域名解析到该地址，则ur化地址具备抗DDoS攻击功能，但该CNAME仅支持5080（http协议）、50443（https协议）两个端口。

举例说明，假如服务空间云函数绑定了test.xxx.com域名，并将该域名的CNAME解析配置到ddos-http-custom.next.bspapp.com，则访问该自定义域名url化接口地址时需指定端口。比如空间某个函数的url化触发path设置为request-test，访问时需携带端口，如：http://test.xxx.com:5080/request-test或https://test.xxx.com:50443/request-test，上述两个地址分别对应http及https访问的路径。

通过https://${云函数Url化域名}/${path}直接访问函数，其中${path}是配置的函数触发路径或其子路径。

使用 HTTP 访问云函数时，HTTP 请求会被转化为特殊的结构体，称之为集成请求，结构如下：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

使用GET请求https://${云函数Url化域名}/${functionPath}?a=1&b=2，云函数接收到的event为

示例源码如下，请查看 pre > code 标签中的内容

使用POST请求https://${云函数Url化域名}/${functionPath}，云函数接收到的event.body为请求发送的数据，uni.request默认content-type为application/json

示例源码如下，请查看 pre > code 标签中的内容

云对象使用url化配置仍需按照上文的操作步骤来，参考：url化操作步骤

调用url化的云对象时，以url化路径/云对象方法名形式的链接访问云对象的方法。例如：云对象配置的触发路径是/todo，调用/todo/addTodo即会触发云对象的addTodo方法。方法区分大小写且不可含/。

2022年11月11日之前，访问路径只能以方法名结尾，在此时间之后调整为，允许使用多段路径访问云对象方法。仍以上述配置为例，/todo/addTodo/self和/todo/addTodo/group都会调用云对象的addTodo方法。

url内query部分会被转换成云对象方法的入参。以下面的todo云对象为例

示例源码如下，请查看 pre > code 标签中的内容

如果通过https://xxx.com/todo/addTodo?title=todo-title&content=todo-content调用云对象，todo方法内的console.log会输出以下内容{title: 'todo-title', content: 'todo-content'}

需要注意的是自url内解析出的参数均为字符串类型。

云函数、云对象可以返回string、object、number等类型的数据，或者返回 集成响应，uniCloud会将返回值转化为正常的 HTTP 响应。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回的Object会被转换为 JSON，同时 HTTP 响应的content-type会被设置为 application/json：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

云函数可以返回如下这样特殊结构的集成响应，来自由地控制响应体：

示例源码如下，请查看 pre > code 标签中的内容

headers内可以返回传统服务器的所有响应头，包括Set-Cookie、Content-Type等

将content-type设置为text/html，即可在body中返回 HTML，会被浏览器自动解析：

阿里云默认域名无法返回html并在浏览器中展示，只可以触发下载（无法修改Content-Disposition）。绑定自定义域名无此限制

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

将content-type设置为application/javascript，即可在body中返回 JavaScript 文件：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果返回体是诸如图片、音视频这样的二进制文件，那么可以将isBase64Encoded设置为true，并且将二进制文件内容转为 Base64 编码的字符串，例如：

示例源码如下，请查看 pre > code 标签中的内容

最终 HTTP 响应为一张 PNG 图片：

示例源码如下，请查看 pre > code 标签中的内容

如需重定向或返回4xx，5xx等自定义状态码等，可以使用如下方式

注意：阿里云默认域名不支持在返回的header里面使用location，绑定自定义域名能正常使用

示例源码如下，请查看 pre > code 标签中的内容

在某些场景下，cookie依然占有重要地位，例如在云函数URL化的情况下，获取客户端的状态

在云函数中使用cookie需要依赖cookie库npm页面地址 ，可以通过npm install cookie 安装

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (js):
```js
{
    path: 'HTTP请求路径，如 /hello',
    httpMethod: 'HTTP请求方法，如 GET',
    headers: {HTTP请求头},
    queryStringParameters: {HTTP请求的Query，键值对形式},
    body: 'HTTP请求体',
    isBase64Encoded: 'true or false，表示body是否为Base64编码'
}
```

Example 2 (js):
```js
{
    path: 'HTTP请求路径，如 /hello',
    httpMethod: 'HTTP请求方法，如 GET',
    headers: {HTTP请求头},
    queryStringParameters: {HTTP请求的Query，键值对形式},
    body: 'HTTP请求体',
    isBase64Encoded: 'true or false，表示body是否为Base64编码'
}
```

Example 3 (js):
```js
{
    path: '/',
    httpMethod: 'GET',
    headers: {
        'host': 'xxx.example.com',
        'connection': 'close',
        'user-agent': 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_14_6) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/79.0.3945.88 Safari/537.36',
        'accept': 'text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9',
        'accept-encoding': 'gzip, deflate, br',
        'accept-language': 'zh-CN,zh;q=0.9,en;q=0.8'
    },
    isBase64Encoded: false,
    body: ''
}
```

Example 4 (js):
```js
{
    path: '/',
    httpMethod: 'GET',
    headers: {
        'host': 'xxx.example.com',
        'connection': 'close',
        'user-agent': 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_14_6) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/79.0.3945.88 Safari/537.36',
        'accept': 'text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9',
        'accept-encoding': 'gzip, deflate, br',
        'accept-language': 'zh-CN,zh;q=0.9,en;q=0.8'
    },
    isBase64Encoded: false,
    body: ''
}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/jql-cache-redis.html

**Contents:**
- # JQL Cache Redis
- # 原理
- # 配置方法
  - # 关于引号转义
  - # 注意事项
- # multiSend使用缓存
- # 联表查询
- # 删除redis缓存

新增于HBuilderX 3.5.2，需先开通redis

uniCloud 提供了 MongoDB 和 Redis 2种数据库。并且提供了联动机制，可以方便的将 MongoDB 中的数据缓存到 Redis 中。

需要频繁访问，但不会频繁修改的数据。比如更新不频繁的首页列表、banner、热搜、top排行等公共数据。

这些查询请求频次高，如果每次都去MongoDB读取，又慢又贵，还可能超时或超并发。

使用JQL Cache Redis，就可以方便的将这些查询结果缓存在 Redis 中。即提升了访问速度，又提升了并发性能，还减少了云函数运行时长和数据库读取次数。

在uniCloud/cloudfunctions/common/uni-config-center下创建uni-jql-cache-redis.json文件（注意此文件是标准json格式，不支持注释）

如未安装uni-config-center，请在插件市场导入，插件地址：uni-config-center

uni-jql-cache-redis.json文件是一个数组，其中每一项是一个缓存配置。示例内容如下

示例源码如下，请查看 pre > code 标签中的内容

expiresIn是缓存有效期，单位秒，有效期的开始时间为第一次cache到redis的时间（其实就是redis自带的有效期）。如果不填，就意味着不会根据时间失效。

配置成功后，客户端或云端JQL查询db.collection('test').limit(10).get()时，就会优先去redis中找，如果没找到，会从MongoDB中找然后自动cache到redis中。

命中缓存时，clientDB或使用了jql扩展的云函数/云对象会输出以下日志

示例源码如下，请查看 pre > code 标签中的内容

未命中缓存时，clientDB或使用了jql扩展的云函数/云对象会输出以下日志

示例源码如下，请查看 pre > code 标签中的内容

JQL Cache Redis会将缓存配置对应的查询结果缓存到key为unicloud:jql-cache:${id}:string的redis缓存内。可以在uniCloud web控制台的redis视图中找到。

配置"jql": "db.collection('test').limit(10).get()"时需注意，普通的JQL语句放在json的value中需要对引号转义，见下。

由于需要将查询语句放在json文件内，而json内字符串又需要引号包围，所以对于查询语句内使用双引号的场景需转义后再放到配置内。

示例源码如下，请查看 pre > code 标签中的内容

如果你的查询语句比较复杂，自己一个个加转义符比较麻烦。可以通过如下方式获取转义后的字符串

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

使用multiSend同时发送多条指令时，不支持将整个multiSend进行缓存。需要单独缓存每条指令。

示例源码如下，请查看 pre > code 标签中的内容

对上述数据库指令不能直接将缓存配置中的jql配置为const book = db.collection('book').limit(10).getTemp();const author = db.collection('author').limit(10).getTemp();db.multiSend(book,author)

需要单独配置book表的查询语句和author表的查询语句，注意getTemp方法也需要改为get方法

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

uni-jql-cache-redis.json缓存配置如下

示例源码如下，请查看 pre > code 标签中的内容

当MongoDB中的数据变更时，应该主动删除Redis中的缓存。

比如把banner轮播图的数据缓存在Redis中后，在admin中修改banner，应该同时在云函数中操作redis，将banner的缓存设为失效

使用redis删除命令传入缓存对应的key即可删除缓存。

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (js):
```js
[{
	"id": "test-get", // 缓存id，不可重复，必填
	"jql": "db.collection('test').limit(10).get()", // 要缓存的数据库指令，必填
	"expiresIn": 3600 // 缓存有效期，单位秒，非必填
}]
```

Example 2 (js):
```js
[{
	"id": "test-get", // 缓存id，不可重复，必填
	"jql": "db.collection('test').limit(10).get()", // 要缓存的数据库指令，必填
	"expiresIn": 3600 // 缓存有效期，单位秒，非必填
}]
```

Example 3 (js):
```js
"当前请求需使用Redis缓存"
"返回Redis内缓存的结果"
```

Example 4 (js):
```js
"当前请求需使用Redis缓存"
"返回Redis内缓存的结果"
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/unicloud-db.html

**Contents:**
- # unicloud-db组件简介
- # 属性
- # v-slot:default
- # collection
- # where
- # orderby
- # loadtime
- # 事件
- # ssr-key
- # 方法

<unicloud-db> 组件是一个数据库查询组件，它是对clientDB的js库的再封装。

前端通过组件方式直接获取uniCloud的云端数据库中的数据，并绑定在界面上进行渲染。

在传统开发中，开发者需要在前端定义data、通过request联网获取接口数据、然后赋值给data。同时后端还需要写接口来查库和反馈数据。

有了<unicloud-db> 组件，上述工作只需要1行代码！写组件，设组件的属性，在属性中指定要查什么表、哪些字段、以及查询条件，就OK了！

HBuilderX中敲下udb代码块，得到如下代码，然后通过collection属性指定要查询表“table1”，通过field属性指定要查询字段“field1”，并且在where属性中指定查询id为1的数据。查询结果data就可以直接渲染在界面上。

示例源码如下，请查看 pre > code 标签中的内容

<unicloud-db> 组件尤其适用于列表、详情等展示类页面。开发效率可以大幅度的提升。

<unicloud-db> 组件的查询语法是jql，这是一种比sql语句和nosql语法更简洁、更符合js开发者习惯的查询语法。没学过sql或nosql的前端，也可以轻松掌握。jql详见

<unicloud-db> 组件不仅支持查询。还自带了add、remove、update方法，见下文方法章节

<unicloud-db> 由原 <uni-clientdb>插件 升级而来，从 HBuilderX 3.0 起<unicloud-db>内置到框架，与小程序基础库版本无关。

如果需要 HBuilderX3.0 以下版本使用clientDB组件，则需要从插件市场单独下载<uni-clientdb>插件，下载地址为：https://ext.dcloud.net.cn/plugin?id=3256 。但仍然推荐升级HBuilderX 3.0+。

TODO：暂不支持in子查询功能。后续会补充

注意：page-current/page-size 改变不重置数据(page-data="replace") 和 (loadtime="manual") 除外，collection/action/field/getcount/orderby/where 改变后清空已有数据

比如云数据库有个user的表，里面有字段id、name，查询id=1的数据，那么写法如下：

注意下面示例使用了getone会返回一条对象形式的data，如不使用getone，data将会是数组形式，即多一层

示例源码如下，请查看 pre > code 标签中的内容

注意：除非使用admin账户登录操作，否则需要在 uniCloud 控制台对要查询的表增加 Schema 权限配置。至少配置读取权限，否则无权在前端查询，详见 DB Schema

示例源码如下，请查看 pre > code 标签中的内容

提示：如果不指定分页模式， data 为多次查询的集合

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

用于联表查询，注意主表副表之间需要在schema内以foreignKey关联（副表支持多个）。如下示例以book作为主表，关联author表进行查询，在book表的schema内设置author_id字段指向author表

示例源码如下，请查看 pre > code 标签中的内容

同样用于联表查询，但是与直接拼接多个字符串的方式不同，可以先对主表进行处理再关联。和直接使用多个表名字符串拼接相比，在主表数据量大的情况下性能有明显提升

示例源码如下，请查看 pre > code 标签中的内容

where中指定要查询的条件。比如只查询某个字段的值符合一定条件的记录。

组件的where属性，与clientDB的JS API是一致的，且内容较多，所以详见js API中相关jql文档：详情

但组件与js API有一个差别，就是组件的属性中若使用js中的变量，需额外注意。

例如查询uni-id-users表，字段username的值由js变量指定，有如下几种方式：

方式1. 使用模板字符串，用${}包裹变量

示例源码如下，请查看 pre > code 标签中的内容

方式2. 不在属性中写，而在js中拼接字符串

示例源码如下，请查看 pre > code 标签中的内容

方式1. 使用模板字符串，用${}包裹变量

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

上述示例使用的是==比较符，如需进行模糊搜索，则使用正则表达式。插件市场提供了完整的云端一体搜索模板，搜索类页面无需自行开发，可直接使用。详见

示例源码如下，请查看 pre > code 标签中的内容

再次强调，where条件内容较多，组件和api用法相同，完整的where条件文档在api文档中，另见：JQL文档

格式为 字段名 空格 asc(升序)/desc(降序)，多个字段用 , 分割，优先级为字段顺序

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

load事件在查询执行后、渲染前触发，一般用于查询数据的二次加工。比如查库结果不能直接渲染时，可以在load事件里先对data进行预处理。

示例源码如下，请查看 pre > code 标签中的内容

数据库里的时间一般是时间戳，不能直接渲染。虽然可以在load事件中对时间格式化，但更简单的方式是使用<uni-dateformat>组件 ，无需写js处理。

error事件在查询报错时触发，比如联网失败。

示例源码如下，请查看 pre > code 标签中的内容

发行 H5 ssr 时有效，用于保证服务器端渲染和前端加载的数据对应

默认值：根据 (页面路径 + unicloud-db 组件代码中的行号)生成的唯一值

注意：页面同时出现2个及以上 unicloud-db 组件需要配置此属性，且要保证值整个应用唯一

当 <unicloud-db> 组件的 manual 属性设为 true 时，不会在页面初始化时联网查询数据，此时需要通过本方法在需要的时候手动加载数据。

示例源码如下，请查看 pre > code 标签中的内容

一般onLoad因时机太早取不到this.$refs.udb，在onReady里可以取到。

举例常见场景，页面pagea在url中获取参数id，然后加载数据

请求地址：/pages/pagea?id=123

示例源码如下，请查看 pre > code 标签中的内容

this.$refs.udb.loadData({clear: true}, callback)，

可选参数 clear: true，是否清空数据和分页信息，true表示清空，默认false

callback 是回调函数，加载数据完成后触发（即使加载失败）

示例源码如下，请查看 pre > code 标签中的内容

在列表的加载下一页场景下，使用ref方式访问组件方法，加载更多数据，每加载成功一次，当前页 +1

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

this.$refs.udb.remove(id, options)

udb为unicloud-db组件的ref属性值

在列表页面，如果想删除一个item，原本要做很多事：

为减少重复开发，unicloud-db组件提供了remove方法，在列表渲染时绑定好index，直接调用remove方法即可一行代码完成上述5步。

首先在列表生成的时候给删除按钮绑定好id：

示例源码如下，请查看 pre > code 标签中的内容

然后confirmDelete方法里面只有一行代码：

示例源码如下，请查看 pre > code 标签中的内容

clientDB组件的remove方法的参数只支持传入数据库的_id进行删除，不支持其他where条件删除。

参数传入的_id支持单个，也支持多个，即可以批量删除。多个id的格式是：

示例源码如下，请查看 pre > code 标签中的内容

在uniCloud的web控制台的DB Schema界面，可自助生成数据表的admin管理插件，其中有多行数据批选批删示例。

示例源码如下，请查看 pre > code 标签中的内容

this.$refs.udb.add(value, options)

udb为unicloud-db组件的ref属性值

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

this.$refs.udb.update(id, value, options)

udb为unicloud-db组件的ref属性值

使用unicloud-db组件的update方法，除了更新云数据库中的数据外，也会同时更新当前页面的unicloud-db组件中的data数据，自然也会自动差量更新页面渲染的内容。同时update方法还封装了修改成功的toast提示。

示例源码如下，请查看 pre > code 标签中的内容

第一个参数 id 是数据的唯一标识，第二个参数 value 是需要修改的新数据

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

在js中，获取<unicloud-db> 组件的data的方法如下：

示例源码如下，请查看 pre > code 标签中的内容

如果修改了dataList的值，组件渲染的界面也会同步变化。

但是在浏览器控制台里无法使用this来打印查看数据，为此特别新增了unidev.clientDB.data方法以优化调试体验。

H5平台，开发模式下浏览器控制台输入 unidev.clientDB.data，可查看组件内部数据，多个组件通过索引查看 unidev.clientDB.data[0]

联表查询有以下两种写法，对于数据量稍大的表推荐使用多个临时表组成的数组作为collection，可以在主表的getTemp内先进行过滤减小联表时的性能消耗。

更多关于联表查询的内容请参考：JQL联表查询

用于联表查询，注意主表副表之间需要在schema内以foreignKey关联（副表支持多个）。如下示例以book作为主表，关联author表进行查询，在book表的schema内设置author_id字段指向author表

示例源码如下，请查看 pre > code 标签中的内容

同样用于联表查询，但是与直接拼接多个字符串的方式不同，可以先对主表进行处理再关联。和直接使用多个表名字符串拼接相比，在主表数据量大的情况下性能有明显提升

示例源码如下，请查看 pre > code 标签中的内容

unicloud-db组件简化了列表分页的写法，只需简单的配置每页需要多少数据（默认是20条），不管是数据库的分页查询还是前端的列表分页展示，都自动封装了。

列表分页有2种模式，一种是手机上常见的拉到底部加载下一页，另一种是pc常见的底部列出页码，点击页码跳转页面。

下面的示例代码没有使用uList组件，实际开发时建议使用uList组件来避免长列表的性能问题。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

使用分页控件，常见于PC端。在uniCloud Admin 中，有完整的分页展示数据、新增删除数据的示例代码。

<unicloud-db> 组件支持嵌套。

子组件中访问父组件 data 时，需options传递数据

如下示例演示了2个组件的嵌套，以及在子组件中如何访问父组件 data

示例源码如下，请查看 pre > code 标签中的内容

完整项目示例见插件市场的示例项目: https://ext.dcloud.net.cn/plugin?id=2574

**Examples:**

Example 1 (html):
```html
<unicloud-db v-slot:default="{data, loading, error, options}" collection="table1" field="field1" :getone="true" where="id=='1'">
  <view>
    {{ data}}
  </view>
</unicloud-db>
```

Example 2 (html):
```html
<unicloud-db v-slot:default="{data, loading, error, options}" collection="table1" field="field1" :getone="true" where="id=='1'">
  <view>
    {{ data}}
  </view>
</unicloud-db>
```

Example 3 (html):
```html
<template>
  <view>
    <unicloud-db v-slot:default="{data, loading, error, options}" collection="user" field="name" :getone="true" where="id=='1'">
      <view>
          {{ data.name}}
      </view>
    </unicloud-db>
  </view>
</template>
```

Example 4 (html):
```html
<template>
  <view>
    <unicloud-db v-slot:default="{data, loading, error, options}" collection="user" field="name" :getone="true" where="id=='1'">
      <view>
          {{ data.name}}
      </view>
    </unicloud-db>
  </view>
</template>
```

---

## # 开发指南

**URL:** https://doc.dcloud.net.cn/uniCloud/ext-storage/dev.html

**Contents:**
- # 开发指南
- # 启用uni-cloud-ext-storage扩展库
- # API
  - # 获取扩展存储管理对象
  - # 获取前端上传参数
  - # 云端上传文件
  - # 获取临时下载链接
  - # 下载文件
  - # 删除文件
  - # 修改文件状态

扩展存储是单独的扩展库，开发者需手动将uni-cloud-ext-storage扩展库添加到云函数或云对象的依赖中。

云端在操作扩展存储前，需要先获取 extStorageManager 对象实例，然后再通过 extStorageManager.xxx 调用对应的API

示例源码如下，请查看 pre > code 标签中的内容

接口名：getUploadFileOptions

调用此接口可在云端获取前端上传所需参数，将上传参数返回给前端，前端使用 uni.uploadFile 即可上传文件

你可以在调用 extStorageManager.getUploadFileOptions 前执行一些自己的业务逻辑，判断用户是否有上传权限。

注意：如果是云函数，写法会略有不同，包括前端调用的代码，故建议使用云对象，跟文档更契合。

示例源码如下，请查看 pre > code 标签中的内容

响应参数 uploadFileOptions 详情

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

将base64转为Buffer上传到扩展存储

示例源码如下，请查看 pre > code 标签中的内容

调用此接口可批量获取私有文件的临时下载链接

你可以在调用 extStorageManager.getTempFileURL 前执行一些自己的业务逻辑，判断用户是否有获取临时下载链接权限。

示例源码如下，请查看 pre > code 标签中的内容

你可以在调用 extStorageManager.downloadFile 前执行一些自己的业务逻辑，判断用户是否有下载该文件权限

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

默认上传的文件都是公共权限，如果需要将文件设置为私有权限，则可调用此接口

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

以下API暂不支持本地运行，只能云端运行才能调用

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

接口名：updateDomainReferer

注意：此为覆盖替换，因此建议先通过 getDomainInfo 接口获取域名信息，获取当前已设置的防盗链规则，然后在此基础上修改。

示例源码如下，请查看 pre > code 标签中的内容

接口名：updateDomainIpacl

注意：此为覆盖替换，因此建议先通过 getDomainInfo 接口获取域名信息，获取当前已设置的ip黑白名单规则，然后在此基础上修改。

示例源码如下，请查看 pre > code 标签中的内容

小程序需要添加域名白名单，否则无法正常使用

将下方域名添加到小程序的uploadFile合法域名列表中

示例源码如下，请查看 pre > code 标签中的内容

下载域名就是你开通扩展存储时绑定的自定义域名，将你的自定义域名添加到download合法域名列表中

扩展存储已支持托管Web静态站点，且根目录下的站点支持history模式，可以解决支付宝云内置前端托管不支持history的问题

当前还不支持在 HBuilderX 内直接上传到扩展存储，需要按下面的操作进行

注意：非首次上传时，需要刷新缓存才能生效，如下图所示

图片瘦身服务（imageslim）在尽可能不影响画质的情况下，将JPEG、PNG格式的图片实时压缩，瘦身后画质基本没有变化，分辨率不变，格式不变，大幅缩小文件体积：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

裁剪正中部分，等比缩小生成200x200缩略图：

示例源码如下，请查看 pre > code 标签中的内容

宽度固定为200px，高度等比缩小，生成200x133缩略图：

示例源码如下，请查看 pre > code 标签中的内容

高度固定为200px，宽度等比缩小，生成300x200缩略图：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

限定长边，生成不超过 200x200 的缩略图

示例源码如下，请查看 pre > code 标签中的内容

限定短边，生成不小于 200x200 的缩略图

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

原图大于指定长宽矩形，按长边自动缩小为 200x200 缩略图

示例源码如下，请查看 pre > code 标签中的内容

原图小于指定长宽矩形，按长边自动拉伸为 700x600 放大图

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

在图片高级处理现有的功能中只影响其后的裁剪操作参数表，即裁剪操作以 gravity 为原点开始偏移后，进行裁剪操作。

示例源码如下，请查看 pre > code 标签中的内容

部分参数以 ! 开头，表示参数将被转义。为便于阅读，我们采用特殊转义方法，如下所示：

示例源码如下，请查看 pre > code 标签中的内容

即!50x50r 实际代表 50x50^ 这样一个字符串。而!50x50实际代表 50x50 这样一个字符串（该字符串并不需要转义）。 中的 OffsetGeometry 部分可以省略，默认为 +0+0。即 /crop/50x50 等价于 /crop/!50x50a0a0，执行 -crop 50x50+0+0 语义。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

生成 300x300 裁剪图，偏移距离 30x100

示例源码如下，请查看 pre > code 标签中的内容

生成 300x200 裁剪图，偏移距离 30x0

示例源码如下，请查看 pre > code 标签中的内容

生成 270x300 裁剪图，偏移距离 0x100

示例源码如下，请查看 pre > code 标签中的内容

生成 270x200 裁剪图，偏移距离 0x0

示例源码如下，请查看 pre > code 标签中的内容

锚点在左上角 (NorthWest)，生成 300x300 裁剪图

示例源码如下，请查看 pre > code 标签中的内容

锚点在正上方 (North)，生成 300x300 裁剪图

示例源码如下，请查看 pre > code 标签中的内容

锚点在右上角 (NorthEast)，生成 300x300 裁剪图

示例源码如下，请查看 pre > code 标签中的内容

锚点在正左方 (West)，生成 300x300 裁剪图

示例源码如下，请查看 pre > code 标签中的内容

锚点在正中 (Center)，生成 300x300 裁剪图

示例源码如下，请查看 pre > code 标签中的内容

锚点在正右方 (East)，生成 300x300 裁剪图

示例源码如下，请查看 pre > code 标签中的内容

锚点在左下角 (SouthWest)，生成 300x300 裁剪图

示例源码如下，请查看 pre > code 标签中的内容

锚点在正下方 (South)，生成 300x300 裁剪图

示例源码如下，请查看 pre > code 标签中的内容

锚点在右下角 (SouthEast)，生成 300x300 裁剪图

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

部分参数以 ! 开头，表示参数将被转义。为便于阅读，我们采用特殊转义方法，如下所示：

示例源码如下，请查看 pre > code 标签中的内容

即 !50x50r 实际代表 50x50 这样一个字符串。而 !50x50实际代表 50x50 这样一个字符串（该字符串并不需要转义）。 <ImageSizeAndOffsetGeometry> 中的 OffsetGeometry 部分可以省略，默认为 +0+0。即 /extent/50x50 等价于 /extent/!50x50a0a0。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

图片基本信息包括图片格式、图片大小、色彩模型。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

EXIF(EXchangeable Image File Format) 是专门为数码相机的照片设定的可交换图像文件格式。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

将图片生成圆角图片，并且可以指定图片的圆角大小。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

肉眼可见的水印方式，一般用于标志图片的出处或者用于声明版权，会破坏原图，且影响美观。扩展存储提供盲水印功能，隐蔽性强，在不破坏原始作品的情况下，实现版权的防护与追踪。当图片被盗用后，您可对图片进行盲水印解码，验证版权归属。

盲水印主要为CPU密集型任务，处理时间会随着图片文件的增大而增大

建议使用 version/3，相较于之前的版本有以下优化：

隐形美观：盲水印是一种肉眼不可见的水印方式，可以保持图片美观的同时，保护您的资源版权。

版权保护：对图片资源使用图片盲水印或者文字水印，借此避免数字媒体未经授权的复制和拷贝，可通过对原图进行解码操作，得到水印图来证明版权归属。

防泄漏：对于内部分享的图片资源，您可使用盲水印功能，加上不同标识，如果资料被复制、传播可根据解码出的唯一标识得出泄露方信息。

示例源码如下，请查看 pre > code 标签中的内容

version 为1或2时，请求参数说明如下：

version 为3时，请求参数说明如下：

version 为1或2时，请求参数说明如下：

version 为3时，请求参数说明如下：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

version 为1或2时，请求参数说明如下：

version 为3时，请求参数说明如下：

version 为1或2时，请求参数说明如下：

version 为3时，请求参数说明如下：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

动图合成接口（animate）用于将多张图片合成 GIF 动图。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

图片处理部分API会涉及到 经过URL安全的Base64编码，具体算法如下

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

在调用 getTempFileURL 的时候，fileList 内带上图片处理参数即可

示例源码如下，请查看 pre > code 标签中的内容

扩展存储支持上传的音视频自动进行转码（无需调用API），查看音视频转码费用

开启音视频转码功能需要进 扩展存储技术交流群 申请发送文字：我想申请开通扩展存储音视频转码功能，我的转码类型是“普通转码（H.264）”

视频单帧缩略图接口(vframe)用于从视频流中截取指定时刻的单帧画面并按指定大小缩放成图片。

示例源码如下，请查看 pre > code 标签中的内容

注意：建议视频文件不能太大，举例用户设置该接口的超时时间为10s，那么同步处理的视频文件最好不超过450MB ，否则可能会超时导致处理失败。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

取视频第2秒的图，宽度为480px，高度为360px：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

音视频元信息接口(avinfo)用于获取指定音频、视频资源的元信息

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

资源下载二维码生成功能(qrcode)，用于为存放在七牛云存储上的资源的下载URL或资源内容生成二维码图片，方便用户在各种客户端之间传播资源。

示例源码如下，请查看 pre > code 标签中的内容

其中 <DownloadURL> 代表资源的原始下载 URL

注意：L是最低级别的冗余度，H最高。提高冗余度，较大可能会使生成图片总像素变多。

示例源码如下，请查看 pre > code 标签中的内容

生成文件对应的二维码，扫码二维码即可直接观看视频

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

扩展存储支持机器智能审核，会在用户上传图片和视频的时候异步进行审核，审核结果通过异步回调通知到您。

开通方式：开通此功能需要进 扩展存储技术交流群 申请发送文字：我想申请开通扩展存储“机器智能审核”功能。

新建云函数 ext-storage-examine-notice，操作如下图所示。

编写 ext-storage-examine-notice/package.json 文件，内容如下：

示例源码如下，请查看 pre > code 标签中的内容

再编写 ext-storage-examine-notice/index.js 文件，内容如下：

示例源码如下，请查看 pre > code 标签中的内容

保存文件后，还需要上传 ext-storage-examine-notice 云函数才能生效。

此时进入 uniCloud控制台 找到对应空间下的云函数列表中的 ext-storage-examine-notice 云函数，点击查看详情，得到url接口地址，将这个地址发给扩展存储管理员即可开通【机器智能审核】

申请方式：在 扩展存储技术交流群 里发送内容，我想申请七牛云CDN额外防御：同一个IP在1分钟内，同一个域名下，CDN单节点下载文件次数超过200次，封禁该IP 1小时，1小时后自动解封

提示：通过 getDomains 和 getCdnTop 这两个API，结合云函数定时任务可以自己实现CDN流量监控告警功能，该告警功能的定时任务代码模板如下所示

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

上传成功后，每15分钟定时任务会启动一次，可前往云函数 ext-storage-cron 查看运行日志

通常是因为空间没有开通扩展存储导致的，前往开通教程，如果确定已经开通，则可尝试重启项目并重新上传相关云函数。

可以通过云函数或云对象开启URL化的方式来获取前端上传参数，拿到上传参数后即可通过uni.uploadFile（或其他三方请求库）上传文件

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

请求地址为：刚复制URL化地址 + /getUploadFileOptions

如 https://fc-mp-xxxx.next.bspapp.com/http/ext-storage-co/getUploadFileOptions

下方的代码用了 axios 作为请求库，这里需要替换成你自己用的请求库

示例源码如下，请查看 pre > code 标签中的内容

由于扩展存储不支持前端直传，而是需要先通过云函数或云对象来获取上传凭证，具有较高的安全性，但也因此导致上传代码与内置存储不同，老项目想使用扩展存储就要改动原有上传代码，那么有没有方案可以做到在不改原有上传代码的基础上，老项目也能很方便的使用扩展存储呢?

在你的项目根目录的 /js_sdk/ext-storage/ 目录新建文件 uploadFileForExtStorage.js（没有 /js_sdk/ext-storage/ 目录就新建目录）

uploadFileForExtStorage.js 文件复制下方的代码

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如依然有问题，可进群反馈 扩展存储技术支持群

根据不同的存储服务商，下面列出了不同的迁移方案

我的存储空间是在七牛云的官方账号上，我现在想迁移到uniCloud扩展存储，应该如何迁移?

因为扩展存储的服务商就是七牛云，因此可以直接使用七牛云自带的迁移工具直接迁移，但需要得到uniCloud扩展存储的空间授权，授权可前往扩展存储技术群申请

申请方式：在 扩展存储技术交流群 里发送内容，我想申请七牛云官方账号存储空间迁移到扩展存储

我用的是阿里云OSS（腾讯云COS或其他存储都可以），我想将Ta迁移到扩展存储，应该如何迁移?

将需要迁移的存储内的文件全部下载到你的电脑上，然后通过 本地电脑文件快速批量上传到扩展存储 的方式上传到扩展存储

可以申请将扩展存储的回源地址修改为你原先存储的源站地址，这样当用户访问文件时，扩展存储如果未找到文件会尝试从你原先的源站进行下载并保存到扩展存储，以此实现动态迁移，此方案需要一段时间内保留原先存储内的文件，直到扩展存储几乎全部回源后（即原先的存储几乎已无回源流量产生时）就可以释放原先存储（注意：如果某些文件一直没访问，那么扩展存储里不会有这些文件）

只将uni-cdn的回源地址修改为你原先存储的源站地址，这样只使用了uni-cdn，扩展存储内是不会存储文件的，文件还是全在你原先的存储中

申请方式：在 扩展存储技术交流群 里发送内容，我想申请uni-cdn回源到阿里云OSS，我选择迁移方案三-uni-cdn回源自有存储，我每月消耗的CDN是 xxx TB

特别注意：方案三只有CDN消耗大户才能申请

由于内置存储使用的是云厂商的默认域名，故即使迁移成功后，数据库里的图片存储的url地址还是你之前内置存储的默认域名，因此还需要进行如下操作。

用本地调试的运行方式（设置本地运行超时时间一个很大的数字），循环数据库所有表的记录，进行url修改

如果你使用的是第三方组件库的image组件，那么可以考虑直接修改image组件内的源码，将图片的src进行本地动态替换

如果你认为内置存储里存储的文件不重要，也可以考虑放弃内置存储里的文件，不迁移，直接使用扩展存储

七牛云提供了 qshell 工具用来快速将本地电脑文件快速批量上传到扩展存储

**Examples:**

Example 1 (js):
```js
const extStorageManager = uniCloud.getExtStorageManager({
	provider: "qiniu", // 扩展存储供应商
	domain: "example.com", // 域名地址
});
```

Example 2 (js):
```js
const extStorageManager = uniCloud.getExtStorageManager({
	provider: "qiniu", // 扩展存储供应商
	domain: "example.com", // 域名地址
});
```

Example 3 (js):
```js
module.exports = {
	getUploadFileOptions(data = {}) {
		let { 
			cloudPath, // 前端传过来的文件路径
		} = data;
		// 可以在此先判断下此路径是否允许上传等逻辑
		// ...
		
		// 然后获取 extStorageManager 对象实例
		const extStorageManager = uniCloud.getExtStorageManager({
			provider: "qiniu",
			domain: "example.com", // 域名地址
		});
		// 最后调用 extStorageManager.getUploadFileOptions
		let uploadFileOptionsRes = extStorageManager.getUploadFileOptions({
			cloudPath: cloudPath,
			allowUpdate: false, // 是否允许覆盖更新，如果返回前端，建议设置false，代表仅新增，不可覆盖
		});
		return uploadFileOptionsRes;
	}
}
```

Example 4 (js):
```js
module.exports = {
	getUploadFileOptions(data = {}) {
		let { 
			cloudPath, // 前端传过来的文件路径
		} = data;
		// 可以在此先判断下此路径是否允许上传等逻辑
		// ...
		
		// 然后获取 extStorageManager 对象实例
		const extStorageManager = uniCloud.getExtStorageManager({
			provider: "qiniu",
			domain: "example.com", // 域名地址
		});
		// 最后调用 extStorageManager.getUploadFileOptions
		let uploadFileOptionsRes = extStorageManager.getUploadFileOptions({
			cloudPath: cloudPath,
			allowUpdate: false, // 是否允许覆盖更新，如果返回前端，建议设置false，代表仅新增，不可覆盖
		});
		return uploadFileOptionsRes;
	}
}
```

---

## # 微信小程序云迁移uniCloud

**URL:** https://doc.dcloud.net.cn/uniCloud/wx2unicloud.html

**Contents:**
- # 微信小程序云迁移uniCloud
- # 概念澄清
- # 优劣对比
- # 技术迁移指南
  - # 云函数迁移指南
    - # 对接微信登录
    - # 对接微信支付
    - # 临时CDN
    - # 微信开放接口
  - # 数据库迁移指南

uniCloud，可以自选阿里云和腾讯云的serverless。类似于uni-app屏蔽了各家小程序的端侧差异，uniCloud也屏蔽了微信小程序云开发和支付宝云开发的差异。

也就是说，uniCloud选择腾讯云时，和微信小程序云开发，连的是一套云服务，都是腾讯云官方提供的。

虽然硬件相同，包括API也很相似，但uniCloud和微信云开发仍然有一些软件层面的差异。

uniCloud去掉了微信云开发的一些功能，添加了更多功能。以及在生态配套上差别也比较大。

上述差异，总结来看，uniCloud更开放、生态更丰富、开发效率更高。

开发效率之所以高的原因，包括clientDB、JQL、HBuilderX这些对效率起很大影响的重要功能和工具，也包括大量现成的轮子拿来就用。详见：2021了，让我们把开发效率提升10倍吧！

如果已经开发了微信小程序，想迁移到uniCloud，下面提供云函数和数据库部分的技术迁移指南。

uniCloud可以使用uni-id更简单的接入微信小程序登录。参考uni-id

不同于微信云开发中的直接获取openid，uni-id提供的登录接口会在数据库的uni-id-users表内添加用户记录。

如果要控制云存储的权限可以使用自定义登录，uniCloud腾讯云自定义登录

uniCloud提供了uniPay来实现支付功能，同时支持微信和支付宝unipay文档

示例源码如下，请查看 pre > code 标签中的内容

迁移到uniCloud + uni-app体系，代码改成这样：

示例源码如下，请查看 pre > code 标签中的内容

临时CDN主要用于解决需要传输大文件到云函数的场景，使用uniCloud时可以通过先上传到云存储再传递fileID给云函数的方式实现

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

使用微信开放接口的场景可以替换为mp-cloud-openapi 来实现。用法基本和微信云开发一致

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

微信小程序云开发的控制台可以导出json数据，这个格式与uniCloud相同，可以将导出文件直接在uniCloud的web控制台操作导入。

微信小程序云开发add、update、set操作时参数比uniCloud多了一层data 从微信小程序云开发迁移时最需要注意的事项

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

uniCloud内也支持客户端操作数据库（下面成为clientDB），但是与微信云开发稍有不同。主要有以下两点

**Examples:**

Example 1 (js):
```js
// 云函数部分的代码
const cloud = require('wx-server-sdk')
cloud.init({
  env: cloud.DYNAMIC_CURRENT_ENV
})

exports.main = async (event, context) => {
  const res = await cloud.cloudPay.unifiedOrder({
    "body" : "商品描述",
    "outTradeNo" : "商户订单号",
    "spbillCreateIp" : "127.0.0.1",
    "totalFee" : 1,
	// 用于接收支付异步通知的云函数所在的服务空间ID和云函数名
    "envId": "test-f0b102",
    "functionName": "pay_cb"
  })
  return res
}

// 小程序部分的代码
wx.cloud.callFunction({
  name: '函数名',
  data: {
    // ...
  },
  success: res => {
    const payment = res.result.payment
    wx.requestPayment({
      ...payment,
      success (res) {
        console.log('pay success', res)
      },
      fail (res) {
        console.error('pay fail', err)
      }
    })
  },
  fail: console.error,
})
```

Example 2 (js):
```js
// 云函数部分的代码
const cloud = require('wx-server-sdk')
cloud.init({
  env: cloud.DYNAMIC_CURRENT_ENV
})

exports.main = async (event, context) => {
  const res = await cloud.cloudPay.unifiedOrder({
    "body" : "商品描述",
    "outTradeNo" : "商户订单号",
    "spbillCreateIp" : "127.0.0.1",
    "totalFee" : 1,
	// 用于接收支付异步通知的云函数所在的服务空间ID和云函数名
    "envId": "test-f0b102",
    "functionName": "pay_cb"
  })
  return res
}

// 小程序部分的代码
wx.cloud.callFunction({
  name: '函数名',
  data: {
    // ...
  },
  success: res => {
    const payment = res.result.payment
    wx.requestPayment({
      ...payment,
      success (res) {
        console.log('pay success', res)
      },
      fail (res) {
        console.error('pay fail', err)
      }
    })
  },
  fail: console.error,
})
```

Example 3 (js):
```js
// 云函数部分的代码
const unipayIns = unipay.initWeixin({
  appId: 'your appId',
  mchId: 'your mchId',
  key: 'you parterner key',
  // pfx: fs.readFileSync('/path/to/your/pfxfile'), // p12文件路径，使用微信退款时需要，需要注意的是务必使用绝对路径
})


exports.main = async (event, context) => {
	const res = await unipayIns.getOrderInfo({
		openid: 'user openid',
		body: '商品描述',
		outTradeNo: '商户订单号',
		totalFee: 1, // 金额，单位分
		notifyUrl: 'https://xxx.xx' // 支付结果通知地址
	})
  return res
}

// 客户端部分的代码
uniCloud.callFunction({
	name: '云函数名',
	data: {
		// ...
	},
	success(res) {
		uni.requestPayment({
			provider: 'wxpay',
			...res.result.orderInfo
			success (res) {
			  console.log('pay success', res)
			},
			fail (res) {
			  console.error('pay fail', err)
			}
		})
	}
})
```

Example 4 (js):
```js
// 云函数部分的代码
const unipayIns = unipay.initWeixin({
  appId: 'your appId',
  mchId: 'your mchId',
  key: 'you parterner key',
  // pfx: fs.readFileSync('/path/to/your/pfxfile'), // p12文件路径，使用微信退款时需要，需要注意的是务必使用绝对路径
})


exports.main = async (event, context) => {
	const res = await unipayIns.getOrderInfo({
		openid: 'user openid',
		body: '商品描述',
		outTradeNo: '商户订单号',
		totalFee: 1, // 金额，单位分
		notifyUrl: 'https://xxx.xx' // 支付结果通知地址
	})
  return res
}

// 客户端部分的代码
uniCloud.callFunction({
	name: '云函数名',
	data: {
		// ...
	},
	success(res) {
		uni.requestPayment({
			provider: 'wxpay',
			...res.result.orderInfo
			success (res) {
			  console.log('pay success', res)
			},
			fail (res) {
			  console.error('pay fail', err)
			}
		})
	}
})
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/schema

**Contents:**
- # DB Schema概述
  - # 如何编写DB Schema
- # Schema的一级节点
- # 字段的属性
  - # 属性列表
  - # 字段类型bsonType
  - # 数组字段类型的子类型arrayType
  - # 默认值defaultValue/forceDefaultValue
  - # foreignKey字段外键
    - # 分表

DB Schema是基于 JSON 格式定义的数据结构的规范。

每张表/集合，都有一个表名.schema.json的文件，来描述表的信息、字段的信息。

一个表的简单schema.json示例如下

示例源码如下，请查看 pre > code 标签中的内容

除schema外jql还支持使用js编写schema扩展，在数据的增删改查时触发相应的触发器，详见：DB schema 扩展

MongoDB支持通过 $jsonSchema 操作符 在插入和更新文档时进行结构验证（非空、类型校验等）， $jsonSchema 支持 JSON Schema的草案4，包括core specification 和validation specification 。uniCloud在MongoDB基础上进行了JSON Schema扩展。

编写DB Schema是uniCloud的数据库开发的重要环节。但必须通过JQL操作数据库才能发挥DB Schema的价值。

所以注意，在云函数中使用传统MongoDB API操作数据库时DB Schema不生效。不管在客户端还是云端，都必须使用JQL操作数据库。

如果你的应用可以通过clientDB完成，那么这样将无需编写服务器代码，整体开发效率会极大提升。客户端操作数据库时必须完全编写DB Schema，尤其权限部分。

如果应用的权限系统比较复杂，使用clientDB不如使用云对象方便，也应该编写好除了权限部分以外的其他的schema。这样联表查询、tree查询、默认值、值域校验等其他功能仍然可以方便使用。

具体来说，如自己在云函数中编写权限控制代码，则需要把DB Schema的权限都设为false，在云函数中将操作角色设为admin（通过setuser API），以跳过schema的权限验证。

当然，云函数中代码控制的权限和DB Schema中的权限也可以混合使用，简单权限交由DB Schema处理，复杂权限再编写代码处理。

所以建议开发者编写好schema，无论云端还是前端操作数据库。最多是云函数处理权限时忽略schema中的权限部分。

在HBuilderX中编写schema，有良好的语法提示和语法校验，还可以本地调试，是更为推荐的schema编写方案。

HBuilderX内创建的schema新建和保存时不会自动上传

HBuilderX中运行前端项目，在控制台选择连接本地云函数，或者本地云函数/云对象直接运行，此时本地编写的schema可直接生效，无需上传。方便编写调试。

web控制台上编辑DB Schema保存后是实时在现网生效的，请注意对现网商用项目的影响。

示例源码如下，请查看 pre > code 标签中的内容

properties里的字段列表，每个字段都有很多可以设置的属性，如下：

如果你阅读过数据库入门文档，那么你的服务空间此时应该有表resume，且里面有一条数据。

我们仍以 resume 表为例，除了_id外，该表有6个业务字段：name, birth_year, tel, email, address, intro。

则resume.schema.json按如下编写。

示例源码如下，请查看 pre > code 标签中的内容

schema保存后，可以通过代码测试。注意在uniCloud web控制台修改数据不受schema限制，只有通过JQL操作数据时schema才生效。

我们在前端测试工程里新加一个按钮“添加数据”

示例源码如下，请查看 pre > code 标签中的内容

可以看到，不符合规则的数据无法通过JQL操作入库。可以依次把各个字段的测试值修正为合法格式测试，直到可以正常入库。

成功后，res会返回新增记录的id，也可以在web控制台看到新增的数据。

失败的提示语也可以通过errorMessage自定义。

成功后，再次点击“添加数据”按钮，会发现重复数据插入。避免这种情况需要设置索引，比如将tel字段设为唯一索引。详见

官方推出了openDB开源数据库规范，包括用户表、文章表、商品表等很多模板表，这些模板表均已经内置DB Schema，可学习参考。详见

示例源码如下，请查看 pre > code 标签中的内容

在上述格式中，除了url外，其他均为非必填。

image键是图片的扩展键，除了基本的宽高像素外，开发者可以自己扩展其他键，比如色位。同理video也可以自行扩展。

以resume表为例，新加一个照片字段photo，设为file类型，定义格式如下（省略了其他老字段）：

示例源码如下，请查看 pre > code 标签中的内容

uni-ui组件库中包含组件：<uni-file-picker> 。该组件和file字段的数据库完美搭配。

组件首先选择文件，并上传到uniCloud云存储，在表单提交后将上传文件的地址写入file字段中。详见：https://ext.dcloud.net.cn/plugin?id=4079

DB Schema定义字段类型为file后，可以通过schema2code工具，直接生成上传表单页面，前端页面包含<uni-file-picker>组件，选择、上传、写库一气呵成。详见：schema2code

一个字段如果bsonType是array，那么它可以进一步通过arrayType指定这个数组里每个数组项目的bsonType，值域仍然是所有的字段类型。

比如一个字段存储了多张图片，那么可以设置bsonType为array，然后进一步设置arrayType为file。

以resume表为例，新加一个照片字段photos，设为file类型，定义格式如下（省略了其他老字段）：

示例源码如下，请查看 pre > code 标签中的内容

defaultValue和forceDefaultValue都是默认值，即新增一行数据记录时，如果字段内容未提供，则按默认值填充该字段内容。但2者也有区别，如下：

在实际开发中，forceDefaultValue常用于设置为当前服务器时间、当前登录用户id、客户端ip等。 这些数据都不能通过前端上传，不安全。过去只能在云端写云函数操作。在schema配置后则可以不用写云函数。使用JQL新增数据记录时会自动补齐这些数据。

defaultValue/forceDefaultValue内可以使用固定值，还可以使用预置变量$env，形式如下：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

以resume表为例，新增一个字段create_time，表示记录的创建时间。

该字段的defaultValue指定为服务器时间。新增记录时，若前端不传该字段，则默认为当前服务器时间。若前端传一个指定的值，则以传的值为准。

示例源码如下，请查看 pre > code 标签中的内容

强制默认值forceDefaultValue，指定为当前服务器时间戳。此时前端传任何值均无效，新增记录时一定会变成当前云端时间。

示例源码如下，请查看 pre > code 标签中的内容

在实际业务中，记录的创建时间不能由客户端篡改，比如强制为云端时间。所以这个场景下必须使用forceDefaultValue。

一个复杂的业务系统，有很多张数据表。表与表之间，存在的数据关联。foreignKey用于描述数据关联关系。

比如一个文章系统，至少需要用户表、文章分类表、文章表、评论表。opendb已经包含了这4张表，可以点击链接看这些表的结构：

我们先不展开描述上面这几张表，首先讲解为什么分表、怎么分表。

因为MongoDB的灵活性，理论上可以在用户表[uni-id-users]中新增一个字段articles，在articles下面通过数组来存放该作者的每一遍文章，然后在该文章中再来一个字段comments，存放该文章的每一条评论。

如下，uni-id-users表的数据内容，假使里面有2个用户，zhangsan和lisi，然后lisi写了1篇文章，这篇文章又被zhangsan评论了1条。

示例源码如下，请查看 pre > code 标签中的内容

可以看出，这个uni-id-users表形成了用户、文章、评论的三层嵌套。

虽然MongoDB可以这么嵌套，但实际业务中不该这样设计。会导致查询性能低下甚至某些查询条件无法实现。

数据库是数字系统的底层，它应该清晰有条理，人、文章、评论以及这3者的关系，都应该清晰且不冗余。

MongoDB的嵌套，更多的适用于不会被单独拎出来查询的、记录条数较少的场景。

比如简历表中的工作经历，就可以嵌套。因为工作经历数量较少、且不会出现单独查工作经历而不查人的情况。

但文章表，是一定需要独立的，因为文章数量会非常多，它会单独搜索；

评论表其实不太有单独搜索的需求，它总是伴随指定文章出现。但因为数量会很多，评论也需要分页查询，嵌套在文章表下不利于分页查询。

所以正确的数据库设计，还是分开这几张表。另外很多文章系统都会有文章分类，比如 社会、教育、娱乐、体育、科技...，所以还需要一个文章分类表。

opendb的这4张表，才是正确的分表设计。

可以看到注册用户都在uni-id-users表中，而文章内容在opendb-news-articles表中。一个用户可能写了很多文章，这些文章不会存入uni-id-users表。

既然有了分表的概念，就存在表与表之间关系的概念了。

比如在文章表中，如何存放文章的作者信息？如何表示这篇文章是哪个用户写的？是存放作者的用户名吗？

实际上，文章表中的作者字段，也就是user_id字段，存放的是用户表中的这个作者的_id字段的值。_id是uniCloud数据库每张表的每个记录都有的唯一字段。

可以看下用户表uni-id-users和文章表opendb-news-articles具体数据，直观感受下：

uni-id-users用户表，还是假使里面有2个作者，zhangsan和lisi

示例源码如下，请查看 pre > code 标签中的内容

opendb-news-articles文章表，里面只有1篇文章，这篇文章是 lisi 写的，所以在字段user_id中存的就是60b9315801033700011ba9ed，这就是uni-id-users表中 lisi 对应的 _id

示例源码如下，请查看 pre > code 标签中的内容

只要user_id这个关联关系映射起来，数据就清晰且完整了。

并不需要在文章表opendb-news-articles存放作者的用户名、昵称、头像、注册时间甚至密码，只需要存它的user_id，就精准、最小冗余的表达数据关系。

当然也有的系统设计为了减少联表查询而在文章表里冗余存放作者昵称和头像，是否使用冗余可以视需求而定，但一定需要用user_id来做数据表的关联。

上面显示的是2个表的数据内容，但回到 DB Schema 中，如何在schema中表达这种关联关系？那就是foreignKey，外键。

文章表opendb-news-articles的 DB Schema 中的user_id字段的描述如下：

示例源码如下，请查看 pre > code 标签中的内容

上面的重点，就在这个foreignKey，它的前半部分是另一张表的表名，中间用.分割，后半部分是另一张表的字段名。

它代表文章表这个user_id字段，在关系上实质指向uni-id-users表的_id字段。也就是文章表的user_id字段里存的值，其实是源自uni-id-users表的_id字段里的值。

注意不要搞反，并不是在uni-id-users表的schema的_id字段里配foreignKey。uni-id-users表的_id字段是原值，不引用自任何地方。而是在其他引用uid的字段来配。

同样，评论表opendb-news-comments 的schema里，

配置foreignKey，除了清晰描述数据关系，它最大的作用是联表查询。

JQL没有像SQL那样提供了join、leftjoin、innerjoin这些语法，只需要配置好数据关系，配好foreignKey，查询时就可以自动联表查询。

在传统关系型数据库中，tree是很难表达的，只有oracle这种商业数据库提供了tree查询。其他关系型数据库需要开发者通过复杂的代码实现tree查询。

在MongoDB中，虽然自身天然支持tree，但实际业务中并不会使用MongoDB的json嵌套方式来描述tree。

比如部门tree，部门可以动态的新增、删除、改名、挪动层级。实际上每个部门，在部门表里的数据仍然是一条独立的行数据记录，并不是一条记录里无限嵌套下去。

如部门表，里面有2条数据，一条数据记录是“总部”，另一条数据记录“一级部门A”

示例源码如下，请查看 pre > code 标签中的内容

除非你的部门就这2个，永远不变。否则就不该使用上面的做法。

示例源码如下，请查看 pre > code 标签中的内容

在"一级部门A"的parent_id中，值为5fe77207974b6900018c6c9c，它其实就是"总部"的_id。

那么在 DB Schema 中如何表达这种关系呢？就要使用parentKey。

部门表opendb-department 的schema中，将字段parent_id的"parentKey"设为"_id"，即指定了数据之间的父子关系，如下：

示例源码如下，请查看 pre > code 标签中的内容

parentKey将数据表不同记录的父子关系描述了出来。一个字段A的属性设置了parentKey并指向另一个字段B，那么这个A的值，就一定等于B的值。

使用parentKey描述了字段父子关系后，就可以通过JQL的getTree方便的做tree查询了。因内容较多，详见

DB Schema提供了一套完善的字段值域描述规则，并且自动进行数据入库校验，不符合规则的数据无法写入数据库。

注意只有要对数据库写入内容时（新增记录或修改记录）才涉及字段值域的校验问题。读与删不涉及。

DB Schema里的字段值域校验系统由4部分组成：

在schema一级节点的required中，可以以数组的方式填入多个字段名称。比如以下示例将name字段设为必填

示例源码如下，请查看 pre > code 标签中的内容

一个字段的required，和字段的其他规则的关系如下：

以下面的代码为例，如果不传name的值可以通过校验；如果传了name则要求name最小长度为2，否则校验失败

示例源码如下，请查看 pre > code 标签中的内容

其中format的url格式补充说明如下：

http:// | https:// | ftp:// 开头, // 后必须包含一个 .(localhost除外)

可以在resume表中增加一个email字段，使用format来约束其格式。

示例源码如下，请查看 pre > code 标签中的内容

例如: 验证手机号 "pattern": "^\\+?[0-9-]{3,20}$"

示例源码如下，请查看 pre > code 标签中的内容

enum，即枚举。一个字段设定了enum后，该字段的合法内容，只能在enum设定的候选数据项中取值。HBuilderX 3.7.13移除校验数据时enum最多只可以枚举500条的限制。

比如给resume表增加一个性别字段，合法值域只能是“0”、“1”、“2”中的一个。

示例源码如下，请查看 pre > code 标签中的内容

字段gender设成这样后，插入或修改的数据如果不是 0 或 1 或 2，就会报错，无法插入或更新数据。

通过schema2code生成前端表单页面时，带有enum的字段会生成 picker 组件。该组件在界面上渲染时会生成“1、2、3”这3个候选的复选框。所以一般不推荐使用简单数组，而是推荐下面的 支持描述的数组。

仍然使用性别字段举例，合法值域只能是“0”、“1”、“2”中的一个。但通过schema2code生成前端表单页面时，该字段会生成uni-data-checkbox组件，该组件在界面上渲染时会生成“未知”、“男”、“女”这3个候选的复选框。

示例源码如下，请查看 pre > code 标签中的内容

这种带描述的方式，让schema可读性提高，同时也让schema2code生成的前端界面可用性更高。

对于候选比较少的情况，schema2code使用需要弹出一次的picker未必合适。如果想在界面中平铺候选，比如 男、女、未知 直接显示在表单中，此时可以在schema的componentForEdit属性中改用uni-data-checkbox组件 来表达性别选择。

一个字段的合法值域，可以是从另一个数据查询而来。也即，在enum中可以配置JQL查询语句。

这种方式需要搭配foreignKey来使用，也就是需要关联另一个表

在opendb中有一个民族表opendb-nation-china ，里面存放了中国的56个民族。

我们要在resume表中加一个民族字段，就应该从这个opendb-nation-china表取值。

在项目根目录uniCloud/database点右键，新建schema，选择opendb-nation-china

这种opendb表的预置数据，需要上传schema到云端，才会添加到数据库中。所以需要对这个opendb-nation-china.schema.json点右键，上传 DB Schema

就可以uniCloud web控制台创建，此时会自动入库数据，但需要对项目根目录uniCloud/database点右键->下载 DB Schema，才可以在本地调试时使用。

设置nation字段的外键"foreignKey": "opendb-nation-china.name"。民族比较简单，这里我们直接取了民族表的汉字名称为关联key，没有取数据库ID。

示例源码如下，请查看 pre > code 标签中的内容

这样客户端如果传上来一个不在opendb-nation-china表里的民族名称，是无法入库的。

通过schema2code生成前端表单页面时，该字段会生成 picker 组件，该组件被点击后，会弹出候选项，这些候选项都是从民族表中查询数据并显示的。

除了普通的二维数据表，enum还支持tree型数据。即enumType为tree。

在opendb中有一个城市表opendb-city-china ，里面存放了中国的各个城市。城市是按 省、市、区 分三级的树形数据。

在resume表中，有一个city字段，其合理的字段规则应该是从opendb-city-china表取值，

设置enumType为"tree"，代表enum里的数据为树形结构，比如下面的例子，代表opendb-city-china表以getTree方式查询。在schema2code时，可自动生成多级级联选择组件，详见

示例源码如下，请查看 pre > code 标签中的内容

是否将字符串两边空格trim掉。仅对string类型字段生效。

trim的优先级，高于字符串的其他验证规则，比如format、pattern、minLength、validateFunction、fileRules。配置trim后，JQL引擎会首先将字符串trim后再交给其他验证系统验证。

配置trim后，schema2code生成的前端页面中的输入框也将自动trim用户的输入内容，然后再提交云端。

以resume表为例，name字段有minLength为2的限制，假使插入name的值为“a ”，由于a后面的空格会先被trim掉，长度变成1，导致这个数据无法被写入数据库。

示例源码如下，请查看 pre > code 标签中的内容

自HBuilderX 3.1.0起，支持schema内配置一级节点fieldRules对字段之间的关系进行约束和校验。当然只校验一个字段也可以。

fieldRules的写法等同JQL的where写法（也可以使用各种数据库运算方法），参考：JQL where

fieldRules内配置如下，数组内可以配置多个rule，每个rule都有rule表达式、错误提示语、运行兼容环境这3部分。

示例源码如下，请查看 pre > code 标签中的内容

rule表达式，是一组js，返回值必须为true或false。返回false则触发提示错误，错误提示显示的是errorMessage的内容。

上述配置中，create_date、end_date为字段名称。schema内也支持写字段操作方法，如add方法。

例：在todo表内可以使用fieldRules限制end_date大于create_date

示例源码如下，请查看 pre > code 标签中的内容

上述示例中，create_date为必填项，只需限制end_date存在时大于create_date即可

当属性配置不满足需求，需要写js函数进行校验时，使用本功能。（当然也可以使用schema.ext.js来替代）

对validateFunction目录右键，还可以上传和下载validateFunction，和uniCloud web控制台进行同步。

示例源码如下，请查看 pre > code 标签中的内容

在HBuilderX中编写好validateFunction后，按Ctrl+u可以快捷上传validateFunction到uniCloud云端。

编写扩展校验函数后，在表结构 schema 中确定要配置的字段，在该字段的validateFunction属性上，配置上面编写的扩展校验函数的名称。

如下例中，当name字段的内容要入库前，就会触发执行 "checkabc" 这个 扩展校验函数 。如果"checkabc"校验没有返回true，则该次数据库操作会失败。

validateFunction 类型为字符串时，云端和客户端同时生效

示例源码如下，请查看 pre > code 标签中的内容

validateFunction 类型为对象时，可配置客户端同不生效，云端仍然生效

示例源码如下，请查看 pre > code 标签中的内容

提示：如果配置了 "client": false 客户端也可以在生成的代码中改为自己的校验函数，此时客户端的校验仍然生效，客户端对应的校验文件目录为 js_sdk/validator/collection， collection为表名，非固定值

扩展校验函数是服务空间级的，一个扩展校验函数可以被这个服务空间下的任意表中的任意字段引用。

扩展校验函数里的代码是可以联网的。一个常见场景是内容的敏感词过滤，可以将内容提交到三方校验服务里，如果校验通过再入库。

不建议在扩展校验函数里编写大量的代码，会影响性能。

扩展校验函数的默认运行环境与普通云函数的环境相同，可以调用云函数里可用的各种API。 * 如果要连接外网，要调用uniCloud.httpclient； * 如果要调用数据库，需使用云函数里操作数据库的方式，即不支持JQL，详见

但是，在schema2code中，扩展校验函数也会被生成到前端页面的校验规则里。

也就是说，如果使用schema2code生成前端页面，那么写扩展校验函数需要多一层注意。

比如调用了uniCloud.httpclient这样在前端并不存在的API时，前端的表单校验会出错。

此时就需要在扩展校验函数中多写一个if判断，避免undefined的问题。

示例源码如下，请查看 pre > code 标签中的内容

schema.ext.js是schema.json的扩展和补充，它可以以编程的方式对数据的增删改查进行监听，然后执行任意操作。所以同样可以用于字段的值域校验。

schema.ext.js与validator function的区别是，validator function是针对某一个字段的控制，返回布尔值。而schema.ext.js是对整个表的自由编程。

schema.ext.js篇幅较长，另见schema.ext.js

数据不符合schema配置的规范时，无法入库，此时会报错。

uniCloud有一些基本错误提示语的格式化，如需自定义错误提示语，就需要使用本功能，根据errorMessage的定义报出错误提示。

errorMessage支持字符串，也支持json object。类型为object时，可定义多个校验提示。

{} 为占位符，可在其中引用已有属性，如title、label等。

示例源码如下，请查看 pre > code 标签中的内容

从示例可以看出，errorMessage支持配一条，也支持根据不同的错误类型配不同的errorMessage。

“数据库中某字段值不能在多条记录中重复”，这个需求一般不是在字段值域校验里实现，而是在数据库索引里配置该字段为唯一索引。详见

可以在web控制台配置索引，db_init.json也可以创建索引。注意如果数据库中多条记录中该字段已经有重复内容，那么设该字段为唯一索引时会报错，需先把重复数据去掉。

DB Schema的数据权限系统，是为JQL设计的，尤其clientDB强依赖这套权限系统。因为客户端是无法信任的，没有缜密的权限系统，会导致客户端任意改动云数据库内容。

在过去，开发者需要在后端写代码来处理权限控制，但实际上有了DB Schema和uni-id后，这种权限控制的后台代码就不用再写了。

只要配好DB Schema的权限，放开让前端写业务即可。配置里声明不能读写的数据，前端就无法读写。

DB Schema的permission规则，分为两部分，一边是对操作数据的指定，一边是对角色的指定，规则中对两者进行关联，匹配则校验通过。

注意：如果登录用户是uni-id的admin角色，即超级管理员，则不受DB Schema的配置限制的，admin角色拥有对所有数据的读写权限。

例如在uniCloud admin等管理端系统，只要使用admin用户登录就可以在前端操作数据库。

在更新云端DB Schema时，如果发现服务空间下没有uni-id公共模块，会自动安装uni-id。如果服务空间已经存在uni-id，则不会再自动安装。此时需要注意及时升级uni-id，避免太老的uni-id有兼容问题。(从HBuilderX 3.5起，改为uni-id-common公共模块)

表级控制，包括增删改查四种权限，分别称为：create、delete、update、read。（注意这里使用的是行业通用的crud命名，与操作数据库的方法add()、remove()、update()、get()在命名上有差异，但表意是相同的）

HBuilderX 3.1.0起还新增了count权限，即是否有权对该表进行统计计数。

所有的操作的默认值均为false。也就是不配置permission代表不能操作数据库（角色为admin用户例外）。

例如一个user表，里面有_id、name、pwd等字段，该表的DB Schema如下，代表前端用户可读（包括游客），但前端非admin用户不可新增、删除、更新数据记录。

示例源码如下，请查看 pre > code 标签中的内容

permission的字段级控制，包括读写两种权限，分别称为：read、write。

也就是对于一个指定的字段，可以控制什么样的角色可以读取该字段内容，什么样的角色可以修改写入字段内容。

以上述的user表为例，假如要限制前端禁止读取age字段，那么按如下配置，在字段age下面再写permission节点，设定read为false。

示例源码如下，请查看 pre > code 标签中的内容

按上述配置，前端查询数据时，如果不包含age字段，仍然可以查询。但如果查询请求包含age字段，该请求会被拒绝，提示无权访问。

子级会继承父级的权限，即需要同时满足父级权限以及本节点权限，方可操作此节点。例如上述schema中如果配置表级read权限为false，在为name设置read权限为true的情况下，name字段仍不可读

如果字段的bsonType配置为password，则clientDB完全不可操作此字段（即使是admin用户也不可以在客户端读写）。

示例源码如下，请查看 pre > code 标签中的内容

DB Schema提供了一个内置变量doc，表示要意图操作的数据记录。并支持用各种表达式来描述指定的记录。

仍然以user表举例，假使该表有个字段叫status表示用户是否被禁用。status是bool值，true代表用户状态正常，false代表被禁用。

然后有个需求，JQL只能查用户状态正常的用户信息，禁用用户信息无法查。那么schema配置如下，表级控制的read节点的值不再是简单的true/false，而是变成一个表达式："doc.status==true"

示例源码如下，请查看 pre > code 标签中的内容

根据这个配置，如JQL查询user表的所有数据，则会报权限校验失败；如JQL查询里在where条件里声明了只查询status字段为true的数据，则查询会放行。

除了上述例子提到的doc变量，事实上DB Schema的权限规则支持很多变量和运算符，可以满足各种配置需求。

我们继续使用user表举例，目前需求如下，前端用户如果登录，那么该用户可以修改自己的name字段。此时需要在schema中配置name字段的permission为"write":"(doc._id == auth.uid)"

示例源码如下，请查看 pre > code 标签中的内容

根据这个配置，如前端应用已经登录，且登录的用户发起修改自己的name的请求，则允许修改。其他修改数据请求则会被拒绝。

要分清 数据权限permission 和 字段值域校验validator 的区别。

在权限规则的变量中只有数据库中的数据doc，并没有前端提交的待入库数据data。所以如果要对待入库的数据data做校验，应该在字段值域validator中校验，而不是在权限permission中校验。

如果想获取和判断目标数据记录doc之外的其他数据，则需要使用get方法，见下一章节。

forceDefaultValue属于数据校验的范畴，在数据写入时生效，但是如果配置forceDefaultValue为{"$env": "uid"}也会进行用户身份的校验，未登录用户不可插入数据。

例如在news表新增一条记录，权限需求是“未登录用户不能创建新闻”，其实不需要在news表的create权限里写auth.uid != null。只需把news表的uid字段的forceDefaultValue设为"$env": "uid"，create权限配置为true即可，未登录用户自然无法创建。当然实际使用时你可能需要更复杂的权限，直接使用true作为权限规则时务必注意

在schema中使用uni-id的permission和role，首先需要在uniCloud admin中创建好权限，然后创建角色并给该角色分配权限，最后创建用户并授权角色。

这样用户登录后，uniCloud会自动分析它的permission和role，在schema里编写的关于permission和role的限制也可以一一对应上，进行有效管理。

admin中创建权限、角色和用户授权，另见文档

权限规则内置了doc变量，但只能用于要操作的数据表的判断，如果要获取其他表的数据做判断就需要get方法了。

权限规则内通过get方法，根据id获取数据库中的数据。get方法接收一个字符串作为参数，字符串形式为database.表名.记录ID

例如有个论坛，要求用户积分大于100分才可以发帖。那么帖子表的create权限应该配成：

示例源码如下，请查看 pre > code 标签中的内容

使用get方法时需要注意get方法的参数必须是唯一确定值，例如schema配置的get权限如下：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

非jql不会走权限校验，jql报了权限校验未通过从以下几点进行检查

schema.json是一个json方式的配置，配置的特点是简单易用，但无法编程。

当出现配置难以满足的需求，比如复杂的数据权限校验规则、复杂的字段值域校验规则，此时应当使用编程的方式来解决。

这就是 scheme.js。每个表都有一个schema.json和一个schema.ext.js（可选）。

在schema.ext.js里可以监听数据的增删改查，可自由做前置校验、前置数据加工或后置加工，可引用扩展库和公共模块。

因篇幅较多，请另见数据库schema.ext.js触发器

再次强调，schema.json和schema.ext.js的生效前提，均是JQL。使用传统MongoDB写法无法执行这些。

DB Schema里有大量的信息，其实有了这些信息，前端将无需自己开发表单维护界面，uniCloud可以自动生成新增、修改、列表、详情的前端页面，以及admin端的列表、新增、修改、删除全套功能。

因内容较长，请另见文档schema2code

**Examples:**

Example 1 (json):
```json
{
	"bsonType": "object", // 固定节点
	"description": "该表的描述",
	"required": [], // 必填字段列表
	"properties": { // 该表的字段清单
		"_id": { // 字段名称，每个表都会带有_id字段
			"description": "ID，系统自动生成"
			// 这里还有很多字段属性可以设置
		},
		"field2": { // 字段2，每个表都会带有_id字段
			"description": ""
			// 这里还有很多字段属性可以设置
		}
	}
}
```

Example 2 (json):
```json
{
	"bsonType": "object", // 固定节点
	"description": "该表的描述",
	"required": [], // 必填字段列表
	"properties": { // 该表的字段清单
		"_id": { // 字段名称，每个表都会带有_id字段
			"description": "ID，系统自动生成"
			// 这里还有很多字段属性可以设置
		},
		"field2": { // 字段2，每个表都会带有_id字段
			"description": ""
			// 这里还有很多字段属性可以设置
		}
	}
}
```

Example 3 (json):
```json
{
	"bsonType": "object", // 固定节点
	"description": "表的描述",
	"required": [], // 必填字段
	"permission": {
		"read": false, // 前端非admin的读取记录权限控制。默认值是false，即可以不写。可以简单的true/false，也可以写表达式
		"create": false, // 前端非admin的新增记录权限控制。默认值是false，即可以不写。可以简单的true/false，也可以写表达式
		"update": false, // 前端非admin的更新记录权限控制。默认值是false，即可以不写。可以简单的true/false，也可以写表达式
		"delete": false, // 前端非admin的删除记录权限控制。默认值是false，即可以不写。可以简单的true/false，也可以写表达式
		"count": false // 前端非admin的求数权限控制。默认值是true，即可以不写。可以简单的true/false，也可以写表达式
	},
	"properties": { // 表的字段清单
		"_id": { // 字段名称，每个表都会带有_id字段
			"description": "ID，系统自动生成"
			// 这里还有很多字段属性可以设置
		}
	},
	"fieldRules":[
		// 字段之间的约束关系。比如字段开始时间小于字段结束时间。也可以只校验一个字段。支持表达式
	]
}
```

Example 4 (json):
```json
{
	"bsonType": "object", // 固定节点
	"description": "表的描述",
	"required": [], // 必填字段
	"permission": {
		"read": false, // 前端非admin的读取记录权限控制。默认值是false，即可以不写。可以简单的true/false，也可以写表达式
		"create": false, // 前端非admin的新增记录权限控制。默认值是false，即可以不写。可以简单的true/false，也可以写表达式
		"update": false, // 前端非admin的更新记录权限控制。默认值是false，即可以不写。可以简单的true/false，也可以写表达式
		"delete": false, // 前端非admin的删除记录权限控制。默认值是false，即可以不写。可以简单的true/false，也可以写表达式
		"count": false // 前端非admin的求数权限控制。默认值是true，即可以不写。可以简单的true/false，也可以写表达式
	},
	"properties": { // 表的字段清单
		"_id": { // 字段名称，每个表都会带有_id字段
			"description": "ID，系统自动生成"
			// 这里还有很多字段属性可以设置
		}
	},
	"fieldRules":[
		// 字段之间的约束关系。比如字段开始时间小于字段结束时间。也可以只校验一个字段。支持表达式
	]
}
```

---

## # uni-ai开发文档

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-ai.html

**Contents:**
- # uni-ai开发文档
- # API
  - # 获取LLM实例
  - # 对话
    - # 简单示例
    - # 流式响应
  - # AI多媒体能力
    - # 创建AI多媒体实例
    - # 创建图片生成任务
    - # 获取图片生成结果

新增于HBuilderX正式版 3.7.10+， Alpha版 3.7.13+。

HBuilderX 3.8.5+支持在本地调试云函数时使用uni-ai计费网关

使用低版本HBuilder，只能上传到uniCloud云端联调。因为低版本的uniCloud本地运行插件不支持uni-ai。云端和本地扩展库差异参考：云端和本地扩展库差异

ai作为一种云能力，相关调用被整合到uniCloud中。

如您的服务器业务不在uniCloud上，可以把云函数URL化，把uni-ai当做http接口调用。

在实际应用中，大多数场景是直接使用uni-ai-chat和uni-cms的ai功能，这些开源项目已经把完整逻辑都实现，无需自己研究API。

ai能力由uni-cloud-ai扩展库提供，在云函数或云对象中，对右键配置uni-cloud-ai扩展库。如何使用扩展库请参考：使用扩展库

如果HBuilderX版本过低，在云函数的扩展库界面里找不到uni-ai。

注意uni-ai是云函数扩展库，其api是uniCloud.ai，不是需要下载的三方插件，它是一个底层能力。 而uni-ai-chat和uni-cms等开源项目，是需要在插件市场下载的。

LLM，全称为Large Language Models，指大语言模型。

LLM的主要特点为输入一段前文，可以推导预测下文。

LLM不等于ai的全部，除了LLM，还有ai生成图片等其他模型。

用法：uniCloud.ai.getLLMManager(Object GetLLMManagerOptions);

注意需在相关云函数或云对象中加载uni-cloud-ai使用扩展库，否则会报找不到ai对象。

在2023年06月15日前，您不填写相关apiKey时可以免费使用uni-ai的LLM能力。但6月15日起需配置自己的apiKey或使用uni-ai计费网关，否则无法使用。详见uni-ai计费老用户升级指南 2023年07月25日非uni-ai计费网关调用百度接口由内测接口调整为文心千帆大模型接口 ，HBuilderX本地调试自HBuilderX 3.8.12起支持。新接口支持流式响应。

参数说明GetLLMManagerOptions

大语言模型的推理需要消耗很高的GPU算力，调用大模型需要在模型厂商处注册账户和付费。

您可以自行去大模型厂商处注册并填写相应的apiKey的参数。也可以通过DCloud来购买，即使用uni-ai计费网关。

uni-ai计费网关使用门槛低，并且可以一处充值，多模型体验。您无需在多个大模型厂商处申请，只需向DCloud购买token套餐，即可体验各种大模型的效果。

uni-ai计费网关的token计费单价与大模型厂商的定价相同，支持开具发票。

uni-ai作为一个国际化业务，支持国内外各种开发者面向国内外各种用户开发应用。 但开发者务必需注意您的应用是否符合当地政府监管要求、是否满足大模型厂商的限制政策。比如中国的大模型目前只能在大陆地区面向中国国籍用户使用，而国外的模型也有类似的区域限制。在uniCloud web控制台开通uni-ai计费网关时，您需要同意相关许可协议。

uni-ai计费网关目前支持付费使用七牛云提供的大模型服务和大模型厂商minimax，以及微软与openai合作提供的基于azure的ChatGPT3.5（与openai的ChatGPT3.5一致）。

在云函数或云对象中编写如下代码调用LLM服务：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

在您使用uni-ai计费网关后，且在云函数代码中做好配置后。您可以：

使用uni-ai计费网关时，在云函数url化、定时触发、云函数单实例多并发，这3个场景需要传递客户端appId，即您应用的manifest.json里的appid。

如果是在HBuilder内直接运行云函数（非客户端联调调用）也无法获取appId，此时可参考此文档进行参数模拟：模拟客户端类型

云函数无法直接连通openai的服务器，您需要自行配置代理。如果使用的代理需要用户名和密码，请在代理地址中加入用户名和密码，例如：username:password@host:port。

uni-ai在请求openai时会自动将openai的域名替换为配置的代理域名或ip，一般的反向代理服务器均可满足此需求。

示例源码如下，请查看 pre > code 标签中的内容

对话接口响应一般比较慢，建议将云函数超时时间配置的长一些，比如30秒（客户端访问云函数最大超时时间：腾讯云为30秒，阿里云为60秒）。如何配置云函数超时时间请参考：云函数超时时间

本地运行云函数超时时间默认为10秒，超时将停止执行云函数，建议在本地调试时也将超时时间调大一些，避免调试时频繁超时。云函数本地超时时间设置

用法：llmManager.chatCompletion(Object ChatCompletionOptions)

参数说明ChatCompletionOptions

需注意messages末尾有个s，它是数组，而不是简单的字符串。其中每项由消息内容content和角色role组成。

示例源码如下，请查看 pre > code 标签中的内容

当开发者需要为用户的场景设置背景时，则需在云端代码写死system，而用户输入的问题则被放入user中，然后一起提交给LLM。

开发者可以在system里限制对话背景，防止ai乱答问题。然后给用户提供输入框，假使用户咨询了：“谣言传播多少人可以定罪？”，那么拼接的message就是：

示例源码如下，请查看 pre > code 标签中的内容

对于不支持system的情况，如baidu，只能把system对应的内容写到第一条user信息内，也可以达到一定范围内的控制效果。

注意：对于法律、医学等专业领域需要准确回答的，建议使用gpt-4模型。其他模型更适合闲聊、文章内容生成。

assistant这个角色的内容，是ai返回的。当需要持续聊天、记忆前文时，需使用此角色。

因为LLM没有记忆能力，messages参数内需要包含前文，LLM才能记得之前聊天的内容。

以下的messages示例，是第二轮ai对话时发送的messages的示例。在这个示例中，第一个user和assistant的内容，是第一轮ai对话的聊天记录。 最后一个user是第二轮对话时用户提的问题。

因为用户提问的内容“从上述方法名中筛选首字母为元音字母的方法名”，其中有代词“上述”，为了让ai知道“上述”是什么，需要把第一轮的对话内容也提交。

示例源码如下，请查看 pre > code 标签中的内容

在持续对话中需注意，messages内容越多则消耗的token越多，而LLM都是以token计费的。

token是LLM的术语，ai认知的语言是经过转换的，对于英语，1个token平均是4个字符，大约0.75个单词；对于中文，1个汉字大约是2个token。

如何在节省token和保持持续对话的记忆之间平衡，是一个挺复杂的事情。开发者需在适合时机要求ai对上文进行总结压缩，下次对话传递总结及总结之后的对话内容以实现更长的对话。

DCloud在uni-ai-chat 和uni-cms 中， 已经写好了这些复杂逻辑。开发者直接使用DCloud封装好的开源项目模板即可。

在上述例子中，还可以看到一种有趣的用法，即要求ai以数组方式回答问题。这将有利于开发者格式化数据，并进行后置增强处理。

每个AI Provider可以有多个model，比如对于openai，ChatGPT的模型是gpt-3.5-turbo，而gpt-4的模型就是gpt-4。不同模型的功能、性能、价格都不一样。

也有一些AI Provider只有一个模型，此时model参数可不填。

如果您需要非常精准的问答，且不在乎成本，推荐使用gpt-4。如果是普通的文章内容生成、续写，大多数模型均可胜任。

openai gpt-3.5-turbo: 4097

azure gpt-3.5-turbo: 8192

abab4-chat、abab5-chat: 4096

deepseek-chat、deepseek-reasoner: 8192

baidu文心千帆最后一个message的content长度（即此轮对话的问题）不能超过2000个字符；如果messages中content总长度大于2000字符，系统会依次遗忘最早的历史会话，直到content的总长度不超过2000个字符

tokensToGenerate指生成的token数量限制，即返回的文本对应的token数量不能超过此值。注意这个值不是总token。

注意此值和传入messages对应的token数量，两者相加不可大于模型最大上下文token数。如果messages对应的token数为1024，当传递的tokensToGenerate参数大于（模型最大上下文token数-1024）时接口会抛出错误。

使用minimax时默认最多生成512个token的结果，也就是返回结果不会很长。如有需求请自行调整此值。

自行设置apikey调用azure接口时需要传deploymentId，使用uni-ai计费网关访问azure服务时需要传递model而不是deploymentId。目前通过uni-ai计费网关调用azure接口仅支持gpt-3.5-turbo这一个模型。

deepseek-reasoner模型是deepseek的推理模型，在正式回答之前会生成思考过程，用于推理、解释、问答等场景。

deepseek-reasoner的输出 token 数包含了思维链和最终答案的所有 token。

在你的云函数中加载uni-cloud-ai扩展库，写下如下代码，ctrl+r运行，即可调用ai返回结果。

示例源码如下，请查看 pre > code 标签中的内容

如果你之前未使用过uniCloud，后续有专门的新手指南章节。

新增于HBuilderX正式版 3.7.10+， alpha版 HBuilderX 3.8.0+。

uni-ai chatCompletion接口支持传sseChannel参数的用法云端支持新增于2023年6月15日，HBuilderX 3.8.5+支持在本地调试云函数时使用此用法。使用uni-ai计费网关流式响应时，sseChannel参数必填

访问AI聊天接口时，如生成内容过大，响应时间会很久，前端用户需要等待很长时间才会收到结果。

实际上AI是逐渐生成下一个token的，所以可使用流式响应，类似不停打字的打字机那样，让前端用户陆续看到AI生成的内容。

以往云函数只有return的时候，才能给客户端返回消息。在流式响应中，需要云函数支持sse，在return前给客户端一直发送通知。

uniCloud的云函数，基于uni-push2提供了sse通道，即云函数请求中的中间状态通知通道。

在调用chatCompletion接口时传递参数stream: true即可开启流式响应。使用uni-ai计费网关时还需要传递sseChannel才可以使用流式响应。

关于使用uni-ai计费网关时使用流式响应的说明

流式响应需要云端持续从服务商接收数据并发送给客户端，这需要云函数一直保持运行（云函数无法一直保持运行，详情参考：超时时间）。如果使用uni-ai计费网关则无需云函数保持运行，在请求发送给DCloud服务器后DCloud服务器会使用推送通道将结果通知给客户端，而云函数可以再继续处理下一个请求或者直接休眠，从而节省大量云函数资源（GBs）。

注意，以上事件属于stream对象，不要和sseChannel的事件搞混了，云端调用sseChannel.write客户端就需要使用sseChannel.on('message')进行接受，例如sseChannel并没有optimizedMessage事件。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

DCloud提供了开源的uni-ai-chat，对流式响应进行了前后端一体的封装，使用更简单，参考：uni-ai-chat

用法：uniCloud.ai.getMediaManager(Object GetMediaManagerOptions);

注意需在相关云函数或云对象中加载uni-cloud-ai使用扩展库，否则会报找不到ai对象。

参数说明GetMediaManagerOptions

示例源码如下，请查看 pre > code 标签中的内容

用法：mediaManager.imageGeneration(Object ImageGenerationOptions)

参数说明ImageGenerationOptions

百度v1接口（AI作画-基础版）支持的风格：探索无限、古风、二次元、写实风格、浮世绘、low poly 、未来主义、像素风格、概念艺术、赛博朋克、洛丽塔风格、巴洛克风格、超现实主义、水彩画、蒸汽波艺术、油画、卡通画

百度v2接口（AI作画-高级版）不支持传风格，如需指定风格可尝试在提示词内指定

百度v1接口支持以下分辨率：10241024、10241536、1536*1024

百度v2接口支持以下分辨率：512512、640360、360640、10241024、7201280、1280720

示例源码如下，请查看 pre > code 标签中的内容

用法：mediaManager.getGeneratedImage(Object GetGeneratedImageOptions)

参数说明GetGeneratedImageOptions

百度v1接口支持的状态为：'RUNNING'（任务执行中）、'SUCCESS'（任务成功）;

百度v2接口支持的状态为：'INIT'（任务创建中）、'WAIT'（任务等待中）、'RUNNING'（任务执行中）、'FAILED'（任务失败）、'SUCCESS'（任务成功）;

参数securityCheckResult说明

审核状态有以下几种： 'block'（违规）、'review'（需要人工核查）、'pass'（通过审核）

示例源码如下，请查看 pre > code 标签中的内容

新增于HBuilderX 4.71，计费网关（七牛云）新增于HBuilderX 4.75

为了保证在前端调用大模型时不暴露服务商的apiKey信息，uni-ai提供了获取临时鉴权 token 接口。 前端调用此接口获取临时 token 后，使用临时 token 调用服务商的api。

通过使用临时鉴权 token，可以避免在流式返回过程中云函数持续运行带来的资源消耗，将请求直接转发到服务商，大大降低云函数的运行成本。

此接口目前仅支持阿里云百炼、计费网关（七牛云）

用法：llmManager.getTempToken()

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

在调用uni-cloud-ai提供的api时，如果出现错误，接口会将错误对象抛出。如需处理此类错误需对错误进行捕获

示例源码如下，请查看 pre > code 标签中的内容

错误码：60000，错误信息："A network error occurred while requesting xxx"

请求服务商接口时遇到网络错误，如果是请求openai接口请注意需要使用代理，如果使用了代理仍遇到此错误，请检查代理连通性是否有问题

错误信息："certificate has expired"

请参考文档：云函数通过https访问其他服务器时出现“certificate has expired”

如之前未使用过uni-app，那请重头学起。uni-app官网

如了解uni-app，但未使用过uniCloud。请参考本章节继续。

首先注册开通uniCloud，登录https://unicloud.dcloud.net.cn/ ，创建一个服务空间。

在uni-app项目点右键创建uniCloud环境，关联之前创建的服务空间。

在项目下uniCloud目录右键，新建云函数

填写云函数名称，比如ai-demo。此云函数需要调用uni-cloud-ai扩展库，所以需点击添加公共模块或扩展库依赖按钮。

找到uni-cloud-ai勾选，点击确认，创建云函数

示例源码如下，请查看 pre > code 标签中的内容

如果不从客户端获取参数，直接在云函数里写messages，可以在云函数中直接按Ctrl+R（或工具栏的运行按钮），在本地运行云函数。

还可以断点调试云函数，详见uniCloud运行调试教程

注意uni-app客户端连接uniCloud不是通过uni.request。如果调用云函数是uniCloud.callFunction。（如调用云对象是uniCloud.importObject）

示例源码如下，请查看 pre > code 标签中的内容

运行客户端项目，比如运行到web浏览器，即可联调客户端和云端。

上述代码只是最简示例，真正的多轮聊天需要的代码较多较复杂，推荐使用现成的uni-ai-chat或uni-cms。

官方的uni-ai-chat、uni-cms等项目一般不使用云函数，而是使用云对象。想看懂这些项目源码，需要了解云对象

如需在非uniCloud的传统服务器调用uni-ai，需要先在uniCloud上创建一个云函数或云对象，加载uni-cloud-ai扩展库，编写上述uni-ai的调用代码。

然后将云函数或云对象进行URL化，转成http接口，详见

注意如果使用URL化后，将无法使用stream流式输出。

如果在您的传统服务器和uniCloud云函数之间需要建立安全通信机制，可使用s2s公共模块，详见

大语言模型的推理需要消耗很高的GPU算力，调用大模型需要在模型厂商处注册账户和付费。

您可以自行去大模型厂商处注册并填写相应的apiKey的参数。也可以通过DCloud来购买，即使用uni-ai计费网关。

在2023-06-15前，您不填写相关apiKey时可以免费使用uni-ai的LLM能力。但6月15日起需配置自己的apiKey或使用uni-ai计费网关，否则无法使用。

uni-ai计费网关使用门槛低，并且可以一处充值，多模型体验。您无需在多个大模型厂商处申请，只需向DCloud购买token套餐，即可体验各种大模型的效果。

uni-ai计费网关的token计费单价与大模型厂商的定价相同，支持开具发票。

uni-ai计费网关支持调用七牛云大模型服务（支持模型列表）、minimax、微软azure openai ChatGPT3.5的对话接口，调用getLLMManager时如果不传provider会默认使用minimax作为服务商。

购买uni-ai付费服务，购买流程参考：uni-ai开通流程。

调整完毕后上传依赖uni-ai的云函数/云对象即可，注意即使没有修改也需要重新上传。

在免费版停用后，如果连接云端云函数时未使用uni-ai计费网关且未自行传递key信息，且未在2023年6月15日0点后更新云函数，则会遇到token is unusable错误。如果使用在2023年6月15日0点后更新了云函数，则会提示尚未购买uni-ai套餐。

此外使用HBuilderX 3.8.4及之前的版本本地运行时无法使用uni-ai计费网关，因此也会遇到token is unusable错误。请使用云端云函数进行调试。

在您使用uni-ai计费网关后，且在云函数代码中做好配置后。您可以：

使用uni-ai计费网关时，如需本地运行需要使用HBuilderX 3.8.5及以上版本。

仅支持使用openai sdk的大模型或者AI服务商

判断要接入的大模型是否支持openai sdk调用，可以在大模型官方文档查看。

在获取getLLMManager实例时provider参数指定为openai，即可接入兼容openai响应规范的大模型。

示例源码如下，请查看 pre > code 标签中的内容

proxy参数与baseURL参数的区别：

model参数（必填）为大模型型号或者时AI服务商提供的大模型型号

示例源码如下，请查看 pre > code 标签中的内容

更多问题欢迎加入uni-ai的uni-im交流群 点此加入

**Examples:**

Example 1 (js):
```js
// 使用uni-ai计费网关，不指定provider，默认会走minimax
const llmManager = uniCloud.ai.getLLMManager()
```

Example 2 (js):
```js
// 使用uni-ai计费网关，不指定provider，默认会走minimax
const llmManager = uniCloud.ai.getLLMManager()
```

Example 3 (js):
```js
// 使用uni-ai计费网关，指定provider为azure
const llmManager = uniCloud.ai.getLLMManager({
  provider: 'azure'
})
```

Example 4 (js):
```js
// 使用uni-ai计费网关，指定provider为azure
const llmManager = uniCloud.ai.getLLMManager({
  provider: 'azure'
})
```

---

## # WebSocket

**URL:** https://doc.dcloud.net.cn/uniCloud/websocket.html

**Contents:**
- # WebSocket
- # WebSocket 事件
  - # connection
  - # message
  - # disConnection
  - # error
- # 云函数 uniCloud API
  - # WebSocketServer.send
  - # WebSocketServer.close
  - # WebSocketServer.signedURL

很多情况下需要实时进行网络互动，例如游戏、通信、金融交易和其他高吞吐量活动。

WebSocket 是一种协议，可通过单个 TCP 连接在网络客户端与网络服务器之间提供全双工通信通道。WebSocket 协议使用 HTTP 协议在客户端与服务器之间建立连。

云函数WebSocket运行原理为客户端请求WebSocket网关，由WebSocket网关处理连接后转发给指定的云函数，调用云函数内不同的WebSocket事件完成事件触发与执行。

WebSocket 支持在云函数与云对象中使用。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

用法：const ws = uniCloud.webSocketServer()

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

在云函数/云对象中生成WebSocket连接地址

在客户端没有使用 uniCloud SDK 时，可以通过 URL 化在云端生成 WebSocket 连接地址。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

uni-app-x 连接 WebSocket 说明

uni-app-x Android 需要 HBuilderX 版本 >= 4.28

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

基于开源白板工具excalidraw 实现

使用支付宝云WebSocket实现多人协作功能

**Examples:**

Example 1 (javascript):
```javascript
exports.onWebsocketConnection = function (event, context) {
    console.log("onWebsocketConnection", event, context)
}
```

Example 2 (javascript):
```javascript
exports.onWebsocketConnection = function (event, context) {
    console.log("onWebsocketConnection", event, context)
}
```

Example 3 (javascript):
```javascript
module.exports = {
    _onWebsocketConnection: function (event) {
        console.log("onWebsocketConnection", event)
    }
}
```

Example 4 (javascript):
```javascript
module.exports = {
    _onWebsocketConnection: function (event) {
        console.log("onWebsocketConnection", event)
    }
}
```

---

## # uni云开发软件版

**URL:** https://doc.dcloud.net.cn/uniCloud/software/

**Contents:**
- # uni云开发软件版
- # 背景
- # 产品特征
- # 案例

uniCloud官网 自2020年推出，主打全栈+serverless云。

虽然serverless有很多优势，如弹性扩容、免运维。但很多开发者因为自身IT政策、历史资产、serverless的灵活性限制而无法使用uniCloud。

DCloud于2024年对外发布了uni云开发软件，它的产品形态变成了一个服务器软件，不再绑定serverless云，所以产品名称也去掉了cloud。开发者可以把这套软件安装在自己的服务器使用。

uni云开发软件版本质上是一个内置了uniCloud API和相关功能的定制Node Runtime。

安装好uni云开发软件版后，就可以运行uniCloud的云函数、云对象。uni-app也可以访问uni云开发软件版的服务器，实现云端一体的高效开发。

实际上DCloud的系统，很多都是运行在uni云开发软件版上的，比如 uniCloud.dcloud.net.cn 、dev.dcloud.net.cn 。

从开发工具、API、生态各维度，uni云开发软件版和serverless模式没有差别。开发者基于serverless版编写的uniCloud项目源码，可以平滑部署到软件版，前端uni-app代码、后端云函数、云对象等代码，均无需修改。

相比serverless模式，软件版多了运维的工作：

而如上工作，serverless版均无需进行，serverless版通过服务空间的概念，将云函数、云存储、云数据库、前端网页托管统一封装，开发者可一键开通所有业务。所有的运维、安全工作都由serverless云厂商处理。

相比serverless版，软件版的优势也不少：

存储方面，uni云开发软件版目前支持如下存储方案：

数据库方面，uni云开发软件版仅支持MongoDB，支持本地服务器上安装的MongoDB，也支持在云厂商购买单独的MongoDB实例。

未来serverless版升级后，软件版也会升级

综上，可见uni云开发软件版的适用的开发者是：

所以，uni云开发软件版仅面向企业开发者销售。售价详见

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-map-common.html

**Contents:**
- # uni-map-common 公共模块
- # 公共返回参数
- # 地图key
  - # 申请腾讯地图key
  - # 申请高德地图key
  - # 客户端
- # 初始化实例
- # API
  - # 逆地址解析（坐标转地址）
  - # 地址解析（地址转坐标）

不管高德还是腾讯地图，都有众多服务端API，比如逆地址解析。uni-map-common对这些API进行了统一封装，抹平了差异。

开发者只需使用uni-map-common，就可以更简单的使用地图的云接口。并且方便在不同地图厂商之间切换。

同时本公共模块也是 uniCloud-map 云端一体地图 的基础支撑模块。

uni-map-common公共模块仅能在云函数/云对象内使用。如果您不了解公共模块，请参阅

插件市场地址：https://ext.dcloud.net.cn/plugin?name=uni-map-common

调用地图API需要先在对应的地图开放平台申请key

key的配置文件：/uni_modules/uni-config-center/uniCloud/cloudfunctions/common/uni-config-center/uni-map/config.js

申请步骤：点击我的应用，创建新应用，添加key，key的类型选WebServiceAPI，白名单留空

key的配置文件：manifest.json

key的配置文件：/uni_modules/uni-config-center/uniCloud/cloudfunctions/common/uni-config-center/uni-map/config.js

申请步骤：点击我的应用，创建新应用，添加key，key的类型选Web服务，白名单留空

key的配置文件：manifest.json

示例源码如下，请查看 pre > code 标签中的内容

主要用于将经纬度坐标识别为详细地址，如：39.908815,116.397507 识别为 北京市东城区西长安街1号

同时还能获取到经纬度所在省、市、区、乡镇、门牌号、行政区划代码，及周边参考位置信息，如道路及交叉口、河流、湖泊、桥等

示例源码如下，请查看 pre > code 标签中的内容

仅列出result内的参数，其他参数见 公共返回参数

用于将文字地址转换成对应的经纬度坐标，同时识别文字地址中的行政区域

示例源码如下，请查看 pre > code 标签中的内容

仅列出result内的参数，其他参数见 公共返回参数

实现从其它地图供应商坐标系或标准GPS坐标系，批量转换到指定地图供应商的坐标系。

示例源码如下，请查看 pre > code 标签中的内容

仅列出result内的参数，其他参数见 公共返回参数

通过终端设备IP地址获取其当前所在地理位置，常用于显示当前所在城市。

示例源码如下，请查看 pre > code 标签中的内容

仅列出result内的参数，其他参数见 公共返回参数

用于获取输入关键字的补完与提示，帮助用户快速输入。需配合前端程序实现Autocomplete（自动完成）的效果。

示例源码如下，请查看 pre > code 标签中的内容

仅列出result内的参数，其他参数见 公共返回参数

用于搜索周边地点，如，搜索颐和园附近半径500米内的酒店（一个圆形范围）

示例源码如下，请查看 pre > code 标签中的内容

仅列出result内的参数，其他参数见 公共返回参数

用于查询四级行政区划列表：省、市、区、街道

示例源码如下，请查看 pre > code 标签中的内容

仅列出result内的参数，其他参数见 公共返回参数

用于计算从起点到终点驾车的路线以及结合实时路况、少收费、不走高速等多种偏好，精准预估到达时间。

示例源码如下，请查看 pre > code 标签中的内容

0：速度优先（只返回一条路线），此路线不一定距离最短

1：费用优先（只返回一条路线），不走收费路段，且耗时最少的路线

2：距离优先（只返回一条路线），仅走距离最短的路线，但是可能存在穿越小路/小区的情况

3：速度优先（只返回一条路线），不走快速路，例如京通快速路

101：该策略会通过终点坐标查找所在地点（如小区/大厦等），并使用地点出入口做为目的地，使路径更为合理

注意：高德地图支持除101外的所有策略，腾讯地图只支持 0、34、35、36、37、101

9：腾讯地图：不支持 高德地图：停车场内部

仅列出result内的参数，其他参数见 公共返回参数

示例源码如下，请查看 pre > code 标签中的内容

仅列出result内的参数，其他参数见 公共返回参数

用于计算从起点到终点基于自行车的骑行路线规划

示例源码如下，请查看 pre > code 标签中的内容

仅列出result内的参数，其他参数见 公共返回参数

用于计算从起点到终点基于电动自行车的骑行路线规划

示例源码如下，请查看 pre > code 标签中的内容

仅列出result内的参数，其他参数见 公共返回参数

基于公共汽车、地铁、火车等公共交通工具，计算起到终点的路线换乘方案，同时提供少换乘、少步行等偏好设置，支持一次返回多条方案以供用户选择。

示例源码如下，请查看 pre > code 标签中的内容

6：地铁图模式，起终点都是地铁站（地铁图模式下originpoi及destinationpoi为必填项）

注意：高德地图支持所有策略，腾讯地图只支持 0、2、3、5、6、7

仅列出result内的参数，其他参数见 公共返回参数

响应结果 - 交通方式 - 公共交通（transit） 本段为公共交通方式的对象结构，对应steps[]数组下的子对象（“mode”:“transit”）

通过此接口可以调用未集成在 uni-map-common 模块内的 API

示例源码如下，请查看 pre > code 标签中的内容

答：使用地图服务需要商业授权，可联系DCloud申请折扣优惠。详情参考 商业授权相关说明

**Examples:**

Example 1 (js):
```js
// 引入uni-map-common公共模块
const UniMap = require('uni-map-common');
// 初始化实例
let uniMap = new UniMap({
	provider: "qqmap", // 指定使用哪家地图供应商
	key: "xxxxxx",
	needOriginalResult: false, // 是否需要返回原始信息
});
```

Example 2 (js):
```js
// 引入uni-map-common公共模块
const UniMap = require('uni-map-common');
// 初始化实例
let uniMap = new UniMap({
	provider: "qqmap", // 指定使用哪家地图供应商
	key: "xxxxxx",
	needOriginalResult: false, // 是否需要返回原始信息
});
```

Example 3 (js):
```js
// 引入uni-map-common公共模块
const UniMap = require('uni-map-common');
// 初始化实例
let uniMap = new UniMap({
	provider: "qqmap", // 指定使用哪家地图供应商
	key: "xxxxxx"
});
// 调用API
let result = await uniMap.location2address({
  location: "39.908815,116.397507"
});
console.log("result", result);
```

Example 4 (js):
```js
// 引入uni-map-common公共模块
const UniMap = require('uni-map-common');
// 初始化实例
let uniMap = new UniMap({
	provider: "qqmap", // 指定使用哪家地图供应商
	key: "xxxxxx"
});
// 调用API
let result = await uniMap.location2address({
  location: "39.908815,116.397507"
});
console.log("result", result);
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/secure-network.html

**Contents:**
- # uni云端一体安全网络
- # 简介
- # 如何开通
  - # App平台开通安全网络
  - # 微信小程序开通安全网络
    - # 不使用uni-id-pages时如何使用微信小程序安全网络
- # 客户端强制验证
  - # 自定义客户端校验规则
- # 数据加密传输
  - # 客户端请求云函数

HBuilderX 3.6.8+ 支持，HarmonOS Next暂不支持安全网络

当攻击者了解了你的服务器接收什么样的数据时，就可以冒名客户端，提交假数据来攻击你的服务器。

尤其当你的业务中涉及促销、返佣、激励视频等场景，非常容易被刷。薅羊毛已经是一个非常成熟的灰产，哪里有漏洞，哪里就有他们赚钱的机会。

DCloud面向开发者同时提供了端引擎uni-app 和 云引擎uniCloud，如今进一步升级，提供云端一体的安全网络的能力。

uni-app 连接 uniCloud 时，可以选择是否启动安全网络。它通过高安全的保护机制，解决了客户端受信和网络受信的问题，防止客户端伪造和通信内容抓包。

uni云端一体安全网络，提供了如下2个实用功能：

注意：安全网络只支持微信小程序和App。并且App的安全级别更高。安全网络仅在uni-app客户端连unicloud云函数/云对象生效，云函数url化场景下会直接跳过安全校验。

不管使用安全网络的哪个功能，首先要开通安全网络。App和微信小程序略有区别，但大体都要经过如下流程：

本质上安全网络绑定的是应用的appid、包名、证书等信息。只不过这些信息统一配置在dev中，在uniCloud的web控制台来选择。所以务必注意dev配置的正式版、测试版的包名、签名是否正确。

注意： 打包后生效。测试时需打包自定义基座 。

安全网络在微信小程序上的实现，依赖了微信提供的一些用户级的凭据。所以需要下载 uni-id-pages 和 uni-open-bridge，并在app.vue里初始化。

无论是处理加密请求还是需要进行验证客户端的云函数在处理微信小程序发起的请求时都必须依赖uni-id-common和uni-open-bridge-common

uni-id-pages这个插件是云端一体的登录插件，其实安全网络只需要其中的uni-id-co云对象。插件中前端登录页面是否使用由开发者自己根据业务决定。

安全网络在微信小程序上依赖了微信的 access_token、session_key、encrypt_key等凭据。这些凭据需要uni-open-bridge统一接管。

登陆微信公众平台https://mp.weixin.qq.com/ ，获取微信小程序的固定凭据 appid 和 secret，配置到 uni-id-config

示例源码如下，请查看 pre > code 标签中的内容

配置 uni-open-bridge 定时任务，定时从微信服务器获取 access_token 并保存到Redis或数据库

示例源码如下，请查看 pre > code 标签中的内容

注意：拷贝此文件内容时需要移除 注释。标准json不支持注释。在HBuilderX中可用多选//来批量移除注释。

如果项目之前已经使用过uni-id-pages和uni-open-bridge，则上述步骤可省略。

对于使用uni-id-pages的项目App.vue页面需要补充如下代码，不使用uni-id-pages的开发者需要按照此文档进行操作：不使用uni-id-pages时如何使用微信小程序安全网络

示例源码如下，请查看 pre > code 标签中的内容

注意：此方法内部会调用一次微信小程序的login，然后使用返回的code调用uni-id-co的secureNetworkHandshakeByWeixin方法（新增于uni-id-pages 1.0.27）

对于部分已有用户体系，不希望引入uni-id-pages的开发者，可使用如下方案来使用微信小程序安全网络。

客户端需调整为在调用安全网络请求前使用uniCloud.initSecureNetworkByWeixin方法传入用户openid

示例源码如下，请查看 pre > code 标签中的内容

云函数内需要调用uni-open-bridge-common将微信应用级access_token及登录用户的session_key同步到uniCloud数据库，以便安全网络云端能从微信获取解密用参数。

uni-open-bridge-common使用注意事项

uni-open-bridge-common仍依赖uni-id的配置获取微信小程序appid，如何配置请参考：uni-id config

如果从自有服务器同步access_token和session_key到uniCloud数据库内可以使用uni-open-bridge提供的url化调用方式，请参考：uni-open-bridge url化调用

如果从云函数内同步access_token和session_key给安全网络按如下文档进行

云函数存储微信小程序应用级access_token

开发者应在自己云函数获取access_token，传递给uni-open-bridge-common进行存储，以供安全网络使用。或使用uni-open-bridge云函数的定时任务自动获取access_token，参考：应用级access_token

微信access_token有一些特性，处理不好容易出现bug，请务必详读微信公众平台关于access_token的说明（微信小程序、公众号逻辑一样）：微信公众平台access_token

示例源码如下，请查看 pre > code 标签中的内容

开发者应在用户调用微信登录使将openid、session_key传递给uni-open-bridge-common进行存储，以供安全网络使用

示例源码如下，请查看 pre > code 标签中的内容

客户端验证用于确保发起请求的客户端的真实性，只有指定的客户端才能访问云函数。

客户端验证功能全流程由uniCloud进行控制，开启此功能后将直接拒绝无权访问的客户端调用云函数。

开发者首先在uniCloud控制台 的安全网络页面选择哪些客户端应用可以与uniCloud建立安全网络，然后在页面上单独开启客户端强制校验。

开启客户端验证功能后，默认对所有云函数启用安全验证，仅在安全网络应用列表内配置的应用允许访问云函数。但有时，会有排除某个云函数的需求。比如指定的云函数校验或不校验客户端身份，这个云函数可能要url供外部访问。

所以uni安全网络提供了自定义客户端校验规则。

在 uniCloud web控制台 的 安全网络页面，可打开自定义规则开关。开启自定义规则后，将不再执行全体云函数统一的客户端校验。改为，未被规则匹配到的云函数不进行客户端验证。

示例源码如下，请查看 pre > code 标签中的内容

上述规则意味着，这个名为verify-client的云函数，只有应用的appid为__UNI_xxxx、platform即客户端平台为android、且为正式版，才能访问这个云函数；其他客户端无法访问这个云函数；且除了verify-client外，其他云函数可以被任何客户端随意访问。

如果想增加更多规则，在json中添加更多数组，每个数组是一条规则。比如想配置ios平台，就追加一个数组。

注意：自定义规则是一个标准的json，不支持编写注释，如需拷贝示例代码请务必去除注释。

云函数名为json的key，但可以写多个云函数。包括以下几种写法：

当匹配一个云函数的自定义规则配置时，优先使用单个云函数名的配置，其次是多个云函数名的配置，最后是通配符的配置。如果都未匹配到则不对此云函数执行验证客户端的逻辑。

除了校验客户端身份外，uni安全网络还提供了网络上下行传输数据的加密。

此时需要在客户端和服务器都要编写代码，倒不需要写具体的加密解密算法，而是需要在客户端指定哪些请求、哪些数据要加密，而在云端要校验客户端是否指定了正确的条件。

加密解密使用的是国际通行的高位AES算法。

客户端通过callFunction调用云函数时，加入secretType参数。

示例源码如下，请查看 pre > code 标签中的内容

也就是每个callFunction请求，都可以指定是否加密，以及是对上行数据还是下行数据加密。

客户端通过importObject调用云对象时，通过secretMethods参数来配置每个方法调用时是否加密。

示例源码如下，请查看 pre > code 标签中的内容

也就是云对象导入时配置某个方法的请求是否要加密，以及是对上行数据还是下行数据加密。那么在客户端调用云对象的相应方法时会自动按这个配置执行。

clientDB暂不支持网络数据加密传输。但仍可以使用客户端身份校验。

secretMethods 是云对象中指定需要加密的方法名。

方法级配置优先级最高，例如 secretMethods: {'*':'response', 'login':'both'}，login 的 both 覆盖了 '*':'response'

uni云端一体安全网络，已经在底层封装好了复杂的安全相关的算法。开发者只需关心对哪些请求、哪些数据进行加密。

不管是客户端接收云端数据、还是云端接受客户端数据，开发者的代码拿到的数据永远都是解密后的数据。

但云端有一个注意事项：为了避免客户端伪造secretType获取服务器敏感数据，应以服务器端为准，如果客户端携带的 secretType 不符合要求应拒绝响应数据。

在云函数的context中有secretType。如果这个云函数的返回数据必须加密，那么应该使用如下方式校验客户端的请求是否合法。

示例源码如下，请查看 pre > code 标签中的内容

在云对象的this中有secretType。如果这个云对象的reward方法的返回数据必须加密，那么应该使用如下方式校验客户端的请求是否合法。

示例源码如下，请查看 pre > code 标签中的内容

自HBuilderX 3.6.9起安全网络使用以下错误规范，此前错误码未统一不建议使用。安全网络使用的错误规范参考：错误规范

微信小程序加解密时还会使用uni-id-common的checkToken方法，相关错误码参考：uni-id错误码

如出现预期外的70008错误请按照以下步骤排查

**Examples:**

Example 1 (json):
```json
// uniCloud/cloudfunctions/common/uni-config-center/uni-id/config.json
{
  "dcloudAppid": "__UNI__xxxxxx", // 在项目的 manifest.json 中
  "mp-weixin": {
    "tokenExpiresIn": 259200,
    "oauth": {
      "weixin": {
        "appid": "", // 微信公众平台申请的小程序 appid
        "appsecret": "" // 微信公众平台申请的小程序 secret
      }
    }
  }
}
```

Example 2 (json):
```json
// uniCloud/cloudfunctions/common/uni-config-center/uni-id/config.json
{
  "dcloudAppid": "__UNI__xxxxxx", // 在项目的 manifest.json 中
  "mp-weixin": {
    "tokenExpiresIn": 259200,
    "oauth": {
      "weixin": {
        "appid": "", // 微信公众平台申请的小程序 appid
        "appsecret": "" // 微信公众平台申请的小程序 secret
      }
    }
  }
}
```

Example 3 (json):
```json
// uniCloud/cloudfunctions/common/uni-config-center/uni-open-bridge/config.json
{
  "schedule": {
    "__UNI__xxxxxx": { // dcloudAppid, 需要和 `uni-config-center` uni-id中的配置一致
      "enable": true, // 任务全局开关，优先级最高
      "weixin-mp": { // 平台，目前仅支持 微信小程序、微信 H5，详情参见 https://uniapp.dcloud.net.cn/uniCloud/uni-open-bridge#platform
        "enable": true, // 当前平台任务开关
        "tasks": ["accessToken"] // 要执行的任务，微信小程序支持 accessToken
      }
    }
  },
  "ipWhiteList": ["0.0.0.0"] // 用于 URL化后 http 调用的服务器IP白名单，即指定ip的服务器才可以访问URL化后的`uni-open-bridge云对象
}
```

Example 4 (json):
```json
// uniCloud/cloudfunctions/common/uni-config-center/uni-open-bridge/config.json
{
  "schedule": {
    "__UNI__xxxxxx": { // dcloudAppid, 需要和 `uni-config-center` uni-id中的配置一致
      "enable": true, // 任务全局开关，优先级最高
      "weixin-mp": { // 平台，目前仅支持 微信小程序、微信 H5，详情参见 https://uniapp.dcloud.net.cn/uniCloud/uni-open-bridge#platform
        "enable": true, // 当前平台任务开关
        "tasks": ["accessToken"] // 要执行的任务，微信小程序支持 accessToken
      }
    }
  },
  "ipWhiteList": ["0.0.0.0"] // 用于 URL化后 http 调用的服务器IP白名单，即指定ip的服务器才可以访问URL化后的`uni-open-bridge云对象
}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/unicloud-db

**Contents:**
- # unicloud-db组件简介
- # 属性
- # v-slot:default
- # collection
- # where
- # orderby
- # loadtime
- # 事件
- # ssr-key
- # 方法

<unicloud-db> 组件是一个数据库查询组件，它是对clientDB的js库的再封装。

前端通过组件方式直接获取uniCloud的云端数据库中的数据，并绑定在界面上进行渲染。

在传统开发中，开发者需要在前端定义data、通过request联网获取接口数据、然后赋值给data。同时后端还需要写接口来查库和反馈数据。

有了<unicloud-db> 组件，上述工作只需要1行代码！写组件，设组件的属性，在属性中指定要查什么表、哪些字段、以及查询条件，就OK了！

HBuilderX中敲下udb代码块，得到如下代码，然后通过collection属性指定要查询表“table1”，通过field属性指定要查询字段“field1”，并且在where属性中指定查询id为1的数据。查询结果data就可以直接渲染在界面上。

示例源码如下，请查看 pre > code 标签中的内容

<unicloud-db> 组件尤其适用于列表、详情等展示类页面。开发效率可以大幅度的提升。

<unicloud-db> 组件的查询语法是jql，这是一种比sql语句和nosql语法更简洁、更符合js开发者习惯的查询语法。没学过sql或nosql的前端，也可以轻松掌握。jql详见

<unicloud-db> 组件不仅支持查询。还自带了add、remove、update方法，见下文方法章节

<unicloud-db> 由原 <uni-clientdb>插件 升级而来，从 HBuilderX 3.0 起<unicloud-db>内置到框架，与小程序基础库版本无关。

如果需要 HBuilderX3.0 以下版本使用clientDB组件，则需要从插件市场单独下载<uni-clientdb>插件，下载地址为：https://ext.dcloud.net.cn/plugin?id=3256 。但仍然推荐升级HBuilderX 3.0+。

TODO：暂不支持in子查询功能。后续会补充

注意：page-current/page-size 改变不重置数据(page-data="replace") 和 (loadtime="manual") 除外，collection/action/field/getcount/orderby/where 改变后清空已有数据

比如云数据库有个user的表，里面有字段id、name，查询id=1的数据，那么写法如下：

注意下面示例使用了getone会返回一条对象形式的data，如不使用getone，data将会是数组形式，即多一层

示例源码如下，请查看 pre > code 标签中的内容

注意：除非使用admin账户登录操作，否则需要在 uniCloud 控制台对要查询的表增加 Schema 权限配置。至少配置读取权限，否则无权在前端查询，详见 DB Schema

示例源码如下，请查看 pre > code 标签中的内容

提示：如果不指定分页模式， data 为多次查询的集合

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

用于联表查询，注意主表副表之间需要在schema内以foreignKey关联（副表支持多个）。如下示例以book作为主表，关联author表进行查询，在book表的schema内设置author_id字段指向author表

示例源码如下，请查看 pre > code 标签中的内容

同样用于联表查询，但是与直接拼接多个字符串的方式不同，可以先对主表进行处理再关联。和直接使用多个表名字符串拼接相比，在主表数据量大的情况下性能有明显提升

示例源码如下，请查看 pre > code 标签中的内容

where中指定要查询的条件。比如只查询某个字段的值符合一定条件的记录。

组件的where属性，与clientDB的JS API是一致的，且内容较多，所以详见js API中相关jql文档：详情

但组件与js API有一个差别，就是组件的属性中若使用js中的变量，需额外注意。

例如查询uni-id-users表，字段username的值由js变量指定，有如下几种方式：

方式1. 使用模板字符串，用${}包裹变量

示例源码如下，请查看 pre > code 标签中的内容

方式2. 不在属性中写，而在js中拼接字符串

示例源码如下，请查看 pre > code 标签中的内容

方式1. 使用模板字符串，用${}包裹变量

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

上述示例使用的是==比较符，如需进行模糊搜索，则使用正则表达式。插件市场提供了完整的云端一体搜索模板，搜索类页面无需自行开发，可直接使用。详见

示例源码如下，请查看 pre > code 标签中的内容

再次强调，where条件内容较多，组件和api用法相同，完整的where条件文档在api文档中，另见：JQL文档

格式为 字段名 空格 asc(升序)/desc(降序)，多个字段用 , 分割，优先级为字段顺序

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

load事件在查询执行后、渲染前触发，一般用于查询数据的二次加工。比如查库结果不能直接渲染时，可以在load事件里先对data进行预处理。

示例源码如下，请查看 pre > code 标签中的内容

数据库里的时间一般是时间戳，不能直接渲染。虽然可以在load事件中对时间格式化，但更简单的方式是使用<uni-dateformat>组件 ，无需写js处理。

error事件在查询报错时触发，比如联网失败。

示例源码如下，请查看 pre > code 标签中的内容

发行 H5 ssr 时有效，用于保证服务器端渲染和前端加载的数据对应

默认值：根据 (页面路径 + unicloud-db 组件代码中的行号)生成的唯一值

注意：页面同时出现2个及以上 unicloud-db 组件需要配置此属性，且要保证值整个应用唯一

当 <unicloud-db> 组件的 manual 属性设为 true 时，不会在页面初始化时联网查询数据，此时需要通过本方法在需要的时候手动加载数据。

示例源码如下，请查看 pre > code 标签中的内容

一般onLoad因时机太早取不到this.$refs.udb，在onReady里可以取到。

举例常见场景，页面pagea在url中获取参数id，然后加载数据

请求地址：/pages/pagea?id=123

示例源码如下，请查看 pre > code 标签中的内容

this.$refs.udb.loadData({clear: true}, callback)，

可选参数 clear: true，是否清空数据和分页信息，true表示清空，默认false

callback 是回调函数，加载数据完成后触发（即使加载失败）

示例源码如下，请查看 pre > code 标签中的内容

在列表的加载下一页场景下，使用ref方式访问组件方法，加载更多数据，每加载成功一次，当前页 +1

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

this.$refs.udb.remove(id, options)

udb为unicloud-db组件的ref属性值

在列表页面，如果想删除一个item，原本要做很多事：

为减少重复开发，unicloud-db组件提供了remove方法，在列表渲染时绑定好index，直接调用remove方法即可一行代码完成上述5步。

首先在列表生成的时候给删除按钮绑定好id：

示例源码如下，请查看 pre > code 标签中的内容

然后confirmDelete方法里面只有一行代码：

示例源码如下，请查看 pre > code 标签中的内容

clientDB组件的remove方法的参数只支持传入数据库的_id进行删除，不支持其他where条件删除。

参数传入的_id支持单个，也支持多个，即可以批量删除。多个id的格式是：

示例源码如下，请查看 pre > code 标签中的内容

在uniCloud的web控制台的DB Schema界面，可自助生成数据表的admin管理插件，其中有多行数据批选批删示例。

示例源码如下，请查看 pre > code 标签中的内容

this.$refs.udb.add(value, options)

udb为unicloud-db组件的ref属性值

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

this.$refs.udb.update(id, value, options)

udb为unicloud-db组件的ref属性值

使用unicloud-db组件的update方法，除了更新云数据库中的数据外，也会同时更新当前页面的unicloud-db组件中的data数据，自然也会自动差量更新页面渲染的内容。同时update方法还封装了修改成功的toast提示。

示例源码如下，请查看 pre > code 标签中的内容

第一个参数 id 是数据的唯一标识，第二个参数 value 是需要修改的新数据

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

在js中，获取<unicloud-db> 组件的data的方法如下：

示例源码如下，请查看 pre > code 标签中的内容

如果修改了dataList的值，组件渲染的界面也会同步变化。

但是在浏览器控制台里无法使用this来打印查看数据，为此特别新增了unidev.clientDB.data方法以优化调试体验。

H5平台，开发模式下浏览器控制台输入 unidev.clientDB.data，可查看组件内部数据，多个组件通过索引查看 unidev.clientDB.data[0]

联表查询有以下两种写法，对于数据量稍大的表推荐使用多个临时表组成的数组作为collection，可以在主表的getTemp内先进行过滤减小联表时的性能消耗。

更多关于联表查询的内容请参考：JQL联表查询

用于联表查询，注意主表副表之间需要在schema内以foreignKey关联（副表支持多个）。如下示例以book作为主表，关联author表进行查询，在book表的schema内设置author_id字段指向author表

示例源码如下，请查看 pre > code 标签中的内容

同样用于联表查询，但是与直接拼接多个字符串的方式不同，可以先对主表进行处理再关联。和直接使用多个表名字符串拼接相比，在主表数据量大的情况下性能有明显提升

示例源码如下，请查看 pre > code 标签中的内容

unicloud-db组件简化了列表分页的写法，只需简单的配置每页需要多少数据（默认是20条），不管是数据库的分页查询还是前端的列表分页展示，都自动封装了。

列表分页有2种模式，一种是手机上常见的拉到底部加载下一页，另一种是pc常见的底部列出页码，点击页码跳转页面。

下面的示例代码没有使用uList组件，实际开发时建议使用uList组件来避免长列表的性能问题。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

使用分页控件，常见于PC端。在uniCloud Admin 中，有完整的分页展示数据、新增删除数据的示例代码。

<unicloud-db> 组件支持嵌套。

子组件中访问父组件 data 时，需options传递数据

如下示例演示了2个组件的嵌套，以及在子组件中如何访问父组件 data

示例源码如下，请查看 pre > code 标签中的内容

完整项目示例见插件市场的示例项目: https://ext.dcloud.net.cn/plugin?id=2574

**Examples:**

Example 1 (html):
```html
<unicloud-db v-slot:default="{data, loading, error, options}" collection="table1" field="field1" :getone="true" where="id=='1'">
  <view>
    {{ data}}
  </view>
</unicloud-db>
```

Example 2 (html):
```html
<unicloud-db v-slot:default="{data, loading, error, options}" collection="table1" field="field1" :getone="true" where="id=='1'">
  <view>
    {{ data}}
  </view>
</unicloud-db>
```

Example 3 (html):
```html
<template>
  <view>
    <unicloud-db v-slot:default="{data, loading, error, options}" collection="user" field="name" :getone="true" where="id=='1'">
      <view>
          {{ data.name}}
      </view>
    </unicloud-db>
  </view>
</template>
```

Example 4 (html):
```html
<template>
  <view>
    <unicloud-db v-slot:default="{data, loading, error, options}" collection="user" field="name" :getone="true" where="id=='1'">
      <view>
          {{ data.name}}
      </view>
    </unicloud-db>
  </view>
</template>
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/jql.html

**Contents:**
- # JQL数据库操作
    - # jql的诞生背景
- # JQL流程图解
- # JQL包含的模块
- # JQL的使用场景
  - # 不同场景的区别
- # JQL的限制
- # JQL方法使用限制
  - # 单表查询
  - # 联表查询

JQL，全称 javascript query language，是一种js方式操作数据库的规范。

传统的数据库查询，有sql和nosql两种查询语法。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

sql写法，对js工程师而言有学习成本，而且无法处理非关系型的MongoDB数据库，以及sql的联表查询inner join、left join也并不易于学习。

而nosql的写法，实在过于复杂。比如如下3个例子：

比如一个简单的查询，取field1>0，则需要如下复杂写法

示例源码如下，请查看 pre > code 标签中的内容

如果要表达或关系，需要用or方法，写法更复杂

示例源码如下，请查看 pre > code 标签中的内容

sql的inner join、left join已经够乱了，而nosql的代码无论写法还是可读性，都更“令人发指”。比如这个联表查询：

示例源码如下，请查看 pre > code 标签中的内容

这些问题竖起一堵墙，让后端开发难度加大，成为一个“专业领域”。但其实这堵墙是完全可以推倒的。

jql将解决这些问题，让js工程师没有难操作的数据库。

示例源码如下，请查看 pre > code 标签中的内容

下图包括clientDB及云函数内使用jql扩展库的调用流程

这里选择以使用了JQL完整功能clientDB为例，JQL操作数据库的流程如下。不同使用场景的区别请参考： JQL的使用场景

上述场景在新增、修改数据时都会执行数据校验，但是关于权限校验及action部分稍有不同

下面这些方法必须严格按照下面的顺序进行调用，其他方法需要在这些方法之后调用（不限制顺序）

示例源码如下，请查看 pre > code 标签中的内容

临时表可以使用以下方法（需按照下面的顺序调用）

示例源码如下，请查看 pre > code 标签中的内容

虚拟联表可以使用以下方法（需按照下面的顺序调用）

示例源码如下，请查看 pre > code 标签中的内容

仅允许collection().add()这样的形式

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如需自定义返回的err对象，可以在clientDB中挂一个action云函数，在action云函数的after内用js修改返回结果，传入after内的result不带code和message。

示例源码如下，请查看 pre > code 标签中的内容

使用jql查询语法时，可以直接使用students=='wang'作为查询条件来查询students内包含wang的记录。

示例源码如下，请查看 pre > code 标签中的内容

如果使用unicloud-db组件写法如下

示例源码如下，请查看 pre > code 标签中的内容

上面的示例中使用了正则修饰符i，用于表示忽略大小写

JQL于2021年4月28日优化了联表查询策略，详情参考：联表查询策略调整

JQL提供了更简单的联表查询方案。不需要学习join、lookup等复杂方法。

只需在db schema中，将两个表的关联字段建立映射关系，就可以把2个表当做一个虚拟联表来直接查询。

示例源码如下，请查看 pre > code 标签中的内容

上面两种写法最终结果一致，但是第二种写法性能更好。第一种写法会先将所有数据进行关联，如果数据量很大这一步会消耗很多时间。详细示例见下方说明

通过HBuilderX提供的JQL数据库管理功能方便的查看联表查询时返回数据的结构

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

比如有以下两个表，book表，存放书籍商品；order表存放书籍销售订单记录。

book表内有以下数据，title为书名、author为作者：

示例源码如下，请查看 pre > code 标签中的内容

order表内有以下数据，book_id字段为book表的书籍_id，quantity为该订单销售了多少本书：

示例源码如下，请查看 pre > code 标签中的内容

如果我们要对这2个表联表查询，在订单记录中同时显示书籍名称和作者，那么首先要建立两个表中关联字段book的映射关系。

即，在order表的db schema中，配置字段 book_id 的foreignKey，指向 book 表的 _id 字段，如下

示例源码如下，请查看 pre > code 标签中的内容

book表的DB Schema也要保持正确

示例源码如下，请查看 pre > code 标签中的内容

schema保存后，即使用JQL查询。查询表设为order和book这2个表名后，即可自动按照一个合并虚拟联表来查询，field、where等设置均按合并虚拟联表来设置。

示例源码如下，请查看 pre > code 标签中的内容

上面的写法是jql语法，如果不使用jql的话，使用传统MongoDB写法，需要写很长并且不太容易看懂的代码，大致如下

示例源码如下，请查看 pre > code 标签中的内容

上述查询会返回如下结果，可以看到书籍信息被嵌入到order表的book_id字段下，成为子节点。同时根据where条件设置，只返回书名为三国演义的订单记录。

示例源码如下，请查看 pre > code 标签中的内容

二维关系型数据库做不到这种设计。jql充分利用了json文档型数据库的特点，动态嵌套数据，实现了这个简化的联表查询方案。

不止是2个表，3个、4个表也可以通过这种方式查询，多表场景下只能使用副表与主表之间的关联关系（foreignKey），不可使用副表与副表之间的关联关系。

不止js，<unicloud-db>组件也支持所有jql功能，包括联表查询。

在前端页面调试JQL联表查询且不过滤字段时会受权限影响，导致调试比较困难。可以通过HBuilderX提供的JQL数据库管理功能方便的查看联表查询时的虚拟联表结构。

如上述查询可以直接在JQL文件中执行以下代码查看完整的返回字段

示例源码如下，请查看 pre > code 标签中的内容

在此之前JQL联表查询只能直接使用虚拟联表，而不能先对主表、副表过滤再生成虚拟联表。由于生成虚拟联表时需要整个主表和副表进行联表，在数据量大的情况下性能会很差。

使用临时表进行联表查询，可以先对主表或者副表进行过滤，然后在处理后的临时表的基础上生成虚拟联表。

仍以上面article、comment两个表为例

获取article_id为'1'的文章及其评论的数据库操作，在直接联表查询和使用临时表联表查询时写法分别如下

示例源码如下，请查看 pre > code 标签中的内容

直接使用虚拟联表联表查询，在第一步生成虚拟联表时会以主表所有数据和副表进行联表查询，如果主表数据量很大，这一步会浪费相当多的时间。先过滤主表则没有这个问题，过滤之后仅有一条数据和副表进行联表查询。

方法调用必须严格按照顺序，比如field不能放在where之前

示例源码如下，请查看 pre > code 标签中的内容

临时表内如果使用field进行字段过滤需要保留关联字段

示例源码如下，请查看 pre > code 标签中的内容

方法调用必须严格按照顺序，比如foreignKey不能放在where之后

示例源码如下，请查看 pre > code 标签中的内容

一般情况下不需要再对虚拟联表额外处理，因为数据在临时表内已经进行了过滤排序等操作。以下代码仅供演示，并无实际意义

示例源码如下，请查看 pre > code 标签中的内容

要求组成虚拟联表的各个临时表都要满足权限限制，即权限校验不会计算组合成虚拟联表之后使用的where、field

以下为一个订单表（order）和书籍表（book）的schema示例

示例源码如下，请查看 pre > code 标签中的内容

如果先对主表进行过滤where('uid==$cloudEnv_uid')，则能满足权限限制（order表的"doc.uid==auth.uid"）

示例源码如下，请查看 pre > code 标签中的内容

如果不对主表过滤，而是对虚拟联表（联表结果）进行过滤，则无法满足权限限制（order表的"doc.uid==auth.uid"）

示例源码如下，请查看 pre > code 标签中的内容

联表查询时也可以在field内对字段进行重命名，写法和简单查询时别名写法类似，原字段名 as 新字段名即可。简单查询时的字段别名

仍以上述order、book两个表为例，以下查询将联表查询时order表的quantity字段重命名为order_quantity，将book表的title重命名为book_title、author重命名为book_author

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果存在多个foreignKey且只希望部分生效，可以使用foreignKey来指定要使用的foreignKey

2021年4月28日10点前此方法仅用于兼容JQL联表查询策略调整前后的写法，在此日期后更新的clientDB（上传schema、uni-id均会触发更新）才会有指定foreignKey的功能，关于此次调整请参考：联表查询策略调整

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

2021年4月28日之前的JQL只支持主表的foreignKey，把副表内容嵌入主表的foreignKey字段下面。不支持处理副本的foreignKey。

2021年4月28日调整后，新版支持副表foreignKey联查。副表的数据以数组的方式嵌入到主表中作为一个虚拟联表使用。

通过HBuilderX提供的JQL数据库管理功能方便的查看联表查询时返回数据的结构

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

以下查询使用comment表的article字段对应的foreignKey进行关联查询

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如需对上述查询的副表字段进行过滤，需要注意多插入的一层副表表名

示例源码如下，请查看 pre > code 标签中的内容

副表内的字段也可以使用as进行重命名，例如上述查询中如果希望将副表的content重命名为value可以使用如下写法

HBuilderX 3.3.7及以上版本支持getTemp内使用as

示例源码如下，请查看 pre > code 标签中的内容

jql对查询条件进行了简化，开发者可以使用where('a==1||b==2')来表示字段a等于1或字段b等于2。如果不使用jql语法，上述条件需要写成下面这种形式

示例源码如下，请查看 pre > code 标签中的内容

两种用法性能上并没有太大差距，可以视场景选择合适的写法。

jql支持两种类型的查询条件，以下内容有助于理解两种的区别，实际书写的时候无需过于关心是简单查询条件还是复杂查询条件，JQL会自动进行选择

where内还支持使用云端环境变量，详情参考：云端环境变量

在 unicloud-db 组件中使用where查询 参考

简单查询条件包括以下几种，对应着db.command下的各种操作符 以及不使用操作符的查询如where({a:1})。

这里的test方法比较强大，格式为：正则规则.test(fieldname)。

具体到这个正则 /abc/.test(content)，类似于sql中的content like '%abc%'，即查询所有字段content包含abc的数据记录。

简单查询条件内要求二元运算符两侧不可均为数据库内的字段

上述写法的查询语句可以在权限校验阶段与schema内配置的permission进行一次对比校验，如果校验通过则不会再查库进行权限校验。

复杂查询内可以使用数据库运算方法。需要注意的是，与云函数内使用数据库运算方法不同jql内对数据库运算方法的用法进行了简化。

示例源码如下，请查看 pre > code 标签中的内容

使用如下写法可以筛选语文数学总分大于150的数据

示例源码如下，请查看 pre > code 标签中的内容

另外与简单查询条件相比，复杂查询条件可以比较数据库内的两个字段，简单查询条件则要求二元运算符两侧不可均为数据库内的字段，JQL会自动判断要使用简单查询还是复杂查询条件。

例：仍以上面的数据为例，以下查询语句可以查询数学得分比语文高的记录

示例源码如下，请查看 pre > code 标签中的内容

在查询条件时也可以使用new Date()来获取一个日期对象。

示例源码如下，请查看 pre > code 标签中的内容

使用下面的写法可以查询deadline小于当前时间（云函数内的时间）的字段

示例源码如下，请查看 pre > code 标签中的内容

可以通过skip+limit来进行分页查询

示例源码如下，请查看 pre > code 标签中的内容

<unicloud-db>组件提供了更简单的分页方法，包括两种模式：

详见：https://uniapp.dcloud.net.cn/uniCloud/unicloud-db?id=page

查询时可以使用field方法指定返回字段。不使用field方法时会返回所有字段

field可以指定字符串，也可以指定一个对象。

如果数据库里的数据结构是嵌套json，比如book表有个价格字段，包括普通价格和vip用户价格，数据如下：

示例源码如下，请查看 pre > code 标签中的内容

那么使用db.collection('book').field("price.vip").get()，就可以只返回vip价格，而不返回普通价格。查询结果如下：

示例源码如下，请查看 pre > code 标签中的内容

对于联表查询，副表的数据嵌入到了主表的关联字段下面，此时在filed里通过{}来定义副表字段。比如之前联表查询章节举过的例子，book表和order表联表查询：

示例源码如下，请查看 pre > code 标签中的内容

field方法内可以不使用{}进行副表字段过滤，以上面示例为例可以写为

示例源码如下，请查看 pre > code 标签中的内容

自2020-11-20起JQL支持字段别名，主要用于在前端需要的字段名和数据库字段名称不一致的情况下对字段进行重命名。

用法形如：author as book_author，意思是将数据库的author字段重命名为book_author。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

_id是比较特殊的字段，如果对_id设置别名会同时返回_id和设置的别名字段

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

副表字段使用别名需要注意，如果写成.field('book_id.title as book_id.book_title,book_id.author,quantity as order_quantity') book_title将会是由book_id下每一项的title组成的数组，这点和mongoDB内数组表现一致

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

自HBuilderX 3.1.0起，JQL支持在云端数据库对字段进行一定的操作运算之后再返回，详细可用的方法列表请参考：数据库常用运算方法

需要注意的是，为方便书写，JQL内将数据库运算方法的用法进行了简化（相对于云函数内使用数据库运算方法而言）。用法请参考上述链接

示例源码如下，请查看 pre > code 标签中的内容

如下写法可以由grade计算得到一个isTopGrade来表示是否为最高年级

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

传统的MongoDB的排序参数是json格式，jql支持类sql的字符串格式，书写更为简单。

sort方法和orderBy方法内可以传入一个字符串来指定排序规则。

orderBy允许进行多个字段排序，以逗号分隔。每个字段可以指定 asc(升序)、desc(降序)。默认是升序。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

使用limit方法，可以查询有限条数的数据记录。

比如查询销量top10的书籍，或者查价格最高的一本书。

示例源码如下，请查看 pre > code 标签中的内容

limit默认值是100，即不设置的情况下，默认返回100条数据。limit最大值为1000。

一般情况下不应该给前端一次性返回过多数据，数据库查询也慢、网络返回也慢。可以通过分页的方式分批返回数据。

在查询的result里，有一个affectedDocs。但affectedDocs和limit略有区别。affectedDocs小于等于limit。

比如book表里只有2本书，limit虽然设了10，但查询结果只能返回2条记录，affectedDocs为2。

使用JQL的API方式时，可以在get方法内传入参数getOne:true来返回一条数据。

getOne其实等价于上一节的limit(1)。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果使用uniCloud-db组件，则在组件的属性上增加一个 getone。详见

统计符合查询条件的记录数，是数据库层面的概念。

在查询的result里，有一个affectedDocs。但affectedDocs和count计数不是一回事。

例如book表里有110本书，不写任何where、limit等条件，但写了count方法或getCount参数，那么result会变成如下：

示例源码如下，请查看 pre > code 标签中的内容

也就是数据库查到了110条记录，通过count返回；而网络侧只给前端返回了100条数据，通过affectedDocs表示。

使用count()方法，如db.collection('order').count()

可以继续加where等条件进行数据记录过滤。

使用JQL的API方式时，可以在get方法内传入参数getCount:true来同时返回总数

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果使用uniCloud-db组件，则在组件的属性上增加一个 getcount。详见

HBuilderX 3.0.3+起，JQL支持在get方法内传入getTree参数查询树状结构数据。（HBuilderX 3.0.5+ unicloud-db组件开始支持，之前版本只能通过js方式使用）

树形数据，在数据库里一般不会按照tree的层次来存储，因为按tree结构通过json对象的方式存储不同层级的数据，不利于对tree上的某个节点单独做增删改查。

一般存储树形数据，tree上的每个节点都是一条单独的数据表记录，然后通过类似parent_id来表达父子关系。

如部门的数据表，里面有2条数据，一条数据记录是“总部”，parent_id为空；另一条数据记录“一级部门A”，parent_id为总部的_id

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

虽然存储格式是分条记录的，但查询反馈到前端的数据仍然需要是树形的。这种转换在过去比较复杂。

JQL提供了一种简单、优雅的方案，在DB Schema里配置parentKey来表达父子关系，然后查询时声明使用Tree查询，就可以直接查出树形数据。

department部门表的schema中，将字段parent_id的"parentKey"设为"_id"，即指定了数据之间的父子关系，如下：

示例源码如下，请查看 pre > code 标签中的内容

parentKey字段将数据表不同记录的父子关系描述了出来。查询就可以直接写了。

注意：一个表的一次查询中只能有一个父子关系。如果一个表的schema里多个字段均设为了parentKey，那么需要在JQL中通过parentKey()方法指定某个要使用的parentKey字段。

schema里描述好后，查询就变的特别简单。

查询树形数据，分为 查询所有子节点 和 查询父级路径 这2种需求。

指定符合条件的记录，然后查询它的所有子节点，并且可以指定层级，返回的结果是以符合条件的记录为一级节点的所有子节点数据，并以树形方式嵌套呈现。

只需要在JQL的get方法中增加getTree参数，如下

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

可以看出，每个子节点，被嵌套在父节点的"children"下，这个"children"是一个固定的格式。

如果不指定getTree的参数，会把department表的所有数据都查出来，从总部开始到10级部门，以树形结构提供给客户端。

如果有多个总部，即多行记录的parent_id为空，则多个总部会分别作为一级节点，把它们下面的所有children一级一级拉出来。如下：

示例源码如下，请查看 pre > code 标签中的内容

如果觉得返回的parent_id字段多余，也可以指定.field("_id,name")，过滤掉该字段。

getTree的参数limitLevel的说明

limitLevel表示查询返回的树的最大层级。超过设定层级的节点不会返回。

getTree的参数startWith的说明

如果只需要查“总部”的子部门，不需要“总部2”，可以在startWith里指定（getTree: {"startWith":"name=='总部'"}）。

使用中请注意startWith和where的区别。where用于描述对所有层级的生效的条件（包括第一层级）。而startWith用于描述从哪个或哪些节点开始查询树。

startWith不填时，默认的条件是 'parent_id==null||parent_id==""'，即schema配置parentKey的字段为null（即不存在）或值为空字符串时，这样的节点被默认视为根节点。

示例源码如下，请查看 pre > code 标签中的内容

以下查询语句指定startWith为_id=="1"、where条件为status==0，查询总部下所有status为0的子节点。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

需要注意的是where内的条件也会对第一级数据生效，例如将上面的查询改成如下写法

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

通过parentKey方法指定某个parentKey

如果表的schema中有多个字段都配置了parentKey，但查询时其实只能有一个字段的parentKey关系可以生效，那么此时就需要通过parentKey()方法来指定这次查询需要的哪个parentKey关系生效。

parentKey()方法的参数是字段名。

示例源码如下，请查看 pre > code 标签中的内容

插件市场有一个 家谱 的示例，可以参阅：https://ext.dcloud.net.cn/plugin?id=3798

如果tree的数据量较大，则不建议一次性把所有的树形数据返回给客户端。建议分层查询，即懒加载。

比如地区选择的场景，全国的省市区数据量很大，一次性查询所有数据返回给客户端非常耗时和耗流量。可以先查省，然后根据选择的省再查市，以此类推。

getTree是查询子节点，而getTreePath，则是查询父节点。

get方法内传入getTreePath参数对包含父子关系的表查询返回树状结构数据某节点路径。

示例源码如下，请查看 pre > code 标签中的内容

查询返回的结果为，从“一级部门A”起向上找10级，找到最终节点后，以该节点为根，向下嵌套children，一直到达“一级部门A”。

返回结果只包括“一级部门A”的直系父，其父节点的兄弟节点不会返回。所以每一层数据均只有一个节点。

仍以上面department的表结构和数据为例

示例源码如下，请查看 pre > code 标签中的内容

从根节点“总部”开始，返回到“一级部门A”。“总部2”等节点不会返回。

示例源码如下，请查看 pre > code 标签中的内容

如果startWith指定的节点没有父节点，则返回自身。

如果startWith匹配的节点不止一个，则以数组的方式，返回每个节点的treepath。

例如“总部”和“总部2”下面都有一个部门的名称叫“销售部”，且 "startWith": "name=='销售部'"，则会返回“总部”和“总部2”两条treepath，如下

示例源码如下，请查看 pre > code 标签中的内容

本地调试支持：HBuilderX 3.1.0+；云端支持：2021-1-26日后更新一次云端 DB Schema 生效

数据分组统计，即根据某个字段进行分组（groupBy），然后对其他字段分组后的值进行求和、求数量、求均值。

比如统计每日新增用户数，就是按时间进行分组，对每日的用户记录进行count运算。

分组统计有groupBy和groupField。和传统sql略有不同，传统sql没有单独的groupField。

JQL的groupField里不能直接写field字段，只能使用分组运算方法来处理字段，常见的累积器计算符包括：count(*)、sum(字段名称)、avg(字段名称)。更多分组运算方法详见

示例源码如下，请查看 pre > code 标签中的内容

如果额外还在groupBy之前使用了field方法，那么此field的含义并不是最终返回的字段，而是用于对字段预处理，然后将预处理的字段传给groupBy和groupField使用。

与field不同，使用groupField时返回结果不会默认包含_id字段。同时开发者也不应该在groupBy和groupField里使用_id字段，_id是唯一的，没有统一意义。

举例： 如果数据库score表为某次比赛统计的分数数据，每条记录为一个学生的分数。学生有所在的年级（grade）、班级（class）、姓名（name）、分数（score）等字段属性。

示例源码如下，请查看 pre > code 标签中的内容

接下来我们对这批数据进行分组统计，分别演示如何使用求和、求均值和计数。

groupBy内也可以使用数据库运算方法对数据进行处理，为方便书写，clientDB内将数据库运算方法的用法进行了简化（相对于云函数内使用数据库运算方法而言）。用法请参考：数据库运算方法

groupField内可以使用分组运算方法对分组结果进行统计，所有可用的累积方法请参考分组运算方法，下面以sum（求和）和avg（求均值）为例介绍如何使用

使用sum方法可以对数据进行求和统计。以上述数据为例，如下写法对不同班级进行分数统计

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

1年级A班、1年级B班、2年级A班，3个班级的总分分别是20、40、60。

求均值方法与求和类似，将上面sum方法换成avg方法即可

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果额外还在groupBy之前使用了field方法，此field用于决定将哪些数据传给groupBy和groupField使用

示例源码如下，请查看 pre > code 标签中的内容

如下field写法将上面的score数组求和之后传递给groupBy和groupField使用。在field内没出现的字段（比如name），在后面的方法里面不能使用

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

使用count方法可以对记录数量进行统计。以上述数据为例，如下写法对不同班级统计参赛人数

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

按时间段统计是常见的需求，而时间段统计会用到日期运算符。

假设要统计uni-id-users 表的每日新增注册用户数量。表内有以下数据：

示例源码如下，请查看 pre > code 标签中的内容

由于register_date字段是时间戳格式，含有时分秒信息。但统计每日新增注册用户时是需要忽略时分秒的。

add操作符的用法为add(值1,值2)。add(new Date(0),register_date)表示给字段register_date + 0，这个运算没有改变具体的时间，但把register_date的格式从时间戳转为了日期类型。

dateToString操作符的用法为dateToString(日期对象,格式化字符串,时区)。具体如下：dateToString(add(new Date(0),register_date),"%Y-%m-%d","+0800")

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

完整数据库运算方法列表请参考：JQL内可使用的数据库运算方法

在使用普通的累积器操作符，如sum、avg时，权限控制与常规的权限控制并无不同。

但使用count时，可以单独配置表级的count权限。

请不要轻率的把uni-id-users 表的count权限设为true，即任何人都可以count。这意味着游客将可以获取到你的用户总数量。

通过.distinct()方法，对数据查询结果中重复的记录进行去重。

distinct方法将按照field方法指定的字段进行去重（如果field内未指定_id，不会按照_id去重）

本地调试支持：HBuilderX 3.1.0+；云端支持：2021-1-26日后更新一次云端 DB Schema生效

示例源码如下，请查看 pre > code 标签中的内容

例：如果数据库score表为某次比赛统计的分数数据，每条记录为一个学生的分数

示例源码如下，请查看 pre > code 标签中的内容

以下代码可以按照grade、class两字段去重，获取所有参赛班级

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

geoNear可用于查询位置在给定点一定距离内的数据库记录。此方法必须紧跟在collection方法或aggregate方法后。

示例源码如下，请查看 pre > code 标签中的内容

若想要在地图上展示自定义的POI信息，试试 unicloud-map 云端一体组件，该组件将前端地图组件与云端数据库无缝连接，只需写一个<unicloud-map>组件，即可从数据库中获取附近的POI信息并在地图上呈现。无论是静态还是动态的POI，甚至更多自定义功能，都轻松实现。让地图开发变得愉快又高效。

下载地址：https://ext.dcloud.net.cn/plugin?name=unicloud-map

文档地址：https://uniapp.dcloud.net.cn/uniCloud/unicloud-map.html

通过从数据库获取POI数据，并通过公共模块 uni-map-common 内的路线规划API，计算路线、距离、时间

用于匹配某字段和另一个表的字段相等的记录，类似sql语句中的in+子查询的写法，只能在where方法内使用。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

in的这种用法底层使用了lookup方法，在数据量很大时效率不高，推荐在使用时尽量在in之外的条件内筛选出尽量小的数据集。以上述示例中register_date > 1670000000000 && company_id in ${companyFilter}查询条件为例，register_date > 1670000000000这部分条件应筛选出尽量小的结果集以便查询能更高效。

获取到db的表对象后，通过add方法新增数据记录。

方法：collection.add(data)

data支持一条记录，也支持多条记录一并新增到集合中。

data中不需要包括_id字段，数据库会自动维护该字段。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果上述代码执行成功，则res的值将包括inserted:3，代表插入3条数据，同时在ids里返回3条记录的_id。

如果新增记录失败，会抛出异常，以下代码示例为捕获异常：

示例源码如下，请查看 pre > code 标签中的内容

获取到db的表对象，然后指定要删除的记录，通过remove方法删除。

注意：如果是非admin账户删除数据，需要在数据库中待操作表的db schema中要配置permission权限，赋予delete允许用户操作的权限。

collection.doc(_id).remove()

示例源码如下，请查看 pre > code 标签中的内容

collection.where().remove()

示例源码如下，请查看 pre > code 标签中的内容

注意：数据量很多的情况下这种方式删除会超时，但是数据仍会全部删除掉

示例源码如下，请查看 pre > code 标签中的内容

示例：判断删除成功或失败，打印删除的记录数量

示例源码如下，请查看 pre > code 标签中的内容

获取到db的表对象，然后指定要更新的记录，通过update方法更新。

注意：如果是非admin账户修改数据，需要在数据库中待操作表的db schema中要配置permission权限，赋予update为true。

collection.doc().update(Object data)

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

更新数组时，以数组下标作为key即可，比如以下示例将数组arr内下标为1的值修改为 uniCloud

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

HBuilderX 3.1.22及以上版本支持

在实际业务中通常会遇到一个页面需要查询多次的情况，比如应用首页需要查询轮播图列表、公告列表、首页商品列表等。如果分开请求需要发送很多次网络请求，这样会影响性能。使用multiSend可以将多个数据库请求合并成一个发送。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

unicloud-db组件也支持使用getTemp方法，结合multiSend可以与其他数据库请求一起发送

示例源码如下，请查看 pre > code 标签中的内容

JQL API 支持事务操作，与 uniCloud.database() 的事务操作类似，事务操作可以将多条增删改操作合并成一个原子操作，要么全部成功，要么全部失败。

示例源码如下，请查看 pre > code 标签中的内容

JQL API支持使用聚合操作读取数据，关于聚合操作请参考聚合操作

示例源码如下，请查看 pre > code 标签中的内容

新增于 HBuilderX 3.5.1，JQL数据库管理支持使用更新操作符

更新操作符可以在执行更新时使用。比如对字段重命名（rename）、删除字段（remove）等。适用于表结构变更后，使用 HBuilderX 的 JQL管理器进行数据变更。

db.command.rename重命名字段：

示例源码如下，请查看 pre > code 标签中的内容

db.command.remove删除字段：

示例源码如下，请查看 pre > code 标签中的内容

DB Schema是基于 JSON 格式定义的数据结构的规范。

这些工具大幅减少了开发者的开发工作量和重复劳动。

DB Schema是JQL紧密相关的配套，掌握JQL离不开详读DB Schema文档。

**下面示例中使用了注释，实际使用时schema是一个标准的json文件不可使用注释。**完整属性参考schema字段

示例源码如下，请查看 pre > code 标签中的内容

DB Schema中的数据权限配置功能非常强大，请详读DB Schema的数据权限控制

在配置好DB Schema的权限后，JQL的查询写法，尤其是非JQL的聚合查询写法有些限制，具体如下：

schema内permission配置示例

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

在进行数据库操作之前，JQL会使用permission内配置的规则对客户端操作进行一次校验，如果本次校验不通过还会通过数据库查询再进行一次校验

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

此时客户端条件里面只有doc._id == 1，schema内又限制的doc.user_id == auth.uid，所以第一次预校验无法通过，会进行一次查库校验判断是否有权限进行操作。发现auth.uid确实和doc.user_id一致，上面的数据库操作允许执行。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

从HBuilderX 3.6.11开始，推荐使用数据库触发器替代action云函数。以下内容仅为向下兼容保留

action的作用是在执行前端发起的数据库操作时，额外触发一段云函数逻辑。它是一个可选模块。action是运行于云函数内的，可以使用云函数内的所有接口。

当一个前端操作数据库的方式不能完全满足需求，仍然同时需要在云端再执行一些云函数时，就在前端发起数据库操作时，通过db.action("someactionname")方式要求云端同时执行这个叫someactionname的action。还可以在权限规则内指定某些操作必须使用指定的action，比如"action in ['action-a','action-b']"，来达到更灵活的权限控制。

注意action方法是db对象的方法，只能跟在db后面，不能跟在collection()后面

尽量不要在action中使用全局变量，如果一定要用请务必确保自己已经阅读并理解了云函数的启动模式

如果使用<unicloud-db>组件，该组件也有action属性，设置action="someactionname"即可。

示例源码如下，请查看 pre > code 标签中的内容

action支持一次使用多个，比如使用db.action("action-a,action-b")，其执行流程为action-a.before->action-b.before->执行数据库操作->action-b.after->action-a.after。在任一before环节抛出错误直接进入after流程，在after流程内抛出的错误会被传到下一个after流程。

action是一种特殊的云函数，它不占用服务空间的云函数数量。

每个action在uni-clientDB-actions目录下存放一个以action名称命名的js文件。

在这个js文件的代码里，包括before和after两部分，分别代表JQL具体操作数据库前和后。

before在数据库操作执行前触发，before里的代码执行完毕后再开始操作数据库。before的常用用途：

after在数据库操作执行后触发，JQL操作数据库后触发after里的代码。after的常用用途：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

相关文档移至：schema扩展依赖公共模块和扩展库

**Examples:**

Example 1 (text):
```text
select * from table1 where field1="value1"
```

Example 2 (unknown):
```unknown
select * from table1 where field1="value1"
```

Example 3 (js):
```js
// 注意，此处的db是通过 uniCloud.databaseForJQL() 得到，而不是 uniCloud.database()
const db = uniCloud.databaseForJQL()
let res = await db.collection('table').where({
  field1: 'value1'
}).get()
```

Example 4 (js):
```js
// 注意，此处的db是通过 uniCloud.databaseForJQL() 得到，而不是 uniCloud.database()
const db = uniCloud.databaseForJQL()
let res = await db.collection('table').where({
  field1: 'value1'
}).get()
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-subscribemsg.html

**Contents:**
- # uni-subscribemsg 公共模块
- # 配置
- # API
  - # 发送微信公众号模板消息
  - # 微信小程序转发公众号模板消息
  - # 发送微信小程序订阅消息
  - # 检测用户是否关注了公众号
- # 常见问题
  - # 如何申请微信公众号模板消息
  - # 如何申请微信小程序订阅消息

开发业务时时常遇到需要向用户发送一些通知，如欠费通知、会员到期通知等等。

uni-subscribemsg公共模块可以方便开发者快速接入小程序订阅消息和微信公众号模板消息。

目前uni-subscribemsg支持：

uni-subscribemsg公共模块仅能在云函数/云对象内使用。如果您不了解公共模块，请参阅 本插件依赖uni-open-bridge-common，且版本需≥1.1.2

插件市场地址：https://ext.dcloud.net.cn/plugin?name=uni-subscribemsg

uni-subscribemsg 自身没有配置文件，Ta依赖 uni-open-bridge 的配置，点击查看uni-open-bridge配置

示例源码如下，请查看 pre > code 标签中的内容

注意：此接口已被微信官方废弃，无法使用，即无法用微信小程序的openid来发送微信公众号的模板消息了

uni-subscribemsg 版本需 ≥ 1.0.2

示例源码如下，请查看 pre > code 标签中的内容

注意：公众号和小程序无需绑定在同一个开放平台下，但需要同时满足下面的3个要求。

订阅消息顾名思义，需要先订阅，才可以发送消息，因此前端需要先让用户订阅。

调用 uni.requestSubscribeMessage API即可让用户订阅。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

uni-subscribemsg 版本需 ≥ 1.0.1

示例源码如下，请查看 pre > code 标签中的内容

进入微信公众号后台 - 点击【模板消息】- 点击【从历史模板库中添加】

进入微信小程序后台 - 点击【订阅消息】- 点击【公共模板库】- 点击【选用】

**Examples:**

Example 1 (js):
```js
// 引入uni-subscribemsg公共模块
const UniSubscribemsg = require('uni-subscribemsg');
// 初始化实例
let uniSubscribemsg = new UniSubscribemsg({
	dcloudAppid: "你项目的dcloudAppid",
	provider: "weixin-h5", // 注意，这里是weixin-h5
});
// 发送模板消息
let res = await uniSubscribemsg.sendTemplateMessage({
	touser: "用户openid",
	template_id: "消息模板id",
	url: "https://uniapp.dcloud.net.cn", // 用户点击消息后跳转的链接地址
	data: {
		first: {
			value: "您购买的套餐已到期!",
			color: "#666666"
		},
		keyword1: {
			value: "test@qq.com",
			color: "#666666"
		},
		keyword2: {
			value: "阿里云空间",
			color: "#666666"
		},
		keyword3: {
			value: "2023-12-21 15:30:20",
			color: "#666666"
		},
		remark: {
			value: "请及时续费",
			color: "#666666"
		}
	}
});
```

Example 2 (js):
```js
// 引入uni-subscribemsg公共模块
const UniSubscribemsg = require('uni-subscribemsg');
// 初始化实例
let uniSubscribemsg = new UniSubscribemsg({
	dcloudAppid: "你项目的dcloudAppid",
	provider: "weixin-h5", // 注意，这里是weixin-h5
});
// 发送模板消息
let res = await uniSubscribemsg.sendTemplateMessage({
	touser: "用户openid",
	template_id: "消息模板id",
	url: "https://uniapp.dcloud.net.cn", // 用户点击消息后跳转的链接地址
	data: {
		first: {
			value: "您购买的套餐已到期!",
			color: "#666666"
		},
		keyword1: {
			value: "test@qq.com",
			color: "#666666"
		},
		keyword2: {
			value: "阿里云空间",
			color: "#666666"
		},
		keyword3: {
			value: "2023-12-21 15:30:20",
			color: "#666666"
		},
		remark: {
			value: "请及时续费",
			color: "#666666"
		}
	}
});
```

Example 3 (js):
```js
// 引入uni-subscribemsg公共模块
const UniSubscribemsg = require('uni-subscribemsg');
// 初始化实例
let uniSubscribemsg = new UniSubscribemsg({
	dcloudAppid: "你项目的dcloudAppid",
	provider: "weixin-mp", // 注意，这里是weixin-mp
});
// 发送模板消息
let res = await uniSubscribemsg.sendTemplateMessage({
	touser: "用户openid",
	template_id: "消息模板id",
	appid: "公众号appid",
	miniprogram: {
		appid: "小程序appid",
		pagepath: "pages/index/index", // 小程序页面
	},
	data: {
		first: {
			value: "您购买的套餐已到期!",
			color: "#666666"
		},
		keyword1: {
			value: "test@qq.com",
			color: "#666666"
		},
		keyword2: {
			value: "阿里云空间",
			color: "#666666"
		},
		keyword3: {
			value: "2023-12-21 15:30:20",
			color: "#666666"
		},
		remark: {
			value: "请及时续费",
			color: "#666666"
		}
	}
});
```

Example 4 (js):
```js
// 引入uni-subscribemsg公共模块
const UniSubscribemsg = require('uni-subscribemsg');
// 初始化实例
let uniSubscribemsg = new UniSubscribemsg({
	dcloudAppid: "你项目的dcloudAppid",
	provider: "weixin-mp", // 注意，这里是weixin-mp
});
// 发送模板消息
let res = await uniSubscribemsg.sendTemplateMessage({
	touser: "用户openid",
	template_id: "消息模板id",
	appid: "公众号appid",
	miniprogram: {
		appid: "小程序appid",
		pagepath: "pages/index/index", // 小程序页面
	},
	data: {
		first: {
			value: "您购买的套餐已到期!",
			color: "#666666"
		},
		keyword1: {
			value: "test@qq.com",
			color: "#666666"
		},
		keyword2: {
			value: "阿里云空间",
			color: "#666666"
		},
		keyword3: {
			value: "2023-12-21 15:30:20",
			color: "#666666"
		},
		remark: {
			value: "请及时续费",
			color: "#666666"
		}
	}
});
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/jql-cloud.html

**Contents:**
- # 云函数内使用JQL
- # 为云函数添加jql扩展库
- # 云函数中使用
- # 云对象中使用
- # setUser指定用户身份
- # 与clientDB的差异
- # 注意事项

对于不适合在前端暴露的数据库操作，过去只能在云函数中使用传统MongoDB语法。此次更新让云函数也可以使用 JQL 来操作数据库。

相比于传统 MongoDB语法，JQL 为云函数带来如下价值：

本文主要讲解云函数中如何使用 JQL 。详细的 JQL 语法另见文档：JQL数据库操作

JQL 操作的引擎代码体积不小，考虑到有的云函数并不操作数据库或不使用JQL，所以相关功能被剥离在uni-cloud-jql扩展库中。

HBuilderX 3.4起，新建云函数/云对象，默认加载uni-cloud-jql扩展库。对于老云函数，也可以对云函数点右键 -> 管理公共模块或扩展库依赖 -> 选择uni-cloud-jql

HBuilderX 3.4以前的开发者，需要在云函数的package.json内手动添加扩展库。（如果云函数目录下没有package.json，可以通过在云函数目录下执行npm init -y来生成）

下面是一个开启了jql扩展库的云函数的package.json示例，注意不可有注释，以下文件内容中的注释仅为说明，如果拷贝此文件，切记去除注释

示例源码如下，请查看 pre > code 标签中的内容

对于确定在云函数/云对象中不需要使用 JQL 扩展库的，请对云函数右键，取消uni-cloud-jql扩展库。这样可以减少云函数体积，提高性能。

uniCloud.databaseForJQL方法，传入客户端信息，就可以得到一个JQL数据库操作对象。

示例源码如下，请查看 pre > code 标签中的内容

云对象中无法获取event和context，为方便在云对象中使用jql扩展，自HBuilderX 3.4.10起，uniCloud.databaseForJQL方法接收云对象clientInfo作为参数

示例源码如下，请查看 pre > code 标签中的内容

上述示例中，jql扩展使用的是客户端的身份，准确的说是客户端的uniIdToken对应的用户作为执行数据库操作的用户。

如需在云函数/云对象中指定执行其他用户身份，需使用setUser方法

setUser方法的参数是一个对象，可传入uni-id的uid、role、permission，组合生效。

示例源码如下，请查看 pre > code 标签中的内容

虽然都使用 JQL，但云端和客户端还是有一点区别

**Examples:**

Example 1 (js):
```js
{
	"name": "jql-test",
	"version": "1.0.0",
	"description": "",
	"main": "index.js",
	"extensions": {
		"uni-cloud-jql": {} // 配置为此云函数开启jql扩展库，值为空对象留作后续追加参数，暂无内容
	},
	"author": ""
}
```

Example 2 (js):
```js
{
	"name": "jql-test",
	"version": "1.0.0",
	"description": "",
	"main": "index.js",
	"extensions": {
		"uni-cloud-jql": {} // 配置为此云函数开启jql扩展库，值为空对象留作后续追加参数，暂无内容
	},
	"author": ""
}
```

Example 3 (js):
```js
// 简单的使用示例
'use strict';
exports.main = async (event, context) => {
	const dbJQL = uniCloud.databaseForJQL({ // 获取JQL database引用，此处需要传入云函数的event和context，必传
		event,
		context
	})
	const bookQueryRes = await dbJQL.collection('book').where("name=='三国演义'").get() // 直接执行数据库操作
	return {
		bookQueryRes
	}
};
```

Example 4 (js):
```js
// 简单的使用示例
'use strict';
exports.main = async (event, context) => {
	const dbJQL = uniCloud.databaseForJQL({ // 获取JQL database引用，此处需要传入云函数的event和context，必传
		event,
		context
	})
	const bookQueryRes = await dbJQL.collection('book').where("name=='三国演义'").get() // 直接执行数据库操作
	return {
		bookQueryRes
	}
};
```

---

## # DB Schema扩展js

**URL:** https://doc.dcloud.net.cn/uniCloud/jql-schema-ext.html

**Contents:**
- # DB Schema扩展js
- # 数据库触发器
  - # 触发器配置
  - # 触发器入参
    - # secondaryCollection
    - # where
    - # docId
    - # rawWhere
    - # rawGeoNear
    - # skip

DB Schema 的json文件无法编程，可编程扩展的js将大大增强schema的控制能力。

过去clientDB里使用action来处理schema.json不足的地方。但action云函数有个安全缺陷，无法禁止客户端发起指定action的调用。

从 HBuilderX 3.6.11+，uniCloud提供了可编程schema，每个${表名}.schema.json旁边都可以配置一个${表名}.schema.ext.js。

schema扩展js在规划中可以实现很多事情，目前仅上线数据库触发器功能。

推荐开发者使用JQL数据库触发器来替代action云函数。

JQL的数据库触发器，用于在执行一段JQL数据库指令（增删改查等）的同时触发相应的操作。

仅限使用JQL来操作数据库，客户端和云端均可以执行JQL。但使用传统MongoDB写法不支持数据库触发器。

由于数据库触发器是在云端执行的，所以clientDB操作数据库时很多不宜写在前端的代码，就可以挪到数据库触发器中实现。

如果把数据库的schema定义好，包括json和ext.js，那么各个业务模块就可以随便安心的调用数据库了，数据一致性逻辑和安全保障将被统一管理，不担心不良业务代码的破坏、不担心哪次调用会漏掉更新时间字段。

在项目的uniCloud/database目录下创建${表名}.schema.ext.js，内容如下。

示例源码如下，请查看 pre > code 标签中的内容

如上配置会在使用jql读取此表内容时触发beforeRead和afterRead。 除这两个时机外还有beforeCount、afterCount、beforeCreate、afterCreate、beforeUpdate、afterUpdate、beforeDelete、afterDelete这些触发时机，后续章节会详细说明

所有触发器均在数据校验、权限校验之后执行，beforeXxx会在实际执行数据库指令之前执行，afterXxx会在实际执行数据库指令之后执行。

触发器的入参有以下几个，不同时机的触发器参数略有不同

仅read操作联表有此参数，新增于 3.7.1

示例源码如下，请查看 pre > code 标签中的内容

read、count、delete、update操作可能有此参数

触发器收到的where参数为转化后的查询条件，可以直接作为参数传给db.collection()和dbJql.collection()的where方法。jql语句使用doc方法时也会转成where，形如：{_id: 'xxx'}

read、delete、update操作可能有此参数，新增于 3.7.0

示例源码如下，请查看 pre > code 标签中的内容

read、delete、update操作可能有此参数，新增于 3.7.0

where或match方法的原始参数，未经jql转化。如果是字符串或使用了数据库方法，则仅能传递给databaseForJQL返回的数据库实例使用，不能传递给database方法返回的数据库实例使用。

示例源码如下，请查看 pre > code 标签中的内容

仅read操作有此参数，新增于 3.7.0

geoNear方法的原始参数，未经jql转化。如果其中query是字符串或使用了数据库方法，则仅能传递给databaseForJQL返回的数据库实例使用，不能传递给database方法返回的数据库实例使用。

仅read操作有此参数，新增于 3.7.0

示例源码如下，请查看 pre > code 标签中的内容

仅read操作有此参数，新增于 3.7.0

示例源码如下，请查看 pre > code 标签中的内容

仅read操作有此参数，新增于 3.7.0

示例源码如下，请查看 pre > code 标签中的内容

field为所有被访问的字段的组成的数组，嵌套的字段会被摊平。未传递field时会返回所有字段

数据库指令add方法的参数和schema内defaultValue、forceDefaultValue合并后的列表。注意为统一数据结构，add方法内只传递一个对象时此参数也是一个仅有一项的数组。

如果在给数据库插入数据前拦截并修改了addDataList的数据，那么插入数据库的就会是新修改的数据。

如果在给数据库修改数据前拦截并修改了updateData的数据，那么更新进数据库的就会是新修改的数据。

本次数据库操作的结果，不同操作返回不同的结构。对result对象的修改会应用到最终返回的结果内

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

用于判断触发器当前执行的jql语句和方法传入的语句是否等价的方法。

开发者除了使用field、where等分解后的对象，也可以使用isEqualToJql来判断当前执行的JQL语句是什么。

如果单纯使用字符串比较，开发者会遇到单双引号、换行等原因造成比较失败。所以提供了isEqualToJql方法。

示例源码如下，请查看 pre > code 标签中的内容

此方法返回一个bool值，true表示当前执行的jql语句和传入的语句相等，否则为不等

示例源码如下，请查看 pre > code 标签中的内容

此参数为一个空对象，仅用于在before内挂载数据并在after内获取使用

示例源码如下，请查看 pre > code 标签中的内容

为了不增加示例的复杂度，所有权限均设置为true，实际项目中切勿模仿。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

jql触发器内可以使用jql语法操作数据库。

注意：在触发器内再使用jql语法操作数据库还会执行触发器，很容易引发死循环！

为此，uniCloud.databaseForJQL方法增加了参数skipTrigger，用于指定本次数据库操作跳过触发器的执行。

skipTrigger是一个bool值，true跳过执行触发器，false则继续执行触发器。默认为false。

示例源码如下，请查看 pre > code 标签中的内容

我们现在增加一个阅读记录表，schema如下

为了不增加示例的复杂度，所有权限均设置为true，实际项目中切勿模仿。

示例源码如下，请查看 pre > code 标签中的内容

使用jql语法可以自动验证客户端身份，仍以上述article表为例，在afterRead触发器内插入阅读记录。此时会将读者id插入到reader_id字段

示例源码如下，请查看 pre > code 标签中的内容

schema扩展依赖的公共模块和扩展库同样可以被action、validateFunction使用。

内置依赖：目前schema扩展依赖了uni-id或uni-id-common，uni-id 3.0.7及以上版本又依赖了uni-config-center，这两个公共模块是可以在触发器内直接使用的。如果所在服务空间开通了redis，schema扩展内可直接使用redis扩展。

自HBuilderX 3.7.0起，可以在项目的uniCloud/database目录上右键管理schema扩展依赖的公共模块和扩展库。同样在此目录右键选择上传schema扩展Js的配置将配置的依赖同步到云端。

HBuilderX 3.2.7到HBuilderX 3.7.0之间的版本，可通过在要使用的公共模块的package.json内配置"includeInClientDB":true，可以将公共模块和schema扩展关联，HBuilderX 3.7.0及之后的版本不推荐使用此用法

一个在JQL内使用的公共模块的package.json示例如下。

示例源码如下，请查看 pre > code 标签中的内容

通过上述步骤建立起关联关系后，可正常在数据库触发器或action云函数中使用公共模块。

**Examples:**

Example 1 (js):
```js
module.exports = {
  trigger: {
	// 注册数据表的read前事件
    beforeRead: async function (
	// 确定要监听的什么样的JQL指令
	{
      collection,
      operation,
      where,
      field
    } = {}) {
		// 当上述jql指令被触发时，将执行这里的代码。这里就是普通的uniCloud代码，可以调用uniCloud的各种api。
		console.log("这个触发器被触发了")
    },
    afterRead: async function ({
      collection,
      operation,
      where,
      field
    } = {}) {

    }
  }
}
```

Example 2 (js):
```js
module.exports = {
  trigger: {
	// 注册数据表的read前事件
    beforeRead: async function (
	// 确定要监听的什么样的JQL指令
	{
      collection,
      operation,
      where,
      field
    } = {}) {
		// 当上述jql指令被触发时，将执行这里的代码。这里就是普通的uniCloud代码，可以调用uniCloud的各种api。
		console.log("这个触发器被触发了")
    },
    afterRead: async function ({
      collection,
      operation,
      where,
      field
    } = {}) {

    }
  }
}
```

Example 3 (js):
```js
// article.schema.ext.js
module.exports = {
  trigger: {
    beforeRead: async function({
      secondaryCollection
    } = {}) {
      if(secondaryCollection && secondaryCollection.length > 1) {
        throw new Error('仅允许关联一个副表')
      }
    }
  }
}
```

Example 4 (js):
```js
// article.schema.ext.js
module.exports = {
  trigger: {
    beforeRead: async function({
      secondaryCollection
    } = {}) {
      if(secondaryCollection && secondaryCollection.length > 1) {
        throw new Error('仅允许关联一个副表')
      }
    }
  }
}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/http.html

**Contents:**
- # 使用场景
- # 操作步骤
  - # 设置云函数 HTTP 访问地址
  - # 绑定自定义域名
    - # 阿里云自定义域名备用抗DDoS CNAME
- # 普通云函数
  - # 通过 HTTP URL 方式访问云函数
  - # 云函数的入参
  - # 云函数url化返回值
- # 云对象使用url化

云函数/云对象URL化 是 uniCloud 为开发者提供的 HTTP 访问服务，让开发者可以通过 HTTP URL 方式访问到云函数或云对象。

云函数自上线就支持URL化。云对象的URL化需HBuilderX 3.5.2+。下文除非特别提到云对象，否则云函数通指普通云函数和云对象。

本文档主要指导您如何在uniCloud web控制台管理和使用云函数URL化。

如果配置某云函数路径为/test，实际访问/test、/test/a、/test/b都会执行此云函数，在云函数内可以使用event.path区分访问来源

2021年5月25日起腾讯云绑定域名CNAME记录值由默认域名调整为腾讯云给定的CNAME域名，已经绑定正常使用的域名无需调整

其中CNAME的值腾讯云需要绑定成功后才能获取到，获取到之后将绑定域名的CNAME解析配置为该记录值。阿里云及支付宝云绑定前便可以获取到CNAME，需先配置解析然后操作绑定。

如需要更高的QPS支持，请发邮件到service@dcloud.io申请，邮件模板参考：申请解除限制邮件模板。若您还没有SSL证书，点此快速获取

申请证书时通常会有下载选项，下载到证书之后找到对应Nginx的证书（包含一个crt文件和一个key文件或者一个pem文件和一个key文件），以文本形式打开crt/pem文件即可看到证书内容，同样的key文件对应着私钥。其他情况请查阅证书颁发者文档。

在腾讯云申请的ssl证书包含一个crt文件和一个key文件，crt的文本内容为证书内容，key文件的内容为私钥

在阿里云申请的ssl证书包含一个pem文件和一个key文件，pem的文本内容为证书内容，key文件的内容为私钥

阿里云callFunction及url化默认域名的网关均具备抗DDoS攻击功能。但阿里云绑定自定义域名后分配的fc-${SpaceID}-custom.next.bspapp.com含有动态服务空间ID的CNAME不具备抗DDoS攻击功能。

因此阿里云提供了备用的CNAME，地址为：ddos-http-custom.next.bspapp.com。该CNAME适用于所有阿里云服务空间，如果域名解析到该地址，则ur化地址具备抗DDoS攻击功能，但该CNAME仅支持5080（http协议）、50443（https协议）两个端口。

举例说明，假如服务空间云函数绑定了test.xxx.com域名，并将该域名的CNAME解析配置到ddos-http-custom.next.bspapp.com，则访问该自定义域名url化接口地址时需指定端口。比如空间某个函数的url化触发path设置为request-test，访问时需携带端口，如：http://test.xxx.com:5080/request-test或https://test.xxx.com:50443/request-test，上述两个地址分别对应http及https访问的路径。

通过https://${云函数Url化域名}/${path}直接访问函数，其中${path}是配置的函数触发路径或其子路径。

使用 HTTP 访问云函数时，HTTP 请求会被转化为特殊的结构体，称之为集成请求，结构如下：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

使用GET请求https://${云函数Url化域名}/${functionPath}?a=1&b=2，云函数接收到的event为

示例源码如下，请查看 pre > code 标签中的内容

使用POST请求https://${云函数Url化域名}/${functionPath}，云函数接收到的event.body为请求发送的数据，uni.request默认content-type为application/json

示例源码如下，请查看 pre > code 标签中的内容

云对象使用url化配置仍需按照上文的操作步骤来，参考：url化操作步骤

调用url化的云对象时，以url化路径/云对象方法名形式的链接访问云对象的方法。例如：云对象配置的触发路径是/todo，调用/todo/addTodo即会触发云对象的addTodo方法。方法区分大小写且不可含/。

2022年11月11日之前，访问路径只能以方法名结尾，在此时间之后调整为，允许使用多段路径访问云对象方法。仍以上述配置为例，/todo/addTodo/self和/todo/addTodo/group都会调用云对象的addTodo方法。

url内query部分会被转换成云对象方法的入参。以下面的todo云对象为例

示例源码如下，请查看 pre > code 标签中的内容

如果通过https://xxx.com/todo/addTodo?title=todo-title&content=todo-content调用云对象，todo方法内的console.log会输出以下内容{title: 'todo-title', content: 'todo-content'}

需要注意的是自url内解析出的参数均为字符串类型。

云函数、云对象可以返回string、object、number等类型的数据，或者返回 集成响应，uniCloud会将返回值转化为正常的 HTTP 响应。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回的Object会被转换为 JSON，同时 HTTP 响应的content-type会被设置为 application/json：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

云函数可以返回如下这样特殊结构的集成响应，来自由地控制响应体：

示例源码如下，请查看 pre > code 标签中的内容

headers内可以返回传统服务器的所有响应头，包括Set-Cookie、Content-Type等

将content-type设置为text/html，即可在body中返回 HTML，会被浏览器自动解析：

阿里云默认域名无法返回html并在浏览器中展示，只可以触发下载（无法修改Content-Disposition）。绑定自定义域名无此限制

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

将content-type设置为application/javascript，即可在body中返回 JavaScript 文件：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果返回体是诸如图片、音视频这样的二进制文件，那么可以将isBase64Encoded设置为true，并且将二进制文件内容转为 Base64 编码的字符串，例如：

示例源码如下，请查看 pre > code 标签中的内容

最终 HTTP 响应为一张 PNG 图片：

示例源码如下，请查看 pre > code 标签中的内容

如需重定向或返回4xx，5xx等自定义状态码等，可以使用如下方式

注意：阿里云默认域名不支持在返回的header里面使用location，绑定自定义域名能正常使用

示例源码如下，请查看 pre > code 标签中的内容

在某些场景下，cookie依然占有重要地位，例如在云函数URL化的情况下，获取客户端的状态

在云函数中使用cookie需要依赖cookie库npm页面地址 ，可以通过npm install cookie 安装

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (js):
```js
{
    path: 'HTTP请求路径，如 /hello',
    httpMethod: 'HTTP请求方法，如 GET',
    headers: {HTTP请求头},
    queryStringParameters: {HTTP请求的Query，键值对形式},
    body: 'HTTP请求体',
    isBase64Encoded: 'true or false，表示body是否为Base64编码'
}
```

Example 2 (js):
```js
{
    path: 'HTTP请求路径，如 /hello',
    httpMethod: 'HTTP请求方法，如 GET',
    headers: {HTTP请求头},
    queryStringParameters: {HTTP请求的Query，键值对形式},
    body: 'HTTP请求体',
    isBase64Encoded: 'true or false，表示body是否为Base64编码'
}
```

Example 3 (js):
```js
{
    path: '/',
    httpMethod: 'GET',
    headers: {
        'host': 'xxx.example.com',
        'connection': 'close',
        'user-agent': 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_14_6) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/79.0.3945.88 Safari/537.36',
        'accept': 'text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9',
        'accept-encoding': 'gzip, deflate, br',
        'accept-language': 'zh-CN,zh;q=0.9,en;q=0.8'
    },
    isBase64Encoded: false,
    body: ''
}
```

Example 4 (js):
```js
{
    path: '/',
    httpMethod: 'GET',
    headers: {
        'host': 'xxx.example.com',
        'connection': 'close',
        'user-agent': 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_14_6) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/79.0.3945.88 Safari/537.36',
        'accept': 'text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9',
        'accept-encoding': 'gzip, deflate, br',
        'accept-language': 'zh-CN,zh;q=0.9,en;q=0.8'
    },
    isBase64Encoded: false,
    body: ''
}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/frv/dev.html

**Contents:**
- # 开发指南
  - # App端接入
    - # 接入流程
    - # 客户端接口
      - # 获取实人认证设备信息
      - # 调起实人认证界面
      - # iOS平台自定义UI
  - # 网页端接入
    - # 接入流程
    - # 认证触发页面

uni实人认证相关功能建议或问题，可以加入uni-im交流群进行讨论，点此加入

uni实人认证服务，分前端api和云端api，云端为uniCloud API。

如开发者的业务不在uniCloud上，需参考云函数url化文档编写云函数提供http接口供外部访问，由uniCloud获取到认证结果后转交给开发者的非uniCloud服务器上。

首先在uniCloud服务空间新建一个云函数/云对象，用于处理实人认证业务。新建时在云函数的扩展库中配置uni-cloud-verify扩展库。

在客户端和uniCloud云函数中调用如下api，实现下图流程：

如下描述为uni-app的客户端API，uni-app x的客户端API文档另见

调用刷脸前通过客户端先获取设备信息，调用uni.getFacialRecognitionMetaInfo

const metaInfo = uni.getFacialRecognitionMetaInfo();

通过云函数获取certifyId后，在客户端调用uni.startFacialRecognitionVerify 打开认证界面，通过刷脸操作获取认证结果。

uni.startFacialRecognitionVerify(OBJECT)

注: 颜色字符串格式为“#RRGGBB”，RRGGBB为十六进制字符串，如红色("#FF0000")

示例源码如下，请查看 pre > code 标签中的内容

iOS平台不支持通过参数的方式修改刷脸页的提示文案，但可以通过自定义bundle文件的方式修改提示内容以及国际化信息

APBToygerFacade.bundle文件下载

首先需要下载APBToygerFacade.bundle文件，可通过修改APBToygerFacade.bundle中的内容自定义多语言文案，如 zh-Hans.strings 代表中文文案，en.strings 代表英文文案，内容格式为 "APBToygerFacade:xxxA"="xxxB"，xxxA 为目标修改文案，xxxB 为修改后的文案，示例内容如下：

示例源码如下，请查看 pre > code 标签中的内容

此处文案修改后需要完整测试回归 UI 以及文案变化影响，以免影响用户体验。修改后的bundle文件配到项目根目录的 nativeResources -> ios -> Resources 路径下后打包即可，详情参照iOS原生应用配置文件和资源

本地运行需要HBuilderX版本 >= 4.81.2025091909-alpha

网页端需要构建认证触发页面和结果显示页面：

在网页端和uniCloud云函数中调用如下api，实现下图流程：

1.先获取设备信息，调用uni.getFacialRecognitionMetaInfo

const metaInfo = uni.getFacialRecognitionMetaInfo();

2、调用云函数/云对象获取certifyUrl，并在浏览器中加载该链接进行实人认证

示例源码如下，请查看 pre > code 标签中的内容

认证结束后，页面会跳转至调用getCertifyUrl接口时传入的returnUrl（结果显示页面）并携带认证结果数据。

示例源码如下，请查看 pre > code 标签中的内容

实人认证相关接口由uni-cloud-verify扩展库提供，调用uniCloud.getFacialRecognitionVerifyManager()需云函数/云对象中加载对应的扩展库。参考

示例源码如下，请查看 pre > code 标签中的内容

Object GetFacialRecognitionVerifyManagerOptions

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

Object GetCertifyIdOptions

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

Object GetCertifyIdOptions

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

Object GetAuthResultOptions

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

可以通过try catch捕获接口抛出的错误，接口抛出的错误为标准的uni错误对象

示例源码如下，请查看 pre > code 标签中的内容

由于实人认证涉及费用，为避免其他人盗刷您的余额，您应当谨慎编码，防止漏洞。一般可以通过一个用户每天限制实名次数来实现防刷，未登录用户禁止调用认证接口。如果有更高的安全需求可以使用uni安全网络，可以有效防止伪造客户端请求，详见

非uniCloud的传统服务器，可通过本插件方便调用uni实人认证

如果您的业务没有部署在 uniCloud 上，可以通过 uni-frv-external 来实现实人认证功能。 uni-frv-external 集成了实名认证前端组件和云端云对象，适用于没有使用uniCloud或没有使用uni-id账号体系的项目。

如果您的业务使用uniCloud开发，不推荐使用此插件，可以通过实人认证云函数接口调用或者使用uni-id-pages 插件，uni-id-pages 内同样集成了实名认证前端组件和云端云对象。

插件下载地址：https://ext.dcloud.net.cn/plugin?name=uni-frv-external

示例源码如下，请查看 pre > code 标签中的内容

但此业务数据量较大，为了维持服务的稳定性，只能查看30天内的某1天的全部调用记录，默认选择当天。

系统可查看实人认证每日调用汇总数据，包括每日请求次数、每日请求成功次数、每日计费金额等汇总数据。

实人认证配置文件路径：uniCloud/cloudfunctions/common/uni-config-center/uni-frv-external-co/config.json

示例源码如下，请查看 pre > code 标签中的内容

将uni-frv-external插件导入至项目中，由于uni-frv-external提供的实名认证入口是组件形式，需要自行准备实名认证页面，将uni-frv-external-realname引入至页面中。

示例源码如下，请查看 pre > code 标签中的内容

以下是start事件的返回值，用于开发者向业务服务器获取certifyId时使用。获取后调起人脸识别界面。

以下是finish事件的返回值，用于开发者向业务服务器查询认证结果。

startFacialRecognitionVerify(certifyId: string)方法说明

在 start 事件中获取到 certifyId 之后，通过 startFacialRecognitionVerify 方法调起人脸识别界面。 详细使用方式，参考下方示例。

示例源码如下，请查看 pre > code 标签中的内容

uni-frv-external-co 只支持URL化方式访问，在调用之前需要在uniCloud控制台-云函数中设置 uni-frv-external-co 的URL路径。 为了保证URL化后的网络传输安全，内置了uni-cloud-s2s 公共模块的鉴权校验功能，对请求进行安全校验。

uni-frv-external-co提供的接口，默认开启了鉴权验证。 请求鉴权能力由 uni-cloud-s2s 公共模块提供，了解 uni-cloud-s2s 详见

支持以下两种认证方式，根据业务需求选择不同的认证方式

如在您的业务也在uniCloud并且需要签名请求认证，可以使用uni-cloud-s2s提供的getSecureHeaders方法生成签名请求头 详见

如果在uniCloud之外的场景中使用签名认证方式请求，参考非云函数场景签名方法

示例源码如下，请查看 pre > code 标签中的内容

以下示例的请求地址均为示例，在实际使用中将更换为云函数URL化地址。

示例源码如下，请查看 pre > code 标签中的内容

获取认证结果（getAuthResult）

示例源码如下，请查看 pre > code 标签中的内容

以下示例的请求地址均为示例，在实际使用中将更换为云函数URL化地址。

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (js):
```js
uni.startFacialRecognitionVerify({
    certifyId:"",
    progressBarColor: "#CC0000", //刷脸圈的颜色
    screenOrientation: "port", //认证界面UI朝向
    success:(e)=>{
        console.log(JSON.stringify(e))
    },
    fail:(e)=>{
        console.log(JSON.stringify(e))
    },
    complete:(e)=>{
        console.log(JSON.stringify(e))
    }
})
```

Example 2 (js):
```js
uni.startFacialRecognitionVerify({
    certifyId:"",
    progressBarColor: "#CC0000", //刷脸圈的颜色
    screenOrientation: "port", //认证界面UI朝向
    success:(e)=>{
        console.log(JSON.stringify(e))
    },
    fail:(e)=>{
        console.log(JSON.stringify(e))
    },
    complete:(e)=>{
        console.log(JSON.stringify(e))
    }
})
```

Example 3 (text):
```text
"APBToygerFacade:xxxA"="xxxB";
"APBToygerFacade:当前设备不支持刷脸"="当前设备不支持刷脸";
"APBToygerFacade:拿起手机眨眨眼"="拿起手机，眨眨眼";
"APBToygerFacade:再试一次"="再试一次";
"APBToygerFacade:无法启动相机"="无法打开相机";
"APBToygerFacade:网络不给力"="网络异常";
```

Example 4 (unknown):
```unknown
"APBToygerFacade:xxxA"="xxxB";
"APBToygerFacade:当前设备不支持刷脸"="当前设备不支持刷脸";
"APBToygerFacade:拿起手机眨眨眼"="拿起手机，眨眨眼";
"APBToygerFacade:再试一次"="再试一次";
"APBToygerFacade:无法启动相机"="无法打开相机";
"APBToygerFacade:网络不给力"="网络异常";
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/rundebug.html

**Contents:**
- # 云函数/云对象运行方式介绍
- # 本地运行云函数
- # 上传并运行云函数
- # 客户端联调云函数
- # HBuilderX本地uniCloud运行环境介绍
  - # 本地环境只有node运行环境
  - # node版本差异
  - # 本地环境的云函数没有超时限制
  - # 扩展库功能差异
  - # return 策略差异

云函数或云对象，在开发期间，可以在HBuilderX提供的本地环境运行，也可以连接现网uniCloud云端运行。

注意：本地运行环境只包括云函数和 DB Schema，数据内容必须在云端。因为本地运行环境没有MongoDB。

云函数/云对象可以自己直接在本地或云端的云函数环境里运行，也可以由uni-app客户端连接云函数，触发本地或云端的运行环境进行联调运行。

云对象属于云函数的一种，所以很多界面菜单或文档没有单独强调时，“云函数”将包含“云对象”。

如果没有安装本地运行插件，按照提示安装即可。本地运行云函数需HBuilderX 2.8.1+

运行后将打开云函数控制台，在控制台看到运行结果和日志输出。

在HBuilderX的uniCloud本地运行插件的node环境中直接运行云函数或云对象。

在云函数编辑器里，按Ctrl+r运行快捷键（或点工具栏的运行），可看到运行云函数的若干菜单。Ctrl+r然后回车或选0执行本地运行，即可立即在控制台看到运行结果和日志输出。如下图所示：

运行云函数时，如需要给云函数传参，又不想启动客户端，那么可以通过配置json文件来传测试参数。

在云函数对应的目录右键可以配置运行测试参数，如下图，选择之后会生成一个形如${函数名}.param.json的文件，此文件内容会在云函数上传并运行以及本地运行云函数时作为参数传入云函数内。详细用法可参考：配置运行测试参数

在项目管理器里右键点击云函数的目录，在弹出菜单中可选择“上传并运行云函数”。此外也可以打开此目录下的文件然后使用快捷键Ctrl+r，在弹出菜单中选择“上传并运行云函数”。

对于云函数，上传并运行时会自动带上配置的运行测试参数。请参考：配置运行测试参数

运行含有uniCloud的uni-app项目，除了启动客户端控制台外，还会启动uniCloud控制台。

可以在客户端控制台的右上角切换是连接本地云函数还是云端云函数，如下图所示

此时客户端的日志和云函数的日志都可以看到，联调非常方便。

注：小程序开发需要注意，开发期间应关闭域名校验来建立和本地调试服务的连接，切勿使用HBuilderX的运行菜单发布体验版以及线上版。体验版和最终上线的版本应该以发行模式进行编译。

切换连接云端云函数还是本地云函数之后会在项目下的.hbuilderx目录创建一个launch.json文件。

一个典型的launch.json是如下形式的（无需手动创建此文件）

示例源码如下，请查看 pre > code 标签中的内容

HBuilderX 2.8.1+ 支持uniCloud本地运行插件。

不管是云函数直接本地运行，还是客户端连接本地云函数，都使用的是 uniCloud本地运行插件。

本地运行环境与uniCloud现网的差别：

也就是云函数、DB Schema可以使用本地，但本地没有MongoDB、没有redis、没有云存储，数据内容仍然存放在uniCloud现网服务空间。数据库索引也在云端才生效。

本地运行的nodejs版本为node12。

服务空间的nodejs版本可以选择8或12，如果你使用了nodejs的api，在本地测试之后部署到云端建议测试一下兼容性。如果只使用uniCloud的api，无需顾虑兼容性。

云函数超时时间、运行内存配置，在本地调试时不会生效。

HBuilderX自带的uniCloud环境内扩展库的能力仅支持到此HBuilderX发布时，需要更新HBuilderX才可以使用扩展库后续增加的能力

uniCloud云端的云函数使用的时区是utc+0，本地运行时使用的是本机时间，中国一般是+8。在使用“时间戳”时两者没有差异，但如果要获取年、月、日、小时要注意时区的差异。

以下方式可以获取指定时区的年、月、日、小时，可以参考一下

示例源码如下，请查看 pre > code 标签中的内容

推荐使用<uni-dateformat>组件格式化显示日期，详情

HBuilderX 3.4.0之前的版本“本地运行云函数”时云函数内callFunction会调用云端已部署的云函数，HBuilderX 3.4.0及之后的版本会调用本地云函数

“客户端连接本地云函数时”云函数内callFunction会调用本地云函数

请务必注意云函数在本地运行时依然是连接的云端数据库与存储

云函数上传文件到云存储只有腾讯云支持。当然也可以在前端直接上传文件，此时阿里云腾讯云均支持。

插件市场销售的加密云函数或公共模块，在未购买获得源码前，无法在本地运行。本地运行时会自动请求云端已部署的云函数。请留意控制台输出。

发送clientDB请求时，如果使用了加密的action（在插件市场销售），当前请求会使用云端已部署资源而不是本地资源（包括schema、validateFunction、action），请留意控制台输出。

云函数在云端运行于一个只读文件系统内（仅/tmp目录可以写入文件），本地运行时没有这些限制。如需在云端运行时写入文件请在/tmp目录下操作

在云函数的上传运行菜单或右键菜单中，有配置运行测试参数的功能。

可以打开一个json，配置运行参数。配置该json后，运行云函数时会将该json作为云函数调用的上行参数处理，可以在云函数中接收到参数。

在云函数目录右键运行云函数，也可以在云函数编辑器里，按Ctrl+r运行快捷键，或点工具栏的运行

如果需要模拟客户端类型可以在运行参数内添加clientInfo字段，完整字段列表见下方说明

示例源码如下，请查看 pre > code 标签中的内容

客户端调用云函数时自动在data内加入了uniIdToken，使用配置参数运行时也一样在参数内传入即可

示例源码如下，请查看 pre > code 标签中的内容

右键点击云对象时选择运行-本地云对象或调试运行-本地云对象时，会自动创建运行参数文件${objName}.param.js，可在此文件内以以下格式配置参数，配置完毕后再次运行即可。

其中const clientInfo = {xxx}为模拟客户端信息。完整clientInfo列表请参考：getClientInfo

login('xxx', 'xxx')用于指定调用的方法名和参数。

示例源码如下，请查看 pre > code 标签中的内容

HBuilderX 3.2.10起，本地运行云函数及客户端连接本地云函数支持断点调试

开启断点调试方式如下图所示，在uniCloud本地运行环境启动后，在uniCloud控制台右上角选择开启断点调试。

开启调试后会出现调试界面，如下图所示。和浏览器的调试功能类似，详情可以参考：JavaScript调试器

在调试文件的编辑器界面的行号处双击可以插入断点，也可以右键选择更多操作（添加/删除/禁用断点）

如需从调试界面切换回项目视图，可以在项目管理器底部点击按钮进行切换

uni-app前端也支持debug调试，注意不要混淆。

在调试面板上方有断点step按钮，鼠标悬浮上去可看到快捷键。可以单步调试。调试面板的使用教程同客户端调试，详见

发布后的云函数，在 uniCloud web控制台 -> 云函数 下也有日志。

通过console api打印的日志会在云端记录。

腾讯云日志服务为套餐外单独计费项 。如果你购买了包月套餐，在使用日志服务时会产生额外费用（日志服务为按量计费，从余额扣除）。为避免因日志服务欠费引发其他按量计费资源不可使用，目前新建腾讯云服务空间默认关闭了日志服务，可在 uniCloud web控制台 -> 云函数 -> 日志中开启。

腾讯云套餐能力变更，自2025年8月31日起将调整为按照套餐提供日志保存时长，不再支持自定义保存时长，详见相关公告

2025年8月31日前仍可以设置日志保存时长。

**Examples:**

Example 1 (js):
```js
{
    "version": "0.0.1",
    "configurations": [
      {
        "app-plus": {
          "launchtype" : "local" // app平台连接本地云函数
        },
        "default": {
          "launchtype" : "remote" // 未配置的平台连接云端云函数
        },
        "h5": {
          "launchtype" : "remote" // h5平台连接云端云函数
        },
        "provider": "aliyun", // 如果项目仅关联一个服务空间无需此参数，支持的值：aliyun，tcb
        "type": "uniCloud", // 标识此项配置为uniCloud配置，必填
        "systemLog": false // 设置为false之后关闭云函数控制台的系统日志（主要是云函数入参、返回值，错误信息不会关闭）
      }
    ]
}
```

Example 2 (js):
```js
{
    "version": "0.0.1",
    "configurations": [
      {
        "app-plus": {
          "launchtype" : "local" // app平台连接本地云函数
        },
        "default": {
          "launchtype" : "remote" // 未配置的平台连接云端云函数
        },
        "h5": {
          "launchtype" : "remote" // h5平台连接云端云函数
        },
        "provider": "aliyun", // 如果项目仅关联一个服务空间无需此参数，支持的值：aliyun，tcb
        "type": "uniCloud", // 标识此项配置为uniCloud配置，必填
        "systemLog": false // 设置为false之后关闭云函数控制台的系统日志（主要是云函数入参、返回值，错误信息不会关闭）
      }
    ]
}
```

Example 3 (js):
```js
// 获取偏移后的Date对象，例如utc+x时offset就传x
function getOffsetDate (offset) {
  return new Date(
    Date.now() + (new Date().getTimezoneOffset() + (offset || 0) * 60) * 60000
  )
}

// 获取utc+8的小时数
const hour = getOffsetDate(8).getHours()

// 获取时间戳无需使用此方式utc+0时间戳是与utc+8时间戳一致的
```

Example 4 (js):
```js
// 获取偏移后的Date对象，例如utc+x时offset就传x
function getOffsetDate (offset) {
  return new Date(
    Date.now() + (new Date().getTimezoneOffset() + (offset || 0) * 60) * 60000
  )
}

// 获取utc+8的小时数
const hour = getOffsetDate(8).getHours()

// 获取时间戳无需使用此方式utc+0时间戳是与utc+8时间戳一致的
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-clientdb-component

文档地址已迁移至：unicloud-db 组件

---
