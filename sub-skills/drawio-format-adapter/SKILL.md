---
name: drawio-format-adapter
description: draw.io XML 格式适配器。将逻辑整理后的内容转换为标准XML格式，确保标签语义正确、嵌套规范。
---


# draw.io (diagrams.net) XML 格式详细说明文档

本文档详细说明 draw.io XML 文件的结构、语法规则及使用方法，便于开发人员理解和使用 draw.io 的 XML 格式进行图形的程序化生成与修改。

---

# 一、XML文件结构定义

## 1.1 文件整体结构

draw.io XML 文件采用层次化结构，从根元素到最底层图形元素形成完整的树形结构：

```xml
<?xml version="1.0" encoding="UTF-8"?>
<mxfile>
  <diagram name="Page-1" id="diagram-id">
    <mxGraphModel
      dx="1422"
      dy="762"
      grid="1"
      gridSize="10"
      guides="1"
      tooltips="1"
      connect="1"
      arrows="1"
      fold="1"
      page="1"
      pageScale="1"
      pageWidth="827"
      pageHeight="1169"
      math="0"
      shadow="0"
    >
      <root>
        <mxCell id="0" />
        <mxCell id="1" parent="0" />
        <!-- 图形元素定义 -->
      </root>
    </mxGraphModel>
  </diagram>
</mxfile>
```

## 1.2 根元素 mxfile

**定义**：XML 文档的根元素，包含一个或多个 diagram 元素。

**属性说明**：

| 属性名 | 数据类型 | 是否必需 | 说明 | 默认值 |
|--------|----------|----------|------|--------|
| version | string | 否 | 文件格式版本 | 无 |
| host | string | 否 | 创建该文件的应用程序 | 无 |
| modified | string | 否 | 最后修改时间（ISO 8601格式） | 无 |
| agent | string | 否 | 创建该文件的客户端信息 | 无 |
| etag | string | 否 | 实体标签，用于缓存控制 | 无 |
| type | string | 否 | 文件类型标识 | 无 |

**示例**：
```xml
<mxfile host="app.diagrams.net" modified="2024-01-15T08:30:00.000Z" agent="5.0" version="21.0.0" etag="abc123" type="device">
```

## 1.3 diagram 元素

**定义**：表示一个独立的绘图页面，一个 mxfile 可以包含多个 diagram 元素。

**属性说明**：

| 属性名 | 数据类型 | 是否必需 | 说明 | 默认值 |
|--------|----------|----------|------|--------|
| name | string | 是 | 页面名称，显示在页面标签上 | "Page-1" |
| id | string | 是 | 页面唯一标识符 | 自动生成 |

**子元素**：
- `mxGraphModel`：包含实际的图形数据（必需且唯一）

**多页面示例**：
```xml
<mxfile>
  <diagram name="架构图" id="page1">
    <mxGraphModel>...</mxGraphModel>
  </diagram>
  <diagram name="流程图" id="page2">
    <mxGraphModel>...</mxGraphModel>
  </diagram>
</mxfile>
```

## 1.4 mxGraphModel 元素

**定义**：图形模型的核心容器，定义画布的全局属性和坐标系统。

**属性说明**：

| 属性名 | 数据类型 | 取值范围 | 默认值 | 说明 |
|--------|----------|----------|--------|------|
| dx | number | 任意数值 | 1422 | 视图水平偏移量（像素） |
| dy | number | 任意数值 | 762 | 视图垂直偏移量（像素） |
| grid | boolean | 0, 1 | 1 | 是否显示网格 |
| gridSize | number | > 0 | 10 | 网格大小（像素） |
| guides | boolean | 0, 1 | 1 | 是否显示对齐辅助线 |
| tooltips | boolean | 0, 1 | 1 | 是否启用工具提示 |
| connect | boolean | 0, 1 | 1 | 是否启用连接功能 |
| arrows | boolean | 0, 1 | 1 | 是否显示箭头 |
| fold | boolean | 0, 1 | 1 | 是否启用折叠功能 |
| page | boolean | 0, 1 | 1 | 是否显示页面边界 |
| pageScale | number | > 0 | 1 | 页面缩放比例 |
| pageWidth | number | > 0 | 827 | 页面宽度（像素，A4纸约827px） |
| pageHeight | number | > 0 | 1169 | 页面高度（像素，A4纸约1169px） |
| math | boolean | 0, 1 | 0 | 是否启用数学排版（LaTeX支持） |
| shadow | boolean | 0, 1 | 0 | 是否显示阴影效果 |

**子元素**：
- `root`：包含所有图形元素的根容器（必需且唯一）

## 1.5 root 元素

**定义**：所有图形元素的容器，采用扁平化存储结构。

**子元素**：
- 第0层：`mxCell id="0"` - 根节点，无实际图形意义
- 第1层：`mxCell id="1" parent="0"` - 默认父容器，所有顶层元素的父节点
- 其他层：实际的图形元素（节点和边）

**结构示例**：
```xml
<root>
  <mxCell id="0" />
  <mxCell id="1" parent="0" />
  <!-- 以下为用户创建的图形元素 -->
  <mxCell id="2" vertex="1" parent="1">...</mxCell>
  <mxCell id="3" vertex="1" parent="1">...</mxCell>
  <mxCell id="4" edge="1" parent="1" source="2" target="3">...</mxCell>
</root>
```

---

# 二、核心元素属性说明

## 2.1 mxCell 元素

