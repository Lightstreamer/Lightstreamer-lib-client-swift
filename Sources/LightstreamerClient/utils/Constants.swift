/*
 * Copyright (C) 2021 Lightstreamer Srl
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */
import Foundation

#if os(macOS)
    #if LS_JSON_PATCH
    let LS_CID_MACOS = "scFuxkwp1ltvcD4BJ4KhrrKg4CHfDprfc85DQ5O99r"
    let LS_CID = LS_CID_MACOS
    #else
    let LS_CID_MACOS_COMPACT = "scFuxkwp1ltvcD4BJ4KhrrKg4CHfDprfc85DQ5O990Fur ugCf"
    let LS_CID = LS_CID_MACOS_COMPACT
    #endif
#elseif os(tvOS)
    #if LS_JSON_PATCH
    let LS_CID_TVOS = "zxRyen2m uz.m55AK2wsvjD568vy1sj.h67HL6OAv"
    let LS_CID = LS_CID_TVOS
    #else
    let LS_CID_TVOS_COMPACT = "zxRyen2m uz.m55AK2wsvjD568vy1sj.h67HL6OA4eRsulwxj"
    let LS_CID = LS_CID_TVOS_COMPACT
    #endif
#elseif os(watchOS)
    #if LS_JSON_PATCH
    let LS_CID_WATCHOS = ".cWimz9dysogQz2IJ4L74cOvmlJ5Ji kOj2DK6S884iw"
    let LS_CID = LS_CID_WATCHOS
    #else
    let LS_CID_WATCHOS_COMPACT = ".cWimz9dysogQz2IJ4L74cOvmlJ5Ji kOj2DK6S884i4hz3twjzk"
    let LS_CID = LS_CID_WATCHOS_COMPACT
    #endif
#elseif os(visionOS)
    #if LS_JSON_PATCH
    let LS_CID_VISIONOS = "-kVoty5wvjrkHty8R3M660Drusu3N4hwLri8M4OD74h9b"
    let LS_CID = LS_CID_VISIONOS
    #else
    let LS_CID_VISIONOS_COMPACT = "-kVoty5wvjrkHty8R3M660Drusu3N4hwLri8M4OD74h93n5q8hivo"
    let LS_CID = LS_CID_VISIONOS_COMPACT
    #endif
#else // iOS
    #if LS_JSON_PATCH
    let LS_CID_IOS = "oqVfhw.i6 39e64BIe4wnce72mBm4k34f8BCM6Pr"
    let LS_CID = LS_CID_IOS
    #else
    let LS_CID_IOS_COMPACT = "oqVfhw.i6 39e64BIe4wnce72mBm4k34f8BCM6P5iqPvfnAf"
    let LS_CID = LS_CID_IOS_COMPACT
    #endif
#endif
let LS_LIB_NAME = "swift_client"
let LS_LIB_VERSION = "7.0.0-alpha.1"

let TLCP_VERSION = "TLCP-2.6.0"
let FULL_TLCP_VERSION = TLCP_VERSION + ".lightstreamer.com"
