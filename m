Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221035;
	b=OJO4G+o1/kz1tsAb9S5e9CAMJxKNPx6ya0qjHiV48ZPe+9cpvGkCfXwsqD1Hope/Q38U
	 i5uAWF8yP3XwB9ZbHezZNFU64e0XdOt6dIv2vvBuks5gMYiv08x1/bwU+OC9UPeHPovof
	 x4A39+2CMMy2WER8VIPambCEqfn5VK7lB1gVvSxjzwwagSvYUusMhEUQcFdOzDlrR9zuV
	 uLGmkAD5nxpsvSpqnE+ZvxfjzAgaNwnfordTVf7kiJoXdQSgNCXT8dzRfHd/4g0ipYd0d
	 qUiM8SumUMTa3xZx4tRzoN1zam9W+G86l3GcwDxzlHfEHgPhtkQa2K6+W7K+bcAZ/hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221035;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qKEF6fOzNfhkvOx4WfEib+HvT2ZhGywbpymA1iwRKfE=;
	b=xy0HEXmKNlYcSkmI5okV0kuXY1deylSmF+lgb/5vaQ9jhQVr58ph1cBdP8zIHXOj5Yym
	 u9N4UoZNcsdWrvrrygmxlsd90JI559XBufZo/ksS0wFtLaeUA2HrA5haYoslI2uPiiBFj
	 3JXGpcuhX2Vm8Y3JTeHodzkxzIBs+PwsW7TA8UPcFtUpcdfqMzXMRLHd/R/fLNXMKBLSp
	 IEKQj/SHol9pIJZGRftjQB9UcO3dqGej7SD7aoYRkP3Rjd3WgFCE88syZQMUC9ZQxa+9T
	 DnNuye2gqRm7gQ0RQ8UPnvqookvM6Ly2ppkq8H5cgW041ajxk3uiLLckT6qUd0uQlNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=nrBDuTkb;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB49606A690
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 04:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BB49606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=nrBDuTkb
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id D91523F16E
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 04:03:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797221032;
	bh=qKEF6fOzNfhkvOx4WfEib+HvT2ZhGywbpymA1iwRKfE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version;
	b=nrBDuTkbWgbAYfmHJBv4+ytNmQ4qqCIDMkAPEz/nphjryiRRv/ThRUsYzN7FyI4K8
	 7SNXEfsZW45jSwQAkqj5xycoa87zRrPwa7e5pvwv1dAHFfcHNTYZK+mrT0WrOQxJl9
	 PgyPReLSOPBErxWvhbloACxrNFEbJXmBcWi7vjif6xHYXzftc0Bt5vJnrvjdEb7Z2A
	 qdC+6tpcHb2pQyuSbPRjP056KqFspknkOqX1wV7avKgD1RO8cCpQssLBfmqxX3lh98
	 yNZcN4k0cEF/gKdQwsNvp8Hk7OOz+R8+VL05qa+Hty5LIyreI+PuvkSBBcKc2tSzL9
	 feJatU8/F0tFI7ldsWp3rClU2yjqYLqt5AzAFR69wuL781P3hcAPsaBJs7l4pWZTI1
	 zOPJ4JlUDcsdGBIvOhV7eWitYpf3bvPJYcpvqmnBk9o3UjFg6Pn0/7KnBkKkb2lE5+
	 vuIRSP3pPnPP6ggi2BEUuN2dysf2UwE/9hDfRzL5HK84efkDLsKZOWiC3vQu9P/W5M
	 UcVRb7VNxzLZwct+eqM1+l68ynSolGjMtVv3M5osmSeGKtd2e+c8h96m3sim795p0H
	 HeQ3oQXQoUdo4bJMK8fpcDGOakddJhOQ6eczyKNYWml7xQ49aDcOo0EhL+Oxheipcu
	 EySaZOSF5/WhMdUVwzaWSHZI=
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso1860081a91.2
        for <linux-leds@vger.kernel.org>; Sun, 13 Dec 2026 20:03:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221031; x=1797825831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qKEF6fOzNfhkvOx4WfEib+HvT2ZhGywbpymA1iwRKfE=;
        b=p8NzVto4r2n+TFiYhIfeXJxUCHUqOBMnhyz9huDJlIPJA83+jb16VHabR9KtLsOq4A
         iG/WV9tKiDvaLTZ75rVox/Xuzwig8jpRDoDjE8L2T9QaRk3ASpkG6xjecS8u20otOxXn
         o4V7gyp1oum6vB0NbypQD5Vdmj07g9MMv7vmabB+qWaeqQCfd/+usUIu3hODLPzrumWN
         XgsKj7WKFg47cqmOajNJprp46L14abzCdH7zkPoSrqmLpuYejLJhpkSj520zv1sKiPPo
         /ujtxt6pJ+p2zUMGvFG7x0rGQSHwNlGc8RadPc10fw6dY0vVIvVCEj7fGT7Q+CM8DHA6
         heWA==
