Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409657;
	b=GfHoFzA1ujQo5p/0mQwCVSKQMl6uAXggo3+NM2++zom/Qc/JBW9dMMSP8fJqZzVnD9f4
	 ZyhRTyf0cJCZ/vdWVn38XBkeDcIurfzp3uOE2Rud0bHLxnQR09ZNtlXaPmoB6vVTEqf0x
	 6IFkZiq+BuZ1u2WRdfzCq4PzcXitZAGI2k6Zsm+Cb4ovVKnU2WZC/troj+bh2IZvKJT4K
	 awRa7aIMlPBKzt3+neMuwIjiEDBhl23IxjwCTO6WbuD19SNRTL0UqctYr8e3guHx+Uev9
	 9J8eDu1jXOBwGFagat7g/Vl6Lgy4mXm7Q1R9oZgEfXh957XIX09parGAOOc6POgpnGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409657;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PH3TOeXjjakZb+/Y0/sgqvMsj0cJw3YPu5AQcYM7Jvw=;
	b=LjYUuqDudH3C+k+x0zkKkU2yJ9NKNAxY1/4ViCPItrRBTZktiLVDFm7irJicX7iZZ2qs
	 1BtWt3uV1wpUGxJi9+xYbh5v/r5KnwK4L2rUM5K4+xs89TicTqL1S3AzAGCiWrnFaOyiG
	 +wfAC+WsjvVr9O6D0CdOEpKr026zHjMJ1It1RMXh68FCDUCqUQxIsTEqtBf3vXwTAhEtJ
	 02F/L8qwhvfk7fiKN4pIWCDi5OhhgleCCCLPvM8FFchdoh6ufHIXqAQ0ge0aWc6kr2kGo
	 FY62s9MEUlSTng3+OlJsi4q0aW1NfeWNzgWJhRtm5m1yXgyMQQrGEravu4l2kPQyv5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=PPbd7Jbh;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 021A2606A33B
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 08:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 021A2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=PPbd7Jbh
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 846953F15E
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 08:27:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797409654;
	bh=PH3TOeXjjakZb+/Y0/sgqvMsj0cJw3YPu5AQcYM7Jvw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version;
	b=PPbd7JbhqBwwx0j0A9edjLd+7DvLe10nTogRU87NEXf0d1BH6RQMMGFHCRhSCY7NG
	 ATKHoio+uQagVEvisWt39P0QBM8Z/aaGjL42hAHRoi2b2WpE/FJW4bj3jWOTiO2Zw6
	 omOFSCmt1IWG8t+jWzgqov4yuB5zFw6xNrpvs+I/rUyNC7FBBmpe6ltrJeW55ZisMu
	 tfNwyqq82B310p2UwTykM8isZ1XIz7e4lNgw6Bd1O6TJodKKcWI0LkTggvBYVC1P8E
	 adVB/S/LSYJRsTsWzxLj+8eaShkQd7huwAFizYs+dwx6oSO7EglsvIimUm/3hwbZoL
	 Vvbkkf+Y5iLdnyRSVMB0Z2J68HXIEg6AC9XHmRalqE4jbZGv/zM4v6dynr6WtFbQmi
	 0oqLQmOuNps4XIG4pZtw8OAB5t51AdTjlhXSzT7zatHtV2C3MVWzIX2EFDNvEForZu
	 iMrgdbrj8cpa8t1mavHnpEl3C9RT9obSLtia0FZd3hK4EXGruTUg3/1R7OmRZevVMK
	 AxR9gf3zD0/a7Fnf79fmAztVj6nLqBN9dG34ha0jwmjqHeMJf4dlRt+bbSmRsPCmIH
	 CKOvGnufNVZ/RrPisN9qnPrQqAph0NdwR1I4ei8ewXk6hVPISicL+dKS2XViJITnZX
	 Q7l4WdcokEYGHO+1XxJiZjE4=
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f05b674e3eso20095225ad.0
        for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 00:27:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409653; x=1798014453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PH3TOeXjjakZb+/Y0/sgqvMsj0cJw3YPu5AQcYM7Jvw=;
        b=Y8TJGh+eoGHsXTE19KMYjJiaJ+vilko6sBLeW8H3h08qpD21wkbYceGtuHiCPeOo8b
         jK1/uwFZDatUFNHCjBUrXc7jmvBUKRBl0Z48BRRGl5hkxoEXraTXaw2nZhvCg3hwDs1z
         0IPtNov0QorgtOqlsbATDOjY8/yQWXaMWbkwdCQYywrIvszVVv1Mb8CvUIwUPsnv92TZ
         7LMp3IdIy/CIsSrzJBR8q+YBMfS6OkMVE2vDiJgYbfe6vStx90K1WVJppAWBSC3wdc+s
         xRnyN087xTn8RZry7U+Wimte8JS8Lnf4ozxZ+iPtP+sKYG/uy77Vq17va1wQ8Bz/4BJE
         AgOA==
