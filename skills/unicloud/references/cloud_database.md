# Unicloud - Cloud Database

**Pages:** 11

---

## # 简介

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-im.html

**Contents:**
- # 简介
- # 案例
- # 快速部署体验
- # 前提条件
- # 体验示例项目
- # 部署到自己的项目
  - # 常见问题：
- # 限制普通用户向其他用户发起会话
- # 开发文档
- # 目录结构

uni-im 已开放需求征集和投票 点此前往

uni-im 是一款集云端一体、全平台支持、免费且开源的即时通讯系统

插件下载地址：https://ext.dcloud.net.cn/plugin?name=uni-im

应用名称：DCloud。此 App 的内置聊天模块即是基于 uni-im 开发的。

web端网址（支持PC宽屏和移动端）：https://im.dcloud.net.cn/index.html#/

下载地址为：https://im.dcloud.net.cn/uni-portal.html

uni-im相关功能建议或问题，可以加入由uni-im（本插件）搭建的交流群点此加入

注意：实际情况可能与视频存在差异，部分服务空间可能不会自动创建数据表。此时，需打开项目根目录下的：uniCloud/database 目录，右键上传所有DB Schema（含扩展库）

创建运行uni-im服务端代码的云服务环境

注意：这里和你自己项目服务端代码是什么语言开发的，以及运行在什么服务器环境无关。uni-im运行在专有的运行环境uniCloud（一种serverless 服务器 ）下。 你的项目服务端和uni-im的服务端之间分别“独立部署”，二者通过发送 http 请求并借助事件进行通讯。 当然，如果你的项目服务端也是基于uniCloud开发的，就可以部署在同一个服务空间内；通过云函数互调通讯。

公有云 开通地址：https://unicloud.dcloud.net.cn/ 服务商推荐选择“支付宝云”，性能更好。

私有云 普通中小企业项目使用公有云即可，但如果的项目存在特殊需求，例如：政务类、对信息保密性要求较高、用户都在海外的项目，这种情况下则需要进行私有化部署，详情可点击此处 。

下载示例项目 打开uni-im插件下载地址：https://ext.dcloud.net.cn/plugin?name=uni-im 点击使用HBuilderX导入示例项目

绑定项目的服务空间 在项目根目录uniCloud右键选择“关联云服务空间或项目”（注意：选择关联的服务空间，需在项目的 uni-push2.0的web控制台 被关联）

创建相关数据表 打开项目根目录：uniCloud/database 目录，右键上传所有DB Schema（含扩展库）

运行项目 在菜单运行->运行到浏览器 选择要运行的浏览器 这里需要运行到两个不同的浏览器（避免同一浏览器打开多个uni-im页面，引起socket占线)，注册账号并登录2个账号，体验对话效果

向指定用户发起会话 通过访问路径：/uni_modules/uni-im/pages/chat/chat?user_id= + 指定用户的id即可。 如果你不知道用户的id，可通过在浏览器控制台执行uni.imObservableData.currentUser._id可获取当前登录的账号id

注意：以上为连接本地云函数体验，如果要发行为正式项目，需要把uniCloud内的文件部署到云端。操作方式为：对项目根目录uniCloud点右键选择“云服务空间初始化向导”界面按提示部署项目

如果你的项目客户端，不是基于Vue3版本的uni-app + uniCloud + uni-id-pages 或对im的交互性能要求不高，或希望便捷快速地给你的项目增加个客服功能。建议直接使用uni-im-web-load部署（即：将uni-im打包发行为web页面，通过web-view的方式集成至项目）。

示例源码如下，请查看 pre > code 标签中的内容

微信小程序端注意: uni-im 的“扩展插件功能“基于“动态组件”实现；而微信小程序并不支持“动态组件”，需要引入vite插件rollup-plugin-uniapp-cementing.js 实现“动态组件静态化”。

示例: 在项目根目录创建：vite.config.js，内容如下：

示例源码如下，请查看 pre > code 标签中的内容

配置Schema扩展Js的公共模块或扩展库 先复制示例项目的/uni_modules/uni-id-pages/uniCloud/database/uni-id-users.schema.json文件覆盖到自己项目，解决表操作权限问题。 由于uni-im的数据库的触发器依赖了uni-im-utils，需要在目录uniCloud/database右键 -> 选择“配置Schema扩展Js的公共模块或扩展库” -> 在选择项目的公共模块中找到uni-im-utils并勾选 -> 点击确定，完成配置；然后在目录uniCloud/database右键 -> 上传Schema扩展Js的配置。

部署到uniCloud 在项目根目录uniCloud点右键，选择“云服务空间初始化向导” 按提示部署项目（注意：选择绑定的服务空间，须在uni-push2.0的web控制台 关联）

登录uni-im 基于uni-id-pages 实现用户体系的项目， 集成 uni-im 不需要考虑账号打通问题，用户登录项目后，不需要额外登录 uni-im。 其他项目，需要通过 uni-im 的客户端 sdk 的login方法，实现登录。

为什么不能实时接收到推送的消息，需要刷新或者关闭重新打开才能收到？ 答： uni-im通过uni-push实现消息实时送达，请检查是否已开通并正确配置，且在配置正常后重新登录

怎么样快速上手 答：先下载示例项目，部署并正确配置push后，体验没问题了再部署到自己的项目。

非unicloud项目提前导入用户数据 答：通过uni-im的httpapi调用login方法，实现用户数据导入。

客服场景下，我们希望管理员客服可以向任意用户发起会话。而普通用户的会话对象只能是客服。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

uni-im-co 云函数（云对象）支持：在uni-app客户端及外部服务器调用。

示例源码如下，请查看 pre > code 标签中的内容

在实际应用中，常有外部服务器模拟用户执行向其他用户发消息、撤回消息、拉群等操作。 例如：创建一个名为“系统通知”的用户，通过接口向其他用户发送系统通知。

获取http请求的网络地址 在项目根目录的uniCloud目录右键，选择“打开uniCloud web控制台” -> 云函数/云对象 -> 云函数/云对象列表 -> 找到“云对象uni-im-co” -> 点击右侧的“详情”-> 在页面最下方可以看到“云函数URL化”点击“复制路径“。

实现安全通讯 为防止uni-im-co的url化链接，遭受非法HTTP请求，其默认设置为禁止访问。若要启用访问功能，需配置安全通讯密钥，以此建立可信的访问通道。

示例源码如下，请查看 pre > code 标签中的内容

此安全通讯基于uni-cloud-s2s实现，有：connectCode 和 数据签名2种安全通讯验证方式，这里以connectCode为例。如您希望通过数据签名验证详情参考

示例源码如下，请查看 pre > code 标签中的内容

完整的body 是一个长度为 2 的数组，且每一项都是对象：

示例源码如下，请查看 pre > code 标签中的内容

补充示例（为了方便进一步理解，以在uniCloud中请求外部接口为例）：

示例源码如下，请查看 pre > code 标签中的内容

已废弃。uni-im-co已支持通过http访问云对象内的任意方法，无需额外请求httpApi方法。详情查看在外部服务器调用uni-im-co

示例源码如下，请查看 pre > code 标签中的内容

注意：这是一个递归云对象，500个设备为一组批量向用户推送消息（该方法仅允许云对象或者触发器调用）

路径：/uni_modules/uni-config-center/uniCloud/cloudfunctions/common/uni-config-center/uni-im/config.json

入口文件路径:@/uni_modules/uni-im/sdk/index.js

其中conversation,msg,friend,group,notification继承类/uni_modules/uni-im/sdk/ext/CloudData.class.js类，均拥有:

适用于非unicloud或用户体系前端非uni-id-pages的项目登录im，同时实现同步你项目的用户数据到uni-im的数据库中。

前提条件 ：需要配置uni-id的 tokenSecret tokenExpiresIn tokenExpiresThreshold详情查看

此方法根据uni-im服务端配置中get_external_userinfo字段的值，支持两种登录模式：

配置路径：uniCloud/cloudfunctions/common/uni-config-center/uni-im/config.json

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

uni-im的会话列表和消息列表，需要显示实时的发生时间。而一个应用开启太多的定时器，会消耗较大的系统性能。 所以uni-im提供了一个每秒钟更新一次的响应式数据heartbeat，由uniImInit方法：启用一个定时器刷新，挂载在全局，所有应用场景引用这一个变量即可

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

加载系统消息数据 参数与获取系统消息数据一致

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

utils封装了uni-im常用方法的模块，路径：/uni_modules/uni-im/sdk/utils/index.js

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

uni-im遵循uni-app的插件模块化规范，即：uni_modules 。

在项目根目录下的uni_modules目录下，以插件ID即uni-im为插件文件夹命名，在该目录右键也会看到“从插件市场更新”选项，点击即可更新该插件。也可以用插件市场web界面下载覆盖。

本许可协议，是数字天堂（北京）网络技术有限公司（以下简称DCloud）对其所拥有著作权的“DCloud uni-im”（以下简称软件），提供的使用许可协议。

您对“软件”的复制、使用、修改及分发受本许可协议的条款的约束，如您不接受本协议，则不能使用、复制、修改本软件。

a) 授予您永久性的、全球性的、免费的、非独占的、不可撤销的本软件的源码使用许可，您可以使用这些源码制作自己的应用。

b) 您只能在DCloud产品体系内使用本软件及其源码。您不能将源码修改后运行在DCloud产品体系之外的环境，比如客户端脱离uni-app，或服务端脱离uniCloud。

c) DCloud未向您授权商标使用许可。您在根据本软件源码制作自己的应用时，需以自己的名义发布软件，而不是以DCloud名义发布。

DCloud的责任限制 “软件”在提供时不带任何明示或默示的担保。在任何情况下，DCloud不对任何人因使用“软件”而引发的任何直接或间接损失承担责任，不论因何种原因导致或者基于何种法律理论,即使其曾被建议有此种损失的可能性。

b) 您在分发自己的应用时，不得侵犯DCloud商标和名誉权利。

c) 您不得进行破解、反编译、套壳等侵害DCloud知识产权的行为。您不得利用DCloud系统漏洞谋利或侵害DCloud利益，如您发现DCloud系统漏洞应第一时间通知DCloud。您不得进行攻击DCloud的服务器、网络等妨碍DCloud运营的行为。您不得利用DCloud的产品进行与DCloud争夺开发者的行为。

d) 如您违反本许可协议，需承担因此给DCloud造成的损失。

本协议签订地点为中华人民共和国北京市海淀区。

根据发展，DCloud可能会对本协议进行修改。修改时，DCloud会在产品或者网页中显著的位置发布相关信息以便及时通知到用户。如果您选择继续使用本框架，即表示您同意接受这些修改。

uni-im本身并不收费，实际使用中需要依赖uniCloud云服务，会产生费用；而uniCloud的价格很实惠：

更多计费参考：支付宝云版uniCloud按量计费文档

合计：1次云函数请求、2次数据库读操作、2次数据库写操作、1次uni-push2推送操作，即 (1 * 0.0133 + 2 * 0.015 + 2 * 0.05 + 1 * 0.0283)/10000 ≈ 0.000017元

合计：向500人群发送消息，会产生：1次云函数请求、4次数据库读操作、2次数据库写操作、1次uni-push2推送操作，即 (1 * 0.0133 + 4 * 0.015 + 2 * 0.05 + 1 * 0.0283)/10000 ≈ 0.000020元

相比市面上同类型产品，使用uni-im仅需花费如此便宜的uniCloud（serverless服务器）费用；在价格这块uni-im性价比极高。

注：由于uni-im会持续升级，其服务端运行逻辑也会不断优化，或新增其他逻辑，这可能导致上述费用计算方法中的数据库操作次数发生变化。因此，此处的费用算法仅作参考。

**Examples:**

Example 1 (html):
```html
<script>
	//1. 导入uni身份信息管理模块
	import uniIdPagesInit from '@/uni_modules/uni-id-pages/init.js';
	//2. 导入uniIm
	import uniIm from '@/uni_modules/uni-im/sdk/index.js';
	// 3.引入扩展插件（项目默认引入了，扩展插件uniImMsgReader用于展示消息是否已读）
	import MsgReaderExtension from '@/uni_modules/uni-im-msg-reader/extension.js'
	export default {
		onLaunch: async function() {
			console.log('App Launch');
			//4. 初始化uni身份信息管理模块
			uniIdPagesInit();
			//5. 安装uniIm扩展插件
			MsgReaderExtension.install()
			//6. 初始化uniIm
			uniIm.init();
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
	//1. 导入uni身份信息管理模块
	import uniIdPagesInit from '@/uni_modules/uni-id-pages/init.js';
	//2. 导入uniIm
	import uniIm from '@/uni_modules/uni-im/sdk/index.js';
	// 3.引入扩展插件（项目默认引入了，扩展插件uniImMsgReader用于展示消息是否已读）
	import MsgReaderExtension from '@/uni_modules/uni-im-msg-reader/extension.js'
	export default {
		onLaunch: async function() {
			console.log('App Launch');
			//4. 初始化uni身份信息管理模块
			uniIdPagesInit();
			//5. 安装uniIm扩展插件
			MsgReaderExtension.install()
			//6. 初始化uniIm
			uniIm.init();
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

Example 3 (js):
```js
import { defineConfig } from 'vite';
import uni from '@dcloudio/vite-plugin-uni';
import cementingPlugin from './rollup-plugin-uniapp-cementing.js'

export default defineConfig({
  plugins: [
    cementingPlugin({
      // 需要静态化的页面路径（支持通配符*）
      include: [
        '**/uni-im-conversation.vue',
        './uni_modules/uni-im/components/uni-im-msg/uni-im-msg.vue',
        './uni_modules/uni-im/components/uni-im-msg/msg-content.vue',
        './uni_modules/uni-im/pages/chat/info.vue'
      ],
      components: {
        // 声明组件，格式 {"$组件名":{"$cementing":"$组件路径"}}
        MsgByType: {
          msgUserCard: '@/uni_modules/uni-im/components/uni-im-msg/types/userinfo-card.vue',
          msgVideo: '@/uni_modules/uni-im/components/uni-im-msg/types/video.vue',
          msgFile: '@/uni_modules/uni-im/components/uni-im-msg/types/file.vue',
          msgHistory: '@/uni_modules/uni-im/components/uni-im-msg/types/history.vue',
          msgRichText: '@/uni_modules/uni-im/components/uni-im-msg/types/rich-text.vue',
          msgCode: '@/uni_modules/uni-im/components/uni-im-msg/types/code.vue',
          msgText: '@/uni_modules/uni-im/components/uni-im-msg/types/text.vue',
          msgSound: '@/uni_modules/uni-im/components/uni-im-msg/types/sound.vue',
          msgImage: '@/uni_modules/uni-im/components/uni-im-msg/types/image.vue',
        },
        MsgExtra: {
          UniImMsgReader: '@/uni_modules/uni-im-msg-reader/components/uni-im-msg-reader/uni-im-msg-reader.vue',
        }
      },
      debug: true
    }),
    uni(),
  ],
  build:{target: 'es2015'},
});
```

Example 4 (js):
```js
import { defineConfig } from 'vite';
import uni from '@dcloudio/vite-plugin-uni';
import cementingPlugin from './rollup-plugin-uniapp-cementing.js'

export default defineConfig({
  plugins: [
    cementingPlugin({
      // 需要静态化的页面路径（支持通配符*）
      include: [
        '**/uni-im-conversation.vue',
        './uni_modules/uni-im/components/uni-im-msg/uni-im-msg.vue',
        './uni_modules/uni-im/components/uni-im-msg/msg-content.vue',
        './uni_modules/uni-im/pages/chat/info.vue'
      ],
      components: {
        // 声明组件，格式 {"$组件名":{"$cementing":"$组件路径"}}
        MsgByType: {
          msgUserCard: '@/uni_modules/uni-im/components/uni-im-msg/types/userinfo-card.vue',
          msgVideo: '@/uni_modules/uni-im/components/uni-im-msg/types/video.vue',
          msgFile: '@/uni_modules/uni-im/components/uni-im-msg/types/file.vue',
          msgHistory: '@/uni_modules/uni-im/components/uni-im-msg/types/history.vue',
          msgRichText: '@/uni_modules/uni-im/components/uni-im-msg/types/rich-text.vue',
          msgCode: '@/uni_modules/uni-im/components/uni-im-msg/types/code.vue',
          msgText: '@/uni_modules/uni-im/components/uni-im-msg/types/text.vue',
          msgSound: '@/uni_modules/uni-im/components/uni-im-msg/types/sound.vue',
          msgImage: '@/uni_modules/uni-im/components/uni-im-msg/types/image.vue',
        },
        MsgExtra: {
          UniImMsgReader: '@/uni_modules/uni-im-msg-reader/components/uni-im-msg-reader/uni-im-msg-reader.vue',
        }
      },
      debug: true
    }),
    uni(),
  ],
  build:{target: 'es2015'},
});
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/unicloud-city-select.html

**Contents:**
- # unicloud-city-select 城市选择组件
  - # 介绍
  - # 部署教程
  - # 用法示例
  - # 组件属性
  - # 热门城市
  - # 组件方法
  - # unicloud-city-select的opendb数据表
  - # 常见问题
    - # 城市列表没有数据？

该组件依赖 uni-map-common 公共模块

unicloud-city-select是一个方便用户在应用中快速选择目标城市的组件。

插件市场地址：https://ext.dcloud.net.cn/plugin?name=unicloud-city-select

非unICloud项目需要先开通uniCloud

此插件依赖uniCloud，如果你的项目不是uniCloud项目，需右键项目名 - 创建uniCloud云开发环境 - 选择任意云厂商均可

创建完成后，再右键uniCloud目录，关联空间

右键 cloudfunctions 目录，点击上传所有云函数、公共模块及Actions

等待全部上传成功后，再右键 database 目录，点击初始化云数据库

等待数据库初始化完成，代表云端已部署完成，可以在前端使用了

注意：由于组件是读取数据库表opendb-city-china 进行查询，若表不存在或表内没有数据，则不会显示城市列表，可以右键插件database目录下的opendb-city-china.schema上传Schema（会自动添加城市数据）

示例源码如下，请查看 pre > code 标签中的内容

hotCity的值是一个数组，数组内有2个属性，code和name，如下所示

示例源码如下，请查看 pre > code 标签中的内容

使用这些方法前，需要在组件先声明 ref="citySelect"

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

