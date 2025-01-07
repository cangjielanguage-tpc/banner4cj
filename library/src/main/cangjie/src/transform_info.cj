/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package cjtpc_banner

public struct TransformInfo {
    let pageWidth: Int64
    let pageHeight: Int64
    let currentOffset: Int64
    let targetOffset: Int64
    let startIndex: Int64
    let targetIndex: Int64
    let targetPreIndex: Int64
    let targetNextIndex: Int64

    public init(pageWidth: Int64, pageHeight: Int64, currentOffset: Int64, targetOffset: Int64, startIndex: Int64,
        targetIndex: Int64, targetPreIndex: Int64, targetNextIndex: Int64) {
        this.pageWidth = pageWidth
        this.pageHeight = pageHeight
        this.currentOffset = currentOffset
        this.targetOffset = targetOffset
        this.startIndex = startIndex
        this.targetIndex = targetIndex
        this.targetPreIndex = targetPreIndex
        this.targetNextIndex = targetNextIndex
    }
}

public enum TransformType {
    | GESTURE(UInt8) | ANIMATE(UInt8)
}