X-Forwarded-Encrypted: i=1; AL+hErF/ztrUc8H45pQuUO/MOUrNEMv6D+RM0e1vwBlJ4VMNvGeE2fQnJ4ztFKo3AuGxKu54lw8EietHL85t@vger.kernel.org
X-Gm-Message-State: AB4q+uGH7e5Yw4UDQXgKLSZX58DvwY4KfO5cxJ8YWTT947kEaTMpYaQr
	oR4rmotL0cvpmF1WNWsIzo+U17jwN2zpo4d+ONGEXok3hK71ULbcKmmiMW67LvHyptP7AydVkUZ
	D5KDchO0GAV4skcEboK7SiHaZ6Sx3vyuAO6EJD0Bzk6+JU08v5v9M/OExq9QaLxpI/VJMXMaJI9
	GiHUTKpTd+PZgbWqru
X-Gm-Gg: AZFdTZelHZAdoNmHLSy9ZpJSKDmYPLQIFL8863EgNjRn3tG8MZHwC4VQlwsoq2fJU55
	8EPGsUAGe5rZPCp5LLpAnvPqYJTjtqYoGFLz11LtE0PfUQgzAfJrOIUkHghHQAyBaTsco4jPpqA
	P2YKlrQMy8Vc9sQ/SPgA6ZwQmzs1fUwuXZ2gPumMhYE7QY6GS/WWbx3QRw1BZP92NGL8zCV840z
	PXqmtSxEkvG1GNz2zvJWUTdM/FdHvCrHOE17eiS2rX5mjX2AruGrr6zDSj9h+2/z1pxW+z/2DIv
	p6Lc5NE/6LNJjdTdD49KgLIMrfawfJfTzzXYruXxmU9sspZ/PakxqSCJybDrfQC9C6P4YPdkR/H
	yJaqGf+8tWjjwgiy1ToeUBAYAXKQWcjydaB7xUEkVxs2kHDlekYwcYmMNYHQujXogz8vLv6uq8C
	HsvsxJ1BnoRm2jnn16KACYUu09KTg2qAks50oEKZYa+rOyS8ERJJdyw60yQVfksQ==
X-Received: by 2002:a17:902:da85:b0:2df:35f1:8771 with SMTP id d9443c01a7336-2f51ff03619mr18852645ad.54.1797409652437;
        Wed, 16 Dec 2026 00:27:32 -0800 (PST)
X-Received: by 2002:a17:902:da85:b0:2df:35f1:8771 with SMTP id d9443c01a7336-2f51ff03619mr18852435ad.54.1797409651839;
        Wed, 16 Dec 2026 00:27:31 -0800 (PST)
