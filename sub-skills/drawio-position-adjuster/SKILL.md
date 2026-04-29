---
name: drawio-position-adjuster
description: 调整Drawio XML文件中元素的位置，确保布局美观、避免干涉、符合预期。仅修改位置，不改变元素内容。
---

# draw.io 位置调整器

本文档说明如何调整 draw.io XML 文件中元素的位置，确保可视化时元素布局合理、避免干涉。

> **重要提示**：此技能仅调整元素位置（`mxGeometry`），不修改元素内容、样式或连接关系。

---

# 一、布局原则

## 1.1 基本布局规则

调整元素位置时，必须遵循以下原则：

- **条目与条目之间不能交叉或重叠**
- **线与线之间尽量减少交叉**
- **线不能穿过条目**
- **孤儿条目（无连线）仅作为注释或说明出现**
- **保持容器的嵌套结构不变**

## 1.2 布局风格

根据图表类型选择合适的布局风格：

| 图表类型 | 布局风格 | 推荐方向 |
|---------|---------|----------|
| 流程图 | 层次布局 | 自上而下 |
| 组织架构图 | 树形布局 | 自上而下 |
| 类图 | 网格布局 | 自上而下或从左到右 |
| 状态图 | 循环布局 | 循环方向 |
| 时序图 | 水平布局 | 从左到右 |
| 架构图 | 分层布局 | 自上而下 |

---

# 二、位置调整策略

## 2.1 网格布局

使用标准网格系统进行布局，确保元素间距均匀：

```
水平间距 = 180px
垂直间距 = 120px
节点宽度 = 140px（矩形）或 160px（带文本）
节点高度 = 60px（矩形）或 80px（菱形）
```

### 2.1.1 计算公式

- **水平位置**：`x = col_index * 180 + margin_left`
- **垂直位置**：`y = row_index * 120 + margin_top`

### 2.1.2 示例

```xml
<!-- 第1行第1列 -->
<mxCell id="n1" vertex="1" parent="1">
  <mxGeometry x="40" y="40" width="140" height="60" as="geometry"/>
</mxCell>

<!-- 第1行第2列 -->
<mxCell id="n2" vertex="1" parent="1">
  <mxGeometry x="220" y="40" width="140" height="60" as="geometry"/>
</mxCell>

<!-- 第2行第1列 -->
<mxCell id="n3" vertex="1" parent="1">
  <mxGeometry x="40" y="160" width="140" height="60" as="geometry"/>
</mxCell>
```

## 2.2 层次布局

适用于流程图、决策树等具有层次结构的图表：

```
第0层：根节点（顶部中央）
第1层：直接子节点
第2层：孙节点
...
```

### 2.2.1 层次布局原则

1. **父节点位于子节点上方中央**
2. **同层节点水平排列**
3. **层间距大于行间距**，便于连线

### 2.2.2 菱形节点特殊处理

菱形（决策）节点需要更多水平空间：
```
菱形宽度 = 140px
菱形高度 = 80px
垂直空间预留 = 100px
```

## 2.3 树形布局

适用于组织架构图、继承关系图等：

```
根节点：顶部中央
子节点：均匀分布在父节点下方
分支角度：保持在45°以内，避免过于分散
```

### 2.3.1 对齐策略

- **奇数子节点**：一个居中，其余对称分布
- **偶数子节点**：对称分布在中轴线两侧

## 2.4 循环布局

适用于状态图、环形流程等：

```
中心点：(canvas_width/2, canvas_height/2)
半径：根据元素数量调整
角度间隔：360° / 元素数量
```

### 2.4.1 计算公式

```
x = center_x + radius * cos(angle)
y = center_y + radius * sin(angle)
```

---

# 三、容器内布局

## 3.1 相对坐标

容器内的元素使用相对于容器的坐标：

