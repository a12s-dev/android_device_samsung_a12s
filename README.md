# Samsung Galaxy A12 (SM-A127F) - a12s

Project Infinity X (Android 17, branch `17`) device tree for the Samsung Galaxy A12 (`SM-A127F`), Exynos 850.

## Device

- SoC: Samsung Exynos 850 (8x Cortex-A55, Mali-G52)
- Display: 720x1600, 60Hz (panels: NT36525B / ILI9882Q / TD4150 / TD4375 / TD4160 / ILI7807S)
- Cameras: 48MP S5KGM2 (main) + 5MP GC5035 (ultrawide) + 2MP GC02M1 (macro) + 8MP SR846 (front)
- Battery: 5000 mAh
- No NFC on A127F
- No A/B (non-A/B dynamic partitions)

## Sync & Build

```bash
repo init --no-repo-verify --git-lfs -u https://github.com/ProjectInfinity-X/manifest -b 17 -g default,-mips,-darwin,-notdefault
git clone https://github.com/a12s-dev/local_manifests.git -b infinity-17 .repo/local_manifests
repo sync -c --no-clone-bundle --no-tags --optimized-fetch --prune --force-sync -j$(nproc --all)

# Apply required Exynos 850 HWC3 and N23 camera patches
./device/samsung/a12s/patches/apply.sh

source build/envsetup.sh
lunch infinity_a12s-userdebug   # or: lunch infinity_m12s-userdebug (optional Galaxy M12/M12s target)
m bacon
```

GApps is always enabled (`WITH_GAPPS := true`) on the `infinity-17` branch, paired with EROFS LZ4HC compression across dynamic partitions, ARMv8.2-A Cortex-A55 userspace targeting, 3 GiB LZ4 zRAM, and the tuned `infinity-17` Exynos 850 kernel.