**定义**：mxCell 是 draw.io 中最基本的图形单元，所有可见图形（包括节点、边、分组）都是 mxCell 的实例。

**属性说明**：

### 2.1.1 通用属性

| 属性名 | 数据类型 | 是否必需 | 取值范围 | 默认值 | 说明 |
|--------|----------|----------|----------|--------|------|
| id | string | 是 | 唯一字符串 | 无 | 元素唯一标识符，在整个文档中必须唯一 |
| value | string | 否 | 任意文本 | "" | 显示文本内容，支持 HTML 实体编码 |
| style | string | 否 | 样式字符串 | "" | 样式定义，多个键值对用分号分隔 |
| parent | string | 是 | 父元素ID | 无 | 父元素ID，决定元素层级关系 |
| visible | boolean | 否 | 0, 1 | 1 | 是否可见 |
| collapsed | boolean | 否 | 0, 1 | 0 | 是否折叠（用于分组） |
| connectable | boolean | 否 | 0, 1 | 1 | 是否可连接 |
| source | string | 条件必需 | 节点ID | 无 | 边的源节点ID（仅边需要） |
| target | string | 条件必需 | 节点ID | 无 | 边的目标节点ID（仅边需要） |
| edge | boolean | 条件必需 | 0, 1 | 0 | 标记为边（边必需） |
| vertex | boolean | 条件必需 | 0, 1 | 0 | 标记为节点（节点必需） |
| placeholde | boolean | 否 | 0, 1 | 0 | 是否使用占位符 |

### 2.1.2 节点特有属性（vertex="1"）

| 属性名 | 数据类型 | 说明 |
|--------|----------|------|
| vertex | boolean | 必须设置为 1，标识这是一个节点 |

### 2.1.3 边特有属性（edge="1"）

| 属性名 | 数据类型 | 是否必需 | 说明 |
|--------|----------|----------|------|
| edge | boolean | 是 | 必须设置为 1，标识这是一条边 |
| source | string | 是 | 源节点ID |
| target | string | 是 | 目标节点ID |
| value | string | 否 | 边上的标签文本 |

## 2.2 mxGeometry 元素

**定义**：定义图形元素的几何位置和尺寸信息。

**属性说明**：

### 2.2.1 节点几何属性

| 属性名 | 数据类型 | 是否必需 | 取值范围 | 默认值 | 说明 |
|--------|----------|----------|----------|--------|------|
| x | number | 否 | 任意数值 | 0 | 元素左上角 X 坐标（像素） |
| y | number | 否 | 任意数值 | 0 | 元素左上角 Y 坐标（像素） |
| width | number | 否 | ≥ 0 | 0 | 元素宽度（像素） |
| height | number | 否 | ≥ 0 | 0 | 元素高度（像素） |
| as | string | 是 | "geometry" | 无 | 固定值，标识这是几何信息 |
| relative | boolean | 否 | 0, 1 | 0 | 是否使用相对坐标 |

### 2.2.2 边几何属性

| 属性名 | 数据类型 | 是否必需 | 取值范围 | 默认值 | 说明 |
|--------|----------|----------|----------|--------|------|
| relative | boolean | 是 | 0, 1 | 1 | 边必须使用相对坐标（设为1） |
| as | string | 是 | "geometry" | 无 | 固定值 |

**边的 mxGeometry 子元素**：

| 子元素 | 说明 |
|--------|------|
| mxPoint (as="sourcePoint") | 源点坐标（当连接点不在节点中心时使用） |
| mxPoint (as="targetPoint") | 目标点坐标 |
| mxPoint (as="offset") | 标签偏移量 |
| Array (as="points") | 路径点数组，定义折线路径 |

**边几何示例**：
```xml
<mxGeometry relative="1" as="geometry">
  <Array as="points">
    <mxPoint x="200" y="150"/>
    <mxPoint x="300" y="150"/>
  </Array>
</mxGeometry>
```

### 2.2.3 mxPoint 元素

**定义**：表示二维坐标点。

**属性说明**：

| 属性名 | 数据类型 | 是否必需 | 说明 |
|--------|----------|----------|------|
| x | number | 是 | X 坐标 |
| y | number | 是 | Y 坐标 |
| as | string | 条件必需 | 用途标识（sourcePoint/targetPoint/offset） |

## 2.3 Array 元素

**定义**：用于存储边的路径点数组。

**属性说明**：

| 属性名 | 数据类型 | 是否必需 | 说明 |
|--------|----------|----------|------|
| as | string | 是 | 固定值 "points" |

**子元素**：
- 多个 `mxPoint` 元素，定义折线路径的各个转折点

---

# 三、常用图形元素的XML表示

## 3.1 基本形状

### 3.1.1 矩形（Rectangle）

```xml
<mxCell id="rect1" value="矩形" vertex="1" parent="1">
  <mxGeometry x="100" y="100" width="120" height="60" as="geometry"/>
</mxCell>
```

**样式增强**：
```xml
<mxCell id="rect1" value="圆角矩形" vertex="1" parent="1" 
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;">
  <mxGeometry x="100" y="100" width="120" height="60" as="geometry"/>
</mxCell>
```

### 3.1.2 椭圆（Ellipse）

```xml
<mxCell id="ellipse1" value="椭圆" vertex="1" parent="1"
  style="ellipse;whiteSpace=wrap;html=1;fillColor=#d5e8d4;strokeColor=#82b366;">
  <mxGeometry x="300" y="100" width="120" height="80" as="geometry"/>
</mxCell>
```

### 3.1.3 圆形（Circle）

