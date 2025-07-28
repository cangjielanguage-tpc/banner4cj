/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package cjbanner.transformer
import ohos.component.Curve

public class TransformInfo {
    public let pageWidth: Float32
    public let pageHeight: Float32
    public let currentOffset: Int64
    public let targetOffset: Int64
    public let startIndex: Int64
    public let targetIndex: Int64
    public let targetPreIndex: Int64
    public let targetNextIndex: Int64

    // 触摸当前Index
    public var touchIndex: Int64 = 0
    // 触摸前一个PreIndex
    public var touchPreIndex: Int64 = 0
    // 触摸后一个nextIndex
    public var touchNextIndex: Int64 = 0

    public var bannerDuration:?Int32
    public var bannerCurve: Curve

    public let transformType: TransformType

    public init(pageWidth!: Float32, pageHeight!: Float32, currentOffset!: Int64, targetOffset!: Int64, startIndex!: Int64,
        targetIndex!: Int64, targetPreIndex!: Int64, targetNextIndex!: Int64, transformType!: TransformType, bannerDuration!:Int32, bannerCurve!: Curve, touchIndex!: Int64, touchPreIndex!: Int64, touchNextIndex!: Int64) {
        this.pageWidth = pageWidth
        this.pageHeight = pageHeight
        this.currentOffset = currentOffset
        this.targetOffset = targetOffset
        this.startIndex = startIndex
        this.targetIndex = targetIndex
        this.targetPreIndex = targetPreIndex
        this.targetNextIndex = targetNextIndex
        this.transformType = transformType
        this.bannerDuration = bannerDuration
        this.bannerCurve =bannerCurve
        this.touchIndex =touchIndex
        this.touchPreIndex =touchPreIndex
        this.touchNextIndex =touchNextIndex
    }

//    public mut prop touchIndex: Int64 {
//        get() {
//            _touchIndex
//        }
//        set(value) {
//            _touchIndex = value
//        }
//    }
//
//    public mut prop touchPreIndex: Int64 {
//        get() {
//            _touchPreIndex
//        }
//        set(value) {
//            _touchPreIndex = value
//        }
//    }
//
//    public mut prop touchNextIndex: Int64 {
//        get() {
//            touchNextIndex
//        }
//        set(value) {
//            touchNextIndex = value
//        }
//    }

}

public enum TransformType <: Equatable<TransformType> {
    | GESTURE
    | ANIMATE

    public operator override func ==(other: TransformType): Bool {
        match ((this, other)) {
            case (GESTURE, GESTURE) => true
            case (ANIMATE, ANIMATE) => true
            case _ => false
        }
    }
}
