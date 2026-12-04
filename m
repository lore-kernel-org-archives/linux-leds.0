Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386926;
	b=NHgflw4Mn/hV4d4L/VoMdBmf0Rz7DWsufwTBPpPbSp+CRzA/+4gVAvXfgBJlaLZwY9jo
	 OYAY6QOqspcQNP37cX8PKRwTpjzR41AN+T/p5CSmKJ8yzWIfD3RN/5CH+TDwTzntcJv9o
	 AsMSLIotQJBIwMD62Ks3DLEhQVpfHeKlj4SQ9dD8KJF9m1OCXpeU5Skw1EmDYCQsGEQyU
	 Vg8UMXCjZEhPgcXT0fDSBmb7/FK4PflcfCzE4THwT6kEWDu+destuHYz4f0n/QAzPd5/A
	 saRs4nNrAWqVKKHjI4xsmAgGTXcchR6/HJoA6TlGcVcXZU7rXwPy5Qh51WMuRZK0+2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386926;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key:
	 Autocrypt:OpenPGP;
	bh=ANxVL+52P2KmA04P8VzoA9s7D5OMm0CuIABUTOxdWiU=;
	b=c7tJGu8iM6UcylTTtXWq03f4Y9EefWAAFFTayeXiP32mShhlCZMj1r20dU4yZJSYxizA
	 Ry9/MvQ5j9ceA22A/9dfbHHePxKkNBF5mNDVODFTq6YdGCEFAbcTvGgVb57j9vpHotLZV
	 oJpMGlOz6XwTZyJaw1POTNg5oQI1AWO10c5g/vrxcHBRcCaN1xLrxOj9cBtgYXRlYiqDl
	 wVJDW/i2IE7S4vzj4oAaTv02XOhLIX7tQF0DWkHjWoQdWQFzWC9Q2U745t7+NhiG17v4A
	 hjeuw67idvwfJ9k8698B9KDmGVAN55sw+xGCoG0ntEsrQiPrg8AVrpDpnHJhtWj6yjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=KO3okMXm;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB7E7606A6B4
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 12:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB7E7606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=KO3okMXm
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id B274524010C
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 13:22:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796386921;
	bh=ANxVL+52P2KmA04P8VzoA9s7D5OMm0CuIABUTOxdWiU=;
	h=From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:To:Cc:Autocrypt:OpenPGP:From;
	b=KO3okMXmE1DgLlg59Xsay6+DJ8whT6z1B3ARq1k4odiT+8uUoS4KZh4Rr/y+w9PZR
	 FAD4e/ix3wpdOGQNT2ETFCPzPfBRDU15hbCnTBwlPwAfch4J7iXdTI7wEUzcOLW1uD
	 bYrJnMMHwRF+aYQxTxFZKe3ZDxHuqKLbaZubDpDfls4EDO0BmImRi4XdlxXRrJYptm
	 CJ7iqi3/2kIq6QzAeL4Gc/lx2aJRjXG0md601/calm+AgYWQQi1tCIj64L8SQVlD/D
	 plTObu5GjEXPS5+yZnZ6ZMgqGJBhaONdVJjPFcTMbwyxYOZpjdnSXsdgwmUFf2skFX
	 wLZmypvz4ctHA==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jgrGG40t4z9rxD;
	Fri,  4 Dec 2026 13:21:58 +0100 (CET)
From: Markus Probst <markus.probst@posteo.de>
Date: Fri, 04 Dec 2026 12:22:00 +0000
Subject: [PATCH v2 4/4] leds: Add driver for disk leds in synology devices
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
Message-Id: <20261204-synology_disk_leds-v2-4-12815785ff8b@posteo.de>
References: <20261204-synology_disk_leds-v2-0-12815785ff8b@posteo.de>
In-Reply-To: <20261204-synology_disk_leds-v2-0-12815785ff8b@posteo.de>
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
 driver-core@lists.linux.dev, Markus Probst <markus.probst@posteo.de>