```xml
<!-- 容器 -->
<mxCell id="group1" vertex="1" parent="1">
  <mxGeometry x="100" y="100" width="400" height="300" as="geometry"/>
</mxCell>

<!-- 容器内的元素：坐标相对于group1 -->
<mxCell id="child1" vertex="1" parent="group1">
  <mxGeometry x="20" y="40" width="100" height="60" as="geometry"/>
</mxCell>
```

## 3.2 泳道布局

泳道容器通常包含标题栏，子元素需要避开标题栏：

```
startSize = 30px（默认标题栏高度）
子元素y坐标 >= startSize + padding
```

### 3.2.1 泳道内布局示例

```xml
<!-- 泳道容器 -->
<mxCell id="swimlane1" value="泳道1" style="swimlane;startSize=30;" vertex="1" parent="1">
  <mxGeometry x="100" y="100" width="400" height="300" as="geometry"/>
</mxCell>

<!-- 泳道内的元素 -->
<mxCell id="lane1-n1" vertex="1" parent="swimlane1">
  <mxGeometry x="20" y="40" width="100" height="60" as="geometry"/>
</mxCell>
```

## 3.3 嵌套容器

对于多层嵌套的容器，每层的坐标都是相对于其父容器的：

```
绝对位置 = 父容器位置 + 相对位置
```

---

# 四、避免干涉的策略

## 4.1 检测重叠

### 4.1.1 矩形碰撞检测

两个矩形发生重叠的条件：

```
(x1 < x2 + width2) AND (x1 + width1 > x2) AND
(y1 < y2 + height2) AND (y1 + height1 > y2)
```

### 4.1.2 安全间距

在元素之间预留安全间距：

```
最小水平间距 = 40px
最小垂直间距 = 40px
```

## 4.2 处理重叠

### 4.2.1 水平分离

当检测到水平重叠时，将元素移开：

```
new_x = existing_x + existing_width + min_spacing
```

### 4.2.2 垂直分离

当检测到垂直重叠时，将元素下移：

```
new_y = existing_y + existing_height + min_spacing
```

## 4.3 减少线交叉

### 4.3.1 使用正交边

设置边样式为正交路由：

```xml
<mxCell edge="1" source="n1" target="n2"
  style="edgeStyle=orthogonalEdgeStyle;rounded=1;">
  <mxGeometry relative="1" as="geometry"/>
</mxCell>
```

### 4.3.2 调整节点位置

将紧密相连的节点放在相邻位置，减少长线：

```
原布局：A(0,0) → B(400,0) → C(400,400)
优化后：A(0,0) → B(180,0) → C(180,120)
```

### 4.3.3 分组相关节点

将互相关联的节点放在一起，使用容器进行分组：

```xml
<!-- 容器 -->
<mxCell id="related-group" style="group;" vertex="1" parent="1">
  <mxGeometry x="100" y="100" width="400" height="200" as="geometry"/>
</mxCell>

<!-- 相关节点 -->
<mxCell id="n1" vertex="1" parent="related-group">...</mxCell>
<mxCell id="n2" vertex="1" parent="related-group">...</mxCell>
<mxCell id="n3" vertex="1" parent="related-group">...</mxCell>
```

## 4.4 避免线穿过条目

### 4.4.1 调整连接点

使用 `entryX`/`entryY` 和 `exitX`/`exitY` 控制连接位置：

```xml
<mxCell edge="1" source="n1" target="n2"
  style="exitX=1;exitY=0.5;entryX=0;entryY=0.5;">
  <mxGeometry relative="1" as="geometry"/>
</mxCell>
```

### 4.4.2 路由优化

让线绕过障碍物，使用额外的路径点：

```xml
<mxGeometry relative="1" as="geometry">
  <Array as="points">
    <mxPoint x="200" y="100"/>
    <mxPoint x="200" y="300"/>
  </Array>
</mxGeometry>
```

---

# 五、常见图表布局模式

## 5.1 流程图布局

```
      开始
       ↓
    [步骤1] ←───┐
       ↓        │
    [步骤2]     │ 循环
       ↓        │
    [条件判断]──┘
      ↙    ↘
   [是]    [否]
    ↓        ↓
  [继续]  [结束]
```

