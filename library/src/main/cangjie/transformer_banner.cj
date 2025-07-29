/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package cjbanner

import ohos.state_macro_manage.*
import std.math.*
import ohos.hilog.*
import std.sync.Timer
import cjbanner.transformer.*
import std.math.*
import ohos.matrix4.Matrix4Transit
import ohos.matrix4.Matrix4
import ohos.matrix4.ScaleOption
import ohos.matrix4.RotateOption
import ohos.matrix4.TranslateOption

@Component
public class TransformerBanner {
    @Builder
    func bannerContentBuilder(data: ObservedArrayList<BannerBean>, index: Int64) {
    }

    @Link
    var data: ObservedArrayList<BannerBean>

    @Link
    var index: Int64
    @Link
    var bannerPreMargin: BannerMargin

    @BuilderParam
    var bannerContent: (ObservedArrayList<BannerBean>, Int64) -> Unit

    @Link
    @Watch[watchTransforms]
    var transforms: ObservedArrayList<TransformInfo>

    @Link
    var supportAnimatedEnum: Int64

    @State
    var opacityValue: Float32 = 1.0

    @Link
    var verticalMode: Bool

    @Link
    @Watch[watchAnimatedConfig]
    var animatedConfig: AnimatedConfig

    @State
    var translateX: Float32 = 0.0
    @State
    var translateY: Float32 = 0.0
    @State
    var scaleX: Float32 = 1.0
    @State
    var scaleY: Float32 = 1.0
    @State
    var scaleCenterX: Float32 = 0.0
    @State
    var scaleCenterY: Float32 = 0.0
    @State
    var rotateX: Float32 = 0.0
    @State
    var rotateY: Float32 = 0.0
    @State
    var rotateZ: Float32 = 1.0
    @State
    var rotateCenterX: Float32 = 0.0
    @State
    var rotateCenterY: Float32 = 0.0
    @State
    var rotateAngle: Float32 = 0.0
    @State
    var is3DRotate: Bool = false
    @State
    var rotateX2: Float32 = 0.0
    @State
    var rotateY2: Float32 = 0.0
    @State
    var rotateZ2: Float32 = 1.0
    @State
    var rotateCenterX2: Length = 50.percent
    @State
    var rotateCenterY2: Length = 50.percent
    @State
    var rotateAngle2: Float32 = 0.0
    @State
    var visibleStatus: Visibility = Visibility.Visible
    @State
    var stackWidth: Float32 = 0.0
    @State
    var stackHeight: Float32 = 0.0

    func watchOpacityValue() {
    }

    /**
        since:APILevel 19
     */
    @State
    var matrix4: Matrix4Transit = Matrix4.identity()

    // 重置动画初始常量变更
    func animatedConfigInit() {
        if (let Some(v) <- this.animatedConfig.AlphaPage_minAlpha) {
            this.mAlphaPageAlphaValue = v
            if (this.mAlphaPageAlphaValue <= 0.0) {
                this.mAlphaPageAlphaValue = 0.0
            } else if (this.mAlphaPageAlphaValue > 1.0) {
                this.mAlphaPageAlphaValue = 1.0
            }
        }
        if (let Some(v) <- this.animatedConfig.DepthPage_minScale) {
            this.mDepthPageScaleValue = v
            if (this.mDepthPageScaleValue <= 0.0) {
                this.mDepthPageScaleValue = 0.0
            } else if (this.mDepthPageScaleValue > 1.0) {
                this.mDepthPageScaleValue = 1.0
            }
        }
        if (let Some(v) <- this.animatedConfig.MZScaleIn_minScale) {
            this.mMZScaleInScaleValue = v
            if (this.mMZScaleInScaleValue <= 0.0) {
            } else if (this.mMZScaleInScaleValue > 1.0) {
                this.mMZScaleInScaleValue = 1.0
            }
        }

        if (let Some(v) <- this.animatedConfig.RotateDownPage_maxRotate) {
          this.mRotateDownMaxRotate = Float32(v)

          if (this.mRotateDownMaxRotate <= 0.0) {
            this.mRotateDownMaxRotate = 0.0
          } else if (this.mRotateDownMaxRotate >= 90.0) {
            this.mRotateDownMaxRotate = 90.0
          }

        }

        if (let Some(v) <- this.animatedConfig.RotateUpPage_maxRotate) {
          this.mRotateUpMaxRotate = Float32(v)
          if (this.mRotateUpMaxRotate <= 0.0) {
            this.mRotateUpMaxRotate = 0.0
          } else if (this.mRotateUpMaxRotate >= 90.0) {
            this.mRotateUpMaxRotate = 90.0
          }
        }

        if (let Some(v) <- this.animatedConfig.RotateY_maxRotate) {
          this.mRotateYMaxRotate = Float32(v)
          if (this.mRotateYMaxRotate <= 0.0) {
            this.mRotateYMaxRotate = 0.0
          } else if (this.mRotateYMaxRotate >= 90.0) {
            this.mRotateYMaxRotate = 90.0
          }
        }

        if (let Some(v) <- this.animatedConfig.ScaleIn_minScale) {
          this.mScaleInPageMinScale = v
          if (this.mScaleInPageMinScale <= 0.0) {
            this.mScaleInPageMinScale = 0.0
          } else if (this.mScaleInPageMinScale >= 1.0) {
            this.mScaleInPageMinScale = 1.0
          }
        }

        if (let Some(v) <- this.animatedConfig.ZoomOutPage_minScale) {
          this.mZoomOutMinScale = v
          if (this.mZoomOutMinScale <= 0.0) {
            this.mZoomOutMinScale = 0.0
          } else if (this.mZoomOutMinScale >= 1.0) {
            this.mZoomOutMinScale = 1.0
          }
        }

        if (let Some(v) <- this.animatedConfig.ZoomOutPage_minAlpha) {
          this.mZoomOutMinAlpha = v
          if (this.mZoomOutMinAlpha <= 0.0) {
            this.mZoomOutMinAlpha = 0.0
          } else if (this.mZoomOutMinAlpha >= 1.0) {
            this.mZoomOutMinAlpha = 1.0
          }
        }

    }

    public override func aboutToAppear() {
        this.animatedConfigInit()
        this.initAlphaFirst = true
        this.initDepthFirst = true
        this.initMzFirst = true
        this.initRotateDownFirst = true
        this.initRotateUpFirst = true
        this.initRotateYFirst = true
        this.initScaleInFirst = true
        this.initZoomOutFirst = true
    }

    func reset3DRotate() {
        if (!this.includeSepAnimateEffects(AnimatedEnum.RotateY)) {
            this.is3DRotate = false
            this.rotateX2 = 0.0
            this.rotateY2 = 0.0
            this.rotateZ2 = 1.0
            this.rotateCenterX2 = 50.percent
            this.rotateCenterY2 = 50.percent
            this.rotateAngle2 = 0.0
        } else {
            this.is3DRotate = true
        }
    }

    func build() {
        Stack() {
            this.bannerContent(this.data, this.index)
        }
            .opacity(Float64(this.opacityValue))
            .rotate(x: this.rotateX2, y: this.rotateY2, z: this.rotateZ2, angle: this.rotateAngle2,
                centerX: this.rotateCenterX2, centerY: this.rotateCenterY2)
            .transform(this.matrix4)
            .visibility(this.visibleStatus)
            .onAreaChange(
                {
                    oldValue, newValue =>
                    this.initConfig(oldValue, newValue)
                    this.alphaPageInit()
                    this.depthPageInit()
                    this.mzScaleInit()
                    this.rotateDownInit()
                    this.rotateUpInit()
                    this.rotateYInit()
                    this.scaleInInit()
                    this.zoomOutInit()
                }
            )
    }

    func initMatrix4() {
        Hilog.error(0x0000, "config","zzzzzz13 t ${this.scaleCenterX} ${this.scaleCenterY} ${this.scaleX} ${this.scaleY}")
        // 缩放
        let scaleX = this.scaleX
        let scaleY = this.scaleY
        let scaleCenterX = this.scaleCenterX
        let scaleCenterY = this.scaleCenterY

        // 旋转
        let rotateX = this.rotateX
        let rotateY = this.rotateY
        let rotateZ = this.rotateZ
        let rotateCenterX = this.rotateCenterX
        let rotateCenterY = this.rotateCenterY
        let rotateAngle = this.rotateAngle

        // 平移
        var translateX: Float32 = this.translateX
        var translateY: Float32 = this.translateY

        if (this.verticalMode) {
            // 平移
            translateX = this.translateY
            translateY = this.translateX
        }

        var matrix = Matrix4
            .identity()

            .scale(ScaleOption(x: scaleX, y: scaleY, centerX: scaleCenterX, centerY: scaleCenterY))
            .rotate(
                RotateOption(x: rotateX, y: rotateY, z: rotateZ, centerX: Float32(rotateCenterX), centerY: Float32(rotateCenterY),
                    angle: rotateAngle))
            .translate(TranslateOption(x: translateX, y: translateY))

        this.matrix4 = matrix
    }

    /**
     * 是否包含指定动画效果
     * @param animatedEnum
     * @returns
     */
    func includeSepAnimateEffects(sepAnimateEnum: AnimatedEnum): Bool {
//        Hilog.error(0x0000, "config","zzzzzz22 ${this.supportAnimatedEnum}")

        if (this.supportAnimatedEnum == sepAnimateEnum.value()) {
            return true
        }
        return false
    }

    func isAutoPlay(): Bool {
        return Float32(this.transforms[this.index].currentOffset) == this.bannerPreMargin.left
            && this.transforms[this.index].pageWidth == Float32(this.transforms[this.index].targetOffset)
            + this.bannerPreMargin.right;
    }

    var initCompSize = false

    func initConfig(oldValue: Area, newValue: Area) {
        this.stackWidth = Float32(newValue.width)
        this.stackHeight = Float32(newValue.height)

        this.rotateCenterX = this.stackWidth / 2.0
        this.rotateCenterY = this.stackHeight / 2.0
    }

    // ALPHA动画
    var ALPHA_PAGE_DEFAULT_MIN_ALPHA: Float32 = 0.5
    var mAlphaPageAlphaValue: Float32 = this.ALPHA_PAGE_DEFAULT_MIN_ALPHA
    var initAlphaFirst: Bool = false

    func alphaPageInit() {
        if (!this.initAlphaFirst || !this.includeSepAnimateEffects(AnimatedEnum.AlphaPage)) {
            return;
        }
        this.initAlphaFirst = false
        // MZ效果 刚展示特殊处理
        if (this.bannerPreMargin.left > 0.0 && this.index == this.data.size - 1 && this.includeSepAnimateEffects(
            AnimatedEnum.AlphaPage)
            && (this.data.size - 1 != 0)) {
            // 存在画廊效果 左边图像初始化的时候需要
            let transformInfo: TransformInfo = this.transforms[this.index];
            if (this.index == transformInfo.touchIndex) {
                return;
            }
            var itemWidth = this.stackWidth
            var itemHeight = this.stackHeight
            if (this.verticalMode) {
                itemWidth = this.stackHeight
                itemHeight = this.stackWidth
            }
            this.opacityValue = this.mAlphaPageAlphaValue
            this.initMatrix4()
        }
        if (this.bannerPreMargin.right > 0.0 && this.index == 1
            && this.includeSepAnimateEffects(AnimatedEnum.AlphaPage) && (this.data.size >= 2)) {
            let transformInfo: TransformInfo = this.transforms[this.index];
            if (this.index == transformInfo.touchIndex) {
                return;
            }
            var itemWidth = this.stackWidth
            var itemHeight = this.stackHeight
            if (this.verticalMode) {
                itemWidth = this.stackHeight
                itemHeight = this.stackWidth
            }

            this.opacityValue = this.mAlphaPageAlphaValue
            this.initMatrix4()
        }
    }

    func alphaPageTransform() {
        let transformInfo: TransformInfo = this.transforms[this.index]
        if (transformInfo.transformType == TransformType.GESTURE) {
            // 手势处理逻辑
            if (this.index == transformInfo.touchPreIndex) {
                // 当前页面属于被触摸前一个页面
                let onePageWidth = this.transforms[this.index].pageWidth
                let onePageHeight = this.transforms[this.index].pageHeight
                let currentOffset = this.transforms[this.index].currentOffset
                let position = this.calculatePosition(currentOffset, onePageWidth) - 1.0 // 位置纠正

                this.alphaPageCalculate(onePageWidth, onePageHeight, currentOffset, position)
            } else if (this.index == transformInfo.touchIndex) {
                // 当前页面属于被触摸页面
                let onePageWidth = this.transforms[this.index].pageWidth
                let onePageHeight = this.transforms[this.index].pageHeight
                let currentOffset = this.transforms[this.index].currentOffset
                let position = this.calculatePosition(currentOffset, onePageWidth)

                this.alphaPageCalculate(onePageWidth, onePageHeight, currentOffset, position)
            } else if (this.index == transformInfo.touchNextIndex) {
                // 当前页面属于被触摸后一个页面
                let onePageWidth = this.transforms[this.index].pageWidth
                let onePageHeight = this.transforms[this.index].pageHeight
                let currentOffset = this.transforms[this.index].currentOffset
                let position = this.calculatePosition(currentOffset, onePageWidth) + 1.0 // 位置纠正

                this.alphaPageCalculate(onePageWidth, onePageHeight, currentOffset, position)
            }
            this.initMatrix4()
        }
    }

