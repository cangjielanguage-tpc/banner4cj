/**
 * Created on 2025/7/21
 */
package ohos_app_cangjie_entry.level_1

import ohos.state_macro_manage.*
import ohos_app_cangjie_entry.*

@Entry
@Component
class Test_RotateDownPage_maxRotate_02 {
    private var swiperController: SwiperController = SwiperController()
    private var touTiaoSwiperController: SwiperController = SwiperController()

    @State
    var data: ObservedArrayList<BannerBean> = ObservedArrayList<BannerBean>()
    var indicatorConfig: IndicatorConfig = IndicatorConfig(indicatorSize:8, selectedColor:Color(0xCA0000), normalColor:Color.WHITE)
    var IMAGE_RESOURCES: Array<AppResource> = [@r(app.media.jpg1), @r(app.media.jpg2), @r(app.media.png3),@r(app.media.webp5)]
    @State
    var itemIndex: Int32 = 1
    @State
    var bannerSize: Int64 = 8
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
    var bannerMargin: BannerMargin = BannerMargin(left: 40.0, right: 40.0)

    func onChangeIndex(index: Int32) {
        this.itemIndex = index + 1
        this.indicatorConfig.setCurrentPosition(index)
    }

    func setBannerOptions():BannerOptions {
        return BannerOptions(this.swiperController, this.autoPlay, this.interval, false, this.loop, this.duration,
            this.vertical, Curve.Linear, this.bannerMargin, AnimatedEnum.RotateDownPage,this.animatedConfig, onChangeIndex,onGestureSwipe, onAnimationStart, onAnimationEnd)
    }

    public override func aboutToAppear() {
        this.createNewDataList()
    }

    func createNewDataList() {
        let list = ObservedArrayList<BannerBean>()
        for (i in 0..bannerSize) {
            list.append(BannerBean(IMAGE_RESOURCES[i % 3], "数字：${i+1}", 3))
        }
        this.data.set(list)
    }

    @State var retText:String = "RotateDownPage_maxRotate:20"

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

    @State var animatedConfig:AnimatedConfig = AnimatedConfig(AlphaPage_minAlpha:0.0, DepthPage_minScale:0.0, MZScaleIn_minScale:0.0,
        RotateDownPage_maxRotate:20, RotateUpPage_maxRotate:0, RotateY_maxRotate:0, ScaleIn_minScale:0.0, ZoomOutPage_minScale:0.0, ZoomOutPage_minAlpha:0.0)

    func build() {
        Scroll() {
            Column() {
                Text(retText).height(40).textAlign(TextAlign.Start)
               Stack() {
                    Column() {
                        Banner(
                            bannerOptions: setBannerOptions(),
                            data: this.data,
                            bannerContent: this.bannerContent,
                            currentPosition: 0,
                            animatedEnum: AnimatedEnum.AlphaPage,
                            animatedConfig:animatedConfig
                        )
                    }.width(100.percent).height(240)

                    Flex(
                        FlexParams(direction: FlexDirection.RowReverse, justifyContent: FlexAlign.Start,
                        alignItems: ItemAlign.Center)) {

                    }.width(100.percent).height(40).position(x: 0, y: 200)
                }.width(100.percent).height(240)

                Flex(FlexParams(direction: FlexDirection.RowReverse, justifyContent: FlexAlign.Start,alignItems: ItemAlign.Center)) {
                    Text("${(this.itemIndex)}/${this.data.size}").fontColor(Color.WHITE)
                    CircleIndicator(indicatorConfig: this.indicatorConfig)

                }.width(100.percent).height(40).backgroundColor(Color.GRAY)
            }.width(100.percent)
        }.width(100.percent).height(100.percent)
    }
}