```xml
<mxCell id="circle1" value="圆形" vertex="1" parent="1"
  style="ellipse;whiteSpace=wrap;html=1;aspect=fixed;fillColor=#f8cecc;strokeColor=#b85450;">
  <mxGeometry x="500" y="100" width="80" height="80" as="geometry"/>
</mxCell>
```

**关键样式**：`aspect=fixed` 保持宽高比为1:1

### 3.1.4 菱形（Diamond/Rhombus）

```xml
<mxCell id="diamond1" value="菱形" vertex="1" parent="1"
  style="rhombus;whiteSpace=wrap;html=1;fillColor=#fff2cc;strokeColor=#d6b656;">
  <mxGeometry x="100" y="250" width="100" height="100" as="geometry"/>
</mxCell>
```

### 3.1.5 圆柱体（Cylinder）

```xml
<mxCell id="cylinder1" value="数据库" vertex="1" parent="1"
  style="shape=cylinder3;whiteSpace=wrap;html=1;boundedLbl=1;backgroundOutline=1;size=15;fillColor=#e1d5e7;strokeColor=#9673a6;">
  <mxGeometry x="300" y="250" width="100" height="80" as="geometry"/>
</mxCell>
```

### 3.1.6 云形（Cloud）

```xml
<mxCell id="cloud1" value="云端" vertex="1" parent="1"
  style="ellipse;shape=cloud;whiteSpace=wrap;html=1;fillColor=#f5f5f5;strokeColor=#666666;">
  <mxGeometry x="500" y="250" width="120" height="80" as="geometry"/>
</mxCell>
```

### 3.1.7 文档/页面（Document）

```xml
<mxCell id="doc1" value="文档" vertex="1" parent="1"
  style="shape=note;whiteSpace=wrap;html=1;backgroundOutline=1;darkOpacity=0.05;fillColor=#ffff88;strokeColor=#36393d;">
  <mxGeometry x="100" y="400" width="80" height="100" as="geometry"/>
</mxCell>
```

### 3.1.8 数据存储（Data Storage）

```xml
<mxCell id="storage1" value="数据存储" vertex="1" parent="1"
  style="shape=partialRectangle;whiteSpace=wrap;html=1;left=0;right=0;fillColor=none;strokeColor=#666666;">
  <mxGeometry x="300" y="400" width="100" height="60" as="geometry"/>
</mxCell>
```

## 3.2 连接线（边）

### 3.2.1 直线连接

```xml
<mxCell id="edge1" edge="1" parent="1" source="rect1" target="ellipse1">
  <mxGeometry relative="1" as="geometry"/>
</mxCell>
```

### 3.2.2 带箭头的连接

```xml
<mxCell id="edge2" value="标签" edge="1" parent="1" source="rect1" target="ellipse1"
  style="endArrow=classic;html=1;strokeColor=#666666;fontColor=#666666;">
  <mxGeometry relative="1" as="geometry"/>
</mxCell>
```

### 3.2.3 虚线连接

```xml
<mxCell id="edge3" edge="1" parent="1" source="rect1" target="circle1"
  style="dashed=1;endArrow=none;html=1;strokeColor=#999999;">
  <mxGeometry relative="1" as="geometry"/>
</mxCell>
```

### 3.2.4 折线连接（带路径点）

```xml
<mxCell id="edge4" edge="1" parent="1" source="rect1" target="diamond1"
  style="edgeStyle=orthogonalEdgeStyle;rounded=0;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#666666;">
  <mxGeometry relative="1" as="geometry">
    <Array as="points">
      <mxPoint x="200" y="300"/>
      <mxPoint x="250" y="300"/>
    </Array>
  </mxGeometry>
</mxCell>
```

### 3.2.5 双向箭头

```xml
<mxCell id="edge5" edge="1" parent="1" source="node1" target="node2"
  style="startArrow=classic;startFill=1;endArrow=classic;endFill=1;html=1;strokeColor=#666666;">
  <mxGeometry relative="1" as="geometry"/>
</mxCell>
```

### 3.2.6 带标签的边（标签位置调整）

```xml
<mxCell id="edge6" value="关系说明" edge="1" parent="1" source="node1" target="node2"
  style="endArrow=classic;html=1;strokeColor=#666666;fontColor=#333333;">
  <mxGeometry relative="1" as="geometry">
    <mxPoint as="offset" x="0" y="-20"/>
  </mxGeometry>
</mxCell>
```

## 3.3 泳道图元素

### 3.3.1 泳道容器

```xml
<mxCell id="swimlane1" value="泳道标题" vertex="1" parent="1"
  style="swimlane;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;startSize=30;">
  <mxGeometry x="100" y="100" width="600" height="200" as="geometry"/>
</mxCell>
```

### 3.3.2 垂直泳道

```xml
<mxCell id="swimlane2" value="垂直泳道" vertex="1" parent="1"
  style="swimlane;whiteSpace=wrap;html=1;fillColor=#d5e8d4;strokeColor=#82b366;horizontal=0;startSize=30;">
  <mxGeometry x="100" y="350" width="200" height="300" as="geometry"/>
</mxCell>
```

**关键样式**：`horizontal=0` 表示垂直方向

## 3.4 UML 元素

### 3.4.1 UML 类图

