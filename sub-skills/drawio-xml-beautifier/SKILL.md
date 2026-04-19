---
name: drawio-xml-beautifier
description: draw.io XML 图表美化与样式设计指南，包含完整的样式属性参考、配色方案、视觉效果和最佳实践

---

# draw.io 外观美化与样式设计指南

本文档专注于 draw.io 图形的外观美化，包含样式定义、配色方案、视觉效果和最佳实践，帮助您创建专业美观的图表。

---

# 一、样式基础

## 1.1 样式语法规则

### 基本格式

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

### 样式继承与覆盖

- 子元素继承父元素的样式
- 后定义的样式覆盖先定义的相同样式
- 使用 `;` 分隔多个样式定义

---

# 二、完整样式属性参考

## 2.1 形状样式（Shape Styles）

| 样式键 | 取值 | 说明 | 示例 |
|--------|------|------|------|
| shape | rectangle, ellipse, rhombus, cloud, cylinder3, note, parallelogram, hexagon, triangle, callout, card, tape, arrow, etc. | 基本形状 | `shape=ellipse` |
| rounded | 0, 1 | 是否圆角 | `rounded=1` |
| arcSize | 0-100 | 圆角弧度百分比 | `arcSize=20` |
| aspect | fixed, variable | 固定或可变宽高比 | `aspect=fixed` |
| direction | north, south, east, west | 方向（用于箭头形状） | `direction=north` |
| rotation | 0-360 | 旋转角度 | `rotation=45` |
| flipH | 0, 1 | 水平翻转 | `flipH=1` |
| flipV | 0, 1 | 垂直翻转 | `flipV=1` |

### 特殊形状

| 形状 | 样式值 | 说明 |
|------|--------|------|
| 矩形 | `shape=rectangle` 或不设置 | 默认形状 |
| 圆角矩形 | `rounded=1` | 配合arcSize使用 |
| 椭圆 | `shape=ellipse` | 圆形设置aspect=fixed |
| 菱形 | `shape=rhombus` | 流程图判断节点 |
| 圆柱体 | `shape=cylinder3` | 数据库图标 |
| 云形 | `shape=cloud` | 云端/网络图标 |
| 文档 | `shape=note` | 文档/便签 |
| 平行四边形 | `shape=parallelogram` | 输入/输出节点 |
| 六边形 | `shape=hexagon` | 网络拓扑 |
| 三角形 | `shape=triangle` | 方向指示 |
| 标注框 | `shape=callout` | 对话气泡 |
| 卡片 | `shape=card` | 索引卡片样式 |
| 胶带 | `shape=tape` | 胶带/标签样式 |
| 箭头 | `shape=arrow` | 方向箭头 |

## 2.2 填充样式（Fill Styles）

| 样式键 | 取值 | 说明 | 示例 |
|--------|------|------|------|
| fillColor | #RRGGBB, none | 填充颜色 | `fillColor=#dae8fc` |
| fillOpacity | 0-100 | 填充不透明度 | `fillOpacity=50` |
| gradientColor | #RRGGBB | 渐变结束颜色 | `gradientColor=#ffffff` |
| gradientDirection | north, south, east, west | 渐变方向 | `gradientDirection=south` |
| glass | 0, 1 | 玻璃效果 | `glass=1` |
| shadow | 0, 1 | 阴影效果 | `shadow=1` |
| sketch | 0, 1 | 手绘风格 | `sketch=1` |
| comic | 0, 1 | 漫画风格 | `comic=1` |
| hachureGap | number | 手绘线条间距 | `hachureGap=4` |
| hachureAngle | number | 手绘线条角度 | `hachureAngle=45` |
| fillWeight | number | 手绘填充粗细 | `fillWeight=2` |
| roughness | number | 手绘粗糙度 | `roughness=1` |
| bowing | number | 手绘弯曲度 | `bowing=1` |

### 填充效果示例

```xml
<!-- 纯色填充 -->
style="fillColor=#dae8fc;"

<!-- 渐变填充 -->
style="fillColor=#dae8fc;gradientColor=#ffffff;gradientDirection=south;"

<!-- 透明填充 -->
style="fillOpacity=50;fillColor=#dae8fc;"

<!-- 无填充 -->
style="fillColor=none;"

<!-- 玻璃效果 -->
style="fillColor=#dae8fc;glass=1;"

<!-- 阴影效果 -->
style="fillColor=#dae8fc;shadow=1;"

<!-- 手绘风格 -->
style="fillColor=#dae8fc;sketch=1;roughness=2;hachureGap=5;"
```

## 2.3 边框样式（Stroke Styles）

