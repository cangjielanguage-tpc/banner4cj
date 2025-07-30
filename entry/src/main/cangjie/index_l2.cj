package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.router.*

@Entry
@Component
class Leve_L2 {
    let arr_L2:Array<String> = [
        "Test_Banner_BannerMargin_21",
        "Test_Banner_CurrentPosition_21",
        "Test_Banner_SwiperHeight_21",
        "Test_Banner_SwiperWidth_21",
        "Test_IndicatorConfig_setCurrentPosition_21",
        "Test_IndicatorConfig_SetHeight_21",
        "Test_IndicatorConfig_SetIndicatorSize_21",
        "Test_IndicatorConfig_SetIndicatorSpace_21",
        "Test_IndicatorConfig_SetNormalWidth_21",
        "Test_IndicatorConfig_SetRadius_21",
        "Test_IndicatorConfig_SetSelectedWidth_21"
    ]

    func build() {
        Scroll(Scroller()){
            Column {
                Text("-- banner4cj-L2-用例 --").height(80)
                Divider().color(0x000000).strokeWidth(1).margin(top: 10, bottom: 10)

                ForEach(arr_L2, itemGeneratorFunc: {item: String, _: Int64 =>
                      Button(item).height(40).margin(top: 5, bottom: 5).fontSize(16)
                        .shape(ShapeType.Capsule).width(95.percent)
                        .stateEffect(true).id(item)
                      .onClick {
                        Router.push(url: item)
                    }
                })

            }.width(100.percent)
        }
    }
}