```xml
<!-- 类节点 -->
<mxCell id="class1" value="&lt;b&gt;ClassName&lt;/b&gt;&#xa;- attribute: Type&#xa;+ method(): ReturnType" 
  vertex="1" parent="1"
  style="swimlane;fontStyle=1;align=center;verticalAlign=top;childLayout=stackLayout;horizontal=1;startSize=26;horizontalStack=0;resizeParent=1;resizeParentMax=0;resizeLast=0;collapsible=1;marginBottom=0;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;">
  <mxGeometry x="100" y="100" width="160" height="100" as="geometry"/>
</mxCell>
```

### 3.4.2 UML 接口

```xml
<mxCell id="interface1" value="&lt;b&gt;&amp;lt;&amp;lt;interface&amp;gt;&amp;gt;&lt;/b&gt;&#xa;&lt;b&gt;InterfaceName&lt;/b&gt;&#xa;+ method(): void" 
  vertex="1" parent="1"
  style="swimlane;fontStyle=1;align=center;verticalAlign=top;childLayout=stackLayout;horizontal=1;startSize=40;horizontalStack=0;resizeParent=1;resizeParentMax=0;resizeLast=0;collapsible=1;marginBottom=0;whiteSpace=wrap;html=1;fillColor=#fff2cc;strokeColor=#d6b656;">
  <mxGeometry x="350" y="100" width="160" height="100" as="geometry"/>
</mxCell>
```

### 3.4.3 UML 继承关系（空心三角箭头）

```xml
<mxCell id="inheritance1" edge="1" parent="1" source="class1" target="class2"
  style="endArrow=block;endFill=0;endSize=12;html=1;strokeColor=#666666;">
  <mxGeometry relative="1" as="geometry"/>
</mxCell>
```

### 3.4.4 UML 实现关系（虚线空心三角）

```xml
<mxCell id="realization1" edge="1" parent="1" source="class1" target="interface1"
  style="dashed=1;endArrow=block;endFill=0;endSize=12;html=1;strokeColor=#666666;">
  <mxGeometry relative="1" as="geometry"/>
</mxCell>
```

### 3.4.5 UML 关联关系

```xml
<mxCell id="association1" edge="1" parent="1" source="class1" target="class2"
  style="endArrow=none;startArrow=diamond;startFill=0;endFill=0;strokeColor=#666666;html=1;">
  <mxGeometry relative="1" as="geometry"/>
</mxCell>
```

### 3.4.6 UML 组合关系（实心菱形）

```xml
<mxCell id="composition1" edge="1" parent="1" source="class1" target="class2"
  style="endArrow=none;startArrow=diamond;startFill=1;endFill=0;strokeColor=#666666;html=1;">
  <mxGeometry relative="1" as="geometry"/>
</mxCell>
```

## 3.5 流程图元素

### 3.5.1 开始/结束节点（圆角矩形）

```xml
<mxCell id="start1" value="开始" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#d5e8d4;strokeColor=#82b366;arcSize=50;">
  <mxGeometry x="100" y="100" width="80" height="40" as="geometry"/>
</mxCell>
```

**关键样式**：`arcSize=50` 创建椭圆形状

### 3.5.2 处理节点（矩形）

```xml
<mxCell id="process1" value="处理步骤" vertex="1" parent="1"
  style="rounded=0;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;">
  <mxGeometry x="250" y="100" width="120" height="60" as="geometry"/>
</mxCell>
```

### 3.5.3 判断节点（菱形）

```xml
<mxCell id="decision1" value="判断?" vertex="1" parent="1"
  style="rhombus;whiteSpace=wrap;html=1;fillColor=#fff2cc;strokeColor=#d6b656;">
  <mxGeometry x="450" y="90" width="80" height="80" as="geometry"/>
</mxCell>
```

### 3.5.4 输入/输出节点（平行四边形）

```xml
<mxCell id="io1" value="输入/输出" vertex="1" parent="1"
  style="shape=parallelogram;perimeter=parallelogramPerimeter;whiteSpace=wrap;html=1;fixedSize=1;fillColor=#e1d5e7;strokeColor=#9673a6;">
  <mxGeometry x="250" y="220" width="120" height="60" as="geometry"/>
</mxCell>
```

---

# 四、样式定义（style属性）详解

## 4.1 样式语法规则

### 4.1.1 基本格式

样式属性是一个分号分隔的键值对字符串：

```
key1=value1;key2=value2;key3=value3;
```

**规则说明**：
1. 每个键值对以分号 `;` 结尾
2. 键名和值之间用等号 `=` 连接
3. 键名区分大小写
4. 值可以是字符串、数字或布尔值（0/1）
5. 最后一个键值对后的分号可以省略，但建议保留

### 4.1.2 样式继承与覆盖

- 子元素继承父元素的样式
- 后定义的样式覆盖先定义的相同样式
- 使用 `;` 分隔多个样式定义

## 4.2 常用样式键值对

### 4.2.1 形状样式（Shape Styles）

| 样式键 | 取值 | 说明 | 示例 |
|--------|------|------|------|
| shape | rectangle, ellipse, rhombus, cloud, cylinder3, note, parallelogram, etc. | 基本形状 | `shape=ellipse` |
| rounded | 0, 1 | 是否圆角 | `rounded=1` |
| arcSize | 0-100 | 圆角弧度百分比 | `arcSize=20` |
| aspect | fixed, variable | 固定或可变宽高比 | `aspect=fixed` |
| direction | north, south, east, west | 方向（用于箭头形状） | `direction=north` |

### 4.2.2 填充样式（Fill Styles）

