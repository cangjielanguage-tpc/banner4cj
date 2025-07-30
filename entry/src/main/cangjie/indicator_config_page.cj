/**
 * Created on 2025/7/8
 */
package ohos_app_cangjie_entry

import ohos.base.*
import ohos.component.*
import kit.UIKit.*
import ohos.state_macro_manage.*
import kit.LocalizationKit.*
import cjbanner.*
import cjbanner.indicator.CircleIndicator
import ohos.router.Router
import ohos.hilog.Hilog
import cjbanner.config.IndicatorConfig
import ohos.image.PixelMap
import cjbanner.indicator.RectFIndicator
import cjbanner.indicator.RoundLinesIndicator
import cjbanner.indicator.PixelMapIndicator
import ohos.ability.getStageContext
import ohos.image.createImageSource
import std.collection.ArrayList
import std.convert.*
import cjbanner.transformer.AnimatedEnum

@Entry
@Component
class IndicatorConfigPage {
    @State
    var indicatorConfig: IndicatorConfig = IndicatorConfig(indicatorSize: 10, currentPosition: 0,
        selectedColor: Color(0x5CB85C), normalColor: Color(0xBDBDBD))
    @State
    var indicatorConfigRect: IndicatorConfig = IndicatorConfig(indicatorSize: 10, currentPosition: 0,
        selectedColor: Color(0x5CB85C), normalColor: Color(0xBDBDBD))
    @State
    var roundLinesIndicator: IndicatorConfig = IndicatorConfig(indicatorSize: 10, currentPosition: 0,
        selectedColor: Color(0x5CB85C), normalColor: Color(0xBDBDBD))
    @State
    var pixelMapIndicator: IndicatorConfig = IndicatorConfig(indicatorSize: 10, currentPosition: 0,
        selectedColor: Color(0x5CB85C), normalColor: Color(0xBDBDBD))

    @State
    var swiperController: SwiperController = SwiperController()

    @State
    var data: ObservedArrayList<BannerBean> = ObservedArrayList<BannerBean>()

    //    @State
    //    var bannerOptions: BannerOptions = BannerOptions(controller: swiperController, onChange: onChangeIndex)
    @State
    var bannerSize: Int64 = 10

    //    @State
    //    var contextNode1: ?ComponentContent<paramsType>
    //    @State
    //    var contextNode2: ?ComponentContent<paramsType>
    //    @State
    //    var contextNode3: ?ComponentContent<paramsType>
    //    @State
    //    var contextNode4: ?ComponentContent<paramsType>

    var controller: TextAreaController = TextAreaController()
    @State
    var autoPlay: Bool = false // 自定播放

    var doIndicator: DotIndicator = Indicator.dot()
    var digitIndicator: DigitIndicator = Indicator.digit()

    @State
    var indicator: SwiperIndicator = SwiperIndicator(bool: false) // 系统的指示器配置 不启用设置false

    @State
    var loop: Bool = true // 是否开启循环
    @State
    var vertical: Bool = false // 是否纵向滑动
    @State
    var interval: UInt32 = 3000 // 当前item停滞时间
    @State
    var duration: UInt32 = 400 // 子组件切换动画时长
    @State
    var bannerMargin: BannerMargin = BannerMargin(left: 0.0, right: 0.0) // 水平是左右的margin,垂直为上下的margin
    @State
    var animatedEnum: Int64 = 0 // 动画效果
    var animatedSelect: Int64 = 0

    @State
    var animatedConfig: ?AnimatedConfig = Option<AnimatedConfig>.None

    var IMAGE_RESOURCES: Array<AppResource> = [@r(app.media.jpg1), @r(app.media.jpg2), @r(app.media.png3),
        @r(app.media.webp5)]

    func onGestureSwipe(index: Int64, extraInfo: SwiperAnimationEvent) {
    }

    func onAnimationStart(index: Int64, targetIndex: Int64, extraInfo: SwiperAnimationEvent) {
    }

    func onAnimationEnd(index: Int64, extraInfo: SwiperAnimationEvent) {
    }

    func setBannerOptions(): BannerOptions {
        return BannerOptions(this.swiperController, this.autoPlay, this.interval, false, this.loop, this.duration,
            this.vertical, Curve.Linear, this.bannerMargin, AnimatedEnum.ZoomOutPage, this.animatedConfig, onChangeIndex, onGestureSwipe,
            onAnimationStart, onAnimationEnd)
    }

