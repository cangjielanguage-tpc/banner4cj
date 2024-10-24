/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights resvered.
 */
package cjtpc_banner
internal import cj_res_banner.app

public class BannerBean {
    var _imageRes: ?CJResource = None
    var _imageUrl: ?String = None
    var _title: String = ""
    var _viewType: Int64 = 1

    public init(imageRes: ?CJResource, imageUrl: ?String, title: String, viewType: Int64) {
        this._imageRes = imageRes
        this._imageUrl = imageUrl
        this._title = title
        this._viewType = viewType
    }

    public mut prop imageRes: ?CJResource {
        get() {
            _imageRes
        }
        set(v) {
            _imageRes = v
        }
    }

    public mut prop imageUrl: ?String {
        get() {
            _imageUrl
        }
        set(v) {
            _imageUrl = v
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
