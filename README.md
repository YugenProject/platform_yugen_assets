# Yugen device images

Device renders shown on the Settings About page (`YugenAboutScreen`) for
official builds.

## Naming

One image per device codename, **always lowercase**, matching
`ro.product.device` without the `custom_` product prefix:

```text
Galaxian  -> galaxian.webp
fogos     -> fogos.webp
```

`.webp` is preferred; `.png` is also supported. Images should have a
transparent background and be trimmed around the device, with the tallest
dimension around 1200px or less.

## Uploading a device image

```bash
./upload.sh Galaxian /path/to/galaxian.webp
git checkout -b device/galaxian
git add galaxian.webp
git commit -m "devices: Add galaxian"
git push origin HEAD
```

Then open a pull request against `17.2`.

The script lowercases the codename (and strips a leading `custom_`), so
`Galaxian`, `galaxian`, and `custom_Galaxian` all produce `galaxian.webp`.

## Installation

`vendor/custom` copies only the current device's image into:

```text
/product/etc/yugen/device_images/<codename>.(webp|png)
```

The codename is normalized to lowercase at build time, and the Settings
loader checks both the raw and lowercase codename. The image is only used
when `ro.custom.build_type` is `Official`. Missing or unofficial builds fall
back to the wallpaper inside the generic phone frame.