    func onChangeIndex(index: Int32) {
        // 指示器变化效果
        this.indicatorConfig.setCurrentPosition(index)
        this.indicatorConfigRect.setCurrentPosition(index)
        this.roundLinesIndicator.setCurrentPosition(index)
        this.pixelMapIndicator.setCurrentPosition(index)
    }

    var dialogController: CustomDialogController = CustomDialogController(
        CustomDialogControllerOptions(builder: TextPickerDialog()))

    var indicatorSelect: UInt32 = 1

    @State
    var indicatorTypes: Array<String> = ["不启用", "启用系统默认", "启用系统DoIndicator", "启用系统DigitIndicator"]

    var CIRCLE_INDICATOR_NORMAL_WIDTH: Array<SelectOption> = [
        SelectOption("5", icon: ""),
        SelectOption("6", icon: ""),
        SelectOption("7", icon: ""),
        SelectOption("8", icon: ""),
        SelectOption("9", icon: ""),
        SelectOption("10", icon: ""),
        SelectOption("11", icon: ""),
        SelectOption("12", icon: ""),
        SelectOption("13", icon: ""),
        SelectOption("14", icon: "")
    ]
    var CIRCLE_INDICATOR_SELECTED_WIDTH: Array<SelectOption> = [
        SelectOption("7", icon: ""),
        SelectOption("8", icon: ""),
        SelectOption("9", icon: ""),
        SelectOption("10", icon: ""),
        SelectOption("11", icon: ""),
        SelectOption("12", icon: ""),
        SelectOption("13", icon: ""),
        SelectOption("14", icon: ""),
        SelectOption("15", icon: ""),
        SelectOption("16", icon: "")
    ]
    var CIRCLE_INDICATOR_SPACE: Array<SelectOption> = [
        SelectOption("5", icon: ""),
        SelectOption("6", icon: ""),
        SelectOption("7", icon: ""),
        SelectOption("8", icon: ""),
        SelectOption("9", icon: ""),
        SelectOption("10", icon: ""),
        SelectOption("11", icon: ""),
        SelectOption("12", icon: ""),
        SelectOption("13", icon: ""),
        SelectOption("14", icon: "")
    ]
    //    @State
    //    var inputValueCircle: Array<Array<String>> = Array<Array<String>>(3, repeat: Array<String>(10, repeat: ""))

    var RECT_INDICATOR_NORMAL_WIDTH: Array<SelectOption> = [
        SelectOption("5", icon: ""),
        SelectOption("6", icon: ""),
        SelectOption("8", icon: ""),
        SelectOption("9", icon: ""),
        SelectOption("10", icon: ""),
        SelectOption("11", icon: ""),
        SelectOption("12", icon: ""),
        SelectOption("13", icon: ""),
        SelectOption("14", icon: ""),
        SelectOption("15", icon: "")
    ]
    var RECT_INDICATOR_SELECTED_WIDTH: Array<SelectOption> = [
        SelectOption("7", icon: ""),
        SelectOption("8", icon: ""),
        SelectOption("9", icon: ""),
        SelectOption("10", icon: ""),
        SelectOption("11", icon: ""),
        SelectOption("12", icon: ""),
        SelectOption("13", icon: ""),
        SelectOption("14", icon: ""),
        SelectOption("15", icon: ""),
        SelectOption("16", icon: "")
    ]
    var RECT_INDICATOR_SPACE: Array<SelectOption> = [
        SelectOption("5", icon: ""),
        SelectOption("6", icon: ""),
        SelectOption("8", icon: ""),
        SelectOption("9", icon: ""),
        SelectOption("10", icon: ""),
        SelectOption("11", icon: ""),
        SelectOption("12", icon: ""),
        SelectOption("13", icon: ""),
        SelectOption("14", icon: ""),
        SelectOption("15", icon: "")
    ]
    var RECT_INDICATOR_HEIGHT: Array<SelectOption> = [
        SelectOption("3", icon: ""),
        SelectOption("4", icon: ""),
        SelectOption("5", icon: ""),
        SelectOption("6", icon: ""),
        SelectOption("8", icon: ""),
        SelectOption("9", icon: ""),
        SelectOption("10", icon: ""),
        SelectOption("11", icon: ""),
        SelectOption("12", icon: ""),
        SelectOption("13", icon: "")
    ]

