Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390422;
	b=QDUM6PBUaj3UZu2CMSa8+mPMoHvuLEIt7FXQ9UrVIMHys+tIl7vWeV8/JoAZYoIcrqYo
	 b7/KhekQyCmohv+ZndMXrMIOdgrs7ksQ1Q89gkWEOma9B3GQ4R8BOBwZEORUmTFZsYrWe
	 V83g7Ul+7r5RYA81Ivl5OcfJRfOppYsQqH7GRU45vTXY7EYTjeYWRVGUXH0Nd1v8jrIe7
	 kd/ZEtVdGXoufVA+ElqKUqNgEDdL2ZMx82qZH8YOHFnZzDRUiR9cvmjXZlTFqS8yNccbs
	 9/ab2aYxTKl12c3TbE+FJEXCd1QqhXVtkpEEiNTqCJut7Z3zyCgUZ7R5Q8ZC5lEUz5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FEdFylxr6SxxbP8hXl8QKfmbj30Qdrxq7IZtaHywAD0=;
	b=MYlb/5Td6VL/rQUe5kF5csg74pAL4NWUr29hOBKgBBkfTm+5FRQlGMCehcwvwPAJh0HG
	 Tvdl5ISFGzAZhOH9Q1OQqybrgvxpho0DougwoXHceudXmR1mIvbm3fndjRis8vwioHVYA
	 s/1a88C57VWLyGlcQ20Sm2BitjHpcg+vGR651/RjapzwGTHE4amFLnjyk86j0pjAgIzWM
	 gA6XnmKK/1OunVRdnE0jlUfWJSkjIvsJsRZDEQiA+kjAXeBy0E7dprrLnqJgqmtTIJz2p
	 gbZKHosSoLKLLgZ9xgQYLZiejWipNbCx647f6Lp+nR9N43hMbzH7Qnp2RZhfNAFzTzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NrSPj25C;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA150606A33B
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 13:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA150606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NrSPj25C
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33fb4680717so1866974eec.1
        for <linux-leds@vger.kernel.org>; Fri, 04 Dec 2026 05:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390421; x=1796995221; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FEdFylxr6SxxbP8hXl8QKfmbj30Qdrxq7IZtaHywAD0=;
        b=NrSPj25CQZ08DEuXgdF8y1N7IKRpc5uGQKrM3Ihk1xnZ7+HvUXchjHlekVWsgyS6rR
         fBkNWga/0Q6scaoqEu8Fm3p2e7YDahwMY8LgR7wjRo3RPczvgFQap0J2wa17iHkHmtnc
         UAGGMaqmRjtb7MXSn3jAfo8982M3SA7XYiBTcDrLXSOL9hX76Kml3VHkVCsm4H4TolIJ
         9rOlVHroQDZIA4DmsIts7g4O9ys9fG5mPiLjoO1XoeHBJz78vgNhYRYZX/0t2Hn3vZuJ
         y/4hNK9DYSg+IJXjIf3iM/tI5IxKj60dHiJYilPyw3cXNLMXJQOdbBP/fQbqZ577+xXp
         rC6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390421; x=1796995221;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FEdFylxr6SxxbP8hXl8QKfmbj30Qdrxq7IZtaHywAD0=;
        b=d3P0FX1DWwKMXNKLY/SjY2oTZIOBOKRpJhLZo3EWzCAR485/xz33lB2pdNJZRJu+i8
         uLCkM1Ym/E7NolkqOnpvRYS1VAGUpBsUwkotrM57AMAcg18DcCo4OqopxoGAQNhD8oSt
         CFeoPIVr/wOYMbeqnm+SM1xorCB+o+WEK4ESY7lN74YZy7S7G25d8HELvhVW86m3Drer
         QlA+OTaYUb7mR0x8NauZgpiEWhF5zGX7ZP8KUiFlVDiAwXyf7VismBWGqxIpfloWJF8F
         iAyw0FcA/3t8OVlxWcX91mI69aZo/Uwv3WQTznbf5Kr9RWp0un27Rtlwrk+nRgIZW8Nd
         kPOQ==
X-Forwarded-Encrypted: i=1; AL+hErE7I1LQnGZIbJhFEfUYTf5hq2zCxpvGMnwI6mg7/D9SnsmIbfD+KymfLVFtsLt/AokcWfctFjA6yiwU@vger.kernel.org
X-Gm-Message-State: AB4q+uEtxWblyhZNBh3EWSLRUIIVcc3uWS+XQD8hb7pfEGH91kW8umHe
	QWkmCliyGXr/vKsuTG/cO3AECTYPOW56JK1NgInMlkqGBZnHZ4wj70M=
