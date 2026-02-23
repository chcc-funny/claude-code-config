# Unicloud - Uni Id

**Pages:** 15

---

## # 需求背景

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-id/old.html

**Contents:**
- # 需求背景
- # 组成部分
- # uni-id 对开发者的价值
- # 现状和未来
- # 快速上手
- # config.json的说明
- # Token
- # preferedAppPlatform
  - # 旧项目的处理
  - # 新项目的处理

本文档为uni-id 3.x 版本文档。适用于老用户。 HBuilderX 3.5以上版本用户，请另行查阅 uni-id 4+ 版本文档。如何从旧版本升级到uni-id-pages请查看：升级到uni-id-pages

99%的应用，都要开发用户注册、登录、发送短信验证码、密码加密保存、修改密码、token管理等功能，从前端到后端都需要。

为什么不能有一个开源的通用项目，避免大家的重复开发呢？

uni-id为uniCloud开发者提供了简单、统一、可扩展的用户管理能力封装。

clientDB、DB Schema、uni-starter 、uniCloud admin，这些产品都基于uni-id的账户体系。可以说uni-id是uniCloud不可或缺的基础能力。

主表为 uni-id-users 表，保存用户的基本信息。扩展字段有很多，如实名认证数据、工作履历数据，开发者可以自由扩展。

还有 uni-id- 开头的十几个附表，比如权限表uni-id-permissions、角色表uni-id-roles、积分表uni-id-scores、设备表uni-id-device...

所有uni-id的数据表，在uniCloud web控制台新建表的界面上，都可以选择这些数据表模板，直接建好。

提供一个名为uni-id的公共模块，该模块封装了一系列API，包括注册、登录、修改密码、设置头像等。

示例工程中还提供了一个user-center的云函数，演示在云函数中如何调用uni-id公共模块。推荐使用云端一体登录插件

前端示例通过callfunction调用云函数user-center，在注册和登录时保存token。在这个云端一体登录插件 里，有完整的登录、注册、修改密码等前后端代码示例。详见

uniCloud框架底层，会自动在callfunction时传递uni-id的token（uni-app 2.7.13+版本）。在云函数的event中可直接拿到uni-id的token。也就是说开发者无需自己管理token了。

一个应用，往往需要集成多个功能模块。比如一个电商应用，需要一个基本电商模板，还需要客服聊天模板，甚至还需要用户交流社区。

在插件市场，每类模板插件都能找到，但他们如果不是基于同一套用户体系设计，就很难整合。

所有uniCloud的应用，几乎都基于uni-id来做。

有了统一的账户规范，并且围绕这套账户规范，有各种各样插件，那么开发者可以随意整合这些插件，让数据互通。

规范，还可以让上下游充分协同。插件市场会出现各种数据迁移插件，比如把从discuz里把用户迁移到uni-id中的插件，相信围绕这套规范的产业链会非常活跃。

事实上，clientDB、DB Schema、uni-starter 、uniCloud admin等重要uniCloud产品，以及插件市场上各种优秀的轮子，都是基于uni-id的。

关于还缺少的部分，哪些DCloud在完善，哪些希望开发者给共同完善开源项目，计划与边界公布如下：

DCloud暂无计划开发百度、头条、QQ等小程序的登录，以及微博、QQ等App端的登录。欢迎其他开发者在开源项目上提交pr，共同完善uni-id。

发送邮件验证邮箱真实性，DCloud暂无计划开发，有需求的开发者欢迎提供pr。

目前插件市场里已经有不少相关插件，未来DCloud会整合到uni-id中。

其他方面，各种常见开源项目如discuz、wordPress、ecshop的用户导入插件，不属于uni-id主工程，欢迎开发者单独提交插件到插件市场。

uni-id的git仓库：https://gitee.com/dcloud/uni-id.git

非uni_modules版本（非uni_modules版本已不再更新，不推荐使用）

或者直接导入uni-id在插件市场的示例工程

uni-id的云端配置文件在uniCloud/cloudfunctions/common/uni-config-center/uni-id/config.json中。

在云函数URL化的场景无法获取客户端平台信息，可以在调用uni-id相关接口之前（推荐在云函数入口）通过修改context.PLATFORM手动传入客户端平台信息

示例源码如下，请查看 pre > code 标签中的内容

！！！重要！！！ passwordSecret与tokenSecret十分重要，切记妥善保存（不要直接使用下面示例中的passwordSecret与tokenSecret）。修改passwordSecret会导致老用户使用密码无法登录，修改tokenSecret会导致所有已经下发的token失效。如果重新导入uni-id切勿直接覆盖config.json相关配置

示例源码如下，请查看 pre > code 标签中的内容

tokenExpiresThreshold用于指定token还有多长时间过期时自动刷新token。

例：指定tokenExpiresThreshold:600,tokenExpiresIn:7200，token过期时间为2小时，在token有效期不足10分钟时自动刷新token

在token还有5分钟过期时调用checkToken接口会返回新的token和新的token的过期时间（新token有效时间也是2小时），需要前端主动保存此新token。

用户注册/登录成功之后均会返回token及其过期时间，token是一个json web token 字符串。开发者应在用户登录/注册成功后持久化保存token及其过期时间。同样的在用户登出之后应删除保存的token及其过期时间。

用户token为明文存储，可以在token内查看用户相关信息。uniCloud也提供了一个接口用于直接获取token内的用户信息，参考：uniCloud.getCurrentUserInfo

uniCloud.getCurrentUserInfo接口大致逻辑如下，需要注意的是某些小程序平台不支持atob，getCurrentUserInfo接口内已包含atob的polyfill

示例源码如下，请查看 pre > code 标签中的内容

uni-app vue2版本app端对应的platform为app-plus（HBuilderX 3.4.9起 vue2版本app端对应的platform值也调整为app），uni-app vue3版本app端对应的platform为app。此改动引发了一些问题，比如在uni-id内使微信登录会无法匹配对应的平台导致登录报错。

由于uni-id将客户端平台存储在了数据库内（例如：app端微信登录的openid被存储为wx_openid['app-plus']），此问题无法平滑升级，因此对于新老项目建议分别处理。

如果配置文件中使用的客户端平台和客户端不一致会出现Client platform is app, but app-plus was found in config.这种提示，按照下面文档配置preferedAppPlatform后即可正常使用。

旧项目建议将所有platform为app的场景统一为app-plus，即建议使用如下配置

示例源码如下，请查看 pre > code 标签中的内容

新项目建议将platform统一为app，即建议使用如下配置

示例源码如下，请查看 pre > code 标签中的内容

HBuilderX 3.4.9起，uni-app web端对应的platform由h5调整为web。此改动引发了一些问题，比如在uni-id内将无法获取web平台配置，以及有些基于uni-id扩充功能的项目可能存在不兼容的情况

如果配置文件中使用的客户端平台和客户端不一致会出现Client platform is web, but h5 was found in config.这种提示，按照下面文档配置preferedWebPlatform后即可正常使用。

旧项目建议将所有platform为web的场景统一为h5，即建议使用如下配置

示例源码如下，请查看 pre > code 标签中的内容

新项目建议将platform统一为web，即建议使用如下配置

示例源码如下，请查看 pre > code 标签中的内容

uni-id基于经典的RBAC模型实现了角色权限系统。

RBAC：Role-Based Access Control，基于角色的访问控制。

其基本思想：对系统操作的各种权限不是直接授予具体的用户，而是在用户集合与权限集合之间建立一个角色集合。每一种角色对应一组相应的权限。一旦用户被分配了适当的角色后，该用户就拥有此角色的所有权限。

这样做的好处是，增强系统管理的扩展性，对于批量用户的权限变更，仅需变更该批用户角色对应权限即可，而无需对该批每个用户变更权限。

这个模型有三个关键名词：用户、角色、权限：

用户信息存储在uni-id-users表中，然后通过role字段保存该用户所拥有的所有角色ID，角色ID即角色表（uni-id-roles表）中的role_id字段，注意不是_id字段。

示例源码如下，请查看 pre > code 标签中的内容

Tips：将用户角色设计为用户表的字段，而没有新建用户角色关联表的原因：避免mongodb在跨表查询时的性能开销

角色信息存储在uni-id-roles表中

示例源码如下，请查看 pre > code 标签中的内容

如下是角色在clientDB中的配置示例：

示例源码如下，请查看 pre > code 标签中的内容

Tips1：uni-id中admin为超级管理员角色，uni-clientDB也基于同样的策略；如果用户角色包含admin，则该用户就拥有所有数据表的全部权限。

Tips2：出厂时可内置常用角色，也可上线后由运营人员动态创建角色。

权限信息在uni-id-permissions表中，表结构定义如下：

其中，permission_id为权限标志，全局唯一，可用于clientDB中的权限配置，建议按照语义化命名，例如：USER_DEL、BRANCH_ADD。权限总数量不得超过500

示例源码如下，请查看 pre > code 标签中的内容

如下是权限在clientDB中的配置示例：

示例源码如下，请查看 pre > code 标签中的内容

Tips1：建议出厂时内置所有权限，方便clientDB中的权限配置。

uni-id针对角色权限模块封装了丰富的API，比如：获取用户角色、获取某角色下的所有权限等，详情参考：角色权限API。

自uni-id 3.0.0起，支持在token内缓存用户的角色权限，默认开启此功能，各登录接口的needPermission参数不再生效。如需关闭请在config内配置"removePermissionAndRoleFromToken": true。详情参考：缓存角色权限。

如果不在token内缓存角色权限，可以使用以下方式，在checkToken时返回数据库内对应用户的角色权限信息。

uni-id登录注册接口可接收needPermission参数，若needPermission配置为true时，后续会在checkToken接口返回用户权限列表（permission）。如下是通过token判断权限的简单示例：

示例源码如下，请查看 pre > code 标签中的内容

注意：**在uniCloud admin中，封装了可视化的用户、权限、角色的管理，新增删除修改均支持。**无需自己维护。详见

如果需要管理多端的用户，建议使用type在uni-id-users表内进行区分，不要分多个表

uni-id作为一个云函数的公共模块，暴露了各种API，供云函数调用。

用法：uniID.createInstance(Object CreateInstanceOptions);

CreateInstanceOptions内可以传入云函数context，自uni-id 3.3.13起，也可以传入clientInfo参数，作用和context类似。方便在云对象内获取clientInfo后直接传入，什么是云对象？。

示例源码如下，请查看 pre > code 标签中的内容

默认情况下uni-id某些接口会自动从全局context内获取客户端的PLATFORM（平台，如：app、web、mp-weixin）信息。

在单实例多并发的场景下可能无法正确获取（全局对象会被后面的请求覆盖，可能会导致前面一次请求使用了后面一次请求的PLATFORM信息）。因此推荐在开启云函数单实例多并发后，自行为uni-id传入context。

此外云函数url化时无法获取客户端信息，也需要使用这种方式将客户端信息传入uni-id。

用户注册就是将客户端用户输入的用户名和密码，经服务端：

如上操作uni-id的注册api内部会自动完成 用法uniID.register(Object RegisterOptions)

RegisterOptions不仅支持如上列举字段，可以根据需要自定义更多字段。比如：直接传入mobile即可设置手机号码，注意：切勿直接传入客户端传来的参数，否则这是一个极大的安全问题

username可以是字符串、可以是email、可以是手机号，本插件不约束，开发者可以自己定。如果使用登录接口时希望可以同时使用username、email、手机号登录，那么切记username不可以和手机号、email拥有相同格式，否则可能出现某一串字符串是一个用户的username同时又是另一个用户的email或者手机号的情况。

比如要求username为手机号，则自行在前端界面上做好提示，在后台对格式进行校验。

password入库时会自动进行一次sha1加密，不明文存储密码。这是一种单向不可逆加密方式，强度高于md5，密钥是开发者在config.json里自行配置的passwordSecret。

即用户注册时输入的密码，通过密钥passwordSecret使用sha1算法加密，然后再入库。

由于是不可逆加密，理论上数据库泄露或passwordSecret泄露都不会造成用户的真实密码被泄露。

但任何加密算法，在撞库等暴力手段面前被攻破只是时间和算力问题。使用自己特定的而不是默认的passwordSecret，并保护好passwordSecret可以数倍提升破解的算力代价。

uni-id公共模块没有限制密码的强度，如长度限制、是否包含大小写或数据等限制，这类限制需要开发者自行在云函数中处理。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

登录就是通过查询数据库验证，客户端传递的“用户名”和“密码”是否匹配并返回token、uid等响应参数（详见下文“响应参数”表）的过程。 如果你允许用户同时使用多种方式登录，需要注意：必须限制用户注册用户名不为邮箱格式且不为手机号格式，uni-id内部并未做出此类限制。否则用户可以使用他人的手机号码作为用户名注册账号，这就成了一个漏洞。具体做法可以参考云端一体应用快速开发模版"uniStarter"

用法：uniID.login(Object LoginOptions)

示例源码如下，请查看 pre > code 标签中的内容

一个校验客户端发起请求（uniCloud.callFunction）自带的uniIdToken，获得用户的uid、token、token的过期时间、角色、权限、用户信息(uni-id-users全部字段)的API。

这是非常高频且重要的API通常用于换取操作当前云函数的用户Id。

如果你并没有服务端开发经验，可能会想：为什么需要通过token去换取用户Id，而不是让客户端直接传递用户Id更方便？ 这里就涉及到安全问题，有一句话叫做：“前端传递的参数都是不可信任的”。比如：你去银行取款，柜台会要求出示你的身份证来证明你是谁，而不是你直接告诉银行柜台你是谁就管用。否则这是一个极大的安全漏洞。 综上所述：所有服务端操作涉及账户信息相关内容，都需要使用token来获得，而不是使用前端传递的参数。

用法：await uniID.checkToken(String token, Object checkTokenOptions)

请务必阅读一下此文档：关于缓存角色权限的说明

uni-id使用jwt生成token，jwt所生成的token包含三部分，其中存储的信息为明文信息，uni-id只根据tokenSecret来校验客户端token是否合法。

uni-id 3.0.0之前的版本，checkToken必然会查询数据库进行token合法性校验。

uni-id 3.0.0起，默认情况下不再查库校验token，角色权限将被缓存在token中，此举能减少或消除checkToken的查库次数（有效节省费用、减少响应时间）。 如需关闭此行为需在config内配置removePermissionAndRoleFromToken:true。

更多关于removePermissionAndRoleFromToken的说明见：缓存角色权限

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.refreshToken(Object RefreshTokenOptions);

示例源码如下，请查看 pre > code 标签中的内容

登出就是一个验证客户端uniCloud.callFunction自带的uniIdToken通过token校验并获取uid，将对应uid的用户的token清除的过程（uniID登出api内部会自动完成，你传入uniIdToken即可）。

用法：uniID.logout(String token);

示例源码如下，请查看 pre > code 标签中的内容

注意createToken接口不会将生成的token存库，只是生成token而已

用法：uniID.createToken(Object CreateTokenOptions)

用法：uniID.updatePwd(Object UpdatePwdOptions)

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.resetPwd(Object ResetPwdOptions)

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.resetPwdBySms(Object ResetPwdBySmsOptions)

用法：uniID.encryptPwd(String password)

2.0.0版本起encryptPwd接口调整为返回对象。结构如下

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.setAvatar(Object SetAvatarOptions)

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.updateUser(Object UpdateUserOptions);

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.getUserInfo(Object GetUserInfoOptions);

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.getUserInfoByToken(String token);

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.addUser(Object AddUserOptions);

BanAccountOptions参数说明

用法：uniID.banAccount(Object BanAccountOptions);

BanAccountOptions参数说明

用法：uniID.unbanAccount(Object UnbanAccountOptions);

UnbanAccountOptions参数说明

用法：uniID.closeAccount(Object CloseAccountOptions);

CloseAccountOptions参数说明

用法：uniID.openAccount(Object OpenAccountOptions);

OpenAccountOptions参数说明

此接口已废弃，如需自行传入配置请使用uniID.createInstance接口创建uniID实例来使用

用法：uniID.init(Object InitOptions);

此接口仅适用于不希望使用config.json初始化而是希望通过js的方式传入配置的情况，多数情况下不推荐使用。如果你要使用clientDB，且必须要用这种方式初始化uni-id，必须在uni-id的config.json内也写上同样的配置。

InitOptions格式与config.json 完全相同

示例源码如下，请查看 pre > code 标签中的内容

在用户登录/注册成功后应在storage内保存用户的token及其过期时间，示例代码如下：

示例源码如下，请查看 pre > code 标签中的内容

在用户登出成功之后应删除持久化存储的token及其过期时间，示例代码如下：

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.sendSmsCode(Object SendSmsCodeOptions)

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

如果使用uni-id的sendSmsCode发送短信的话会自动设置验证码（在数据表：opendb-verify-codes添加一条记录)，否则你需要使用此接口自行在库中设置验证码。

用法：uniID.setVerifyCode(Object SetVerifyCodeOptions)

示例源码如下，请查看 pre > code 标签中的内容

一个查库校验：由uni-id的sendSmsCode发送短信自动设置或调用uniID.setVerifyCode手动设置的验证码的API

uni-id内置方法loginBySms、bindMobile、unbindMobile均已内置校验验证码方法，如果使用以上方法不需要再调用此接口，如需扩展类型请确保type和发送验证码/设置验证码时对应

用法：uniID.verifyCode(Object VerifyCodeOptions)

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.loginBySms(Object LoginBySmsOptions)

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.loginByUniverify(Object loginByUniverifyOptions)

需在开发者控制台 开通一键登录并在config.json内配置univerify相关信息

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.bindMobile(Object BindMobileOptions)

type为sms时mobile、code必传，type为univerify时access_token、openid必传

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.unbindMobile(Object UnbindMobileOptions)

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.loginByEmail(Object LoginByEmailOptions)

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.bindEmail(Object BindEmailOptions)

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.unbindEmail(Object UnbindEmailOptions)

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.loginByWeixin(Object LoginByWexinOptions);

LoginByWexinOptions参数说明

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.code2SessionWeixin(Object Code2SessionWeixinOptions);

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.bindWeixin(Object BindWeixinOptions);

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.unbindWeixin(String uid);

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.wxBizDataCrypt(Object WxBizDataCryptOptions);

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.getWeixinUserInfo(Object GetWeixinUserInfoOptions);

用法：uniID.loginByQQ(Object LoginByQQOptions);

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.bindQQ(Object BindQQOptions);

用法：uniID.unbindQQ(String uid);

用法：uniID.loginByAlipay(Object LoginByAlipayOptions);

LoginByAlipayOptions参数说明

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.code2SessionAlipay(Object Code2SessionAlipayOptions);

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.bindAlipay(Object BindAlipayOptions);

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.unbindAlipay(String uid);

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.loginByApple(Object LoginByAppleOptions);

LoginByAppleOptions参数说明

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.verifyAppleIdentityToken(Object Code2SessionAppleOptions);

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.getRoleByUid(Object GetRoleByUidOptions)

用法：uniID.getPermissionByRole(Object GetPermissionByRoleOptions)

用法：uniID.getPermissionByUid(Object GetPermissionByUidOptions)

用法：uniID.bindRole(Object BindRoleOptions)

用法：uniID.bindPermission(Object BindPermissionOptions)

用法：uniID.unbindRole(Object UnbindRoleOptions)

用法：uniID.unbindPermission(Object UnbindPermissionOptions)

用法：uniID.addRole(Object AddRoleOptions)

用法：uniID.getRoleList(Object GetRoleListOptions)

用法：uniID.getRoleInfo(String roleID)

用法：uniID.updateRole(Object UpdateRoleOptions)

用法：uniID.deleteRole(Object DeleteRoleOptions)

用法：uniID.addPermission(Object AddPermissionOptions)

用法：uniID.getPermissionList(Object GetPermissionListOptions)

用法：uniID.getPermissionInfo(String permissionID)

用法：uniID.updatePermission(Object UpdatePermissionOptions)

用法：uniID.deletePermission(Object DeletePermissionOptions)

针对未生成邀请码的用户使用此方法生成邀请码

用法：uniID.setUserInviteCode(Object SetUserInviteCodeOptions);

此接口用于在注册之后再填写邀请码的场景，多数情况下不会用到此接口而是在注册时填写邀请码

用法：uniID.acceptInvite(Object AcceptInviteOptions);

用法：uniID.getInvitedUser(Object GetInvitedUserOptions);

示例源码如下，请查看 pre > code 标签中的内容

需要注意的是客户端APPID信息是由客户端上传上来的，并非完全可信，尽量在入口处进行校验。例：

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.setAuthorizedAppLogin(Object SetAuthorizedAppLoginOptions);

覆盖原有dcloud_appid字段，设置指定用户允许登录的客户端

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.authorizeAppLogin(Object AuthorizeAppLoginOptions);

在已有允许登录的客户端列表中插入新的客户端的DCloud Appid

示例源码如下，请查看 pre > code 标签中的内容

用法：uniID.forbidAppLogin(Object ForbidAppLoginOptions);

从已有允许登录的客户端列表中移除一个客户端的DCloud Appid，禁止后用户不可在特定客户端登录

示例源码如下，请查看 pre > code 标签中的内容

此类目下接口仅可用于开发调试，不要在生产环境使用