    var LINEAR_INDICATOR_SELECTED_WIDTH: Array<SelectOption> = [
        SelectOption("7", icon: ""),
        SelectOption("8", icon: ""),
        SelectOption("9", icon: ""),
        SelectOption("10", icon: ""),
        SelectOption("11", icon: ""),
        SelectOption("12", icon: ""),
        SelectOption("13", icon: ""),
        SelectOption("14", icon: ""),
        SelectOption("15", icon: ""),
        SelectOption("16", icon: "")
    ]

    var LINEAR_INDICATOR_HEIGHT: Array<SelectOption> = [
        SelectOption("3", icon: ""),
        SelectOption("4", icon: ""),
        SelectOption("5", icon: ""),
        SelectOption("6", icon: ""),
        SelectOption("8", icon: ""),
        SelectOption("9", icon: ""),
        SelectOption("10", icon: ""),
        SelectOption("11", icon: ""),
        SelectOption("12", icon: ""),
        SelectOption("13", icon: "")
    ]

    var LINEAR_INDICATOR_RADIUS: Array<SelectOption> = [
        SelectOption("1.5", icon: ""),
        SelectOption("2", icon: ""),
        SelectOption("2.5", icon: ""),
        SelectOption("3", icon: ""),
        SelectOption("3.5", icon: ""),
        SelectOption("4", icon: ""),
        SelectOption("4.5", icon: ""),
        SelectOption("5", icon: ""),
        SelectOption("5.5", icon: ""),
        SelectOption("6", icon: "")
    ]

    var PX_INDICATOR_NORMAL_WIDTH: Array<SelectOption> = [
        SelectOption("15", icon: ""),
        SelectOption("16", icon: ""),
        SelectOption("17", icon: ""),
        SelectOption("18", icon: ""),
        SelectOption("19", icon: ""),
        SelectOption("20", icon: ""),
        SelectOption("21", icon: ""),
        SelectOption("22", icon: ""),
        SelectOption("23", icon: ""),
        SelectOption("24", icon: "")
    ]
    var PX_INDICATOR_SELECTED_WIDTH: Array<SelectOption> = [
        SelectOption("17", icon: ""),
        SelectOption("18", icon: ""),
        SelectOption("19", icon: ""),
        SelectOption("20", icon: ""),
        SelectOption("21", icon: ""),
        SelectOption("22", icon: ""),
        SelectOption("23", icon: ""),
        SelectOption("24", icon: ""),
        SelectOption("25", icon: ""),
        SelectOption("26", icon: "")
    ]
    var PX_INDICATOR_SPACE: Array<SelectOption> = [
        SelectOption("15", icon: ""),
        SelectOption("16", icon: ""),
        SelectOption("17", icon: ""),
        SelectOption("18", icon: ""),
        SelectOption("19", icon: ""),
        SelectOption("20", icon: ""),
        SelectOption("21", icon: ""),
        SelectOption("22", icon: ""),
        SelectOption("23", icon: ""),
        SelectOption("24", icon: "")
    ]
    var PX_INDICATOR_HEIGHT: Array<SelectOption> = [
        SelectOption("13", icon: ""),
        SelectOption("14", icon: ""),
        SelectOption("15", icon: ""),
        SelectOption("16", icon: ""),
        SelectOption("17", icon: ""),
        SelectOption("18", icon: ""),
        SelectOption("19", icon: ""),
        SelectOption("20", icon: ""),
        SelectOption("21", icon: ""),
        SelectOption("22", icon: "")
    ]

    protected open func aboutToAppear() {
        createNewDataList()
    }

    func createNewDataList() {
        let list = ObservedArrayList<BannerBean>()
        for (i in 0..bannerSize) {
            list.append(BannerBean(IMAGE_RESOURCES[i % 4], "数字：${i + 1}", 3))
        }
        this.data.set(list)
        this.indicatorConfig.setIndicatorSize(this.data.size)

        this.pixelMapIndicator.setNormalWidth(15.0)
        this.pixelMapIndicator.setSelectedWidth(17.0)
        this.pixelMapIndicator.setIndicatorSpace(15.0)
        this.pixelMapIndicator.setHeight(15.0)
        this.setPixelMapIndicator(this.pixelMapIndicator)
    }

