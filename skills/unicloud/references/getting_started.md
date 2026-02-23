# Unicloud - Getting Started

**Pages:** 6

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/redis-introduction.html

**Contents:**
  - # Redis和MongoDB的比较
  - # redis常用应用场景
  - # 注意

Redis（Remote Dictionary Server)，是一种充分利用内存的数据库。

相比传统硬盘数据库，redis的性能要高出更多。

为了保证效率，数据都是缓存在内存中，同时redis会周期性的把更新的数据写入磁盘或者把修改操作写入追加的记录文件，并且在此基础上实现了master-slave(主从)同步，即使宕机，也可以恢复数据。所以redis即做到了高性能又实现了安全持久化存储。

redis是key-value存储系统，支持存储的value类型较多，包括：string(字符串)、list(链表)、set(集合)、sorted set 和hash（哈希类型）详情

使用腾讯云node12及以上版本和redis，务必仔细阅读此文档：keepRunningAfterReturn

其他还有：计数器、消息队列推送、好友关注、粉丝数等这里就不一一列举

虽然Redis的优势明显，但是我们仍然不可用Redis完全替代mongoDB。 推荐：mongoDB+redis组合使用。所有数据都在MongoDB里有一份，适合缓存入redis里的则使用redis。

HBuilderX 3.5.2+，新出了JQL Cache Redis，可以方便的将 MongoDB 中的数据缓存到 Redis 中。详见

---

## # uniCloud概述

**URL:** https://doc.dcloud.net.cn/uniCloud/

**Contents:**
- # uniCloud概述
  - # uniCloud 的价值
  - # 看视频，只需25分钟，快速入门uniCloud
  - # uniCloud是什么和不是什么
  - # 什么是serverless？
  - # uniCloud为何可降低云服务租用成本
  - # uniCloud降低前端掌握后端的门槛
  - # uniCloud如何提升10倍开发效率？
    - # 一个故事
    - # 第一层提效：提供众多现成的轮子

uniCloud 是 DCloud 联合阿里云、腾讯云、支付宝云，为开发者提供的基于 serverless 模式和 js 编程的云开发平台。

uniCloud 的 web控制台地址：https://unicloud.dcloud.net.cn

uniCloud为每个开发者提供2个免费服务空间（阿里云和支付宝云各1个），让你也可以拥有自己的服务器。

uniCloud是DCloud在阿里云、腾讯云、支付宝云等的serverless服务上封装而成的。

它包含IaaS层（由阿里云、腾讯云、支付宝云提供硬件和网络）和PaaS层（由DCloud提供开发环境）。

开发者可以自主选择uniCloud的硬件和网络资源的供应商，在不同云厂商之间切换。

开户和付费虽然通过DCloud渠道，但实际上开发者自动在云厂商处建立了账户和充值了余额。价格是云厂商的标准定价，DCloud只获取云服务厂商的返佣。

开发时虽使用DCloud的工具，但应用上线时，客户端是直连阿里云或腾讯云的serverless，不经由DCloud的服务器。

serverless是目前很火的概念，它是下一代云技术，是真正的“云”。

传统的云服务，让开发者免于购买实体服务器硬件，改为购买虚拟机。但开发者仍然要自己装操作系统、web服务器、数据库，自己处理热备，自己新购服务器来应对高并发，自己抗DDOS攻击...

真正的云计算，就像用水用电，没有复杂的门槛，即用即有、按需付费。

简单回顾下用电的历史。几十年前，很多单位都有专门管电的工程师，当单位的电力负荷不够时，就需要找这个管电的工程师扩容发电机。

现在这个管电工程师的岗位已经淘汰了，电已经变成随用随取、按需付费了。

传统云模式下，开发商仍然需要一个管服务器的工程师，当用户量激增或被攻击时，甚至需要半夜把工程师叫醒来扩容。这当然不合理。

serverless的云，真正的把计算、存储的能力进行了云化，开发者只需要按量租用这些计算和存储能力，再也不用关心扩容和攻击。

开发者不再有“服务器”的概念，因为没有一台具体的机器。就像现在的你再也找不到自己的发电机一样。

当用户量激增时，开发者什么都不用做，系统自动承载更高并发。开发者只需要按照对资源的消耗付费即可。

同理，如果没有用户使用，即没有资源消耗，则根本无需为云资源付费。

开发者写好云端业务代码，即js编写的云函数，通过HBuilderX部署到uniCloud上即可。

云端庞大的serverless资源池，有无数个node进程待命。当手机用户发起请求时，serverless系统会调配闲置的资源来运行开发者相应的云函数。

serverless在国外兴起，但国内的发展速度已经超过了国外。微信、支付宝、百度、抖音、快应用联盟都上线了自己的serverless云开发。

目前国内已经有超过60万开发者在使用serverless云开发，包括腾讯、阿里、DCloud的很多自有业务都在使用。

