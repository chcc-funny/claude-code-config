---
name: neumorphism-ui
description: 构建具有 Neumorphism 设计风格的 UI，使用柔和的阴影和微妙的深度
---

# Neumorphism UI Design Skill

专门用于创建 Neumorphism（新拟物化）设计风格的用户界面。这种设计风格以柔和的阴影、微妙的深度效果和极简主义为特色。

## 什么是 Neumorphism

Neumorphism 是一种现代 UI 设计风格，它结合了：
- **柔和的阴影** - 使用多层阴影创造浮雕效果
- **微妙的深度** - 元素看起来像从背景中突出或凹陷
- **单色调色板** - 通常使用相近的颜色值
- **极简设计** - 简洁的布局和最少的装饰

## 核心设计原则

### 1. 颜色规范

**背景色和元素色必须相近**：
- 浅色主题：使用 #E0E5EC 或 #F0F0F3 作为基础色
- 深色主题：使用 #2E3440 或 #1E1E2E 作为基础色
- 元素颜色应该与背景色保持在同一色系

### 2. 阴影系统

**双阴影技术**（创造立体效果）：

**凸起效果（Raised）**：
```css
box-shadow:
  8px 8px 16px rgba(0, 0, 0, 0.1),    /* 右下深色阴影 */
  -8px -8px 16px rgba(255, 255, 255, 0.8);  /* 左上高光 */
```

**凹陷效果（Inset/Pressed）**：
```css
box-shadow:
  inset 4px 4px 8px rgba(0, 0, 0, 0.1),    /* 内部右下阴影 */
  inset -4px -4px 8px rgba(255, 255, 255, 0.8);  /* 内部左上高光 */
```

**深色主题阴影**：
```css
box-shadow:
  8px 8px 16px rgba(0, 0, 0, 0.4),
  -8px -8px 16px rgba(255, 255, 255, 0.05);
```

### 3. 边框圆角

- **小组件**：`border-radius: 12px - 16px`
- **卡片**：`border-radius: 20px - 30px`
- **按钮**：`border-radius: 15px - 20px`
- **图标按钮（圆形）**：`border-radius: 50%`

### 4. 渐变增强（可选）

添加微妙的渐变可以增强 3D 效果：
```css
background: linear-gradient(145deg, #FFFFFF, #E0E5EC);
```

## Tailwind CSS 实现

### 基础配置

在 `tailwind.config.js` 中添加自定义阴影：

```javascript
module.exports = {
  theme: {
    extend: {
      boxShadow: {
        'neu-sm': '4px 4px 8px rgba(0, 0, 0, 0.1), -4px -4px 8px rgba(255, 255, 255, 0.8)',
        'neu-md': '8px 8px 16px rgba(0, 0, 0, 0.1), -8px -8px 16px rgba(255, 255, 255, 0.8)',
        'neu-lg': '12px 12px 24px rgba(0, 0, 0, 0.1), -12px -12px 24px rgba(255, 255, 255, 0.8)',
        'neu-inset': 'inset 4px 4px 8px rgba(0, 0, 0, 0.1), inset -4px -4px 8px rgba(255, 255, 255, 0.8)',
        'neu-dark-sm': '4px 4px 8px rgba(0, 0, 0, 0.4), -4px -4px 8px rgba(255, 255, 255, 0.05)',
        'neu-dark-md': '8px 8px 16px rgba(0, 0, 0, 0.4), -8px -8px 16px rgba(255, 255, 255, 0.05)',
      },
      colors: {
        'neu-light': '#E0E5EC',
        'neu-dark': '#2E3440',
      }
    }
  }
}
```

### 常用组件类

**按钮（凸起）**：
```html
<button class="px-6 py-3 bg-neu-light text-gray-700 rounded-2xl shadow-neu-md hover:shadow-neu-lg transition-shadow duration-300">
  Click Me
</button>
```

**卡片**：
```html
<div class="p-8 bg-neu-light rounded-3xl shadow-neu-md">
  <!-- 卡片内容 -->
</div>
```

**输入框（凹陷）**：
```html
<input class="px-4 py-3 bg-neu-light text-gray-700 rounded-xl shadow-neu-inset focus:outline-none" />
```

**图标按钮（圆形）**：
```html
<button class="w-12 h-12 bg-neu-light rounded-full shadow-neu-sm hover:shadow-neu-md transition-shadow duration-300 flex items-center justify-center">
  <svg><!-- icon --></svg>
</button>
```

## 完整示例

### HTML + Tailwind CSS