unicloud-city-select需要创建以下表后才能正常运行，可以右键database目录，初始化数据库（如果opendb-city-china表已经存在，但没数据，则需要先删除opendb-city-china表）

unicloud-city-select需要创建以下表后才能正常运行，可以右键database目录，初始化数据库（如果opendb-city-china表已经存在，但没数据，则需要先删除opendb-city-china表）

为了正常使用该组件，请先配置地图Key。地图Key需要在两个地方进行配置：前端配置和云端配置（必须都配置）。

在 manifest.json 文件中点击 Web 配置，选择并配置腾讯地图或高德地图中的任意一个即可。

在 uni-config-center/uni-map/config.js 中进行配置。（没有配置文件就新建）

由于县级市数量比较多，因此在未搜索的情况下，只能选到地级市，当用户直接搜索时，可以搜索到县级市。

**Examples:**

Example 1 (vue):
```vue
<template>
	<view class="page">
		<button type="primary" @click="open()">选择城市</button>
		<view style="margin-top: 20px;">当前城市：{{ city.name }}</view>
		<view style="margin-top: 20px;">城市代码：{{ city.code }}</view>
		<unicloud-city-select ref="citySelect" :hot-city="hotCity" :location="true" @select="select"></unicloud-city-select>
	</view>
</template>

<script>
	export default {
		data() {
			return {
				// 当前选择的城市
				city: {
					code: "",
					name: "定位中..."
				},
				// 热门城市
				hotCity: [
					{ code: "110100", name: "北京" },
					{ code: "310100", name: "上海" },
					{ code: "330100", name: "杭州" },
					{ code: "440100", name: "广州" },
					{ code: "440300", name: "深圳" },
					{ code: "320100", name: "南京" },
					{ code: "500100", name: "重庆" },
					{ code: "510100", name: "成都" }
				]
			}
		},
		onLoad() {},
		methods: {
			// 点击城市选项
			select(city) {
				this.city = city;
			},
			// 打开城市选择页面
			open() {
				this.$refs.citySelect.open();
			}
		}
	}
</script>

<style lang="scss" scoped>
	.page {
		padding: 15px;
	}
</style>
```

Example 2 (vue):
```vue
<template>
	<view class="page">
		<button type="primary" @click="open()">选择城市</button>
		<view style="margin-top: 20px;">当前城市：{{ city.name }}</view>
		<view style="margin-top: 20px;">城市代码：{{ city.code }}</view>
		<unicloud-city-select ref="citySelect" :hot-city="hotCity" :location="true" @select="select"></unicloud-city-select>
	</view>
</template>

<script>
	export default {
		data() {
			return {
				// 当前选择的城市
				city: {
					code: "",
					name: "定位中..."
				},
				// 热门城市
				hotCity: [
					{ code: "110100", name: "北京" },
					{ code: "310100", name: "上海" },
					{ code: "330100", name: "杭州" },
					{ code: "440100", name: "广州" },
					{ code: "440300", name: "深圳" },
					{ code: "320100", name: "南京" },
					{ code: "500100", name: "重庆" },
					{ code: "510100", name: "成都" }
				]
			}
		},
		onLoad() {},
		methods: {
			// 点击城市选项
			select(city) {
				this.city = city;
			},
			// 打开城市选择页面
			open() {
				this.$refs.citySelect.open();
			}
		}
	}
</script>

<style lang="scss" scoped>
	.page {
		padding: 15px;
	}
</style>
```

Example 3 (js):
```js
[
	{ code: "110100", name: "北京" },
	{ code: "310100", name: "上海" },
	{ code: "330100", name: "杭州" },
	{ code: "440100", name: "广州" },
	{ code: "440300", name: "深圳" },
	{ code: "320100", name: "南京" },
	{ code: "500100", name: "重庆" },
	{ code: "510100", name: "成都" }
]
```

Example 4 (js):
```js
[
	{ code: "110100", name: "北京" },
	{ code: "310100", name: "上海" },
	{ code: "330100", name: "杭州" },
	{ code: "440100", name: "广州" },
	{ code: "440300", name: "深圳" },
	{ code: "320100", name: "南京" },
	{ code: "500100", name: "重庆" },
	{ code: "510100", name: "成都" }
]
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/hellodb

**Contents:**
- # 基础概念
- # 创建第一个表
- # 数据表的3个组成部分
  - # 数据内容
  - # 数据库索引
  - # 数据表格式定义
- # API操作数据库的方式
- # 获取数据库对象的API
  - # 获取其他服务空间数据库实例
- # 创建集合/表的API

uniCloud提供了一个 JSON 格式的文档型数据库。顾名思义，数据库中的每条记录都是一个 JSON 格式的文档。

它是 nosql 非关系型数据库，如果您之前熟悉 sql 关系型数据库，那么两者概念对应关系如下表：

例如，数据库中有一个表，名为user，存放用户信息。表user的数据内容如下：

示例源码如下，请查看 pre > code 标签中的内容

上述数据中，每行数据表示一个用户的信息，被称之为“记录(record/doc)”。name和tel称之为“字段(field)”。而“13900000000”则是第一条记录的字段tel的值。

每行记录，都是一个完整的json文档，获取到记录后可以使用常规json方式操作。但表并非json文档，表是多个json文档的汇总，获取表需要使用专门的API。

与关系型数据库的二维表格式不同，json文档数据库支持不同记录拥有不同的字段、支持多层嵌套数据。

仍然以user表举例，要在数据库中存储每个人的每次登录时间和登录ip，则变成如下：

示例源码如下，请查看 pre > code 标签中的内容

上述数据表示张三登录了2次，login_date里的值是时间戳(timestamp)格式，在数据库内timestamp就是一个数字类型的数据。而李四没有登录过。

可以看出json文档数据库相对于关系型数据库的灵活，李四可以没有login_log字段，也可以有这个字段但登录次数记录与张三不同。

此处仅为举例，实际业务中，登录日志单独存放在另一个表更合适

对于初学者，如果不了解数据库设计，可以参考opendb，已经预置了大量常见的数据库设计。

对于不熟悉传统数据库，但掌握json的js工程师而言，uniCloud的云数据库更亲切，没有传统数据库高昂的学习成本。

在uniCloud web控制台新建表时，在下面的模板中也可以选择各种opendb表模板，直接创建。

uniCloud同时支持阿里云、腾讯云和支付宝云，它们的数据库大体相同，有细微差异。阿里云和支付宝云的数据库是mongoDB4.0，腾讯云则使用自研的文档型数据库（兼容mongoDB 4.0版本）。uniCloud基本抹平了不同云厂商的差异，有差异的部分会在文档中单独标注。

打开 uniCloud web控制台 https://unicloud.dcloud.net.cn/

创建或进入一个已存在的服务空间，选择 云数据库->云数据库，创建一个新表

比如我们创建一个简历表，名为 resume。点击上方右侧的 创建 按钮即可。

新建表时，支持选择现成的 opendb 表模板，选择一个或多个模板表，可以点击右下方按钮创建。

在uniCloud的web控制台可以看到一个数据表的3部分内容。

data，就是存放的数据记录(record)。里面是一条一条的json文档。

record可以增删改查、排序统计。后续有API介绍。

可以先在 web控制台 为之前的 resume 表创建一条记录。

示例源码如下，请查看 pre > code 标签中的内容

创建一条新记录，是不管在web控制台创建，还是通过API创建，每条记录都会自带一个_id字段用以作为该记录的唯一标志。

_id字段是每个数据表默认自带且不可删除的字段。同时，它也是数据表的索引。

阿里云使用的是标准的mongoDB，_id是自增的，后创建的记录的_id总是大于先生成的_id。传统数据库的自然数自增字段在多物理机的大型数据库下很难保持同步，大型数据库均使用_id这种长度较长、不会重复且仍然保持自增规律的方式。

腾讯云使用的是兼容mongoDB的自研数据库，_id并非自增

插入/导入数据时也可以自行指定_id而不使用自动生成的_id，这样可以很方便的将其他数据库的数据迁移到uniCloud云数据库。

所谓索引，是指在数据表的众多字段中挑选一个或多个字段，让数据库引擎优先处理这些字段。

设置为索引的字段，在通过该字段查询(where)或排序(orderBy)时可以获得更快的查询速度。

但设置过多索引也不合适，会造成数据新增和删除变慢。

唯一型索引要求整个数据表多个记录的该字段的值不能重复。比如_id就是唯一型索引。

假使有2个人都叫“张三”，那么他们在user数据表里的区分就是依靠不同的_id来区分。

如果我们要根据name字段来查询，为了提升查询速度，此时可以把name字段设为非唯一索引。

索引内容较多，还有“组合索引”、“稀疏索引”、“地理位置索引”、“TTL索引”等概念。有单独的文档详细讲述索引，另见：数据库索引

DB Schema是表结构描述。描述数据表有哪些字段、值域类型是什么、是否必填、数据操作权限等很多内容。

因为 MongoDB 的灵活性，理论上DB Schema不是必须的，使用传统 MongoDB API 操作数据库不需要DB Schema。

但如果使用 JQL，那DB Schema就是必须的。

DB Schema涉及内容较多，另见文档：https://uniapp.dcloud.io/uniCloud/schema

uniCloud 的云数据库有多种操作方式。

uniCloud 默认推荐使用 JQL 语法操作数据库，它是一种更简单易用、对js开发者更友好的、开发效率更高的数据库操作语法。详见

不管在云函数中还是在uni-app客户端中，均支持JQL。

同时 uniCloud 保留了在云函数中使用传统 MongoDB 的 nodejs API 操作云数据库。

优先使用客户端操作数据库（称为clientDB）

传统开发中，其实大多数服务器接口开发，就是检验下前端数据和身份的合法性，然后写个SQL操作下数据库，返回JSON给前端。其实很无聊。

clientDB最大的好处就是不用写服务端代码，客户端直接操作数据库。因为uniCloud提供了DB Schema和uni-id，可以直接控制数据库的内容和权限校验。

clientDB同时支持action云函数作为补充，当发起一个客户端操作云数据库的请求时，可以同时触发一个action云函数，在云端对数据库操作进行前置或后置处理。

对于clientDB不适应的场景，推荐在云函数或云对象中使用JQL。

目前云函数中JQL不适用的场景：使用 set 操作符动态修改字段名称（不是字段值）。这个场景常规业务不涉及，未来JQL可能会完善并支持这个场景。

除非开发者原本就对 nodejs 操作 MongoDB 非常熟悉，且需要使用 set 操作符动态修改字段名等，否则不推荐使用传统MongoDB写法。

MongoDB API操作数据库，不能在客户端操作、不支持 DB Schema，不支持HBuilderX的jql查询器，不能在客户端的代码提示中提示数据库的表名、字段。

不管使用哪种方法，都有很多公共的概念或功能。本文档将讲述这些公共的内容。

同时左侧导航有三种方法的专项链接，描述它们各自特有的功能。

想要通过代码操作数据库，第一步要获取服务空间里的数据库对象。

示例源码如下，请查看 pre > code 标签中的内容

js中敲下代码块cdb，即可快速输入上述代码。

其中，云函数内使用JQL扩展库时，还需要做一个工作，就是指定操作用户身份。详见

示例源码如下，请查看 pre > code 标签中的内容

如果当前应用仅使用一个服务空间，在HBuilderX中做好服务空间关联即可。获取当前空间的数据库实例时无需传递配置，直接调用database方法默认就是操作关联服务空间的数据库。

如果应用有连接其他服务空间数据库的需求，可以在获取database实例时传递对应服务空间的配置

HBuilderX 3.2.11及更高版本支持客户端初始化其他服务空间database实例，此前仅腾讯云云函数环境支持。阿里云云函数环境不支持此用法。

调用uniCloud.database()时可以传入对应的服务空间信息（参数同uniCloud.init，参考:uniCloud.init）来获取指定服务空间的database实例。

示例源码如下，请查看 pre > code 标签中的内容

调用add方法，给某数据表新增数据记录时，如果该数据表不存在，会自动创建该数据表。如下代码给table1数据表新增了一条数据，如果table1不存在，会自动创建。

示例源码如下，请查看 pre > code 标签中的内容

腾讯云提供了专门的创建数据表的API，此API仅支持云函数内运行，不支持clientDB调用。

示例源码如下，请查看 pre > code 标签中的内容

支付宝云提供了专门的创建数据表的API，此API仅支持云函数内运行，不支持clientDB调用。

示例源码如下，请查看 pre > code 标签中的内容

创建好数据表后，可以通过API获取数据表对象。

示例源码如下，请查看 pre > code 标签中的内容

集合/数据表 Collection 的方法

通过 db.collection(name) 可以获取指定数据表的引用，在数据表上可以进行以下操作

collection对象的方法可以增和查数据，删和改不能直接操作，需要collection对象通过doc或get得到指定的记录后再调用remove或update方法进行删改。

这里我们使用clientDB，实现一个简单的在前端获取刚才输入 resume 表的记录的功能。

示例源码如下，请查看 pre > code 标签中的内容

DB Schema的数据类型有专门文档，详见

Date 类型用于表示时间，精确到毫秒，可以用 JavaScript 内置 Date 对象创建。需要特别注意的是，连接本地云函数时，用此方法创建的时间是客户端当前时间，不是服务端当前时间，只有连接云端云函数才是服务端当前时间。

另外，我们还单独提供了一个 API 来创建服务端当前时间，使用 serverDate 对象来创建一个服务端当前时间的标记，该对象暂时只支持腾讯云空间，当使用了 serverDate 对象的请求抵达服务端处理时，该字段会被转换成服务端当前的时间，更棒的是，我们在构造 serverDate 对象时还可通过传入一个有 offset 字段的对象来标记一个与当前服务端时间偏移 offset 毫秒的时间，这样我们就可以达到比如如下效果：指定一个字段为服务端时间往后一个小时。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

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

不同于传统开发，连接数据库有单次操作时长限制，目前单次操作时间限制如下。超出此时间会报超时错误。一般情况下在设置了合适的索引时不会遇到超时错误，如何优化查询速度请参考：数据库性能优化

如果是大数据批处理，可以参考云函数递归调用，连续执行多个云函数处理一个任务详情查看

uniCloud数据库提供了多种数据导入导出和备份方案。

除上述三种方法外，开发者还可以编程处理数据的导入导出。如进行大量数据操作，建议在HBuilderX的本地运行云函数环境中操作，这样可以避免触发云端的云函数超时限制。

旧规范中的db_init.json废弃，但是仍保留db_init.json上的初始化菜单，对db_init.json文件执行初始化操作时，其中的初始化数据、索引、schema会被拆分成多个文件。

此方式导入导出会消耗数据库读写次数，不适用于大数据量导入导出，仅适用于项目初始化。

HBuilderX 3.97及以上版本，uniCloud内database目录支持直接右键进行数据库初始化。database目录下支持以下几种文件类型

在执行数据库初始化操作时，上述文件都会被上传到云端。

web控制台导出时默认不包括_id字段，在导入时，数据库插入新记录时会自动补_id字段。如果需要指定_id，需要手工补足数据。

在db_init.json内可以使用以下形式定义Date类型的数据：

示例源码如下，请查看 pre > code 标签中的内容

注意下面的示例仅为演示，实际配置时不要带注释

示例源码如下，请查看 pre > code 标签中的内容

HBuilderX 3.97及之后版本需要拆分为上面一种方式对应的文件，可以在项目管理器选中db_init.json右键初始化数据库时自动拆分。

此方式导入导出会消耗数据库读写次数，不适用于大数据量导入导出，仅适用于项目初始化。

db_init.json定义了一个json格式，里面包含了表名、表数据、表索引等表的相关数据。

在HBuilderX中，项目的cloudfunctions目录（HBuilderX 2.5.11 - 2.9.11版本） 或 uniCloud/database 目录（HBuilderX 3.0+版本），可以放置db_init.json文件，对该文件点右键，可以按db_init.json的描述，在云服务空间创建相应的表、初始化表中的数据、索引和schema。

这个功能尤其适合插件作者，可以快速初始化插件所需的数据库环境。

db_init.json包含三部分：数据内容(data)、数据表索引(index)、数据表结构(schema)，形式如下

注意：HBuilderX 3.0.0以上版本schema不再放在db_init.json内，而是独立放在uniCloud/database/目录下。

HBuilderX 3.0.0版本之前的db_init.json示例

示例源码如下，请查看 pre > code 标签中的内容

在HBuilderX中对上述db_init.json点右键，可初始化数据库到云服务空间，创建collection_test表，并按上述json配置设置该表的index索引和schema，以及插入data下的数据。

opendb的表，在db_init.json中初始化时，不建议自定义index和schema。系统会自动从opendb规范中读取最新的index和schema。

在HBuilderX中，对项目下的cloudfunctions目录下的db_init.json点右键，即可选择初始化云数据库。将db_init.json里的内容导入云端。

在uniCloud web控制台的数据库界面，左侧导航点击 生成db_init.json，会将选择的表的内容、索引、表结构导出为db_init.json文件。

在db_init.json内可以使用以下形式定义Date类型的数据：

示例源码如下，请查看 pre > code 标签中的内容

uniCloud会在每天凌晨自动备份一次数据库，最多保留7天。这让开发者不再担心数据丢失。

此功能主要用于导出整个表的数据，导出文件为jsonl格式

jsonl格式示例，形如下面这样每行一个json格式的数据库记录的文件

示例源码如下，请查看 pre > code 标签中的内容

uniCloud提供的db_init.json主要是为了对数据库进行初始化，并不适合导入大量数据。与db_init.json不同，数据导入功能可以导入大量数据，目前支持导入 CSV、JSON 格式（关于json格式看下面注意事项）的文件数据。

如果是自己拼接的json格式数据请注意：如果存在表A关联表B的字段的场景需要保证关联字段在A、B内是一致的（特别需要注意的是各种与_id关联的字段）

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (json):
```json
{"name":"张三","tel":"13900000000"}
{"name":"李四","tel":"13911111111"}
```

Example 2 (json):
```json
{"name":"张三","tel":"13900000000"}
{"name":"李四","tel":"13911111111"}
```

Example 3 (json):
```json
{
	"name":"张三","tel":"13900000000",
	"login_log":[
		{"login_date":1604186605445,"login_ip":"192.168.1.1"},
		{"login_date":1604186694137,"login_ip":"192.168.1.2"}
	]
}
{"name":"李四","tel":"13911111111"}
```

Example 4 (json):
```json
{
	"name":"张三","tel":"13900000000",
	"login_log":[
		{"login_date":1604186605445,"login_ip":"192.168.1.1"},
		{"login_date":1604186694137,"login_ip":"192.168.1.2"}
	]
}
{"name":"李四","tel":"13911111111"}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/schema2code