| 样式键 | 取值 | 说明 | 示例 |
|--------|------|------|------|
| strokeColor | #RRGGBB, none | 边框颜色 | `strokeColor=#6c8ebf` |
| strokeWidth | number | 边框宽度（像素） | `strokeWidth=2` |
| dashed | 0, 1 | 是否虚线 | `dashed=1` |
| dashPattern | pattern | 虚线模式 | `dashPattern=1 1` |
| rounded | 0, 1 | 圆角连接 | `rounded=1` |
| linecap | flat, square, round | 线端样式 | `linecap=round` |
| linejoin | miter, round, bevel | 连接样式 | `linejoin=round` |
| strokeOpacity | 0-100 | 边框不透明度 | `strokeOpacity=80` |
| perimeter | 样式名 | 周长样式 | `perimeter=ellipsePerimeter` |

### 边框效果示例

```xml
<!-- 实线边框 -->
style="strokeColor=#6c8ebf;strokeWidth=2;"

<!-- 虚线边框 -->
style="strokeColor=#6c8ebf;dashed=1;"

<!-- 点线边框 -->
style="strokeColor=#6c8ebf;dashed=1;dashPattern=1 3;"

<!-- 无边框 -->
style="strokeColor=none;"

<!-- 双边框效果 -->
style="strokeColor=#6c8ebf;strokeWidth=3;rounded=1;"
```

## 2.4 文本样式（Text Styles）

| 样式键 | 取值 | 说明 | 示例 |
|--------|------|------|------|
| fontColor | #RRGGBB | 字体颜色 | `fontColor=#333333` |
| fontSize | number | 字体大小（像素） | `fontSize=14` |
| fontFamily | font name | 字体族 | `fontFamily=Arial` |
| fontStyle | 0-7 | 字体样式 | `fontStyle=1` |
| align | left, center, right | 水平对齐 | `align=center` |
| verticalAlign | top, middle, bottom | 垂直对齐 | `verticalAlign=middle` |
| whiteSpace | wrap, nowrap | 文本换行 | `whiteSpace=wrap` |
| html | 0, 1 | 支持HTML标签 | `html=1` |
| labelBackgroundColor | #RRGGBB | 标签背景色 | `labelBackgroundColor=#ffffff` |
| labelBorderColor | #RRGGBB | 标签边框色 | `labelBorderColor=#cccccc` |
| labelPosition | left, center, right | 标签位置 | `labelPosition=center` |
| verticalLabelPosition | top, middle, bottom | 垂直标签位置 | `verticalLabelPosition=middle` |
| spacing | number | 文本间距 | `spacing=2` |
| spacingTop | number | 顶部间距 | `spacingTop=5` |
| spacingLeft | number | 左侧间距 | `spacingLeft=10` |
| spacingBottom | number | 底部间距 | `spacingBottom=5` |
| spacingRight | number | 右侧间距 | `spacingRight=10` |
| textOpacity | 0-100 | 文本不透明度 | `textOpacity=90` |

### 字体样式组合

| fontStyle值 | 效果 |
|-------------|------|
| 0 | 正常 |
| 1 | 粗体 |
| 2 | 斜体 |
| 3 | 粗体+斜体 |
| 4 | 下划线 |
| 5 | 粗体+下划线 |
| 6 | 斜体+下划线 |
| 7 | 粗体+斜体+下划线 |

### 文本效果示例

```xml
<!-- 基础文本 -->
style="fontColor=#333333;fontSize=14;fontFamily=Arial;"

<!-- 粗体居中 -->
style="fontColor=#333333;fontSize=16;fontStyle=1;align=center;verticalAlign=middle;"

<!-- 带背景标签 -->
style="fontColor=#333333;fontSize=12;labelBackgroundColor=#ffffff;labelBorderColor=#cccccc;"

<!-- 顶部标签 -->
style="fontColor=#333333;fontSize=12;labelPosition=center;verticalLabelPosition=top;"
```

## 2.5 边/箭头样式（Edge Styles）

| 样式键 | 取值 | 说明 | 示例 |
|--------|------|------|------|
| endArrow | none, classic, block, open, oval, diamond, arrow, circle, async, box | 终点箭头样式 | `endArrow=classic` |
| endFill | 0, 1 | 终点箭头是否填充 | `endFill=1` |
| endSize | number | 终点箭头大小 | `endSize=12` |
| startArrow | none, classic, block, open, oval, diamond, arrow, circle, async, box | 起点箭头样式 | `startArrow=classic` |
| startFill | 0, 1 | 起点箭头是否填充 | `startFill=0` |
| startSize | number | 起点箭头大小 | `startSize=12` |
| edgeStyle | orthogonalEdgeStyle, entityRelationEdgeStyle, elbowEdgeStyle, sideToSideEdgeStyle, topToBottomEdgeStyle, segmentEdgeStyle | 边路由样式 | `edgeStyle=orthogonalEdgeStyle` |
| curved | 0, 1 | 是否曲线 | `curved=1` |
| jumpStyle | none, arc, gap, sharp | 交叉跳跃样式 | `jumpStyle=arc` |
| jumpSize | number | 交叉跳跃大小 | `jumpSize=8` |
| rounded | 0, 1 | 圆角折线 | `rounded=1` |
| orthogonalLoop | 0, 1 | 正交循环 | `orthogonalLoop=1` |
| jettySize | number, auto | 连接点偏移 | `jettySize=auto` |
| sourcePerimeterSpacing | number | 源点周长间距 | `sourcePerimeterSpacing=5` |
| targetPerimeterSpacing | number | 目标点周长间距 | `targetPerimeterSpacing=5` |
| entryX | 0-1 | 入口X位置（相对） | `entryX=0.5` |
| entryY | 0-1 | 入口Y位置（相对） | `entryY=0` |
| exitX | 0-1 | 出口X位置（相对） | `exitX=1` |
| exitY | 0-1 | 出口Y位置（相对） | `exitY=0.5` |