    func alphaPageCalculate(onePageWidth: Float32, onePageHeight: Float32, currentOffset: Int64, position: Float32) {
        var tempOpacityValue: Float32 = 1.0
        if (position <= 0.0 && position >= -1.0) {
            tempOpacityValue = this.mAlphaPageAlphaValue + (1.0 - this.mAlphaPageAlphaValue) * (1.0 + position)
        } else if (position > 0.0 && position <= 1.0) {
            tempOpacityValue = this.mAlphaPageAlphaValue + (1.0 - this.mAlphaPageAlphaValue) * (1.0 - position)
        } else {
            tempOpacityValue = this.mAlphaPageAlphaValue
        }
        this.opacityValue = tempOpacityValue
    }

    func watchTransforms(): Unit {
        this.reset3DRotate()
        let transformInfo: TransformInfo = this.transforms[this.index]
        if (transformInfo.transformType == TransformType.GESTURE) {
            // 是否需要alpha动画效果
            let boolAlpha = this.includeSepAnimateEffects(AnimatedEnum.AlphaPage)
            if (boolAlpha) {
                Hilog.error(0x0000, "config","zzzzzzz225566")
                this.alphaPageTransform()
            }

            let boolDepth = this.includeSepAnimateEffects(AnimatedEnum.DepthPage)
            if (boolDepth) {
                Hilog.error(0x0000, "config","zzzzzz13 tZ qq")
                this.depthPageTransform()
            }
            Hilog.error(0x0000, "config","zzzzzzgg1")
            let boolRotateDown = this.includeSepAnimateEffects(AnimatedEnum.RotateDownPage)
            if (boolRotateDown) {
                this.rotateDownPageTransform()
            }

            let boolRotateUp = this.includeSepAnimateEffects(AnimatedEnum.RotateUpPage)
            if (boolRotateUp) {
                this.rotateUpPageTransform()
            }

            let boolRotateY = this.includeSepAnimateEffects(AnimatedEnum.RotateY)
            if (boolRotateY) {
                this.is3DRotate = true
                this.rotateYPageTransform()
            }

            let boolScaleIn = this.includeSepAnimateEffects(AnimatedEnum.ScaleIn)
            if (boolScaleIn) {
                Hilog.error(0x0000, "config","ggg1")
                this.scaleInPageTransform()
            }

            let boolZoomOut = this.includeSepAnimateEffects(AnimatedEnum.ZoomOutPage)
            if (boolZoomOut) {
                Hilog.error(0x0000, "config","out1")
                this.zoomOutPageTransform()
            }
            let boolMZScaleIn = this.includeSepAnimateEffects(AnimatedEnum.MZScaleIn)
            if (boolMZScaleIn) {
                Hilog.error(0x0000, "config","ggg2")
                this.mzScaleInPageTransform()
            }
        } else if (transformInfo.transformType == TransformType.ANIMATE) {
            Hilog.error(0x0000, "config","TransformType.ANIMATE t")
          // 是否需要alpha动画效果 手指松开后自动变化
          let boolAlpha = this.includeSepAnimateEffects(AnimatedEnum.AlphaPage);
          if (boolAlpha) {
            this.alphaPageAnimated();
          }

          let boolDepth = this.includeSepAnimateEffects(AnimatedEnum.DepthPage);
          if (boolDepth) {
            this.depthPageAnimated();
          }


          let boolRotateDown = this.includeSepAnimateEffects(AnimatedEnum.RotateDownPage)
          if (boolRotateDown) {
            this.rotateDownPageAnimated()
          }

          let boolRotateUp = this.includeSepAnimateEffects(AnimatedEnum.RotateUpPage)
          if (boolRotateUp) {
            this.rotateUpPageAnimated()
          }

          let boolRotateY = this.includeSepAnimateEffects(AnimatedEnum.RotateY)
          if (boolRotateY) {
            this.is3DRotate = true;
            this.rotateYPageAnimated()
          }

          let boolScaleIn = this.includeSepAnimateEffects(AnimatedEnum.ScaleIn)
          if (boolScaleIn) {
            this.scaleInPageAnimated()
          }

          let boolZoomOut = this.includeSepAnimateEffects(AnimatedEnum.ZoomOutPage)
          if (boolZoomOut) {
            this.zoomOutPageAnimated()
          }

          let boolMZScaleIn = this.includeSepAnimateEffects(AnimatedEnum.MZScaleIn)
          if (boolMZScaleIn) {
            this.mzScaleInPageAnimated()
          }
        }
    }