**Contents:**
- # schema2code代码生成系统
- # 快速上手schema2code生成“通讯录”
  - # 首先创建“带schema的通讯录”数据表
  - # schema2code
- # 生成页面控件的默认策略
- # label属性
- # component属性
- # group属性
- # 生成级联选择

DB Schema里有大量的信息，其实有了这些信息，前端将无需自己开发表单维护界面，uniCloud可以自动生成新增、修改、列表、详情的前端页面，以及admin端的列表、新增、修改、删除全套功能。

为强化表单的自定义性，DB Schema还扩展了label、componentForEdit、componentForShow、group、order等属性，以控制表单项在界面上的渲染控件。

schema2code不是简单的一键crud生成接口，它直接生成了可运行的页面。

schema2code代码生成系统功能包括：

表单校验工作，在前端和后端都需要做。在过去，这造成重复投入。

开发者修改DB Schema并保存后，云端的校验规则直接生效。

然后开发者需要把这套校验规则导入到前端项目中。即利用本功能。

DCloud提供了uni-forms前端组件，该组件的表单校验规范完全符合DB Schema中的校验规则，实现云端统一。uni-forms组件地址：https://ext.dcloud.net.cn/plugin?id=2773

成品演示地址:http://contacts-demo.dcloud.net.cn/

这里需要选择在前端表单页面出现的字段，无需用户在表单页面提交的字段（如create_date）不应勾选。

这里显示了完整的工程结构。点击右下角的“下载zip”可以把这个工程下载到本地。点击这里的每个文件，在右侧会出现文件相应的代码。

只有自动生成的文件会在右侧显示代码，components目录下的三方库不会在右侧显示代码。

根据DB Schema生成的表单页面，是基于uni-forms组件的，该组件地址：https://ext.dcloud.net.cn/plugin?id=2773

区域D. 扩展校验函数，每个函数是一个文件

区域E. 表单校验规则，和表名一致，每个表一个文件

在修改schema中的校验规则后，云端是直接生效的。前端部分则需要下载这个js文件到本地工程。

如果直接已经下载过，需要二次更新，也可以在右侧复制源码，增量添加到前端工程的校验规则中。

自动生成的表单页面，包括新建页面和编辑页面。这些页面均基于clientDB，可直接使用。

注意：需HBuilderX 3.0.5+ 支持

HBuilderX 3.1.15 schema2code 生成文件结构调整, 生成的 pages.json 改为 page_init.json，确认导入工程时自动合并到项目的 pages.json，page_init.json不会导入到工程中，仅在预览界面显示

HBuilderX 3.1.15 之前的版本 pages.json 导入时会覆盖用户工程中已有的 pages.json，导入确认时选择不导入该文件手动拷贝内容到 pages.json

如果生成uniCloud admin页面，生成的列表页（list），需自行配置【排序字段】和【模糊搜索字段】。语法参考JQL。

以uniCloud admin内置页面【用户列表页】为例，要实现列表按注册时间排倒叙，要在列表上方的搜索框搜索，需在生成的list.vue页面的script区域修改如下配置：

示例源码如下，请查看 pre > code 标签中的内容

schema2code是一个代码辅助生成工具。

DB Schema配置的字段，在生成页面时使用什么组件渲染？决定关系如下：

schema2code作为一个插件，有单独的版本号，详见

可以看到schema2code使用了不少含有-data-中间关键字的组件，这种组件称为datacom组件 ， 它是一种可以包含数据的组件，并基于clientDB实现了云端数据的直接对接。详见

在uni-forms组件 中，每个表单项都被包裹在uni-forms-item中，该子组件可设置label，即，在表单项如输入框前面或上面放置一个说明性名词。

在DB Schema的label属性中设置值后，生成前端表单页面时即可自动给uni-forms-item的label属性赋值。

如果未设置label属性，但配置了title属性，生成前端表单页面时会取title作为前端的label。

定义该字段在表单中使用什么样的组件进行渲染，可设置前端的组件名和初始属性。

这里的表单，指的是数据维护表单，比如新建记录或修改记录的表单。

生成的所有表单项，都在uni-forms组件 下。

示例源码如下，请查看 pre > code 标签中的内容

将多个表单项合并在一个分组里显示。前端渲染时，group相同的表单项会自动合并在一个uni-group组件中，不同分组的表单项之间有间隔。该组件详见：https://ext.dcloud.net.cn/plugin?id=3281

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

在这个业务里涉及2个表，一个是用户的地址信息表uni-id-address ，一个是候选的省市区数据表opendb-city-china 。

在用户地址信息表的schema配置enumType和enum。如下：

用户地址表（完整的opendb表为uni-id-address ，以下略做简化）

示例源码如下，请查看 pre > code 标签中的内容

省市区数据表 opendb-city-china 的schema如下。树形数据查询另有详细文档，详见

示例源码如下，请查看 pre > code 标签中的内容

这2个表都是opendb表，在uniCloud web控制台新建表时可以选择。opendb-city-china表自带全国省市区数据。

在web控制台的 用户地址表，选择表结构schema，点schema2code生成页面，在生成的代码中会使用多级联选择组件 <uni-data-picker>，效果是懒加载的，选择省后，会根据省的选择去拉取市的数据。

<uni-data-picker> 组件的文档另见：https://ext.dcloud.net.cn/plugin?id=3796

**Examples:**

Example 1 (javascript):
```javascript
const dbOrderBy = 'register_date desc' // 排序字段，asc(升序)、desc(降序)
const dbSearchFields = ['username', 'role_name', 'mobile', 'email'] // 模糊搜索字段，支持模糊搜索的字段列表
```

Example 2 (javascript):
```javascript
const dbOrderBy = 'register_date desc' // 排序字段，asc(升序)、desc(降序)
const dbSearchFields = ['username', 'role_name', 'mobile', 'email'] // 模糊搜索字段，支持模糊搜索的字段列表
```

Example 3 (json):
```json
{
  "bsonType": "object",
  "required": ["name", "nickname"],
  "permission": {
    "read": false,
    "create": false,
    "update": false,
    "delete": false
  },
  "properties": {
    "_id": {
      "description": "存储文档 ID（用户 ID），系统自动生成"
    },
    "name": {
      "bsonType": "string",
      "label": "姓名",
      "minLength": 2,
      "maxLength": 10,
      "errorMessage": {
        "required": "{label}必填",
        "minLength": "{label}不能小于{minLength}个字符"
      },
      "permission": {
        "read": false,
        "write": false
      },
      "component": {
        "name": "input",
        "props": {
          "placeholder": "请输入姓名"
        }
      }
    },
    "nickname": {
      "bsonType": "string",
      "description": "用户昵称",
      "label": "昵称",
      "errorMessage": "{label}无效",
      "component": {
        "name": "input",
        "props": {
          "placeholder": "请输入昵称"
        }
      }
    },
    "hobby": {
      "bsonType": "array",
      "description": "爱好",
      "label": "爱好",
      "enum": [
        {
          "text": "游泳",
          "value": 1
        },
        {
          "text": "骑行",
          "value": 2
        },
        {
          "text": "音乐",
          "value": 3
        },
        {
          "text": "美术",
          "value": 4
        }
      ]
    },
    "gender": {
      "bsonType": "int",
      "description": "用户性别：0 未知 1 男性 2 女性",
      "label": "性别",
      "enum": [{
        "text": "未知",
        "value": 0
      }, {
        "text": "男",
        "value": 1
      }, {
        "text": "女",
        "value": 2
      }],
      "errorMessage": "{label}无效"
    },
    "email": {
      "bsonType": "string",
      "description": "邮箱地址",
      "format": "email",
      "label": "邮箱",
      "errorMessage": "{label}无效"
    },
    "language": {
      "bsonType": "string",
      "label": "自定义children",
      "component": {
        "name": "select",
        "children": "<option value=\"{value}\">{label}</option>",
        "childrenData": [{"label": "中文简体", "value": "zh-cn"}]
      }
    }
  }
}
```

Example 4 (json):
```json
{
  "bsonType": "object",
  "required": ["name", "nickname"],
  "permission": {
    "read": false,
    "create": false,
    "update": false,
    "delete": false
  },
  "properties": {
    "_id": {
      "description": "存储文档 ID（用户 ID），系统自动生成"
    },
    "name": {
      "bsonType": "string",
      "label": "姓名",
      "minLength": 2,
      "maxLength": 10,
      "errorMessage": {
        "required": "{label}必填",
        "minLength": "{label}不能小于{minLength}个字符"
      },
      "permission": {
        "read": false,
        "write": false
      },
      "component": {
        "name": "input",
        "props": {
          "placeholder": "请输入姓名"
        }
      }
    },
    "nickname": {
      "bsonType": "string",
      "description": "用户昵称",
      "label": "昵称",
      "errorMessage": "{label}无效",
      "component": {
        "name": "input",
        "props": {
          "placeholder": "请输入昵称"
        }
      }
    },
    "hobby": {
      "bsonType": "array",
      "description": "爱好",
      "label": "爱好",
      "enum": [
        {
          "text": "游泳",
          "value": 1
        },
        {
          "text": "骑行",
          "value": 2
        },
        {
          "text": "音乐",
          "value": 3
        },
        {
          "text": "美术",
          "value": 4
        }
      ]
    },
    "gender": {
      "bsonType": "int",
      "description": "用户性别：0 未知 1 男性 2 女性",
      "label": "性别",
      "enum": [{
        "text": "未知",
        "value": 0
      }, {
        "text": "男",
        "value": 1
      }, {
        "text": "女",
        "value": 2
      }],
      "errorMessage": "{label}无效"
    },
    "email": {
      "bsonType": "string",
      "description": "邮箱地址",
      "format": "email",
      "label": "邮箱",
      "errorMessage": "{label}无效"
    },
    "language": {
      "bsonType": "string",
      "label": "自定义children",
      "component": {
        "name": "select",
        "children": "<option value=\"{value}\">{label}</option>",
        "childrenData": [{"label": "中文简体", "value": "zh-cn"}]
      }
    }
  }
}
```

---

## # 云数据库聚合操作

**URL:** https://doc.dcloud.net.cn/uniCloud/cf-database-aggregate

**Contents:**
- # 云数据库聚合操作
- # 聚合表达式
- # addFields
- # bucket
- # bucketAuto
- # count
- # geoNear
- # group
- # limit
- # lookup

有时候我们需要对数据进行分析操作，比如一些统计操作、联表查询等，这个时候简单的查询操作就搞不定这些需求，因此就需要使用聚合操作来完成。

示例源码如下，请查看 pre > code 标签中的内容

云函数中使用时切勿复用aggregate实例，容易引发Bug。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

表达式可以是字段路径、常量、或数据库运算方法。表达式可以嵌套表达式。

表达式用字段路径表示法来指定记录中的字段。字段路径的表示由一个 $ 符号加上字段名或嵌套字段名。嵌套字段名用点将嵌套的各级字段连接起来。如 $profile 就表示 profile 的字段路径，$profile.name 就表示 profile.name 的字段路径（profile 字段中嵌套的 name 字段）。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

常量可以是任意类型。默认情况下 $ 开头的字符串都会被当做字段路径处理，如果想要避免这种行为，使用 db.command.aggregate.literal 声明为常量。

聚合阶段。添加新字段到输出的记录。经过 addFields 聚合阶段，输出的所有记录中除了输入时带有的字段外，还将带有 addFields 指定的字段。

addFields 等同于同时指定了所有已有字段和新增字段的 project 阶段。

示例源码如下，请查看 pre > code 标签中的内容

addFields 可指定多个新字段，每个新字段的值由使用的表达式决定。

如果指定的新字段与原有字段重名，则新字段的值会覆盖原有字段的值。注意 addFields 不能用来给数组字段添加元素。

示例源码如下，请查看 pre > code 标签中的内容

应用两次 addFields，第一次增加两个字段分别为 homework 和 quiz 的和值，第二次增加一个字段再基于上两个和值求一次和值。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

可以用点表示法在嵌套记录里增加字段。假设 vehicles 集合含有如下记录：

示例源码如下，请查看 pre > code 标签中的内容

可以用如下操作在 specs 字段下增加一个新的字段 fuel_type，值都设为固定字符串 unleaded：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

可以通过 $ 加字段名组成的字符串作为值的表达式来设置字段的值为另一个字段的值。

同样用上一个集合示例，可以用如下操作添加一个字段 vehicle_type，将其值设置为 type 字段的值：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

聚合阶段。将输入记录根据给定的条件和边界划分成不同的组，每组即一个 bucket。

每组分别作为一个记录输出，包含一个以下界为值的 _id 字段和一个以组中记录数为值的 count 字段。count 在没有指定 output 的时候是默认输出的。

bucket 只会在组内有至少一个记录的时候输出。

示例源码如下，请查看 pre > code 标签中的内容

groupBy 是一个用以决定分组的表达式，会应用在各个输入记录上。可以用 $ 前缀加上要用以分组的字段路径来作为表达式。除非用 default 指定了默认值，否则每个记录都需要包含指定的字段，且字段值必须在 boundaries 指定的范围之内。

boundaries 是一个数组，每个元素分别是每组的下界。必须至少指定两个边界值。数组值必须是同类型递增的值。

default 可选，指定之后，没有进入任何分组的记录将都进入一个默认分组，这个分组记录的 _id 即由 default 决定。default 的值必须小于 boundaries 中的最小值或大于等于其中的最大值。default 的值可以与 boundaries 元素值类型不同。

output 可选，用以决定输出记录除了 _id 外还要包含哪些字段，各个字段的值必须用累加器表达式指定。当 output 指定时，默认的 count 是不会被默认输出的，必须手动指定：

示例源码如下，请查看 pre > code 标签中的内容

使用 bucket 需要满足以下至少一个条件，否则会抛出错误：

每一个输入记录应用 groupBy 表达式获取的值都必须是一个在 boundaries 内的值

指定一个 default 值，该值在 boundaries 以外，或与 boundaries 元素的值不同的类型。

示例源码如下，请查看 pre > code 标签中的内容

对上述记录进行分组，将 [0, 50) 分为一组，[50, 100) 分为一组，其他分为一组：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

聚合阶段。将输入记录根据给定的条件划分成不同的组，每组即一个 bucket。与 bucket 的其中一个不同之处在于无需指定 boundaries，bucketAuto 会自动尝试将记录尽可能平均的分散到每组中。

API 说明 每组分别作为一个记录输出，包含一个以包含组中最大值和最小值两个字段的对象为值的 _id 字段和一个以组中记录数为值的 count 字段。count 在没有指定 output 的时候是默认输出的。

示例源码如下，请查看 pre > code 标签中的内容

groupBy 是一个用以决定分组的表达式，会应用在各个输入记录上。可以用 $ 前缀加上要用以分组的字段路径来作为表达式。除非用 default 指定了默认值，否则每个记录都需要包含指定的字段，且字段值必须在 boundaries 指定的范围之内。

buckets 是一个用于指定划分组数的正整数。

granularity 是可选枚举值字符串，用于保证自动计算出的边界符合给定的规则。这个字段仅可在所有 groupBy 值都是数字并且没有 NaN 的情况下使用。枚举值包括：R5、R10、R20、R40、R80、1-2-5、E6、E12、E24、E48、E96、E192、POWERSOF2。

output 可选，用以决定输出记录除了 _id 外还要包含哪些字段，各个字段的值必须用累加器表达式指定。当 output 指定时，默认的 count 是不会被默认输出的，必须手动指定：

示例源码如下，请查看 pre > code 标签中的内容

在以下情况中，输出的分组可能会小于给定的组数：

granularity 用于保证边界值属于一个给定的数字序列。

Renard 序列是以 10 的 5 / 10 / 20 / 40 / 80 次方根来推导的、在 1.0 到 10.0 (如果是 R80 则是 10.3) 之间的数字序列。

设置 granularity 为 R5 / R10 / R20 / R40 / R80 就把边界值限定在序列内。如果 groupBy 的值不在 1.0 到 10.0 (如果是 R80 则是 10.3) 内，则序列数字会自动乘以 10。

E 序列是以 10 的 6 / 12 / 24 / 48 / 96 / 192 次方跟来推导的、带有一个特定误差的、在 1.0 到 10.0 之间的数字序列。

1-2-5 序列 表现与三值 Renard 序列一样。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

聚合阶段。计算上一聚合阶段输入到本阶段的记录数，输出一个记录，其中指定字段的值为记录数。

示例源码如下，请查看 pre > code 标签中的内容

<string> 是输出记录数的字段的名字，不能是空字符串，不能以 $ 开头，不能包含 . 字符。

count 阶段等同于 group + project 的操作：

示例源码如下，请查看 pre > code 标签中的内容

上述操作会输出一个包含 count 字段的记录。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

聚合阶段。将记录按照离给定点从近到远输出。

假设集合 attractions 有如下记录：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

聚合阶段。将输入记录按给定表达式分组，输出时每个记录代表一个分组，每个记录的 _id 是区分不同组的 key。输出记录中也可以包括累计值，将输出字段设为累计值即会从该分组中计算累计值。

使用group可以很方便的实现类似SQL的distinct功能

示例源码如下，请查看 pre > code 标签中的内容

_id 参数是必填的，如果填常量则只有一组。其他字段是可选的，都是累计值，用 $.sum 等累计器(const $ = db.command.aggregate)，但也可以使用其他表达式。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

可以给 _id 传入记录的方式按多个值分组。还是沿用上面的示例数据，按各个区域（region）获得相同最高分（score）的来分组，并求出各组虚拟币（coins）的总量：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回价格大于 20 的记录的最小的两个记录：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

聚合阶段。联表查询。与同个数据库下的一个指定的集合做 left outer join(左外连接)。对该阶段的每一个输入记录，lookup 会在该记录中增加一个数组字段，该数组是被联表中满足匹配条件的记录列表。lookup 会将连接后的结果输出给下个阶段。

将输入记录的一个字段和被连接集合的一个字段进行相等匹配时，采用以下定义：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果需要指定除相等匹配之外的连接条件，或指定多个相等匹配条件，或需要拼接被连接集合的子查询结果，那可以使用如下定义：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

