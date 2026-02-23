# Unicloud - Other

**Pages:** 50

---

## # 开发指南

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-live/dev.html

**Contents:**
- # 开发指南
- # 客户端
  - # uni-app
    - # 推流
    - # 拉流
  - # uni-app x
    - # 推流
    - # 拉流
- # 云函数
  - # 启用uni-cloud-live扩展库

uni直播可在uni-app或者uni-app x中快速集成，同时也支持使用第三方推流工具和拉流工具使用，详见

以下介绍在uni-app中如何实现推流和拉流，详细的示例代码请参考

uni-app 使用 live-pusher 组件进行推流。

示例源码如下，请查看 pre > code 标签中的内容

微信小程序端使用live-player 组件进行直播拉流；web/app端，使用video 组件进行直播拉流。

示例源码如下，请查看 pre > code 标签中的内容

在 uni-app x 中推拉流， 需要 HBuilderX 4.81 及以上版本。

在 uni-app x 推流前，需要申请授权应用包名与推流地址域名，如需申请请加入uni直播技术交流群 联系管理员，申请会在一个工作日内处理完。

示例源码如下，请查看 pre > code 标签中的内容

uni-app x 使用 live-pusher 组件进行推流。

示例源码如下，请查看 pre > code 标签中的内容

app端和小程序都使用live-player 组件进行直播拉流，web端使用video 组件进行直播拉流。

示例源码如下，请查看 pre > code 标签中的内容

uni直播除了通过uniCloud控制台操作外，还可以在云函数中通过API创建推拉流。

uni直播是单独的扩展库，开发者需手动将uni-cloud-live扩展库添加到云函数或云对象的依赖中。

uni-cloud-live 扩展库主要的功能就是生成推流地址和拉流地址，生成的地址可以直接在客户端使用。

生成推拉流地址时无需提前创建直播流，生成地址时会自动创建。

示例源码如下，请查看 pre > code 标签中的内容

API: uniCloud.getLiveManager()

API：liveManager.stream.create(name)

示例源码如下，请查看 pre > code 标签中的内容

API: liveManager.stream.list(params: Params)

API: liveManager.stream.detail(name: string)

API: liveManager.stream.delete(name: string)

API: liveManager.stream.forbidden(name: string)

API: liveManager.stream.release(name: string)

API: liveManager.stream.stop(name: string)

API: liveManager.stream.generatePushUrl(name: string | string[], domain: string)

如域名开启了时间戳鉴权，生成的连接会带上鉴权信息。

示例源码如下，请查看 pre > code 标签中的内容

API: liveManager.stream.generatePullUrl(name: string | string[], domain: string)

如域名开启了时间戳鉴权，生成的连接会带上鉴权信息。

示例源码如下，请查看 pre > code 标签中的内容

API: liveManager.domain.getPushDomainDetail(domain: string)

API: liveManager.domain.getPullDomainDetail(domain: string)

API: liveManager.domain.uploadCertificate(params: Params)

API: liveManager.domain.listCertificates(params: Params)

API: liveManager.domain.deleteCertificate(params: Params)

API: liveManager.domain.updateCertificate(params: Params)

API: liveManager.domain.updatePushDomainCertificate(params: Params)

API: liveManager.domain.updatePullDomainCertificate(params: Params)

**Examples:**

Example 1 (vue):
```vue
<template>
	<live-pusher
		id='livePusher'
		ref="livePusher"
		class="livePusher"
		:url="url"
		mode="SD"
		:muted="true"
		:enable-camera="true"
		:auto-focus="true"
		:beauty="1"
		whiteness="2"
		aspect="9:16"
		@statechange="statechange"
		@netstatus="netstatus"
		@error = "error"
	></live-pusher>
</template>

<script>
	export default {
		data() {
			return {
				url: ""
			}
		},
		onReady() {
			// 注意：需要在onReady中 或 onLoad 延时
			this.context = uni.createLivePusherContext("livePusher", this);
		},
		methods: {
			statechange(e) {
				console.log("statechange:" + JSON.stringify(e));
			},
			netstatus(e) {
				console.log("netstatus:" + JSON.stringify(e));
			},
			error(e) {
				console.log("error:" + JSON.stringify(e));
			},
			start: function () {
				this.context.start({
					success: (a) => {
						console.log("livePusher.start:" + JSON.stringify(a));
					}
				});
			},
			close: function() {
				this.context.close({
					success: (a) => {
						console.log("livePusher.close:" + JSON.stringify(a));
					}
				});
			}
		}
	}
</script>
```

Example 2 (vue):
```vue
<template>
	<live-pusher
		id='livePusher'
		ref="livePusher"
		class="livePusher"
		:url="url"
		mode="SD"
		:muted="true"
		:enable-camera="true"
		:auto-focus="true"
		:beauty="1"
		whiteness="2"
		aspect="9:16"
		@statechange="statechange"
		@netstatus="netstatus"
		@error = "error"
	></live-pusher>
</template>

<script>
	export default {
		data() {
			return {
				url: ""
			}
		},
		onReady() {
			// 注意：需要在onReady中 或 onLoad 延时
			this.context = uni.createLivePusherContext("livePusher", this);
		},
		methods: {
			statechange(e) {
				console.log("statechange:" + JSON.stringify(e));
			},
			netstatus(e) {
				console.log("netstatus:" + JSON.stringify(e));
			},
			error(e) {
				console.log("error:" + JSON.stringify(e));
			},
			start: function () {
				this.context.start({
					success: (a) => {
						console.log("livePusher.start:" + JSON.stringify(a));
					}
				});
			},
			close: function() {
				this.context.close({
					success: (a) => {
						console.log("livePusher.close:" + JSON.stringify(a));
					}
				});
			}
		}
	}
</script>
```

Example 3 (vue):
```vue
<template>
	<live-player
		src="rtmp://pull.example.com/live/streamName"
		autoplay
		@statechange="statechange"
		@error="error"
		style="width: 300px; height: 225px;"
	/>
</template>

<script>
    export default {
        methods:{
            statechange(e){
                console.log('live-player code:', e.detail.code)
            },
            error(e){
                console.error('live-player error:', e.detail.errMsg)
            }
        }
    }
</script>
```

Example 4 (vue):
```vue
<template>
	<live-player
		src="rtmp://pull.example.com/live/streamName"
		autoplay
		@statechange="statechange"
		@error="error"
		style="width: 300px; height: 225px;"
	/>
</template>

<script>
    export default {
        methods:{
            statechange(e){
                console.log('live-player code:', e.detail.code)
            },
            error(e){
                console.error('live-player error:', e.detail.errMsg)
            }
        }
    }
</script>
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/space/balance-merge.html

**Contents:**
- # 背景
- # 服务空间按量余额合并规则
  - # 新用户
  - # 存量用户
- # 如何确认服务空间使用的余额类型
- # 注意事项

uniCloud自发布上线至2024年以来，已接入了三家云厂商。由于各家云厂商账户、财务等体系及对接上线时间的不同，最初设计时各家云厂商的按量余额均独立存在。

随着业务发展，很多用户开始同时使用多家云厂商服务空间，余额也需要分别进行充值。为了更加方便的统一管理，uniCloud提供了按量余额合并功能。

此功能视每个用户账号开通及使用情况不同而不同，每个用户可合并的云厂商按量余额也有差异，具体需以合并时的提示为准。

自2024-07-23日起，新开通uniCloud服务空间的用户，将自动合并各厂商按量余额为服务空间通用按量余额，原阿里云按量余额、腾讯云按量余额、支付宝云按量余额充值入口将不再展示，后续无论使用哪个云厂商的按量计费类型的服务空间，都只需从服务空间通用按量余额充值入口充值，服务空间按量资源产生的费用，也将统一从服务空间通用按量余额中扣除。

如下图所示，历史存量用户在进入按量余额充值界面后会自动弹窗提示合并按量余额提醒，点击弹窗中的确认合并按钮，会自动将弹窗提示中符合条件的云厂商按量余额，合并到服务空间通用按量余额中。

由于历史原因，部分腾讯云或支付宝云服务空间用户的实际账户（用户自动在云厂商开通的账户），挂靠在腾讯云或支付宝云等云厂商下，无法通过DCloud统一账户代扣，因此存在部分用户的腾讯云或支付宝云按量余额无法合并的情况。此时选择合并云厂商按量余额后，除服务空间通用按量余额充值入口外，账户下依旧存在原腾讯云或支付宝云按量余额的充值入口。后续如使用未合并按量余额的云厂商的服务空间，产生的服务空间按量资源费用，依旧从云厂商按量余额中扣取。

如下方示例图片中展示的账户，仅能合并阿里云按量余额和腾讯云按量余额，合并后依旧存在支付宝云按量余额充值入口。此时用户使用阿里云和腾讯云服务空间的按量计费资源，只需从服务空间通用按量余额充值入口充值即可。但如果已使用或将来使用支付宝云服务空的按量计费资源，依旧需要从支付宝云按量余额充值入口充值。

存量用户我们会分批开放按量余额合并功能，如果您的账号未看到如上相关提示，请耐心等待，我们将在一定时间内全量开放上线。

在服务空间下单购买及服务空间详情中会显示按量余额类型，分为服务空间通用按量或云厂商按量余额。可根据余额类型来判断该空间具体使用的是哪个按量余额，然后根据情况进行充值

在费用中心，也可看到按量余额支持的具体云厂商

---

## # uni-cms

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-cms.html

**Contents:**
- # uni-cms
- # 介绍
- # 产品亮点
    - # 管理端截图：
    - # 用户端截图：
- # 功能介绍
  - # 文章管理
  - # 观看广告解锁全文
  - # 文章预览
- # 如何使用

uni-cms是全端的、云端一体的开源CMS内容管理系统。

它提供了完善的内容管理，文章编辑、全端渲染。甚至还内置了付费内容看广告解锁和AI生成文章等功能。

即帮助开发者提高开发效率，更提高了内容生产效率和变现效率。

客户端插件之所以起名为 uni-cms-article 。是因为未来可能还会拓展 uni-cms-image、uni-cms-video 等插件，实现对富媒体内容的管理。

需求建议、bug反馈请点击加入uni-cms交流群 反馈与交流。

支持文章保存草稿、发布、编辑、下架、删除、阅读量统计等功能。

创建文章时支持保存为草稿或者直接发布，当保存为草稿时，文章可以再次编辑，直到文章发布成功。 已发布的文章可以编辑，但是编辑后需要更新文章，才能生效。 当已发布的文章出现侵权或者一些原因需要隐藏时，可在文章列表中对该篇文章进行下架操作，下架后的文章将不会在前端展示，同时文章状态会变为“草稿”状态。

阅读量统计（PV）：每次打开文章详情页，都会向后端发送请求，在schema扩展中（uni-cms-articles.schema.ext.js）会对文章的阅读量进行加一统计。

使用观看广告解锁全文功能需要在uni-ad后台开通激励视频广告 。

目前H5端不支持广告，所以在H5端无法使用观看广告解锁全文功能

观看广告解锁全文功能，是uni-cms的核心功能之一。它可以帮助开发者快速变现，提高内容生产效率。

在文章未发布时可以通过文章预览功能，预览文章的渲染效果。

当使用文章预览功能时，需要部署uni-cms-article插件来实现文章预览功能。

预览密钥： 用于文章预览时的身份验证，防止文章被恶意预览。每个密钥有效期为2小时，过期后需要重新生成。

预览页面地址： 文章预览是访问的页面地址，固定为uni_modules/uni-cms-article/pages/detail/preview

小程序/APP预览： 打开uni-cms-article列表页面，点击顶部搜索文章，在输入框右侧点击扫一扫按钮，扫描预览二维码，即可在小程序/APP中预览文章。

网页预览： 输入部署uni-cms-article插件的网页地址，如果部署的路由是hash模式，需要在地址后面加上#，如：http://localhost:8080/# 如果部署的路由是history模式，直接写地址，如：http://localhost:8080/ 。

使用方式简单，只需导入对应的插件至项目中即可。

在插件市场中找到uni-cms ，将插件导入至uni-admin项目中。

如果还未使用过uni-admin，请先在HBuilderX新建项目时选择uni-admin项目。并需要了解uni-admin的相关知识。

导入uni-cms插件后，在 uni-admin 项目中找到 uniCloud/database 目录，右键点击“配置Schema扩展js的公共模块或扩展库”，在弹出的界面中选择 quill-delta-converter 公共模块并确定。

完成以上配置，运行启动uni-admin，在web管理后台，点击左侧菜单栏的菜单管理，添加“内容管理”菜单。

添加后刷新页面，在uni-admin左侧菜单，可看到内容管理的菜单项，点击即可进入相关页面。

管理端编辑的内容，在用户端呈现。在插件市场中找到uni-cms-article ，将插件导入至uni-app用户端项目中。

uni-cms-article 插件所在项目需要和 uni-cms 插件所在项目关联同一服务空间。

如果开发者同时开发管理管和客户端，可以在uniCloud目录上右键“关联服务空间”，在弹窗中选择“绑定其他项目的服务空间”，在列表中选择管理端项目并关联。

如果项目单独使用uni-cms-article插件，需要在unCloud/database目录上右键点击“创建Schema”来创建uni-cms-articles与uni-cms-categories表。

关联服务空间后，需要在uni-cms配置文件中，配置clientAppIds字段，值类型为数组，数组中每一项是客户端appId，详细配置文件参考

如需将文章列表页作为首页访问，需要修改pages.json文件，将文章列表页路径提升至pages数组的第一项，并且替换tabBar.list数组第一项为文章列表页路径，具体pages.json文件配置项参考pages.json文档 。

如果您的cms内容管理涉及多名作者登录。有2种处理方式。

首先作者们需要在uni-admin中注册账户。

然后系统管理员在uni-admin中新建一个文章作者角色。在 系统管理 - 角色管理 中操作，如下图所示：

然后系统管理员在 系统管理 - 用户管理 中，为已注册用户赋予作者角色。

如果作者属于外部人员，比如合作的自媒体。则不适合让外部人员登录你的admin系统。

此时合适的做法是新建一个项目做为作者端。也就是整个cms大系统，分为管理端、读者端、作者端。

目前uni-cms没有提供独立的作者端。有需求的开发者需自行改造uni-cms插件。

AI功能基于 uni-ai-chat 实现，uni-ai-chat 文档请参考uni-ai-chat 。

uni-ai-chat 支持 stream 流式响应，stream 流式响应基于 uni-push2.0 实现，uni-push2.0 文档请参考uni-push 。

如果开通了 uni-push 后将默认使用 stream 流式响应返回 AI 结果，如果未开通 uni-push 将使用普通响应返回 AI 结果。

uni-cms版本大于等于1.0.4时，无需在App.vue内初始化uni-im，uni-cms已经内置了初始化操作。

示例源码如下，请查看 pre > code 标签中的内容

如果目前的 uni-CMS 不能满足你的需求，你可以基于 uni-CMS 进行二次开发。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

负责处理与创建、更新和读取文章相关的各种逻辑

在创建（beforeCreate）和更新（beforeUpdate）文章之前，检测文章的标题、摘要、内容和封面图片是否包含敏感信息。若包含敏感信息，则抛出错误，提示用户修改。

在读取文章（afterRead）时，根据用户的阅读情况更新文章的阅读次数（view_count）。同时处理文章内容的解锁逻辑。如果文章包含解锁内容，根据用户的登录状态和解锁记录返回相应的内容。

checkContentSec：检测文本内容是否包含敏感信息。

checkImageSec：检测图片是否违规。

checkContentSecurityEnable：检查内容安全开关是否启用。

safeRequire：安全地引入模块，如果模块不存在，则抛出错误。

uni-cms的云端的配置文件统一使用uni-config-center。

云函数uni-cms、uni-cms-unlock-callback 都使用同一个配置文件

新建配置文件（如不存在），路径为 uni_modules/uni-config-center/uniCloud/cloudfunctions/common/uni-config-center/uni-cms/config.json，用于配置uni-cms，完整配置如下:

示例源码如下，请查看 pre > code 标签中的内容

目前富文本编辑器支持Web、微信小程序、App。不支持其他平台。底层基于Quill.js，详见https://quilljs.com/

如果编辑器在微信小程序或App使用，将不支持插件扩展，仅支持基本的富文本编辑功能

如果需要开发插件，将不能发布至微信小程序或者App，否则会出现编辑器无法使用的情况

Web端：支持插件开发，支持所有Quill.js的功能

小程序端/App端：不支持插件开发，仅支持基本的富文本编辑功能，超链接插入将被转换为MarkDown格式，如插入广告解锁ToolBar，将会转会为图片，但不影响前端正常渲染，仅需编辑时注意

由于自定义了 toolbar 的配置，所以需要在 uni_modules/uni-cms/components/editor/web/formats 目录下添加对应的格式文件，例如 image.js 文件，用于处理图片标签格式，代码如下:

示例源码如下，请查看 pre > code 标签中的内容

每一个格式或者模块都必须导出一个方法, 参数接收 Quill 对象，该方法必须返回一个对象，对象的 key 为格式或者模块的名称，value 为对应的格式或者模块，例如:

示例源码如下，请查看 pre > code 标签中的内容

在 uni_modules/uni-cms/components/editor/web/index.js 文件中引入image.js文件，例如:

示例源码如下，请查看 pre > code 标签中的内容

在 uni_modules/uni-cms/components/editor/editor.vue 中找到 toolbar H5的条件编译区块，添加插入图片按钮，例如:

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

当用户端浏览文章时，查询文章详情会触发在uni-cms-articles.schema.ext.js（schema扩展库）中定义的数据库读取触发器，在这段js中验证用户/设备是否已解锁，已解锁的用户将会直接展示全文，未解锁的用户将会展示解锁全文按钮。

用户点击解锁全文按钮后，将会弹出激励视频广告，

文章内容对外发布时，需避免发布内容包含违法内容。否则轻则导致应用下架，重则承担刑事责任。

所以需在发布前调用三方的内容验证接口，如果内容涉及敏感词或者不合规的图片，则接口会提示异常。

内容安全功能由uni-sec-check 提供，默认未开启。

注意：uni-sec-check模块使用了微信的内容安全接口，所以依赖uni-open-bridge管理微信凭据，使用前需要在uni-config-center内添加uni-id配置， 具体配置参考uni-sec-check文档

如开启了uni-cms的内容安全校验，会在发布前使用 uni-sec-check 检测用户输入的文字与上传的图片，如果检测到违规内容，内容将无法发布。

您可以根据自己需求开启或关闭内容安全检测，在 uni-cms 云端配置文件中配置 contentSecurity 字段，例如:

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

遇到无法解决的问题，点击加入uni-cms交流群 反馈

检查项目根目录下的 pages.json 文件中是否存在 uni-cms-article 插件内页面，在 pages.json 文件内搜索“uni-cms-article”关键字。

如果搜索结果为空，可能是未导入uni-cms-article插件或者导入插件时在“合并Pages窗口”弹窗中跳过了合并pages.json文件，重新导入插件即可。

如果存在uni-cms-article插件页面，说明导入正常。直接访问文章列表页面路径即可，文章列表页面路径是uni_modules/uni-cms-article/pages/list/list。

如果想要文章列表页作为应用的首页，需要在pages.json文件内，将文章列表页路径提升至pages数组的第一项，并且在tabBar.list数组的第一项也替换为文章列表页路径，具体pages.json文件配置项参考pages.json文档 。

检查uni-cms配置文件是否将客户端appId配置在clientAppIds数组内，如未添加客户端appId客户端不会正常解析文章正文内容，详细配置文件参考

这是因为开启了内容安全检测，但是没有正确配置微信小程序的appid和appsecret导致的，查看内容安全检测文档 关闭或配置内容安全检测

增加更多列表页模板，包括顶部分类、列表大图、小图、多图样式

**Examples:**

Example 1 (html):
```html
<script>
	//1. 导入统一身份信息管理模块
	import uniIdPagesInit from '@/uni_modules/uni-id-pages/init.js';
	//2. 导入uniIm的Utils工具类
	import uniImUtils from '@/uni_modules/uni-cms/components/ai/common/utils.js';
	export default {
		onLaunch: async function() {
			console.log('App Launch');
			//3. 初始化uni身份信息管理模块
			uniIdPagesInit();
			//4. 初始化uniIm
			uniImUtils.init();
		},
		onShow: function() {
			console.log('App Show');
		},
		onHide: function() {
			console.log('App Hide');
		}
	};
</script>
```

Example 2 (html):
```html
<script>
	//1. 导入统一身份信息管理模块
	import uniIdPagesInit from '@/uni_modules/uni-id-pages/init.js';
	//2. 导入uniIm的Utils工具类
	import uniImUtils from '@/uni_modules/uni-cms/components/ai/common/utils.js';
	export default {
		onLaunch: async function() {
			console.log('App Launch');
			//3. 初始化uni身份信息管理模块
			uniIdPagesInit();
			//4. 初始化uniIm
			uniImUtils.init();
		},
		onShow: function() {
			console.log('App Show');
		},
		onHide: function() {
			console.log('App Hide');
		}
	};
</script>
```

Example 3 (text):
```text
uni-cms                             // uni-cms 插件
├── common                          // 公共文件
│   ├── font                        // 字体文件
│   │   └── editor-iconfont.ttf     // 富文本编辑器的 toolbar 的 icon 字体文件
│   ├── load-script.js              // 加载第三方脚本
│   ├── style                       // 样式文件
│   │   ├── article-detail.scss     // 文章详情页样式
│   │   └── editor-icon.css         // 富文本编辑器 toolbar icon 样式
│   ├── translate-content.js        // 转换富文本编辑器 Quill Delta格式兼容微信小程序
│   └── validator                   // 表单验证
│       ├── uni-cms-articles.js     // 文章表单验证
│       └── uni-cms-categories.js   // 分类表单验证
├── components                      // 组件
│   ├── ai                          // uni-ai组件
│   │   ├── chat.nvue               // 聊天组件
│   │   ├── common
│   │   │   ├── appEvent.js
│   │   │   ├── initIndexDB.js
│   │   │   ├── md5.js
│   │   │   ├── sqlite.js
│   │   │   ├── timestampToString.js
│   │   │   └── utils.js
│   │   ├── components
│   │   │   ├── uni-im-control
│   │   │   │   └── uni-im-control.vue
│   │   │   ├── uni-im-icons
│   │   │   │   ├── uni-im-icons.ttf
│   │   │   │   └── uni-im-icons.vue
│   │   │   ├── uni-im-msg
│   │   │   │   ├── html-parser.js
│   │   │   │   └── uni-im-msg.vue
│   │   │   └── uni-im-msg-list
│   │   │       ├── components
│   │   │       │   ├── uni-im-list
│   │   │       │   │   └── uni-im-list.vue
│   │   │       │   └── uni-im-list-item
│   │   │       │       └── uni-im-list-item.vue
│   │   │       └── uni-im-msg-list.vue
│   │   ├── lib
│   │   │   ├── MsgManager.js
│   │   │   ├── createObservable.js
│   │   │   └── main.js
│   │   └── static
│   │       ├── avatarUrl.png
│   │       ├── iconfont.css
│   │       ├── iconfont.ttf
│   │       ├── qrCode.png
│   │       └── sound-ing.gif
│   └── editor                      // 富文本编辑器 (兼容H5, 微信小程序, App, 基于Quill, 详见https://quilljs.com/)
│       ├── app.scss
│       ├── editor.vue              // 富文本编辑器组件
│       ├── h5.scss
│       ├── tools                   // 富文本编辑器工具栏
│       │   ├── align.vue           // 对齐
│       │   ├── background.vue      // 背景颜色
│       │   ├── base.vue            // 基础工具
│       │   ├── bold.vue            // 加粗
│       │   ├── color-picker.vue    // 颜色选择器
│       │   ├── color.vue           // 字体颜色
│       │   ├── format-clear.vue    // 清除格式
│       │   ├── header.vue          // 标题
│       │   ├── hr.vue              // 分割线
│       │   ├── image.vue           // 图片
│       │   ├── italic.vue          // 斜体
│       │   ├── letter-space.vue    // 字间距
│       │   ├── line-height.vue     // 行高
│       │   ├── line-indent.vue     // 缩进
│       │   ├── link.vue            // 超链接
│       │   ├── list.vue            // 列表
│       │   ├── redo.vue            // 重做
│       │   ├── space-both.vue      // 两端对齐
│       │   ├── strike.vue          // 删除线
│       │   ├── underline.vue       // 下划线
│       │   ├── undo.vue            // 撤销
│       │   └── unlock-content.vue  // 解锁全文
│       └── web                     // 富文本编辑器web端 (微信小程序与App使用内置的editor组件)
│           ├── editor.vue          // 富文本编辑器组件
│           ├── formats             // 富文本编辑器格式
│           │   ├── align.js        // 对齐
│           │   ├── box.js          // 背景颜色
│           │   ├── divider.css     // 分割线样式
│           │   ├── divider.js      // 分割线
│           │   ├── font.js         // 字体
│           │   ├── image.js        // 图片
│           │   ├── index.js        // 富文本编辑器格式入口
│           │   ├── link.js         // 超链接
│           │   ├── list.js         // 列表
│           │   ├── text.js         // 文本
│           │   ├── unlock-content.css  // 解锁全文样式
│           │   └── unlock-content.js   // 解锁全文
│           └── modules
│               ├── clipboard.js    // 剪切板
│               ├── image-extend.js // 图片扩展
│               ├── image-uploading.css // 图片上传样式
│               └── index.js    // 富文本编辑器模块入口
├── menu.json                    // 菜单初始化配置
├── package.json
├── changelog.md
├── readme.md
├── pages                   // 页面
│   ├── article             // 文章
│   │   ├── add             // 添加文章
│   │   │   └── add.vue
│   │   ├── edit            // 编辑文章
│   │   │   └── edit.vue
│   │   └── list            // 文章列表
│   │       └── list.vue
│   └── categories          // 分类
│       ├── add             // 添加分类
│       │   └── add.vue
│       ├── edit            // 编辑分类
│       │   └── edit.vue
│       └── list            // 分类列表
│           └── list.vue
└── uniCloud                // 云函数
    ├── cloudfunctions
    │   ├── uni-cms-co          // uni-cms 云对象
    │   │   ├── index.obj.js    // 云对象入口
    │   │   ├── package.json
    │   │   └── utils.js        // uni-cms云对象工具
    │   └── uni-im-co           // uni-im 云对象
    │       ├── index.obj.js    // 云对象入口
    │       └── package.json
    └── database                // 数据库
        ├── db_init.json        // 数据库初始化配置，初始化uni-ai用户
        ├── uni-cms-articles.schema.ext.js          // uni-cms-articles 云函数扩展
        ├── uni-cms-articles.schema.json            // uni-cms-articles 数据库表
        ├── uni-cms-categories.schema.json          // uni-cms-categories 数据库表
        ├── uni-im-conversation.schema.ext.js       // uni-im-conversation 云函数扩展
        ├── uni-im-conversation.schema.json         // uni-im-conversation 数据库表
        ├── uni-im-friend.schema.json               // uni-im-friend 数据库表
        ├── uni-im-group-member.schema.json         // uni-im-group-member 数据库表
        ├── uni-im-group.schema.json                // uni-im-group 数据库表
        ├── uni-im-msg.schema.ext.js                // uni-im-msg 云函数扩展
        ├── uni-im-msg.schema.json                  // uni-im-msg 数据库表
        └── uni-im-notification.schema.json         // uni-im-notification 数据库表
