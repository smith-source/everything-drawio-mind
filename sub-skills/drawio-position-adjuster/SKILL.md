---
name: drawio-position-adjuster
description: Adjusts element positions in Drawio XML files to ensure beautiful layout, avoid interference, and meet expectations. Only modifies positions; does not change element content.
---

# draw.io Position Adjuster

This document explains how to adjust element positions in draw.io XML files to ensure reasonable element layout during visualization and avoid interference.

> **Important Note:** This skill only adjusts element positions (`mxGeometry`); it does not modify element content, styles, or connection relationships.

---

# 1. Layout Principles

## 1.1 Basic Layout Rules

When adjusting element positions, the following principles must be followed:

- **Items cannot cross or overlap with each other**
- **Minimize line crossings**
- **Lines cannot pass through items**
- **Orphan items (without connections) can only appear as comments or descriptions**
- **Maintain container nesting structure unchanged**

## 1.2 Layout Styles

Choose appropriate layout style based on chart type:

| Chart Type | Layout Style | Recommended Direction |
|---------|---------|----------|
| Flowchart | Hierarchical Layout | Top-down |
| Organization Chart | Tree Layout | Top-down |
| Class Diagram | Grid Layout | Top-down or left-to-right |
| State Diagram | Circular Layout | Circular direction |
| Sequence Diagram | Horizontal Layout | Left-to-right |
| Architecture Diagram | Layered Layout | Top-down |

---

# 2. Element Size Adjustment

## 2.1 Size Adjustment Principles

When adjusting element sizes, the following principles must be followed:

- **Text must be fully contained within element boundaries**
- **Maintain adequate padding around text**
- **Preserve aspect ratio for icon-based elements**
- **Keep element sizes consistent within the same hierarchy level**

## 2.2 Text Sizing Guidelines

### 2.2.1 Basic Size Requirements

| Text Content | Minimum Width | Minimum Height | Recommended Padding |
|-------------|---------------|----------------|---------------------|
| Short text (≤10 chars) | 100px | 40px | 10px horizontal, 8px vertical |
| Medium text (11-20 chars) | 140px | 50px | 12px horizontal, 10px vertical |
| Long text (21-30 chars) | 180px | 60px | 14px horizontal, 12px vertical |
| Multi-line text | Calculate per line | Calculate per line | 12px horizontal, 10px vertical |

### 2.2.2 Font Size Considerations

| Font Size | Line Height | Recommended Element Height |
|----------|-------------|----------------------------|
| 10px | 14px | 40px minimum |
| 12px | 17px | 50px minimum |
| 14px | 20px | 60px minimum |
| 16px | 23px | 70px minimum |

## 2.3 Calculation Methods

### 2.3.1 Width Calculation

```
element_width = text_width + (padding_left * 2) + (border_width * 2)

Where:
- text_width: Approximate character count × font_size × 0.6 (for English)
- padding_left: Recommended 12-16px
- border_width: Usually 1-2px (accounted in strokeWidth)
```

**Example:**
```
Text: "Process Data" (13 chars)
Font size: 14px
text_width ≈ 13 × 14 × 0.6 = 109.2px
element_width = 109.2 + (12 × 2) = 133.2px
Rounded to: 140px
```

### 2.3.2 Height Calculation

**For single-line text:**
```
element_height = line_height + (padding_top * 2) + (border_width * 2)

Where:
- line_height: font_size × 1.2 to 1.4
- padding_top: Recommended 10-12px
```

**For multi-line text:**
```
element_height = (line_count × line_height) + (padding_top × 2) +
                 ((line_count - 1) × line_spacing)
```

### 2.3.3 Multi-line Text Handling

When text contains line breaks (`&#xa;`):

```xml
<mxCell id="multiline" value="First Line&#xa;Second Line&#xa;Third Line" vertex="1" parent="1"
  style="whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacingLeft=12;spacingRight=12;spacingTop=10;spacingBottom=10;">
  <mxGeometry x="100" y="100" width="160" height="90" as="geometry"/>
</mxCell>
```