就像uni-app可跨端一样，uniCloud可跨云。基于uniCloud，无需担心使用云开发被绑定到专用的小程序平台。uni-app + uniCloud 是跨端跨云的开发方案。

1、传统云服务的租用，按占用的硬件资源的上限值+固定时长来租用。

传统云是按配置买服务器，买了之后不管用不用都要交钱。而serverless是按量计费，如果没有使用，一分钱都不用交。

传统云选择CPU和内存的配置，不到满配时，资源是浪费的，接近满配就需要立即扩容新的配置。

serverless不是传统云，它不需要开发者选择CPU和内存配置，也没有操作系统的选择。开发者编写云函数代码，上传到uniCloud的阿里云版或腾讯云版。

阿里云和腾讯云搭建了巨大的serverless资源池，有众多node进程用于云函数的运行。

这些资源是复用和共享的，并不存在某个开发者租用了3G CPU和8G内存，这些硬件就只能为他所用。

因为共享大资源池，云服务厂商的成本大幅下降，开发者无需为闲置资源付费，云函数被调用才计费。

从技术原理上serverless就有明显成本优势，所以租用serverless比租用传统云要便宜的多。

在阿里云和腾讯云的官网可以看到长长的收费产品列表，比如负载均衡、高防、cdn回源、安全中心...

这个计费项又贵又让开发者头晕。在uniCloud的世界，简单清晰，没有这些收费项。

只需按对计算资源、存储资源的消耗计费，只需关心业务，无需关心其他各种名目的增值产品，也无需为它们付费。

要知道一个用于防DDoS的高防套餐，每个月至少几万元。而这些费用，在uniCloud中无需支付。

展开说下uniCloud为什么不用买高防也不害怕DDoS：由于阿里云和腾讯云的serverless有巨大的资源池，且serverless没有固定ip，云函数使用的是阿里云和腾讯云的自有域名，前端网页托管在cdn上，DDoS攻击者打不起、也打不挂uniCloud。

uniCloud阿里云版、支付宝云版各为每个开发者提供1个免费的服务空间。传统云可没有这种优惠。

DCloud拥有国内广泛的开发者，可以与云厂商谈判拿到非常低的价格。所以不管是服务器计算资源、还是短信、实人认证、一键登陆等云能力，uniCloud里的定价均低于阿里腾讯等云厂商的定价。

基于以上4点原因，uniCloud大幅降低了开发者云资源的租用成本。

除了云资源的成本，uniCloud还可以减少开发商的人工成本、招聘成本、沟通管理成本，这些成本更远大于云资源成本。

而有了uniCloud，这些门槛全都降了下去：

所以说，uniCloud是前端变全栈的最佳机会，只需花点时间熟读uniCloud的文档，你就可以成为全栈！

uniCloud最吸引人的是，它将开发效率提升了10倍以上。

在uniCloud推出的3年时间里，uni-app + uniCloud 已经变成了一个庞大的生态。包括非常多的工具、模块。

开发效率提升10倍，并非某个杀手功能的功劳，而是庞大的生态共同的作用。本章节篇幅较长，请耐心阅读。

2020年初，uniCloud刚发布，新冠肺炎突然来袭，各地涌现大量抗疫项目需求。

uni-app + uniCloud成为大家和病毒抢时间的重要利器。

各地迅速涌现了数百个基于uni体系的抗疫项目。详见：https://www.dcloud.io/ncp.html

当时一个抗疫项目的开发，仍然需要几十人天。

以出入管理登记 的项目为例，第一版做了10天，有4-5位全职或兼职工程师参与。

一年后的2021年春节，各地又大量出现了返乡人员信息登记 的需求。

项目需求类似，但此时的uniCloud生态建设已经完善，基于各种利器，返乡人员登记系统的开发人天数大幅削减，只花费0.0625人天！

uni云端一体生态的内容太多，让我们抽丝剥茧、归纳分类，以容易理解的方式讲解开发效率是怎么提升的。

这是云端一体生态里最容易理解的价值：大量开源模块。

以前的开源模块，基本端是端、云是云，没听说过云端一体的开源模块。

以用户模块为例，其实它有前端、也有云端。前端有注册、登录、修改密码等页面，云端有对应的逻辑代码和数据库。

现在有了uni-id，一个开源的、功能完善的、云端一体的用户模块。立即节省数人月的开发工作量。

上面的轮子，是与业务无关的通用轮子。除此之外，还有大量的云端一体的项目模板。 使用这些现成的项目模板，那开发效率更是极大幅的提升。过去5、6人月的项目，现在几天就能搞定上线！

在这里，我们还必须提到2个新概念：uni_module和datacom。

如果在第一层提效中，找不到现成的轮子，需要自己写代码时。那么首先要做的，是使用schema2code这个神器，自动生成代码。

