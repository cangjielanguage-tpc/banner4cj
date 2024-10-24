/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights resvered.
 */
package cjtpc_banner
internal import cj_res_banner.app

public class BannerBean {
    var imageRes: ?CJResource = None
    var imageUrl: ?String = None
    var title: String = ""
    var viewType: Int64 = 1

    public init(imageRes: ?CJResource, imageUrl: ?String, title: String, viewType: Int64) {
        this.imageRes = imageRes
        this.imageUrl = imageUrl
        this.title = title
        this.viewType = viewType
    }
}