由于uni-id提供了多种传入配置的方式config.json、uniID.createInstance、uniID.init（已不推荐使用），开发者在使用插件作者或者其他人开发的功能时容易搞错到底在哪进行配置。可以使用此接口查看实际使用的配置文件内容，方便开发调试

用法：uniID.dev.getConfig()

此接口会返回uni-id实例使用的配置内容。

uni-id的所有数据表，都在opendb 规范中。

在unicloud web控制台 新建数据表时，可以从uni-id的模板分类里找到下面的表，并一键创建这些表。

realNameAuth 扩展字段定义 该字段存储实名认证信息。

注意：调用addUser添加的用户无此字段

示例源码如下，请查看 pre > code 标签中的内容

目前opendb内提供的uni-id-users表包含完整的索引，数据库在索引量多且频繁更新的情况下可能会出现写入缓慢的情况，因此推荐开发者在使用uni-id-users表时可以适当删除部分没有用到的索引。

例：项目内只使用了微信登录，不使用其他登录方式，可以只保留wx_unionid、wx_openid.mp-weixin、wx_openid.app-plus这些账号相关的索引，删除其他账号的索引

表名：opendb-verify-codes

uni-id 2.0.0版本以前，使用的表名为uni-verify，2.0.0+起改为新表名

该表的前缀不是uni-id，意味着该表的设计用途是通用的，不管是uni-id的手机号验证码，或者支付等关键业务需要验证码，都使用此表。

每条验证信息，都记录在本表中。uni-id不会自动删除本表的历史数据，数据保留有效期需要开发者自行管理，可以在云函数中设置一个定时运行来清理过期数据。

表名：uni-id-permissions

还有更多uni-id的配套数据表，可以在uniCloud web控制台 新建表时选择相应模板。此处不再详述，仅罗列清单：

自3.1.1版本起uni-id使用errCode作为错误码，errMsg作为错误信息，为兼容旧版本，code、message字段仍保留。

另外还有一些字符串类型的扩展错误码在各自接口的文档中展示，请不要直接使用code>0这种方式来判断是否有错误，建议使用if(code){}来判断是否有错误

自1.1.2版本起uni-id支持裂变功能，目前仅适用手机号+验证码方式注册可以填写邀请码（inviteCode）接受邀请。裂变相关API请参考裂变API

在config.json内配置了autoSetInviteCode: true则在用户注册时会自动给设置不重复的6位邀请码，如果不希望使用自动设置的邀请码可以自行传入myInviteCode参数来设置邀请码，需要注意的是要保证邀请码唯一。

在config.json内配置了forceInviteCode: true则只有使用邀请码才可以注册（仅手机号+验证码注册方式支持）。

针对之前使用了旧版本（不支持裂变）的uni-id，现在想增加裂变功能，可以调用setUserInviteCode接口给已注册用户设置邀请码，在设置之前可以使用my_invite_code不存在作为条件查询所有需要设置的用户。

如果希望用户注册完成之后再填写邀请人的邀请码，可以调用acceptInvite接口来使用户接受邀请。

getInvitedUser接口可以用于获取接受邀请的用户列表，其中level参数可以用来设置要获取哪一级的邀请用户，不填写level参数则默认获取第一级。

如果想详细的体验一下裂变流程，可以在插件市场导入前后一体登录模板 ，此项目内已有邀请用户注册示例，流程如下

注意：通常情况下设定好passwordSecret之后不需要再进行修改，使用此功能时请务必小心谨慎

在config.json内修改passwordSecret会导致历史用户无法通过密码登录。但是某些情况下有些应用有修改passwordSecret的需求，例如刚开始使用uni-id时没有自定义passwordSecret，后续需要修改，此时可以使用uni-id 2.0.1版本新增的修改passwordSecret功能。（注意：2.0.1版本验证码表名调整为了opendb-verify-codes）

下面以将passwordSecret从passwordSecret-demo修改为qwertyasdfgh为例介绍如何使用

示例源码如下，请查看 pre > code 标签中的内容

如果在上面基础上再修改passwordSecret为1q2w3e4r5t,config.json调整如下

!!!注意只有在数据库内完全没有使用某个版本（password_secret_version字段表示了用户密钥版本）密钥的用户才可以将此密钥从config.json内去除。没有password_secret_version的用户使用的是最旧版本的passwordSecret，如果存在这样的用户对应的passwordSecret也不可去除。

示例源码如下，请查看 pre > code 标签中的内容

uni-id-users表内存储的password字段为使用hmac-sha1生成的hash值，此值不可逆向推出用户真实密码。所以直接修改passwordSecret会导致老用户无法使用密码登录。

上述修改通过密钥版本号区分新旧密钥，用户登录时如果密钥版本小于当前最新版本，会为用户更新数据库内存储的password字段，并记录当前使用的密钥版本。

用户对应的数据库记录内没有密钥版本的话会使用最低版本密钥进行密码校验，校验通过后为用户更新为最新版密钥对应的password并记录版本号。

由于是不可逆加密，理论上passwordSecret泄露不会造成用户的真实密码被泄露，自定义passwordSecret只是进一步加强安全性。

自uni-id 3.0.0起，支持在token内缓存用户的角色权限，默认开启此功能，各登录接口的needPermission参数不再生效。如需关闭请在config内配置"removePermissionAndRoleFromToken": true。

为什么要缓存角色权限？要知道云数据库是按照读写次数来收取费用的，并且读写数据库会拖慢接口响应速度。未配置"removePermissionAndRoleFromToken": true的情况下，可以在调用checkToken接口时不查询数据库获取用户角色权限。

可以看出，旧版token（removePermissionAndRoleFromToken为true时生成的）在checkToken时如需返回权限需要进行两次数据库查询。新版token不需要查库即可返回权限信息。

示例源码如下，请查看 pre > code 标签中的内容

uni-id 3.0.7及以上版本，且需要使用uni-config-center

自uni-id 3.0.0起，支持在token内缓存用户的角色权限。但是某些情况下开发者可能还希望缓存一些别的东西，以便在客户端能方便的访问（注意：不可缓存机密信息到token内）。

在uni-config-center模块内的uni-id插件内创建custom-token.js内容如下：

示例源码如下，请查看 pre > code 标签中的内容

uni-id会自动加载custom-token.js进行处理，在所有生成token的操作（包括：登录、注册、token过期自动刷新、开发者自行调用createToken）执行时自动获取新token信息，并生成token。

新增于uni-id 3.3.10，此功能依赖于[uni-config-center]

在cloudfunctions/common/uni-config-center/uni-id/lang/目录下创建index.js，内容示例如下：

示例源码如下，请查看 pre > code 标签中的内容

uni-id会自动进行语言匹配，无需额外配置

一个完整的项目，通常需要客户端、管理端等，但是不同端的用户在同一服务空间下使用uni-id会比较难处理。比如不同端需要不同的配置文件、登录接口需要开发者自行隔离开。自uni-id 3.3.0起，支持对不同端用户进行隔离，此功能在此版本是直接开启的。

uni-id 3.3.0版本起用户注册时会自动在用户表的记录内标记为注册端用户，如果没有授权登录其他端的话是不可以在其他端登录的

如何授权登录其他端请参考：授权、禁止用户在特定客户端登录

需要注意的是客户端APPID信息是由端上传上来的，并非完全可信，尽量在入口处进行校验。例：

示例源码如下，请查看 pre > code 标签中的内容

DCloud Appid是一个很重要的配置，如无必要请勿随意更换。

不同端用户数据通过用户表的dcloud_appid字段隔离，同一个手机号、微信号也可以同时注册管理端和用户端，绑定账号同理。

uni-id的config.json支持配置为数组，每项都是一个完整的配置，对不同的配置使用dcloudAppid字段进行区分（此字段与项目内的manifest.json里面的DCloud AppId一致），uni-id会自动根据客户端的appid来判断该使用哪套配置。如果使用云函数url化请参考：云函数Url化时使用

需要注意的是客户端APPID信息是由端上传上来的，并非完全可信，尽量在入口处进行校验。例：

示例源码如下，请查看 pre > code 标签中的内容

数组每一项都是一个完整的配置文件，全部选项请参考：uni-id 配置

注意：如果允许同一账号在不同端使用相同的账号+密码登录需要将不同端的passwordSecret设置成一样的

示例源码如下，请查看 pre > code 标签中的内容

云函数url化时uni-id无法自行获取客户端相关信息，需要开发者自行创建uniID实例并传入相关信息，以下为一个简单示例

注意：实际业务中务必验证一下前端传来的数据的合法性，APPID、PLATFORM等均来自前端

示例源码如下，请查看 pre > code 标签中的内容

uni-id 3.3.29起支持，此功能无需额外开发，升级uni-id到此版本后会自动依赖uni-open-bridge-common，在用户使用微信、QQ等三方登录时会自动将用户在三方平台的凭证存储到opendb-open-data表，以便其他功能使用这些凭证。注意升级不要忘记上传uni-open-bridge-common模块。

由于保存三方凭证只在登录时进行，而存量用户可能需要等到token过期才会重新登录，因此无法确保所有三方平台登录的用户都有凭证信息。

自2.0.0版本起uni-id调整了验证码表名（这个调整导致了与旧版不兼容），如果要使用2.0.0以上版本需要在数据库中创建opendb-verify-code表（建议直接选择opendb内uni-id下的opendb-verify-code表，会自动创建索引以及表结构）

3.0.0版本起uni-id默认将缓存用户角色权限到token内，关于缓存角色权限的说明请参考：缓存角色权限。从2.x.x版本升级到3.x.x版本需要根据自己需求分别处理。

uniCloud admin可以平滑升级到uni-id 3.0.0。如果要缓存角色权限到token内（uni-id 3.0.0的默认行为），那还有几点可以优化。详细调整如下

auth中间件内可以调整为checkToken时不再获取用户信息，这样auth中间件就无需进行数据库查询，可以加速接口响应

受第一步影响app/init内无法获取用户信息，可以额外调用uniID的getUserInfo获取

可以参考此次提交进行调整：uniCloud admin

从插件市场导入支持uni_modules的uni-id，会自动安装依赖的uni-config-center到uni_modules内。如果此前并没有使用uni-config-center可以直接将uni-id的config.json移至uni-config-center/uni-id/config.json即可（可以参照插件市场的uni-id示例项目）

以上三个配置不会进行合并，优先级高的先生效

uni-id 3.1.0版本主要有以下两个调整

自此版本起会对所有接口中的用户名、邮箱、密码进行前后去空格。

此版本之前uni-id并未忽略用户名及邮箱的大小写。这样导致了一些问题，比如用户在手机上登录不小心就会使用首字母大写的用户名或邮箱，这样就会登录失败，影响用户体验。很多应用/网站的登录都是忽略大小写的，为此uni-id在3.1.0版本起调整为默认忽略用户名、邮箱的大小写。实现方式为将用户名、邮箱均存储为小写，用户输入用户名邮箱时也转化为小写进行匹配

uni-id3.3.0以下版本升级到3.3.0及以上版本时，需要参照本章节补齐用户数据

uni-id在3.3.0提供了根据客户端appid（项目manifest.json内配置的DCloud Appid）隔离不同用户的功能，旧版本的uni-id在注册用户时并未将当前客户端的appid存储在用户的记录内，更新到新版后这些没有dcloud_appid字段的用户和之前一样可以登录所有端。开发者使用云函数本地运行可以自行对用户数据进行修补，为用户创建dcloud_appid字段

更新后用户将只允许登录与自己数据库记录内匹配的端

注意：如果要更新的记录很多可能会超时失败，此时无需重试等待数据库自行完成更新即可

如果仅有一端，将所有用户的数据更新为同一个dcloud_appid即可，例：

示例源码如下，请查看 pre > code 标签中的内容

如果之前就有区分不同端的用户，可以将自己区分用户的条件加上再进行更新，例：

示例源码如下，请查看 pre > code 标签中的内容

如果允许用户在多个端登录需要将多端的DCloud Appid都传进来，例：

示例源码如下，请查看 pre > code 标签中的内容

username、email、mobile三个字段

**Examples:**

Example 1 (js):
```js
exports.main = async (event, context) => {
	context.PLATFORM = 'app'
}
```

Example 2 (js):
```js
exports.main = async (event, context) => {
	context.PLATFORM = 'app'
}
```

Example 3 (json):
```json
// 如果拷贝此内容切记去除注释
{
  "passwordSecret": "passwordSecret-demo", // 数据库中password字段是加密存储的，这里的passwordSecret即为加密密码所用的密钥，注意修改为自己的密钥，使用一个较长的字符串即可
  "tokenSecret": "tokenSecret-demo", // 生成token所用的密钥，注意修改为自己的，使用一个较长的字符串即可
  "tokenExpiresIn": 7200, // 全平台token过期时间，未指定过期时间的平台会使用此值
  "tokenExpiresThreshold": 3600, // 新增于uni-id 1.1.7版本，checkToken时如果token有效期小于此值且在有效期内则自动获取新token，请注意将新token返回给前端保存，如果不配置此参数则不开启自动获取新token功能
  "bindTokenToDevice": false, // 是否将token和设备绑定，设置为true会进行ua校验，uni-id 3.0.12前默认为true，3.0.12及以后版本默认调整为false
  "passwordErrorLimit": 6, // 密码错误最大重试次数
  "passwordErrorRetryTime": 3600, // 密码错误重试次数超限之后的冻结时间
  "autoSetInviteCode": false, // 是否在用户注册时自动设置邀请码，默认不自动设置
  "forceInviteCode": false, // 是否强制用户注册时必填邀请码，默认为false（需要注意的是目前只有短信验证码注册才可以填写邀请码）,设置为true时需要在loginBySms时指定type为register来使用注册，登录时也要传入type为login
  "removePermissionAndRoleFromToken": false, // 新增于uni-id 3.0.0版本，如果配置为false则自动缓存用户的角色、权限到token中，默认值为false。详细说明见https://uniapp.dcloud.io/uniCloud/uni-id?id=cache-permission-in-token
  "preferedAppPlatform": "app", // 新增于uni-id 3.3.12，指定app端对应的PLATFORM名称，用于处理app-plus和app的兼容问题，详细说明见：https://uniapp.dcloud.net.cn/uniCloud/uni-id?id=prefered-app-platform
  "preferedWebPlatform": "web", // 新增于uni-id 3.3.22，指定web端对应的PLATFORM名称，用于处理web和h5的兼容问题，详细说明见：https://uniapp.dcloud.net.cn/uniCloud/uni-id?id=prefered-web-platform
  "app": { // 此处需和preferedAppPlatform保持一致
    "tokenExpiresIn": 2592000,
    "tokenExpiresThreshold": 864000,
    "oauth": {
      // App微信登录所用到的appid、appsecret需要在微信开放平台获取，注意：不是公众平台而是开放平台
      "weixin": {
        "appid": "weixin appid",
        "appsecret": "weixin appsecret"
      },
      // App QQ登录所用到的appid、appsecret需要在腾讯开放平台获取，注意：不是公众平台而是开放平台
      "qq": {
        "appid": "qq appid",
        "appsecret": "qq appsecret"
      },
      "apple": { // 使用苹果登录时需要
        "bundleId": "your bundleId"
      }
    }
  },
  "mp-weixin": {
    "tokenExpiresIn": 259200,
    "tokenExpiresThreshold": 86400,
    "oauth": {
      // 微信小程序登录所用的appid、appsecret需要在对应的小程序管理控制台获取
      "weixin": {
        "appid": "weixin appid",
        "appsecret": "weixin appsecret"
      }
    }
  },
  "mp-qq": {
    "tokenExpiresIn": 259200,
    "tokenExpiresThreshold": 86400,
    "oauth": {
      // QQ小程序登录所用的appid、appsecret需要在对应的小程序管理控制台获取
      "qq": {
        "appid": "qq appid",
        "appsecret": "qq appsecret"
      }
    }
  },
  "mp-alipay": {
    "tokenExpiresIn": 259200,
    "tokenExpiresThreshold": 86400,
    "oauth": {
      // 支付宝小程序登录用到的appid、privateKey请参考支付宝小程序的文档进行设置或者获取，https://opendocs.alipay.com/open/291/105971#LDsXr
      "alipay": {
        "appid": "alipay appid",
        "privateKey": "alipay privateKey", // 私钥
        "keyType": "PKCS8" // 私钥类型，如果私钥类型不是PKCS8，需要填写此字段，否则会出现“error:0D0680A8:asn1 encoding routines:ASN1_CHECK_TLEN:wrong tag”错误
      }
    }
  },
  "service": {
    "sms": {
      "name": "your app name", // 应用名称，对应短信模版的name
      "codeExpiresIn": 180 // 验证码过期时间，单位为秒，注意一定要是60的整数倍
    },
    "univerify": {
      "appid": "your appid" // 当前应用的appid，使用云函数URL化，此项必须配置
    }
  }
}
```

