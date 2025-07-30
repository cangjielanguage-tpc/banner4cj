package ohos_app_cangjie_entry

internal import ohos.base.*
internal import ohos.component.*
internal import ohos.state_manage.*
import ohos.state_macro_manage.*
import ohos.router.Router
import ohos.prompt_action.*

class RouterBean {
    private var router: String
    private var name: String

    public init(router: String, name: String) {
        this.router = router
        this.name = name
    }

    public func getRouter() {
        return this.router
    }

    public func getName() {
        return this.name
    }
}

@Entry
@Component
class EntryView {
    var routerNumber: Array<Int32> = [0, 1, 2]
    var routerArr: Array<RouterBean> = [RouterBean("BannerConfigPage", "配置banner"),
        RouterBean("IndicatorConfigPage", "配置指示器"), RouterBean("BannerSamplePage", "常见场景")]

    func build() {
        Column() {
            Text("Banner能力展示").fontSize(35.vp)
            List(space: 20, initialIndex: 0) {
                ForEach(
                    this.routerArr,
                    itemGeneratorFunc: {
                        item: RouterBean, _: Int64 => ListItem() {
                            Column(5) {
                                Button(item.getName())
                                    .width(80.percent)
                                    .height(40)
                                    .fontSize(26.vp)
                                    .onClick(
                                        {
                                            event =>
                                            Router.push(url: item.getRouter())
                                            PromptAction.showToast(message: item.getName())
                                        }
                                    )
                            }
                                .width(100.percent)
                                .direction(Direction.Rtl)
                        }
                    }
                )
            }
            Button("Level0 Test")
                .shape(ShapeType.Capsule)
                .backgroundColor(0x317aff)
                .width(80.percent)
                .height(40)
                .fontSize(26.vp)
                .margin(top: 20.0)
                .onClick { _ =>
                    Router.push(url: "Leve_L0")
                }
            Button("Level1 Test")
                .shape(ShapeType.Capsule)
                .backgroundColor(0x317aff)
                .width(80.percent)
                .height(40)
                .fontSize(26.vp)
                .margin(top: 20.0)
                .onClick { _ =>
                    Router.push(url: "Leve_L1")
                }
            Button("Level2 Test")
                .shape(ShapeType.Capsule)
                .backgroundColor(0x317aff)
                .width(80.percent)
                .height(40)
                .fontSize(26.vp)
                .margin(top: 20.0)
                .onClick { _ =>
                    Router.push(url: "Leve_L2")
                }
        }
            .width(100.percent)
            .height(100.percent)
    }
}
