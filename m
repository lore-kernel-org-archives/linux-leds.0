Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400146;
	b=q7AblHpW6wkSTOwbT7Qb7GHjPy1RB8x0S9Yv3zUjkxjO8og1rLMbWtMXIIhs9LmvrNBK
	 070Nf3nrNg9RQvU0uLsp0oDTzpgBIkoE3eQmIFNRqMkObn8MQ+jeqAx6ekrJszGjbYBaV
	 WDYTOmXTLIeR+aAcP4+Pc8dHc1uLYJztRgDEK3+iA0vOn6Sto28QmBCnx/O2u+08FRlJm
	 XFzg2BRCQaM1KYWKsF1Ew3VKYvcr3fQcILADBU9Eu1J5I3f6jVaY7HQY88cq9KViQH+qt
	 HBGh5T4XXKwB2CfQKw/H4L+kfoG6Z17KGMQlGoynmwr1jSMJl+o5ZZJX8x3VV+Nng/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400146;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iUHQcMsWcghISF7URG8EZuAB4ABYHyUEytjCeQmmKNk=;
	b=OkQ7F+y08cKQuhp72EZVDdCZmj90xxPVMltCjICQqbR33EdEvMfk/cfngeVE8u1ypvtu
	 Rm4+n1/v5d+1VTEbKQIKq69ztQibJ4m4pTy2dOXACkHSJrqNDs/G1mGv+X34eqcZwARTR
	 5iH2Lsfug07LZHYLOPT6nggm3APskPJKtd0KZohE/2NHBrvtlOEFdf6itIkVYhVWulf06
	 6rpWfDnG3aSG2OrLdS9/Rm9fN/u3O7vfjyaexJptcUSjGVz/gzMjXTmfFejH5R7IH14kw
	 YIg8+LYPKgK5GVbiuhtCZOkch9oMDUYQ3YvTVtkzaoT9q3qWHJT9u1QcGVwV9cnDIpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=Boiskc5j;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723B5606A32C
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 05:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 723B5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=Boiskc5j
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id E5D623FC19
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 05:49:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797400144;
	bh=iUHQcMsWcghISF7URG8EZuAB4ABYHyUEytjCeQmmKNk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version;
	b=Boiskc5j7m9MlLhpyW0bbrTdQeTBXln6gooveGkp2Sh2DiwEUQE6MyTjTpadhk+fL
	 Kx7HpyDWY2+Tr65CuA+B53pYrroZp+l7LF0uf2n28Bz+d17AfPxaJd1wJM8EeawFi2
	 QJ1usB5c5yQGEjTVLXgeLH6Zq8MZ5Xk77qmQEHHV8R2TZ5167thyysiYa87t9MWe3U
	 WeIHhKCiQhX4gmlCJ25t3kdB+I4MFtdiVD/8u2YWL5XTF+kHXmFdDs658VQ05gZlik
	 el9vvb7KlIiO5XmfinjzTbZZHIog+AsOFa3pXyQl7MKvVuQfZdiHnQtt72/jvtytTs
	 gZNpqs7PPI8bmafrDuNZNTwwkBK6EoQvl6Bm0INYYvDQoyUWA3Jkdddsu+EKdolpTZ
	 sAQptTuBm2qdXLcQlh3/zjIT3BE9QVrAp8hqw244GT2QTPiSfWB0hkFY975qKfs4aD
	 kq6pS3Hb56DIucbG0blUCzlrSv1tKJCODOBYbu/ErkKDbUiW0rnVmsf0ERWeLazOtM
	 QkaVa4wwzLtOBMGfw1QgRT6am9zt14+Oq91qA0+LGEDJXtA6gRuX8C6MuKgJoCXdCw
	 ESkTQTvYDjMTrthxA6I27sG+3ezDIEGxnM0GOC3aq0GNSdj49oNmQGeWheZ9XqXb+/
	 1Ljx3toVAF/ImAf5dC5e94Lc=
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0717e54b0so8985385ad.0
        for <linux-leds@vger.kernel.org>; Tue, 15 Dec 2026 21:49:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400142; x=1798004942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iUHQcMsWcghISF7URG8EZuAB4ABYHyUEytjCeQmmKNk=;
        b=vQA88pEmY9YoWQEZ09tRFoBmeHvDedoXxKyAZsgFEE38boXN3mM2cenb53Ub6DToE+
         kKqDqTV55oQtdXD53bOdN8d8HyWoX1EOdgztQkfTwjuUh74M2wRxq+hUHhRQYrhPbiRk
         Y4NGX+G4TyvDaL6ALHxQ1j2P0P/U6WHQRw1+pD+G2cBy/1vGuhHJRPlBlkk5oQXPdQgo
         vmX0Rk3rhshJ8eI9NyhBWT4EvW9oTxnMJW4uOv1Ys72/bTgdv0fkNehqGoLqEk+1f8Bi
         zveVwBYOE+UUNsjrJk6ohG4/BJy+bJL9I1JqoBmebwFt4Fk6/pWX7A+f/efP17H8SWr/
         9elQ==
