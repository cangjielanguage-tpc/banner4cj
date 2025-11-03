/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package cjbanner.config

internal import ohos.base.*
internal import ohos.component.*
internal import ohos.state_manage.*

public class BannerConfig {
    public static let IS_AUTO_LOOP: Bool = true
    public static let LOOP_TIME: Int64 = 3000
    public static let SCROLL_TIME: Int64 = 600
    public static let INCREASE_COUNT: Int64 = 2
    public static let INDICATOR_NORMAL_COLOR: Color = Color(0x88ffffff)
    public static let INDICATOR_SELECTED_COLOR: Color = Color(0x88000000)
    public static let INDICATOR_NORMAL_WIDTH: Float64 = 5.0
    public static let INDICATOR_SELECTED_WIDTH: Float64 = 7.0
    public static let INDICATOR_SPACE: Float64 = 5.0
    public static let INDICATOR_MARGIN: Float64 = 5.0
    public static let INDICATOR_HEIGHT: Float64 = 3.0
    public static let INDICATOR_RADIUS: Float64 = 3.0
}