    func alphaPageAnimated() {
        let transformInfo: TransformInfo = this.transforms[this.index];
        if (transformInfo.transformType == TransformType.ANIMATE) {
                if (this.isAutoPlay()) { // 自动播放
                    if (this.index == transformInfo.startIndex) {
                        this.alphaNormalStatus()
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.alphaMinStatus()
                            })
                    } else if (this.index == transformInfo.targetIndex) {
                        this.alphaMinStatus()
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                =>
                                // UI 变化
                                this.alphaNormalStatus()
                            })
                    } else if (this.index == transformInfo.targetNextIndex) {
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                =>
                                // UI 变化
                                this.alphaMaxStatus()
                            })
                    }
                } else { // 手指松开后续动画
                    if (this.index == transformInfo.targetIndex) {
                        // 目标页面
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                =>
                                // UI 变化
                                this.alphaNormalStatus()
                            })
                    } else if (this.index == transformInfo.targetPreIndex) {
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                =>
                                // UI 变化
                                this.alphaMinStatus()
                            })
                    } else if (this.index == transformInfo.targetNextIndex) {
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                =>
                                // UI 变化
                                this.alphaMaxStatus()
                            })
                    }
                }
        }
    }

    func alphaMinStatus() {
        this.opacityValue = this.mAlphaPageAlphaValue
        this.initMatrix4()
    }

    func alphaNormalStatus() {
        this.opacityValue = 1.0
        this.initMatrix4()
    }

    func alphaMaxStatus() {
        this.opacityValue = this.mAlphaPageAlphaValue
        this.initMatrix4()
    }

    // Depth动画
    var DEPTH_PAGE_DEFAULT_MIN_SCALE: Float32 = 0.75
    var mDepthPageScaleValue: Float32 = DEPTH_PAGE_DEFAULT_MIN_SCALE
    var initDepthFirst: Bool = false

    func depthPageInit() {
        if (!this.initDepthFirst || !this.includeSepAnimateEffects(AnimatedEnum.DepthPage)) {
            return;
        }
        this.initDepthFirst = false
        // MZ效果 刚展示特殊处理
        if (this.bannerPreMargin.left > 0.0 && this.index == this.data.size - 1
            && this.includeSepAnimateEffects(AnimatedEnum.DepthPage)
            && (this.data.size - 1 != 0)) {
            // 存在画廊效果 左边图像初始化的时候需要
            let transformInfo: TransformInfo = this.transforms[this.index];
            if (this.index == transformInfo.touchIndex) {
                return;
            }
            var itemWidth = this.stackWidth
            var itemHeight = this.stackHeight
            if (this.verticalMode) {
                itemWidth = this.stackHeight
                itemHeight = this.stackWidth
            }
            this.opacityValue = 1.0
            this.translateX = 0.0
            this.translateY = 0.0
            this.scaleX = 1.0
            this.scaleY = 1.0
            this.rotateX = 0.0
            this.rotateY = 0.0
            this.rotateZ = 1.0
            this.rotateAngle = 0.0
            this.initMatrix4()
        }
        if (this.bannerPreMargin.right > 0.0 && this.index == 1 && this.includeSepAnimateEffects(AnimatedEnum.DepthPage)
            && (this.data.size >= 2)) {
            let transformInfo: TransformInfo = this.transforms[this.index];
            if (this.index == transformInfo.touchIndex) {
                return;
            }
            var itemWidth = this.stackWidth
            var itemHeight = this.stackHeight
            if (this.verticalMode) {
                itemWidth = this.stackHeight
                itemHeight = this.stackWidth
            }

            this.opacityValue = 0.0
            //FIXME vp2px
            this.translateX = vp2px(-1.0 * itemWidth)
            this.translateY = 0.0
            this.scaleX = this.mDepthPageScaleValue
            this.scaleY = this.mDepthPageScaleValue
            this.rotateX = 0.0
            this.rotateY = 0.0
            this.rotateZ = 1.0
            this.rotateAngle = 0.0
            this.initMatrix4()
        }
    }

    func depthPageTransform() {
        let transformInfo: TransformInfo = this.transforms[this.index]
        if (transformInfo.transformType == TransformType.GESTURE) {
            Hilog.error(0x0000, "config","zzzzzz77 ${this.index} ${transformInfo.touchPreIndex} ${transformInfo.touchIndex} ${transformInfo.touchNextIndex}")
            // 手势处理逻辑
            if (this.index == transformInfo.touchPreIndex) {
                Hilog.error(0x0000, "config","zzzzzz88")
                // 当前页面属于被触摸前一个页面
                let onePageWidth = this.transforms[this.index].pageWidth
                let onePageHeight = this.transforms[this.index].pageHeight
                let currentOffset = this.transforms[this.index].currentOffset

                let position = this.calculatePosition(currentOffset, onePageWidth) - 1.0 // 位置纠正

                this.depthPageCalculate(onePageWidth, onePageHeight, currentOffset, position)
            } else if (this.index == transformInfo.touchIndex) {
                Hilog.error(0x0000, "config","zzzzzz88 11")
                // 当前页面属于被触摸页面
                let onePageWidth = this.transforms[this.index].pageWidth
                let onePageHeight = this.transforms[this.index].pageHeight
                let currentOffset = this.transforms[this.index].currentOffset
                let position = this.calculatePosition(currentOffset, onePageWidth)

                this.depthPageCalculate(onePageWidth, onePageHeight, currentOffset, position)
            } else if (this.index == transformInfo.touchNextIndex) {
                Hilog.error(0x0000, "config","zzzzzz88 22")
                // 当前页面属于被触摸后一个页面
                let onePageWidth = this.transforms[this.index].pageWidth
                let onePageHeight = this.transforms[this.index].pageHeight
                let currentOffset = this.transforms[this.index].currentOffset
                let position = this.calculatePosition(currentOffset, onePageWidth) + 1.0 // 位置纠正

                this.depthPageCalculate(onePageWidth, onePageHeight, currentOffset, position)
            }
            Hilog.error(0x0000, "config","zzzzzz99 zz2")
            this.initMatrix4()
        }
    }

    func depthPageCalculate(onePageWidth: Float32, onePageHeight: Float32, currentOffset: Int64, position: Float32) {
        Hilog.error(0x0000, "config","zzzzzz10 tt")
        var tempOpacityValue: Float32 = 1.0
        if (position <= 0.0 && position >= -1.0) {
            Hilog.error(0x0000, "config","zzzzzz11 tt")
            tempOpacityValue = 1.0
            this.translateX = 0.0
            this.scaleX = 1.0
            this.scaleY = 1.0
        } else if (position > 0.0 && position <= 1.0) {
            tempOpacityValue = 1.0 - position
            this.visibleStatus = Visibility.Visible
            let vpTranslateX: Float32 = this.sortOutBannerMargin(onePageWidth) * (-position)

            this.translateX = Float32(vp2px(Float64(vpTranslateX).vp).getOrThrow().value)
            let scaleFactor = this.mDepthPageScaleValue + (1.0 - this.mDepthPageScaleValue) * (1.0 - abs(position))
            this.scaleX = Float32(scaleFactor)
            this.scaleY = Float32(scaleFactor)
            if (position == 1.0) {
                this.visibleStatus = Visibility.Visible
            }
        } else {
            tempOpacityValue = 0.0
        }
        Hilog.error(0x0000, "config","zzzzzz12")
        this.opacityValue = tempOpacityValue
    }

    func depthPageAnimated() {
        let transformInfo: TransformInfo = this.transforms[this.index];
        if (transformInfo.transformType == TransformType.ANIMATE) {
            if (this.isAutoPlay()) {
                    // 自动轮播动画
                    if (this.index == transformInfo.startIndex) {
                        this.depthNormalStatus()
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.depthMinStatus()
                            })
                    } else if (this.index == transformInfo.targetIndex) {
                        this.depthMinStatus()
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.depthNormalStatus()
                            })
                    } else if (this.index == transformInfo.targetNextIndex) {
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.depthMaxStatus()
                            })
                    }
                } else {
                    // 手指松开后续动画
                    if (this.index == transformInfo.targetIndex) {
                        // 目标页面
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.depthNormalStatus()
                            })
                    } else if (this.index == transformInfo.targetPreIndex) {
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.depthMinStatus()
                            })
                    } else if (this.index == transformInfo.targetNextIndex) {
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.depthMaxStatus()
                            })
                    }
                }
        }
    }

    func depthMinStatus() {
        this.opacityValue = 1.0
        this.translateX = 0.0
        this.translateY = 0.0
        this.scaleX = 1.0
        this.scaleY = 1.0
        this.rotateX = 0.0
        this.rotateY = 0.0
        this.rotateZ = 1.0
        this.rotateAngle = 0.0
        this.initMatrix4()
    }

    func depthNormalStatus() {
        this.opacityValue = 1.0
        this.translateX = 0.0
        this.translateY = 0.0
        this.scaleX = 1.0
        this.scaleY = 1.0
        this.rotateX = 0.0
        this.rotateY = 0.0
        this.rotateZ = 1.0
        this.rotateAngle = 0.0
        this.initMatrix4()
    }

    func depthMaxStatus() {
        this.opacityValue = 0.0
        //FIXME vp2px
        this.translateX = vp2px(-1.0 * this.getItemWidth())
        this.translateY = 0.0

        this.scaleX = this.mDepthPageScaleValue
        this.scaleY = this.mDepthPageScaleValue

        this.rotateX = 0.0
        this.rotateY = 0.0
        this.rotateZ = 1.0
        this.rotateAngle = 0.0
        this.initMatrix4()
    }

    // MZScaleIn动画 魅族画廊效果
    var MZScaleIn_DEFAULT_MIN_SCALE: Float32 = 0.85
    var mMZScaleInScaleValue: Float32 = MZScaleIn_DEFAULT_MIN_SCALE
    var initMzFirst: Bool = false

    func mzScaleInit() {
        if (!this.initMzFirst || !this.includeSepAnimateEffects(AnimatedEnum.MZScaleIn)) {
            return;
        }
        this.initMzFirst = false
        // MZ效果 刚展示特殊处理
        let transformInfo: TransformInfo = this.transforms[this.index];
        if (this.bannerPreMargin.left > 0.0 && this.index == this.data.size - 1
            && this.includeSepAnimateEffects(AnimatedEnum.MZScaleIn) && (this.data.size - 1 != 0)) {
            // 存在画廊效果 左边图像初始化的时候需要
            let transformInfo: TransformInfo = this.transforms[this.index];
            if (this.index == transformInfo.touchIndex) {
                return;
            }
            this.scaleX = this.mMZScaleInScaleValue
            this.scaleY = this.mMZScaleInScaleValue

            var itemWidth = this.stackWidth
            if (this.verticalMode) {
                itemWidth = this.stackHeight
            }
            this.translateX = vp2px((1.0 - this.mMZScaleInScaleValue) * (itemWidth) / 2.0)
            this.initMatrix4()
        }

        if (this.bannerPreMargin.right > 0.0 && this.index == 0 && this.includeSepAnimateEffects(AnimatedEnum.MZScaleIn)
            && (this.data.size >= 2)) {
            let transformInfo: TransformInfo = this.transforms[this.index];
            if (this.index == transformInfo.touchIndex) {
                return;
            }
            this.scaleX = this.mMZScaleInScaleValue
            this.scaleY = this.mMZScaleInScaleValue

            var itemWidth = this.stackWidth
            if (this.verticalMode) {
                itemWidth = this.stackHeight
            }

            this.translateX = vp2px(-(1.0 - this.mMZScaleInScaleValue) * (itemWidth) / 2.0)
            this.initMatrix4()
        }
        if (this.bannerPreMargin.right > 0.0 && this.index == transformInfo.touchIndex + 1
            && this.includeSepAnimateEffects(AnimatedEnum.MZScaleIn) && (this.data.size >= 2)) {
            let transformInfo: TransformInfo = this.transforms[this.index];
            if (this.index == transformInfo.touchIndex) {
                return;
            }
            this.scaleX = this.mMZScaleInScaleValue
            this.scaleY = this.mMZScaleInScaleValue

            var itemWidth = this.stackWidth
            if (this.verticalMode) {
                itemWidth = this.stackHeight
            }

            this.translateX = vp2px(-(1.0 - this.mMZScaleInScaleValue) * (itemWidth) / 2.0)
            this.initMatrix4()
        }

        if (this.bannerPreMargin.left > 0.0 && this.index == transformInfo.touchIndex - 1
            && this.includeSepAnimateEffects(AnimatedEnum.MZScaleIn) && (this.data.size - 1 != 0)) {
            // 存在画廊效果 左边图像初始化的时候需要
            let transformInfo: TransformInfo = this.transforms[this.index];
            if (this.index == transformInfo.touchIndex) {
                return;
            }
            this.scaleX = this.mMZScaleInScaleValue
            this.scaleY = this.mMZScaleInScaleValue

            var itemWidth = this.stackWidth
            if (this.verticalMode) {
                itemWidth = this.stackHeight
            }

            this.translateX = vp2px((1.0 - this.mMZScaleInScaleValue) * (itemWidth) / 2.0)
            this.initMatrix4()
        }
    }

    func mzScaleInPageTransform() {
        Hilog.error(0x0000, "config","ggg3")
        let transformInfo: TransformInfo = this.transforms[this.index]
        if (transformInfo.transformType == TransformType.GESTURE) {
            // 手势处理逻辑
            if (this.index == transformInfo.touchPreIndex) {
                // 当前页面属于被触摸前一个页面
                let onePageWidth = this.transforms[this.index].pageWidth
                let onePageHeight = this.transforms[this.index].pageHeight
                let currentOffset = this.transforms[this.index].currentOffset
                let position = this.calculatePosition(currentOffset, onePageWidth) - 1.0 // 位置纠正
                this.mzScaleInPageCalculate(onePageWidth, onePageHeight, currentOffset, position)
            } else if (this.index == transformInfo.touchIndex) {
                // 当前页面属于被触摸页面
                let onePageWidth = this.transforms[this.index].pageWidth
                let onePageHeight = this.transforms[this.index].pageHeight
                let currentOffset = this.transforms[this.index].currentOffset
                let position = this.calculatePosition(currentOffset, onePageWidth)
                this.mzScaleInPageCalculate(onePageWidth, onePageHeight, currentOffset, position)
            } else if (this.index == transformInfo.touchNextIndex) {
                // 当前页面属于被触摸后一个页面
                let onePageWidth = this.transforms[this.index].pageWidth
                let onePageHeight = this.transforms[this.index].pageHeight
                let currentOffset = this.transforms[this.index].currentOffset
                let position = this.calculatePosition(currentOffset, onePageWidth) + 1.0 // 位置纠正
                this.mzScaleInPageCalculate(onePageWidth, onePageHeight, currentOffset, position)
            }
            this.initMatrix4()
        }
    }

    func mzScaleInPageCalculate(onePageWidth: Float32, onePageHeight: Float32, currentOffset: Int64, position: Float32) {
        let paddingLeft = this.bannerPreMargin.left
        let paddingRight = this.bannerPreMargin.right
        let width = onePageWidth
        var reduceX: Float32 = 0.0
        let itemWith = this.sortOutBannerMargin(onePageWidth)
        reduceX = (1.0 - this.mMZScaleInScaleValue) * itemWith / 2.0
        if (position <= 0.0 && position >= -1.0) { // [-1,0]
            let scale = (1.0 - this.mMZScaleInScaleValue) * abs(1.0 - abs(position))
            let translationX = position * (-Float32(reduceX))
            if (position <= -0.5) {
                this.translateX = translationX + abs(abs(position) - 0.5) / 0.5
            } else if (position <= 0.0) {
                this.translateX = translationX
            }
            this.scaleX = scale + this.mMZScaleInScaleValue
            this.scaleY = scale + this.mMZScaleInScaleValue
        } else if (position > 0.0 && position <= 1.0) { //(0,1]
            let scale = (1.0 - this.mMZScaleInScaleValue) * abs(1.0 - abs(position))
            let translationX = position * (-Float32(reduceX))
            if (position >= 0.5) {
                this.translateX = translationX - abs(abs(position) - 0.5) / 0.5
            } else if (position > 0.0) {
                this.translateX = translationX
            }
            this.scaleX = scale + this.mMZScaleInScaleValue
            this.scaleY = scale + this.mMZScaleInScaleValue
        } else { // [-Infinity, -1) && (1,+Infinity]
            if (position < -1.0) { // [-Infinity, -1)
                this.translateX = Float32(reduceX)
                this.scaleX = this.mMZScaleInScaleValue
                this.scaleY = this.mMZScaleInScaleValue
            } else if (position > 1.0) { //(1,+Infinity]
                this.translateX = -Float32(reduceX)
                this.scaleX = this.mMZScaleInScaleValue
                this.scaleY = this.mMZScaleInScaleValue
            }
        }
    }

    func mzScaleInPageAnimated() {
        Hilog.error(0x0000, "config","Animated 111")
        let transformInfo: TransformInfo = this.transforms[this.index];
        if (transformInfo.transformType == TransformType.ANIMATE) {
            if (this.isAutoPlay()) {
                    // 自动轮播动画
                    if (this.index == transformInfo.startIndex) {
                        this.mzScaleInPageNormalStatus()
                        animateTo(
                            AnimateParam(
                                duration: this.transforms[this.index].bannerDuration /*/ 2*/ ,
                                curve: this.transforms[this.index].bannerCurve,
                                onFinish: {
                                    =>
                                    this.mzScaleInPageMinHalfStatus()
                                    animateTo(
                                        AnimateParam(duration: this.transforms[this.index].bannerDuration /*/ 2*/ ,
                                            curve: this.transforms[this.index].bannerCurve),
                                        {
                                            => this.mzScaleInPageMinStatus()
                                        })
                                }
                            ),
                            {
                                => this.mzScaleInPageMinHalfStatus()
                            }
                        )
                    } else if (this.index == transformInfo.targetIndex) {
                        this.mzScaleInPageMaxStatus()
                        animateTo(
                            AnimateParam(
                                duration: this.transforms[this.index].bannerDuration /*/ 2*/ ,
                                curve: this.transforms[this.index].bannerCurve,
                                onFinish: {
                                    =>
                                    this.mzScaleInPageMaxHalfStatus()
                                    animateTo(
                                        AnimateParam(duration: this.transforms[this.index].bannerDuration /*/ 2*/ ,
                                            curve: this.transforms[this.index].bannerCurve),
                                        {
                                            => this.mzScaleInPageNormalStatus()
                                        })
                                }
                            ),
                            {
                                => this.mzScaleInPageMaxHalfStatus()
                            }
                        )
                    } else if (this.index == transformInfo.targetNextIndex) {
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.mzScaleInPageMaxStatus()
                            })
                    }
                } else {
                    // 手指松开后续动画
                    Hilog.error(0x0000, "config","Animated 222 ${this.scaleX} ${this.scaleY} ${this.transforms[this.index].bannerDuration.getOrThrow()}")
                    if (this.index == transformInfo.targetIndex) {
                        Hilog.error(0x0000, "config","Animated 333")
                        // 目标页面
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                =>
                                Hilog.error(0x0000, "config","Animated 333 --1")
                                this.mzScaleInPageNormalStatus()
                            })
                    } else if (this.index == transformInfo.targetPreIndex) {
                        Hilog.error(0x0000, "config","Animated 444")
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                =>
                                Hilog.error(0x0000, "config","Animated 444  ---1 ${this.mMZScaleInScaleValue} ${this.mMZScaleInScaleValue}")
                                this.mzScaleInPageMinStatus()
                            })
                    } else if (this.index == transformInfo.targetNextIndex) {
                        Hilog.error(0x0000, "config","Animated 555")
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                =>
                                Hilog.error(0x0000, "config","Animated 555  ---1 ${this.mMZScaleInScaleValue} ${this.mMZScaleInScaleValue}")
                                this.mzScaleInPageMaxStatus()
                            })
                    }
                }
        }
    }

    func mzScaleInPageMaxStatus() {
        this.scaleX = this.mMZScaleInScaleValue
        this.scaleY = this.mMZScaleInScaleValue
        this.translateX = -(1.0 - this.mMZScaleInScaleValue) * this.getItemWidth() / 2.0
        this.initMatrix4()
    }

    func mzScaleInPageMaxHalfStatus() {
        let scale = (1.0 - this.mMZScaleInScaleValue) * 0.5
        let translateX = 0.5 * -(1.0 - this.mMZScaleInScaleValue) * this.getItemWidth() / 2.0
        this.scaleX = this.mMZScaleInScaleValue + scale
        this.scaleY = this.mMZScaleInScaleValue + scale
        this.translateX = translateX
        this.initMatrix4()
    }
    func mzScaleInPageNormalStatus() {
        this.scaleX = 1.0
        this.scaleY = 1.0
        this.translateX = 0.0
        this.initMatrix4()
    }

    func mzScaleInPageMinStatus() {
        this.scaleX = this.mMZScaleInScaleValue
        this.scaleY = this.mMZScaleInScaleValue
        this.translateX = (1.0 - this.mMZScaleInScaleValue) * this.getItemWidth() / 2.0
        this.initMatrix4()
    }

    func mzScaleInPageMinHalfStatus() {
        let scale = (1.0 - this.mMZScaleInScaleValue) * 0.5
        let translateX = -0.5 * -(1.0 - this.mMZScaleInScaleValue) * this.getItemWidth() / 2.0
        this.scaleX = this.mMZScaleInScaleValue + scale
        this.scaleY = this.mMZScaleInScaleValue + scale
        this.translateX = translateX
        this.initMatrix4()
    }

    // ROTATEDOWN动画
    var RotateDown_PAGE_DEFAULT_MAX_ROTATE: Float32 = 15.0
    var RotateDown_PAGE_DEFAULT_CENTER: Float32 = 0.5
    var mRotateDownMaxRotate: Float32 = RotateDown_PAGE_DEFAULT_MAX_ROTATE
    var initRotateDownFirst: Bool = false

    func rotateDownInit() {
        if (!this.initRotateDownFirst || !this.includeSepAnimateEffects(AnimatedEnum.RotateDownPage)) {
            return;
        }
        this.initRotateDownFirst = false
        // MZ效果 刚展示特殊处理
        let transformInfo: TransformInfo = this.transforms[this.index];
        if (this.bannerPreMargin.left > 0.0 && this.index == this.data.size - 1 && this.includeSepAnimateEffects(
            AnimatedEnum.RotateDownPage)
            && (this.data.size - 1 != 0)) {
            // 存在画廊效果 左边图像初始化的时候需要
            if (this.index == transformInfo.touchIndex) {
                return;
            }
            var itemWidth = this.stackWidth
            var itemHeight = this.stackHeight
            if (this.verticalMode) {
                itemWidth = this.stackHeight
                itemHeight = this.stackWidth
            }
            this.opacityValue = 1.0
            this.translateX = 0.0
            this.translateY = 0.0

            this.scaleX = 1.0
            this.scaleY = 1.0

            this.rotateX = 0.0
            this.rotateY = 0.0
            this.rotateZ = 1.0
            //FIXME vp2px
            this.rotateCenterX = itemWidth - itemWidth / 2.0
            this.rotateCenterY = itemHeight - itemHeight / 2.0
            this.rotateAngle = -this.mRotateDownMaxRotate
            this.initMatrix4()
        }

        if (this.bannerPreMargin.right > 0.0 && this.index == 0 && this.includeSepAnimateEffects(
            AnimatedEnum.RotateDownPage) && (this.data.size >= 2)) {
            if (this.index == transformInfo.touchIndex) {
                return;
            }
            var itemWidth = this.stackWidth
            var itemHeight = this.stackHeight
            if (this.verticalMode) {
                itemWidth = this.stackHeight
                itemHeight = this.stackWidth
            }

            this.opacityValue = 1.0
            this.translateX = 0.0
            this.translateY = 0.0

            this.scaleX = 1.0
            this.scaleY = 1.0

            this.rotateX = 0.0
            this.rotateY = 0.0
            this.rotateZ = 1.0
            //FIXME vp2px
            this.rotateCenterX = 0.0 - itemWidth / 2.0
            this.rotateCenterY = itemHeight - itemHeight / 2.0
            this.rotateAngle = this.mRotateDownMaxRotate
            this.initMatrix4()
        }

        if (this.bannerPreMargin.right > 0.0 && this.index == transformInfo.touchIndex + 1 &&
            this.includeSepAnimateEffects(AnimatedEnum.RotateDownPage) && (this.data.size >= 2)) {
            if (this.index == transformInfo.touchIndex) {
                return;
            }
            var itemWidth = this.stackWidth
            var itemHeight = this.stackHeight
            if (this.verticalMode) {
                itemWidth = this.stackHeight
                itemHeight = this.stackWidth
            }

            this.opacityValue = 1.0
            this.translateX = 0.0
            this.translateY = 0.0

            this.scaleX = 1.0
            this.scaleY = 1.0

            this.rotateX = 0.0
            this.rotateY = 0.0
            this.rotateZ = 1.0
            //FIXME vp2px
            this.rotateCenterX = 0.0 - itemWidth / 2.0
            this.rotateCenterY = itemHeight - itemHeight / 2.0
            this.rotateAngle = this.mRotateDownMaxRotate
            this.initMatrix4()
        }
        if (this.bannerPreMargin.left > 0.0 && this.index == transformInfo.touchIndex - 1 &&
            this.includeSepAnimateEffects(AnimatedEnum.RotateDownPage) && (this.data.size - 1 != 0)) {
            // 存在画廊效果 左边图像初始化的时候需要
            if (this.index == transformInfo.touchIndex) {
                return;
            }
            var itemWidth = this.stackWidth
            var itemHeight = this.stackHeight
            if (this.verticalMode) {
                itemWidth = this.stackHeight
                itemHeight = this.stackWidth
            }
            this.opacityValue = 1.0
            this.translateX = 0.0
            this.translateY = 0.0

            this.scaleX = 1.0
            this.scaleY = 1.0

            this.rotateX = 0.0
            this.rotateY = 0.0
            this.rotateZ = 1.0
            //FIXME vp2px
            this.rotateCenterX = itemWidth - itemWidth / 2.0
            this.rotateCenterY = itemHeight - itemHeight / 2.0
            this.rotateAngle = -this.mRotateDownMaxRotate
            this.initMatrix4()
        }
    }

    func vp2px(vpValue: Float32): Float32 {
        Float32(vp2px(Float64(vpValue).vp).getOrThrow().value)
    }

    func rotateDownPageTransform() {
        let transformInfo: TransformInfo = this.transforms[this.index]
        if (transformInfo.transformType == TransformType.GESTURE) {
            // 手势处理逻辑
            if (this.index == transformInfo.touchPreIndex) {
                // 当前页面属于被触摸前一个页面
                let onePageWidth = this.transforms[this.index].pageWidth
                let onePageHeight = this.transforms[this.index].pageHeight
                let currentOffset = this.transforms[this.index].currentOffset
                let position = this.calculatePosition(currentOffset, onePageWidth) - 1.0 // 位置纠正
                this.rotateDownPageCalculate(onePageWidth, onePageHeight, currentOffset, position)
            } else if (this.index == transformInfo.touchIndex) {
                // 当前页面属于被触摸页面
                let onePageWidth = this.transforms[this.index].pageWidth
                let onePageHeight = this.transforms[this.index].pageHeight
                let currentOffset = this.transforms[this.index].currentOffset
                let position = this.calculatePosition(currentOffset, onePageWidth)
                this.rotateDownPageCalculate(onePageWidth, onePageHeight, currentOffset, position)
            } else if (this.index == transformInfo.touchNextIndex) {
                // 当前页面属于被触摸后一个页面
                let onePageWidth = this.transforms[this.index].pageWidth
                let onePageHeight = this.transforms[this.index].pageHeight
                let currentOffset = this.transforms[this.index].currentOffset
                let position = this.calculatePosition(currentOffset, onePageWidth) + 1.0 // 位置纠正
                this.rotateDownPageCalculate(onePageWidth, onePageHeight, currentOffset, position)
            }
            this.initMatrix4()
        }
    }

    func rotateDownPageCalculate(onePageWidth: Float32, onePageHeight: Float32, currentOffset: Int64, position: Float32) {
        if (position <= 0.0 && position >= -1.0) { // [-1,0]
            this.rotateCenterX = (this.sortOutBannerMargin(onePageWidth) * (this.RotateDown_PAGE_DEFAULT_CENTER +
                this.RotateDown_PAGE_DEFAULT_CENTER * (-position)))
            this.rotateCenterY = onePageHeight
            this.rotateAngle = this.mRotateDownMaxRotate * position
        } else if (position > 0.0 && position <= 1.0) { //(0,1]
            this.rotateCenterX = (this.sortOutBannerMargin(onePageWidth) * (this.RotateDown_PAGE_DEFAULT_CENTER * (1.0 -
                position)))
            this.rotateCenterY = onePageHeight
            this.rotateAngle = this.mRotateDownMaxRotate * position
        } else { // [-Infinity, -1) && (1,+Infinity]
            if (position < -1.0) { // [-Infinity, -1)
                this.rotateAngle = this.mRotateDownMaxRotate * -1.0
                this.rotateCenterX = this.sortOutBannerMargin(onePageWidth)
                this.rotateCenterY = onePageHeight
            } else if (position > 1.0) { //(1,+Infinity]
                this.rotateAngle = this.mRotateDownMaxRotate
                this.rotateCenterX = 0.0
                this.rotateCenterY = onePageHeight
            }
        }

        // 矩阵和View之间的映射关系
        this.rotateCenterX = vp2px(this.rotateCenterX - this.sortOutBannerMargin(onePageWidth) / 2.0)
        this.rotateCenterY = vp2px(this.rotateCenterY - onePageHeight / 2.0)
    }

    func rotateDownPageAnimated() {
        let transformInfo: TransformInfo = this.transforms[this.index];
        if (transformInfo.transformType == TransformType.ANIMATE) {
                if (this.isAutoPlay()) {
                    // 自动轮播动画
                    if (this.index == transformInfo.startIndex) {
                        this.rotateDownPageNormalStatus()
                        animateTo(
                            AnimateParam(
                                duration: this.transforms[this.index].bannerDuration /*/ 2*/ ,
                                curve: this.transforms[this.index].bannerCurve,
                                onFinish: {
                                    =>
                                    this.rotateDownPageMinHalfStatus()
                                    animateTo(
                                        AnimateParam(duration: this.transforms[this.index].bannerDuration /*/ 2*/ ,
                                            curve: this.transforms[this.index].bannerCurve),
                                        {
                                            => this.rotateDownPageMinStatus()
                                        })
                                }
                            ),
                            {
                                => this.rotateDownPageMinHalfStatus()
                            }
                        )
                    } else if (this.index == transformInfo.targetIndex) {
                        this.rotateDownPageMaxStatus()
                        animateTo(
                            AnimateParam(
                                duration: this.transforms[this.index].bannerDuration /*/ 2*/ ,
                                curve: this.transforms[this.index].bannerCurve,
                                onFinish: {
                                    =>
                                    this.rotateDownPageMaxHalfStatus()
                                    animateTo(
                                        AnimateParam(duration: this.transforms[this.index].bannerDuration /*/ 2*/ ,
                                            curve: this.transforms[this.index].bannerCurve),
                                        {
                                            => this.rotateDownPageNormalStatus()
                                        })
                                }
                            ),
                            {
                                => this.rotateDownPageMaxHalfStatus()
                            }
                        )
                    } else if (this.index == transformInfo.targetNextIndex) {
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.rotateDownPageMaxStatus()
                            })
                    }
                } else {
                    // 手指松开后续动画
                    if (this.index == transformInfo.targetIndex) {
                        // 目标页面
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.rotateDownPageNormalStatus()
                            })
                    } else if (this.index == transformInfo.targetPreIndex) {
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.rotateDownPageMinStatus()
                            })
                    } else if (this.index == transformInfo.targetNextIndex) {
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.rotateDownPageMaxStatus()
                            })
                    }
                }
        }
    }

    func rotateDownPageMaxStatus() {
        this.opacityValue = 1.0
        this.translateX = 0.0
        this.translateY = 0.0

        this.scaleX = 1.0
        this.scaleY = 1.0

        this.rotateX = 0.0
        this.rotateY = 0.0
        this.rotateZ = 1.0
        //FIXME vp2px
        this.rotateCenterX = vp2px(0.0 - this.getItemWidth() / 2.0)
        this.rotateCenterY = vp2px(this.getItemHeight() - this.getItemHeight() / 2.0)
        this.rotateAngle = this.mRotateDownMaxRotate
        this.initMatrix4()
    }

    func rotateDownPageMaxHalfStatus() {
        this.opacityValue = 1.0
        this.translateX = 0.0
        this.translateY = 0.0

        this.scaleX = 1.0
        this.scaleY = 1.0

        this.rotateX = 0.0
        this.rotateY = 0.0
        this.rotateZ = 1.0
        //FIXME vp2px
        this.rotateCenterX = vp2px(this.getItemWidth() * 0.25 - this.getItemWidth() / 2.0)
        this.rotateCenterY = vp2px(this.getItemHeight() - this.getItemHeight() / 2.0)
        this.rotateAngle = this.mRotateDownMaxRotate * 0.5
        this.initMatrix4()
    }

    func rotateDownPageNormalStatus() {
        this.opacityValue = 1.0
        this.translateX = 0.0
        this.translateY = 0.0

        this.scaleX = 1.0
        this.scaleY = 1.0

        this.rotateX = 0.0
        this.rotateY = 0.0
        this.rotateZ = 1.0
        //FIXME vp2px
        this.rotateCenterX = vp2px(this.getItemWidth() * this.RotateDown_PAGE_DEFAULT_CENTER - this.getItemWidth() / 2.0)
        this.rotateCenterY = vp2px(this.getItemHeight() - this.getItemHeight() / 2.0)
        this.rotateAngle = 0.0
        this.initMatrix4()
    }

    func rotateDownPageMinStatus() {
        this.opacityValue = 1.0
        this.translateX = 0.0
        this.translateY = 0.0

        this.scaleX = 1.0
        this.scaleY = 1.0

        this.rotateX = 0.0
        this.rotateY = 0.0
        this.rotateZ = 1.0
        //FIXME vp2px
        this.rotateCenterX = vp2px(this.getItemWidth() - this.getItemWidth() / 2.0)
        this.rotateCenterY = vp2px(this.getItemHeight() - this.getItemHeight() / 2.0)
        this.rotateAngle = -this.mRotateDownMaxRotate
        this.initMatrix4()
    }

    func rotateDownPageMinHalfStatus() {
        this.opacityValue = 1.0
        this.translateX = 0.0
        this.translateY = 0.0

        this.scaleX = 1.0
        this.scaleY = 1.0

        this.rotateX = 0.0
        this.rotateY = 0.0
        this.rotateZ = 1.0
        //FIXME vp2px
        this.rotateCenterX = vp2px(this.getItemWidth() * 0.75 - this.getItemWidth() / 2.0)
        this.rotateCenterY = vp2px(this.getItemHeight() - this.getItemHeight() / 2.0)
        this.rotateAngle = -this.mRotateDownMaxRotate * 0.5
        this.initMatrix4()
    }

    // ROTATEUP动画
    var RotateUp_PAGE_DEFAULT_MAX_ROTATE: Float32 = 15.0
    var RotateUp_PAGE_DEFAULT_CENTER: Float32 = 0.5
    var mRotateUpMaxRotate: Float32 = RotateUp_PAGE_DEFAULT_MAX_ROTATE
    var initRotateUpFirst: Bool = false

    func rotateUpInit() {
        if (!this.initRotateUpFirst || !this.includeSepAnimateEffects(AnimatedEnum.RotateUpPage)) {
            return;
        }
        this.initRotateUpFirst = false
        // MZ效果 刚展示特殊处理
        let transformInfo: TransformInfo = this.transforms[this.index];
        if (this.bannerPreMargin.left > 0.0 && this.index == this.data.size - 1 && this.includeSepAnimateEffects(
            AnimatedEnum.RotateUpPage) && (this.data.size - 1 != 0)) {
            // 存在画廊效果 左边图像初始化的时候需要

            if (this.index == transformInfo.touchIndex) {
                return;
            }
            var itemWidth = this.stackWidth
            var itemHeight = this.stackHeight
            if (this.verticalMode) {
                itemWidth = this.stackHeight
                itemHeight = this.stackWidth
            }
            this.opacityValue = 1.0
            this.translateX = 0.0
            this.translateY = 0.0

            this.scaleX = 1.0
            this.scaleY = 1.0

            this.rotateX = 0.0
            this.rotateY = 0.0
            this.rotateZ = 1.0
            //FIXME vp2px
            this.rotateCenterX = vp2px(itemWidth - itemWidth / 2.0)
            this.rotateCenterY = vp2px(0.0 - itemHeight / 2.0)
            this.rotateAngle = this.mRotateUpMaxRotate
            this.initMatrix4()
        }

        if (this.bannerPreMargin.right > 0.0 && this.index == 0 && this.includeSepAnimateEffects(
            AnimatedEnum.RotateUpPage) && (this.data.size >= 2)) {
            if (this.index == transformInfo.touchIndex) {
                return;
            }
            var itemWidth = this.stackWidth
            var itemHeight = this.stackHeight
            if (this.verticalMode) {
                itemWidth = this.stackHeight
                itemHeight = this.stackWidth
            }

            this.opacityValue = 1.0
            this.translateX = 0.0
            this.translateY = 0.0

            this.scaleX = 1.0
            this.scaleY = 1.0

            this.rotateX = 0.0
            this.rotateY = 0.0
            this.rotateZ = 1.0
            //FIXME vp2px
            this.rotateCenterX = vp2px(0.0 - itemWidth / 2.0)
            this.rotateCenterY = vp2px(0.0 - itemHeight / 2.0)
            this.rotateAngle = -this.mRotateUpMaxRotate
            this.initMatrix4()
        }

        if (this.bannerPreMargin.right > 0.0 && this.index == transformInfo.touchIndex + 1 &&
            this.includeSepAnimateEffects(AnimatedEnum.RotateUpPage) && (this.data.size >= 2)) {
            if (this.index == transformInfo.touchIndex) {
                return;
            }
            var itemWidth = this.stackWidth
            var itemHeight = this.stackHeight
            if (this.verticalMode) {
                itemWidth = this.stackHeight
                itemHeight = this.stackWidth
            }

            this.opacityValue = 1.0
            this.translateX = 0.0
            this.translateY = 0.0

            this.scaleX = 1.0
            this.scaleY = 1.0

            this.rotateX = 0.0
            this.rotateY = 0.0
            this.rotateZ = 1.0
            //FIXME vp2px
            this.rotateCenterX = vp2px(0.0 - itemWidth / 2.0)
            this.rotateCenterY = vp2px(0.0 - itemHeight / 2.0)
            this.rotateAngle = -this.mRotateUpMaxRotate
            this.initMatrix4()
        }

        if (this.bannerPreMargin.left > 0.0 && this.index == transformInfo.touchIndex - 1 &&
            this.includeSepAnimateEffects(AnimatedEnum.RotateUpPage) && (this.data.size - 1 != 0)) {
            // 存在画廊效果 左边图像初始化的时候需要

            if (this.index == transformInfo.touchIndex) {
                return;
            }
            var itemWidth = this.stackWidth
            var itemHeight = this.stackHeight
            if (this.verticalMode) {
                itemWidth = this.stackHeight
                itemHeight = this.stackWidth
            }
            this.opacityValue = 1.0
            this.translateX = 0.0
            this.translateY = 0.0

            this.scaleX = 1.0
            this.scaleY = 1.0

            this.rotateX = 0.0
            this.rotateY = 0.0
            this.rotateZ = 1.0
            //FIXME vp2px
            this.rotateCenterX = vp2px(itemWidth - itemWidth / 2.0)
            this.rotateCenterY = vp2px(0.0 - itemHeight / 2.0)
            this.rotateAngle = this.mRotateUpMaxRotate
            this.initMatrix4()
        }
    }

    func rotateUpPageTransform() {
        let transformInfo: TransformInfo = this.transforms[this.index]
        if (transformInfo.transformType == TransformType.GESTURE) {
            // 手势处理逻辑
            if (this.index == transformInfo.touchPreIndex) {
                // 当前页面属于被触摸前一个页面
                let onePageWidth = this.transforms[this.index].pageWidth
                let onePageHeight = this.transforms[this.index].pageHeight
                let currentOffset = this.transforms[this.index].currentOffset
                let position = this.calculatePosition(currentOffset, onePageWidth) - 1.0 // 位置纠正
                this.rotateUpPageCalculate(onePageWidth, onePageHeight, currentOffset, position)
            } else if (this.index == transformInfo.touchIndex) {
                // 当前页面属于被触摸页面
                let onePageWidth = this.transforms[this.index].pageWidth
                let onePageHeight = this.transforms[this.index].pageHeight
                let currentOffset = this.transforms[this.index].currentOffset
                let position = this.calculatePosition(currentOffset, onePageWidth)
                this.rotateUpPageCalculate(onePageWidth, onePageHeight, currentOffset, position)
            } else if (this.index == transformInfo.touchNextIndex) {
                // 当前页面属于被触摸后一个页面
                let onePageWidth = this.transforms[this.index].pageWidth
                let onePageHeight = this.transforms[this.index].pageHeight
                let currentOffset = this.transforms[this.index].currentOffset
                let position = this.calculatePosition(currentOffset, onePageWidth) + 1.0 // 位置纠正
                this.rotateUpPageCalculate(onePageWidth, onePageHeight, currentOffset, position)
            }
            this.initMatrix4()
        }
    }

    func rotateUpPageCalculate(onePageWidth: Float32, onePageHeight: Float32, currentOffset: Int64, position: Float32) {
        if (position <= 0.0 && position >= -1.0) { // [-1,0]

            this.rotateCenterX = (this.sortOutBannerMargin(onePageWidth) * (this.RotateUp_PAGE_DEFAULT_CENTER +
                this.RotateUp_PAGE_DEFAULT_CENTER * (-position)))
            this.rotateCenterY = 0.0
            this.rotateAngle = -this.mRotateUpMaxRotate * position
        } else if (position > 0.0 && position <= 1.0) { //(0,1]

            this.rotateCenterX = (this.sortOutBannerMargin(onePageWidth) * (this.RotateUp_PAGE_DEFAULT_CENTER * (1.0 -
                position)))
            this.rotateCenterY = 0.0
            this.rotateAngle = -this.mRotateUpMaxRotate * position
        } else { // [-Infinity, -1) && (1,+Infinity]
            if (position < -1.0) { // [-Infinity, -1)
                this.rotateAngle = this.mRotateUpMaxRotate
                this.rotateCenterX = onePageWidth
                this.rotateCenterY = 0.0
            } else if (position > 1.0) { //(1,+Infinity]
                this.rotateAngle = -this.mRotateUpMaxRotate
                this.rotateCenterX = 0.0
                this.rotateCenterY = 0.0
            }
        }
        // 矩阵和View之间的映射关系
        //FIXME  use vp2px?
        this.rotateCenterX = vp2px(this.rotateCenterX - this.sortOutBannerMargin(onePageWidth) / 2.0)
        this.rotateCenterY = vp2px(this.rotateCenterY - onePageHeight / 2.0)
    }

    func rotateUpPageAnimated() {
        let transformInfo: TransformInfo = this.transforms[this.index];
        if (transformInfo.transformType == TransformType.ANIMATE) {
               if (this.isAutoPlay()) {
                    // 自动轮播动画
                    if (this.index == transformInfo.startIndex) {
                        this.rotateUpPageNormalStatus()
                        animateTo(
                            AnimateParam(
                                duration: this.transforms[this.index].bannerDuration /*/ 2*/ ,
                                curve: this.transforms[this.index].bannerCurve,
                                onFinish: {
                                    =>
                                    this.rotateUpPageMinHalfStatus()
                                    animateTo(
                                        AnimateParam(duration: this.transforms[this.index].bannerDuration /*/ 2*/ ,
                                            curve: this.transforms[this.index].bannerCurve),
                                        {
                                            => this.rotateUpPageMinStatus()
                                        })
                                }
                            ),
                            {
                                => this.rotateUpPageMinHalfStatus()
                            }
                        )
                    } else if (this.index == transformInfo.targetIndex) {
                        this.rotateUpPageMaxStatus()
                        animateTo(
                            AnimateParam(
                                duration: this.transforms[this.index].bannerDuration /*/ 2*/ ,
                                curve: this.transforms[this.index].bannerCurve,
                                onFinish: {
                                    =>
                                    this.rotateUpPageMaxHalfStatus()
                                    animateTo(
                                        AnimateParam(duration: this.transforms[this.index].bannerDuration /*/ 2*/ ,
                                            curve: this.transforms[this.index].bannerCurve),
                                        {
                                            => this.rotateUpPageNormalStatus()
                                        })
                                }
                            ),
                            {
                                => this.rotateUpPageMaxHalfStatus()
                            }
                        )
                    } else if (this.index == transformInfo.targetNextIndex) {
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.rotateUpPageMaxStatus()
                            })
                    }
                } else {
                    // 手指松开后续动画
                    if (this.index == transformInfo.targetIndex) {
                        // 目标页面
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.rotateUpPageNormalStatus()
                            })
                    } else if (this.index == transformInfo.targetPreIndex) {
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.rotateUpPageMinStatus()
                            })
                    } else if (this.index == transformInfo.targetNextIndex) {
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.rotateUpPageMaxStatus()
                            })
                    }
                }
        }
    }

    func rotateUpPageMaxStatus() {
        this.opacityValue = 1.0
        this.translateX = 0.0
        this.translateY = 0.0

        this.scaleX = 1.0
        this.scaleY = 1.0

        this.rotateX = 0.0
        this.rotateY = 0.0
        this.rotateZ = 1.0
        //FIXME vp2px
        this.rotateCenterX = vp2px(0.0 - this.getItemWidth() / 2.0)
        this.rotateCenterY = vp2px(0.0 - this.getItemHeight() / 2.0)
        this.rotateAngle = -this.mRotateUpMaxRotate

        this.initMatrix4()
    }

    func rotateUpPageMaxHalfStatus() {
        this.opacityValue = 1.0
        this.translateX = 0.0
        this.translateY = 0.0

        this.scaleX = 1.0
        this.scaleY = 1.0

        this.rotateX = 0.0
        this.rotateY = 0.0
        this.rotateZ = 1.0
        //FIXME vp2px
        this.rotateCenterX = vp2px(this.getItemWidth() * 0.25 - this.getItemWidth() / 2.0)
        this.rotateCenterY = vp2px(0.0 - this.getItemHeight() / 2.0)
        this.rotateAngle = -this.mRotateUpMaxRotate * 0.5
        this.initMatrix4()
    }

    func rotateUpPageNormalStatus() {
        this.opacityValue = 1.0
        this.translateX = 0.0
        this.translateY = 0.0

        this.scaleX = 1.0
        this.scaleY = 1.0

        this.rotateX = 0.0
        this.rotateY = 0.0
        this.rotateZ = 1.0
        //FIXME vp2px
        this.rotateCenterX = vp2px(this.getItemWidth() * this.RotateUp_PAGE_DEFAULT_CENTER - this.getItemWidth() / 2.0)
        this.rotateCenterY = vp2px(this.getItemHeight() - this.getItemHeight() / 2.0)
        this.rotateAngle = 0.0
        this.initMatrix4()
    }

    func rotateUpPageMinStatus() {
        this.opacityValue = 1.0
        this.translateX = 0.0
        this.translateY = 0.0

        this.scaleX = 1.0
        this.scaleY = 1.0

        this.rotateX = 0.0
        this.rotateY = 0.0
        this.rotateZ = 1.0
        //FIXME vp2px
        this.rotateCenterX = vp2px(this.getItemWidth() - this.getItemWidth() / 2.0)
        this.rotateCenterY = vp2px(0.0 - this.getItemHeight() / 2.0)
        this.rotateAngle = this.mRotateUpMaxRotate
        this.initMatrix4()
    }

    func rotateUpPageMinHalfStatus() {
        this.opacityValue = 1.0
        this.translateX = 0.0
        this.translateY = 0.0

        this.scaleX = 1.0
        this.scaleY = 1.0

        this.rotateX = 0.0
        this.rotateY = 0.0
        this.rotateZ = 1.0
        //FIXME vp2px
        this.rotateCenterX = vp2px(this.getItemWidth() * 0.75 - this.getItemWidth() / 2.0)
        this.rotateCenterY = vp2px(0.0 - this.getItemHeight() / 2.0)
        this.rotateAngle = this.mRotateUpMaxRotate * 0.5
        this.initMatrix4()
    }

    // ROTATEY动画
    var RotateY_PAGE_DEFAULT_MAX_ROTATE: Float32 = 35.0
    var RotateY_PAGE_DEFAULT_CENTER: Float32 = 0.5
    var mRotateYMaxRotate: Float32 = RotateY_PAGE_DEFAULT_MAX_ROTATE
    var initRotateYFirst: Bool = false

    func rotateYInit() {
        if (!this.initRotateYFirst || !this.includeSepAnimateEffects(AnimatedEnum.RotateY)) {
            return;
        }
        this.initRotateYFirst = false
        // MZ效果 刚展示特殊处理
        if (this.bannerPreMargin.left > 0.0 && this.index == this.data.size - 1 && this.includeSepAnimateEffects(
            AnimatedEnum.RotateY) && (this.data.size - 1 != 0)) {
            // 存在画廊效果 左边图像初始化的时候需要
            let transformInfo: TransformInfo = this.transforms[this.index];
            if (this.index == transformInfo.touchIndex) {
                return;
            }
            var itemWidth = this.stackWidth
            var itemHeight = this.stackHeight
            if (this.verticalMode) {
                itemWidth = this.stackHeight
                itemHeight = this.stackWidth
            }

            this.rotateX2 = 0.0
            this.rotateY2 = 1.0
            this.rotateZ2 = 0.0
            this.rotateCenterX2 = Float64(itemWidth)
            this.rotateCenterY2 = Float64(itemHeight / 2.0)
            this.rotateAngle2 = -this.mRotateYMaxRotate
        }

        if (this.bannerPreMargin.right > 0.0 && this.index == 1 && this.includeSepAnimateEffects(AnimatedEnum.RotateY) &&
            (this.data.size >= 2)) {
            let transformInfo: TransformInfo = this.transforms[this.index];
            if (this.index == transformInfo.touchIndex) {
                return;
            }
            var itemWidth = this.stackWidth
            var itemHeight = this.stackHeight
            if (this.verticalMode) {
                itemWidth = this.stackHeight
                itemHeight = this.stackWidth
            }

            this.rotateX2 = 0.0
            this.rotateY2 = 1.0
            this.rotateZ2 = 0.0
            this.rotateCenterX2 = 0.0
            this.rotateCenterY2 = Float64(itemHeight / 2.0)
            this.rotateAngle2 = this.mRotateYMaxRotate
        }
    }

    func rotateYPageTransform() {
        let transformInfo: TransformInfo = this.transforms[this.index]
        if (transformInfo.transformType == TransformType.GESTURE) {
            // 手势处理逻辑
            if (this.index == transformInfo.touchPreIndex) {
                // 当前页面属于被触摸前一个页面
                let onePageWidth = this.transforms[this.index].pageWidth
                let onePageHeight = this.transforms[this.index].pageHeight
                let currentOffset = this.transforms[this.index].currentOffset
                let position = this.calculatePosition(currentOffset, onePageWidth) - 1.0 // 位置纠正
                this.rotateYPageCalculate(onePageWidth, onePageHeight, currentOffset, position)
            } else if (this.index == transformInfo.touchIndex) {
                // 当前页面属于被触摸页面
                let onePageWidth = this.transforms[this.index].pageWidth
                let onePageHeight = this.transforms[this.index].pageHeight
                let currentOffset = this.transforms[this.index].currentOffset
                let position = this.calculatePosition(currentOffset, onePageWidth)
                this.rotateYPageCalculate(onePageWidth, onePageHeight, currentOffset, position)
            } else if (this.index == transformInfo.touchNextIndex) {
                // 当前页面属于被触摸后一个页面
                let onePageWidth = this.transforms[this.index].pageWidth
                let onePageHeight = this.transforms[this.index].pageHeight
                let currentOffset = this.transforms[this.index].currentOffset
                let position = this.calculatePosition(currentOffset, onePageWidth) + 1.0 // 位置纠正
                this.rotateYPageCalculate(onePageWidth, onePageHeight, currentOffset, position)
            }
            this.initMatrix4()
        }
    }

    func rotateYPageCalculate(onePageWidth: Float32, onePageHeight: Float32, currentOffset: Int64, position: Float32) {
        if (position <= 0.0 && position >= -1.0) { // [-1,0]
            this.rotateCenterX2 = Float64(this.sortOutBannerMargin(onePageWidth))
            this.rotateCenterY2 = Float64(onePageHeight / 2.0)
            this.rotateAngle2 = this.mRotateYMaxRotate * position
        } else if (position > 0.0 && position <= 1.0) { //(0,1]

            this.rotateCenterX2 = 0
            this.rotateCenterY2 = Float64(onePageHeight / 2.0)
            this.rotateAngle2 = this.mRotateYMaxRotate * position
        } else { // [-Infinity, -1) && (1,+Infinity]
            if (position < -1.0) { // [-Infinity, -1)
                this.rotateAngle2 = -this.mRotateYMaxRotate
                this.rotateCenterX2 = Float64(this.sortOutBannerMargin(onePageWidth))
                this.rotateCenterY2 = Float64(onePageHeight / 2.0)
            } else if (position > 1.0) { //(1,+Infinity]
                this.rotateAngle2 = this.mRotateYMaxRotate
                this.rotateCenterX2 = 0
                this.rotateCenterY2 = Float64(onePageHeight / 2.0)
            }
        }

        this.rotateX2 = 0.0
        this.rotateY2 = 1.0
        this.rotateZ2 = 0.0
    }

    func rotateYPageAnimated() {
        let transformInfo: TransformInfo = this.transforms[this.index];
        if (transformInfo.transformType == TransformType.ANIMATE) {
                 if (this.isAutoPlay()) {
                    // 自动轮播动画
                    if (this.index == transformInfo.startIndex) {
                        this.rotateYPageNormalStatusLeft()
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.rotateYPageMinStatus()
                            })
                    } else if (this.index == transformInfo.targetIndex) {
                        this.rotateYPageMaxStatus()
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.rotateYPageNormalStatusLeft()
                            })
                    } else if (this.index == transformInfo.targetNextIndex) {
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.rotateYPageMaxStatus()
                            })
                    }
                } else {
                    // 手指松开后续动画
                    if (this.index == transformInfo.targetIndex) {
                        // 目标页面
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve),
                            {
                                => if (this.transforms[this.index].targetOffset > 0) {
                                    this.rotateYPageNormalStatusLeft();
                                } else {
                                    this.rotateYPageNormalStatusRight();
                                }
                            })
                    } else if (this.index == transformInfo.targetPreIndex) {
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.rotateYPageMinStatus()
                            })
                    } else if (this.index == transformInfo.targetNextIndex) {
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.rotateYPageMaxStatus()
                            })
                    }
                }
        }
    }

    func rotateYPageMaxStatus() {
        this.rotateX2 = 0.0
        this.rotateY2 = 1.0
        this.rotateZ2 = 0.0
        this.rotateCenterX2 = .0
        this.rotateCenterY2 = Float64(this.getItemHeight() / 2.0)
        this.rotateAngle2 = this.mRotateYMaxRotate
    }

    func rotateYPageNormalStatusRight() {
        this.rotateX2 = 0.0
        this.rotateY2 = 1.0
        this.rotateZ2 = 0.0
        this.rotateCenterX2 = Float64(this.getItemWidth())
        this.rotateCenterY2 = Float64(this.getItemHeight() / 2.0)
        this.rotateAngle2 = 0.0
    }

    func rotateYPageNormalStatusLeft() {
        this.rotateX2 = 0.0
        this.rotateY2 = 1.0
        this.rotateZ2 = 0.0
        this.rotateCenterX2 = 0.0
        this.rotateCenterY2 = Float64(this.getItemHeight() / 2.0)
        this.rotateAngle2 = 0.0
    }

    func rotateYPageMinStatus() {
        this.rotateX2 = 0.0
        this.rotateY2 = 1.0
        this.rotateZ2 = 0.0
        this.rotateCenterX2 = Float64(this.getItemWidth())
        this.rotateCenterY2 = Float64(this.getItemHeight() / 2.0)
        this.rotateAngle2 = -this.mRotateYMaxRotate
    }

    // ScaleIn动画
    var ScaleIn_PAGE_DEFAULT_MIN_SCALE: Float32 = 0.85
    var ScaleIn_PAGE_DEFAULT_CENTER: Float32 = 0.5
    var mScaleInPageMinScale: Float32 = ScaleIn_PAGE_DEFAULT_MIN_SCALE
    var initScaleInFirst: Bool = false

    func scaleInInit() {
        if (!this.initScaleInFirst || !this.includeSepAnimateEffects(AnimatedEnum.ScaleIn)) {
            return;
        }
        this.initScaleInFirst = false
        // MZ效果 刚展示特殊处理
        let transformInfo: TransformInfo = this.transforms[this.index];
        if (this.bannerPreMargin.left > 0.0 && this.index == this.data.size - 1 && this.includeSepAnimateEffects(
            AnimatedEnum.ScaleIn) && (this.data.size - 1 != 0)) {
            // 存在画廊效果 左边图像初始化的时候需要
            if (this.index == transformInfo.touchIndex) {
                return;
            }
            var itemWidth = this.stackWidth
            var itemHeight = this.stackHeight
            if (this.verticalMode) {
                itemWidth = this.stackHeight
                itemHeight = this.stackWidth
            }
            this.scaleX = this.mScaleInPageMinScale
            this.scaleY = this.mScaleInPageMinScale
            //FIXME vp2px
            this.scaleCenterX = itemWidth - itemWidth / 2.0
            this.scaleCenterY = itemHeight / 2.0 - itemHeight / 2.0
            this.initMatrix4()
        }

        if (this.bannerPreMargin.right > 0.0 && this.index == 0 && this.includeSepAnimateEffects(AnimatedEnum.ScaleIn) &&
            (this.data.size >= 2)) {
            if (this.index == transformInfo.touchIndex) {
                return;
            }
            var itemWidth = this.stackWidth
            var itemHeight = this.stackHeight
            if (this.verticalMode) {
                itemWidth = this.stackHeight
                itemHeight = this.stackWidth
            }

            this.scaleX = this.mScaleInPageMinScale
            this.scaleY = this.mScaleInPageMinScale
            //FIXME vp2px
            this.scaleCenterX = 0.0 - itemWidth / 2.0
            this.scaleCenterY = itemHeight / 2.0 - itemHeight / 2.0
            this.initMatrix4()
        }
        if (this.bannerPreMargin.right > 0.0 && this.index == transformInfo.touchIndex + 1 &&
            this.includeSepAnimateEffects(AnimatedEnum.ScaleIn) && (this.data.size >= 2)) {
            if (this.index == transformInfo.touchIndex) {
                return;
            }
            var itemWidth = this.stackWidth
            var itemHeight = this.stackHeight
            if (this.verticalMode) {
                itemWidth = this.stackHeight
                itemHeight = this.stackWidth
            }

            this.scaleX = this.mScaleInPageMinScale
            this.scaleY = this.mScaleInPageMinScale
            //FIXME vp2px
            this.scaleCenterX = 0.0 - itemWidth / 2.0
            this.scaleCenterY = itemHeight / 2.0 - itemHeight / 2.0
            this.initMatrix4()
        }

        if (this.bannerPreMargin.left > 0.0 && this.index == transformInfo.touchIndex - 1 &&
            this.includeSepAnimateEffects(AnimatedEnum.ScaleIn) && (this.data.size - 1 != 0)) {
            // 存在画廊效果 左边图像初始化的时候需要
            if (this.index == transformInfo.touchIndex) {
                return;
            }
            var itemWidth = this.stackWidth
            var itemHeight = this.stackHeight
            if (this.verticalMode) {
                itemWidth = this.stackHeight
                itemHeight = this.stackWidth
            }
            this.scaleX = this.mScaleInPageMinScale
            this.scaleY = this.mScaleInPageMinScale
            //FIXME vp2px
            this.scaleCenterX = itemWidth - itemWidth / 2.0
            this.scaleCenterY = itemHeight / 2.0 - itemHeight / 2.0
            this.initMatrix4()
        }
    }

    func scaleInPageTransform() {
        let transformInfo: TransformInfo = this.transforms[this.index]
        if (transformInfo.transformType == TransformType.GESTURE) {
            // 手势处理逻辑
            if (this.index == transformInfo.touchPreIndex) {
                // 当前页面属于被触摸前一个页面
                let onePageWidth = this.transforms[this.index].pageWidth
                let onePageHeight = this.transforms[this.index].pageHeight
                let currentOffset = this.transforms[this.index].currentOffset
                let position = this.calculatePosition(currentOffset, onePageWidth) - 1.0 // 位置纠正
                this.scaleInPageCalculate(onePageWidth, onePageHeight, currentOffset, position)
            } else if (this.index == transformInfo.touchIndex) {
                // 当前页面属于被触摸页面
                let onePageWidth = this.transforms[this.index].pageWidth
                let onePageHeight = this.transforms[this.index].pageHeight
                let currentOffset = this.transforms[this.index].currentOffset
                let position = this.calculatePosition(currentOffset, onePageWidth)
                this.scaleInPageCalculate(onePageWidth, onePageHeight, currentOffset, position)
            } else if (this.index == transformInfo.touchNextIndex) {
                // 当前页面属于被触摸后一个页面
                let onePageWidth = this.transforms[this.index].pageWidth
                let onePageHeight = this.transforms[this.index].pageHeight
                let currentOffset = this.transforms[this.index].currentOffset
                let position = this.calculatePosition(currentOffset, onePageWidth) + 1.0 // 位置纠正
                this.scaleInPageCalculate(onePageWidth, onePageHeight, currentOffset, position)
            }
            this.initMatrix4()
        }
    }

    func scaleInPageCalculate(onePageWidth: Float32, onePageHeight: Float32, currentOffset: Int64, position: Float32) {
        if (position <= 0.0 && position >= -1.0) { // [-1,0]
            let scaleFactor = (1.0 + position) * (1.0 - this.mScaleInPageMinScale) + this.mScaleInPageMinScale

            Hilog.error(0x0000, "config","Animated zz  ---1 ${this.mScaleInPageMinScale}")
            Hilog.error(0x0000, "config","Animated zz2  ---1 ${scaleFactor}")
            this.scaleX = scaleFactor
            this.scaleY = scaleFactor

            this.scaleCenterX = this.sortOutBannerMargin(onePageWidth) * (this.mScaleInPageMinScale + (this
                .mScaleInPageMinScale * -position))
            this.scaleCenterY = onePageHeight / 2.0
        } else if (position > 0.0 && position <= 1.0) { //(0,1]

            let scaleFactor = (1.0 - position) * (1.0 - this.mScaleInPageMinScale) + this.mScaleInPageMinScale
            this.scaleX = scaleFactor
            this.scaleY = scaleFactor

            this.scaleCenterX = this.sortOutBannerMargin(onePageWidth) * (this.mScaleInPageMinScale * (1.0 - position))
            this.scaleCenterY = onePageHeight / 2.0
        } else { // [-Infinity, -1) && (1,+Infinity]
            if (position < -1.0) { // [-Infinity, -1)
                this.scaleX = this.mScaleInPageMinScale
                this.scaleY = this.mScaleInPageMinScale
                this.scaleCenterX = this.sortOutBannerMargin(onePageWidth)
                this.scaleCenterY = onePageHeight / 2.0
            } else if (position > 1.0) { //(1,+Infinity]
                this.scaleX = this.mScaleInPageMinScale
                this.scaleY = this.mScaleInPageMinScale
                this.scaleCenterX = 0.0
                this.scaleCenterY = onePageHeight / 2.0
            }
        }
        // 矩阵和View之间的映射关系
        this.scaleCenterX = this.scaleCenterX - this.sortOutBannerMargin(onePageWidth) / 2.0
        this.scaleCenterY = this.scaleCenterY - onePageHeight / 2.0
    }

    func scaleInPageAnimated() {
        let transformInfo: TransformInfo = this.transforms[this.index];
        if (transformInfo.transformType == TransformType.ANIMATE) {
                 if (this.isAutoPlay()) {
                    // 自动轮播动画
                    if (this.index == transformInfo.startIndex) {
                        this.scaleInPageNormalStatus()
                        animateTo(
                            AnimateParam(
                                duration: this.transforms[this.index].bannerDuration /*/ 2*/ ,
                                curve: this.transforms[this.index].bannerCurve,
                                onFinish: {
                                    =>
                                    Hilog.info(0x00, "scaleInPageAnimated",
                                        "dodo Trans Banner TargetIndex=${this.index}  animateTo is onFinish this.opcityValue=${this.opacityValue}")
                                    this.scaleInPageMinHalfStatus()
                                    animateTo(
                                        AnimateParam(duration: this.transforms[this.index].bannerDuration /*/ 2*/ ,
                                            curve: this.transforms[this.index].bannerCurve,
                                            onFinish: {
                                                => Hilog.info(0x00, "scaleInPageAnimated",
                                                    "dodo Trans Banner TargetIndex=${this.index}  animateTo is onFinish this.opcityValue=${this.opacityValue}")
                                            }), {
                                            =>
                                            // UI 变化
                                            this.scaleInPageMinStatus()
                                        })
                                }
                            ),
                            {
                                => // UI 变化
                                this.scaleInPageMinHalfStatus()
                            }
                        )
                    } else if (this.index == transformInfo.targetIndex) {
                        this.scaleInPageMaxStatus()
                        animateTo(
                            AnimateParam(
                                duration: this.transforms[this.index].bannerDuration /*/ 2*/ ,
                                curve: this.transforms[this.index].bannerCurve,
                                onFinish: {
                                    =>
                                    Hilog.info(0x00, "scaleInPageAnimated",
                                        "dodo Trans Banner TargetIndex= ${this.index} animateTo is onFinish this.opcityValue= ${this.opacityValue}")
                                    this.scaleInPageMaxHalfStatus()
                                    animateTo(
                                        AnimateParam(duration: this.transforms[this.index].bannerDuration /*/ 2*/ ,
                                            curve: this.transforms[this.index].bannerCurve),
                                        {
                                            => this.scaleInPageNormalStatus()
                                        })
                                }
                            ),
                            {
                                => this.scaleInPageMaxHalfStatus()
                            }
                        )
                    } else if (this.index == transformInfo.targetNextIndex) {
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.scaleInPageMaxStatus()
                            })
                    }
                } else {
                    // 手指松开后续动画
                    if (this.index == transformInfo.targetIndex) {
                        // 目标页面
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.scaleInPageNormalStatus()
                            })
                    } else if (this.index == transformInfo.targetPreIndex) {
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.scaleInPageMinStatus()
                            })
                    } else if (this.index == transformInfo.targetNextIndex) {
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.scaleInPageMaxStatus()
                            })
                    }
                }
        }
    }

    func scaleInPageMaxStatus() {
        this.scaleX = this.mScaleInPageMinScale
        this.scaleY = this.mScaleInPageMinScale
        //FIXME vp2px
        this.scaleCenterX = 0.0 - this.getItemWidth() / 2.0
        this.scaleCenterY = this.getItemHeight() / 2.0 - this.getItemHeight() / 2.0
        this.initMatrix4()
    }

    func scaleInPageMaxHalfStatus() {
        this.scaleX = this.mScaleInPageMinScale + (1.0 - this.mScaleInPageMinScale) * 0.5
        this.scaleY = this.mScaleInPageMinScale + (1.0 - this.mScaleInPageMinScale) * 0.5
        //FIXME vp2px
        this.scaleCenterX = this.getItemWidth() * 0.25 - this.getItemWidth() / 2.0
        this.scaleCenterY = this.getItemHeight() / 2.0 - this.getItemHeight() / 2.0

        this.initMatrix4()
    }

    func scaleInPageNormalStatus() {
        this.scaleX = 1.0
        this.scaleY = 1.0
        //FIXME vp2px
        this.scaleCenterX = this.getItemWidth() * this.ScaleIn_PAGE_DEFAULT_CENTER - this.getItemWidth() / 2.0
        this.scaleCenterY = this.getItemHeight() / 2.0 - this.getItemHeight() / 2.0

        this.initMatrix4()
    }

    func scaleInPageMinStatus() {
        this.scaleX = this.mScaleInPageMinScale
        this.scaleY = this.mScaleInPageMinScale
        //FIXME vp2px
        this.scaleCenterX = this.getItemWidth() - this.getItemWidth() / 2.0
        this.scaleCenterY = this.getItemHeight() / 2.0 - this.getItemHeight() / 2.0
        this.initMatrix4()
    }

    func scaleInPageMinHalfStatus() {
        this.scaleX = this.mScaleInPageMinScale + (1.0 - this.mScaleInPageMinScale) * 0.5
        this.scaleY = this.mScaleInPageMinScale + (1.0 - this.mScaleInPageMinScale) * 0.5
        //FIXME vp2px
        this.scaleCenterX = this.getItemWidth() * 0.75 - this.getItemWidth() / 2.0
        this.scaleCenterY = this.getItemHeight() / 2.0 - this.getItemHeight() / 2.0

        this.initMatrix4()
    }

    // ZoomOut动画
    var ZoomOut_PAGE_DEFAULT_MIN_SCALE: Float32 = 0.85
    var ZoomOut_PAGE_DEFAULT_MIN_Alpha: Float32 = 0.5
    var ZoomOut_PAGE_DEFAULT_CENTER: Float32 = 0.5
    var mZoomOutMinScale: Float32 = ZoomOut_PAGE_DEFAULT_MIN_SCALE
    var mZoomOutMinAlpha: Float32 = ZoomOut_PAGE_DEFAULT_MIN_Alpha
    var initZoomOutFirst: Bool = false

    func zoomOutInit() {
        if (!this.initZoomOutFirst || !this.includeSepAnimateEffects(AnimatedEnum.ZoomOutPage)) {
            return;
        }
        this.initZoomOutFirst = false
        // MZ效果 刚展示特殊处理
        if (this.bannerPreMargin.left > 0.0 && this.index == this.data.size - 1
            && this.includeSepAnimateEffects(AnimatedEnum.ZoomOutPage) && (this.data.size - 1 != 0)) {
            // 存在画廊效果 左边图像初始化的时候需要
            let transformInfo: TransformInfo = this.transforms[this.index];
            if (this.index == transformInfo.touchIndex) {
                return;
            }
            var itemWidth = this.stackWidth
            var itemHeight = this.stackHeight
            if (this.verticalMode) {
                itemWidth = this.stackHeight
                itemHeight = this.stackWidth
            }

            let scaleFactor = this.mZoomOutMinScale
            let vertMargin = itemHeight * (1.0 - scaleFactor) / 2.0

            let horzMargin = itemWidth * (1.0 - scaleFactor) / 2.0
            this.translateX = horzMargin - vertMargin / 2.0
            this.scaleX = scaleFactor
            this.scaleY = scaleFactor
            this.opacityValue = this.mZoomOutMinAlpha +
                (scaleFactor - this.mZoomOutMinScale) / (1.0 - this.mZoomOutMinScale) * (1.0 - this.mZoomOutMinAlpha)

            this.initMatrix4()
        }

        if (this.bannerPreMargin.right > 0.0 && this.index == 1
            && this.includeSepAnimateEffects(AnimatedEnum.ZoomOutPage) && (this.data.size >= 2)) {
            let transformInfo: TransformInfo = this.transforms[this.index];
            if (this.index == transformInfo.touchIndex) {
                return;
            }
            var itemWidth = this.stackWidth
            var itemHeight = this.stackHeight
            if (this.verticalMode) {
                itemWidth = this.stackHeight
                itemHeight = this.stackWidth
            }

            let scaleFactor = this.mZoomOutMinScale
            let vertMargin = itemHeight * (1.0 - scaleFactor) / 2.0

            let horzMargin = itemWidth * (1.0 - scaleFactor) / 2.0
            this.translateX = -horzMargin + vertMargin / 2.0
            this.scaleX = scaleFactor
            this.scaleY = scaleFactor
            this.opacityValue = this.mZoomOutMinAlpha +
                (scaleFactor - this.mZoomOutMinScale) / (1.0 - this.mZoomOutMinScale) * (1.0 - this.mZoomOutMinAlpha)
            this.initMatrix4()
        }
    }

    func zoomOutPageTransform() {
        let transformInfo: TransformInfo = this.transforms[this.index]
        if (transformInfo.transformType == TransformType.GESTURE) {
            // 手势处理逻辑
            if (this.index == transformInfo.touchPreIndex) {
                // 当前页面属于被触摸前一个页面
                let onePageWidth = this.transforms[this.index].pageWidth
                let onePageHeight = this.transforms[this.index].pageHeight
                let currentOffset = this.transforms[this.index].currentOffset
                let position = this.calculatePosition(currentOffset, onePageWidth) - 1.0 // 位置纠正
                this.zoomOutPageCalculate(onePageWidth, onePageHeight, currentOffset, position)
            } else if (this.index == transformInfo.touchIndex) {
                // 当前页面属于被触摸页面
                let onePageWidth = this.transforms[this.index].pageWidth
                let onePageHeight = this.transforms[this.index].pageHeight
                let currentOffset = this.transforms[this.index].currentOffset
                let position = this.calculatePosition(currentOffset, onePageWidth)
                this.zoomOutPageCalculate(onePageWidth, onePageHeight, currentOffset, position)
            } else if (this.index == transformInfo.touchNextIndex) {
                // 当前页面属于被触摸后一个页面
                let onePageWidth = this.transforms[this.index].pageWidth
                let onePageHeight = this.transforms[this.index].pageHeight
                let currentOffset = this.transforms[this.index].currentOffset
                let position = this.calculatePosition(currentOffset, onePageWidth) + 1.0 // 位置纠正
                this.zoomOutPageCalculate(onePageWidth, onePageHeight, currentOffset, position)
            }

            this.initMatrix4()
        }
    }

    func zoomOutPageCalculate(onePageWidth: Float32, onePageHeight: Float32, currentOffset: Int64, position: Float32) {
        if (position <= 0.0 && position >= -1.0) { // [-1,0]
            let scaleFactor = max(this.mZoomOutMinScale, 1.0 - abs(position))
            let vertMargin = onePageHeight * (1.0 - scaleFactor) / 2.0
            let horzMargin = this.sortOutBannerMargin(onePageWidth) * (1.0 - scaleFactor) / 2.0
            this.translateX = horzMargin - vertMargin / 2.0
            this.scaleX = scaleFactor
            this.scaleY = scaleFactor
            this.opacityValue = this.mZoomOutMinAlpha +
                (scaleFactor - this.mZoomOutMinScale) / (1.0 - this.mZoomOutMinScale) * (1.0 - this.mZoomOutMinAlpha)
        } else if (position > 0.0 && position <= 1.0) { //(0,1]
            let scaleFactor = max(this.mZoomOutMinScale, 1.0 - abs(position))
            let vertMargin = onePageHeight * (1.0 - scaleFactor) / 2.0
            let horzMargin = this.sortOutBannerMargin(onePageWidth) * (1.0 - scaleFactor) / 2.0
            this.translateX = -horzMargin + vertMargin / 2.0
            this.scaleX = scaleFactor
            this.scaleY = scaleFactor
            this.opacityValue = this.mZoomOutMinAlpha +
                (scaleFactor - this.mZoomOutMinScale) / (1.0 - this.mZoomOutMinScale) * (1.0 - this.mZoomOutMinAlpha)
        } else { // [-Infinity, -1) && (1,+Infinity]
            if (position < -1.0) { // [-Infinity, -1)
                this.opacityValue = 0.0
            } else if (position > 1.0) { //(1,+Infinity]
                this.opacityValue = 0.0
            }
        }
    }

    func zoomOutPageAnimated() {
        let transformInfo: TransformInfo = this.transforms[this.index];
        if (transformInfo.transformType == TransformType.ANIMATE) {
                 if (this.isAutoPlay()) {
                    // 自动轮播动画
                    if (this.index == transformInfo.startIndex) {
                        this.zoomOutPageNormalStatus()
                        animateTo(
                            AnimateParam(
                                duration: this.transforms[this.index].bannerDuration /*/ 2*/ ,
                                curve: this.transforms[this.index].bannerCurve,
                                onFinish: {
                                    =>
                                    this.zoomOutPageMinHalfStatus()
                                    animateTo(
                                        AnimateParam(duration: this.transforms[this.index].bannerDuration /*/ 2*/ ,
                                            curve: this.transforms[this.index].bannerCurve),
                                        {
                                            => this.zoomOutPageMinStatus()
                                        })
                                }
                            ),
                            {
                                => this.zoomOutPageMinHalfStatus()
                            }
                        )
                    } else if (this.index == transformInfo.targetIndex) {
                        this.zoomOutPageMaxStatus()
                        animateTo(
                            AnimateParam(
                                duration: this.transforms[this.index].bannerDuration /*/ 2*/ ,
                                curve: this.transforms[this.index].bannerCurve,
                                onFinish: {
                                    =>
                                    Hilog.info(0x00, "scaleInPageAnimated",
                                        "dodo Trans Banner TargetIndex=${this.index}  animateTo is onFinish this.opcityValue=${this.opacityValue}")
                                    this.zoomOutPageMaxHalfStatus()
                                    animateTo(
                                        AnimateParam(duration: this.transforms[this.index].bannerDuration /*/ 2*/ ,
                                            curve: this.transforms[this.index].bannerCurve),
                                        {
                                            => this.zoomOutPageNormalStatus()
                                        })
                                }
                            ),
                            {
                                => this.zoomOutPageMaxHalfStatus()
                            }
                        )
                    } else if (this.index == transformInfo.targetNextIndex) {
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.zoomOutPageMaxStatus()
                            })
                    }
                } else {
                    // 手指松开后续动画
                    if (this.index == transformInfo.targetIndex) {
                        // 目标页面
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve,
                                onFinish: {
                                    => Hilog.info(0x00, "scaleInPageAnimated",
                                        "dodo Trans Banner TargetIndex=${this.index}  animateTo is onFinish this.opcityValue=${this.opacityValue}")
                                }), {
                                =>
                                // UI 变化
                                this.zoomOutPageNormalStatus()
                            })
                    } else if (this.index == transformInfo.targetPreIndex) {
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.zoomOutPageMinStatus()
                            })
                    } else if (this.index == transformInfo.targetNextIndex) {
                        animateTo(
                            AnimateParam(duration: this.transforms[this.index].bannerDuration,
                                curve: this.transforms[this.index].bannerCurve), {
                                => this.zoomOutPageMaxStatus()
                            })
                    }
                }
        }
    }

    func zoomOutPageMaxStatus() {
        let scaleFactor = this.mZoomOutMinScale
        let vertMargin = this.getItemHeight() * (1.0 - scaleFactor) / 2.0

        let horzMargin = this.getItemWidth() * (1.0 - scaleFactor) / 2.0
        this.translateX = -horzMargin + vertMargin / 2.0
        this.scaleX = scaleFactor
        this.scaleY = scaleFactor
        this.opacityValue = this.mZoomOutMinAlpha + (scaleFactor - this.mZoomOutMinScale) / (1.0 - this.mZoomOutMinScale) *
            (1.0 - this.mZoomOutMinAlpha)

        this.initMatrix4()
    }

    func zoomOutPageMaxHalfStatus() {
        let scaleFactor = this.mZoomOutMinScale
        let vertMargin = this.getItemHeight() * (1.0 - scaleFactor) / 2.0

        let horzMargin = this.getItemWidth() * (1.0 - scaleFactor) / 2.0
        this.translateX = -horzMargin + vertMargin / 2.0
        this.scaleX = scaleFactor
        this.scaleY = scaleFactor
        this.opacityValue = this.mZoomOutMinAlpha + (scaleFactor - this.mZoomOutMinScale) / (1.0 - this.mZoomOutMinScale) *
            (1.0 - this.mZoomOutMinAlpha)

        this.initMatrix4()

//        this.initMatrix4()
    }

    func zoomOutPageNormalStatus() {
        let vertMargin: Float32 = 0.0
        let horzMargin: Float32 = 0.0
        this.translateX = -horzMargin + vertMargin / 2.0
        this.scaleX = 1.0
        this.scaleY = 1.0
        this.opacityValue = this.mZoomOutMinAlpha + (1.0 - this.mZoomOutMinScale) / (1.0 - this.mZoomOutMinScale) * (1.0 -
            this.mZoomOutMinAlpha)

        this.initMatrix4()
    }

    func zoomOutPageMinStatus() {
        let scaleFactor = this.mZoomOutMinScale
        let vertMargin = this.getItemHeight() * (1.0 - scaleFactor) / 2.0

        let horzMargin = this.getItemWidth() * (1.0 - scaleFactor) / 2.0
        this.translateX = horzMargin - vertMargin / 2.0
        this.scaleX = scaleFactor
        this.scaleY = scaleFactor
        this.opacityValue = this.mZoomOutMinAlpha + (scaleFactor - this.mZoomOutMinScale) / (1.0 - this.mZoomOutMinScale) *
            (1.0 - this.mZoomOutMinAlpha)

        this.initMatrix4()
    }

    func zoomOutPageMinHalfStatus() {
        let scaleFactor = this.mZoomOutMinScale
        let vertMargin = this.getItemHeight() * (1.0 - scaleFactor) / 2.0
        let horzMargin = this.getItemWidth() * (1.0 - scaleFactor) / 2.0
        this.translateX = horzMargin - vertMargin / 2.0
        this.scaleX = scaleFactor
        this.scaleY = scaleFactor
        this.opacityValue = this.mZoomOutMinAlpha + (scaleFactor - this.mZoomOutMinScale) / (1.0 - this.mZoomOutMinScale) *
            (1.0 - this.mZoomOutMinAlpha)

        this.initMatrix4()
    }

    func watchAnimatedConfig() {
        this.animatedConfigInit()
    }

    func calculatePosition(currentOffset: Int64, pageWidth: Float32): Float32 {
        let position = (Float32(currentOffset) - this.bannerPreMargin.left) * 1.0
            / (pageWidth - this.bannerPreMargin.left - this.bannerPreMargin.right)
        return position
    }

    func getItemWidth(): Float32 {
        return this.transforms[this.index].pageWidth - this.bannerPreMargin.left - this.bannerPreMargin.right
    }

    func getItemHeight(): Float32 {
        return this.transforms[this.index].pageHeight
    }

    func sortOutBannerMargin(bannerWidth: Float32): Float32 {
        return bannerWidth - this.bannerPreMargin.left - this.bannerPreMargin.right
    }
}