Received: from localhost.. (118-163-61-247.hinet-ip.hinet.net. [118.163.61.247])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52a5508b5sm8755885ad.34.2026.12.16.00.27.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:27:31 -0800 (PST)
From: Chris Chiu <chris.chiu@canonical.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	Chris Chiu <chris.chiu@canonical.com>
Subject: [PATCH v5 3/3] ASoC: rt712-sdca: register mute and mic mute LEDs
Date: Wed, 16 Dec 2026 16:27:20 +0800
Message-ID: <20261216082720.296843-4-chris.chiu@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216082720.296843-1-chris.chiu@canonical.com>
References: <20261216082720.296843-1-chris.chiu@canonical.com>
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
codec. In ACPI that name is a special _DSD property that points at a
device node and behaves as an alias of it. The DisCo and SDCA tables
describe the codec functions but cannot express this board wiring, so
it comes from ACPI _DSD (or DT) vendor properties on that node:

  realtek,speaker-mute-led-pin    RT712 GPIO number 3 or 4, not the
                                  gpiochip offset
  realtek,mic-mute-led-pin        RT712 GPIO number 3 or 4, not the
                                  gpiochip offset
  realtek,mute-led-active-low     optional, applies to both LEDs. A
                                  valueless property or a non-zero
                                  integer means active-low; integer 0
                                  means active-high

The two LEDs cannot use different polarities. Both properties may sit
on the same expansion node or on different function nodes; the first
node that carries a given property is used.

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
is applied right away when the codec can be accessed, and otherwise from
a work item once it can: after the codec was (re-)initialized, or after
the system resumed. The LED callbacks resume the codec before taking
led_lock, and led_lock serializes them with the hw_init updates, so they
never access an unattached or uninitialized codec. They do not access the
codec between the system suspend callback and the complete callback.

The GPIO enable, direction and level registers sit at 0x6100009,
0x610000a and 0x610000b. regcache_sync() writes cached registers in
address order, so a resume would enable the pin and make it an output
before restoring the level, which flashes an active-low load. On the
resume path shared by runtime PM and system sleep, those three
registers are read from the cache, dropped, left out of the sync and
written back level first, then enable, then direction. Registers that
were never programmed are left at the hardware reset value, so other
GPIO consumers are restored as well instead of being dropped from the
cache permanently.

After system sleep the registered LEDs are always programmed again from
the .complete callback. A successful update can race with suspend and
leave the driver believing the pins are configured while the codec has
lost them, and a brightness change that could not be applied during the
sleep is stored by the driver rather than in the regcache. If the GPIO
write itself fails, the brightness is kept and the restore work is
scheduled again.

The LED class devices are unregistered from the SoundWire remove
callback before runtime PM is disabled, so the LEDs are turned off while
the codec is still accessible.

Select NEW_LEDS, LEDS_CLASS, LEDS_TRIGGERS and SND_CTL_LED when GPIOLIB
is enabled. LEDS_CLASS is inside the NEW_LEDS menu, so selecting it
alone does not turn the menu on. The selects make the LED class and the
audio-mute/audio-micmute triggers available whenever the LEDs can be
used.

Signed-off-by: Chris Chiu <chris.chiu@canonical.com>
---
v4 -> v5:
 - Restore the LEDs from a .complete callback, not from the resume
   shared with runtime PM, and always reprogram registered LEDs there.
   System sleep can drop the pins even if the last update succeeded
 - Keep the GPIO enable/direction/level registers cached, but drop them
   around regcache_sync() and write them back level, enable, direction
   on every resume, including for non-LED GPIO consumers
 - Reschedule the work from led_set() when the LED cannot be updated,
   including when the GPIO write itself fails
 - Add led_suspended to block access between suspend and complete
 - Do not hold led_lock across rt712_sdca_io_init()
 - Do not use cdev.dev in the work error message
 - Use dev_err() instead of dev_err_probe(), no duplicate messages
 - Remove the unused active_low member
 - Select NEW_LEDS and LEDS_TRIGGERS as well as LEDS_CLASS; document
   the expansion-node properties and that the pin numbers are GPIO 3/4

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
 sound/soc/codecs/rt712-sdca-sdw.c |  22 +-
 sound/soc/codecs/rt712-sdca.c     | 320 +++++++++++++++++++++++++++++-
 sound/soc/codecs/rt712-sdca.h     |  21 ++
 4 files changed, 466 insertions(+), 18 deletions(-)

diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
index bc3f6a51cf7d..a61f8f35d736 100644
--- a/sound/soc/codecs/Kconfig
+++ b/sound/soc/codecs/Kconfig
@@ -2012,6 +2012,10 @@ config SND_SOC_RT711_SDCA_SDW
 config SND_SOC_RT712_SDCA_SDW
 	tristate "Realtek RT712 SDCA Codec - SDW"
 	depends on SOUNDWIRE
+	select NEW_LEDS if GPIOLIB
+	select LEDS_CLASS if GPIOLIB
+	select LEDS_TRIGGERS if GPIOLIB
+	select SND_CTL_LED if GPIOLIB
 	select REGMAP_SOUNDWIRE
 	select REGMAP_SOUNDWIRE_MBQ
 
diff --git a/sound/soc/codecs/rt712-sdca-sdw.c b/sound/soc/codecs/rt712-sdca-sdw.c
index 9b445e50e9eb..2a37a3485b0d 100644
--- a/sound/soc/codecs/rt712-sdca-sdw.c
+++ b/sound/soc/codecs/rt712-sdca-sdw.c
@@ -166,8 +167,11 @@ static int rt712_sdca_update_status(struct sdw_slave *slave,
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
@@ -389,6 +393,9 @@ static void rt712_sdca_sdw_remove(struct sdw_slave *slave)
 	cancel_delayed_work_sync(&rt712->jack_detect_work);
 	cancel_delayed_work_sync(&rt712->jack_btn_check_work);
 
+	/* Turn the LEDs off while runtime PM and the codec are still usable */
+	rt712_sdca_leds_remove(rt712);
+
 	pm_runtime_disable(&slave->dev);
 
 	mutex_destroy(&rt712->calibrate_mutex);
@@ -426,6 +433,8 @@ static int rt712_sdca_dev_system_suspend(struct device *dev)
 	struct sdw_slave *slave = dev_to_sdw_dev(dev);
 	int ret1, ret2;
 
+	rt712_sdca_leds_suspend(rt712_sdca);
+
 	if (!rt712_sdca->hw_init)
 		return 0;
 
@@ -453,52 +460,131 @@ static int rt712_sdca_dev_system_suspend(struct device *dev)
 #define RT712_PROBE_TIMEOUT 5000
 
+struct rt712_sdca_gpio_cache {
+	unsigned int en;
+	unsigned int dir;
+	unsigned int level;
+	bool any;
+};
+
+#define RT712_SDCA_GPIO_EN_REG \
+	((RT712_VENDOR_HDA_CTL << 20) | RT712_HDA_GPIO_EN_CTL)
+#define RT712_SDCA_GPIO_DIR_REG \
+	((RT712_VENDOR_HDA_CTL << 20) | RT712_HDA_GPIO_DIRECTION_CTL)
+#define RT712_SDCA_GPIO_SET_REG \
+	((RT712_VENDOR_HDA_CTL << 20) | RT712_HDA_GPIO_SET_CTL)
+
+static void rt712_sdca_gpio_regs_save(struct regmap *map,
+				      struct rt712_sdca_gpio_cache *regs)
+{
+	unsigned int en = 0, dir = 0, level = 0;
+	bool have_en, have_dir, have_level;
+
+	have_en = !regmap_read(map, RT712_SDCA_GPIO_EN_REG, &en);
+	have_dir = !regmap_read(map, RT712_SDCA_GPIO_DIR_REG, &dir);
+	have_level = !regmap_read(map, RT712_SDCA_GPIO_SET_REG, &level);
+
+	regs->any = have_en || have_dir || have_level;
+	regs->en = en;
+	regs->dir = dir;
+	regs->level = level;
+}
+
+/* Level first, then enable, then direction. Never drive an unset level. */
+static void rt712_sdca_gpio_regs_write(struct device *dev, struct regmap *map,
+				       const struct rt712_sdca_gpio_cache *regs)
+{
+	int ret;
+
+	ret = regmap_write(map, RT712_SDCA_GPIO_SET_REG, regs->level);
+	if (!ret)
+		ret = regmap_write(map, RT712_SDCA_GPIO_EN_REG, regs->en);
+	if (!ret)
+		ret = regmap_write(map, RT712_SDCA_GPIO_DIR_REG, regs->dir);
+	if (ret)
+		dev_err(dev, "failed to restore GPIO registers: %d\n", ret);
+}
+
 static int rt712_sdca_dev_resume(struct device *dev)
 {
 	struct sdw_slave *slave = dev_to_sdw_dev(dev);
 	struct rt712_sdca_priv *rt712 = dev_get_drvdata(dev);
-	int ret;
+	struct rt712_sdca_gpio_cache gpio_regs = {};
+	int ret;
 
 	if (!rt712->first_hw_init)
 		return 0;
 
 	if (!slave->unattach_request) {
 		scoped_guard(mutex, &rt712->disable_irq_lock) {
 			if (rt712->disable_irq) {
 				sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK1,
 						SDW_SCP_SDCA_INTMASK_SDCA_0);
 				sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK2,
 						SDW_SCP_SDCA_INTMASK_SDCA_8);
 				rt712->disable_irq = false;
 			}
 		}
 	}
 
 	ret = sdw_slave_wait_for_init(slave, RT712_PROBE_TIMEOUT);
 	if (ret) {
 		sdw_show_ping_status(slave->bus, true);
 		return ret;
 	}
 
 	regcache_cache_only(rt712->regmap, false);
 	ret = regcache_sync(rt712->regmap);
 	if (ret) {
 		regcache_cache_only(rt712->regmap, true);
 		return ret;
 	}
 
