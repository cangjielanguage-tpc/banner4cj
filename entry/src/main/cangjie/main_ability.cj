package ohos_app_cangjie_entry

import kit.AbilityKit.*
import kit.PerformanceAnalysisKit.Hilog
internal import ohos.ability.UIAbilityContext
import ohos.ability.Want
import ohos.ability.UIAbility
import ohos.ability.LaunchParam
import ohos.ability.LaunchReason
internal import ohos.ability.AbilityStage
import ohos.window.WindowStage

// 定义Global类
public class Global {
    public static var _abilityContext: Option<UIAbilityContext> = None
    public static var windowStage: Option<WindowStage> = None
    public static prop abilityContext: UIAbilityContext {
        get() {
            Global._abilityContext.getOrThrow()
        }
    }

    public static func getAbilityContext() {
        _abilityContext.getOrThrow()
    }

    public static func getStageContext() {
        getStageContext(getAbilityContext())
    }

    public static func getWindowStage() {
        windowStage.getOrThrow()
    }
}

class MainAbility <: UIAbility {
    public init() {
        super()
        registerSelf()
    }

    public override func onCreate(want: Want, launchParam: LaunchParam): Unit {
        Hilog.info(1, "Cangjie", "MainAbility OnCreated.${want.abilityName}")
        Global._abilityContext = this.context
        match (launchParam.launchReason) {
            case LaunchReason.START_ABILITY => Hilog.info(1, "Cangjie", "START_ABILITY")
            case _ => ()
        }
    }

    public override func onWindowStageCreate(windowStage: WindowStage): Unit {
        Hilog.info(1, "Cangjie", "MainAbility onWindowStageCreate.")
        windowStage.loadContent("EntryView")
    }
}
