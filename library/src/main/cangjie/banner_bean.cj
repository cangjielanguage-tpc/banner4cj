/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package cjbanner

import kit.LocalizationKit.*

public class BannerBean {
    var _imageRes: ?AppResource = None
    var _title: String = ""
    var _viewType: Int64 = 1

    public init(imageRes: ?AppResource, title: String, viewType: Int64) {
        this._imageRes = imageRes
        this._title = title
        this._viewType = viewType
    }

    public mut prop imageRes: ?AppResource {
        get() {
            _imageRes
        }
        set(v) {
            _imageRes = v
        }
    }


    public mut prop title: String {
        get() {
            _title
        }
        set(v) {
            _title = v
        }
    }

    public mut prop viewType: Int64 {
        get() {
            _viewType
        }
        set(v) {
            _viewType = v
        }
    }

}