X-Developer-Signature: v=1; a=openpgp-sha256; l=17014;
 i=markus.probst@posteo.de; h=from:subject:message-id;
 bh=OAPp94fikN6QamgzIeblKrjbWZqfRiQsLGlfGLiN2jg=;
 b=owEBiQJ2/ZANAwAIATR2H/jnrUPSAcsmYgBrErBdWkIRV1OG4lCuO+NXQ8XDJ15TVC2M3wFKg
 CqemSO+ev+JAk8EAAEIADkWIQSCdBjE9KxY53IwxHM0dh/4561D0gUCaxKwXRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQNHYf+OetQ9Iy3A//W4a1JtkTF6rGKwnL/5hyG8JWBqnwwpm
 RRQCwTLa/Fy2uRQmovEDWnQmqkYVcwaJIaWVs1Z6f40K1j8pU8sGRXXReGtd/Igu8IG86iCulrn
 z7nGzr1kKzXj3sJ5eVAMAW+M2qZDWDnC/olfoikDRSrvIBxgSOYMTVdRZoh9KHNNqdhbwL5kv5T
 hpq1RljIqDX/01O7sBIFDSzuVH6im6/f8OGB7iummowhwvBtnukqBnV5/zhuYqgwR6gp5jK/cq1
 fkscbLh1eDT2P6tQEX3ck3CEZsso8/0/ZlB1u2LvO6MnbNydG444V16gFQPbFTAOBLP1ulzzk+0
 OGAWU8WV/C1F1SUg+5i6Xm6jHFAnLfvq8FqWiQehb0TgzeFwv4uHktq20MUvXRgg6+x6Za/dG8b
 dqZ0DlQt/C2ptQLGMwHpM15D2ETQemWtmf9NvL9tQpv2ol92XNC29AJLk8JmnvC8NrE84svKP/4
 5Cu1TzQrYUNQqU+rvwqOr+wXbZautVQt9RzRvzXS63qN3DXb0pZ727chVJ9ZeJW0pPQCMeMiAEm
 An8gCFgws7/hDKti/E6WpafLI0J6GtWRER9Hui8ymXPs7SNUswK8KisnoQCkBEYVe1IWKhnRuGJ
 jZyeeHjBZlzMihrgsja+vArUCkWsYCjIPA54mq9DBandsUSSXWu0=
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
 drivers/leds/leds_synology_disk.rs | 453 +++++++++++++++++++++++++++++++++++++
 4 files changed, 470 insertions(+)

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
index 7ec2c8d78542..f8d543971847 100644
--- a/drivers/leds/Kconfig
+++ b/drivers/leds/Kconfig
@@ -332,6 +332,15 @@ config LEDS_WRAP
 	help
 	  This option enables support for the PCEngines WRAP programmable LEDs.
 
+config LEDS_SYNOLOGY_DISK
+	tristate "LED Support for disk leds used in Synology devices"
+	depends on LEDS_CLASS=y && LEDS_CLASS_MULTICOLOR=y
+	depends on I2C=y
+	depends on RUST
+	help
+	  This option enables support for the led controller for disk leds in
+	  synology devices.
+
 config LEDS_COBALT_QUBE
 	tristate "LED Support for the Cobalt Qube series front LED"
 	depends on LEDS_CLASS
diff --git a/drivers/leds/Makefile b/drivers/leds/Makefile
index 4d4b089156e2..0c53186e819a 100644
--- a/drivers/leds/Makefile
+++ b/drivers/leds/Makefile
@@ -91,6 +91,7 @@ obj-$(CONFIG_LEDS_SC27XX_BLTC)		+= leds-sc27xx-bltc.o
 obj-$(CONFIG_LEDS_ST1202)		+= leds-st1202.o
 obj-$(CONFIG_LEDS_SUN50I_A100)		+= leds-sun50i-a100.o
 obj-$(CONFIG_LEDS_SUNFIRE)		+= leds-sunfire.o