以下聚合操作可以通过一个相等匹配条件连接 orders 和 books 集合，匹配的字段是 orders 集合的 book 字段和 books 集合的 title 字段：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

对数组字段应用相等匹配 假设 authors 集合有以下记录：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

以下操作获取作者信息及他们分别发表的书籍，使用了 lookup 操作匹配 authors 集合的 name 字段和 books 集合的 authors 数组字段：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

组合 mergeObjects 应用相等匹配

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

以下操作匹配 orders 的 book 字段和 books 的 title 字段，并将 books 匹配结果直接 merge 到 orders 记录中。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

以下操作连接 orders 和 books 集合，要求两个条件：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

在每条输出记录上加上一个数组字段，该数组字段的值是对 books 集合的一个查询语句的结果：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如需orders关联books，book再关联authors查询，可以在pipeline内再使用lookup

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

聚合阶段。根据条件过滤文档，并且把符合条件的文档传递给下一个流水线阶段。

支付宝云中，使用match管道过滤时，如果传入的参数是一个对象，将按照字段的值进行相等匹配，包含字段顺序。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

查询条件与普通查询一致，可以用普通查询操作符，注意 match 阶段和其他聚合阶段不同，不可使用数据库运算方法，只能使用查询操作符。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

这里的代码尝试找到所有 author 字段是 stark 的文章，那么匹配如下：

示例源码如下，请查看 pre > code 标签中的内容

match 过滤出文档后，还可以与其他流水线阶段配合使用。

比如下面这个例子，我们使用 group 进行搭配，计算 score 字段大于 80 的文档数量：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

聚合阶段。把指定的字段传递给下一个流水线，指定的字段可以是某个已经存在的字段，也可以是计算出来的新字段。

示例源码如下，请查看 pre > code 标签中的内容

_id 字段是默认包含在输出中的，除此之外其他任何字段，如果想要在输出中体现的话，必须在 project 中指定； 如果指定包含一个尚不存在的字段，那么 project 会忽略这个字段，不会加入到输出的文档中；

如果你在 project 中指定排除某个字段，那么其它字段都会体现在输出中； 如果指定排除的是非 _id 字段，那么在本次 project 中，不能再使用其它表达式；

你可以使用一些特殊的表达式加入新的字段，或重置某个已有字段。

有时有些字段处于多层嵌套的底层，我们可以使用点记法：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

假设我们有一个 articles 集合，其中含有以下文档：

示例源码如下，请查看 pre > code 标签中的内容

下面的代码使用 project，让输出只包含 _id、title 和 author 字段：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

_id 是默认包含在输出中的，如果不想要它，可以指定去除它：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

我们还可以指定在输出中去掉某个非 _id 字段，这样其它字段都会被输出：

示例源码如下，请查看 pre > code 标签中的内容

输出如下，相比输入，没有了 isbn 字段：

示例源码如下，请查看 pre > code 标签中的内容

假设我们有一个 students 集合，其中包含以下文档：

示例源码如下，请查看 pre > code 标签中的内容

下面的代码，我们使用 project，在输出中加入了一个新的字段 totalScore：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

假设我们有一个 points 集合，包含以下文档：

示例源码如下，请查看 pre > code 标签中的内容

下面的代码，我们使用 project，把 x 和 y 字段，放入到一个新的数组字段 coordinate 中：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

聚合阶段。指定一个已有字段作为输出的根节点，也可以指定一个计算出的新字段作为根节点。

示例源码如下，请查看 pre > code 标签中的内容

假设我们有一个 schools 集合，内容如下：

示例源码如下，请查看 pre > code 标签中的内容

下面的代码使用 replaceRoot，把 teachers 字段作为根节点输出：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

假设我们有一个 roles 集合，内容如下：

示例源码如下，请查看 pre > code 标签中的内容

下面的代码使用 replaceRoot，把 first_name 和 last_name 拼在一起：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

聚合阶段。随机从文档中选取指定数量的记录。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果现在进行抽奖活动，需要选出一名幸运用户。那么 sample 的调用方式如下：

示例源码如下，请查看 pre > code 标签中的内容

返回了随机选中的一个用户对应的记录，结果如下：

示例源码如下，请查看 pre > code 标签中的内容

聚合阶段。指定一个正整数，跳过对应数量的文档，输出剩下的文档。

示例源码如下，请查看 pre > code 标签中的内容

这段代码会跳过查找到的前 5 个文档，并且把剩余的文档输出。

聚合阶段。根据指定的字段，对输入的文档进行排序。

示例源码如下，请查看 pre > code 标签中的内容

假设我们有集合 articles，其中包含数据如下：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

上面的代码在 students 集合中进行聚合搜索，并且将结果排序，首先根据 age 字段降序排列，然后再根据 score 字段进行降序排列。

示例源码如下，请查看 pre > code 标签中的内容

聚合阶段。根据传入的表达式，将传入的集合进行分组（group）。然后计算不同组的数量，并且将这些组按照它们的数量进行排序，返回排序后的结果。

示例源码如下，请查看 pre > code 标签中的内容

表达式的形式是：$ + 指定字段。请注意：不要漏写 $ 符号。

示例源码如下，请查看 pre > code 标签中的内容

下面的代码就可以统计文章的分类信息，并且计算每个分类的数量。即对 category 字段执行 sortByCount 聚合操作。

示例源码如下，请查看 pre > code 标签中的内容

返回的结果如下所示：Web 分类下有2篇文章，Life 分类下有1篇文章。

示例源码如下，请查看 pre > code 标签中的内容

假设集合 passages 的记录如下：tags 字段对应的值是数组类型。

示例源码如下，请查看 pre > code 标签中的内容

如何统计文章的标签信息，并且计算每个标签的数量？因为 tags 字段对应的数组，所以需要借助 unwind 操作解构 tags 字段，然后再调用 sortByCount。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

聚合阶段。使用指定的数组字段中的每个元素，对文档进行拆分。拆分后，文档会从一个变为一个或多个，分别对应数组的每个元素。

使用指定的数组字段中的每个元素，对文档进行拆分。拆分后，文档会从一个变为一个或多个，分别对应数组的每个元素。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

假设我们有一个 products 集合，包含数据如下：

示例源码如下，请查看 pre > code 标签中的内容

我们根据 size 字段对这些文档进行拆分

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

我们根据 size 字段对文档进行拆分后，想要保留原数组索引在新的 index 字段中。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果想要在输出中保留 size 为空数组、null，或者 size 字段不存在的文档，可以使用 preserveNullAndEmptyArrays 参数

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (js):
```js
db.collection('scores').aggregate()
```

Example 2 (js):
```js
db.collection('scores').aggregate()
```

Example 3 (js):
```js
const db = uniCloud.database()
const collection = db.collection('test')
const aggregate = collection.aggregate() // 云函数实例复用时，此聚合实例也会复用，导致Bug
exports.main = async function(){
  const res = await aggregate.match({a:1}).end()
  return {res}
}
```

