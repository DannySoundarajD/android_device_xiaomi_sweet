# Redmi Note 10 Pro (sweet) — Device Tree

## Device information

| Item | Details |
|------|---------|
| Device | Redmi Note 10 Pro |
| Codename | sweet |
| Manufacturer | Xiaomi |
| SoC | Qualcomm Snapdragon 732G (SM6150) |
| CPU | Kryo 470 |
| GPU | Adreno 618 |
| Display | 6.67" AMOLED, 120Hz |
| Resolution | 2400 × 1080 |
| Battery | 5020 mAh |
| Shipped Android | Android 11 |
| Current Android | Android 16 |
| ROM | DerpFest |

---

## Description

This repository contains the **device-specific configuration** required to build  
**DerpFest Android 16** for the **Redmi Note 10 Pro (sweet)**.

Included components:
- Device makefiles
- Init scripts
- Device overlays
- Power, audio, display, and sensor configuration
- Device-specific SELinux policy

---

## Build instructions

```bash
source build/envsetup.sh
lunch lineage_sweet-bp2a-user
mka derp```


---

## Maintainer

Danny Soundaraj D

---


    
