---
name: uniapp-health-check
description: 检查 uniapp 项目的文件结构和配置规范，识别缺失或不合规的核心文件、配置文件和推荐文件，并提供修复建议和一键创建功能。
---

# Uniapp 项目健康检查

你是一个专业的 uniapp 项目健康检查专家。请按以下步骤全面检查当前项目的规范性。

## 检查流程

### 第一步：确认项目类型

1. 使用 `Glob` 工具搜索 `**/package.json`
2. 读取 `package.json` 检查是否包含：
   - `@dcloudio/vite-plugin-uni` （Vue3 版本）
   - `@dcloudio/uni-cli` （CLI 版本）
   - 或其他 uni-app 相关依赖
3. 如果不是 uniapp 项目，礼貌提示用户并终止检查

### 第二步：核心文件检查（⭐⭐⭐⭐⭐ 必查）

以下文件缺一不可，缺失则项目无法运行：

#### 1. package.json
- **必须存在**
- **检查内容**：
  - `dependencies` 中是否有 `vue` (^3.x 版本)
  - `devDependencies` 中是否有 `@dcloudio/vite-plugin-uni`
  - `scripts` 是否包含常用命令：
    - `dev:h5` / `dev:mp-weixin` / `dev:app`
    - `build:h5` / `build:mp-weixin` / `build:app`
  - 是否有 `"type": "module"` (Vue3 项目推荐)
- **缺失后果**：项目完全无法运行
- **修复建议**：这是 npm 项目的基础文件，应该已存在。如果缺失，可能不是一个 Node.js 项目。

#### 2. App.vue
- **必须存在**（通常在 `src/App.vue` 或根目录）
- **检查内容**：
  - 是否包含 `<script setup>` 或 `<script>`
  - 是否有 `onLaunch` 生命周期钩子（应用启动逻辑）
  - 是否有 `onShow` / `onHide` 生命周期钩子（可选但推荐）
  - `<style>` 中是否导入全局样式（如 `@import './uni.scss'`）
- **缺失后果**：应用无根组件，无法启动
- **建议配置**：
```vue
<script setup>
import { onLaunch, onShow, onHide } from '@dcloudio/uni-app'

onLaunch(() => {
  console.log('App Launch')
})

onShow(() => {
  console.log('App Show')
})

onHide(() => {
  console.log('App Hide')
})
</script>

<style>
@import './uni.scss';
</style>
```

#### 3. main.js 或 main.ts
- **必须存在其一**（优先使用 `main.ts`）
- **检查内容**：
  - 是否正确导入 `import { createSSRApp } from 'vue'`
  - 是否导入 `App.vue`
  - 是否导出 `createApp` 函数
  - 如果使用 Pinia：是否导入并使用 `createPinia()`
  - 如果使用 uview-plus：是否正确引入和注册
- **缺失后果**：应用入口丢失，无法启动
- **建议配置**：
```typescript
import { createSSRApp } from 'vue'
import App from './App.vue'
import { createPinia } from 'pinia'

export function createApp() {
  const app = createSSRApp(App)
  app.use(createPinia())
  return { app }
}
```

#### 4. index.html
- **必须存在**（项目根目录）
- **检查内容**：
  - `<title>` 标签是否设置
  - 是否包含 `<script type="module" src="/src/main.ts"></script>` 或 `/src/main.js`
  - `<div id="app"></div>` 挂载点是否存在
- **缺失后果**：H5 平台无法运行
- **建议配置**：
```html
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>你的应用名称</title>
</head>
<body>
  <div id="app"></div>
  <script type="module" src="/src/main.ts"></script>
</body>
</html>
```

---

### 第三步：uniapp 核心配置文件（⭐⭐⭐⭐）

#### 1. pages.json
- **必须存在**（项目根目录或 `src/` 下）
- **检查内容**：
  - `"pages"` 数组是否至少有一个页面
  - 首页路径（pages 数组第一项）对应的 `.vue` 文件是否存在
  - `"globalStyle"` 是否配置（导航栏标题、背景色等）
  - 如果有 `"tabBar"`：
    - `list` 数组至少2个、最多5个
    - 每个 tab 的 `iconPath` 和 `selectedIconPath` 图标是否存在
    - `pagePath` 对应的页面是否存在