uniCloud云数据的schema，是一项重要的创新。 为数据表编写schema，可以实现非常多功能：数据结构定义、权限管理、数据值域管理，以及非常神奇的功能 -- 《schema2code》

在传统开发中，有了数据库，可以生成crud后台接口。然后前端再写代码调用接口。

但在uni云端一体生态中，有了数据库的schema，可以直接生成云端一体的页面。而不仅仅是只生成接口。

schema2code，可以生成手机端的列表、详情或增删改页面，也可以生成admin管理端的所有数据管理功能的页面。

如下是schema2code的操作演示视频：

可以实战体验这个云端一体通讯录 的项目，几乎没有单独写代码。设计好通讯录的表schema，用schema2code即可生成这个项目。

前述提到的返乡人员管理项目，之所以只花费了半小时就可以做好，也是schema2code的功劳。

数据的权限管理也很简单，在schema中可以快速定义指定的数据记录或字段，只能由什么样角色或权限的人来操作。

数据入库的值域校验就更简单了。传统开发中，一个手机号的校验，需要在前端页面写一遍，服务器入库前再检查一遍，很多余。既然云端协同了，自然会优化掉这个问题。

现在只需在DB Schema中定义好手机号这个字段的可选值域，比如一个正则，那么schema2code将自动生成前端表单，且遵循schema的定义，只接受相同正则。

这样不但提高了开发效率，还可以避免传统开发中各种漏洞，保持严谨和一致性。

schema2code生成的代码清晰易读，易于二次开发。这比低代码平台更有效率、且完全开放开源，随意扩展。

如果schema2code仍不能满足你的需求，需要单独开发，那么只要操作数据库，clientDB 就是推荐使用的利器。

传统开发中，前端写request联网，后台写接收请求去查库，再返给前端，然后前台再绑定到data上....天天干这么枯燥的事情不烦吗？

uni-app提供了<unicloud-db>组件（代码块触发键是udb），在前端直接访问数据库，前所未有的高效和简洁，在大多数场景下完全不用写服务器代码！

比如uniCloud的云数据库有个user表，里面有字段id、name，查询id=1的用户数据，把名字显示在界面上，写法如下：

示例源码如下，请查看 pre > code 标签中的内容

是的，仅需5行代码，就可以完成过去前后端合计得写几十行代码才能完成的事情，代码量大幅减少到原来的十分之一。

无需担心前端直接访问数据库会造成安全隐患，上一节提过了DB Schema，在云端的schema中可以定义什么角色可以操作数据库。详见

clientDB技术，有前端的JS API和前端组件，为了进一步提高开发效率，clientDB还提供了几大利器： JQL是一种基于js的数据库操作语言，它改进了SQL语言的诸多不便之处。

可以看出，在uni云端一体生态中，开发者不但提高了效率、减少了成本，还得到了更强大的赋能工具。

如果clientDB仍然不能满足需求，必须编写云端代码，那么云对象的出现，彻底改变了后端开发json接口和前端联调的低效局面。

云对象把云端的代码变成对象方式，让前端js直接import这个对象，然后使用这个对象的方法，就像使用前端的js对象一样顺畅。

云端新加一个todo云对象，写一个add方法，代码如下：

示例源码如下，请查看 pre > code 标签中的内容

然后在客户端的js中，import这个todo对象，调用它的add方法

示例源码如下，请查看 pre > code 标签中的内容

HBuilderX、uni-app、uniCloud是三位一体、高效协同的。

HBuilderX提升了uni-app的开发效率，自然也将提升uniCloud的开发效率。并且三位一体，实现了以前无法想象的新突破。

在传统开发中，item是一个通过request返回的json，ide是不可能知道这个json的数据结构的，也就无法提示。

由于三位一体协同，HBuilderX可以解析本地schema文件，直接提示item后面的数据结构。避免开发者写错代码、减少服务器联调工作。

云对象的方法，HBuilderX同样可以完美解析，让编写客户端代码时直接提示云对象的方法、参数。

前端和云端都使用js编程语言，提高了沟通效率。

js和其他服务器语言，比如php或java，在过去需要Mock来翻译，这很多余。

在实际开发中，开发商应该安排人员按业务分工，专注于业务，一个业务模块的前端后端都由一个人负责。开发效率会比以前更高。

由于统一了技术栈，招聘效率、管理效率也会相应提升。

代码量减少到原来的十分之一，这自然可以让code review效率和白盒测试的效率也提升了十倍。

黑盒测试中，前后端对不齐的bug、权限漏洞等发生的概率也大幅减少。

因为serverless的免运维特点，开发商再也不用操心扩容、高并发、ddos攻击、安全漏洞补丁等一系列麻烦事。只需专注于自己的业务。

uniCloud是开发界的革命。在HBuilderX、uni-app、uniCloud三位一体的协同下、创新的功能设计下、丰富的生态和轮子支持下，开发者的开发效率，超过传统开发10倍以上。