### 箭头类型图示

| 箭头类型 | 样式值 | 说明 |
|----------|--------|------|
| 无箭头 | `endArrow=none` | 直线 |
| 经典箭头 | `endArrow=classic` | 标准箭头 |
| 方块箭头 | `endArrow=block` | 实心方块 |
| 开放箭头 | `endArrow=open` | 空心箭头 |
| 椭圆箭头 | `endArrow=oval` | 圆形端点 |
| 菱形箭头 | `endArrow=diamond` | 菱形端点 |
| 箭头形状 | `endArrow=arrow` | 简单箭头 |
| 圆形箭头 | `endArrow=circle` | 圆形端点 |
| 异步箭头 | `endArrow=async` | 开放箭头（UML异步） |
| 方框箭头 | `endArrow=box` | 方框端点 |

### 边效果示例

```xml
<!-- 简单箭头 -->
style="endArrow=classic;html=1;strokeColor=#666666;"

<!-- 双向箭头 -->
style="startArrow=classic;startFill=1;endArrow=classic;endFill=1;strokeColor=#666666;"

<!-- 虚线连接 -->
style="dashed=1;endArrow=none;strokeColor=#999999;"

<!-- 正交折线 -->
style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;endArrow=classic;"

<!-- 曲线连接 -->
style="curved=1;endArrow=classic;strokeColor=#666666;"

<!-- 带跳跃的连接 -->
style="jumpStyle=arc;jumpSize=8;endArrow=classic;strokeColor=#666666;"
```

## 2.6 容器/分组样式（Container Styles）

| 样式键 | 取值 | 说明 | 示例 |
|--------|------|------|------|
| container | 0, 1 | 是否为容器 | `container=1` |
| collapsible | 0, 1 | 是否可折叠 | `collapsible=1` |
| foldable | 0, 1 | 是否可折叠 | `foldable=1` |
| startSize | number | 标题栏大小 | `startSize=30` |
| horizontal | 0, 1 | 水平/垂直布局 | `horizontal=1` |
| swimlaneFillColor | #RRGGBB | 泳道填充色 | `swimlaneFillColor=#f5f5f5` |
| swimlaneLine | 0, 1 | 显示泳道分隔线 | `swimlaneLine=1` |
| collapsible | 0, 1 | 是否可折叠 | `collapsible=1` |
| resizeWidth | 0, 1 | 允许调整宽度 | `resizeWidth=1` |
| resizeHeight | 0, 1 | 允许调整高度 | `resizeHeight=1` |
| moveCells | 0, 1 | 移动时包含子元素 | `moveCells=1` |
| recursiveResize | 0, 1 | 递归调整大小 | `recursiveResize=1` |
| dropTarget | 0, 1 | 允许拖放 | `dropTarget=1` |
| pointerEvents | 0, 1 | 响应鼠标事件 | `pointerEvents=1` |

## 2.7 图片样式（Image Styles）

| 样式键 | 取值 | 说明 | 示例 |
|--------|------|------|------|
| shape | image | 图片形状 | `shape=image` |
| image | URL | 图片地址 | `image=https://example.com/icon.png` |
| imageAspect | 0, 1 | 保持图片比例 | `imageAspect=1` |
| imageBackground | #RRGGBB | 图片背景色 | `imageBackground=#ffffff` |
| imageBorder | #RRGGBB | 图片边框色 | `imageBorder=#cccccc` |
| flipH | 0, 1 | 水平翻转 | `flipH=1` |
| flipV | 0, 1 | 垂直翻转 | `flipV=1` |
| clip | 0, 1 | 裁剪图片 | `clip=1` |

---

# 三、配色方案

## 3.1 标准配色

### 基础色系