```html
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Neumorphism UI</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <script>
    tailwind.config = {
      theme: {
        extend: {
          boxShadow: {
            'neu-sm': '4px 4px 8px rgba(0, 0, 0, 0.1), -4px -4px 8px rgba(255, 255, 255, 0.8)',
            'neu-md': '8px 8px 16px rgba(0, 0, 0, 0.1), -8px -8px 16px rgba(255, 255, 255, 0.8)',
            'neu-lg': '12px 12px 24px rgba(0, 0, 0, 0.1), -12px -12px 24px rgba(255, 255, 255, 0.8)',
            'neu-inset': 'inset 4px 4px 8px rgba(0, 0, 0, 0.1), inset -4px -4px 8px rgba(255, 255, 255, 0.8)',
          }
        }
      }
    }
  </script>
</head>
<body class="bg-[#E0E5EC] min-h-screen flex items-center justify-center p-8">
  <div class="max-w-md w-full p-8 bg-[#E0E5EC] rounded-3xl shadow-neu-md space-y-6">
    <!-- 标题 -->
    <h1 class="text-3xl font-bold text-gray-700 text-center">Neumorphism</h1>

    <!-- 输入框 -->
    <div class="space-y-4">
      <input
        type="text"
        placeholder="Username"
        class="w-full px-4 py-3 bg-[#E0E5EC] text-gray-700 rounded-xl shadow-neu-inset focus:outline-none"
      />
      <input
        type="password"
        placeholder="Password"
        class="w-full px-4 py-3 bg-[#E0E5EC] text-gray-700 rounded-xl shadow-neu-inset focus:outline-none"
      />
    </div>

    <!-- 按钮 -->
    <button class="w-full px-6 py-3 bg-[#E0E5EC] text-gray-700 font-semibold rounded-2xl shadow-neu-md hover:shadow-neu-lg active:shadow-neu-inset transition-shadow duration-200">
      Login
    </button>

    <!-- 图标按钮组 -->
    <div class="flex justify-center gap-4 pt-4">
      <button class="w-12 h-12 bg-[#E0E5EC] rounded-full shadow-neu-sm hover:shadow-neu-md transition-shadow duration-200 flex items-center justify-center">
        <span class="text-xl">🏠</span>
      </button>
      <button class="w-12 h-12 bg-[#E0E5EC] rounded-full shadow-neu-sm hover:shadow-neu-md transition-shadow duration-200 flex items-center justify-center">
        <span class="text-xl">🔔</span>
      </button>
      <button class="w-12 h-12 bg-[#E0E5EC] rounded-full shadow-neu-sm hover:shadow-neu-md transition-shadow duration-200 flex items-center justify-center">
        <span class="text-xl">⚙️</span>
      </button>
    </div>
  </div>
</body>
</html>
```

## React + Tailwind 组件

```jsx
// NeuButton.jsx
export const NeuButton = ({ children, onClick, className = "" }) => {
  return (
    <button
      onClick={onClick}
      className={`px-6 py-3 bg-neu-light text-gray-700 rounded-2xl shadow-neu-md hover:shadow-neu-lg active:shadow-neu-inset transition-shadow duration-200 font-medium ${className}`}
    >
      {children}
    </button>
  );
};

// NeuCard.jsx
export const NeuCard = ({ children, className = "" }) => {
  return (
    <div className={`p-6 bg-neu-light rounded-3xl shadow-neu-md ${className}`}>
      {children}
    </div>
  );
};

// NeuInput.jsx
export const NeuInput = ({ type = "text", placeholder, value, onChange, className = "" }) => {
  return (
    <input
      type={type}
      placeholder={placeholder}
      value={value}
      onChange={onChange}
      className={`px-4 py-3 bg-neu-light text-gray-700 rounded-xl shadow-neu-inset focus:outline-none w-full ${className}`}
    />
  );
};
```

## 设计注意事项

### ✅ 推荐做法

1. **使用单一色调** - 保持背景和元素颜色在同一色系
2. **适度使用** - 不要过度使用阴影效果，会造成视觉疲劳
3. **保持间距** - 元素之间留有足够的空白空间
4. **渐进交互** - 使用 hover 和 active 状态增强交互感
5. **无障碍设计** - 确保文字和背景有足够的对比度

### ❌ 避免错误

1. **对比度不足** - Neumorphism 容易出现可读性问题，确保文字清晰
2. **过多嵌套** - 不要在凹陷元素内再放凹陷元素
3. **移动端使用** - 在小屏幕上阴影效果可能不明显，谨慎使用
4. **混合风格** - 不要与其他强烈的设计风格（如玻璃态）混用
5. **忽略性能** - 复杂阴影可能影响性能，注意优化

## 可访问性增强

虽然 Neumorphism 美观，但需要注意无障碍性：

```html
<!-- 添加边框增强可见性 -->
<button class="... border border-gray-300/30">
  Click Me
</button>

<!-- 确保文字对比度 -->
<p class="text-gray-800 font-medium">
  确保文字足够深色，便于阅读
</p>

<!-- 为交互元素添加 focus 样式 -->
<button class="... focus:ring-2 focus:ring-blue-500 focus:outline-none">
  Accessible Button
</button>
```

## 深色主题

```html
<body class="bg-[#2E3440] min-h-screen">
  <div class="p-8 bg-[#2E3440] rounded-3xl shadow-neu-dark-md">
    <button class="px-6 py-3 bg-[#2E3440] text-gray-200 rounded-2xl shadow-neu-dark-md hover:shadow-neu-dark-lg transition-shadow duration-200">
      Dark Mode Button
    </button>
  </div>
</body>
```

## 使用场景

**✅ 适合使用 Neumorphism 的场景**：
- 音乐播放器界面
- 智能家居控制面板
- 设置/配置页面
- 登录/注册表单
- 计算器应用
- 天气应用

**❌ 不适合的场景**：
- 内容密集的页面（如新闻网站）
- 需要高对比度的应用
- 复杂的数据仪表板
- 电商产品列表页

## 快速开始模板

当用户请求创建 Neumorphism UI 时，使用上面的完整示例作为起点，然后根据具体需求调整：

1. **确认主题** - 浅色还是深色
2. **选择组件** - 按钮、卡片、输入框等
3. **调整参数** - 圆角大小、阴影强度
4. **测试可访问性** - 确保对比度和可读性
5. **优化交互** - 添加 hover/active 状态

---

**记住**：Neumorphism 的核心是**微妙和克制**。少即是多！