```

Example 4 (text):
```text
uni-cms                             // uni-cms 插件
├── common                          // 公共文件
│   ├── font                        // 字体文件
│   │   └── editor-iconfont.ttf     // 富文本编辑器的 toolbar 的 icon 字体文件
│   ├── load-script.js              // 加载第三方脚本
│   ├── style                       // 样式文件
│   │   ├── article-detail.scss     // 文章详情页样式
│   │   └── editor-icon.css         // 富文本编辑器 toolbar icon 样式
│   ├── translate-content.js        // 转换富文本编辑器 Quill Delta格式兼容微信小程序
│   └── validator                   // 表单验证
│       ├── uni-cms-articles.js     // 文章表单验证
│       └── uni-cms-categories.js   // 分类表单验证
├── components                      // 组件
│   ├── ai                          // uni-ai组件
│   │   ├── chat.nvue               // 聊天组件
│   │   ├── common
│   │   │   ├── appEvent.js
│   │   │   ├── initIndexDB.js
│   │   │   ├── md5.js
│   │   │   ├── sqlite.js
│   │   │   ├── timestampToString.js
│   │   │   └── utils.js
│   │   ├── components
│   │   │   ├── uni-im-control
│   │   │   │   └── uni-im-control.vue
│   │   │   ├── uni-im-icons
│   │   │   │   ├── uni-im-icons.ttf
│   │   │   │   └── uni-im-icons.vue
│   │   │   ├── uni-im-msg
│   │   │   │   ├── html-parser.js
│   │   │   │   └── uni-im-msg.vue
│   │   │   └── uni-im-msg-list
│   │   │       ├── components
│   │   │       │   ├── uni-im-list
│   │   │       │   │   └── uni-im-list.vue
│   │   │       │   └── uni-im-list-item
│   │   │       │       └── uni-im-list-item.vue
│   │   │       └── uni-im-msg-list.vue
│   │   ├── lib
│   │   │   ├── MsgManager.js
│   │   │   ├── createObservable.js
│   │   │   └── main.js
│   │   └── static
│   │       ├── avatarUrl.png
│   │       ├── iconfont.css
│   │       ├── iconfont.ttf
│   │       ├── qrCode.png
│   │       └── sound-ing.gif
│   └── editor                      // 富文本编辑器 (兼容H5, 微信小程序, App, 基于Quill, 详见https://quilljs.com/)
│       ├── app.scss
│       ├── editor.vue              // 富文本编辑器组件
│       ├── h5.scss
│       ├── tools                   // 富文本编辑器工具栏
│       │   ├── align.vue           // 对齐
│       │   ├── background.vue      // 背景颜色
│       │   ├── base.vue            // 基础工具
│       │   ├── bold.vue            // 加粗
│       │   ├── color-picker.vue    // 颜色选择器
│       │   ├── color.vue           // 字体颜色
│       │   ├── format-clear.vue    // 清除格式
│       │   ├── header.vue          // 标题
│       │   ├── hr.vue              // 分割线
│       │   ├── image.vue           // 图片
│       │   ├── italic.vue          // 斜体
│       │   ├── letter-space.vue    // 字间距
│       │   ├── line-height.vue     // 行高
│       │   ├── line-indent.vue     // 缩进
│       │   ├── link.vue            // 超链接
│       │   ├── list.vue            // 列表
│       │   ├── redo.vue            // 重做
│       │   ├── space-both.vue      // 两端对齐
│       │   ├── strike.vue          // 删除线
│       │   ├── underline.vue       // 下划线
│       │   ├── undo.vue            // 撤销
│       │   └── unlock-content.vue  // 解锁全文
│       └── web                     // 富文本编辑器web端 (微信小程序与App使用内置的editor组件)
│           ├── editor.vue          // 富文本编辑器组件
│           ├── formats             // 富文本编辑器格式
│           │   ├── align.js        // 对齐
│           │   ├── box.js          // 背景颜色
│           │   ├── divider.css     // 分割线样式
│           │   ├── divider.js      // 分割线
│           │   ├── font.js         // 字体
│           │   ├── image.js        // 图片
│           │   ├── index.js        // 富文本编辑器格式入口
│           │   ├── link.js         // 超链接
│           │   ├── list.js         // 列表
│           │   ├── text.js         // 文本
│           │   ├── unlock-content.css  // 解锁全文样式
│           │   └── unlock-content.js   // 解锁全文
│           └── modules
│               ├── clipboard.js    // 剪切板
│               ├── image-extend.js // 图片扩展
│               ├── image-uploading.css // 图片上传样式
│               └── index.js    // 富文本编辑器模块入口
├── menu.json                    // 菜单初始化配置
├── package.json
├── changelog.md
├── readme.md
├── pages                   // 页面
│   ├── article             // 文章
│   │   ├── add             // 添加文章
│   │   │   └── add.vue
│   │   ├── edit            // 编辑文章
│   │   │   └── edit.vue
│   │   └── list            // 文章列表
│   │       └── list.vue
│   └── categories          // 分类
│       ├── add             // 添加分类
│       │   └── add.vue
│       ├── edit            // 编辑分类
│       │   └── edit.vue
│       └── list            // 分类列表
│           └── list.vue
└── uniCloud                // 云函数
    ├── cloudfunctions
    │   ├── uni-cms-co          // uni-cms 云对象
    │   │   ├── index.obj.js    // 云对象入口
    │   │   ├── package.json
    │   │   └── utils.js        // uni-cms云对象工具
    │   └── uni-im-co           // uni-im 云对象
    │       ├── index.obj.js    // 云对象入口
    │       └── package.json
    └── database                // 数据库
        ├── db_init.json        // 数据库初始化配置，初始化uni-ai用户
        ├── uni-cms-articles.schema.ext.js          // uni-cms-articles 云函数扩展
        ├── uni-cms-articles.schema.json            // uni-cms-articles 数据库表
        ├── uni-cms-categories.schema.json          // uni-cms-categories 数据库表
        ├── uni-im-conversation.schema.ext.js       // uni-im-conversation 云函数扩展
        ├── uni-im-conversation.schema.json         // uni-im-conversation 数据库表
        ├── uni-im-friend.schema.json               // uni-im-friend 数据库表
        ├── uni-im-group-member.schema.json         // uni-im-group-member 数据库表
        ├── uni-im-group.schema.json                // uni-im-group 数据库表
        ├── uni-im-msg.schema.ext.js                // uni-im-msg 云函数扩展
        ├── uni-im-msg.schema.json                  // uni-im-msg 数据库表
        └── uni-im-notification.schema.json         // uni-im-notification 数据库表
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/concepts/space.html

**Contents:**
- # 简介
- # 多人协作
  - # 一、协作者权限体系
    - # 管理员
    - # 普通成员
  - # 二、权限明细表
  - # 三、协作者设置步骤
  - # 四、注意事项
- # 应用和服务空间的关系
  - # 多应用共用服务空间

一个服务空间对应一整套独立的云开发资源，包括云数据库、云存储、云函数等资源。服务空间之间彼此隔离。

每个服务空间都有一个全局唯一的space ID。

在 uniCloud 目录右键菜单中创建服务空间

创建服务空间后，在同样的 uniCloud 目录右键菜单中关联该服务空间。只有项目关联好服务空间后，才能上传云函数、操作服务空间下的云数据库、云存储等资源。

web控制台可以新建、删除服务空间，管理线上的服务空间资源。

2022年7月18日前，服务空间的多人协作是在 dev.dcloud.net.cn 的 app 协作中设置。在2022年7月18日后，改为在 unicloud.dcloud.net.cn 设置。

一个服务空间仅有一个 创建者，但可以设置多个 协作成员，以实现多人协作开发。

项目涉及多人开发时，在uniCloud WEB控制台 设置协作者（选择服务空间->成员管理），实现多人共同使用一个云服务空间。

登录 uniCloud Web 控制台 ，选择目标服务空间

输入协作者邮箱并点击 搜索，确认后点击 添加成员

在下方 成员列表 中，可查看协作者，并对其进行权限编辑或移除操作。

每个uni-app应用都有一个appid，每个服务空间都有一个spaceid。

服务空间和手机端项目是多对多绑定关系。同DCloud账号下，一个应用可以关联到多个服务空间。一个服务空间也可以被多个项目访问。

随着用户使用uniCloud开发的项目越来越多， 部分用户遇到了新的问题。

两个、多个项目想共用一个云服务空间，比如一个系统，有用户端项目、管理admin项目，两个项目需要公共服务空间。还有司机端、乘客端、用户端、骑手端....很多类似的问题。

如果每个项目目录下都存在多个重复的云函数文件。 每个项目都要做 同步云函数列表， 下载云函数等操作。 繁琐，而且很容易冲突。

针对上面出现的问题， 提供了一云多项目的解决方案。

选中项目下的uniCloud-alipay|aliyun|tcb目录， 右键菜单，点击 【关联云服务空间或项目... 】 ，可以关联云服务空间、绑定其它项目的服务空间：

选择关联项目，此时显示的是所有的uniapp项目。用户选择任一uniapp项目进行关联, 关联效果如下图：

以阿里云举例， 绑定其它项目的服务空间 指的是关联其他项目的当前使用的阿里云服务空间。

若应用仅连接一个服务空间，在HBuilderX中做好服务空间关联即可。开发者无需手动做初始化工作（可理解为类调用）。

示例源码如下，请查看 pre > code 标签中的内容

若一个应用需要同时连接更多服务空间，HBuilderX中无法绑定更多服务空间。此时需开发者在客户端代码中，手动调用初始化方法uniCloud.init，连接其他服务空间。

uniCloud.init方法会返回一个uniCloud实例，之后云函数API的调用都需要通过该uniCloud实例发起（类似实例调用）。

示例源码如下，请查看 pre > code 标签中的内容

uniCloud.init方法接受一个options参数，返回uniCloud实例，uniCloud实例可调用云函数、云存储相关API。

示例源码如下，请查看 pre > code 标签中的内容

uniCloud还支持跨服务空间的云数据库访问，另见文档

**Examples:**

Example 1 (javascript):
```javascript
//项目仅连接了一个服务空间，则无需初始化
//可通过uniCloud直接调用云开发的API
uniCloud.callFunction()
uniCloud.uploadFile()
```

Example 2 (javascript):
```javascript
//项目仅连接了一个服务空间，则无需初始化
//可通过uniCloud直接调用云开发的API
uniCloud.callFunction()
uniCloud.uploadFile()
```

Example 3 (javascript):
```javascript
function init(options):uniCloud
```

Example 4 (javascript):
```javascript
function init(options):uniCloud
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-cloud-push/options.html

HBuilderX 4.31 内置的uni-push-cloud扩展库存在options参数丢失的问题，不能连接本地云函数调试，只能连接云端云函数才能正常使用；下个版本会修复此问题。

实现部分厂商特定功能，包括仅部分厂商支持、不常用或厂商临时新增的功能（不依赖 uni-push，厂商文档支持的参数可直接使用）。

示例源码如下，请查看 pre > code 标签中的内容

options参数对照个推push完整请求体 的关系如下：

以上为HBuilderX 4.31及其以上版本中的用法，旧版版本中的用法为：

示例源码如下，请查看 pre > code 标签中的内容

此用法不再维护且不再推荐使用（因为无法准确表述Android系统的华为通道，还是鸿蒙系统的华为通道；且不支持ios灵动岛推送）。

**Examples:**

Example 1 (js):
```js
const pushManager = uniCloud.getPushManager({"appId":"__UNI__DEMO123"})
return await pushManager.sendMessage({
  title:"消息标题",
  content:"消息内容",
  // ...其他参数略，可参考：https://doc.dcloud.net.cn/uniCloud/uni-cloud-push/api.html#%E5%85%A5%E5%8F%82%E8%AF%B4%E6%98%8E
  options: {
    android:{
      "XM": {
        // 实现铃声
        "/extra.sound_uri": "小米后台申请的自定义 sound_url 地址",
        "/extra.channel_id": "小米后台申请的通知类别id",
        // 对app版本号进行筛选
        "/extra.app_version": "v3.3.0"
      },
      "HW":{
        //实现铃声
        "/message/android/notification/default_sound": false,
        "/message/android/notification/channel_id": "RingRing4",
        "/message/android/notification/sound": "/raw/ring001",
        // 设置富文本内容
        "/message/android/notification/image": "公网可以访问的https图标链接",
        "/message/android/notification/style": 1,
        "/message/android/notification/big_title": "big_title",
        "/message/android/notification/big_body": "big_body"
      }
    },
    harmony:{
      "HW":{
        "/pushOptions/testMessage": true
      }
    },
    ios: {
      laId:"灵动岛id",
      // 略，详情 https://docs.getui.com/getui/server/rest_v2/common_args/#ios-
    }
  }
})
```

Example 2 (js):
```js
const pushManager = uniCloud.getPushManager({"appId":"__UNI__DEMO123"})
return await pushManager.sendMessage({
  title:"消息标题",
  content:"消息内容",
  // ...其他参数略，可参考：https://doc.dcloud.net.cn/uniCloud/uni-cloud-push/api.html#%E5%85%A5%E5%8F%82%E8%AF%B4%E6%98%8E
  options: {
    android:{
      "XM": {
        // 实现铃声
        "/extra.sound_uri": "小米后台申请的自定义 sound_url 地址",
        "/extra.channel_id": "小米后台申请的通知类别id",
        // 对app版本号进行筛选
        "/extra.app_version": "v3.3.0"
      },
      "HW":{
        //实现铃声
        "/message/android/notification/default_sound": false,
        "/message/android/notification/channel_id": "RingRing4",
        "/message/android/notification/sound": "/raw/ring001",
        // 设置富文本内容
        "/message/android/notification/image": "公网可以访问的https图标链接",
        "/message/android/notification/style": 1,
        "/message/android/notification/big_title": "big_title",
        "/message/android/notification/big_body": "big_body"
      }
    },
    harmony:{
      "HW":{
        "/pushOptions/testMessage": true
      }
    },
    ios: {
      laId:"灵动岛id",
      // 略，详情 https://docs.getui.com/getui/server/rest_v2/common_args/#ios-
    }
  }
})
```

Example 3 (js):
```js
const pushManager = uniCloud.getPushManager({"appId":"__UNI__TEST123"})
return await pushManager.sendMessage({
  title:"消息标题",
  content:"消息内容",
  // ...其他参数略，可参考：https://doc.dcloud.net.cn/uniCloud/uni-cloud-push/api.html#%E5%85%A5%E5%8F%82%E8%AF%B4%E6%98%8E
  options: {
    "XM": {
      "/extra.app_version": "v3.3.0"
    },
    "HW":{},
    "VV":{},
    "OP":{},
    "IOS":{}
  }
})
```

Example 4 (js):
```js
const pushManager = uniCloud.getPushManager({"appId":"__UNI__TEST123"})
return await pushManager.sendMessage({
  title:"消息标题",
  content:"消息内容",
  // ...其他参数略，可参考：https://doc.dcloud.net.cn/uniCloud/uni-cloud-push/api.html#%E5%85%A5%E5%8F%82%E8%AF%B4%E6%98%8E
  options: {
    "XM": {
      "/extra.app_version": "v3.3.0"
    },
    "HW":{},
    "VV":{},
    "OP":{},
    "IOS":{}
  }
})
```

---

## # uni-publish 统一发布页

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-publish.html

**Contents:**
- # uni-publish 统一发布页
  - # 为什么需要uni-publish 统一发布页？
  - # 概述
  - # 使用
    - # uni-publish 统一发布页 - 管理端
    - # uni-publish 统一发布页 - 用户端

App/小程序/网站做好后，如何告知你的用户？

你需要开发App的下载页、小程序二维码的展示页面，这些内容最好汇总在统一入口，也就是发行平台。

自己从头开发这么一个发行平台，需要考虑的事情太多了：

别急，有了uni-publish 统一发布页，一切迎刃而解，10分钟内搞定所有。

uni-publish 统一发布页分为管理端和用户端两个插件：

uni-publish 统一发布页具有如下特征：

统一发布门户分为两个部分：uni-publish 统一发布页 - 管理端 和 uni-publish 统一发布页 - 用户端

前台展示页面需要使用前端托管或部署到服务器

云储存安装包 CDN 加速，使安装包下载的更快、更稳定

应用发布，填写 App 发布信息，可选发布与暂存

应用发布管理，包括对 更新标题，版本内容，App 下载信息，小程序上架信息，H5 等灵活修改，实时线上更新

在插件市场安装，根据 readme 部署即可。插件地址

负责对所填写应用发布信息的展示与正确引导下载方式。

基于 uni-publish 统一发布页 - 管理端 填写数据，实时请求展示 App 上线详情信息

实时生成当前页面、应用下载二维码，方便手机扫码访问、下载

注：https://m3w.cn/uniapp 将会在三个月之后关闭。

在插件市场安装，根据 readme 部署即可。插件地址

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/faq/billing.html

**Contents:**
- # 计费相关问题
  - # 服务空间支持哪些计费模式
  - # 超限按量是否可以设置每天用量上限，防止异常流量导致费用升高
  - # 包年包月套餐的服务空间是否支持自动续费
  - # 空间续费操作错误是否支持退费
  - # 欠费及销毁策略
  - # 是否支持对公付款
  - # 对公付款未到账
  - # 如何申请发票？
  - # 如何退保证金

服务空间的按量余额可以用于包年包月套餐的自动续费，具体参考文档：按量余额

支持。在“订单支付”页面“支付方式”选择“对公付款”即可。

汇款信息填写正确的情况下，1-5分钟可确认到账并发货。如长时间未到账，请登录uniCloud web控制台，点击订单中心，找到相应订单上传汇款凭证，等待客服人工处理。

可参考文档发送邮件申请，文档地址：https://doc.dcloud.net.cn/uniCloud/price.html#balance

---

## # uni扩展数据库

**URL:** https://doc.dcloud.net.cn/uniCloud/ext-mongodb/intro.html

**Contents:**
- # uni扩展数据库
- # 介绍
- # 产品优势
- # 相关文档

扩展数据库是DCloud推出的用来解决内置数据库现有问题的解决方案。同时为您的业务提供高性能、高可用的数据库服务。

扩展数据库在 ​​性能上限、成本控制、功能自由度​​ 和 ​​容灾能力​​ 上全面领先空间内置数据库，尤其适合需要 ​​弹性扩展、高并发处理、自动化运维​​ 或 ​​多云架构​​ 的企业级场景，具体体现在以下几个方面：

您的业务是否正在面临内置数据库带来的这些挑战？

扩展数据库，为您的业务增长提供更强有力的支持！

别让数据库成为业务发展的瓶颈！立即开通扩展数据库，为您的业务保驾护航！

---

## # uni-open-bridge

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-open-bridge.html

**Contents:**
- # uni-open-bridge
- # 背景
- # 系统组成
- # 凭据介绍
  - # 凭据汇总
  - # 平台标记Platform
  - # 常见凭据用途
  - # access_token(应用级)
  - # user_access_token(用户级)
  - # code(临时凭据)

开发者对接微信等三方开放平台时，这些开放平台有众多的凭据需要管理，比如access_token、session_key、encrypt_key、ticket等。

uni-open-bridge 是一个统一管理微信等三方平台认证凭据的开源工具。

这里面容易搞混和出错的地方非常多。假使在不同的业务逻辑中都向微信服务器请求凭据，必然会冲突。

所以需要在一个中央系统来统一管理这些凭据，需要定时请求的凭据则由中央系统定时统一请求微信服务器，保存到数据库。

然后各个业务需要这些凭据时，从这个中央系统的接口中获取，而不是自己向微信服务器请求。

这个中央系统就是uni-open-bridge。

示例源码如下，请查看 pre > code 标签中的内容

云对象uni-open-bridge默认是定时运行的，在package.json中配置了每小时定时运行一次（部署到线上服务空间后生效）。

该云对象根据在 uni-config-center 中配置固定凭据，从而有权定时向微信服务器发请求，将获取到的 access_token或ticket 保存到数据库 opendb-open-data 表中。

当所在服务空间开通redis时，还会缓存在redis的key。这会让系统性能更好。

云对象uni-open-bridge还提供了URL化能力，以方便外部系统读写这些凭据。

uni-open-bridge-common 提供了操作微信等三方平台凭据的底层接口，包括访问微信服务器和多层读写Redis、数据库的能力。

云对象uni-open-bridge访问微信服务器和读写凭据时其实也是依赖 uni-open-bridge-common公共模块。安装 uni-open-bridge 云对象插件时会自动安装依赖插件 uni-open-bridge-common

从微信获取到各种凭据后，当各个业务代码需要这些凭据时，通过如下方式获取。

微信有公众号h5、小程序、App、web等4种平台，每个平台都有若干凭据。

定时刷新：指由云对象 uni-open-bridge 的定时任务触发，自动从微信服务器获取凭据，通过调用 uni-open-bridge-common 写入到Redis或数据库

开发者操作：指由开发者引入公共模块 uni-open-bridge-common，调用相关读写方法

session_key： 如果使用了uni-id，则uni-id用户登陆时会自动读写该凭据。一般无需开发者维护。

encrypt_key 依赖 access_token、session_key，如果依赖的值已存在，可直接读取 encrypt_key，如果不存在自动向微信服务器获取、开发者应该仅读取该值，如果使用了uni云端一体安全网络由其维护，如果有不使用 uni-open-bridge 托管的情况，则有外部系统操作

ticket 依赖 access_token，直接获取 ticket 会检查 access_token，如果不存在默认先请求微信服务器获取并保存，继续请求 ticket

还有一些不常用的凭据暂不列出，例如：非微信的App平台的 access_token。

uni-open-bridge中将不同平台命名如下表，在API和存储数据时都使用下表标记。注意不同于前端条件编译使用的uniPlatform。

提示：自动刷新固定应用级凭据目前仅支持 weixin-mp、weixin-h5。 后续补充其他平台

微信凭据分应用级、用户级、一次性等凭据，如果你之前未接触过微信这些凭据，请务必阅读下面的每个凭据的详细介绍

微信小程序 access_token 是微信小程序全局唯一后台接口调用凭据，调用绝大多数后台接口时都需使用。详情

微信公众号H5 access_token 是公众号的全局唯一接口调用凭据，公众号调用各接口时都需使用 access_token。开发者需要进行妥善保存。access_token 的存储至少要保留512个字符空间。access_token 的有效期目前为2个小时，需定时刷新，重复获取将导致上次获取的 access_token 失效。

注意：微信公众号H5access_token的获取需要固定IP，需将IP白名单填入到微信公众平台。uniCloud中默认没有固定IP，获取固定IP需另见文档固定IP

公众平台的 API 调用所需的 access_token 的使用及生成方式说明：

1、建议公众号开发者使用中控服务器统一获取和刷新 access_token，其他业务逻辑服务器所使用的 access_token 均来自于该中控服务器，不应该各自去微信服务器刷新，否则容易造成冲突，导致 access_token 覆盖而影响业务；

2、目前access_token 的有效期通过返回的expires_in来传达，目前是7200秒之内的值。中控服务器需要根据这个有效时间提前去刷新新 access_token。在刷新过程中，中控服务器可对外继续输出的老 access_token，此时公众平台后台会保证在5分钟内，新老 access_token 都可用，这保证了第三方业务的平滑过渡；

3、access_token 的有效时间可能会在未来有调整，所以中控服务器不仅需要内部定时主动刷新，还需要提供被动刷新 access_token 的接口，这样便于业务服务器在 API 调用获知 access_token 已超时的情况下，可以触发 access_token 的刷新流程。

4、对于可能存在风险的调用，在开发者进行获取 access_token 调用时进入风险调用确认流程，需要用户管理员确认后才可以成功获取。具体流程为：

开发者通过某 IP 发起调用->平台返回错误码[89503]并同时下发模板消息给公众号管理员->公众号管理员确认该 IP 可以调用->开发者使用该 IP 再次发起调用->调用成功。

如公众号管理员第一次拒绝该 IP 调用，用户在1个小时内将无法使用该 IP 再次发起调用，如公众号管理员多次拒绝该 IP 调用，该 IP 将可能长期无法发起调用。平台建议开发者在发起调用前主动与管理员沟通确认调用需求，或请求管理员开启 IP 白名单功能并将该 IP 加入 IP 白名单列表。

微信公众号H5平台有两个相同名字 access_token，分别用于

1、应用级：公众号的全局唯一接口调用凭据，公众号调用各接口时都需使用 access_token。 2、用户级：网页授权接口调用凭证，用户授权的作用域 access_token。

众多凭据命名都叫access_token，无法有效区分。对于用户级的access_token，在 uni-open-bridge 中改名为 user_access_token 。它对应微信公众平台网页用户授权 access_token

在客户端通过调用 uni.login() 获得临时登录凭证 code 后传到开发者服务器在请求微信服务器获得 session_key、openid、unionid

code 仅可在服务器使用一次，客户端调用频率限制每个用户每分钟100次。

所以uni-open-bridge中并没有持续化存储code。

需要在开发者服务器请求微信服务器获得，依赖参数 code，详情

uni-open-bridge中并没有持续化存储openid，相关读写和保存是交由另一个插件uni-id来负责的。

开发者如果遇到因为 session_key 不正确而校验签名失败或解密失败，请关注下面几个与 session_key 有关的注意事项。

uni.login 调用时，用户的 session_key 可能会被更新而致使旧 session_key 失效（刷新机制存在最短周期，如果同一个用户短时间内多次调用 uni.login，并非每次调用都导致 session_key 刷新）。

开发者应该在明确需要重新登录时才调用 uni.login，及时通过 code2Session 接口更新服务器存储的 session_key。

微信不会把 session_key 的有效期告知开发者，会根据用户使用小程序的行为对 session_key 进行续期。用户越频繁使用小程序，session_key 有效期越长。

开发者在 session_key 失效时，可以通过重新执行登录流程获取有效的 session_key。使用接口 uni.checkSession 可以校验 session_key 是否有效，从而避免小程序反复执行登录流程。

当开发者在实现自定义登录态时，可以考虑以 session_key 有效期作为自身登录态有效期，也可以实现自定义的时效性策略。

为了避免微信小程序与开发者后台通信时数据被截取和篡改，微信侧维护了一个用户维度的可靠key，用于小程序和后台通信时进行加密和签名。详情

开发者可以分别通过小程序前端和微信后台提供的接口，获取用户的加密 key。

ticket 是微信公众号用于调用微信 JS 接口的临时票据。正常情况下，ticket 的有效期为7200秒，通过 access_token 来获取。

由于获取 ticket 的 api 调用次数非常有限，频繁刷新 ticket 会导致 api 调用受限，影响自身业务，开发者必须在自己的服务全局缓存 ticket 。详情

而在uni-open-bridge已经缓存了该凭据。

如果你没有appid 和 secret ，需要先向微信申请

然后在项目的 uniCloud/cloudfunctions/common/uni-config-center/uni-id/config.json 文件中配置(如果不存在需手动新建)

如果不需要定时刷新 access_token、ticket、也不需要通过外部系统访问凭据时可单独引入 uni-open-bridge-common，然后在云函数或云对象中直接调用相关方法

uni-id-config中uni-id示例代码

示例源码如下，请查看 pre > code 标签中的内容

注意：拷贝此文件内容时需要移除 注释。标准json不支持注释。在HBuilderX中可用多选//来批量移除注释。

在uni-config-center目录下新建子目录uni-open-bridge, 新增 config.json，配置 dcloudAppid ，详情见下面的示例代码

uni-id-config中uni-open-bridge示例代码

示例源码如下，请查看 pre > code 标签中的内容

注意：拷贝此文件内容时需要移除 注释。标准json不支持注释。在HBuilderX中可用多选//来批量移除注释。

云对象uni-open-bridge上传到服务空间后，会每隔一个小时自动运行一次，从微信服务器获取相关凭据并保存到数据库。

在数据库opendb-open-data中会看到数据。需要在uniCloud web控制台 --》云数据库中或在项目的uniCloud--》database目录下，手动创建数据表opendb-open-data。

如开通redis则在redis的uni-id分组中查看（推荐开通redis以获取更好的性能）。

如果异常，请在 uniCloud Web控制台 ，找到云函数/云对象 uni-open-bridge 检查运行日志。很可能是第一步或第二步的配置出错了。

当然如果不需要定时任务，可以修改云对象package.json里的定时任务配置并重新上传。或在uniCloud web控制台修改定时任务。一般不推荐修改定时任务设置。

如需获取微信公众号H5平台的access_token，需要处理服务空间的固定出口IP问题。因为需将IP白名单填入到微信公众平台，然后才能在从微信服务器拿到该凭据。uniCloud中默认没有固定IP，获取固定IP需另见文档固定IP

在uni-open-bridge云对象获取到相关凭据后，当业务系统（比如登录支付或其他业务）需要使用这些凭据时，通过以下方式获取。

当你的业务在uniCloud上时，在你的业务云函数/云对象中引用公共模块uni-open-bridge-common，然后调用下面的API。

云函数公共模块是不同云函数共享代码的一种方式。如果你不了解什么是云函数公共模块，请另读文档公共模块

uni-open-bridge-common 公共模块，提供了 access_token、user_access_token、session_key、encrypt_key、ticket 的读取、写入、删除操作。

uni-open-bridge-common 支持多层 读取 / 写入 机制，redis -> database -> fallback，优先级如下:

如果用户没有开通 redis 或者操作失败，透传到 database，database 失败后，如果用户配置了 fallback，继续调用 fallback 方法，否则抛出 Error，database 对应的表为: opendb-open-data

在常见的情况下，在你的云函数/云对象中调用uni-open-bridge-common的几个get方法即可。

示例源码如下，请查看 pre > code 标签中的内容

除了上述常见方法，下文列出了所有凭据的get、set、remove方法。

写入 access_token。开发者一般只需使用get类方法，用不到set、remove类方法。下同

删除 access_token。开发者一般只需使用get类方法，用不到set、remove类方法。下同

示例源码如下，请查看 pre > code 标签中的内容

对应微信公众平台网页用户授权 access_token，详情见下文说明

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

可选 async function fallback()，当 reids -> database 都找不到对应 key 时，调用此方法，需要返回数据格式如下

示例源码如下，请查看 pre > code 标签中的内容

为了简化调用 getAccessToken()、getTicket() 已内置 fallback 到微信的服务器，需要在 config-center 中配置 appid appsecret，详情

云对象 uni-open-bridge URL化后，非uniCloud系统可通过 http 方式访问凭据。

URL化，是一种让云函数或云对象暴露为Http接口的方式，详见。可以在 uniCloud Web控制台 操作。

通过以下2种方式验证外部服务器与uniCloud安全通讯

配置URL化后，其他系统可以通过下面的http接口，读写删各种开放平台凭据。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

其中参数platform值域详见。下同，不再复述。

如果各种开放平台凭据由uni-open-bridge托管，那么只需要调用各种get方法，是用不到set等方法的。但在某些情况下，相关凭据没有由uni-open-bridge从微信服务器获取，就需要这些set方法了。详见

示例源码如下，请查看 pre > code 标签中的内容

由外部系统从微信获取到相关凭据，然后写入。详见

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

其中参数openid值域详见。下同，不再复述。

示例源码如下，请查看 pre > code 标签中的内容

由外部系统从微信获取到相关凭据，然后写入。详见

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

由外部系统从微信获取到相关凭据，然后写入。详见

示例源码如下，请查看 pre > code 标签中的内容

默认值 "expiresIn": -1 为永不过期

由于微信的设计并没有告知开发者最短有效期，且只能通过客户的 uni.checkSession() 检查是否过期，过期后通知服务器同步到 uni-open-bridge

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

由外部系统从微信获取到相关凭据，然后写入。详见

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

由外部系统从微信获取到相关凭据，然后写入。详见

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

提示：上面 Url 中的 uni-open-bridge 指云函数 uni-open-bridge 开启 Url 化时配置的 path 名称

如开发者的老业务里已经获取了微信的access_token等凭据，难以迁移到由uni-open-bridge来托管微信相关凭据。

那么uni-open-bridge也暴露了允许三方系统给uni-open-bridge写入微信相关凭据的接口。

因为其他插件会依赖uni-open-bridge，比如：

如果uni-open-bridge里没有相关凭据，上述插件或功能就无法使用。

因此，开发者即不想改成由uni-open-bridge托管微信凭据，又需要使用上述依赖uni-open-bridge的功能或插件，就只能将老系统获取到的相关凭据写入到uni-open-bridge中。

在uni-open-bridge云对象的package.json中找到定时器节点triggers，删除该节点。本地修改package.json后需重新上传到服务空间方生效。

先将云对象uni-open-bridge进行URL化，暴露出http接口。然后老系统调用setAccessToken、setUserAccessToken、setSessionKey、setEncryptKey、setTicket等接口。参考

**Examples:**

Example 1 (text):
```text
uni-id:[dcloudAppid]:[platform]:[openid]:[access-token|user-access-token|session-key|encrypt-key-version|ticket]
```

Example 2 (unknown):
```unknown
uni-id:[dcloudAppid]:[platform]:[openid]:[access-token|user-access-token|session-key|encrypt-key-version|ticket]
```

Example 3 (json):
```json
// uniCloud/cloudfunctions/common/uni-config-center/uni-id/config.json
{
  "dcloudAppid": "__UNI__xxxxxx", // 在项目的 manifest.json 中
  "mp-weixin": { // 微信小程序
    "tokenExpiresIn": 259200,
    "oauth": {
      "weixin": {
        "appid": "", // 微信公众平台申请的小程序 appid
        "appsecret": "" // 微信公众平台申请的小程序 secret
      }
    }
  },
  "web": {
    "oauth": {
      "weixin-h5": { //微信公众号h5
        "appid": "", // 微信公众平台申请的网页授权 appid
        "appsecret": "" // 微信公众平台申请的网页授权 secret
      }
    }
  }
}
```

Example 4 (json):
```json
// uniCloud/cloudfunctions/common/uni-config-center/uni-id/config.json
{
  "dcloudAppid": "__UNI__xxxxxx", // 在项目的 manifest.json 中
  "mp-weixin": { // 微信小程序
    "tokenExpiresIn": 259200,
    "oauth": {
      "weixin": {
        "appid": "", // 微信公众平台申请的小程序 appid
        "appsecret": "" // 微信公众平台申请的小程序 secret
      }
    }
  },
  "web": {
    "oauth": {
      "weixin-h5": { //微信公众号h5
        "appid": "", // 微信公众平台申请的网页授权 appid
        "appsecret": "" // 微信公众平台申请的网页授权 secret
      }
    }
  }
}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/faq/db.html