-	regcache_cache_only(rt712->mbq_regmap, false);
-	ret = regcache_sync(rt712->mbq_regmap);
-	if (ret) {
-		regcache_cache_only(rt712->mbq_regmap, true);
-		regcache_cache_only(rt712->regmap, true);
-		return ret;
-	}
-
-	return 0;
-}
+	/*
+	 * Sync writes cached registers in address order. Enable and
+	 * direction sit below the level, so a sync would drive an
+	 * active-low load before the level is restored. Drop the three
+	 * registers and write them back afterwards. A register that was
+	 * never programmed is not in the cache and stays at reset.
+	 */
+	rt712_sdca_gpio_regs_save(rt712->mbq_regmap, &gpio_regs);
+	if (gpio_regs.any) {
+		ret = regcache_drop_region(rt712->mbq_regmap,
+					   RT712_SDCA_GPIO_EN_REG,
+					   RT712_SDCA_GPIO_SET_REG);
+		if (ret)
+			dev_warn(dev, "failed to drop GPIO regs before sync: %d\n",
+				 ret);
+	}
+
+	regcache_cache_only(rt712->mbq_regmap, false);
+	ret = regcache_sync(rt712->mbq_regmap);
+	if (ret) {
+		regcache_cache_only(rt712->mbq_regmap, true);
+		if (gpio_regs.any)
+			rt712_sdca_gpio_regs_write(dev, rt712->mbq_regmap,
+						   &gpio_regs);
+		regcache_cache_only(rt712->regmap, true);
+		return ret;
+	}
+
+	if (gpio_regs.any)
+		rt712_sdca_gpio_regs_write(dev, rt712->mbq_regmap, &gpio_regs);
+
+	return 0;
+}
+
+static void rt712_sdca_dev_complete(struct device *dev)
+{
+	struct rt712_sdca_priv *rt712 = dev_get_drvdata(dev);
+
+	/* Only for system sleep, also when the callbacks were skipped (direct_complete) */
+	rt712_sdca_leds_resume(rt712);
+}
+
 
 static const struct dev_pm_ops rt712_sdca_pm = {
 	SYSTEM_SLEEP_PM_OPS(rt712_sdca_dev_system_suspend, rt712_sdca_dev_resume)
 	RUNTIME_PM_OPS(rt712_sdca_dev_suspend, rt712_sdca_dev_resume, NULL)
+	.complete = rt712_sdca_dev_complete,
 };
 
