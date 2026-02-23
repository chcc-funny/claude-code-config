# Unicloud - Pay

**Pages:** 2

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-pay.html

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-pay/uni-pay-common.html

**Contents:**
- # 简介
- # 引入 unipay
- # 初始化
  - # 微信支付V3
  - # 微信支付v2
  - # 支付宝支付
  - # 苹果内购支付
  - # 微信小程序虚拟支付
  - # 华为支付
- # Api 列表

本文档为uni-pay 1.x版本文档。适用于老项目。 新项目请另行查阅 uni-pay 2.x 版本文档。

unipay为uniCloud开发者提供了简单、易用、统一的支付能力封装。让开发者无需研究支付宝、微信等支付平台的后端开发、无需为它们编写不同代码，拿来即用，屏蔽差异。

uni-app前端已经封装的全端支付 api uni.requestPayment，现在服务端也封装好了unipay for uniCloud，从此开发者可以极快的完成前后一体的支付业务。

目前已封装 App 端（微信支付和支付宝支付）、微信小程序、支付宝小程序的支付能力。

unipay是开源 sdk，可放心使用。本插件还包含示例工程，配置自己在微信和支付宝申请的相关配置后即可运行。

为了更好的体验支付流程可以在插件市场导入unipay的示例项目快速体验，插件市场 unipay 。gitee仓库 unipay公共模块 。

插件市场还有基于uniPay再次封装的模板，前端支付、管理端订单管理均已写好，拿去就用，见：BaseCloud - 统一下单支付业务模块

开发者可以自行选择是从插件市场导入还是从 npm 安装，引入方式略有不同，请看下面示例

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

unipayIns.getOrderInfo

此接口支持直接传微信和支付宝官方文档上的参数，如微信的 support_fapiao 参数，转成驼峰 supportFapiao 即可

示例源码如下，请查看 pre > code 标签中的内容

微信支付tradeType为MWEB时需要传递以下格式的sceneInfo

示例源码如下，请查看 pre > code 标签中的内容

uni-pay 已内置以上业务类型常量字段，开发者可以直接使用

示例源码如下，请查看 pre > code 标签中的内容

tradeType为NATIVE时直接将orderInfo.codeUrl转为二维码使用对应的客户端扫码支付即可

tradeType为MWEB时直接跳转到orderInfo.mwebUrl进行支付即可

示例源码如下，请查看 pre > code 标签中的内容

unipayIns.orderQuery, 根据商户订单号或者平台订单号查询订单信息，主要用于未接收到支付通知时可以使用此接口进行支付结果验证

示例源码如下，请查看 pre > code 标签中的内容

unipayIns.closeOrder，用于交易创建后，用户在一定时间内未进行支付，可调用该接口直接将未付款的交易进行关闭，避免重复支付。

示例源码如下，请查看 pre > code 标签中的内容

unipayIns.cancelOrder，此接口仅支付宝支持，支付交易返回失败或支付系统超时，调用该接口撤销交易。如果此订单用户支付失败，支付宝系统会将此订单关闭；如果用户支付成功，支付宝系统会将此订单资金退还给用户。 注意：只有发生支付系统超时或者支付结果未知时可调用撤销，其他正常支付的单如需实现相同功能请调用申请退款 API。提交支付交易后调用【查询订单 API】，没有明确的支付结果再调用【撤销订单 API】。

示例源码如下，请查看 pre > code 标签中的内容

unipayIns.refund,当交易发生之后一段时间内，由于买家或者卖家的原因需要退款时，卖家可以通过退款接口将支付款退还给买家。

示例源码如下，请查看 pre > code 标签中的内容

unipayIns.refundQuery，提交退款申请后，通过调用该接口查询退款状态。

refundRoyaltysItem 说明

示例源码如下，请查看 pre > code 标签中的内容

unipayIns.downloadBill，商户可以通过该接口下载历史交易清单。仅微信支付支持