**Contents:**
- # 云数据库相关问题
  - # 微信云开发支持客户端直接操作数据库，uniCloud支持吗？
  - # 如何导入老数据库的数据？
  - # uniCloud云数据库如何实现全文检索
  - # 单次请求超时时间是多久？是否支持调整
  - # MongoDB的版本是多少？
  - # 阿里云数据表和索引已删除，但是创建表或索引时仍提示已到上限
  - # 阿里云数据库慢查询定义是什么
  - # 阿里云请求云函数报错 {“success”:false,”error”:{“code”:”FunctionBizError”,”message”:”InternalBizError:mongo_cell_decision_not_found”}}
  - # 还没有使用就产生了读写次数

uniCloud提供了比微信云开发更优秀的前端操作数据库方案，见：clientDB

uniCloud的云数据库本身就是文档型数据库，可以全文检索。

查询数据时可以传入正则表达式。相比sql的like只有前后的%，正则表达式要强大的多。详情请参考正则表达式查询

当然如果你需要额外配置ElastciSearch等三方数据库，也可以自己找服务器安装这些服务，同步数据，把需要搜索的数据同步过去。

数据表和索引数量有2小时缓存，删除后会在2小时后更新

开发者通过uniCloud web控制台访问数据库会增加少量读写次数

DCloud提供了uni扩展数据库来帮开发者解决高性能、高可用相关问题，详见文档 。

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/learning.html

**Contents:**
    - # 框架示例项目
    - # DCloud出品的视频教程：
    - # 三方提供的视频教程

掌握uniCloud，不需要学习nodejs。

只需熟悉js即可，然后阅读uniCloud的文档，就像学习一个js框架。

uni-app结合云函数开发小程序博客教程：

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-im-web-load.html

**Contents:**
- # 功能概述
  - # 时序图
  - # uni-im-web 页面
  - # getUserInfo接口
- # 使用教程
  - # 服务端
  - # 客户端
- # 常见问题

帮助开发者以 web-view 的方式，快速将 uni-im 模块集成至项目（支持非unicloud项目），实现客服等相关功能。

插件下载地址：https://ext.dcloud.net.cn/plugin?name=uni-im-web-load

此页面已集成在本插件，路径：/uni_modules/uni-im-web-load/pages/index/index.vue

由项目的服务端开发语言不同，分为以下两种情况：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

提示：在完成部署操作之后，可以在 插件部署记录 当中查看到刚刚部署的 uni-im的网络地址以及 httpApi 密钥等信息。

客户端无需编写额外代码。只需直接导入本插件，然后打开路径/uni_modules/uni-im-web-load/pages/index/index.vue，按照注释说明，选择或修改传递至uni-im模块的参数即可。

**Examples:**

Example 1 (json):
```json
{
	"token": "你在客户端传递的token",
	//... 其他你自定义传的参数例如user_id等
}
```

Example 2 (json):
```json
{
	"token": "你在客户端传递的token",
	//... 其他你自定义传的参数例如user_id等
}
```

Example 3 (json):
```json
{
	"errCode": 0,
	"userInfo": {
		"_id": "用户id",
		"nickname": "用户昵称",
		"avatar_file": {
			"url": "https://example.com/avatar.jpg"
		}
	}
}
```

Example 4 (json):
```json
{
	"errCode": 0,
	"userInfo": {
		"_id": "用户id",
		"nickname": "用户昵称",
		"avatar_file": {
			"url": "https://example.com/avatar.jpg"
		}
	}
}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/system-error.html

**Contents:**
- # 阿里云系统错误

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/faq/space.html

**Contents:**
- # 服务空间相关问题
  - # 阿里云单个账号最多可创建20个正式版服务空间，如何提升限制？

阿里云目前单个账号可创建20个正式版服务空间，如有更多需求需发邮件到service@dcloud.io申请。此外集合数量限制也可申请提升。邮件模板见文档：申请解除限制邮件模板

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/cf-common

**Contents:**
    - # 云函数公用模块

云函数支持公共模块。多个云函数的共享部分，可以抽离为公共模块，然后被多个云函数引用。

示例源码如下，请查看 pre > code 标签中的内容

仍以上面的目录为例，在公用模块内exports，在云函数内require即可。示例代码如下：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果仅需要导出一个function还可以使用以下写法

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (text):
```text
cloudfunctions
  ├─common // 云函数公用模块目录
  |  └─hello-common // 云函数公用模块
  |     ├─package.json
  |     └─index.js // 公用模块代码，可以不使用index.js，修改 package.json 内的 main 字段可以指定此文件名
  └─use-common // 使用公用模块的云函数
     ├─package.json // 在 use-common 目录执行 npm init -y 生成
     └─index.js // 云函数入口文件
```

Example 2 (unknown):
```unknown
cloudfunctions
  ├─common // 云函数公用模块目录
  |  └─hello-common // 云函数公用模块
  |     ├─package.json
  |     └─index.js // 公用模块代码，可以不使用index.js，修改 package.json 内的 main 字段可以指定此文件名
  └─use-common // 使用公用模块的云函数
     ├─package.json // 在 use-common 目录执行 npm init -y 生成
     └─index.js // 云函数入口文件
```

Example 3 (js):
```js
// common/hello-common/index.js
function getVersion() {
  return '0.0.1'
}
module.exports = {
  getVersion,
  secret: 'your secret'
}
```

Example 4 (js):
```js
// common/hello-common/index.js
function getVersion() {
  return '0.0.1'
}
module.exports = {
  getVersion,
  secret: 'your secret'
}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/release-archive.html

**Contents:**
    - # 2021-12-31
    - # 2021-12-14
    - # 2021-11-30
    - # 2021-11-18
    - # 2021-11-10
    - # 2021-10-21
    - # 2021-09-19
    - # 2021-09-16
    - # 2021-09-01
    - # 2021-08-27

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/db-index.html

**Contents:**
- # 什么是索引
- # 添加索引
  - # uniCloud web控制台添加
  - # 在{表名}.index.json内配置集合索引
  - # 支付宝云索引配置类型
    - # 字段大小限制
- # 单字段索引
- # 组合索引
  - # 地理位置索引
  - # TTL索引

所有数据库都支持索引，索引文件通过额外占用磁盘空间，提供了一个快速查询记录的方案。查询时先查询索引文件，根据索引文件的指示再去查询真实的数据，在数据量较大时有明显的性能优势。

如果您的查询操作包含了过滤条件（包含等值测试和范围过滤）或者是排序功能，或者需要唯一性，则要考虑给集合的相关字段添加索引。通常来说需要为以下方法/属性内用到的字段添加索引where、match、orderBy、sort，还包括clientDB内getTree和getTreePath的startWith属性。

如果相关字段没有设为索引，当数据表的记录数量变大后，查询会变慢甚至超时报错。这点尤其需要注意。已经有一些开发者遭遇线上故障。开发时没有配索引，因为数据量小而没有性能问题。上线后数据量越来越大，查询越来越慢，直到超时，引发线上事故。

如数据表名为table-abc，则可以在项目uniCloud的database目录下创建table-abc.index.json，索引文件内写法如下：

示例源码如下，请查看 pre > code 标签中的内容

支付宝云在配置索引时，配置索引的数据表字段存储类型需与索引类型匹配，比如数据表table中的name字段存储的是字符串，那么设置索引时的Type必须是varchar，否则会对数据插入及查询有影响。 array类型索引只能单独创建，不能和其他字段创建联合索引。

您可以为查询条件对应的字段创建单字段索引，如果该字段是嵌套字段，可以使用"点表示法" 。例如对如下格式的记录中的color字段进行索引时，可以用style.color表示。

示例源码如下，请查看 pre > code 标签中的内容

在设置单字段索引时，可任意指定索引的排序为升序或降序，数据库总能在对索引字段的排序查询中，进行正确的排序。

组合索引即一个索引包含多个字段。当查询条件使用的字段包含在索引定义的所有字段或前缀字段里时，会命中索引，优化查询性能。

索引前缀即组合索引的字段中定义的前 1 到多个字段，例如对集合 students 中 name, age, score 三个字段按顺序定义了组合索引，那么该索引的前缀包含

示例源码如下，请查看 pre > code 标签中的内容

例如定义组合索引分别为 name, age 与 age, name 是不同的。当组合索引为 name, age 时，其索引前缀为 name, 对字段 name 的查询可以命中 name, age 索引, 而对字段 age 的查询无法命中该索引，因为 age 不属于 name, age 的前缀（反之字段 age 能命中 age, name 索引）。

云数据库目前支持建立平面几何的地理位置索引，使用地理位置查询功能时，必须为地理位置数据的字段建立地理位置索引。

例如对含地理位置字段 point 的集合建立地理位置索引：

示例源码如下，请查看 pre > code 标签中的内容

ttl索引用于设置数据过期时间，并在数据过期后进行删除。仅阿里云支持

创建索引时，索引属性选择唯一，即可添加唯一性限制。此限制会要求集合中索引字段对应的值不能重复。

例如，某个集合内建立了索引字段 foo，且属性为“唯一”，那么在这个集合内，要求不能存在 foo 字段相同的文档。

假如记录中不存在某个字段，则对索引字段来说其值默认为 null。如果索引有唯一性限制，则不允许存在两个或以上的该字段为空 / 不存在该字段的记录。

针对上述问题，阿里云支持将索引设置为稀疏索引，腾讯云暂不支持稀疏索引。

稀疏索引适用于需要某个字段唯一，但是这个字段又可能为空的场景。以用户表为例，用户可能是通过邮箱注册、也可能是通过手机号注册，所以需要保证邮箱、手机号唯一且允许为空，这时候就可以分别将邮箱、手机号的索引设置为稀疏索引来处理这种场景。注意uni-id内支持多应用用户隔离（同一个手机号、邮箱等可以在不同应用注册账号），手机号、邮箱等都不可设置唯一索引

支付宝云索引字段的值限制不能超过255字节

即不要对大段的文字（例如新闻的内容）设置索引

每个英文字母(不分大小写)占一字节的空间，每个中文汉字占两字节的空间。

**Examples:**

Example 1 (json):
```json
[{
  "IndexName": "user_article_", // 索引名称
  "MgoKeySchema": { // 索引规则
      "MgoIndexKeys": [{
          "Name": "user_id", // 索引字段
          "Direction": "1", // 索引方向，1：ASC-升序，-1：DESC-降序，2dsphere：地理位置
          "Type": "varchar" // 索引类型，仅支付宝云生效，varchar/bool/int/long/float/double/point/array
      },{
          "Name": "article_id", // 索引字段
          "Direction": "1" // 索引方向，1：ASC-升序，-1：DESC-降序，2dsphere：地理位置
      }],
      "MgoIsUnique": false // 索引是否唯一
  }
}]
```

Example 2 (json):
```json
[{
  "IndexName": "user_article_", // 索引名称
  "MgoKeySchema": { // 索引规则
      "MgoIndexKeys": [{
          "Name": "user_id", // 索引字段
          "Direction": "1", // 索引方向，1：ASC-升序，-1：DESC-降序，2dsphere：地理位置
          "Type": "varchar" // 索引类型，仅支付宝云生效，varchar/bool/int/long/float/double/point/array
      },{
          "Name": "article_id", // 索引字段
          "Direction": "1" // 索引方向，1：ASC-升序，-1：DESC-降序，2dsphere：地理位置
      }],
      "MgoIsUnique": false // 索引是否唯一
  }
}]
```

Example 3 (json):
```json
{
  "_id": "",
  "style": {
    "color": ""
  }
}
```