    func createNewBannerConfig() {
        var setIndicator: SwiperIndicator = SwiperIndicator(bool: false)
        if (this.indicatorSelect == 0 || this.indicatorSelect == 1) {
            if (this.indicatorSelect == 0) {
                this.indicator = SwiperIndicator(dot: Option<DotIndicator>.None, dig: Option<DigitIndicator>.None,
                    bool: false)
            } else if (this.indicatorSelect == 1) {
                this.indicator = SwiperIndicator(dot: Option<DotIndicator>.None, dig: Option<DigitIndicator>.None,
                    bool: true)
            }
            setIndicator = this.indicator
        }
        if (this.indicatorSelect == 2) {
            setIndicator = SwiperIndicator(dot: this.doIndicator, dig:  this.digitIndicator, bool: true)
        }

        if (this.indicatorSelect == 3) {
            setIndicator = SwiperIndicator(dot: this.doIndicator, dig: this.digitIndicator, bool: true)
        }
    }

    func build() {
        Scroll() {
            Column() {
                Button("点击返回上一页").width(100.percent).height(50).margin(10).onClick() {
                    => Router.back()
                }
                Column() {
                    Banner(bannerOptions: setBannerOptions(), data: this.data, currentPosition: 0,
                        bannerContent: this.bannerContent)
                }.width(100.percent).height(240)

                Stack() {
                    CircleIndicator(indicatorConfig: this.indicatorConfig)
                }.width(100.percent).height(100)
                Column() {
                    Text("测试CircleIndicator")
                    Row(3) {
                        normalWidthSpiner(1, CIRCLE_INDICATOR_NORMAL_WIDTH, 0)
                        normalWidthSpiner(2, CIRCLE_INDICATOR_SELECTED_WIDTH, 0)
                        normalWidthSpiner(3, CIRCLE_INDICATOR_SPACE, 0)
                    }.width(100.percent)
                }

                Stack() {
                    RectFIndicator(indicatorConfig: this.indicatorConfigRect)
                }.width(100.percent).height(100)

                Column() {
                    Text("测试RectIndicator")
                    Row(3) {
                        normalWidthSpiner(4, RECT_INDICATOR_NORMAL_WIDTH, 0)
                        normalWidthSpiner(5, RECT_INDICATOR_SELECTED_WIDTH, 0)
                        normalWidthSpiner(6, RECT_INDICATOR_SPACE, 0)
                        normalWidthSpiner(7, RECT_INDICATOR_HEIGHT, 0)
                    }.width(100.percent)
                }

                Stack() {
                    RoundLinesIndicator(indicatorConfig: this.roundLinesIndicator)
                }.width(100.percent).height(100)

                Column() {
                    Text("测试RoundLinearIndicator")
                    Row(3) {
                        normalWidthSpiner(8, LINEAR_INDICATOR_SELECTED_WIDTH, 0)
                        normalWidthSpiner(9, LINEAR_INDICATOR_HEIGHT, 0)
                        normalWidthSpiner(10, LINEAR_INDICATOR_RADIUS, 0)
                    }.width(100.percent)
                }

                Stack() {
                    PixelMapIndicator(indicatorConfig: this.pixelMapIndicator)
                }.width(100.percent).height(100)

                Column() {
                    Text("测试PixelMapIndicator")
                    Row(3) {
                        normalWidthSpiner(11, PX_INDICATOR_NORMAL_WIDTH, 0)
                        normalWidthSpiner(12, PX_INDICATOR_SELECTED_WIDTH, 0)
                        normalWidthSpiner(13, PX_INDICATOR_SPACE, 0)
                        normalWidthSpiner(14, PX_INDICATOR_HEIGHT, 0)
                    }.width(100.percent)
                }

                Row() {
                    Text("设置Dot：")
                    TextArea(
                        text: "15,15,20,20,#ff00ff,#ff0000",
                        placeholder: "请填入Indicator.dot().itemWidth(15).itemHeight(15).selectedItemWidth(15).selectedItemHeight(15).color(Color.Gray).selectedColor(Color.Blue))",
                        controller: this.controller
                    )
                        .width(60.percent)
                        .height(50)
                        .fontSize(16)
                        .fontColor(Color(0x182431))
                        .onChange() {
                            value: String =>
                            //TODO: doIndicator 需要api19支持
                        }
                }

                Row() {
                    Text("设置Dig：")
                    TextArea(
                        text: "130,200,#ff00ff,#ff0000,20,20",
                        placeholder: "Indicator.digit().right(130).top(200).fontColor(Color.Gray).selectedFontColor(Color.Gray).digitFont({size:20,weight:FontWeight.Bold}).selectedDigitFont({size:20,weight:FontWeight.Normal})",
                        controller: this.controller
                    )
                        .width(60.percent)
                        .height(50)
                        .fontSize(16)
                        .fontColor(Color(0x182431))
                        .onChange({
                            value: String =>
                        //TODO: doIndicator 需要api19支持
                        })
                }

                Button("点击系统indicator设置").onClick() {
                    => dialogController.`open`()
                }
            }
        }
    }