Example 4 (json):
```json
// 如果拷贝此内容切记去除注释
{
  "passwordSecret": "passwordSecret-demo", // 数据库中password字段是加密存储的，这里的passwordSecret即为加密密码所用的密钥，注意修改为自己的密钥，使用一个较长的字符串即可
  "tokenSecret": "tokenSecret-demo", // 生成token所用的密钥，注意修改为自己的，使用一个较长的字符串即可
  "tokenExpiresIn": 7200, // 全平台token过期时间，未指定过期时间的平台会使用此值
  "tokenExpiresThreshold": 3600, // 新增于uni-id 1.1.7版本，checkToken时如果token有效期小于此值且在有效期内则自动获取新token，请注意将新token返回给前端保存，如果不配置此参数则不开启自动获取新token功能
  "bindTokenToDevice": false, // 是否将token和设备绑定，设置为true会进行ua校验，uni-id 3.0.12前默认为true，3.0.12及以后版本默认调整为false
  "passwordErrorLimit": 6, // 密码错误最大重试次数
  "passwordErrorRetryTime": 3600, // 密码错误重试次数超限之后的冻结时间
  "autoSetInviteCode": false, // 是否在用户注册时自动设置邀请码，默认不自动设置
  "forceInviteCode": false, // 是否强制用户注册时必填邀请码，默认为false（需要注意的是目前只有短信验证码注册才可以填写邀请码）,设置为true时需要在loginBySms时指定type为register来使用注册，登录时也要传入type为login
  "removePermissionAndRoleFromToken": false, // 新增于uni-id 3.0.0版本，如果配置为false则自动缓存用户的角色、权限到token中，默认值为false。详细说明见https://uniapp.dcloud.io/uniCloud/uni-id?id=cache-permission-in-token
  "preferedAppPlatform": "app", // 新增于uni-id 3.3.12，指定app端对应的PLATFORM名称，用于处理app-plus和app的兼容问题，详细说明见：https://uniapp.dcloud.net.cn/uniCloud/uni-id?id=prefered-app-platform
  "preferedWebPlatform": "web", // 新增于uni-id 3.3.22，指定web端对应的PLATFORM名称，用于处理web和h5的兼容问题，详细说明见：https://uniapp.dcloud.net.cn/uniCloud/uni-id?id=prefered-web-platform
  "app": { // 此处需和preferedAppPlatform保持一致
    "tokenExpiresIn": 2592000,
    "tokenExpiresThreshold": 864000,
    "oauth": {
      // App微信登录所用到的appid、appsecret需要在微信开放平台获取，注意：不是公众平台而是开放平台
      "weixin": {
        "appid": "weixin appid",
        "appsecret": "weixin appsecret"
      },
      // App QQ登录所用到的appid、appsecret需要在腾讯开放平台获取，注意：不是公众平台而是开放平台
      "qq": {
        "appid": "qq appid",
        "appsecret": "qq appsecret"
      },
      "apple": { // 使用苹果登录时需要
        "bundleId": "your bundleId"
      }
    }
  },
  "mp-weixin": {
    "tokenExpiresIn": 259200,
    "tokenExpiresThreshold": 86400,
    "oauth": {
      // 微信小程序登录所用的appid、appsecret需要在对应的小程序管理控制台获取
      "weixin": {
        "appid": "weixin appid",
        "appsecret": "weixin appsecret"
      }
    }
  },
  "mp-qq": {
    "tokenExpiresIn": 259200,
    "tokenExpiresThreshold": 86400,
    "oauth": {
      // QQ小程序登录所用的appid、appsecret需要在对应的小程序管理控制台获取
      "qq": {
        "appid": "qq appid",
        "appsecret": "qq appsecret"
      }
    }
  },
  "mp-alipay": {
    "tokenExpiresIn": 259200,
    "tokenExpiresThreshold": 86400,
    "oauth": {
      // 支付宝小程序登录用到的appid、privateKey请参考支付宝小程序的文档进行设置或者获取，https://opendocs.alipay.com/open/291/105971#LDsXr
      "alipay": {
        "appid": "alipay appid",
        "privateKey": "alipay privateKey", // 私钥
        "keyType": "PKCS8" // 私钥类型，如果私钥类型不是PKCS8，需要填写此字段，否则会出现“error:0D0680A8:asn1 encoding routines:ASN1_CHECK_TLEN:wrong tag”错误
      }
    }
  },
  "service": {
    "sms": {
      "name": "your app name", // 应用名称，对应短信模版的name
      "codeExpiresIn": 180 // 验证码过期时间，单位为秒，注意一定要是60的整数倍
    },
    "univerify": {
      "appid": "your appid" // 当前应用的appid，使用云函数URL化，此项必须配置
    }
  }
}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-starter.html

**Contents:**
- # 简介
- # uni-starter集成包括：
- # 快速体验部署流程
    - # 1. 开通uniCloud
    - # 2. 创建并配置uni-id的配置文件
    - # 3. 运行云服务空间初始化向导
- # 功能模块介绍
  - # 1.账户管理
  - # 2.路由管理
  - # 3.h5版在页面顶部引导用户点击下载App

以下为uni-starter v2的文档，新项目推荐直接使用。如果你的老项目使用的是uni-starter v1版，不想升级请查看：uni-starter v1 文档

uni-starter 已开放需求征集和投票 点此前往

uni-starter是集成商用项目常见功能的、云端一体应用快速开发项目模版。

一个应用有很多通用的功能，比如登录注册、个人中心、设置、权限管理、拦截器、banner... uni-starter将这些功能都已经集成好。

直接在HBuilderx新建项目选择uni-starter模板，即可在此基础上快速开发自己的特色业务。

有了uni-starter，再加上schema2code生成前端页面，一个简单应用就可以快速完成。

如果说uni-admin 是管理端项目的基本项目模版，那么uni-starter则是用户端、尤其是移动端的基础项目模板。

uni-starter + uni-admin 提供了用户端和管理端的全套模版，开箱即用，应用开发从未如此简单快捷！

阿里云版演示项目：https://uni-starter.dcloud.net.cn

支付宝云版演示项目：https://uni-starter.dcloud.net.cn/alipay/

下载地址：https://ext.dcloud.net.cn/plugin?id=5057

GitCode 仓库：https://gitcode.com/dcloud/uni-starter

uni-starter 使用 uni-id-pages实现：登录注册账户管理相关功能 详情查看

大多数应用，都会指定某些页面需要登录才能访问。以往开发者需要写不少代码。现在，只需在项目的pages.json内配置登录页路径、需要登录才能访问的页面等信息，uni-app框架的路由跳转，会自动在需要登录且客户端登录状态过期或未登录时跳转到登录页面。详情查看：uniIdRouter文档

把h5端用户引流到APP端，是一个非常实用的功能。相对于h5，APP端有更高的用户留存和更好的产品体验。 uni-starter集成了这个功能，你只需直接在项目根目录/uni-starter.config.js的"h5"->"openApp"中配置相关内容，即可开启全局悬浮的下载引导。 这也是一个演示开发者如何在h5端做全局悬浮块的例子。你也可以在/common/openApp.js中修改他的样式等代码等，注意它只支持原生js语法。

为了解决开发者维护多个 App 升级繁琐，重复逻辑过多，管理不便的问题，升级中心uni-upgrade-center应运而生。 提供了简单、易用、统一的 App 管理、App 版本管理、安装包发布管理，升级检测更新管理。

根据工业和信息化部关于开展APP侵害用户权益专项整治要求，App提交到应用市场必须满足以下条件：

配置弹出“隐私协议和政策”打开项目的manifest.json文件，切换到“源码视图”项 在manifest.json -> app-plus -> privacy 节点下添加 prompt节点

示例源码如下，请查看 pre > code 标签中的内容

更多Android平台隐私与政策提示框配置方法，详情

控制调试模式 配置路径：uni-starter/uni-starter.config.js 云对象请求fail时，开启调试模式将以showModal的模式弹出真实错误信息。关闭调试模式，则以showToast的模式模糊提示（弹出系统错误请稍后再试！）

裂变营销功能原理 当用户请求云对象uni-id-co的任何方式登录（含：注册并登录）功能时， 云对象拦截器逻辑内部：判断用户的剪切板是否包含uniInvitationCode:开头的邀请码，如果存在则在请求时带上此邀请码；实现裂变营销功能的用户关系绑定。

项目升级 uni-starter遵循uni-app的插件模块化规范，即：uni_modules 。它是个项目类型的插件。在项目的根目录下有一个符合uni_modules规范的package.json文件，在这个文件右键-从插件市场更新即可更新该插件。

插件升级 非项目类型的uni_modules插件在项目根目录下的uni_modules目录下。以插件ID为插件文件夹命名，在该目录右键也会看到“从插件市场更新”选项，点击即可更新该插件。

uni-starter内集成的uni-id-pages、uni-upgrade-center等插件都可以独立升级。

uni-starter支持多语言国际化，默认关闭，可以在uni-starter.config.js->i18n->enable中配置。

如果你启用了多语言国际化需要先阅读：uni-app多语言国际化

当用户首次在微信小程序中通过微信登录应用。uni-starter将获取用户的微信头像，设置为当前账号头像。

注意： 保存头像的过程是：先将微信头像的图片下载，再上传到uniCloud云存储。而小程序平台要求在管理后台配置小程序应用的联网服务器域名，否则无法联网。请确认已正确配置download、uploadFile合法域名详情查看

uni-starter提供了uni-starter.config.js，可配置选择登录注册方式及优先级等，可指定该应用是否强制登录才能进入某个页面。配置项内容如下：

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (js):
```js
"privacy" : {
	"prompt" : "template",
	"template" : {
		"title" : "服务协议和隐私政策",
		"message" : "　　请你务必审慎阅读、充分理解“服务协议”和“隐私政策”各条款，包括但不限于：为了更好的向你提供服务，我们需要收集你的设备标识、操作日志等信息用于分析、优化应用性能。<br/>　　你可阅读<a href=\"https://ask.dcloud.net.cn/protocol.html\">《服务协议》</a>和<a href=\"https://ask.dcloud.net.cn/protocol.html\">《隐私政策》</a>了解详细信息。如果你同意，请点击下面按钮开始接受我们的服务。",
		"buttonAccept" : "同意",
		"buttonRefuse" : "暂不同意"
	}
}
```

Example 2 (js):
```js
"privacy" : {
	"prompt" : "template",
	"template" : {
		"title" : "服务协议和隐私政策",
		"message" : "　　请你务必审慎阅读、充分理解“服务协议”和“隐私政策”各条款，包括但不限于：为了更好的向你提供服务，我们需要收集你的设备标识、操作日志等信息用于分析、优化应用性能。<br/>　　你可阅读<a href=\"https://ask.dcloud.net.cn/protocol.html\">《服务协议》</a>和<a href=\"https://ask.dcloud.net.cn/protocol.html\">《隐私政策》</a>了解详细信息。如果你同意，请点击下面按钮开始接受我们的服务。",
		"buttonAccept" : "同意",
		"buttonRefuse" : "暂不同意"
	}
}
```

Example 3 (js):
```js
module.exports = {
	"h5": {
		"url": "https://static-76ce2c5e-31c7-4d81-8fcf-ed1541ecbc6e.bspapp.com", //	前端网页托管的域名
		 // 在h5端全局悬浮引导用户下载app的功能 更多自定义要求在/common/openApp.js中修改
		"openApp": {
			//点击悬浮下载栏后打开的网页链接
			"openUrl": 'https://sj.qq.com/myapp/detail.htm?apkName=com.tencent.android.qqdownloader&info=6646FD239A6EBA9E2DEE5DFC7E18D867',
			//左侧显示的应用名称
			"appname": 'uni-starter',
			//应用的图标
			"logo": './static/logo.png',
		}
	},
	"mp": {
		"weixin": {
			//微信小程序原始id，微信小程序分享时
			"id": "gh_132465798"
		}
	},
	//关于应用
	"about": {
		//应用名称
		"appName": "uni-starter",
		//应用logo
		"logo": "/static/logo.png",
		//公司名称
		"company": "数字天堂（北京）网络技术有限公司",
		//口号
		"slogan": "为开发而生",
		//应用的链接，用于分享到第三方平台和生成关于我们页的二维码
		"download": "https://m3w.cn/uniapp",
		//应用版本号，用于非app端显示，app端自动获取
		"version":"1.0.0"
	},
	//用于打开应用市场评分界面
	"marketId":{
		"ios":"",
		"android":""
	},
	//配置多语言国际化。i18n为英文单词 internationalization的首末字符i和n，18为中间的字符数 是“国际化”的简称
	"i18n":{
		"enable":false //默认启用，国际化。如果你不想使用国际化相关功能，请改为false
	}
}
```

Example 4 (js):
```js
module.exports = {
	"h5": {
		"url": "https://static-76ce2c5e-31c7-4d81-8fcf-ed1541ecbc6e.bspapp.com", //	前端网页托管的域名
		 // 在h5端全局悬浮引导用户下载app的功能 更多自定义要求在/common/openApp.js中修改
		"openApp": {
			//点击悬浮下载栏后打开的网页链接
			"openUrl": 'https://sj.qq.com/myapp/detail.htm?apkName=com.tencent.android.qqdownloader&info=6646FD239A6EBA9E2DEE5DFC7E18D867',
			//左侧显示的应用名称
			"appname": 'uni-starter',
			//应用的图标
			"logo": './static/logo.png',
		}
	},
	"mp": {
		"weixin": {
			//微信小程序原始id，微信小程序分享时
			"id": "gh_132465798"
		}
	},
	//关于应用
	"about": {
		//应用名称
		"appName": "uni-starter",
		//应用logo
		"logo": "/static/logo.png",
		//公司名称
		"company": "数字天堂（北京）网络技术有限公司",
		//口号
		"slogan": "为开发而生",
		//应用的链接，用于分享到第三方平台和生成关于我们页的二维码
		"download": "https://m3w.cn/uniapp",
		//应用版本号，用于非app端显示，app端自动获取
		"version":"1.0.0"
	},
	//用于打开应用市场评分界面
	"marketId":{
		"ios":"",
		"android":""
	},
	//配置多语言国际化。i18n为英文单词 internationalization的首末字符i和n，18为中间的字符数 是“国际化”的简称
	"i18n":{
		"enable":false //默认启用，国际化。如果你不想使用国际化相关功能，请改为false
	}
}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/ext-mongodb/service.html

**Contents:**
- # 业务开通
- # 服务协议

登录uniCloud web控制台 或直接进入扩展数据库首页

如果是先进控制台首页，则点击左上方服务空间，切换到扩展数据库，如下图所示，首次进入后，需要点击同意用户协议

阿里云提供了服务等级协议（SLA），以阿里云官网标准协议为准。

云数据库MongoDB版服务等级协议：https://terms.aliyun.com/legal-agreement/terms/suit_bu1_ali_cloud/suit_bu1_ali_cloud201803051033_42307.html

用户协议：https://terms.aliyun.com/legal-agreement/terms/suit_bu1_ali_cloud/suit_bu1_ali_cloud201712130944_39600.html

隐私政策：https://terms.aliyun.com/legal-agreement/terms/suit_bu1_ali_cloud/suit_bu1_ali_cloud202107091605_49213.html

如果您购买了阿里云版的uniCloud扩展数据库的，且阿里云未满足其承诺的服务标准，则可以索赔。

DCloud将负责为您协调阿里云的赔偿。赔偿标准和相关规定见上述服务等级协议。

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/univerify.html

**Contents:**
- # 一键登录
- # 重要调整
  - # 云函数使用一键登录扩展库
- # 客户端
- # 云函数
  - # uni-app项目
  - # 5+项目
  - # 自有服务器调用
  - # 一键登录费用说明

univerify 是DCloud 推出的一键登录产品，通过与运营商深度合作，实现APP用户无需输入帐号密码，即可使用本机手机号码自动登录的能力。

univerify是替代短信验证登录的下一代登录验证方式，能消除现有短信验证模式等待时间长、操作繁琐和容易泄露的痛点。

注意：一键登录必须是手机使用流量的前提下才能获取到手机号码，用Wi-Fi联网时无法获取到手机号码，同时如果是双卡手机，获取到的手机号码是默认移动数据的那个手机卡的号码。

自HBuilderX 3.4.0起，一键登录相关功能移至扩展库uni-cloud-verify内。在一段时间内无论开发者是否使用扩展库云函数都可以正常使用uniCloud.getPhoneNumber。HBuilderX 3.4.0及之后的版本上传云函数时如果没有指定使用uni-cloud-verify扩展库的云函数将无法调用uniCloud.getPhoneNumber接口。

在云函数的package.json内添加uni-cloud-verify的引用即可为云函数启用此扩展，无需做其他调整，完整的package.json示例如下：

示例源码如下，请查看 pre > code 标签中的内容

客户端如何使用一键登录请参考此文档：univerify 使用指南

自HBuilderX 3.4.0起云函数需启用uni-cloud-verify之后才可以调用getPhoneNumber接口，详细说明见：云函数使用一键登录扩展库

示例源码如下，请查看 pre > code 标签中的内容

使用上面结果中的openid和access_token即可在云函数内调用接口获取手机号

示例源码如下，请查看 pre > code 标签中的内容

如果开发uni-app项目可以使用callFunction的方式调用云函数

示例源码如下，请查看 pre > code 标签中的内容

5+项目不可使用callFunction请求云函数，这时候可以使用云函数URL化让5+项目通过http请求的方式访问云函数

示例源码如下，请查看 pre > code 标签中的内容

写法类似上面5+项目的云函数url化的方式，但是不同的是需要云函数返回手机号给自己服务器，这样就需要确保数据安全。

下面以一个简单的例子演示如何使用签名验证请求是否合法

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

实际使用中需要依赖uniCloud云服务，这方面费用如下：在使用阿里云正式版后，每次一键登陆请求大约需要消耗uniCloud费用0.0000139元，几乎可以忽略不计。也可以粗略认为每次使用一键登陆的成本为0.0200139元/次。费用计算规则如下：

一键登录业务涉及费用的部分主要是云函数/云对象的使用量、调用次数、和出网流量(如：使用自定义的云函数/云对象来获取手机号)。 接下来，我们对不同资源，分别进行费用评估。

我们按照uniCloud官网列出的按量计费 规则，可以简单得出如下公式：

云函数/云对象费用 = 资源使用量 * 0.000110592 + 调用次数 * 0.0133 / 10000 + 出网流量 * 0.8

按照如上公式，其一键登录业务云函数每天的费用为：

示例源码如下，请查看 pre > code 标签中的内容

结论：如果你的一键登录业务平均每天获取手机号次数为10000次，使用阿里云正式版云服务空间后，对应云函数每天大概消耗0.139元，对比之前的一键登录费用，平均每次调用多花0.0000139元，几乎可忽略不计。

很明显一键登陆是比短信验证码更便宜的用户身份验证方式。

**Examples:**

Example 1 (js):
```js
{
	"name": "univerify",
	"extensions": {
		"uni-cloud-verify": {} // 启用一键登录扩展，值为空对象即可
	}
}
```

Example 2 (js):
```js
{
	"name": "univerify",
	"extensions": {
		"uni-cloud-verify": {} // 启用一键登录扩展，值为空对象即可
	}
}
```

Example 3 (js):
```js
{
    "target": {
        "id": "univerify",
        "description": "一键登录",
        "authResult": {
            "openid": "xxx",
            "access_token": "xxx"
        }
    }
}
```

Example 4 (js):
```js
{
    "target": {
        "id": "univerify",
        "description": "一键登录",
        "authResult": {
            "openid": "xxx",
            "access_token": "xxx"
        }
    }
}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-pay/wxpay-virtual.html

**Contents:**
- # 简介
- # Api 列表
  - # 充值代币、道具直购
  - # 查询用户代币余额
  - # 扣减代币（一般用于代币支付）
  - # 代币支付退款（currencyPay接口的逆操作）
  - # 代币赠送

此文档是微信小程序虚拟支付的云端API补充，使用此文档的API需要先安装 uni-pay 插件才能使用，仅 uni-app 项目可用，uni-app-x 项目暂不支持微信支付，也不支持微信小程序虚拟支付

提示：微信虚拟支付有很多API，当前仅支持以下几个常用的API，后面会陆续增加其他API

以下API均只能在云端调用，不可以在前端调用

充值代币 和 道具直购 涉及到前端API，需要搭配 uni-pay 组件使用，详情见 充值代币文档 、道具直购文档

示例源码如下，请查看 pre > code 标签中的内容

此API需要用到用户的 sessionKey，如果用户长时间没有活跃过小程序，则无法请求扣减代币接口，会报用户sessionKey不存在或已过期，请重新登录的错误

微信小程序虚拟支付退款后，如果退款的是代币充值订单，则退款成功后原本用户充值的代币不会自动扣减，需要执行此API才能扣减，而用户长时间没有活跃过小程序，则无法请求扣减代币接口，因此需要注意退款时间，时间相隔太长可能会导致出现无法扣减代币的尴尬情况

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

**Examples:**

Example 1 (js):
```js
// 引入 uni-pay-co 云对象
const uniPayCo = uniCloud.importObject("uni-pay-co");
// 请求微信虚拟支付API
let res = await uniPayCo.requestWxpayVirtualApi({
	method: "queryUserBalance", // 请求方法
	// 请求参数
	data: {
		openid: "", // 用户openid
		userIp: "", // 用户IP
	}
});
console.log('res: ', res);
```

Example 2 (js):
```js
// 引入 uni-pay-co 云对象
const uniPayCo = uniCloud.importObject("uni-pay-co");
// 请求微信虚拟支付API
let res = await uniPayCo.requestWxpayVirtualApi({
	method: "queryUserBalance", // 请求方法
	// 请求参数
	data: {
		openid: "", // 用户openid
		userIp: "", // 用户IP
	}
});
console.log('res: ', res);
```

Example 3 (js):
```js
// 引入 uni-pay-co 云对象
const uniPayCo = uniCloud.importObject("uni-pay-co");
let outTradeNo = "test-" + Date.now(); // 商户订单号
// 请求微信虚拟支付API
let res = await uniPayCo.requestWxpayVirtualApi({
	method: "currencyPay", // 请求方法
	// 请求参数
	data: {
		openid: "", // 用户openid
		userIp: "", // 用户IP
		amount: 1, // 扣减的代币数量
		outTradeNo, // 商户订单号
		payitem: JSON.stringify([{ "productid": "test001", "unit_price": 1, "quantity": 1 }]),
		remark: "备注",
		deviceType: 1, // 平台类型1-安卓 仅支持传1
	}
});
console.log('res: ', res);
```

Example 4 (js):
```js
// 引入 uni-pay-co 云对象
const uniPayCo = uniCloud.importObject("uni-pay-co");
let outTradeNo = "test-" + Date.now(); // 商户订单号
// 请求微信虚拟支付API
let res = await uniPayCo.requestWxpayVirtualApi({
	method: "currencyPay", // 请求方法
	// 请求参数
	data: {
		openid: "", // 用户openid
		userIp: "", // 用户IP
		amount: 1, // 扣减的代币数量
		outTradeNo, // 商户订单号
		payitem: JSON.stringify([{ "productid": "test001", "unit_price": 1, "quantity": 1 }]),
		remark: "备注",
		deviceType: 1, // 平台类型1-安卓 仅支持传1
	}
});
console.log('res: ', res);
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-id/summary

**Contents:**
- # 需求背景
- # uni-id 的价值
- # 功能清单
- # 组成结构
- # 快速上手
- # 云端配置config.json的说明
  - # 密码强度
  - # 登录方式及配置说明
  - # 用户注册时设置默认角色uni-id-pages 1.1.6+
- # token令牌

本文档适用于uni-id 4.0.0及以上版本，需 HBuilderX 3.5.0 及以上版本。旧版本文档请访问：uni-id 3.x.x 文档

99%的应用，都要开发用户注册、登录、发送短信验证码、修改密码、密码加密保存、密码防探测、token管理、页面访问权限、注册用户统计等众多功能，从前端到后端都需要。

为什么不能有一个开源的通用项目，避免大家的重复开发呢？

uni-id为uniCloud开发者提供了开源、易用、安全、丰富、可扩展的用户管理框架。

clientDB、DB Schema、uni-starter 、uni-admin，这些产品都基于uni-id的账户体系。可以说uni-id是uniCloud不可或缺的基础能力。

一个应用，往往需要集成多个功能模块。比如一个电商应用，需要一个基本电商模板，还需要客服聊天模板、统计看板模板。

在插件市场，每类模板插件都能找到，但他们如果不是基于同一套用户体系设计，就很难整合。

所有uniCloud的标准应用，都基于uni-id来做。uni-id-common公共模块自动内置在每个服务空间里的。

有了统一的账户规范，并且围绕这套账户规范，有各种各样插件，那么开发者可以随意整合这些插件，让数据互通。

规范，还可以让上下游充分协同。插件市场会出现各种数据迁移插件，比如把从discuz里把用户迁移到uni-id中的插件，相信围绕这套规范的产业链会非常活跃。

目前插件市场上各种优秀的uniCloud轮子，几乎都是基于uni-id的。

由于三方登录很多，DCloud没有精力全部实现，在uni-id-co中留下了空实现，欢迎开发者自行补充、提交pr或发布扩展插件，共同完善uni-id。。

后续计划：DCloud未来将内置 微信扫码登录和公众号登录、邮箱验证集成、facebook等海外主流社交账户登录、活体检测。

其他方面，各种常见开源项目如discuz、wordPress、ecshop的用户导入插件，不属于uni-id主工程，欢迎开发者单独提交插件到插件市场。

uni-id贯穿了uni-app前端到uniCloud后端的各个环节。