Example 4 (json):
```json
{
  "_id": "",
  "style": {
    "color": ""
  }
}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/frv/service.html

**Contents:**
  - # 开通业务
  - # 余额充值及购买资源包
  - # 安全配置
  - # 调用记录
  - # 调用统计

使用开发者账号登录uniCloud控制台 ，选择实人认证栏目。在使用此功能前需要完成实名认证，可前往开发者中心 完成实名认证。

完成实名认证后，阅读uni实名认证服务协议并点击协议下方的“同意协议并开通”按钮，便可开通实人认证服务。

不管是资源包模式还是按量计费，uni实人认证都具备极高的性价比，相比主流云厂商的官网报价要便宜30%以上，详见费用说明

系统提供了 uniCloud 服务空间白名单安全配置，可以提高接口调用安全性，防止被他人盗用。可点击“添加服务空间”按钮，选择相应的服务空间完成添加服务空间白名单，服务空间添加成功后，只有列表中的服务空间才可以调用当前账号下的实人认证接口。此列表为空时，不校验调用方的服务空间。

系统可查看实人认证实时的调用记录列表，但此业务数据量较大，为了维持服务的稳定性，只能查看30天内的某1天的全部调用记录，默认选择当天。

系统可查看实人认证每日调用汇总数据，包括每日请求次数、每日请求成功次数、每日计费金额等汇总数据。

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/faq/security.html

**Contents:**
- # 安全相关问题
  - # 关于DDoS
  - # 等级保护认证

对于针对ip地址进行的流量攻击是无法到达云函数的，云厂商的网关会拦截此类攻击流量。如果攻击者模拟真实请求，此时可以通过云函数IP防刷功能，进行一定程度的防护。云厂商也正在提供网关层面的防刷机制。

如何处理针对云存储的流量攻击，参考：阿里云云存储安全策略

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/price

**Contents:**
- # 概述
- # 阿里云
  - # 免费服务空间
  - # 包年包月套餐
    - # 套餐变配
    - # 包年包月套餐转按量计费
  - # 按量计费
  - # 按量计费每日资源上限设置
    - # 资源上限设置特别说明
  - # 各项资源释义说明

uniCloud的定价、套餐内容、服务SLA，是由云厂商直接公布的。DCloud公司不会加价。uniCloud已经上线近5年，DCloud一直以良心方式服务开发者，努力降低应用的开发门槛、提高应用的开发效率。

付费用户享受云厂商提供的服务协议SLA，详见

阿里云正式版需要使用HBuilderX 3.6.5+（正式版）或3.6.10+（Alpha版）或与此版本对应的uni-app cli项目才可正常使用。如果是cli创建的项目，可以参考：更新依赖到指定版本

阿里云提供1个免费空间，付费空间提供包月、按量计费两种计费方式，具体说明如下：

包年包月套餐，适于业务稳定、套餐资源使用均衡的场景。

如果你难以预估会消耗多少云资源，或者业务波峰波谷变化较大，或者套餐中某些项目不够用、某些项目又用不完，此时推荐使用按量计费。

阿里云为每个账号提供了1个免费服务空间，以方便产品开发测试及体验。具体额度请阅读下方包年包月套餐中的开发者版。

套餐中的资源超标后服务空间会停服，需要及时升配或转按量计费才能恢复。

阿里云包年包月套餐支持升配和转换按量计费，不支持降配，且按量计费空间不支持转换为包年包月套餐。

包年包月套餐支持转换按量计费，如果是付费套餐，转换后会按照剩余有效期核算退费金额并自动退费到uniCloud按量余额，以用于按量计费账单扣费。

注意： 按量计费不支持转换为包年包月，该操作不可逆，请谨慎操作。

按量计费，意味着不是每个月支付固定费用，而是根据使用量付费。

按量付费需要预存余额，每日根据前一日资源消耗生成账单，从阿里云预存余额中扣除。

如果预存余额不足，则服务空间将不可用，需要立即充值。

如您担心按量计费会造成不可控的费用上升，也可以为各项资源设置用量上限。

资源上限可在web控制台 服务空间详情进行设置，该设置实时生效。

每项资源指标的数据更新延迟时间不同，当数据更新且某项资源用量超过阈值时，则该项服务便会单独停用。

上述指标，容量是累加的，其他指标则是按日计算。

例如，设置了每日云存储下载次数不能超过1万次。如当日超过该下载次数，则在超过的6小时后停止云存储的下载功能。

该设置为阿里云实验阶段功能，资源用量更新有延迟，待资源更新后达到设置的资源用量上限时，才会执行管控。管控执行亦有延迟性，所以存在实际用量超设置上限情况，需特别说明：

因上游储备不足，目前uniCloud阿里云版仍有一些限额。DCloud会持续推动限额的解除。目前有需求的开发者需向DCloud人工联系申请提高限额。

目前单个账号可创建20个正式版服务空间，如有更多需求需发邮件到service@dcloud.io申请。此外集合数量限制也可申请提升。邮件模板见下方：申请解除限制邮件模板

示例源码如下，请查看 pre > code 标签中的内容

云存储数据处理：图片裁剪、视频截帧等功能。现阶段免费，但不排除后续收费可能。

通过扩展数据库解除限制：若数据库集合数量、索引数量等限制已无法满足您的需求，则可以使用扩展数据库，扩展数据库没有内置数据库相关的限制。扩展数据库介绍

套餐指标超限： 包月套餐各项资源用量如有指标超出上限时，该项指标服务便会停服，其他服务不受影响。比如云存储CDN流量超套餐上限，则云存储文件无法访问，其他服务正常。如需恢复，可升级套餐来获取更高套餐额度或转换为按量计费，升配或转按量计费后，资源恢复大约有10分钟左右延迟。

套餐到期停服： 包月套餐在到期当天的0点10分左右开始停服，停服后服务空间无法正常使用，资源会保留15天。15天内操作续费服务恢复正常（续费后大约有10分钟左右延迟），未续费则会被销毁且无法找回。

余额欠费停服： 按量计费空间没有到期时间，是在账户欠费时开始停服。阿里云在每天上午9点左右出前一日账单，出账后如果账户发生欠费，按量计费服务空间则会被停服无法正常使用，资源会保留15天。15天内操作余额充正服务恢复正常（续费后大约有10分钟左右延迟），15天后会销毁空间资源且无法找回。

推荐使用uniCloud监控告警服务，随时监控资源使用量、空间余额等，避免欠费停服。

使用腾讯云Nodejs12及以上版本时，务必仔细阅读此文档：keepRunningAfterReturn

腾讯云于2022年8月12日更新了计费方式。

新计费模式下，统一采用基础套餐+超限按量计费的模式，开发者可先购买带有一定配额的基础套餐，超出套餐配额部分按使用量付费。

腾讯云服务空间套餐将于2025年6月30日进行升级，升级针对部分套餐额度和能力进行了调整，详见相关公告

套餐在有效期内可随时进行升配，升配生效大约有10分钟延迟。在服务空间到期当天可操作降配，如已过期，需先续费后方可进行变配操作。

以下条目的消耗不属于套餐内资源，会从账号的腾讯云余额进行扣除。

注：当包年包月服务空间升级新套餐时，如果已开通前端网页托管，则前端网页托管会自动转为按量计费，请确保账号余额充足！

套餐到期第二天服务空间会进入隔离状态，服务空间不可用，资源会保留7天。7天内操作续费服务恢复正常（续费后大约有10分钟左右延迟），7天后会销毁空间资源且无法找回。

当服务空间通用按量余额欠费时，服务空间的云函数日志及超限按量将会自动关闭。如果服务空间套餐资源已超上限，则服务将会停服不可用。服务空间通用按量余额充正后需手动开启相关服务。

注意：部分老账号可能使用的是腾讯云按量余额，查看如何确认服务空间使用的余额类型？

推荐使用uniCloud监控告警服务，随时监控资源使用量、空间余额等，避免欠费停服。

支付宝云需要使用3.97+或与此版本对应的uni-app cli项目才可正常使用。如果是cli创建的项目，可以参考：更新依赖到指定版本

支付宝云支持基础套餐+超限按量计费及纯按量计费两种计费模式，开发者可先购买带有一定配额的基础套餐（免费版也可以），超出套餐配额部分按使用量付费，也可以直接开通按量计费空间。

开通支付宝云服务空间之前，需DCloud账号实名认证的身份信息已有对应的支付宝账号。如果DCloud账号实名认证为企业，则需要注册该企业对应的支付宝账号，点此可前往注册支付宝 。目前暂不支持民办非企业单位。

支付宝云包年包月套餐支持升降配，升配或降配套餐，不会影响原来套餐的有效时长。

升降配的差价计算规则：高规格套餐的剩余时长价格 - 低规格套餐的剩余时长价格。剩余时长计算单位为月，剩余时长不足一个月时按一个月计算。

升配举例： 将套餐A升级至套餐B，假设原套餐A已经购买了3个月，在第2个月发起升配。则需要补充第2个月和第3个月的差价（不满1个月按1个月算） 即：补充差价 = 2 *（套餐B价格-套餐A价格），支付成功后，10分钟左右生效。

降配举例： 将套餐A降级至套餐B，假设原套餐A已经购买了3个月，在第2个月发起降配。则自动退还第3个月的差价到按量余额（次月才会生效）。 即：退还差价 = 1 *（套餐B价格-套餐A价格），支付成功后，当前依然是套餐 A；需要等下个月度资源周期自动降级至套餐B。

包年包月套餐支持转换按量计费，如果是付费套餐，转换后会按照剩余有效期核算退费金额并自动退费到uniCloud支付宝云账号余额，以用于按量计费账单扣费。

按量计费空间也可以转换为包年包月套餐（灰度中，后续会逐步开放），计费模式的转换一个月最多可操作三次。

支付宝云支持套餐+超限按量计费以及纯按量计费空间两种计费模式，即套餐用量超限额后、纯按量计费空间产生用量后，都会按照按量计费规则计费。

按量付费需要预存余额，每日根据前一日资源消耗生成账单，从支付宝云按量余额或服务空间通用余额中扣除。查看如何确认服务空间使用的余额类型？

如果预存余额不足，则服务空间将不可用，需要立即充值。

资源上限可在web控制台 服务空间详情进行设置，该设置为每项资源用量基于套餐额度的百分比，该设置实时生效。

上述指标，在保证金及按量余额充足的情况下，可设置0-300%，0为无限制。

例如，设置了云存储下载次数为20%。如果下载次数超过 套餐云存储下载次数额度*0.2 后，在超过的2小时后会将服务空间停服。

为了解决域名备案问题，支付宝云服务空间在过去90天累计消费满100元可分配一个阿里云备案码，消费满200元可分配两个阿里云备案码（需购买套餐或消耗余额，仅充值余额不算）。账单T+1出账，每个空间最多可申请两个备案码。

备案码申请入口：uniCloud控制台 --> 支付宝云服务空间详情 --> 扩展服务 --> 备案码管理，符合条件的服务空间可点击“申请备案码”来申请。申请成功后，再在列表页面点击“备案码授权“按钮，授权备案码给阿里云账号。这样就可以在阿里云域名备案页面输入备案码了。

阿里云官网对接入备案的域名有要求，会定期检查域名是否接入阿里云相关服务（即域名是否解析到阿里云服务器），未接入可能会被要求整改或被取消备案。针对这种情况，可以将一个二级域名绑定到uniCloud阿里云或支付宝云服务空间然后配置cname解析。

注意：申请备案码后服务空间不支持申请销毁退费

套餐指标超限： 包月套餐各项资源用量如有指标超上限时，服务空间会被停服。超上限的资源用量如果大于1分钱则会出账并从支付宝按量余额中扣除，如余额不足则会欠费。

套餐到期停服： 包月套餐在到期后第二天开始停服，停服后服务空间无法正常使用，资源会保留7天。7天内操作续费服务恢复正常（续费后大约有10分钟左右延迟），未续费则会被销毁且无法找回。

余额欠费停服： 支付宝云在每天上午10点左右出前一日账单（T+1），出账后如果账户发生欠费，则无法操作新购、续费及变配并停服所有支付宝云服务空间，欠费后第7天释放所有按量计费服务空间。欠费充值余额正常后，大于有5分钟延迟来恢复停服空间。

服务空间停服后，云存储、数据库、前端网页托管等占用的容量如果超套餐用量仍会产生按量计费账单。如果开通了按量计费Redis，停服期间Redis实例会继续保留，同时仍会收取Redis按量费用。

注意： 如果一个支付宝关联了多个DCloud账号（最多可绑定5个）且支付宝云按量余额独立存在（无法合并至服务空间通用按量余额），当其中一个DCloud账号的支付宝按量余额欠费时，该支付宝账号关联的所有DCloud账号服务空间都会停服。

推荐使用uniCloud监控告警服务，随时监控资源使用量、空间余额等，避免欠费停服。

按量计费时，涉及按量余额和保证金的概念。包年包月套餐不涉及这2个概念。

按量余额已升级为服务空间通用余额。由于历史原因，部分老账号下可能存在多个按量余额（阿里云按量余额、腾讯云按量余额、支付宝云按量余额），可升级合并为服务空间通用余额。查看如何进行按量余额合并

按量余额指开发者使用按量计费时提前充值的金额，发生资源消耗后，费用会从余额里扣除。

因按量计费空间不是实时计费，而是隔天出账，所以可能出现某天消耗过大、余额不足以支付昨日账单的情况。此时就会发生欠费。

开发者欠费时，DCloud仍需要向云厂商缴纳欠费。所以为了避免开发者不缴纳欠费，DCloud收取了200元保证金。

当开发者不再使用按量计费服务空间时，保证金可以退还。

由于保证金可以申请退还，所以不能申请开具发票，但可申请开具收据，申请方式：发送邮件到 fapiao@dcloud.io，一般15个工作日可开具，邮件内容：

示例源码如下，请查看 pre > code 标签中的内容

退还保证金申请路径：uniCloud控制台费用中心 自助申请退还。

申请时，如果保证金订单付款时间距今已未超出第三方支付原路退还时间（微信支付365天内，支付宝90天内），则原路实时退还； 否则，在申请时需填写收款支付宝的账号及姓名，我们将在1-3个工作日左右进行审核并操作支付宝转账来退还保证金。

当保证金充值订单付款方式为对公打款时，无法在线自助申请退还，需使用uniCloud注册邮箱发送邮件到 service@dcloud.io来申请，邮件内容模板：

示例源码如下，请查看 pre > code 标签中的内容

注意：如果您注册uniCloud账号使用的是qq号@qq.com这类邮箱，发送邮件时，请勿使用qq邮箱的域名邮箱，需更换为qq号@qq.com 这种邮箱发送邮件。

uniCloud提供了多维度、多渠道的资源监控及告警服务，监控告警设置入口：https://unicloud.dcloud.net.cn/pages/product-alarm/rule-list 。

uniCloud的监控告警服务，支持的资源项包括：

当你的线上系统故障时，可以参考此文档判断责任归属：如何判断是DCloud或云厂商（支付宝云、阿里云、腾讯云）的问题

贵。没有免费版，导致入门门槛高。稳定，商用保障强，因为与微信云开发复用，质控团队投入较大。适合愿意付出更多成本来追求稳定性的企业用户。

便宜。有一个免费空间，入门门槛低。较稳定。自研的数据库oceanBase在兼容MongoDB语法方面做的不够完善。适合追求性价比，且愿意适配oceanBase写法的开发者。

便宜。有一个免费空间，入门门槛低。稳定性在3家中最低，质控团队较小。三家中唯一直接使用MongoDB的厂商，MongoDB语法兼容性最好。适合对稳定性不敏感的开发者。

提示：上表中，如果云数据库改用扩展数据库，则没有上面数据库的限制。扩展数据库介绍

_id 在原生 MongoDB 中是24位的 ObjectId 类型，注意此类型在数据库存储时非字符串，通过该字段进行正则查询是会报错的

阿里云的数据库使用的是原生的 MongoDB，_id 是24位的 ObjectId 类型

腾讯云的数据库使用的是基于腾讯云改造的 MongoDB，_id 是32位的 字符串类型

支付宝云数据库使用的是基于支付宝云自研的兼容MongoDB协议的数据库，_id是24位的字符串类型，且在支付宝云数据库中不存在ObjectId 类型

如果在阿里云保存一个长度为24位且满足 ObjectId 类型的字符串，数据库会强制转 ObjectId 类型，且会出现大写转小写的情况

如果在腾讯云保存一个长度为24位且满足 ObjectId 类型的字符串，数据库部分情况下会强制转 ObjectId 类型，且还会导致根据该字段查询表数据时无法查到数据的问题

目前可以使用云数据库的导入导出进行迁移，迁移数据库之前可以使用导出db_init.json功能将所有集合及索引导出。再使用数据导入导出功能进行迁移。导入导出请参考：数据导入导出和备份

也可以直接使用第三方封装好的插件：unicloud数据库一键搬家工具，支持阿里云与腾讯云互转。支持跨账号转。

迁移数据可以通过在腾讯云服务空间导出数据表为json文件，在阿里云服务空间导入json文件到表的方式进行迁移。

由于此前腾讯云并未完全支持ObjectId类型的数据，在阿里云迁移到腾讯云时需要注意处理一下ObjectId类型的数据，包括自动生成的_id字段以及关联到其他表的_id的字段。简单来说就是将导出的数据内的ObjectId类型的数据处理成字符串且不满足ObjectId的格式。

示例源码如下，请查看 pre > code 标签中的内容

以下为一个简单的脚本示例用于处理导出的json文件

如果将此文件存储为parse.js，使用node parse.js 输入文件相对或绝对路径 输出文件相对或绝对路径即可处理导出的json文件

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (md):
```md
邮件标题：服务空间数量限制提升申请 | 集合数量限制提升申请 | 云函数域名代理需求申请

邮件内容：

客户账号：uniCloud.dcloud.net.cn 登录账号(就是HBuilderX账号)
服务空间id：mp-xxxxxxx (注意不是服务空间名称而是id)
客户名称：当前账号认证的公司名称
负责人电话：
申请内容：申请提升 服务空间数量限制 | 集合数量限制 | 将www.xxx.com纳入云函数的域名代理中
业务场景：
业务规模：
```

Example 2 (md):
```md
邮件标题：服务空间数量限制提升申请 | 集合数量限制提升申请 | 云函数域名代理需求申请

邮件内容：

客户账号：uniCloud.dcloud.net.cn 登录账号(就是HBuilderX账号)
服务空间id：mp-xxxxxxx (注意不是服务空间名称而是id)
客户名称：当前账号认证的公司名称
负责人电话：
申请内容：申请提升 服务空间数量限制 | 集合数量限制 | 将www.xxx.com纳入云函数的域名代理中
业务场景：
业务规模：
```

Example 3 (text):
```text
邮件标题：uniCloud保证金收据申请

邮件内容：

客户账号：uniCloud.dcloud.net.cn 登录账号(就是HBuilderX账号)
客户名称：当前账号认证的公司名称/个人姓名，会显示在收据上
申请内容：申请uniCloud保证金收据
金额：200元
```

Example 4 (unknown):
```unknown
邮件标题：uniCloud保证金收据申请

邮件内容：

客户账号：uniCloud.dcloud.net.cn 登录账号(就是HBuilderX账号)
客户名称：当前账号认证的公司名称/个人姓名，会显示在收据上
申请内容：申请uniCloud保证金收据
金额：200元
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/cf-common.html

**Contents:**
    - # 云函数公用模块

云函数支持公共模块。多个云函数的共享部分，可以抽离为公共模块，然后被多个云函数引用。

示例源码如下，请查看 pre > code 标签中的内容

仍以上面的目录为例，在公用模块内exports，在云函数内require即可。示例代码如下：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果仅需要导出一个function还可以使用以下写法

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (text):
```text
cloudfunctions
  ├─common // 云函数公用模块目录
  |  └─hello-common // 云函数公用模块
  |     ├─package.json
  |     └─index.js // 公用模块代码，可以不使用index.js，修改 package.json 内的 main 字段可以指定此文件名
  └─use-common // 使用公用模块的云函数
     ├─package.json // 在 use-common 目录执行 npm init -y 生成
     └─index.js // 云函数入口文件
```

Example 2 (unknown):
```unknown
cloudfunctions
  ├─common // 云函数公用模块目录
  |  └─hello-common // 云函数公用模块
  |     ├─package.json
  |     └─index.js // 公用模块代码，可以不使用index.js，修改 package.json 内的 main 字段可以指定此文件名
  └─use-common // 使用公用模块的云函数
     ├─package.json // 在 use-common 目录执行 npm init -y 生成
     └─index.js // 云函数入口文件
```

Example 3 (js):
```js
// common/hello-common/index.js
function getVersion() {
  return '0.0.1'
}
module.exports = {
  getVersion,
  secret: 'your secret'
}
```

Example 4 (js):
```js
// common/hello-common/index.js
function getVersion() {
  return '0.0.1'
}
module.exports = {
  getVersion,
  secret: 'your secret'
}
```

---

## # uni-config-center 云配置中心

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-config-center.html

**Contents:**
- # uni-config-center 云配置中心
- # 需求背景
- # 用法
- # 导入和创建配置
- # 云函数中读取配置
- # 获取配置实例
- # 获取配置内容
- # 获取配置目录下的文件的绝对路径
- # 引用配置目录下的js、json文件
- # 判断配置目录下是否存在指定文件

uni-config-center插件的下载地址：https://ext.dcloud.net.cn/plugin?id=4425

实际开发中很多插件/云函数/公共模块需要配置文件才可以正常运行，比如各种appkey、secret。存放在数据库里的话，拖累云函数性能，并且增加数据库请求。如果每个都单独进行配置的话就会产生下面这样的目录结构。

示例源码如下，请查看 pre > code 标签中的内容

uni-config-center解决了上述问题。通过独立了公共模块，统一管理配置文件，做到配置和代码分离，更新代码不会覆盖配置，并且可以在多个云函数之间共享配置。

使用uni-config-center后的目录结构如下

示例源码如下，请查看 pre > code 标签中的内容

如果你只是使用别人提供的插件要在uni-config-center内放配置文件，则无需关注下面的内容。只要按照插件作者约定的插件配置目录存放你的配置文件即可

例如，在云函数cf2内使用uni-config-center，步骤如下：

至此多云函数/公共模块共享的配置就创建完成了，目录结构如下

示例源码如下，请查看 pre > code 标签中的内容

以上述目录结构为例，在云函数cf2内获取share-config配置目录下的配置内容，示例代码如下

示例源码如下，请查看 pre > code 标签中的内容

通过createConfig接口即可获取配置实例，此实例上有一些方法如：获取配置内容、拼接目录路径等

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

获取配置内容接口有以下几种形式，如果在createConfig时传入了defaultConfig，会和配置目录下的config.json合并作为完整的配置文件。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (text):
```text
cloudfunctions
  ├─cf1 // cf1云函数
  │  │─index.js
  │  └─config.json // cf1使用的配置文件
  └─cf2 // cf2云函数
     │─index.js
     └─config.json // cf2使用的配置文件
```

Example 2 (text):
```text
cloudfunctions
  ├─cf1 // cf1云函数
  │  │─index.js
  │  └─config.json // cf1使用的配置文件
  └─cf2 // cf2云函数
     │─index.js
     └─config.json // cf2使用的配置文件
```

Example 3 (text):
```text
cloudfunctions
  ├─common
  │  ├─uni-config-center
  │  │  ├─cf1 // 插件配置目录
  │  │  │   └─config.json // 插件配置文件
  │  │  └─cf2 // 插件配置目录
  │  │      └─config.json // 插件配置文件
  ├─cf1 // cf1云函数
  └─cf2 // cf2云函数
```

Example 4 (text):
```text
cloudfunctions
  ├─common
  │  ├─uni-config-center
  │  │  ├─cf1 // 插件配置目录
  │  │  │   └─config.json // 插件配置文件
  │  │  └─cf2 // 插件配置目录
  │  │      └─config.json // 插件配置文件
  ├─cf1 // cf1云函数
  └─cf2 // cf2云函数
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/faq.html

**Contents:**
- # uniCloud基础问题
  - # uniCloud和微信小程序云开发、支付宝云开发有何区别？
  - # uniCloud稳定吗？DCloud服务器异常会影响我的线上业务吗？
  - # 云开发是nodejs+改良版MongoDB组合，对比php+mysql的传统组合怎么样？
  - # 支持websocket吗？
  - # uniCloud访问速度感觉不如传统服务器？
  - # 发布H5时还得自己找个服务器部署前端网页，可以不用自己再找服务器吗？
  - # 腾讯、阿里的serverless有什么大案例？
  - # 港澳台及境外用户访问比较慢怎么办
  - # 发生故障时如何判断故障点

微信、支付宝、百度的小程序，均提供了云开发。但它们都仅支持自家小程序，无法在其他端使用。

uniCloud和微信小程序云开发、支付宝云开发使用相同的基础建设平台，微信小程序云开发背后是腾讯云的TCB团队，支付宝云开发背后是阿里小程序云团队。uniCloud是DCloud和阿里小程序云团队、腾讯云的TCB团队直接展开深层次合作，在他们底层资源的基础上进行二次封装，提供的跨端云开发方案。

简单来说，uniCloud和微信小程序云开发、支付宝云开发一样稳定健壮，但有更多优势：

如果你已经使用过微信小程序云开发，想进一步了解对比差异或如何从微信小程序云迁移到uniCloud，详见

uniCloud是 DCloud 和阿里云、腾讯云等成熟云厂商合作推出的云服务产品，阿里云、腾讯云等提供云端基础资源，DCloud提供API设计、前端框架、IDE工具支持、管理控制台、插件生态等服务，开发者的云函数直接托管在阿里云等服务商的serverless平台。

用户终端上的应用在运行时，直连云服务商serverless平台，不会经过DCloud服务器，开发者无需担心因DCloud服务器负载而影响自己业务的问题。

阿里云和腾讯云都有商业级SLA。如果真出问题，他们会负责赔偿。

nodejs的性能优于php，MongoDB的性能也优于mysql。

对于前端而言，MongoDB这种类json的文档数据库更加易用，且有更高的灵活性。 操作MongoDB仍然使用js的方法。

MongoDB非常灵活，可以对大数据量的表随便增加字段。而mysql的表数据量一旦变大，每增加一个字段，数据库的体积和性能都会造成负面影响。

MongoDB的字段可以嵌套，表达tree型的数据非常方便，扩展起来随心所欲。

对于希望增加数据冗余以提高性能的开发者而言，nosql数据库则是利器。

当然，对于喜欢传统数据库的开发者而言，仍然可以按传统方式设计数据库表结构。

MongoDB的功能要比mysql强大很多。sql太简单的了，一段sql语句其实就是一个字符串，写不了复杂的逻辑。

而MongoDB有非常多的js api，各种聚合运算符，它是可编程的，而不是仅靠一段字符串sql语句来表达。

举个例子，商品数据表中有4个字段：浏览量、收藏量、购买量、评价。需要生成一个近期热门商品列表，4个字段各占25%的权重，加权后排序。这种需求sql是无法直接实现的。而MongoDB里可以一个查询直接返回排序好的结果。

SQL的模糊查询也很弱，like只有前后%，导致很多开发者不得不再使用ElastciSearch这些三方数据库。虽然后期版本的mysql也支持有限正则。但MongoDB的正则查询还是超过开发者预期的强大。

MongoDB虽然强大，但易用性不佳，尤其是聚合运算写起来非常复杂。

uniCloud在MongoDB的基础上改良，进一步提供了DB Schema和JQL。

DB Schema是一个json文件，可以对数据进行描述、约定字段值域、控制操作权限、描述字段之间的关系，让数据库管理更高效，并且大幅降低了服务端的代码开发工作量。详见

JQL是一套操作uniCloud数据库的方法，它更符合js开发者的习惯，并且极大的降低了学习成本和代码量。 比如联表查询、tree查询，都变的非常简单。像tree查询是以往只有oracle才有的功能。JQL文档详见

曾经DCloud官方也推进过阿里云和腾讯云提供serverless的mysql。但经过对MongoDB的深入研究和改良，DCloud已经放弃了难用的mysql。推荐开发者了解uniCloud的云数据库，用起来更强大和方便。

在云函数请求三方服务器时支持任意方式请求，包括http、websocket（需要使用nodejs原始的写法或三方包，后续uniCloud会支持websocket相关接口）等。下面说明的是针对云函数和客户端之间的通讯的说明

有开发者在一台单机上安装php或java，连接同电脑的mysql。然后与uniCloud比较速度，认为uniCloud偏慢。这里需要澄清如下差异：

原因2. 代码和数据库不在一台服务器 在一台单机上安装php或java，同时安装数据库，访问速度确实快。但在使用云数据库时，即数据库是单独的服务器，和运行代码不在一台服务器上时，就会略微造成些延迟。但商业应用的数据库肯定都是独立服务器。

原因3. 拦截器 后端开发的请求一般都有路由管理框架或拦截器，每个请求都要拦截，校验权限。使用这类框架肯定会增加耗时。

clientDB就是这种情况，因为clientDB内部有权限校验系统，某些权限的验证还需要数据库查询。

所以虽然clientDB的速度慢一些，但实际上开发者在自己写了路由拦截和权限管理的框架后，速度也一样会下降。

从uni-id 3.0起，用户的角色权限缓存在token里，不再查库。clientDB的速度比之前提升了100毫秒左右。如果还未升级，请尽快升级 。同时注意如果用了uniCloud admin，也要配套升级。如果自己在云函数里编写过相关业务逻辑，请务必阅读升级注意事项。

查询表的索引要正确配置，需要在where里查询的字段都建议配上索引，否则查询会很慢。

但注意索引不能太多，否则增删改数据时又会变慢，精准很重要。推荐详细阅读索引文档

uniCloud支持前端网页托管 ，选择阿里云作为云厂商时完全免费！

如果是因为微信js sdk等服务要求配置固定ip白名单，那么腾讯云收费空间已经支持固定ip，详见

港澳台及海外/国外用户需要使用全球加速（海外加速）。uniCloud服务商为阿里云时支持配置全球加速，步骤如下：

当你的系统出问题时，如何判断是DCloud还是阿里云或腾讯云的问题？

首先再次声明，DCloud的服务仅限于开发阶段。发行部署后，应用的访问不经过DCloud的服务器。

当然还有一种情况报错，其实是客户端的问题，包括浏览器的跨域问题，或者小程序的域名白名单问题，导致客户端无法连接uniCloud。这需要通过配置来解决，参考文档：小程序和浏览器的域名访问配置

如果测试系统不正常，那就说明这家云厂商的服务出故障了。

这几个系统是完全独立的，如果这几个系统都故障了，那就是云厂商都故障了，而不是DCloud服务故障了。再次声明，发布后的服务，不连接DCloud的服务器。

当遇到uniCloud故障时，在uniCloud的IM群或论坛里反馈即可。因为云厂商其实都有拨测系统，他们也会及时知道故障并解决的。

operation exceeded time limit、云数据库执行时间超限错误

此错误一般由数据库操作超时引发，具体如何优化请参考：性能优化

使用事务时出现WriteConflict错误

事务的执行会锁行，同时执行的不同事务在操作同一行数据是会存在冲突导致写入失败。尽量优化流程，避免事务互相冲突

可能出现的错误信息有：请求云函数超时、Response timeout for 10000ms, POST https://api.next.bspapp.com/server -1

此问题一般是数据库长时间未访问，mongoDB WiredTiger存储引擎在内存中淘汰了表和索引，导致数据库请求超时引发云函数报错。

**腾讯云报SIGN_PARAM_INVALID signature is expired**错误

此问题一般出现在腾讯云云函数本地调试时，一般由当前开发用机器系统时间错误引起

腾讯云报access token disabled for ANONYMOUS login错误

服务空间从来没有上传过云函数，上传一个云函数即可。

2024年12月之后新建的腾讯云空间，如果上传函数后仍报该错误，请使用HBuilderX 4.41及以上版本重新编译并发布前端页面来解决。

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/disaster-recovery.html

**Contents:**
- # 云厂商故障 = 业务停摆？uniCloud跨云灾备方案来了！
- # 什么是跨云灾备？
- # 详解uni 扩展数据库和扩展存储
- # 跨云灾备怎么实现客户端 “无感切换”？
- # 跨云灾备实现方案：三步部署策略
- # 官方路线图与未来展望（划重点！）

开发者的烦恼，都是DCloud的努力方向。

在uniCloud推出扩展数据库后，经过自用系统验证成功，现在给出了一套极具性价比的跨云灾备方案：它破除了对单一云厂商的依赖，将数据安全与业务连续性从高昂的“架构特权”，转化为易于部署的“平台能力”。

如需获取跨云容灾的详细技术支持，请点击进入 uniCloud 跨云灾备交流群

跨云灾备，之前是大型政企招标采购中高昂、复杂的代名词，直观解释：业务方同时接入多家不同云厂商，搭建 “主备空间架构” 的灾备方案：日常用主空间跑业务，一旦主云厂商故障不可访问时，能快速切换到备空间，确保业务不中断、数据不丢失。

uniCloud让这件事变得简单、低成本。

在uniCloud中，同时开通多个不同云厂商的服务空间、开通扩展数据库、开通扩展存储。这些都很便宜。

将存储和计算分离，数据库存在统一的扩展数据库中，不使用服务空间自带的数据库，不依赖不同的serverless计算供应商。

风险最高的是计算服务，即 faas层。因为对外暴露了访问方式，云函数非常容易遭受攻击。过去uniCloud的云厂商们也出现过数次被攻击造成的服务暂停。

我们把这一高危计算层分散给不同的云厂商，支付宝云、阿里云、腾讯云。选一个作为主计算层，其他为备份。

不管哪个计算层，他们都是serverless的，他们只负责计算，数据库访问都链接到独立的扩展数据库中。扩展数据库不对外暴露地址，不会遭受攻击。

这样不管哪个云厂商的服务空间出现故障或遭受攻击，都可以动态切换计算层，改用其他云厂商的服务空间来运行云函数。

数据库自身具备高可用。而云函数的变更同步，只需要在修改云函数代码后上传到多个服务空间即可。

当一个云厂商的服务空间被攻击后，我们可以立即切换到其他云厂商，然后停用被攻击的这个服务空间，避免投入大量成本抵御攻击。（DDoS成本本身是由uniCloud云厂商承担的，不需要开发者付费，这里指的是成本更高的上层攻击）

uniCloud本身就便宜，再加上备用服务空间支持按量计费，不用不花钱。这套方案比传统的跨云灾备的成本低的多的多。

跨云灾备的核心挑战在于如何保证主备服务空间能够访问并操作同一份数据和同一份文件存储资源。如果数据和文件存储分散在不同的云厂商，切换时必须进行复杂、耗时且容易出错的跨云同步。

主流云厂商的内置数据库和内置存储普遍存在厂商绑定壁垒：

内置数据库：仅限同厂商、同一服务空间的连接，形成数据隔离，无法被异构云厂商的空间共享访问。

内置文件存储：虽然部分云厂商的内置存储支持跨云访问（只读），但无法支持跨云写入和删除等关键操作。

这种限制导致跨云容灾无法实现数据层的天然一致性，极大地增加了数据同步的复杂性和数据丢失的风险。

uniCloud 通过uni 扩展数据库和uni 扩展存储，彻底将计算资源（云函数）与数据资源（数据库/存储）解耦，为跨云灾备奠定了坚实的资源基础。

独立部署与共享：uni 扩展数据库是独立于单云厂商的原生 MongoDB 实例。它支持将不同云厂商的服务空间关联至同一个数据库实例，实现了“一份数据、多云计算资源共享访问”的架构。

数据一致性保障：主备空间读写同一数据源，消除了跨云数据同步的必要性，天然保障了切换时的数据一致性（RPO 趋近于零）。

高可用保障：厂商内置数据库普遍存在集合数量限制、索引数量限制、慢查询导致限流、查询超时等系统瓶颈，这些问题在uni 扩展数据库中全都不存在。

良好的兼容性：有些云厂商的内置数据库不是标准MongoDB，有一定兼容性，这些问题在扩展数据库中也不存在。

可使用专业数据库管理工具管理：服务空间内置数据库，不对开发者暴露地址，导致无法使用专业数据库管理工具来管理，web界面功能和便利性有限。扩展数据库对每个开发者暴露了独有地址，开发者保护好数据库地址，可以通过专业数据库管理工具来管理，更方便运维和备份。

DCloud 官方的uni-im 使用的就是uni 扩展数据库，扩展数据库更多介绍可参考：扩展数据库介绍

跨云读写能力：配合扩展存储，主备空间可以跨云访问同一个存储实例，并获得完整的读写/删除权限。这样可以避免某个云厂商挂掉后，服务空间内置的存储和cdn也无法访问。

文件高可用：存储在独立的高可用存储服务上，避免了文件层面的单点故障，且自身具备 CDN 加速能力。

性价比更高：uni 扩展存储相比内置存储，价格更便宜，功能更强大，特别是权限控制更灵活。

通过使用 uni 扩展服务，跨云灾备的“数据层”和“存储层”获得了以下关键优势：

零数据同步开销：避免了复杂的定时同步和增量同步机制，确保主备空间始终使用同一份文件存储和数据资源。

企业级高可用资源：扩展数据库采用 MongoDB 三副本集群架构，具备故障自动切换能力。

无数据断层切换：业务在主备空间切换后，客户端访问的是完全一致的数据库和文件存储资源，确保用户体验无“数据缺失”或“资源加载失败”等断层现象。

为了确保业务在云厂商故障时能迅速恢复，我们必须实现客户端在不发新版的情况下，快速切换。实现这一目标的关键在于将服务路由决策与应用代码彻底解耦。

uniCloud 方案通过引入一个独立的高可用配置层来解决：

路由信息外置：将当前健康服务空间（主/备）的配置信息抽象化，并存储在一个独立于业务代码的远程配置中心。

配置中心选型：选择 uni 扩展存储（uni-cdn）作为配置中心。它天然具备 CDN 加速能力，保证了配置文件的高可用、实时更新和多端兼容，成为实现快速切换的理想载体。并且它不存在被攻击打挂掉的可能。

App 启动决策：客户端（App/小程序）在启动时，自动拉取这个最新的 JSON 配置文件。根据文件内指示的当前健康可用服务空间信息，动态地完成 uniCloud 全局对象的初始化。

这种设计使得服务空间切换成为一个纯粹的配置变更动作：

数据平面与控制平面分离：业务逻辑（云函数代码）和数据、存储保持不变，而路由控制权被提到了一个高可用的外部层。

极速响应：一旦主空间故障，运维人员只需更新 CDN 上的 JSON 配置（控制平面），业务终端用户在下次启动时即可自动连接到备用服务空间，最大限度地减少业务中断时间。

这种将配置抽象化和高可用的设计，确保了在极端情况下，您的应用可以不依赖厂商，不依赖发版，快速地完成服务切换，极大地增强了应用的韧性。

本方案将云函数代码与服务路由配置解耦，开发者只需遵循以下三步部署策略，即可快速落地跨云灾备换架构：

此步骤的核心是搭建跨云共享的数据与存储资源层。

服务空间配置：选用 2 个不同云厂商的服务空间，作为灾备架构的主空间（Active）和备空间（Standby）。

数据层统一：确保这两个服务空间都关联到同一台 uni 扩展数据库实例，保障数据的一致性。

存储层统一：在主空间开通 uni 扩展存储，并通过配置，让备空间也指定访问此扩展存储，实现文件存储资源的跨云共享读写。

成本优化建议：推荐将主空间设置为常用计费模式（如包年/套餐），备空间设置为按量计费模式，以实现低成本的冗余配置（不使用不产生费用）。

此步骤将服务路由控制权外置到高可用的 CDN 边缘。

文件创建与存储：创建名为 cloud.json的路由配置文件，并将其上传至步骤 1 中统一配置的 uni 扩展存储。

配置结构：文件内包含主备服务空间的详细连接信息，以及一个关键的 use字段用于指示当前应被使用的健康空间

示例源码如下，请查看 pre > code 标签中的内容

use：路由指针，指示客户端应连接的主/备空间。

main：保持空对象，表示使用应用默认绑定的服务空间。

backup：包含备用空间所需的 uniCloud.init参数，用于动态初始化。

获取 CDN 地址：获取该配置文件的 CDN 访问地址（例如：https://cdn.domain.com/cloud.json），作为客户端动态路由的入口。

此步骤通过应用启动的生命周期，将路由配置注入到 uniCloud 运行时。

配置加载时机：在 App 的 onLaunch生命周期中，请求步骤 2 中生成的 cloud.json文件。

切换逻辑判断：客户端比对当前配置与远程配置，如果发现 use字段发生变化（即服务空间已切换），则更新本地缓存配置。

动态初始化：使用远程 JSON 中的配置数据 (initData)，通过以下代码实现 uniCloud 全局对象的运行时重新初始化：

示例源码如下，请查看 pre > code 标签中的内容

架构对比:uniCloud 扩展服务容灾vs传统自建服务器容灾

传统的云服务器容灾方案（基于 ECS、负载均衡、RDS 等）需要进行复杂的底层架构设计和资源依赖管理。相比之下，uniCloud 基于 Serverless 的跨云灾备方案，在成本、运维和安全三大维度上展现出结构性优势。

成本维度：从高昂的固定开支到精细化的按需订阅

抗 DDoS 能力：内置防御与外部采购的差异

传统方案：安全防御能力依赖于外部采购和配置，费用高昂且需专人维护高防策略。

uniCloud 方案：依托云厂商函数计算的分布式架构和内置安全防护，这种能力在uniCloud跨云部署时得到了进一步增强（攻击难以同时击穿多个厂商）。

结论：uniCloud 跨云灾备方案将容灾能力从传统的“高门槛、高成本的架构工程”，升级为“低成本、高效率的配置和服务订阅”，为成长型和中大型业务提供了更优的容灾选择。

现阶段开发者手动配置即可落地，官方正在开发 “云端一键切换” 功能，敬请期待。

云函数需要自己上传到备空间，需要自行确保备空间与主空间云函数、公共模块、schema等云端代码版本一致、配置一致；

json配置文件需要自己上传到主空间的扩展存储下，每次切换需要重新上传，并手动刷新CDN缓存

App.vue 文件需要增加一些代码逻辑，用来请求json配置文件和init uniCloud 全局对象

定时任务需要确保只在一个空间上运行，另外一个空间需要删除定时任务

uniCloud的跨云灾备方案，不但解决了uniCloud单一云厂商故障造成的业务停顿。更一举把跨云灾备拉到平民级性价比。

对于在意业务可靠性的开发者，建议都从传统云迁移到uniCloud且上线多云灾备。运维方便，成本更低，尤其还免除了昂贵的高防成本。

在AI时代，vibe code流行。很多不熟悉后端的新手，uniCloud尤其适合，开发简单、AI生成准确，更重要的是免运维。啥都不操心。

如需获取跨云容灾的详细技术支持，请点击进入 uniCloud 跨云灾备交流群

**Examples:**

Example 1 (json):
```json
{
    "use": "main",
    "main": {},
    "backup": {
        "provider": "aliyun",
        "spaceId": "mp-xxxxxxx",
        "clientSecret": "xxxxxxi04209bObxjqQ=="
    }
}
```

Example 2 (json):
```json
{
    "use": "main",
    "main": {},
    "backup": {
        "provider": "aliyun",
        "spaceId": "mp-xxxxxxx",
        "clientSecret": "xxxxxxi04209bObxjqQ=="
    }
}
```

Example 3 (js):
```js
// 在获取到最新的 initData 后执行
Object.assign(uniCloud, uniCloud.init(initData));
// 提示或通过 uni.reLaunch() 平滑重启当前页面，确保所有服务调用指向新的健康空间
```

Example 4 (js):
```js
// 在获取到最新的 initData 后执行
Object.assign(uniCloud, uniCloud.init(initData));
// 提示或通过 uni.reLaunch() 平滑重启当前页面，确保所有服务调用指向新的健康空间
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/faq/dev.html