diff --git a/sound/soc/codecs/rt712-sdca.c b/sound/soc/codecs/rt712-sdca.c
index 07d8b9dd4fa6..dbc5fa6b84fb 100644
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
@@ -265,6 +269,326 @@ static int rt712_sdca_gpio_init(struct rt712_sdca_priv *rt712)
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
+	 * Resume before taking led_lock. io_init() only holds led_lock while
+	 * publishing hw_init, but a resume can still wait for that init to
+	 * finish, so the lock must not be taken first.
+	 */
+	if (READ_ONCE(rt712->hw_init))
+		pm = pm_runtime_resume_and_get(dev);
+
+	mutex_lock(&rt712->led_lock);
+
+	/* Remembered and applied by the work once the codec can be accessed */
+	led->brightness = brightness;
+
+	if (pm < 0 || !READ_ONCE(rt712->hw_init) || rt712->led_suspended) {
+		led->configured = false;
+		schedule_work(&rt712->led_work);
+	} else {
+		ret = rt712_sdca_led_sync(led);
+		/*
+		 * Keep the requested brightness and try again. led_sync()
+		 * has already cleared configured, so the work programs the
+		 * pin from scratch.
+		 */
+		if (ret)
+			schedule_work(&rt712->led_work);
+	}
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
+	if (!READ_ONCE(rt712->hw_init) || READ_ONCE(rt712->led_suspended))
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
+		if (pm < 0 || !READ_ONCE(rt712->hw_init) || rt712->led_suspended)
+			break;
+
+		ret = rt712_sdca_led_sync(leds[i]);
+		if (ret)
+			dev_err(dev, "Failed to restore the LED on GPIO%u: %d\n",
+				leds[i]->offset + RT712_GPIO_FIRST_PIN, ret);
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
+		/*
+		 * "platform" plus ":mute" / ":micmute" composes
+		 * "platform::mute" and "platform::micmute". The leading
+		 * colon is the empty color component.
+		 */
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
+	if (ret) {
+		dev_err(dev, "%s: failed to read the GPIO: %d\n", prop, ret);
+		return ret;
+	}
+
+	if (pin < RT712_GPIO_FIRST_PIN || pin - RT712_GPIO_FIRST_PIN >= rt712->gpio_chip.ngpio) {
+		dev_err(dev, "%s: unsupported GPIO %u\n", prop, pin);
+		return -EINVAL;
+	}
+
+	offset = pin - RT712_GPIO_FIRST_PIN;
+
+	other = led == &rt712->mute_led ? &rt712->micmute_led : &rt712->mute_led;
+	if (other->rt712 && other->offset == offset) {
+		dev_err(dev, "%s: GPIO %u already used by the other LED\n", prop, pin);
+		return -EBUSY;
+	}
+
+	/* Claim the line now so that no other consumer can take it */
+	desc = gpiochip_request_own_desc(&rt712->gpio_chip, offset, trigger,
+					 active_low ? GPIO_ACTIVE_LOW : GPIO_ACTIVE_HIGH,
+					 GPIOD_ASIS);
+	if (IS_ERR(desc)) {
+		dev_err(dev, "%s: failed to request GPIO %u: %pe\n", prop, pin, desc);
+		return PTR_ERR(desc);
+	}
+
+	led->desc = desc;
+	led->offset = offset;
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
+		dev_err(dev, "Failed to register the LED on GPIO%u: %d\n", pin, ret);
+	}
+
+	return ret;
+}
+
+/*
+ * Board wiring, from mipi-sdca-function-expansion-subproperties of an
+ * SDCA function node. Pin numbers are RT712 GPIO 3 or 4, not the
+ * gpiochip offset. realtek,mute-led-active-low applies to both LEDs.
+ */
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
+			if (ret != -ENOENT)
+				mute_done = true;
+		}
+
+		if (!micmute_done) {
+			ret = rt712_sdca_led_register(rt712, &rt712->micmute_led, ext,
+						      "realtek,mic-mute-led-pin",
+						      ":" LED_FUNCTION_MICMUTE, "audio-micmute",
+						      active_low);
+			if (ret != -ENOENT)
+				micmute_done = true;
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
+	/* No hardware access from the LED callbacks and the work until the system resumed */
+	scoped_guard(mutex, &rt712->led_lock)
+		WRITE_ONCE(rt712->led_suspended, true);
+
+	cancel_work_sync(&rt712->led_work);
+}
+
+void rt712_sdca_leds_resume(struct rt712_sdca_priv *rt712)
+{
+	/*
+	 * Always reprogram. The last update can race with suspend and leave
+	 * configured set while the codec has lost the pins, and a brightness
+	 * change made during the sleep is stored here, not in the regcache.
+	 */
+	guard(mutex)(&rt712->led_lock);
+
+	WRITE_ONCE(rt712->led_suspended, false);
+
+	if (rt712->mute_led.rt712)
+		rt712->mute_led.configured = false;
+	if (rt712->micmute_led.rt712)
+		rt712->micmute_led.configured = false;
+	if (rt712->mute_led.rt712 || rt712->micmute_led.rt712)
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
@@ -1870,6 +2169,7 @@ int rt712_sdca_init(struct device *dev, struct regmap *regmap,
 			struct regmap *mbq_regmap, struct sdw_slave *slave)
 {
 	struct rt712_sdca_priv *rt712;
+	bool gpio_ok = false;
 	int ret;
 
 	rt712 = devm_kzalloc_obj(dev, *rt712);
@@ -1890,15 +2190,20 @@ int rt712_sdca_init(struct device *dev, struct regmap *regmap,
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
@@ -1946,6 +2251,10 @@ int rt712_sdca_init(struct device *dev, struct regmap *regmap,
 	 * fail with -EACCESS because of race conditions between card creation and enumeration
 	 */
 
+	/* Last step: nothing after this can fail and leave the LEDs registered */
+	if (gpio_ok)
+		rt712_sdca_leds_register(rt712);
+
 	dev_dbg(dev, "%s\n", __func__);
 
 	return 0;
@@ -2166,7 +2475,10 @@ int rt712_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 		rt712->first_hw_init = true;
 
 	/* Mark Slave initialization complete */
-	rt712->hw_init = true;
+	scoped_guard(mutex, &rt712->led_lock) {
+		WRITE_ONCE(rt712->hw_init, true);
+		rt712_sdca_leds_apply(rt712);
+	}
 
 	dev_dbg(&slave->dev, "%s hw_init complete\n", __func__);
 
diff --git a/sound/soc/codecs/rt712-sdca.h b/sound/soc/codecs/rt712-sdca.h
index 80c50bf2dc90..c96ec2ab12de 100644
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
+	bool configured;
+};
 
 struct  rt712_sdca_priv {
 	struct regmap *regmap;
@@ -48,6 +60,11 @@ struct  rt712_sdca_priv {
 	bool fu05_mixer_r_mute;
 	struct gpio_chip gpio_chip;
 	struct mutex gc_lock;
+	struct rt712_sdca_led mute_led;
+	struct rt712_sdca_led micmute_led;
+	struct mutex led_lock; /* LED GPIO access vs codec (re-)init */
+	struct work_struct led_work;
+	bool led_suspended;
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