| 颜色名称 | 十六进制 | 用途建议 | 预览 |
|----------|----------|----------|------|
| 浅蓝 | #dae8fc | 通用节点、服务 | ![#dae8fc](https://via.placeholder.com/20/dae8fc/000000?text=+) |
| 深蓝 | #6c8ebf | 边框、强调 | ![#6c8ebf](https://via.placeholder.com/20/6c8ebf/000000?text=+) |
| 浅绿 | #d5e8d4 | 成功、正常状态 | ![#d5e8d4](https://via.placeholder.com/20/d5e8d4/000000?text=+) |
| 深绿 | #82b366 | 边框、确认 | ![#82b366](https://via.placeholder.com/20/82b366/000000?text=+) |
| 浅黄 | #fff2cc | 警告、注意 | ![#fff2cc](https://via.placeholder.com/20/fff2cc/000000?text=+) |
| 深黄 | #d6b656 | 边框、警告 | ![#d6b656](https://via.placeholder.com/20/d6b656/000000?text=+) |
| 浅红 | #f8cecc | 错误、危险 | ![#f8cecc](https://via.placeholder.com/20/f8cecc/000000?text=+) |
| 深红 | #b85450 | 边框、错误 | ![#b85450](https://via.placeholder.com/20/b85450/000000?text=+) |
| 浅紫 | #e1d5e7 | 数据、存储 | ![#e1d5e7](https://via.placeholder.com/20/e1d5e7/000000?text=+) |
| 深紫 | #9673a6 | 边框、数据 | ![#9673a6](https://via.placeholder.com/20/9673a6/000000?text=+) |
| 灰色 | #f5f5f5 | 背景、分组 | ![#f5f5f5](https://via.placeholder.com/20/f5f5f5/000000?text=+) |
| 深灰 | #666666 | 边框、文字 | ![#666666](https://via.placeholder.com/20/666666/000000?text=+) |

### 扩展色系

| 颜色名称 | 十六进制 | 用途建议 |
|----------|----------|----------|
| 天蓝 | #b0e0e6 | 清新、科技 |
| 薄荷绿 | #98fb98 | 环保、健康 |
| 珊瑚红 | #f08080 | 活力、醒目 |
| 金色 | #ffd700 | 高级、奖励 |
| 橙色 | #ffa500 | 创意、活力 |
| 粉色 | #ffc0cb | 柔和、女性 |
| 青色 | #00ffff | 现代、冷色 |
| 棕色 | #d2691e | 自然、传统 |
| 黑色 | #000000 | 正式、强调 |
| 白色 | #ffffff | 简洁、纯净 |

## 3.2 语义配色方案

### 流程图配色

| 语义 | 填充色 | 边框色 | 文字色 | 说明 |
|------|--------|--------|--------|------|
| 开始/结束 | #d5e8d4 | #82b366 | #333333 | 椭圆形状 |
| 处理步骤 | #dae8fc | #6c8ebf | #333333 | 矩形 |
| 判断决策 | #fff2cc | #d6b656 | #333333 | 菱形 |
| 输入/输出 | #e1d5e7 | #9673a6 | #333333 | 平行四边形 |
| 异常处理 | #f8cecc | #b85450 | #333333 | 矩形 |
| 子流程 | #f5f5f5 | #666666 | #333333 | 双矩形 |

### 系统架构配色

| 组件类型 | 填充色 | 边框色 | 说明 |
|----------|--------|--------|------|
| 用户/客户端 | #dae8fc | #6c8ebf | 蓝色系 |
| 网关/负载均衡 | #d5e8d4 | #82b366 | 绿色系 |
| 微服务 | #fff2cc | #d6b656 | 黄色系 |
| 数据库 | #e1d5e7 | #9673a6 | 紫色系 |
| 缓存 | #ffe6cc | #d79b00 | 橙色系 |
| 消息队列 | #f8cecc | #b85450 | 红色系 |
| 外部服务 | #f5f5f5 | #666666 | 灰色系 |
| 监控/日志 | #e6f3ff | #0075e9 | 天蓝色系 |

### 网络拓扑配色

| 设备类型 | 填充色 | 边框色 | 说明 |
|----------|--------|--------|------|
| 互联网/云 | #f5f5f5 | #666666 | 灰色 |
| 防火墙/安全 | #f8cecc | #b85450 | 红色 |
| 路由器 | #fff2cc | #d6b656 | 黄色 |
| 交换机 | #e1d5e7 | #9673a6 | 紫色 |
| 服务器 | #dae8fc | #6c8ebf | 蓝色 |
| 工作站 | #d5e8d4 | #82b366 | 绿色 |
| 无线设备 | #ffe6cc | #d79b00 | 橙色 |

### UML配色

| UML元素 | 填充色 | 边框色 | 说明 |
|---------|--------|--------|------|
| 类 | #dae8fc | #6c8ebf | 蓝色 |
| 接口 | #fff2cc | #d6b656 | 黄色 |
| 抽象类 | #e1d5e7 | #9673a6 | 紫色 |
| 枚举 | #d5e8d4 | #82b366 | 绿色 |
| 包 | #f5f5f5 | #666666 | 灰色 |
| 注释 | #ffff88 | #36393d | 黄色 |

## 3.3 主题配色方案

### 深色主题

| 元素 | 填充色 | 边框色 | 文字色 |
|------|--------|--------|--------|
| 背景 | #2d2d2d | - | - |
| 主要节点 | #3d5a80 | #98c1d9 | #ffffff |
| 次要节点 | #457b9d | #a8dadc | #ffffff |
| 强调节点 | #e63946 | #f1faee | #ffffff |
| 成功节点 | #2a9d8f | #e9c46a | #ffffff |
| 警告节点 | #f4a261 | #e76f51 | #ffffff |
| 连接线 | #a8dadc | - | #ffffff |