**Contents:**
- # 开发相关问题
  - # uniCloud只支持uni-app，怎么开发web界面？
  - # uniCloud内如何使用formdata
  - # 高并发下简单的防止超卖
  - # 使用腾讯云报未登录Cloudbase
  - # 如何使用promise/async/await
  - # 使用uniCloud.init初始化阿里云正式版服务空间报“InvalidSpaceId.NotFound”

uni-app可以开发web界面，详见：uni-app宽屏适配指南

如果是需要pc版admin的话，uniCloud提供了uniCloud admin

nodejs本身不支持formdata，但是可以通过手动拼装formdata的方式来进行支持，参考

结合uniCloud.httpclient.request使用的示例

示例源码如下，请查看 pre > code 标签中的内容

uniCloud阿里云现已支持redis，开通并使用redis请参考:redis开通和使用，如何使用redis防止超卖请参考：redis高并发抢购（推荐使用）。如下方式针对无redis场景比较不灵活（不推荐使用）

高并发时很多用户同时对一条数据读写，很容易造成数据混乱，表现在秒杀抢购等场景就是超卖。以秒杀为例，开发者可以从扣除库存这步入手对超卖进行很大程度的限制，下面是一个简单的示例（注意以下代码未使用事务）

示例源码如下，请查看 pre > code 标签中的内容

腾讯云会在本地storage存储一些信息，请不要在应用使用过程中使用clearStorage等接口直接删除storage。

uniCloud客户端callFunction及数据库相关接口会返回Promise类型结果，请参考以下写法使用：

示例源码如下，请查看 pre > code 标签中的内容

商用版如果使用uniCloud.init需要自行传递endpoint参数，参考：uniCloud.init

**Examples:**

Example 1 (js):
```js
const FormData = require('form-data');
let form = new FormData();
form.append('my_field', 'my value');
form.append('my_buffer', new Buffer(10));

form.append('img', new Buffer(10), {
  filename: `${Date.now()}.png`,
  contentType: 'image/png'
})

uniCloud.httpclient.request('https://example.com',{
  content: form.getBuffer(),
  headers: form.getHeaders()
})
```

Example 2 (js):
```js
const FormData = require('form-data');
let form = new FormData();
form.append('my_field', 'my value');
form.append('my_buffer', new Buffer(10));

form.append('img', new Buffer(10), {
  filename: `${Date.now()}.png`,
  contentType: 'image/png'
})

uniCloud.httpclient.request('https://example.com',{
  content: form.getBuffer(),
  headers: form.getHeaders()
})
```

Example 3 (js):
```js
// 云函数
const db = uniCloud.database()
const dbCmd = db.command
exports.main = async function(event){
  const transaction = await db.startTransaction()
  // 其他业务逻辑...
  // 库存减一
  const reduceRes = await db.collection('goods').where({
    _id: 'goods_id', // 商品ID
    stock: dbCmd.gt(1) // 限制库存大于1的才允许扣除库存
  }).update({
    stock: dbCmd.inc(-1)
  })
  if(reduceRes.updated === 0) { // 如果没成功更新库存就认为下单失败
    await transaction.rollback()
    return {
      code: 1001,
      message: '下单失败'
    }
  }
}
```

Example 4 (js):
```js
// 云函数
const db = uniCloud.database()
const dbCmd = db.command
exports.main = async function(event){
  const transaction = await db.startTransaction()
  // 其他业务逻辑...
  // 库存减一
  const reduceRes = await db.collection('goods').where({
    _id: 'goods_id', // 商品ID
    stock: dbCmd.gt(1) // 限制库存大于1的才允许扣除库存
  }).update({
    stock: dbCmd.inc(-1)
  })
  if(reduceRes.updated === 0) { // 如果没成功更新库存就认为下单失败
    await transaction.rollback()
    return {
      code: 1001,
      message: '下单失败'
    }
  }
}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/cf-callfunction

**Contents:**
- # callFunction方法
- # 云函数的入参
  - # event对象
  - # context对象
    - # 获取云函数调用来源
- # 云函数的返回格式
- # 在云函数中使用cookie

callFunction方式云函数，也称之为普通云函数。

uni-app的前端代码，不再执行uni.request联网，而是通过uniCloud.callFunction调用云函数。

callFunction方式避免了服务器提供域名，不暴露固定ip，减少被攻击的风险。

uniCloud.callFunction可以在uni-app前端执行，也可以在uniCloud云函数中执行。也就是前端和云端都可以调用另一个云函数。

callFunction方法的参数和返回值如下：

uniCloud.callFunction需要一个json对象作为参数，其中包含2个字段

假使云服务空间有一个云函数名为“hellocf”，那么前端可以通过如下方式调用这个云函数

示例源码如下，请查看 pre > code 标签中的内容

客户端callFunction调用云函数时，云函数通过入参接收客户端数据，通过头信息上下文获取客户端信息，经过业务逻辑处理后给客户端返回结果。

假使客户端代码调用云函数hellocf，并传递了{a:1,b:2}的数据，

示例源码如下，请查看 pre > code 标签中的内容

那么云函数侧的代码如下，将传入的两个参数求和并返回客户端：

示例源码如下，请查看 pre > code 标签中的内容

云函数的传入参数有两个，一个是event对象，一个是context对象。

event对象，可以理解为客户端上行参数中的json对象。在使用uni-id且登录成功后，会自动多添加了一个uniIdToken属性。

可以通过 event.uniIdToken 获取 uni-id 的 token，如下：

示例源码如下，请查看 pre > code 标签中的内容

所以开发者需注意，自己上行的参数对象不要包含uniIdToken属性，避免同名冲突。

除了上述属性，如果是uni-app客户端通过callfunction访问云函数，那么context还会追加一批客户端信息。

为了保持向下兼容，新版并没有去掉老版那些大写属性的客户端信息，但文档标注为以废弃。对于新版HBuilderX用户而言，请使用 uni.getSystemInfo 返回的驼峰属性。

HBuilderX 3.4.9起，context 的属性还可以打印出channel和scene，即App的渠道包标记和小程序场景值。但这个功能属于未完成功能，开发者暂不使用这2个属性，后续会升级完善。目前如开发者需要这2个属性，请自行在客户端使用uni.getLaunchOptionsSync 上传。

示例源码如下，请查看 pre > code 标签中的内容

context.SOURCE，返回云函数调用来源，它的值域为：

示例源码如下，请查看 pre > code 标签中的内容

除了CLIENTIP外，其他客户端信息只有使用uni-app客户端以callFunction方式调用才能获取。如果云函数url化后被uni-app通过request调用，也没有客户端信息。

在云函数URL化的场景无法获取客户端平台信息，可以在调用依赖客户端平台的接口接口之前（推荐在云函数入口）通过修改context.PLATFORM手动传入客户端平台信息供其他插件（如：uni-id）使用

示例源码如下，请查看 pre > code 标签中的内容

普通云函数返回给客户端的是json格式数据。返回结果包裹在result下。

前端发起callFunction到云端接收参数并响应，然后反馈前端，前端接收，完整流程代码如下：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

其中result是开发者云函数代码返回的数据，其余是云平台返回的。

注意：HBuilderX本地运行云函数时，如果没有系统错误，则只返回result，其他需要在云端运行云函数才会返回。

为了方便统一拦截错误，推荐开发者使用 uniCloud响应体规范

业务报错时，在 result 里返回 errCode 和 errMsg。如下：

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (javascript):
```javascript
// promise方式
uniCloud.callFunction({
    name: 'hellocf',
    data: { a: 1 }
  })
  .then(res => {});

// callback方式
uniCloud.callFunction({
 name: 'hellocf',
 data: { a: 1 },
 success(){},
 fail(){},
 complete(){}
});
```

Example 2 (javascript):
```javascript
// promise方式
uniCloud.callFunction({
    name: 'hellocf',
    data: { a: 1 }
  })
  .then(res => {});

// callback方式
uniCloud.callFunction({
 name: 'hellocf',
 data: { a: 1 },
 success(){},
 fail(){},
 complete(){}
});
```

Example 3 (js):
```js
// 客户端调用云函数并传递参数
uniCloud.callFunction({
    name: 'hellocf',
    data: {a:1,b:2}
  })
  .then(res => {});
```

Example 4 (js):
```js
// 客户端调用云函数并传递参数
uniCloud.callFunction({
    name: 'hellocf',
    data: {a:1,b:2}
  })
  .then(res => {});
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/cf-callfunction.html

**Contents:**
- # callFunction方法
- # 云函数的入参
  - # event对象
  - # context对象
    - # 获取云函数调用来源
- # 云函数的返回格式
- # 在云函数中使用cookie

callFunction方式云函数，也称之为普通云函数。

uni-app的前端代码，不再执行uni.request联网，而是通过uniCloud.callFunction调用云函数。

callFunction方式避免了服务器提供域名，不暴露固定ip，减少被攻击的风险。

uniCloud.callFunction可以在uni-app前端执行，也可以在uniCloud云函数中执行。也就是前端和云端都可以调用另一个云函数。

callFunction方法的参数和返回值如下：

uniCloud.callFunction需要一个json对象作为参数，其中包含2个字段

假使云服务空间有一个云函数名为“hellocf”，那么前端可以通过如下方式调用这个云函数

示例源码如下，请查看 pre > code 标签中的内容

客户端callFunction调用云函数时，云函数通过入参接收客户端数据，通过头信息上下文获取客户端信息，经过业务逻辑处理后给客户端返回结果。

假使客户端代码调用云函数hellocf，并传递了{a:1,b:2}的数据，

示例源码如下，请查看 pre > code 标签中的内容

那么云函数侧的代码如下，将传入的两个参数求和并返回客户端：

示例源码如下，请查看 pre > code 标签中的内容

云函数的传入参数有两个，一个是event对象，一个是context对象。

event对象，可以理解为客户端上行参数中的json对象。在使用uni-id且登录成功后，会自动多添加了一个uniIdToken属性。

可以通过 event.uniIdToken 获取 uni-id 的 token，如下：

示例源码如下，请查看 pre > code 标签中的内容

所以开发者需注意，自己上行的参数对象不要包含uniIdToken属性，避免同名冲突。

除了上述属性，如果是uni-app客户端通过callfunction访问云函数，那么context还会追加一批客户端信息。

为了保持向下兼容，新版并没有去掉老版那些大写属性的客户端信息，但文档标注为以废弃。对于新版HBuilderX用户而言，请使用 uni.getSystemInfo 返回的驼峰属性。

HBuilderX 3.4.9起，context 的属性还可以打印出channel和scene，即App的渠道包标记和小程序场景值。但这个功能属于未完成功能，开发者暂不使用这2个属性，后续会升级完善。目前如开发者需要这2个属性，请自行在客户端使用uni.getLaunchOptionsSync 上传。

示例源码如下，请查看 pre > code 标签中的内容

context.SOURCE，返回云函数调用来源，它的值域为：

示例源码如下，请查看 pre > code 标签中的内容

除了CLIENTIP外，其他客户端信息只有使用uni-app客户端以callFunction方式调用才能获取。如果云函数url化后被uni-app通过request调用，也没有客户端信息。

在云函数URL化的场景无法获取客户端平台信息，可以在调用依赖客户端平台的接口接口之前（推荐在云函数入口）通过修改context.PLATFORM手动传入客户端平台信息供其他插件（如：uni-id）使用

示例源码如下，请查看 pre > code 标签中的内容

普通云函数返回给客户端的是json格式数据。返回结果包裹在result下。

前端发起callFunction到云端接收参数并响应，然后反馈前端，前端接收，完整流程代码如下：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

其中result是开发者云函数代码返回的数据，其余是云平台返回的。

注意：HBuilderX本地运行云函数时，如果没有系统错误，则只返回result，其他需要在云端运行云函数才会返回。

为了方便统一拦截错误，推荐开发者使用 uniCloud响应体规范

业务报错时，在 result 里返回 errCode 和 errMsg。如下：

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (javascript):
```javascript
// promise方式
uniCloud.callFunction({
    name: 'hellocf',
    data: { a: 1 }
  })
  .then(res => {});

// callback方式
uniCloud.callFunction({
 name: 'hellocf',
 data: { a: 1 },
 success(){},
 fail(){},
 complete(){}
});
```

Example 2 (javascript):
```javascript
// promise方式
uniCloud.callFunction({
    name: 'hellocf',
    data: { a: 1 }
  })
  .then(res => {});

// callback方式
uniCloud.callFunction({
 name: 'hellocf',
 data: { a: 1 },
 success(){},
 fail(){},
 complete(){}
});
```

Example 3 (js):
```js
// 客户端调用云函数并传递参数
uniCloud.callFunction({
    name: 'hellocf',
    data: {a:1,b:2}
  })
  .then(res => {});
```

Example 4 (js):
```js
// 客户端调用云函数并传递参数
uniCloud.callFunction({
    name: 'hellocf',
    data: {a:1,b:2}
  })
  .then(res => {});
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/ip-filter.html

**Contents:**
- # 基于Redis（阿里&腾讯云）
  - # 启用IP防刷功能
    - # 生效范围
  - # IP黑名单
    - # IP网段规则
    - # 黑名单用到的Redis key
    - # 注意事项
  - # IP访问频率控制
    - # IP访问频率控制用到的Redis key
    - # 注意事项

IP防刷功能旨在阻止某些ip的访问和防范短时间内大量相同ip请求导致云函数或数据库无法及时响应。

虽然uniCloud是serverless，云函数很难被打垮。但

不管是开发者被ddos攻击，还是因为发放奖励、促销或激励视频广告导致被刷单、刷激励，都应该开通ip防刷功能。

阿里云、腾讯云未提供网关层面的IP防刷功能，所以需要开通Redis来采用基于Redis的方案。该方案是在云函数中执行IP防刷功能相关的逻辑，因此在拒绝IP请求时也会消耗最小计费单元（配置的内存*100ms）的GBs。

支付宝云提供的是网关层面的IP防刷功能，不需要依赖Redis，命中防刷规则的请求会自动被网关拦截不会进入云函数执行逻辑，因此不会消耗GBs，被拒的请求在云函数内也查不到请求日志。

仅本地调试时需HBuilderX 3.5.4+。云端无版本限制，在uniCloud web控制台打开ip防刷即可 基于Redis方案适用于阿里云、腾讯云服务空间

在完成上2步的服务空间中，在如下范围内支持ip防刷：

需要redis的原因是被拉黑的IP需要存在redis内，其key为：unicloud:ip-black-list:set。 如果这些信息存在MongoDB中其实没有防刷的意义，而redis作为内存数据库，访问速度极快且不按照访问次数计费，是最佳方案。

IP黑名单是用来完全阻止设定的IP或IP网段（cidr规范）访问云函数或clientDB的功能。

被封禁IP访问云函数及clientDB时会收到错误响应，错误码为：ACCESS_DENIED，错误信息为：Access denied

示例源码如下，请查看 pre > code 标签中的内容

通常书写IPv4地址时会将IPv4地址写成由点分割的四段数字，每段取值范围为0-255。IP网段则是由IP加掩码位数组成的字符串，用于表示一个IP区间。

以192.168.12.1/20为例，要计算其表示的IP区间可以先将四段IP转为二进制（每段不足8位的往前补0）11000000.10101000.00001100.00000001，掩码位数20则表示经过此规则转化后的IP只要前20位和192.168.12.1转换后相同则此IP在192.168.12.1/20这个IP网段内。即IP区间为11000000.10101000.00000000.00000000(192.168.0.0) - 11000000.10101000.00001111.11111111(192.168.15.255)

开发者配置的黑名单会以Set类型存储在redis内，其key为：unicloud:ip-black-list:set

IP访问频率控制用于限制单个IP访问云函数的频率。如图所示，开发者可以配置${duration}秒内请求超过${limit}次，则将会临时封禁${blockTime}秒。

就客户端体验来说这个配置表示，任意连续duration秒内访问均不可超过limit次，否则将会临时封禁blockTime秒。对于有相关开发经验的开发者来说应该很容易看出这就是一个漏桶算法的实现。

访问频率过高的用户及由于访问频率过高被临时封禁的用户访问云函数及clientDB时会收到错误响应，错误码为：OPERATION_TOO_FREQUENT，错误信息为：Operation is too frequent, please try again later

示例源码如下，请查看 pre > code 标签中的内容

开发者配置的duration、limit、blockTime三个参数以hash类型存储在redis内，key为：unicloud:ip-freq-config:hash。

示例源码如下，请查看 pre > code 标签中的内容

IP频率控制信息的以hash类型存储在redis内，key为：unicloud:ip-info:${ip}:hash其中${ip}表示客户端的ip

示例源码如下，请查看 pre > code 标签中的内容

临时封禁信息以string类型存储在redis内，key为：unicloud:ip-blocked:${ip}:string其中${ip}表示客户端的ip

在uniCloud web控制台左侧导航开启ip防刷：uniCloud web控制台 ，IP防刷配置项修改大约需要3分钟生效。

IP访问频率控制用于限制单个IP访问云函数的频率，可实现 x 秒内请求超过 y 次，则超限制的请求会被临时封禁 z 秒。

x取值范围：60-86400（秒），y取值范围：100-99999999（次），z取值范围：60-259200（秒）。

被封禁IP访问云函数及clientDB时会收到http状态码为500的错误响应，错误码为：50050，错误信息为：防刷限流异常-触发黑名单规则，内容如下：

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (js):
```js
// 云函数
const res = await uniCloud.callFunction({
  name: 'test',
  data: {}
})
// res.result = {
//   errCode: 'ACCESS_DENIED',
//   errMsg: 'Access denied'
// }

// 对于云对象而言，上述返回结果符合响应体规范因为会转化为错误抛出
const obj = uniCloud.importObject('obj')
try {
  const res = await obj.test()
} catch (e) {
  // e.errCode = 'ACCESS_DENIED'
  // e.errMsg = 'Access denied'
}
```

Example 2 (js):
```js
// 云函数
const res = await uniCloud.callFunction({
  name: 'test',
  data: {}
})
// res.result = {
//   errCode: 'ACCESS_DENIED',
//   errMsg: 'Access denied'
// }

// 对于云对象而言，上述返回结果符合响应体规范因为会转化为错误抛出
const obj = uniCloud.importObject('obj')
try {
  const res = await obj.test()
} catch (e) {
  // e.errCode = 'ACCESS_DENIED'
  // e.errMsg = 'Access denied'
}
```

Example 3 (js):
```js
// 云函数
const res = await uniCloud.callFunction({
  name: 'test',
  data: {}
})
// res.result = {
//   errCode: 'OPERATION_TOO_FREQUENT',
//   errMsg: 'Operation is too frequent, please try again later'
// }

// 对于云对象而言，上述返回结果符合响应体规范因为会转化为错误抛出
const obj = uniCloud.importObject('obj')
try {
  const res = await obj.test()
} catch (e) {
  // e.errCode = 'OPERATION_TOO_FREQUENT'
  // e.errMsg = 'Operation is too frequent, please try again later'
}
```

Example 4 (js):
```js
// 云函数
const res = await uniCloud.callFunction({
  name: 'test',
  data: {}
})
// res.result = {
//   errCode: 'OPERATION_TOO_FREQUENT',
//   errMsg: 'Operation is too frequent, please try again later'
// }

// 对于云对象而言，上述返回结果符合响应体规范因为会转化为错误抛出
const obj = uniCloud.importObject('obj')
try {
  const res = await obj.test()
} catch (e) {
  // e.errCode = 'OPERATION_TOO_FREQUENT'
  // e.errMsg = 'Operation is too frequent, please try again later'
}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/unipay.html

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/publish.html

