Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224883;
	b=jw+2Wc0czhT0KBiBN6+hMXjEQ6VORd4BAE8z4w5MwgUvCvnlB7DvwOOc37cbwcH1JSRd
	 lAmlZkDY/7JCXkhGdqsCIvWAZupsoCYDOuavSY8jelzgBx4kh+EXvCOFfuBUN2aoFx+mt
	 ikpqlZOWfrLXdemqAQBbuob8FveAsnCtAQT+YjD4Ks1GZGpsG/jwDo/a0cWXNNKntO48P
	 BxFxhvxsTEP/xpjGvY8IuNVJoo8kiZf7aBj4uFmfKBdnutrM1EmQFlGA6g9RGuCQ01oku
	 v8Q2U7GfCMVbQzO9r6G/apKmRpMVIP+v6lztuDJP4e+Q2+HLg8HG1vD5Ya3kLhX5BUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224883;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key:
	 Autocrypt:OpenPGP;
	bh=B4vBRL9+MTRfSL2JnikLXtW+KlF0+Pm2y148I8dG3dw=;
	b=NHU9TNDRiavktPZfDWpjMxfcp+05Zk/T0bgVX/2w/6chDIFYZC3vhz7qKlg857WWAL8y
	 Wl5/AecYK+nLpp1mjOKK1oh95oiuL3/x9rQV0QHBMyhOeciI/WMoag0DKb7Q4z6f85H1p
	 aCQSiKiQNWnXH3iC68Vp9CI7G+JXmJy5H5V0ZM+ot5lZdQnfxyx5qjVz2dkLVvRFxUKk5
	 pcGC4tgy9VePrpmZ6evLrScQImKC6xj8ZrKUj0odLBUEmj1NRaum83OTnRTxvllsrvxMB
	 G42qpL+epHzvPRYZ5z0yAeko9VqpXSUhh1E89FUO3DtDFtPNBZvQdjDC4ppvDN0hrVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=nQCnyoT6;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE3B606A695
	for <linux-leds@vger.kernel.org>; Wed,  2 Dec 2026 15:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFE3B606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=nQCnyoT6
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 1FBF324010C
	for <linux-leds@vger.kernel.org>; Wed,  2 Dec 2026 16:21:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796224880;
	bh=B4vBRL9+MTRfSL2JnikLXtW+KlF0+Pm2y148I8dG3dw=;
	h=From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:To:Cc:Autocrypt:OpenPGP:From;
	b=nQCnyoT6yZPPPGmypJQ0gnfrZZsPEj0MaTROJg37QXBMqSNPFf4qNuX8O+8ZpKGmo
	 bHixktD7nmJFOKHAtxNHByVsci+ZdtJM5qJQznmpex7cZXDdynBBqaG+/2A00EhV4I
	 FPg//AXjT+z7EpjCryy5C2v/dvFwcmuY8/TmDH/cs3t+bDe8ORxTyF+oWDk9NNqMsF
	 8fHSHRczuMLgCe2CJPRZ0AMB6iXOlaB4Yeki4XlivNoLHRpJmjilcZrPu5W+cWeM6g
	 o2i1+0/myvc+gLdhOyCgue4b/HLJiebXnaaPjZR4h2PVTvL1vFgDv1MAAiOXNw91Wa
	 NZi1Tb5+FNfxw==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jfhL50Qm6z9rxP;
	Wed,  2 Dec 2026 16:21:17 +0100 (CET)
