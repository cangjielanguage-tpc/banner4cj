/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights resvered.
 */
package cjtpc_banner

import ohos.state_macro_manage.*
import std.math.*
import ohos.hilog.*

@Component
public class TransformerBanner {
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
    var opacityValue: Int64 = 1

    @Link
    var verticalMode: Bool

    @Link
    @Watch[watchAnimatedConfig]
    var animatedConfig: AnimatedConfig

    @State
    var translateX: Int64 = 0
    @State
    var translateY: Int64 = 0
    @State
    var scaleX: Int64 = 1
    @State
    var scaleY: Int64 = 1
    @State
    var scaleCenterX: Int64 = 0
    @State
    var scaleCenterY: Int64 = 0
    @State
    var rotateX: Int64 = 0
    @State
    var rotateY: Int64 = 0
    @State
    var rotateZ: Int64 = 1
    @State
    var rotateCenterX: Float64 = 0.0
    @State
    var rotateCenterY: Float64 = 0.0
    @State
    var rotateAngle: Int64 = 0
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
    var stackWidth: Float64 = 0.0
    @State
    var stackHeight: Float64 = 0.0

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
    }

    func watchTransforms() {
    }

    func watchOpacityValue() {
    }

    func watchAnimatedConfig() {
        this.animatedConfigInit()
    }

    public override func aboutToAppear() {
        this.animatedConfigInit();
        this.initAlphaFirst = true
        this.initDepthFirst = true
        this.initMzFirst = true
        this.initRotateDownFirst = true
        this.initRotateUpFirst = true
        this.initRotateYFirst = true
        this.initScaleInFirst = true
        this.initZoomOutFirst = true
    }

    func initConfig(oldValue: Area, newValue: Area) {
        this.stackWidth = newValue.width
        this.stackHeight = newValue.height

        this.rotateCenterX = this.stackWidth / 2.0
        this.rotateCenterY = this.stackHeight / 2.0
    }


    // ALPHA动画
    var ALPHA_PAGE_DEFAULT_MIN_ALPHA: Float64 = 0.5
    var mAlphaPageAlphaValue: Float64 = this.ALPHA_PAGE_DEFAULT_MIN_ALPHA;
    var initAlphaFirst: Bool = false

    func AlphaPageInit() {
    }

    // Depth动画
    var DEPTH_PAGE_DEFAULT_MIN_SCALE: Float64 = 0.75
    var mDepthPageScaleValue: Float64 = DEPTH_PAGE_DEFAULT_MIN_SCALE
    var initDepthFirst: Bool = false

    func depthPageInit() {
    }

    // MZScaleIn动画 魅族画廊效果
    var MZScaleIn_DEFAULT_MIN_SCALE: Float64 = 0.85
    var mMZScaleInScaleValue: Float64 = MZScaleIn_DEFAULT_MIN_SCALE
    var initMzFirst: Bool = false

    func mzScaleInit() {
    }

    // ROTATEDOWN动画
    var RotateDown_PAGE_DEFAULT_MAX_ROTATE: Float64 = 15.0
    var RotateDown_PAGE_DEFAULT_CENTER: Float64 = 0.5
    var mRotateDownMaxRotate: Float64 = RotateDown_PAGE_DEFAULT_MAX_ROTATE
    var initRotateDownFirst: Bool = false

    func rotateDownInit() {
    }

    // ROTATEUP动画
    var RotateUp_PAGE_DEFAULT_MAX_ROTATE: Float64 = 15.0
    var RotateUp_PAGE_DEFAULT_CENTER: Float64 = 0.5
    var mRotateUpMaxRotate: Float64 = RotateUp_PAGE_DEFAULT_MAX_ROTATE
    var initRotateUpFirst: Bool = false

    func rotateUpInit() {
    }

    // ROTATEY动画
    var RotateY_PAGE_DEFAULT_MAX_ROTATE: Float64 = 35.0
    var RotateY_PAGE_DEFAULT_CENTER: Float64 = 0.5
    var mRotateYMaxRotate: Float64 = RotateY_PAGE_DEFAULT_MAX_ROTATE
    var initRotateYFirst: Bool = false

    func rotateYInit() {
    }

    // ScaleIn动画
    var ScaleIn_PAGE_DEFAULT_MIN_SCALE: Float64 = 0.85;
    var ScaleIn_PAGE_DEFAULT_CENTER: Float64 = 0.5
    var mScaleInPageMinScale: Float64 = ScaleIn_PAGE_DEFAULT_MIN_SCALE
    var initScaleInFirst: Bool = false

    func scaleInInit() {
    }

    // ZoomOut动画
    var ZoomOut_PAGE_DEFAULT_MIN_SCALE: Float64 = 0.85;
    var ZoomOut_PAGE_DEFAULT_MIN_Alpha: Float64 = 0.5;
    var ZoomOut_PAGE_DEFAULT_CENTER: Float64 = 0.5
    var mZoomOutMinScale: Float64 = ZoomOut_PAGE_DEFAULT_MIN_SCALE
    var mZoomOutMinAlpha: Float64 = ZoomOut_PAGE_DEFAULT_MIN_Alpha
    var initZoomOutFirst: Bool = false;

    func zoomOutInit() {
    }

    func build() {
        Stack() {
            this.bannerContent(this.data, this.index)
        }
        .opacity(this.opacityValue)
        .rotate(x: this.rotateX2, y: this.rotateY2, z: this.rotateZ2,
            angle: this.rotateAngle2, centerX: this.rotateCenterX2, centerY: this.rotateCenterY2)
        .visibility(this.visibleStatus)
        .onAreaChange({oldValue, newValue =>
                this.initConfig(oldValue, newValue)
                this.AlphaPageInit();
                this.depthPageInit()
                this.mzScaleInit()
                this.rotateDownInit()
                this.rotateUpInit()
                this.rotateYInit()
                this.scaleInInit()
                this.zoomOutInit()
         })
    }
}
