<div align="center">
<h1>banner4cj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v1.0.0-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/build-pass-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v1.0.0-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-NA-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/project-open-brightgreen" style="display: inline-block;" />
</p>

## 介绍

banner4cj 是一个banner库，常用于广告图片轮播场景。它是一个用仓颉语言编写的适用于鸿蒙系统的三方库。

<p align="left">
<img src="./doc/assets/banner_demo.gif"  width="30%">
</p>

## 特性

- 支持自动轮播；
- 支持无限轮播；
- 支持垂直轮播；

### 源码目录

```shell
├─AppScope
├─doc            # API文档和使用手册存放目录                   
├─entry          # 示例代码文件夹                  
├─library[banner] # banner 库源目录                  
│  └─src
│      └─main
│          ├─cangjie
│          │  └─src              # 核心实现功能代码                       
│          └─resources
├─hvigor     # 构建工具目录
├─README.md  # banner4cj 介绍及使用说明
```
## 接口说明

主要类和函数接口说明详见 [API](doc/feature_api.md)

## 使用说明

1. 通过 module 引入
    1. 克隆下载项目
    2. 将 banner 模块拷贝到应用项目下
    3. 修改自身应用 entry 下的 oh-package.json5 文件，在 dependencies 字段添加 "banner": "file:../banner"
      ```json
      {
         "name": "entry",
         "version": "1.0.0",
         "description": "Please describe the basic information.",
         "main": "",
         "author": "",
         "license": "",
        "dependencies": {
            "banner": "file:../banner"
        }
      }
      ```
    4. 修改自身应用 entry/src/main/cangjie 下的 cjpm.toml 文件，在 [dependencies] 字段下添加 banner = {path = "../../../../banner/src/main/cangjie", version = "1.0.0"}
       ```toml
       [dependencies]
           banner = {path = "../../../../banner/src/main/cangjie", version = "1.0.0"}
       ```
    5. 在项目中使用 import banner.* 引用 banner 项目
       ```cangjie
       import banner.*
       ```
2. 把 banner4cj 作为三方库依赖引入
    1. 目标工程把 banner4cj 依赖库作为 git submodule 引入

    ```
    > cd $工程根目录
    > mkdir third-party
    > cd third-party
    > git submodule add "https://gitcode.com/Cangjie-TPC/banner4cj.git"
    ```
    2. 修改自身应用 entry/src/main/cangjie 下的 cjpm.toml 文件，添加依赖
    ```toml
    [dependencies]
        banner = {path = "../../../../third-party/banner4cj/banner/src/main/cangjie", version = "1.0.0"}
     ```
    3. 在项目中使用 banner 组件
       ```cangjie
       import banner.*
       ```

## 功能示例

详见 `entry`

#### 高亮引导组件示例

