/**
 * Created on 2025/7/21
 */
package ohos_app_cangjie_entry.level_1

import ohos.state_macro_manage.*
import ohos_app_cangjie_entry.*

@Entry
@Component
class Test_IndicatorConfig_SetNormalColor_01 {
    private var swiperController: SwiperController = SwiperController()
    private var touTiaoSwiperController: SwiperController = SwiperController()

    @State
    var data: ObservedArrayList<BannerBean> = ObservedArrayList<BannerBean>()
    var indicatorConfig: IndicatorConfig = IndicatorConfig(indicatorSize:10,currentPosition:0, normalColor:Color.WHITE)
    var IMAGE_RESOURCES: Array<AppResource> = [@r(app.media.jpg1), @r(app.media.jpg2), @r(app.media.png3),@r(app.media.webp5)]
    @State
    var itemIndex: Int32 = 1
    @State
    var bannerSize: Int64 = 6
    @State
    var autoPlay: Bool = true // 自定播放
    @State
    var loop: Bool = true // 是否开启循环
    @State
    var vertical: Bool = false // 是否纵向滑动
    @State
    var interval: UInt32 = 3000 // 当前item停滞时间
    @State
    var duration: UInt32 = 800 // 子组件切换动画时长
    @State
    var bannerMargin: BannerMargin = BannerMargin(left: 40.0, right: 40.0) // 水平是左右的margin,垂直为上下的margin

    func onChangeIndex(index: Int32) {
        this.itemIndex = index + 1
        this.indicatorConfig.setCurrentPosition(index)
    }
    func setBannerOptions():BannerOptions {
        return BannerOptions(this.swiperController, this.autoPlay, this.interval, indicator_root, this.loop, this.duration,
            this.vertical, Curve.Linear, this.bannerMargin, AnimatedEnum.ScaleIn,animatedConfig_base, onChangeIndex,onGestureSwipe, onAnimationStart, onAnimationEnd)
    }

    public override func aboutToAppear() {
        this.createNewDataList()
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

    func build() {
        Scroll() {
            Column() {
                Text("IndicatorConfig全部缺省").margin(top: 20, bottom: 20)
                Text(retText).height(40).textAlign(TextAlign.Start)
               Stack() {
                    Column() {
                        Banner(bannerOptions: setBannerOptions(), data: this.data, currentPosition: 0,
                            bannerContent: this.bannerContent)
                    }.width(100.percent).height(240)

                    Flex(
                        FlexParams(direction: FlexDirection.RowReverse, justifyContent: FlexAlign.Start,
                        alignItems: ItemAlign.Center)) {

                    }.width(100.percent).height(40).position(x: 0, y: 200)
                }.width(100.percent).height(240)

                Flex(FlexParams(direction: FlexDirection.RowReverse, justifyContent: FlexAlign.Start,alignItems: ItemAlign.Center)) {
                    Text("${(this.itemIndex)}/${this.data.size}").fontColor(Color.WHITE).margin(left: 20, right: 40)
                    CircleIndicator(indicatorConfig: this.indicatorConfig)

                }.width(100.percent).height(40).backgroundColor(Color.GRAY)
                Button("setNormalColor").onClick {
                    this.indicatorConfig.setNormalColor(Color.BLACK)
                    Hilog.error(0x0000,"test-banner","getNormalColor :> ${this.indicatorConfig.getNormalColor().toUInt32()}")
                    retText = "getNormalColor: ${this.indicatorConfig.getNormalColor().toUInt32().toString()}"
                    if(retText == "4278190080"){
                        PromptAction.showToast(message: "setNormalColor为BLACK")
                    }
                }.fontSize(20).width(90.percent).height(40).padding(5).margin(5)

                Button("setSelectedColor").onClick {
                    this.indicatorConfig.setSelectedColor(Color(0xCA0000))
                    Hilog.error(0x0000,"test-banner","getSelectedColor :> ${this.indicatorConfig.getSelectedColor().toUInt32()}")
                    retText = "getSelectedColor: ${this.indicatorConfig.getSelectedColor().toUInt32().toString()}"
                    if(retText == "4291428352"){
                        PromptAction.showToast(message: "setSelectedColor为Color(0xCA0000)")
                    }
                }.fontSize(20).width(90.percent).height(40).padding(5).margin(5)

            }.width(100.percent)
        }.width(100.percent).height(100.percent)
    }
}