数据库是一个系统的核心，uni-id首先规范化了十几张用户相关的opendb数据表，

主表为uni-id-users表，保存用户的基本信息。扩展字段有很多，如实名认证数据、工作履历数据。由于MongoDB的特性，开发者可以自由扩展字段。

所有uni-id的数据表，不管在HBuilderX中新建 DB Schema 还是在 uniCloud web控制台新建表的界面上，都可以选择模板直接建好。

uni-id-common公共模块包含了账户体系服务端的核心权限、token管理，内置在每个uniCloud服务空间里。

如开发者需要在自己的云函数/云对象里校验前端用户token，则需要引用uni-id-common公共模块。

uniCloud众多功能（如DB Schema的权限、uni-id-co）也都依赖 uni-id-common。

uni-id在云端有很多配置，比如密码加密秘钥、短信和微信登录的appsecret等等。在uni-config-center下的uni-id目录下的config.json里存放着这些配置。

uni-app与uniCloud搭配且使用uni-id，登录后自动下发token、网络传输层自动传输token（uni-app 2.7.13+版本）、token临近过期会自动续期（uni-app 3.4.13 +版本），也就是说开发者无需自己管理token了。

uni-app客户端还有一批uni-id相关的内置API：

基于uni-id-common，DCloud还提供了一组完整的前端页面和后端云对象 ，合称uni-id-pages。

uni-id-pages的功能包括：用户注册（含用户协议、隐私协议）、退出、修改密码、忘记密码等各种功能，同时适配PC宽屏和各种手机平台（App、H5、小程序）。

此外，DCloud的其他产品也为uni-id提供了众多支持：

在HBuilderX 3.5之前，DCloud提供了一个公共模块uni-id （注意不叫uni-id-common）和一个示例性云函数uni-id-cf（集成在uni-starter和uni-admin中）。

老的公共模块uni-id是一个大而全的账户管理公共模块，体积太大，不适合被其他云函数引用。比如某个业务云函数需要校验用户token，引用的uni-id公共模块还包含了忘记密码的代码，很浪费资源。

在云对象发布之前，DCloud基于云函数方式提供了uni-id-cf。但在HBuilderX 3.5 以后，推荐使用基于云对象的uni-id-pages，代码更简单清晰。

从HBuilder 3.5起，uni-id 和uni-id-cf都将被淘汰，不再更新。老的公共模块uni-id被拆开，变成了uni-id-common公共模块和uni-id-co云对象。

uni-id-common很精简，只包括token和权限，适合被所有云函数引用。

uni-id-co则是一个更加比uni-id-cf更完善和规范的用户管理的云对象。

uni-id-common的插件市场地址为：uni-id-common插件 。但一般不需要单独下载这个插件，但更新uni-id-common公共模块时需要从这里下载更新。

一般推荐直接使用uni-starter项目模板来开始开发，或者在新项目里导入uni-id-pages页面模板来使用。

uni-id云端的配置是依赖uni-config-center公用模块的，在工程目录uniCloud/cloudfunctions/common/uni-config-center/uni-id/config.json。（如未安装uni-config-center需安装，如缺少目录需手动创建）

uni-id云端同时依赖了公共模块uni-captcha ，这个功能模块负责生成和校验验证码，进行人机验证。

体验uni-id需保证uniCloud服务空间至少有数据表uni-id-users、opendb-verify-codes（验证码表）

你的应用采用什么方式注册登录？比如用户名密码、手机号+短信验证码、或者微信登录。

很多登录方式涉及三方服务，需要开通短信验证码服务、开通App一键登录、或者向微信等申请登录的appid和appsecret信息。

申请开通相关服务后，需要把配置信息填写在云端配置文件config.json中。

账户如果涉及密码，那么需要配置passwordSecret，账户的密码会根据passwordSecret使用sha1摘要加密算法以不可逆的方式存储在数据库中。

配置tokenSecret是为了防止token被第三方解密，模拟用户身份。

千万不要使用默认的passwordSecret和tokenSecret，会造成系统安全隐患。

云端的config.json还有各种配置，详见下个章节。前端的配置请参考uni-id-pages的文档。

uni-id的云端配置文件在uniCloud/cloudfunctions/common/uni-config-center/uni-id/config.json中。

！！！重要！！！ passwordSecret与tokenSecret十分重要，切记妥善保存（不要直接使用下面示例中的passwordSecret与tokenSecret）。修改passwordSecret会导致老用户使用密码无法登录，修改tokenSecret会导致所有已经下发的token失效。如果重新导入uni-id切勿直接覆盖config.json相关配置

示例源码如下，请查看 pre > code 标签中的内容

新增于uni-id-pages 1.0.8

passwordStrength配置项支持以下四种内置规则

示例源码如下，请查看 pre > code 标签中的内容

uni-id-co 与 uni-id-pages 内的前端页面均支持这四个内置规则

默认情况下，用户注册后不会关联任何角色，如果需要用户在注册后关联角色，可以通过此配置项开启。

配置项userRegisterDefaultRole的值类型为Array，每个元素为角色ID(role_id)， 例如：

示例源码如下，请查看 pre > code 标签中的内容

如需保持活跃客户端的登录状态，请勿将token有效期设置一个很大的值，具体如何实现请参考：保持客户端登录状态

首先解释下token的概念。token是服务器颁发给客户端的一个令牌。

用户在客户端登录时，云端通过登录接口对用户的用户名+密码，或者手机号+验证码进行校验，校验通过后服务器会给客户端下发一个token（就是根据tokenSecret生成的一串加密字符串），并同时给出有效期。

客户端把这个token保存在storage中，然后每次联网请求服务器时，都带上这个token。服务器解密这个token，通过这个token认定客户端的身份。

这样就避免了客户端每次请求服务器，都需要再传输一次用户名和密码。

在传统开发下，客户端和服务器各自需要为了token做很多事情。在uni云端一体下，开发者无需操心，只需要在uni-id云端config.json中配置好token的secret和有效期即可。剩余的工作都被自动处理了。

uni-id云端会在login方法成功后自动返回token，uni-app前端框架会自动识别并保存这个token在storage中（uni_id_token），在前端每次连接uniCloud（不管是clientDB、callfunction、云对象调用），都会自动带上这个token。

云函数和云对象都提供了获取和校验token的方法，在uni-id相关业务中，校验token的代码都已经写好。

包括token快到期时的自动续期，开发者只需在config.json中配置好临近多久自动续期，续期的代码也无需开发者编写，框架已经内置。

注：不同平台的token有效期一般不一样，app有效期较长，web有效期较短。每个平台的有效期都可以单独在config.json里配置。

uni-id基于经典的RBAC模型实现了角色权限系统。

RBAC：Role-Based Access Control，基于角色的访问控制。

其基本思想：对系统操作的各种权限不是直接授予具体的用户，而是在用户集合与权限集合之间建立一个角色集合。每一种角色对应一组相应的权限。一旦用户被分配了适当的角色后，该用户就拥有此角色的所有权限。

这样做的好处是，增强系统管理的扩展性，对于批量用户的权限变更，仅需变更该批用户角色对应权限即可，而无需对该批每个用户变更权限。

这个模型有三个关键名词：用户、角色、权限：

用户、角色、权限都存在数据库了，都可以动态创建和修改。当权限对应的代码实现完成后，用户的新入、退出、角色升迁都无需再修改代码，在uni-admin后台的web界面可以由运维人员可视化的给每个用户调整角色、给每个角色调整权限。

用户信息存储在uni-id-users表中，然后通过role字段保存该用户所拥有的所有角色ID，角色ID即角色表（uni-id-roles表）中的role_id字段，注意不是_id字段。

示例源码如下，请查看 pre > code 标签中的内容

Tips：将用户角色设计为用户表的字段，而没有新建用户角色关联表的原因：避免mongodb在跨表查询时的性能开销

角色信息存储在uni-id-roles表中

示例源码如下，请查看 pre > code 标签中的内容

如下是角色在clientDB中的配置示例：

示例源码如下，请查看 pre > code 标签中的内容

Tips1：uni-id中admin为超级管理员角色，uni-clientDB也基于同样的策略；如果用户角色包含admin，则该用户就拥有所有数据表的全部权限。

Tips2：出厂时可内置常用角色，也可上线后由运营人员动态创建角色。

权限信息在uni-id-permissions表中，表结构定义如下：

其中，permission_id为权限标志，全局唯一，可用于clientDB中的权限配置，建议按照语义化命名，例如：USER_DEL、BRANCH_ADD。权限总数量不得超过500

示例源码如下，请查看 pre > code 标签中的内容

如下是权限在clientDB中的配置示例：

示例源码如下，请查看 pre > code 标签中的内容

Tips1：建议代码交付时内置所有权限，方便clientDB中的权限配置和调整。

uni-id将用户的角色权限缓存在token内。详情参考：缓存角色权限。

示例源码如下，请查看 pre > code 标签中的内容

注意： 在uniCloud admin中，封装了可视化的用户、权限、角色的管理，新增删除修改均支持，无需自己维护。详见

uni-id的所有数据表，都在opendb规范中。

在unicloud web控制台 新建数据表时，可以从uni-id的模板分类里找到下面的表，并一键创建这些表。HBuilderX 3.4.11起新建 DB Schema 也有模板可选择。

opendb中uni-id-users表1.0.0调整为下面的结构，uni-id-co使用此标准。如何处理旧数据请参考：自uni-id升级为uni-id-co+uni-id-common

opendb中uni-id-users表1.0.0调整为下面的结构，uni-id-co使用此标准。如何处理旧数据请参考：自uni-id升级为uni-id-co+uni-id-common

realNameAuth 扩展字段定义 该字段存储实名认证信息，子节点说明如下。

注意：该字段是在前端注册用户时记录的前端环境信息。如果是管理员在云端调用uni-id的addUser添加的用户则无此字段

示例源码如下，请查看 pre > code 标签中的内容

目前 opendb 内提供的 uni-id-users表 包含完整的索引，数据库在索引量多且频繁更新的情况下可能会出现写入缓慢的情况，因此推荐开发者在使用 uni-id-users表 时可以删除没有用到的索引。

例：项目内只使用了微信登录，不使用其他登录方式，可以只保留wx_unionid、wx_openid.mp这些账号相关的索引，删除其他登录方式的索引（比如username、mobile）

表名：opendb-verify-codes

该表的前缀不是uni-id，意味着该表的设计用途是通用的，不管是uni-id的手机号验证码，或者支付等关键业务需要验证码，都使用此表。

每条验证信息，都记录在本表中。uni-id不会自动删除本表的历史数据，数据保留有效期需要开发者自行管理，可以在云函数中设置一个定时运行来清理过期数据。

表名：uni-id-permissions

还有更多uni-id的配套数据表，可以在uniCloud web控制台 新建表时选择相应模板。此处不再详述，仅罗列清单：

对应uni-id-users表的status字段

对应opendb-verify-codes表短信、邮箱验证码相关记录的的scene字段

对应opendb-verify-codes表图形验证码相关记录的scene字段

uniIdRouter 是一个运行在前端的、对前端页面访问权限路由进行控制的方案。

大多数应用，都会指定某些页面需要登录才能访问。以往开发者需要写不少代码。

现在，只需在项目的pages.json内配置登录页路径、需要登录才能访问的页面等信息，uni-app框架的路由跳转，会自动在需要登录且客户端登录状态过期或未登录时跳转到登录页面。

结合以下代码及注释了解如何使用uniIdRouter

示例源码如下，请查看 pre > code 标签中的内容

以上代码，指定了登录页为首页index，然后将list页面和detail目录下的所有页面，设为需要登录才能访问。那么访问list页面和detail目录下的页面时，如果客户端未登录或登录状态过期（也就是uni_id_token失效），那么会自动跳转到index页面来登录。

与此功能对应的有两个uniCloud客户端api，uniCloud.onNeedLogin()和uniCloud.offNeedLogin()，开发者在监听onNeedLogin事件后，框架就不再自动跳转到登录页面，而是由开发者在onNeedLogin事件内自行处理。详情参考：uniCloud.onNeedLogin

自动跳转到登录页面时会携带uniIdRedirectUrl参数，其值为encodeURIComponent(${跳转前的页面（包含路径和参数的完整页面地址）})，如果希望用户登录后跳转回之前的页面，可以使用此参数实现。

以下为登录页面跳转到之前访问页面的简单示例：

pages/login/login.vue

示例源码如下，请查看 pre > code 标签中的内容

云对象抛出uni-id token过期或token无效错误码时，会触发客户端自动跳转配置的登录页面，以下代码为一个简单示例

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

有些系统由多个子应用组成，且没有各自独立服务空间，而是需要共享一个服务空间。此时就涉及一个问题，多个应用注册的账户都在uni-id-user表中，如何有效隔离。

比如一个打车软件，有乘客端、司机端、管理端，都要注册账户。它们也都有自己的DCloud appID（manifest.json里第一个配置）

uni-id-user表中有一个数组型字段dcloud_appid，可以存贮这个用户有权登陆哪个应用。

比如乘客端的appid是__uni_111111，司机端appid是__uni_222222，那么2个appid都存入dcloud_appid，即表示这个用户有权登录这2个应用。

uni-id 3.3.0版本起用户注册时会自动在用户表的记录内标记为注册应用对应的用户，如果没有单独授权登录其他应用的话则只能登录这个应用。即在乘客端应用注册的，默认只能在乘客端应用登录。

如何授权登录其他应用请参考：授权、禁止用户在特定客户端应用登录

需要注意的是客户端APPID信息是由端上传上来的，并非完全可信，尽量在入口处进行校验。例：

示例源码如下，请查看 pre > code 标签中的内容

DCloud Appid是一个很重要的配置，如无必要请勿随意更换。

不同端用户数据通过用户表的dcloud_appid字段隔离，同一个手机号、微信号也可以同时注册管理端和用户端，绑定账号同理。

uni-id的config.json支持配置为数组，每项都是一个完整的配置，对不同的配置使用dcloudAppid字段进行区分（此字段与项目内的manifest.json里面的DCloud AppId一致）， uni-id会自动根据客户端的appid来判断该使用哪套配置。

需要注意的是客户端APPID信息是由端上传上来的，并非完全可信，尽量在入口处进行校验。例：

示例源码如下，请查看 pre > code 标签中的内容

数组每一项都是一个完整的配置文件，全部选项请参考：uni-id 配置

注意：如果允许同一账号在不同端使用相同的账号+密码登录需要将不同端的passwordSecret设置成一样的

示例源码如下，请查看 pre > code 标签中的内容

一般来说token的有效期不会无限长，示例配置内web端token有效期为2小时，微信小程序为3天，app端为30天。你可以回忆一下你所用的软件，只要每天都打开就一直不需要重新登录，这样就牵扯到保持客户端的登录状态的问题。

uni-id使用了判断token剩余有效时间小于一定的阈值（配置文件内的tokenExpiresThreshold）但是大于0时自动下发新token的逻辑来保证活跃客户端一直处于登录状态，返回新token的逻辑由checkToken方法实现。具体该将token有效期和token刷新阈值设置为多少，需要根据多数用户软件使用频率来确定。

举个例子，开发者配置的token有效期（tokenExpiresIn）为1天，token刷新阈值（tokenExpiresThreshold）为8小时。用户在0点0分0秒获取了token，如果用户在16点后（token有效期已小于8小时）调用接口时执行了checkToken方法则会返回新token。

在config.json（uniCloud/cloudfuntions/common/uni-config-center/uni-id/config.json，以下config.json均指此文件）内配置了autoSetInviteCode: true则在用户注册时会自动给设置不重复的6位邀请码

在config.json内配置了forceInviteCode: true则只有使用邀请码才可以注册。

uni-id-co在会产生注册行为的接口均添加了inviteCode参数，用于传递邀请码使注册用户接受邀请

注意：通常情况下设定好passwordSecret之后不需要再进行修改，使用此功能时请务必小心谨慎

在config.json内修改passwordSecret会导致历史用户无法通过密码登录。但是某些情况下有些应用有修改passwordSecret的需求，例如刚开始使用uni-id时没有自定义passwordSecret，后续需要修改，此时可以使用uni-id 2.0.1版本新增的修改passwordSecret功能。（注意：2.0.1版本验证码表名调整为了opendb-verify-codes）

下面以将passwordSecret从passwordSecret-demo修改为qwertyasdfgh为例介绍如何使用

示例源码如下，请查看 pre > code 标签中的内容

如果在上面基础上再修改passwordSecret为1q2w3e4r5t,config.json调整如下

!!!注意只有在数据库内完全没有使用某个版本（password_secret_version字段表示了用户密钥版本）密钥的用户才可以将此密钥从config.json内去除。没有password_secret_version的用户使用的是最旧版本的passwordSecret，如果存在这样的用户对应的passwordSecret也不可去除。

示例源码如下，请查看 pre > code 标签中的内容

uni-id-users表内存储的password字段为使用hmac-sha1生成的hash值，此值不可逆向推出用户真实密码。所以直接修改passwordSecret会导致老用户无法使用密码登录。

上述修改通过密钥版本号区分新旧密钥，用户登录时如果密钥版本小于当前最新版本，会为用户更新数据库内存储的password字段，并记录当前使用的密钥版本。

用户对应的数据库记录内没有密钥版本的话会使用最低版本密钥进行密码校验，校验通过后为用户更新为最新版密钥对应的password并记录版本号。

由于是不可逆加密，理论上passwordSecret泄露不会造成用户的真实密码被泄露，自定义passwordSecret只是进一步加强安全性。

使用uni-id-common时，token内会缓存用户的角色权限。

为什么要在token缓存角色权限？token校验是高频操作，云数据库是按照读写次数来收取费用的，并且读写数据库会拖慢接口响应速度。

比较经济的做法就是在token里缓存角色权限。更好的方案是在redis里缓存角色权限，只是redis需要付费开通。

uni-id-common支持在token内缓存用户的角色权限。但是某些情况下开发者可能还希望缓存一些别的东西，以便在客户端能方便的访问（注意：不可缓存机密信息到token内）。

在uni-config-center模块内的uni-id插件内创建custom-token.js内容如下：

示例源码如下，请查看 pre > code 标签中的内容

uni-id会自动加载custom-token.js进行处理，在所有生成token的操作（包括：登录、注册、token过期自动刷新、开发者自行调用createToken）执行时自动获取新token信息，并生成token。

在cloudfunctions/common/uni-config-center/uni-id/lang/目录下创建index.js，内容示例如下：

示例源码如下，请查看 pre > code 标签中的内容

uni-id会自动进行语言匹配，无需额外配置

uni-id-co在微信、QQ登录或注册时会自动保存用户的sessionKey、accessToken信息。

在uni-id-pages 1.0.8之前，uni-id-co直接将这些信息保存在了用户表（uni-id-users）的third_party字段下，仅按照平台区分没有按照不同应用区分。具体结构如下

示例源码如下，请查看 pre > code 标签中的内容

此结构无法满足多应用同一平台关联同一服务空间且允许用户跨应用登录的场景。因此在uni-id-pages 1.0.8及更高版本对此做出了调整，改为使用uni-open-bridge-common存储用户在三方平台的凭据信息。同时为了兼容旧版本上述third_party字段仍存有这些信息。

目前被uni-id-co保存的三方凭据有以下几种：

开发者如需获取某用户对应的openid，可以在用户使用相应的登录操作之后自行读取用户记录获取。代码示例如下：

示例源码如下，请查看 pre > code 标签中的内容

新增于 uni-id-pages 1.0.8

uni-id-co是一个完整的云对象，里面注册登录等流程都已完全实现，开发者不方便进行修改。例如要实现注册时为某端用户统一添加一个角色的功能，只能去修改uni-id-co的代码。因此uni-id-co提供了通过钩子干涉内置逻辑的功能

uni-id钩子函数需要在uni-config-center内配置。在uni-config-center/uni-id下创建hooks目录并在其内创建index.js内容如下

示例源码如下，请查看 pre > code 标签中的内容

beforeRegister在注册用户记录入库前触发。钩子会接收到如下参数，需要返回处理后的用户记录用以入库存储

以为__UNI_123123这个应用注册的用户添加"teacher"角色为例，beforeRegister钩子示例如下

示例源码如下，请查看 pre > code 标签中的内容

uni-id 默认使用了 hmac-sha1 加密算法对密码进行加密，自 uni-id-pages@1.0.28 版本起新增了 hmac-sha256 加密算法，开发者可以自己需求选择不同的算法，推荐使用 hmac-sha256算法。

在 uni-config-center/uni-id/config.json 中配置， uni-id/config.json说明

示例源码如下，请查看 pre > code 标签中的内容

适用于 uni-id-pages@1.0.28 以下版本， 首先确认 uni-config-center/uni-id/config.json 中 passwordSecret 字段类型

passwordSecret 字段可能是string或者array类型，示例如下：

示例源码如下，请查看 pre > code 标签中的内容

如果 passwordSecret 是字符串类型，修改为数组类型后，在 passwordSecret 中添加 hmac-256 算法，同时 version 加 1

示例源码如下，请查看 pre > code 标签中的内容

如果内置的加密算法无法满足业务需求，可以自定义加密规则。

首先在 uni-config-center/uni-id/config.json 中增加自定义密码类型 custom

示例源码如下，请查看 pre > code 标签中的内容

