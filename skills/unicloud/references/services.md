# Unicloud - Services

**Pages:** 13

---

## # 快速入门

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-live/quick-start.html

**Contents:**
- # 快速入门
- # 快速开始
  - # 开通服务
  - # 步骤一 添加推流域名与拉流域名
  - # 步骤二 配置推拉流域名CNAME
    - # CNAME 生效验证
    - # 配置 SSL 证书（可选）
  - # 步骤三 生成推流地址和拉流地址
  - # 步骤四 直播推流
    - # live-pusher 组件推流

uni直播提供了推拉流、直播回放、直播统计等功能。本文档将指导您快速开始使用uni直播。

参考uni直播服务开通文档，了解如何开通uni直播服务。

使用uni直播服务前，您需要拥有至少一个已备案的域名。推流域名与拉流域名不能是同一个域名，但可以是同一域名下的两个不同子域名。

完成上一步骤后，在域名管理页面，您会看到推流域名和拉流域名的CNAME信息。

现在您需要在域名服务商处添加CNAME解析，将您的推流域名和拉流域名指向uni直播的CDN加速域名。

以下以阿里云为例，说明如何添加CNAME解析：

可以通过阿里云网络拨测工具 来验证您的CNAME解析是否生效。

输入您的推流域名或拉流域名，点击立即检测按钮，查看解析结果。

解析结果中应显示uni直播提供的CNAME地址，表示CNAME解析已成功生效。

由于原生浏览器的安全要求，若您需要在浏览器进行直播播放，您需要为推流、播放域名配置SSL证书，具体请参见

推流地址和拉流地址是用于推送直播流和拉取直播流播放的域名，您可以在uni直播控制台中生成，具体生成步骤如下：

uni-app和uni-app x 均支持使用 live-pusher 组件推流， 也可以在其他第三方推流软件中使用，详见

参考 uni-app live-pusher 或uni-app x live-pusher 组件文档，在您的应用中使用live-pusher组件进行直播推流。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

在uni-app 中，小程序端使用live-player 组件进行直播拉流；web/app端，使用video 组件进行直播拉流。

在uni-app x中，app端和小程序都使用live-player 组件进行直播拉流。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

您可以在uni直播控制台 或者使用uni直播扩展库生成这些地址。

泛指直播音视频数据的传输，它能够被作为一个稳定的和连续的流通过网络传输给观众观看。

直播地址中的URL域名，通过URL域名进行直播业务VDN分发和加速，域名类型分为RTMP推流、RTMP播放、HLS播放、TS切片、HDL播放及直播封面域名。

指主播通过业务服务端从直播云平台获取到的推流地址，将采集的流媒体通过推流地址实时的推送至直播云接收端。

拉流是指通过直播云平台到用户指定的源站拉取直播流的过程。

业务服务端从直播云平台获取到RTMP协议的URL地址，用来进行直播推流及加速。

指观众在观看直播时，播放器使用的播放地址，亦指播放端拉流地址。

通过对推流、播放及对直播流相关处理的URL进行加密，验证用户访问权限。

直播转码是将视频码流转换成另一个视频码流功能。通过转码，可以改变原始码流的编码格式、分辨率和码率等参数，从而适应不同终端和网络环境的播放。以适配不同的网络带宽、不同的终端处理能力、不同的延时要求，满足不同的用户需求。

H.264是由ITU-T视频编码专家组（VCEG）和ISO/IEC动态图像专家组（MPEG）联合组成的联合视频组（JVT）提出的，高度压缩数字视频编解码器标准，同时也是MPEG-4第十部分。拥有低码率、图像质量高、容错能力强和网络适应性强等优点。

H.265是ITU-T视频编码专家组（VCEG）继H.264之后所制定的新的视频编码标准。H.265标准围绕着现有的视频编码标准H.264，保留原来的某些技术，同时对一些相关的技术加以改进。新技术使用先进的技术用以改善码流、编码质量、延时和算法复杂度之间的关系，达到最优化设置。

RTMP（Real-Time Messaging Protocol）是一种用于音视频数据传输的协议，广泛应用于直播推流。

SRT（Secure Reliable Transport）是一种低延迟、高可靠性的传输协议，适用于直播推流。

WHIP（WebRTC HTTP Ingest Protocol）是一种基于HTTP的推流协议，适用于WebRTC直播推流。

RTMP（Real-Time Messaging Protocol）是一种用于音视频数据传输的协议，广泛应用于直播拉流。

HLS（HTTP Live Streaming）是一种基于HTTP的流媒体传输协议，适用于直播拉流。

FLV（Flash Video）是一种基于Flash的流媒体传输协议，适用于直播拉流。

DASH（Dynamic Adaptive Streaming over HTTP）是一种基于HTTP的自适应流媒体传输协议，适用于直播拉流。

WHEP（WebRTC HTTP Egress Protocol）是一种基于HTTP的拉流协议，适用于WebRTC直播拉流。

SRT（Secure Reliable Transport）是一种低延迟、高可靠性的传输协议，适用于直播拉流。

**Examples:**

Example 1 (html):
```html
<live-pusher
    id='livePusher'
    ref="livePusher"
    class="livePusher"
    url=""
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
```

Example 2 (html):
```html
<live-pusher
    id='livePusher'
    ref="livePusher"
    class="livePusher"
    url=""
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
```