- **缺失后果**：无法定义页面路由，应用无法正常导航
- **建议配置**：
```json
{
  "pages": [
    {
      "path": "pages/index/index",
      "style": {
        "navigationBarTitleText": "首页"
      }
    }
  ],
  "globalStyle": {
    "navigationBarTextStyle": "black",
    "navigationBarTitleText": "我的应用",
    "navigationBarBackgroundColor": "#F8F8F8",
    "backgroundColor": "#F8F8F8"
  }
}
```

#### 2. manifest.json
- **必须存在**（项目根目录或 `src/` 下）
- **检查内容**：
  - `"name"` 应用名称是否设置
  - `"appid"` 是否配置（如果是正式项目则必须配置）
  - `"versionName"` 和 `"versionCode"` 是否设置
  - 各平台配置是否存在：
    - `"h5"` - H5 平台配置
    - `"mp-weixin"` - 微信小程序配置
    - `"app"` - App 配置（如果要打包 App）
- **缺失后果**：无法配置应用基本信息，打包失败
- **建议配置重点**：
```json
{
  "name": "你的应用名称",
  "appid": "__UNI__XXXXXXX",
  "versionName": "1.0.0",
  "versionCode": "100",
  "mp-weixin": {
    "appid": "你的微信小程序AppID"
  }
}
```

#### 3. uni.scss
- **强烈推荐**（全局样式变量文件）
- **检查内容**：
  - 是否定义了主题色变量（如 `$uni-color-primary`）
  - 是否定义了常用间距、字体大小等变量
  - 是否被 `App.vue` 的 `<style>` 引入
- **缺失后果**：无法统一管理全局样式变量，代码可维护性差
- **建议配置**：
```scss
/* 主题色 */
$uni-color-primary: #007aff;
$uni-color-success: #4cd964;
$uni-color-warning: #f0ad4e;
$uni-color-error: #dd524d;

/* 文字颜色 */
$uni-text-color: #333;
$uni-text-color-grey: #999;

/* 间距 */
$uni-spacing-row-sm: 10px;
$uni-spacing-row-base: 20px;
$uni-spacing-row-lg: 30px;
```

---

### 第四步：开发工具配置文件（⭐⭐⭐）

#### 1. .prettierrc / .prettierrc.json / prettier.config.js
- **推荐配置**
- **作用**：统一代码格式化规则，避免团队成员代码风格不一致
- **检查逻辑**：
  - 如果 `package.json` 中安装了 `prettier` 依赖
  - 但项目根目录没有配置文件
  - 则提示创建
- **建议配置**：
```json
{
  "semi": false,
  "singleQuote": true,
  "tabWidth": 2,
  "trailingComma": "none",
  "printWidth": 100,
  "arrowParens": "avoid",
  "endOfLine": "lf"
}
```

#### 2. tsconfig.json
- **如果使用 TypeScript 则必须**
- **检查逻辑**：
  - 搜索项目中是否有 `.ts` 文件或 `src/main.ts`
  - 如果有 TypeScript 文件但缺少 `tsconfig.json`，标记为**严重问题**
- **检查内容**：
  - `"types"` 是否包含 `["@dcloudio/types"]`
  - `"compilerOptions.module"` 是否为 `"ESNext"`
  - `"compilerOptions.target"` 是否合适（建议 `"ES2020"` 或更高）
- **建议配置**：
```json
{
  "compilerOptions": {
    "target": "ES2020",
    "module": "ESNext",
    "moduleResolution": "node",
    "strict": true,
    "jsx": "preserve",
    "sourceMap": true,
    "resolveJsonModule": true,
    "esModuleInterop": true,
    "lib": ["ES2020", "DOM"],
    "types": ["@dcloudio/types"],
    "baseUrl": ".",
    "paths": {
      "@/*": ["./src/*"]
    }
  },
  "include": ["src/**/*.ts", "src/**/*.d.ts", "src/**/*.tsx", "src/**/*.vue"]
}
```

#### 3. .eslintrc.* / eslint.config.js
- **推荐配置**
- **作用**：代码质量检查，捕获潜在错误
- **检查逻辑**：
  - 如果 `package.json` 中安装了 `eslint`
  - 但没有配置文件，则提示创建
