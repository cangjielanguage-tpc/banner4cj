/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights resvered.
 */
package cjtpc_banner

import ohos.state_macro_manage.*
import std.time.*

public class BannerOptions {
    var controller: SwiperController = SwiperController()
    var _autoPlay: ?Bool = false // 自定播放
    var _interval: ?UInt32 = 3000 // 当前item停滞时间
    var _indicator: Bool = true // 系统的指示器配置 不启用设置false
    var _loop: Bool = true // 是否开启循环
    var _duration: UInt32 = 400 // 子组件切换动画时长
    var _vertical: Bool = false // 是否纵向滑动
    var _curve: Curve = Curve.Linear // 动画曲率
    var _disableSwipe: Bool = false; // 禁止触摸

    var bannerMargin: ?BannerMargin = BannerMargin(0.0, 0.0) // 水平是左右的margin,垂直为上下的margin
    var _animatedEnum: Int64 = 0 // 动画效果
    var _animatedConfig: ?AnimatedConfig = None

    public var onChange: (index: Int32) -> Unit

    public init(controller: SwiperController, autoPlay: Bool, interval: UInt32, indicator: Bool, loop: Bool,
        duration: UInt32, vertical: Bool, curve: Curve, bannerMargin: ?BannerMargin, animatedEnum: Int64,
        onChange: (Int32) -> Unit) {
        this.controller = controller
        this._autoPlay = autoPlay
        this._interval = interval
        this._indicator = indicator
        this._loop = loop
        this._duration = duration
        this._vertical = vertical
        this._curve = curve
        this.bannerMargin = bannerMargin
        this._animatedEnum = animatedEnum
        this.onChange = onChange
    }

    public mut prop autoPlay: ?Bool {
        get() {
            _autoPlay
        }
        set(value) {
            _autoPlay = value
        }
    }

    public mut prop interval: ?UInt32 {
        get() {
            _interval
        }
        set(value) {
            _interval = value
        }
    }

    public mut prop indicator: Bool {
        get() {
            _indicator
        }
        set(value) {
            _indicator = value
        }
    }

    public mut prop loop: Bool {
        get() {
            _loop
        }
        set(value) {
            _loop = value
        }
    }

    public mut prop duration: UInt32 {
        get() {
            _duration
        }
        set(value) {
            _duration = value
        }
    }

    public mut prop vertical: Bool {
        get() {
            _vertical
        }
        set(value) {
            _vertical = value
        }
    }

    public mut prop curve: Curve {
        get() {
            _curve
        }
        set(value) {
            _curve = value
        }
    }

    public mut prop disableSwipe: Bool {
        get() {
            _disableSwipe
        }
        set(value) {
            _disableSwipe = value
        }
    }

    public mut prop animatedEnum: Int64 {
        get() {
            _animatedEnum
        }
        set(value) {
            _animatedEnum = value
        }
    }

    public mut prop animatedConfig: ?AnimatedConfig {
        get() {
            _animatedConfig
        }
        set(value) {
            _animatedConfig = value
        }
    }
}
