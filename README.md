# typst-ppt

用 Typst 和 [Touying](https://typst.app/universe/package/touying/) 制作 16:9 中文幻灯片。模板基于 Metropolis 主题，使用思源黑体，输出可直接放映的 PDF，不生成 `.pptx`。

## 快速开始

安装 [Typst](https://github.com/typst/typst) 0.15 或更高版本和 [just](https://just.systems/)，在项目根目录执行：

```sh
just all --no-link
```

首次构建需要联网下载字体及 Typst 包。`--no-link` 将字体放在项目的 `fonts/` 目录。macOS 和 Linux 下载字体时需要 `curl` 和 `unzip`。

打开 `build/example.pdf` 查看示例。编辑 [src/example.typ](src/example.typ) 修改封面和正文，或复制为 `src/talk.typ` 开始自己的演示。用 `==` 开启一页，`#pause` 后的内容会在下一张 PDF 页面出现。

```sh
just watch src/example.typ   # 保存后自动重新编译
just build src/example.typ   # 只编译指定入口
just compile                 # 编译 src/ 下的所有入口
```

## 示例索引

编号对应幻灯片标题，不是 PDF 页码。

| 编号 | 示例 | 使用的组件 |
| --- | --- | --- |
| 01 | 双栏卡片 | [共享主题与卡片](lib/lib.typ) |
| 02–04 | 折线图、流程图、版式标注 | CeTZ |
| 05、07 | 判断分支、文件读取状态机 | Fletcher |
| 06、08 | 多序列折线图、带数值标签的柱状图 | Lilaq |
| 09–11 | 代码差异、消息时序、算法伪代码 | Codly、Chronos、Lovelace |
| 12–14 | 表格、逐步揭示、嵌套列表 | Typst、Touying |
