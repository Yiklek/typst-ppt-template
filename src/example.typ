#import "@preview/touying:0.8.1": pause, themes
#import themes.metropolis: title-slide
#import "@preview/cetz:0.5.3"
#import "@preview/fletcher:0.6.0" as fl
#import "@preview/lilaq:0.6.0" as lq
#import "/lib/lib.typ": accent, card, deck

#show: deck.with(
  title: [Typst 幻灯片模板],
  subtitle: [Touying · Metropolis · 16:9],
  author: [功能示例],
)

#title-slide()

== 01 / 双栏布局与卡片

#grid(
  columns: (1fr, 1fr), gutter: 12pt,
  card([01 · CONTENT], [文档入口], [`src/example.typ` 存放标题、正文和演示顺序。]),
  card([02 · STYLE], [共享样式], [`lib/lib.typ` 存放主题、字体和可复用卡片。]),
)

== 02 / CeTZ：折线与数据标签

#align(center, cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for y in (1, 2, 3) {
    line((0, y), (8.5, y), stroke: rgb("#d3e5e4"))
  }
  line((0, 0), (8.5, 0), stroke: rgb("#60777a"))
  line((1, 2.8), (4.2, 2.1), (7.4, 1.4), stroke: 2pt + accent)
  for (x, y, value, label) in (
    (1, 2.8, [24 分钟], [批次 1]),
    (4.2, 2.1, [18 分钟], [批次 2]),
    (7.4, 1.4, [12 分钟], [批次 3]),
  ) {
    circle((x, y), radius: .09, fill: accent, stroke: none)
    content((x, y + .35), value)
    content((x, -.35), label)
  }
}))

== 03 / CeTZ：节点与箭头

#align(center, cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (x, label) in ((0, [输入]), (4, [处理]), (8, [输出])) {
    rect((x, 0), (x + 2.7, 1.25), radius: .16, fill: rgb("#edf6f5"), stroke: accent)
    content((x + 1.35, .625), label)
  }
  for x in (2.85, 6.85) {
    line((x, .625), (x + 1, .625), stroke: 1.4pt + accent, mark: (end: ">"))
  }
}))

== 04 / CeTZ：区域与引线标注

#align(center, cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((0, 0), (7, 3.8), stroke: 1pt + accent)
  rect((.25, 2.7), (6.75, 3.55), fill: accent, stroke: none)
  content((3.5, 3.12), text(fill: white)[标题区])
  rect((.25, .3), (3.9, 2.45), fill: rgb("#edf6f5"), stroke: none)
  rect((4.15, .3), (6.75, 2.45), fill: rgb("#e5edef"), stroke: none)
  content((2.075, 1.375), [主图])
  content((5.45, 1.375), text(size: .8em)[侧栏])
  line((7.85, 1.375), (7.12, 1.375), stroke: accent, mark: (end: ">"))
  content((9.75, 1.375), text(size: .8em)[引线标注])
}))

== 05 / Fletcher：条件分支与回路

#align(center, fl.diagram(
  spacing: (24pt, 18pt), node-stroke: accent, node-fill: rgb("#edf6f5"),
  fl.node((0, 0), [编辑], corner-radius: 3pt),
  fl.node((1, 0), [校验], corner-radius: 3pt),
  fl.node((2, 0), [通过？], shape: "diamond"),
  fl.node((3, 0), [发布], corner-radius: 3pt),
  fl.edge((0, 0), (1, 0), "-|>"),
  fl.edge((1, 0), (2, 0), "-|>"),
  fl.edge((2, 0), (3, 0), [是], "-|>"),
  fl.edge((2, 0), (0, 0), [否], "-|>", bend: 35deg),
))

== 06 / Lilaq：多序列折线图

#align(center, text(size: 9pt, lq.diagram(
  width: 12cm, height: 4cm,
  xlabel: [批次], ylabel: [用时（分钟）],
  lq.plot((1, 2, 3), (24, 18, 12), label: [任务 A], mark: "o"),
  lq.plot((1, 2, 3), (21, 17, 15), label: [任务 B], mark: "s"),
)))

== 07 / Fletcher 官方 Demo：文件读取状态机

