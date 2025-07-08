/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package cjbanner.transformer

public enum AnimatedEnum <: Equatable<AnimatedEnum> {
    | NonePage // 无动画效果
    | AlphaPage // alpha渐变
    | DepthPage // 叠层
    | MZScaleIn // 魅族效果 通常配合画廊
    | RotateDownPage // 圆形旋转翻页 中心点在下方
    | RotateUpPage // 圆形旋转翻页 中心点在上方
    | RotateY // 3D旋转翻页 旋转轴Y
    | ScaleIn // 缩放进入
    | ZoomOutPage // 缩放alpha进入

    public func value(): Int64 {
        return match (this) {
            case NonePage => 0
            case AlphaPage => 1
            case DepthPage => 2
            case MZScaleIn => 3
            case RotateDownPage => 4
            case RotateUpPage => 5
            case RotateY => 6
            case ScaleIn => 7
            case ZoomOutPage => 8
        }
    }

    public operator override func ==(other: AnimatedEnum): Bool {
        match ((this, other)) {
            case (NonePage, NonePage) => true
            case (AlphaPage, AlphaPage) => true
            case (DepthPage, DepthPage) => true
            case (MZScaleIn, MZScaleIn) => true
            case (RotateDownPage, RotateDownPage) => true
            case (RotateUpPage, RotateUpPage) => true
            case (DepthPage, DepthPage) => true
            case (RotateY, RotateY) => true
            case (ScaleIn, ScaleIn) => true
            case (ZoomOutPage, ZoomOutPage) => true
            case _ => false
        }
    }
}
