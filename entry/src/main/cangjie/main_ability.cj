package ohos_app_cangjie_entry

import kit.AbilityKit.*
internal import ohos.base.AppLog
internal import ohos.ability.UIAbilityContext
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
        AppLog.info("MainAbility OnCreated.${want.abilityName}")
        Global._abilityContext = this.context
        match (launchParam.launchReason) {
            case LaunchReason.START_ABILITY => AppLog.info("START_ABILITY")
            case _ => ()
        }
    }

    public override func onWindowStageCreate(windowStage: WindowStage): Unit {
        AppLog.info("MainAbility onWindowStageCreate.")
        windowStage.loadContent("EntryView")
    }
}
