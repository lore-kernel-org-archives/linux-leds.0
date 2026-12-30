Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661126;
	b=mi5DDLDC98jdwZX8pQcHCynhiNxgLzQA+XbDXHIqpSl2IpyUsECbT9XMZ7rNaospz1AZ
	 Ozn4WB2YWbciOAf5t9ZYky3uybIw8j0t/X0i9abqL8jNBfF/I+VomDAQ9ezqNXV8c5MR/
	 8hteSbBcff1qBWdX01bwvGe7x2HzBmk0zGKEeqeaDTf7dLyb0RYi8J6OZ1bwQ42ej63Ur
	 PMpv5YfRLSaI+ktnlng8/73x95O1EU11/p6b2TuRL4NIzr4tqLzMPdc26NNbDr0veFU0l
	 NQMohjjaIFxwTTil+p4Zk4ioQVErtHSLDiJwrdlFIzAd2QW51WHdwsC76FnbcaZMrQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=B6BqQ8tgyMzs7o8A/E0+Jf4pxhGSkKoc1/QY9X6ZTts=;
	b=0Jry6gkqyYSEBJP4CPVvl9VdnEiqJ9P2fYWU43Y0B/t6vyFMh8qQkENG44RIlCHPhd7T
	 pCClc0cfupEVkUp5L9LyXM4zydtPne4xIq34iqjQctHwyTwccvaaNaE2DbXnMcxLQMRfN
	 lO7rf8/cjW9Xe/MEWX7D41jebVmEUCie+iIvblcI+deafV+2a6T+emmi/1+ymVSDhyXE5
	 hO9rM1gn2709iHXpXU5+a8lcjjg6XrMb9qbaXzFKONj3Zdc9gUIUjAnHe2XrkvjQZEYr5
	 sWdw1ss6ujjg1XNyC8UmWPhOtE+3pHoc5sbPpSGsbk06X4uJM7mk0NhSGCVlBdq+MiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=JXrlCnwF;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9617606A6B4;
	Wed, 30 Dec 2026 20:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9617606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=JXrlCnwF
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 3264BE835D9;
	Wed, 30 Dec 2026 21:05:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798661121;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=B6BqQ8tgyMzs7o8A/E0+Jf4pxhGSkKoc1/QY9X6ZTts=;
	b=JXrlCnwFzc5s8F07orHlp72NYqHcnOafwNnC5AJpShgnTpSkj+W+ovKE2qBWz8yQQF5RRr
	BxSrF4k6PymgljYmGgV8h3PWhnSAhZpAJNeAhhte7UyzE/zOaVi2qPlyJRG6LuVF0qC6ho
	jXKPw4HRJLJAux/W4Izh/czAdU6e8ezeVUXI0tuL48iNvw2/CLo6S1RUspFXLMmcT5QK6Q
	jurYDzkJHCyi42+MNhxssBSartFIaY8ndaXAdAxJS9rJ+SRVMeDlr3Pvr5Mwp9Ib6UjcJT
	WpB6YCTll7g1MnOyViSNuEylCl7jWVguoGOgJW7iQp4Kgy3GJuV64QBGOc3ffQ==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id aMc8SWe0Hqhm; Wed, 30 Dec 2026 21:05:21 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Wed, 30 Dec 2026 21:05:20 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	Bevan Weiss <bevan.weiss@gmail.com>,
	Markus Stockhausen <markus.stockhausen@gmx.de>,
	Jonas Jelonek <jelonek.jonas@gmail.com>,
	Manuel Stocker <mensi@mensi.ch>,
	Kory Maincent <kory.maincent@bootlin.com>,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 3/3] leds: hasivo-mcu: Add Hasivo switch PoE LED MCU driver
Date: Wed, 30 Dec 2026 21:05:09 +0100
Message-ID: <20261230200509.1903881-4-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230200509.1903881-1-github@szelinsky.de>
References: <20261230200509.1903881-1-github@szelinsky.de>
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

Many Hasivo switches with PoE have a small microcontroller that drives
the PoE LEDs of up to eight ports. Add a driver for it, so that the
LEDs can be used as normal LEDs, for example to show the PoE state of
each port.

The MCU has two registers with four LEDs each. A write only takes effect
when bit 6 is set as well. So each change reads the register, changes
one bit and writes it back with bit 6 set. This happens under the regmap
lock, so two LEDs in the same register cannot get in each other's way.