Example 4 (js):
```js
const db = uniCloud.database()
const collection = db.collection('test')
const aggregate = collection.aggregate() // 云函数实例复用时，此聚合实例也会复用，导致Bug
exports.main = async function(){
  const res = await aggregate.match({a:1}).end()
  return {res}
}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/schema2code.html

**Contents:**
- # schema2code代码生成系统
- # 快速上手schema2code生成“通讯录”
  - # 首先创建“带schema的通讯录”数据表
  - # schema2code
- # 生成页面控件的默认策略
- # label属性
- # component属性
- # group属性
- # 生成级联选择

DB Schema里有大量的信息，其实有了这些信息，前端将无需自己开发表单维护界面，uniCloud可以自动生成新增、修改、列表、详情的前端页面，以及admin端的列表、新增、修改、删除全套功能。

为强化表单的自定义性，DB Schema还扩展了label、componentForEdit、componentForShow、group、order等属性，以控制表单项在界面上的渲染控件。

schema2code不是简单的一键crud生成接口，它直接生成了可运行的页面。

schema2code代码生成系统功能包括：

表单校验工作，在前端和后端都需要做。在过去，这造成重复投入。

开发者修改DB Schema并保存后，云端的校验规则直接生效。

然后开发者需要把这套校验规则导入到前端项目中。即利用本功能。

DCloud提供了uni-forms前端组件，该组件的表单校验规范完全符合DB Schema中的校验规则，实现云端统一。uni-forms组件地址：https://ext.dcloud.net.cn/plugin?id=2773

成品演示地址:http://contacts-demo.dcloud.net.cn/

这里需要选择在前端表单页面出现的字段，无需用户在表单页面提交的字段（如create_date）不应勾选。

这里显示了完整的工程结构。点击右下角的“下载zip”可以把这个工程下载到本地。点击这里的每个文件，在右侧会出现文件相应的代码。

只有自动生成的文件会在右侧显示代码，components目录下的三方库不会在右侧显示代码。

根据DB Schema生成的表单页面，是基于uni-forms组件的，该组件地址：https://ext.dcloud.net.cn/plugin?id=2773

区域D. 扩展校验函数，每个函数是一个文件

区域E. 表单校验规则，和表名一致，每个表一个文件

在修改schema中的校验规则后，云端是直接生效的。前端部分则需要下载这个js文件到本地工程。

如果直接已经下载过，需要二次更新，也可以在右侧复制源码，增量添加到前端工程的校验规则中。

自动生成的表单页面，包括新建页面和编辑页面。这些页面均基于clientDB，可直接使用。

注意：需HBuilderX 3.0.5+ 支持

HBuilderX 3.1.15 schema2code 生成文件结构调整, 生成的 pages.json 改为 page_init.json，确认导入工程时自动合并到项目的 pages.json，page_init.json不会导入到工程中，仅在预览界面显示

HBuilderX 3.1.15 之前的版本 pages.json 导入时会覆盖用户工程中已有的 pages.json，导入确认时选择不导入该文件手动拷贝内容到 pages.json

如果生成uniCloud admin页面，生成的列表页（list），需自行配置【排序字段】和【模糊搜索字段】。语法参考JQL。

以uniCloud admin内置页面【用户列表页】为例，要实现列表按注册时间排倒叙，要在列表上方的搜索框搜索，需在生成的list.vue页面的script区域修改如下配置：

示例源码如下，请查看 pre > code 标签中的内容

schema2code是一个代码辅助生成工具。

DB Schema配置的字段，在生成页面时使用什么组件渲染？决定关系如下：

schema2code作为一个插件，有单独的版本号，详见

可以看到schema2code使用了不少含有-data-中间关键字的组件，这种组件称为datacom组件 ， 它是一种可以包含数据的组件，并基于clientDB实现了云端数据的直接对接。详见

在uni-forms组件 中，每个表单项都被包裹在uni-forms-item中，该子组件可设置label，即，在表单项如输入框前面或上面放置一个说明性名词。

在DB Schema的label属性中设置值后，生成前端表单页面时即可自动给uni-forms-item的label属性赋值。

如果未设置label属性，但配置了title属性，生成前端表单页面时会取title作为前端的label。

定义该字段在表单中使用什么样的组件进行渲染，可设置前端的组件名和初始属性。

这里的表单，指的是数据维护表单，比如新建记录或修改记录的表单。

生成的所有表单项，都在uni-forms组件 下。

示例源码如下，请查看 pre > code 标签中的内容

将多个表单项合并在一个分组里显示。前端渲染时，group相同的表单项会自动合并在一个uni-group组件中，不同分组的表单项之间有间隔。该组件详见：https://ext.dcloud.net.cn/plugin?id=3281

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

在这个业务里涉及2个表，一个是用户的地址信息表uni-id-address ，一个是候选的省市区数据表opendb-city-china 。

在用户地址信息表的schema配置enumType和enum。如下：

用户地址表（完整的opendb表为uni-id-address ，以下略做简化）

示例源码如下，请查看 pre > code 标签中的内容

省市区数据表 opendb-city-china 的schema如下。树形数据查询另有详细文档，详见

示例源码如下，请查看 pre > code 标签中的内容

这2个表都是opendb表，在uniCloud web控制台新建表时可以选择。opendb-city-china表自带全国省市区数据。

在web控制台的 用户地址表，选择表结构schema，点schema2code生成页面，在生成的代码中会使用多级联选择组件 <uni-data-picker>，效果是懒加载的，选择省后，会根据省的选择去拉取市的数据。

<uni-data-picker> 组件的文档另见：https://ext.dcloud.net.cn/plugin?id=3796

**Examples:**

Example 1 (javascript):
```javascript
const dbOrderBy = 'register_date desc' // 排序字段，asc(升序)、desc(降序)
const dbSearchFields = ['username', 'role_name', 'mobile', 'email'] // 模糊搜索字段，支持模糊搜索的字段列表
```

Example 2 (javascript):
```javascript
const dbOrderBy = 'register_date desc' // 排序字段，asc(升序)、desc(降序)
const dbSearchFields = ['username', 'role_name', 'mobile', 'email'] // 模糊搜索字段，支持模糊搜索的字段列表
```

Example 3 (json):
```json
{
  "bsonType": "object",
  "required": ["name", "nickname"],
  "permission": {
    "read": false,
    "create": false,
    "update": false,
    "delete": false
  },
  "properties": {
    "_id": {
      "description": "存储文档 ID（用户 ID），系统自动生成"
    },
    "name": {
      "bsonType": "string",
      "label": "姓名",
      "minLength": 2,
      "maxLength": 10,
      "errorMessage": {
        "required": "{label}必填",
        "minLength": "{label}不能小于{minLength}个字符"
      },
      "permission": {
        "read": false,
        "write": false
      },
      "component": {
        "name": "input",
        "props": {
          "placeholder": "请输入姓名"
        }
      }
    },
    "nickname": {
      "bsonType": "string",
      "description": "用户昵称",
      "label": "昵称",
      "errorMessage": "{label}无效",
      "component": {
        "name": "input",
        "props": {
          "placeholder": "请输入昵称"
        }
      }
    },
    "hobby": {
      "bsonType": "array",
      "description": "爱好",
      "label": "爱好",
      "enum": [
        {
          "text": "游泳",
          "value": 1
        },
        {
          "text": "骑行",
          "value": 2
        },
        {
          "text": "音乐",
          "value": 3
        },
        {
          "text": "美术",
          "value": 4
        }
      ]
    },
    "gender": {
      "bsonType": "int",
      "description": "用户性别：0 未知 1 男性 2 女性",
      "label": "性别",
      "enum": [{
        "text": "未知",
        "value": 0
      }, {
        "text": "男",
        "value": 1
      }, {
        "text": "女",
        "value": 2
      }],
      "errorMessage": "{label}无效"
    },
    "email": {
      "bsonType": "string",
      "description": "邮箱地址",
      "format": "email",
      "label": "邮箱",
      "errorMessage": "{label}无效"
    },
    "language": {
      "bsonType": "string",
      "label": "自定义children",
      "component": {
        "name": "select",
        "children": "<option value=\"{value}\">{label}</option>",
        "childrenData": [{"label": "中文简体", "value": "zh-cn"}]
      }
    }
  }
}
```

Example 4 (json):
```json
{
  "bsonType": "object",
  "required": ["name", "nickname"],
  "permission": {
    "read": false,
    "create": false,
    "update": false,
    "delete": false
  },
  "properties": {
    "_id": {
      "description": "存储文档 ID（用户 ID），系统自动生成"
    },
    "name": {
      "bsonType": "string",
      "label": "姓名",
      "minLength": 2,
      "maxLength": 10,
      "errorMessage": {
        "required": "{label}必填",
        "minLength": "{label}不能小于{minLength}个字符"
      },
      "permission": {
        "read": false,
        "write": false
      },
      "component": {
        "name": "input",
        "props": {
          "placeholder": "请输入姓名"
        }
      }
    },
    "nickname": {
      "bsonType": "string",
      "description": "用户昵称",
      "label": "昵称",
      "errorMessage": "{label}无效",
      "component": {
        "name": "input",
        "props": {
          "placeholder": "请输入昵称"
        }
      }
    },
    "hobby": {
      "bsonType": "array",
      "description": "爱好",
      "label": "爱好",
      "enum": [
        {
          "text": "游泳",
          "value": 1
        },
        {
          "text": "骑行",
          "value": 2
        },
        {
          "text": "音乐",
          "value": 3
        },
        {
          "text": "美术",
          "value": 4
        }
      ]
    },
    "gender": {
      "bsonType": "int",
      "description": "用户性别：0 未知 1 男性 2 女性",
      "label": "性别",
      "enum": [{
        "text": "未知",
        "value": 0
      }, {
        "text": "男",
        "value": 1
      }, {
        "text": "女",
        "value": 2
      }],
      "errorMessage": "{label}无效"
    },
    "email": {
      "bsonType": "string",
      "description": "邮箱地址",
      "format": "email",
      "label": "邮箱",
      "errorMessage": "{label}无效"
    },
    "language": {
      "bsonType": "string",
      "label": "自定义children",
      "component": {
        "name": "select",
        "children": "<option value=\"{value}\">{label}</option>",
        "childrenData": [{"label": "中文简体", "value": "zh-cn"}]
      }
    }
  }
}
```

---

## # 云数据库操作符

**URL:** https://doc.dcloud.net.cn/uniCloud/cf-database-dbcmd.html

**Contents:**
- # 云数据库操作符
- # 查询·逻辑操作符
  - # and
    - # 使用说明
    - # 调用风格
  - # or
    - # 字段值的或操作
    - # 跨字段的或操作
    - # 调用风格
  - # not

查询操作符，用于表示逻辑 "与" 的关系，表示需同时满足多个查询筛选条件

此时需传入多个查询条件，表示需同时满足提供的多个完整查询条件

示例源码如下，请查看 pre > code 标签中的内容

但以上用 and 组成的查询条件是不必要的，因为传入的对象的各字段隐式组成了 “与” 的关系，上述条件等价于下方更简洁的写法：

示例源码如下，请查看 pre > code 标签中的内容

通常需要显示使用 and 是用在有跨字段或操作的时候

需传入多个查询操作符或常量，表示字段需满足或匹配给定的条件。

如以下用前置写法的方式表示 "progress 字段值大于 50 且小于 100"

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

注意 Command 默认也可以直接链式调用其他 Command，默认表示多个 Command 的与操作，因此上述代码还可以精简为：

示例源码如下，请查看 pre > code 标签中的内容

方法接收两种传参方式，一是传入一个数组参数，二是传入多个参数，效果一样。

示例源码如下，请查看 pre > code 标签中的内容

查询操作符，用于表示逻辑 "或" 的关系，表示需同时满足多个查询筛选条件。或指令有两种用法，一是可以进行字段值的 “或” 操作，二是也可以进行跨字段的 “或” 操作。

字段值的 “或” 操作指的是指定一个字段值为多个值之一即可。

如筛选出进度大于 80 或小于 20 的 todo：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

跨字段的 “或” 操作指条件 “或”，相当于可以传入多个 where 语句，满足其中一个即可。

如筛选出进度大于 80 或已标为已完成的 todo：

示例源码如下，请查看 pre > code 标签中的内容

方法接收两种传参方式，一是传入一个数组参数，二是传入多个参数，效果一样。

示例源码如下，请查看 pre > code 标签中的内容

查询操作符，用于表示逻辑 "非" 的关系，表示需不满足指定的条件。

示例源码如下，请查看 pre > code 标签中的内容

not 也可搭配其他逻辑指令使用，包括 and, or, nor, not，如 or：

示例源码如下，请查看 pre > code 标签中的内容

查询操作符，用于表示逻辑 "都不" 的关系，表示需不满足指定的所有条件。如果记录中没有对应的字段，则默认满足条件。

筛选出进度既不小于20又不大于80的 todo ：

示例源码如下，请查看 pre > code 标签中的内容

以上同时会筛选出不存在 progress 字段的记录，如果要要求 progress 字段存在，可以用 exists 指令：

示例源码如下，请查看 pre > code 标签中的内容

筛选出 progress 不小于 20 且 tags 数组不包含 miniprogram 字符串的记录：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

方法接收两种传参方式，一是传入一个数组参数，二是传入多个参数，效果一样。

示例源码如下，请查看 pre > code 标签中的内容

查询筛选条件，表示字段等于某个值。eq 指令接受一个字面量 (literal)，可以是 number, boolean, string, object, array, Date。

比如筛选出所有自己发表的文章，除了用传对象的方式：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

注意 eq 指令比对象的方式有更大的灵活性，可以用于表示字段等于某个对象的情况，比如：

示例源码如下，请查看 pre > code 标签中的内容

查询筛选条件，表示字段不等于某个值。eq 指令接受一个字面量 (literal)，可以是 number, boolean, string, object, array, Date。

查询筛选操作符，表示需小于指定值。可以传入 Date 对象用于进行日期比较。

示例源码如下，请查看 pre > code 标签中的内容

查询筛选操作符，表示需小于或等于指定值。可以传入 Date 对象用于进行日期比较。

示例源码如下，请查看 pre > code 标签中的内容

查询筛选操作符，表示需大于指定值。可以传入 Date 对象用于进行日期比较。

示例源码如下，请查看 pre > code 标签中的内容

查询筛选操作符，表示需大于或等于指定值。可以传入 Date 对象用于进行日期比较。

示例源码如下，请查看 pre > code 标签中的内容

查询筛选操作符，表示要求值在给定的数组内。

示例源码如下，请查看 pre > code 标签中的内容

查询筛选操作符，表示要求值不在给定的数组内。

找出进度不是 0 或 100 的 todo

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

查询筛选操作符，给定除数 divisor 和余数 remainder，要求字段作为被除数时 value % divisor = remainder。

示例源码如下，请查看 pre > code 标签中的内容

数组查询操作符。用于数组字段的查询筛选条件，要求数组字段中包含给定数组的所有元素。

找出 tags 数组字段同时包含 cloud 和 database 的记录

示例源码如下，请查看 pre > code 标签中的内容

如果数组元素是对象，则可以用 dbCmd.elemMatch 匹配对象的部分字段

示例源码如下，请查看 pre > code 标签中的内容

找出数组字段中至少同时包含一个满足 “area 大于 100 且 age 小于 2” 的元素和一个满足 “type 为 mall 且 age 大于 5” 的元素

示例源码如下，请查看 pre > code 标签中的内容

用于数组字段的查询筛选条件，要求数组中包含至少一个满足 elemMatch 给定的所有条件的元素

示例源码如下，请查看 pre > code 标签中的内容

找出 places 数组字段中至少同时包含一个满足 “area 大于 100 且 age 小于 2” 的元素

示例源码如下，请查看 pre > code 标签中的内容

注意*：如果不使用 elemMatch 而直接如下指定条件，则表示的是 places 数组字段中至少有一个元素的 area 字段大于 100 且 places 数组字段中至少有一个元素的 age 字段小于 2：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

找出 scores 数组字段中至少同时包含一个满足 “大于 80 且小于 100” 的元素

示例源码如下，请查看 pre > code 标签中的内容

更新操作符，用于数组字段的查询筛选条件，要求数组长度为给定值

找出 tags 数组字段长度为 2 的所有记录

示例源码如下，请查看 pre > code 标签中的内容

按从近到远的顺序，找出字段值在给定点的附近的记录。

找出离给定位置 1 公里到 5 公里范围内的记录

示例源码如下，请查看 pre > code 标签中的内容

找出字段值在指定区域内的记录，无排序。指定的区域必须是多边形（Polygon）或多边形集合（MultiPolygon）。

示例源码如下，请查看 pre > code 标签中的内容

可以不用 geometry 而用 centerSphere 构建一个圆形。

centerSphere 对应的值的定义是：[ [经度, 纬度], 半径 ]

半径需以弧度计，比如需要 10km 的半径，则用距离除以地球半径 6378.1km 得出的数字。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

查询操作符，用于在查询语句中使用聚合表达式，方法接收一个参数，该参数必须为聚合表达式

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

假设价格小于等于 10 的打 8 折，大于 10 的打 5 折，让数据库查询返回打折后价格小于等于 8 的记录：

示例源码如下，请查看 pre > code 标签中的内容

这种方法相比传入纯 JS 对象的好处是能够指定字段等于一个对象

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

多个用户同时写，对数据库来说都是将字段自增，不会有后来者覆写前者的情况

示例源码如下，请查看 pre > code 标签中的内容

更新操作符，原子操作，用于指示字段自乘某个值

多个用户同时写，对数据库来说都是将字段自乘，不会有后来者覆写前者的情况

示例源码如下，请查看 pre > code 标签中的内容

更新操作符，给定一个值，只有该值小于字段当前值才进行更新。

如果字段 progress > 50，则更新到 50

示例源码如下，请查看 pre > code 标签中的内容

更新操作符，给定一个值，只有该值大于字段当前值才进行更新。

如果字段 progress < 50，则更新到 50

示例源码如下，请查看 pre > code 标签中的内容

更新操作符，字段重命名。如果需要对嵌套深层的字段做重命名，需要用点路径表示法。不能对嵌套在数组里的对象的字段进行重命名。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

数组更新操作符。对一个值为数组的字段，往数组添加一个或多个值。或字段原为空，则创建该字段并设数组为传入值。

非负数代表从数组开始位置数的位置，从 0 开始计。如果数值大于等于数组长度，则视为在尾部添加。负数代表从数组尾部倒数的位置，比如 -1 就代表倒数第二个元素的位置。如果负数数值的绝对值大于等于数组长度，则视为从数组头部添加。

要求必须同时有 each 参数存在。给定 1 代表升序，-1 代表降序。

如果数组元素是记录，则用 { <字段>: 1 | -1 } 的格式表示根据记录中的什么字段做升降序排序。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果字段是对象数组，可以如下根据元素对象里的字段进行排序：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

数组更新操作符，对一个值为数组的字段，将数组尾部元素删除，仅可以删除末尾一个

示例源码如下，请查看 pre > code 标签中的内容

数组更新操作符，对一个值为数组的字段，往数组头部添加一个或多个值。或字段原为空，则创建该字段并设数组为传入值。

示例源码如下，请查看 pre > code 标签中的内容

数组更新操作符，对一个值为数组的字段，将数组头部元素删除。

示例源码如下，请查看 pre > code 标签中的内容

数组更新操作符。给定一个值或一个查询条件，将数组中所有匹配给定值或查询条件的元素都移除掉。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

假设有字段 places 数组中的元素结构如下

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

假设有字段 cities 数组中的元素结构如下

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

可用 elemMatch 匹配嵌套在对象数组里面的对象数组字段 places

示例源码如下，请查看 pre > code 标签中的内容

数组更新操作符。给定一个值或一个查询条件，将数组中所有匹配给定值的元素都移除掉。跟 pull 的差别在于只能指定常量值、传入的是数组。

从 tags 中移除所有 database 和 cloud 字符串

示例源码如下，请查看 pre > code 标签中的内容

数组更新操作符。原子操作。给定一个或多个元素，除非数组中已存在该元素，否则添加进数组。

如果 tags 数组中不包含 database，添加进去

示例源码如下，请查看 pre > code 标签中的内容

需传入一个对象，其中有一个字段 each，其值为数组，每个元素就是要添加的元素

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (js):
```js
const dbCmd = db.command
let res = await db.collection('todo').where(dbCmd.and([
  {
    progress: dbCmd.gt(50)
  },
  {
    tags: 'cloud'
  }
])).get()
```

Example 2 (js):
```js
const dbCmd = db.command
let res = await db.collection('todo').where(dbCmd.and([
  {
    progress: dbCmd.gt(50)
  },
  {
    tags: 'cloud'
  }
])).get()
```

Example 3 (js):
```js
const dbCmd = db.command
let res = await db.collection('todo').where({
  progress: dbCmd.gt(50),
  tags: 'cloud'
}).get()
```

Example 4 (js):
```js
const dbCmd = db.command
let res = await db.collection('todo').where({
  progress: dbCmd.gt(50),
  tags: 'cloud'
}).get()
```

---

## # 云数据库聚合操作

**URL:** https://doc.dcloud.net.cn/uniCloud/cf-database-aggregate.html

**Contents:**
- # 云数据库聚合操作
- # 聚合表达式
- # addFields
- # bucket
- # bucketAuto
- # count
- # geoNear
- # group
- # limit
- # lookup

有时候我们需要对数据进行分析操作，比如一些统计操作、联表查询等，这个时候简单的查询操作就搞不定这些需求，因此就需要使用聚合操作来完成。

示例源码如下，请查看 pre > code 标签中的内容

云函数中使用时切勿复用aggregate实例，容易引发Bug。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

表达式可以是字段路径、常量、或数据库运算方法。表达式可以嵌套表达式。

表达式用字段路径表示法来指定记录中的字段。字段路径的表示由一个 $ 符号加上字段名或嵌套字段名。嵌套字段名用点将嵌套的各级字段连接起来。如 $profile 就表示 profile 的字段路径，$profile.name 就表示 profile.name 的字段路径（profile 字段中嵌套的 name 字段）。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

常量可以是任意类型。默认情况下 $ 开头的字符串都会被当做字段路径处理，如果想要避免这种行为，使用 db.command.aggregate.literal 声明为常量。

聚合阶段。添加新字段到输出的记录。经过 addFields 聚合阶段，输出的所有记录中除了输入时带有的字段外，还将带有 addFields 指定的字段。

addFields 等同于同时指定了所有已有字段和新增字段的 project 阶段。

示例源码如下，请查看 pre > code 标签中的内容

addFields 可指定多个新字段，每个新字段的值由使用的表达式决定。

如果指定的新字段与原有字段重名，则新字段的值会覆盖原有字段的值。注意 addFields 不能用来给数组字段添加元素。

示例源码如下，请查看 pre > code 标签中的内容

应用两次 addFields，第一次增加两个字段分别为 homework 和 quiz 的和值，第二次增加一个字段再基于上两个和值求一次和值。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

可以用点表示法在嵌套记录里增加字段。假设 vehicles 集合含有如下记录：

示例源码如下，请查看 pre > code 标签中的内容

可以用如下操作在 specs 字段下增加一个新的字段 fuel_type，值都设为固定字符串 unleaded：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

可以通过 $ 加字段名组成的字符串作为值的表达式来设置字段的值为另一个字段的值。

同样用上一个集合示例，可以用如下操作添加一个字段 vehicle_type，将其值设置为 type 字段的值：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

聚合阶段。将输入记录根据给定的条件和边界划分成不同的组，每组即一个 bucket。

每组分别作为一个记录输出，包含一个以下界为值的 _id 字段和一个以组中记录数为值的 count 字段。count 在没有指定 output 的时候是默认输出的。

bucket 只会在组内有至少一个记录的时候输出。

示例源码如下，请查看 pre > code 标签中的内容

groupBy 是一个用以决定分组的表达式，会应用在各个输入记录上。可以用 $ 前缀加上要用以分组的字段路径来作为表达式。除非用 default 指定了默认值，否则每个记录都需要包含指定的字段，且字段值必须在 boundaries 指定的范围之内。

boundaries 是一个数组，每个元素分别是每组的下界。必须至少指定两个边界值。数组值必须是同类型递增的值。

default 可选，指定之后，没有进入任何分组的记录将都进入一个默认分组，这个分组记录的 _id 即由 default 决定。default 的值必须小于 boundaries 中的最小值或大于等于其中的最大值。default 的值可以与 boundaries 元素值类型不同。

output 可选，用以决定输出记录除了 _id 外还要包含哪些字段，各个字段的值必须用累加器表达式指定。当 output 指定时，默认的 count 是不会被默认输出的，必须手动指定：

示例源码如下，请查看 pre > code 标签中的内容

使用 bucket 需要满足以下至少一个条件，否则会抛出错误：

每一个输入记录应用 groupBy 表达式获取的值都必须是一个在 boundaries 内的值

指定一个 default 值，该值在 boundaries 以外，或与 boundaries 元素的值不同的类型。

示例源码如下，请查看 pre > code 标签中的内容

对上述记录进行分组，将 [0, 50) 分为一组，[50, 100) 分为一组，其他分为一组：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

聚合阶段。将输入记录根据给定的条件划分成不同的组，每组即一个 bucket。与 bucket 的其中一个不同之处在于无需指定 boundaries，bucketAuto 会自动尝试将记录尽可能平均的分散到每组中。

API 说明 每组分别作为一个记录输出，包含一个以包含组中最大值和最小值两个字段的对象为值的 _id 字段和一个以组中记录数为值的 count 字段。count 在没有指定 output 的时候是默认输出的。

示例源码如下，请查看 pre > code 标签中的内容

groupBy 是一个用以决定分组的表达式，会应用在各个输入记录上。可以用 $ 前缀加上要用以分组的字段路径来作为表达式。除非用 default 指定了默认值，否则每个记录都需要包含指定的字段，且字段值必须在 boundaries 指定的范围之内。

buckets 是一个用于指定划分组数的正整数。

granularity 是可选枚举值字符串，用于保证自动计算出的边界符合给定的规则。这个字段仅可在所有 groupBy 值都是数字并且没有 NaN 的情况下使用。枚举值包括：R5、R10、R20、R40、R80、1-2-5、E6、E12、E24、E48、E96、E192、POWERSOF2。

output 可选，用以决定输出记录除了 _id 外还要包含哪些字段，各个字段的值必须用累加器表达式指定。当 output 指定时，默认的 count 是不会被默认输出的，必须手动指定：

示例源码如下，请查看 pre > code 标签中的内容

在以下情况中，输出的分组可能会小于给定的组数：

granularity 用于保证边界值属于一个给定的数字序列。

Renard 序列是以 10 的 5 / 10 / 20 / 40 / 80 次方根来推导的、在 1.0 到 10.0 (如果是 R80 则是 10.3) 之间的数字序列。

设置 granularity 为 R5 / R10 / R20 / R40 / R80 就把边界值限定在序列内。如果 groupBy 的值不在 1.0 到 10.0 (如果是 R80 则是 10.3) 内，则序列数字会自动乘以 10。

E 序列是以 10 的 6 / 12 / 24 / 48 / 96 / 192 次方跟来推导的、带有一个特定误差的、在 1.0 到 10.0 之间的数字序列。

1-2-5 序列 表现与三值 Renard 序列一样。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

聚合阶段。计算上一聚合阶段输入到本阶段的记录数，输出一个记录，其中指定字段的值为记录数。

示例源码如下，请查看 pre > code 标签中的内容

<string> 是输出记录数的字段的名字，不能是空字符串，不能以 $ 开头，不能包含 . 字符。

count 阶段等同于 group + project 的操作：

示例源码如下，请查看 pre > code 标签中的内容

上述操作会输出一个包含 count 字段的记录。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

聚合阶段。将记录按照离给定点从近到远输出。

假设集合 attractions 有如下记录：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

聚合阶段。将输入记录按给定表达式分组，输出时每个记录代表一个分组，每个记录的 _id 是区分不同组的 key。输出记录中也可以包括累计值，将输出字段设为累计值即会从该分组中计算累计值。

使用group可以很方便的实现类似SQL的distinct功能

示例源码如下，请查看 pre > code 标签中的内容

_id 参数是必填的，如果填常量则只有一组。其他字段是可选的，都是累计值，用 $.sum 等累计器(const $ = db.command.aggregate)，但也可以使用其他表达式。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

可以给 _id 传入记录的方式按多个值分组。还是沿用上面的示例数据，按各个区域（region）获得相同最高分（score）的来分组，并求出各组虚拟币（coins）的总量：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回价格大于 20 的记录的最小的两个记录：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

聚合阶段。联表查询。与同个数据库下的一个指定的集合做 left outer join(左外连接)。对该阶段的每一个输入记录，lookup 会在该记录中增加一个数组字段，该数组是被联表中满足匹配条件的记录列表。lookup 会将连接后的结果输出给下个阶段。

将输入记录的一个字段和被连接集合的一个字段进行相等匹配时，采用以下定义：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果需要指定除相等匹配之外的连接条件，或指定多个相等匹配条件，或需要拼接被连接集合的子查询结果，那可以使用如下定义：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

以下聚合操作可以通过一个相等匹配条件连接 orders 和 books 集合，匹配的字段是 orders 集合的 book 字段和 books 集合的 title 字段：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

对数组字段应用相等匹配 假设 authors 集合有以下记录：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

以下操作获取作者信息及他们分别发表的书籍，使用了 lookup 操作匹配 authors 集合的 name 字段和 books 集合的 authors 数组字段：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

组合 mergeObjects 应用相等匹配

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

以下操作匹配 orders 的 book 字段和 books 的 title 字段，并将 books 匹配结果直接 merge 到 orders 记录中。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

以下操作连接 orders 和 books 集合，要求两个条件：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

在每条输出记录上加上一个数组字段，该数组字段的值是对 books 集合的一个查询语句的结果：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如需orders关联books，book再关联authors查询，可以在pipeline内再使用lookup

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

聚合阶段。根据条件过滤文档，并且把符合条件的文档传递给下一个流水线阶段。

支付宝云中，使用match管道过滤时，如果传入的参数是一个对象，将按照字段的值进行相等匹配，包含字段顺序。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

查询条件与普通查询一致，可以用普通查询操作符，注意 match 阶段和其他聚合阶段不同，不可使用数据库运算方法，只能使用查询操作符。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

这里的代码尝试找到所有 author 字段是 stark 的文章，那么匹配如下：

示例源码如下，请查看 pre > code 标签中的内容

match 过滤出文档后，还可以与其他流水线阶段配合使用。

比如下面这个例子，我们使用 group 进行搭配，计算 score 字段大于 80 的文档数量：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

聚合阶段。把指定的字段传递给下一个流水线，指定的字段可以是某个已经存在的字段，也可以是计算出来的新字段。

示例源码如下，请查看 pre > code 标签中的内容

_id 字段是默认包含在输出中的，除此之外其他任何字段，如果想要在输出中体现的话，必须在 project 中指定； 如果指定包含一个尚不存在的字段，那么 project 会忽略这个字段，不会加入到输出的文档中；

如果你在 project 中指定排除某个字段，那么其它字段都会体现在输出中； 如果指定排除的是非 _id 字段，那么在本次 project 中，不能再使用其它表达式；

你可以使用一些特殊的表达式加入新的字段，或重置某个已有字段。

有时有些字段处于多层嵌套的底层，我们可以使用点记法：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

假设我们有一个 articles 集合，其中含有以下文档：

示例源码如下，请查看 pre > code 标签中的内容

下面的代码使用 project，让输出只包含 _id、title 和 author 字段：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

_id 是默认包含在输出中的，如果不想要它，可以指定去除它：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

我们还可以指定在输出中去掉某个非 _id 字段，这样其它字段都会被输出：

示例源码如下，请查看 pre > code 标签中的内容

输出如下，相比输入，没有了 isbn 字段：

示例源码如下，请查看 pre > code 标签中的内容

假设我们有一个 students 集合，其中包含以下文档：

示例源码如下，请查看 pre > code 标签中的内容

下面的代码，我们使用 project，在输出中加入了一个新的字段 totalScore：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

假设我们有一个 points 集合，包含以下文档：

示例源码如下，请查看 pre > code 标签中的内容

下面的代码，我们使用 project，把 x 和 y 字段，放入到一个新的数组字段 coordinate 中：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

聚合阶段。指定一个已有字段作为输出的根节点，也可以指定一个计算出的新字段作为根节点。

示例源码如下，请查看 pre > code 标签中的内容

假设我们有一个 schools 集合，内容如下：

示例源码如下，请查看 pre > code 标签中的内容

下面的代码使用 replaceRoot，把 teachers 字段作为根节点输出：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

假设我们有一个 roles 集合，内容如下：

示例源码如下，请查看 pre > code 标签中的内容

下面的代码使用 replaceRoot，把 first_name 和 last_name 拼在一起：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

聚合阶段。随机从文档中选取指定数量的记录。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果现在进行抽奖活动，需要选出一名幸运用户。那么 sample 的调用方式如下：

示例源码如下，请查看 pre > code 标签中的内容

返回了随机选中的一个用户对应的记录，结果如下：

示例源码如下，请查看 pre > code 标签中的内容

聚合阶段。指定一个正整数，跳过对应数量的文档，输出剩下的文档。

示例源码如下，请查看 pre > code 标签中的内容

这段代码会跳过查找到的前 5 个文档，并且把剩余的文档输出。

聚合阶段。根据指定的字段，对输入的文档进行排序。

示例源码如下，请查看 pre > code 标签中的内容

假设我们有集合 articles，其中包含数据如下：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

上面的代码在 students 集合中进行聚合搜索，并且将结果排序，首先根据 age 字段降序排列，然后再根据 score 字段进行降序排列。

示例源码如下，请查看 pre > code 标签中的内容

聚合阶段。根据传入的表达式，将传入的集合进行分组（group）。然后计算不同组的数量，并且将这些组按照它们的数量进行排序，返回排序后的结果。

示例源码如下，请查看 pre > code 标签中的内容

表达式的形式是：$ + 指定字段。请注意：不要漏写 $ 符号。

示例源码如下，请查看 pre > code 标签中的内容

下面的代码就可以统计文章的分类信息，并且计算每个分类的数量。即对 category 字段执行 sortByCount 聚合操作。

示例源码如下，请查看 pre > code 标签中的内容

返回的结果如下所示：Web 分类下有2篇文章，Life 分类下有1篇文章。

示例源码如下，请查看 pre > code 标签中的内容

假设集合 passages 的记录如下：tags 字段对应的值是数组类型。

示例源码如下，请查看 pre > code 标签中的内容

如何统计文章的标签信息，并且计算每个标签的数量？因为 tags 字段对应的数组，所以需要借助 unwind 操作解构 tags 字段，然后再调用 sortByCount。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

聚合阶段。使用指定的数组字段中的每个元素，对文档进行拆分。拆分后，文档会从一个变为一个或多个，分别对应数组的每个元素。

使用指定的数组字段中的每个元素，对文档进行拆分。拆分后，文档会从一个变为一个或多个，分别对应数组的每个元素。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

假设我们有一个 products 集合，包含数据如下：

示例源码如下，请查看 pre > code 标签中的内容

我们根据 size 字段对这些文档进行拆分

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

我们根据 size 字段对文档进行拆分后，想要保留原数组索引在新的 index 字段中。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果想要在输出中保留 size 为空数组、null，或者 size 字段不存在的文档，可以使用 preserveNullAndEmptyArrays 参数

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (js):
```js
db.collection('scores').aggregate()
```

Example 2 (js):
```js
db.collection('scores').aggregate()
```

Example 3 (js):
```js
const db = uniCloud.database()
const collection = db.collection('test')
const aggregate = collection.aggregate() // 云函数实例复用时，此聚合实例也会复用，导致Bug
exports.main = async function(){
  const res = await aggregate.match({a:1}).end()
  return {res}
}
```

Example 4 (js):
```js
const db = uniCloud.database()
const collection = db.collection('test')
const aggregate = collection.aggregate() // 云函数实例复用时，此聚合实例也会复用，导致Bug
exports.main = async function(){
  const res = await aggregate.match({a:1}).end()
  return {res}
}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-ad-admin.html