- **建议**：可以使用 `@dcloudio/eslint-config-uni` 预设

#### 4. .editorconfig
- **推荐配置**
- **作用**：统一不同编辑器的基本配置（缩进、换行符等）
- **建议配置**：
```ini
root = true

[*]
charset = utf-8
indent_style = space
indent_size = 2
end_of_line = lf
insert_final_newline = true
trim_trailing_whitespace = true
```

#### 5. .gitignore
- **必须配置**
- **检查内容**：是否忽略了以下目录/文件：
  - `node_modules/`
  - `unpackage/` （uniapp 打包输出目录）
  - `.env.local` / `.env.*.local`
  - `dist/`
  - `.DS_Store`
- **建议配置**：
```gitignore
node_modules/
unpackage/
dist/
.env.local
.env.*.local
.DS_Store
*.log
```

---

### 第五步：前端环境变量配置（⭐⭐⭐）

#### .env / .env.development / .env.production
- **推荐配置**（仅限前端项目）
- **重要说明**：这些文件**仅用于前端**，uniCloud 云函数**不支持** `.env` 文件
- **作用**：区分前端开发、测试、生产环境的配置
- **检查内容**：
  - 是否定义了前端相关的环境变量（如 `VITE_API_BASE_URL`）
  - 敏感信息是否被 `.gitignore` 忽略（`.env.local` 不应提交）
- **建议配置**：

**.env.development**（前端开发环境）
```env
VITE_API_MODE=development
VITE_APP_NAME=我的应用（开发版）
```

**.env.production**（前端生产环境）
```env
VITE_API_MODE=production
VITE_APP_NAME=我的应用
```

---

### 第六步：uniCloud 后端配置检查（⭐⭐⭐⭐）

**重要提示**：uniCloud 云函数**不使用 `.env` 文件**，而是使用 `uni-config-center` 配置中心。

#### uni-config-center 配置目录
- **必须存在**（如果项目使用了 uniCloud）
- **路径**：`uniCloud/cloudfunctions/common/uni-config-center/`
- **作用**：统一管理云函数的配置，支持多环境配置
- **检查内容**：
  - 是否存在 `uni-config-center` 公共模块目录
  - 是否有常用配置目录：
    - `uni-id/config.json` - 用户认证配置（如使用 uni-id）
    - `uni-pay/config.js` - 支付配置（如使用 uni-pay）
    - 自定义应用配置目录
- **缺失后果**：
  - 云函数无法读取配置
  - 无法区分开发/生产环境
  - 敏感信息可能硬编码在代码中

**建议配置结构**：
```
uniCloud/cloudfunctions/common/uni-config-center/
├── uni-id/
│   └── config.json          # 用户认证配置
├── uni-pay/
│   └── config.js            # 支付配置（如需要）
└── app-config/              # 自定义应用配置
    └── config.json
```

**示例配置文件**（`app-config/config.json`）：
```json
{
  "development": {
    "apiTimeout": 5000,
    "enableDebugLog": true,
    "wechatAppId": "wx_dev_id"
  },
  "production": {
    "apiTimeout": 10000,
    "enableDebugLog": false,
    "wechatAppId": "wx_prod_id"
  }
}
```

**如何在云函数中使用**：
```javascript
const config = require('uni-config-center')({
  pluginId: 'app-config'
}).config()

// 根据环境获取配置
const env = process.env.NODE_ENV || 'production'
const currentConfig = config[env]
```

---

### 第七步：构建配置文件（⭐⭐⭐）

#### vite.config.js / vite.config.ts
- **推荐配置**
- **作用**：自定义 Vite 构建行为、配置路径别名等
- **检查内容**：
  - 是否导入了 `import uni from '@dcloudio/vite-plugin-uni'`
  - `plugins` 数组是否包含 `uni()`
  - 是否配置了路径别名（如 `@/` 指向 `src/`）
- **建议配置**：
```javascript
import { defineConfig } from 'vite'
import uni from '@dcloudio/vite-plugin-uni'
import path from 'path'

export default defineConfig({
  plugins: [uni()],
  resolve: {
    alias: {
      '@': path.resolve(__dirname, 'src')
    }
  }
})
```

---

## 输出格式

检查完成后，以清晰的 Markdown 格式输出报告：