在 uni-config-center/uni-id/custom-password.js文件（没有请手动创建）中创建加密与验证方法即可。

示例源码如下，请查看 pre > code 标签中的内容

如果你想将自己系统内的用户导入至 uni-id，请按照以下步骤操作

uni-id 默认使用了 hmac-256 密码加密算法，可能与你的加密算法不同，所以在迁移前需要自定义你的密码加密函数。 当用户第一次在 uni-id 中进行登录时，会先使用自定义验证密码(verifyPassword)函数进行验证，这样用户用之前的密码依旧能够登录，不需要用户重置密码。 在用户第一次登录成功后用户密码的加密算法规则将升级为配置文件中最新的算法规则。

首先在uni-config-center/uni-id/config.json文件中创建自定义类型的paswordSecret，如下：

示例源码如下，请查看 pre > code 标签中的内容

在 uni-config-center/uni-id/custom-password.js 文件（不存在请手动创建）中创建 verifyPassword 函数验证之前用户密码。

示例源码如下，请查看 pre > code 标签中的内容

如果配置文件中passwordSecret最新版本的 type 是 custom，那么所有用户的加密及校验都会使用自定义算法规则。

如果仅是为了迁移使用，请另外在 passwordSecret 中添加 hmac-sha256 类型算法，用于其他用户的加密与校验。

这样只有之前的用户才会使用 custom 自定义规则，其他用户或者迁移后的新注册的用户会使用 hmac-sha256 算法规则。

示例源码如下，请查看 pre > code 标签中的内容

导出文件大小最大不超过 50MB，超过 50MB 请导出多个json文件

如果存在表A关联表B的字段的场景需要保证关联字段在A、B内是一致的（特别需要注意的是各种与_id关联的字段）

请将用户数据导出为json格式文件，注意json文件不是标准的json文件，请按照以下格式每行是一个json格式的用户记录导出：

示例源码如下，请查看 pre > code 标签中的内容

在 uni-id 中 userId 是系统自动创建的 _id，如果想保留之前用户的userId，可以将用户的 userId 映射为 _id，如果不保留 userId 建议删除 userId 字段，在数据导入中会创建 _id。

注意password_secret_version字段，字段值需要修改为自定义密码类型的 version

导入到 uni-id 之前，需要处理用户数据与 uni-id 字段的映射关系，见下方 uni-id 字段及说明：

在 uniCloud 控制台 ，找到 uni-id 所在的服务空间，在云数据库中选中 uni-id-users 表，点击导入按钮，上传用户数据json文件即可。

实人认证相关功能建议或问题，可以加入uni-im交流群进行讨论，点此加入

基于uni实人认证服务实现，可以实现用户刷脸核验真实身份，完成实名认证。

uni-id-pages / uni-id-pages-x 中内置了实名认证页面

如没有实名认证需求，可以将实名认证相关页面注释：

实名认证相关配置项如下，配置文件路径uniCloud/cloudfunctions/common/uni-config-center/uni-id/config.json，详细的uni-id配置文件参考

用户的姓名、身份证号、实人认证照片属于用户隐私信息，为了防止隐私信息泄露，在数据存储上使用了对称加密aes-256-cbc算法对数据进行加密。 在前端页面需要使用时，例如”获取用户实名信息“接口，只会返回脱敏后的数据，减少暴露风险，提高安全性。

由于加密密钥sensitiveInfoEncryptSecret来源于config.json配置文件，强烈建议更换为自定义的字符串，不要使用默认的密钥。 密钥长度需要是32位的字符串。

实人认证照片将会上传至云存储中，阿里云与腾讯云存储路径如下：

**Examples:**

Example 1 (json):
```json
// 如果拷贝此内容切记去除注释
{
  "passwordSecret": [
    {
      "type": "hmac-sha256",
      "version": 1
    }
  ], // 数据库中password字段是加密存储的，这里的passwordSecret即为加密密码所用的加密算法，详见[密码安全]
  "passwordStrength": "medium", // 密码强度，新增于 uni-id-pages 1.0.8版本，见下方说明
  "tokenSecret": "", // 生成token所用的密钥，注意修改为自己的，使用一个较长的字符串即可
  "requestAuthSecret": "", // URL化请求鉴权签名密钥
  "tokenExpiresIn": 7200, // 全平台token过期时间，未指定过期时间的平台会使用此值
  "tokenExpiresThreshold": 3600, // 新增于uni-id 1.1.7版本，checkToken时如果token有效期小于此值且在有效期内则自动获取新token，请注意将新token返回给前端保存（云对象会自动保存符合uniCloud响应体规范的响应内的新token），如果不配置此参数则不开启自动获取新token功能
  "maxTokenLength": 10, // 数据库用户记录token数组的最大长度，默认为10。新增于uni-id-common 1.0.16
  "passwordErrorLimit": 6, // 密码错误最大重试次数
  "passwordErrorRetryTime": 3600, // 密码错误重试次数超限之后的冻结时间
  "autoSetInviteCode": false, // 是否在用户注册时自动设置邀请码，默认不自动设置
  "forceInviteCode": false, // 是否强制用户注册时必填邀请码，默认为false
  "idCardCertifyLimit": 1, // 实名认证相关; 限制每个身份证可以绑定几个账号
  "realNameCertifyLimit": 5, // 实名认证相关; 限制用户每日认证次数，防止接口被刷
  "sensitiveInfoEncryptSecret": "", // 敏感信息加密密钥(长度为32位的字符串)，如使用实名认证功能需配置此密钥
  "frvNeedAlivePhoto": false, // 实名认证相关；是否获取认证照片
  "userRegisterDefaultRole": [], // 用户注册时的默认角色
  "app": { // 如果你使用旧版本uni-id公共模块而不是uni-id-common这里可能配置的是app-plus，务必注意调整为app
    "tokenExpiresIn": 2592000,
    "tokenExpiresThreshold": 864000,
    "oauth": {
      // App微信登录所用到的appid、appsecret需要在微信开放平台获取，注意：不是公众平台而是开放平台
      "weixin": {
        "appid": "",
        "appsecret": ""
      },
      // App QQ登录所用到的appid、appsecret需要在腾讯开放平台获取，注意：不是公众平台而是开放平台
      "qq": {
        "appid": "",
        "appsecret": ""
      },
      "apple": { // 使用苹果登录时需要
        "bundleId": ""
      },
      "huawei": { // 鸿蒙应用使用华为登录
        "clientId": "",
        "clientSecret": ""
      }
    }
  },
  "web": { // 如果你使用旧版本uni-id公共模块而不是uni-id-common这里可能配置的是h5，务必注意调整为web
    "tokenExpiresIn": 7200,
    "tokenExpiresThreshold": 3600,
    "oauth": {
      "weixin-h5": { // 微信公众号登录配置
        "appid": "",
        "appsecret": ""
      },
      "weixin-web": { // 微信PC页面扫码登录配置
        "appid": "",
        "appsecret": ""
      }
    }
  },
  "mp-weixin": {
    "tokenExpiresIn": 259200,
    "tokenExpiresThreshold": 86400,
    "oauth": {
      // 微信小程序登录所用的appid、appsecret需要在对应的小程序管理控制台获取
      "weixin": {
        "appid": "",
        "appsecret": ""
      }
    }
  },
  "mp-qq": {
    "tokenExpiresIn": 259200,
    "tokenExpiresThreshold": 86400,
    "oauth": {
      // QQ小程序登录所用的appid、appsecret需要在对应的小程序管理控制台获取
      "qq": {
        "appid": "",
        "appsecret": ""
      }
    }
  },
  "mp-alipay": {
    "tokenExpiresIn": 259200,
    "tokenExpiresThreshold": 86400,
    "oauth": {
      // 支付宝小程序登录用到的appid、privateKey请参考支付宝小程序的文档进行设置或者获取，https://opendocs.alipay.com/open/291/105971#LDsXr
      "alipay": {
        "appid": "",
        "privateKey": "", // 私钥
        "keyType": "PKCS8" // 私钥类型，如果私钥类型不是PKCS8，需要填写此字段，否则会出现“error:0D0680A8:asn1 encoding routines:ASN1_CHECK_TLEN:wrong tag”错误
      }
    }
  },
  "mp-harmony": {
      "oauth": {
        "huawei": { // 鸿蒙元服务使用华为登录
          "clientId": "",
          "clientSecret": ""
        }
      }
  },
  "service": {
    "sms": {
      "name": "", // 应用名称，对应短信模版的name
      "codeExpiresIn": 180, // 验证码过期时间，单位为秒，注意一定要是60的整数倍
      "scene": {
        "bind-mobile-by-sms": { // 对绑定手机号场景的配置，短信验证码场景值参考：https://uniapp.dcloud.net.cn/uniCloud/uni-id/summary.html#sms-scene
          "templateId": "", // 绑定手机号使用的短信验证码模板
          "codeExpiresIn": 240 // 绑定手机号验证码过期时间
        }
      }
    },
    "univerify": {
      "appid": "" // uni-id-co 1.1.17及以上版本无需填写，当前应用的appid，使用云函数URL化，此项必须配置
    }
  }
}
```

Example 2 (json):
```json
// 如果拷贝此内容切记去除注释
{
  "passwordSecret": [
    {
      "type": "hmac-sha256",
      "version": 1
    }
  ], // 数据库中password字段是加密存储的，这里的passwordSecret即为加密密码所用的加密算法，详见[密码安全]
  "passwordStrength": "medium", // 密码强度，新增于 uni-id-pages 1.0.8版本，见下方说明
  "tokenSecret": "", // 生成token所用的密钥，注意修改为自己的，使用一个较长的字符串即可
  "requestAuthSecret": "", // URL化请求鉴权签名密钥
  "tokenExpiresIn": 7200, // 全平台token过期时间，未指定过期时间的平台会使用此值
  "tokenExpiresThreshold": 3600, // 新增于uni-id 1.1.7版本，checkToken时如果token有效期小于此值且在有效期内则自动获取新token，请注意将新token返回给前端保存（云对象会自动保存符合uniCloud响应体规范的响应内的新token），如果不配置此参数则不开启自动获取新token功能
  "maxTokenLength": 10, // 数据库用户记录token数组的最大长度，默认为10。新增于uni-id-common 1.0.16
  "passwordErrorLimit": 6, // 密码错误最大重试次数
  "passwordErrorRetryTime": 3600, // 密码错误重试次数超限之后的冻结时间
  "autoSetInviteCode": false, // 是否在用户注册时自动设置邀请码，默认不自动设置
  "forceInviteCode": false, // 是否强制用户注册时必填邀请码，默认为false
  "idCardCertifyLimit": 1, // 实名认证相关; 限制每个身份证可以绑定几个账号
  "realNameCertifyLimit": 5, // 实名认证相关; 限制用户每日认证次数，防止接口被刷
  "sensitiveInfoEncryptSecret": "", // 敏感信息加密密钥(长度为32位的字符串)，如使用实名认证功能需配置此密钥
  "frvNeedAlivePhoto": false, // 实名认证相关；是否获取认证照片
  "userRegisterDefaultRole": [], // 用户注册时的默认角色
  "app": { // 如果你使用旧版本uni-id公共模块而不是uni-id-common这里可能配置的是app-plus，务必注意调整为app
    "tokenExpiresIn": 2592000,
    "tokenExpiresThreshold": 864000,
    "oauth": {
      // App微信登录所用到的appid、appsecret需要在微信开放平台获取，注意：不是公众平台而是开放平台
      "weixin": {
        "appid": "",
        "appsecret": ""
      },
      // App QQ登录所用到的appid、appsecret需要在腾讯开放平台获取，注意：不是公众平台而是开放平台
      "qq": {
        "appid": "",
        "appsecret": ""
      },
      "apple": { // 使用苹果登录时需要
        "bundleId": ""
      },
      "huawei": { // 鸿蒙应用使用华为登录
        "clientId": "",
        "clientSecret": ""
      }
    }
  },
  "web": { // 如果你使用旧版本uni-id公共模块而不是uni-id-common这里可能配置的是h5，务必注意调整为web
    "tokenExpiresIn": 7200,
    "tokenExpiresThreshold": 3600,
    "oauth": {
      "weixin-h5": { // 微信公众号登录配置
        "appid": "",
        "appsecret": ""
      },
      "weixin-web": { // 微信PC页面扫码登录配置
        "appid": "",
        "appsecret": ""
      }
    }
  },
  "mp-weixin": {
    "tokenExpiresIn": 259200,
    "tokenExpiresThreshold": 86400,
    "oauth": {
      // 微信小程序登录所用的appid、appsecret需要在对应的小程序管理控制台获取
      "weixin": {
        "appid": "",
        "appsecret": ""
      }
    }
  },
  "mp-qq": {
    "tokenExpiresIn": 259200,
    "tokenExpiresThreshold": 86400,
    "oauth": {
      // QQ小程序登录所用的appid、appsecret需要在对应的小程序管理控制台获取
      "qq": {
        "appid": "",
        "appsecret": ""
      }
    }
  },
  "mp-alipay": {
    "tokenExpiresIn": 259200,
    "tokenExpiresThreshold": 86400,
    "oauth": {
      // 支付宝小程序登录用到的appid、privateKey请参考支付宝小程序的文档进行设置或者获取，https://opendocs.alipay.com/open/291/105971#LDsXr
      "alipay": {
        "appid": "",
        "privateKey": "", // 私钥
        "keyType": "PKCS8" // 私钥类型，如果私钥类型不是PKCS8，需要填写此字段，否则会出现“error:0D0680A8:asn1 encoding routines:ASN1_CHECK_TLEN:wrong tag”错误
      }
    }
  },
  "mp-harmony": {
      "oauth": {
        "huawei": { // 鸿蒙元服务使用华为登录
          "clientId": "",
          "clientSecret": ""
        }
      }
  },
  "service": {
    "sms": {
      "name": "", // 应用名称，对应短信模版的name
      "codeExpiresIn": 180, // 验证码过期时间，单位为秒，注意一定要是60的整数倍
      "scene": {
        "bind-mobile-by-sms": { // 对绑定手机号场景的配置，短信验证码场景值参考：https://uniapp.dcloud.net.cn/uniCloud/uni-id/summary.html#sms-scene
          "templateId": "", // 绑定手机号使用的短信验证码模板
          "codeExpiresIn": 240 // 绑定手机号验证码过期时间
        }
      }
    },
    "univerify": {
      "appid": "" // uni-id-co 1.1.17及以上版本无需填写，当前应用的appid，使用云函数URL化，此项必须配置
    }
  }
}
```

Example 3 (js):
```js
{
  // 密码必须包含大小写字母、数字和特殊符号
  super: /^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z])(?=.*[~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/])[0-9a-zA-Z~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/]{8,16}$/,
  // 密码必须包含字母、数字和特殊符号
  strong: /^(?=.*[0-9])(?=.*[a-zA-Z])(?=.*[~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/])[0-9a-zA-Z~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/]{8,16}$/,
  // 密码必须为字母、数字和特殊符号任意两种的组合
  medium: /^(?![0-9]+$)(?![a-zA-Z]+$)(?![~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/]+$)[0-9a-zA-Z~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/]{8,16}$/,
  // 密码必须包含字母和数字
  weak: /^(?=.*[0-9])(?=.*[a-zA-Z])[0-9a-zA-Z~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/]{6,16}$/
}
```

Example 4 (js):
```js
{
  // 密码必须包含大小写字母、数字和特殊符号
  super: /^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z])(?=.*[~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/])[0-9a-zA-Z~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/]{8,16}$/,
  // 密码必须包含字母、数字和特殊符号
  strong: /^(?=.*[0-9])(?=.*[a-zA-Z])(?=.*[~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/])[0-9a-zA-Z~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/]{8,16}$/,
  // 密码必须为字母、数字和特殊符号任意两种的组合
  medium: /^(?![0-9]+$)(?![a-zA-Z]+$)(?![~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/]+$)[0-9a-zA-Z~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/]{8,16}$/,
  // 密码必须包含字母和数字
  weak: /^(?=.*[0-9])(?=.*[a-zA-Z])[0-9a-zA-Z~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/]{6,16}$/
}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-cloud-push/api.html

**Contents:**
- # 客户端API 详情参考
- # 服务端API
  - # 推送消息
    - # 推送目标选择
    - # 接口形式
    - # 入参说明
      - # getui_big_data_tag 说明
      - # platform 说明
      - # settings 说明
      - # strategy 厂商下发策略选择

需要HBuilderX 3.5.1 及其以上版本支持

为了更好的服务欢迎： 加入uni-push2.0 交流群

uni-push有服务器API和客户端API。

以下为uni-cloud-push扩展库的api文档；关于uni-cloud-push扩展库的详细介绍，以及如何在需要操作uni-push的云函数里，手动配置uni-cloud-push扩展库详情参考

发送push可以基于如下维度选择目标设备：

注意：user_id、user_tag、device_id、push_clientid、getui_custom_tag、getui_big_data_tag、getui_alias不可多选。全为空表示向所有启动过应用的设备推送。

如果用户处于未登录状态，你可以基于device_id向用户推送消息，但是推送服务器底层只识别push_clientid，需要通过查数据库获得push_clientid。而device_id与push_clientid的映射关系不由uni-push提供，而是由uni统计 模块内置的功能实现。如果你不使用uni统计，则需要在应用启动时调用getPushClientId 获取push_clientid，获取成功后（应用未在manifest中启用uni-push2.0则会获取失败）调用服务端云对象的某个方法（参数：push_clientid）执行向opendb-device表写入或更新（存在时）：设备信息 和push_clientid。

同理基于user_id向用户推送消息，需要user_id与push_clientid的映射关系，可以直接使用uni-id-pages 插件内置的功能实现。如果你不使用uni-id-pages需要在App.vue调用uniCloud.onRefreshToken 监听token发生变化（即：用户登录和token续期时），调用服务端云对象的某个方法（参数：push_clientid）操作uni-id-device表，记录device_id 与 user_id（防客户端伪造，需校验token）的映射关系；完整字段包含user_id、device_id、token_expired、push_clientid、appid。同时再向opendb-device表写入或更新（存在时）：设备信息 和push_clientid。

注意： 客户端上报的信息在理论上存在被篡改可能，基于device_id向用户推送消息有被窃听的风险（营销类消息不用太关心这个）。 例如：张三使用李四的device_id+张三的push_clientid。上报数据；服务器会认为李四的push_clientid更新了，从而将李四的device_id与push_clientid的映射关系，指向张三的push_clientid;张三从而窃听到，其他人发给李四的消息。 而基于user_id或者user_tag推送消息，是基于uni-id-device表，在新增/更新操作时：会校验当前用户的user_id，不会被其他用户篡改，即没有被他人窃听消息的风险。

可以向设定的（单个、群组、全体）设备，即时或定时推送消息。支持设置：通知栏消息内容、控制响铃，震动，浮动，闪灯；手机桌面应用右上角的角标等。

示例源码如下，请查看 pre > code 标签中的内容

HBuilderX 4.31 内置的uni-push-cloud扩展库存在options参数丢失的问题，不能连接本地云函数调试，只能连接云端云函数才能正常使用；下个版本会修复此问题。

注意此功能需要单独申请开通，若有需要，请点击右侧“技术咨询”了解详情

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

对正处于推送状态，或者未接收的消息停止下发（只支持批量推和群推任务）

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

该接口支持在推送完定时任务之后，查看定时任务状态，定时任务是否发送成功。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

用来删除还未下发的任务，删除后定时任务不再触发(距离下发还有一分钟的任务，将无法删除，后续可以调用停止任务接口。)

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

调用此接口可以查询某任务下某cid的具体实时推送路径情况

使用该接口需要申请权限，若有需要，请点击右侧“技术咨询”了解详情

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

开发者可对设备设定别名与标签，推送时可直接根据别名、标签进行推送，方便对设备的管理。 别名是开发者根据自身需求为每个设备设定的标识，建议对不同设备设定不同别名，保证可通过别名来唯一确认某特定设备。

例子：可将用户的邮箱、昵称、手机号等设为别名，即可通过邮箱、昵称、手机号指定目标设备下发推送。

一个cid只能绑定一个别名，若已绑定过别名的cid再次绑定新别名，则前一个别名会自动解绑，并绑定新别名。

一个cid只能绑定一个别名，若已绑定过别名的cid再次绑定新别名，则前一个别名会自动解绑，并绑定新别名。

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

开发者可对设备设定别名与标签，推送时可直接根据别名、标签进行推送，方便对设备的管理。 标签是设备的一种属性，每个设备（通过CID来标识 ）可以打上100个标签。 例子：“喜爱足球”，“喜爱动漫”

一个设备绑定一批标签，此操作为覆盖操作，会删除历史绑定的标签；

此接口对单个cid有频控限制，每天只能修改一次，最多设置100个标签；单个标签长度最大为32字符，标签总长度最大为512个字符，申请修改请点击右侧“技术咨询”了解详情 。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

此接口有频次控制(每分钟最多100次，每天最多10000次)，申请修改请点击右侧“技术咨询”了解详情

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

此接口有频次控制(每分钟最多100次，每天最多10000次)，申请修改请点击右侧“技术咨询”了解详情

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

此接口有频次控制(每分钟最多100次，每天最多10000次)，申请修改请点击右侧“技术咨询”了解详情

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

黑名单设备无法收到推送消息。当使用群发全推时，有时需要调节某些设备不发，此时需要按push_clientid进行黑名单控制。

将单个或多个设备加入黑名单，对于黑名单设备在推送过程中会被过滤掉。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

将单个push_clientid或多个push_clientid设备移出黑名单，对于黑名单设备在推送过程中会被过滤掉的，不会给黑名单设备推送消息

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

注意：该状态为：offline离线时，消息可通过：同设备下其他集成个推SDK的在线应用通道完成推送（iOS不支持，Android受限于手机rom的节点设置策略）

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

查询与你的应用同设备（手机）下的所有集成了个推SDK的应用在线状态

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

通过cid通知个推服务器当前iOS设备的角标情况。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

查询推送数据，可查询消息可下发数、下发数，接收数、展示数、点击数等结果。支持单个taskId查询和多个taskId查询。

此接口调用，仅可以查询toList或toApp的推送结果数据；不能查询toSingle的推送结果数据。

示例源码如下，请查看 pre > code 标签中的内容

content-type:application/json;charset=utf-8

示例源码如下，请查看 pre > code 标签中的内容

根据任务组名查询推送结果，返回结果包括消息可下发数、下发数，接收数、展示数、点击数。

此接口调用，仅可以查询toList或toApp的推送结果数据；不能查询toSingle的推送结果数据。

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

获取推送实时结果，可查询消息下发数，接收数、展示数、点击数和消息折损详情等结果。支持单个taskId查询和多个taskId查询。

注意：该接口需要开通权限，如需开通，请联系对应的商务同学开通

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

折损详情分类如下，2-14是折损大类说明，大类说明下面的7001-8999是细分的折损原因，total代表各细分原因总和

调用此接口可以获取某个应用单日的推送数据(推送数据包括：下发数，接收数、展示数、点击数)(目前只支持查询非当天的数据)

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

为了接口返回统一，所以用special和general返回表示特殊消息和普通消息

调用此接口可以获取某个应用单日的设备数据(设备数据包括：新增设备数，累计注册设备总数，在线峰值，日联网设备数)(目前只支持查询非当天的数据)

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

查询当前时间一天内的在线设备数(10分钟一个点，1个小时六个点)

示例源码如下，请查看 pre > code 标签中的内容

content-type:application/json;charset=utf-8

示例源码如下，请查看 pre > code 标签中的内容

以下参数格式为每个接口返回的数据的通用格式。

uni-cloud-push 扩展库的errCode码以uni-cloud-push-error-开头，如：uni-cloud-push-error-10005，以下省略为10005

**Examples:**

Example 1 (js):
```js
await uniPush.sendMessage(OBJECT)
```

Example 2 (js):
```js
await uniPush.sendMessage(OBJECT)
```

Example 3 (js):
```js
{
    "errMsg":"success",
    "errCode":0,
    "data":{
        "$taskid":{
            "$alias1":{
                "$cid1":"$status",
                "$cid2":"$status"
            },
            "$alias2":{
                "$cid3":"$status",
                "$cid4":"$status"
            }
        }
    }
}
```

Example 4 (js):
```js
{
    "errMsg":"success",
    "errCode":0,
    "data":{
        "$taskid":{
            "$alias1":{
                "$cid1":"$status",
                "$cid2":"$status"
            },
            "$alias2":{
                "$cid3":"$status",
                "$cid4":"$status"
            }
        }
    }
}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-id/summary.html