The register layout and the extra bit come from the stock switch
firmware, and Bevan Weiss found them. OpenWrt drives these LEDs with
register-bit-led (leds-syscon) nodes on top of a generic MFD.
leds-syscon alone cannot do it, because it only changes the bit of the
LED. The MFD adds bit 6, but the device tree tells it to, so the
firmware protocol ends up in the binding. A small driver keeps it out.

Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
---
 MAINTAINERS                    |   1 +
 drivers/leds/Kconfig           |  14 +++
 drivers/leds/Makefile          |   1 +
 drivers/leds/leds-hasivo-mcu.c | 154 +++++++++++++++++++++++++++++++++
 4 files changed, 170 insertions(+)
 create mode 100644 drivers/leds/leds-hasivo-mcu.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 104b6da24b69..a27b03907433 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11956,6 +11956,7 @@ M:	Carlo Szelinsky <github@szelinsky.de>
 L:	linux-leds@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/leds/hasivo,s1300wp-8xgt-4s-plus-led-mcu.yaml
+F:	drivers/leds/leds-hasivo-mcu.c
 
 HDPVR USB VIDEO ENCODER DRIVER
 M:	Hans Verkuil <hverkuil@kernel.org>
diff --git a/drivers/leds/Kconfig b/drivers/leds/Kconfig
index 788e689fe875..40fdd0ccc436 100644
--- a/drivers/leds/Kconfig
+++ b/drivers/leds/Kconfig
@@ -383,6 +383,20 @@ config LEDS_IPAQ_MICRO
 	  Choose this option if you want to use the notification LED on
 	  Compaq/HP iPAQ h3100 and h3600.
 
+config LEDS_HASIVO_MCU
+	tristate "LED support for the Hasivo switch PoE LED MCU"
+	depends on LEDS_CLASS
+	depends on I2C
+	depends on MACH_REALTEK_RTL || COMPILE_TEST
+	select REGMAP_I2C
+	help
+	  This option enables support for the PoE LEDs on many Hasivo
+	  Ethernet switches. They are driven by a small microcontroller
+	  on the I2C bus.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called leds-hasivo-mcu.
+
 config LEDS_HP6XX
 	tristate "LED Support for the HP Jornada 6xx"
 	depends on LEDS_CLASS
diff --git a/drivers/leds/Makefile b/drivers/leds/Makefile
index 3da746279bb8..c694c6b4548d 100644
--- a/drivers/leds/Makefile
+++ b/drivers/leds/Makefile
@@ -34,6 +34,7 @@ obj-$(CONFIG_LEDS_DA903X)		+= leds-da903x.o
 obj-$(CONFIG_LEDS_DA9052)		+= leds-da9052.o
 obj-$(CONFIG_LEDS_GPIO)			+= leds-gpio.o
 obj-$(CONFIG_LEDS_GPIO_REGISTER)	+= leds-gpio-register.o
+obj-$(CONFIG_LEDS_HASIVO_MCU)		+= leds-hasivo-mcu.o
 obj-$(CONFIG_LEDS_HP6XX)		+= leds-hp6xx.o
 obj-$(CONFIG_LEDS_INTEL_SS4200)		+= leds-ss4200.o
 obj-$(CONFIG_LEDS_IP30)			+= leds-ip30.o