#align(center, text(size: 12pt, fl.diagram(
  node-stroke: .1em,
  node-fill: gradient.radial(blue.lighten(90%), blue, center: (30%, 20%), radius: 80%),
  spacing: 4em,
  fl.node((-0.85, 0), `open(path)`, fill: none, stroke: none),
  fl.edge("-|>"),
  fl.node((0, 0), `reading`, radius: 2em),
  fl.edge(`read()`, "-|>"),
  fl.node((1, 0), `eof`, radius: 2em),
  fl.edge(`close()`, "-|>"),
  fl.node((2, 0), `closed`, radius: 2em, extrude: (-2.5, 0)),
  fl.edge((0, 0), `read()`, "--|>", loop: top, size: 3em),
  fl.edge((0, 0), (2, 0), `close()`, "-|>", bend: -40deg),
)))

#text(size: 10pt)[来源：#link("https://typst.app/universe/package/fletcher/")[Fletcher · Typst Universe]]

== 08 / Lilaq 官方 Demo：带数值标签的柱状图

#let xs = range(9)
#let ys = (12, 51, 23, 36, 38, 15, 10, 22, 86)
#align(center, text(size: 11pt, lq.diagram(
  width: 12cm, height: 5cm,
  xaxis: (subticks: none),
  lq.bar(xs, ys),
  ..xs.zip(ys).map(((x, y)) => {
    let label-align = if y > 12 { top } else { bottom }
    lq.place(x, y, pad(0.2em)[#y], align: label-align)
  }),
)))

#text(size: 10pt)[来源：#link("https://lilaq.org/docs/examples/bar-plot-with-numbers")[Lilaq · Bar plot with numbers]]

== 09 / Codly：代码差异

用 `diff-py` 同时展示增删标记和 Python 语法高亮。

#import "@preview/codly:2.0.0"
#codly.new(raw(
  " def double(value):\n-    return value + value\n+    return value * 2",
  lang: "diff-py", block: true,
))

#text(size: 10pt)[改编自 #link("https://typst.app/universe/package/codly/")[Codly · Diff 示例]]

== 10 / Chronos：消息与自调用

#import "@preview/chronos:0.3.0"
#align(center, chronos.diagram({
  import chronos: _par, _seq
  _par("Alice")
  _par("Bob")
  _seq("Alice", "Bob", comment: "Hello")
  _seq("Bob", "Bob", comment: "Think")
  _seq("Bob", "Alice", comment: "Hi")
}))

#text(size: 10pt)[来源：#link("https://typst.app/universe/package/chronos/")[Chronos · Basic sequences]]

== 11 / Lovelace：二分查找伪代码

用嵌套列表表示控制流，用数学公式表示下标与区间。

#import "@preview/lovelace:0.3.1": pseudocode-list
#text(size: 14pt, pseudocode-list[
  + $l <- 0$, $r <- n - 1$
  + *while* $l <= r$
    + $m <- floor((l + r) / 2)$
    + *if* $A_m = x$ *then return* $m$
    + *if* $A_m < x$ *then* $l <- m + 1$
    + *else* $r <- m - 1$
  + *return* $-1$
])

#text(size: 10pt)[改编自 #link("https://typst.app/universe/package/lovelace/")[Lovelace · pseudocode-list 示例]]

== 12 / Typst 表格：交替行底色与数值对齐

#table(
  columns: (1.4fr, 1fr, 1fr, 1fr, 1fr),
  align: (left, right, right, right, right),
  inset: (x: 10pt, y: 7pt),
  stroke: none,
  fill: (_, y) => if y == 0 { accent } else if calc.odd(y) { rgb("#edf6f5") },
  table.header(
    ..([任务], [批次 1（分钟）], [批次 2（分钟）], [批次 3（分钟）], [首末差值])
      .map(label => text(fill: white, weight: "bold", label)),
  ),
  [任务 A], [24], [18], [12], [*12 分钟*],
  [任务 B], [21], [17], [15], [*6 分钟*],
)

== 13 / Touying：逐步显示

第一步：$a = 2, quad b = 3$

#pause

第二步：$a + b = 5$

== 14 / Typst：有序列表与嵌套列表

+ 输入
  - CSV
  - JSON
+ 输出
  - SVG
  - PDF