**Contents:**
- # uni-ad-admin 插件概述
- # 安装部署
  - # 下载插件
  - # 注册菜单
  - # 上传 schema
  - # 配置签名秘钥
  - # 上传云函数
- # 收益数据同步
- # 插件源码解读
  - # 表结构

uni-ad-admin 是基于uni-admin 的uni-ad插件。

uni-ad-admin主要包括两个功能：

uni-ad-admin是开源的，你可以自由定制，比如：

前往插件市场 ， 找到 uni-ad-admin 插件，点击 下载插件并导入HBuilderX ，在 HBuilderX 中选择对应的 uni-admin项目，HBuilderX会自动完成插件下载及文件合并。

uni-ad-admin 插件新增的文件主要包括：

在HBuilderX中找到 opendb-admin-menus.init_data.json 文件，右键 初始化云数据库数据，可完成左侧导航菜单的注册。

如果你只有国内广告，没有海外广告，可在opendb-admin-menus.init_data.json文件中删除如下海外广告菜单后，再右键初始化云数据库数据。

示例源码如下，请查看 pre > code 标签中的内容

schema 位于 uniCloud/database 目录下，在 database 目录右键点击 上传所有DB Schema 菜单，将 schema 上传到云端服务空间。

为保证数据安全，数据从uni-ad云端同步到你的服务空间时，会使用秘钥加密传输，该秘钥需你自己配置。

配置文件：uniCloud/cloudfunctions/uni-ad-admin-receiver/config/config.json

在HBuilderX中，选择uniCloud/cloudfunctions/uni-ad-admin-receiver，右键上传部署。

登录uni-ad控制台 ，在右上角点击 uni-ad-admin 按钮，在弹出框中选择已部署含uni-ad-admin插件的uni-admin项目空间：

注意：secret是数据同步过程中的加密秘钥，务必和uniCloud/cloudfunctions/uni-ad-admin-receiver/config/config.json文件中配置的scrert保持一致。

如果你的原服务空间过期或其它原因需要变更收益数据的服务空间，则需再次登录uni-ad控制台 ，点击右上角 uni-ad-admin 按钮，在弹出对话框中选择新的服务空间即可。

你也可以在该弹出框中，点击左下角的关闭收益同步按钮，关闭该项功能。

在uni-ad-admin的应用收益详情中，可查看数据同步日志。如有同步失败的，可点击重新同步。

uni-ad-admin插件包含4个数据表：

uni-ad-adp-revenues收益数据，广告位维度

uni-ad-app-revenues日汇总收益表

uni-ad-sync-logs数据同步日志表

计算公式：CPM = 总收益 / 展示量 * 1000

下方仅展示 uni-ad-admin 插件相关的文件夹及文件。

示例源码如下，请查看 pre > code 标签中的内容

1. 申请数据同步后，何时可以查看报表数据 ？

答：数据同步服务每日下午3点启动，如您在下午3点后申请，在次日下午3点才会启动同步。

答：数据同步和 uni-ad 后台一样，今日出昨日的预估收益。

3. 子账号需要赋予哪些表的权限才能正常查看uni-ad统计？

第一步：添加用户角色权限 1、去权限管理添加一个权限id为： READ_UNI_AD 的权限 2、去角色管理添加一个角色id为： READ_UNI_AD 的角色 3、去用户管理赋予子账号角色 READ_UNI_AD 角色

第二步：给相关的表设置read权限 涉及表如下： 1、uni-ad-sync-logs 2、uni-ad-positions 3、uni-ad-position-revenues 4、uni-ad-day-revenues 5、opendb-app-list

需要赋予上面的表的 read 权限全部设置为

示例源码如下，请查看 pre > code 标签中的内容

第三步：前往菜单管理，对每一个uni-ad统计的页面（包含子页面）设置下权限 READ_UNI_AD（菜单只有拥有对应权限才会显示）

**Examples:**

Example 1 (json):
```json
[	
	{
		"parent_id": "uni-ad",
		"permission": [],
		"enable": true,
		"menu_id": "uni-ad-global",
		"name": "国际广告",
		"icon": "",
		"url": "",
		"sort": 2300,
		"create_date": 1638356902516,
		"_id": "uni-ad-global"
	},
	{
		"parent_id": "uni-ad-global",
		"permission": [],
		"enable": true,
		"menu_id": "uni-ad-global-home",
		"name": "概况",
		"icon": "",
		"url": "/uni_modules/uni-ad-admin/pages/global/index/index",
		"sort": 2211,
		"create_date": 1638356902516,
		"_id": "uni-ad-global-home"
	},
	{
		"parent_id": "uni-ad-global",
		"permission": [],
		"enable": true,
		"menu_id": "uni-ad-global-revenue",
		"name": "数据收益",
		"icon": "",
		"url": "/uni_modules/uni-ad-admin/pages/global/revenue/revenue",
		"sort": 2212,
		"create_date": 1638356902516,
		"_id": "uni-ad-global-revenue"
	}
]
```

Example 2 (json):
```json
[	
	{
		"parent_id": "uni-ad",
		"permission": [],
		"enable": true,
		"menu_id": "uni-ad-global",
		"name": "国际广告",
		"icon": "",
		"url": "",
		"sort": 2300,
		"create_date": 1638356902516,
		"_id": "uni-ad-global"
	},
	{
		"parent_id": "uni-ad-global",
		"permission": [],
		"enable": true,
		"menu_id": "uni-ad-global-home",
		"name": "概况",
		"icon": "",
		"url": "/uni_modules/uni-ad-admin/pages/global/index/index",
		"sort": 2211,
		"create_date": 1638356902516,
		"_id": "uni-ad-global-home"
	},
	{
		"parent_id": "uni-ad-global",
		"permission": [],
		"enable": true,
		"menu_id": "uni-ad-global-revenue",
		"name": "数据收益",
		"icon": "",
		"url": "/uni_modules/uni-ad-admin/pages/global/revenue/revenue",
		"sort": 2212,
		"create_date": 1638356902516,
		"_id": "uni-ad-global-revenue"
	}
]
```

Example 3 (bash):
```bash
├── uniCloud							# 云函数
├── common								# 样式文件
├── components                          # 自定义组件
├── js_sdk                              # js sdk
├── pages                               # 页面
│   │── china                          	# 国内统计页面
│   |   │── detail                     	# 应用统计详情
│   |   |   │── detail.vue             	# 页面（下同）
│   |   |   └── fieldsMap.js            # 字段配置（下同）
|	|	|──	index
│   |   |   │── index.vue
│   |   |   └── fieldsMap.js
|	|	└──	revenue
│   |       │── index.vue
│   |      	└── fieldsMap.js
|	└──	global
│   	│── detail                     	# 应用统计详情
│      	|   │── detail.vue             	# 页面（下同）
│      	|   └── fieldsMap.js            # 字段配置（下同）
|		|──	index
│      	|   │── index.vue
│      	|   └── fieldsMap.js
|		└──	revenue
│          	│── index.vue
│         	└── fieldsMap.js
└── package.json
```

Example 4 (bash):
```bash
├── uniCloud							# 云函数
├── common								# 样式文件
├── components                          # 自定义组件
├── js_sdk                              # js sdk
├── pages                               # 页面
│   │── china                          	# 国内统计页面
│   |   │── detail                     	# 应用统计详情
│   |   |   │── detail.vue             	# 页面（下同）
│   |   |   └── fieldsMap.js            # 字段配置（下同）
|	|	|──	index
│   |   |   │── index.vue
│   |   |   └── fieldsMap.js
|	|	└──	revenue
│   |       │── index.vue
│   |      	└── fieldsMap.js
|	└──	global
│   	│── detail                     	# 应用统计详情
│      	|   │── detail.vue             	# 页面（下同）
│      	|   └── fieldsMap.js            # 字段配置（下同）
|		|──	index
│      	|   │── index.vue
│      	|   └── fieldsMap.js
|		└──	revenue
│          	│── index.vue
│         	└── fieldsMap.js
└── package.json
```

---

## # 云数据库运算方法

**URL:** https://doc.dcloud.net.cn/uniCloud/cf-database-aggregate-operator.html

**Contents:**
- # 云数据库运算方法
- # 算术操作符
  - # abs
    - # API 说明
    - # 示例代码
  - # add
    - # API 说明
    - # 示例代码
  - # ceil
    - # API 说明

示例源码如下，请查看 pre > code 标签中的内容

abs 传入的值除了数字常量外，也可以是任何最终解析成一个数字的表达式。

如果表达式解析为 null 或者指向一个不存在的字段，则 abs 的结果是 null。如果值解析为 NaN，则结果是 NaN。

示例源码如下，请查看 pre > code 标签中的内容

··· 可以用如下方式求得各个记录的 start 和 end 之间的绝对差异大小：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

将数字相加或将数字加在日期上。如果数组中的其中一个值是日期，那么其他值将被视为毫秒数加在该日期上。

示例源码如下，请查看 pre > code 标签中的内容

表达式可以是形如 $ + 指定字段，也可以是普通字符串。只要能够被解析成字符串即可。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如下操作可以获取各个记录的 lastUpdate 加一个小时之后的值：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

向上取整，返回大于或等于给定数字的最小整数。

示例源码如下，请查看 pre > code 标签中的内容

<number> 可以是任意解析为数字的表达式。如果表达式解析为 null 或指向一个不存在的字段，则返回 null，如果解析为 NaN，则返回 NaN。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

假设集合 railroads 有如下记录：

示例源码如下，请查看 pre > code 标签中的内容

可以用如下方式取各个数字转换为千米之后的值：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

取 e（自然对数的底数，欧拉数） 的 n 次方。

示例源码如下，请查看 pre > code 标签中的内容

<exponent> 可以是任意解析为数字的表达式。如果表达式解析为 null 或指向一个不存在的字段，则返回 null，如果解析为 NaN，则返回 NaN。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

向下取整，返回大于或等于给定数字的最小整数。

示例源码如下，请查看 pre > code 标签中的内容

<number> 可以是任意解析为数字的表达式。如果表达式解析为 null 或指向一个不存在的字段，则返回 null，如果解析为 NaN，则返回 NaN。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

<number> 可以是任意解析为非负数字的表达式。

ln 等价于 log([<number>, Math.E])，其中 Math.E 是 JavaScript 获取 e 的值的方法。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

计算给定数字在给定对数底下的 log 值。

示例源码如下，请查看 pre > code 标签中的内容

<number> 可以是任意解析为非负数字的表达式。<base> 可以是任意解析为大于 1 的数字的表达式。

如果任一参数解析为 null 或指向任意一个不存在的字段，log 返回 null。如果任一参数解析为 NaN，log 返回 NaN。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

计算给定数字在对数底为 10 下的 log 值。

示例源码如下，请查看 pre > code 标签中的内容

<number> 可以是任意解析为非负数字的表达式。

log10 等同于 log 方法的第二个参数固定为 10。

计算给定数字在对数底为 10 下的 log 值。

示例源码如下，请查看 pre > code 标签中的内容

<number> 可以是任意解析为非负数字的表达式。

log10 等同于 log 方法的第二个参数固定为 10。

示例源码如下，请查看 pre > code 标签中的内容

第一个数字是被除数，第二个数字是除数。参数可以是任意解析为数字的表达式。

示例源码如下，请查看 pre > code 标签中的内容

各记录取 items 除以 bags 的余数（items % bags）：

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

假设直角三角形集合 triangle 有如下记录：

示例源码如下，请查看 pre > code 标签中的内容

假设 x 和 y 分别为两直角边，则求斜边长：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

将两个数字相减然后返回差值，或将两个日期相减然后返回相差的毫秒数，或将一个日期减去一个数字返回结果的日期。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

求各个记录的 max 和 min 的差值。：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

<array> 可以是任意解析为数组的表达式。