diff --git a/drivers/leds/leds-hasivo-mcu.c b/drivers/leds/leds-hasivo-mcu.c
new file mode 100644
index 000000000000..54b677ae7258
--- /dev/null
+++ b/drivers/leds/leds-hasivo-mcu.c
@@ -0,0 +1,154 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * LED driver for the PoE LED MCU on Hasivo switches
+ *
+ * The MCU drives the PoE LEDs of up to eight ports. Its firmware has no
+ * public documentation. The register layout below comes from the stock
+ * switch firmware:
+ *
+ *   reg 0x01: ports 1-4, bit 3 = port 1 ... bit 0 = port 4
+ *   reg 0x02: ports 5-8, bit 3 = port 5 ... bit 0 = port 8
+ *
+ * A write only takes effect when bit 6 (0x40) is set as well.
+ *
+ * Copyright (C) 2026 Carlo Szelinsky <github@szelinsky.de>
+ */
+
+#include <linux/bitmap.h>
+#include <linux/bitops.h>
+#include <linux/dev_printk.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/errno.h>
+#include <linux/i2c.h>
+#include <linux/leds.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/property.h>
+#include <linux/regmap.h>
+#include <linux/types.h>
+
+#define HASIVO_LED_REG_BASE		0x01
+#define HASIVO_LED_EXECUTE		BIT(6)
+#define HASIVO_LED_PER_REG		4
+#define HASIVO_LED_MAX			8
+
+struct hasivo_led {
+	struct led_classdev cdev;
+	struct regmap *regmap;
+	unsigned int reg;
+	u8 mask;
+};
+
+static int hasivo_led_write(struct hasivo_led *led, bool on)
+{
+	/*
+	 * Read, change one bit and write back, with the regmap lock held
+	 * across. The execute bit must be set in every write. If the LED is
+	 * already in the wanted state, nothing is written.
+	 */
+	return regmap_update_bits(led->regmap, led->reg,
+				  led->mask | HASIVO_LED_EXECUTE,
+				  (on ? led->mask : 0) | HASIVO_LED_EXECUTE);
+}
+
+static int hasivo_led_set(struct led_classdev *cdev,
+			  enum led_brightness brightness)
+{
+	struct hasivo_led *led = container_of(cdev, struct hasivo_led, cdev);
+
+	return hasivo_led_write(led, brightness != LED_OFF);
+}
+
+static int hasivo_led_add(struct device *dev, struct regmap *regmap,
+			  struct fwnode_handle *fwnode, u32 index)
+{
+	struct led_init_data init_data = { .fwnode = fwnode };
+	struct hasivo_led *led;
+	unsigned int val;
+	int ret;
+
+	led = devm_kzalloc_obj(dev, *led);
+	if (!led)
+		return -ENOMEM;
+
+	led->regmap = regmap;
+	led->reg = HASIVO_LED_REG_BASE + index / HASIVO_LED_PER_REG;
+	led->mask = BIT(HASIVO_LED_PER_REG - 1 - index % HASIVO_LED_PER_REG);
+	led->cdev.max_brightness = 1;
+	led->cdev.brightness_set_blocking = hasivo_led_set;
+
+	switch (led_init_default_state_get(fwnode)) {
+	case LEDS_DEFSTATE_ON:
+		led->cdev.brightness = 1;
+		ret = hasivo_led_write(led, true);
+		break;
+	case LEDS_DEFSTATE_KEEP:
+		ret = regmap_read(regmap, led->reg, &val);
+		if (!ret)
+			led->cdev.brightness = (val & led->mask) ? 1 : 0;
+		break;
+	default:
+		ret = hasivo_led_write(led, false);
+		break;
+	}
+	if (ret)
+		return ret;
+
+	return devm_led_classdev_register_ext(dev, &led->cdev, &init_data);
+}
+
+static const struct regmap_config hasivo_led_regmap_config = {
+	.reg_bits = 8,
+	.val_bits = 8,
+	.max_register = HASIVO_LED_REG_BASE + 1,
+};
+
+static int hasivo_led_probe(struct i2c_client *client)
+{
+	DECLARE_BITMAP(used, HASIVO_LED_MAX) = { };
+	struct device *dev = &client->dev;
+	struct regmap *regmap;
+	u32 index;
+	int ret;
+
+	regmap = devm_regmap_init_i2c(client, &hasivo_led_regmap_config);
+	if (IS_ERR(regmap))
+		return dev_err_probe(dev, PTR_ERR(regmap),
+				     "failed to init regmap\n");
+
+	device_for_each_child_node_scoped(dev, child) {
+		ret = fwnode_property_read_u32(child, "reg", &index);
+		if (ret)
+			return dev_err_probe(dev, ret, "%pfw: no reg\n", child);
+		if (index >= HASIVO_LED_MAX || test_and_set_bit(index, used))
+			return dev_err_probe(dev, -EINVAL, "%pfw: bad reg %u\n",
+					     child, index);
+
+		ret = hasivo_led_add(dev, regmap, child, index);
+		if (ret)
+			return dev_err_probe(dev, ret, "%pfw: cannot add LED\n",
+					     child);
+	}
+
+	return 0;
+}
+
+static const struct of_device_id hasivo_led_of_match[] = {
+	{ .compatible = "hasivo,s1300wp-8xgt-4s-plus-led-mcu" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, hasivo_led_of_match);
+
+static struct i2c_driver hasivo_led_driver = {
+	.driver = {
+		.name = "leds-hasivo-mcu",
+		.of_match_table = hasivo_led_of_match,
+	},
+	.probe = hasivo_led_probe,
+};
+module_i2c_driver(hasivo_led_driver);
+
+MODULE_AUTHOR("Carlo Szelinsky <github@szelinsky.de>");
+MODULE_DESCRIPTION("Hasivo switch PoE LED MCU driver");
+MODULE_LICENSE("GPL");
-- 
2.43.0