X-Forwarded-Encrypted: i=1; AL+hErGhxjYS5h7qPxZC4Qr6ZW21VLlO4GYfpahMBd3ndDHqsvCXF70dn4LwuBuXXQwugGYF/+T7fUbwNNsP@vger.kernel.org
X-Gm-Message-State: AB4q+uFpkK4dJJd1NQsk2bLnQKAOI3LqF709RlQKEtNDLkXc2euJS4x8
	U7NhK6vZaIJedCEU7cmhvMe7DYVcGAu6itCrsndFxY6X2dMvFUPAAqbPhW4Z8ZCatNpme5pWCyz
	fpD/mYHCnZUxDXh/kOF0gd7H3pPtdQaEoiOtOqPzM/NBQvIahazO1qGAMqPmQiLPvu2PgUNwcYn
	wxmz0jS1p6tPYmKg==
X-Gm-Gg: AZFdTZf6sVKRsZqxEaOZOP0evBWRP8iYQjNT82aTdHN5TUtkMxL0dI/UShd3m7E1IRt
	izWydV3Du9bi0a6oyqeOiIiCDElcFhkX7bu0sIzEMUpelDUSAD8iLwnNmT8j5uX9psDGHz+grYP
	DxfPDTGw1H7Dl8XWVrOh1cKxoaHgQjK+1P6/th7mrbyYtioEkd207EsyvSnoIn49k7dnBAm5gsC
	nay3sASvCFZVhUSvfzyNWNbj/9UWYpvzZgclg64KrLo7MgzlsIIlP5uukYpfZedWtHooMY2135h
	kvMgw0rAgjWiscN486E5oUyOzHzQmZSZ6PYd07CW4SQS++SVOmaY8QWp78hhHKo0gJCEua64fuD
	vPsdSx7S95ukC4BlLZ6DJ2ecwtvVrHMzc4r5RaKxWIByLuzmh6T/RtHRBZAetcH2jxIxT90G+rw
	Nz6V5mXmOkWZj3Wm90G3ZDNWikNG7I
X-Received: by 2002:a17:903:3e0a:b0:2ed:2b43:483c with SMTP id d9443c01a7336-2f52130abe8mr9027955ad.38.1797400142123;
        Tue, 15 Dec 2026 21:49:02 -0800 (PST)
X-Received: by 2002:a17:903:3e0a:b0:2ed:2b43:483c with SMTP id d9443c01a7336-2f52130abe8mr9027855ad.38.1797400141636;
        Tue, 15 Dec 2026 21:49:01 -0800 (PST)
