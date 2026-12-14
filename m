Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230918;
	b=wvGVxi6wqybvCWmRTeNUvfAsp76Lh5yFd2yUg5B3LuVMmBYR1l1dbC+QhybfgvSeq7l9
	 s+nAc1JLId/umpSZrarKY0iNg3vugIwPaByNEowgNstpQK4RKje3nSu4E58/uiasRPyGy
	 f0vVox9novDcicK98xEMIG7DG1V3xjBhlouxjaFJx898R9aowvr2yZItNpjNoNY1H+PWo
	 ldUvKft3I/VdEZhIZHI8hbq2+WX3XPWF8FQMogu06a8eg6LkwlgIFpbq5UR3Ft3CdXXOq
	 QRtciAqz054iHp6M9a6zOxyPmWcdzGjtereWBAUmmuy9kx36TuLb+QivhKiDRWZ/nig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230918;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Oq2FHuKNxvsl3lUMLQuiIJDd3dhCBPjUeeiQHnCVi94=;
	b=Ne4+NkH58vbayK2begliWJOmz1XsVagTg3cfyS5brE5rMarPQbaOap6h+lw0WaH8rxzJ
	 PbHPpt3PVT9hOLSfmBrZLnyPhl6azwCPOu6Et4hbjMumk9OULIA+jCbDb/xCPq8kJUWte
	 eXwR8OewuHHvPIgxtrO6xnzcARgp9lp6+O6xFXwNMKuMiZyvWUW2Q4uDRYF/QE47qXO5r
	 t/7xpT1uoHJH8m2Nim+K/eR/WTH1pqEgR/cjTRFcKycGG/1lwqUNaD5P0wodCPjXW/qss
	 CEJjlkmuCKvPhVCdPnSvFYNg/OYNm8Li9sRnyZV4Cz8CQ2w6C2TWLvQm5slhJN/+49Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=sVB2z2ks;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8731D606A688
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 06:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8731D606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=sVB2z2ks
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id D381C3F33E
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 06:48:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797230916;
	bh=Oq2FHuKNxvsl3lUMLQuiIJDd3dhCBPjUeeiQHnCVi94=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version;
	b=sVB2z2ks5weh0ENK0DhEPjAYXBYu/2Ocn0TZCejVlIWJsonIYnva9jpLuG6ASJc+w
	 5fKyk6K+7xNeWFUhjU2yPS7+YPS6rPeZK4BfmLTzF187h7Nk7MqXQf1vHpXnmLda3q
	 yFUY/kWH0eRy60Bum1D9B5IUcXD5vO9okx2cVlLbSN9J7MELLRWCmNA10Mrt82+F0m
	 ijStecnmBX4BAlPEQMm1fIBREFV+TnegULe4bY92HmTp7uoGwxpUHzF5WUitufsN4X
	 0WVNFGL85/Izfjm33XsVenI8Ogg6rW6FR1rZpUfuQSEEe4OnrPAeRjo+2Kp3AHXphX
	 Ru4EPpp1J+h+iNDhCDGBbPzRkBj3CASxbYXZAVaMpvYJ5FpdMSiJ1FAJvNU3S3JYsF
	 3WqAEMkG7cuYYNxzZrfmc2Bediwj/yDEXXLE4M7WPWlpoXrMXkcau6NYFP5lZ0XWnL
	 MITtntweZCWQwS2p9vDaRAjQaBSdAngt49rgDB4vVLkzckEzRk0PhM5mPOGyiU//+Q
	 lYhIDYjwcsjhQWmsKAp7FMpIGsqnK+IQIlT9sumL39gKdcYLFwB/VZW0FSORPLp+f+
	 zrKP00XE9/17GuPbJ7eiJY71pohtkGnRHucNnoiOA/96VbR0gKcFE1W9Z92SIJLSAY
	 lEwhA43YedMjikD7yGafyZyI=
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso3562319a91.3
        for <linux-leds@vger.kernel.org>; Sun, 13 Dec 2026 22:48:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797230914; x=1797835714;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oq2FHuKNxvsl3lUMLQuiIJDd3dhCBPjUeeiQHnCVi94=;
        b=2H632+Bt0n9/C3342m5A71M12ZLMdfZ2UQBcOKS9iR6gn8TBmP07J7/JpvRlq/UA//
         pIrQoI8LI9/wYuGzwXDTWF1joJaADJFHxpavtbjLbdDhy5eWO4du0bkQAlDTZt8cHRMI
         gTa9YX31OHf/orF6PvfVc4plgOwzlsgG0M5Vc3evDipD/YlM/HmM1qHWYEwBH2O1cRVJ
         WIHJfTkCCO6lVczCUGsuJe6452zBGgkPPkpWrRIJvBstyZRpW/AGuiqx5S2YH5fOjV8K
         1XpUDBVzuJWCImN9H65yAjBJNWtQMU4gw6JZDDkpGtd1hNIzFs0hdMvm4GzXqY+M9vS4
         UuuA==
