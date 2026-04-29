# everything-drawio-mind

[English](README.md) | [中文](#chinese)

---

<a name="chinese"></a>
# 中文

## 简介

**everything-drawio-mind** 是一个强大的 Draw.io 图表处理管道，能够将 AI 生成的内容转换为专业、结构化且可直接发布的 Draw.io 图表格式。

该项目自动化了从原始 AI 输出到可视化 XML 文档的转换过程，生成的文件可以直接在 draw.io 中打开和预览，适用于报告生成、文档组织和内容发布等场景。

## 功能特性

- **智能逻辑组织**：将非结构化文本重组为清晰的层次结构和严谨逻辑
- **格式转换**：将逻辑化内容转换为标准的 Draw.io XML 格式，确保标签语义正确
- **视觉美化**：应用专业样式、配色方案和视觉效果，创建美观的图表
- **位置调整**：自动调整元素位置，确保布局美观，避免元素干涉
- **多格式支持**：支持流程图、组织结构图、UML 图等多种图表类型

## 架构

该管道由四个协调的子技能组成：

1. **logic-organizer**：内容逻辑组织专家
2. **drawio-format-adapter**：Draw.io XML 格式适配器
3. **drawio-xml-beautifier**：Draw.io XML 图表美化指南
4. **drawio-position-adjuster**：元素位置调整专家

## 安装

### 前置要求

- Node.js (>= 14.x)
- Python (>= 3.8)
- draw.io 或 diagrams.net 用于查看生成的图表
- libxml2-utils 用于 XML 验证（可选但推荐）

### 安装步骤

```bash
# 克隆仓库
git clone https://github.com/smith-source/everything-drawio-mind.git
mv everything-drawio-mind ~/.claude/skills/
```

### XML 验证工具

对于 XML 格式验证，请安装 xmllint：

```bash
# 检查 xmllint 是否已安装（自动化）
bash sub-skills/drawio-format-adapter/scripts/check_format.sh

# 或手动安装
sudo apt-get install libxml2-utils
```

## 使用方法

### 基本使用

使用 `everything-drawio-mind` 技能将内容转换为 Draw.io 图表：

```bash
# 调用技能
/everything-drawio-mind your_question
```

### 工作流程

1. **输入分析**：分析内容的类型和结构
2. **逻辑组织**：将内容组织为清晰的层次结构
3. **格式转换**：转换为标准 XML 格式
4. **美化处理**：应用视觉样式和效果
5. **位置调整**：优化布局和元素位置
6. **输出交付**：接收完整的 XML 文件

### 输入格式

- 原始 Agent 输出文本（任意格式）
- 目标文档类型（可选）：报告/手册/指南/演示文稿
- 样式偏好（可选）：商务/学术/简约/活泼

### 输出规范

最终输出是包含以下内容的 `.xml` 文件：
- 语义化标签结构
- 嵌入式样式定义
- 响应式布局支持

## 示例

### 示例输出图表

以下是由 everything-drawio-mind 生成的一些图表示例：

#### VLA 思维导图
![VLA 思维导图](assets/VLA_Mind_Graph.drawio.png)

#### Gemma 架构图
![Gemma 架构图](assets/gemma_diagram_final.drawio.png)

#### LLM 技术栈
![LLM 技术栈](assets/llm_technology_stack.drawio.svg)

## 文件结构

```
everything-drawio-mind/
├── sub-skills/
│   ├── logic-organizer/
│   │   └── SKILL.md
│   ├── drawio-format-adapter/
│   │   ├── SKILL.md
│   │   └── scripts/
│   │       └── check_format.sh
│   ├── drawio-xml-beautifier/
│   │   └── SKILL.md
│   ├── drawio-position-adjuster/
│   │   └── SKILL.md
│   └── reference/
│       ├── xml-reference.md
│       ├── mermaid-reference.md
│       ├── style-reference.md
│       └── mxfile.xsd
├── SKILL.md
├── README.md
└── README.zh.md
```

## 文档

详细的文档可在每个子技能中找到：

- [逻辑组织器](sub-skills/logic-organizer/SKILL.md) - 内容组织原则
- [格式适配器](sub-skills/drawio-format-adapter/SKILL.md) - XML 格式规范
- [XML 美化器](sub-skills/drawio-xml-beautifier/SKILL.md) - 样式和美化指南
- [位置调整器](sub-skills/drawio-position-adjuster/SKILL.md) - 布局和定位策略

## 支持的图表类型

| 图表类型 | 布局样式 | 推荐方向 |
|---------|---------|----------|
| 流程图 | 层次布局 | 自上而下 |
| 组织结构图 | 树形布局 | 自上而下 |
| 类图 | 网格布局 | 自上而下或从左到右 |
| 状态图 | 环形布局 | 环形方向 |
| 序列图 | 水平布局 | 从左到右 |
| 架构图 | 分层布局 | 自上而下 |

## 最佳实践

1. **输入质量**：提供清晰、结构良好的输入内容以获得最佳结果
2. **样式一致性**：在整个文档中选择一致的样式
3. **元素间距**：确保元素之间有足够的间距以提高可读性
4. **文本包容**：确保所有文本完全包含在元素边界内
5. **连接逻辑**：保持元素之间逻辑连接关系

## 许可证

本项目采用 MIT 许可证 - 详情请参阅 LICENSE 文件。

## 贡献

欢迎贡献！请随时提交 Pull Request。

1. Fork 仓库
2. 创建功能分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m '添加一些很棒的功能'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 打开 Pull Request

## 支持

如需支持，请在 GitHub 上提出问题或联系维护者。

## 致谢

- draw.io / diagrams.net 提供出色的图表平台
- 开源社区的灵感和贡献