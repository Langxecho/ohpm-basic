# 📦 HAR 包发布前检查清单

## ✅ 必需文件检查

### 1. 核心配置文件

- [x] **oh-package.json5** - 包元数据配置
  - [x] name: `@langxecho/basic`
  - [x] version: `1.0.0`
  - [x] description: 已填写
  - [x] main: `Index.ets`
  - [x] author: `langxecho`
  - [x] license: `Apache-2.0`
  - [x] keywords: 已添加 10 个关键词
  - [x] repository: 已配置
  - [x] homepage: 已配置
  - [x] bugs: 已配置
  - [x] engines: `harmonyos >= 5.0.0`
  - [x] files: 已配置打包文件列表

### 2. 文档文件

- [x] **README.md** - 项目说明文档（✅ 非空）
  - [x] 项目简介
  - [x] 安装说明
  - [x] 使用指南
  - [x] API 文档
  - [x] 系统要求
  - [x] 项目结构
  - [x] 许可证信息
  - [x] 作者信息

- [x] **CHANGELOG.md** - 版本变更日志（✅ 非空）
  - [x] v1.0.0 版本说明
  - [x] 新增功能列表
  - [x] 版本规范说明
  - [x] 未来计划

- [x] **LICENSE** - 开源许可证文件
  - [x] Apache License 2.0 完整文本
  - [x] Copyright 信息

### 3. 代码文件

- [x] **Index.ets** - 模块入口文件
  - [x] 导出 Logger
  - [x] 导出 RouterModule
  - [x] 导出 PreferenceUtil
  - [x] 导出 DateUtils
  - [x] 导出 CommonEnums

- [x] **BuildProfile.ets** - 构建配置文件

- [x] **src/** - 源代码目录
  - [x] utils/RouterModule.ets
  - [x] utils/PreferenceUtil.ets
  - [x] utils/Logger.ets
  - [x] utils/DateUtils.ets
  - [x] constants/CommonEnums.ets

### 4. 构建配置

- [x] **build-profile.json5** - 构建配置
  - [x] apiType: `stageMode`
  - [x] 混淆配置
  - [x] targets 配置

- [x] **consumer-rules.txt** - 混淆消费规则
- [x] **obfuscation-rules.txt** - 混淆规则

---

## 📋 版本号检查

- [x] 版本号格式: `1.0.0` ✅
- [x] 遵循语义化版本规范 (Semantic Versioning 2.0.0)
  - 主版本号: 1 (首次发布)
  - 次版本号: 0
  - 修订号: 0

---

## 🔍 代码质量检查

### 编译检查

```bash
# 清理缓存
hvigor clean

# 编译检查
hvigor build

# 预期结果: 0 个错误
```

- [ ] 编译成功，无错误
- [ ] 无警告信息
- [ ] 无类型错误

### 导出检查

- [x] Index.ets 导出所有公共 API
- [x] src/main/ets/index.ets 导出配置正确
- [x] 所有工具类可正常导入

### 测试检查

```bash
# 运行单元测试
hvigor test
```

- [x] DateUtils 测试通过 (20+ 测试用例)
- [ ] 其他工具类测试（可选）

---

## 📦 打包文件检查

### files 字段配置

确保 `oh-package.json5` 中的 `files` 字段包含：

```json5
"files": [
  "Index.ets",           // ✅ 模块入口
  "BuildProfile.ets",    // ✅ 构建配置
  "src/**/*",            // ✅ 源代码
  "README.md",           // ✅ 说明文档
  "CHANGELOG.md",        // ✅ 变更日志
  "LICENSE",             // ✅ 许可证
  "build-profile.json5", // ✅ 构建配置
  "consumer-rules.txt",  // ✅ 混淆规则
  "obfuscation-rules.txt" // ✅ 混淆规则
]
```

### 排除文件

确保以下文件/目录不会被打包：

- [ ] `/node_modules` - 已在 .gitignore
- [ ] `/oh_modules` - 已在 .gitignore
- [ ] `/build` - 已在 .gitignore
- [ ] `/.preview` - 已在 .gitignore
- [ ] `/.test` - 已在 .gitignore

---

## 🔐 安全检查

- [x] 无敏感信息（密钥、密码等）
- [x] 无个人隐私信息
- [x] 无内部 URL 或 IP 地址
- [ ] 代码已进行安全审查

---

## 📝 文档完整性检查

### README.md

- [x] 项目名称和徽章
- [x] 简介和功能列表
- [x] 安装说明（本地 + OHPM）
- [x] 使用示例（所有工具类）
- [x] API 文档表格
- [x] 系统要求
- [x] 项目结构
- [x] 开发说明
- [x] 贡献指南
- [x] 许可证信息
- [x] 作者信息
- [x] 更新日志链接

### CHANGELOG.md

- [x] 版本号和日期
- [x] 新增功能详细列表
- [x] 版本规范说明
- [x] 未来计划
- [x] 贡献指南
- [x] 问题反馈方式

---

## 🌐 发布信息配置

### 需要修改的信息

在发布前，请根据实际情况修改以下信息：

#### oh-package.json5

```json5
{
  "name": "@your_org/basic",        // 修改为你的组织名
  "repository": "https://github.com/your_username/basic.git",  // 修改为实际仓库
  "homepage": "https://github.com/your_username/basic",        // 修改为实际主页
  "bugs": {
    "url": "https://github.com/your_username/basic/issues",   // 修改为实际 Issues 页面
    "email": "your_email@example.com"  // 修改为实际邮箱
  }
}
```

#### README.md

- [ ] 修改作者信息
  - GitHub 链接
  - Email 地址
- [ ] 修改仓库链接
- [ ] 添加实际的徽章链接

#### LICENSE

- [x] Copyright 年份: 2025
- [ ] Copyright 所有者: 修改为实际所有者

---

## 🚀 发布步骤

### 1. 本地测试

```bash
# 清理缓存
hvigor clean