X-Forwarded-Encrypted: i=1; AL+hErHHXMIh2VOiWQYC7zOBpVxIzTElvxbabfGFZdKxEsKEelDdRm4Dpbg69cn9kpuJoWO5BYcrAfNnXL2W@vger.kernel.org
X-Gm-Message-State: AB4q+uHRIviRQw26MlpMznaxFVr0He5s4IizIuHiMn/iWkfM7MO8FbEu
	JMkFWHyrOz03cQgeRGQ1bWB620raeosjURpxa9Sxu6cKqesheqTId5Xc/vC9lyI6wkBUDsWSBY2
	vbnJ1a1mZCotvroaLr1XsJN2EEKwPixksHMeApbCodZ7RoLxIQdDgHk5fevsLFlfVqd+Cd7roI9
	oLSEHJv3NEo47Rfw==
X-Gm-Gg: AZFdTZdfJpneaHwBSJ+VBgK6iLxdKewB4MZu3jfosrXcCeFNASKFPDdwacwqBF5TGSi
	4dnaeFBrCcWjOOl1sdyh3wPWT8dZ85XIEezJ04cWpcp58WiJMUVIQkoMXaS63Vuzf9Izl9XBPFJ
	dwDN1XbYpHXJFqe2qsklDdo85ULZKuk/DMUvTootwXO5/BMTAVjZxrNCJNKJdErdy2fF0mSGUuH
	VY/jO6uSAACWp7jYSW0EgawmoNt9Z2IbIk+dCZ8xDO033WKwTRH19n/5c+lLp8GXUFMTucxIyp+
	NeHeUSXitWH4cVlprkPPiyOcypaQioj9X5xb0STdfO2LkX90fvRJh6cH2I5zSfP7aOZk7BJvUgb
	WwaPx7dVesyCgBTnYJSJKOaDL9+LayEUzRkfwg1h+F/mEfuAddtvujvPymbuNKSdQVdCQKgoXg4
	mVtyGSUoWwlYCnCZvhAU83lUg8I6dxjJSmcP1PTV4mxoXM0MexCeM=
X-Received: by 2002:a17:90b:5246:b0:3b3:b453:2453 with SMTP id 98e67ed59e1d1-3b8ea018310mr3841811a91.37.1797230914055;
        Sun, 13 Dec 2026 22:48:34 -0800 (PST)
X-Received: by 2002:a17:90b:5246:b0:3b3:b453:2453 with SMTP id 98e67ed59e1d1-3b8ea018310mr3841803a91.37.1797230913566;
        Sun, 13 Dec 2026 22:48:33 -0800 (PST)
Received: from localhost.. (118-163-61-247.hinet-ip.hinet.net. [118.163.61.247])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm16002936a91.9.2026.12.13.22.48.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:48:33 -0800 (PST)
From: Chris Chiu <chris.chiu@canonical.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	Chris Chiu <chris.chiu@canonical.com>
Subject: [PATCH v3 3/3] ASoC: rt712-sdca: register mute and mic mute LEDs
Date: Mon, 14 Dec 2026 14:46:49 +0800
Message-ID: <20261214064649.3158533-4-chris.chiu@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214064649.3158533-1-chris.chiu@canonical.com>
References: <20261214064649.3158533-1-chris.chiu@canonical.com>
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
gpiochip_request_own_desc(), so other consumers get -EBUSY, and are
driven through gpiolib, which also handles the active-low polarity. The
brightness requested while the codec is not initialized is remembered by
the driver and restored from a work item once the initialization is
done, which also restores the LEDs after a link detach or suspend/resume.
The LED class devices are unregistered from the SoundWire remove
callback before runtime PM is disabled, so the LEDs are turned off while
the codec is still accessible.

