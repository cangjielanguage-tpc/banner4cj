/**
 * Created on 2025/7/16
 */
package ohos_app_cangjie_entry

import kit.UIKit.*
import ohos.state_macro_manage.*
import kit.LocalizationKit.*
import cjbanner.*
import cjbanner.config.*
import ohos.hilog.Hilog
import cjbanner.transformer.AnimatedEnum

@Entry
@Component
class BannerConfigPage {
    @State
    var data: ObservedArrayList<BannerBean> = ObservedArrayList<BannerBean>()

    var indicatorConfig: IndicatorConfig = IndicatorConfig(indicatorSize: 10, currentPosition: 0,
        selectedColor: Color(0x5CB85C), normalColor: Color.WHITE)

    @State
    var swiperController: SwiperController = SwiperController()

    @State
    var bannerOptions: BannerOptions = BannerOptions(controller: SwiperController())

    @State
    var itemIndex: Int32 = 1

    @State
    var bannerSize: Int64 = 10

    @State
    var autoPlay: Bool = true // 自定播放

    @State
    var loop: Bool = true // 是否开启循环

    @State
    var vertical: Bool = false // 是否纵向滑动

    @State
    var animatedSelect: Int64 = 2 // 当前item停滞时间


    var animatedSupports: Array<AnimatedEnum> = [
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
    var interval: UInt32 = 3000 // 选中动画效果

    @State
    var animatedEnum: AnimatedEnum = AnimatedEnum.NonePage //

    @State
    var duration: UInt32 = 800 // 子组件切换动画时长

    @State
    var animatedConfig: ?AnimatedConfig = AnimatedConfig(AlphaPage_minAlpha: 0.0, DepthPage_minScale: 0.0,
        MZScaleIn_minScale: 0.0, RotateDownPage_maxRotate: 30, RotateUpPage_maxRotate: 15, RotateY_maxRotate: 45,
        ScaleIn_minScale: 0.0, ZoomOutPage_minScale: 0.0, ZoomOutPage_minAlpha: 0.0)

    @State
    var bannerMargin: BannerMargin = BannerMargin(left: 0.0, right: 0.0) // 水平是左右的margin,垂直为上下的margin

    func onChangeIndex(index: Int32) {
        this.itemIndex = index + 1
        this.indicatorConfig.setCurrentPosition(index)
    }

    func onGestureSwipe(index: Int64, extraInfo: SwiperAnimationEvent): Unit {
    }

    func onAnimationStart(index: Int64, targetIndex: Int64, extraInfo: SwiperAnimationEvent): Unit {
    }

    func onAnimationEnd(index: Int64, extraInfo: SwiperAnimationEvent): Unit {
    }

    func setBannerOptions(): Unit {

        var swiperIndicator: SwiperIndicator = SwiperIndicator(DigitIndicator()) // DotIndicator
        this.bannerOptions = BannerOptions(this.swiperController, this.autoPlay, this.interval, swiperIndicator, this.loop,
            this.duration, this.vertical, Curve.Linear, this.bannerMargin, animatedSupports[animatedSelect], this.animatedConfig, onChangeIndex,
            onGestureSwipe, onAnimationStart, onAnimationEnd)
    }

    var IMAGE_RESOURCES: Array<AppResource> = [@r(app.media.jpg1), @r(app.media.jpg2), @r(app.media.png3),
        @r(app.media.webp5)]

    public override func aboutToAppear() {
        this.createNewDataList()
    }

    func createNewDataList() {
        let list = ObservedArrayList<BannerBean>()
        for (i in 0..bannerSize) {
            list.append(BannerBean(IMAGE_RESOURCES[i % 4], "数字：${i + 1}", 3))
        }
        this.data.set(list)
        this.indicatorConfig.setIndicatorSize(this.data.size)
        setBannerOptions()
    }

    var dialogController: CustomDialogController = CustomDialogController(
        CustomDialogControllerOptions(
            builder: AnimPickerDialog(animTypes: animTypes,
                onAccept: ({
                    value =>
                    // 设置select为按下确定按钮时候的选中项index，这样当弹窗再次弹出时显示选中的是上一次确定的选项
                    this.animatedSelect = Int64(value)
                    if (let Some(v) <- this.animatedConfig) {
                        this.bannerOptions.setAnimatedConfig(v)

                    }
                         this.bannerOptions.setAnimatedEnum(this.animatedSupports[this.animatedSelect])

                        setBannerOptions()
                }))))

    @State
    var animTypes: Array<String> = [
        'NonePage',
        'AlphaPage',
        'DepthPage',
        'MZScaleIn',
        'RotateDownPage',
        'RotateUpPage',
        'RotateY',
        'ScaleIn',
        'ZoomOutPage'
    ]

    func createNewBannerConfig() {
        this.setBannerOptions
    }

    func build() {
        Scroll() {
            Column() {
                Button("点击返回上一页").width(100.percent).height(50).margin(10).id("点击返回上一页").onClick() {
                    => Router.back()
                }
                Column() {
                    Banner(bannerOptions: this.bannerOptions, data: this.data, currentPosition: 0,
                        bannerContent: this.bannerContent)
                }.width(100.percent).height(240)

                Button("选择动效,测动效需重新进入页面").onClick() {
                    => dialogController.`open`()
                }
            }.width(100.percent)
        }.width(100.percent).height(100.percent)
    }

    @Builder
    func bannerContent(data: ObservedArrayList<BannerBean>, index: Int64) {
        Stack(Alignment.Center) {
            Image(IMAGE_RESOURCES[index % this.IMAGE_RESOURCES.size])
                .objectFit(ImageFit.Fill)
                .width(100.percent)
                .height(100.percent)
            Flex(FlexParams(direction: FlexDirection.Row, justifyContent: FlexAlign.Start, alignItems: ItemAlign.Center)) {
                Text("这是第${index + 1}个页面，用户数据为：${data[index].title}").fontColor(Color.WHITE)
            }.position(x: 0, y: 200).height(40).width(100.percent).backgroundColor(Color(0x44000000))
        }.width(100.percent).height(240)
    }
}

@CustomDialog
class AnimPickerDialog {
    var indicatorSelect: UInt32 = 1

    @Prop
    var animTypes: Array<String>

    var controller: Option<CustomDialogController> = Option.None

    @Prop
    var onAccept: (UInt32) -> Unit

    func build() {
        Column() {
            TextPicker(this.animTypes, selected: this.indicatorSelect)
                .onChange({
                    result: TextPickerResData => this.indicatorSelect = result.index
                })
                .width(100.percent)
            Row(60) {
                Button("cancel").onClick {
                    evt => controller?.close()
                }

                Button("confirm").onClick {
                    evt =>
                    controller?.close()
                    onAccept(indicatorSelect)
                }
            }.height(100.vp)
        }.width(100.percent)
    }
}
