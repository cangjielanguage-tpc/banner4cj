package ohos_app_cangjie_entry.level_1

internal import kit.UIKit.*
internal import kit.LocalizationKit.*
internal import cjbanner.*
internal import cjbanner.indicator.CircleIndicator
internal import ohos.router.Router
internal import ohos.hilog.Hilog
internal import cjbanner.config.IndicatorConfig
internal import ohos.image.PixelMap
internal import cjbanner.indicator.RectFIndicator
internal import cjbanner.indicator.RoundLinesIndicator
internal import cjbanner.indicator.PixelMapIndicator
internal import ohos.ability.getStageContext
internal import ohos.image.createImageSource
internal import std.collection.ArrayList
internal import std.convert.*
internal import ohos.prompt_action.*
internal import cjbanner.transformer.AnimatedEnum
import ohos.component


public func onGestureSwipe(index: Int64, extraInfo: SwiperAnimationEvent) {
}

public func onAnimationStart(index: Int64, targetIndex: Int64, extraInfo: SwiperAnimationEvent) {
}

public func onAnimationEnd(index: Int64, extraInfo: SwiperAnimationEvent) {
}

public var animatedConfig_base:AnimatedConfig = AnimatedConfig(AlphaPage_minAlpha:0.0, DepthPage_minScale:0.0, MZScaleIn_minScale:0.0,
        RotateDownPage_maxRotate:6, RotateUpPage_maxRotate:0, RotateY_maxRotate:0, ScaleIn_minScale:0.0, ZoomOutPage_minScale:0.0, ZoomOutPage_minAlpha:0.0)

public var indicator_root: Bool = false