+obj-$(CONFIG_LEDS_SYNOLOGY_DISK)	+= leds_synology_disk.o
 obj-$(CONFIG_LEDS_SYSCON)		+= leds-syscon.o
 obj-$(CONFIG_LEDS_TCA6507)		+= leds-tca6507.o
 obj-$(CONFIG_LEDS_TI_LMU_COMMON)	+= leds-ti-lmu-common.o
diff --git a/drivers/leds/leds_synology_disk.rs b/drivers/leds/leds_synology_disk.rs
new file mode 100644
index 000000000000..6ae60bc89cac
--- /dev/null
+++ b/drivers/leds/leds_synology_disk.rs
@@ -0,0 +1,453 @@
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
+        self,
+        Bound,
+        Core, //
+    },
+    i2c::{
+        self,
+        I2cClient,
+        I2cView, //
+    },
+    io::{
+        register::{
+            Array,
+            RegisterArray,
+            RegisterArrayLoc, //
+        },
+        Io,
+        IoLoc,
+        Region, //
+    },
+    led::{
+        self,
+        MultiColorDevice, //
+    },
+    new_mutex,
+    num::Bounded,
+    of,
+    prelude::*,
+    register,
+    sync::{
+        Arc,
+        Mutex, //
+    },
+};
+
+use zerocopy::{
+    try_transmute,
+    ValidityError, //
+};
+use zerocopy_derive::TryFromBytes;
+
+struct SynologyDiskLedDriver<'bound> {
+    client: &'bound I2cClient<Bound>,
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
+const LEDS_PER_ADDR: usize = 4;
+const LED_ADDRESSES: usize = 6;
+const LED_COUNT: usize = LED_ADDRESSES * LEDS_PER_ADDR;
+
+register! {
+    base: Region<256>;
+
+    MASK: bool @ 0x01;
+
+    DIM0_DELAY: u8 @ 0x02;
+    DIM0_BRIGHTNESS: u8 @ 0x03;
+    DIM1_DELAY: u8 @ 0x04;
+    DIM1_BRIGHTNESS: u8 @ 0x05;
+    Modes(u8)[LED_ADDRESSES] @ 0x06 {
+        1:0 led1 ?=> LedMode;
+        3:2 led2 ?=> LedMode;
+        5:4 led3 ?=> LedMode;
+        7:6 led4 ?=> LedMode;
+    }
+}
+
+#[derive(Copy, Clone, PartialEq, Eq, Debug, TryFromBytes)]
+#[repr(u8)]
+enum LedMode {
+    Off = 0,
+    On = 1,
+    Dim0 = 2,
+    #[expect(dead_code)]
+    Dim1 = 3,
+}
+
+impl TryFrom<Bounded<u8, 2>> for LedMode {
+    type Error = ValidityError<u8, Self>;
+
+    fn try_from(value: Bounded<u8, 2>) -> Result<Self, Self::Error> {
+        try_transmute!(*value)
+    }
+}
+
+impl From<LedMode> for Bounded<u8, 2> {
+    fn from(value: LedMode) -> Self {
+        Self::from_expr(value as u8)
+    }
+}
+
+#[pin_data]
+struct LedAddressData {
+    addr: RegisterArrayLoc<Modes>,
+    #[pin]
+    data: Mutex<Modes>,
+}
+
+#[pin_data]
+struct Led<'bound> {
+    client: &'bound I2cClient<Bound>,
+    subleds: KVec<SubLed>,
+    #[pin]
+    blink: Mutex<bool>,
+}
+
+struct SubLed {
+    addr: Arc<LedAddressData>,
+    id: Bounded<u8, 2>,
+}
+
+kernel::of_device_table! {
+    OF_TABLE,
+    <SynologyDiskLedDriver<'_> as i2c::Driver>::IdInfo,
+    [(of::DeviceId::new(c"synology,disk-leds"), ())]
+}
+
+impl i2c::Driver for SynologyDiskLedDriver<'_> {
+    type IdInfo = ();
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
+        let fwnode = dev.fwnode().ok_or(EINVAL)?;
+
+        let io = idev.smbus_io();
+
+        let addrs = Self::init(&io, dev)?;
+
+        let mut used = [false; LED_COUNT];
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
+                if reg >= LED_COUNT {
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
+                    led::MultiColorSubLed::builder(color)
+                        .initial_intensity(if index == 0 { 1 } else { 0 })
+                        .build(),
+                    GFP_KERNEL,
+                )?;
+                subleds.push(
+                    SubLed {
+                        addr: Arc::clone(&addrs[reg / 4]),
+                        id: Bounded::from_expr((reg % 4) as u8),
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
+            leds.push(
+                KBox::pin_init(
+                    led::DeviceBuilder::new()
+                        .fwnode(Some(child))
+                        .build_multicolor(
+                            dev,
+                            try_pin_init!(Led {
+                                client: idev,
+                                subleds,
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
+        io.try_write(MASK, false)
+            .inspect_err(|err| dev_err!(dev, "Unable to remove led mask: {err:?}\n"))?;
+
+        Ok(SynologyDiskLedDriver {
+            client: idev,
+            _leds: leds,
+        })
+    }
+}
+
+impl SynologyDiskLedDriver<'_> {
+    #[inline]
+    fn init(
+        io: &I2cView<'_, Region<256>>,
+        dev: &device::Device<Bound>,
+    ) -> Result<KVec<Arc<LedAddressData>>> {
+        io.try_write(DIM0_DELAY, 30)
+            .inspect_err(|err| dev_err!(dev, "Unable to set blink delay: {err:?}\n"))?;
+
+        io.try_write(DIM0_BRIGHTNESS, 127)
+            .inspect_err(|err| dev_err!(dev, "Unable to set blink brightness: {err:?}\n"))?;
+
+        let mut addrs = KVec::with_capacity(Modes::SIZE, GFP_KERNEL)?;
+        for index in 0..Modes::SIZE {
+            let addr = Modes::at(index);
+            io.try_write(addr, Modes::zeroed()).inspect_err(|err| {
+                dev_err!(
+                    dev,
+                    "Unable to reset leds at addr {:#2x}: {err:?}\n",
+                    addr.offset()
+                )
+            })?;
+
+            addrs.push_within_capacity(Arc::pin_init(
+                try_pin_init!(LedAddressData {
+                    addr,
+                    data <- new_mutex!(Modes::zeroed()),
+                }),
+                GFP_KERNEL,
+            )?)?;
+        }
+        Ok(addrs)
+    }
+}
+
+impl Drop for SynologyDiskLedDriver<'_> {
+    fn drop(&mut self) {
+        let _ = self
+            .client
+            .smbus_io()
+            .try_write(MASK, true)
+            .inspect_err(|err| dev_err!(self.client.as_ref(), "Unable to set led mask: {err:?}\n"));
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
+        let mut guards = core::array::from_fn::<_, LED_ADDRESSES, _>(|_| None);
+
+        for (subled, subled_info) in self.subleds.iter().zip(self.subleds()) {
+            let (_, goal, _) = guards[subled.addr.addr.index()].get_or_insert_with(|| {
+                let guard = subled.addr.data.lock();
+                (subled.addr.addr, *guard, guard)
+            });
+            let mode = (func)(subled_info);
+
+            *goal = match *subled.id {
+                0 => goal.with_led1(mode),
+                1 => goal.with_led2(mode),
+                2 => goal.with_led3(mode),
+                3 => goal.with_led4(mode),
+                _ => unreachable!(),
+            };
+        }
+
+        let io = self.client.smbus_io();
+        for (addr, goal, mut current) in guards.into_iter().flatten() {
+            if goal != *current {
+                io.try_write(addr, goal).inspect_err(|err| {
+                    dev_err!(
+                        self.client.as_ref(),
+                        "failed to write {:#2x}: {err:?}\n",
+                        addr.offset()
+                    );
+                })?;
+                *current = goal;
+            }
+        }
+        Ok(())
+    }
+}

-- 
2.56.1