**Contents:**
- # uniCloud发行
- # 云资源发行
  - # 小程序中使用uniCloud
  - # 已经加了白名单，但小程序体验版和正式版还是无法请求云函数
  - # Web端使用uniCloud
- # 客户端资源发行
  - # 前端网页托管
  - # App升级中心
  - # 应用统一发布页
- # cli发行

本地开发调试后，务必上传到uniCloud服务空间才能在现网生效。

各种云函数、DB Schema，都需要上传发行。

各家小程序平台，均要求在小程序管理后台配置小程序应用的联网服务器域名，否则无法联网。

使用uniCloud后，开发者将不再需要自己购买、备案域名，直接将uniCloud的域名填写在小程序管理后台即可。（如需使用前端网页托管仍需进行域名备案）

根据下表，在小程序管理后台设置request合法域名、uploadFile合法域名（如没有上传文件业务，可不设置）。下表的域名均为阿里云或腾讯云自有域名，并非DCloud所属域名。

小程序开发工具的真机预览功能，必须添加上述域名白名单，否则无法调用云函数。模拟器的PC端预览、真机调试不受此影响。

如果遇到正确配置了合法域名但是依然报url not in domain list，请尝试删除手机上的小程序、清理小程序所在的客户端缓存、重启对应的小程序开发工具后重试

如果遇到invalid ip xxx, not in whitelist，请检查是否在小程序管理后台开启了域名白名单。如果没用到可以关闭，如果确认需要使用ip白名单，请参考：固定IP

HBuilderX内使用运行菜单运行到小程序时会连接本地调试服务，即使你运行之前就选择了连接云端云函数，小程序也会发送一条请求到本地调试服务检测调用云函数是本地还是云端。

即使在开发工具勾选了忽略域名校验，体验版与正式版不会忽略域名校验。如果要发布体验版或正式版，请务必在HBuilderX内使用发行菜单。uni-app项目发行与运行输出的目录不同，请注意不要选错了

请务必在HBuilderX内使用【发行】菜单打包小程序，【运行】菜单打包的代码只能用于本地调试，【发行】菜单打包的代码才能发布体验版和正式版。

如果域名白名单提示 127.0.0.1 这个ip没有加入白名单，那代表你点的就是【运行】菜单发布的体验版，请务必点【发行】发布小程序。uni-app项目发行与运行输出的目录不同，请注意不要选错了

云函数的域名是bspapp.com或tencentcloudapi.com。但开发者的web前端肯定是部署在其他域名下（含unicloud的前端网页托管）。那么Web前端js访问云函数就涉及跨域问题，导致前端js无法连接云函数服务器。

此时需要在uniCloud后台操作，为云函数绑定安全域名。哪个域名下的前端网页的js想访问云函数，就配置哪个域名。如使用unicloud前端网页托管，不管是自带测试域名还是开发者的域名，只要想访问云函数，都得把域名配在这里。

注意跨域配置需要带上端口信息。例如：前端页面运行于：www.xxx.com:5001，跨域配置内配置：www.xxx.com不会对此页面生效，需要配置为：www.xxx.com:5001，端口部分也支持通配符

如果是运行时期想突破跨域限制，还有如下方案：

运行到Web端时，使用HBuilderX内置浏览器，可以忽略跨域问题。

如果运行时，想使用外部浏览器运行，方案如下：

2021年9月16日之前阿里云跨域配置不对云存储及前端网页托管生效，表现为云存储中图片绘制到canvas会污染画布 ，前端网页托管的网页不可在iframe中使用。

2021年9月16日之后阿里云跨域配置可以对前端网页托管生效，仅对前端网页托管的自定义域名生效，不对默认域名生效，如何绑定自定义域名请参考：前端网页托管绑定自定义域名，设置之后可能需要几分钟才会生效。如果你在之前已经设置了跨域域名和前端网页托管的自定义域名，需要重新设置一次跨域域名才能生效。

2022年12月2日阿里云正式版跨域配置支持使用通配符，限制配置9个跨域域名。正式版默认允许localhost跨域

2023年2月3日阿里云正式版跨域配置对云存储生效，如果此前已配置跨域配置下次进行修改时会同步设置到云存储。

uniCloud支持前端静态网页托管，在HBuilderX中点发行菜单，生成Web，将生成的前端文件部署在uniCloud的前端网页托管内即可详情参考。

需要注意的是你仍需在uniCloud web控制台 配置绑定安全域名（见上一章节），这样前端网页的js才能访问云函数。

uniCloud通过云端一体的升级检测、管理端版本维护。详见

规模化的开发时，经常需要通过命令行发行，做持续集成。

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/software/price.html

**Contents:**
- # 商业授权
- # 规格和价格

uni云开发软件版可以免费试用一段时间（15天），但它不是免费软件。企业开发者需付费采购uni云开发软件版的商业授权。

如需详细了解uni云开发软件版功能及价格，点击进入 专属IM客户群咨询

uni云开发软件版分为云代理版、标准版、企业版3个规格，具体如下：

而企业版在由DCloud商务人员核准开发者资质后，签署不使用盗版的承诺条款协议，可纯内网使用，不再连接DCloud服务器。

集群是从业务范畴划分的不同系统，比如：外卖系统集群、OA系统集群、论坛系统集群等，是一个虚拟的业务组织概念。它有点类似于serverless版的服务空间。

同一个集群下可以有1台或多台服务器，多个服务器部署的业务是一样的，共同承载同一个业务。它有点类似于serverless版的一个个容器。

同一个集群下可以被1个或多个客户端应用访问，比如外卖系统，有面向消费者的客户端应用、面向外卖员的客户端应用、面向管理员的客户端应用，都属于一个外卖系统。

相同的业务，为不同角色设计的客户端应用，属于同一个集群。

不同的业务，无论终端用户是否相同，都不属于同一个集群。比如一个企业有外卖系统，也有内部OA系统，这2个系统不属于一个集群。

服务器即实体服务器或虚拟机。uni云开发软件版安装在每台具体的服务器上。每台服务器均需购买商业授权。但并不限制服务器的CPU数量。

应用即DCloud产品体系下App概念，每个应用都有AppID，格式如：__UNI__XXX。 比如论坛系统：

超过赠送的应用授权后，每新增一个应用也需要购买商业授权。

uni云开发软件版的商业授权，分为服务器授权和应用授权，安装uni云开发软件版的每台服务器均需购买商业授权，每个上线的应用也需要购买应用授权。

uni云开发软件版从获取商业授权起，提供1年的保修服务。

1年后，您仍然可以正常使用。但无法使用商业授权对应的服务。包括：

过保后，开发者可以支付维保费来获取上述权益。uni云开发软件版每年的付费保修价格为上年度授权总价格的15%。

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/hosting.html

**Contents:**
- # 简介
- # 案例
- # 开通
- # 使用
- # 基础配置
  - # 配置域名
    - # 域名备案
  - # 路由规则
  - # 缓存配置
  - # 刷新缓存

DCloud为开发者提供了uni发布平台，包括网站发布、App发布和统一门户页面。

前端网页托管基于uniCloud的能力，为开发者的html网页提供更快速、更安全、更省心、更便宜的网站发布。

首先开发者需要开通uniCloud，登录https://unicloud.dcloud.net.cn/ 。

最后在上述网页左侧导航点击前端网页托管，即可开始使用。

前端网页托管和云函数没有绑定关系，可以和云函数部署在一个服务空间，也可以是不同的空间，甚至是不同云服务商的空间。

开通后，需要把开发者的前端网页，上传到uniCloud的前端网页托管中。

方式1. 通过uniCloud控制台 ，在web界面上传。

上传时，可以按文件上传，也可以按文件夹上传。

如果是按文件夹上传，可以选择上传后的目录是否包含上传文件夹的根目录。

方式2. 通过HBuilderX工具上传。

HBuilderX 2.8+起，支持在HBuilderX中直接上传前端网页到uniCloud阿里云版；3.5.1起，支持uniCloud腾讯云版。

HBuilderX 2.8.9+，支持前端网页托管管理器管理uniCloud阿里云版，3.5.1起，支持uniCloud腾讯云版。

在菜单视图中，或者在左下角状态栏中，点击前端网页托管，可在左侧打开前端网页托管管理器。如下图

在前端网页托管管理器中，可以看到当前用户的服务空间列表，置灰表示该服务空间还没有开通前端网页托管，点击后可根据提示开通。（如上图中置灰的ali1服务空间）。

点击可用的服务空间，在右侧可以看到远端的资源管理器，把本地文件拖进入，即可上传文件。

本章节介绍前端网页托管提供的各种配置项目说明。其中配置域名、网站首页、404页面，是阿里云和腾讯云均支持的，其他配置仅腾讯云支持。

前端网页托管，自带一个测试域名，仅用于产品体验及测试可快速体验前端网页部署的完整流程，该域名有如下限制：

业务如要上线商用，请配置自己的正式域名，配置自己的正式域名后，将不受上述测试域名的限制。（尤其注意阿里云测试域名是公共的，任意一个服务空间如果有上传恶意文件被投诉，会导致测试域名被微信内置浏览器整体禁封）

1、登录uniCloud控制台 。 2、进入前端网页托管页面，选择【基础设置】，单击【添加域名】，进行域名添加，（注意：域名是需要自行购买的）如下图所示：

3、添加后，系统会自动分配一个 CNAME 域名，CNAME 域名不能直接访问，您需要在域名服务提供商处完成 CNAME 配置（将添加的域名CNAME到此域名），配置生效后，新域名即可使用。

阿里云现已支持http强制跳转https，在上述添加界面打开对应开关即可

如果你已经有备案过的域名，直接解析过来即可；如果你要新注册域名，首先自行在网上购买，然后注意域名如果想在国内正常绑定阿里云或腾讯云，需要域名备案。 这里的备案流程和传统云主机略有不同，涉及uniCloud没有固定ip的问题。

域名如果使用https，则需要证书。证书签发后，可下载到本地，然后将内容复制黏贴到uniCloud web控制台。

注意：各运营商下载证书的后缀可能不同，一般来说，.key文件对应私钥，.pem或.crt文件对应证书。这几种类型文件都是文本内容，可选择记事本打开查看内容。

务必注意，如果你是在腾讯购买并备案的域名需要保留一个到腾讯ip的解析，否则备案会被撤销，阿里云同理。具体细节可以咨询购买域名的云厂商

如需在阿里云正式版支持history模式，请将404页面配置为网站首页。注意正式版404页面不支持目录，即阿里云仅能在根目录下支持history模式

例：将404错误码重定向至index.html，需做如下配置（uni-app项目使用history模式发行到h5时可以使用此配置）：

例：当您删除了images/文件夹（即删除了具有前缀images/的所有对象）。您可以添加重定向规则，将具有前缀images/的任何对象的请求重定向至test.html页面。

例：当您将文件夹从docs/重命名为documents/后，用户在访问docs/文件夹会产生错误。所以，您可以将前缀docs/的请求重定向至documents/。

腾讯云需要填写要刷新的链接，针对填写的链接进行刷新。阿里云对默认域名和自定义域名一键刷新。支付宝云需填写要刷新的文件夹或文件路径，以/结尾。

防盗链支持域名 / IP 规则，匹配方式为前缀匹配（仅支持路径情况下，域名的前缀匹配不支持），即假设配置名单为www.abc.com，则www.abc.com/123匹配，www.abc.com.cn不匹配；假设配置名单为127.0.0.1，则127.0.0.1/123也会匹配。 防盗链支持通配符匹配，即假设名单为*.qq.com，则www.qq.com、a.qq.com均会匹配。

用户端 IP 匹配黑名单中的 IP 或 IP 段时 ，访问 CDN 节点时将直接返回403状态码。

用户端 IP 未匹配白名单中的 IP 或 IP 段时 ，访问 CDN 节点时将直接返回403状态码。

注意：腾讯云和支付宝云的默认域名不限制IP访问数量，故不需要加IP白名单

为保障默认域名不被滥用，阿里云对默认域名做出了如下限制：每天前10个IP可以直接访问，超出10个IP后需要配置IP白名单才可以访问

仅支持配置ipv4，可以配置IP或者IP网段，掩码位数取值范围24-31。最多可同时配置三个，多个之间用逗号隔开，如：123.120.5.235/24,123.123.123.123

当访问IP超限或不在白名单时，前端网页托管将拒绝访问请求，并在页面输出错误码为ClientIpNotAllowed的提示：Your clientIp xxx does not in the whitelist.

您可以通过配置自定义域名并使用自定义域名访问来规避此问题。

web浏览器有跨域限制，A域名的网站如果通过js请求另一个域名B，且另一个B域名并没有放开跨域策略，那么浏览器就会报跨域错误。

在前端网页托管里，托管前端网页的网站就是A域名。要连接的服务器接口就是B域名。

也就是业务后台也在uniCloud的云函数或云对象上。此时需要在uniCloud的web控制台 的跨域配置中，把A域名填写在Web安全域名中。

服务空间已默认支持localhost及前端网页托管默认域名跨域请求云函数，如果需要使用内网地址或者前端网页托管绑定的自定义域名访问云函数，需单独添加跨域设置。内网地址需填写带端口的完整地址，如192.168.10.11:5173。

阿里云跨域配置支持通配符*，即所有域名均可请求云函数，最多可添加9条跨域配置规则，其他云厂商不支持仅配置通配符*。腾讯云跨域配置生效较慢，需要10分钟左右。

需要在开发者自己的传统服务器上配置跨域，允许A域名跨域访问自己。

如果在更新页面后浏览器访问到的仍是旧页面，可以通过如下流程排查

uni-app项目根据路由模式不同需要做不同的配置

使用hash模式时，无需特别的配置即可正常使用

手动部署uni-app项目时需要注意将文件部署在配置的h5基础路径下。HBuilderX一键部署时会自动按照manifest.json内配置的基础路径进行部署

如果部署多个项目到一个服务空间可以使用不同的基础路径来区分，需要注意的是这多个项目中只有一个项目可以使用history模式。

以一个admin项目和一个用户端项目为例，可以将用户端项目部署在前端网页托管的根目录下，admin项目部署在/admin目录下。通过https://xxx.com/访问用户端项目，通过https://xxx.com/admin/来访问admin项目

阿里云前端网页托管在绑定自定义域名后，支持配置CDN安全策略：https://uniapp.dcloud.net.cn/uniCloud/cdn-security-policy.html

---

## # uni手机号实名核验

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-rpia/mobile-verify/intro.html

**Contents:**
- # uni手机号实名核验
- # 应用场景
- # 核验范围
- # 相关文档

不支持的手机号，请求接口时，返回值status为2或3

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/ext-mongodb/price.html

**Contents:**
- # 费用说明
  - # 包年包月套餐
    - # 通用型规格
    - # 独享型规格
- # 注意事项

以下套餐均为阿里云云数据库MongoDB副本集3节点套餐，拥有主备节点和隐藏节点，具备高可用性。

下方的价格可能会随阿里云官网价格变动而变动，同时购买时选择的存储空间越大，费用也越贵，具体请以uniCloud控制台购买扩展数据库时显示的价格为准。

不知道如何选套餐版本？欢迎进入扩展数据库技术交流群

通用型规格独享被分配的内存和存储空间，共享CPU，SSD本地盘共享I/O，云盘独享I/O，因此理论上通用型规格存在一定的资源争抢风险；独享型不存在资源争抢情况。

但是通用型规格可通过资源复用换取利用率最大化，性价比较高，享受规模红利。

省成本小技巧： 因为一台扩展数据库可以绑定多个空间（不限制数量），因此如果10个空间使用同一台扩展数据库（在数据库自身可以承载这10个空间的并发量时），则等于每个空间的成本只有总价的十分之一

独享型不存在资源争抢情况，适合想要更高稳定性和更高性能的用户选择。

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-captcha.html

**Contents:**
- # 用途说明
- # 组成部分
- # 目录结构
- # 原理时序
- # 云端一体组件介绍
  - # 验证码配置（可选）：
  - # 普通验证码组件
    - # Props:
  - # 弹出式验证码组件
    - # 使用示例：

下载地址：https://ext.dcloud.net.cn/plugin?id=4048

Gitee 仓库：https://gitee.com/dcloud/uni-captcha

主要起到人机校验或其他限制调用的作用，如：

以上即完整的流程。 如果在前端表单页面中，使用本插件封装好的云端一体组件，并配置组件的属性场景值scene，即等价于如上步骤1-3；

本插件已集成使用示例，使用HBuilderX导入示例项目体验；另外你也可以参考插件在uni-starter 中的应用。

内置调用uni-captcha-co云对象集成创建/刷新验证码，组件支持双向数据绑定。

配置路径：unicloud配置中心 ，uni-config-center->uni-captcha->config.json 示例：

示例源码如下，请查看 pre > code 标签中的内容

注意：uni-config-center不支持注释，如果直接复制配置示例代码，要将注释删除

替换字体： 路径：/uni_modules/uni-captcha/uniCloud/cloudfunctions/common/uni-captcha/fonts/font.ttf。 请保证字体格式为 .ttf 且包含 ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+- 字符

已过期的配置（版本号：0.6.0+ 已不再支持此方式 ）：

在云对象uni-captcha-co中配置，路径：/uni_modules/uni-captcha/uniCloud/cloudfunctions/uni-captcha-co/config.js->image-captcha 云对象uni-captcha-co中的配置，优先级大于在unicloud配置中心的配置

示例源码如下，请查看 pre > code 标签中的内容

组件名：uni-popup-captcha

验证码实现人机校验等作用的同时，降低了用户体验。为了提升用户体验：绝大部分情况下，验证码应当是非常态的，当接口被高频调用的情况下才需要。 另外验证码会使得我们的前端界面设计变得复杂。所以弹出式验证码组件，应需而生。

示例源码如下，请查看 pre > code 标签中的内容

用于新的验证码记录（使用云端一体组件的用户可以忽略）

示例源码如下，请查看 pre > code 标签中的内容

作废相同设备id和场景值的验证码记录，并创建新的验证码记录（使用云端一体组件的用户可以忽略）

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

已过期，uni-captcha 0.3.0起，返回值均已符合uniCloud响应体规范

**Examples:**

Example 1 (unknown):
```unknown
├─uni_modules                              			存放[uni_module](https://uniapp.dcloud.net.cn/plugin/uni_modules.html)规范的插件。
│	└─uni-captcha
│		├─uniCloud
│		│	├─cloudfunctions						云函数目录
│		│	│	├─common							公共模块目录
│		│	│	│	└─uni-captcha					uni-captcha公共模块
│		│	│	└─uni-captcha-co					集成调用uni-captcha方法的云对象
│		│	└─database
│		│	 	├─opendb-verify-codes.schema.json	验证码数据表
│		│		└─db_init.json						初始化数据库文件
│		└─components								组件目录
│			├─uni-captcha
│			│	└─uni-captcha.vue					普通验证码组件
│			└─uni-popup-captcha
│				└─uni-popup-captcha.vue				弹出式验证码组件
```

Example 2 (text):
```text
{
		"width":150,
		"height":40,
		"background":"#FFFAE8",
		"size":4,
		"noise":4,
		"color":false,
		"fontSize":40,
		"ignoreChars":"",
		"mathExpr":false,
		"mathMin":1,
		"mathMax":9,
		"mathOperator":"",
		"expiresDate":180,
		"scene":{
			"login":{
				"mathExpr":true	 	//该配置会覆盖根节点的值，表示 scene 的值为 login 时，验证码使用数学表达式
			},
			"register":{
				"expiresDate":60,	 //该配置会覆盖根节点的值，表示scene的值为 register 时，验证码过期时间为 60 秒
			}
		}
	}
```

Example 3 (unknown):
```unknown
{
		"width":150,
		"height":40,
		"background":"#FFFAE8",
		"size":4,
		"noise":4,
		"color":false,
		"fontSize":40,
		"ignoreChars":"",
		"mathExpr":false,
		"mathMin":1,
		"mathMax":9,
		"mathOperator":"",
		"expiresDate":180,
		"scene":{
			"login":{
				"mathExpr":true	 	//该配置会覆盖根节点的值，表示 scene 的值为 login 时，验证码使用数学表达式
			},
			"register":{
				"expiresDate":60,	 //该配置会覆盖根节点的值，表示scene的值为 register 时，验证码过期时间为 60 秒
			}
		}
	}
```

Example 4 (html):
```html
<template>
	<uni-captcha scene="场景值" v-model="验证码的值"></uni-captcha>
</template>
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/db-performance.html

**Contents:**
- # 设置合适的索引
- # 将JQL查询结果缓存到redis中
- # 大数据量时查询语句写法注意
  - # 带条件的count
  - # 使用skip方法传入较大的值
  - # 抽样方法sample
- # clientDB联表查询超时
- # 慢查询日志
  - # 阿里云
  - # 支付宝云

慢查询，指云数据库查询较慢，不能及时返回结果。这样的查询会收录在 uniCloud web控制台的慢查询日志栏目中。但收录不是实时的，有一定延时。

开发者应经常查阅自己的慢查询，修复问题，保证业务系统的健康稳定。

在数据库语句执行超过一定时间（腾讯云、阿里云均为5秒）仍不能返回结果后，数据库请求会报超时错误。

如果您的数据量非常大，在设置合适的索引之后仍然会查询超时，您要考虑以下优化方案。

尽量避免使用skip，至少不应该skip比较大的值，因为skip操作Mongo服务端依然会扫描被skip的数据，带skip操作的耗时和skip的数量线性相关。您可以考虑使用排序和范围查询功能来替代直接使用skip。

对于非常大的数据可以分段来查询，即通过一定的条件将一次查询拆分为多次查询操作。

如果满足条件的数据特别多，where+count会特别慢，很有可能超时。我们建议不要在大数据量的集合内这样使用count方法。

您应该避免使用where+skip+limit的查询方式来遍历整个集合，因为这种方式随着Skip数量的增长响应时间会越来越慢，还可能会造成请求超时。

下面的代码给出了一个示例。为避免示例过于复杂，先假设没有两条记录的create_date是相等，如果create_date不能唯一标识数据，可以再额外加入其他字段，比如文章作者等

按照create_date（创建时间）降序排序，每次查询时都指定查询条件小于上次查询结果中的最后一条记录的create_date，这样不需要使用skip即可实现分页效果，同时还能保证用户在上下翻页的时候不会因为出现新增数据而引起的前后两页数据重复的问题。

示例源码如下，请查看 pre > code 标签中的内容

使用上述写法后您应该使用上一页、下一页、上n页（其中n是一个比较小的数字）、下n页的翻页功能来替换随机翻页。您可以参考百度或者谷歌的搜索结果的分页功能，当结果页数非常多时，不展示共有多少页，仅支持在前10页中支持随机翻页；再往下翻页的过程中，不再支持随机翻页，仅支持向下翻一个较小的页数，这样就可以在已经查询出结果的基础上再使用where+skip（少量）+limit+orderBy的方式来快速查询到结果。

sample操作在大数据量高频触发时会响应缓慢，使用前请务必确定自己的业务场景适合使用sample方法

请参考此文档调整优化，使用getTemp进行联表查询

一般产生慢查询日志都是因为数据表未配置索引，请根据日志内容中的查询条件配置对应索引。详见数据库索引相关介绍

阿里云服务空间当每分钟新产生的慢查询日志超过200条或文档扫描数超2000万行时会触发阿里云限流：Throttling.Api: Request was denied due to api flow control. RequestId，导致服务异常。请及时对慢查询进行优化，如合理配置查询索引、优化表结构及业务代码查询条件等。

慢查询的定义：单条查询语句耗时超100毫秒。符合条件的查询会被统计进来。 一个典型的慢查询日志包含以下信息

其中查询语句是详细的查询日志内容，内容示例如下：

示例源码如下，请查看 pre > code 标签中的内容

本次查询中，keysExamined和docsExamined值很大说明可能未配置索引导致全表扫描。此时应前往控制台检查uni-id-users表是否配置invite_code该查询条件的索引，如未配置可在控制台操作添加，添加后索引生效有一定延迟（需后台执行创建，数据量越大创建越慢）。待索引生效后，该查询命中索引便会减少慢查询，达到优化的目的。

在慢查询日志到一定量级时，我们会发送邮件通知到服务空间所属账号邮箱，请及时关注并前往uniCloud web控制台 查看慢查询日志统计和详细信息，参考本文档进行优化。

慢查询日志支持查看统计及详细数据，可查询具体某个数据表的慢查询日志记录。

可查询某个特定云函数下的某个数据表或某个数据表的慢查询统计及详细数据。

如果你的数据表记录条数超过几十万，可以使用分表策略来优化。

比如很多电商系统的订单表，最近3个月的订单是一张表，超期的订单会挪到其他表。银行系统也会把几年前的交易数据归档，防止数据量太大查不动。

冗余表是另一种策略，不是分表，而是把大表中的高频数据单独摘出来成为一张表。其实 jql-cache-redis 就是一种冗余思路，把数据在redis里多存一份。

当数据量庞大，优化索引难以解决内置云数据库的慢查询问题时，可考虑使用扩展数据库 来突破性能瓶颈。

**Examples:**

Example 1 (js):
```js
const db = uniCloud.database()
const dbCmd = db.command
module.exports = async function(event,context) {
  const {
    lastCreateDate = Date.now(),
    pageSize
  } = event
  if(pageSize > 100){
    throw new Error('单页数据不可超过100条')
  }
  const res = await db.collection('book').where({
    create_date: dbCmd.lt(lastCreateDate)
  })
  .limit(pageSize)
  .get()
}
```

Example 2 (js):
```js
const db = uniCloud.database()
const dbCmd = db.command
module.exports = async function(event,context) {
  const {
    lastCreateDate = Date.now(),
    pageSize
  } = event
  if(pageSize > 100){
    throw new Error('单页数据不可超过100条')
  }
  const res = await db.collection('book').where({
    create_date: dbCmd.lt(lastCreateDate)
  })
  .limit(pageSize)
  .get()
}
```

Example 3 (text):
```text
{
    "op": "query",
    "command": { // 执行的具体命令
        "find": "uni-id-users", // find命令查询的数据表
        "filter": { // 查询条件
            "invite_code": 'invite_code_value'
        },
        "limit": 1, // 查询一条数据
        "maxTimeMS": { // 最大超时时间，毫秒
            "$numberLong": "5000"
        }
    },
    "keysExamined": 959875, // 查找过程中检查的索引键数量
    "docsExamined": 959875, // 查找过程中检查的文档数量
    "millis": 2214, // 执行耗时，毫秒
}
```

Example 4 (unknown):
```unknown
{
    "op": "query",
    "command": { // 执行的具体命令
        "find": "uni-id-users", // find命令查询的数据表
        "filter": { // 查询条件
            "invite_code": 'invite_code_value'
        },
        "limit": 1, // 查询一条数据
        "maxTimeMS": { // 最大超时时间，毫秒
            "$numberLong": "5000"
        }
    },
    "keysExamined": 959875, // 查找过程中检查的索引键数量
    "docsExamined": 959875, // 查找过程中检查的文档数量
    "millis": 2214, // 执行耗时，毫秒
}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/resource.html

**Contents:**
  - # uniCloud 案例

uniCloud案例众多，目前活跃服务空间数量数万个。云函数日调用次数过亿。