**Contents:**
- # 需求背景
- # uni-id 的价值
- # 功能清单
- # 组成结构
- # 快速上手
- # 云端配置config.json的说明
  - # 密码强度
  - # 登录方式及配置说明
  - # 用户注册时设置默认角色uni-id-pages 1.1.6+
- # token令牌

本文档适用于uni-id 4.0.0及以上版本，需 HBuilderX 3.5.0 及以上版本。旧版本文档请访问：uni-id 3.x.x 文档

99%的应用，都要开发用户注册、登录、发送短信验证码、修改密码、密码加密保存、密码防探测、token管理、页面访问权限、注册用户统计等众多功能，从前端到后端都需要。

为什么不能有一个开源的通用项目，避免大家的重复开发呢？

uni-id为uniCloud开发者提供了开源、易用、安全、丰富、可扩展的用户管理框架。

clientDB、DB Schema、uni-starter 、uni-admin，这些产品都基于uni-id的账户体系。可以说uni-id是uniCloud不可或缺的基础能力。

一个应用，往往需要集成多个功能模块。比如一个电商应用，需要一个基本电商模板，还需要客服聊天模板、统计看板模板。

在插件市场，每类模板插件都能找到，但他们如果不是基于同一套用户体系设计，就很难整合。

所有uniCloud的标准应用，都基于uni-id来做。uni-id-common公共模块自动内置在每个服务空间里的。

有了统一的账户规范，并且围绕这套账户规范，有各种各样插件，那么开发者可以随意整合这些插件，让数据互通。

规范，还可以让上下游充分协同。插件市场会出现各种数据迁移插件，比如把从discuz里把用户迁移到uni-id中的插件，相信围绕这套规范的产业链会非常活跃。

目前插件市场上各种优秀的uniCloud轮子，几乎都是基于uni-id的。

由于三方登录很多，DCloud没有精力全部实现，在uni-id-co中留下了空实现，欢迎开发者自行补充、提交pr或发布扩展插件，共同完善uni-id。。

后续计划：DCloud未来将内置 微信扫码登录和公众号登录、邮箱验证集成、facebook等海外主流社交账户登录、活体检测。

其他方面，各种常见开源项目如discuz、wordPress、ecshop的用户导入插件，不属于uni-id主工程，欢迎开发者单独提交插件到插件市场。

uni-id贯穿了uni-app前端到uniCloud后端的各个环节。

数据库是一个系统的核心，uni-id首先规范化了十几张用户相关的opendb数据表，

主表为uni-id-users表，保存用户的基本信息。扩展字段有很多，如实名认证数据、工作履历数据。由于MongoDB的特性，开发者可以自由扩展字段。

所有uni-id的数据表，不管在HBuilderX中新建 DB Schema 还是在 uniCloud web控制台新建表的界面上，都可以选择模板直接建好。

uni-id-common公共模块包含了账户体系服务端的核心权限、token管理，内置在每个uniCloud服务空间里。

如开发者需要在自己的云函数/云对象里校验前端用户token，则需要引用uni-id-common公共模块。

uniCloud众多功能（如DB Schema的权限、uni-id-co）也都依赖 uni-id-common。

uni-id在云端有很多配置，比如密码加密秘钥、短信和微信登录的appsecret等等。在uni-config-center下的uni-id目录下的config.json里存放着这些配置。

uni-app与uniCloud搭配且使用uni-id，登录后自动下发token、网络传输层自动传输token（uni-app 2.7.13+版本）、token临近过期会自动续期（uni-app 3.4.13 +版本），也就是说开发者无需自己管理token了。

uni-app客户端还有一批uni-id相关的内置API：

基于uni-id-common，DCloud还提供了一组完整的前端页面和后端云对象 ，合称uni-id-pages。

uni-id-pages的功能包括：用户注册（含用户协议、隐私协议）、退出、修改密码、忘记密码等各种功能，同时适配PC宽屏和各种手机平台（App、H5、小程序）。

此外，DCloud的其他产品也为uni-id提供了众多支持：

在HBuilderX 3.5之前，DCloud提供了一个公共模块uni-id （注意不叫uni-id-common）和一个示例性云函数uni-id-cf（集成在uni-starter和uni-admin中）。

老的公共模块uni-id是一个大而全的账户管理公共模块，体积太大，不适合被其他云函数引用。比如某个业务云函数需要校验用户token，引用的uni-id公共模块还包含了忘记密码的代码，很浪费资源。

在云对象发布之前，DCloud基于云函数方式提供了uni-id-cf。但在HBuilderX 3.5 以后，推荐使用基于云对象的uni-id-pages，代码更简单清晰。

从HBuilder 3.5起，uni-id 和uni-id-cf都将被淘汰，不再更新。老的公共模块uni-id被拆开，变成了uni-id-common公共模块和uni-id-co云对象。

uni-id-common很精简，只包括token和权限，适合被所有云函数引用。

uni-id-co则是一个更加比uni-id-cf更完善和规范的用户管理的云对象。

uni-id-common的插件市场地址为：uni-id-common插件 。但一般不需要单独下载这个插件，但更新uni-id-common公共模块时需要从这里下载更新。

一般推荐直接使用uni-starter项目模板来开始开发，或者在新项目里导入uni-id-pages页面模板来使用。

uni-id云端的配置是依赖uni-config-center公用模块的，在工程目录uniCloud/cloudfunctions/common/uni-config-center/uni-id/config.json。（如未安装uni-config-center需安装，如缺少目录需手动创建）

uni-id云端同时依赖了公共模块uni-captcha ，这个功能模块负责生成和校验验证码，进行人机验证。

体验uni-id需保证uniCloud服务空间至少有数据表uni-id-users、opendb-verify-codes（验证码表）

你的应用采用什么方式注册登录？比如用户名密码、手机号+短信验证码、或者微信登录。

很多登录方式涉及三方服务，需要开通短信验证码服务、开通App一键登录、或者向微信等申请登录的appid和appsecret信息。

申请开通相关服务后，需要把配置信息填写在云端配置文件config.json中。

账户如果涉及密码，那么需要配置passwordSecret，账户的密码会根据passwordSecret使用sha1摘要加密算法以不可逆的方式存储在数据库中。

配置tokenSecret是为了防止token被第三方解密，模拟用户身份。

千万不要使用默认的passwordSecret和tokenSecret，会造成系统安全隐患。

云端的config.json还有各种配置，详见下个章节。前端的配置请参考uni-id-pages的文档。

uni-id的云端配置文件在uniCloud/cloudfunctions/common/uni-config-center/uni-id/config.json中。

！！！重要！！！ passwordSecret与tokenSecret十分重要，切记妥善保存（不要直接使用下面示例中的passwordSecret与tokenSecret）。修改passwordSecret会导致老用户使用密码无法登录，修改tokenSecret会导致所有已经下发的token失效。如果重新导入uni-id切勿直接覆盖config.json相关配置

示例源码如下，请查看 pre > code 标签中的内容

新增于uni-id-pages 1.0.8

passwordStrength配置项支持以下四种内置规则

示例源码如下，请查看 pre > code 标签中的内容

uni-id-co 与 uni-id-pages 内的前端页面均支持这四个内置规则

默认情况下，用户注册后不会关联任何角色，如果需要用户在注册后关联角色，可以通过此配置项开启。

配置项userRegisterDefaultRole的值类型为Array，每个元素为角色ID(role_id)， 例如：

示例源码如下，请查看 pre > code 标签中的内容

如需保持活跃客户端的登录状态，请勿将token有效期设置一个很大的值，具体如何实现请参考：保持客户端登录状态

首先解释下token的概念。token是服务器颁发给客户端的一个令牌。

用户在客户端登录时，云端通过登录接口对用户的用户名+密码，或者手机号+验证码进行校验，校验通过后服务器会给客户端下发一个token（就是根据tokenSecret生成的一串加密字符串），并同时给出有效期。

客户端把这个token保存在storage中，然后每次联网请求服务器时，都带上这个token。服务器解密这个token，通过这个token认定客户端的身份。

这样就避免了客户端每次请求服务器，都需要再传输一次用户名和密码。

在传统开发下，客户端和服务器各自需要为了token做很多事情。在uni云端一体下，开发者无需操心，只需要在uni-id云端config.json中配置好token的secret和有效期即可。剩余的工作都被自动处理了。

uni-id云端会在login方法成功后自动返回token，uni-app前端框架会自动识别并保存这个token在storage中（uni_id_token），在前端每次连接uniCloud（不管是clientDB、callfunction、云对象调用），都会自动带上这个token。

云函数和云对象都提供了获取和校验token的方法，在uni-id相关业务中，校验token的代码都已经写好。

包括token快到期时的自动续期，开发者只需在config.json中配置好临近多久自动续期，续期的代码也无需开发者编写，框架已经内置。

注：不同平台的token有效期一般不一样，app有效期较长，web有效期较短。每个平台的有效期都可以单独在config.json里配置。

uni-id基于经典的RBAC模型实现了角色权限系统。

RBAC：Role-Based Access Control，基于角色的访问控制。

其基本思想：对系统操作的各种权限不是直接授予具体的用户，而是在用户集合与权限集合之间建立一个角色集合。每一种角色对应一组相应的权限。一旦用户被分配了适当的角色后，该用户就拥有此角色的所有权限。

这样做的好处是，增强系统管理的扩展性，对于批量用户的权限变更，仅需变更该批用户角色对应权限即可，而无需对该批每个用户变更权限。

这个模型有三个关键名词：用户、角色、权限：

用户、角色、权限都存在数据库了，都可以动态创建和修改。当权限对应的代码实现完成后，用户的新入、退出、角色升迁都无需再修改代码，在uni-admin后台的web界面可以由运维人员可视化的给每个用户调整角色、给每个角色调整权限。

用户信息存储在uni-id-users表中，然后通过role字段保存该用户所拥有的所有角色ID，角色ID即角色表（uni-id-roles表）中的role_id字段，注意不是_id字段。

示例源码如下，请查看 pre > code 标签中的内容

Tips：将用户角色设计为用户表的字段，而没有新建用户角色关联表的原因：避免mongodb在跨表查询时的性能开销

角色信息存储在uni-id-roles表中

示例源码如下，请查看 pre > code 标签中的内容

如下是角色在clientDB中的配置示例：

示例源码如下，请查看 pre > code 标签中的内容

Tips1：uni-id中admin为超级管理员角色，uni-clientDB也基于同样的策略；如果用户角色包含admin，则该用户就拥有所有数据表的全部权限。

Tips2：出厂时可内置常用角色，也可上线后由运营人员动态创建角色。

权限信息在uni-id-permissions表中，表结构定义如下：

其中，permission_id为权限标志，全局唯一，可用于clientDB中的权限配置，建议按照语义化命名，例如：USER_DEL、BRANCH_ADD。权限总数量不得超过500

示例源码如下，请查看 pre > code 标签中的内容

如下是权限在clientDB中的配置示例：

示例源码如下，请查看 pre > code 标签中的内容

Tips1：建议代码交付时内置所有权限，方便clientDB中的权限配置和调整。

uni-id将用户的角色权限缓存在token内。详情参考：缓存角色权限。

示例源码如下，请查看 pre > code 标签中的内容

注意： 在uniCloud admin中，封装了可视化的用户、权限、角色的管理，新增删除修改均支持，无需自己维护。详见

uni-id的所有数据表，都在opendb规范中。

在unicloud web控制台 新建数据表时，可以从uni-id的模板分类里找到下面的表，并一键创建这些表。HBuilderX 3.4.11起新建 DB Schema 也有模板可选择。

opendb中uni-id-users表1.0.0调整为下面的结构，uni-id-co使用此标准。如何处理旧数据请参考：自uni-id升级为uni-id-co+uni-id-common

opendb中uni-id-users表1.0.0调整为下面的结构，uni-id-co使用此标准。如何处理旧数据请参考：自uni-id升级为uni-id-co+uni-id-common

realNameAuth 扩展字段定义 该字段存储实名认证信息，子节点说明如下。

注意：该字段是在前端注册用户时记录的前端环境信息。如果是管理员在云端调用uni-id的addUser添加的用户则无此字段

示例源码如下，请查看 pre > code 标签中的内容

目前 opendb 内提供的 uni-id-users表 包含完整的索引，数据库在索引量多且频繁更新的情况下可能会出现写入缓慢的情况，因此推荐开发者在使用 uni-id-users表 时可以删除没有用到的索引。

例：项目内只使用了微信登录，不使用其他登录方式，可以只保留wx_unionid、wx_openid.mp这些账号相关的索引，删除其他登录方式的索引（比如username、mobile）

表名：opendb-verify-codes

该表的前缀不是uni-id，意味着该表的设计用途是通用的，不管是uni-id的手机号验证码，或者支付等关键业务需要验证码，都使用此表。

每条验证信息，都记录在本表中。uni-id不会自动删除本表的历史数据，数据保留有效期需要开发者自行管理，可以在云函数中设置一个定时运行来清理过期数据。

表名：uni-id-permissions

还有更多uni-id的配套数据表，可以在uniCloud web控制台 新建表时选择相应模板。此处不再详述，仅罗列清单：

对应uni-id-users表的status字段

对应opendb-verify-codes表短信、邮箱验证码相关记录的的scene字段

对应opendb-verify-codes表图形验证码相关记录的scene字段

uniIdRouter 是一个运行在前端的、对前端页面访问权限路由进行控制的方案。

大多数应用，都会指定某些页面需要登录才能访问。以往开发者需要写不少代码。

现在，只需在项目的pages.json内配置登录页路径、需要登录才能访问的页面等信息，uni-app框架的路由跳转，会自动在需要登录且客户端登录状态过期或未登录时跳转到登录页面。

结合以下代码及注释了解如何使用uniIdRouter

示例源码如下，请查看 pre > code 标签中的内容

以上代码，指定了登录页为首页index，然后将list页面和detail目录下的所有页面，设为需要登录才能访问。那么访问list页面和detail目录下的页面时，如果客户端未登录或登录状态过期（也就是uni_id_token失效），那么会自动跳转到index页面来登录。

与此功能对应的有两个uniCloud客户端api，uniCloud.onNeedLogin()和uniCloud.offNeedLogin()，开发者在监听onNeedLogin事件后，框架就不再自动跳转到登录页面，而是由开发者在onNeedLogin事件内自行处理。详情参考：uniCloud.onNeedLogin

自动跳转到登录页面时会携带uniIdRedirectUrl参数，其值为encodeURIComponent(${跳转前的页面（包含路径和参数的完整页面地址）})，如果希望用户登录后跳转回之前的页面，可以使用此参数实现。

以下为登录页面跳转到之前访问页面的简单示例：

pages/login/login.vue

示例源码如下，请查看 pre > code 标签中的内容

云对象抛出uni-id token过期或token无效错误码时，会触发客户端自动跳转配置的登录页面，以下代码为一个简单示例

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

有些系统由多个子应用组成，且没有各自独立服务空间，而是需要共享一个服务空间。此时就涉及一个问题，多个应用注册的账户都在uni-id-user表中，如何有效隔离。

比如一个打车软件，有乘客端、司机端、管理端，都要注册账户。它们也都有自己的DCloud appID（manifest.json里第一个配置）

uni-id-user表中有一个数组型字段dcloud_appid，可以存贮这个用户有权登陆哪个应用。

比如乘客端的appid是__uni_111111，司机端appid是__uni_222222，那么2个appid都存入dcloud_appid，即表示这个用户有权登录这2个应用。

uni-id 3.3.0版本起用户注册时会自动在用户表的记录内标记为注册应用对应的用户，如果没有单独授权登录其他应用的话则只能登录这个应用。即在乘客端应用注册的，默认只能在乘客端应用登录。

如何授权登录其他应用请参考：授权、禁止用户在特定客户端应用登录

需要注意的是客户端APPID信息是由端上传上来的，并非完全可信，尽量在入口处进行校验。例：

示例源码如下，请查看 pre > code 标签中的内容

DCloud Appid是一个很重要的配置，如无必要请勿随意更换。

不同端用户数据通过用户表的dcloud_appid字段隔离，同一个手机号、微信号也可以同时注册管理端和用户端，绑定账号同理。

uni-id的config.json支持配置为数组，每项都是一个完整的配置，对不同的配置使用dcloudAppid字段进行区分（此字段与项目内的manifest.json里面的DCloud AppId一致）， uni-id会自动根据客户端的appid来判断该使用哪套配置。

需要注意的是客户端APPID信息是由端上传上来的，并非完全可信，尽量在入口处进行校验。例：

示例源码如下，请查看 pre > code 标签中的内容

数组每一项都是一个完整的配置文件，全部选项请参考：uni-id 配置

注意：如果允许同一账号在不同端使用相同的账号+密码登录需要将不同端的passwordSecret设置成一样的

示例源码如下，请查看 pre > code 标签中的内容

一般来说token的有效期不会无限长，示例配置内web端token有效期为2小时，微信小程序为3天，app端为30天。你可以回忆一下你所用的软件，只要每天都打开就一直不需要重新登录，这样就牵扯到保持客户端的登录状态的问题。

uni-id使用了判断token剩余有效时间小于一定的阈值（配置文件内的tokenExpiresThreshold）但是大于0时自动下发新token的逻辑来保证活跃客户端一直处于登录状态，返回新token的逻辑由checkToken方法实现。具体该将token有效期和token刷新阈值设置为多少，需要根据多数用户软件使用频率来确定。

举个例子，开发者配置的token有效期（tokenExpiresIn）为1天，token刷新阈值（tokenExpiresThreshold）为8小时。用户在0点0分0秒获取了token，如果用户在16点后（token有效期已小于8小时）调用接口时执行了checkToken方法则会返回新token。

在config.json（uniCloud/cloudfuntions/common/uni-config-center/uni-id/config.json，以下config.json均指此文件）内配置了autoSetInviteCode: true则在用户注册时会自动给设置不重复的6位邀请码

在config.json内配置了forceInviteCode: true则只有使用邀请码才可以注册。