**布局要点**：
- 垂直方向为主要流向
- 决策节点放在分叉点
- 循环返回线路尽量短
- 并行路径水平排列

## 5.2 组织架构图布局

```
                CEO
         ┌───────┼───────┐
      VP1      VP2      VP3
       ↓        ↓        ↓
    ┌────┐   ┌────┐   ┌────┐
    T1 T2   T3 T4   T5 T6
```

**布局要点**：
- 根节点在顶部中央
- 子节点对称分布
- 同层节点水平对齐
- 使用相同间距

## 5.3 UML类图布局

```
    ┌─────────┐
    │  类A   │
    └─────────┘
         ↑
         │
    ┌─────────┐
    │  类B   │
    └─────────┘
         ↑
         │
    ┌─────────┐
    │  类C   │
    └─────────┘
```

**布局要点**：
- 继承关系自下而上
- 关联关系尽量水平
- 接口通常放在关联类旁边
- 保持类图整洁

## 5.4 状态图布局

```
      ┌──────┐
      │ 初始 │
      └──┬───┘
         ↓
      ┌──────┐
      │ 状态A │◄────┐
      └──┬───┘     │
         │         │
      ┌──────┐     │
      │ 状态B │─────┘
      └──┬───┘
         ↓
      ┌──────┐
      │ 结束 │
      └──────┘
```

**布局要点**：
- 循环状态放在一起
- 初始状态在左上角
- 结束状态在右下角
- 状态转换方向一致（通常向下或向右）

---

# 六、调整流程

## 6.1 分析现有布局

1. **识别图表类型**：流程图、架构图、类图等
2. **确定布局风格**：层次、树形、网格等
3. **标记问题区域**：重叠、交叉、孤儿节点等
4. **识别关键路径**：主要流程、核心关系

## 6.2 规划新布局

1. **计算画布大小**：根据元素数量和布局类型
2. **确定网格系统**：选择合适的间距
3. **规划层次结构**：确定节点层级关系
4. **分配坐标位置**：为每个节点分配位置

## 6.3 执行调整

1. **调整节点位置**：修改 `mxGeometry` 的 `x` 和 `y`
2. **调整容器内元素**：修改相对坐标
3. **优化连接线**：必要时调整连接点
4. **验证结果**：检查是否还有干涉

## 6.4 迭代优化

1. **检查可视性**：所有元素是否可见
2. **检查可读性**：文本是否清晰
3. **检查美观性**：布局是否平衡
4. **微调细节**：处理边缘情况

---

# 七、注意事项

## 7.1 保持不变的内容

调整位置时，以下内容**不能修改**：

- 元素 `value`（显示文本）
- 元素 `style`（样式定义）
- 元素 `id`（唯一标识）
- 边的 `source` 和 `target`（连接关系）
- 容器的 `parent` 关系

## 7.2 特殊元素处理

### 7.2.1 文本标签

纯文本标签（无边框）的定位：
```
x = 关联元素的中心x - 标签宽度/2
y = 关联元素的顶部 - 标签高度 - 间距
```

### 7.2.2 注释元素

注释元素应放置在相关元素附近：
```
偏移量 = 20px
位置 = 目标元素的边角 + 偏移量
```

## 7.3 边界检查

确保所有元素在画布范围内：

```
x >= 0 AND x + width <= canvas_width
y >= 0 AND y + height <= canvas_height
```

## 7.4 保存原位置

建议在修改前备份原位置信息：

```xml
<!-- 原位置作为注释保留 -->
<!-- original: x=100,y=200 -->
<mxCell id="n1" vertex="1" parent="1">
  <mxGeometry x="150" y="180" width="140" height="60" as="geometry"/>
</mxCell>
```

---

# 八、参考资源

> 详细的 draw.io XML 格式说明请参考：
> - [drawio-format-adapter/SKILL.md](../drawio-format-adapter/SKILL.md)
> - [reference/xml-reference.md](../../reference/xml-reference.md)