<index> 可以是任意解析为整形的表达式。如果是正数，arrayElemAt 返回在 index 位置的元素，如果是负数，arrayElemAt 返回从数组尾部算起的 index 位置的元素。

示例源码如下，请查看 pre > code 标签中的内容

求各个第一次考试的分数和和最后一次的分数：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

第一种：传入一个二维数组，第二维的数组长度必须为 2，其第一个值为字段名，第二个值为字段值

示例源码如下，请查看 pre > code 标签中的内容

第二种：传入一个对象数组，各个对象必须包含字段 k 和 v，分别指定字段名和字段值

示例源码如下，请查看 pre > code 标签中的内容

传入 arrayToObject 的参数只要可以解析为上述两种表示法之一即可。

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

给定一个值和一个数组，如果值在数组中则返回 true，否则返回 false。

示例源码如下，请查看 pre > code 标签中的内容

<array> 可以是任意解析为数组的表达式。

示例源码如下，请查看 pre > code 标签中的内容

标记销量最高的商品包含 ice cream 的记录。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

在数组中找出等于给定值的第一个元素的下标，如果找不到则返回 -1。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

计算总销量，如果 sales 是数字，则求 sales * base，如果 sales 是数组，则求数组元素之和与 base 的乘积。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

类似 JavaScript Array 上的 map 方法，将给定数组的每个元素按给定转换方法转换后得出新的数组。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

将一个对象转换为数组。方法把对象的每个键值对都变成输出数组的一个元素，元素形如 { k: <key>, v: <value> }。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回一组生成的序列数字。给定开始值、结束值、非零的步长，range 会返回从开始值开始逐步增长、步长为给定步长、但不包括结束值的序列。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

类似 JavaScript 的 reduce 方法，应用一个表达式于数组各个元素然后归一成一个元素。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

获取各个球员的全名，并加 Player: 前缀：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

<array> 可以是任意解析为数组的表达式。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

类似 JavaScritp 的 slice 方法。返回给定数组的指定子集。

示例源码如下，请查看 pre > code 标签中的内容

返回从指定位置算作数组开头、再向后或向前的 n 个元素：

示例源码如下，请查看 pre > code 标签中的内容

<array> 可以是任意解析为数组的表达式。

<position> 可以是任意解析为整形的表达式。如果是正数，则将数组的第 <position> 个元素作为数组开始；如果 <position> 比数组长度更长，slice 返回空数组。如果是负数，则将数组倒数第 <position> 个元素作为数组开始；如果 <position> 的绝对值大于数组长度，则开始位置即为数组开始位置。

<n> 可以是任意解析为整形的表达式。如果 <position> 有提供，则 <n> 必须为正整数。如果是正数，slice 返回前 n 个元素。如果是负数，slice 返回后 n 个元素。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

把二维数组的第二维数组中的相同序号的元素分别拼装成一个新的数组进而组装成一个新的二维数组。如可将 [ [ 1, 2, 3 ], [ "a", "b", "c" ] ] 转换成 [ [ 1, "a" ], [ 2, "b" ], [ 3, "c" ] ]。

示例源码如下，请查看 pre > code 标签中的内容

inputs 是一个二维数组（inputs 不可以是字段引用），其中每个元素的表达式（这个可以是字段引用）都可以解析为数组。如果其中任意一个表达式返回 null，<inputs> 也返回 null。如果其中任意一个表达式不是指向一个合法的字段 / 解析为数组 / 解析为 null，则返回错误。

useLongestLength 决定输出数组的长度是否采用输入数组中的最长数组的长度。默认为 false，即输入数组中的最短的数组的长度即是输出数组的各个元素的长度。

defaults 是一个数组，用于指定在输入数组长度不一的情况下时采用的数组各元素默认值。指定这个字段则必须指定 useLongestLength，否则返回错误。如果 useLongestLength 是 true 但是 defaults 是空或没有指定，则 zip 用 null 做数组元素的缺省默认值。指定各元素默认值时 defaults 数组的长度必须是输入数组最大的长度。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果设 useLongestLength 为 true：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

给定多个表达式，and 仅在所有表达式都返回 true 时返回 true，否则返回 false。

示例源码如下，请查看 pre > code 标签中的内容

如果表达式返回 false、null、0、或 undefined，表达式会解析为 false，否则对其他返回值都认为是 true。

示例源码如下，请查看 pre > code 标签中的内容

求 min 大于等于 30 且 max 小于等于 80 的记录。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

给定一个表达式，如果表达式返回 true，则 not 返回 false，否则返回 true。注意表达式不能为逻辑表达式（and、or、nor、not）。

示例源码如下，请查看 pre > code 标签中的内容

如果表达式返回 false、null、0、或 undefined，表达式会解析为 false，否则对其他返回值都认为是 true。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

给定多个表达式，如果任意一个表达式返回 true，则 or 返回 true，否则返回 false。

示例源码如下，请查看 pre > code 标签中的内容

如果表达式返回 false、null、0、或 undefined，表达式会解析为 false，否则对其他返回值都认为是 true。

示例源码如下，请查看 pre > code 标签中的内容

求 min 小于 40 或 max 大于 60 的记录。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果第一个值小于第二个值，返回 -1 如果第一个值大于第二个值，返回 1 如果两个值相等，返回 0

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

求 shop1 和 shop2 的各个物品的价格对比。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

匹配两个值，如果相等则返回 true，否则返回 false。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

匹配两个值，如果前者大于后者则返回 true，否则返回 false。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

匹配两个值，如果前者大于或等于后者则返回 true，否则返回 false。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

匹配两个值，如果前者小于后者则返回 true，否则返回 false。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

匹配两个值，如果前者小于或等于后者则返回 true，否则返回 false。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

匹配两个值，如果不相等则返回 true，否则返回 false。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

计算布尔表达式，返回指定的两个值其中之一。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

两种形式中，三个参数（if、then、else）都是必须的。

如果布尔表达式为真，那么 $cond 将会返回 <真值>，否则会返回 <假值>

示例源码如下，请查看 pre > code 标签中的内容

我们可以使用 cond，根据 amount 字段，来生成新的字段 discount：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

计算给定的表达式，如果表达式结果为 null、undefined 或者不存在，那么返回一个替代值；否则返回原值。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

我们可以使用 ifNull，对不存在 desc 字段的文档，或者 desc 字段为 null 的文档，补充一个替代值。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

根据给定的 switch-case-default 计算返回值、

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

我们可以使用 switch，根据 amount 字段，来生成新的字段 discount：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

给定日期的相关信息，构建并返回一个日期对象。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

根据指定的表达式将日期对象格式化为符合要求的字符串。

dateToString 的调用形式如下：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

下面是将 date 字段的值，格式化成形如 年份-月份-日期 的字符串：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

下面是将 date 字段值格式化为上海时区时间的例子：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

当指定的 <日期表达式> 返回空或者不存在的时候，可以设置缺失情况下的默认值：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回日期字段对应的天数（一个月中的哪一天），是一个介于 1 至 31 之间的数字。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

我们使用 dayOfMonth() 对 date 字段进行投影，获取对应的日期：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回日期字段对应的天数（一周中的第几天），是一个介于 1（周日）到 7（周六）之间的整数。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

我们使用 dayOfWeek() 对 date 字段进行投影，获取对应的天数（一周中的第几天）：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回日期字段对应的天数（一年中的第几天），是一个介于 1 到 366 之间的整数。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

我们使用 dayOfYear() 对 date 字段进行投影，获取对应的天数（一年中的第几天）：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回日期字段对应的小时数，是一个介于 0 到 23 之间的整数。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

我们使用 hour() 对 date 字段进行投影，获取对应的小时数：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回日期字段对应的 ISO 8601 标准的天数（一周中的第几天），是一个介于 1（周一）到 7（周日）之间的整数。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

我们使用 isoDayOfWeek() 对 date 字段进行投影，获取对应的 ISO 8601 标准的天数（一周中的第几天）：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回日期字段对应的 ISO 8601 标准的周数（一年中的第几周），是一个介于 1 到 53 之间的整数。

根据 ISO 8601 标准，周一到周日视为一周，本年度第一个周四所在的那周，视为本年度的第 1 周。

例如：2016 年 1 月 7 日是那年的第一个周四，那么 2016.01.04（周一）到 2016.01.10（周日） 即为第 1 周。同理，2016 年 1 月 1 日的周数为 53。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

我们使用 isoWeek() 对 date 字段进行投影，获取对应的 ISO 8601 标准的周数（一年中的第几周）：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回日期字段对应的 ISO 8601 标准的天数（一年中的第几天）。

此处的“年”以第一周的周一为开始，以最后一周的周日为结束。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

我们使用 isoWeekYear() 对 date 字段进行投影，获取对应的 ISO 8601 标准的天数（一年中的第几天）：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回日期字段对应的毫秒数，是一个介于 0 到 999 之间的整数。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

我们使用 millisecond() 对 date 字段进行投影，获取对应的毫秒数：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回日期字段对应的分钟数，是一个介于 0 到 59 之间的整数。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

我们使用 minute() 对 date 字段进行投影，获取对应的分钟数：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回日期字段对应的月份，是一个介于 1 到 12 之间的整数。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

我们使用 month() 对 date 字段进行投影，获取对应的月份：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回日期字段对应的秒数，是一个介于 0 到 59 之间的整数，在特殊情况下（闰秒）可能等于 60。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

我们使用 second() 对 date 字段进行投影，获取对应的秒数：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回日期字段对应的周数（一年中的第几周），是一个介于 0 到 53 之间的整数。

每周以周日为开头，每年的第一个周日即为 week 1 的开始，这天之前是 week 0。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

我们使用 week() 对 date 字段进行投影，获取对应的周数（一年中的第几周）：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

我们使用 year() 对 date 字段进行投影，获取对应的年份：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

直接返回一个值的字面量，不经过任何解析和处理。

示例源码如下，请查看 pre > code 标签中的内容

如果 <值> 是一个表达式，那么 literal 不会解析或者计算这个表达式，而是直接返回这个表达式。

比如我们有一个 items 集合，其中数据如下：

示例源码如下，请查看 pre > code 标签中的内容

下面的代码使用 literal，生成了一个新的字段 isOneDollar，表示 price 字段是否严格等于 "$1"。

注意：我们这里无法使用 eq(['$price', '$1'])，因为 "$1" 是一个表达式，代表 "1" 字段对应的值，而不是字符串字面量 "$1"。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

下面的代码使用 literal，投影了一个新的字段 amount，其值为 1。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

使用形式如下： 在 group() 中使用时：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

下面的代码使用 mergeObjects()，将用相同 name 的文档合并：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

下面的代码使用 mergeObjects()，将文档中的 foo 和 bar 字段合并为 foobar：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

输入一个数组，或者数组字段的表达式。如果数组中所有元素均为真值，那么返回 true，否则返回 false。空数组永远返回 true。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

下面的代码使用 allElementsTrue()，判断 array 字段中是否均为真值：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

输入一个数组，或者数组字段的表达式。如果数组中任意一个元素为真值，那么返回 true，否则返回 false。空数组永远返回 false。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

下面的代码使用 anyElementTrue()，判断 array 字段中是否含有真值：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

输入两个集合，输出只存在于第一个集合中的元素。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

下面的代码使用 setDifference，找到只存在于 B 中的数字：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

输入两个集合，判断两个集合中包含的元素是否相同（不考虑顺序、去重）。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

下面的代码使用 setEquals，判断两个集合中包含的元素是否相同：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

下面的代码使用 setIntersection，输出两个集合的交集：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

输入两个集合，判断第一个集合是否是第二个集合的子集。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

下面的代码使用 setIsSubset，判断第一个集合是否是第二个集合的子集：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

下面的代码使用 setUnion，输出两个集合的并集：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

表达式可以是形如 $ + 指定字段，也可以是普通字符串。只要能够被解析成字符串即可。

示例源码如下，请查看 pre > code 标签中的内容

借助 concat 可以拼接 lastName 和 firstName 字段，得到每位学生的名字全称：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

在目标字符串中查找子字符串，并返回第一次出现的 UTF-8 的字节索引（从0开始）。如果不存在子字符串，返回 -1。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

借助 indexOfBytes 查找字符 "a" 在字段 firstName 中的位置：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

在目标字符串中查找子字符串，并返回第一次出现的 UTF-8 的 code point 索引（从0开始）。如果不存在子字符串，返回 -1。

code point 是“码位”，又名“编码位置”。这里特指 Unicode 包中的码位，范围是从0（16进制）到10FFFF（16进制）。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

借助 indexOfCP 查找字符 "a" 在字段 firstName 中的位置：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

按照分隔符分隔数组，并且删除分隔符，返回子字符串组成的数组。如果字符串无法找到分隔符进行分隔，返回原字符串作为数组的唯一元素。

示例源码如下，请查看 pre > code 标签中的内容

字符串表达式和分隔符表达式可以是任意形式的表达式，只要它可以被解析为字符串即可。

示例源码如下，请查看 pre > code 标签中的内容

通过 split 将每条记录中的 birthday 字段对应值分隔成数组，每个数组分别由代表年、月、日的3个元素组成：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

计算并返回指定字符串中 utf-8 编码的字节数量。

示例源码如下，请查看 pre > code 标签中的内容

只要表达式可以被解析成字符串，那么它就是有效表达式。

示例源码如下，请查看 pre > code 标签中的内容

借助 strLenBytes 计算 name 字段和 nickname 字段对应值的字节长度：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

计算并返回指定字符串的UTF-8 code points 数量。

示例源码如下，请查看 pre > code 标签中的内容

只要表达式可以被解析成字符串，那么它就是有效表达式。

示例源码如下，请查看 pre > code 标签中的内容

借助 strLenCP 计算 name 字段和 nickname 字段对应值的UTF-8 code points 的数量：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

对两个字符串在不区分大小写的情况下进行大小比较，并返回比较的结果。

示例源码如下，请查看 pre > code 标签中的内容

只要 表达式1和 表达式2 可以被解析成字符串，那么它们就是有效的。

示例源码如下，请查看 pre > code 标签中的内容

借助 strcasecmp 比较 firstName 字段值和 lastName 字段值的大小：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回字符串从指定位置开始的指定长度的子字符串。它是 db.command.aggregate.substrBytes 的别名，更推荐使用后者。

示例源码如下，请查看 pre > code 标签中的内容

表达式1 是任何可以解析为字符串的有效表达式，表达式2 和 表达式3 是任何可以解析为数字的有效表达式。

如果 表达式2 是负数，返回的结果为 ""。

如果 表达式3 是负数，返回的结果为从 表达式2 指定的开始位置以及之后其余部分的子字符串。

示例源码如下，请查看 pre > code 标签中的内容

借助 substr 可以提取 birthday 中的年、月、日信息，代码如下：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回字符串从指定位置开始的指定长度的子字符串。子字符串是由字符串中指定的 UTF-8 字节索引的字符开始，长度为指定的字节数。

示例源码如下，请查看 pre > code 标签中的内容

表达式1 是任何可以解析为字符串的有效表达式，表达式2 和 表达式3 是任何可以解析为数字的有效表达式。

如果 表达式2 是负数，返回的结果为 ""。

如果 表达式3 是负数，返回的结果为从 表达式2 指定的开始位置以及之后其余部分的子字符串。

示例源码如下，请查看 pre > code 标签中的内容

借助 substrBytes 可以提取 birthday 中的年、月、日信息，代码如下：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回字符串从指定位置开始的指定长度的子字符串。子字符串是由字符串中指定的 UTF-8 字节索引的字符开始，长度为指定的字节数。

示例源码如下，请查看 pre > code 标签中的内容

表达式1 是任何可以解析为字符串的有效表达式，表达式2 和 表达式3 是任何可以解析为数字的有效表达式。

如果 表达式2 是负数，返回的结果为 ""。

如果 表达式3 是负数，返回的结果为从 表达式2 指定的开始位置以及之后其余部分的子字符串。

示例源码如下，请查看 pre > code 标签中的内容

借助 substrCP 可以提取 nickname 字段值的第一个汉字：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

只要表达式可以被解析成字符串，那么它就是有效表达式。例如：$ + 指定字段。

示例源码如下，请查看 pre > code 标签中的内容

借助 toLower 将 firstName 的字段值转化为小写：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

只要表达式可以被解析成字符串，那么它就是有效表达式。例如：$ + 指定字段。

示例源码如下，请查看 pre > code 标签中的内容

借助 toUpper 将 lastName 的字段值转化为大写：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

聚合运算符。向数组中添加值，如果数组中已存在该值，不执行任何操作。它只能在 group stage 中使用。

示例源码如下，请查看 pre > code 标签中的内容

表达式是形如 $ + 指定字段 的字符串。如果指定字段的值是数组，那么整个数组会被当作一个元素。

示例源码如下，请查看 pre > code 标签中的内容

每条记录的 category 对应值的类型是非数组，利用 addToSet 统计所有分类：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

每条记录的 tags 对应值的类型是数组，数组不会被自动展开：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回一组集合中，指定字段对应数据的平均值。

示例源码如下，请查看 pre > code 标签中的内容

avg 传入的值除了数字常量外，也可以是任何最终解析成一个数字的表达式。它会忽略非数字值。

示例源码如下，请查看 pre > code 标签中的内容

借助 avg 可以计算所有记录的 score 的平均值：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回指定字段在一组集合的第一条记录对应的值。仅当这组集合是按照某种定义排序（ sort ）后，此操作才有意义。

示例源码如下，请查看 pre > code 标签中的内容

表达式是形如 $ + 指定字段 的字符串。

first 只能在 group 阶段被使用，并且需要配合 sort 才有意义。

示例源码如下，请查看 pre > code 标签中的内容

如果需要得到所有记录中 score 的最小值，可以先将所有记录按照 score 排序，然后取出第一条记录的 first。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回指定字段在一组集合的最后一条记录对应的值。仅当这组集合是按照某种定义排序（ sort ）后，此操作才有意义。

示例源码如下，请查看 pre > code 标签中的内容

表达式是形如 $ + 指定字段 的字符串。

last 只能在 group 阶段被使用，并且需要配合 sort 才有意义。

示例源码如下，请查看 pre > code 标签中的内容

如果需要得到所有记录中 score 的最大值，可以先将所有记录按照 score 排序，然后取出最后一条记录的 last。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

表达式是形如 $ + 指定字段 的字符串。

示例源码如下，请查看 pre > code 标签中的内容

