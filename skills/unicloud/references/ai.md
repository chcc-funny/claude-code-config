# Unicloud - Ai

**Pages:** 3

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-ai-buy.html

**Contents:**
- # 业务开通
  - # 开通流程
  - # 购买套餐
    - # 套餐升级说明
  - # 安全配置
  - # 调用记录
  - # 调用统计
- # 套餐说明
  - # 套餐生效中-续费
  - # 套餐生效中-升配

使用开发者账号登录uniCloud控制台 ，选择uni-ai栏目。

阅读uni-ai服务协议并点击协议下方的“同意协议并开通”按钮，便可开通uni-ai服务。

uni-ai付费服务按月度套餐购买，您可以根据业务规模，选择合适的套餐下单。

为提供更优质的AI服务体验，我们将于2025年6月25日正式推出uni-ai新版套餐体系。现将升级事宜说明如下:

系统提供了 uniCloud 服务空间白名单安全配置，可以提高接口调用安全性，防止被他人盗用。可点击“添加服务空间”按钮，选择相应的服务空间完成添加服务空间白名单，服务空间添加成功后，只有列表中的服务空间才可以调用当前账号下的uni-ai接口。此列表为空时，不校验调用方的服务空间。

系统可查看uni-ai接口每日调用汇总数据，包括每日调用次数、每日调用成功次数、每日消耗token数等汇总数据。

系统可查看uni-api接口每日调用汇总数据，包括每日调用次数、每日调用成功次数、每日消耗token数等汇总数据。

在uni-ai套餐信息页面点击续费按钮可以对套餐进行续费操作。

在uni-ai套餐信息页面点击变配按钮可以对套餐进行升配操作。升配时需要补足差价。 例: 2023年6月16日，购买2个月体验版套餐，到期时间为2023年8月16日 00:00:00，包月单价为4.5元/月。 在不同的时间点操作升配，需要支付的差价是不同的。 假如选择在第一个月2023年6月17日，将该套餐升级为45元/月的45元版套餐。则需要补差价2个月*(45-4.5)=81元 假如选择在第二个月套餐到期的前一天2023年8月15日，将该套餐升级为45元/月的45元版套餐。则需要补差价1个月*(45-4.5)=40.5元

在uni-ai套餐信息页面点击变配按钮可以对套餐进行降配操作。

套餐到期后，套餐状态将被设置为禁用，无法再使用uni-ai相关功能。如需继续使用，您需要新购套餐。 套餐处于禁用状态后，以您执行新购操作的时间为起点计算包月时长，例如您的套餐在2023年06月10日到期，在2023年06月15日执行新购操作,购买时长为1个月，那么套餐的到期时间即为2023年7月15日。

注意：以下所有折合价格均以4.5元体验版套餐为基准计算得出，套餐规格越高，实际折合价格越低，优惠力度越大。套餐升级说明

本地运行需要HBuilderX版本 >= 4.73

鉴于临时鉴权 token 方案直接请求 AI 厂商接口（绕行 DCloud 服务器），且 AI 厂商次日出具账单，因此通过计费网关调用该方案所产生的 token 消耗，将于次日下午 1 点左右完成账单结算。结算时，系统将自动将消耗量转换为 utoken，并从您的 uni-ai 套餐余量中扣除。

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-ai-chat.html

**Contents:**
- # 简介
- # 体验步骤
- # 配置
- # stream流式响应实现解析
  - # 注意事项
- # 营运专题
  - # 流程概述
- # 二次开发
  - # 实现通过支付获取积分
- # 常见错误

支持HBuilder版本，正式版 3.7.10+，Alpha版 3.8.0+

uni-ai-chat是基于uni-ai的聊天项目模板。它包含一个前端页面(路径：/pages/chat/chat.vue)和一个云对象(路径：uniCloud/cloudfunctions/uni-ai-chat/index.obj.js)

它支持上文总结、流式响应，把众多复杂的ai聊天逻辑都封装好了。

插件下载地址：https://ext.dcloud.net.cn/plugin?name=uni-ai-chat

文件路径 uniCloud/cloudfunctions/common/uni-config-center/uni-ai-chat/config.json

目前的配置文件包括是否开启内容安全，即是否检查用户输入和ai返回结果的合规性。开启后，会延缓一定的响应时间，但保证了合规性。

这里内置的内容安全是基于uni-sec-check插件，它是免费的，但有一些限制条件，请务必阅读该插件的文档：https://uniapp.dcloud.net.cn/uniCloud/uni-sec-check.html。

如果你需要使用其他的内容安全检测方案，请自行集成。

注意：如果对ai返回结果进行内容安全检查，会导致stream流式响应失效。

当访问 AI 接口时，如果生成的回复内容过大，响应时间会很长，导致前端用户需要等待很长时间才能收到结果。所以流式响应可以减少前端用户的等待，让ai回复的内容一个字或一段话逐步出现在前端用户的界面上。

uni-ai-chat的流式响应，调用的是uni-ai的llm API中的stream参数。

