/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package cjbanner

internal import ohos.base.*
internal import ohos.component.*
internal import ohos.state_manage.*
internal import ohos.display.*
import ohos.state_macro_manage.*
import std.math.*
import std.collection.*
import ohos.hilog.*
import cjbanner.transformer.*

public class BannerMargin {
    var left: Float32
    var right: Float32

    public init(left!: Float32, right!: Float32) {
        this.left = left
        this.right = right
    }
}

public class SwiperIndicator {
    var dot: ?DotIndicator = Option<DotIndicator>.None
    var dig: ?DigitIndicator = Option<DigitIndicator>.None

    public init() {
    }

    public init(dot: DotIndicator) {
        this.dot = dot
    }

    public init(dig: DigitIndicator) {
        this.dig = dig
    }

}

public class AnimatedConfig {
    var AlphaPage_minAlpha: ?Float32 // 透明度
    var DepthPage_minScale: ?Float32 // 叠层
    var MZScaleIn_minScale: ?Float32 // 魅族效果 通常配合画廊
    var RotateDownPage_maxRotate: ?Int64 // 圆形旋转翻页 中心点在下方
    var RotateUpPage_maxRotate: ?Int64 // 圆形旋转翻页 中心点在上方
    var RotateY_maxRotate: ?Int64 // 3D旋转翻页 旋转轴Y
    var ScaleIn_minScale: ?Float32 // 缩放进入
    var ZoomOutPage_minScale: ?Float32 // 缩放alpha进入
    var ZoomOutPage_minAlpha: ?Float32 // 缩放alpha进入

    public init(AlphaPage_minAlpha!: Float32, DepthPage_minScale!: Float32, MZScaleIn_minScale!: Float32,
        RotateDownPage_maxRotate!: Int64, RotateUpPage_maxRotate!: Int64, RotateY_maxRotate!: Int64,
        ScaleIn_minScale!: Float32, ZoomOutPage_minScale!: Float32, ZoomOutPage_minAlpha!: Float32) {
        this.AlphaPage_minAlpha = AlphaPage_minAlpha
        this.DepthPage_minScale = DepthPage_minScale
        this.MZScaleIn_minScale = MZScaleIn_minScale
        this.RotateDownPage_maxRotate = RotateDownPage_maxRotate
        this.RotateUpPage_maxRotate = RotateUpPage_maxRotate
        this.RotateY_maxRotate = RotateY_maxRotate
        this.ScaleIn_minScale = ScaleIn_minScale
        this.ZoomOutPage_minScale = ZoomOutPage_minScale
        this.ZoomOutPage_minAlpha = ZoomOutPage_minAlpha
    }
}

public class MyDataSource <: IDataSource<BannerBean> {
    public MyDataSource(let data_: ArrayList<BannerBean>) {}
    public var listenerOp: Option<DataChangeListener> = None
    public func getData(index: Int64): BannerBean {
        return data_[index]
    }

    public func onRegisterDataChangeListener(listener: DataChangeListener): Unit {
        listenerOp = listener
    }

    public func onUnregisterDataChangeListener(listener: DataChangeListener): Unit {
        listenerOp = None
    }

    public func totalCount(): Int64 {
        return data_.size
    }
}

@Component
public class Banner {
    @Link
    @Watch[watchBannerOptions]
    var bannerOptions: BannerOptions // Banner整体配置

    @BuilderParam
    var bannerContent: (ObservedArrayList<BannerBean>, Int64) -> Unit

    @Link
    @Watch[watchUserData]
    var data: ObservedArrayList<BannerBean> // 用户数据

    @State
    var currentPosition: UInt32 = 0 // banner的起始位置

    @State
    var swiperWidth: Float32 = 0.0
    @State
    var swiperHeight: Float32 = 0.0
    @State
    var transforms: ObservedArrayList<TransformInfo> = ObservedArrayList<TransformInfo>() // 当前页面的信息传递

    var canRespTouch: Bool = true // 是否可以响应触摸

    // 父组件信息传递
    var swiperController: SwiperController = SwiperController()

