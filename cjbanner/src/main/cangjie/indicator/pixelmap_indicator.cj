/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package cjbanner.indicator

import ohos.state_macro_manage.*
import std.math.*
import ohos.hilog.*
import cjbanner.config.IndicatorConfig

@Component
public class PixelMapIndicator {
    private var settings: RenderingContextSettings = RenderingContextSettings(antialias: true)
    private var context2D: CanvasRenderingContext2D = CanvasRenderingContext2D(this.settings)
    @Watch[watchIndicatorConfig]
    @Link
    var indicatorConfig: IndicatorConfig

    func watchIndicatorConfig() {
        this.calculateCompWH()
    }

    public override func aboutToAppear(): Unit {
        this.calculateCompWH()
    }

    var undefinedFunction: ?() -> Unit = None
    private var canvasHasReady: Bool = false
    private var pixOnReadyNext: ?() -> Unit = undefinedFunction
    private var currentHeight: Float64 = 0.0
    private var currentWidth: Float64 = 0.0

    @State
    var compWidth: Float64 = 0.0
    @State
    var compHeight: Float64 = 0.0

    var lastCompWidth: Float64 = 0.0
    var lastCompHeight: Float64 = 0.0

    func build() {
        Canvas(this.context2D).onReady(
            {
                =>
                this.canvasHasReady = true
                if (let Some(v) <- this.pixOnReadyNext) {
                    v()
                    this.pixOnReadyNext = this.undefinedFunction
                }
            }
        ).onAreaChange(
            {
                pxiOldValue, newValue =>
                this.currentWidth = newValue.width
                this.currentHeight = newValue.height
                this.drawIndicatorExecute()
            }
        ).width(this.compWidth).height(this.compHeight)
    }

    // 计算组件宽高
    func calculateCompWH() {
        let mNormalRadius = this.indicatorConfig.getNormalWidth()
        let mSelectedRadius = this.indicatorConfig.getSelectedWidth()
        //考虑当 选中和默认 的大小不一样的情况
        let calculateHeight:Float64 = this.indicatorConfig.getHeight()
        //间距*（总数-1）+选中宽度+默认宽度*（总数-1）
        let width = this.indicatorConfig.getIndicatorSpace() + Float64(this.indicatorConfig.getIndicatorSize() - 1) *
            this.indicatorConfig.getIndicatorSpace() + this.indicatorConfig.getSelectedWidth() +
            this.indicatorConfig.getNormalWidth() * Float64(this.indicatorConfig.getIndicatorSize() - 1)
        this.compWidth = width
        this.compHeight = calculateHeight

        if (this.compWidth == this.lastCompWidth && this.compHeight == this.lastCompHeight) {
            this.drawIndicatorExecute()
        }

        this.lastCompHeight = this.compHeight
        this.lastCompWidth = this.compWidth

        Hilog.debug(0x0000, "PixelMapIndicator",
            "dodo onAreaChange  this.compWidth=${this.compWidth}   this.compHeight=${this.compHeight}")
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
            this.pixOnReadyNext = nextFunction
        } else {
            nextFunction()
        }
    }

    func drawIndicatorExecute(): Unit {
        this.runNextFunction(drawIndicator)
    }

    func drawIndicator(): Unit {
        this.context2D.clearRect(0.0, 0.0, this.currentWidth, this.currentHeight)

        let count = this.indicatorConfig.getIndicatorSize()
        if (count <= 1) {
            return
        }
        var left: Float64 = this.indicatorConfig.getIndicatorSpace() / 2.0
        for (i in 0..count) {
            let indicatorWidth = if (this.indicatorConfig.getCurrentPosition() == Int32(i)) {
                this.indicatorConfig.getSelectedWidth()
            } else {
                this.indicatorConfig.getNormalWidth()
            }
            let height = this.indicatorConfig.getHeight()
            let pixelMap = if (this.indicatorConfig.getCurrentPosition() == Int32(i)) {
                this.indicatorConfig.getSelectPixelMap().getOrThrow()
            } else {
                this.indicatorConfig.getNormalPixelMap().getOrThrow()
            }

            this.context2D.drawImage(pixelMap, left, 0.0, indicatorWidth, height)
            left = left + indicatorWidth + this.indicatorConfig.getIndicatorSpace()
        }
    }
}