**Calculation:**
- Line count: 3
- Font size: 14px, line height: 20px
- Total text height: 3 × 20 = 60px
- Line spacing: 4px × 2 = 8px
- Padding: 10px × 2 = 20px
- Total height: 60 + 8 + 20 = 88px → rounded to 90px

## 2.4 Shape-Specific Size Considerations

### 2.4.1 Rectangle/Square

Standard rectangular elements can use calculated dimensions directly.

**Example:**
```xml
<mxCell id="rect1" value="Processing Node" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacingLeft=12;spacingRight=12;spacingTop=10;spacingBottom=10;">
  <mxGeometry x="100" y="100" width="150" height="50" as="geometry"/>
</mxCell>
```

### 2.4.2 Rhombus (Diamond)

Rhombus shapes need extra width and height to accommodate diagonal text layout:

```
rhombus_width = calculated_width × 1.5
rhombus_height = calculated_height × 1.3
```

**Example:**
```xml
<mxCell id="decision1" value="Decision?" vertex="1" parent="1"
  style="rhombus;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacingLeft=15;spacingRight=15;spacingTop=12;spacingBottom=12;">
  <mxGeometry x="100" y="100" width="120" height="80" as="geometry"/>
</mxCell>
```

### 2.4.3 Ellipse/Circle

For ellipse shapes with centered text:

```
ellipse_width = calculated_width × 1.3
ellipse_height = calculated_height × 1.2
```

For perfect circles:
```
circle_diameter = max(calculated_width, calculated_height) × 1.2
```

**Example:**
```xml
<mxCell id="start1" value="Start" vertex="1" parent="1"
  style="ellipse;aspect=fixed;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacingLeft=12;spacingRight=12;spacingTop=10;spacingBottom=10;">
  <mxGeometry x="100" y="100" width="80" height="80" as="geometry"/>
</mxCell>
```

### 2.4.4 Cylinder (Database)

Cylinder shapes require extra height for the top ellipse effect:

```
cylinder_height = calculated_height × 1.2
cylinder_width = calculated_width × 1.1
```

**Example:**
```xml
<mxCell id="db1" value="Database" vertex="1" parent="1"
  style="shape=cylinder3;whiteSpace=wrap;html=1;boundedLbl=1;backgroundOutline=1;size=15;align=center;verticalAlign=middle;spacingLeft=12;spacingRight=12;spacingTop=12;spacingBottom=12;">
  <mxGeometry x="100" y="100" width="100" height="80" as="geometry"/>
</mxCell>
```

## 2.5 Spacing Style Attributes

Use these style attributes to control internal spacing:

| Attribute | Description | Recommended Values |
|-----------|-------------|-------------------|
| `spacing` | All-around spacing | 8-12px |
| `spacingTop` | Top padding | 10-14px |
| `spacingBottom` | Bottom padding | 10-14px |
| `spacingLeft` | Left padding | 12-16px |
| `spacingRight` | Right padding | 12-16px |
| `whiteSpace` | Text wrapping | `wrap` for multi-line, `nowrap` for single-line |

**Example usage:**
```xml
style="spacing=10;spacingLeft=14;spacingRight=14;spacingTop=12;spacingBottom=12;whiteSpace=wrap;"
```

## 2.6 Automatic Size Adjustment Workflow

### 2.6.1 Size Verification Process

1. **Analyze text content**
   - Count characters and lines
   - Identify font size and style
   - Check for special characters (Chinese characters may need more space)

2. **Calculate minimum dimensions**
   - Apply width calculation formula
   - Apply height calculation formula
   - Add shape-specific multipliers

3. **Adjust element dimensions**
   - Update `mxGeometry width` and `height`
   - Ensure values are multiples of 10 (for grid alignment)
   - Maintain minimum size constraints

4. **Verify text containment**
   - Ensure no text overflow
   - Check vertical alignment
   - Validate horizontal alignment

### 2.6.2 Common Size Issues and Solutions