### 浅色主题

| 元素 | 填充色 | 边框色 | 文字色 |
|------|--------|--------|--------|
| 背景 | #ffffff | - | - |
| 主要节点 | #e3f2fd | #1976d2 | #333333 |
| 次要节点 | #f3e5f5 | #7b1fa2 | #333333 |
| 强调节点 | #ffebee | #c62828 | #333333 |
| 成功节点 | #e8f5e9 | #2e7d32 | #333333 |
| 警告节点 | #fff3e0 | #ef6c00 | #333333 |
| 连接线 | #90a4ae | - | #333333 |

### 商务主题

| 元素 | 填充色 | 边框色 | 文字色 |
|------|--------|--------|--------|
| 背景 | #fafafa | - | - |
| 战略层 | #1e3a5f | #2c5282 | #ffffff |
| 战术层 | #2d5a87 | #3d7ab8 | #ffffff |
| 执行层 | #4a7fb5 | #6ba3d8 | #ffffff |
| 支持层 | #7da8c8 | #a0c4e0 | #333333 |
| 外部 | #c5d5e5 | #e0eaf5 | #333333 |

---

# 四、视觉效果

## 4.1 阴影效果

### 基础阴影

```xml
<mxCell id="shadow1" value="阴影效果" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;shadow=1;">
  <mxGeometry x="100" y="100" width="120" height="60" as="geometry"/>
</mxCell>
```

### 多层阴影效果

通过叠加多个元素实现：

```xml
<!-- 阴影层 -->
<mxCell id="shadow-bg" value="" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#999999;strokeColor=none;opacity=30;">
  <mxGeometry x="105" y="105" width="120" height="60" as="geometry"/>
</mxCell>

<!-- 主体层 -->
<mxCell id="shadow-main" value="多层阴影" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;">
  <mxGeometry x="100" y="100" width="120" height="60" as="geometry"/>
</mxCell>
```

## 4.2 渐变效果

### 线性渐变

```xml
<!-- 从上到下的渐变 -->
<mxCell id="gradient1" value="垂直渐变" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#dae8fc;gradientColor=#ffffff;gradientDirection=south;">
  <mxGeometry x="100" y="100" width="120" height="60" as="geometry"/>
</mxCell>

<!-- 从左到右的渐变 -->
<mxCell id="gradient2" value="水平渐变" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#dae8fc;gradientColor=#ffffff;gradientDirection=east;">
  <mxGeometry x="250" y="100" width="120" height="60" as="geometry"/>
</mxCell>
```

### 多色渐变模拟

```xml
<!-- 使用多个元素模拟多色渐变 -->
<mxCell id="multi-gradient" value="多色渐变" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#ff6b6b;gradientColor=#4ecdc4;gradientDirection=south;">
  <mxGeometry x="400" y="100" width="120" height="60" as="geometry"/>
</mxCell>
```

## 4.3 玻璃/光泽效果

```xml
<mxCell id="glass1" value="玻璃效果" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;glass=1;">
  <mxGeometry x="100" y="200" width="120" height="60" as="geometry"/>
</mxCell>
```

## 4.4 手绘风格

```xml
<mxCell id="sketch1" value="手绘风格" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;sketch=1;roughness=2;hachureGap=5;">
  <mxGeometry x="250" y="200" width="120" height="60" as="geometry"/>
</mxCell>
```

### 手绘风格参数

| 参数 | 取值 | 说明 |
|------|------|------|
| sketch | 0, 1 | 启用手绘风格 |
| roughness | 0-10 | 粗糙度，值越大越粗糙 |
| hachureGap | number | 填充线条间距 |
| hachureAngle | 0-360 | 填充线条角度 |
| fillWeight | number | 填充线条粗细 |
| bowing | number | 线条弯曲度 |

## 4.5 3D效果

### 立体按钮效果

```xml
<!-- 底部阴影层 -->
<mxCell id="btn-shadow" value="" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#4a5568;strokeColor=none;">
  <mxGeometry x="102" y="302" width="120" height="60" as="geometry"/>
</mxCell>

<!-- 主体层 -->
<mxCell id="btn-main" value="3D按钮" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#63b3ed;strokeColor=#4299e1;gradientColor=#3182ce;gradientDirection=south;">
  <mxGeometry x="100" y="300" width="120" height="60" as="geometry"/>
</mxCell>
```

### 立体卡片效果

```xml
<!-- 阴影层 -->
<mxCell id="card-shadow" value="" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#000000;strokeColor=none;opacity=20;">
  <mxGeometry x="252" y="302" width="120" height="80" as="geometry"/>
</mxCell>

<!-- 主体层 -->
<mxCell id="card-main" value="立体卡片" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#ffffff;strokeColor=#e2e8f0;shadow=1;">
  <mxGeometry x="250" y="300" width="120" height="80" as="geometry"/>
</mxCell>
```