X-Forwarded-Encrypted: i=1; AL+hErFCZV1aHOPEWWgVP4e156GYZ/nBjOJ6GNz+9R1q7nIXaxTPE0XSw4FllKhxmsXka5Mjq4TnZSk5Nx7l@vger.kernel.org
X-Gm-Message-State: AB4q+uFuMajC/pBA/hJedY8OwdU8xjaC3+Re26P95BYLxxIDYflj5Z9Q
	CEJSFHSG4kOsbdSQpgwrLi3MGLJkK53Q50LhsiUZstAIOZTfydqwHhpqYj5ptL99hnsanY8F+W7
	C+qQPmY15l7IQGkrgmjjsvbfsbe7riM+1CjZYhInDz6Vwwi43jxJNiPAFZGcoWUwC8WR6o4vUeS
	W1edA=
X-Gm-Gg: AZFdTZehHj7l41edh0OFxPCLdff8vD3kPNBd+joJ/TWMRFWIqn1rYLb8SWBsLHKm5TY
	LaIB6YNI3fW4NTbeRFHKxvtG13lUd+4ITTbgA1r/nPZyfnZYCEhFjNQgAemJSOMcbh78DjPzJ87
	CbaCfOiVK6pzonJs+qmEy3swCONSu1XxNm6uc3hYGt7UYHq3pEC/Etg3ztHgK5TGGpmxAWbmrD0
	FcP58geja4Uivr0gb5h7mISpHpCzk0Z4T8LnaNsocwYHlgZI6H931dAn13iopmHWusyav2MULDu
	T10R2nhcIrj7otEGmOLqn2na0aBFyGGtv5iDNnzfWCUyRv7poFhqyNDOLQK8F4PD0L+vLzXSyHA
	DxGtJmt4dZqRNnfDUxJ8K2aRt3SbFC0+mfGFDsYP4hFm6AcGwCNxv3cVMRQ2xbVEfPSVYqtlBoi
	O6TT90mLk4sCTa7qmHjXZbLB3pCRfv9Enq386R4rdaDKTzETkeLxE=
X-Received: by 2002:a17:90b:5588:b0:3b8:a67d:ba5f with SMTP id 98e67ed59e1d1-3b8e0648d75mr4102456a91.15.1797221031147;
        Sun, 13 Dec 2026 20:03:51 -0800 (PST)
X-Received: by 2002:a17:90b:5588:b0:3b8:a67d:ba5f with SMTP id 98e67ed59e1d1-3b8e0648d75mr4102442a91.15.1797221030710;
        Sun, 13 Dec 2026 20:03:50 -0800 (PST)
Received: from localhost.. (118-163-61-247.hinet-ip.hinet.net. [118.163.61.247])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea451741d2sm2228840b3a.34.2026.12.13.20.03.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:03:50 -0800 (PST)
From: Chris Chiu <chris.chiu@canonical.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	Chris Chiu <chris.chiu@canonical.com>
Subject: [PATCH v2 2/2] ASoC: rt712-sdca: register mute and mic mute LEDs
Date: Mon, 14 Dec 2026 12:03:40 +0800
Message-ID: <20261214040340.3048851-3-chris.chiu@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214040340.3048851-1-chris.chiu@canonical.com>
References: <20261214040340.3048851-1-chris.chiu@canonical.com>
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

The LEDs access the GPIOs through the codec's own GPIO handlers. The
brightness requested before the codec is initialized is remembered by
the LED core and re-applied once the hardware initialization is done,
which also restores the LED state after a link detach or suspend/resume.
The output level is programmed before the pin is enabled as an output,
so that active-low LEDs do not light up while the pin is configured.

The devm managed LED class devices are unregistered after the SoundWire
remove callback has run, so clear hw_init there to keep their brightness
callback from touching the hardware or runtime PM.

Select LEDS_CLASS and SND_CTL_LED so the LED class and the
audio-mute/audio-micmute triggers are always available when this codec
is built.

