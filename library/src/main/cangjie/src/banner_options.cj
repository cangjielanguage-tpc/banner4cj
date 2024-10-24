/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights resvered.
 */
package cjtpc_banner

import ohos.state_macro_manage.*
import std.time.*

public class BannerOptions {
    var controller: SwiperController = SwiperController()
    var autoPlay: Bool = false // 自定播放
    var interval: UInt32 = 3000 // 当前item停滞时间
    var indicator: Bool = true // 系统的指示器配置 不启用设置false
    var loop: Bool = true // 是否开启循环
    var duration: UInt32 = 400 // 子组件切换动画时长
    var vertical: Bool = false // 是否纵向滑动
    var curve: Curve = Curve.Linear // 动画曲率
    var disableSwipe: Bool = false; // 禁止触摸

    var bannerMargin: BannerMargin = BannerMargin(0.0, 0.0) // 水平是左右的margin,垂直为上下的margin
    var animatedConfig: ?AnimatedConfig = None
}