## 4.6 发光效果

```xml
<!-- 发光层 -->
<mxCell id="glow-bg" value="" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#00ff00;strokeColor=none;opacity=30;strokeWidth=10;">
  <mxGeometry x="95" y="395" width="130" height="70" as="geometry"/>
</mxCell>

<!-- 主体层 -->
<mxCell id="glow-main" value="发光效果" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#48bb78;strokeColor=#38a169;">
  <mxGeometry x="100" y="400" width="120" height="60" as="geometry"/>
</mxCell>
```

## 4.7 圆角效果

### 不同圆角程度

```xml
<!-- 小圆角 -->
<mxCell id="rounded-small" value="小圆角" vertex="1" parent="1"
  style="rounded=1;arcSize=10;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;">
  <mxGeometry x="100" y="500" width="100" height="50" as="geometry"/>
</mxCell>

<!-- 中圆角 -->
<mxCell id="rounded-medium" value="中圆角" vertex="1" parent="1"
  style="rounded=1;arcSize=30;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;">
  <mxGeometry x="220" y="500" width="100" height="50" as="geometry"/>
</mxCell>

<!-- 大圆角（胶囊形） -->
<mxCell id="rounded-large" value="胶囊形" vertex="1" parent="1"
  style="rounded=1;arcSize=50;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;">
  <mxGeometry x="340" y="500" width="120" height="50" as="geometry"/>
</mxCell>
```

---

# 五、样式组合模板

## 5.1 按钮样式

### 主要按钮

```
rounded=1;whiteSpace=wrap;html=1;fillColor=#3b82f6;strokeColor=#2563eb;fontColor=#ffffff;fontSize=14;fontStyle=1;shadow=1;
```

### 次要按钮

```
rounded=1;whiteSpace=wrap;html=1;fillColor=#e5e7eb;strokeColor=#d1d5db;fontColor=#374151;fontSize=14;
```

### 成功按钮

```
rounded=1;whiteSpace=wrap;html=1;fillColor=#10b981;strokeColor=#059669;fontColor=#ffffff;fontSize=14;fontStyle=1;
```

### 危险按钮

```
rounded=1;whiteSpace=wrap;html=1;fillColor=#ef4444;strokeColor=#dc2626;fontColor=#ffffff;fontSize=14;fontStyle=1;
```

### 警告按钮

```
rounded=1;whiteSpace=wrap;html=1;fillColor=#f59e0b;strokeColor=#d97706;fontColor=#ffffff;fontSize=14;fontStyle=1;
```

## 5.2 卡片样式

### 标准卡片

```
rounded=1;whiteSpace=wrap;html=1;fillColor=#ffffff;strokeColor=#e5e7eb;shadow=1;
```

### 悬停效果卡片

```
rounded=1;whiteSpace=wrap;html=1;fillColor=#ffffff;strokeColor=#3b82f6;strokeWidth=2;shadow=1;
```

### 选中状态卡片

```
rounded=1;whiteSpace=wrap;html=1;fillColor=#eff6ff;strokeColor=#3b82f6;strokeWidth=2;
```

## 5.3 标签样式

### 信息标签

```
rounded=1;whiteSpace=wrap;html=1;fillColor=#dbeafe;strokeColor=#3b82f6;fontColor=#1e40af;fontSize=12;
```

### 成功标签

```
rounded=1;whiteSpace=wrap;html=1;fillColor=#d1fae5;strokeColor=#10b981;fontColor=#065f46;fontSize=12;
```

### 警告标签

```
rounded=1;whiteSpace=wrap;html=1;fillColor=#fef3c7;strokeColor=#f59e0b;fontColor=#92400e;fontSize=12;
```

### 错误标签

```
rounded=1;whiteSpace=wrap;html=1;fillColor=#fee2e2;strokeColor=#ef4444;fontColor=#991b1b;fontSize=12;
```

### 中性标签

```
rounded=1;whiteSpace=wrap;html=1;fillColor=#f3f4f6;strokeColor=#9ca3af;fontColor=#4b5563;fontSize=12;
```

## 5.4 输入框样式

### 标准输入框

```
rounded=1;whiteSpace=wrap;html=1;fillColor=#ffffff;strokeColor=#d1d5db;fontColor=#374151;
```

### 聚焦输入框

```
rounded=1;whiteSpace=wrap;html=1;fillColor=#ffffff;strokeColor=#3b82f6;strokeWidth=2;fontColor=#374151;
```

### 禁用输入框

```
rounded=1;whiteSpace=wrap;html=1;fillColor=#f3f4f6;strokeColor=#e5e7eb;fontColor=#9ca3af;
```

## 5.5 连接线样式

### 标准连接

```
endArrow=classic;html=1;strokeColor=#6b7280;strokeWidth=1;
```

### 强调连接