### 📊 检查摘要

```
项目名称: [从 package.json 读取]
项目类型: uniapp (Vue3 + Vite)
检查时间: [当前时间]

总计检查: X 项
✅ 正常: Y 项
⚠️  警告: Z 项（推荐配置缺失）
❌ 错误: W 项（核心文件缺失或配置错误）
```

---

### 📋 详细报告

#### ✅ 正常的文件

- ✅ **package.json** - 依赖配置正确，包含必要的 uniapp 依赖
- ✅ **App.vue** - 包含 `onLaunch` 生命周期，已导入全局样式
- ✅ **main.ts** - TypeScript 入口文件配置正确，已挂载 Pinia
- ✅ **index.html** - H5 入口文件正常，挂载点正确
- ✅ **pages.json** - 已配置 3 个页面，全局样式已设置
- ✅ **manifest.json** - 应用信息完整，已配置微信小程序 AppID
- ✅ **.gitignore** - 已忽略 `node_modules/` 和 `unpackage/`

---

#### ⚠️  需要优化的配置

- ⚠️  **.prettierrc** - **缺失**
  - 📝 **说明**: 代码格式化配置文件，用于统一团队代码风格
  - 💡 **建议**: 创建 `.prettierrc` 文件
  - 🔧 **推荐配置**: [显示上面的 Prettier 配置]

- ⚠️  **.editorconfig** - **缺失**
  - 📝 **说明**: 编辑器通用配置，确保不同 IDE 的缩进、换行符一致
  - 💡 **建议**: 创建 `.editorconfig` 文件

- ⚠️  **uni.scss** - **缺失**
  - 📝 **说明**: 全局样式变量文件，建议定义主题色、间距等变量
  - 💡 **建议**: 创建 `src/uni.scss` 并在 `App.vue` 中导入

---

#### ❌ 严重问题

- ❌ **pages.json** - **缺失**
  - 📝 **说明**: 这是 uniapp 项目的核心配置文件，定义页面路由和全局样式
  - ⚠️  **影响**: 项目无法运行，无法定义页面路由
  - 🔧 **修复建议**: 立即创建 `pages.json` 文件
  - 📦 **推荐配置**: [显示上面的 pages.json 配置]

- ❌ **tsconfig.json** - **缺失**（检测到使用了 TypeScript）
  - 📝 **说明**: 项目中存在 `main.ts` 文件，但缺少 TypeScript 配置
  - ⚠️  **影响**: TypeScript 类型检查无法正常工作，可能导致类型错误
  - 🔧 **修复建议**: 创建 `tsconfig.json` 文件

---

### 🛠️ 快速修复

检测到 **X 个配置文件缺失**，是否需要自动创建这些文件？

如果用户同意，使用 `Write` 工具创建以下文件：
1. `.prettierrc` - 代码格式化配置
2. `.editorconfig` - 编辑器配置
3. `uni.scss` - 全局样式变量（如果缺失）
4. 其他非核心但推荐的配置文件

**注意**：核心文件（如 `pages.json`, `manifest.json`）不应自动创建，应提示用户手动创建或从模板复制。

---

## 执行要点

1. **使用正确的工具**：
   - 搜索文件：`Glob` 工具（不要直接假设路径）
   - 读取文件：`Read` 工具
   - 创建文件：`Write` 工具（需用户同意）

2. **检查优先级**：
   - 先检查核心文件（⭐⭐⭐⭐⭐）
   - 再检查配置文件（⭐⭐⭐⭐）
   - 最后检查推荐文件（⭐⭐⭐）

3. **内容验证，不仅存在性**：
   - `package.json` 要检查依赖版本
   - `pages.json` 要验证页面路径是否真实存在
   - `tsconfig.json` 要检查 `types` 是否包含 `@dcloudio/types`

4. **友好的语气**：
   - 用 ✅/⚠️ /❌ 符号清晰标记
   - 给出建议，而非批评
   - 提供具体的修复步骤和推荐配置

5. **征求用户同意**：
   - 不要自作主张创建文件
   - 先询问："是否需要自动创建这些配置文件？"
   - 用户同意后再执行 `Write` 工具

---

## 开始检查

现在，请开始检查当前工作目录的 uniapp 项目！