| 样式键 | 取值 | 说明 | 示例 |
|--------|------|------|------|
| fillColor | #RRGGBB, none | 填充颜色 | `fillColor=#dae8fc` |
| fillOpacity | 0-100 | 填充不透明度 | `fillOpacity=50` |
| gradientColor | #RRGGBB | 渐变结束颜色 | `gradientColor=#ffffff` |
| gradientDirection | north, south, east, west | 渐变方向 | `gradientDirection=south` |
| glass | 0, 1 | 玻璃效果 | `glass=1` |
| shadow | 0, 1 | 阴影效果 | `shadow=1` |

### 4.2.3 边框样式（Stroke Styles）

| 样式键 | 取值 | 说明 | 示例 |
|--------|------|------|------|
| strokeColor | #RRGGBB, none | 边框颜色 | `strokeColor=#6c8ebf` |
| strokeWidth | number | 边框宽度（像素） | `strokeWidth=2` |
| dashed | 0, 1 | 是否虚线 | `dashed=1` |
| dashPattern | pattern | 虚线模式 | `dashPattern=1 1` |
| rounded | 0, 1 | 圆角连接 | `rounded=1` |
| linecap | flat, square, round | 线端样式 | `linecap=round` |
| linejoin | miter, round, bevel | 连接样式 | `linejoin=round` |

### 4.2.4 文本样式（Text Styles）

| 样式键 | 取值 | 说明 | 示例 |
|--------|------|------|------|
| fontColor | #RRGGBB | 字体颜色 | `fontColor=#333333` |
| fontSize | number | 字体大小（像素） | `fontSize=14` |
| fontFamily | font name | 字体族 | `fontFamily=Arial` |
| fontStyle | 0-7 | 字体样式（1=粗体,2=斜体,4=下划线） | `fontStyle=1` |
| align | left, center, right | 水平对齐 | `align=center` |
| verticalAlign | top, middle, bottom | 垂直对齐 | `verticalAlign=middle` |
| whiteSpace | wrap, nowrap | 文本换行 | `whiteSpace=wrap` |
| html | 0, 1 | 支持HTML标签 | `html=1` |
| labelBackgroundColor | #RRGGBB | 标签背景色 | `labelBackgroundColor=#ffffff` |
| labelBorderColor | #RRGGBB | 标签边框色 | `labelBorderColor=#cccccc` |

### 4.2.5 边/箭头样式（Edge Styles）

| 样式键 | 取值 | 说明 | 示例 |
|--------|------|------|------|
| endArrow | none, classic, block, open, oval, diamond | 终点箭头样式 | `endArrow=classic` |
| endFill | 0, 1 | 终点箭头是否填充 | `endFill=1` |
| endSize | number | 终点箭头大小 | `endSize=12` |
| startArrow | none, classic, block, open, oval, diamond | 起点箭头样式 | `startArrow=classic` |
| startFill | 0, 1 | 起点箭头是否填充 | `startFill=0` |
| startSize | number | 起点箭头大小 | `startSize=12` |
| edgeStyle | orthogonalEdgeStyle, entityRelationEdgeStyle, elbowEdgeStyle, etc. | 边路由样式 | `edgeStyle=orthogonalEdgeStyle` |
| curved | 0, 1 | 是否曲线 | `curved=1` |
| jumpStyle | none, arc, gap, sharp | 交叉跳跃样式 | `jumpStyle=arc` |
| jumpSize | number | 交叉跳跃大小 | `jumpSize=8` |

### 4.2.6 连接点样式（Connection Styles）

| 样式键 | 取值 | 说明 | 示例 |
|--------|------|------|------|
| sourcePerimeterSpacing | number | 源点周长间距 | `sourcePerimeterSpacing=5` |
| targetPerimeterSpacing | number | 目标点周长间距 | `targetPerimeterSpacing=5` |
| entryX | 0-1 | 入口X位置（相对） | `entryX=0.5` |
| entryY | 0-1 | 入口Y位置（相对） | `entryY=0` |
| exitX | 0-1 | 出口X位置（相对） | `exitX=1` |
| exitY | 0-1 | 出口Y位置（相对） | `exitY=0.5` |
| entryDx | number | 入口X偏移 | `entryDx=0` |
| entryDy | number | 入口Y偏移 | `entryDy=0` |
| exitDx | number | 出口X偏移 | `exitDx=0` |
| exitDy | number | 出口Y偏移 | `exitDy=0` |

### 4.2.7 容器/分组样式（Container Styles）

| 样式键 | 取值 | 说明 | 示例 |
|--------|------|------|------|
| container | 0, 1 | 是否为容器 | `container=1` |
| collapsible | 0, 1 | 是否可折叠 | `collapsible=1` |
| foldable | 0, 1 | 是否可折叠 | `foldable=1` |
| startSize | number | 标题栏大小 | `startSize=30` |
| horizontal | 0, 1 | 水平/垂直布局 | `horizontal=1` |
| swimlaneFillColor | #RRGGBB | 泳道填充色 | `swimlaneFillColor=#f5f5f5` |

### 4.2.8 图片样式（Image Styles）

| 样式键 | 取值 | 说明 | 示例 |
|--------|------|------|------|
| shape | image | 图片形状 | `shape=image` |
| image | URL | 图片地址 | `image=https://example.com/icon.png` |
| imageAspect | 0, 1 | 保持图片比例 | `imageAspect=1` |
| imageBackground | #RRGGBB | 图片背景色 | `imageBackground=#ffffff` |
| imageBorder | #RRGGBB | 图片边框色 | `imageBorder=#cccccc` |