X-Gm-Gg: AZFdTZfGjROMUiPwr0p/jQkXCbeHQkV54hGZZlIoBEg0EsMosAvjvVbf9soMq8tBkqJ
	bi2FcJbAX0k7Pbp8+eAygiDG+XYHJfJC83+1PHpWb8rPfFrBdgy9MFpWVv+vFYD6YL2ae0R1roG
	JpT6DJUZpod3d1wH5v4ZK0I/XZIsjXsQ3Y2KR59l0dHWbFlva3sfCuZL2rSXntA6YrvrcSvdx1S
	oapnFP+yT7rtPQX59bi8pe4Yv2h/nDDSOc6bt36yagId/kRK1a38A216O1+RUEcaMWFkAmCp2NJ
	VLuUETMqqxhrqYgNB2JIl/F2/V4Ss16zgGQfrKnm/wmw9D8JT+rfQzwHUY8aYXt0olY/BkTf1vM
	ZfcQdpTBupB4A6Ogty9UWQvbO1MaKImUss+Xw9HLqrhHZT/VeJbuCoxLc0pz4tEc4AYfByuBD0r
	z0c+ewL3ngLmpSI8opzufQm2Ie+gpxxAB5oMUqOgCb/Q6YCovCOe7C2SayNP7H2/kU5UAljmfgv
	pShWabqY1eyoEjFsANnhuyufOaKUWeN+Faw/igJC5fhe+2LxPcD2gNa1BmRlgwGNe4lzSx/kp95
	96nCPeSQ5urYVQBf5kXPWJeLHOUySW4PdBt0EtE8QHARdBZttXhYpiwBOJPi1Lg=
X-Received: by 2002:a05:693c:3697:b0:387:3032:8cfe with SMTP id 5a478bee46e88-38752153c3fmr1831635eec.25.1796390420430;
        Fri, 04 Dec 2026 05:20:20 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm7152700eec.16.2026.12.04.05.20.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:20:20 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: 
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
	Ihor Odainyi <pv4k@odayny.com>,
	Antoine Sidem <sidemantoine@gmail.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sebastian Reichel <sre@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-leds@vger.kernel.org,
	mfd@lists.linux.dev,
	platform-driver-x86@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 04/14] iio/light: add new driver for macsmc
Date: Fri,  4 Dec 2026 08:12:44 -0500
Message-ID: <20261204131619.5059-5-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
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

Add a driver for the ambient light sensors, exposed through
the standard IIO interface with left and right channels.

This replaces the light sensor support in applesmc.

Tested-by: Ihor Odainyi <pv4k@odayny.com>
Tested-by: Antoine Sidem <sidemantoine@gmail.com>
Signed-off-by: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
---
 drivers/iio/light/Kconfig        |  11 ++
 drivers/iio/light/Makefile       |   1 +
 drivers/iio/light/macsmc-light.c | 209 +++++++++++++++++++++++++++++++
 drivers/mfd/macsmc-core.c        |  11 ++
 4 files changed, 232 insertions(+)
 create mode 100644 drivers/iio/light/macsmc-light.c

diff --git a/drivers/iio/light/Kconfig b/drivers/iio/light/Kconfig
index 462fff1dd..f84707edc 100644
--- a/drivers/iio/light/Kconfig
+++ b/drivers/iio/light/Kconfig
@@ -457,6 +457,17 @@ config LV0104CS
 	  To compile this driver as a module, choose M here:
 	  the module will be called lv0104cs.
 
+config MACSMC_LIGHT
+	tristate "Apple SMC Light Sensor"
+	depends on MACSMC_ACPI
+	help
+	  Say Y here if you have a Intel-based Mac. and you
+	  want support for light sensors.
+
+	  To compile this driver as a module, choose M here:
+	  the module will be called macsmc_light
+
+
 config MAX44000
 	tristate "MAX44000 Ambient and Infrared Proximity Sensor"
 	depends on I2C
diff --git a/drivers/iio/light/Makefile b/drivers/iio/light/Makefile
index 6672ed01a..2ef4c054d 100644
--- a/drivers/iio/light/Makefile
+++ b/drivers/iio/light/Makefile
@@ -40,6 +40,7 @@ obj-$(CONFIG_LTR390)		+= ltr390.o
 obj-$(CONFIG_LTR501)		+= ltr501.o
 obj-$(CONFIG_LTRF216A)		+= ltrf216a.o
 obj-$(CONFIG_LV0104CS)		+= lv0104cs.o