| Issue | Cause | Solution |
|-------|-------|----------|
| Text cut off | Element too narrow | Increase width by 10-20px |
| Text overflow | Element too short | Increase height by 10-20px |
| Too much whitespace | Element oversized | Reduce dimensions by 10px |
| Asymmetric spacing | Incorrect spacing attributes | Adjust spacingTop/Bottom/Left/Right |

## 2.7 Example Size Adjustments

### Before (Text Overflow):

```xml
<mxCell id="bad1" value="This is very long text that overflows the element" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;">
  <mxGeometry x="100" y="100" width="100" height="40" as="geometry"/>
</mxCell>
```

### After (Properly Sized):

```xml
<mxCell id="good1" value="This is very long text&#xa;that overflows the element" vertex="1" parent="1"
  style="rounded=1;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacingLeft=14;spacingRight=14;spacingTop=12;spacingBottom=12;">
  <mxGeometry x="100" y="100" width="220" height="80" as="geometry"/>
</mxCell>
```

---

# 3. Position Adjustment Strategies

## 3.1 Grid Layout

Use standard grid system for layout to ensure even element spacing:

```
Horizontal spacing = 180px
Vertical spacing = 120px
Node width = 140px (rectangle) or 160px (with text)
Node height = 60px (rectangle) or 80px (rhombus)
```

### 3.1.1 Calculation Formula

- **Horizontal position:** `x = col_index * 180 + margin_left`
- **Vertical position:** `y = row_index * 120 + margin_top`

### 3.1.2 Example

```xml
<!-- Row 1, Column 1 -->
<mxCell id="n1" vertex="1" parent="1">
  <mxGeometry x="40" y="40" width="140" height="60" as="geometry"/>
</mxCell>

<!-- Row 1, Column 2 -->
<mxCell id="n2" vertex="1" parent="1">
  <mxGeometry x="220" y="40" width="140" height="60" as="geometry"/>
</mxCell>

<!-- Row 2, Column 1 -->
<mxCell id="n3" vertex="1" parent="1">
  <mxGeometry x="40" y="160" width="140" height="60" as="geometry"/>
</mxCell>
```

## 3.2 Hierarchical Layout

Suitable for flowcharts, decision trees, and other charts with hierarchical structure:

```
Level 0: Root node (top center)
Level 1: Direct child nodes
Level 2: Grandchild nodes
...
```

### 3.2.1 Hierarchical Layout Principles

1. **Parent nodes located above and centered relative to child nodes**
2. **Same-level nodes arranged horizontally**
3. **Level spacing greater than row spacing** for easier connection

### 3.2.2 Rhombus Node Special Handling

Rhombus (decision) nodes need more horizontal space:
```
Rhombus width = 140px
Rhombus height = 80px
Vertical space reserved = 100px
```

## 3.3 Tree Layout

Suitable for organization charts, inheritance relationship diagrams, etc.:

```
Root node: Top center
Child nodes: Uniformly distributed below parent node
Branch angle: Keep within 45° to avoid excessive dispersion
```

### 3.3.1 Alignment Strategy

- **Odd number of child nodes:** One centered, others symmetrically distributed
- **Even number of child nodes:** Symmetrically distributed on both sides of central axis

## 3.4 Circular Layout

Suitable for state diagrams, circular processes, etc.:

```
Center point: (canvas_width/2, canvas_height/2)
Radius: Adjust based on element count
Angle interval: 360° / element count
```

### 3.4.1 Calculation Formula

```
x = center_x + radius * cos(angle)
y = center_y + radius * sin(angle)
```

---

# 4. Container Internal Layout

## 4.1 Relative Coordinates

Elements within containers use coordinates relative to the container:

```xml
<!-- Container -->
<mxCell id="group1" vertex="1" parent="1">
  <mxGeometry x="100" y="100" width="400" height="300" as="geometry"/>
</mxCell>

<!-- Elements within container: coordinates relative to group1 -->
<mxCell id="child1" vertex="1" parent="group1">
  <mxGeometry x="20" y="40" width="100" height="60" as="geometry"/>
</mxCell>
```