    func setPixelMapIndicator(target: IndicatorConfig) {
        let selectUint8 = ResourceManager.getResourceManager(Global.getStageContext()).getMediaByName("jpg2", 120)
        let imageSource = createImageSource(selectUint8)
        target.setSelectPixelMap(imageSource.createPixelMap())

        let normalUint8 = ResourceManager.getResourceManager(Global.getStageContext()).getMediaByName("jpg1", 120)
        let normalImageSource = createImageSource(normalUint8)
        target.setNormalPixelMap(normalImageSource.createPixelMap())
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

    @Builder
    func normalWidthSpiner(setType: UInt8, data: Array<SelectOption>, select: Int32) {
        Column {
            Select(data)
                .selected(1)
                .value("请选择")
                .font(size: 16.vp, weight: FontWeight.W500)
                .fontColor(0x182431)
                .selectedOptionFont(size: 16.vp, weight: FontWeight.W400)
                .arrowPosition(ArrowPosition.END)
                .menuAlign(MenuAlignType.START, offset: MenuOffset(0, 0))
                .optionWidth(200)
                .optionHeight(300)
                .onSelect(
                    {
                        index: Int32, text: String => match (setType) {
                            case 1 => this.indicatorConfig.setNormalWidth(Float64.parse(text))
                            case 2 => this.indicatorConfig.setSelectedWidth(Float64.parse(text))
                            case 3 => this.indicatorConfig.setIndicatorSpace(Float64.parse(text))
                            case 4 => this.indicatorConfigRect.setNormalWidth(Float64.parse(text))
                            case 5 => this.indicatorConfigRect.setSelectedWidth(Float64.parse(text))
                            case 6 => this.indicatorConfigRect.setIndicatorSpace(Float64.parse(text))
                            case 7 => this.indicatorConfigRect.setHeight(Float64.parse(text))
                            case 8 => this.roundLinesIndicator.setSelectedWidth(Float64.parse(text))
                            case 9 => this.roundLinesIndicator.setHeight(Float64.parse(text))
                            case 10 => this.roundLinesIndicator.setRadius(Float64.parse(text))
                            case 11 => this.pixelMapIndicator.setNormalWidth(Float64.parse(text))
                            case 12 => this.pixelMapIndicator.setSelectedWidth(Float64.parse(text))
                            case 13 => this.pixelMapIndicator.setIndicatorSpace(Float64.parse(text))
                            case 14 => this.pixelMapIndicator.setHeight(Float64.parse(text))
                            case _ => ()
                        }
                    })
        }.layoutWeight(1)
    }
}

@CustomDialog
class TextPickerDialog {
    var indicatorSelect: UInt32 = 1
    @State
    var indicatorTypes: Array<String> = ["不启用", "启用系统默认", "启用系统DoIndicator", "启用系统DigitIndicator"]
    var controller: Option<CustomDialogController> = Option.None

    func build() {
        Column() {
            TextPicker(this.indicatorTypes, selected: this.indicatorSelect)
                .onChange({
                    result: TextPickerResData => this.indicatorSelect = result.index
                })
                .width(100.percent)
            Row(60) {
                Button("cancel").onClick {
                    evt => controller?.close()
                }

                Button("confirm").onClick {
                    evt => controller?.close()
                    //TODO 处理回调
                }
            }.height(100.vp)
        }.width(100.percent)
    }
}