uni-id-co在会产生注册行为的接口均添加了inviteCode参数，用于传递邀请码使注册用户接受邀请

注意：通常情况下设定好passwordSecret之后不需要再进行修改，使用此功能时请务必小心谨慎

在config.json内修改passwordSecret会导致历史用户无法通过密码登录。但是某些情况下有些应用有修改passwordSecret的需求，例如刚开始使用uni-id时没有自定义passwordSecret，后续需要修改，此时可以使用uni-id 2.0.1版本新增的修改passwordSecret功能。（注意：2.0.1版本验证码表名调整为了opendb-verify-codes）

下面以将passwordSecret从passwordSecret-demo修改为qwertyasdfgh为例介绍如何使用

示例源码如下，请查看 pre > code 标签中的内容

如果在上面基础上再修改passwordSecret为1q2w3e4r5t,config.json调整如下

!!!注意只有在数据库内完全没有使用某个版本（password_secret_version字段表示了用户密钥版本）密钥的用户才可以将此密钥从config.json内去除。没有password_secret_version的用户使用的是最旧版本的passwordSecret，如果存在这样的用户对应的passwordSecret也不可去除。

示例源码如下，请查看 pre > code 标签中的内容

uni-id-users表内存储的password字段为使用hmac-sha1生成的hash值，此值不可逆向推出用户真实密码。所以直接修改passwordSecret会导致老用户无法使用密码登录。

上述修改通过密钥版本号区分新旧密钥，用户登录时如果密钥版本小于当前最新版本，会为用户更新数据库内存储的password字段，并记录当前使用的密钥版本。

用户对应的数据库记录内没有密钥版本的话会使用最低版本密钥进行密码校验，校验通过后为用户更新为最新版密钥对应的password并记录版本号。

由于是不可逆加密，理论上passwordSecret泄露不会造成用户的真实密码被泄露，自定义passwordSecret只是进一步加强安全性。

使用uni-id-common时，token内会缓存用户的角色权限。

为什么要在token缓存角色权限？token校验是高频操作，云数据库是按照读写次数来收取费用的，并且读写数据库会拖慢接口响应速度。

比较经济的做法就是在token里缓存角色权限。更好的方案是在redis里缓存角色权限，只是redis需要付费开通。

uni-id-common支持在token内缓存用户的角色权限。但是某些情况下开发者可能还希望缓存一些别的东西，以便在客户端能方便的访问（注意：不可缓存机密信息到token内）。

在uni-config-center模块内的uni-id插件内创建custom-token.js内容如下：

示例源码如下，请查看 pre > code 标签中的内容

uni-id会自动加载custom-token.js进行处理，在所有生成token的操作（包括：登录、注册、token过期自动刷新、开发者自行调用createToken）执行时自动获取新token信息，并生成token。

在cloudfunctions/common/uni-config-center/uni-id/lang/目录下创建index.js，内容示例如下：

示例源码如下，请查看 pre > code 标签中的内容

uni-id会自动进行语言匹配，无需额外配置

uni-id-co在微信、QQ登录或注册时会自动保存用户的sessionKey、accessToken信息。

在uni-id-pages 1.0.8之前，uni-id-co直接将这些信息保存在了用户表（uni-id-users）的third_party字段下，仅按照平台区分没有按照不同应用区分。具体结构如下

示例源码如下，请查看 pre > code 标签中的内容

此结构无法满足多应用同一平台关联同一服务空间且允许用户跨应用登录的场景。因此在uni-id-pages 1.0.8及更高版本对此做出了调整，改为使用uni-open-bridge-common存储用户在三方平台的凭据信息。同时为了兼容旧版本上述third_party字段仍存有这些信息。

目前被uni-id-co保存的三方凭据有以下几种：

开发者如需获取某用户对应的openid，可以在用户使用相应的登录操作之后自行读取用户记录获取。代码示例如下：

示例源码如下，请查看 pre > code 标签中的内容

新增于 uni-id-pages 1.0.8

uni-id-co是一个完整的云对象，里面注册登录等流程都已完全实现，开发者不方便进行修改。例如要实现注册时为某端用户统一添加一个角色的功能，只能去修改uni-id-co的代码。因此uni-id-co提供了通过钩子干涉内置逻辑的功能

uni-id钩子函数需要在uni-config-center内配置。在uni-config-center/uni-id下创建hooks目录并在其内创建index.js内容如下

示例源码如下，请查看 pre > code 标签中的内容

beforeRegister在注册用户记录入库前触发。钩子会接收到如下参数，需要返回处理后的用户记录用以入库存储

以为__UNI_123123这个应用注册的用户添加"teacher"角色为例，beforeRegister钩子示例如下

示例源码如下，请查看 pre > code 标签中的内容

uni-id 默认使用了 hmac-sha1 加密算法对密码进行加密，自 uni-id-pages@1.0.28 版本起新增了 hmac-sha256 加密算法，开发者可以自己需求选择不同的算法，推荐使用 hmac-sha256算法。

在 uni-config-center/uni-id/config.json 中配置， uni-id/config.json说明

示例源码如下，请查看 pre > code 标签中的内容

适用于 uni-id-pages@1.0.28 以下版本， 首先确认 uni-config-center/uni-id/config.json 中 passwordSecret 字段类型

passwordSecret 字段可能是string或者array类型，示例如下：

示例源码如下，请查看 pre > code 标签中的内容

如果 passwordSecret 是字符串类型，修改为数组类型后，在 passwordSecret 中添加 hmac-256 算法，同时 version 加 1

示例源码如下，请查看 pre > code 标签中的内容

如果内置的加密算法无法满足业务需求，可以自定义加密规则。

首先在 uni-config-center/uni-id/config.json 中增加自定义密码类型 custom

示例源码如下，请查看 pre > code 标签中的内容

在 uni-config-center/uni-id/custom-password.js文件（没有请手动创建）中创建加密与验证方法即可。

示例源码如下，请查看 pre > code 标签中的内容

如果你想将自己系统内的用户导入至 uni-id，请按照以下步骤操作

uni-id 默认使用了 hmac-256 密码加密算法，可能与你的加密算法不同，所以在迁移前需要自定义你的密码加密函数。 当用户第一次在 uni-id 中进行登录时，会先使用自定义验证密码(verifyPassword)函数进行验证，这样用户用之前的密码依旧能够登录，不需要用户重置密码。 在用户第一次登录成功后用户密码的加密算法规则将升级为配置文件中最新的算法规则。

首先在uni-config-center/uni-id/config.json文件中创建自定义类型的paswordSecret，如下：

示例源码如下，请查看 pre > code 标签中的内容

在 uni-config-center/uni-id/custom-password.js 文件（不存在请手动创建）中创建 verifyPassword 函数验证之前用户密码。

示例源码如下，请查看 pre > code 标签中的内容

如果配置文件中passwordSecret最新版本的 type 是 custom，那么所有用户的加密及校验都会使用自定义算法规则。

如果仅是为了迁移使用，请另外在 passwordSecret 中添加 hmac-sha256 类型算法，用于其他用户的加密与校验。

这样只有之前的用户才会使用 custom 自定义规则，其他用户或者迁移后的新注册的用户会使用 hmac-sha256 算法规则。

示例源码如下，请查看 pre > code 标签中的内容

导出文件大小最大不超过 50MB，超过 50MB 请导出多个json文件

如果存在表A关联表B的字段的场景需要保证关联字段在A、B内是一致的（特别需要注意的是各种与_id关联的字段）

请将用户数据导出为json格式文件，注意json文件不是标准的json文件，请按照以下格式每行是一个json格式的用户记录导出：

示例源码如下，请查看 pre > code 标签中的内容

在 uni-id 中 userId 是系统自动创建的 _id，如果想保留之前用户的userId，可以将用户的 userId 映射为 _id，如果不保留 userId 建议删除 userId 字段，在数据导入中会创建 _id。

注意password_secret_version字段，字段值需要修改为自定义密码类型的 version

导入到 uni-id 之前，需要处理用户数据与 uni-id 字段的映射关系，见下方 uni-id 字段及说明：

在 uniCloud 控制台 ，找到 uni-id 所在的服务空间，在云数据库中选中 uni-id-users 表，点击导入按钮，上传用户数据json文件即可。

实人认证相关功能建议或问题，可以加入uni-im交流群进行讨论，点此加入

基于uni实人认证服务实现，可以实现用户刷脸核验真实身份，完成实名认证。

uni-id-pages / uni-id-pages-x 中内置了实名认证页面

如没有实名认证需求，可以将实名认证相关页面注释：

实名认证相关配置项如下，配置文件路径uniCloud/cloudfunctions/common/uni-config-center/uni-id/config.json，详细的uni-id配置文件参考

用户的姓名、身份证号、实人认证照片属于用户隐私信息，为了防止隐私信息泄露，在数据存储上使用了对称加密aes-256-cbc算法对数据进行加密。 在前端页面需要使用时，例如”获取用户实名信息“接口，只会返回脱敏后的数据，减少暴露风险，提高安全性。

由于加密密钥sensitiveInfoEncryptSecret来源于config.json配置文件，强烈建议更换为自定义的字符串，不要使用默认的密钥。 密钥长度需要是32位的字符串。

实人认证照片将会上传至云存储中，阿里云与腾讯云存储路径如下：

**Examples:**

Example 1 (json):
```json
// 如果拷贝此内容切记去除注释
{
  "passwordSecret": [
    {
      "type": "hmac-sha256",
      "version": 1
    }
  ], // 数据库中password字段是加密存储的，这里的passwordSecret即为加密密码所用的加密算法，详见[密码安全]
  "passwordStrength": "medium", // 密码强度，新增于 uni-id-pages 1.0.8版本，见下方说明
  "tokenSecret": "", // 生成token所用的密钥，注意修改为自己的，使用一个较长的字符串即可
  "requestAuthSecret": "", // URL化请求鉴权签名密钥
  "tokenExpiresIn": 7200, // 全平台token过期时间，未指定过期时间的平台会使用此值
  "tokenExpiresThreshold": 3600, // 新增于uni-id 1.1.7版本，checkToken时如果token有效期小于此值且在有效期内则自动获取新token，请注意将新token返回给前端保存（云对象会自动保存符合uniCloud响应体规范的响应内的新token），如果不配置此参数则不开启自动获取新token功能
  "maxTokenLength": 10, // 数据库用户记录token数组的最大长度，默认为10。新增于uni-id-common 1.0.16
  "passwordErrorLimit": 6, // 密码错误最大重试次数
  "passwordErrorRetryTime": 3600, // 密码错误重试次数超限之后的冻结时间
  "autoSetInviteCode": false, // 是否在用户注册时自动设置邀请码，默认不自动设置
  "forceInviteCode": false, // 是否强制用户注册时必填邀请码，默认为false
  "idCardCertifyLimit": 1, // 实名认证相关; 限制每个身份证可以绑定几个账号
  "realNameCertifyLimit": 5, // 实名认证相关; 限制用户每日认证次数，防止接口被刷
  "sensitiveInfoEncryptSecret": "", // 敏感信息加密密钥(长度为32位的字符串)，如使用实名认证功能需配置此密钥
  "frvNeedAlivePhoto": false, // 实名认证相关；是否获取认证照片
  "userRegisterDefaultRole": [], // 用户注册时的默认角色
  "app": { // 如果你使用旧版本uni-id公共模块而不是uni-id-common这里可能配置的是app-plus，务必注意调整为app
    "tokenExpiresIn": 2592000,
    "tokenExpiresThreshold": 864000,
    "oauth": {
      // App微信登录所用到的appid、appsecret需要在微信开放平台获取，注意：不是公众平台而是开放平台
      "weixin": {
        "appid": "",
        "appsecret": ""
      },
      // App QQ登录所用到的appid、appsecret需要在腾讯开放平台获取，注意：不是公众平台而是开放平台
      "qq": {
        "appid": "",
        "appsecret": ""
      },
      "apple": { // 使用苹果登录时需要
        "bundleId": ""
      },
      "huawei": { // 鸿蒙应用使用华为登录
        "clientId": "",
        "clientSecret": ""
      }
    }
  },
  "web": { // 如果你使用旧版本uni-id公共模块而不是uni-id-common这里可能配置的是h5，务必注意调整为web
    "tokenExpiresIn": 7200,
    "tokenExpiresThreshold": 3600,
    "oauth": {
      "weixin-h5": { // 微信公众号登录配置
        "appid": "",
        "appsecret": ""
      },
      "weixin-web": { // 微信PC页面扫码登录配置
        "appid": "",
        "appsecret": ""
      }
    }
  },
  "mp-weixin": {
    "tokenExpiresIn": 259200,
    "tokenExpiresThreshold": 86400,
    "oauth": {
      // 微信小程序登录所用的appid、appsecret需要在对应的小程序管理控制台获取
      "weixin": {
        "appid": "",
        "appsecret": ""
      }
    }
  },
  "mp-qq": {
    "tokenExpiresIn": 259200,
    "tokenExpiresThreshold": 86400,
    "oauth": {
      // QQ小程序登录所用的appid、appsecret需要在对应的小程序管理控制台获取
      "qq": {
        "appid": "",
        "appsecret": ""
      }
    }
  },
  "mp-alipay": {
    "tokenExpiresIn": 259200,
    "tokenExpiresThreshold": 86400,
    "oauth": {
      // 支付宝小程序登录用到的appid、privateKey请参考支付宝小程序的文档进行设置或者获取，https://opendocs.alipay.com/open/291/105971#LDsXr
      "alipay": {
        "appid": "",
        "privateKey": "", // 私钥
        "keyType": "PKCS8" // 私钥类型，如果私钥类型不是PKCS8，需要填写此字段，否则会出现“error:0D0680A8:asn1 encoding routines:ASN1_CHECK_TLEN:wrong tag”错误
      }
    }
  },
  "mp-harmony": {
      "oauth": {
        "huawei": { // 鸿蒙元服务使用华为登录
          "clientId": "",
          "clientSecret": ""
        }
      }
  },
  "service": {
    "sms": {
      "name": "", // 应用名称，对应短信模版的name
      "codeExpiresIn": 180, // 验证码过期时间，单位为秒，注意一定要是60的整数倍
      "scene": {
        "bind-mobile-by-sms": { // 对绑定手机号场景的配置，短信验证码场景值参考：https://uniapp.dcloud.net.cn/uniCloud/uni-id/summary.html#sms-scene
          "templateId": "", // 绑定手机号使用的短信验证码模板
          "codeExpiresIn": 240 // 绑定手机号验证码过期时间
        }
      }
    },
    "univerify": {
      "appid": "" // uni-id-co 1.1.17及以上版本无需填写，当前应用的appid，使用云函数URL化，此项必须配置
    }
  }
}
```

Example 2 (json):
```json
// 如果拷贝此内容切记去除注释
{
  "passwordSecret": [
    {
      "type": "hmac-sha256",
      "version": 1
    }
  ], // 数据库中password字段是加密存储的，这里的passwordSecret即为加密密码所用的加密算法，详见[密码安全]
  "passwordStrength": "medium", // 密码强度，新增于 uni-id-pages 1.0.8版本，见下方说明
  "tokenSecret": "", // 生成token所用的密钥，注意修改为自己的，使用一个较长的字符串即可
  "requestAuthSecret": "", // URL化请求鉴权签名密钥
  "tokenExpiresIn": 7200, // 全平台token过期时间，未指定过期时间的平台会使用此值
  "tokenExpiresThreshold": 3600, // 新增于uni-id 1.1.7版本，checkToken时如果token有效期小于此值且在有效期内则自动获取新token，请注意将新token返回给前端保存（云对象会自动保存符合uniCloud响应体规范的响应内的新token），如果不配置此参数则不开启自动获取新token功能
  "maxTokenLength": 10, // 数据库用户记录token数组的最大长度，默认为10。新增于uni-id-common 1.0.16
  "passwordErrorLimit": 6, // 密码错误最大重试次数
  "passwordErrorRetryTime": 3600, // 密码错误重试次数超限之后的冻结时间
  "autoSetInviteCode": false, // 是否在用户注册时自动设置邀请码，默认不自动设置
  "forceInviteCode": false, // 是否强制用户注册时必填邀请码，默认为false
  "idCardCertifyLimit": 1, // 实名认证相关; 限制每个身份证可以绑定几个账号
  "realNameCertifyLimit": 5, // 实名认证相关; 限制用户每日认证次数，防止接口被刷
  "sensitiveInfoEncryptSecret": "", // 敏感信息加密密钥(长度为32位的字符串)，如使用实名认证功能需配置此密钥
  "frvNeedAlivePhoto": false, // 实名认证相关；是否获取认证照片
  "userRegisterDefaultRole": [], // 用户注册时的默认角色
  "app": { // 如果你使用旧版本uni-id公共模块而不是uni-id-common这里可能配置的是app-plus，务必注意调整为app
    "tokenExpiresIn": 2592000,
    "tokenExpiresThreshold": 864000,
    "oauth": {
      // App微信登录所用到的appid、appsecret需要在微信开放平台获取，注意：不是公众平台而是开放平台
      "weixin": {
        "appid": "",
        "appsecret": ""
      },
      // App QQ登录所用到的appid、appsecret需要在腾讯开放平台获取，注意：不是公众平台而是开放平台
      "qq": {
        "appid": "",
        "appsecret": ""
      },
      "apple": { // 使用苹果登录时需要
        "bundleId": ""
      },
      "huawei": { // 鸿蒙应用使用华为登录
        "clientId": "",
        "clientSecret": ""
      }
    }
  },
  "web": { // 如果你使用旧版本uni-id公共模块而不是uni-id-common这里可能配置的是h5，务必注意调整为web
    "tokenExpiresIn": 7200,
    "tokenExpiresThreshold": 3600,
    "oauth": {
      "weixin-h5": { // 微信公众号登录配置
        "appid": "",
        "appsecret": ""
      },
      "weixin-web": { // 微信PC页面扫码登录配置
        "appid": "",
        "appsecret": ""
      }
    }
  },
  "mp-weixin": {
    "tokenExpiresIn": 259200,
    "tokenExpiresThreshold": 86400,
    "oauth": {
      // 微信小程序登录所用的appid、appsecret需要在对应的小程序管理控制台获取
      "weixin": {
        "appid": "",
        "appsecret": ""
      }
    }
  },
  "mp-qq": {
    "tokenExpiresIn": 259200,
    "tokenExpiresThreshold": 86400,
    "oauth": {
      // QQ小程序登录所用的appid、appsecret需要在对应的小程序管理控制台获取
      "qq": {
        "appid": "",
        "appsecret": ""
      }
    }
  },
  "mp-alipay": {
    "tokenExpiresIn": 259200,
    "tokenExpiresThreshold": 86400,
    "oauth": {
      // 支付宝小程序登录用到的appid、privateKey请参考支付宝小程序的文档进行设置或者获取，https://opendocs.alipay.com/open/291/105971#LDsXr
      "alipay": {
        "appid": "",
        "privateKey": "", // 私钥
        "keyType": "PKCS8" // 私钥类型，如果私钥类型不是PKCS8，需要填写此字段，否则会出现“error:0D0680A8:asn1 encoding routines:ASN1_CHECK_TLEN:wrong tag”错误
      }
    }
  },
  "mp-harmony": {
      "oauth": {
        "huawei": { // 鸿蒙元服务使用华为登录
          "clientId": "",
          "clientSecret": ""
        }
      }
  },
  "service": {
    "sms": {
      "name": "", // 应用名称，对应短信模版的name
      "codeExpiresIn": 180, // 验证码过期时间，单位为秒，注意一定要是60的整数倍
      "scene": {
        "bind-mobile-by-sms": { // 对绑定手机号场景的配置，短信验证码场景值参考：https://uniapp.dcloud.net.cn/uniCloud/uni-id/summary.html#sms-scene
          "templateId": "", // 绑定手机号使用的短信验证码模板
          "codeExpiresIn": 240 // 绑定手机号验证码过期时间
        }
      }
    },
    "univerify": {
      "appid": "" // uni-id-co 1.1.17及以上版本无需填写，当前应用的appid，使用云函数URL化，此项必须配置
    }
  }
}
```

Example 3 (js):
```js
{
  // 密码必须包含大小写字母、数字和特殊符号
  super: /^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z])(?=.*[~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/])[0-9a-zA-Z~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/]{8,16}$/,
  // 密码必须包含字母、数字和特殊符号
  strong: /^(?=.*[0-9])(?=.*[a-zA-Z])(?=.*[~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/])[0-9a-zA-Z~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/]{8,16}$/,
  // 密码必须为字母、数字和特殊符号任意两种的组合
  medium: /^(?![0-9]+$)(?![a-zA-Z]+$)(?![~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/]+$)[0-9a-zA-Z~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/]{8,16}$/,
  // 密码必须包含字母和数字
  weak: /^(?=.*[0-9])(?=.*[a-zA-Z])[0-9a-zA-Z~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/]{6,16}$/
}
```

