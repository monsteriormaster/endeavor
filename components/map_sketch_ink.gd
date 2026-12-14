extends Control
## 涂鸦的「画布」—— 只负责把 `map_sketch.gd` 的状态画出来。
##
## ▍为什么单独一个节点
##   笔迹要压在图标与 HUD **之上**；而收鼠标事件的那个节点必须待在图标**之下**
##   （否则它会挡住图标的悬浮与点击）。一个节点做不到这两件事，于是拆成
##   「下面一个管输入、上面一个只管画」。
##
## ▍挂在哪、谁建它
##   由 `map_sketch.gd::_ready()` 建出来，挂在它自己创建的子 `CanvasLayer`
##   （`INK_LAYER = 40`）下 —— 层随场景存亡，不用另外清理，也没有跨场景残留。
##
## ▍坐标系
##   CanvasLayer 恒无变换，本节点铺满视口、原点在 (0,0)，
##   所以**本节点的局部坐标就是视口坐标**，和 `map_sketch.gd` 里存的点同一套，
##   中间不做换算。
##
## ▍本节点不吃输入
##   `mouse_filter` 由 `map_sketch.gd` 设为 IGNORE。它只是一张透明纸。

## 数据源（`map_sketch.gd` 实例）。
## 弱类型是**故意的**：两个脚本互相引用，写死类型会成环。
var sketch = null


func _draw() -> void:
	if not is_instance_valid(sketch):
		return
	sketch.paint(self)