Example 3 (html):
```html
<script>
    export default {
        data() {
            return {}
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

Example 4 (html):
```html
<script>
    export default {
        data() {
            return {}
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

---

## # uni直播控制台操作指南

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-live/service.html

**Contents:**
- # uni直播控制台操作指南
- # 业务开通
- # 业务充值
  - # 充值保证金
  - # 充值余额
- # 直播设置
  - # 域名设置
    - # 添加推流域名
    - # 推流域名配置
      - # 时间戳防盗链

uni直播是延迟计费的，使用前需要先充值200元保证金，用于欠费的担保。保证金是账号级的、可在不同业务间复用，若你在使用其他uniCloud服务时 ，已充值保证金，则无需重复充值。

在uniCloud web控制台前往【费用中心】-【按量余额充值】充值保证金（若保证金账户余额≥200元则无需充值）

在uni直播控制台前往【账户信息】-点击【充值】按钮充值余额。

在使用uni直播服务前，必须先添加至少一个推流域名和一个拉流域名，并配置域名解析。 一个域名只能设置为一种类型，不能同时作为推流域名和拉流域名。

点击绑定推流域名卡片后的绑定域名按钮，打开绑定推流域名弹窗。

点击确定绑定按钮，绑定域名，绑定成功后会在列表中看到推流域名的CNAME，在域名服务商处添加CNAME解析。

开启时间戳防盗链可以对推流地址进行请求鉴权，减少恶意推流，保护用户资产。

点击顶部防盗链设置选项卡，开启时间戳防盗链

开通uni直播服务时，直播存储功能默认开启，同时会创建直播专用的存储空间。

直播存储中会保存直播TS切片，截图文件及回放.m3u8或者.mp4文件。

直播TS切片文件不会一直保存，保存时间由存储过期天数控制，过期文件会自动清理。

直播截图功能默认不开启，开启后在直播过程中会按照设置的截图间隔生成截图文件。

截图文件仅支持 JPG 和 PNG 格式图片。

空间授权只有在使用云函数调用uni直播扩展库时才需要配置。

在云函数中使用uni直播扩展库时，需要授权服务空间允许访问uni直播服务，否则无法在云函数中使用uni直播扩展库。

开启后，推流开始、结束时发送通知请求到指定的 URL 地址

uni直播流管理提供直播流的创建、删除、封禁流等功能，同时支持推拉流地址生成。

数据-直播记录：可查询直播流的历史直播记录。

数据-流数据：查询推流的帧率和码率等信息。

封禁直播流：在遇到鉴权推流地址暴露、用户恶意推流等情况的时候，可以对直播进行封禁操作。

删除直播流：只有在直播流离线时才可删除直播流。

uni直播支持自动创建推流及拉流地址，无需提前创建直播流。 只要添加了推流域名和拉流域名，并且完成域名解析、鉴权（可选）等操作。 即可快速生成推流地址和拉流地址。

直播过程中会生成直播TS切片文件，截图文件和回放文件，这些文件会保存在直播存储中。

在播放回放时，需要提前在直播设置-录制设置中，绑定回放域名。

直播开始后会自动录制直播流，并在直播结束生成回放文件，格式为 .m3u8。

在直播存储中以目录形式展示，目录名为直播流名称。每个直播流目录下保存每一次直播的回放文件。

回放文件的名称格式为：[直播开始时间]-[直播结束时间].m3u8。

uni直播控制台提供了回放的预览功能，点击回放文件后面的预览按钮，即可在新窗口中预览回放。

默认不启用直播截图，如需启用请在直播设置-录制设置中开启截图功能。

在直播存储中以目录形式展示，目录名为直播流名称。每个直播流目录下保存该直播流的所有截图文件。

回放文件的名称格式为：[截图时间毫秒时间戳].[格式]。

播放回放时，需要在域名设置中绑定回放域名。

用量统计服务提供了推流域名和拉流域名消耗的流量查询及峰值带宽查询。

用量统计支持按照域名和直播流名称以及时间范围查询。

直播记录支持按照域名和直播流名称以及时间范围查询。

查询某个直播流在推流过程中的数据，支持查询播放带宽、播放次数、推流码率及音视频帧率。

七牛云提供了服务等级协议（SLA），以七牛云官网标准协议为准。

七牛直播云服务等级协议（SLA）：https://www.qiniu.com/agreements/sla/pili

七牛云用户协议：https://www.qiniu.com/agreements/user-agreement

隐私政策：https://www.qiniu.com/agreements/privacy-right

如果您购买了七牛云版的uni直播的，且七牛云未满足其承诺的服务标准，则可以索赔。

DCloud将负责为您协调七牛云的赔偿。赔偿标准和相关规定见上述服务等级协议。

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/sms/dev.html

**Contents:**
  - # 云函数API
    - # 云函数使用短信扩展库
    - # 参数templateId说明
    - # 返回值
    - # 错误码说明
    - # 调用示例
  - # 发送失败注意
- # 群发短信
- # 常见问题
- # 关于短信签名实名资质信息完善提醒

自HBuilderX 3.3.0起，本接口支持传入phoneList参数批量发送短信，其他参数均于发送单条短信相同

自HBuilderX 3.4.0起云函数需启用扩展库uni-cloud-sms之后才可以调用sendSms接口，详细说明见：云函数使用短信扩展库

自HBuilderX 2.8.1起，uniCloud内置了短信发送API。给开发者提供更方便、更便宜的短信发送能力。

该服务类似小程序的模板消息，在一个固定模板格式的文字里自定义某些字段，而不是所有文字都可以随便写。

使用本功能需要在uniCloud控制台 开通并充值，教程参考短信服务开通指南

因涉及费用，为保障安全，本能力应该在云函数中调用，而不是在前端调用。

云函数API名称：uniCloud.sendSms

自HBuilderX 3.4.0起，短信相关功能移至扩展库uni-cloud-sms内。在一段时间内无论开发者是否使用扩展库云函数都可以正常使用uniCloud.sendSms。HBuilderX 3.4.0及之后的版本上传云函数时如果没有指定使用uni-cloud-sms扩展库的云函数将无法调用uniCloud.sendSms接口。

在云函数的package.json内添加uni-cloud-sms的引用即可为云函数启用此扩展，无需做其他调整，完整的package.json示例如下：

示例源码如下，请查看 pre > code 标签中的内容

按照国家法律和运营商要求，每个要发送短信的应用，需要备案其短信模板，并且经过运营商的审核。通过审核的模板，会得到一个templateId。

短信签名： 即短信内容开头的【xxx】，可选内容为App或小程序名称、网站名称、企业名称（可使用简称，但需具备辨识度）、商标名称。如【DCloud】，即是DCloud官方发送短信的签名。签名的作用是明确告知用户该短信由什么样的主体发送。签名内容只允许包含中文、英文、数字，签名的长度限制为2-8位。

模板内容： 短信模板必然以短信签名作为开头，其内容中允许有一定的变量，以满足灵活性需求。变量用${}包裹。

例如：【hello uni-app】验证码：${code}，${expMinute}分钟内有效，请勿泄露并尽快验证。

在实际发送短信时，在短信API中传入该模板ID，然后传入合适的变量，最终发送的短信将变为： 【hello uni-app】验证码：123465，用于注册，15分钟内有效，请勿泄露并尽快验证。

运营商目前审核比较严格，处于开发阶段的应用可能无法通过运营商的审核。为方便开发者测试短信功能，DCloud 提供了一个测试模板，该模板的templateId为：uni_sms_test，内容为：【统一应用软件】尊敬的用户，您的验证码是：${code}。5分钟内有效，请尽快验证。请勿泄漏您的验证码。

接口调用失败时会直接抛出错误，调用成功时才会有返回值。

注意接口调用成功不代表短信发送成功，比如目标手机关机会导致短信发送失败。真实的短信发送成功与否请在uniCloud控制台-短信服务-发送记录 查看发送记录。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如有客户关怀、会员服务、电商活动、新品上线等场景需要给用户发送短信时，通过uni-admin群发短信功能，无需开发，及时送达用户。 群发短信配置

支持给用户打标签分组，按照分组群发短信，可以同时给多个分组群发 短信模板变量支持从数据库表字段中读取 发送前预览短信内容；防止内容错误，提高发送成功率

发送短信方法(uniCloud.sendSms) 遇到的常见的错误

更多问题：欢迎加入DCloud短信技术交流群咨询。

根据工信部及各级运营商最新要求，短信内容提供者需报备相关资质信息。若短信签名与企业资质主体无关联，新申请的签名将被运营商驳回，存量签名也可能面临审核并被强制下线。

平台正在进行存量签名合规性核查，如您的短信签名不符合上述规范，请尽快补充相关资质信息。

**Examples:**

Example 1 (js):
```js
{
	"name": "uni-sms",
	"extensions": {
		"uni-cloud-sms": {} // 启用短信扩展，值为空对象即可
	}
}
```

Example 2 (js):
```js
{
	"name": "uni-sms",
	"extensions": {
		"uni-cloud-sms": {} // 启用短信扩展，值为空对象即可
	}
}
```

Example 3 (js):
```js
// 发送单条短信示例
'use strict';
exports.main = async (event, context) => {
  try {
    const res = await uniCloud.sendSms({
      appid: '__UNI__xxxxxxx',
      phone: '188********',
      templateId: '100**', // 请替换为自己申请的模板id
      data: {
        name: 'DCloud',
        code: '123456',
        expMinute: '3',
      }
    })
    // 调用成功，请注意这时不代表发送成功
    return res
  } catch(err) {
    // 调用失败
    console.log(err.errCode)
    console.log(err.errMsg)
    return {
      code: err.errCode,
      msg: err.errMsg
    }
  }
};

// 批量发送短信示例
'use strict';
exports.main = async (event, context) => {
  try {
    const res = await uniCloud.sendSms({
      appid: '__UNI__xxxxxxx',
      phoneList: ['188********', '138********'],
      templateId: '100**', // 请替换为自己申请的模板id
      data: {
        name: 'DCloud',
        code: '123456',
        expMinute: '3',
      }
    })
    // 调用成功，请注意这时不代表发送成功
    return res
  } catch(err) {
    // 调用失败
    console.log(err.errCode)
    console.log(err.errMsg)
    return {
      code: err.errCode,
      msg: err.errMsg
    }
  }
};
```

Example 4 (js):
```js
// 发送单条短信示例
'use strict';
exports.main = async (event, context) => {
  try {
    const res = await uniCloud.sendSms({
      appid: '__UNI__xxxxxxx',
      phone: '188********',
      templateId: '100**', // 请替换为自己申请的模板id
      data: {
        name: 'DCloud',
        code: '123456',
        expMinute: '3',
      }
    })
    // 调用成功，请注意这时不代表发送成功
    return res
  } catch(err) {
    // 调用失败
    console.log(err.errCode)
    console.log(err.errMsg)
    return {
      code: err.errCode,
      msg: err.errMsg
    }
  }
};

// 批量发送短信示例
'use strict';
exports.main = async (event, context) => {
  try {
    const res = await uniCloud.sendSms({
      appid: '__UNI__xxxxxxx',
      phoneList: ['188********', '138********'],
      templateId: '100**', // 请替换为自己申请的模板id
      data: {
        name: 'DCloud',
        code: '123456',
        expMinute: '3',
      }
    })
    // 调用成功，请注意这时不代表发送成功
    return res
  } catch(err) {
    // 调用失败
    console.log(err.errCode)
    console.log(err.errMsg)
    return {
      code: err.errCode,
      msg: err.errMsg
    }
  }
};
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/redis-buy.html

**Contents:**
- # 开通
- # 规格说明
  - # 阿里云
  - # 腾讯云
  - # 支付宝云
- # 费用说明
  - # 续费
  - # 升配
  - # 降配
- # 在云函数中使用

2021年11月18日，已支持腾讯云和阿里云 2023年10月24日，已支持支付宝云

目前可以在uniCloud web控制台购买redis服务，所购买的实例由云厂商提供，并非由DCloud提供，DCloud只提供购买入口

在uniCloud web控制台redis详情页面点击续费按钮可以对redis实例进行续费操作。

实例到期后的第1~7天，实例状态为被禁用，无法被访问。如需继续使用，您需要及时为实例续费

实例处于被禁用状态后，以您执行续费操作的时间为起点计算包年包月时长，例如您的实例在2021年04月10日到期，在2021年04月15日执行手动续费1个月的操作，那么实例的到期时间即为2021年5月15日。

在uniCloud web控制台redis详情页面点击变配按钮可以对redis实例进行升配操作。升级配置需要按照剩余时间补足差额

升级实例配置所需费用 =（升级后实例每天的价格 - 升级前实例每天的价格）× 服务到期的剩余天数，具体费用以web控制台显示为准

在uniCloud web控制台redis详情页面点击变配按钮可以对redis实例进行降配操作。

如何在云函数中使用redis，请参考扩展能力Redis

为什么刚开通的redis实例就用了几十MB内存

redis基础服务会占用一定的内存，大小在32MB-64MB之间

---

## # 其他直播方式

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-live/other-live-streaming-methods.html

**Contents:**
- # 其他直播方式
- # 推流
  - # OBS
- # 拉流
  - # VLC 播放器

以下是使用OBS Studio + RTMP推流的示例：

VLC播放器支持多种协议的直播拉流播放，包括RTMP、HLS等。您可以在VLC播放器中打开网络流，输入您的拉流地址进行播放。

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/send-sms

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/send-sms.html

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/faq/sms.html

**Contents:**
- # 短信相关问题
  - # 短信发送成功，但是回执失败 || 回执失败率较高
  - # 短信发送成功，回执也显示成功，但是用户反馈没有收到短信

---

## # 扩展库Redis

**URL:** https://doc.dcloud.net.cn/uniCloud/redis.html

**Contents:**
- # 扩展库Redis
- # 开通Redis服务
- # 为云函数启用redis扩展库
- # 云函数中调用Redis
- # Redis本地运行
- # 数据类型
  - # 字符串 String
  - # 列表 List
  - # 哈希表 Hash
  - # 集合 Set

2021年11月18日，腾讯云和阿里云均支持

使用腾讯云node12及以上版本和redis，务必仔细阅读此文档：keepRunningAfterReturn

Redis是一个基于key/value的内存数据库。在项目中通常作为MongoDB等磁盘数据库的补充来搭配使用。 相对于磁盘数据库，Redis的核心优势是快。因为操作内存要比磁盘快的多，并且Redis只支持key/value数据，读写都很快。但Redis没有磁盘数据库丰富的查询等功能。

Redis一般需要与MongoDB搭配使用，MongoDB做主存储，Redis缓存部分数据应对高性能需求场景。

在uniCloud中，Redis还有一个特点，是它按容量和使用时长计费，访问它不耗费云数据库的读写次数。

Redis的sdk体积不小，没有内置在云函数中。在需要Redis的云函数里，开发者需手动配置Redis扩展库。（Redis没有免费试用，需购买才可以使用）。如何启用扩展库请参考：使用扩展库

示例源码如下，请查看 pre > code 标签中的内容

因为Redis在云函数的内网中，所以只能在云端云函数中访问，而不能在本地云函数中访问。每次调试Redis相关功能需要不断的上传云函数，严重影响开发效率。自HBuilderX 3.4.10起，本地云函数可以通过云端内置代理访问云端Redis。如果在本地调用云端Redis的话会在云函数日志内看到HBuilderX运行调试Redis的代理请求字样。

Redis中数据被存储为key-value形式，key均为字符串，value有以下几种类型

字符串类型，这是最简单Redis类型。需要注意的是Redis并没有number类型，如果存入number类型的数据最终也会转为string类型。

示例源码如下，请查看 pre > code 标签中的内容

列表类型，类似JavaScript中的数组，但是有区别。严格来说List是基于链表实现的，和js中数组相比一个显著的差异就是头部插入的效率。如果你测试过往一个长度百万的数组最前面插入一位的话，你会发现这个操作会耗时很久。但是List并没有这个问题，对于List来说在前后插入数据耗时是一样的。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

集合是String的无序排列，集合内的元素不可重复

示例源码如下，请查看 pre > code 标签中的内容

有序集合和集合一样也是string类型元素的集合，且不允许重复的成员。不同的是每个元素将有一个double类型的分数（分数不一定是连续的），用于对元素进行排序

示例源码如下，请查看 pre > code 标签中的内容

一个集合（指的是 Object 的聚合，可以包含重复元素）中不重复元素的个数。例如集合 {1,3,5,1,3}，它有5个元素，但它的基数为3。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

是一串连续的二进制数组（0和1），可以通过偏移量（offset）定位元素。BitMap通过最小的单位bit来进行0|1的设置，表示某个元素的值或者状态，时间复杂度为O(1)。

示例源码如下，请查看 pre > code 标签中的内容

此处仅列举常见命令，完整命令支持请查看redis官方文档

示例源码如下，请查看 pre > code 标签中的内容

此接口返回获取到的数据（字符串类型），返回null表示无此键

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

此接口返回字符串类型'OK'表示操作成功，返回null表示未更新

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

此接口返回截取得到的子字符串表示操作成功，返回空字符串表示未匹配

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

此接口返回字符串类型'OK'表示操作成功，返回null表示未更新

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

此接口返回字符串类型'OK'表示操作成功，返回null表示未更新

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

此接口按传入顺序返回获取到的数据组成的数组，存在的键返回字符串类型，不存在的键返回null

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

此接口返回字符串长度，不存在的key会返回0

示例源码如下，请查看 pre > code 标签中的内容

批量设置键值，当且仅当所有给定 key 都不存在。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

设置key对应字符串value，并且设置key在给定的milliseconds（毫秒）时间之后超时过期

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

接口返回执行加一操作后的值（number类型）

操作的值并非整数形式（例：字符串"1"是整数形式，字符串"a"非整数形式）时会直接抛出错误

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

接口返回执行加操作后的值（number类型）

操作的值并非整数形式（例：字符串"1"是整数形式，字符串"a"非整数形式）时会直接抛出错误

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

接口返回执行加操作后的值（number类型）

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

接口返回执行减1操作后的值（number类型）

操作的值并非整数形式（例：字符串"1"是整数形式，字符串"a"非整数形式）时会直接抛出错误

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

接口返回执行加一操作后的值（number类型）

操作的值并非整数形式（例：字符串"1"是整数形式，字符串"a"非整数形式）时会直接抛出错误

示例源码如下，请查看 pre > code 标签中的内容

如果 key 已经存在并且是一个字符串， APPEND 命令将指定的 value 追加到该 key 原来值（value）的末尾。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

接口返回数字1表示删除成功，数字0表示键不存在删除失败

示例源码如下，请查看 pre > code 标签中的内容

用于序列化给定 key ，并返回被序列化的值。

示例源码如下，请查看 pre > code 标签中的内容

key不存在返回null，存在返回序列化后的值

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果key存在返回数字1，如果key不存在返回数字0

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果成功设置过期时间返回数字1，如果未成功存在返回数字0

示例源码如下，请查看 pre > code 标签中的内容

EXPIREAT 的作用和 EXPIRE 类似，都用于为 key 设置过期时间。 不同在于 EXPIREAT 命令接受的时间参数是 UNIX 时间戳(unix timestamp)。

示例源码如下，请查看 pre > code 标签中的内容

如果成功设置过期时间返回数字1，如果未成功存在返回数字0

示例源码如下，请查看 pre > code 标签中的内容

这个命令和 expire 命令的作用类似，但是它以毫秒为单位设置 key 的生存时间，而不像 expire 命令那样，以秒为单位。

示例源码如下，请查看 pre > code 标签中的内容

如果成功设置过期时间返回数字1，如果未成功存在返回数字0

示例源码如下，请查看 pre > code 标签中的内容

设置 key 过期时间的时间戳(unix timestamp) 以毫秒计

示例源码如下，请查看 pre > code 标签中的内容

如果成功设置过期时间返回数字1，如果未成功存在返回数字0

示例源码如下，请查看 pre > code 标签中的内容

支付宝云不支持keys命令，请使用scan 代替

查找所有符合给定模式 pattern 的 key 。

示例源码如下，请查看 pre > code 标签中的内容

符合给定模式的 key 列表 (类型为Array)。

示例源码如下，请查看 pre > code 标签中的内容

移除 key 的过期时间，key 将持久保持。

示例源码如下，请查看 pre > code 标签中的内容

移除过期时间成功返回1， key不存在或者key没有设置过期时间返回0

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果没有设置过期时间（永久有效）返回数字-1，如果不存在或者已过期返回数字-2，否则返回剩余秒数

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果没有设置过期时间（永久有效）返回数字-1，如果不存在或者已过期返回数字-2，否则返回剩余秒数

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

数据库不为空时返回一个 key， 数据库为空时返回 null

示例源码如下，请查看 pre > code 标签中的内容

当 key 和 newkey 相同，或者 key 不存在时，返回一个错误。

当 newkey 已经存在时， rename 命令将覆盖旧值。

示例源码如下，请查看 pre > code 标签中的内容

修改成功返回 OK，key 不存在时返回一个错误

示例源码如下，请查看 pre > code 标签中的内容

仅当 newkey 不存在时，将 key 改名为 newkey 。

示例源码如下，请查看 pre > code 标签中的内容

修改成功返回 1, newKey 存在返回 0

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回包含两个元素的数据 [下次迭代的新游标，0代表已结束, [所有被迭代的数据]]

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

用法同rpush，仅在list存在时才在List结尾追加数据

移除列表的最后一个元素，并将该元素添加到另一个列表并返回。

示例源码如下，请查看 pre > code 标签中的内容

source存在返回被移除的元素，source 不存在返回 null

示例源码如下，请查看 pre > code 标签中的内容

从List类型数据结尾删除一条数据，并返回删除的值

注意：redis内List长度为0时会被自动删除

示例源码如下，请查看 pre > code 标签中的内容

接口返回此次操作删除的值，如果key不存在则返回null

示例源码如下，请查看 pre > code 标签中的内容

用法同lpush，仅在list存在时才在List开头追加数据

从List类型数据开头删除一条数据，并返回删除的值

注意：redis内List长度为0时会被自动删除

示例源码如下，请查看 pre > code 标签中的内容

接口返回此次操作删除的值，如果key不存在则返回null

在List内指定元素位置前或后插入元素，未匹配到指定元素时不插入

示例源码如下，请查看 pre > code 标签中的内容

接口返回插入后的list长度，未匹配到要查找的值时返回-1，key不存在时此接口返回0

示例源码如下，请查看 pre > code 标签中的内容

接口返回指定下标在list内对应的值，如果key不存在则返回null

示例源码如下，请查看 pre > code 标签中的内容

接口返回list的长度，如果key不存在则返回0

返回列表 key 中指定区间内的元素，区间以偏移量 start 和 stop 指定。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

根据参数 count 的值，移除列表中与参数 value 相等的元素。

示例源码如下，请查看 pre > code 标签中的内容

key 存在时返回被移除的元素的数量，key 不存在时返回 0

示例源码如下，请查看 pre > code 标签中的内容

将列表 key 下标为 index 的元素的值设置为 value 。

示例源码如下，请查看 pre > code 标签中的内容

key 存在时成功返回 OK，key 不存在时返回错误

示例源码如下，请查看 pre > code 标签中的内容

修剪(trim)一个已存在的 list，这样 list 就会只包含指定范围的指定元素

示例源码如下，请查看 pre > code 标签中的内容

如果 start 下标比列表的最大下标 end ( llen list 减去 1 )还要大，或者 start > stop ， ltrim 返回一个空列表(因为 ltrim 已经将整个列表清空)。

如果 stop 下标比 end 下标还要大，Redis将 stop 的值设置为 end 。

示例源码如下，请查看 pre > code 标签中的内容

移出并获取列表的第一个元素， 如果列表没有元素会阻塞列表直到等待超时或发现可弹出元素为止。

如果列表为空，返回一个 nil 。 否则，返回一个含有两个元素的列表，第一个元素是被弹出元素所属的 key ，第二个元素是被弹出元素的值。

示例源码如下，请查看 pre > code 标签中的内容

列表为空返回 null，否则返回含有两个元素的数组[键名, 值]

示例源码如下，请查看 pre > code 标签中的内容

移出并获取列表的最后一个元素， 如果列表没有元素会阻塞列表直到等待超时或发现可弹出元素为止。

假如在指定时间内没有任何元素被弹出，则返回一个 nil 和等待时长。 反之，返回一个含有两个元素的列表，第一个元素是被弹出元素所属的 key ，第二个元素是被弹出元素的值。

示例源码如下，请查看 pre > code 标签中的内容

在指定时间内没有任何元素被弹出，则返回 null 和等待时长，否则返回含有两个元素的数组[键名, 值]

示例源码如下，请查看 pre > code 标签中的内容

从 source 中取出最后一个元素，并插入到 destination 头部；如果列表没有元素会阻塞列表直到等待超时或发现可弹出元素为止。

示例源码如下，请查看 pre > code 标签中的内容

在指定时间内没有任何元素被弹出，则返回 null 和等待时长，否则返回含有两个元素的数组[键名, 值]

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果 key 不存在，将会创建一个新的哈希表并进行 hset 操作。

如果 field 已经存在于哈希表中，旧值将被覆盖。

新创建的 field 返回 1， 覆盖旧值返回 0

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

field 不存在时返回 null， 存在返回 field 值

示例源码如下，请查看 pre > code 标签中的内容

同时在一个 key 中设置多个 field-value

示例源码如下，请查看 pre > code 标签中的内容

key 不是hash类型时返回错误，执行成功返回 OK

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回 key 的所有 field 与 value

示例源码如下，请查看 pre > code 标签中的内容

返回 field与value，类型Array

示例源码如下，请查看 pre > code 标签中的内容

删除 key 中指定的一个或多个 field

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

字段存在返回 1， key 不存在或者字段不存在返回 0

示例源码如下，请查看 pre > code 标签中的内容

为 key 中指定的 field 的值加上整数增量 increment

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

为 key 中指定的 field 的值加上浮点数增量 increment

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回所有 field；类型Array，key 不存在时返回 空数组

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回 field 数量，key 不存在时返回 0

示例源码如下，请查看 pre > code 标签中的内容

当 key 中 field 不存在时设置 value，当 field 已存在，该操作无效。

示例源码如下，请查看 pre > code 标签中的内容

设置成功返回 1， field 已存在返回 0

示例源码如下，请查看 pre > code 标签中的内容

返回 key 中所有 field 的 value

示例源码如下，请查看 pre > code 标签中的内容

返回所有 field 的 value，类型Array，key 不存在时返回空数组

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回包含两个元素的数据 [下次迭代的新游标，0代表已结束, [所有被迭代的数据]]

示例源码如下，请查看 pre > code 标签中的内容

将一个或多个 member 加入到集合 key 中，已经在集合中的 member 元素将忽略。

示例源码如下，请查看 pre > code 标签中的内容

返回被添加到集合中的新元素的数量，不包括被忽略的元素。

示例源码如下，请查看 pre > code 标签中的内容

返回集合存储的key的基数(集合中元素的数量)

示例源码如下，请查看 pre > code 标签中的内容

返回集合存储的key的基数，key 不存在时返回 0

示例源码如下，请查看 pre > code 标签中的内容

返回一个集合的全部成员，该集合是所有给定集合之间的差集。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

这个命令的作用和 sdiff 类似，但它将结果保存到 destination 集合，而不是简单地返回结果集。

如果 destination 集合已经存在，则将其覆盖。

destination 可以是 key 本身。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回一个集合的全部成员，该集合是所有给定集合的交集。

当给定集合当中有一个空集时，结果也为空集(根据集合运算定律)。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

这个命令类似于 sinter 命令，但它将结果保存到 destination 集合，而不是简单地返回结果集。

如果 destination 集合已经存在，则将其覆盖。

destination 可以是 key 本身。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

判断 member 元素是否是集合 key 成员。

示例源码如下，请查看 pre > code 标签中的内容

member 元素是集合的成员返回 1，不是集合成员返回或者 key 不存在返回 0

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回集合中的所有成员，类型Array 示例

示例源码如下，请查看 pre > code 标签中的内容

将 member 元素从 source 集合移动到 destination 集合。

示例源码如下，请查看 pre > code 标签中的内容

member 移除成功返回 1，member 不是 source 集合成员，并且没有任何操作对 destination 集合执行，那么返回 0 。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回被移除的随机元素。key 不存在或 key 是空集时，返回 null 。

示例源码如下，请查看 pre > code 标签中的内容

在集合 key 中随机获取一个或者 count 个元素

示例源码如下，请查看 pre > code 标签中的内容

只提供 key 参数时，返回一个元素；如果集合为空，返回 nil 。

如果提供了 count 参数，那么返回一个数组；如果集合为空，返回空数组。

示例源码如下，请查看 pre > code 标签中的内容

移除集合 key 中的一个或多个 member 元素，不存在的 member 元素会被忽略。

示例源码如下，请查看 pre > code 标签中的内容

返回被成功移除的元素的数量，不包括被忽略的元素。

示例源码如下，请查看 pre > code 标签中的内容

返回一个集合的全部成员，该集合是所有给定集合的并集。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

这个命令类似于 sunion 命令，但它将结果保存到 destination 集合，而不是简单地返回结果集。

如果 destination 已经存在，则将其覆盖。

destination 可以是 key 本身。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回包含两个元素的数据 [下次迭代的新游标，0代表已结束, [所有被迭代的数据]]

示例源码如下，请查看 pre > code 标签中的内容

将一个或多个 member 元素及其 score 值加入到有序集 key 当中。

如果某个 member 已经是有序集的成员，那么更新这个 member 的 score 值，并通过重新插入这个 member 元素，来保证该 member 在正确的位置上。

示例源码如下，请查看 pre > code 标签中的内容

返回被成功添加的新成员的数量，不包括那些被更新的、已经存在的成员。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

当 key 存在且是有序集类型时，返回有序集的基数。 当 key 不存在时，返回 0 。

示例源码如下，请查看 pre > code 标签中的内容

返回有序集 key 中， score 值在 min 和 max 之间(默认包括 score 值等于 min 或 max )的成员的数量。

示例源码如下，请查看 pre > code 标签中的内容

返回 score 值在 min 和 max 之间的成员的数量。

示例源码如下，请查看 pre > code 标签中的内容

为有序集 key 的成员 member 的 score 值加上增量 increment 。

示例源码如下，请查看 pre > code 标签中的内容

返回 member 成员的新 score 值，以字符串形式表示。

示例源码如下，请查看 pre > code 标签中的内容

计算给定的一个或多个有序集的交集，其中给定 key 的数量必须以 numkeys 参数指定，并将该交集(结果集)储存到 destination 。

示例源码如下，请查看 pre > code 标签中的内容

返回保存到 destination 的结果集的基数。

示例源码如下，请查看 pre > code 标签中的内容

返回有序集 key 中，指定区间内的成员。

示例源码如下，请查看 pre > code 标签中的内容

返回指定区间内，带有 score 值(可选)的有序集成员的列表，类型Array

示例源码如下，请查看 pre > code 标签中的内容

返回有序集 key 中成员 member 的排名。其中有序集成员按 score 值递增(从小到大)顺序排列。

示例源码如下，请查看 pre > code 标签中的内容

如果 member 是有序集 key 的成员，返回 member 的排名。

如果 member 不是有序集 key 的成员，返回 null 。

示例源码如下，请查看 pre > code 标签中的内容

移除有序集 key 中的一个或多个成员，不存在的成员将被忽略。

示例源码如下，请查看 pre > code 标签中的内容

返回被成功移除的成员的数量，不包括被忽略的成员。

示例源码如下，请查看 pre > code 标签中的内容

返回有序集 key 中，指定区间内的成员，其中成员的位置按 score 值递减(从大到小)来排列。

示例源码如下，请查看 pre > code 标签中的内容

返回指定区间内，带有 score 值(可选)的有序集成员的列表，类型Array。

示例源码如下，请查看 pre > code 标签中的内容

通过字典区间返回有序集合的成员（具有分页功能）（集合按照分值从小到大排序）

示例源码如下，请查看 pre > code 标签中的内容

返回指定区间内，带有 score 值(可选)的有序集成员的列表。

示例源码如下，请查看 pre > code 标签中的内容

返回有序集key中成员member的排名，其中有序集成员按score值从高到低排列。

排名从0开始，也就是说，score值最大的成员排名为0。

示例源码如下，请查看 pre > code 标签中的内容

如果 member 是有序集 key 的成员，返回 member 的排名。 如果 member 不是有序集 key 的成员，返回 null 。

示例源码如下，请查看 pre > code 标签中的内容

获取有序集 key 中，成员 member 的 score 值。

示例源码如下，请查看 pre > code 标签中的内容

返回member 成员的 score 值，以字符串形式表示，key 不存在或者 member 不是 key 的成员，返回 null 。

示例源码如下，请查看 pre > code 标签中的内容

计算给定的一个或多个有序集的并集，其中给定 key 的数量必须以 numkeys 参数指定，并将该并集(结果集)储存到 destination 。

示例源码如下，请查看 pre > code 标签中的内容

返回保存到 destination 的结果集的基数。

示例源码如下，请查看 pre > code 标签中的内容

迭代有序集合中的元素（包括元素成员和元素分值）

示例源码如下，请查看 pre > code 标签中的内容

返回包含两个元素的数据 [下次迭代的新游标，0代表已结束, [所有被迭代的数据]]

示例源码如下，请查看 pre > code 标签中的内容

添加指定元素到 HyperLogLog 中。

示例源码如下，请查看 pre > code 标签中的内容

如果至少有个元素被添加返回 1， 否则返回 0。

示例源码如下，请查看 pre > code 标签中的内容

返回给定 HyperLogLog 的基数估算值。

示例源码如下，请查看 pre > code 标签中的内容

返回给定 HyperLogLog 的基数值，如果多个 HyperLogLog 则返回基数估值之和。

示例源码如下，请查看 pre > code 标签中的内容

将多个 HyperLogLog 合并为一个 HyperLogLog

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

针对key存储的字符串值，设置或清除指定偏移量offset上的位(bit)

位的设置或清除取决于value值，即1或0

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回key对应的字符串，offset 位置的位（bit）

示例源码如下，请查看 pre > code 标签中的内容

返回偏移量offset位置的bit值， key 不存在时或当offset大于值的长度时返回 0

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回bit值为1的数量，如果key不存在，返回0

示例源码如下，请查看 pre > code 标签中的内容

对一个或多个保存二进制位的字符串key进行位元操作，并将结果保存到destkey上。

示例源码如下，请查看 pre > code 标签中的内容

返回保存到 destkey 的字符串的长度（和参数给定的key中最长的字符串长度相等）

示例源码如下，请查看 pre > code 标签中的内容

返回字符串中，从左到右，第一个比特值为bit（0或1）的偏移量

示例源码如下，请查看 pre > code 标签中的内容

返回第一个比特值为指定bit（0或1）的偏移量

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

某些情况下需要使用复杂的原子操作以避免高并发下数据修改混乱的问题，这种需求一般可通过执行lua脚本实现。如以下示例，判断redis中不存在key-test时，将其值设置为1；存在且小于10时进行加一操作；大于等于10时不进行操作直接返回。

{0, 1}是lua内的table类型，返回到云函数时会转为数组对应的值为[0, 1]

示例源码如下，请查看 pre > code 标签中的内容

断开redis连接，会等待redis请求执行完成后才断开连接

示例源码如下，请查看 pre > code 标签中的内容

和传统开发不同，云函数实例之间是不互通的，也就是说每个使用redis的函数实例都会和redis建立一个连接，在云函数实例复用时此连接也会复用。

可以利用redis的原子操作保证在高并发下不会超卖，以下为一个简单示例

在抢购活动开始前可以将商品库存同步到redis内，实际业务中可以通过提前访问一次抢购页面加载所有商品来实现。下面通过一个简单的演示代码来实现

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (js):
```js
// 云函数中调用Redis示例
'use strict';
const redis = uniCloud.redis()
exports.main = async (event, context) => {
	const getResult = await redis.get('my-key')
	const setResult = await redis.set('my-key', 'value-test')
	return {
    getResult,
    setResult
  }
};
```

Example 2 (js):
```js
// 云函数中调用Redis示例
'use strict';
const redis = uniCloud.redis()
exports.main = async (event, context) => {
	const getResult = await redis.get('my-key')
	const setResult = await redis.set('my-key', 'value-test')
	return {
    getResult,
    setResult
  }
};
```

Example 3 (js):
```js
await redis.set('string-key', 1) // 设置string-key的值为字符串"1"
await redis.get('string-key') // 获取string-key的值，"1"
```

Example 4 (js):
```js
await redis.set('string-key', 1) // 设置string-key的值为字符串"1"
await redis.get('string-key') // 获取string-key的值，"1"
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/sms/service.html

**Contents:**
- # 业务开通
  - # 开通流程
  - # 充值
  - # 签名配置
  - # 模板配置
  - # 安全配置
  - # 发送记录
  - # 发送统计

使用开发者账号登录uniCloud控制台 ，选择短信服务栏目。在使用此功能前需要完成实名认证，可前往开发者中心 完成实名认证。

完成实名认证后，阅读短信服务协议并点击协议下方的“同意协议并开通”按钮，便可开通短信服务。

短信服务为预付费业务，在发送短信之前，需要先进行充值。点击页面上的“充值”按钮，可以选择预设金额进行充值，也可以选择自定义金额进行充值，充值金额最小为1元。

例：【dcloud】验证码：${code}，用于${action}，${expMinute}分钟内有效，请勿泄露并尽快验证。dcloud即为签名。

目前短信签名创建后可立即前往创建短信模板，无需再等待短信签名审核通过且添加短信模板可提高签名审核通过机率。

添加模板完成后，如模板审核通过，则根据开发文档 进行短信接入。

系统提供了 uniCloud 服务空间白名单安全配置，可以提高接口调用安全性，防止被他人盗用。可点击“添加”按钮，选择相应的服务空间完成添加服务空间白名单，服务空间添加成功后，只有列表中的服务空间才可以调用当前账号下的短信接口。此列表为空时，不校验调用方的服务空间。

系统可查看短信发送记录，但此业务数据量较大，为了维持服务的稳定性，只能查看30天内的某1天的全部调用记录，默认选择当天。

系统可查看每日发送汇总数据，包括每日请求次数、每日请求成功次数、成功回执数、计费条数、计费金额等汇总数据。

---

## # uni直播

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-live/intro.html

**Contents:**
- # uni直播
- # 应用场景
  - # 事件直播
  - # 教育直播
  - # 游戏直播
- # 产品优势

uni直播是DCloud与七牛云合作推出的直播服务，DCloud 官方内置，使用简单；且价格便宜，更具性价比！

多元化、多功能、适应多平台的推流 SDK，支持各种视频采集端，提供即时直播、即时播放等便利；

覆盖广泛的实时流网络 (LiveNet)智能调度系统，可支持海外事件的直播接入，在国内即时播放，且智能调度让用户从最佳节点观看视频，完美应对大事件的高并发观看，降低事件直播的卡顿率；

支持对热点事件直播内容进行录制转存，并可根据需求转存为不同的格式，满足不同用户对事件内容回放和点播的需求；

提供安全且有保证的直播鉴权，保证事件直播内容的合法推流和分发

适用场景：K12教育，外语学习，企事业单位及公司技能培训等

提供完善的直播云管理系统及实时流网络 (LiveNet)智能调度系统，为教学提供稳定且实时的直播服务，提高教育服务质量；

基于AK/SK的认证及限制时间的直播鉴权，保证教学课程的直实性和安全性，防止教学视频被盗链或非法篡改，提升教学质量；

完善的数据统计信息和分析信息，帮助教学平台快速掌握感兴趣用户的信息和行为特征，用来调整课程时长或内容；

支持对教学中的重要内容进行录制保存，帮助教学平台和学生对重要的教学素材进行反复学习

强大且覆盖广泛的实时流网络 (LiveNet)加速分发节点，可快速的将游戏直播内容进行分发，同时强大的实时转码和码流自适应，强力解决游戏直播高并发、低延迟的场景；

提供丰富的播放器接入 SDK，方便游戏爱好者通过任何设备和终端观看游戏直播，同时对直播进行详细的数据统计和分析，帮助游戏平台快速掌握玩家和爱好者的行为特征；

可对游戏直播中热点内容进行录制保存，帮助游戏平台打造完善回放服务，为游戏爱好者提供热点内容的反复播放

---

## # 扩展库Redis

**URL:** https://doc.dcloud.net.cn/uniCloud/redis

**Contents:**
- # 扩展库Redis
- # 开通Redis服务
- # 为云函数启用redis扩展库
- # 云函数中调用Redis
- # Redis本地运行
- # 数据类型
  - # 字符串 String
  - # 列表 List
  - # 哈希表 Hash
  - # 集合 Set

2021年11月18日，腾讯云和阿里云均支持

使用腾讯云node12及以上版本和redis，务必仔细阅读此文档：keepRunningAfterReturn

Redis是一个基于key/value的内存数据库。在项目中通常作为MongoDB等磁盘数据库的补充来搭配使用。 相对于磁盘数据库，Redis的核心优势是快。因为操作内存要比磁盘快的多，并且Redis只支持key/value数据，读写都很快。但Redis没有磁盘数据库丰富的查询等功能。

Redis一般需要与MongoDB搭配使用，MongoDB做主存储，Redis缓存部分数据应对高性能需求场景。

在uniCloud中，Redis还有一个特点，是它按容量和使用时长计费，访问它不耗费云数据库的读写次数。

Redis的sdk体积不小，没有内置在云函数中。在需要Redis的云函数里，开发者需手动配置Redis扩展库。（Redis没有免费试用，需购买才可以使用）。如何启用扩展库请参考：使用扩展库

示例源码如下，请查看 pre > code 标签中的内容

因为Redis在云函数的内网中，所以只能在云端云函数中访问，而不能在本地云函数中访问。每次调试Redis相关功能需要不断的上传云函数，严重影响开发效率。自HBuilderX 3.4.10起，本地云函数可以通过云端内置代理访问云端Redis。如果在本地调用云端Redis的话会在云函数日志内看到HBuilderX运行调试Redis的代理请求字样。

Redis中数据被存储为key-value形式，key均为字符串，value有以下几种类型

字符串类型，这是最简单Redis类型。需要注意的是Redis并没有number类型，如果存入number类型的数据最终也会转为string类型。

示例源码如下，请查看 pre > code 标签中的内容

列表类型，类似JavaScript中的数组，但是有区别。严格来说List是基于链表实现的，和js中数组相比一个显著的差异就是头部插入的效率。如果你测试过往一个长度百万的数组最前面插入一位的话，你会发现这个操作会耗时很久。但是List并没有这个问题，对于List来说在前后插入数据耗时是一样的。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

集合是String的无序排列，集合内的元素不可重复

示例源码如下，请查看 pre > code 标签中的内容

有序集合和集合一样也是string类型元素的集合，且不允许重复的成员。不同的是每个元素将有一个double类型的分数（分数不一定是连续的），用于对元素进行排序

示例源码如下，请查看 pre > code 标签中的内容

一个集合（指的是 Object 的聚合，可以包含重复元素）中不重复元素的个数。例如集合 {1,3,5,1,3}，它有5个元素，但它的基数为3。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

是一串连续的二进制数组（0和1），可以通过偏移量（offset）定位元素。BitMap通过最小的单位bit来进行0|1的设置，表示某个元素的值或者状态，时间复杂度为O(1)。

示例源码如下，请查看 pre > code 标签中的内容

此处仅列举常见命令，完整命令支持请查看redis官方文档

示例源码如下，请查看 pre > code 标签中的内容

此接口返回获取到的数据（字符串类型），返回null表示无此键

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

此接口返回字符串类型'OK'表示操作成功，返回null表示未更新

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

此接口返回截取得到的子字符串表示操作成功，返回空字符串表示未匹配

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

此接口返回字符串类型'OK'表示操作成功，返回null表示未更新

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

此接口返回字符串类型'OK'表示操作成功，返回null表示未更新

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

此接口按传入顺序返回获取到的数据组成的数组，存在的键返回字符串类型，不存在的键返回null

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

此接口返回字符串长度，不存在的key会返回0

示例源码如下，请查看 pre > code 标签中的内容

批量设置键值，当且仅当所有给定 key 都不存在。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

设置key对应字符串value，并且设置key在给定的milliseconds（毫秒）时间之后超时过期

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

接口返回执行加一操作后的值（number类型）

操作的值并非整数形式（例：字符串"1"是整数形式，字符串"a"非整数形式）时会直接抛出错误

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

接口返回执行加操作后的值（number类型）

操作的值并非整数形式（例：字符串"1"是整数形式，字符串"a"非整数形式）时会直接抛出错误

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

接口返回执行加操作后的值（number类型）

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

接口返回执行减1操作后的值（number类型）

操作的值并非整数形式（例：字符串"1"是整数形式，字符串"a"非整数形式）时会直接抛出错误

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

接口返回执行加一操作后的值（number类型）

操作的值并非整数形式（例：字符串"1"是整数形式，字符串"a"非整数形式）时会直接抛出错误

示例源码如下，请查看 pre > code 标签中的内容

如果 key 已经存在并且是一个字符串， APPEND 命令将指定的 value 追加到该 key 原来值（value）的末尾。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

接口返回数字1表示删除成功，数字0表示键不存在删除失败

示例源码如下，请查看 pre > code 标签中的内容

用于序列化给定 key ，并返回被序列化的值。

示例源码如下，请查看 pre > code 标签中的内容

key不存在返回null，存在返回序列化后的值

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果key存在返回数字1，如果key不存在返回数字0

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果成功设置过期时间返回数字1，如果未成功存在返回数字0

示例源码如下，请查看 pre > code 标签中的内容

EXPIREAT 的作用和 EXPIRE 类似，都用于为 key 设置过期时间。 不同在于 EXPIREAT 命令接受的时间参数是 UNIX 时间戳(unix timestamp)。

示例源码如下，请查看 pre > code 标签中的内容

如果成功设置过期时间返回数字1，如果未成功存在返回数字0

示例源码如下，请查看 pre > code 标签中的内容

这个命令和 expire 命令的作用类似，但是它以毫秒为单位设置 key 的生存时间，而不像 expire 命令那样，以秒为单位。

示例源码如下，请查看 pre > code 标签中的内容

如果成功设置过期时间返回数字1，如果未成功存在返回数字0

示例源码如下，请查看 pre > code 标签中的内容

设置 key 过期时间的时间戳(unix timestamp) 以毫秒计

示例源码如下，请查看 pre > code 标签中的内容

如果成功设置过期时间返回数字1，如果未成功存在返回数字0

示例源码如下，请查看 pre > code 标签中的内容

支付宝云不支持keys命令，请使用scan 代替

查找所有符合给定模式 pattern 的 key 。

示例源码如下，请查看 pre > code 标签中的内容

符合给定模式的 key 列表 (类型为Array)。

示例源码如下，请查看 pre > code 标签中的内容

移除 key 的过期时间，key 将持久保持。

示例源码如下，请查看 pre > code 标签中的内容

移除过期时间成功返回1， key不存在或者key没有设置过期时间返回0

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果没有设置过期时间（永久有效）返回数字-1，如果不存在或者已过期返回数字-2，否则返回剩余秒数

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果没有设置过期时间（永久有效）返回数字-1，如果不存在或者已过期返回数字-2，否则返回剩余秒数

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

数据库不为空时返回一个 key， 数据库为空时返回 null

示例源码如下，请查看 pre > code 标签中的内容

当 key 和 newkey 相同，或者 key 不存在时，返回一个错误。

当 newkey 已经存在时， rename 命令将覆盖旧值。

示例源码如下，请查看 pre > code 标签中的内容

修改成功返回 OK，key 不存在时返回一个错误

示例源码如下，请查看 pre > code 标签中的内容

仅当 newkey 不存在时，将 key 改名为 newkey 。

示例源码如下，请查看 pre > code 标签中的内容

修改成功返回 1, newKey 存在返回 0

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回包含两个元素的数据 [下次迭代的新游标，0代表已结束, [所有被迭代的数据]]

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

用法同rpush，仅在list存在时才在List结尾追加数据

移除列表的最后一个元素，并将该元素添加到另一个列表并返回。

示例源码如下，请查看 pre > code 标签中的内容

source存在返回被移除的元素，source 不存在返回 null

示例源码如下，请查看 pre > code 标签中的内容

从List类型数据结尾删除一条数据，并返回删除的值

注意：redis内List长度为0时会被自动删除

示例源码如下，请查看 pre > code 标签中的内容

接口返回此次操作删除的值，如果key不存在则返回null

示例源码如下，请查看 pre > code 标签中的内容

用法同lpush，仅在list存在时才在List开头追加数据

从List类型数据开头删除一条数据，并返回删除的值

注意：redis内List长度为0时会被自动删除

示例源码如下，请查看 pre > code 标签中的内容

接口返回此次操作删除的值，如果key不存在则返回null

在List内指定元素位置前或后插入元素，未匹配到指定元素时不插入

示例源码如下，请查看 pre > code 标签中的内容

接口返回插入后的list长度，未匹配到要查找的值时返回-1，key不存在时此接口返回0

示例源码如下，请查看 pre > code 标签中的内容

接口返回指定下标在list内对应的值，如果key不存在则返回null

示例源码如下，请查看 pre > code 标签中的内容

接口返回list的长度，如果key不存在则返回0

返回列表 key 中指定区间内的元素，区间以偏移量 start 和 stop 指定。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

根据参数 count 的值，移除列表中与参数 value 相等的元素。

示例源码如下，请查看 pre > code 标签中的内容

key 存在时返回被移除的元素的数量，key 不存在时返回 0

示例源码如下，请查看 pre > code 标签中的内容

将列表 key 下标为 index 的元素的值设置为 value 。

示例源码如下，请查看 pre > code 标签中的内容

key 存在时成功返回 OK，key 不存在时返回错误

示例源码如下，请查看 pre > code 标签中的内容

修剪(trim)一个已存在的 list，这样 list 就会只包含指定范围的指定元素

示例源码如下，请查看 pre > code 标签中的内容

如果 start 下标比列表的最大下标 end ( llen list 减去 1 )还要大，或者 start > stop ， ltrim 返回一个空列表(因为 ltrim 已经将整个列表清空)。

如果 stop 下标比 end 下标还要大，Redis将 stop 的值设置为 end 。

示例源码如下，请查看 pre > code 标签中的内容

移出并获取列表的第一个元素， 如果列表没有元素会阻塞列表直到等待超时或发现可弹出元素为止。

如果列表为空，返回一个 nil 。 否则，返回一个含有两个元素的列表，第一个元素是被弹出元素所属的 key ，第二个元素是被弹出元素的值。

示例源码如下，请查看 pre > code 标签中的内容

列表为空返回 null，否则返回含有两个元素的数组[键名, 值]

示例源码如下，请查看 pre > code 标签中的内容

移出并获取列表的最后一个元素， 如果列表没有元素会阻塞列表直到等待超时或发现可弹出元素为止。

假如在指定时间内没有任何元素被弹出，则返回一个 nil 和等待时长。 反之，返回一个含有两个元素的列表，第一个元素是被弹出元素所属的 key ，第二个元素是被弹出元素的值。

示例源码如下，请查看 pre > code 标签中的内容

在指定时间内没有任何元素被弹出，则返回 null 和等待时长，否则返回含有两个元素的数组[键名, 值]

示例源码如下，请查看 pre > code 标签中的内容

从 source 中取出最后一个元素，并插入到 destination 头部；如果列表没有元素会阻塞列表直到等待超时或发现可弹出元素为止。

示例源码如下，请查看 pre > code 标签中的内容

在指定时间内没有任何元素被弹出，则返回 null 和等待时长，否则返回含有两个元素的数组[键名, 值]

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果 key 不存在，将会创建一个新的哈希表并进行 hset 操作。

如果 field 已经存在于哈希表中，旧值将被覆盖。

新创建的 field 返回 1， 覆盖旧值返回 0

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

field 不存在时返回 null， 存在返回 field 值

示例源码如下，请查看 pre > code 标签中的内容

同时在一个 key 中设置多个 field-value

示例源码如下，请查看 pre > code 标签中的内容

key 不是hash类型时返回错误，执行成功返回 OK

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回 key 的所有 field 与 value

示例源码如下，请查看 pre > code 标签中的内容

返回 field与value，类型Array

示例源码如下，请查看 pre > code 标签中的内容

删除 key 中指定的一个或多个 field

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

字段存在返回 1， key 不存在或者字段不存在返回 0

示例源码如下，请查看 pre > code 标签中的内容

为 key 中指定的 field 的值加上整数增量 increment

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

为 key 中指定的 field 的值加上浮点数增量 increment

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回所有 field；类型Array，key 不存在时返回 空数组

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回 field 数量，key 不存在时返回 0

示例源码如下，请查看 pre > code 标签中的内容

当 key 中 field 不存在时设置 value，当 field 已存在，该操作无效。

示例源码如下，请查看 pre > code 标签中的内容

设置成功返回 1， field 已存在返回 0

示例源码如下，请查看 pre > code 标签中的内容

返回 key 中所有 field 的 value

示例源码如下，请查看 pre > code 标签中的内容

返回所有 field 的 value，类型Array，key 不存在时返回空数组

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回包含两个元素的数据 [下次迭代的新游标，0代表已结束, [所有被迭代的数据]]

示例源码如下，请查看 pre > code 标签中的内容

将一个或多个 member 加入到集合 key 中，已经在集合中的 member 元素将忽略。

示例源码如下，请查看 pre > code 标签中的内容

返回被添加到集合中的新元素的数量，不包括被忽略的元素。

示例源码如下，请查看 pre > code 标签中的内容

返回集合存储的key的基数(集合中元素的数量)

示例源码如下，请查看 pre > code 标签中的内容

返回集合存储的key的基数，key 不存在时返回 0

示例源码如下，请查看 pre > code 标签中的内容

返回一个集合的全部成员，该集合是所有给定集合之间的差集。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

这个命令的作用和 sdiff 类似，但它将结果保存到 destination 集合，而不是简单地返回结果集。

如果 destination 集合已经存在，则将其覆盖。

destination 可以是 key 本身。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回一个集合的全部成员，该集合是所有给定集合的交集。

当给定集合当中有一个空集时，结果也为空集(根据集合运算定律)。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

这个命令类似于 sinter 命令，但它将结果保存到 destination 集合，而不是简单地返回结果集。

如果 destination 集合已经存在，则将其覆盖。

destination 可以是 key 本身。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

判断 member 元素是否是集合 key 成员。

示例源码如下，请查看 pre > code 标签中的内容

member 元素是集合的成员返回 1，不是集合成员返回或者 key 不存在返回 0

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回集合中的所有成员，类型Array 示例

示例源码如下，请查看 pre > code 标签中的内容

将 member 元素从 source 集合移动到 destination 集合。

示例源码如下，请查看 pre > code 标签中的内容

member 移除成功返回 1，member 不是 source 集合成员，并且没有任何操作对 destination 集合执行，那么返回 0 。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回被移除的随机元素。key 不存在或 key 是空集时，返回 null 。

示例源码如下，请查看 pre > code 标签中的内容

在集合 key 中随机获取一个或者 count 个元素

示例源码如下，请查看 pre > code 标签中的内容

只提供 key 参数时，返回一个元素；如果集合为空，返回 nil 。

如果提供了 count 参数，那么返回一个数组；如果集合为空，返回空数组。

示例源码如下，请查看 pre > code 标签中的内容

移除集合 key 中的一个或多个 member 元素，不存在的 member 元素会被忽略。

示例源码如下，请查看 pre > code 标签中的内容

返回被成功移除的元素的数量，不包括被忽略的元素。

示例源码如下，请查看 pre > code 标签中的内容

返回一个集合的全部成员，该集合是所有给定集合的并集。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

这个命令类似于 sunion 命令，但它将结果保存到 destination 集合，而不是简单地返回结果集。

如果 destination 已经存在，则将其覆盖。

destination 可以是 key 本身。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回包含两个元素的数据 [下次迭代的新游标，0代表已结束, [所有被迭代的数据]]

示例源码如下，请查看 pre > code 标签中的内容

将一个或多个 member 元素及其 score 值加入到有序集 key 当中。

如果某个 member 已经是有序集的成员，那么更新这个 member 的 score 值，并通过重新插入这个 member 元素，来保证该 member 在正确的位置上。

示例源码如下，请查看 pre > code 标签中的内容

返回被成功添加的新成员的数量，不包括那些被更新的、已经存在的成员。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

当 key 存在且是有序集类型时，返回有序集的基数。 当 key 不存在时，返回 0 。

示例源码如下，请查看 pre > code 标签中的内容

返回有序集 key 中， score 值在 min 和 max 之间(默认包括 score 值等于 min 或 max )的成员的数量。

示例源码如下，请查看 pre > code 标签中的内容

返回 score 值在 min 和 max 之间的成员的数量。

示例源码如下，请查看 pre > code 标签中的内容

为有序集 key 的成员 member 的 score 值加上增量 increment 。

示例源码如下，请查看 pre > code 标签中的内容

返回 member 成员的新 score 值，以字符串形式表示。

示例源码如下，请查看 pre > code 标签中的内容

计算给定的一个或多个有序集的交集，其中给定 key 的数量必须以 numkeys 参数指定，并将该交集(结果集)储存到 destination 。

示例源码如下，请查看 pre > code 标签中的内容

返回保存到 destination 的结果集的基数。

示例源码如下，请查看 pre > code 标签中的内容

返回有序集 key 中，指定区间内的成员。

示例源码如下，请查看 pre > code 标签中的内容

返回指定区间内，带有 score 值(可选)的有序集成员的列表，类型Array

示例源码如下，请查看 pre > code 标签中的内容

返回有序集 key 中成员 member 的排名。其中有序集成员按 score 值递增(从小到大)顺序排列。

示例源码如下，请查看 pre > code 标签中的内容

如果 member 是有序集 key 的成员，返回 member 的排名。

如果 member 不是有序集 key 的成员，返回 null 。

示例源码如下，请查看 pre > code 标签中的内容

移除有序集 key 中的一个或多个成员，不存在的成员将被忽略。

示例源码如下，请查看 pre > code 标签中的内容

返回被成功移除的成员的数量，不包括被忽略的成员。

示例源码如下，请查看 pre > code 标签中的内容

返回有序集 key 中，指定区间内的成员，其中成员的位置按 score 值递减(从大到小)来排列。

示例源码如下，请查看 pre > code 标签中的内容

返回指定区间内，带有 score 值(可选)的有序集成员的列表，类型Array。

示例源码如下，请查看 pre > code 标签中的内容

通过字典区间返回有序集合的成员（具有分页功能）（集合按照分值从小到大排序）

示例源码如下，请查看 pre > code 标签中的内容

返回指定区间内，带有 score 值(可选)的有序集成员的列表。

示例源码如下，请查看 pre > code 标签中的内容

返回有序集key中成员member的排名，其中有序集成员按score值从高到低排列。

排名从0开始，也就是说，score值最大的成员排名为0。

示例源码如下，请查看 pre > code 标签中的内容

如果 member 是有序集 key 的成员，返回 member 的排名。 如果 member 不是有序集 key 的成员，返回 null 。

示例源码如下，请查看 pre > code 标签中的内容

获取有序集 key 中，成员 member 的 score 值。

示例源码如下，请查看 pre > code 标签中的内容

返回member 成员的 score 值，以字符串形式表示，key 不存在或者 member 不是 key 的成员，返回 null 。

示例源码如下，请查看 pre > code 标签中的内容

计算给定的一个或多个有序集的并集，其中给定 key 的数量必须以 numkeys 参数指定，并将该并集(结果集)储存到 destination 。

示例源码如下，请查看 pre > code 标签中的内容

返回保存到 destination 的结果集的基数。

示例源码如下，请查看 pre > code 标签中的内容

迭代有序集合中的元素（包括元素成员和元素分值）

示例源码如下，请查看 pre > code 标签中的内容

返回包含两个元素的数据 [下次迭代的新游标，0代表已结束, [所有被迭代的数据]]

示例源码如下，请查看 pre > code 标签中的内容

添加指定元素到 HyperLogLog 中。

示例源码如下，请查看 pre > code 标签中的内容

如果至少有个元素被添加返回 1， 否则返回 0。

示例源码如下，请查看 pre > code 标签中的内容

返回给定 HyperLogLog 的基数估算值。

示例源码如下，请查看 pre > code 标签中的内容

返回给定 HyperLogLog 的基数值，如果多个 HyperLogLog 则返回基数估值之和。

示例源码如下，请查看 pre > code 标签中的内容

将多个 HyperLogLog 合并为一个 HyperLogLog

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

针对key存储的字符串值，设置或清除指定偏移量offset上的位(bit)

位的设置或清除取决于value值，即1或0

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回key对应的字符串，offset 位置的位（bit）

示例源码如下，请查看 pre > code 标签中的内容

返回偏移量offset位置的bit值， key 不存在时或当offset大于值的长度时返回 0

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

返回bit值为1的数量，如果key不存在，返回0

示例源码如下，请查看 pre > code 标签中的内容

对一个或多个保存二进制位的字符串key进行位元操作，并将结果保存到destkey上。

示例源码如下，请查看 pre > code 标签中的内容

返回保存到 destkey 的字符串的长度（和参数给定的key中最长的字符串长度相等）

示例源码如下，请查看 pre > code 标签中的内容

返回字符串中，从左到右，第一个比特值为bit（0或1）的偏移量

示例源码如下，请查看 pre > code 标签中的内容

返回第一个比特值为指定bit（0或1）的偏移量

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

某些情况下需要使用复杂的原子操作以避免高并发下数据修改混乱的问题，这种需求一般可通过执行lua脚本实现。如以下示例，判断redis中不存在key-test时，将其值设置为1；存在且小于10时进行加一操作；大于等于10时不进行操作直接返回。

{0, 1}是lua内的table类型，返回到云函数时会转为数组对应的值为[0, 1]

示例源码如下，请查看 pre > code 标签中的内容

断开redis连接，会等待redis请求执行完成后才断开连接

示例源码如下，请查看 pre > code 标签中的内容

和传统开发不同，云函数实例之间是不互通的，也就是说每个使用redis的函数实例都会和redis建立一个连接，在云函数实例复用时此连接也会复用。

可以利用redis的原子操作保证在高并发下不会超卖，以下为一个简单示例

在抢购活动开始前可以将商品库存同步到redis内，实际业务中可以通过提前访问一次抢购页面加载所有商品来实现。下面通过一个简单的演示代码来实现

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (js):
```js
// 云函数中调用Redis示例
'use strict';
const redis = uniCloud.redis()
exports.main = async (event, context) => {
	const getResult = await redis.get('my-key')
	const setResult = await redis.set('my-key', 'value-test')
	return {
    getResult,
    setResult
  }
};
```

Example 2 (js):
```js
// 云函数中调用Redis示例
'use strict';
const redis = uniCloud.redis()
exports.main = async (event, context) => {
	const getResult = await redis.get('my-key')
	const setResult = await redis.set('my-key', 'value-test')
	return {
    getResult,
    setResult
  }
};
```

Example 3 (js):
```js
await redis.set('string-key', 1) // 设置string-key的值为字符串"1"
await redis.get('string-key') // 获取string-key的值，"1"
```

Example 4 (js):
```js
await redis.set('string-key', 1) // 设置string-key的值为字符串"1"
await redis.get('string-key') // 获取string-key的值，"1"
```

---

## # uni实人认证

**URL:** https://doc.dcloud.net.cn/uniCloud/frv/intro.html

**Contents:**
- # uni实人认证
- # 使用要求
- # 产品优势
- # 典型场景
  - # 政务行业
  - # 互联网行业
  - # 数字藏品业务
  - # 保险行业
  - # 银行行业
  - # 交通出行

uni实人认证依赖 HBuilderX 3.7.6+，目前仅支持App平台。

uni实人认证相关功能建议或问题，可以加入uni-im交流群进行讨论，点此加入

uni实人认证，即核验终端操作者的真实身份，搭载真人检测和人脸比对等生物识别技术，可快速校验自然人的真实身份。

uni实人认证是金融级实人认证，供应商为阿里云，背后依托公安部数据库，具备国家认可的权威资质。该产品中应用的活体防攻算法获得了 iBeta 国际安全组织最高等级的 Level2 认证，是目前中国国内少数获得此认证的产品之一，是首批获得国家面向金融行业和移动电子政务行业相关认证资质的产品。

与手机号验证不同，实人认证输入姓名+身份证号，进行人脸识别和活体检测，然后返回比对结果：即摄像头前活动的人脸，与姓名和身份证号是否匹配。

针对使用对象和认证对象，uni实人认证服务的使用要求如下：

在使用前，请确保您已注册DCloud账号，并已完成实名认证。更多信息，请参见uni实人认证开通指南

目前，uni实人认证服务仅支持对拥有以下证件的居民进行认证：

uni实人认证具备便宜、安全、准确、稳定、实时、可靠等优势，提供多样化的产品方案和接入类型，满足您核验用户身份信息真实性的需求。

当开发者提供促销或发放福利时，很容易被黑产褥羊毛。实人认证，搭配uniCloud安全网络，可以做到万无一失。

典型场景：综合数字政务、疫情防疫、公积金提取、工商企业注册等。

响应国家号召，各地政府不断推出线上办理服务，用户可以通过政务 App 客户端，调用人脸认证服务进行身份认证，预约或者直接在线办理各项业务。

典型场景：内容发布、权益兑换风控、在线签约等。

典型场景：实名认证、数字藏品抢购、银行卡绑定。

数字藏品业务涉及到在线买卖交易和数字藏品的归属，因此必须要身份核验后才能进行数字藏品收藏购买业务操作。

新冠疫情发生以来，传统的面签购买保险模式已发生变化，投保人需通过互联网进行投保和续保，从合规方面需要对投保人进行身份核验，为防止身份伪冒造成的虚假保单，该保险公司需要高安全级别的保单身份核验能力。

典型场景：转账、视频柜员交易、证件变更、电子合同签约、客户开卡、征信授权、联网核查等。

大部分一定规模的银行都已经私有化部署一套实人认证平台，维护成本高，且通过率低。银行接入云端的人脸认证服务后，整体人脸认证通过率提升明显，且风险可控。

典型场景：司机注册入驻、接单、乘客发布行程、机场安检登机、铁路安检购票、长途客运购票、边检口岸通关。

典型场景：用户首次直播前实名、绑定支付、提现。

直播行业因国家强监管需要，需要留存用户身份真实信息。传统做法是要求用户提交手持证件、身份证正反面复印件，通过人工审核证明用户是身份证持有者本人，费时费力。通过调用人脸认证服务，可以大幅提升主播入驻、直播、资金交易等流程效率和体验。

典型场景：提升信用分、岗位发布、简历投递、面试官身份验证。

招聘平台 App，涉及到候选人简历信息的真实性、猎头和面试官的真实性，需要用户身份核验。传统手持身份证校验流程复杂，成功率低。通过接入人脸认证服务，帮助平台更精准的识别用户身份。

---
