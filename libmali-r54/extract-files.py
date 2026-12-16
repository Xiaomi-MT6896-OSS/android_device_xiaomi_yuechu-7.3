#!/usr/bin/env -S PYTHONPATH=../../../../tools/extract-utils python3
#
# SPDX-FileCopyrightText: 2024 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

import os

from extract_utils.fixups_blob import (
    blob_fixup,
    blob_fixups_user_type,
)
from extract_utils.main import (
    ExtractUtils,
    ExtractUtilsModule,
)
from extract_utils.tools import android_root

namespace_imports = [
    'device/xiaomi/yuechu/libmali-r54',
    'device/xiaomi/mt6895-common',
    'device/xiaomi/yuechu',
    'vendor/xiaomi/mt6895-common',
    'vendor/xiaomi/yuechu',
    'hardware/mediatek',
    'hardware/xiaomi',
]

# r54's libgpud wants graphics.common V6; this ROM builds the AIDL
# interfaces from source and only has V7 installed.
blob_fixups: blob_fixups_user_type = {
    ('vendor/lib64/libgpud.so', 'vendor/lib/libgpud.so'): blob_fixup()
        .replace_needed('android.hardware.graphics.common-V6-ndk.so',
                        'android.hardware.graphics.common-V7-ndk.so'),
}  # fmt: skip

module = ExtractUtilsModule(
    'libmali-r54',
    'xiaomi',
    device_rel_path='device/xiaomi/yuechu/libmali-r54',
    blob_fixups=blob_fixups,
    namespace_imports=namespace_imports,
)
module.vendor_rel_path = 'vendor/xiaomi/yuechu/libmali-r54'
module.vendor_path = os.path.join(android_root, module.vendor_rel_path)
module.vendor_rro_path = os.path.join(module.vendor_path, 'rro_overlays')

if __name__ == '__main__':
    utils = ExtractUtils.device(module)
    utils.run()