## 4.3 样式组合示例

### 4.3.1 标准按钮样式

```
rounded=1;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;fontColor=#333333;fontSize=14;fontStyle=1;shadow=1;
```

### 4.3.2 警告标签样式

```
rounded=1;whiteSpace=wrap;html=1;fillColor=#f8cecc;strokeColor=#b85450;fontColor=#b85450;fontStyle=1;
```

### 4.3.3 虚线反馈连接

```
dashed=1;dashPattern=1 1;endArrow=classic;endFill=1;strokeColor=#999999;strokeWidth=1;
```

### 4.3.4 泳道标题样式

```
swimlane;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;startSize=30;fontStyle=1;
```

---

# 五、特殊功能实现方式

## 5.1 分组（Grouping）

### 5.1.1 基本概念

分组是将多个元素组织在一起，可以统一移动、缩放和折叠。

### 5.1.2 分组结构

```xml
<!-- 分组容器 -->
<mxCell id="group1" value="分组标题" vertex="1" parent="1"
  style="group;fillColor=none;strokeColor=default;verticalAlign=top;fontStyle=1;"
  connectable="0" collapsible="1">
  <mxGeometry x="100" y="100" width="300" height="200" as="geometry"/>
</mxCell>

<!-- 分组内的子元素，parent指向分组 -->
<mxCell id="child1" value="子元素1" vertex="1" parent="group1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#dae8fc;">
  <mxGeometry x="20" y="40" width="100" height="60" as="geometry"/>
</mxCell>

<mxCell id="child2" value="子元素2" vertex="1" parent="group1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#d5e8d4;">
  <mxGeometry x="160" y="40" width="100" height="60" as="geometry"/>
</mxCell>
```

**关键点**：
- 分组容器使用 `style="group"`
- 子元素的 `parent` 属性指向分组容器的 ID
- 子元素的几何坐标是相对于分组的

### 5.1.3 泳道分组

```xml
<!-- 泳道容器 -->
<mxCell id="swimlane1" value="泳道1" vertex="1" parent="1"
  style="swimlane;horizontal=0;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;startSize=40;">
  <mxGeometry x="100" y="100" width="200" height="400" as="geometry"/>
</mxCell>

<!-- 泳道内的元素 -->
<mxCell id="node1" value="节点1" vertex="1" parent="swimlane1"
  style="rounded=1;whiteSpace=wrap;html=1;">
  <mxGeometry x="50" y="50" width="100" height="60" as="geometry"/>
</mxCell>
```

## 5.2 折叠（Folding）

### 5.2.1 可折叠容器

```xml
<mxCell id="foldable1" value="可折叠容器" vertex="1" parent="1"
  style="swimlane;whiteSpace=wrap;html=1;fillColor=#fff2cc;strokeColor=#d6b656;startSize=30;collapsible=1;"
  collapsed="0">
  <mxGeometry x="100" y="100" width="200" height="150" as="geometry"/>
</mxCell>
```

**属性说明**：
- `collapsible=1`：启用折叠功能
- `collapsed="0"`：初始展开状态（0=展开，1=折叠）
- `startSize`：折叠后保留的标题栏大小

### 5.2.2 树形结构折叠

```xml
<!-- 父节点 -->
<mxCell id="parent1" value="父节点" vertex="1" parent="1"
  style="ellipse;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;treeFolding=1;treeMoving=1;">
  <mxGeometry x="300" y="100" width="100" height="60" as="geometry"/>
</mxCell>

<!-- 子节点 -->
<mxCell id="child1" value="子节点1" vertex="1" parent="1"
  style="ellipse;whiteSpace=wrap;html=1;fillColor=#d5e8d4;strokeColor=#82b366;">
  <mxGeometry x="200" y="200" width="80" height="50" as="geometry"/>
</mxCell>

<!-- 连接边 -->
<mxCell id="edge1" edge="1" parent="1" source="parent1" target="child1"
  style="edgeStyle=entityRelationEdgeStyle;rounded=0;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#666666;">
  <mxGeometry relative="1" as="geometry"/>
</mxCell>
```

## 5.3 超链接（Hyperlinks）

### 5.3.1 链接到外部URL

```xml
<mxCell id="link1" value="点击访问" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;fontColor=#0000FF;underline=1;"
  link="https://www.example.com">
  <mxGeometry x="100" y="100" width="120" height="40" as="geometry"/>
</mxCell>
```

**属性说明**：
- `link`：目标URL或内部页面引用
- `fontColor=#0000FF` 和 `underline=1`：视觉提示这是链接

### 5.3.2 链接到页面内元素

```xml
<mxCell id="link2" value="跳转到节点" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#d5e8d4;strokeColor=#82b366;"
  link="data:action/json,{&quot;actions&quot;:[{&quot;open&quot;:{&quot;target&quot;:&quot;targetNode&quot;}}]}">
  <mxGeometry x="300" y="100" width="120" height="40" as="geometry"/>
</mxCell>
```

### 5.3.3 链接到另一页面

```xml
<mxCell id="pageLink" value="转到页面2" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#e1d5e7;strokeColor=#9673a6;"
  link="data:page/id,page2">
  <mxGeometry x="500" y="100" width="120" height="40" as="geometry"/>
</mxCell>
```

## 5.4 工具提示（Tooltips）

### 5.4.1 简单工具提示

```xml
<mxCell id="tooltip1" value="悬停查看" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;"
  tooltip="这是详细的工具提示信息">
  <mxGeometry x="100" y="200" width="120" height="40" as="geometry"/>
</mxCell>
```