```
endArrow=classic;html=1;strokeColor=#3b82f6;strokeWidth=2;
```

### 虚线连接

```
dashed=1;endArrow=classic;html=1;strokeColor=#9ca3af;strokeWidth=1;
```

### 数据流连接

```
endArrow=block;endFill=1;html=1;strokeColor=#10b981;strokeWidth=2;
```

### 控制流连接

```
endArrow=open;html=1;strokeColor=#f59e0b;strokeWidth=2;
```

---

# 六、高级美化技巧

## 6.1 图标集成

### 使用内置图标

```xml
<mxCell id="icon1" value="" vertex="1" parent="1"
  style="shape=mxgraph.azure.user;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;">
  <mxGeometry x="100" y="100" width="50" height="50" as="geometry"/>
</mxCell>
```

### 使用图片图标

```xml
<mxCell id="icon2" value="" vertex="1" parent="1"
  style="shape=image;image=https://cdn-icons-png.flaticon.com/512/25/25231.png;whiteSpace=wrap;html=1;">
  <mxGeometry x="200" y="100" width="50" height="50" as="geometry"/>
</mxCell>
```

### 图标库参考

| 库名 | 前缀 | 示例 |
|------|------|------|
| Azure | mxgraph.azure | user, server, database |
| AWS | mxgraph.aws | compute, storage, network |
| Cisco | mxgraph.cisco | router, switch, firewall |
| GCP | mxgraph.gcp | compute_engine, cloud_storage |
| Kubernetes | mxgraph.k8s | pod, service, deployment |

## 6.2 文字排版

### 多行文本

```xml
<mxCell id="multiline" value="第一行&#xa;第二行&#xa;第三行" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;align=left;verticalAlign=top;spacingLeft=10;spacingTop=10;">
  <mxGeometry x="100" y="200" width="150" height="100" as="geometry"/>
</mxCell>
```

### HTML富文本

```xml
<mxCell id="richtext" value="&lt;b&gt;粗体标题&lt;/b&gt;&lt;br&gt;&lt;i&gt;斜体说明&lt;/i&gt;&lt;br&gt;&lt;font color=&apos;#ff0000&apos;&gt;红色文字&lt;/font&gt;" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#ffffff;strokeColor=#cccccc;">
  <mxGeometry x="300" y="200" width="150" height="100" as="geometry"/>
</mxCell>
```

### 文字对齐组合

| 水平对齐 | 垂直对齐 | 效果 |
|----------|----------|------|
| align=left | verticalAlign=top | 左上 |
| align=center | verticalAlign=top | 中上 |
| align=right | verticalAlign=top | 右上 |
| align=left | verticalAlign=middle | 左中 |
| align=center | verticalAlign=middle | 居中 |
| align=right | verticalAlign=middle | 右中 |
| align=left | verticalAlign=bottom | 左下 |
| align=center | verticalAlign=bottom | 中下 |
| align=right | verticalAlign=bottom | 右下 |

## 6.3 组合效果

### 带图标的按钮

```xml
<!-- 图标 -->
<mxCell id="btn-icon" value="" vertex="1" parent="1"
  style="shape=image;image=data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' fill='%23ffffff' viewBox='0 0 24 24'%3E%3Cpath d='M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm-2 15l-5-5 1.41-1.41L10 14.17l7.59-7.59L19 8l-9 9z'/%3E%3C/svg%3E;whiteSpace=wrap;html=1;">
  <mxGeometry x="110" y="310" width="20" height="20" as="geometry"/>
</mxCell>

<!-- 按钮背景 -->
<mxCell id="btn-bg" value="确认提交" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#10b981;strokeColor=#059669;fontColor=#ffffff;fontSize=14;fontStyle=1;align=center;spacingLeft=25;">
  <mxGeometry x="100" y="300" width="120" height="40" as="geometry"/>
</mxCell>
```

### 带头像的卡片

```xml
<!-- 头像 -->
<mxCell id="avatar" value="" vertex="1" parent="1"
  style="shape=ellipse;whiteSpace=wrap;html=1;fillColor=#e2e8f0;strokeColor=#cbd5e0;aspect=fixed;">
  <mxGeometry x="110" y="410" width="40" height="40" as="geometry"/>
</mxCell>

<!-- 卡片 -->
<mxCell id="profile-card" value="&lt;b&gt;用户名&lt;/b&gt;&lt;br&gt;&lt;font size=&apos;11&apos; color=&apos;%23666666&apos;&gt;user@example.com&lt;/font&gt;" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#ffffff;strokeColor=#e2e8f0;shadow=1;align=left;spacingLeft=60;verticalAlign=middle;">
  <mxGeometry x="100" y="400" width="200" height="60" as="geometry"/>
</mxCell>
```

## 6.4 动态效果模拟

### 悬停效果（静态表示）