```cangjie

import kit.UIKit.*
import kit.LocalizationKit.*
import ohos.state_macro_manage.*
import cjbanner.*
import cjbanner.indicator.CircleIndicator
import ohos.router.Router
import ohos.hilog.Hilog
import cjbanner.config.IndicatorConfig
import cjbanner.transformer.AnimatedEnum

@Entry
@Component
class BannerSamplePage {
    private var swiperController: SwiperController = SwiperController()
    private var touTiaoSwiperController: SwiperController = SwiperController()

    @State
    var data: ObservedArrayList<BannerBean> = ObservedArrayList<BannerBean>()

    @State
    var touTiaoData: ObservedArrayList<BannerBean> = ObservedArrayList<BannerBean>(
        [
            BannerBean(@r(app.media.jpg1), "听风,赏雨", 3),
            BannerBean(@r(app.media.jpg2), "迪力拉提拉", 1),
            BannerBean(@r(app.media.png3), "爱美,人间有之", 3),
            BannerBean(@r(app.media.png3), "洋洋洋,气质篇", 1),
            BannerBean(@r(app.media.png3), "生活的态度", 3)
        ]
    )

    var indicatorConfig: IndicatorConfig = IndicatorConfig(indicatorSize: 10, currentPosition: 0,
        selectedColor: Color(0x5CB85C), normalColor: Color.WHITE)

    var IMAGE_RESOURCES: Array<AppResource> = [@r(app.media.jpg1), @r(app.media.jpg2), @r(app.media.png3),
        @r(app.media.webp5)]

    @State
    var itemIndex: Int32 = 1

    @State
    var bannerSize: Int64 = 10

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
    var animatedConfig: ?AnimatedConfig = Option<AnimatedConfig>.None

    @State
    var bannerMargin: BannerMargin = BannerMargin(left: 0.0, right: 0.0) // 水平是左右的margin,垂直为上下的margin

    func onChangeIndex(index: Int32) {
        this.itemIndex = index + 1
        this.indicatorConfig.setCurrentPosition(index)
    }

    func onGestureSwipe(index: Int64, extraInfo: SwiperAnimationEvent) {
    }

    func onAnimationStart(index: Int64, targetIndex: Int64, extraInfo: SwiperAnimationEvent) {
    }

    func onAnimationEnd(index: Int64, extraInfo: SwiperAnimationEvent) {
    }

    func setBannerOptions(): BannerOptions {
        return BannerOptions(this.swiperController, this.autoPlay, this.interval, SwiperIndicator(), this.loop, this.duration,
            this.vertical, Curve.Linear, this.bannerMargin, AnimatedEnum.ZoomOutPage, this.animatedConfig, onChangeIndex, onGestureSwipe, onAnimationStart, onAnimationEnd)
    }

    func setTouTiaoBannerOptions(): BannerOptions {
        return BannerOptions(this.touTiaoSwiperController, true, 3000, SwiperIndicator(), true, 800, true, Curve.Linear,
            this.bannerMargin, AnimatedEnum.ScaleIn, this.animatedConfig, onChangeIndex, onGestureSwipe, onAnimationStart, onAnimationEnd)
    }

    public override func aboutToAppear() {
        this.createNewDataList()
    }

    func createNewDataList() {
        let list = ObservedArrayList<BannerBean>()
        for (i in 0..bannerSize) {
            list.append(BannerBean(IMAGE_RESOURCES[i % 4], "数字：${i + 1}", 3))
        }
        this.data.set(list)
        this.indicatorConfig.setIndicatorSize(this.data.size)
    }

    var VIEW_TYPE_NAME: Array<String> = ["1号店", "淘宝头条", "京东快报"]

    @Builder
    func bannerContent(data: ObservedArrayList<BannerBean>, index: Int64) {
        Stack(Alignment.Center) {
            Image(IMAGE_RESOURCES[index % this.IMAGE_RESOURCES.size])
                .objectFit(ImageFit.Fill)
                .width(100.percent)
                .height(100.percent)
            Flex(FlexParams(direction: FlexDirection.Row, justifyContent: FlexAlign.Start, alignItems: ItemAlign.Center)) {
                Text("这是第${index + 1}个页面，用户数据为：${data[index].title}").fontColor(Color.WHITE)
            }.position(x: 0, y: 200).height(40).width(100.percent).backgroundColor(Color(0x44000000))
        }.width(100.percent).height(240)
    }

    @Builder
    func bannerContent2(data: ObservedArrayList<BannerBean>, index: Int64) {
        Column() {
            Text(data[index].title).fontSize(30).fontColor(0x222222)
            Row() {
                Text(VIEW_TYPE_NAME[data[index].viewType % this.VIEW_TYPE_NAME.size]).fontColor(0x5CB85C).fontSize(8)
                Text('2020年1月23日').fontSize(22).margin(left: 20)
            }.margin(top: 20)
        }.alignItems(HorizontalAlign.Start).justifyContent(FlexAlign.Start).width(100.percent).height(80)
    }

    func build() {
        Scroll() {
            Column() {
                Button("点击返回上一页").width(100.percent).height(50).margin(10).onClick({
                    event => Router.back()
                })
                Text("缩放渐变动效展示+指示器与banner分离").margin(top: 20, bottom: 20)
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

                Flex(
                    FlexParams(direction: FlexDirection.RowReverse, justifyContent: FlexAlign.Start,
                        alignItems: ItemAlign.Center)) {
                    Text("${(this.itemIndex)}/${this.data.size}").fontColor(Color.WHITE).margin(left: 20, right: 40)

                    CircleIndicator(indicatorConfig: this.indicatorConfig)
                }.width(100.percent).height(40).backgroundColor(Color.GRAY)

                Text("垂直轮播+缩放动效展示").margin(top: 20, bottom: 20)

                Row() {
                    Text("热点").fontSize(30).width(25.percent).height(80)
                    Banner(bannerOptions: setTouTiaoBannerOptions(), data: this.touTiaoData, currentPosition: 0,
                        bannerContent: this.bannerContent2)
                    Stack() {
                        Image(@r(app.media.right_arrow)).objectFit(ImageFit.Contain)
                    }
                }.width(100.percent).height(80)
            }.width(100.percent)
        }.width(100.percent).height(100.percent)
    }
}
```

<p align="left">

<img src="./doc/assets/banner_demo1.png"  width="30%">

</p>

## 约束与限制
在下述版本验证通过：

    DevEco Studio 5.1.0 Release 
    Cangjie Support Plugin 5.1.0.828
    Cangjie Compiler: 1.0.0 (cjnative)

## 开源协议

本项目基于 [Apache License 2.0](./LICENSE)，请自由的享受和参与开源。

## 参与贡献

欢迎给我们提交 PR，欢迎给我们提交 Issue，欢迎参与任何形式的贡献。