如下是使用 uniCloud 的插件市场项目或开源案例。欢迎大家提交插件或开源项目，可以以pr方式直接编辑本文档。

贝壳阅读 集成签到、抽奖、金币积分多种好玩的激励玩法，免费读书，广告变现。本书城系统可独立部署，也可作为插件集成至任何流量主APP。

Hello uniCloud ：在HBuilderX 2.6+版本，新建uni-app项目的项目模板中有 hello unicloud模板，展示了uniCloud的云函数基本用法、cdn使用方式。它对应的H5演示地址是：https://hellounicloud.m3w.cn/

uni抗疫开源项目汇总 ：这是一个项目集合汇总，里面有大量与抗疫项目的开源项目，均基于uniCloud。包括外来人员登记系统、学生健康报备系统、员工疫情筛查工具、消毒检查登记系统、物资管理系统等。这些项目具备一定通用性，可以稍加改造用于其他行业应用。

国云商城 ：优秀的电商系统，购买本系统，快速上线属于你自己的电商应用。

云上商城 ：完整的线上生活超市，根据当前定位，就近匹配仓库。

纸塘壁纸：精美壁纸小程序。微信小程序搜索“纸塘壁纸PRO”

纸塘日记：简约而优雅的日记本。iOS App 、Android App

开步运动：安徽本地体育赛事App。iOS App 、Android App

月嫂了不起：母婴护理师、育婴师的接单和学习平台。微信小程序搜索“月嫂了不起”

OYAN听书：外文书籍音频FM小程序。微信小程序搜索“OYAN听书”

优悦学课堂：高效学习考证。支持iOS、Android App及小程序多端连接uniCloud，详见

柠檬趣味测：心理性格测试。微信小程序搜索“柠檬趣味测”、QQ小程序搜索“柠檬测试”

小森林集：壁纸、皮肤小程序。微信小程序搜索“小森林集”

MOODA心情日记：随时随地记录心情。微信小程序搜索“MOODA心情日记”

柳州市人民医院流行病学调查表：调查登记小程序。微信小程序搜索“柳州市人民医院流行病学调查表 ”

安心记待办：极简风手机应用。日程管理App，每日心情记录，安心习惯养成。iOS App

用云电商 ：用云电商 usemall 电商数字化解决方案。支持二开、定制，帮助快速搭建自己的多渠道、多场景B2C电商平台。

vk商城 ：vkmall（vk商城）电商云端一体项目，完整电商项目，拥有完善的框架开发文档，易二开。

优惠券网赚平台 ：包含试玩游戏、应用赚钱，购物领券，外卖领券，短视频，激励视频等广告结合的一款变现app。

星潮壁纸 ：星潮壁纸小程序团队版、双UI、支持抖音、快手、微信多端多开

智能垃圾分类 ：智能垃圾分类，包含图片识别垃圾，垃圾分类，做题，考试排行

行云客CRM ：行云客CRM客户管理系统，助力企业销售全流程精细化、数字化管理

头像挂件小程序 ：头像挂件小程序 支持微信、抖音、QQ三端部署

活动报名小程序 ：完整的活动、报名项目模板

更多uniClouid项目和插件，见插件市场：https://ext.dcloud.net.cn/?cat1=7

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-live/price.html

**Contents:**
- # 费用说明
  - # 直播流量费用
  - # 直播回放费用

直播流量费用，按直播上行流量+直播下行流量的总和（单位GB）阶梯计费，当月按账户维度进行阶梯累进（以自然月为一个累计周期）。

如果你的直播月消耗量大于200TB，欢迎通过uni-im 联系我们，我们可以给您提供更高优的技术支持，以及定制更优惠的大客户价格。

直播流量包含上行推流的流量和下行拉流的流量，都要计费，价格相同。

uni直播的性价比很高，相比主流云厂商直播业务的按量计费，uni直播平均便宜40%以上，如下是具体报价对比：

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/unipay

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/software/deploy.html

**Contents:**
- # 服务器安装部署
  - # 系统要求
  - # 获取并安装uni云开发软件版
  - # 初始化集群空间配置
  - # 标准版软件联网激活授权
    - # 服务器授权
    - # 应用授权
  - # 企业版软件离线激活授权
    - # 服务器授权
    - # 应用授权

可以使用如下命令来检查服务器环境是否满足要求。

示例源码如下，请查看 pre > code 标签中的内容

登录uniCloud控制台，按图所示进入uni云开发软件版页面

初次使用，需先确认uni云开发软件版的服务协议。

同意并开通后，进入uni云开发软件版集群空间列表

创建一个集群空间，创建成功后，点击右侧下载按钮，阅读“下载提示”后点击继续将会生成软件版部署包。

安装包构建成功后，你可以通过浏览器手动下载安装包，也可以直接在你的服务器上，使用wget命令下载安装包。

将安装包上传到服务器并进行解压，推荐目录为~/uniCloud，后文为方便表述，我们以${uniCloud_HOME}代指uni云开发软件版的安装根目录。

示例源码如下，请查看 pre > code 标签中的内容

在集群空间详情页面，复制SpaceId后，回到你的服务器上，在uni云开发软件版根目录下使用以下命令创建配置文件：

示例源码如下，请查看 pre > code 标签中的内容

接下来，你需要在服务器上，根据自己的具体情况，通过config.json配置mongodb数据库、文件存储、redis等，config.json的完整配置及解释，参考。

uni云开发软件版启动时(./unicloud start)，会自动向DCloud进行注册，默认为试用版，试用有效期为15天。

每个账号每年(自然年)有5次试用机会，即允许在5台服务器上运行未激活的uni云开发软件版。

试用到期后，你需要尽快购买并激活授权，升级为正式版。

服务器授权购买方式： 登录uniCloud控制台 ，从顶部导航栏下拉列表中选择“uni云开发软件版”，进入集群空间列表，选择对应集群空间，可看到该集群空间下的所有已注册服务器，选择需要激活的服务器，完成授权购买。

uniCloud控制台激活操作完成后，会在24小时内自动完成你服务器上的uni云开发软件版激活，或者你也可以通过重启的方式，让uni云开发软件版立即激活。

uniCloud试用版不校验appid，一旦你完成uni云开发软件版的正式激活，则需尽快配置该服务器允许使用的appid清单，每个appid需要一个应用授权。

未授权的应用访问uniCloud正式版将会返回403错误码。

绑定应用后，需重新启动uni云开发软件版，方可生效。

在uni云开发软件版安装目录下运行 ./unicloud scan 命令，会检测服务器环境信息及注册状态，如未注册状态，会在最后生成一个硬件ID

你需要登录uniCloud控制台-集群详情页面，在服务器授权处点击添加授权，输入服务器名称（用于备注服务器）和硬件ID，添加完成后点击"下载授权"，将会生成uniCloud.LICENSE文件。

下载授权文件并上传至uni云开发软件版服务器上，上传目录为${uniCloud_HOME}/license/，重启uni云开发软件版即可完成服务器正式激活。

你需要先完成应用授权的购买，然后手动下载应用的授权文件。

将下载的应用授权文件上传uni云开发软件版服务器上，目录为${uniCloud_HOME}/license/，重启uni云开发软件版即可完成应用授权激活。

示例源码如下，请查看 pre > code 标签中的内容

然后使用 curl localhost:7001命令，若成功返回hello uniCloud，则表示安装成功。

接下来，就是开发自己的业务代码，部署上传到服务器即可。

在HBuilderX中开发业务代码，测试完毕后，构建服务端发行包，并通过ssh/sftp等方式上传到服务器中，构建包的解压目录是${uniCloud_HOME}，关于构建操作，参考。

所有命令，需在uniCloud软件安装根目录下执行

./unicloud install-deps

./unicloud create-config

./unicloud init-database

查看 uniCloud 各服务空间运行状态

uni云开发软件版的部分业务需要从你的服务器向外网发送请求，需联网的业务包括：

若你的服务器开启了防火墙，或限制公网访问，同时又使用了如上业务，则你需要将如上对应域名加入防火墙白名单。

示例源码如下，请查看 pre > code 标签中的内容

uni云开发软件版内置简单的日志服务，日志分为启动日志与运行日志。

启动日志是记录 uniCloud 启动期间的所有输出日志。

运行日志是在 uniCloud 运行期间记录框架的输出日志和云函数输出日志。

启动日志放在${uniCloud_HOME}/logs/master路径下，每次启动的日志独立保存。

运行时日志默认放在${uniCloud_HOME}/logs路径下，可以修改服务空间配置文件中的logger.customLogDir字段来自定义日志目录。

示例源码如下，请查看 pre > code 标签中的内容

运行日志是按天切割，在每日00:00按照.log.YYYY-MM-DD文件名进行切割。

软件版会不定期进行版本升级，新增一些功能或修复一些Bug。

在 uniCloud 控制台-集群空间详情页面，如果有新版本，会在页面右上方显示“发现新版本”按钮。

点击“发现新版本”按钮，会弹出提示框，提示你当最新版本的升级内容。

如需升级，点击“获取新版本”后，系统会自动为你构建最新版本的安装包，构建完成后，可直接下载最新版本的安装包进行升级安装，参考获取并安装uni云开发软件版。

前往插件市场，下载并安装uni云开发软件版插件 。

uni云开发软件版服务空间使用 dcloud 标识

在项目中的uniCloud目录右键-uni云开发软件版-创建本地调试配置文件，即可生成config.json配置文件。

示例源码如下，请查看 pre > code 标签中的内容

你需要根据自己的具体情况，配置mongodb数据库、文件存储、redis等，config.json的完整配置及解释，详见

在本地运行时如果需要连接云端云函数，需要在集群空间详情页配置云端apiEndpoint后切换云端云函数访问。

修改 apiEndpoint 后需要重新关联服务空间生效。

由于有uni_modules插件内包含uniCloud云函数等，需要进行uniCloud打包操作，将uni_modules插件内的云函数及数据库schema抽离出来。

在 uniCloud目录右键“uni云开发软件版”-“打包uniCloud资源”，将会在uniCloud服务空间目录下生成dist目录。

可以使用git/svn等版本管理工具进行管理，将代码上传至git/svn，在服务器拉取代码后将uniCloud-dcloud/dist目录同步到对应服务空间下即可。

也可以单独对dist目录打包zip并上传到服务器对应的服务空间目录下并解压。

上传代码之后需要重新启动服务空间，在uni云开发软件版根目录执行以下命令进行重启操作

示例源码如下，请查看 pre > code 标签中的内容

建议部署时采用分布式部署方案，即使用2台以上服务器部署可以保证服务的稳定性，在服务重启时也不会中断服务。

云函数内跨集群空间调用与在公有云中跨服务空间调用方式一致，详情参考

示例源码如下，请查看 pre > code 标签中的内容

uni云开发软件版需要单独配置mongodb数据库、文件存储、redis等，所有配置全部在config.json中完成。

HBuilderX端开发配置、服务器端线上配置，都通过 config.json实现，且规则保持一致。

示例源码如下，请查看 pre > code 标签中的内容

如项目中使用了存储服务，则还需额外增加存储服务的配置项。即在服务空间目录下创建file目录，并在file目录下增加permission.json配置文件。配置文件内容如下：

示例源码如下，请查看 pre > code 标签中的内容

uni云开发软件版支持SSR项目部署，参考 SSR 项目手动部署发行文档

URL化路径配置错误，参考云函数package.json中云函数配置项 。

软件版默认URL化访问路径为/http，在配置路径时需要添加前缀/http。

**Examples:**

Example 1 (text):
```text
// 查看内核发行版本号
uname -r     
// 查看系统版本号   
cat /etc/os-release | grep -E "^NAME=|^VERSION="  
// 查看 glibc 版本号
ldd --version           
// 查看 GCC 版本号
gcc --version           
// 查看CPU信息
cat /proc/cpuinfo| grep "processor"     
// 查看内存信息
free -h
// 查看磁盘信息   
df -h
```

Example 2 (unknown):
```unknown
// 查看内核发行版本号
uname -r     
// 查看系统版本号   
cat /etc/os-release | grep -E "^NAME=|^VERSION="  
// 查看 glibc 版本号
ldd --version           
// 查看 GCC 版本号
gcc --version           
// 查看CPU信息
cat /proc/cpuinfo| grep "processor"     
// 查看内存信息
free -h
// 查看磁盘信息   
df -h
```

Example 3 (text):
```text
# 创建uniCloud安装目录，${uniCloud_HOME} 代指uni云开发软件版的安装根目录，如：mkdir ~/uniCloud
mkdir ${uniCloud_HOME}
# 解压安装包
tar -zxvf [version].tar.gz -C ${uniCloud_HOME}
```

Example 4 (unknown):
```unknown
# 创建uniCloud安装目录，${uniCloud_HOME} 代指uni云开发软件版的安装根目录，如：mkdir ~/uniCloud
mkdir ${uniCloud_HOME}
# 解压安装包
tar -zxvf [version].tar.gz -C ${uniCloud_HOME}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/release.html

**Contents:**
    - # 2025-09-19
    - # 2025-07-31
    - # 2025-07-04
    - # 2025-06-18
    - # 2025-06-12
    - # 2025-04-03
    - # 2025-02-24
    - # 2025-02-08
    - # 2025-01-21
    - # 2024-12-18

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/init.html

---

## # uni-cloud-router

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-cloud-router.html

**Contents:**
- # uni-cloud-router
- # 云函数端
  - # 安装
- # 介绍
  - # 目录结构
  - # 快速开始
- # 深入学习
  - # 控制器（Controller）
    - # 如何编写 Controller
    - # 获取请求参数

基于 koa 风格的 uniCloud 云函数路由库，同时支持 uniCloud 客户端及 URL 化访问

源码仓库：https://gitee.com/dcloud/uni-cloud-router

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

为了快速上手，提供了一个简单的 demo 示例，以创建是一个 hello-uni-cloud-router 云函数为例，演示如何通过 uni-cloud-router 组织代码：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

3.在 controller 文件夹下创建一个 hello.js

示例源码如下，请查看 pre > code 标签中的内容

4.在 service 文件夹下创建一个 hello.js

示例源码如下，请查看 pre > code 标签中的内容

到这里，已创建好了是一个 hello-uni-cloud-router 云函数（注意：需上传云函数后，前端才能访问)。

在页面中通过callFunction访问 hello（controller）下 sayHello：

示例源码如下，请查看 pre > code 标签中的内容

以上代码仅作为示例，建议点击右侧【使用 HBuilderX 导入示例项目】尝试。

负责解析用户的输入，处理后返回相应的结果。

推荐 Controller 层主要对用户的请求参数进行处理（校验、转换），然后调用对应的 service 方法处理业务，得到业务结果后封装并返回：

所有的 Controller 文件都必须放在 controller 目录下，可以支持多级目录，访问的时候可以通过目录名级联访问。

示例源码如下，请查看 pre > code 标签中的内容

定义的 Controller 类，会在每一个请求访问时实例化一个全新的对象，会有下面几个属性挂在 this 上。

通过在 Controller 上绑定的 Context 实例的 data 属性，获取请求发送过来的参数

示例源码如下，请查看 pre > code 标签中的内容

通过 Service 层进行业务逻辑的封装，不仅能提高代码的复用性，同时可以让业务逻辑更好测试。

Controller 中可以调用任何一个 Service 上的任何方法，同时 Service 是懒加载的，只有当访问到它的时候才会去实例化它。

示例源码如下，请查看 pre > code 标签中的内容

Service 的具体写法，请查看 Service 章节。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

在某些场景下，cookie依然占有重要地位，例如在云函数URL化的情况下，获取客户端的状态

在云函数中使用cookie需要依赖cookie库npm页面地址 ，可以通过npm install cookie 安装

示例源码如下，请查看 pre > code 标签中的内容

业务逻辑封装的一个抽象层，有以下几个好处：

所有的 Service 文件都必须放在 service 目录下，可以支持多级目录，访问的时候可以通过目录名级联访问。

示例源码如下，请查看 pre > code 标签中的内容

定义的 Service 类是懒加载的，只有当访问到它的时候才会去实例化它，会有下面几个属性挂在 this 上。

在 Controller 中调用 Service

在路由请求前，后添加处理逻辑，实现一些特定功能，如：用户登录，权限校验等

与 koa 保持一致，参考：koa 中间件

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

match 设置只有符合某些规则的请求才会经过这个中间件。

ignore 设置符合某些规则的请求不经过这个中间件。

Context 是一个请求级别的对象，在每一次收到用户请求时，会实例化一个 Context 对象，这个对象封装了这次用户请求的信息，并提供了许多便捷的方法来获取请求参数或者设置响应信息。框架会将所有的 Service 挂载到 Context 实例上

最常见的 Context 实例获取方式是在 Middleware, Controller 以及 Service 中。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (bash):
```bash
npm install --save uni-cloud-router
```

Example 2 (bash):
```bash
npm install --save uni-cloud-router
```

Example 3 (bash):
```bash
├── package.json
├── index.js // 云函数入口文件
├── config.js // 用于配置 router 应用根目录、中间件等
├── controller // 用于解析用户的输入，处理后返回相应的结果
|   ├── user.js
├── service (可选) //用于编写业务逻辑层，建议使用
|   ├── user.js
```

Example 4 (bash):
```bash
├── package.json
├── index.js // 云函数入口文件
├── config.js // 用于配置 router 应用根目录、中间件等
├── controller // 用于解析用户的输入，处理后返回相应的结果
|   ├── user.js
├── service (可选) //用于编写业务逻辑层，建议使用
|   ├── user.js
```

---

## # 定时触发

**URL:** https://doc.dcloud.net.cn/uniCloud/trigger.html

**Contents:**
- # 定时触发
  - # 字段规则
  - # Cron 表达式
  - # 通配符
  - # 辅助工具
  - # 示例
  - # 云函数、云对象入参说明
  - # 云对象使用定时触发

如果云函数需要定时/定期执行，即定时触发，您可以使用云函数定时触发器。已配置定时触发器的云函数，会在相应时间点被自动触发，函数的返回结果不会返回给调用方。

使用定时触发可以执行一些跑批任务，支付宝小程序定时触发最大超时时间为3小时，阿里云可以在使用定时触发时将云函数最高超时时间设置为600秒，腾讯云定时触发最大超时时间为900秒。

在uniCloud web控制台点击需要添加触发器的云函数详情，创建云函数触发器，格式如下：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

在package.json内配置定时触发时统一了云厂商的写法，请参考：云函数package.json

Cron 表达式有七个必需字段，按空格分隔。其中，每个字段都有相应的取值范围：

下面列举一些 Cron 表达式和相关含义：

使用定时触发器调用云函数时云函数会收到特定的参数。两个平台的参数如下：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

2023年7月14日起阿里云入参对齐腾讯云，保留上述triggerName和triggerTime（不再推荐使用这两个属性），增加Time、TriggerName、Type。

2023年7月14日起_timing方法可以获取定时触发参数

配置完成后会定时触发云对象内置特殊方法_timing

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (js):
```js
// 参数是触发器数组，目前仅支持一个触发器，即数组只能填写一个，不可添加多个
// 实际添加时请务必去除注释
[
  {
    // name: 触发器的名字，规则见下方说明
    "name": "myTrigger",
    // type: 触发器类型，目前仅支持 timer （即定时触发器）
    "type": "timer",
    // config: 触发器配置，在定时触发器下，config 格式为 cron 表达式，规则见下方说明
    "config": "0 0 2 1 * * *"
  }
]
```

Example 2 (js):
```js
// 参数是触发器数组，目前仅支持一个触发器，即数组只能填写一个，不可添加多个
// 实际添加时请务必去除注释
[
  {
    // name: 触发器的名字，规则见下方说明
    "name": "myTrigger",
    // type: 触发器类型，目前仅支持 timer （即定时触发器）
    "type": "timer",
    // config: 触发器配置，在定时触发器下，config 格式为 cron 表达式，规则见下方说明
    "config": "0 0 2 1 * * *"
  }
]
```

Example 3 (js):
```js
["cron:0 0 * * * *"]
```

Example 4 (js):
```js
["cron:0 0 * * * *"]
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-rpia/mobile-verify/price.html

**Contents:**
- # 费用说明
  - # 手机号二要素认证
  - # 手机号三要素认证（简版）
  - # 手机号三要素认证（详版）

手机号实名核验API的付费方式仅支持资源包形式

详版对比简版优势：在认证不一致时，返回详细的不匹配原因，方便用户排查问题。详情

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/price.html

**Contents:**
- # 概述
- # 阿里云
  - # 免费服务空间
  - # 包年包月套餐
    - # 套餐变配
    - # 包年包月套餐转按量计费
  - # 按量计费
  - # 按量计费每日资源上限设置
    - # 资源上限设置特别说明
  - # 各项资源释义说明

uniCloud的定价、套餐内容、服务SLA，是由云厂商直接公布的。DCloud公司不会加价。uniCloud已经上线近5年，DCloud一直以良心方式服务开发者，努力降低应用的开发门槛、提高应用的开发效率。

付费用户享受云厂商提供的服务协议SLA，详见

阿里云正式版需要使用HBuilderX 3.6.5+（正式版）或3.6.10+（Alpha版）或与此版本对应的uni-app cli项目才可正常使用。如果是cli创建的项目，可以参考：更新依赖到指定版本

阿里云提供1个免费空间，付费空间提供包月、按量计费两种计费方式，具体说明如下：

包年包月套餐，适于业务稳定、套餐资源使用均衡的场景。

如果你难以预估会消耗多少云资源，或者业务波峰波谷变化较大，或者套餐中某些项目不够用、某些项目又用不完，此时推荐使用按量计费。

阿里云为每个账号提供了1个免费服务空间，以方便产品开发测试及体验。具体额度请阅读下方包年包月套餐中的开发者版。

套餐中的资源超标后服务空间会停服，需要及时升配或转按量计费才能恢复。

阿里云包年包月套餐支持升配和转换按量计费，不支持降配，且按量计费空间不支持转换为包年包月套餐。

包年包月套餐支持转换按量计费，如果是付费套餐，转换后会按照剩余有效期核算退费金额并自动退费到uniCloud按量余额，以用于按量计费账单扣费。

注意： 按量计费不支持转换为包年包月，该操作不可逆，请谨慎操作。

按量计费，意味着不是每个月支付固定费用，而是根据使用量付费。

按量付费需要预存余额，每日根据前一日资源消耗生成账单，从阿里云预存余额中扣除。

如果预存余额不足，则服务空间将不可用，需要立即充值。

如您担心按量计费会造成不可控的费用上升，也可以为各项资源设置用量上限。

资源上限可在web控制台 服务空间详情进行设置，该设置实时生效。

每项资源指标的数据更新延迟时间不同，当数据更新且某项资源用量超过阈值时，则该项服务便会单独停用。

上述指标，容量是累加的，其他指标则是按日计算。

例如，设置了每日云存储下载次数不能超过1万次。如当日超过该下载次数，则在超过的6小时后停止云存储的下载功能。

该设置为阿里云实验阶段功能，资源用量更新有延迟，待资源更新后达到设置的资源用量上限时，才会执行管控。管控执行亦有延迟性，所以存在实际用量超设置上限情况，需特别说明：

因上游储备不足，目前uniCloud阿里云版仍有一些限额。DCloud会持续推动限额的解除。目前有需求的开发者需向DCloud人工联系申请提高限额。

目前单个账号可创建20个正式版服务空间，如有更多需求需发邮件到service@dcloud.io申请。此外集合数量限制也可申请提升。邮件模板见下方：申请解除限制邮件模板

示例源码如下，请查看 pre > code 标签中的内容

云存储数据处理：图片裁剪、视频截帧等功能。现阶段免费，但不排除后续收费可能。

通过扩展数据库解除限制：若数据库集合数量、索引数量等限制已无法满足您的需求，则可以使用扩展数据库，扩展数据库没有内置数据库相关的限制。扩展数据库介绍

套餐指标超限： 包月套餐各项资源用量如有指标超出上限时，该项指标服务便会停服，其他服务不受影响。比如云存储CDN流量超套餐上限，则云存储文件无法访问，其他服务正常。如需恢复，可升级套餐来获取更高套餐额度或转换为按量计费，升配或转按量计费后，资源恢复大约有10分钟左右延迟。

套餐到期停服： 包月套餐在到期当天的0点10分左右开始停服，停服后服务空间无法正常使用，资源会保留15天。15天内操作续费服务恢复正常（续费后大约有10分钟左右延迟），未续费则会被销毁且无法找回。

余额欠费停服： 按量计费空间没有到期时间，是在账户欠费时开始停服。阿里云在每天上午9点左右出前一日账单，出账后如果账户发生欠费，按量计费服务空间则会被停服无法正常使用，资源会保留15天。15天内操作余额充正服务恢复正常（续费后大约有10分钟左右延迟），15天后会销毁空间资源且无法找回。

推荐使用uniCloud监控告警服务，随时监控资源使用量、空间余额等，避免欠费停服。

使用腾讯云Nodejs12及以上版本时，务必仔细阅读此文档：keepRunningAfterReturn

腾讯云于2022年8月12日更新了计费方式。

新计费模式下，统一采用基础套餐+超限按量计费的模式，开发者可先购买带有一定配额的基础套餐，超出套餐配额部分按使用量付费。

腾讯云服务空间套餐将于2025年6月30日进行升级，升级针对部分套餐额度和能力进行了调整，详见相关公告

套餐在有效期内可随时进行升配，升配生效大约有10分钟延迟。在服务空间到期当天可操作降配，如已过期，需先续费后方可进行变配操作。

以下条目的消耗不属于套餐内资源，会从账号的腾讯云余额进行扣除。

注：当包年包月服务空间升级新套餐时，如果已开通前端网页托管，则前端网页托管会自动转为按量计费，请确保账号余额充足！

套餐到期第二天服务空间会进入隔离状态，服务空间不可用，资源会保留7天。7天内操作续费服务恢复正常（续费后大约有10分钟左右延迟），7天后会销毁空间资源且无法找回。

当服务空间通用按量余额欠费时，服务空间的云函数日志及超限按量将会自动关闭。如果服务空间套餐资源已超上限，则服务将会停服不可用。服务空间通用按量余额充正后需手动开启相关服务。

注意：部分老账号可能使用的是腾讯云按量余额，查看如何确认服务空间使用的余额类型？

推荐使用uniCloud监控告警服务，随时监控资源使用量、空间余额等，避免欠费停服。

支付宝云需要使用3.97+或与此版本对应的uni-app cli项目才可正常使用。如果是cli创建的项目，可以参考：更新依赖到指定版本

支付宝云支持基础套餐+超限按量计费及纯按量计费两种计费模式，开发者可先购买带有一定配额的基础套餐（免费版也可以），超出套餐配额部分按使用量付费，也可以直接开通按量计费空间。

开通支付宝云服务空间之前，需DCloud账号实名认证的身份信息已有对应的支付宝账号。如果DCloud账号实名认证为企业，则需要注册该企业对应的支付宝账号，点此可前往注册支付宝 。目前暂不支持民办非企业单位。

支付宝云包年包月套餐支持升降配，升配或降配套餐，不会影响原来套餐的有效时长。

升降配的差价计算规则：高规格套餐的剩余时长价格 - 低规格套餐的剩余时长价格。剩余时长计算单位为月，剩余时长不足一个月时按一个月计算。

升配举例： 将套餐A升级至套餐B，假设原套餐A已经购买了3个月，在第2个月发起升配。则需要补充第2个月和第3个月的差价（不满1个月按1个月算） 即：补充差价 = 2 *（套餐B价格-套餐A价格），支付成功后，10分钟左右生效。