# 编译
hvigor build

# 运行测试
hvigor test
```

### 2. 版本管理

```bash
# 提交所有更改
git add .
git commit -m "chore: prepare for v1.0.0 release"

# 创建版本标签
git tag -a v1.0.0 -m "Release version 1.0.0"

# 推送到远程仓库
git push origin main
git push origin v1.0.0
```

### 3. 发布到 OHPM

```bash
# 登录 OHPM
ohpm login

# 发布包
ohpm publish

# 或指定 registry
ohpm publish --registry https://ohpm.openharmony.cn
```

### 4. 发布后验证

```bash
# 搜索包
ohpm search @langxecho/basic

# 查看包信息
ohpm info @langxecho/basic

# 测试安装
ohpm install @langxecho/basic
```

---

## ✅ 最终检查清单

发布前请确认：

- [ ] 所有必需文件已创建且非空
- [ ] oh-package.json5 配置完整
- [ ] 版本号符合语义化规范
- [ ] 代码编译成功，无错误
- [ ] 单元测试通过
- [ ] 文档完整且准确
- [ ] 无敏感信息
- [ ] 已修改个人/组织信息
- [ ] Git 仓库已推送
- [ ] 已创建版本标签

---

## 📊 发布后工作

### 1. 监控

- [ ] 检查包是否在 OHPM 上可见
- [ ] 验证安装是否正常
- [ ] 检查文档显示是否正确

### 2. 推广

- [ ] 在 HarmonyOS 开发者社区发布
- [ ] 在 GitHub 添加 Release 说明
- [ ] 更新项目主页

### 3. 维护

- [ ] 关注 Issues 和反馈
- [ ] 及时修复 bug
- [ ] 规划下一版本功能

---

## 🎯 常见问题

### Q: 发布失败，提示 README.md 为空？
A: 确保 README.md 文件有实际内容，不能只有空行。

### Q: 发布失败，提示 CHANGELOG.md 为空？
A: 确保 CHANGELOG.md 文件有实际内容，至少包含一个版本记录。

### Q: 包名冲突？
A: 修改 `oh-package.json5` 中的 `name` 字段，使用你的组织名。

### Q: 如何更新版本？
A: 修改 `oh-package.json5` 中的 `version` 字段，并更新 `CHANGELOG.md`。

---

**准备就绪！祝发布顺利！** 🎉