Signed-off-by: Chris Chiu <chris.chiu@canonical.com>
---
v1 -> v2:
 - Check the properties with fwnode_property_present() so a missing
   property is not reported as an error
 - select LEDS_CLASS and SND_CTL_LED so the audio-mute/audio-micmute
   triggers are available
 - Re-apply the remembered brightness with led_set_brightness() and
   add a barrier after hw_init is set, instead of a driver side copy
 - Program the GPIO output level before enabling the pin as an output
 - Reject both LEDs being assigned to the same GPIO
 - Clear hw_init in the SoundWire remove callback, since the devm LED
   devices are unregistered after it

 sound/soc/codecs/Kconfig          |   2 +
 sound/soc/codecs/rt712-sdca-sdw.c |   7 ++
 sound/soc/codecs/rt712-sdca.c     | 166 +++++++++++++++++++++++++++++-
 sound/soc/codecs/rt712-sdca.h     |  13 +++
 4 files changed, 185 insertions(+), 3 deletions(-)

diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
index bc3f6a51cf7d..2ca46b5a0b20 100644
--- a/sound/soc/codecs/Kconfig
+++ b/sound/soc/codecs/Kconfig
@@ -2012,6 +2012,8 @@ config SND_SOC_RT711_SDCA_SDW
 config SND_SOC_RT712_SDCA_SDW
 	tristate "Realtek RT712 SDCA Codec - SDW"
 	depends on SOUNDWIRE
+	select LEDS_CLASS
+	select SND_CTL_LED
 	select REGMAP_SOUNDWIRE
 	select REGMAP_SOUNDWIRE_MBQ
 
diff --git a/sound/soc/codecs/rt712-sdca-sdw.c b/sound/soc/codecs/rt712-sdca-sdw.c
index 9b445e50e9eb..4704c19ff0a9 100644
--- a/sound/soc/codecs/rt712-sdca-sdw.c
+++ b/sound/soc/codecs/rt712-sdca-sdw.c
@@ -389,6 +389,13 @@ static void rt712_sdca_sdw_remove(struct sdw_slave *slave)
 	cancel_delayed_work_sync(&rt712->jack_detect_work);
 	cancel_delayed_work_sync(&rt712->jack_btn_check_work);
 
+	/*
+	 * The devm LED class devices are unregistered after this callback
+	 * runs; keep their brightness callback from touching hardware or
+	 * runtime PM.
+	 */
+	rt712->hw_init = false;
+
 	pm_runtime_disable(&slave->dev);
 
 	mutex_destroy(&rt712->calibrate_mutex);
diff --git a/sound/soc/codecs/rt712-sdca.c b/sound/soc/codecs/rt712-sdca.c
index 07da63eeeb6c..40a602f359b9 100644
--- a/sound/soc/codecs/rt712-sdca.c
+++ b/sound/soc/codecs/rt712-sdca.c
@@ -14,9 +14,11 @@
 #include <sound/initval.h>
 #include <sound/jack.h>
 #include <linux/kernel.h>
+#include <linux/leds.h>
 #include <linux/module.h>
 #include <linux/moduleparam.h>
 #include <linux/pm_runtime.h>
+#include <linux/property.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
 #include <sound/sdca.h>
@@ -268,6 +270,161 @@ static int rt712_sdca_gpio_init(struct rt712_sdca_priv *rt712)
 	return ret;
 }
 
