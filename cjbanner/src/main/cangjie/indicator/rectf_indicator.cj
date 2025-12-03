/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package cjbanner.indicator

import ohos.state_macro_manage.*
import std.math.*
import ohos.hilog.*
import cjbanner.config.IndicatorConfig


struct  Point {
    var x: Float64 = 0.0
    var y: Float64 = 0.0

    init(x: Float64, y: Float64) {
        this.x = x
        this.y = y
    }
}

struct Rect {
    var x: Float64 = 0.0
    var y: Float64 = 0.0
    var width: Float64 = 0.0
    var height: Float64 = 0.0

    init(x: Float64, y: Float64, width: Float64, height: Float64) {
        this.x = x
        this.y = y
        this.width = width
        this.height = height
    }
}

@Component
public class RectFIndicator {
    private var settings: RenderingContextSettings = RenderingContextSettings(antialias: true)
    private var context2D: CanvasRenderingContext2D = CanvasRenderingContext2D(this.settings)
    @Watch[watchIndicatorConfig]
    @Link
    var indicatorConfig: IndicatorConfig

    var undefinedFunction: ?() -> Unit = None
    private var canvasHasReady: Bool = false
    private var onReadyNext: ?() -> Unit = undefinedFunction
    private var currentHeight: Float64 = 0.0
    private var currentWidth: Float64 = 0.0

    @State
    var compWidth: Float64 = 0.0
    @State
    var compHeight: Float64 = 0.0

    var lastCompWidth: Float64 = 0.0
    var lastCompHeight: Float64 = 0.0

    func watchIndicatorConfig() {
        this.calculateCompWH()
    }

    public override func aboutToAppear(): Unit {
        this.calculateCompWH()
    }

    func build() {
        Canvas(this.context2D).onReady(
            {
                =>
                this.canvasHasReady = true
                if (let Some(v) <- this.onReadyNext) {
                    v()
                    this.onReadyNext = this.undefinedFunction
                }
            }
        ).onAreaChange(
            {
                oldValue, newValue =>
                this.currentWidth = newValue.width
                this.currentHeight = newValue.height
                Hilog.debug(0x00, "RectFIndicator",
                    "dodo onAreaChange  this.currentWidth=${this.currentWidth}   this.currentHeight=${ this.currentHeight}"
                )
                this.drawIndicatorExecute()
            }
        ).width(this.compWidth).height(this.compHeight)
    }

    // 计算组件宽高
    func calculateCompWH() {
        let space = this.indicatorConfig.getIndicatorSpace() * Float64(this.indicatorConfig.getIndicatorSize() - 1)
        let normal = this.indicatorConfig.getNormalWidth() * Float64(this.indicatorConfig.getIndicatorSize() - 1)
        this.compWidth = space + normal + this.indicatorConfig.getSelectedWidth()
        this.compHeight = this.indicatorConfig.getHeight()

        if (this.compWidth == this.lastCompWidth && this.compHeight == this.lastCompHeight) {
            this.drawIndicatorExecute()
        }

        this.lastCompHeight = this.compHeight
        this.lastCompWidth = this.compWidth
        Hilog.debug(0x00, "RectFIndicator",
            "dodo onAreaChange  this.compWidth=${this.compWidth} this.compHeight=${this.compHeight}")
    }

    /**
     * 为了保证执行方法在canvas的onReay之后
     * 如果onReady未初始化,则将最新的绘制生命周期绑定到onReadNext上
     * 待onReady执行的时候执行
     * @param nextFunction 下一个方法
     */
    func runNextFunction(nextFunction: () -> Unit) {
        if (!this.canvasHasReady) {
            // canvas未初始化完成
            this.onReadyNext = nextFunction
        } else {
            nextFunction()
        }
    }

    func drawIndicatorExecute() {
        this.runNextFunction(drawIndicator)
    }

    func drawIndicator(): Unit {
        this.context2D.clearRect(0.0, 0.0, this.currentWidth, this.currentHeight)

        let count = this.indicatorConfig.getIndicatorSize()
        if (count <= 1) {
            return
        }
        var left: Float64 = 0.0
        for (i in 0..count) {
            let color = if (this.indicatorConfig.getCurrentPosition() == Int32(i)) {
                this.indicatorConfig.getSelectedColor()
            } else {
                this.indicatorConfig.getNormalColor()
            }
            let indicatorWidth = if (this.indicatorConfig.getCurrentPosition() == Int32(i)) {
                this.indicatorConfig.getSelectedWidth()
            } else {
                this.indicatorConfig.getNormalWidth()
            }

            this.context2D.beginPath()
            this.context2D.fillStyle(color)
            this.context2D.strokeStyle(color)
            let rect = Rect(left, 0.0, Float64(indicatorWidth), Float64(this.indicatorConfig.getHeight()))
            this.drawRoundedRect(rect, this.indicatorConfig.getRadius(), this.context2D)

            this.context2D.fill()

            left = left + Float64(indicatorWidth) + Float64(this.indicatorConfig.getIndicatorSpace())
        }
    }

    func drawRoundedRect(rect: Rect, r: Float64, ctx: CanvasRenderingContext2D) {
        let ptA = Point(rect.x + r, rect.y)
        let ptB = Point(rect.x + rect.width, rect.y)
        let ptC = Point(rect.x + rect.width, rect.y + rect.height)
        let ptD = Point(rect.x, rect.y + rect.height)
        let ptE = Point(rect.x, rect.y)

        ctx.beginPath()

        ctx.moveTo(ptA.x, ptA.y)
        ctx.arcTo(ptB.x, ptB.y, ptC.x, ptC.y, r)
        ctx.arcTo(ptC.x, ptC.y, ptD.x, ptD.y, r)
        ctx.arcTo(ptD.x, ptD.y, ptE.x, ptE.y, r)
        ctx.arcTo(ptE.x, ptE.y, ptA.x, ptA.y, r)

        ctx.stroke()
    }
}
