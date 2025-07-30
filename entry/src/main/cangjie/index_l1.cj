package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.router.*

@Entry
@Component
class Leve_L1 {
    let arr_L1:Array<String> = [
        "Test_AlphaPage_MinAlpha_01",
        "Test_AlphaPage_MinAlpha_02",
        "Test_DepthPage_minScale_01",
        "Test_DepthPage_minScale_02",
        "Test_DepthPage_minScale_03",
        "Test_MZScaleIn_minScale_01",
        "Test_MZScaleIn_minScale_02",
        "Test_RotateDownPage_maxRotate_01",
        "Test_RotateDownPage_maxRotate_02",
        "Test_RotateUpPage_maxRotate_01",
        "Test_RotateUpPage_maxRotate_02",
        "Test_RotateY_maxRotate_01",
        "Test_RotateY_maxRotate_02",
        "Test_ScaleIn_minScale_01",
        "Test_ScaleIn_minScale_02",
        "Test_ZoomOutPage_minAlpha_01",
        "Test_ZoomOutPage_minAlpha_02",
        "Test_ZoomOutPage_minScale_01",
        "Test_ZoomOutPage_minScale_02",
        "Test_Banner_AnimatedEnum_01",
        "Test_Banner_AnimatedEnum_02",
        "Test_Banner_AnimatedEnum_03",
        "Test_Banner_AnimatedEnum_04",
        "Test_Banner_AnimatedEnum_05",
        "Test_Banner_AnimatedEnum_06",
        "Test_Banner_AnimatedEnum_07",
        "Test_Banner_AnimatedEnum_08",
        "Test_Banner_AnimatedEnum_09",
        "Test_Banner_CurrentPosition_01",
        "Test_Banner_CurrentPosition_02", //D
        "Test_Banner_CurrentPosition_03",  //D
        "Test_Banner_CurrentPosition_04",  //D
        "Test_Banner_Curve_01",
        "Test_Banner_Curve_02",
        "Test_Banner_Curve_03",
        "Test_Banner_Curve_04",
        "Test_Banner_Curve_05",
        "Test_Banner_Curve_06",
        "Test_Banner_Curve_07",
        "Test_Banner_Curve_08",
        "Test_Banner_Curve_09",
        "Test_Banner_Curve_10",
        "Test_Banner_Curve_11",
        "Test_Banner_Curve_12",
        "Test_Banner_DisableSwipe_01",
        "Test_Banner_DisableSwipe_02",  //D
        "Test_Banner_DisableSwipe_03",
        "Test_Banner_DisableSwipe_04",
        "Test_Banner_SwiperHeight_01",
        "Test_Banner_SwiperHeight_02",
        "Test_Banner_SwiperWidth_01",
        "Test_Banner_SwiperWidth_02",
        "Test_BannerOptions_01",
        "Test_BannerOptions_02",
        "Test_BannerOptions_03",
        "Test_BannerOptions_04",
        "Test_CircleIndicator_01",
        "Test_CircleIndicator_02",
        "Test_CircleIndicator_03",
        "Test_BannerBean_01",
        "Test_BannerBean_02",
        "Test_BannerBean_03",  //D
        "Test_IndicatorConfig_setCurrentPosition_01",
        "Test_IndicatorConfig_setCurrentPosition_02",
        "Test_IndicatorConfig_setCurrentPosition_03",  //D
        "Test_IndicatorConfig_SetHeight_01",
        "Test_IndicatorConfig_SetHeight_02",
        "Test_IndicatorConfig_SetHeight_03",
        "Test_IndicatorConfig_SetIndicatorSize_01",
        "Test_IndicatorConfig_SetIndicatorSize_02",
        "Test_IndicatorConfig_SetIndicatorSize_03",
        "Test_IndicatorConfig_SetIndicatorSpace_01",
        "Test_IndicatorConfig_SetIndicatorSpace_02",
        "Test_IndicatorConfig_SetIndicatorSpace_03",
        "Test_IndicatorConfig_SetNormalColor_01",
        "Test_IndicatorConfig_SetNormalWidth_01",
        "Test_IndicatorConfig_SetNormalWidth_02",
        "Test_IndicatorConfig_SetNormalWidth_03",
        "Test_IndicatorConfig_SetRadius_01",
        "Test_IndicatorConfig_SetRadius_02",
        "Test_IndicatorConfig_SetRadius_03",
        "Test_IndicatorConfig_SetSelectedWidth_01",// D
        "Test_IndicatorConfig_SetSelectedWidth_02",
        "Test_IndicatorConfig_SetSelectedWidth_03",
        "Test_IndicatorConfig_SetSelectPixelMap_01",
        "Test_IndicatorConfig_SetSelectPixelMap_02",
        "Test_PixelMapIndicator_01",
        "Test_PixelMapIndicator_02",
        "Test_RectFIndicator_01",
        "Test_RectFIndicator_02",
        "Test_RectFIndicator_03",
        "Test_RoundLinesIndicator_01",
        "Test_RoundLinesIndicator_02",
        "Test_RoundLinesIndicator_03"
    ]

    func build() {
        Scroll(Scroller()){
            Column {
                Text("-- vlayout4cj-L1-用例 --").height(80)
                Divider().color(0x000000).strokeWidth(1).margin(top: 10, bottom: 10)

                ForEach(arr_L1, itemGeneratorFunc: {item: String, _: Int64 =>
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
