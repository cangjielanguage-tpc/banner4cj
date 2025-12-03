/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package cjbanner

import ohos.state_macro_manage.*
import std.time.*
import cjbanner.transformer.AnimatedEnum

public class BannerOptions {
    var controller: SwiperController = SwiperController()
    var autoPlay: ?Bool = false // 自定播放
    var interval: ?UInt32 = 3000 // 当前item停滞时间
    var indicator: SwiperIndicator = SwiperIndicator()
    var loop: Bool = true // 是否开启循环
    var duration: UInt32 = 400 // 子组件切换动画时长
    var vertical: Bool = false // 是否纵向滑动
    var curve: Curve = Curve.Linear // 动画曲率
    var disableSwipe: Bool = false // 禁止触摸

    var bannerMargin: ?BannerMargin = BannerMargin(left: 0.0, right: 0.0) // 水平是左右的margin,垂直为上下的margin
    var animatedEnum: AnimatedEnum = AnimatedEnum.NonePage // 动画效果
    var animatedConfig: ?AnimatedConfig = None

    var onChange: (index: Int32) -> Unit = {
        value =>
    }

    var onGestureSwipe: (index: Int64, extraInfo: SwiperAnimationEvent) -> Unit = {
        index, extraInfo =>
    }

    var onAnimationStart: (index: Int64, targetIndex: Int64, extraInfo: SwiperAnimationEvent) -> Unit = {
        index, targetIndex, extraInfo =>
    }

    var onAnimationEnd: (index: Int64, extraInfo: SwiperAnimationEvent) -> Unit = {
        index, extraInfo =>
    }

    public init(controller: SwiperController, autoPlay: Bool, interval: UInt32, indicator: SwiperIndicator, loop: Bool,
        duration: UInt32, vertical: Bool, curve: Curve, bannerMargin: ?BannerMargin, animatedEnum: AnimatedEnum,
        animatedConfig: ?AnimatedConfig, onChange: (Int32) -> Unit,
        onGestureSwipe: (Int64, SwiperAnimationEvent) -> Unit,
        onAnimationStart: (Int64, Int64, SwiperAnimationEvent) -> Unit,
        onAnimationEnd: (Int64, SwiperAnimationEvent) -> Unit) {
        this.controller = controller
        this.autoPlay = autoPlay
        this.interval = interval
        this.indicator = indicator
        this.loop = loop
        this.duration = duration
        this.vertical = vertical
        this.curve = curve
        this.bannerMargin = bannerMargin
        this.animatedEnum = animatedEnum
        this.animatedConfig = animatedConfig
        this.onChange = onChange
        this.onGestureSwipe = onGestureSwipe
        this.onAnimationStart = onAnimationStart
        this.onAnimationEnd = onAnimationEnd
    }

    public init(controller!: SwiperController) {
        this.controller = controller
    }

    public init(controller!: SwiperController, onChange!: (Int32) -> Unit) {
        this.controller = controller
        this.onChange = onChange
    }

    public func setAnimatedConfig(config: AnimatedConfig): Unit {
        this.animatedConfig = config
    }

    public func setAnimatedEnum(animatedType: AnimatedEnum): Unit {
        this.animatedEnum = animatedType
    }
}