Select LEDS_CLASS and SND_CTL_LED when GPIOLIB is enabled so the LED
class and the audio-mute/audio-micmute triggers are available whenever
the LEDs can be used.

Signed-off-by: Chris Chiu <chris.chiu@canonical.com>
---
v2 -> v3:
 - Claim the GPIOs with gpiochip_request_own_desc() and use gpiod_*()
 - Non-devm LED registration, unregistered in the SoundWire remove
   callback before runtime PM is disabled; drop hw_init clearing
 - Driver side brightness under led_lock, restored from a work item
   after (re-)initialization; set LED_CORE_SUSPENDRESUME
 - Parse realtek,mute-led-active-low as an integer if it has a value
 - READ_ONCE()/WRITE_ONCE() for hw_init
 - Select LEDS_CLASS/SND_CTL_LED only if GPIOLIB

v1 -> v2:
 - Check the properties with fwnode_property_present()
 - select LEDS_CLASS and SND_CTL_LED
 - Program the GPIO output level before enabling the pin as an output
 - Reject both LEDs being assigned to the same GPIO

 sound/soc/codecs/Kconfig          |   2 +
 sound/soc/codecs/rt712-sdca-sdw.c |   5 +-
 sound/soc/codecs/rt712-sdca.c     | 246 +++++++++++++++++++++++++++++-
 sound/soc/codecs/rt712-sdca.h     |  21 +++
 4 files changed, 269 insertions(+), 5 deletions(-)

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
index 9b445e50e9eb..4c62bc43f2e5 100644
--- a/sound/soc/codecs/rt712-sdca-sdw.c
+++ b/sound/soc/codecs/rt712-sdca-sdw.c
@@ -167,7 +167,7 @@ static int rt712_sdca_update_status(struct sdw_slave *slave,
 	struct rt712_sdca_priv *rt712 = dev_get_drvdata(&slave->dev);
 
 	if (status == SDW_SLAVE_UNATTACHED)
-		rt712->hw_init = false;
+		WRITE_ONCE(rt712->hw_init, false);
 
 	if (status == SDW_SLAVE_ATTACHED) {
 		if (rt712->hs_jack) {
@@ -389,6 +389,9 @@ static void rt712_sdca_sdw_remove(struct sdw_slave *slave)
 	cancel_delayed_work_sync(&rt712->jack_detect_work);
 	cancel_delayed_work_sync(&rt712->jack_btn_check_work);
 
+	/* Turn the LEDs off while runtime PM and the codec are still usable */
+	rt712_sdca_leds_remove(rt712);
+
 	pm_runtime_disable(&slave->dev);
 
 	mutex_destroy(&rt712->calibrate_mutex);
diff --git a/sound/soc/codecs/rt712-sdca.c b/sound/soc/codecs/rt712-sdca.c
index 9e56adc538a7..7e1914f8ae87 100644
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
@@ -264,6 +268,229 @@ static int rt712_sdca_gpio_init(struct rt712_sdca_priv *rt712)
 	return ret;
 }
 
+#if IS_ENABLED(CONFIG_GPIOLIB) && IS_REACHABLE(CONFIG_LEDS_CLASS)
+/* Must be called with led_lock held and the codec initialized */
+static int rt712_sdca_led_sync(struct rt712_sdca_led *led, bool replay)
+{
+	struct rt712_sdca_priv *rt712 = led->rt712;
+	int value = !!led->brightness;
+	struct gpio_desc *desc;
+	int ret;
+
+	if (!led->desc) {
+		desc = gpiochip_request_own_desc(&rt712->gpio_chip, led->offset,
+						 led->cdev.name,
+						 led->active_low ? GPIO_ACTIVE_LOW :
+								   GPIO_ACTIVE_HIGH,
+						 value ? GPIOD_OUT_HIGH : GPIOD_OUT_LOW);
+		if (IS_ERR(desc))
+			return PTR_ERR(desc);
+
+		led->desc = desc;
+		return 0;
+	}
+
+	if (!replay)
+		return gpiod_set_value_cansleep(led->desc, value);
+
+	/* The codec was reset, enable the pin again and restore its state */
+	ret = rt712_sdca_gpio_request(&rt712->gpio_chip, led->offset);
+	if (ret)
+		return ret;
+
+	return gpiod_direction_output(led->desc, value);
+}
+
+static int rt712_sdca_led_set(struct led_classdev *cdev, enum led_brightness brightness)
+{
+	struct rt712_sdca_led *led = container_of(cdev, struct rt712_sdca_led, cdev);
+	struct rt712_sdca_priv *rt712 = led->rt712;
+	int ret = 0;
+
+	guard(mutex)(&rt712->led_lock);
+
+	/* Remembered and applied by rt712_sdca_led_work() once the codec is initialized */
+	led->brightness = brightness;
+
+	if (READ_ONCE(rt712->hw_init))
+		ret = rt712_sdca_led_sync(led, false);
+
+	return ret;
+}
+
+static void rt712_sdca_led_work(struct work_struct *work)
+{
+	struct rt712_sdca_priv *rt712 = container_of(work, struct rt712_sdca_priv, led_work);
+	struct device *dev = &rt712->slave->dev;
+	struct rt712_sdca_led *leds[] = { &rt712->mute_led, &rt712->micmute_led };
+	int i, ret;
+
+	guard(mutex)(&rt712->led_lock);
+
+	for (i = 0; i < ARRAY_SIZE(leds); i++) {
+		if (!leds[i]->rt712 || !READ_ONCE(rt712->hw_init))
+			continue;
+
+		ret = rt712_sdca_led_sync(leds[i], true);
+		if (ret)
+			dev_err(dev, "Failed to restore %s: %d\n", leds[i]->cdev.name, ret);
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
+	led->offset = offset;
+	led->active_low = active_low;
+	led->cdev.max_brightness = 1;
+	led->cdev.brightness_set_blocking = rt712_sdca_led_set;
+	led->cdev.default_trigger = trigger;
+	led->cdev.flags = LED_CORE_SUSPENDRESUME;
+
+	/* The work and the brightness callback only use the LED once led->rt712 is set */
+	scoped_guard(mutex, &rt712->led_lock)
+		led->rt712 = rt712;
+
+	ret = led_classdev_register_ext(dev, &led->cdev, &init_data);
+	if (ret) {
+		scoped_guard(mutex, &rt712->led_lock)
+			led->rt712 = NULL;
+	}
+
+	return ret;
+}
+
+/* Look for the LED GPIOs in the SDCA function expansion node */
+void rt712_sdca_leds_register(struct rt712_sdca_priv *rt712)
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
+	if (!led->rt712)
+		return;
+
+	/* This turns the LED off while the codec and runtime PM are still usable */
+	led_classdev_unregister(&led->cdev);
+
+	if (led->desc)
+		gpiochip_free_own_desc(led->desc);
+	led->desc = NULL;
+	led->rt712 = NULL;
+}
+
+int rt712_sdca_leds_init(struct rt712_sdca_priv *rt712)
+{
+	INIT_WORK(&rt712->led_work, rt712_sdca_led_work);
+
+	return devm_mutex_init(&rt712->slave->dev, &rt712->led_lock);
+}
+
+void rt712_sdca_leds_remove(struct rt712_sdca_priv *rt712)
+{
+	cancel_work_sync(&rt712->led_work);
+	rt712_sdca_led_remove(rt712, &rt712->mute_led);
+	rt712_sdca_led_remove(rt712, &rt712->micmute_led);
+}
+
+/* The GPIOs need to be programmed again after the codec was (re-)initialized */
+void rt712_sdca_leds_apply(struct rt712_sdca_priv *rt712)
+{
+	schedule_work(&rt712->led_work);
+}
+#else
+int rt712_sdca_leds_init(struct rt712_sdca_priv *rt712) { return 0; }
+void rt712_sdca_leds_register(struct rt712_sdca_priv *rt712) {}
+void rt712_sdca_leds_remove(struct rt712_sdca_priv *rt712) {}
+void rt712_sdca_leds_apply(struct rt712_sdca_priv *rt712) {}
+#endif
+
 static int rt712_sdca_calibration(struct rt712_sdca_priv *rt712)
 {
 	unsigned int val, loop_rc = 0, loop_dc = 0;
@@ -1869,6 +2096,7 @@ int rt712_sdca_init(struct device *dev, struct regmap *regmap,
 			struct regmap *mbq_regmap, struct sdw_slave *slave)
 {
 	struct rt712_sdca_priv *rt712;
+	bool gpio_ok = false;
 	int ret;
 
 	rt712 = devm_kzalloc_obj(dev, *rt712);
@@ -1889,15 +2117,19 @@ int rt712_sdca_init(struct device *dev, struct regmap *regmap,
 	INIT_DELAYED_WORK(&rt712->jack_detect_work, rt712_sdca_jack_detect_handler);
 	INIT_DELAYED_WORK(&rt712->jack_btn_check_work, rt712_sdca_btn_check_handler);
 
-	/* initialize GPIOs */
+	/* initialize GPIOs and the LEDs wired to them */
+	ret = rt712_sdca_leds_init(rt712);
+	if (ret)
+		return ret;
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
@@ -1945,6 +2177,10 @@ int rt712_sdca_init(struct device *dev, struct regmap *regmap,
 	 * fail with -EACCESS because of race conditions between card creation and enumeration
 	 */
 
+	/* Last step: nothing after this can fail and leave the LEDs registered */
+	if (gpio_ok)
+		rt712_sdca_leds_register(rt712);
+
 	dev_dbg(dev, "%s\n", __func__);
 
 	return 0;
@@ -2165,7 +2401,9 @@ int rt712_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 		rt712->first_hw_init = true;
 
 	/* Mark Slave initialization complete */
-	rt712->hw_init = true;
+	WRITE_ONCE(rt712->hw_init, true);
+
+	rt712_sdca_leds_apply(rt712);
 
 	dev_dbg(&slave->dev, "%s hw_init complete\n", __func__);
 
diff --git a/sound/soc/codecs/rt712-sdca.h b/sound/soc/codecs/rt712-sdca.h
index 80c50bf2dc90..fecec04088aa 100644
--- a/sound/soc/codecs/rt712-sdca.h
+++ b/sound/soc/codecs/rt712-sdca.h
@@ -15,6 +15,18 @@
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
+};
 
 struct  rt712_sdca_priv {
 	struct regmap *regmap;
@@ -48,6 +60,10 @@ struct  rt712_sdca_priv {
 	bool fu05_mixer_r_mute;
 	struct gpio_chip gpio_chip;
 	struct mutex gc_lock;
+	struct rt712_sdca_led mute_led;
+	struct rt712_sdca_led micmute_led;
+	struct mutex led_lock;
+	struct work_struct led_work;
 };
 
 struct rt712_dmic_kctrl_priv {
@@ -117,6 +133,7 @@ struct rt712_dmic_kctrl_priv {
 #define RT712_HDA_LEGACY_MUX_CTL0			0x00
 #define RT712_HDA_LEGACY_CONFIG_CTL0			0x06
 #define RT712_HDA_LEGACY_RESET_CTL			0x08
+#define RT712_GPIO_FIRST_PIN				3
 #define RT712_HDA_GPIO_EN_CTL				0x09
 #define RT712_HDA_GPIO_DIRECTION_CTL			0x0a
 #define RT712_HDA_GPIO_SET_CTL				0x0b
@@ -279,6 +296,10 @@ enum {
 
 
 int rt712_sdca_io_init(struct device *dev, struct sdw_slave *slave);
+int rt712_sdca_leds_init(struct rt712_sdca_priv *rt712);
+void rt712_sdca_leds_register(struct rt712_sdca_priv *rt712);
+void rt712_sdca_leds_remove(struct rt712_sdca_priv *rt712);
+void rt712_sdca_leds_apply(struct rt712_sdca_priv *rt712);
 int rt712_sdca_init(struct device *dev, struct regmap *regmap,
 			struct regmap *mbq_regmap, struct sdw_slave *slave);
 
-- 
2.43.0

