---
name: drawio-graph-pipeline
description: 
  Drawio格式、可视化xml文件生成。Drawio图谱处理流水线主控制器。协调逻辑整理、格式转换、美化、元素位置调整四个子skill，将原始Agent输出转换为结构清晰、格式规范、视觉美观的XML文档,可以使用drawio直接打开预览。适用于报告生成、文档整理、内容发布等场景。
keywords: drawio, graph, drawio-graph, 可视化
---

# Drawio Graph Pipeline - 图谱处理流水线  

## 使用场景

当你需要将AI生成的原始内容转换为专业、结构化、可直接发布的Drawio图谱格式时，使用本pipeline。

## 工作流程

### Step 1: 输入分析
- 分析用户提供的原始内容类型和结构
- 识别内容主题、层级关系、关键信息点
- 确定输出目标（Drawio图谱类型、受众、风格）

### Step 2: 逻辑整理（REQUIRED SUB-SKILL）
- **REQUIRED SUB-SKILL:** 使用 logic-organizer skill
- 将原始内容输入 logic-organizer
- 获取层级清晰、逻辑严密的结构化文本

### Step 3: 格式转换（REQUIRED SUB-SKILL）
- **REQUIRED SUB-SKILL:** 使用 drawio-format-adapter skill
- 将逻辑整理后的内容转换为标准XML格式
- 确保标签语义正确、嵌套规范

### Step 4: 美化渲染（REQUIRED SUB-SKILL）
- **REQUIRED SUB-SKILL:** 使用 drawio-xml-beautifier skill
- 为XML添加视觉美化元素（CSS样式、图标、配色）
- 生成可直接预览或导出的最终Drawio图谱XML文件

### Step 5: 元素位置调整（REQUIRED SUB-SKILL）
- **REQUIRED SUB-SKILL:** 使用 drawio-position-adjuster skill
- 调整XML文件中元素的位置，确保布局美观、符合预期

### Step 6: 输出交付
- 提供完整的XML文件
- 说明使用方法和后续编辑建议

## 输入要求

- 原始Agent输出文本（任意格式）
- 可选：目标文档类型（报告/手册/指南/演示文稿）
- 可选：风格偏好（商务/学术/简约/活泼）

## 输出规范

最终输出为`.xml`文件，包含：
- 语义化标签结构
- 内嵌样式定义
- 响应式布局支持