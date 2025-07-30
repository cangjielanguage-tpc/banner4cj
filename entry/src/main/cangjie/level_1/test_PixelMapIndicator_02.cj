/**
 * Created on 2025/7/21
 */
package ohos_app_cangjie_entry.level_1

import ohos.state_macro_manage.*
import ohos_app_cangjie_entry.*

@Entry
@Component
class Test_PixelMapIndicator_02 {
    private var swiperController: SwiperController = SwiperController()

    @State
    var data: ObservedArrayList<BannerBean> = ObservedArrayList<BannerBean>()
    var indicatorConfig: IndicatorConfig = IndicatorConfig(indicatorSize:10,currentPosition:0, selectedColor:Color(0xCA0000), normalColor:Color.WHITE)
    var IMAGE_RESOURCES: Array<AppResource> = [@r(app.media.jpg1), @r(app.media.jpg2), @r(app.media.png3),@r(app.media.webp5)]
    @State
    var itemIndex: Int32 = 1
    @State
    var bannerSize: Int64 = 10
    @State
    var autoPlay: Bool = true
    @State
    var loop: Bool = true // 是否开启循环
    @State
    var vertical: Bool = true // 是否纵向滑动
    @State
    var indicator: Bool = false // 系统的指示器配置
    @State
    var interval: UInt32 = 2000 // 当前item停滞时间
    @State
    var duration: UInt32 = 600 // 子组件切换动画时长
    @State
    var bannerMargin: BannerMargin = BannerMargin(left: 40.0, right: 40.0)

    func onChangeIndex(index: Int32) {
        this.itemIndex = index + 1
        this.indicatorConfig.setCurrentPosition(index)
    }

    func setBannerOptions():BannerOptions {
        return BannerOptions(this.swiperController, this.autoPlay, this.interval, indicator_root, this.loop, this.duration,
            this.vertical, Curve.Ease, this.bannerMargin, AnimatedEnum.NonePage,animatedConfig_base, onChangeIndex,onGestureSwipe, onAnimationStart, onAnimationEnd)
    }

    public override func aboutToAppear() {
        this.createNewDataList()
        this.indicatorConfig.setNormalPixelMap(getPixelMap("background"))
        this.indicatorConfig.setSelectPixelMap(getPixelMap("webp5"))
        this.indicatorConfig.setSelectedWidth(20.0)
        this.indicatorConfig.setNormalWidth(10.0)
        this.indicatorConfig.setHeight(30.0)
        this.indicatorConfig.setRadius(16.0)
    }

    func createNewDataList() {
        let list = ObservedArrayList<BannerBean>()
        for (i in 0..bannerSize) {
            list.append(BannerBean(IMAGE_RESOURCES[i % 4], "数字：${i+1}", 3))
        }
        this.data.set(list)
    }

    @State var retText:String = "retText"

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

    func getPixelMap(srcName: String):PixelMap {
        let selectUint8 = ResourceManager.getResourceManager(Global.getStageContext()).getMediaByName(srcName, 120)
        let imageSource = createImageSource(selectUint8)
        return imageSource.createPixelMap()
    }

    func build() {
        Scroll() {
            Column() {
                Text("指示器 : PixelMapIndicator").height(40).textAlign(TextAlign.Start)
                Text(retText).height(40).textAlign(TextAlign.Start)
               Stack() {
                    Column() {
                        Banner(
                            bannerOptions: setBannerOptions(),
                            data: this.data,
                            bannerContent: this.bannerContent,
                            currentPosition: 0,
                            swiperWidth:20.0,
                            swiperHeight:120.0
                        )
                    }.width(100.percent).height(240)

                    Flex(
                        FlexParams(direction: FlexDirection.RowReverse, justifyContent: FlexAlign.Start,
                        alignItems: ItemAlign.Center)) {

                    }.width(100.percent).height(40).position(x: 0, y: 200)
                }.width(100.percent).height(240)

                Flex(FlexParams(direction: FlexDirection.RowReverse, justifyContent: FlexAlign.Start,alignItems: ItemAlign.Center)) {
                    Text("${(this.itemIndex)}/${this.data.size}").fontColor(Color.WHITE)
                    PixelMapIndicator(indicatorConfig: this.indicatorConfig)

                }.width(100.percent).height(40).backgroundColor(Color.GRAY)
                Button("getNormalPixelMap").onClick {
                    var res = this.indicatorConfig.getNormalPixelMap().getOrThrow().getDensity()
                    Hilog.error(0x0000,"test-banner","getNormalPixelMap-getDensity :> ${res}")
                    retText = "getNormalPixelMap-getDensity: ${res}"
                    if(res == 0){
                        PromptAction.showToast(message: "setNormalPixelMap成功")
                    }
                }.fontSize(20).width(90.percent).height(40).padding(5).margin(5)
                Button("getSelectPixelMap").onClick {
                    var res = this.indicatorConfig.getSelectPixelMap().getOrThrow().getDensity()
                    Hilog.error(0x0000,"test-banner","getSelectPixelMap-getDensity :> ${res}")
                    retText = "getSelectPixelMap-getDensity: ${res}"
                    if(!this.indicatorConfig.getNormalPixelMap().isNone() && res == 0){
                        PromptAction.showToast(message: "setSelectPixelMap成功")
                    }
                }.fontSize(20).width(90.percent).height(40).padding(5).margin(5)
            }.width(100.percent)
        }.width(100.percent).height(100.percent)
    }
}