## 4.2 Swimlane Layout

Swimlane containers typically include title bars; child elements need to avoid title bars:

```
startSize = 30px (default title bar height)
Child element y coordinate >= startSize + padding
```

### 4.2.1 Swimlane Internal Layout Example

```xml
<!-- Swimlane container -->
<mxCell id="swimlane1" value="Swimlane 1" style="swimlane;startSize=30;" vertex="1" parent="1">
  <mxGeometry x="100" y="100" width="400" height="300" as="geometry"/>
</mxCell>

<!-- Elements within swimlane -->
<mxCell id="lane1-n1" vertex="1" parent="swimlane1">
  <mxGeometry x="20" y="40" width="100" height="60" as="geometry"/>
</mxCell>
```

## 4.3 Nested Containers

For multi-layer nested containers, coordinates at each level are relative to its parent container:

```
Absolute position = Parent container position + Relative position
```

---

# 5. Strategies to Avoid Interference

## 5.1 Detecting Overlap

### 5.1.1 Rectangle Collision Detection

Condition for two rectangles to overlap:

```
(x1 < x2 + width2) AND (x1 + width1 > x2) AND
(y1 < y2 + height2) AND (y1 + height1 > y2)
```

### 5.1.2 Safe Spacing

Reserve safe spacing between elements:

```
Minimum horizontal spacing = 40px
Minimum vertical spacing = 40px
```

## 5.2 Handling Overlap

### 5.2.1 Horizontal Separation

When horizontal overlap is detected, move element away:

```
new_x = existing_x + existing_width + min_spacing
```

### 5.2.2 Vertical Separation

When vertical overlap is detected, move element down:

```
new_y = existing_y + existing_height + min_spacing
```

## 5.3 Reducing Line Crossings

### 5.3.1 Using Orthogonal Edges

Set edge style to orthogonal routing:

```xml
<mxCell edge="1" source="n1" target="n2"
  style="edgeStyle=orthogonalEdgeStyle;rounded=1;">
  <mxGeometry relative="1" as="geometry"/>
</mxCell>
```

### 5.3.2 Adjusting Node Positions

Place tightly connected nodes in adjacent positions to reduce long lines:

```
Original layout: A(0,0) → B(400,0) → C(400,400)
Optimized: A(0,0) → B(180,0) → C(180,120)
```

### 5.3.3 Grouping Related Nodes

Place related nodes together and use containers for grouping:

```xml
<!-- Container -->
<mxCell id="related-group" style="group;" vertex="1" parent="1">
  <mxGeometry x="100" y="100" width="400" height="200" as="geometry"/>
</mxCell>

<!-- Related nodes -->
<mxCell id="n1" vertex="1" parent="related-group">...</mxCell>
<mxCell id="n2" vertex="1" parent="related-group">...</mxCell>
<mxCell id="n3" vertex="1" parent="related-group">...</mxCell>
```

## 5.4 Avoiding Lines Passing Through Items

### 5.4.1 Adjusting Connection Points

Use `entryX`/`entryY` and `exitX`/`exitY` to control connection positions:

```xml
<mxCell edge="1" source="n1" target="n2"
  style="exitX=1;exitY=0.5;entryX=0;entryY=0.5;">
  <mxGeometry relative="1" as="geometry"/>
</mxCell>
```

### 5.4.2 Routing Optimization

Let lines bypass obstacles using additional path points:

```xml
<mxGeometry relative="1" as="geometry">
  <Array as="points">
    <mxPoint x="200" y="100"/>
    <mxPoint x="200" y="300"/>
  </Array>
</mxGeometry>
```

---

# 6. Common Chart Layout Patterns

## 6.1 Flowchart Layout

```
      Start
       ↓
    [Step 1] ←───┐
       ↓        │
    [Step 2]     │ Loop
       ↓        │
    [Decision]──┘
      ↙    ↘
   [Yes]    [No]
    ↓        ↓
  [Continue]  [End]
```