    @State
    var autoPlay: Bool = false // 自定播放
    @State
    var interval: UInt32 = 3000 // 当前item停滞时间
    @State
    var indicator: SwiperIndicator = SwiperIndicator()
    @State
    var loop: Bool = true // 是否开启循环
    @State
    var duration: UInt32 = 400 // 子组件切换动画时长
    @State
    var vertical: Bool = false // 是否纵向滑动
    @State
    var curve: Curve = Curve.Linear // 动画曲率
    @State
    var disableSwipe: Bool = false
    @State
    var bannerMargin: BannerMargin = BannerMargin(left: 0.0, right: 0.0) // 水平是左右的margin,垂直为上下的margin
    @State
    var animatedEnum: AnimatedEnum = AnimatedEnum.NonePage // 动画效果
    @State
    var animatedConfig: AnimatedConfig = AnimatedConfig(AlphaPage_minAlpha: 0.0, DepthPage_minScale: 0.0,
        MZScaleIn_minScale: 0.0, RotateDownPage_maxRotate: 0, RotateUpPage_maxRotate: 0, RotateY_maxRotate: 0,
        ScaleIn_minScale: 0.0, ZoomOutPage_minScale: 0.0, ZoomOutPage_minAlpha: 0.0)

    func resolveBoundValue() {
        // bannerMargin 边界值处理
        var targetLength: Float32 = 0.0
        if (this.vertical) {
            targetLength = this.swiperHeight
        } else {
            targetLength = this.swiperWidth
        }
        let minValue: Float32 = 0.0
        let maxValue = targetLength * 0.3
        if (this.bannerMargin.left < minValue) {
            this.bannerMargin.left = minValue
        } else if (this.bannerMargin.left >= maxValue) {
            this.bannerMargin.left = maxValue
        }

        if (this.bannerMargin.right < minValue) {
            this.bannerMargin.right = minValue
        } else if (this.bannerMargin.right >= maxValue) {
            this.bannerMargin.right = maxValue
        }
    }

    func userBannerConfig() {
        this.swiperController = this.bannerOptions.controller
        this.autoPlay = if (let Some(v) <- this.bannerOptions.autoPlay) {
            v
        } else {
            false
        }
        this.interval = if (let Some(v) <- this.bannerOptions.interval) {
            v
        } else {
            3000
        }
        this.indicator = this.bannerOptions.indicator
        this.loop = this.bannerOptions.loop
        this.duration = this.bannerOptions.duration
        this.vertical = this.bannerOptions.vertical
        this.curve = this.bannerOptions.curve
        if (let Some(v) <- this.bannerOptions.bannerMargin) {
            this.bannerMargin = v
        }
        this.disableSwipe = this.bannerOptions.disableSwipe
        this.animatedEnum = this.bannerOptions.animatedEnum
        this.animatedConfig = if (let Some(v) <- this.bannerOptions.animatedConfig) {
            v
        } else {
            AnimatedConfig(AlphaPage_minAlpha: 0.0, DepthPage_minScale: 0.0,
        MZScaleIn_minScale: 0.0, RotateDownPage_maxRotate: 0, RotateUpPage_maxRotate: 0, RotateY_maxRotate: 0,
        ScaleIn_minScale: 0.0, ZoomOutPage_minScale: 0.0, ZoomOutPage_minAlpha: 0.0)
        }
    }

    func userBannerData() {
        let emptyTransforms = TransformInfo(pageWidth: 0.0, pageHeight: 0.0, currentOffset: 0, targetOffset: 0,
            startIndex: 0, targetIndex: 0, targetPreIndex: 0, targetNextIndex: 0, transformType: TransformType.ANIMATE,
            bannerDuration: 0, bannerCurve: Curve.Ease, touchIndex: 0, touchPreIndex: 0 , touchNextIndex: 0)
        let tempTransforms: ArrayList<TransformInfo> = ArrayList<TransformInfo>()
        for (i in 0..10) {
            tempTransforms.add(emptyTransforms)
        }

        // 重置状态
        this.transforms.set(tempTransforms)
    }

    public override func aboutToAppear(): Unit {
        this.userBannerConfig()
        this.userBannerData()
    }

    public override func aboutToDisappear(): Unit {
    }

    func watchUserData() {
        this.userBannerData()
    }

    func watchBannerOptions() {
        this.userBannerConfig()
        this.resolveBoundValue()
    }