目前uniCloud已发展3年多，活跃服务空间数万，云函数日请求数量过亿。请放心使用。

多年php/java工程师纷纷改用uniCloud，来看他们怎么说 https://mp.weixin.qq.com/s/p9GbRqRQuvEbmbpHJhZGmw

前端如何快速升级为全栈？- uniCloud开发者采访纪实 https://mp.weixin.qq.com/s/5Q7ulHlBzgjVl1bnGTI06Q

**Examples:**

Example 1 (html):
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

Example 2 (html):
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

Example 3 (js):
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

Example 4 (js):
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

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-push/introduction.html

文档已经迁移https://uniapp.dcloud.io/unipush-v2.html

---

## # 概述

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-id/app.html

**Contents:**
- # 概述
- # 目录结构
- # 前端页面
  - # 创建并配置uni-id的配置文件
  - # 初始化
  - # 配置
    - # 调试模式
    - # 登录方式
      - # 配置示例
    - # 隐私政策

uni-id-pages，是uni-id体系的一部分。

它基于uni-id-common提供了一批现成的、开源的、登录注册账户管理相关的前端页面和云端云对象。

它是一个云端一体页面组的uni_modules ，含前端页面和后端云对象（uni-id-co）。

开发者在项目中引入uni-id-pages，账户管理的功能无需自己再开发。由于源码的开放性和层次结构清晰，有二次开发需求也很方便调整。

下载地址：https://ext.dcloud.net.cn/plugin?name=uni-id-pages

需要在App.vue中初始化uni-id-pages的init.js文件

示例源码如下，请查看 pre > code 标签中的内容

路径：/uni_modules/uni-id-pages/config.js

示例源码如下，请查看 pre > code 标签中的内容

debug模式下，启动应用会自动发起一次网络请求（调用uni-id-co的getSupportedLoginType）。

检查：uni-id-pages客户端配置的登录方式，是否未在uniCloud服务端配置正确，否则抛出异常。

示例源码如下，请查看 pre > code 标签中的内容

如上示例配置，表示启用：账号密码登录、验证码登录。

示例源码如下，请查看 pre > code 标签中的内容

则表示启用：微信登录、验证码登录、账号密码登录。

平台差异性配置:如果你希望在不同的平台有不同的登录方式，直接使用条件编译 即可。如下配置，即表示仅在APP端启用短信验证码登录

示例源码如下，请查看 pre > code 标签中的内容

注意： iOS 的 AppStore 规则：应用若支持三方社交登录服务（如:一键登录、微信登录等），则必须同时向用户提供“以苹果账号登录”的选项。即：如果你的应用不支持三方登录，那么可以不带上苹果登录，如果你的应用支持三方登录，那必须同时把苹果登录也带上。

以上配置仅开启前端登录入口，实现功能还需：

一款规范的小程序或App要上架到国内应用商店必须提供《隐私政策和用户使用协议》，参考模版：隐私权政策模板.zip

推荐使用：HBuilderX编辑器，以markdown文档格式编辑《隐私政策和用户使用协议》，通过在文档中鼠标右键一键分享 上传到前端网页托管获得链接

用户如果没有设置密码，在登录后会跳转设置密码页面

此功能默认不开启, 开启请将 setPasswordAfterLogin 设置为 true，如下：

示例源码如下，请查看 pre > code 标签中的内容

如果不需要强制设置密码可以将 allowSkip 设置为 true 用户可以选择跳过设置密码。

uni-id-pages包含：账号注册、免密登录、头像更换、修改昵称、绑定手机号码、找回密码、注销账号等页面。插件地址

项目中常有打开登录页面的需求，这里对登录页面展开介绍；包括两类登录方式：

执行uni.navigateTo打开登录页面，会默认使用配置中loginTypes值的第一项为登录方式。

例如loginTypes：["weixin","apple","univerify"]会以weixin，即微信登录为默认登录方式

uni-id-pages支持通过传递参数type，指定登录方式。例如：指定苹果登录，使用如下代码即可

示例源码如下，请查看 pre > code 标签中的内容

可以配套使用uniIdRouter；当用户未登录，但访问了需强制登录的页面，或接口提示token无效或过期（响应体以TOKEN_INVALID开头）时均需要打开登录页面。你需要把以上两个路径路径定义为loginPage。

为了便于集成uni-id-pages的项目监听到登录和注销登录事件，提供了两个全局事件：uni-id-pages-login-success，uni-id-pages-logout。开发者可以通过uni.$on 来监听这些事件。

**Examples:**

