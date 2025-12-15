/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package cjbanner.transformer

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
