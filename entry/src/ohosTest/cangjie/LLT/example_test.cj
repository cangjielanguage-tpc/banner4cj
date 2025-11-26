package ohos_app_cangjie_entry_test.LLT

import std.unittest.*
import std.unittest.common.*
import std.unittest.testmacro.*
import ohos.ui_test.*
import cjbanner.*
@Test
class TestExample {
    @TestCase
    func testLevel0(): Unit {
        let driver = Driver.create()
        driver.findComponent(On().id("配置banner")).click()
        driver.delayMs(1500)
        driver.findComponent(On().id("点击返回上一页")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("配置指示器")).click()
        driver.delayMs(1500)
        driver.findComponent(On().id("点击返回上一页")).click()
        driver.delayMs(1500)

                driver.findComponent(On().id("常见场景")).click()
        driver.delayMs(1500)
        driver.findComponent(On().id("点击返回上一页")).click()
        driver.delayMs(1500)



    }
}