Example 1 (unknown):
```unknown
├─uni_modules                                         存放uni_module规范的插件。
│    ├─其他module
│    └─uni-id-pages
│        ├─uniCloud
│        │    └─cloudfunctions                        云函数目录
│        │        └─uni-id-co                         集成调用uni-id方法的云对象
│        │            ├─common                        公用逻辑
│        │            ├─config                        配置
│        │            │  └─permission.js              调用接口所需的权限配置
│        │            ├─lang                          国际化目录
│        │            ├─lib                           基础功能，不建议修改此目录下文件
│        │            │  ├─third-party                三方平台接口
│        │            │  └─utils                      基础功能
│        │            ├─middleware                    中间件
│        │            └─module                        分模块存放的云对象方法
│        ├─common
│        │    ├─login-page.scss                       登录页面公共样式
│        │    ├─login-page.mixin.js                   登录页面公共mixin文件
│        │    └─loginSuccess.js                       登录成功后执行的文件
│        ├─components
│        │    ├─cloud-image                           uniCloud云存储图片解析组件
│        │    │    └─cloud-image.vue
│        │    ├─uni-id-pages-agreements               同意用户服务协议&隐私政策条款组件
│        │    │    └─uni-id-pages-agreements.vue
│        │    ├─uni-id-pages-avatar                   用户头像组件
│        │    │    └─uni-id-pages-avatar.vue
│        │    ├─uni-id-pages-bind-mobile              通过微信获取手机号码绑定个人资料
│        │    │    └─uni-id-pages-bind-mobile.vue
│        │    ├─uni-id-pages-email-form               邮箱验证码组件
│        │    │    └─uni-id-pages-email-form.vue
│        │    ├─uni-id-pages-fab-login                悬浮的切换登录方式组件
│        │    │    └─uni-id-pages-fab-login.vue
│        │    ├─uni-id-pages-sms-form                 获取短信验证码组件
│        │    │    └─uni-id-pages-sms-form.vue
│        │    └─uni-id-pages-user-profile             获取用户信息组件
│        │        └─uni-id-pages-user-profile.vue
│        ├─pages
│        │    ├─common
│        │    │    └─webview                          用于实现应用内浏览或打开《用户协议和隐私协议》URL链接页面
│        │    │        └─webview.vue
│        │    ├─login                        
│        │    │    ├─login-smscode.vue                短信验证码登录
│        │    │    ├─login-withoutpwd.vue             免密码登录
│        │    │    └─login-withpwd.vue                密码登录
│        │    ├─register                    
│        │    │    ├─register.vue                     通过用户名密码注册账号
│        │    │    ├─register-admin.vue               创建超级管理员
│        │    │    ├─register-by-email.vue            通过邮箱验证码注册账号
│        │    │    └─validator.js                     注册账号页的表单验证规则文件
│        │    ├─retrieve                              
│        │    │    ├─retrieve-by-email.vue            通过邮箱验证码重置密码
│        │    │    └─retrieve.vue					            通过手机验证码重置密码
│        │    └─userinfo
│        │        ├─bind-mobile.vue                   绑定手机号码
│        │        ├─change_pwd.vue                    修改密码
│        │        ├─cropImage.vue                     裁剪图片
│        │        ├─deactivate.vue                    注销账号
│        │        ├─set-pwd.vue                       设置密码
│        │        ├─realname-verify                   实名认证
│        │        └─userinfo.js                       注册账号页的表单验证规则文件
│        ├─static                                     静态资源目录
│        ├─changelog.md                               更新日志
│        ├─config.js                                  uni-id-pages的配置文件
│        ├─init.js                                    初始化文件
│        ├─package.json                               包管理文件
│        └─readme.md                                  插件自述文件
```

Example 2 (js):
```js
<script>
	import uniIdPageInit from '@/uni_modules/uni-id-pages/init.js';
	export default {
	onLaunch: async function() {
	console.log('App Launch')
	await uniIdPageInit()
},
	onShow: function() {
	console.log('App Show')
},
	onHide: function() {
	console.log('App Hide')
}
}
</script>
```

Example 3 (js):
```js
<script>
	import uniIdPageInit from '@/uni_modules/uni-id-pages/init.js';
	export default {
	onLaunch: async function() {
	console.log('App Launch')
	await uniIdPageInit()
},
	onShow: function() {
	console.log('App Show')
},
	onHide: function() {
	console.log('App Hide')
}
}
</script>
```

