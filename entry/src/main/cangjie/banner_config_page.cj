/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package ohos_app_cangjie_entry

import kit.UIKit.*
import kit.LocalizationKit.*
import ohos.state_macro_manage.*
import cjbanner.*
import cjbanner.indicator.CircleIndicator
import ohos.router.Router
import ohos.hilog.Hilog
import cjbanner.config.IndicatorConfig
import cjbanner.transformer.AnimatedEnum


@Entry
@Component
class BannerConfigPage {
    private var swiperController: SwiperController = SwiperController()
    @State
    var data: ObservedArrayList<BannerBean> = ObservedArrayList<BannerBean>()

//    @State
//    var bannerOptions:BannerOptions = BannerOptions(controller: this.swiperController)
    @State
    var bannerSize: Int64 = 10
    @State
    var bannerCurrentPosition: Float64 = 0.0
    var controller: TextAreaController = TextAreaController()
    @State
    var autoPlay: Bool = false
    @State
    var indicator: SwiperIndicator = SwiperIndicator(bool: false)
    @State
    var loop: Bool = true
    @State
    var vertical: Bool = false
    @State
    var interval: UInt32 = 3000
    @State
    var duration: UInt32 = 400
    @State
    var bannerMargin: BannerMargin = BannerMargin(left: 0.0, right: 0.0)
    @State
    var animatedEnum: AnimatedEnum = AnimatedEnum.NonePage
    @State
    var animatedSelect: Int64 = 0
    var animatedSupports:Array<AnimatedEnum> =
        [
          AnimatedEnum.NonePage,
          AnimatedEnum.AlphaPage,
          AnimatedEnum.DepthPage,
          AnimatedEnum.MZScaleIn ,
          AnimatedEnum.RotateDownPage ,
          AnimatedEnum.RotateUpPage,
          AnimatedEnum.RotateY ,
          AnimatedEnum.ScaleIn ,
          AnimatedEnum.ZoomOutPage
        ]
    @State
    var animatedTypes:Array<String> = [
            "NonePage",
            "AlphaPage",
            "DepthPage",
            "MZScaleIn" ,
            "RotateDownPage" ,
            "RotateUpPage",
            "RotateY" ,
            "ScaleIn" ,
            "ZoomOutPage"
        ]
    @State
    var curve: Curve = Curve.Linear // 动画曲率
    var curveSelect: Int64 = 0

    var curveSupports:Array<Curve> =
        [Curve.Linear,
            Curve.Ease,
            Curve.EaseIn,
            Curve.EaseOut,
            Curve.EaseInOut,
            Curve.FastOutSlowIn,
            Curve.LinearOutSlowIn,
            Curve.FastOutLinearIn,
            Curve.ExtremeDeceleration,
            Curve.Sharp,
            Curve.Rhythm,
            Curve.Smooth,
            Curve.Friction
        ]
    @State
    var itemIndex: Int32 = 0

    public override func aboutToAppear() {
        this.createNewDataList()
    }

    func createNewDataList() {
        let list = ObservedArrayList<BannerBean>()
        for (i in 0..bannerSize) {
            list.append(BannerBean(IMAGE_RESOURCES[i % 4], "", "数字：${i+1}", 3))
        }
        this.data.set(list)
    }

    var indicatorConfig: IndicatorConfig = IndicatorConfig(indicatorSize:10,currentPosition:0, selectedColor:Color(0x5CB85C), normalColor:Color.WHITE)

    var IMAGE_RESOURCES: Array<AppResource> = [@r(app.media.jpg1), @r(app.media.jpg2), @r(app.media.png3),
        @r(app.media.webp5)]


    func onChangeIndex(index: Int32) {
        this.itemIndex = index + 1
        this.indicatorConfig.setCurrentPosition(index)
    }

    func setBannerOptions():BannerOptions {
        Hilog.error(0,"ss", "ttt ${this.animatedSelect}")
        return BannerOptions(this.swiperController, this.autoPlay, this.interval, false, this.loop, this.duration,
            this.vertical, this.curveSupports[this.curveSelect], this.bannerMargin, this.animatedSelect, onChangeIndex)
    }


    @Builder
    func bannerContent(data: ObservedArrayList<BannerBean>, index: Int64) {
        Stack(Alignment.Center) {
            Image(IMAGE_RESOURCES[index % this.IMAGE_RESOURCES.size]).objectFit(ImageFit.Fill).width(100.percent).height(
                100.percent)
            Flex(FlexParams(direction: FlexDirection.Row, justifyContent: FlexAlign.Start, alignItems: ItemAlign.Center)
            ) {
                Text("这是第${index+1}个页面，用户数据为：${data[index].title}").fontColor(Color.WHITE)
            }.position(x: 0, y: 200).height(40).width(100.percent).backgroundColor(Color(0x44000000))
        }.width(100.percent).height(240)
    }


    func build() {
        Scroll() {
            Column() {
                Button("点击返回上一页").width(100.percent).height(50).margin(10).onClick({
                    event => Router.back()
                })

                Banner(bannerOptions: setBannerOptions(), data: this.data, currentPosition: 0,
                    bannerContent: this.bannerContent)


                          TextPicker(this.animatedTypes, selected: UInt32(this.animatedSelect))
                    .onChange({result: TextPickerResData =>
                             this.animatedSelect = Int64(result.index)
                            this.setBannerOptions()
                    })

            }.width(100.percent)
        }.width(100.percent).height(100.percent)
    }
}