Received: from localhost.localdomain ([2001:67c:1560:8007::aac:c1a2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f51ba87aa0sm13409145ad.76.2026.12.15.21.48.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:49:01 -0800 (PST)
From: Chris Chiu <chris.chiu@canonical.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	Chris Chiu <chris.chiu@canonical.com>
Subject: [PATCH v4 3/3] ASoC: rt712-sdca: register mute and mic mute LEDs
Date: Wed, 16 Dec 2026 13:47:12 +0800
Message-ID: <20261216054712.178992-4-chris.chiu@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216054712.178992-1-chris.chiu@canonical.com>
References: <20261216054712.178992-1-chris.chiu@canonical.com>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Some laptops wire the mute and mic mute LEDs to GPIO3 and GPIO4 of the
RT712. The codec already exports these pins as a gpiochip, but nothing
registers LED class devices for them.

Read the board specific LED configuration from the SDCA function
expansion node (mipi-sdca-function-expansion-subproperties) of the
codec. The DisCo and SDCA tables describe the codec functions but
cannot express this board wiring, so it comes from ACPI _DSD (or DT)
vendor properties:

  realtek,speaker-mute-led-pin    RT712 GPIO number (3 or 4)
  realtek,mic-mute-led-pin        RT712 GPIO number (3 or 4)
  realtek,mute-led-active-low     optional, the LEDs are lit by driving
                                  the GPIO low

Register a "platform::mute" and a "platform::micmute" LED class device
with the audio-mute and audio-micmute default triggers. The ALSA
control LED layer (snd-ctl-led) drives these triggers when a mixer
control with the SPK_LED/MIC_LED access flag changes state; the flag
is set by the SOF topology (led_ctl tokens) or by attaching a control
through the ctl-led sysfs interface.

An LED is only registered when its property is present, so machines
that do not describe these LEDs are not affected. A failure to register
an LED does not fail the codec probe. Both LEDs cannot share a GPIO.

The LEDs claim their GPIO lines from the codec's gpiochip with
gpiochip_request_own_desc() when they are registered, so other consumers
get -EBUSY, and are driven through gpiolib, which also handles the
active-low polarity. The requested brightness is kept by the driver. It
is applied when the codec is initialized, and the pins are configured
again from a work item after the codec was reset, or after a system
resume that could not apply a change. The LED callbacks resume the codec
before taking led_lock and are serialized with the codec initialization
and unattach by that lock. The work is cancelled before the system
suspends. The LED class devices are unregistered from the SoundWire
remove callback before runtime PM is disabled, so the LEDs are turned
off while the codec is still accessible.

Select LEDS_CLASS and SND_CTL_LED when GPIOLIB is enabled so the LED
class and the audio-mute/audio-micmute triggers are available whenever
the LEDs can be used.

Signed-off-by: Chris Chiu <chris.chiu@canonical.com>
---
v3 -> v4:
 - Claim the GPIOs when the LEDs are registered
 - Resume before taking led_lock; hold led_lock in rt712_sdca_io_init()
   and when clearing hw_init on unattach
 - Drop LED_CORE_SUSPENDRESUME; cancel the work on system suspend and
   restore pending LED changes on resume
 - Only restore the LEDs that need it, schedule the work only if LEDs
   are registered
 - Use dev_name() of the LED instead of cdev.name
 - Make the file-local helpers static

v2 -> v3:
 - Claim the GPIOs with gpiochip_request_own_desc() and use gpiod_*()
 - Non-devm LED registration, unregistered in the SoundWire remove
   callback before runtime PM is disabled; drop hw_init clearing
 - Driver side brightness under led_lock, restored from a work item
 - Parse realtek,mute-led-active-low as an integer if it has a value
 - READ_ONCE()/WRITE_ONCE() for hw_init
 - Select LEDS_CLASS/SND_CTL_LED only if GPIOLIB

v1 -> v2:
 - Check the properties with fwnode_property_present()
 - select LEDS_CLASS and SND_CTL_LED
 - Program the GPIO output level before enabling the pin as an output
 - Reject both LEDs being assigned to the same GPIO

 sound/soc/codecs/Kconfig          |   2 +
 sound/soc/codecs/rt712-sdca-sdw.c |  14 +-
 sound/soc/codecs/rt712-sdca.c     | 317 +++++++++++++++++++++++++++++-
 sound/soc/codecs/rt712-sdca.h     |  21 ++
 4 files changed, 348 insertions(+), 6 deletions(-)

diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
index bc3f6a51cf7d..a61f8f35d736 100644
--- a/sound/soc/codecs/Kconfig
+++ b/sound/soc/codecs/Kconfig
@@ -2012,6 +2012,8 @@ config SND_SOC_RT711_SDCA_SDW
 config SND_SOC_RT712_SDCA_SDW
 	tristate "Realtek RT712 SDCA Codec - SDW"
 	depends on SOUNDWIRE
+	select LEDS_CLASS if GPIOLIB
+	select SND_CTL_LED if GPIOLIB
 	select REGMAP_SOUNDWIRE
 	select REGMAP_SOUNDWIRE_MBQ
 
diff --git a/sound/soc/codecs/rt712-sdca-sdw.c b/sound/soc/codecs/rt712-sdca-sdw.c
index 9b445e50e9eb..9cfe482e870b 100644
--- a/sound/soc/codecs/rt712-sdca-sdw.c
+++ b/sound/soc/codecs/rt712-sdca-sdw.c
@@ -166,8 +166,11 @@ static int rt712_sdca_update_status(struct sdw_slave *slave,
 {
 	struct rt712_sdca_priv *rt712 = dev_get_drvdata(&slave->dev);
 
-	if (status == SDW_SLAVE_UNATTACHED)
-		rt712->hw_init = false;
+	if (status == SDW_SLAVE_UNATTACHED) {
+		/* Wait for the LED callbacks that are using the codec */
+		scoped_guard(mutex, &rt712->led_lock)
+			WRITE_ONCE(rt712->hw_init, false);
+	}
 
 	if (status == SDW_SLAVE_ATTACHED) {
 		if (rt712->hs_jack) {
@@ -389,6 +392,9 @@ static void rt712_sdca_sdw_remove(struct sdw_slave *slave)
 	cancel_delayed_work_sync(&rt712->jack_detect_work);
 	cancel_delayed_work_sync(&rt712->jack_btn_check_work);
 
+	/* Turn the LEDs off while runtime PM and the codec are still usable */
+	rt712_sdca_leds_remove(rt712);
+
 	pm_runtime_disable(&slave->dev);
 
 	mutex_destroy(&rt712->calibrate_mutex);
@@ -426,6 +432,8 @@ static int rt712_sdca_dev_system_suspend(struct device *dev)
 	struct sdw_slave *slave = dev_to_sdw_dev(dev);
 	int ret1, ret2;
 
+	rt712_sdca_leds_suspend(rt712_sdca);
+
 	if (!rt712_sdca->hw_init)
 		return 0;
 
@@ -494,6 +502,8 @@ static int rt712_sdca_dev_resume(struct device *dev)
 		return ret;
 	}
 
+	rt712_sdca_leds_resume(rt712);
+
 	return 0;
 }
 
diff --git a/sound/soc/codecs/rt712-sdca.c b/sound/soc/codecs/rt712-sdca.c
index cc96d554deb4..f7043a9a667c 100644
--- a/sound/soc/codecs/rt712-sdca.c
+++ b/sound/soc/codecs/rt712-sdca.c
@@ -13,10 +13,14 @@
 #include <linux/init.h>
 #include <sound/initval.h>
 #include <sound/jack.h>
+#include <linux/gpio/consumer.h>
+#include <linux/gpio/machine.h>
 #include <linux/kernel.h>
+#include <linux/leds.h>
 #include <linux/module.h>
 #include <linux/moduleparam.h>
 #include <linux/pm_runtime.h>
+#include <linux/property.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
 #include <sound/sdca.h>
@@ -261,6 +265,296 @@ static int rt712_sdca_gpio_init(struct rt712_sdca_priv *rt712)
 	return ret;
 }
 
+#if IS_ENABLED(CONFIG_GPIOLIB) && IS_REACHABLE(CONFIG_LEDS_CLASS)
+/*
+ * Program the LED GPIO. Must be called with led_lock held and with a runtime
+ * PM reference, after checking that the codec is initialized.
+ */
+static int rt712_sdca_led_sync(struct rt712_sdca_led *led)
+{
+	int value = !!led->brightness;
+	int ret;
+
+	/* The pin is only an output once the codec was (re-)initialized and configured */
+	if (led->configured)
+		ret = gpiod_set_value_cansleep(led->desc, value);
+	else
+		ret = gpiod_direction_output(led->desc, value);
+
+	led->configured = !ret;
+
+	return ret;
+}
+
+static int rt712_sdca_led_set(struct led_classdev *cdev, enum led_brightness brightness)
+{
+	struct rt712_sdca_led *led = container_of(cdev, struct rt712_sdca_led, cdev);
+	struct rt712_sdca_priv *rt712 = led->rt712;
+	struct device *dev = &rt712->slave->dev;
+	int ret = 0, pm = -ENODEV;
+
+	/*
+	 * Resume before taking led_lock, which rt712_sdca_io_init() holds
+	 * while the resume may be waiting for it.
+	 */
+	if (READ_ONCE(rt712->hw_init))
+		pm = pm_runtime_resume_and_get(dev);
+
+	mutex_lock(&rt712->led_lock);
+
+	/* Remembered and applied once the codec is initialized */
+	led->brightness = brightness;
+
+	if (pm < 0 || !READ_ONCE(rt712->hw_init))
+		led->configured = false;
+	else
+		ret = rt712_sdca_led_sync(led);
+
+	mutex_unlock(&rt712->led_lock);
+
+	if (!pm) {
+		pm_runtime_mark_last_busy(dev);
+		pm_runtime_put_autosuspend(dev);
+	}
+
+	return ret;
+}
+
+/* Restore the LEDs the codec lost, e.g. after a reset or a system resume */
+static void rt712_sdca_led_work(struct work_struct *work)
+{
+	struct rt712_sdca_priv *rt712 = container_of(work, struct rt712_sdca_priv, led_work);
+	struct device *dev = &rt712->slave->dev;
+	struct rt712_sdca_led *leds[] = { &rt712->mute_led, &rt712->micmute_led };
+	int i, ret, pm;
+
+	if (!READ_ONCE(rt712->hw_init))
+		return;
+
+	pm = pm_runtime_resume_and_get(dev);
+
+	mutex_lock(&rt712->led_lock);
+
+	for (i = 0; i < ARRAY_SIZE(leds); i++) {
+		if (!leds[i]->rt712 || leds[i]->configured)
+			continue;
+
+		/* The next initialization or resume restores it if the codec is gone */
+		if (pm < 0 || !READ_ONCE(rt712->hw_init))
+			break;
+
+		ret = rt712_sdca_led_sync(leds[i]);
+		if (ret)
+			dev_err(dev, "Failed to restore %s: %d\n",
+				dev_name(leds[i]->cdev.dev), ret);
+	}
+
+	mutex_unlock(&rt712->led_lock);
+
+	if (!pm) {
+		pm_runtime_mark_last_busy(dev);
+		pm_runtime_put_autosuspend(dev);
+	}
+}
+
+static bool rt712_sdca_led_active_low(struct fwnode_handle *fwnode)
+{
+	const char *prop = "realtek,mute-led-active-low";
+	u32 val;
+
+	if (!fwnode_property_present(fwnode, prop))
+		return false;
+
+	/* ACPI _DSD may encode false as integer 0; a valueless DT property means true */
+	if (fwnode_property_read_u32(fwnode, prop, &val))
+		return true;
+
+	return !!val;
+}
+
+static int rt712_sdca_led_register(struct rt712_sdca_priv *rt712, struct rt712_sdca_led *led,
+				   struct fwnode_handle *fwnode, const char *prop,
+				   const char *label, const char *trigger, bool active_low)
+{
+	struct rt712_sdca_led *other;
+	struct device *dev = &rt712->slave->dev;
+	struct led_init_data init_data = {
+		.devicename = "platform",
+		.default_label = label,
+	};
+	struct gpio_desc *desc;
+	unsigned int offset;
+	u32 pin;
+	int ret;
+
+	if (!fwnode_property_present(fwnode, prop))
+		return -ENOENT;
+
+	ret = fwnode_property_read_u32(fwnode, prop, &pin);
+	if (ret)
+		return ret;
+
+	if (pin < RT712_GPIO_FIRST_PIN || pin - RT712_GPIO_FIRST_PIN >= rt712->gpio_chip.ngpio)
+		return dev_err_probe(dev, -EINVAL, "%s: unsupported GPIO %u\n", prop, pin);
+
+	offset = pin - RT712_GPIO_FIRST_PIN;
+
+	other = led == &rt712->mute_led ? &rt712->micmute_led : &rt712->mute_led;
+	if (other->rt712 && other->offset == offset)
+		return dev_err_probe(dev, -EBUSY, "%s: GPIO %u already used by the other LED\n",
+				     prop, pin);
+
+	/* Claim the line now so that no other consumer can take it */
+	desc = gpiochip_request_own_desc(&rt712->gpio_chip, offset, trigger,
+					 active_low ? GPIO_ACTIVE_LOW : GPIO_ACTIVE_HIGH,
+					 GPIOD_ASIS);
+	if (IS_ERR(desc))
+		return dev_err_probe(dev, PTR_ERR(desc), "%s: failed to request GPIO %u\n",
+				     prop, pin);
+
+	led->desc = desc;
+	led->offset = offset;
+	led->active_low = active_low;
+	led->cdev.max_brightness = 1;
+	led->cdev.brightness_set_blocking = rt712_sdca_led_set;
+	led->cdev.default_trigger = trigger;
+
+	/* The work and the brightness callback only use the LED once led->rt712 is set */
+	scoped_guard(mutex, &rt712->led_lock)
+		led->rt712 = rt712;
+
+	ret = led_classdev_register_ext(dev, &led->cdev, &init_data);
+	if (ret) {
+		scoped_guard(mutex, &rt712->led_lock)
+			led->rt712 = NULL;
+		gpiochip_free_own_desc(desc);
+		led->desc = NULL;
+	}
+
+	return ret;
+}
+
+/* Look for the LED GPIOs in the SDCA function expansion node */
+static void rt712_sdca_leds_register(struct rt712_sdca_priv *rt712)
+{
+	struct device *dev = &rt712->slave->dev;
+	bool mute_done = false, micmute_done = false;
+	bool active_low;
+	int ret;
+
+	device_for_each_child_node_scoped(dev, function) {
+		struct fwnode_handle *ext __free(fwnode_handle) =
+			fwnode_get_named_child_node(function,
+						    "mipi-sdca-function-expansion-subproperties");
+		if (!ext)
+			continue;
+
+		active_low = rt712_sdca_led_active_low(ext);
+
+		if (!mute_done) {
+			ret = rt712_sdca_led_register(rt712, &rt712->mute_led, ext,
+						      "realtek,speaker-mute-led-pin",
+						      ":" LED_FUNCTION_MUTE, "audio-mute",
+						      active_low);
+			if (ret != -ENOENT) {
+				if (ret)
+					dev_err(dev, "Failed to register speaker mute LED: %d\n",
+						ret);
+				mute_done = true;
+			}
+		}
+
+		if (!micmute_done) {
+			ret = rt712_sdca_led_register(rt712, &rt712->micmute_led, ext,
+						      "realtek,mic-mute-led-pin",
+						      ":" LED_FUNCTION_MICMUTE, "audio-micmute",
+						      active_low);
+			if (ret != -ENOENT) {
+				if (ret)
+					dev_err(dev, "Failed to register mic mute LED: %d\n",
+						ret);
+				micmute_done = true;
+			}
+		}
+
+		if (mute_done && micmute_done)
+			break;
+	}
+}
+
+static void rt712_sdca_led_remove(struct rt712_sdca_priv *rt712, struct rt712_sdca_led *led)
+{
+	struct gpio_desc *desc;
+
+	if (!led->rt712)
+		return;
+
+	/* This turns the LED off while the codec and runtime PM are still usable */
+	led_classdev_unregister(&led->cdev);
+
+	scoped_guard(mutex, &rt712->led_lock) {
+		desc = led->desc;
+		led->desc = NULL;
+		led->rt712 = NULL;
+	}
+
+	gpiochip_free_own_desc(desc);
+}
+
+static void rt712_sdca_leds_init(struct rt712_sdca_priv *rt712)
+{
+	INIT_WORK(&rt712->led_work, rt712_sdca_led_work);
+}
+
+/* The codec was reset: the pins need to be configured again. Called with led_lock held. */
+static void rt712_sdca_leds_apply(struct rt712_sdca_priv *rt712)
+{
+	bool found = false;
+
+	if (rt712->mute_led.rt712) {
+		rt712->mute_led.configured = false;
+		found = true;
+	}
+	if (rt712->micmute_led.rt712) {
+		rt712->micmute_led.configured = false;
+		found = true;
+	}
+
+	if (found)
+		schedule_work(&rt712->led_work);
+}
+
+void rt712_sdca_leds_suspend(struct rt712_sdca_priv *rt712)
+{
+	/* The work runs runtime PM and must not run while the system suspends */
+	cancel_work_sync(&rt712->led_work);
+}
+
+void rt712_sdca_leds_resume(struct rt712_sdca_priv *rt712)
+{
+	/* Restore the LED changes that could not be applied during the system sleep */
+	guard(mutex)(&rt712->led_lock);
+
+	if ((rt712->mute_led.rt712 && !rt712->mute_led.configured) ||
+	    (rt712->micmute_led.rt712 && !rt712->micmute_led.configured))
+		schedule_work(&rt712->led_work);
+}
+
+void rt712_sdca_leds_remove(struct rt712_sdca_priv *rt712)
+{
+	rt712_sdca_led_remove(rt712, &rt712->mute_led);
+	rt712_sdca_led_remove(rt712, &rt712->micmute_led);
+	cancel_work_sync(&rt712->led_work);
+}
+#else
+static void rt712_sdca_leds_init(struct rt712_sdca_priv *rt712) {}
+static void rt712_sdca_leds_register(struct rt712_sdca_priv *rt712) {}
+static void rt712_sdca_leds_apply(struct rt712_sdca_priv *rt712) {}
+void rt712_sdca_leds_suspend(struct rt712_sdca_priv *rt712) {}
+void rt712_sdca_leds_resume(struct rt712_sdca_priv *rt712) {}
+void rt712_sdca_leds_remove(struct rt712_sdca_priv *rt712) {}
+#endif
+
 static int rt712_sdca_calibration(struct rt712_sdca_priv *rt712)
 {
 	unsigned int val, loop_rc = 0, loop_dc = 0;
@@ -1866,6 +2160,7 @@ int rt712_sdca_init(struct device *dev, struct regmap *regmap,
 			struct regmap *mbq_regmap, struct sdw_slave *slave)
 {
 	struct rt712_sdca_priv *rt712;
+	bool gpio_ok = false;
 	int ret;
 
 	rt712 = devm_kzalloc_obj(dev, *rt712);
@@ -1886,15 +2181,20 @@ int rt712_sdca_init(struct device *dev, struct regmap *regmap,
 	INIT_DELAYED_WORK(&rt712->jack_detect_work, rt712_sdca_jack_detect_handler);
 	INIT_DELAYED_WORK(&rt712->jack_btn_check_work, rt712_sdca_btn_check_handler);
 
-	/* initialize GPIOs */
+	/* initialize GPIOs and the LEDs wired to them */
+	ret = devm_mutex_init(dev, &rt712->led_lock);
+	if (ret)
+		return ret;
+	rt712_sdca_leds_init(rt712);
+
 	if (IS_ENABLED(CONFIG_GPIOLIB))
-		rt712_sdca_gpio_init(rt712);
+		gpio_ok = !rt712_sdca_gpio_init(rt712);
 
 	/*
 	 * Mark hw_init to false
 	 * HW init will be performed when device reports present
 	 */
-	rt712->hw_init = false;
+	WRITE_ONCE(rt712->hw_init, false);
 	rt712->first_hw_init = false;
 	rt712->fu0f_dapm_mute = true;
 	rt712->fu0f_mixer_l_mute = rt712->fu0f_mixer_r_mute = true;
@@ -1942,6 +2242,10 @@ int rt712_sdca_init(struct device *dev, struct regmap *regmap,
 	 * fail with -EACCESS because of race conditions between card creation and enumeration
 	 */
 
+	/* Last step: nothing after this can fail and leave the LEDs registered */
+	if (gpio_ok)
+		rt712_sdca_leds_register(rt712);
+
 	dev_dbg(dev, "%s\n", __func__);
 
 	return 0;
@@ -2102,6 +2406,9 @@ int rt712_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 	if (rt712->hw_init)
 		return 0;
 
+	/* Keep the LED callbacks away from the codec while it is initialized */
+	guard(mutex)(&rt712->led_lock);
+
 	regcache_cache_only(rt712->regmap, false);
 	regcache_cache_only(rt712->mbq_regmap, false);
 	if (rt712->first_hw_init) {
@@ -2162,7 +2469,9 @@ int rt712_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 		rt712->first_hw_init = true;
 
 	/* Mark Slave initialization complete */
-	rt712->hw_init = true;
+	WRITE_ONCE(rt712->hw_init, true);
+
+	rt712_sdca_leds_apply(rt712);
 
 	dev_dbg(&slave->dev, "%s hw_init complete\n", __func__);
 
diff --git a/sound/soc/codecs/rt712-sdca.h b/sound/soc/codecs/rt712-sdca.h
index 80c50bf2dc90..5969805c0d78 100644
--- a/sound/soc/codecs/rt712-sdca.h
+++ b/sound/soc/codecs/rt712-sdca.h
@@ -15,6 +15,19 @@
 #include <sound/soc.h>
 #include <linux/workqueue.h>
 #include <linux/gpio/driver.h>
+#include <linux/leds.h>
+
+struct rt712_sdca_priv;
+
+struct rt712_sdca_led {
+	struct led_classdev cdev;
+	struct rt712_sdca_priv *rt712;
+	struct gpio_desc *desc;
+	enum led_brightness brightness;
+	unsigned int offset;
+	bool active_low;
+	bool configured;
+};
 
 struct  rt712_sdca_priv {
 	struct regmap *regmap;
@@ -48,6 +61,10 @@ struct  rt712_sdca_priv {
 	bool fu05_mixer_r_mute;
 	struct gpio_chip gpio_chip;
 	struct mutex gc_lock;
+	struct rt712_sdca_led mute_led;
+	struct rt712_sdca_led micmute_led;
+	struct mutex led_lock; /* LED GPIO access vs codec (re-)init */
+	struct work_struct led_work;
 };
 
 struct rt712_dmic_kctrl_priv {
@@ -117,6 +134,7 @@ struct rt712_dmic_kctrl_priv {
 #define RT712_HDA_LEGACY_MUX_CTL0			0x00
 #define RT712_HDA_LEGACY_CONFIG_CTL0			0x06
 #define RT712_HDA_LEGACY_RESET_CTL			0x08
+#define RT712_GPIO_FIRST_PIN				3
 #define RT712_HDA_GPIO_EN_CTL				0x09
 #define RT712_HDA_GPIO_DIRECTION_CTL			0x0a
 #define RT712_HDA_GPIO_SET_CTL				0x0b
@@ -279,6 +297,9 @@ enum {
 
 
 int rt712_sdca_io_init(struct device *dev, struct sdw_slave *slave);
+void rt712_sdca_leds_suspend(struct rt712_sdca_priv *rt712);
+void rt712_sdca_leds_resume(struct rt712_sdca_priv *rt712);
+void rt712_sdca_leds_remove(struct rt712_sdca_priv *rt712);
 int rt712_sdca_init(struct device *dev, struct regmap *regmap,
 			struct regmap *mbq_regmap, struct sdw_slave *slave);
 
-- 
2.43.0

