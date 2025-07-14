/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package cjbanner.config

import ohos.image.*
import ohos.state_macro_manage.*

@Observed
public class IndicatorConfig {
    @Publish
    var selectPixelMap: ?PixelMap = Option<PixelMap>.None
    @Publish
    var normalPixelMap: ?PixelMap = Option<PixelMap>.None
    @Publish
    var indicatorSize: Int64 = 3
    @Publish
    var currentPosition: Int32 = 0
    @Publish
    var indicatorSpace: Float64 = BannerConfig.INDICATOR_SPACE
    @Publish
    var normalWidth: Float64 = BannerConfig.INDICATOR_NORMAL_WIDTH
    @Publish
    var selectedWidth: Float64 = BannerConfig.INDICATOR_SELECTED_WIDTH
    @Publish
    var normalColor: Color = BannerConfig.INDICATOR_NORMAL_COLOR
    @Publish
    var selectedColor: Color = BannerConfig.INDICATOR_SELECTED_COLOR
    @Publish
    var radius: Float64 = BannerConfig.INDICATOR_RADIUS
    @Publish
    var height: Float64 = BannerConfig.INDICATOR_HEIGHT

//    public func initData(indicatorSize: Int64, currentPosition: Int32, selectedColor: Color, normalColor: Color): IndicatorConfig {
//        this.indicatorSize = indicatorSize
//        this.currentPosition = currentPosition
//        this.selectedColor = selectedColor
//        this.normalColor = normalColor
//        return this
//    }

    public func getIndicatorSize(): Int64 {
        return this.indicatorSize
    }

    public func setIndicatorSize(indicatorSize: Int64) {
        this.indicatorSize = indicatorSize
    }

    public func getNormalColor(): Color {
        return this.normalColor
    }

    public func setNormalColor(normalColor: Color) {
        this.normalColor = normalColor
    }

    public func getSelectedColor(): Color {
        return this.selectedColor
    }

    public func setSelectedColor(selectedColor: Color) {
        this.selectedColor = selectedColor
    }

    public func getIndicatorSpace(): Float64 {
        return this.indicatorSpace
    }

    public func setIndicatorSpace(indicatorSpace: Float64) {
        this.indicatorSpace = indicatorSpace
    }

    public func getCurrentPosition(): Int32 {
        return this.currentPosition
    }

    public func setCurrentPosition(currentPosition: Int32) {
        this.currentPosition = currentPosition
    }

    public func getNormalWidth(): Float64 {
        return this.normalWidth
    }

    public func setNormalWidth(normalWidth: Float64) {
        this.normalWidth = normalWidth
    }

    public func getSelectedWidth(): Float64 {
        return this.selectedWidth
    }

    public func setSelectedWidth(selectedWidth: Float64) {
        this.selectedWidth = selectedWidth
    }

    public func getRadius(): Float64 {
        return this.radius
    }

    public func setRadius(radius: Float64) {
        this.radius = radius
    }

    public func getHeight(): Float64 {
        return this.height
    }

    public func setHeight(height: Float64) {
        this.height = height
    }

    public func setSelectPixelMap(select: ?PixelMap) {
        this.selectPixelMap = select
    }

    public func getSelectPixelMap(): ?PixelMap {
        this.selectPixelMap
    }

    public func setNormalPixelMap(normal: ?PixelMap) {
        this.normalPixelMap = normal
    }

    public func getNormalPixelMap(): ?PixelMap {
        return this.normalPixelMap
    }
}