    func build() {
        Column() {
            if (this.indicator.dot.isSome()) {
                    Swiper(this.swiperController) {
                    ForEach(this.data,
                        itemGeneratorFunc: {
                            element: BannerBean, dotIndex: Int64 => TransformerBanner(data: this.data, index: dotIndex,
                                verticalMode: this.vertical, bannerPreMargin: this.bannerMargin,
                                supportAnimatedEnum: this.animatedEnum, transforms: this.transforms,
                                bannerContent: this.bannerContent, animatedConfig: this.animatedConfig)
                        })
                }
                    .index(this.currentPosition)
                    .prevMargin(Float64(this.bannerMargin.left).vp)
                    .nextMargin(Float64(this.bannerMargin.right).vp)
                    .vertical(this.vertical)
                    .autoPlay(this.autoPlay)
                    .disableSwipe(this.disableSwipe)
                    .curve(this.curve)
                    .duration(this.duration)
                    // 优先考虑bool为false不设置情况, 如果bool设置true, 没有设置dot和dig则为bool值, bool设置了并且设置了dot或者dig以具体设置为准
                    .indicator(this.indicator.dot.getOrThrow())
                    .interval(this.interval)
                    .loop(this.loop)
                    .onAreaChange(
                        {
                            dotOldValue, dotNewValue =>
                            this.swiperWidth = Float32(dotNewValue.width)
                            this.swiperHeight = Float32(dotNewValue.height)
                            this.resolveBoundValue()

                        }
                    )
                    .onChange(
                        {
                            dotIndex =>
                            this.bannerOptions.onChange(dotIndex)
                            match (animatedEnum) {
                                case AnimatedEnum.ScaleIn =>
                                    let offset = this.bannerMargin.left
                                    // offset > 0 左滑动, offset < 0 右滑动
                                    let dotTouchIndex: Int64 = Int64(dotIndex)

                                    var dotPreIndex: Int64 = 0
                                    var dotNextIndex: Int64 = 0
                                    // 极限值处理
                                    if (dotTouchIndex == 0) {
                                        dotPreIndex = this.data.size - 1
                                        dotNextIndex = dotTouchIndex + 1
                                    } else if (dotTouchIndex == this.data.size - 1) {
                                        dotPreIndex = dotTouchIndex - 1
                                        dotNextIndex = 0
                                    } else {
                                        dotPreIndex = dotTouchIndex - 1
                                        dotNextIndex = dotTouchIndex + 1
                                    }
                                    if (dotPreIndex < 0) {
                                        dotPreIndex = 0
                                    }
                                    if (dotPreIndex > this.data.size - 1) {
                                        dotPreIndex = this.data.size - 1
                                    }
                                    if (dotNextIndex < 0) {
                                        dotNextIndex = 0
                                    }
                                    if (dotNextIndex > this.data.size - 1) {
                                        dotNextIndex = this.data.size - 1
                                    }

                                case _ => return
                            }
                        }
                    )
                    .onAppear(
                        {
                            =>
                            let offset = this.bannerMargin.left
                            let touchIndex = Int64(this.currentPosition)

                            var dotPreIndex = 0
                            var dotNextIndex = 0
                            // 极限值处理
                            if (touchIndex == 0) {
                                dotPreIndex = this.data.size - 1
                                dotNextIndex = touchIndex + 1
                            } else if (touchIndex == this.data.size - 1) {
                                dotPreIndex = touchIndex - 1
                                dotNextIndex = 0
                            } else {
                                dotPreIndex = touchIndex - 1
                                dotNextIndex = touchIndex + 1
                            }
                            if (dotPreIndex < 0) {
                                dotPreIndex = 0
                            }
                            if (dotPreIndex > this.data.size - 1) {
                                dotPreIndex = this.data.size - 1
                            }
                            if (dotNextIndex < 0) {
                                dotNextIndex = 0
                            }
                            if (dotNextIndex > this.data.size - 1) {
                                dotNextIndex = this.data.size - 1
                            }
                        }
                    )
                .onGestureSwipe({
                    index, extraInfo =>
                      if (!this.canRespTouch) {
                        return
                      }
                      let offset = extraInfo.currentOffset
                      // offset > 0 左滑动, offset < 0 右滑动
                      let touchIndex: Int64 = Int64(index)

                      var dotPreIndex = 0;
                      var nextIndex = 0;
                      // 极限值处理
                      if (touchIndex == 0) {
                        dotPreIndex = this.data.size - 1;
                        nextIndex = touchIndex + 1;
                      } else if (touchIndex == this.data.size - 1) {
                        dotPreIndex = touchIndex - 1;
                        nextIndex = 0;
                      } else {
                        dotPreIndex = touchIndex - 1;
                        nextIndex = touchIndex + 1;
                      }

                      if (nextIndex < 0) {
                        nextIndex = 0
                      }
                      if (nextIndex > this.data.size - 1) {
                        nextIndex = this.data.size - 1
                      }
                      if (dotPreIndex < 0) {
                        dotPreIndex = 0
                      }
                      if (dotPreIndex > this.data.size - 1) {
                        dotPreIndex = this.data.size - 1
                      }

                      let tempTransValue: ArrayList<TransformInfo> = ArrayList<TransformInfo>()
                      // 百分比为负 当前页面向右滑动
                      for (i in 0..this.transforms.size) {
                        if (i == dotPreIndex || i == nextIndex || i == touchIndex) {

                            var itemWidth = this.swiperWidth;
                            var itemHeight = this.swiperHeight;

                            // 垂直模式
                            if (this.vertical) {
                                itemWidth = this.swiperHeight;
                                itemHeight = this.swiperWidth;
                            }
                            let emptyTransform = TransformInfo(pageWidth: itemWidth, pageHeight: itemHeight, currentOffset: Int64(offset), targetOffset: 0,
                                startIndex: 0, targetIndex: 0, targetPreIndex: 0, targetNextIndex: 0, transformType: TransformType.GESTURE,
                                bannerDuration: Int32(this.duration), bannerCurve: this.curve, touchIndex: touchIndex, touchPreIndex: dotPreIndex, touchNextIndex: nextIndex)

                            tempTransValue.add(emptyTransform)

                        } else {
                            let dotEmptyTransform = TransformInfo(pageWidth: 0.0, pageHeight: 0.0, currentOffset: 0, targetOffset: 0,
                                startIndex: 0, targetIndex: 0, targetPreIndex: 0, targetNextIndex: 0, transformType: TransformType.ANIMATE,
                                bannerDuration: 0, bannerCurve: Curve.Ease, touchIndex: 0, touchPreIndex: 0 , touchNextIndex: 0)
                            tempTransValue.add(dotEmptyTransform)
                        }
                    }
                      this.transforms.set(tempTransValue);
                  }
                )
                .onAnimationStart({
                    index, targetIndex, extraInfo =>
                        this.canRespTouch = false;
                        var offset = extraInfo.currentOffset;
                        let targetOffset = extraInfo.targetOffset
                        let endIndex = Int64(targetIndex);
                        var dotPreIndex = 0;
                        var nextIndex = 0;
                        // 极限值处理
                        if (endIndex == 0) {
                            dotPreIndex = this.data.size - 1;
                            nextIndex = endIndex + 1;
                        } else if (endIndex == this.data.size - 1) {
                            dotPreIndex = endIndex - 1;
                            nextIndex = 0;
                        } else {
                            dotPreIndex = endIndex - 1;
                            nextIndex = endIndex + 1;
                        }
                        if (dotPreIndex < 0) {
                            dotPreIndex = 0
                        }
                        if (dotPreIndex > this.data.size - 1) {
                            dotPreIndex = this.data.size - 1
                        }

                        if (nextIndex < 0) {
                            nextIndex = 0
                        }

                        if (nextIndex > this.data.size - 1) {
                            nextIndex = this.data.size - 1
                        }
                        let tempTransValue: ArrayList<TransformInfo> = ArrayList<TransformInfo>()
                        for (i in 0..this.transforms.size) {
                            if (i == dotPreIndex || i == nextIndex || i == endIndex) {
                                var itemWidth = this.swiperWidth;
                                var itemHeight = this.swiperHeight;
                                if (this.vertical) {
                                    itemWidth = this.swiperHeight;
                                    itemHeight = this.swiperWidth;
                                }
                                let emptyTransform = TransformInfo(pageWidth: itemWidth, pageHeight: itemHeight, currentOffset: Int64(offset), targetOffset: Int64(targetOffset),
                                    startIndex: Int64(index), targetIndex: Int64(targetIndex), targetPreIndex: dotPreIndex, targetNextIndex: nextIndex, transformType: TransformType.ANIMATE,
                                    bannerDuration: Int32(this.duration), bannerCurve: this.curve, touchIndex: 0, touchPreIndex: 0, touchNextIndex: 0)
                                tempTransValue.add(emptyTransform)
                            } else {
                                let dotEmptyTransform = TransformInfo(pageWidth: 0.0, pageHeight: 0.0, currentOffset: 0, targetOffset: 0,
                                    startIndex: 0, targetIndex: 0, targetPreIndex: 0, targetNextIndex: 0, transformType: TransformType.ANIMATE,
                                    bannerDuration: 0, bannerCurve: Curve.Ease, touchIndex: 0, touchPreIndex: 0 , touchNextIndex: 0)
                                tempTransValue.add(dotEmptyTransform)
                            }
                        }
                        this.transforms.set(tempTransValue);
                })
                .onAnimationEnd({
                    index, extraInfo =>

                      this.canRespTouch = true;
                })
            } else if (this.indicator.dig.isSome()) {
                Swiper(this.swiperController) {
                    ForEach(this.data,
                        itemGeneratorFunc: {
                            element: BannerBean, digIndex: Int64 => TransformerBanner(data: this.data, index: digIndex,
                                verticalMode: this.vertical, bannerPreMargin: this.bannerMargin,
                                supportAnimatedEnum: this.animatedEnum, transforms: this.transforms,
                                bannerContent: this.bannerContent, animatedConfig: this.animatedConfig)
                        })
                }
                    .index(this.currentPosition)
                    .prevMargin(Float64(this.bannerMargin.left).vp)
                    .nextMargin(Float64(this.bannerMargin.right).vp)
                    .curve(this.curve)
                    .autoPlay(this.autoPlay)
                    .vertical(this.vertical)
                    .disableSwipe(this.disableSwipe)
                    .duration(this.duration)
                    // 优先考虑bool为false不设置情况, 如果bool设置true, 没有设置dot和dig则为bool值, bool设置了并且设置了dot或者dig以具体设置为准
                    .indicator(this.indicator.dig.getOrThrow())
                    .interval(this.interval)
                    .loop(this.loop)
                    .onAreaChange(
                        {
                            digOldValue, newValue =>
                            this.swiperWidth = Float32(newValue.width)
                            this.swiperHeight = Float32(newValue.height)
                            this.resolveBoundValue()

                        }
                    )
                    .onChange(
                        {
                            index =>
                            this.bannerOptions.onChange(index)
                            match (animatedEnum) {
                                case AnimatedEnum.ScaleIn =>
                                    let offset = this.bannerMargin.left
                                    // offset > 0 左滑动, offset < 0 右滑动
                                    let touchIndex: Int64 = Int64(index)

                                    var digPreIndex: Int64 = 0
                                    var digNextIndex: Int64 = 0
                                    // 极限值处理
                                    if (touchIndex == 0) {
                                        digPreIndex = this.data.size - 1
                                        digNextIndex = touchIndex + 1
                                    } else if (touchIndex == this.data.size - 1) {
                                        digPreIndex = touchIndex - 1
                                        digNextIndex = 0
                                    } else {
                                        digPreIndex = touchIndex - 1
                                        digNextIndex = touchIndex + 1
                                    }
                                    if (digNextIndex < 0) {
                                        digNextIndex = 0
                                    }
                                    if (digNextIndex > this.data.size - 1) {
                                        digNextIndex = this.data.size - 1
                                    }
                                    if (digPreIndex < 0) {
                                        digPreIndex = 0
                                    }
                                    if (digPreIndex > this.data.size - 1) {
                                        digPreIndex = this.data.size - 1
                                    }
                                case _ => return
                            }
                        }
                    )
                    .onAppear(
                        {
                            =>
                            let offset = this.bannerMargin.left
                            // offset > 0 左滑动, offset < 0 右滑动
                            let touchIndex = Int64(this.currentPosition)

                            var digPreIndex = 0
                            var digNextIndex = 0
                            // 极限值处理
                            if (touchIndex == 0) {
                                digPreIndex = this.data.size - 1
                                digNextIndex = touchIndex + 1
                            } else if (touchIndex == this.data.size - 1) {
                                digPreIndex = touchIndex - 1
                                digNextIndex = 0
                            } else {
                                digPreIndex = touchIndex - 1
                                digNextIndex = touchIndex + 1
                            }
                            if (digPreIndex < 0) {
                                digPreIndex = 0
                            }
                            if (digPreIndex > this.data.size - 1) {
                                digPreIndex = this.data.size - 1
                            }
                            if (digNextIndex < 0) {
                                digNextIndex = 0
                            }
                            if (digNextIndex > this.data.size - 1) {
                                digNextIndex = this.data.size - 1
                            }
                        }
                    )
                .onGestureSwipe( {
                    index, extraInfo =>

                      if (!this.canRespTouch) {
                        return
                      }
                      let offset = extraInfo.currentOffset
                      // offset > 0 左滑动, offset < 0 右滑动
                      let touchIndex: Int64 = Int64(index)

                      var digPreIndex = 0;
                      var nextIndex = 0;
                      // 极限值处理
                      if (touchIndex == 0) {
                        digPreIndex = this.data.size - 1;
                        nextIndex = touchIndex + 1;
                      } else if (touchIndex == this.data.size - 1) {
                        digPreIndex = touchIndex - 1;
                        nextIndex = 0;
                      } else {
                        digPreIndex = touchIndex - 1;
                        nextIndex = touchIndex + 1;
                      }
                      if (digPreIndex < 0) {
                        digPreIndex = 0
                      }
                      if (nextIndex < 0) {
                        nextIndex = 0
                      }
                      if (digPreIndex > this.data.size - 1) {
                        digPreIndex = this.data.size - 1
                      }
                      if (nextIndex > this.data.size - 1) {
                        nextIndex = this.data.size - 1
                      }

                      let tempTransValue: ArrayList<TransformInfo> = ArrayList<TransformInfo>()
                      // 百分比为负 当前页面向右滑动
                      for (i in 0..this.transforms.size) {
                        if (i == digPreIndex || i == nextIndex || i == touchIndex) {

                            var itemWidth = this.swiperWidth;
                            var itemHeight = this.swiperHeight;

                            // 垂直模式
                            if (this.vertical) {
                                itemWidth = this.swiperHeight;
                                itemHeight = this.swiperWidth;
                            }
                            let emptyTransform = TransformInfo(pageWidth: itemWidth, pageHeight: itemHeight, currentOffset: Int64(offset), targetOffset: 0,
                                startIndex: 0, targetIndex: 0, targetPreIndex: 0, targetNextIndex: 0, transformType: TransformType.GESTURE,
                                bannerDuration: Int32(this.duration), bannerCurve: this.curve, touchIndex: touchIndex, touchPreIndex: digPreIndex, touchNextIndex: nextIndex)

                            tempTransValue.add(emptyTransform)

                        } else {
                            let emptyTransform = TransformInfo(pageWidth: 0.0, pageHeight: 0.0, currentOffset: 0, targetOffset: 0,
                                startIndex: 0, targetIndex: 0, targetPreIndex: 0, targetNextIndex: 0, transformType: TransformType.ANIMATE,
                                bannerDuration: 0, bannerCurve: Curve.Ease, touchIndex: 0, touchPreIndex: 0 , touchNextIndex: 0)
                            tempTransValue.add(emptyTransform)
                        }
                    }
                      this.transforms.set(tempTransValue);

                  }
                )
                .onAnimationStart({
                    index, targetIndex, extraInfo =>

                        this.canRespTouch = false
                        let offset = extraInfo.currentOffset;
                        let targetOffset = extraInfo.targetOffset
                        // offset > 0 左滑动, offset < 0 右滑动
                        let endIndex = Int64(targetIndex);
                        var digPreIndex = 0;
                        var nextIndex = 0;
                        // 极限值处理
                        if (endIndex == 0) {
                            digPreIndex = this.data.size - 1;
                            nextIndex = endIndex + 1;
                        } else if (endIndex == this.data.size - 1) {
                            digPreIndex = endIndex - 1;
                            nextIndex = 0;
                        } else {
                            digPreIndex = endIndex - 1;
                            nextIndex = endIndex + 1;
                        }
                        if (digPreIndex < 0) {
                            digPreIndex = 0
                        }
                        if (digPreIndex > this.data.size - 1) {
                            digPreIndex = this.data.size - 1
                        }
                        if (nextIndex < 0) {
                            nextIndex = 0
                        }
                        if (nextIndex > this.data.size - 1) {
                            nextIndex = this.data.size - 1
                        }
                        let tempTransValue: ArrayList<TransformInfo> = ArrayList<TransformInfo>()
                        for (i in 0..this.transforms.size) {
                            if (i == digPreIndex || i == nextIndex || i == endIndex) {
                                var itemWidth = this.swiperWidth;
                                var itemHeight = this.swiperHeight;
                                if (this.vertical) {
                                    itemWidth = this.swiperHeight;
                                    itemHeight = this.swiperWidth;
                                }
                                let emptyTransform = TransformInfo(pageWidth: itemWidth, pageHeight: itemHeight, currentOffset: Int64(offset), targetOffset: Int64(targetOffset),
                                    startIndex: Int64(index), targetIndex: Int64(targetIndex), targetPreIndex: digPreIndex, targetNextIndex: nextIndex, transformType: TransformType.ANIMATE,
                                    bannerDuration: Int32(this.duration), bannerCurve: this.curve, touchIndex: 0, touchPreIndex: 0, touchNextIndex: 0)
                                tempTransValue.add(emptyTransform)
                            } else {
                                let digEmptyTransform = TransformInfo(pageWidth: 0.0, pageHeight: 0.0, currentOffset: 0, targetOffset: 0,
                                    startIndex: 0, targetIndex: 0, targetPreIndex: 0, targetNextIndex: 0, transformType: TransformType.ANIMATE,
                                    bannerDuration: 0, bannerCurve: Curve.Ease, touchIndex: 0, touchPreIndex: 0 , touchNextIndex: 0)
                                tempTransValue.add(digEmptyTransform)
                            }
                        }
                        this.transforms.set(tempTransValue);
                })
                .onAnimationEnd({
                    index, extraInfo =>

                      this.canRespTouch = true;
                })
            } else {
                 Swiper(this.swiperController) {
                    ForEach(this.data,
                        itemGeneratorFunc: {
                            element: BannerBean, index: Int64 => TransformerBanner(data: this.data, index: index,
                                verticalMode: this.vertical, bannerPreMargin: this.bannerMargin,
                                supportAnimatedEnum: this.animatedEnum, transforms: this.transforms,
                                bannerContent: this.bannerContent, animatedConfig: this.animatedConfig)
                        })
                }
                    .index(this.currentPosition)
                    .prevMargin(Float64(this.bannerMargin.left).vp)
                    .nextMargin(Float64(this.bannerMargin.right).vp)
                    .vertical(this.vertical)
                    .disableSwipe(this.disableSwipe)
                    .curve(this.curve)
                    .autoPlay(this.autoPlay)
                    .duration(this.duration)
                    // 优先考虑bool为false不设置情况, 如果bool设置true, 没有设置dot和dig则为bool值, bool设置了并且设置了dot或者dig以具体设置为准
                    .indicator(false)
                    .interval(this.interval)
                    .loop(this.loop)
                    .onAreaChange(
                        {
                            oldValue, newValue =>
                            this.swiperWidth = Float32(newValue.width)
                            this.swiperHeight = Float32(newValue.height)
                            this.resolveBoundValue()

                        }
                    )
                    .onChange(
                        {
                            index =>
                            this.bannerOptions.onChange(index)
                            match (animatedEnum) {
                                case AnimatedEnum.ScaleIn =>
                                    let offset = this.bannerMargin.left
                                    // offset > 0 左滑动, offset < 0 右滑动
                                    let touchIndex: Int64 = Int64(index)

                                    var otherPreIndex: Int64 = 0
                                    var otherNextIndex: Int64 = 0
                                    // 极限值处理
                                    if (touchIndex == 0) {
                                        otherPreIndex = this.data.size - 1
                                        otherNextIndex = touchIndex + 1
                                    } else if (touchIndex == this.data.size - 1) {
                                        otherPreIndex = touchIndex - 1
                                        otherNextIndex = 0
                                    } else {
                                        otherPreIndex = touchIndex - 1
                                        otherNextIndex = touchIndex + 1
                                    }
                                    if (otherPreIndex < 0) {
                                        otherPreIndex = 0
                                    }
                                    if (otherPreIndex > this.data.size - 1) {
                                        otherPreIndex = this.data.size - 1
                                    }
                                    if (otherNextIndex < 0) {
                                        otherNextIndex = 0
                                    }
                                    if (otherNextIndex > this.data.size - 1) {
                                        otherNextIndex = this.data.size - 1
                                    }

                                case _ => return
                            }
                        }
                    )
                    .onAppear(
                        {
                            =>
                            let offset = this.bannerMargin.left
                            // offset > 0 左滑动, offset < 0 右滑动
                            let touchIndex = Int64(this.currentPosition)

                            var preIndex = 0
                            var nextIndex = 0
                            // 极限值处理
                            if (touchIndex == 0) {
                                preIndex = this.data.size - 1
                                nextIndex = touchIndex + 1
                            } else if (touchIndex == this.data.size - 1) {
                                preIndex = touchIndex - 1
                                nextIndex = 0
                            } else {
                                preIndex = touchIndex - 1
                                nextIndex = touchIndex + 1
                            }
                            if (preIndex < 0) {
                                preIndex = 0
                            }
                            if (preIndex > this.data.size - 1) {
                                preIndex = this.data.size - 1
                            }
                            if (nextIndex < 0) {
                                nextIndex = 0
                            }
                            if (nextIndex > this.data.size - 1) {
                                nextIndex = this.data.size - 1
                            }
                        }
                    )
                .onGestureSwipe( {
                    index, extraInfo =>

                      if (!this.canRespTouch) {
                        return
                      }
                      let offset = extraInfo.currentOffset
                      // offset > 0 左滑动, offset < 0 右滑动
                      let touchIndex: Int64 = Int64(index)

                      var otherPreIndex = 0;
                      var nextIndex = 0;
                      // 极限值处理
                      if (touchIndex == 0) {
                        otherPreIndex = this.data.size - 1;
                        nextIndex = touchIndex + 1;
                      } else if (touchIndex == this.data.size - 1) {
                        otherPreIndex = touchIndex - 1;
                        nextIndex = 0;
                      } else {
                        otherPreIndex = touchIndex - 1;
                        nextIndex = touchIndex + 1;
                      }
                      if (otherPreIndex < 0) {
                        otherPreIndex = 0
                      }
                      if (otherPreIndex > this.data.size - 1) {
                        otherPreIndex = this.data.size - 1
                      }
                      if (nextIndex < 0) {
                        nextIndex = 0
                      }
                      if (nextIndex > this.data.size - 1) {
                        nextIndex = this.data.size - 1
                      }

                      let tempTransValue: ArrayList<TransformInfo> = ArrayList<TransformInfo>()
                      // 百分比为负 当前页面向右滑动
                      for (i in 0..this.transforms.size) {
                        if (i == otherPreIndex || i == nextIndex || i == touchIndex) {

                            var itemWidth = this.swiperWidth;
                            var itemHeight = this.swiperHeight;

                            // 垂直模式
                            if (this.vertical) {
                                itemWidth = this.swiperHeight;
                                itemHeight = this.swiperWidth;
                            }
                            let emptyTransform = TransformInfo(pageWidth: itemWidth, pageHeight: itemHeight, currentOffset: Int64(offset), targetOffset: 0,
                                startIndex: 0, targetIndex: 0, targetPreIndex: 0, targetNextIndex: 0, transformType: TransformType.GESTURE,
                                bannerDuration: Int32(this.duration), bannerCurve: this.curve, touchIndex: touchIndex, touchPreIndex: otherPreIndex, touchNextIndex: nextIndex)

                            tempTransValue.add(emptyTransform)

                        } else {
                            let emptyTransform = TransformInfo(pageWidth: 0.0, pageHeight: 0.0, currentOffset: 0, targetOffset: 0,
                                startIndex: 0, targetIndex: 0, targetPreIndex: 0, targetNextIndex: 0, transformType: TransformType.ANIMATE,
                                bannerDuration: 0, bannerCurve: Curve.Ease, touchIndex: 0, touchPreIndex: 0 , touchNextIndex: 0)
                            tempTransValue.add(emptyTransform)
                        }
                    }
                      this.transforms.set(tempTransValue);

                  }
                )
                .onAnimationStart({
                    index, targetIndex, extraInfo =>

                        this.canRespTouch = false;
                        let offset = extraInfo.currentOffset;
                        let targetOffset = extraInfo.targetOffset
                        // offset > 0 左滑动, offset < 0 右滑动
                        let endIndex = Int64(targetIndex);
                        var preIndex = 0;
                        var nextIndex = 0;
                        // 极限值处理
                        if (endIndex == 0) {
                            preIndex = this.data.size - 1;
                            nextIndex = endIndex + 1;
                        } else if (endIndex == this.data.size - 1) {
                            preIndex = endIndex - 1;
                            nextIndex = 0;
                        } else {
                            preIndex = endIndex - 1;
                            nextIndex = endIndex + 1;
                        }
                        if (preIndex < 0) {
                            preIndex = 0
                        }
                        if (preIndex > this.data.size - 1) {
                            preIndex = this.data.size - 1
                        }
                        if (nextIndex < 0) {
                            nextIndex = 0
                        }
                        if (nextIndex > this.data.size - 1) {
                            nextIndex = this.data.size - 1
                        }
                        let tempTransValue: ArrayList<TransformInfo> = ArrayList<TransformInfo>()
                        for (i in 0..this.transforms.size) {
                            if (i == preIndex || i == nextIndex || i == endIndex) {
                                var itemWidth = this.swiperWidth;
                                var itemHeight = this.swiperHeight;
                                if (this.vertical) {
                                    itemWidth = this.swiperHeight;
                                    itemHeight = this.swiperWidth;
                                }
                                let emptyTransform = TransformInfo(pageWidth: itemWidth, pageHeight: itemHeight, currentOffset: Int64(offset), targetOffset: Int64(targetOffset),
                                    startIndex: Int64(index), targetIndex: Int64(targetIndex), targetPreIndex: preIndex, targetNextIndex: nextIndex, transformType: TransformType.ANIMATE,
                                    bannerDuration: Int32(this.duration), bannerCurve: this.curve, touchIndex: 0, touchPreIndex: 0, touchNextIndex: 0)
                                tempTransValue.add(emptyTransform)
                            } else {
                                let emptyTransform = TransformInfo(pageWidth: 0.0, pageHeight: 0.0, currentOffset: 0, targetOffset: 0,
                                    startIndex: 0, targetIndex: 0, targetPreIndex: 0, targetNextIndex: 0, transformType: TransformType.ANIMATE,
                                    bannerDuration: 0, bannerCurve: Curve.Ease, touchIndex: 0, touchPreIndex: 0 , touchNextIndex: 0)
                                tempTransValue.add(emptyTransform)
                            }
                        }
                        this.transforms.set(tempTransValue);
                })
                .onAnimationEnd({
                    index, extraInfo =>

                      this.canRespTouch = true;
                })
            }

        }
    }
}