### 5.4.2 HTML工具提示

```xml
<mxCell id="tooltip2" value="HTML提示" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#fff2cc;strokeColor=#d6b656;"
  tooltip="&lt;b&gt;标题&lt;/b&gt;&lt;br&gt;详细说明&lt;br&gt;&lt;i&gt;斜体文本&lt;/i&gt;">
  <mxGeometry x="300" y="200" width="120" height="40" as="geometry"/>
</mxCell>
```

## 5.5 占位符（Placeholders）

占位符允许在文本中使用 `%propertyName%` 语法引用元素的属性值。

### 5.5.1 启用占位符

```xml
<mxCell id="placeholder1" value="名称: %name%" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;"
  placeholders="1"
  name="示例名称">
  <mxGeometry x="100" y="300" width="150" height="60" as="geometry"/>
</mxCell>
```

**说明**：
- `placeholders="1"`：启用占位符解析
- `name="示例名称"`：自定义属性，可在 value 中通过 `%name%` 引用
- 显示结果：`名称: 示例名称`

### 5.5.2 系统占位符

| 占位符 | 说明 |
|--------|------|
| %id% | 元素ID |
| %value% | 元素值 |
| %parent% | 父元素ID |
| %source% | 源元素ID（仅边） |
| %target% | 目标元素ID（仅边） |

## 5.6 约束和连接点（Connection Constraints）

### 5.6.1 自定义连接点

```xml
<mxCell id="node1" value="自定义连接点" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;"
  connectable="1">
  <mxGeometry x="100" y="400" width="120" height="80" as="geometry"/>
  <Array as="points">
    <Object x="0.5" y="0"/>    <!-- 顶部中点 -->
    <Object x="1" y="0.5"/>    <!-- 右侧中点 -->
    <Object x="0.5" y="1"/>    <!-- 底部中点 -->
    <Object x="0" y="0.5"/>    <!-- 左侧中点 -->
  </Array>
</mxCell>
```

### 5.6.2 边的连接点控制

```xml
<mxCell id="edge1" edge="1" parent="1" source="node1" target="node2"
  style="endArrow=classic;html=1;strokeColor=#666666;exitX=1;exitY=0.5;entryX=0;entryY=0.5;">
  <mxGeometry relative="1" as="geometry"/>
</mxCell>
```

**说明**：
- `exitX=1;exitY=0.5`：从源节点右侧中点出发
- `entryX=0;entryY=0.5`：从目标节点左侧中点进入

## 5.7 图层（Layers）

### 5.7.1 创建图层

```xml
<!-- 图层容器 -->
<mxCell id="layer1" value="背景层" vertex="1" parent="0"
  style="locked=1;"
  visible="1">
  <mxGeometry x="0" y="0" width="0" height="0" as="geometry"/>
</mxCell>

<!-- 默认图层 -->
<mxCell id="1" parent="0"/>

<!-- 背景层中的元素 -->
<mxCell id="bg1" value="" vertex="1" parent="layer1"
  style="rounded=0;whiteSpace=wrap;html=1;fillColor=#f5f5f5;strokeColor=none;">
  <mxGeometry x="0" y="0" width="827" height="1169" as="geometry"/>
</mxCell>
```

---

# 六、完整XML示例

## 示例1：简单流程图
'assets/example_01.xml'

## 示例2：复杂系统架构图
'assets/example_02.xml'

## 示例3：组织结构图
'assets/example_03.xml'

## 示例4：UML类图
'assets/example_04.xml'

## 示例5：网络拓扑图
'assets/example_05.xml'

---

# 七、XML与界面操作对应关系及导入导出

## 7.1 XML与界面操作对应关系

### 7.1.1 基本元素对应

| 界面操作 | XML元素 | 属性变化 |
|----------|---------|----------|
| 插入矩形 | mxCell | vertex="1", style包含shape=rectangle |
| 插入椭圆 | mxCell | vertex="1", style包含ellipse |
| 绘制连接线 | mxCell | edge="1", source/target指向节点ID |
| 添加文本 | mxCell | value属性存储文本内容 |
| 移动元素 | mxGeometry | x/y坐标变化 |
| 调整大小 | mxGeometry | width/height变化 |
| 设置颜色 | style | fillColor/strokeColor变化 |
| 分组操作 | parent属性 | 子元素parent指向分组ID |

### 7.1.2 样式对应

| 界面设置 | style属性 | 示例值 |
|----------|-----------|--------|
| 填充颜色 | fillColor | #dae8fc, #FF0000 |
| 边框颜色 | strokeColor | #6c8ebf, none |
| 边框宽度 | strokeWidth | 1, 2, 3 |
| 字体大小 | fontSize | 12, 14, 16 |
| 字体颜色 | fontColor | #333333 |
| 圆角程度 | arcSize | 10, 20, 50 |
| 阴影效果 | shadow | 0, 1 |

### 7.1.3 高级功能对应

| 界面功能 | XML实现方式 |
|----------|-------------|
| 折叠/展开 | collapsed属性，collapsible=1样式 |
| 超链接 | link属性 |
| 工具提示 | tooltip属性 |
| 占位符 | placeholders="1" + 自定义属性 |
| 图层 | 不同的parent容器 |
| 对齐辅助线 | guides=1 (mxGraphModel属性) |
| 网格 | grid=1, gridSize=10 |

## 7.2 导入导出注意事项

### 7.2.1 导入XML到draw.io