Example 4 (js):
```js
export default {
	//调试模式
	"debug":true,
	/*
		登录类型 未列举到的或运行环境不支持的，将被自动隐藏。
		如果需要在不同平台有不同的配置，直接用条件编译即可
	*/
	"loginTypes": [
		"univerify",
		"weixin",
		"username",
		"apple",
		"smsCode"
	],
	//政策协议
	"agreements": {
		"serviceUrl": "https://xxx", //用户服务协议链接
		"privacyUrl": "https://xxx", //隐私政策条款链接
		// 哪些场景下显示，1.注册（包括注册并登录，如：微信登录、苹果登录、短信验证码登录）、2.登录（如：用户名密码登录）、3. 实名认证
		"scope": ['register', 'login', 'realNameVerify']
	},
	// 提供各类服务接入（如微信登录服务）的应用id
	"appid":{
		"weixin":{
			// 微信公众号的appid，来源:登录微信公众号（https://mp.weixin.qq.com）-> 设置与开发 -> 基本配置 -> 公众号开发信息 -> AppID
			"h5":"wx111111111111111",
			// 微信开放平台的appid，来源:登录微信开放平台（https://open.weixin.qq.com） -> 管理中心 -> 网站应用 -> 选择对应的应用名称，点击查看 -> AppID
			"web":"wx22222222222222"
		}
	},
	/**
	 * 密码强度
	 * super（超强：密码必须包含大小写字母、数字和特殊符号，长度范围：8-16位之间）
	 * strong（强: 密密码必须包含字母、数字和特殊符号，长度范围：8-16位之间）
	 * medium (中：密码必须为字母、数字和特殊符号任意两种的组合，长度范围：8-16位之间)
	 * weak（弱：密码必须包含字母和数字，长度范围：6-16位之间）
	 * 为空或false则不验证密码强度
	 */
	"passwordStrength":"medium",
	/**
	 * 登录后允许用户设置密码（只针对未设置密码得用户）
	 * 开启此功能将 setPasswordAfterLogin 设置为 true 即可
	 * "setPasswordAfterLogin": false
	 *
	 * 如果允许用户跳过设置密码 将 allowSkip 设置为 true
	 * "setPasswordAfterLogin": {
	 *   "allowSkip": true
	 * }
	 * */
	"setPasswordAfterLogin": false
}
```

---

## # uniCloud快速上手

**URL:** https://doc.dcloud.net.cn/uniCloud/quickstart.html

**Contents:**
- # uniCloud快速上手
- # hello uniCloud
  - # 体验示例
  - # 运行 Hello uniCloud 源码
- # 开发自己的第一个uniCloud项目
- # cli项目中使用uniCloud
- # uni-app项目使用uniCloud
- # web控制台
  - # 编辑数据库数据注意事项
    - # 添加日期

Hello uniCloud，是一个示例，演示了 uniCloud 的各种能力。

这个示例目前只发布了h5版本和Android app版。

Hello uniCloud部署了3套，分别连接uniCloud的支付宝云版、阿里云版和腾讯云版。

h5版地址（发布在uniCloud的前端网页托管上）

由于该示例未适配pc宽屏，如使用pc浏览器打开地址，建议F12打开控制台，使用手机模式预览。

apk地址（发布在uniCloud的云存储上）

Hello uniCloud 的源码地址：https://ext.dcloud.net.cn/plugin?id=4082

在 HBuilderX 新建项目界面，选择uni-app项目，选择 Hello uniCloud 项目模板。

HBuilderX 会在项目创建后弹出 uniCloud初始化向导，根据向导部署

HBuilderX中新建项目，选择uni-app项目，并勾选启用uniCloud，在右侧选择服务供应商（支付宝云、阿里云、腾讯云）

项目名称随意，比如 firstunicloud

一个开发者可以拥有多个服务空间，每个服务空间都是一个独立的serverless云环境，不同服务空间之间的云函数、数据库、存储都是隔离的。

对项目根目录uniCloud点右键选择关联云服务空间，绑定之前创建的服务空间，或者新建一个服务空间。

uniCloud项目创建并绑定服务空间后，开发者可以创建云函数（云对象是云函数的一种，云函数可泛指普通云函数和云对象）。

在uniCloud/cloudfunctions目录右键创建云函数/云对象

如果该云函数/云对象还需要引入其他js，可在index.js入口文件中引用。

初学者，建议从云对象学起，比云函数更加简单直观。

在本教程中，我们创建一个云对象名为 helloco。

打开index.obj.js，我们为它添加一个 sum 方法，逻辑就是接收传入a和b2个参数，返回求和结果。

示例源码如下，请查看 pre > code 标签中的内容

在项目首页，pages/index/index.vue 里，添加一个按钮，点击后执行异步方法sum。

js 中 import 这个 helloco 对象，调用它的 sum 方法

示例源码如下，请查看 pre > code 标签中的内容

将项目运行到浏览器或其他平台，点页面上的按钮，控制台会打印结果：3

HBuilderX自带一个云函数本地运行环境，运行项目时也默认选择连接本地云函数。可以在底部控制台中的前端控制台右上角进行切换。

可以对helloco云对象点右键上传到uniCloud服务空间，然后在前端控制台右上角切换为连接云端云函数，那么此时客户端连接的就是真正的现网uniCloud服务器了。

到此为止，你已经开发了第一个 first uniCloud 项目，完成了客户端和服务器的第一次交互。

这个云对象只做了一个求和运算，实际开发中不需要在服务器求和，前端就可以求和。服务器应该做更复杂的事情。