From: Markus Probst <markus.probst@posteo.de>
Date: Wed, 02 Dec 2026 15:21:19 +0000
Subject: [PATCH 2/2] leds: add driver for disk leds in synology devices
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-synology_disk_leds-v1-2-53249fd3a2ad@posteo.de>
References: <20261202-synology_disk_leds-v1-0-53249fd3a2ad@posteo.de>
In-Reply-To: <20261202-synology_disk_leds-v1-0-53249fd3a2ad@posteo.de>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Markus Probst <markus.probst@posteo.de>
X-Developer-Signature: v=1; a=openpgp-sha256; l=16850;
 i=markus.probst@posteo.de; h=from:subject:message-id;
 bh=lpFFIXRLaeDytF+dfc37mGfFldHscUzvplb/mdkVXDw=;
 b=owEBiQJ2/ZANAwAIATR2H/jnrUPSAcsmYgBrEDdnz9aPx8n9wbQy24jbA7AB3Vjj0rjcE8xYn
 SDzN5oSItuJAk8EAAEIADkWIQSCdBjE9KxY53IwxHM0dh/4561D0gUCaxA3ZxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQNHYf+OetQ9LDihAAhO66l+pyruv4zSPC+wwXt0iw8NVgX4s
 d+Telvb8oCNCZCbZL5uA0ssLRrbt1T9B+TdBVbsTdMUs7ei76zntef1G6BKKsnR1PnzSBJCAduo
 pkDRTuKL6sqhAoGKygSlkJxzVbEnYLL1HF9FY0uIsDgX6vO30S5Y5SPlwN/GdreUb1UIiRrm41y
 cmoNs9W9PW5JW2opOOG7cYzfN4rYQsFUg5x+UgxU2BGuyHf9HoC6L3cKzM2xdQ5ldxKiDv8yy58
 yU/IjLTsEnMTgtyNcjJvnhCWhEHZJmTJlkDqr7ynO1jXL8yJyQcitDpurtdF5s1kOemy9zVA717
 OEJDziyLmgsd7ro4oxMaauxmOW0SXRnsSiS+wMHa3rOf5biZVBRsBezMMd+xR1aDZa9jKBfnmKj
 u4ULhsTZ+O/iJk9kL67G7+OEI+aLv0lh2ZoXf4xS79U6ovAkXcBZkliERkMOdy39FxrqZpVPtR+
 eDeiszkQpppP3cLcSdDWnzvjE/b0Zo3Ey1g95wUpjpjDAPw87cJoIjwj7UJ7/OPzlGXQRBzordt
 rldE8KutlEisYHnTJdC5CzwHlwGECLvSIsE+Ga4VNtpfz7gskvk7DxzdHg7FGxgfR5kVQvqo6Zg
 5DCM+9IRlVMoIe77HnJzMXN7Ef9xCytsekGT0CC22cgT1HsrO3M8=
X-Developer-Key: i=markus.probst@posteo.de; a=openpgp;
 fpr=827418C4F4AC58E77230C47334761FF8E7AD43D2
Autocrypt: addr=markus.probst@posteo.de; prefer-encrypt=mutual;
  keydata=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
  aBeNN4ijKZchBXHPgVx+YtWRHfcm4l8=
OpenPGP: url=https://posteo.de/keys/markus.probst@posteo.de.asc; preference=encrypt

Synology uses an atmega1608 microcontroller as led controller for disk
leds via the I2C bus on its NAS devices. This adds the driver to control
those leds.

Successfully tested on a Synology DS923+.

Signed-off-by: Markus Probst <markus.probst@posteo.de>
---
 MAINTAINERS                        |   7 +
 drivers/leds/Kconfig               |   9 +
 drivers/leds/Makefile              |   1 +
 drivers/leds/leds_synology_disk.rs | 441 +++++++++++++++++++++++++++++++++++++
 4 files changed, 458 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index d4fc9f48db34..ef1db5f95a37 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -27144,6 +27144,13 @@ F:	drivers/dma-buf/sync_*
 F:	include/linux/sync_file.h
 F:	include/uapi/linux/sync_file.h
 
+SYNOLOGY DISK LED CONTROLLER DRIVER
+M:	Markus Probst <markus.probst@posteo.de>
+L:	linux-leds@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/leds/synology,disk-leds.yaml
+F:	drivers/leds/leds_synology_disk.rs
+
 SYNOPSYS ARC ARCHITECTURE
 M:	Vineet Gupta <vgupta@kernel.org>
 L:	linux-snps-arc@lists.infradead.org
diff --git a/drivers/leds/Kconfig b/drivers/leds/Kconfig
index 7ec2c8d78542..34cf2a3f0bac 100644
--- a/drivers/leds/Kconfig
+++ b/drivers/leds/Kconfig
@@ -332,6 +332,15 @@ config LEDS_WRAP
 	help
 	  This option enables support for the PCEngines WRAP programmable LEDs.
 