**方式1：直接打开**
1. 将XML保存为 `.drawio` 或 `.xml` 文件
2. 在 draw.io 中选择 "文件" → "打开"
3. 选择保存的XML文件

**方式2：从文本导入**
1. 在 draw.io 中选择 "调整图形" → "插入" → "高级" → "CSV"
2. 或使用 "文件" → "导入自" → "设备"

**方式3：拖拽导入**
直接将XML文件拖拽到 draw.io 编辑器中

### 7.2.2 从draw.io导出XML

**方式1：保存为文件**
1. "文件" → "另存为"
2. 选择位置保存为 `.drawio` 文件

**方式2：导出为XML**
1. "文件" → "导出为" → "XML"
2. 选择压缩或未压缩格式

**方式3：查看源代码**
1. "其他" → "编辑绘图" → "源代码"
2. 直接复制XML内容

### 7.2.3 注意事项

#### 1. ID唯一性
- 所有 mxCell 元素的 id 必须在整个文档中唯一
- 建议ID格式：前缀+数字（如 node1, edge1, group1）
- 避免使用特殊字符和空格

#### 2. 父级关系
- 根节点 id="0" 和默认容器 id="1" 必须存在
- 所有图形元素的 parent 应指向 "1" 或其他有效容器
- 错误的 parent 会导致元素不可见或位置异常

#### 3. 编码问题
- XML文件应使用 UTF-8 编码
- 特殊字符（如 <, >, &）应使用 HTML 实体编码
- 换行符使用 `&#xa;` 表示

#### 4. 坐标系统
- 坐标原点 (0,0) 在左上角
- X轴向右增加，Y轴向下增加
- 单位是像素

#### 5. 样式语法
- 样式字符串以分号分隔
- 布尔值使用 0 和 1
- 颜色使用 #RRGGBB 格式

#### 6. 兼容性
- 不同版本的 draw.io 可能支持不同的样式属性
- 建议测试导入后的显示效果
- 复杂图形可能在不同版本间有差异

#### 7. 压缩格式
- draw.io 支持压缩的XML格式（base64编码）
- 压缩格式文件更小，但不可读
- 程序化生成建议使用未压缩格式

### 7.2.4 程序化生成建议

#### 最佳实践

1. **模板化生成**
```python
# 伪代码示例
def create_node(id, value, x, y, width, height, style):
    return f'''<mxCell id="{id}" value="{value}" vertex="1" parent="1" style="{style}">
  <mxGeometry x="{x}" y="{y}" width="{width}" height="{height}" as="geometry"/>
</mxCell>'''
```

2. **ID管理**
- 使用计数器或UUID生成唯一ID
- 维护ID映射表用于创建边

3. **样式管理**
- 预定义样式模板
- 使用样式继承减少重复

4. **验证检查**
- 检查所有ID是否唯一
- 验证parent引用是否有效
- 确保几何属性为非负数

5. **版本声明**
- 在 mxfile 元素中包含版本信息
- 注明生成工具和日期

---

# 八、其他组织格式

## 8.1 内容放置注意事项

- **一个条目如果没有线与之相连，则为孤儿条目。孤儿条目仅能作为注释或者说明出现，不能作为内容主体。**

- **线与线之间不能交叉。**

- **条目与条目之间不能交叉或者重叠。**

- **线不能穿过条目。**


# 九、附录：常用颜色参考

## 9.1 标准颜色

| 颜色名称 | 十六进制 | 用途建议 |
|----------|----------|----------|
| 浅蓝 | #dae8fc | 通用节点、服务 |
| 深蓝 | #6c8ebf | 边框、强调 |
| 浅绿 | #d5e8d4 | 成功、正常状态 |
| 深绿 | #82b366 | 边框、确认 |
| 浅黄 | #fff2cc | 警告、注意 |
| 深黄 | #d6b656 | 边框、警告 |
| 浅红 | #f8cecc | 错误、危险 |
| 深红 | #b85450 | 边框、错误 |
| 浅紫 | #e1d5e7 | 数据、存储 |
| 深紫 | #9673a6 | 边框、数据 |
| 灰色 | #f5f5f5 | 背景、分组 |
| 深灰 | #666666 | 边框、文字 |

## 9.2 语义配色方案

| 语义 | 填充色 | 边框色 |
|------|--------|--------|
| 输入/源 | #dae8fc | #6c8ebf |
| 处理/转换 | #d5e8d4 | #82b366 |
| 输出/目标 | #e1d5e7 | #9673a6 |
| 决策 | #fff2cc | #d6b656 |
| 异常/错误 | #f8cecc | #b85450 |
| 外部系统 | #f5f5f5 | #666666 |

---

# 十、总结

本文档详细说明了 draw.io XML 格式的完整规范，包括：

1. **文件结构**：从 mxfile 到 mxCell 的层级关系
2. **核心元素**：mxGraphModel、mxCell、mxGeometry 的完整属性说明
3. **图形元素**：基本形状、连接线、UML元素、流程图元素的XML表示
4. **样式系统**：style属性的语法规则和常用键值对
5. **高级功能**：分组、折叠、超链接、工具提示的实现方式
6. **完整示例**：5个不同场景的XML示例
7. **导入导出**：XML与界面操作的对应关系和注意事项

掌握这些知识后，开发人员可以：
- 程序化生成复杂的 draw.io 图形
- 批量转换其他格式为 draw.io XML
- 自动化图形生成和修改流程
- 构建基于 draw.io 的可视化工具