而stream参数是基于云函数的sse通道封装的。

而sse通道是基于uni-push2 封装的。

所以使用流式响应必须给应用开通uni-push。

流式响应的使用需客户端先通过 new uniCloud.SSEChannel() 创建 SSE 通道，并获得 channel 值（详情请参考：https://uniapp.dcloud.net.cn/uniCloud/sse-channel.html#create-sse-channel ）。在客户端向 uniCloud 云对象发起请求时，需要将该 channel 值作为参数一同携带；然后 uniCloud 云对象与 uni-ai 建立 流式响应(stream) 通讯，云对象监听 uni-ai 返回的分片数据，在接收到数据后再通过 sse-channel (反序列化消息通道 )向客户端推送消息。

v1.0.3起提供了商业化能力，与uni-ai对话消耗积分。

积分可通过看激励视频广告 获得。 如需要通过支付获取积分，可自行二次开发，接入uni-pay。

开通广告；在uni-ad 官网点击菜单广告设置在应用列表，找到你的应用点击开通广告

创建激励视频广告位；在应用列表 点击应用详情再点击新建广告位；如下图：广告类型选激励视频广告，配置服务器回调，选uni-ai-chat部署的uniCloud服务空间，回调云函数名称选：reward-video-callback

注意：因为广告服务器回调走的是云端，以上配置项，配置完成后记得上传。

示例源码如下，请查看 pre > code 标签中的内容

更多uniIdRouter自动路由详情参考：https://uniapp.dcloud.net.cn/uniCloud/uni-id/summary.html#uni-id-router

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

uni-ai相关错误请参考：uni-ai错误码

错误信息："certificate has expired" 请参考文档：云函数通过https访问其他服务器时出现“certificate has expired”

错误信息："Wx0e203209e27b1e66 插件未授权使用 添加插住(env: Windows,mp,1.06.2303060；1ib: 2.31.1)" 请参考文档：uni-ad微信小程序广告开通指南

DCloud基于uni-ai提供了很多开源模板，除了本项目uni-ai-chat，还有：

更多问题欢迎加入uni-ai官方交流群 QQ群号:699680439

**Examples:**

Example 1 (json):
```json
"uniIdRouter": {
	"loginPage": "uni_modules/uni-id-pages/pages/login/login-withoutpwd",
	"needLogin": [
		"pages/chat/chat"
	],
	"resToLogin": true
}
```

Example 2 (json):
```json
"uniIdRouter": {
	"loginPage": "uni_modules/uni-id-pages/pages/login/login-withoutpwd",
	"needLogin": [
		"pages/chat/chat"
	],
	"resToLogin": true
}
```

Example 3 (unknown):
```unknown
uni-ai-chat
├── uniCloud
│   ├── cloudfunctions
│   │   ├── common                         公共模块目录
│   │   │   ├── uni-config-center          uniCloud 配置中心
│   │   │   │   ├── uni-ad
│   │   │   │   │   └── config.json        广告信息配置
│   │   │   │   ├── uni-ai-chat
│   │   │   │   │   └── config.json        ai对话项目配置文件详情查看
│   │   │   │   ├── uni-id
│   │   │   │   │   ├── config.json        身份信息配置文件
│   │   │   │   │   └── hooks
│   │   │   │   │      └── index.js        用户注册钩子文件
│   │   │   │   └── uni-open-bridge        三方平台认证凭据管理配置
│   │   │   └── uni-sec-check              内容安全检测公共模块
│   │   ├── reward-video-callback          激励视频广告回调云函数
│   │   ├── uni-ai-chat                    uni-ai-chat云对象
│   │   └── uni-open-bridge                三方平台认证凭据管理模块云对象
│   └── database
│       ├── newQuery.jql
│       └── uni-ai-chat.schema.json
├── components
│   ├── uni-ad-rewarded-video               激励视频广告组件
│   └── uni-ai-msg                          消息内容渲染组件
├── lib                                     资源文件目录
│   ├── highlight
│   │   ├── github-dark.min.css             代码高亮库样式文件
│   │   └── highlight.min.js                代码高亮库脚本文件
│   ├── html-parser.js                      HTML String转nodes数组脚本文件
│   └── markdown-it.min.js                  Markdown 渲染库脚本文件
├── pages                                   页面目录
│   └── chat                                对话页面
├── static                                  静态资源目录
├─ uni_modules                              uni-app模块目录
│   ├── uni-id-pages                        统一身份信息管理模块详情查看
│   ├── uni-open-bridge                     三方平台认证凭据管理模块详情查看
│   ├── uni-id-pages                        统一身份信息管理模块详情查看
│   └── uni-sec-check                       内容安全检测模块详情查看
├─ App.vue                                  应用配置，用来配置App全局样式以及监听 应用生命周期
├─ changelog.md                             项目更新日志
├─ config.js                                项目配置文件
├─ main.js                                  项目初始化入口文件
├─ manifest.json                            配置应用名称、appid、logo、版本等打包信息，详情参考
├─ pages.json                               配置页面路由、导航条、选项卡等页面类信息，详情参考
└─ redme.md                                 自述文件
```