+config LEDS_SYNOLOGY_DISK
+	tristate "LED Support for disk leds used in Synology devices"
+	depends on LEDS_CLASS && LEDS_CLASS_MULTICOLOR
+	depends on I2C
+	depends on RUST
+	help
+	  This option enables support for the led controller for disk leds in
+	  synology devices.
+
 config LEDS_COBALT_QUBE
 	tristate "LED Support for the Cobalt Qube series front LED"
 	depends on LEDS_CLASS
diff --git a/drivers/leds/Makefile b/drivers/leds/Makefile
index 4d4b089156e2..466549f65f9c 100644
--- a/drivers/leds/Makefile
+++ b/drivers/leds/Makefile
@@ -101,6 +101,7 @@ obj-$(CONFIG_LEDS_UPBOARD)		+= leds-upboard.o
 obj-$(CONFIG_LEDS_WM831X_STATUS)	+= leds-wm831x-status.o
 obj-$(CONFIG_LEDS_WM8350)		+= leds-wm8350.o
 obj-$(CONFIG_LEDS_WRAP)			+= leds-wrap.o
+obj-$(CONFIG_LEDS_SYNOLOGY_DISK)	+= leds_synology_disk.o
 
 # Kinetic ExpressWire Protocol
 obj-$(CONFIG_LEDS_EXPRESSWIRE)		+= leds-expresswire.o