当日所有订单 交易时间,公众账号 ID,商户号,子商户号,设备号,微信订单号,商户订单号,用户标识,交易类型,交易状态,付款银行,货币种类,总金额,代金券或立减优惠金额,微信退款单号,商户退款单号,退款金额, 代金券或立减优惠退款金额，退款类型，退款状态,商品名称,商户数据包,手续费,费率

当日成功支付的订单 交易时间,公众账号 ID,商户号,子商户号,设备号,微信订单号,商户订单号,用户标识,交易类型,交易状态,付款银行,货币种类,总金额, 代金券或立减优惠金额,商品名称,商户数据包,手续费,费率

当日退款的订单 交易时间,公众账号 ID,商户号,子商户号,设备号,微信订单号,商户订单号,用户标识,交易类型,交易状态,付款银行,货币种类,总金额, 代金券或立减优惠金额,退款申请时间,退款成功时间,微信退款单号,商户退款单号,退款金额, 代金券或立减优惠退款金额,退款类型,退款状态,商品名称,商户数据包,手续费,费率

从第二行起，为数据记录，各参数以逗号分隔，参数前增加`符号，为标准键盘 1 左边键的字符，字段顺序与表头一致。

倒数第二行为订单统计标题，最后一行为统计数据

总交易单数，总交易额，总退款金额，总代金券或立减优惠退款金额，手续费总金额

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

unipayIns.downloadFundflow,商户可以通过该接口下载自 2017 年 6 月 1 日起的历史资金流水账单。仅微信支持

记账时间,微信支付业务单号,资金流水单号,业务名称,业务类型,收支类型,收支金额（元）,账户结余（元）,资金变更提交申请人,备注,业务凭证号

从第二行起，为资金流水数据，各参数以逗号分隔，参数前增加`符号，为标准键盘 1 左边键的字符，字段顺序与表头一致

资金流水总笔数,收入笔数,收入金额,支出笔数,支出金额

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

注意：支付宝在非全量退款时也会发送通知到支付时设置的notify_url

unipayIns.verifyPaymentNotify，用于在使用云函数 Url 化的云函数内检验并处理支付结果。

示例源码如下，请查看 pre > code 标签中的内容

注意：支付宝在非全量退款时才会发送通知，通知地址为支付时设置的notify_url

uni-pay 1.0.17版本起新增对支付宝退款结果通知的支持

unipayIns.verifyRefundNotify，用于在使用云函数 Url 化的云函数内检验并处理支付结果。

示例源码如下，请查看 pre > code 标签中的内容

unipayIns.checkNotifyType，用于在使用云函数 Url 化的云函数内检验当前通知的类型。由于支付宝支付在非全量退款时会调用支付时设置的notify_url，可以使用此接口在调用校验通知之前判断通知类型

示例源码如下，请查看 pre > code 标签中的内容

unipayIns.verifyReceipt, 校验iap支付凭证返回交易信息。

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (js):
```js
// 插件市场导入
const unipay = require('uni-pay')

// npm安装
const unipay = require('@dcloudio/unipay')
```

Example 2 (js):
```js
// 插件市场导入
const unipay = require('uni-pay')

// npm安装
const unipay = require('@dcloudio/unipay')
```

Example 3 (js):
```js
const path = require('path'); // 引入内置的path模块

const unipayIns = unipay.initWeixinV3({
  appId: 'your appId',
  mchId: 'your mchId',
  v3Key: 'you parterner key',
  appCertPath: path.resolve(__dirname, 'your appCertPath'),
  // appCertContent: "",
  appPrivateKeyPath: path.resolve(__dirname, 'your appPrivateKeyPath'),
  // appPrivateKeyContent: "",
})
```

Example 4 (js):
```js
const path = require('path'); // 引入内置的path模块

const unipayIns = unipay.initWeixinV3({
  appId: 'your appId',
  mchId: 'your mchId',
  v3Key: 'you parterner key',
  appCertPath: path.resolve(__dirname, 'your appCertPath'),
  // appCertContent: "",
  appPrivateKeyPath: path.resolve(__dirname, 'your appPrivateKeyPath'),
  // appPrivateKeyContent: "",
})
```

---