+obj-$(CONFIG_MACSMC_LIGHT)	+= macsmc-light.o
 obj-$(CONFIG_MAX44000)		+= max44000.o
 obj-$(CONFIG_MAX44009)		+= max44009.o
 obj-$(CONFIG_NOA1305)		+= noa1305.o
diff --git a/drivers/iio/light/macsmc-light.c b/drivers/iio/light/macsmc-light.c
new file mode 100644
index 000000000..12d88035a
--- /dev/null
+++ b/drivers/iio/light/macsmc-light.c
@@ -0,0 +1,209 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Apple SMC Light Sensor Driver
+ *
+ * Copyright (C) 2026 Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
+ *
+ * Based on drivers/hwmom/applesmc.c:
+ * Copyright (C) 2007 Nicolas Boichat <nicolas@boichat.ch>
+ * Copyright (C) 2010 Henrik Rydberg <rydberg@euromail.se>
+ */
+
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/container_of.h>
+#include <linux/device.h>
+#include <linux/errno.h>
+#include <linux/mfd/macsmc.h>
+#include <linux/module.h>
+#include <linux/notifier.h>
+#include <linux/platform_device.h>
+#include <linux/sysfs.h>
+#include <linux/types.h>
+#include <linux/unaligned.h>
+
+#include <linux/iio/events.h>
+#include <linux/iio/iio.h>
+
+enum {
+	LEFT_LIGHT = 0,
+	RIGHT_LIGHT,
+};
+
+struct macsmc_light {
+	struct apple_smc *smc;
+	struct notifier_block nb;
+	struct iio_dev *indio_dev;
+	u8 size;		/* length of the ALV0 key, ALV1 has the same */
+	bool single_sensor;	/* one combined 10-bit value instead of ALV0 + ALV1 */
+};
+
+static int macsmc_light_read_raw(struct iio_dev *indio_dev,
+		const struct iio_chan_spec *chan,
+		int *val, int *val2, long mask)
+
+{
+	struct macsmc_light *drv = iio_priv(indio_dev);
+	u8 buffer[10];
+	int ret;
+
+	if (mask != IIO_CHAN_INFO_RAW)
+		return -EINVAL;
+
+	switch (chan->channel) {
+	case LEFT_LIGHT:
+		ret = apple_smc_read(drv->smc, SMC_KEY(ALV0), buffer, drv->size);
+		if (ret < 0)
+			return ret;
+
+		if (drv->single_sensor)
+			*val = get_unaligned_be16(buffer + 6) >> 2;
+		else
+			*val = buffer[2];
+
+		break;
+	case RIGHT_LIGHT:
+		if (drv->single_sensor) {
+			*val = 0;
+			break;
+		}
+		ret = apple_smc_read(drv->smc, SMC_KEY(ALV1), buffer, drv->size);
+		if (ret < 0)
+			return ret;
+
+		*val = buffer[2];
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return IIO_VAL_INT;
+}
+
+static int macsmc_light_event(struct notifier_block *nb, unsigned long event, void *data)
+{
+	struct macsmc_light *drv = container_of(nb, struct macsmc_light, nb);
+	struct iio_dev *indio_dev = drv->indio_dev;
+	s64 timestamp = iio_get_time_ns(indio_dev);
+
+	/* check if event is for us */
+	if (event != SMC_INT_ALS_CHANGE)
+		return NOTIFY_DONE;
+
+	iio_push_event(indio_dev,
+		       IIO_UNMOD_EVENT_CODE(IIO_LIGHT, LEFT_LIGHT,
+					    IIO_EV_TYPE_CHANGE,
+					    IIO_EV_DIR_EITHER),
+		       timestamp);
+
+	if (!drv->single_sensor) {
+		iio_push_event(indio_dev,
+			       IIO_UNMOD_EVENT_CODE(IIO_LIGHT, RIGHT_LIGHT,
+						    IIO_EV_TYPE_CHANGE,
+						    IIO_EV_DIR_EITHER),
+			       timestamp);
+	}
+
+	return NOTIFY_OK;
+}
+
+static void macsmc_light_unregister_notifier(void *data)
+{
+	struct macsmc_light *drv = data;
+
+	blocking_notifier_chain_unregister(drv->smc->event_handlers,
+					   &drv->nb);
+}
+
+static const struct iio_event_spec macsmc_light_events[] = {
+	{
+		.type = IIO_EV_TYPE_CHANGE,
+		.dir = IIO_EV_DIR_EITHER,
+	},
+};
+
+static const struct iio_chan_spec macsmc_light_channels[] = {
+	{
+		.type = IIO_LIGHT,
+		.channel = LEFT_LIGHT,
+		.indexed = 1,
+		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),
+		.event_spec = macsmc_light_events,
+		.num_event_specs = ARRAY_SIZE(macsmc_light_events),
+	},
+	{
+		.type = IIO_LIGHT,
+		.channel = RIGHT_LIGHT,
+		.indexed = 1,
+		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),
+		.event_spec = macsmc_light_events,
+		.num_event_specs = ARRAY_SIZE(macsmc_light_events),
+	},
+};
+
+static int macsmc_light_read_label(struct iio_dev *indio_dev,
+				   const struct iio_chan_spec *chan, char *label)
+{
+	return sysfs_emit(label, "%s\n", chan->channel == LEFT_LIGHT ? "left" : "right");
+}
+
+static const struct iio_info macsmc_light_info = {
+	.read_raw = macsmc_light_read_raw,
+	.read_label = macsmc_light_read_label,
+};
+
+static int macsmc_light_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct iio_dev *indio_dev;
+	struct macsmc_light *drv;
+	struct apple_smc_key_info info;
+	int ret;
+
+	indio_dev = devm_iio_device_alloc(dev, sizeof(*drv));
+	if (!indio_dev)
+		return -ENOMEM;
+
+	drv = iio_priv(indio_dev);
+	drv->smc = dev_get_drvdata(dev->parent);
+
+	ret = apple_smc_get_key_info(drv->smc, SMC_KEY(ALV0), &info);
+	if (ret < 0)
+		return -ENODEV;
+
+	if (info.size < 3 || info.size > 10)
+		return -ENODEV;
+
+	drv->size = info.size;
+	drv->single_sensor = info.size == 10;
+	drv->indio_dev = indio_dev;
+	drv->nb.notifier_call = macsmc_light_event;
+	ret = blocking_notifier_chain_register(drv->smc->event_handlers, &drv->nb);
+	if (ret)
+		return ret;
+
+	ret = devm_add_action_or_reset(dev, macsmc_light_unregister_notifier, drv);
+	if (ret)
+		return ret;
+
+	indio_dev->name = "macsmc-light";
+	indio_dev->modes = INDIO_DIRECT_MODE;
+	indio_dev->info = &macsmc_light_info;
+	indio_dev->channels = macsmc_light_channels;
+	indio_dev->num_channels = ARRAY_SIZE(macsmc_light_channels);
+
+	return devm_iio_device_register(dev, indio_dev);
+}
+
+static struct platform_driver macsmc_light_driver = {
+	.probe = macsmc_light_probe,
+	.driver = {
+		.name = "macsmc-light",
+	},
+};
+module_platform_driver(macsmc_light_driver);
+
+MODULE_AUTHOR("Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>");
+MODULE_LICENSE("Dual MIT/GPL");
+MODULE_DESCRIPTION("Apple SMC Light Sensor Driver");
+MODULE_ALIAS("platform:macsmc-light");
diff --git a/drivers/mfd/macsmc-core.c b/drivers/mfd/macsmc-core.c
index 1c1469828..6014df4fe 100644
--- a/drivers/mfd/macsmc-core.c
+++ b/drivers/mfd/macsmc-core.c
@@ -29,6 +29,10 @@ static const struct mfd_cell apple_smc_acpi_common[] = {
 	MFD_CELL_NAME("macsmc-power"),
 };
 
+static const struct mfd_cell apple_smc_acpi_light[] = {
+	MFD_CELL_NAME("macsmc-light"),
+};
+
 static const struct mfd_cell apple_smc_acpi_rtc[] = {
 	MFD_CELL_NAME("macsmc-rtc"),
 };
@@ -158,6 +162,13 @@ int apple_smc_probe(struct device *dev, const struct apple_smc_backend_ops *ops,
 				return ret;
 		}
 
+		if (apple_smc_key_exists(smc, SMC_KEY(ALV0))) {
+			ret = devm_mfd_add_devices(dev, -1, apple_smc_acpi_light,
+				ARRAY_SIZE(apple_smc_acpi_light), NULL, 0, NULL);
+			if (ret < 0)
+				return ret;
+		}
+
 	} else
 		ret = devm_mfd_add_devices(dev, -1, apple_smc_rtkit_devs,
 			ARRAY_SIZE(apple_smc_rtkit_devs), NULL, 0, NULL);
-- 
2.55.0