Example 4 (js):
```js
'use strict';
// 读取配置的“支付1元可获得的积分数量”值
const uniAiChatConfig = require('uni-config-center')({
	pluginId: 'uni-ai-chat'
}).config()
module.exports = async (obj) => {
	let user_order_success = true;
	let { data = {} } = obj;
	let {
		user_id, //对应用户唯一身份标识
		total_fee, // 支付的金额
		order_no,
		out_trade_no
	} = data; // uni-pay-orders 表内的数据均可获取到

	let score = db.command.inc(uniAiChatConfig.earnedScore.pay * total_fee/100)
	let res = await db.collection('uni-id-users')
			.doc(user_id)
			.update({score})
	// console.log(res)
	return user_order_success;
};
```

---

## # 简介

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-ai-x.html

**Contents:**
- # 简介
- # 项目背景：
- # 功能和特点
  - # Android端demo：
- # 安装步骤
- # 常见问题
- # 交流群
- # 声明

uni-ai x，是一个开源的、全平台的、原生的、云端一体的ai聊天套件。

能够连接ai大模型，真流式接收和输出内容，原生渲染markdown。 基于跨平台原生开发框架 uni-app x 可以被编译为不同平台的编程语言，如：

市面上开源的AI聊天套件大多以Web端为主，像ChatGPT、DeepSeek等的App端并不开源。 而通过Web-view接入AI的体验差强人意，自己开发面临如下核心挑战：

uni-ai x由此应运而生，专注攻克全平台原生AI聊天场景的技术痛点。

uni-ai x功能上参考 deepseek 的客户端设计，并扩展了更多平台。

各端效果如下截图，依次平台为：iOS、Android、鸿蒙 web pc端：

前提条件：uni-ai x 支持的大语言模型服务商为阿里百炼 ，需要先注册账户并创建 API-Key

下载示例项目 打开uni-ai x插件下载地址：https://ext.dcloud.net.cn/plugin?name=uni-ai-x

不基于unicloud的项目，需要根据文档 提供获取临时鉴权 token 接口。并配置到/uni_modules/uni-ai-x/config.uts，bailian -> getToken 内

基于unicloud的项目，默认将通过 uni-ai-x-co 获取；

示例源码如下，请查看 pre > code 标签中的内容

默认例子（顶部被注释的代码）适用于基于 unicloud + uni-id-pages-x 的项目的，解开注释即可使用。 非 unicloud 项目，参考此示例简单修改即可

Provider 服务商 @Provider

LLMModel 模型 @LLMModel

更多问题欢迎点此 加入uni-ai官方交流群

当前项目正在快速迭代UI体验，请关注本项目，订阅更新通知。

**Examples:**

Example 1 (json):
```json
{
    "apiKey":{
        "bailian": "sk-2****7"
    } 
}
```

Example 2 (json):
```json
{
    "apiKey":{
        "bailian": "sk-2****7"
    } 
}
```

Example 3 (unknown):
```unknown
uni_modules/uni-ai-x/
├── components/                    
│   ├── uni-ai-x-setting/          // AI设置相关组件
│   ├── uni-ai-x-model/            // AI模型相关组件
│   ├── uni-ai-x-msg/              // 消息相关组件
│   ├── uni-marked-el/             // Markdown渲染相关组件
│   ├── uni-rotate-icon/           // 旋转图标组件
│   ├── uni-ai-icon/               // AI图标组件
│   ├── uni-ai-menu.uvue           // AI菜单组件
│   ├── msg-code.uvue              // 代码消息组件
│   ├── msg-tool-bar.uvue          // 消息工具栏组件
│   ├── uni-ai-chat.uvue           // AI聊天主组件
│   ├── input-tool-bar.uvue        // 输入工具栏组件
│   ├── add-chat-btn.uvue          // 新增对话按钮组件
│   ├── add-chat.uvue              // 新增对话组件
│   ├── ai-menu-left.uvue          // 顶部导航栏菜单左侧组件
│   └── ai-menu-right.uvue         // 顶部导航栏菜单右侧组件
├── sdk/                           // AI能力相关SDK
│   ├── index.uts                  // SDK主入口
│   └── types.uts                  // 类型定义
├── static/                        // 静态资源
│   ├── ai-provider/               // AI服务商图标目录
│   └── font/                      // 字体资源目录
├── pages/                         // 页面目录
│   └── uni-ai.uvue                // AI聊天主页面
├── uniCloud/                      // 云函数相关
│   └── cloudfunctions/            // 云函数目录（属于服务器端文件，不参与打包）
│       └── uni-ai-x-co/        // AI聊天云函数
│           ├── index.obj.js       // 云函数主入口
│           ├── utils.js           // 云函数工具
│           └── package.json       // 云函数依赖描述
├── config.uts                     // 插件配置文件
├── package.json                   // 插件依赖与元数据
├── readme.md                      // 插件说明文档
└── changelog.md                   // 插件更新日志
```

---