+#if IS_REACHABLE(CONFIG_LEDS_CLASS)
+static int rt712_sdca_led_set(struct led_classdev *cdev, enum led_brightness brightness)
+{
+	struct rt712_sdca_led *led = container_of(cdev, struct rt712_sdca_led, cdev);
+	struct rt712_sdca_priv *rt712 = led->rt712;
+	int level = (!!brightness) ^ led->active_low;
+	int ret;
+
+	/*
+	 * The request is remembered by the LED core in cdev->brightness
+	 * and re-applied from rt712_sdca_io_init() once the codec is
+	 * initialized.
+	 */
+	if (!rt712->hw_init)
+		return 0;
+
+	/*
+	 * Program the output level before enabling the pin as an output
+	 * so that active-low LEDs do not light up while the pin is being
+	 * configured.
+	 */
+	ret = rt712_sdca_gpio_set(&rt712->gpio_chip, led->offset, level);
+	if (ret)
+		return ret;
+
+	ret = rt712_sdca_gpio_request(&rt712->gpio_chip, led->offset);
+	if (ret)
+		return ret;
+
+	return rt712_sdca_gpio_direction_out(&rt712->gpio_chip, led->offset,
+					     level);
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
+	led->rt712 = rt712;
+	led->offset = offset;
+	led->active_low = active_low;
+	led->cdev.max_brightness = 1;
+	led->cdev.brightness_set_blocking = rt712_sdca_led_set;
+	led->cdev.default_trigger = trigger;
+
+	ret = devm_led_classdev_register_ext(dev, &led->cdev, &init_data);
+	if (ret)
+		led->rt712 = NULL;
+
+	return ret;
+}
+
+/* Look for the LED GPIOs in the SDCA function expansion node */
+static void rt712_sdca_leds_init(struct rt712_sdca_priv *rt712)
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
+		active_low = fwnode_property_read_bool(ext, "realtek,mute-led-active-low");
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
+static void rt712_sdca_led_apply(struct rt712_sdca_led *led)
+{
+	/*
+	 * Push the last requested brightness through the LED core so that
+	 * the re-application is serialized with concurrent brightness
+	 * updates. Errors are logged by the LED core.
+	 */
+	if (led->rt712)
+		led_set_brightness(&led->cdev, led->cdev.brightness);
+}
+
+static void rt712_sdca_leds_apply(struct rt712_sdca_priv *rt712)
+{
+	/* Order the hw_init update before reading the requested brightness */
+	smp_mb();
+
+	rt712_sdca_led_apply(&rt712->mute_led);
+	rt712_sdca_led_apply(&rt712->micmute_led);
+}
+#else
+static void rt712_sdca_leds_init(struct rt712_sdca_priv *rt712)
+{
+}
+
+static void rt712_sdca_leds_apply(struct rt712_sdca_priv *rt712)
+{
+}
+#endif
+
 static int rt712_sdca_calibration(struct rt712_sdca_priv *rt712)
 {
 	unsigned int val, loop_rc = 0, loop_dc = 0;
@@ -1893,9 +2050,9 @@ int rt712_sdca_init(struct device *dev, struct regmap *regmap,
 	INIT_DELAYED_WORK(&rt712->jack_detect_work, rt712_sdca_jack_detect_handler);
 	INIT_DELAYED_WORK(&rt712->jack_btn_check_work, rt712_sdca_btn_check_handler);
 
-	/* initialize GPIOs */
-	if (IS_ENABLED(CONFIG_GPIOLIB))
-		rt712_sdca_gpio_init(rt712);
+	/* initialize GPIOs and the LEDs wired to them */
+	if (IS_ENABLED(CONFIG_GPIOLIB) && !rt712_sdca_gpio_init(rt712))
+		rt712_sdca_leds_init(rt712);
 
 	/*
 	 * Mark hw_init to false
@@ -2171,6 +2328,9 @@ int rt712_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 	/* Mark Slave initialization complete */
 	rt712->hw_init = true;
 
+	if (IS_ENABLED(CONFIG_GPIOLIB))
+		rt712_sdca_leds_apply(rt712);
+
 	dev_dbg(&slave->dev, "%s hw_init complete\n", __func__);
 
 suspend:
diff --git a/sound/soc/codecs/rt712-sdca.h b/sound/soc/codecs/rt712-sdca.h
index 80c50bf2dc90..7311b38e3a54 100644
--- a/sound/soc/codecs/rt712-sdca.h
+++ b/sound/soc/codecs/rt712-sdca.h
@@ -15,6 +15,16 @@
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
+	unsigned int offset;
+	bool active_low;
+};
 
 struct  rt712_sdca_priv {
 	struct regmap *regmap;
@@ -48,6 +58,8 @@ struct  rt712_sdca_priv {
 	bool fu05_mixer_r_mute;
 	struct gpio_chip gpio_chip;
 	struct mutex gc_lock;
+	struct rt712_sdca_led mute_led;
+	struct rt712_sdca_led micmute_led;
 };
 
 struct rt712_dmic_kctrl_priv {
@@ -117,6 +129,7 @@ struct rt712_dmic_kctrl_priv {
 #define RT712_HDA_LEGACY_MUX_CTL0			0x00
 #define RT712_HDA_LEGACY_CONFIG_CTL0			0x06
 #define RT712_HDA_LEGACY_RESET_CTL			0x08
+#define RT712_GPIO_FIRST_PIN				3
 #define RT712_HDA_GPIO_EN_CTL				0x09
 #define RT712_HDA_GPIO_DIRECTION_CTL			0x0a
 #define RT712_HDA_GPIO_SET_CTL				0x0b
-- 
2.43.0

