# @langxecho/basic

[![HarmonyOS](https://img.shields.io/badge/HarmonyOS-NEXT-blue)](https://developer.huawei.com/consumer/cn/harmonyos/)
[![API](https://img.shields.io/badge/API-20+-brightgreen.svg)](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/introduction-0000001820999641)
[![License](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](https://opensource.org/licenses/Apache-2.0)

> HarmonyOS NEXT 基础工具库 - 提供路由、存储、日志、日期等常用工具类

## 📦 简介

`@langxecho/basic` 是一个为 HarmonyOS NEXT 应用开发设计的基础工具库（HAR 模块），提供了一系列开箱即用的工具类，帮助开发者快速构建高质量的鸿蒙应用。

### ✨ 核心功能

- 🧭 **路由管理** - 基于 NavPathStack 的统一路由封装
- 💾 **数据存储** - 轻量级本地数据持久化工具
- 📝 **日志系统** - 统一的日志输出接口
- 📅 **日期工具** - 强大的日期格式化和计算功能
- 🎯 **常量管理** - 应用级常量和枚举定义

## 🚀 安装

### 方式一：本地依赖（推荐用于开发）

在你的模块 `oh-package.json5` 中添加：

```json5
{
  "dependencies": {
    "@langxecho/basic": "file:../../common/basic"
  }
}
```

### 方式二：OHPM 仓库（发布后）

```bash
ohpm install @langxecho/basic
```

或在 `oh-package.json5` 中添加：

```json5
{
  "dependencies": {
    "@langxecho/basic": "^1.0.0"
  }
}
```

## 📖 使用指南

### 1. 路由管理 (RouterModule)

基于 HarmonyOS NEXT 的 NavPathStack 封装的路由工具。

```typescript
import { RouterModule, RouterMap } from '@langxecho/basic';

// 页面跳转
RouterModule.push('DetailPage', { id: 1, title: '详情' });

// 页面替换
RouterModule.replace(RouterMap.MAIN_ENTRY);

// 页面返回
RouterModule.pop();

// 返回到指定页面
RouterModule.popToName('HomePage');

// 获取路由参数
const params = RouterModule.getNavParam<Record<string, Object>>('DetailPage');

// 清空路由栈
RouterModule.clear();

// 获取栈大小
const size = RouterModule.size();
```

### 2. 数据存储 (PreferenceUtil)

轻量级键值对存储工具，支持应用数据持久化。

```typescript
import { PreferenceUtil } from '@langxecho/basic';

// 初始化（在 EntryAbility.onCreate 中调用）
PreferenceUtil.initContext(this.context);

// 获取实例
const preference = PreferenceUtil.getInstance();

// 保存数据
preference.put('username', 'John');
preference.put('isLogin', 'true');

// 读取数据
const username = preference.get('username', '');
const isLogin = preference.get('isLogin', 'false');

// 删除数据
preference.delete('username');

// 清空所有数据
preference.clear();
```

### 3. 日志工具 (Logger)

统一的日志输出接口，支持不同日志级别。

```typescript
import { Logger } from '@langxecho/basic';

const TAG = '[MyComponent]';

// 信息日志
Logger.info(TAG, 'Application started');

// 调试日志
Logger.debug(TAG, 'Debug information');

// 警告日志
Logger.warn(TAG, 'Warning message');

// 错误日志
Logger.error(TAG, 'Error occurred');
```

### 4. 日期工具 (DateUtils)

强大的日期处理工具，支持格式化、相对时间、时间差计算等。

```typescript
import { DateUtils } from '@langxecho/basic';

// 日期格式化
const date = new Date('2025-11-01 15:30:45');
DateUtils.format(date, 'yyyy-MM-dd HH:mm:ss'); // "2025-11-01 15:30:45"
DateUtils.format(date, 'yyyy年MM月dd日');      // "2025年11月01日"

// 时间戳转换
const timestamp = 1730462400000;
const dateObj = DateUtils.parseTimestamp(timestamp);

// 相对时间（多久之前）
DateUtils.fromNow(new Date(Date.now() - 60000));      // "1分钟前"
DateUtils.fromNow(new Date(Date.now() - 3600000));    // "1小时前"
DateUtils.fromNow(new Date(Date.now() - 86400000));   // "1天前"

// 时间差计算
const start = new Date('2025-11-01');
const end = new Date('2025-11-10');
DateUtils.diffDays(start, end);    // 9
DateUtils.diffHours(start, end);   // 216
DateUtils.diffMinutes(start, end); // 12960

// 时长格式化
DateUtils.formatDuration(3661);           // "01:01:01"
DateUtils.formatDurationReadable(3661);   // "1小时1分钟"

// 日期判断
DateUtils.isToday(new Date());                        // true
DateUtils.isYesterday(new Date(Date.now() - 86400000)); // true

// 获取特定日期
DateUtils.getStartOfWeek();   // 本周周一 00:00:00
DateUtils.getStartOfMonth();  // 本月第一天 00:00:00
DateUtils.getStartOfYear();   // 本年第一天 00:00:00
```

### 5. 常量管理

```typescript
import { RouterMap, AppStorageMap, CommonConstants } from '@langxecho/basic';

// 路由常量
RouterMap.SPLASH_PAGE
RouterMap.PRIVACY_PAGE
RouterMap.MAIN_ENTRY

// 存储键常量
AppStorageMap.PRIVACY_AGREED
AppStorageMap.TAB_BAR_INDEX

// 通用常量
CommonConstants.SPLASH_DURATION
```

## 🎯 API 文档

### RouterModule

| 方法 | 参数 | 返回值 | 说明 |
|------|------|--------|------|
| `getStack()` | - | `NavPathStack` | 获取路由栈实例 |
| `push()` | `url, param?, onPop?, animated?` | `void` | 跳转到指定页面 |
| `replace()` | `url, param?` | `void` | 替换当前页面 |
| `pop()` | `result?, animated?` | `void` | 返回上一页 |
| `popToName()` | `name, animated?` | `void` | 返回到指定页面 |
| `clear()` | `animated?` | `void` | 清空路由栈 |
| `getNavParam<T>()` | `url` | `T \| undefined` | 获取路由参数 |
| `size()` | - | `number` | 获取栈大小 |

### PreferenceUtil

| 方法 | 参数 | 返回值 | 说明 |
|------|------|--------|------|
| `initContext()` | `context` | `void` | 初始化上下文（必须） |
| `getInstance()` | - | `PreferenceUtil` | 获取单例实例 |
| `put()` | `key, value` | `void` | 保存数据 |
| `get()` | `key, defaultValue` | `string` | 读取数据 |
| `delete()` | `key` | `void` | 删除数据 |
| `clear()` | - | `void` | 清空所有数据 |

### Logger

| 方法 | 参数 | 返回值 | 说明 |
|------|------|--------|------|
| `info()` | `tag, message` | `void` | 输出信息日志 |
| `debug()` | `tag, message` | `void` | 输出调试日志 |
| `warn()` | `tag, message` | `void` | 输出警告日志 |
| `error()` | `tag, message` | `void` | 输出错误日志 |

### DateUtils

详细 API 请参考源码注释，包含 15+ 个实用方法。

## 📋 系统要求

- **HarmonyOS**: >= 5.0.0 (API Level 20+)
- **DevEco Studio**: >= 5.0.0
- **SDK**: HarmonyOS NEXT SDK 6.0.0(20)

## 🔧 开发

### 项目结构

```
common/basic/
├── Index.ets                    # 模块入口
├── src/
│   ├── main/
│   │   └── ets/
│   │       ├── utils/           # 工具类
│   │       │   ├── RouterModule.ets
│   │       │   ├── PreferenceUtil.ets
│   │       │   ├── Logger.ets
│   │       │   └── DateUtils.ets
│   │       ├── constants/       # 常量定义
│   │       │   └── CommonEnums.ets
│   │       └── index.ets        # 内部导出
│   └── test/                    # 单元测试
│       └── DateUtils.test.ets
├── oh-package.json5             # 包配置
├── build-profile.json5          # 构建配置
├── README.md                    # 说明文档
├── CHANGELOG.md                 # 变更日志
└── LICENSE                      # 开源许可证
```

### 运行测试

```bash
# 运行单元测试
hvigor test
```

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

## 📄 许可证

本项目采用 [Apache License 2.0](LICENSE) 开源许可证。

## 👨‍💻 作者

**langxecho**

- GitHub: [@langxecho](https://github.com/langxecho)
- Email: your_email@example.com

## 🙏 致谢

感谢 HarmonyOS 开发者社区的支持！

## 📝 更新日志

详见 [CHANGELOG.md](CHANGELOG.md)

---

**如果这个项目对你有帮助，请给个 ⭐️ Star 支持一下！**

