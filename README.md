# Yugen device images

Device renders shown on the Settings About page (`YugenAboutScreen`) for
official builds.

## Naming

One image per device codename (lowercase), matching `ro.custom.device`:

```text
galaxian.webp
fog.webp
```

`.webp` is preferred; `.png` is also supported. Images should have a
transparent background and be trimmed around the device, with the tallest
dimension around 1200px or less.

## Installation

`vendor/custom` copies only the current device's image into:

```text
/product/etc/yugen/device_images/<codename>.(webp|png)
```

The image is only used when `ro.custom.build_type` is `Official`. Missing or
unofficial builds fall back to the wallpaper inside the generic phone frame.