借助 max 可以统计不同组（ group ）中成绩的最高值，代码如下：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

表达式是形如 $ + 指定字段 的字符串。

示例源码如下，请查看 pre > code 标签中的内容

借助 min 可以统计不同组（ group ）中成绩的最低值，代码如下：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

在 group 阶段，返回一组中表达式指定列与对应的值，一起组成的数组。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

借助 push 操作，对不同分组( group )的所有记录，聚合所有数据并且将其放入一个新的字段中，进一步结构化和语义化数据。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

表达式传入的是指定字段，指定字段对应的值的数据类型必须是 number ，否则结果会返回 null。

假设集合 students 的记录如下：a 组同学的成绩分别是84和96，b组同学的成绩分别是80和100。

示例源码如下，请查看 pre > code 标签中的内容

可以用 stdDevPop 来分别计算 a 和 b 两组同学成绩的标准差，以此来比较哪一组同学的成绩更稳定。代码如下：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

计算输入值的样本标准偏差。如果输入值代表数据总体，或者不概括更多的数据，请改用 db.command.aggregate.stdDevPop。

示例源码如下，请查看 pre > code 标签中的内容

表达式传入的是指定字段，stdDevSamp 会自动忽略非数字值。如果指定字段所有的值均是非数字，那么结果返回 null。

示例源码如下，请查看 pre > code 标签中的内容

可以用 stdDevSamp 来计算成绩的标准样本偏差。代码如下：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果向集合 students 添加一条新记录，它的 score 字段类型是 string：

示例源码如下，请查看 pre > code 标签中的内容

用上面代码计算标准样本偏差时，stdDevSamp 会自动忽略类型不为 number 的记录，返回结果保持不变。

示例源码如下，请查看 pre > code 标签中的内容

表达式可以传入指定字段，也可以传入指定字段组成的列表。sum 会自动忽略非数字值。如果字段下的所有值均是非数字，那么结果返回 0。若传入数字常量，则当做所有记录该字段的值都给给定常量，在聚合时相加，最终值为输入记录数乘以常量。

假设代表商品的集合 goods 的记录如下：price 代表商品销售额，cost 代表商品成本

示例源码如下，请查看 pre > code 标签中的内容

借助 sum 可以计算所有商品的销售总和，代码如下：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果需要计算所有商品的利润总额，那么需要将每条记录的 cost 和 price 相加得到此记录对应商品的利润。最后再计算所有商品的利润总额。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

自定义变量，并且在指定表达式中使用，返回的结果是表达式的结果。

示例源码如下，请查看 pre > code 标签中的内容

vars 中可以定义多个变量，变量的值由 变量表达式 计算而来，并且被定义的变量只有在 in 中的 结果表达式 才可以访问。

在 in 的结果表达式中访问自定义变量时候，请在变量名前加上双美元符号( $$ )并用引号括起来。

假设代表商品的集合 goods 的记录如下：price 代表商品价格，discount 代表商品折扣率，cost 代表商品成本

示例源码如下，请查看 pre > code 标签中的内容

借助 let 可以定义并计算每件商品实际的销售价格，并将其赋值给自定义变量 priceTotal。最后再将 priceTotal 与 cost 进行取和( sum )运算，得到每件商品的利润。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (js):
```js
db.command.aggregate.abs(<number>)
```

Example 2 (js):
```js
db.command.aggregate.abs(<number>)
```

Example 3 (json):
```json
{ _id: 1, start: 5, end: 8 }
{ _id: 2, start: 4, end: 4 }
{ _id: 3, start: 9, end: 7 }
{ _id: 4, start: 6, end: 7 }
```

Example 4 (json):
```json
{ _id: 1, start: 5, end: 8 }
{ _id: 2, start: 4, end: 4 }
{ _id: 3, start: 9, end: 7 }
{ _id: 4, start: 6, end: 7 }
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/hellodb.html

**Contents:**
- # 基础概念
- # 创建第一个表
- # 数据表的3个组成部分
  - # 数据内容
  - # 数据库索引
  - # 数据表格式定义
- # API操作数据库的方式
- # 获取数据库对象的API
  - # 获取其他服务空间数据库实例
- # 创建集合/表的API

uniCloud提供了一个 JSON 格式的文档型数据库。顾名思义，数据库中的每条记录都是一个 JSON 格式的文档。

它是 nosql 非关系型数据库，如果您之前熟悉 sql 关系型数据库，那么两者概念对应关系如下表：

例如，数据库中有一个表，名为user，存放用户信息。表user的数据内容如下：

示例源码如下，请查看 pre > code 标签中的内容

上述数据中，每行数据表示一个用户的信息，被称之为“记录(record/doc)”。name和tel称之为“字段(field)”。而“13900000000”则是第一条记录的字段tel的值。

每行记录，都是一个完整的json文档，获取到记录后可以使用常规json方式操作。但表并非json文档，表是多个json文档的汇总，获取表需要使用专门的API。

与关系型数据库的二维表格式不同，json文档数据库支持不同记录拥有不同的字段、支持多层嵌套数据。

仍然以user表举例，要在数据库中存储每个人的每次登录时间和登录ip，则变成如下：

示例源码如下，请查看 pre > code 标签中的内容

上述数据表示张三登录了2次，login_date里的值是时间戳(timestamp)格式，在数据库内timestamp就是一个数字类型的数据。而李四没有登录过。

可以看出json文档数据库相对于关系型数据库的灵活，李四可以没有login_log字段，也可以有这个字段但登录次数记录与张三不同。

此处仅为举例，实际业务中，登录日志单独存放在另一个表更合适

对于初学者，如果不了解数据库设计，可以参考opendb，已经预置了大量常见的数据库设计。

对于不熟悉传统数据库，但掌握json的js工程师而言，uniCloud的云数据库更亲切，没有传统数据库高昂的学习成本。

在uniCloud web控制台新建表时，在下面的模板中也可以选择各种opendb表模板，直接创建。

uniCloud同时支持阿里云、腾讯云和支付宝云，它们的数据库大体相同，有细微差异。阿里云和支付宝云的数据库是mongoDB4.0，腾讯云则使用自研的文档型数据库（兼容mongoDB 4.0版本）。uniCloud基本抹平了不同云厂商的差异，有差异的部分会在文档中单独标注。

打开 uniCloud web控制台 https://unicloud.dcloud.net.cn/

创建或进入一个已存在的服务空间，选择 云数据库->云数据库，创建一个新表

比如我们创建一个简历表，名为 resume。点击上方右侧的 创建 按钮即可。

新建表时，支持选择现成的 opendb 表模板，选择一个或多个模板表，可以点击右下方按钮创建。

在uniCloud的web控制台可以看到一个数据表的3部分内容。

data，就是存放的数据记录(record)。里面是一条一条的json文档。

record可以增删改查、排序统计。后续有API介绍。

可以先在 web控制台 为之前的 resume 表创建一条记录。

示例源码如下，请查看 pre > code 标签中的内容

创建一条新记录，是不管在web控制台创建，还是通过API创建，每条记录都会自带一个_id字段用以作为该记录的唯一标志。

_id字段是每个数据表默认自带且不可删除的字段。同时，它也是数据表的索引。

阿里云使用的是标准的mongoDB，_id是自增的，后创建的记录的_id总是大于先生成的_id。传统数据库的自然数自增字段在多物理机的大型数据库下很难保持同步，大型数据库均使用_id这种长度较长、不会重复且仍然保持自增规律的方式。

腾讯云使用的是兼容mongoDB的自研数据库，_id并非自增

插入/导入数据时也可以自行指定_id而不使用自动生成的_id，这样可以很方便的将其他数据库的数据迁移到uniCloud云数据库。

所谓索引，是指在数据表的众多字段中挑选一个或多个字段，让数据库引擎优先处理这些字段。

设置为索引的字段，在通过该字段查询(where)或排序(orderBy)时可以获得更快的查询速度。

但设置过多索引也不合适，会造成数据新增和删除变慢。

唯一型索引要求整个数据表多个记录的该字段的值不能重复。比如_id就是唯一型索引。

假使有2个人都叫“张三”，那么他们在user数据表里的区分就是依靠不同的_id来区分。

如果我们要根据name字段来查询，为了提升查询速度，此时可以把name字段设为非唯一索引。

索引内容较多，还有“组合索引”、“稀疏索引”、“地理位置索引”、“TTL索引”等概念。有单独的文档详细讲述索引，另见：数据库索引

DB Schema是表结构描述。描述数据表有哪些字段、值域类型是什么、是否必填、数据操作权限等很多内容。

因为 MongoDB 的灵活性，理论上DB Schema不是必须的，使用传统 MongoDB API 操作数据库不需要DB Schema。

但如果使用 JQL，那DB Schema就是必须的。

DB Schema涉及内容较多，另见文档：https://uniapp.dcloud.io/uniCloud/schema

uniCloud 的云数据库有多种操作方式。

uniCloud 默认推荐使用 JQL 语法操作数据库，它是一种更简单易用、对js开发者更友好的、开发效率更高的数据库操作语法。详见

不管在云函数中还是在uni-app客户端中，均支持JQL。

同时 uniCloud 保留了在云函数中使用传统 MongoDB 的 nodejs API 操作云数据库。

优先使用客户端操作数据库（称为clientDB）

传统开发中，其实大多数服务器接口开发，就是检验下前端数据和身份的合法性，然后写个SQL操作下数据库，返回JSON给前端。其实很无聊。

clientDB最大的好处就是不用写服务端代码，客户端直接操作数据库。因为uniCloud提供了DB Schema和uni-id，可以直接控制数据库的内容和权限校验。

clientDB同时支持action云函数作为补充，当发起一个客户端操作云数据库的请求时，可以同时触发一个action云函数，在云端对数据库操作进行前置或后置处理。

对于clientDB不适应的场景，推荐在云函数或云对象中使用JQL。

目前云函数中JQL不适用的场景：使用 set 操作符动态修改字段名称（不是字段值）。这个场景常规业务不涉及，未来JQL可能会完善并支持这个场景。

除非开发者原本就对 nodejs 操作 MongoDB 非常熟悉，且需要使用 set 操作符动态修改字段名等，否则不推荐使用传统MongoDB写法。

MongoDB API操作数据库，不能在客户端操作、不支持 DB Schema，不支持HBuilderX的jql查询器，不能在客户端的代码提示中提示数据库的表名、字段。

不管使用哪种方法，都有很多公共的概念或功能。本文档将讲述这些公共的内容。

同时左侧导航有三种方法的专项链接，描述它们各自特有的功能。

想要通过代码操作数据库，第一步要获取服务空间里的数据库对象。

示例源码如下，请查看 pre > code 标签中的内容

js中敲下代码块cdb，即可快速输入上述代码。

其中，云函数内使用JQL扩展库时，还需要做一个工作，就是指定操作用户身份。详见

示例源码如下，请查看 pre > code 标签中的内容

如果当前应用仅使用一个服务空间，在HBuilderX中做好服务空间关联即可。获取当前空间的数据库实例时无需传递配置，直接调用database方法默认就是操作关联服务空间的数据库。

如果应用有连接其他服务空间数据库的需求，可以在获取database实例时传递对应服务空间的配置

HBuilderX 3.2.11及更高版本支持客户端初始化其他服务空间database实例，此前仅腾讯云云函数环境支持。阿里云云函数环境不支持此用法。

调用uniCloud.database()时可以传入对应的服务空间信息（参数同uniCloud.init，参考:uniCloud.init）来获取指定服务空间的database实例。

示例源码如下，请查看 pre > code 标签中的内容

调用add方法，给某数据表新增数据记录时，如果该数据表不存在，会自动创建该数据表。如下代码给table1数据表新增了一条数据，如果table1不存在，会自动创建。

示例源码如下，请查看 pre > code 标签中的内容

腾讯云提供了专门的创建数据表的API，此API仅支持云函数内运行，不支持clientDB调用。

示例源码如下，请查看 pre > code 标签中的内容

支付宝云提供了专门的创建数据表的API，此API仅支持云函数内运行，不支持clientDB调用。

示例源码如下，请查看 pre > code 标签中的内容

创建好数据表后，可以通过API获取数据表对象。

示例源码如下，请查看 pre > code 标签中的内容

集合/数据表 Collection 的方法

通过 db.collection(name) 可以获取指定数据表的引用，在数据表上可以进行以下操作

collection对象的方法可以增和查数据，删和改不能直接操作，需要collection对象通过doc或get得到指定的记录后再调用remove或update方法进行删改。

这里我们使用clientDB，实现一个简单的在前端获取刚才输入 resume 表的记录的功能。

示例源码如下，请查看 pre > code 标签中的内容

DB Schema的数据类型有专门文档，详见

Date 类型用于表示时间，精确到毫秒，可以用 JavaScript 内置 Date 对象创建。需要特别注意的是，连接本地云函数时，用此方法创建的时间是客户端当前时间，不是服务端当前时间，只有连接云端云函数才是服务端当前时间。

另外，我们还单独提供了一个 API 来创建服务端当前时间，使用 serverDate 对象来创建一个服务端当前时间的标记，该对象暂时只支持腾讯云空间，当使用了 serverDate 对象的请求抵达服务端处理时，该字段会被转换成服务端当前的时间，更棒的是，我们在构造 serverDate 对象时还可通过传入一个有 offset 字段的对象来标记一个与当前服务端时间偏移 offset 毫秒的时间，这样我们就可以达到比如如下效果：指定一个字段为服务端时间往后一个小时。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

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

不同于传统开发，连接数据库有单次操作时长限制，目前单次操作时间限制如下。超出此时间会报超时错误。一般情况下在设置了合适的索引时不会遇到超时错误，如何优化查询速度请参考：数据库性能优化

如果是大数据批处理，可以参考云函数递归调用，连续执行多个云函数处理一个任务详情查看

uniCloud数据库提供了多种数据导入导出和备份方案。

除上述三种方法外，开发者还可以编程处理数据的导入导出。如进行大量数据操作，建议在HBuilderX的本地运行云函数环境中操作，这样可以避免触发云端的云函数超时限制。

旧规范中的db_init.json废弃，但是仍保留db_init.json上的初始化菜单，对db_init.json文件执行初始化操作时，其中的初始化数据、索引、schema会被拆分成多个文件。

此方式导入导出会消耗数据库读写次数，不适用于大数据量导入导出，仅适用于项目初始化。

HBuilderX 3.97及以上版本，uniCloud内database目录支持直接右键进行数据库初始化。database目录下支持以下几种文件类型

在执行数据库初始化操作时，上述文件都会被上传到云端。

web控制台导出时默认不包括_id字段，在导入时，数据库插入新记录时会自动补_id字段。如果需要指定_id，需要手工补足数据。

在db_init.json内可以使用以下形式定义Date类型的数据：

示例源码如下，请查看 pre > code 标签中的内容

注意下面的示例仅为演示，实际配置时不要带注释

示例源码如下，请查看 pre > code 标签中的内容

HBuilderX 3.97及之后版本需要拆分为上面一种方式对应的文件，可以在项目管理器选中db_init.json右键初始化数据库时自动拆分。

此方式导入导出会消耗数据库读写次数，不适用于大数据量导入导出，仅适用于项目初始化。

db_init.json定义了一个json格式，里面包含了表名、表数据、表索引等表的相关数据。

在HBuilderX中，项目的cloudfunctions目录（HBuilderX 2.5.11 - 2.9.11版本） 或 uniCloud/database 目录（HBuilderX 3.0+版本），可以放置db_init.json文件，对该文件点右键，可以按db_init.json的描述，在云服务空间创建相应的表、初始化表中的数据、索引和schema。

这个功能尤其适合插件作者，可以快速初始化插件所需的数据库环境。

db_init.json包含三部分：数据内容(data)、数据表索引(index)、数据表结构(schema)，形式如下

注意：HBuilderX 3.0.0以上版本schema不再放在db_init.json内，而是独立放在uniCloud/database/目录下。

HBuilderX 3.0.0版本之前的db_init.json示例

示例源码如下，请查看 pre > code 标签中的内容

在HBuilderX中对上述db_init.json点右键，可初始化数据库到云服务空间，创建collection_test表，并按上述json配置设置该表的index索引和schema，以及插入data下的数据。

opendb的表，在db_init.json中初始化时，不建议自定义index和schema。系统会自动从opendb规范中读取最新的index和schema。

在HBuilderX中，对项目下的cloudfunctions目录下的db_init.json点右键，即可选择初始化云数据库。将db_init.json里的内容导入云端。

在uniCloud web控制台的数据库界面，左侧导航点击 生成db_init.json，会将选择的表的内容、索引、表结构导出为db_init.json文件。

在db_init.json内可以使用以下形式定义Date类型的数据：

示例源码如下，请查看 pre > code 标签中的内容

uniCloud会在每天凌晨自动备份一次数据库，最多保留7天。这让开发者不再担心数据丢失。

此功能主要用于导出整个表的数据，导出文件为jsonl格式

jsonl格式示例，形如下面这样每行一个json格式的数据库记录的文件

示例源码如下，请查看 pre > code 标签中的内容

uniCloud提供的db_init.json主要是为了对数据库进行初始化，并不适合导入大量数据。与db_init.json不同，数据导入功能可以导入大量数据，目前支持导入 CSV、JSON 格式（关于json格式看下面注意事项）的文件数据。

如果是自己拼接的json格式数据请注意：如果存在表A关联表B的字段的场景需要保证关联字段在A、B内是一致的（特别需要注意的是各种与_id关联的字段）

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (json):
```json
{"name":"张三","tel":"13900000000"}
{"name":"李四","tel":"13911111111"}
```

Example 2 (json):
```json
{"name":"张三","tel":"13900000000"}
{"name":"李四","tel":"13911111111"}
```

Example 3 (json):
```json
{
	"name":"张三","tel":"13900000000",
	"login_log":[
		{"login_date":1604186605445,"login_ip":"192.168.1.1"},
		{"login_date":1604186694137,"login_ip":"192.168.1.2"}
	]
}
{"name":"李四","tel":"13911111111"}
```

Example 4 (json):
```json
{
	"name":"张三","tel":"13900000000",
	"login_log":[
		{"login_date":1604186605445,"login_ip":"192.168.1.1"},
		{"login_date":1604186694137,"login_ip":"192.168.1.2"}
	]
}
{"name":"李四","tel":"13911111111"}
```

---
