/**
 * Created on 2024/10/10
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import cjtpc_banner.*
import ohos.router.Router

@Entry
@Component
class BannerSamplePage {
    private var swiperController: SwiperController = SwiperController()

    @State
    var data: ObservedArrayList<BannerBean> = ObservedArrayList<BannerBean>()

    @State
    var bannerOptions: BannerOptions = BannerOptions();

    @State
    var touTiaoData: ObservedArrayList<BannerBean> = ObservedArrayList<BannerBean>(
        [
            BannerBean(@r(app.media.jpg1), "", "听风,赏雨", 3),
            BannerBean(@r(app.media.jpg2), "", "迪力拉提拉", 1),
            BannerBean(@r(app.media.png3), "", "爱美,人间有之", 3),
            BannerBean(@r(app.media.png3), "", "洋洋洋,气质篇", 1),
            BannerBean(@r(app.media.png3), "", "生活的态度", 3)
        ]
    )
    //
    //    @State
    //    var indicatorConfig: IndicatorConfig = IndicatorConfig().initData(10, 0, Color(0x5CB85C), Color(0xFFFFFF))

    var IMAGE_RESOURCES: Array<CJResource> = [@r(app.media.jpg1), @r(app.media.jpg2), @r(app.media.png3),
        @r(app.media.webp5)]

    @State
    var itemIndex: Int64 = 0

    @State
    var bannerSize: Int64 = 10

    public override func aboutToAppear() {
        this.createNewDataList()
    }

    func createNewDataList() {
        let list = ObservedArrayList<BannerBean>()
        for (i in 0..bannerSize) {
            list.append(BannerBean(IMAGE_RESOURCES[i % 4], "", "第${i}个", 3))
        }
        this.data.set(list)
    }

    @Builder
    func bannerContent(data: Array<BannerBean>, index: Int64) {
        Stack(Alignment.Center) {
            Image(IMAGE_RESOURCES[index % this.IMAGE_RESOURCES.size]).objectFit(ImageFit.Fill).width(100.percent).height(
                100.percent)
            Flex(FlexParams(direction: FlexDirection.Row, justifyContent: FlexAlign.Start, alignItems: ItemAlign.Center)
            ) {
                Text("这是第${index}个页面，用户数据为：").fontColor(Color.WHITE)
            }.position(x: 0, y: 200).height(40).width(100.percent).backgroundColor(Color(0x44000000))
        }.width(100.percent).height(240)
    }

    var VIEW_TYPE_NAME: Array<String> = ["1号店", "淘宝头条", "京东快报"]

    func build() {
        Scroll() {
            Column() {
                Button("点击返回上一页").width(100.percent).height(50).margin(10).onClick({
                    event => Router.back()
                })
                Text("缩放渐变动效展示+指示器与banner分离").margin(top: 20, bottom: 20)
                Stack() {
                    Column() {
                        Banner(bannerOptions: this.bannerOptions, data: this.data, currentPosition: 0,
                            bannerContent: this.bannerContent)
                    }.width(100.percent).height(240)

                    Flex(
                        FlexParams(direction: FlexDirection.RowReverse, justifyContent: FlexAlign.Start,
                        alignItems: ItemAlign.Center)) {
                        
                    }.width(100.percent).height(40).position(x: 0, y: 200)
                }.width(100.percent).height(240)

                Flex(
                    FlexParams(direction: FlexDirection.RowReverse, justifyContent: FlexAlign.Start,
                    alignItems: ItemAlign.Center)) {
                    Text("${(this.itemIndex+1)}/2").fontColor(Color.WHITE).margin(left: 20, right: 40)

                //                    CircleIndicator(indicatorConfig: this.indicatorConfig)
                }.width(100.percent).height(40).backgroundColor(Color.GRAY)

                Text("垂直轮播+缩放动效展示").margin(top: 20, bottom: 20)

                Row() {
                    Text("热点").fontSize(30).width(25.percent).height(80)
                    Banner(bannerOptions: this.bannerOptions, data: this.data, currentPosition: 0,
                        bannerContent: this.bannerContent)
                    Stack() {
                        Image(@r(app.media.right_arrow)).objectFit(ImageFit.Contain)
                    }
                }.width(100.percent).height(80)
            }.width(100.percent)
        }.width(100.percent).height(100.percent)
    }
}