降配举例： 将套餐A降级至套餐B，假设原套餐A已经购买了3个月，在第2个月发起降配。则自动退还第3个月的差价到按量余额（次月才会生效）。 即：退还差价 = 1 *（套餐B价格-套餐A价格），支付成功后，当前依然是套餐 A；需要等下个月度资源周期自动降级至套餐B。

包年包月套餐支持转换按量计费，如果是付费套餐，转换后会按照剩余有效期核算退费金额并自动退费到uniCloud支付宝云账号余额，以用于按量计费账单扣费。

按量计费空间也可以转换为包年包月套餐（灰度中，后续会逐步开放），计费模式的转换一个月最多可操作三次。

支付宝云支持套餐+超限按量计费以及纯按量计费空间两种计费模式，即套餐用量超限额后、纯按量计费空间产生用量后，都会按照按量计费规则计费。

按量付费需要预存余额，每日根据前一日资源消耗生成账单，从支付宝云按量余额或服务空间通用余额中扣除。查看如何确认服务空间使用的余额类型？

如果预存余额不足，则服务空间将不可用，需要立即充值。

资源上限可在web控制台 服务空间详情进行设置，该设置为每项资源用量基于套餐额度的百分比，该设置实时生效。

上述指标，在保证金及按量余额充足的情况下，可设置0-300%，0为无限制。

例如，设置了云存储下载次数为20%。如果下载次数超过 套餐云存储下载次数额度*0.2 后，在超过的2小时后会将服务空间停服。

为了解决域名备案问题，支付宝云服务空间在过去90天累计消费满100元可分配一个阿里云备案码，消费满200元可分配两个阿里云备案码（需购买套餐或消耗余额，仅充值余额不算）。账单T+1出账，每个空间最多可申请两个备案码。

备案码申请入口：uniCloud控制台 --> 支付宝云服务空间详情 --> 扩展服务 --> 备案码管理，符合条件的服务空间可点击“申请备案码”来申请。申请成功后，再在列表页面点击“备案码授权“按钮，授权备案码给阿里云账号。这样就可以在阿里云域名备案页面输入备案码了。

阿里云官网对接入备案的域名有要求，会定期检查域名是否接入阿里云相关服务（即域名是否解析到阿里云服务器），未接入可能会被要求整改或被取消备案。针对这种情况，可以将一个二级域名绑定到uniCloud阿里云或支付宝云服务空间然后配置cname解析。

注意：申请备案码后服务空间不支持申请销毁退费

套餐指标超限： 包月套餐各项资源用量如有指标超上限时，服务空间会被停服。超上限的资源用量如果大于1分钱则会出账并从支付宝按量余额中扣除，如余额不足则会欠费。

套餐到期停服： 包月套餐在到期后第二天开始停服，停服后服务空间无法正常使用，资源会保留7天。7天内操作续费服务恢复正常（续费后大约有10分钟左右延迟），未续费则会被销毁且无法找回。

余额欠费停服： 支付宝云在每天上午10点左右出前一日账单（T+1），出账后如果账户发生欠费，则无法操作新购、续费及变配并停服所有支付宝云服务空间，欠费后第7天释放所有按量计费服务空间。欠费充值余额正常后，大于有5分钟延迟来恢复停服空间。

服务空间停服后，云存储、数据库、前端网页托管等占用的容量如果超套餐用量仍会产生按量计费账单。如果开通了按量计费Redis，停服期间Redis实例会继续保留，同时仍会收取Redis按量费用。

注意： 如果一个支付宝关联了多个DCloud账号（最多可绑定5个）且支付宝云按量余额独立存在（无法合并至服务空间通用按量余额），当其中一个DCloud账号的支付宝按量余额欠费时，该支付宝账号关联的所有DCloud账号服务空间都会停服。

推荐使用uniCloud监控告警服务，随时监控资源使用量、空间余额等，避免欠费停服。

按量计费时，涉及按量余额和保证金的概念。包年包月套餐不涉及这2个概念。

按量余额已升级为服务空间通用余额。由于历史原因，部分老账号下可能存在多个按量余额（阿里云按量余额、腾讯云按量余额、支付宝云按量余额），可升级合并为服务空间通用余额。查看如何进行按量余额合并

按量余额指开发者使用按量计费时提前充值的金额，发生资源消耗后，费用会从余额里扣除。

因按量计费空间不是实时计费，而是隔天出账，所以可能出现某天消耗过大、余额不足以支付昨日账单的情况。此时就会发生欠费。

开发者欠费时，DCloud仍需要向云厂商缴纳欠费。所以为了避免开发者不缴纳欠费，DCloud收取了200元保证金。

当开发者不再使用按量计费服务空间时，保证金可以退还。

由于保证金可以申请退还，所以不能申请开具发票，但可申请开具收据，申请方式：发送邮件到 fapiao@dcloud.io，一般15个工作日可开具，邮件内容：

示例源码如下，请查看 pre > code 标签中的内容

退还保证金申请路径：uniCloud控制台费用中心 自助申请退还。

申请时，如果保证金订单付款时间距今已未超出第三方支付原路退还时间（微信支付365天内，支付宝90天内），则原路实时退还； 否则，在申请时需填写收款支付宝的账号及姓名，我们将在1-3个工作日左右进行审核并操作支付宝转账来退还保证金。

当保证金充值订单付款方式为对公打款时，无法在线自助申请退还，需使用uniCloud注册邮箱发送邮件到 service@dcloud.io来申请，邮件内容模板：

示例源码如下，请查看 pre > code 标签中的内容

注意：如果您注册uniCloud账号使用的是qq号@qq.com这类邮箱，发送邮件时，请勿使用qq邮箱的域名邮箱，需更换为qq号@qq.com 这种邮箱发送邮件。

uniCloud提供了多维度、多渠道的资源监控及告警服务，监控告警设置入口：https://unicloud.dcloud.net.cn/pages/product-alarm/rule-list 。

uniCloud的监控告警服务，支持的资源项包括：

当你的线上系统故障时，可以参考此文档判断责任归属：如何判断是DCloud或云厂商（支付宝云、阿里云、腾讯云）的问题

贵。没有免费版，导致入门门槛高。稳定，商用保障强，因为与微信云开发复用，质控团队投入较大。适合愿意付出更多成本来追求稳定性的企业用户。

便宜。有一个免费空间，入门门槛低。较稳定。自研的数据库oceanBase在兼容MongoDB语法方面做的不够完善。适合追求性价比，且愿意适配oceanBase写法的开发者。

便宜。有一个免费空间，入门门槛低。稳定性在3家中最低，质控团队较小。三家中唯一直接使用MongoDB的厂商，MongoDB语法兼容性最好。适合对稳定性不敏感的开发者。

提示：上表中，如果云数据库改用扩展数据库，则没有上面数据库的限制。扩展数据库介绍

_id 在原生 MongoDB 中是24位的 ObjectId 类型，注意此类型在数据库存储时非字符串，通过该字段进行正则查询是会报错的

阿里云的数据库使用的是原生的 MongoDB，_id 是24位的 ObjectId 类型

腾讯云的数据库使用的是基于腾讯云改造的 MongoDB，_id 是32位的 字符串类型

支付宝云数据库使用的是基于支付宝云自研的兼容MongoDB协议的数据库，_id是24位的字符串类型，且在支付宝云数据库中不存在ObjectId 类型

如果在阿里云保存一个长度为24位且满足 ObjectId 类型的字符串，数据库会强制转 ObjectId 类型，且会出现大写转小写的情况

如果在腾讯云保存一个长度为24位且满足 ObjectId 类型的字符串，数据库部分情况下会强制转 ObjectId 类型，且还会导致根据该字段查询表数据时无法查到数据的问题

目前可以使用云数据库的导入导出进行迁移，迁移数据库之前可以使用导出db_init.json功能将所有集合及索引导出。再使用数据导入导出功能进行迁移。导入导出请参考：数据导入导出和备份

也可以直接使用第三方封装好的插件：unicloud数据库一键搬家工具，支持阿里云与腾讯云互转。支持跨账号转。

迁移数据可以通过在腾讯云服务空间导出数据表为json文件，在阿里云服务空间导入json文件到表的方式进行迁移。

由于此前腾讯云并未完全支持ObjectId类型的数据，在阿里云迁移到腾讯云时需要注意处理一下ObjectId类型的数据，包括自动生成的_id字段以及关联到其他表的_id的字段。简单来说就是将导出的数据内的ObjectId类型的数据处理成字符串且不满足ObjectId的格式。

示例源码如下，请查看 pre > code 标签中的内容

以下为一个简单的脚本示例用于处理导出的json文件

如果将此文件存储为parse.js，使用node parse.js 输入文件相对或绝对路径 输出文件相对或绝对路径即可处理导出的json文件

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (md):
```md
邮件标题：服务空间数量限制提升申请 | 集合数量限制提升申请 | 云函数域名代理需求申请

邮件内容：

客户账号：uniCloud.dcloud.net.cn 登录账号(就是HBuilderX账号)
服务空间id：mp-xxxxxxx (注意不是服务空间名称而是id)
客户名称：当前账号认证的公司名称
负责人电话：
申请内容：申请提升 服务空间数量限制 | 集合数量限制 | 将www.xxx.com纳入云函数的域名代理中
业务场景：
业务规模：
```

Example 2 (md):
```md
邮件标题：服务空间数量限制提升申请 | 集合数量限制提升申请 | 云函数域名代理需求申请

邮件内容：

客户账号：uniCloud.dcloud.net.cn 登录账号(就是HBuilderX账号)
服务空间id：mp-xxxxxxx (注意不是服务空间名称而是id)
客户名称：当前账号认证的公司名称
负责人电话：
申请内容：申请提升 服务空间数量限制 | 集合数量限制 | 将www.xxx.com纳入云函数的域名代理中
业务场景：
业务规模：
```

Example 3 (text):
```text
邮件标题：uniCloud保证金收据申请

邮件内容：

客户账号：uniCloud.dcloud.net.cn 登录账号(就是HBuilderX账号)
客户名称：当前账号认证的公司名称/个人姓名，会显示在收据上
申请内容：申请uniCloud保证金收据
金额：200元
```

Example 4 (unknown):
```unknown
邮件标题：uniCloud保证金收据申请

邮件内容：

客户账号：uniCloud.dcloud.net.cn 登录账号(就是HBuilderX账号)
客户名称：当前账号认证的公司名称/个人姓名，会显示在收据上
申请内容：申请uniCloud保证金收据
金额：200元
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-cloud-s2s.html

**Contents:**
- # 外部服务器如何与uniCloud安全通讯
- # 使用connectCode进行安全通讯
  - # 配置
  - # 安全策略
- # 使用数据签名进行安全通讯
  - # 配置
  - # 安全策略
- # 云函数API
  - # 获取安全请求头
  - # 校验http请求是否有效

开发业务时时常遇到外部服务器需要和uniCloud云函数通讯的场景，无论是服务器请求云函数还是云函数请求服务器，接口暴露在外网就可能被非法的调用，因此请求接收方需要一个验证请求来源是否合法。

常见的验证请求来源是否合法的方式有以下两种：

uni-cloud-s2s模块就是为了统一校验、生成验证信息方法，减少重复逻辑，后续官方提供的需要服务器和云函数通讯的云函数及模块均会依赖此模块进行安全通讯。s2s同时有server-to-space和space-to-server的意思。uni-cloud-s2s插件地址：uni-cloud-s2s

上述两种安全通讯方式在uni-cloud-s2s内均有实现：

uni-cloud-s2s仅能在云函数内使用，开发者需要按照uni-cloud-s2s的规范在服务器上进行生成安全请求头、验证请求方法

本模块相关配置需在uni-config-center 内进行配置，配置文件位于uniCloud/cloudfunctions/common/uni-config-center/uni-cloud-s2s/config.json。

以下配置示例为标准的json，注释仅为进行说明，如果拷贝示例内容到项目内务必移除注释。

示例源码如下，请查看 pre > code 标签中的内容

接收方仅要求请求方在请求头的Unicloud-S2s-Authorization内携带CONNECTCODE ${connectCode}，其中connectCode为配置文件内的connectCode值。

如果请求发起方是uniCloud云函数，可以调用uni-cloud-s2s提供的getSecureHeaders方法传入数据直接获取安全请求头信息。如果请求接收方是uniCloud云函数，可以调用uni-cloud-s2s提供的verifyHttpInfo方法传入云函数收到的httpInfo信息直接获取验证结果。

示例源码如下，请查看 pre > code 标签中的内容

本模块相关配置需在uni-config-center 内进行配置，配置文件位于uniCloud/cloudfunctions/common/uni-config-center/uni-cloud-s2s/config.json。

以下配置示例为标准的json，注释仅为进行说明，如果拷贝示例内容到项目内务必移除注释。

示例源码如下，请查看 pre > code 标签中的内容

请求发起方需要在请求头内生成合法的Unicloud-S2s-Timestamp（生成签名的时间戳）和Unicloud-S2s-Signature（签名），以通过请求接收方校验

如果请求发起方是uniCloud云函数，可以调用uni-cloud-s2s提供的getSecureHeaders方法传入数据直接获取签名后的请求头信息。如果请求接收方是uniCloud云函数，可以调用uni-cloud-s2s提供的verifyHttpInfo方法传入云函数收到的httpInfo信息直接获取验证结果。

对于非云函数场景，请求发起方需要按如下规则进行签名，接收方也需要按照如下规则重新生成签名以验证签名真伪。

GET方法url为a=1&b=2对应的签名数据为

示例源码如下，请查看 pre > code 标签中的内容

POST方法body内url串为a=1&b=2对应的签名数据为

示例源码如下，请查看 pre > code 标签中的内容

POST方法body内的json串为{"num": 1, "str": "abc", "bool": true, "arr": [1,2,3]}对应的签名数据为

示例源码如下，请查看 pre > code 标签中的内容

将签名数据的key按照升序排序拼接为key1=value1&key2=value2的字符串暂记为payloadStr

配置文件内配置的signKey暂记为signKey

如果配置的hashMethod为md5、sha1或sha256，直接使用上述哈希方法对字符串timestamp+'\n'+payloadStr+'\n'+signKey生成hex格式摘要即可。各语言生成hash摘要方法请参考：createHash

如果配置的hashMethod为hmac-sha256，需要以signKey为key对字符串timestamp+'\n'+payloadStr生成hex格式摘要即可。各语言生成hmac摘要方法请参考：createHmac

至此签名生成完成，发起方将时间戳及签名分别放在请求头的Unicloud-S2s-Timestamp和Unicloud-S2s-Signature内即可发送请求。接收方直接判断生成的签名是否和请求头内一致即可，如果有需求也可以额外判断一下请求头内的时间戳是否是近期时间。

示例源码如下，请查看 pre > code 标签中的内容

传入要签名的数据，获取请求头信息。请求发送方进行请求签名时需使用此方法。

示例源码如下，请查看 pre > code 标签中的内容

getSecureHeaders根据配置的安全策略不同返回不同的安全请求头信息。实际使用时仅需将此方法返回的值放到请求头内即可

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

传入http请求数据，校验本次请求是否合法。请求接收方调用此方法进行验证。校验未通过时，verifyHttpInfo方法会抛出错误。详细错误列表见：错误码

示例源码如下，请查看 pre > code 标签中的内容

如需捕获此方法验证失败/未通过的错误需要使用try-catch

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

上述数据使用不同签名方法获取的签名串分别如下

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

云函数校验安全请求头，需要在自有服务器完成获取安全请求头逻辑

示例源码如下，请查看 pre > code 标签中的内容

云函数内获取安全请求头，需要在自有服务器完成校验逻辑。

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (js):
```js
{
  "type": "connectCode",
  "connectCode": "" // 一个较长的字符串即可，不可包含中文，请求方将请求头Unicloud-S2s-Authorization设为`CONNECTCODE + ' ' + 此值`即可通过接收方方校验
}
```

Example 2 (js):
```js
{
  "type": "connectCode",
  "connectCode": "" // 一个较长的字符串即可，不可包含中文，请求方将请求头Unicloud-S2s-Authorization设为`CONNECTCODE + ' ' + 此值`即可通过接收方方校验
}
```

Example 3 (js):
```js
{
  "Unicloud-S2s-Authorization": "CONNECTCODE s2uqpb0h958vhhom0hi1ug5bt88r29bcg"
}
```

Example 4 (js):
```js
{
  "Unicloud-S2s-Authorization": "CONNECTCODE s2uqpb0h958vhhom0hi1ug5bt88r29bcg"
}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/faq/hosting.html

**Contents:**
- # 前端网页托管相关问题
  - # 部署网站到前端网页托管报The requested file was not found on this server.
  - # 阿里云前端网页托管域名报错指引
  - # 阿里云默认域名访问时报错 ClientIpNotAllowed Your clientIp xxx does not in the whitelist.
  - # 阿里云刷新缓存报错 QuotaExceeded.Refresh: exceed the prescribed limits
  - # 腾讯云默认域名有什么限制
  - # 腾讯云绑定了自定义域名，更新ssl证书后一直部署中，导致https无法访问
  - # 如何获取备案码

部署history模式的uni-app项目时，如果未修改前端网页托管的配置，直接访问子页面时就会遇到上面的错误。如何配置请参考部署uni-app项目

错误信息：该域名已经被添加过，不能重复添加

错误信息：The root domain of your domain is reserved by another account

错误信息：DomainNotRegistration: Domain name not registered.

阿里云默认域名仅供测试使用，每分钟最多60次请求，默认每日仅允许10个公网IP访问。超出部分，需通过手动方式将来源IP加入白名单，IP白名单也会有数量限制。绑定自定义域名后可解除这些限制。文档：https://doc.dcloud.net.cn/uniCloud/hosting.html#default-domain-ip-whitelist

阿里云每个账号下的所有空间每小时刷新次数上限为10次

腾讯云限速100K/s，建议绑定自定义域名使用，防止后续默认域名的产品策略更新影响线上使用

可尝试删除域名后重新绑定，如仍有问题，通过uniCloud web控制台“紧急报障”联系客服解决。

一般情况下，需要在公有云厂商（阿里云、腾讯云等）购买带公网IP的云服务器来获取备案码，为了方便开发者获取备案码，支付宝云服务空间提供了备案码获取能力，详见

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-cloud-push/options

HBuilderX 4.31 内置的uni-push-cloud扩展库存在options参数丢失的问题，不能连接本地云函数调试，只能连接云端云函数才能正常使用；下个版本会修复此问题。

实现部分厂商特定功能，包括仅部分厂商支持、不常用或厂商临时新增的功能（不依赖 uni-push，厂商文档支持的参数可直接使用）。

示例源码如下，请查看 pre > code 标签中的内容

options参数对照个推push完整请求体 的关系如下：

以上为HBuilderX 4.31及其以上版本中的用法，旧版版本中的用法为：

示例源码如下，请查看 pre > code 标签中的内容

此用法不再维护且不再推荐使用（因为无法准确表述Android系统的华为通道，还是鸿蒙系统的华为通道；且不支持ios灵动岛推送）。

**Examples:**

Example 1 (js):
```js
const pushManager = uniCloud.getPushManager({"appId":"__UNI__DEMO123"})
return await pushManager.sendMessage({
  title:"消息标题",
  content:"消息内容",
  // ...其他参数略，可参考：https://doc.dcloud.net.cn/uniCloud/uni-cloud-push/api.html#%E5%85%A5%E5%8F%82%E8%AF%B4%E6%98%8E
  options: {
    android:{
      "XM": {
        // 实现铃声
        "/extra.sound_uri": "小米后台申请的自定义 sound_url 地址",
        "/extra.channel_id": "小米后台申请的通知类别id",
        // 对app版本号进行筛选
        "/extra.app_version": "v3.3.0"
      },
      "HW":{
        //实现铃声
        "/message/android/notification/default_sound": false,
        "/message/android/notification/channel_id": "RingRing4",
        "/message/android/notification/sound": "/raw/ring001",
        // 设置富文本内容
        "/message/android/notification/image": "公网可以访问的https图标链接",
        "/message/android/notification/style": 1,
        "/message/android/notification/big_title": "big_title",
        "/message/android/notification/big_body": "big_body"
      }
    },
    harmony:{
      "HW":{
        "/pushOptions/testMessage": true
      }
    },
    ios: {
      laId:"灵动岛id",
      // 略，详情 https://docs.getui.com/getui/server/rest_v2/common_args/#ios-
    }
  }
})
```

Example 2 (js):
```js
const pushManager = uniCloud.getPushManager({"appId":"__UNI__DEMO123"})
return await pushManager.sendMessage({
  title:"消息标题",
  content:"消息内容",
  // ...其他参数略，可参考：https://doc.dcloud.net.cn/uniCloud/uni-cloud-push/api.html#%E5%85%A5%E5%8F%82%E8%AF%B4%E6%98%8E
  options: {
    android:{
      "XM": {
        // 实现铃声
        "/extra.sound_uri": "小米后台申请的自定义 sound_url 地址",
        "/extra.channel_id": "小米后台申请的通知类别id",
        // 对app版本号进行筛选
        "/extra.app_version": "v3.3.0"
      },
      "HW":{
        //实现铃声
        "/message/android/notification/default_sound": false,
        "/message/android/notification/channel_id": "RingRing4",
        "/message/android/notification/sound": "/raw/ring001",
        // 设置富文本内容
        "/message/android/notification/image": "公网可以访问的https图标链接",
        "/message/android/notification/style": 1,
        "/message/android/notification/big_title": "big_title",
        "/message/android/notification/big_body": "big_body"
      }
    },
    harmony:{
      "HW":{
        "/pushOptions/testMessage": true
      }
    },
    ios: {
      laId:"灵动岛id",
      // 略，详情 https://docs.getui.com/getui/server/rest_v2/common_args/#ios-
    }
  }
})
```

Example 3 (js):
```js
const pushManager = uniCloud.getPushManager({"appId":"__UNI__TEST123"})
return await pushManager.sendMessage({
  title:"消息标题",
  content:"消息内容",
  // ...其他参数略，可参考：https://doc.dcloud.net.cn/uniCloud/uni-cloud-push/api.html#%E5%85%A5%E5%8F%82%E8%AF%B4%E6%98%8E
  options: {
    "XM": {
      "/extra.app_version": "v3.3.0"
    },
    "HW":{},
    "VV":{},
    "OP":{},
    "IOS":{}
  }
})
```

Example 4 (js):
```js
const pushManager = uniCloud.getPushManager({"appId":"__UNI__TEST123"})
return await pushManager.sendMessage({
  title:"消息标题",
  content:"消息内容",
  // ...其他参数略，可参考：https://doc.dcloud.net.cn/uniCloud/uni-cloud-push/api.html#%E5%85%A5%E5%8F%82%E8%AF%B4%E6%98%8E
  options: {
    "XM": {
      "/extra.app_version": "v3.3.0"
    },
    "HW":{},
    "VV":{},
    "OP":{},
    "IOS":{}
  }
})
```

---

## # 计费模式

**URL:** https://doc.dcloud.net.cn/uniCloud/frv/price.html

**Contents:**
- # 计费模式
- # 流量包
- # 按量计费
  - # 计费规则
  - # 优惠福利
  - # 结算方式
  - # 费用计算示例
- # 配套uniCloud成本

uni实人认证服务提供多种规格的流量包套餐。流量包规格越大，单价越低。

注意：资源包购买成功后立即生效，过期销毁资源，不支持延期和退款，建议根据业务情况，选择合适的资源包。

另外，如果您的App调用uni实人认证，承诺半年内消耗10万次，欢迎点此 沟通特价折扣。

uni实人认证的按量计费，采用 阶梯累进 的方式进行计费，即按照调用次数划分费率区间，根据不同区间费率分别计算价格，相加之和为最终收费总额。具体计费规则详见下。

调用次数说明：协议期限内成功调用实人认证服务的总次数。协议期限指从开通实人认证服务之日起延后一年，每年重新执行阶梯计费。例如：用户在 2023年01月29日 开通的实人认证，那么在 2023年01月29日 到 2024年01月28日 期间产生的调用次数会持续累加，2024年01月29日 后将会重新计算，以此类推。

对比其它主流厂商的同类产品，uni实人认证的按量计费，同样有明显的价格优势：

开发者完成充值后进行调用，实人认证的充值余额与uniCloud其他产品的余额不互通。

因认证结果反馈有时差，会先冻结余额再解冻清算。即：

在协议期限内，开发者将用户的身份信息发给实人认证服务，无论发送多少次，收费都按实际成功调用次数（不是成功匹配）扣取。

实人认证需要依赖uniCloud云服务。如果开发者的业务不在uniCloud上，需中转到开发者自己的业务服务器上，会产生额外的uniCloud云函数费用。但这个成本可以忽略不计，因为每次云函数的调用非常便宜。

举例，使用uniCloud阿里云版，每次实人认证需要调用2次云函数，大约需要消耗uniCloud费用0.0000278元，可以忽略不计。

如果您使用的实人认证档位是0.85元/次，那么加上云函数的费用，就是0.8500278元/次。

如果您需要了解详细的云函数费用计算过程，如下：

实人认证业务涉及费用的部分主要是云函数/云对象的使用量、调用次数、和出网流量。 接下来，我们对不同资源，分别进行费用评估。

我们按照uniCloud官网列出的按量计费 规则，可以简单得出如下公式：

云函数/云对象费用 = 资源使用量 * 0.000110592 + 调用次数 * 0.0133 / 10000 + 出网流量 * 0.8

按照如上公式，其实人认证业务云函数每天的费用为：

示例源码如下，请查看 pre > code 标签中的内容

结论：如果你的实人认证业务平均每天进行认证次数为10000次，使用阿里云正式版云服务空间后，对应云函数每天大概消耗0.278元，对比之前的实人认证单次费用，平均每次调用多花0.0000278元，可忽略不计。

**Examples:**

Example 1 (text):
```text
云函数费用（天） = (资源使用量 * 0.000110592  + 云函数调用次数 * 0.0133 / 10000 + 出网流量 * 0.8) * 2
			  = (云函数内存（单位为G） * 云函数平均单次执行时长（单位为秒） * 调用次数 + 调用次数 * 0.0133 / 10000 + 出网流量 * 0.8) * 2
			  = (0.5G * 0.2S * 10000 * 0.000110592 + 10000 * 0.0133/10000 + 10000 * 2 * 0.8 / (1024 * 1024) ) * 2
			  = (0.110592 + 0.0133 + 0.0152587890625) * 2
			  = 0.1391507890625 * 2（元）
			  ≈ 0.278（元）
```

Example 2 (unknown):
```unknown
云函数费用（天） = (资源使用量 * 0.000110592  + 云函数调用次数 * 0.0133 / 10000 + 出网流量 * 0.8) * 2
			  = (云函数内存（单位为G） * 云函数平均单次执行时长（单位为秒） * 调用次数 + 调用次数 * 0.0133 / 10000 + 出网流量 * 0.8) * 2
			  = (0.5G * 0.2S * 10000 * 0.000110592 + 10000 * 0.0133/10000 + 10000 * 2 * 0.8 / (1024 * 1024) ) * 2
			  = (0.110592 + 0.0133 + 0.0152587890625) * 2
			  = 0.1391507890625 * 2（元）
			  ≈ 0.278（元）
```

---