```xml
<!-- 正常状态 -->
<mxCell id="hover-normal" value="悬停前" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#ffffff;strokeColor=#d1d5db;">
  <mxGeometry x="100" y="500" width="100" height="40" as="geometry"/>
</mxCell>

<!-- 悬停状态 -->
<mxCell id="hover-active" value="悬停后" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#eff6ff;strokeColor=#3b82f6;strokeWidth=2;shadow=1;">
  <mxGeometry x="220" y="500" width="100" height="40" as="geometry"/>
</mxCell>
```

### 选中效果

```xml
<mxCell id="selected" value="选中状态" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#dbeafe;strokeColor=#3b82f6;strokeWidth=3;">
  <mxGeometry x="340" y="500" width="100" height="40" as="geometry"/>
</mxCell>
```

---

# 七、最佳实践

## 7.1 一致性原则

1. **统一配色**：整个图表使用不超过5种主色
2. **统一形状**：同类元素使用相同形状
3. **统一字体**：全图使用1-2种字体
4. **统一间距**：保持元素间距一致

## 7.2 层次性原则

1. **颜色深浅**：重要元素使用深色，次要使用浅色
2. **大小对比**：重要元素尺寸更大
3. **位置突出**：重要元素放在视觉中心

## 7.3 可读性原则

1. **对比度**：文字与背景对比度要足够
2. **字体大小**：正文不小于12px，标题不小于14px
3. **留白**：元素周围保持适当留白

## 7.4 样式命名规范

建议为常用样式创建命名规范：

```
/* 基础样式 */
style-base: rounded=1;whiteSpace=wrap;html=1;

/* 颜色变体 */
style-primary: fillColor=#3b82f6;strokeColor=#2563eb;fontColor=#ffffff;
style-success: fillColor=#10b981;strokeColor=#059669;fontColor=#ffffff;
style-warning: fillColor=#f59e0b;strokeColor=#d97706;fontColor=#ffffff;
style-danger: fillColor=#ef4444;strokeColor=#dc2626;fontColor=#ffffff;

/* 尺寸变体 */
size-small: fontSize=12;spacing=2;
size-normal: fontSize=14;spacing=4;
size-large: fontSize=16;spacing=6;

/* 效果变体 */
effect-shadow: shadow=1;
effect-gradient: gradientColor=#ffffff;gradientDirection=south;
```

## 7.5 性能优化

1. **避免过多效果**：单个元素不要同时使用阴影、渐变、玻璃等多种效果
2. **简化样式**：删除未使用的样式属性
3. **复用样式**：相同样式的元素使用相同样式字符串

---

# 八、样式快速参考卡

## 8.1 常用样式速查

| 效果 | 样式代码 |
|------|----------|
| 圆角矩形 | `rounded=1;` |
| 圆形 | `ellipse;aspect=fixed;` |
| 阴影 | `shadow=1;` |
| 渐变 | `gradientColor=#ffffff;gradientDirection=south;` |
| 玻璃 | `glass=1;` |
| 手绘 | `sketch=1;roughness=2;` |
| 粗体 | `fontStyle=1;` |
| 居中 | `align=center;verticalAlign=middle;` |
| 箭头 | `endArrow=classic;` |
| 虚线 | `dashed=1;` |

## 8.2 颜色速查

| 用途 | 填充色 | 边框色 |
|------|--------|--------|
| 主要 | #3b82f6 | #2563eb |
| 成功 | #10b981 | #059669 |
| 警告 | #f59e0b | #d97706 |
| 危险 | #ef4444 | #dc2626 |
| 信息 | #3b82f6 | #2563eb |
| 中性 | #6b7280 | #4b5563 |
| 浅色 | #f3f4f6 | #d1d5db |

## 8.3 尺寸速查

| 元素类型 | 推荐宽度 | 推荐高度 | 字体大小 |
|----------|----------|----------|----------|
| 小按钮 | 80px | 32px | 12px |
| 标准按钮 | 120px | 40px | 14px |
| 大按钮 | 160px | 48px | 16px |
| 小卡片 | 150px | 80px | 12px |
| 标准卡片 | 200px | 120px | 14px |
| 大卡片 | 280px | 160px | 14px |
| 图标 | 32-64px | 32-64px | - |
| 头像 | 40-80px | 40-80px | - |

---

# 九、XML示例：完整美化图表

'assets/example_01.xml'

---

# 十、总结

本文档提供了 draw.io 外观美化的完整指南，包括：

1. **样式基础**：语法规则和继承机制
2. **完整属性参考**：8大类样式属性的详细说明
3. **配色方案**：标准色系、语义配色和主题配色
4. **视觉效果**：阴影、渐变、玻璃、手绘、3D等效果
5. **样式模板**：按钮、卡片、标签、输入框、连接线等常用模板
6. **高级技巧**：图标集成、文字排版、组合效果、动态效果模拟
7. **最佳实践**：一致性、层次性、可读性原则和性能优化
8. **快速参考**：常用样式、颜色、尺寸速查表

通过合理运用这些美化技巧，您可以创建出专业、美观、易读的图表。