但你可以通过这个示例感知uniCloud的开发，其实非常简单。尤其是云对象，打破了服务器做接口传json给前端的传统，让云端服务对象化，让服务器代码像写前端js一样、清晰。

接下来，建议通读文档，进一步学习掌握uniCloud。

如果要在cli项目中使用uniCloud，可以参考以下步骤

如果您有一个现有的 uni-app 项目，并希望将其与 uniCloud 集成，可以按照以下步骤操作：

打开HBuilderX后，点击菜单栏的 文件 > 导入 > 从本地目录导入（或者Git/SVN）

在项目根目录右键，选择创建uniCloud云服务空间， 选择具体云厂商后创建。

在uniCloud目录右键，选择关联服务空间或项目...，选择之前创建的服务空间。如没有服务空间，请在uniCloud控制台 创建。

在uniCloud目录右键，选择初始化向导，按照操作提示上传云函数和数据库schema。

在HBuilderX中运行项目，即可在前端调用云函数和操作数据库。

web控制台网址：https://unicloud.dcloud.net.cn

在HX中对 uniCloud 目录点右键，或者在帮助菜单中，均有入口链接。

在web控制台可以对数据库进行编辑。在json文档中，输入字符串、数字、bool值都是常规的操作。但有2种特殊数据类型，时间和地理位置，在编辑时有特殊的写法，请注意：

在web控制台添加/修改数据时，如果输入"2020-12-02 12:12:12"会变成字符串，而不是日期格式。此时需通过以下方式添加日期类型数据。

示例源码如下，请查看 pre > code 标签中的内容

注：时间戳无需如此复杂。时间戳只需直接输入不加引号的数字即可。

示例源码如下，请查看 pre > code 标签中的内容

文档已移至：Web中使用uniCloud的跨域处理

**Examples:**

Example 1 (js):
```js
module.exports = {
	sum(a, b) {
		// 此处省略a和b的有效性校验
		return a + b
	}
}
```

Example 2 (js):
```js
module.exports = {
	sum(a, b) {
		// 此处省略a和b的有效性校验
		return a + b
	}
}
```

Example 3 (html):
```html
<template>
	<view class="content">
		<button @click="testco()">请求云对象的方法</button>
	</view>
</template>

<script>
	export default {
		data() {
			return {
			}
		},
		methods: {
			async testco() { // 注意异步
				const helloco = uniCloud.importObject('helloco') // 导入云对象
				try {
					const res = await helloco.sum(1,2) //导入云对象后就可以直接调用该对象的sum方法了，注意使用异步await
					console.log(res) // 结果是3
				} catch (e) {
					console.log(e)
				}
			}
		}
	}
</script>
```

Example 4 (html):
```html
<template>
	<view class="content">
		<button @click="testco()">请求云对象的方法</button>
	</view>
</template>

<script>
	export default {
		data() {
			return {
			}
		},
		methods: {
			async testco() { // 注意异步
				const helloco = uniCloud.importObject('helloco') // 导入云对象
				try {
					const res = await helloco.sum(1,2) //导入云对象后就可以直接调用该对象的sum方法了，注意使用异步await
					console.log(res) // 结果是3
				} catch (e) {
					console.log(e)
				}
			}
		}
	}
</script>
```

---

## # uniCloud快速上手

**URL:** https://doc.dcloud.net.cn/uniCloud/quickstart

**Contents:**
- # uniCloud快速上手
- # hello uniCloud
  - # 体验示例
  - # 运行 Hello uniCloud 源码
- # 开发自己的第一个uniCloud项目
- # cli项目中使用uniCloud
- # uni-app项目使用uniCloud
- # web控制台
  - # 编辑数据库数据注意事项
    - # 添加日期

Hello uniCloud，是一个示例，演示了 uniCloud 的各种能力。

这个示例目前只发布了h5版本和Android app版。

Hello uniCloud部署了3套，分别连接uniCloud的支付宝云版、阿里云版和腾讯云版。

h5版地址（发布在uniCloud的前端网页托管上）

由于该示例未适配pc宽屏，如使用pc浏览器打开地址，建议F12打开控制台，使用手机模式预览。

apk地址（发布在uniCloud的云存储上）

Hello uniCloud 的源码地址：https://ext.dcloud.net.cn/plugin?id=4082

在 HBuilderX 新建项目界面，选择uni-app项目，选择 Hello uniCloud 项目模板。

HBuilderX 会在项目创建后弹出 uniCloud初始化向导，根据向导部署

HBuilderX中新建项目，选择uni-app项目，并勾选启用uniCloud，在右侧选择服务供应商（支付宝云、阿里云、腾讯云）

项目名称随意，比如 firstunicloud

一个开发者可以拥有多个服务空间，每个服务空间都是一个独立的serverless云环境，不同服务空间之间的云函数、数据库、存储都是隔离的。