Example 4 (js):
```js
{
  // 密码必须包含大小写字母、数字和特殊符号
  super: /^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z])(?=.*[~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/])[0-9a-zA-Z~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/]{8,16}$/,
  // 密码必须包含字母、数字和特殊符号
  strong: /^(?=.*[0-9])(?=.*[a-zA-Z])(?=.*[~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/])[0-9a-zA-Z~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/]{8,16}$/,
  // 密码必须为字母、数字和特殊符号任意两种的组合
  medium: /^(?![0-9]+$)(?![a-zA-Z]+$)(?![~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/]+$)[0-9a-zA-Z~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/]{8,16}$/,
  // 密码必须包含字母和数字
  weak: /^(?=.*[0-9])(?=.*[a-zA-Z])[0-9a-zA-Z~!@#$%^&*_\-+=`|\\(){}[\]:;"'<>,.?/]{6,16}$/
}
```

---

## # openDB

**URL:** https://doc.dcloud.net.cn/uniCloud/opendb.html

**Contents:**
- # openDB
- # 需求背景
- # openDB中的已有规范
- # 预置数据
- # 数据表升级
- # 如何引入到自己的服务空间
- # 欢迎参与
- # 注意事项

数据库设计，是数字经济的基础，是重要的软基建。

openDB，是一套开放的数据表设计规范，包括了表名、字段等schema定义以及初始数据。

以用户表为例，它约定了一个标准用户表的表名和字段定义，并且基于nosql的特性，可以由开发者自行扩展字段。

openDB是uniCloud 的重要软基建，支撑uniCloud数字生态的发展。

uni-id的账户统一，是openDB的成功实践。基于uni-id规范，有电商插件、有IM插件、有PC管理插件，开发者可以方便的把这些插件整合到自己的同一应用中。

目前openDB已经支持几十张表。可以在https://gitee.com/dcloud/opendb/tree/master/collection 查看。

openDB不仅支持定义常用的数据表字段，还可以预置初始化数据。

比如，opendb-city-china 是opendb中定义好的中国城市字典表，它的定义分为两个部分：

你通过uniCloud web控制台 创建openDB表时，uniCloud会自动校验该opendb表定义中是否包含data.json，若包含，则在创建表定义后，自动导入data.json。

如果你的 HBuilderX 项目中，uniCloud/database目录下定义的数据表中含有opendb表定义，则对该opendb表执行上传DB Schema操作时，uniCloud服务端会判断该opendb表是否已存在：

openDB数据表在后续的更新迭代中，可能会涉及到schema及预置数据的变更。自HBuilderX 3.5.1之后，opendb表支持检查更新。

以opendb-city-china 为例，当我们要修改或补充城市时，为了兼容已部署的数据表，应提供差量数据，这时我们需要做的是：

比如行政区域的撤销或设立需要数据升级，并且定义升级后的版本号为0.0.2，这时需要将差量数据以JQL语句的形式写入文件opendb-city-china/collection.update-0.0.1-0.0.2.jql中，并更新opendb-city-china/package.json的version字段。

在uniCloud web控制台 ，新建表时，可直接选择所有openDB的表。

首先选分类，每个分类下又有若干表，表结构和预置数据可直接预览。支持多个表一起创建。

openDB的表，不应修改表名，修改后就无法与其他插件连同了。

openDB是一个持续发展的、由开发者共建的规范。DCloud欢迎各个业务领域的专业开发者提供规范。

开发者通过提pr的方式，给openDB添加规范，或者给已有规范的表添加字段，或者添加初始化数据。gitee支持轻量pr，尤其适合共同编辑规范。

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/univerify

**Contents:**
- # 一键登录
- # 重要调整
  - # 云函数使用一键登录扩展库
- # 客户端
- # 云函数
  - # uni-app项目
  - # 5+项目
  - # 自有服务器调用
  - # 一键登录费用说明

univerify 是DCloud 推出的一键登录产品，通过与运营商深度合作，实现APP用户无需输入帐号密码，即可使用本机手机号码自动登录的能力。

univerify是替代短信验证登录的下一代登录验证方式，能消除现有短信验证模式等待时间长、操作繁琐和容易泄露的痛点。

注意：一键登录必须是手机使用流量的前提下才能获取到手机号码，用Wi-Fi联网时无法获取到手机号码，同时如果是双卡手机，获取到的手机号码是默认移动数据的那个手机卡的号码。

自HBuilderX 3.4.0起，一键登录相关功能移至扩展库uni-cloud-verify内。在一段时间内无论开发者是否使用扩展库云函数都可以正常使用uniCloud.getPhoneNumber。HBuilderX 3.4.0及之后的版本上传云函数时如果没有指定使用uni-cloud-verify扩展库的云函数将无法调用uniCloud.getPhoneNumber接口。

在云函数的package.json内添加uni-cloud-verify的引用即可为云函数启用此扩展，无需做其他调整，完整的package.json示例如下：

示例源码如下，请查看 pre > code 标签中的内容

客户端如何使用一键登录请参考此文档：univerify 使用指南

自HBuilderX 3.4.0起云函数需启用uni-cloud-verify之后才可以调用getPhoneNumber接口，详细说明见：云函数使用一键登录扩展库

示例源码如下，请查看 pre > code 标签中的内容

使用上面结果中的openid和access_token即可在云函数内调用接口获取手机号

示例源码如下，请查看 pre > code 标签中的内容

如果开发uni-app项目可以使用callFunction的方式调用云函数

示例源码如下，请查看 pre > code 标签中的内容

5+项目不可使用callFunction请求云函数，这时候可以使用云函数URL化让5+项目通过http请求的方式访问云函数

示例源码如下，请查看 pre > code 标签中的内容

写法类似上面5+项目的云函数url化的方式，但是不同的是需要云函数返回手机号给自己服务器，这样就需要确保数据安全。

下面以一个简单的例子演示如何使用签名验证请求是否合法

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

实际使用中需要依赖uniCloud云服务，这方面费用如下：在使用阿里云正式版后，每次一键登陆请求大约需要消耗uniCloud费用0.0000139元，几乎可以忽略不计。也可以粗略认为每次使用一键登陆的成本为0.0200139元/次。费用计算规则如下：

一键登录业务涉及费用的部分主要是云函数/云对象的使用量、调用次数、和出网流量(如：使用自定义的云函数/云对象来获取手机号)。 接下来，我们对不同资源，分别进行费用评估。

我们按照uniCloud官网列出的按量计费 规则，可以简单得出如下公式：

云函数/云对象费用 = 资源使用量 * 0.000110592 + 调用次数 * 0.0133 / 10000 + 出网流量 * 0.8

按照如上公式，其一键登录业务云函数每天的费用为：

示例源码如下，请查看 pre > code 标签中的内容

结论：如果你的一键登录业务平均每天获取手机号次数为10000次，使用阿里云正式版云服务空间后，对应云函数每天大概消耗0.139元，对比之前的一键登录费用，平均每次调用多花0.0000139元，几乎可忽略不计。

很明显一键登陆是比短信验证码更便宜的用户身份验证方式。

**Examples:**

Example 1 (js):
```js
{
	"name": "univerify",
	"extensions": {
		"uni-cloud-verify": {} // 启用一键登录扩展，值为空对象即可
	}
}
```

Example 2 (js):
```js
{
	"name": "univerify",
	"extensions": {
		"uni-cloud-verify": {} // 启用一键登录扩展，值为空对象即可
	}
}
```

Example 3 (js):
```js
{
    "target": {
        "id": "univerify",
        "description": "一键登录",
        "authResult": {
            "openid": "xxx",
            "access_token": "xxx"
        }
    }
}
```

Example 4 (js):
```js
{
    "target": {
        "id": "univerify",
        "description": "一键登录",
        "authResult": {
            "openid": "xxx",
            "access_token": "xxx"
        }
    }
}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-id/redirect.html

---

## # uniCloud客户端sdk

**URL:** https://doc.dcloud.net.cn/uniCloud/client-sdk.html

**Contents:**
- # uniCloud客户端sdk
- # API
  - # 获取当前用户信息getCurrentUserInfo
  - # 新增拦截器
  - # 移除拦截器
  - # 拦截云对象请求
  - # 监听云端响应
  - # 移除云端响应的监听
  - # 监听需要登录事件
  - # 移除需要登录事件的监听

适用于uni-app-x的uniCloud客户端api文档请参考：uniCloud客户端API

uniCloud分为客户端和云端两部分，有些接口名称相同，参数也相近，在此列举客户端sdk内可以使用的接口/属性，避免混淆

解析客户端token获取用户信息。常用于在前端判断当前登录的用户状态和用户权限，比如根据不同的权限显示隐藏某些按钮。

用法：uniCloud.getCurrentUserInfo()

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

接口形式：uniCloud.addInterceptor(String apiName, Object interceptor)

示例源码如下，请查看 pre > code 标签中的内容

接口形式：uniCloud.removeInterceptor(String apiName, Object interceptor)

示例源码如下，请查看 pre > code 标签中的内容

接口形式：uniCloud.interceptObject(Object interceptor)

invoke拦截器内将会收到以下形式的参数

示例源码如下，请查看 pre > code 标签中的内容

success拦截器内将会收到以下形式的参数

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

complete拦截器内将会收到success或fail拦截器相同的参数，具体以云函数是否执行成功为准

用于监听云函数、云对象、clientDB的请求响应

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

可以通过判断content内是否有真值的errCode判断是失败还是成功的响应

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

用于监听客户端需要登录事件，此接口需要搭配uniIdRouter使用，参考：uniIdRouter

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

用于监听客户端token刷新事件，包括云对象返回newToken时自动更新token及clientDB自动更新token，注意uni-id-co登录返回的token也会触发此事件

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

示例源码如下，请查看 pre > code 标签中的内容

用于设置自定义clientInfo字段，此字段会在云函数调用时传递给云函数。**设置的自定义clientInfo无法覆盖默认的clientInfo，只能为clientInfo新增字段，无法修改字段。**调用此接口后，所有的云函数、云对象、clientDB请求都会在clientInfo内携带此字段。

示例源码如下，请查看 pre > code 标签中的内容

用法：uniCloud.config.provider

访问此属性会返回tencent、aliyun、alipay分别代表腾讯云、阿里云、支付宝云

客户端请求云端时（包括请求云函数、云对象、clientDB、云存储等）可能存在抛出错误的场景，此时会抛出uniCloud标准的错误对象（以下记为uniCloudError），uniCloudError包含以下属性

另外uniCloudError对象上还有code属性和message属性，两者均不推荐使用。

**Examples:**

Example 1 (js):
```js
{
  uid: null,
  role: [],
  permission: [],
  tokenExpired: 0
}
```

Example 2 (js):
```js
{
  uid: null,
  role: [],
  permission: [],
  tokenExpired: 0
}
```

Example 3 (js):
```js
console.log(uniCloud.getCurrentUserInfo().role.indexOf('admin')>-1); // 如果是admin用户的话，打印结果为true
```

Example 4 (js):
```js
console.log(uniCloud.getCurrentUserInfo().role.indexOf('admin')>-1); // 如果是admin用户的话，打印结果为true
```

---

## # openDB

**URL:** https://doc.dcloud.net.cn/uniCloud/opendb

**Contents:**
- # openDB
- # 需求背景
- # openDB中的已有规范
- # 预置数据
- # 数据表升级
- # 如何引入到自己的服务空间
- # 欢迎参与
- # 注意事项

数据库设计，是数字经济的基础，是重要的软基建。

openDB，是一套开放的数据表设计规范，包括了表名、字段等schema定义以及初始数据。

以用户表为例，它约定了一个标准用户表的表名和字段定义，并且基于nosql的特性，可以由开发者自行扩展字段。

openDB是uniCloud 的重要软基建，支撑uniCloud数字生态的发展。

uni-id的账户统一，是openDB的成功实践。基于uni-id规范，有电商插件、有IM插件、有PC管理插件，开发者可以方便的把这些插件整合到自己的同一应用中。

目前openDB已经支持几十张表。可以在https://gitee.com/dcloud/opendb/tree/master/collection 查看。

openDB不仅支持定义常用的数据表字段，还可以预置初始化数据。

比如，opendb-city-china 是opendb中定义好的中国城市字典表，它的定义分为两个部分：

你通过uniCloud web控制台 创建openDB表时，uniCloud会自动校验该opendb表定义中是否包含data.json，若包含，则在创建表定义后，自动导入data.json。

如果你的 HBuilderX 项目中，uniCloud/database目录下定义的数据表中含有opendb表定义，则对该opendb表执行上传DB Schema操作时，uniCloud服务端会判断该opendb表是否已存在：

openDB数据表在后续的更新迭代中，可能会涉及到schema及预置数据的变更。自HBuilderX 3.5.1之后，opendb表支持检查更新。

以opendb-city-china 为例，当我们要修改或补充城市时，为了兼容已部署的数据表，应提供差量数据，这时我们需要做的是：

比如行政区域的撤销或设立需要数据升级，并且定义升级后的版本号为0.0.2，这时需要将差量数据以JQL语句的形式写入文件opendb-city-china/collection.update-0.0.1-0.0.2.jql中，并更新opendb-city-china/package.json的version字段。

在uniCloud web控制台 ，新建表时，可直接选择所有openDB的表。

首先选分类，每个分类下又有若干表，表结构和预置数据可直接预览。支持多个表一起创建。

openDB的表，不应修改表名，修改后就无法与其他插件连同了。

openDB是一个持续发展的、由开发者共建的规范。DCloud欢迎各个业务领域的专业开发者提供规范。

开发者通过提pr的方式，给openDB添加规范，或者给已有规范的表添加字段，或者添加初始化数据。gitee支持轻量pr，尤其适合共同编辑规范。

---

## # uni-id-pages-x

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-id/app-x.html

**Contents:**
- # uni-id-pages-x
- # 目录结构
- # 前端页面
  - # 创建并配置uni-id的配置文件
  - # 初始化
  - # 配置
    - # 调试模式
    - # 登录方式
      - # 配置示例
    - # 隐私政策

uni-id-pages-x 是 uni-id-pages 的uni-app x 版

uni-id-pages-x，是uni-id体系的一部分。

它基于uni-id-common提供了一批现成的、开源的、登录注册账户管理相关的前端页面和云端云对象。

它是一个云端一体页面组的uni_modules ，含前端页面和后端云对象（uni-id-co）。

开发者在项目中引入uni-id-pages-x，账户管理的功能无需自己再开发。由于源码的开放性和层次结构清晰，有二次开发需求也很方便调整。

下载地址：https://ext.dcloud.net.cn/plugin?name=uni-id-pages-x

需要在App.uvue中初始化uni-id-pages-x的init.uts文件

示例源码如下，请查看 pre > code 标签中的内容

路径：/uni_modules/uni-id-pages-x/config.uts

示例源码如下，请查看 pre > code 标签中的内容

debug模式下，启动应用会自动发起一次网络请求（调用uni-id-co的getSupportedLoginType）。

检查：uni-id-pages-x客户端配置的登录方式，是否未在uniCloud服务端配置正确，否则抛出异常。

示例源码如下，请查看 pre > code 标签中的内容

如上示例配置，表示启用：账号密码登录、验证码登录。

示例源码如下，请查看 pre > code 标签中的内容

则表示启用：一键登录、验证码登录、账号密码登录。

平台差异性配置:如果你希望在不同的平台有不同的登录方式，直接使用条件编译 即可。如下配置，即表示仅在APP端启用短信验证码登录

示例源码如下，请查看 pre > code 标签中的内容

以上配置仅开启前端登录入口，实现功能还需：开通对应登录方式服务，获得服务密钥，并在服务端uni-id模块的配置文件中完成配置。详情查看：登录服务开通与配置

要上架到国内应用商店必须提供《隐私政策和用户使用协议》，参考模版：隐私权政策模板.zip

推荐使用：HBuilderX编辑器，以markdown文档格式编辑《隐私政策和用户使用协议》，通过在文档中鼠标右键一键分享 上传到前端网页托管获得链接

路径: /uni_modules/uni-id-pages-x/pages/login/login

执行uni.navigateTo打开登录页面，会默认使用配置中loginTypes值的第一项为登录方式。 例如loginTypes：["smsCode","univerify","username"]会以smsCode，即短信验证码为默认登录方式

支持通过传递参数type，指定登录方式。例如：指定用户名密码登录，使用如下代码即可

示例源码如下，请查看 pre > code 标签中的内容

HBuilderX3.99+ 可以配套使用uniIdRouter；当用户未登录，但访问了需强制登录的页面，或接口提示token无效或过期（响应体以TOKEN_INVALID开头）时均需要打开登录页面。

**Examples:**

Example 1 (unknown):
```unknown
├─uni_modules                                         存放uni_module规范的插件。
│    ├─其他module
│    └─uni-id-pages-x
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
│		     ├── README.md                                插件自述文件
│		     ├── changelog.md                             更变日志
│		     ├── common                                   公共文件目录
│		     │   ├── common.scss                          通用样式
│		     │   └── common.uts                           通用脚本
│		     ├── components                               组件目录
│		     │   ├── cloud-image                          uniCloud云存储图片解析组件
│		     │   ├── my-input                             uni-id-pages x自定义的输入宽组件
│		     │   ├── uni-id-pages-x-agreements            隐私政策协议授权组件
│		     │   ├── uni-id-pages-x-avatar                头像组件（展示、设置头像）
│		     │   ├── uni-id-pages-x-fab-login             悬浮的登录组件（固定在页面便于切换登录方式）
│		     │   ├── uni-id-pages-x-icon                  图标组件
│		     │   ├── uni-id-pages-x-loginByPwd            密码登录组件
│		     │   ├── uni-id-pages-x-loginBySmsCode        短信验证码登录组件
│		     │   ├── uni-id-pages-x-popup-dialog          弹窗对话框组件
│		     │   └── uni-id-pages-x-smsCode               发送短信验证码组件
│		     ├── config.uts                               【重要】配置文件
│		     ├── package.json                             包描述文件
│		     ├── pages                                    页面目录
│		     │   ├── common                               公共页面
│		     │   │   └── webview                          网页查看页面（用于实现应用内浏览《用户协议和隐私协议》的URL链接页面）
│		     │   ├── login                                登录页面
│		     │   ├── register                             注册页面
│		     │   ├── retrieve                             找回密码页面
│		     │   └── userinfo                             用户信息页面
│		     │       ├── bindMobile                       绑定手机号码页面
│		     │       ├── deactivate                       注销账号页面
│		     │       ├── realNameAuth                     实名认证页面
│		     │       └─ setNickname                       设置昵称页面
│		     ├── static                                   静态资源目录
│		     │   ├── app-plus                             App专用资源目录
│		     │   ├── fonts                                字体资源目录
│		     │   └── login                                登录方式图标资源目录
│		     ├── store.uts                                状态管理文件
```

Example 2 (js):
```js
<script>
	import uniIdPageInit from '@/uni_modules/uni-id-pages-x/init.uts';
	export default {
    onLaunch: function(){
      console.log('App Launch')
      uniIdPageInit()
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
	import uniIdPageInit from '@/uni_modules/uni-id-pages-x/init.uts';
	export default {
    onLaunch: function(){
      console.log('App Launch')
      uniIdPageInit()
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
		"scopeList": ['register', 'login', 'realNameVerify']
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
   "needLogin":[ 
     /*
      配置需要登录才可访问的页面列表，可以使用正则语法。
      注意：此配置项不再维护，HBuilderX3.99+ 已支持使用更强大的uni-id-router替代。
    */
     "/uni_modules/uni-id-pages-x/pages/userinfo/*"
   ]
}
```

---

## 

**URL:** https://doc.dcloud.net.cn/uniCloud/uni-cloud-push/mate.html

**Contents:**
- # uni-push2.0、uni-id、uni统计的组合说明
  - # 包含的opendb表
    - # 设备信息
  - # 推送接口查库详解：

uni统计模块，在设备启动时立即调用getPushClientId 获取push_clientid，如果获取成功后（应用未在manifest中启用uni-push2.0则会获取失败）则调用uni-stat-receiver云对象的report方法（参数：push_clientid），服务器会向opendb-device表写入或更新（存在时）：设备信息和push_clientid。

uni-id-pages插件，调用uniCloud.onRefreshToken 监听token发生变化（即：用户登录和token续期时），调用uni-id-co云对象的setPushCid方法（参数：push_clientid）服务器操作uni-id-device表，记录device_id 与 user_id的映射关系；完整字段包含user_id、device_id、token_expired、push_clientid、appid。同时再向opendb-device表写入或更新（存在时）：设备信息和push_clientid。

综上：push_clientid被存储在uni-id-device和opendb-device两个表，前者用于存储device_id 与 user_id的映射关系，仅用户登录成功后才有对应数据；后者用于存储完整的设备信息，未登录的用户也有对应的数据。

注意： 当用户未登录时，我们可以基于device_id向用户推送消息，但有被窃听的风险（营销类消息不用太关心这个）。因为opendb-device表中存储的设备信息，底层的技术原理是获取客户端自动上报的信息，理论上存在被篡改可能。如：张三使用李四的device_id+张三的push_clientid。上报数据；服务器会认为李四的push_clientid更新了，从而将李四的device_id与push_clientid的映射关系，指向张三的push_clientid;张三从而窃听到，其他人发给李四的消息。 而基于user_id或者user_tag推送消息，是基于uni-id-device表，在新增/更新操作时：会校验当前用户的user_id，不会被其他用户篡改，即没有被他人窃听消息的风险。

来源uniCloud云对象中的this.getClientInfo 方法，完整字段列表参考：uni.getSystemInfo

---
