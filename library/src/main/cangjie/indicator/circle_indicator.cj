/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package cjbanner.indicator

internal import ohos.base.*
internal import ohos.component.*
internal import ohos.state_manage.*
internal import ohos.display.*
import ohos.state_macro_manage.*
import std.math.*
import ohos.hilog.*
import cjbanner.config.IndicatorConfig

@Component
public class CircleIndicator {
    private var settings: RenderingContextSettings = RenderingContextSettings(antialias: true)
    private var context2D: CanvasRenderingContext2D = CanvasRenderingContext2D(this.settings)

    @Watch[watchIndicatorConfig]
    @Link
    var indicatorConfig: IndicatorConfig

    let PADDING_HEIGHT: Float64 = 4.0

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

    protected override func aboutToAppear() {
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
                old, new =>
                this.currentWidth = new.width
                this.currentHeight = new.height
                this.drawIndicatorExecute()
            }
        ).width(this.compWidth).height(this.compHeight)
    }

    // 计算组件宽高
    func calculateCompWH() {
        let mNormalRadius = this.indicatorConfig.getNormalWidth()
        let mSelectedRadius = this.indicatorConfig.getSelectedWidth()
        //考虑当 选中和默认 的大小不一样的情况
        let calculateHeight = max(mSelectedRadius, mNormalRadius)
        //间距*（总数-1）+选中宽度+默认宽度*（总数-1）
        let width = this.indicatorConfig.getIndicatorSpace() + Float64(this.indicatorConfig.getIndicatorSize() - 1) *
            this.indicatorConfig.getIndicatorSpace() + this.indicatorConfig.getSelectedWidth() +
            this.indicatorConfig.getNormalWidth() * Float64(this.indicatorConfig.getIndicatorSize() - 1)
        this.compWidth = width
        this.compHeight = calculateHeight + this.PADDING_HEIGHT

        if (this.compWidth == this.lastCompWidth && this.compHeight == this.lastCompHeight) {
            this.drawIndicatorExecute()
        }

        this.lastCompHeight = this.compHeight
        this.lastCompWidth = this.compWidth

        Hilog.debug(0x0000, "CircleIndicator",
            "dodo onAreaChange  this.compWidth=${this.compWidth} ${this.compHeight} this.compHeight")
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
        this.runNextFunction(this.drawIndicator)
    }

    func drawIndicator(): Unit {
        this.context2D.clearRect(0.0, 0.0, this.currentWidth, this.currentHeight)
        let count = this.indicatorConfig.getIndicatorSize()
        if (count <= 1) {
            return
        }
        var left: Float64 = this.indicatorConfig.getIndicatorSpace() / 2.0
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

            let radius: Float64 = if (this.indicatorConfig.getCurrentPosition() == Int32(i)) {
                Float64(this.indicatorConfig.getSelectedWidth()) / 2.0
            } else {
                Float64(this.indicatorConfig.getNormalWidth()) / 2.0
            }

            this.context2D.beginPath()
            this.context2D.fillStyle(color)

            let centerX = Float64(left) + radius
            let maxRadius = max(this.indicatorConfig.getSelectedWidth(), this.indicatorConfig.getNormalWidth())

            Hilog.debug(0x0000, "CircleIndicator", "dodo centerX=${centerX}  maxRadius=${maxRadius}  radius= $radius{}")
            this.context2D.arc(centerX, (maxRadius / 2.0 + this.PADDING_HEIGHT / 2.0), radius, 0.0, 2.0 * Float64.getPI(),
                anticlockwise: false)
            this.context2D.fill()

            left = left + indicatorWidth + this.indicatorConfig.getIndicatorSpace()
        }
    }
}