对项目根目录uniCloud点右键选择关联云服务空间，绑定之前创建的服务空间，或者新建一个服务空间。

uniCloud项目创建并绑定服务空间后，开发者可以创建云函数（云对象是云函数的一种，云函数可泛指普通云函数和云对象）。

在uniCloud/cloudfunctions目录右键创建云函数/云对象

如果该云函数/云对象还需要引入其他js，可在index.js入口文件中引用。

初学者，建议从云对象学起，比云函数更加简单直观。

在本教程中，我们创建一个云对象名为 helloco。

打开index.obj.js，我们为它添加一个 sum 方法，逻辑就是接收传入a和b2个参数，返回求和结果。

示例源码如下，请查看 pre > code 标签中的内容

在项目首页，pages/index/index.vue 里，添加一个按钮，点击后执行异步方法sum。

js 中 import 这个 helloco 对象，调用它的 sum 方法

示例源码如下，请查看 pre > code 标签中的内容

将项目运行到浏览器或其他平台，点页面上的按钮，控制台会打印结果：3

HBuilderX自带一个云函数本地运行环境，运行项目时也默认选择连接本地云函数。可以在底部控制台中的前端控制台右上角进行切换。

可以对helloco云对象点右键上传到uniCloud服务空间，然后在前端控制台右上角切换为连接云端云函数，那么此时客户端连接的就是真正的现网uniCloud服务器了。

到此为止，你已经开发了第一个 first uniCloud 项目，完成了客户端和服务器的第一次交互。

这个云对象只做了一个求和运算，实际开发中不需要在服务器求和，前端就可以求和。服务器应该做更复杂的事情。

但你可以通过这个示例感知uniCloud的开发，其实非常简单。尤其是云对象，打破了服务器做接口传json给前端的传统，让云端服务对象化，让服务器代码像写前端js一样、清晰。

接下来，建议通读文档，进一步学习掌握uniCloud。

如果要在cli项目中使用uniCloud，可以参考以下步骤

如果您有一个现有的 uni-app 项目，并希望将其与 uniCloud 集成，可以按照以下步骤操作：

打开HBuilderX后，点击菜单栏的 文件 > 导入 > 从本地目录导入（或者Git/SVN）

在项目根目录右键，选择创建uniCloud云服务空间， 选择具体云厂商后创建。

在uniCloud目录右键，选择关联服务空间或项目...，选择之前创建的服务空间。如没有服务空间，请在uniCloud控制台 创建。

在uniCloud目录右键，选择初始化向导，按照操作提示上传云函数和数据库schema。

在HBuilderX中运行项目，即可在前端调用云函数和操作数据库。

web控制台网址：https://unicloud.dcloud.net.cn

在HX中对 uniCloud 目录点右键，或者在帮助菜单中，均有入口链接。

在web控制台可以对数据库进行编辑。在json文档中，输入字符串、数字、bool值都是常规的操作。但有2种特殊数据类型，时间和地理位置，在编辑时有特殊的写法，请注意：

在web控制台添加/修改数据时，如果输入"2020-12-02 12:12:12"会变成字符串，而不是日期格式。此时需通过以下方式添加日期类型数据。

示例源码如下，请查看 pre > code 标签中的内容

注：时间戳无需如此复杂。时间戳只需直接输入不加引号的数字即可。

示例源码如下，请查看 pre > code 标签中的内容

文档已移至：Web中使用uniCloud的跨域处理

**Examples:**

Example 1 (js):
```js
module.exports = {
	sum(a, b) {
		// 此处省略a和b的有效性校验
		return a + b
	}
}
```

Example 2 (js):
```js
module.exports = {
	sum(a, b) {
		// 此处省略a和b的有效性校验
		return a + b
	}
}
```

Example 3 (html):
```html
<template>
	<view class="content">
		<button @click="testco()">请求云对象的方法</button>
	</view>
</template>

<script>
	export default {
		data() {
			return {
			}
		},
		methods: {
			async testco() { // 注意异步
				const helloco = uniCloud.importObject('helloco') // 导入云对象
				try {
					const res = await helloco.sum(1,2) //导入云对象后就可以直接调用该对象的sum方法了，注意使用异步await
					console.log(res) // 结果是3
				} catch (e) {
					console.log(e)
				}
			}
		}
	}
</script>
```

Example 4 (html):
```html
<template>
	<view class="content">
		<button @click="testco()">请求云对象的方法</button>
	</view>
</template>

<script>
	export default {
		data() {
			return {
			}
		},
		methods: {
			async testco() { // 注意异步
				const helloco = uniCloud.importObject('helloco') // 导入云对象
				try {
					const res = await helloco.sum(1,2) //导入云对象后就可以直接调用该对象的sum方法了，注意使用异步await
					console.log(res) // 结果是3
				} catch (e) {
					console.log(e)
				}
			}
		}
	}
</script>
```

---
