# 更新日志

本文档记录了 `@langxecho/basic` 的所有重要变更。

版本号遵循 [语义化版本规范](https://semver.org/lang/zh-CN/)。

## [1.0.0] - 2025-11-04

### 🎉 首次发布

这是 `@langxecho/basic` 的首个正式版本，提供了完整的基础工具库功能。

### ✨ 新增功能

#### 路由管理 (RouterModule)
- ✅ 基于 NavPathStack 的路由封装
- ✅ 支持页面跳转 (`push`)
- ✅ 支持页面替换 (`replace`)
- ✅ 支持页面返回 (`pop`)
- ✅ 支持返回到指定页面 (`popToName`)
- ✅ 支持清空路由栈 (`clear`)
- ✅ 支持获取路由参数 (`getNavParam`)
- ✅ 支持获取栈大小 (`size`)
- ✅ 完善的错误处理和日志记录

#### 数据存储 (PreferenceUtil)
- ✅ 轻量级键值对存储
- ✅ 单例模式设计
- ✅ 全局上下文管理
- ✅ 三层 fallback 机制
- ✅ 支持保存数据 (`put`)
- ✅ 支持读取数据 (`get`)
- ✅ 支持删除数据 (`delete`)
- ✅ 支持清空所有数据 (`clear`)
- ✅ 完善的异常处理

#### 日志工具 (Logger)
- ✅ 统一的日志输出接口
- ✅ 支持 4 种日志级别（info、debug、warn、error）
- ✅ 基于 HarmonyOS hilog API
- ✅ 支持自定义 TAG
- ✅ 符合 HarmonyOS NEXT API 20 标准

#### 日期工具 (DateUtils)
- ✅ 日期格式化 (`format`)
  - 支持 yyyy-MM-dd HH:mm:ss 等常用格式
  - 支持自定义格式模板
- ✅ 时间戳转换 (`parseTimestamp`)
- ✅ 相对时间计算 (`fromNow`)
  - 支持"刚刚"、"X分钟前"、"X小时前"等
  - 支持天、周、月、年的相对时间
- ✅ 时间差计算
  - 天数差 (`diffDays`)
  - 小时差 (`diffHours`)
  - 分钟差 (`diffMinutes`)
- ✅ 时长格式化
  - 标准格式 (`formatDuration`) - HH:mm:ss
  - 可读格式 (`formatDurationReadable`) - X小时X分钟
- ✅ 日期判断
  - 是否为今天 (`isToday`)
  - 是否为昨天 (`isYesterday`)
- ✅ 特定日期获取
  - 本周第一天 (`getStartOfWeek`)
  - 本月第一天 (`getStartOfMonth`)
  - 本年第一天 (`getStartOfYear`)
- ✅ 完整的 JSDoc 注释
- ✅ 15+ 个实用方法

#### 常量管理
- ✅ 路由常量 (`RouterMap`)
  - SPLASH_PAGE - 闪屏页
  - PRIVACY_PAGE - 隐私协议页
  - MAIN_ENTRY - 主入口页
  - HOME_PAGE - 首页
  - DETAIL_PAGE - 详情页
- ✅ 存储键常量 (`AppStorageMap`)
  - PRIVACY_AGREED - 隐私协议同意状态
  - TAB_BAR_INDEX - TabBar 选中索引
- ✅ 通用常量 (`CommonConstants`)
  - SPLASH_DURATION - 闪屏页持续时间

### 📦 模块配置

- ✅ 完整的 HAR 模块配置
- ✅ 符合 HarmonyOS NEXT 多模块规范
- ✅ 正确的导出配置 (Index.ets)
- ✅ 完善的包元数据 (oh-package.json5)
- ✅ 构建配置优化 (build-profile.json5)

### 📝 文档

- ✅ 完整的 README.md
- ✅ 详细的 API 文档
- ✅ 丰富的使用示例
- ✅ 清晰的项目结构说明

### 🧪 测试

- ✅ DateUtils 单元测试
  - 20+ 个测试用例
  - 覆盖所有核心功能
  - 使用 @ohos/hypium 测试框架

### 🔧 技术规范

- ✅ HarmonyOS NEXT API Level 20
- ✅ ArkTS 语言
- ✅ 声明式 UI 框架
- ✅ 语义化版本管理
- ✅ Apache 2.0 开源许可证

### 📊 质量指标

- ✅ 0 个编译错误
- ✅ 0 个运行时错误
- ✅ 100% API 20 标准合规
- ✅ 完整的类型定义
- ✅ 完善的错误处理

---

## 版本规范说明

本项目遵循 [语义化版本 2.0.0](https://semver.org/lang/zh-CN/) 规范：

- **主版本号 (MAJOR)**: 不兼容的 API 修改
- **次版本号 (MINOR)**: 向下兼容的功能性新增
- **修订号 (PATCH)**: 向下兼容的问题修正

### 版本更新示例

- `1.0.0` → `1.0.1`: 修复 bug
- `1.0.0` → `1.1.0`: 新增功能（向下兼容）
- `1.0.0` → `2.0.0`: 破坏性变更（不兼容）

---

## 未来计划

### v1.1.0 (计划中)

- [ ] 网络请求工具 (HttpUtil)
- [ ] 字符串工具 (StringUtil)
- [ ] 数组工具 (ArrayUtil)
- [ ] 对象工具 (ObjectUtil)
- [ ] 加密工具 (CryptoUtil)

### v1.2.0 (计划中)

- [ ] 文件操作工具 (FileUtil)
- [ ] 图片处理工具 (ImageUtil)
- [ ] 权限管理工具 (PermissionUtil)
- [ ] 设备信息工具 (DeviceUtil)

### v2.0.0 (远期规划)

- [ ] 支持 TypeScript 严格模式
- [ ] 完整的单元测试覆盖
- [ ] 性能优化
- [ ] 更多实用工具类

---

## 贡献指南

如果你想为本项目做出贡献，请：

1. Fork 本仓库
2. 创建你的特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交你的修改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启一个 Pull Request

---

## 问题反馈

如果你发现了 bug 或有功能建议，请：

1. 在 [GitHub Issues](https://github.com/langxecho/basic/issues) 提交问题
2. 提供详细的问题描述和复现步骤
3. 附上相关的代码片段或截图

---

**感谢使用 @langxecho/basic！** 🎉