diff --git a/drivers/leds/leds_synology_disk.rs b/drivers/leds/leds_synology_disk.rs
new file mode 100644
index 000000000000..1f339e2e429e
--- /dev/null
+++ b/drivers/leds/leds_synology_disk.rs
@@ -0,0 +1,441 @@
+// SPDX-License-Identifier: GPL-2.0
+
+//! Led Driver for Synology devices using Atmega1608 as Led Controller.
+//!
+//! Atmega1608 is a microcontroller from Microchip Technology, it is used
+//! as a led controller in synology nas devices for disk leds.
+//!
+//! It can handle a total of 24 leds. Each led has 4 modes:
+//! * OFF - the led is turned off
+//! * ON - the led is turned on at full brightness
+//! * DIM0 - custom brightness and optional hardware accelerated blinking
+//!
+//! there should also be DIM1 (which should do the same as DIM0), but
+//! according to my own testing it doesn't actually work, so it won't be used.
+//!
+//!
+//! # Limitations
+//!
+//! DIM0 (and DIM1) are shared across all leds, meaning if DIM0 is used by
+//! multiple leds, these multiple leds cannot have different brightness
+//! levels. The same does apply for the hardware accelerated blinking.
+//!
+//! In other words, for all 24 leds there can either only be one brightness other
+//! than 0 and 255, or one hardware accelerated blinking delay.
+//!
+//! Furthermore the off and on delay in hardware accelerated blinking cannot
+//! have different values and have to be equal.
+//!
+//! We solve this by only allowing a hardcoded blinking delay of 90 ms.
+//!
+//! While hardware accelerated blinking is on, the led cycles between
+//! the current brightness for the mode and full brightness. Because of this
+//! behaviour, we hardcode the brightness value of 128 for hardware accelerated
+//! blinking.
+//!
+//! Hardware accelerated blinking starts with a delay of 300 - 400 ms.
+//!
+//! # Technical details
+//!
+//! The controller has 6 8-bit i2c registers for led modes. See [`LedAddress`].
+//! Each led has its own 2 bits:
+//!
+//! +=====================================+
+//! | Register  | Leds (2 bits each)      |
+//! +=====================================+
+//! | 0x06      | LED3  LED2  LED1  LED0  |
+//! |-----------+-------------------------+
+//! | 0x07      | LED7  LED6  LED5  LED4  |
+//! |-----------+-------------------------+
+//! | 0x08      | LED11 LED10 LED9  LED8  |
+//! |-----------+-------------------------+
+//! | 0x09      | LED15 LED14 LED13 LED12 |
+//! |-----------+-------------------------+
+//! | 0x0A      | LED19 LED18 LED17 LED16 |
+//! |-----------+-------------------------+
+//! | 0x0B      | LED23 LED22 LED21 LED20 |
+//! |=====================================+
+//!
+//! See [`LedMode`] for the value of each mode.
+//!
+//!
+//! +===============================================+
+//! | Register  | Mode / Meaning                    |
+//! +===============================================+
+//! | 0x01      | turns all leds off if set to 1    |
+//! +-----------------------------------------------+
+//! | 0x02      | blinking delay for Dim0, 1 = 3 ms |
+//! +-----------------------------------------------+
+//! | 0x03      | brightness for Dim0, inverted     |
+//! +-----------------------------------------------+
+//! | 0x04      | blinking delay for Dim1, 1 = 3 ms |
+//! +-----------------------------------------------+
+//! | 0x05      | brightness for Dim1, inverted     |
+//! +===============================================+
+//!
+
+use kernel::{
+    device::{
+        Bound,
+        Core, //
+    },
+    i2c::{
+        self,
+        I2cClient, //
+    },
+    io::Io,
+    led::{self, MultiColorDevice},
+    new_mutex, of,
+    prelude::*,
+    sync::{
+        Arc,
+        Mutex, //
+    },
+};
+
+struct SynologyDiskLedDriver<'bound> {
+    _leds: KVec<Pin<KBox<MultiColorDevice<'bound, Led<'bound>>>>>,
+}
+
+kernel::module_i2c_driver! {
+    type: SynologyDiskLedDriver<'static>,
+    name: "leds_synology_disk",
+    authors: ["Markus Probst <markus.probst@posteo.de>"],
+    description: "Led Driver for disk leds in synology devices",
+    license: "GPL v2",
+}
+
+#[repr(u8)]
+#[derive(Copy, Clone, PartialEq, Eq)]
+enum LedAddress {
+    Ls0 = 0x06,
+    Ls1 = 0x07,
+    Ls2 = 0x08,
+    Ls3 = 0x09,
+    Ls4 = 0x0A,
+    Ls5 = 0x0B,
+}
+
+#[repr(u8)]
+#[derive(Copy, Clone)]
+enum LedId {
+    Sel0 = 0,
+    Sel1 = 1,
+    Sel2 = 2,
+    Sel3 = 3,
+}
+
+#[repr(u8)]
+#[derive(Copy, Clone, PartialEq, Eq, Debug)]
+enum LedMode {
+    Off = 0b00,
+    On = 0b01,
+    Dim0 = 0b10,
+    // Dim1 = 0b11,
+}
+
+#[pin_data]
+struct LedAddressData {
+    addr: LedAddress,
+    #[pin]
+    data: Mutex<u8>,
+}
+
+#[pin_data]
+struct Led<'bound> {
+    client: &'bound I2cClient<Bound>,
+    addr: Arc<Pin<KBox<[LedAddressData]>>>,
+    subleds: KVec<SubLed>,
+    #[pin]
+    blink: Mutex<bool>,
+}
+
+struct SubLed {
+    addr: LedAddress,
+    id: LedId,
+}
+
+kernel::of_device_table! {
+    OF_TABLE,
+    <SynologyDiskLedDriver<'_> as i2c::Driver>::IdInfo,
+    [(of::DeviceId::new(c"synology,disk-leds"), 0)]
+}
+
+impl i2c::Driver for SynologyDiskLedDriver<'_> {
+    type IdInfo = u32;
+    type Data<'bound> = SynologyDiskLedDriver<'bound>;
+
+    const OF_ID_TABLE: Option<of::IdTable<Self::IdInfo>> = Some(&OF_TABLE);
+
+    fn probe<'bound>(
+        idev: &'bound I2cClient<Core<'_>>,
+        _id_info: Option<&'bound Self::IdInfo>,
+    ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound {
+        let dev = idev.as_ref();
+
+        let Some(fwnode) = dev.fwnode() else {
+            return Err(EINVAL);
+        };
+
+        idev.smbus_io()
+            .try_write8(30, 0x02)
+            .inspect_err(|err| dev_err!(dev, "unable to set blink delay: {err:?}\n"))?;
+
+        idev.smbus_io()
+            .try_write8(127, 0x03)
+            .inspect_err(|err| dev_err!(dev, "unable to set blink brightness: {err:?}\n"))?;
+
+        let addr = Arc::new(
+            KBox::pin_slice::<_, _, Error, Error>(
+                |index| {
+                    try_pin_init!(LedAddressData {
+                        addr: LedAddress::VALUES[index],
+                        data <- new_mutex!(0u8),
+                    })
+                },
+                LedAddress::VALUES.len(),
+                GFP_KERNEL,
+            )?,
+            GFP_KERNEL,
+        )?;
+        let mut used = [false; LedId::VALUES.len() * LedAddress::VALUES.len()];
+        let mut subleds_classdev = KVec::with_capacity(2, GFP_KERNEL)?;
+        let mut subleds;
+        let mut leds = KVec::new();
+
+        for child in fwnode.children() {
+            subleds_classdev.clear();
+            subleds = KVec::with_capacity(2, GFP_KERNEL)?;
+
+            for (index, color) in child.children().enumerate() {
+                let reg = usize::try_from(color.property_read::<u32>(c"reg").required_by(dev)?)?;
+                if reg >= LedAddress::VALUES.len() * LedId::VALUES.len() {
+                    dev_err!(dev, "{}: property 'reg' is out of bounds\n", *color);
+                    return Err(EINVAL);
+                }
+
+                if used[reg] {
+                    dev_err!(
+                        dev,
+                        "{}: property 'reg' conflicts with a previous entry\n",
+                        *color,
+                    );
+                    return Err(EINVAL);
+                }
+                used[reg] = true;
+
+                let color =
+                    led::Color::try_from(color.property_read::<u32>(c"color").required_by(dev)?)
+                        .map_err(|_err| {
+                            dev_err!(dev, "{}: property 'color' is out of bounds\n", *color);
+                            EINVAL
+                        })?;
+                subleds_classdev.push(
+                    led::MultiColorSubLed::new(color).initial_intensity(if index == 0 {
+                        1
+                    } else {
+                        0
+                    }),
+                    GFP_KERNEL,
+                )?;
+                subleds.push(
+                    SubLed {
+                        addr: LedAddress::VALUES[reg / LedId::VALUES.len()],
+                        id: LedId::VALUES[reg % LedId::VALUES.len()],
+                    },
+                    GFP_KERNEL,
+                )?;
+            }
+            debug_assert_eq!(subleds_classdev.len(), subleds.len());
+            if subleds_classdev.is_empty() {
+                dev_err!(dev, "{}: at least one subled is required\n", *child);
+                return Err(EINVAL);
+            }
+
+            let addr = Arc::clone(&addr);
+            leds.push(
+                KBox::pin_init(
+                    led::DeviceBuilder::new()
+                        .fwnode(Some(child))
+                        .build_multicolor(
+                            dev,
+                            try_pin_init!(Led {
+                                client: idev,
+                                subleds,
+                                addr,
+                                blink <- new_mutex!(false),
+                            }),
+                            &subleds_classdev,
+                        ),
+                    GFP_KERNEL,
+                )?,
+                GFP_KERNEL,
+            )?;
+        }
+
+        idev.smbus_io()
+            .try_write8(0, 0x01)
+            .inspect_err(|err| dev_err!(dev, "unable to remove led mask: {err:?}\n"))?;
+
+        Ok(SynologyDiskLedDriver { _leds: leds })
+    }
+
+    fn unbind<'bound>(dev: &'bound I2cClient<Core<'_>>, _this: Pin<&Self::Data<'bound>>) {
+        let _ = dev
+            .smbus_io()
+            .try_write8(1, 0x01)
+            .inspect_err(|err| dev_err!(dev.as_ref(), "unable to set led mask: {err:?}\n"));
+
+        for addr in LedAddress::VALUES {
+            let _ = dev
+                .smbus_io()
+                .try_write8(0, addr as usize)
+                .inspect_err(|err| {
+                    dev_err!(
+                        dev.as_ref(),
+                        "Unable to turn off leds at address {:#2x}: {err:?}\n",
+                        (addr as u8)
+                    )
+                });
+        }
+    }
+}
+
+impl LedAddress {
+    const VALUES: [Self; 6] = [
+        Self::Ls0,
+        Self::Ls1,
+        Self::Ls2,
+        Self::Ls3,
+        Self::Ls4,
+        Self::Ls5,
+    ];
+}
+
+impl LedId {
+    const VALUES: [Self; 4] = [Self::Sel0, Self::Sel1, Self::Sel2, Self::Sel3];
+
+    const fn mask(self) -> u8 {
+        match self {
+            Self::Sel0 => 0x03,
+            Self::Sel1 => 0x0C,
+            Self::Sel2 => 0x30,
+            Self::Sel3 => 0xC0,
+        }
+    }
+
+    const fn shift(self) -> u8 {
+        match self {
+            Self::Sel0 => 0,
+            Self::Sel1 => 2,
+            Self::Sel2 => 4,
+            Self::Sel3 => 6,
+        }
+    }
+}
+
+#[vtable]
+impl led::LedOps for Led<'_> {
+    type Mode = led::MultiColor;
+    const BLOCKING: bool = true;
+    const MAX_BRIGHTNESS: u32 = 1;
+
+    fn brightness_set<'bound>(
+        self: &led::MultiColorDevice<'bound, Self>,
+        brightness: u32,
+    ) -> Result<()> {
+        let mut blink = self.blink.lock();
+
+        if brightness == 0 {
+            *blink = false;
+        }
+
+        self.update_modes(|subled_info| {
+            if subled_info.brightness() == 0 {
+                LedMode::Off
+            } else if *blink {
+                LedMode::Dim0
+            } else {
+                LedMode::On
+            }
+        })?;
+
+        Ok(())
+    }
+
+    fn blink_set<'bound>(
+        self: &led::MultiColorDevice<'bound, Self>,
+        delay_on: &mut usize,
+        delay_off: &mut usize,
+    ) -> Result<()> {
+        let mut blink = self.blink.lock();
+        if *delay_on == 0 && *delay_off != 0 {
+            *blink = false;
+            self.update_modes(|_subled_info| LedMode::Off)?;
+            return Ok(());
+        }
+        if *delay_off == 0 && *delay_on != 0 {
+            *blink = false;
+            self.update_modes(|subled_info| {
+                if subled_info.intensity() == 0 {
+                    LedMode::Off
+                } else {
+                    LedMode::On
+                }
+            })?;
+            return Ok(());
+        }
+
+        *delay_on = 90;
+        *delay_off = 90;
+
+        self.update_modes(|subled_info| {
+            if subled_info.intensity() == 0 {
+                LedMode::Off
+            } else {
+                LedMode::Dim0
+            }
+        })?;
+        *blink = true;
+
+        Ok(())
+    }
+}
+
+impl Led<'_> {
+    fn update_modes<F: FnMut(&led::MultiColorSubLed) -> LedMode>(
+        self: &led::MultiColorDevice<'_, Self>,
+        mut func: F,
+    ) -> Result<()> {
+        for LedAddressData { addr, data } in &**self.addr {
+            let mut guard = None;
+            for (subled, subled_info) in self.subleds.iter().zip(self.subleds()) {
+                if subled.addr == *addr {
+                    let (goal, _) = guard.get_or_insert_with(|| {
+                        let guard = data.lock();
+                        (*guard, guard)
+                    });
+                    let mode = (func)(subled_info);
+                    *goal = (*goal & !subled.id.mask())
+                        | (((mode as u8) << subled.id.shift()) & subled.id.mask());
+                }
+            }
+            if let Some((goal, mut current)) = guard {
+                if goal != *current {
+                    self.client
+                        .smbus_io()
+                        .try_write8(goal, *addr as usize)
+                        .inspect_err(|err| {
+                            dev_err!(
+                                self.client.as_ref(),
+                                "failed to write {:#2x}: {err:?}\n",
+                                (*addr as u8)
+                            );
+                        })?;
+                    *current = goal;
+                }
+            }
+        }
+        Ok(())
+    }
+}

-- 
2.56.1