**Layout Points:**
- Vertical direction as main flow
- Decision nodes at branch points
- Loop return lines as short as possible
- Parallel paths arranged horizontally

## 6.2 Organization Chart Layout

```
                CEO
         ┌───────┼───────┐
      VP1      VP2      VP3
       ↓        ↓        ↓
    ┌────┐   ┌────┐   ┌────┐
    T1 T2   T3 T4   T5 T6
```

**Layout Points:**
- Root node at top center
- Child nodes symmetrically distributed
- Same-level nodes horizontally aligned
- Use same spacing

## 6.3 UML Class Diagram Layout

```
    ┌─────────┐
    │  Class A   │
    └─────────┘
         ↑
         │
    ┌─────────┐
    │  Class B   │
    └─────────┘
         ↑
         │
    ┌─────────┐
    │  Class C   │
    └─────────┘
```

**Layout Points:**
- Inheritance relationships bottom-to-top
- Association relationships mostly horizontal
- Interfaces usually placed next to associated classes
- Keep class diagrams clean

## 6.4 State Diagram Layout

```
      ┌──────┐
      │ Initial │
      └──┬───┘
         ↓
      ┌──────┐
      │ State A │◄────┐
      └──┬───┘     │
         │         │
      ┌──────┐     │
      │ State B │─────┘
      └──┬───┘
         ↓
      ┌──────┐
      │ End │
      └──────┘
```

**Layout Points:**
- Loop states placed together
- Initial state at top-left
- End state at bottom-right
- State transition direction consistent (usually downward or rightward)

---

# 7. Adjustment Process

## 7.1 Analyzing Existing Layout

1. **Identify chart type:** Flowchart, architecture diagram, class diagram, etc.
2. **Determine layout style:** Hierarchical, tree, grid, etc.
3. **Mark problem areas:** Overlaps, crossings, orphan nodes, etc.
4. **Identify key paths:** Main processes, core relationships

## 7.2 Planning New Layout

1. **Calculate canvas size:** Based on element count and layout type
2. **Determine grid system:** Choose appropriate spacing
3. **Plan hierarchy:** Determine node hierarchy relationships
4. **Assign coordinate positions:** Assign positions to each node

## 7.3 Executing Adjustments

1. **Adjust node positions:** Modify `x` and `y` in `mxGeometry`
2. **Adjust container elements:** Modify relative coordinates
3. **Optimize connection lines:** Adjust connection points if necessary
4. **Verify results:** Check for remaining interference

## 7.4 Iterative Optimization

1. **Check visibility:** Are all elements visible?
2. **Check readability:** Is text clear?
3. **Check aesthetics:** Is layout balanced?
4. **Fine-tune details:** Handle edge cases

---

# 8. Precautions

## 8.1 Content to Keep Unchanged

When adjusting positions, the following content **cannot be modified:**

- Element `value` (display text)
- Element `style` (style definition)
- Element `id` (unique identifier)
- Edge `source` and `target` (connection relationships)
- Container `parent` relationships

## 8.2 Special Element Handling

### 8.2.1 Text Labels

Positioning of text-only labels (without borders):
```
x = Related element center x - Label width/2
y = Related element top - Label height - Spacing
```

### 8.2.2 Annotation Elements

Annotation elements should be placed near related elements:
```
Offset = 20px
Position = Target element corner + Offset
```

## 8.3 Boundary Checking

Ensure all elements are within canvas range:

```
x >= 0 AND x + width <= canvas_width
y >= 0 AND y + height <= canvas_height
```

## 8.4 Saving Original Positions

It's recommended to backup original position information before modification:

```xml
<!-- Keep original position as comment -->
<!-- original: x=100,y=200 -->
<mxCell id="n1" vertex="1" parent="1">
  <mxGeometry x="150" y="180" width="140" height="60" as="geometry"/>
</mxCell>
```

---

# 9. Reference Resources

> For detailed draw.io XML format explanations, please refer to:
> - [drawio-format-adapter/SKILL.md](../drawio-format-adapter/SKILL.md)
> - [reference/xml-reference.md](reference/xml-reference.md)