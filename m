Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921739;
	b=4A1O0PhHYIAUT9s5T7vB4oVHrSREGvlfCg8hXWIRxZgT260rXUDZlC+72ph8z2C8lGdD
	 W0xCQ9YOLfCsFacRHLyqSZWXg3af0n/OWaM7MHVSC+g+yw0OEBBeiAoZ7jDmefCrh+iec
	 QGKozHdKrm6jOypoB6n7HRfFriGXSeO03CbisEP3xyRoEaKc7QH2k0FHlAPFLTJ0elvW/
	 y/5CU0N//Pw0qN134mtpyZzuZakimdRk1/FptlMMnd8lJKJnV9OkRK49uujHrr4zLZ6wx
	 v1Aldg4Itg+BSrtfN9GSKurYDAD5CLpWsnLJDm4LdHgrO0Ov9jby+hyztwJsiHcIIAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921739;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=HHRryx0UtLN+oYW3eTSo/XwO4fzKTuzC6gCvkS6oBak=;
	b=eE6wD1K4RBdHtRClHGMbsry/ExitCqOvx90js+1dG2YMxIeY9h2LjK2s3iMNf3lNbTib
	 3QbxCVvx2/MicszViDv5gxnd58yA6xAAdjZg/8Q91rkwyExF82kvG4HFYm2sn+1vk9bpy
	 9L9iPG3v4+F3n+zb8GTyZEsIYLth51WLaEXhb2ZZ9xBAnc1+tSQ1Y2qGplJn49UDNXtt4
	 EIzp4BBJAwIKj34TCvfUGnBgASeC32sSL8OvVDXCQpg4v2qhI6OdAo6TMSmzq2ssNd8yR
	 X6Ffd8rW7oA32bgEtdqGmHqnepCyjD9tF//+gDz87Zw4/Zp+ZzCeUcyYqmZrT8/c99Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=v+qQxf5J;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED1D606A6A9;
	Thu, 10 Dec 2026 16:55:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ED1D606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=v+qQxf5J
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id A743C4E41946;
	Thu, 10 Dec 2026 16:55:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7194760861;
	Thu, 10 Dec 2026 16:55:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5032E11ED130D;
	Thu, 10 Dec 2026 17:55:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796921734; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=HHRryx0UtLN+oYW3eTSo/XwO4fzKTuzC6gCvkS6oBak=;
	b=v+qQxf5JRMkggtMyTpINZEbWom6lhA10B7AS6wjFVn5KGTuGK7OHEQyEgMx0kNZY6am8eE
	AoyA9GpcM/sgUjDnpu2RMSZnKgDctDd1CqjUyhwM31TcrGU6jHfU9pWgSToXCv2iyYqxpm
	Z1CuaVBJcWTf99r5pEW3jcp1pWCHWj7eXEiPajd20svBAIMGnUbpkuhLOgLDKv66HQqUEv
	dhRNerauHtlDQtD3tIU12/5n6ZYvtK/4e/4grA6eulzCco22nlVBTP+U0tEdHhuGusvFfu
	DOhX/nI/w7WfkA0veyYpcaSWouOISd2LhH9d2N48kqYd9hVrvrfssKDMXSY9fg==
From: Paul Louvel <paul.louvel@bootlin.com>
Date: Thu, 10 Dec 2026 17:55:06 +0100
Subject: [PATCH net-next 3/4] net: dsa: lan9303: add LED support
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
Message-Id: <20261210-lan9303-leds-feature-v1-3-9919377d2b93@bootlin.com>
References: <20261210-lan9303-leds-feature-v1-0-9919377d2b93@bootlin.com>
In-Reply-To: <20261210-lan9303-leds-feature-v1-0-9919377d2b93@bootlin.com>
To: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
 Woojung Huh <woojung.huh@microchip.com>, UNGLinuxDriver@microchip.com
Cc: Maxime Chevalier <maxime.chevallier@bootlin.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Pascal Eberhard <pascal.eberhard@se.com>, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-leds@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org, 
 "Paul Louvel (Schneider Eletric)" <paul.louvel@bootlin.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796921716; l=20952;
 i=paul.louvel@bootlin.com; s=20260313; h=from:subject:message-id;
 bh=mVw6pPELecns0edT0++r5PaSzf7DdIU9l1YSZ6TLk5M=;
 b=+Ws8urGGhaDbhiJfCtQUfQOrwFZac1cjKaI5Tg1YRW5d1BGppMQ+tekPSvrWqxS/lNWOFXCW7
 6dlS1GN6/CLA+bEQ6VGNGABjK536utSH96qILYjcFDsxpyJ8Ni+2xUm
X-Developer-Key: i=paul.louvel@bootlin.com; a=ed25519;
 pk=eLW50NT18UAvUT5cAcYf88zNbBCZDLFXuptpyLVhVIU=
X-Last-TLS-Session-Version: TLSv1.3

The LAN9303 and LAN9354 have six LED pins, three per external port, and
two for the CPU port.
A single global LED_FUN field selects the function of all of them.

Expose the pins through the LED class, which gives userspace the
expected interface and lets the netdev trigger offload link, activity,
speed and duplex indications to the switch. When the requested
indications do not match a hardware preset, fall back to software
control.

The two chips have different LED_FUN masks and mappings, so use the
detected chip kind to select the appropriate set.

Signed-off-by: Paul Louvel (Schneider Electric) <paul.louvel@bootlin.com>
---
 drivers/net/dsa/Kconfig        |   9 +
 drivers/net/dsa/Makefile       |   1 +
 drivers/net/dsa/lan9303-core.c |  19 +-
 drivers/net/dsa/lan9303.h      |   1 +
 drivers/net/dsa/lan9303_leds.c | 544 +++++++++++++++++++++++++++++++++++++++++
 include/linux/dsa/lan9303.h    |  18 ++
 6 files changed, 589 insertions(+), 3 deletions(-)

diff --git a/drivers/net/dsa/Kconfig b/drivers/net/dsa/Kconfig
index d62f0cccf13d..8f041254367c 100644
--- a/drivers/net/dsa/Kconfig
+++ b/drivers/net/dsa/Kconfig
@@ -131,6 +131,15 @@ config NET_DSA_SMSC_LAN9303
 	  This enables support for the Microchip LAN9303/LAN9354 3 port ethernet
 	  switch chips.
 
+config NET_DSA_SMSC_LAN9303_LEDS
+	bool "LED support for Microchip LAN9303/LAN9354"
+	default y
+	depends on NET_DSA_SMSC_LAN9303
+	depends on LEDS_CLASS=y
+	help
+	  This enables support for the LEDs connected to the Microchip
+	  LAN9303/LAN9354 switch.
+
 config NET_DSA_SMSC_LAN9303_I2C
 	tristate "SMSC/Microchip LAN9303 3-ports 10/100 ethernet switch in I2C managed mode"
 	depends on I2C
diff --git a/drivers/net/dsa/Makefile b/drivers/net/dsa/Makefile
index 7e637d56b35c..763ae3fa47bd 100644
--- a/drivers/net/dsa/Makefile
+++ b/drivers/net/dsa/Makefile
@@ -9,6 +9,7 @@ obj-$(CONFIG_NET_DSA_MT7628) += mt7628.o
 obj-$(CONFIG_NET_DSA_MV88E6060) += mv88e6060.o
 obj-$(CONFIG_NET_DSA_RZN1_A5PSW) += rzn1_a5psw.o
 obj-$(CONFIG_NET_DSA_SMSC_LAN9303) += lan9303-core.o
+obj-$(CONFIG_NET_DSA_SMSC_LAN9303_LEDS) += lan9303_leds.o
 obj-$(CONFIG_NET_DSA_SMSC_LAN9303_I2C) += lan9303_i2c.o
 obj-$(CONFIG_NET_DSA_SMSC_LAN9303_MDIO) += lan9303_mdio.o
 obj-$(CONFIG_NET_DSA_VITESSE_VSC73XX) += vitesse-vsc73xx-core.o
diff --git a/drivers/net/dsa/lan9303-core.c b/drivers/net/dsa/lan9303-core.c
index 17189bda07c8..82ff06c1bc89 100644
--- a/drivers/net/dsa/lan9303-core.c
+++ b/drivers/net/dsa/lan9303-core.c
@@ -903,9 +903,15 @@ static int lan9303_check_device(struct lan9303 *chip)
 		return ret;
 	}
 
-	if (((reg >> 16) != LAN9303_CHIP_ID) &&
-	    ((reg >> 16) != LAN9354_CHIP_ID) &&
-	    ((reg >> 16) != LAX9303_CHIP_ID)) {
+	switch (reg >> 16) {
+	case LAX9303_CHIP_ID:
+	case LAN9303_CHIP_ID:
+		chip->kind = LAN9303_KIND_9303;
+		break;
+	case LAN9354_CHIP_ID:
+		chip->kind = LAN9303_KIND_9354;
+		break;
+	default:
 		dev_err(chip->dev, "unexpected device found: LAN%4.4X\n",
 			reg >> 16);
 		return -ENODEV;
@@ -1455,6 +1461,7 @@ int lan9303_probe(struct lan9303 *chip, struct device_node *np)
 
 	mutex_init(&chip->indirect_mutex);
 	mutex_init(&chip->alr_mutex);
+	mutex_init(&chip->led_mutex);
 
 	ret = lan9303_probe_reset_gpio(chip, np);
 	if (ret)
@@ -1485,6 +1492,12 @@ int lan9303_probe(struct lan9303 *chip, struct device_node *np)
 		return ret;
 	}
 
+#ifdef CONFIG_NET_DSA_SMSC_LAN9303_LEDS
+	ret = lan9303_leds_setup(chip);
+	if (ret)
+		dev_err(chip->dev, "failed to setup LEDs: %d\n", ret);
+#endif
+
 	return 0;
 }
 EXPORT_SYMBOL(lan9303_probe);
diff --git a/drivers/net/dsa/lan9303.h b/drivers/net/dsa/lan9303.h
index c7f73efa50f0..de87ec232cd1 100644
--- a/drivers/net/dsa/lan9303.h
+++ b/drivers/net/dsa/lan9303.h
@@ -11,3 +11,4 @@ extern const struct lan9303_phy_ops lan9303_indirect_phy_ops;
 int lan9303_probe(struct lan9303 *chip, struct device_node *np);
 int lan9303_remove(struct lan9303 *chip);
 void lan9303_shutdown(struct lan9303 *chip);
+int lan9303_leds_setup(struct lan9303 *chip);
diff --git a/drivers/net/dsa/lan9303_leds.c b/drivers/net/dsa/lan9303_leds.c
new file mode 100644
index 000000000000..8e3f8501e6aa
--- /dev/null
+++ b/drivers/net/dsa/lan9303_leds.c
@@ -0,0 +1,544 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/errno.h>
+#include <linux/leds.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/property.h>
+#include <linux/regmap.h>
+#include <linux/uleds.h>
+
+#include "lan9303.h"
+
+#define LAN9303_LED_CFG				0x6f
+# define LAN9303_LED_CFG_LED_FUN_SHIFT		8
+# define LAN9303_LED_CFG_LED_FUN_MASK		GENMASK(9, 8)
+# define LAN9354_LED_CFG_LED_FUN_MASK		GENMASK(10, 8)
+
+#define LAN9303_GPIO_CFG			0x78
+# define LAN9354_GPIO_CFG_1588_EN_SHIFT		8
+
+#define LAN9303_GPIO_DATA_DIR			0x79
+# define LAN9303_GPIO_DIR_SHIFT			16
+
+#define LAN9303_NBR_LEDS_PER_PORT		3
+
+#define T_LINK		BIT(TRIGGER_NETDEV_LINK)
+#define T_LINK10	BIT(TRIGGER_NETDEV_LINK_10)
+#define T_LINK100	BIT(TRIGGER_NETDEV_LINK_100)
+#define T_TX		BIT(TRIGGER_NETDEV_TX)
+#define T_RX		BIT(TRIGGER_NETDEV_RX)
+#define T_FD		BIT(TRIGGER_NETDEV_FULL_DUPLEX)
+#define T_COL		(BIT(TRIGGER_NETDEV_TX_ERR) | BIT(TRIGGER_NETDEV_RX_ERR))
+#define T_ACT		(T_TX | T_RX)
+#define T_LINK_ACT	(T_LINK | T_ACT)
+#define T_LINK10_ACT	(T_LINK10 | T_ACT)
+#define T_LINK100_ACT	(T_LINK100 | T_ACT)
+#define T_FD_COL	(T_FD | T_COL)
+
+#define to_lan9303_led(led_cdev)					\
+	container_of((led_cdev), struct lan9303_led, cdev)
+
+/**
+ * struct lan9303_led - per-LED state for a LED pin
+ * @cdev: LED class device
+ * @chip: back-pointer to the switch
+ * @flags: flags describing the LED function when offloaded to hardware.
+ * @port_num: external switch port number (1 or 2)
+ * @led_num: physical LED number (0-5)
+ * @en: offloaded to hardware
+ * @active_low: open-drain / push-pull
+ */
+struct lan9303_led {
+	struct led_classdev cdev;
+	struct lan9303 *chip;
+	unsigned long flags;
+	int port_num;
+	int led_num;
+	bool en;
+	bool active_low;
+};
+
+/**
+ * struct lan9303_led_variant - chip-specific LED_FUN description
+ * @fun_mask: mask of the LED_FUN field in LED_CFG
+ * @fun_shift: shift of the LED_FUN field in LED_CFG
+ * @n_preset_to_flags: number of presets in @preset_to_flags
+ * @preset_to_flags: preset-to-LED-pin flags mapping
+ */
+struct lan9303_led_variant {
+	u32 fun_mask;
+	u32 fun_shift;
+	unsigned int n_preset_to_flags;
+	const unsigned long (*preset_to_flags)[LAN9303_NBR_LEDS];
+};
+
+static int __maybe_unused lan9303_led_find_preset(struct lan9303 *chip, struct lan9303_led *target,
+						  unsigned long requested_flags)
+{
+	struct lan9303_led *other;
+	unsigned long preset_flags;
+	unsigned int preset, i;
+
+	if (!requested_flags)
+		return -EOPNOTSUPP;
+
+	for (preset = 0; preset < chip->led_variant->n_preset_to_flags; preset++) {
+		preset_flags = chip->led_variant->preset_to_flags[preset][target->led_num];
+
+		/*
+		 * Preset must be supported and satisfy the target LED's
+		 * requested function.
+		 */
+		if (!preset_flags || preset_flags != requested_flags)
+			continue;
+
+		for (i = 0; i < LAN9303_NBR_LEDS; i++) {
+			other = chip->leds[i];
+
+			/* Skip LEDs not configured, self, and those not offloaded to hardware. */
+			if (!other || other == target || !other->en)
+				continue;
+
+			preset_flags = chip->led_variant->preset_to_flags[preset][other->led_num];
+
+			/* All offloaded LEDs must be satisfied by this preset. */
+			if (preset_flags != other->flags)
+				break;
+		}
+
+		if (i == LAN9303_NBR_LEDS)
+			return preset;
+	}
+
+	return -EOPNOTSUPP;
+}
+
+static int lan9303_gpio_set(struct led_classdev *led_cdev, unsigned int value)
+{
+	struct lan9303_led *led = to_lan9303_led(led_cdev);
+	unsigned int mask, val, gpio = led->led_num;
+	struct lan9303 *chip = led->chip;
+	int ret;
+
+	/* Enables the associated pin as GPIO output. */
+	ret = regmap_clear_bits(chip->regmap, LAN9303_LED_CFG, BIT(gpio));
+	if (ret)
+		return ret;
+
+	led->en = false;
+	led->flags = 0;
+
+	mask = BIT(gpio);
+	if (chip->kind == LAN9303_KIND_9354)
+		mask |= BIT(LAN9354_GPIO_CFG_1588_EN_SHIFT + gpio);
+
+	if (led->active_low)
+		val = 0;
+	else
+		val = BIT(gpio);
+
+	ret = regmap_update_bits(chip->regmap, LAN9303_GPIO_CFG, mask, val);
+	if (ret)
+		return ret;
+
+	mask = BIT(LAN9303_GPIO_DIR_SHIFT + gpio) | BIT(gpio);
+	val = BIT(LAN9303_GPIO_DIR_SHIFT + gpio);
+	if (led->active_low)
+		val |= value ? 0 : BIT(gpio);
+	else
+		val |= value ? BIT(gpio) : 0;
+
+	ret = regmap_update_bits(chip->regmap, LAN9303_GPIO_DATA_DIR, mask, val);
+	if (ret)
+		return ret;
+
+	return 0;
+}
+
+static int __maybe_unused lan9303_hw_control_is_supported(struct led_classdev *led_cdev,
+							  unsigned long flags)
+{
+	struct lan9303_led *target = to_lan9303_led(led_cdev);
+	struct lan9303 *chip = target->chip;
+	int ret;
+
+	guard(mutex)(&chip->led_mutex);
+
+	ret = lan9303_led_find_preset(chip, target, flags);
+	if (ret < 0) {
+		target->en = false;
+		target->flags = 0;
+
+		return ret;
+	}
+
+	target->en = true;
+	target->flags = flags;
+
+	return ret;
+}
+
+static int __maybe_unused lan9303_hw_control_get(struct led_classdev *led_cdev,
+						 unsigned long *flagsp)
+{
+	struct lan9303_led *led = to_lan9303_led(led_cdev);
+	struct lan9303 *chip = led->chip;
+	unsigned int val;
+	bool en;
+	u8 preset;
+	int ret;
+
+	guard(mutex)(&chip->led_mutex);
+
+	ret = regmap_read(chip->regmap, LAN9303_LED_CFG, &val);
+	if (ret)
+		return ret;
+
+	preset = (val & chip->led_variant->fun_mask) >> chip->led_variant->fun_shift;
+	en = (val & BIT(led->led_num)) != 0;
+
+	if (en)
+		*flagsp = chip->led_variant->preset_to_flags[preset][led->led_num];
+	else
+		*flagsp = 0;
+
+	led->en = en;
+	led->flags = *flagsp;
+
+	return 0;
+}
+
+static struct device __maybe_unused *lan9303_hw_control_get_device(struct led_classdev *led_cdev)
+{
+	struct lan9303_led *led = to_lan9303_led(led_cdev);
+	struct lan9303 *chip = led->chip;
+	struct dsa_port *dp;
+
+	if (!chip->ds)
+		return NULL;
+
+	dp = dsa_to_port(chip->ds, led->port_num);
+	if (!dp)
+		return NULL;
+
+	return dp->user ? &dp->user->dev : NULL;
+}
+
+static int __maybe_unused lan9303_hw_control_set(struct led_classdev *led_cdev, unsigned long flags)
+{
+	struct lan9303_led *led = to_lan9303_led(led_cdev);
+	struct lan9303 *chip = led->chip;
+	unsigned int bits, mask;
+	int preset, ret;
+
+	guard(mutex)(&chip->led_mutex);
+
+	ret = lan9303_led_find_preset(chip, led, flags);
+	if (unlikely(ret < 0))
+		goto fail;
+
+	preset = ret;
+
+	/* Enable the associated pin as LED output and select the function. */
+	mask = chip->led_variant->fun_mask | BIT(led->led_num);
+	bits = (preset << chip->led_variant->fun_shift) | BIT(led->led_num);
+
+	/*
+	 * If the LED is offloaded to hardware, open-drain/open-source depends
+	 * upon the strap value sampled at reset.
+	 */
+	ret = regmap_update_bits(chip->regmap, LAN9303_LED_CFG, mask, bits);
+	if (ret)
+		goto fail;
+
+	led->en = true;
+	led->flags = flags;
+
+	return 0;
+
+fail:
+	led->en = false;
+	led->flags = 0;
+
+	return ret;
+}
+
+static int lan9303_brightness_set_blocking(struct led_classdev *led_cdev,
+					   enum led_brightness brightness)
+{
+	struct lan9303_led *led = to_lan9303_led(led_cdev);
+	struct lan9303 *chip = led->chip;
+
+	guard(mutex)(&chip->led_mutex);
+
+	return lan9303_gpio_set(led_cdev, brightness);
+}
+
+static unsigned int lan9303_led_pin(unsigned int port_num, unsigned int led_num)
+{
+	return (port_num - 1) * LAN9303_NBR_LEDS_PER_PORT + led_num;
+}
+
+static int lan9303_led_set_default_state(struct lan9303_led *led, struct fwnode_handle *fwnode)
+{
+	struct led_classdev *led_cdev = &led->cdev;
+	enum led_default_state state;
+
+	state = led_init_default_state_get(fwnode);
+
+	switch (state) {
+	case LEDS_DEFSTATE_KEEP:
+		return 0;
+	case LEDS_DEFSTATE_OFF:
+	case LEDS_DEFSTATE_ON:
+		led_cdev->brightness = state == LEDS_DEFSTATE_ON;
+		break;
+	}
+
+	return lan9303_brightness_set_blocking(led_cdev, led_cdev->brightness);
+}
+
+static int lan9303_led_setup(struct lan9303 *priv, int port_num, struct fwnode_handle *fwnode)
+{
+	struct led_init_data init_data = {};
+	struct device *dev = priv->ds->dev;
+	struct led_classdev *led_cdev;
+	char name[LED_MAX_NAME_SIZE];
+	struct lan9303_led *led;
+	u32 led_num;
+	int ret;
+
+	ret = fwnode_property_read_u32(fwnode, "reg", &led_num);
+	if (ret)
+		return ret;
+
+	if (port_num < 1 || port_num > LAN9303_NBR_PORTS) {
+		dev_err(dev, "Invalid port %d\n", port_num);
+		return -EINVAL;
+	}
+
+	if (led_num >= LAN9303_NBR_LEDS_PER_PORT) {
+		dev_err(dev, "Invalid LED reg %u for port %d\n", led_num, port_num);
+		return -EINVAL;
+	}
+
+	led = devm_kzalloc(dev, sizeof(*led), GFP_KERNEL);
+	if (!led)
+		return -ENOMEM;
+
+	led->chip = priv;
+	led->port_num = port_num;
+	led->led_num = lan9303_led_pin(port_num, led_num);
+	led->active_low = !fwnode_property_read_bool(fwnode, "active-high");
+
+	mutex_lock(&priv->led_mutex);
+	if (priv->leds[led->led_num]) {
+		mutex_unlock(&priv->led_mutex);
+		dev_err(dev, "LED %u for port %d already configured\n", led_num, port_num);
+		return -EEXIST;
+	}
+	priv->leds[led->led_num] = led;
+	mutex_unlock(&priv->led_mutex);
+
+	led_cdev = &led->cdev;
+	led_cdev->max_brightness = 1;
+	led_cdev->brightness_set_blocking = lan9303_brightness_set_blocking;
+#ifdef CONFIG_LEDS_TRIGGERS
+	led_cdev->hw_control_trigger = "netdev";
+	led_cdev->hw_control_get_device = lan9303_hw_control_get_device;
+	led_cdev->hw_control_is_supported = lan9303_hw_control_is_supported;
+	led_cdev->hw_control_get = lan9303_hw_control_get;
+	led_cdev->hw_control_set = lan9303_hw_control_set;
+#endif
+
+	ret = lan9303_led_set_default_state(led, fwnode);
+	if (ret) {
+		dev_err(dev, "Failed to apply default state to LED %u for port %d: %d\n", led_num,
+			port_num, ret);
+		return ret;
+	}
+
+	snprintf(name, sizeof(name), LAN9303_NAME "-%u:%02d:%02u", priv->ds->index, port_num,
+		 led_num);
+
+	init_data.fwnode = fwnode;
+	init_data.devicename = name;
+	init_data.default_label = ":port";
+	init_data.devname_mandatory = true;
+
+	ret = devm_led_classdev_register_ext(dev, led_cdev, &init_data);
+	if (ret) {
+		dev_err(dev, "Failed to register LED %s: %d\n", name, ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static int lan9303_leds_setup_port(struct lan9303 *priv, int port)
+{
+	struct dsa_switch *ds = priv->ds;
+	struct device_node *leds_np;
+	struct dsa_port *dp;
+
+	dp = dsa_to_port(ds, port);
+	leds_np = of_get_child_by_name(dp->dn, "leds");
+	if (!leds_np)
+		return 0;
+
+	for_each_child_of_node_scoped(leds_np, led_np) {
+		/* Allow partial LEDs configuration, ignore return value. */
+		lan9303_led_setup(priv, port, of_fwnode_handle(led_np));
+	}
+
+	of_node_put(leds_np);
+	return 0;
+}
+
+/* See LAN9354 datasheet Table 17-1 (000b-011b) and Table 17-2 (100b-111b). */
+static const unsigned long lan9354_led_fun_mapping[][LAN9303_NBR_LEDS] = {
+	{
+		T_LINK100,		/* LED0/P1: Speed */
+		T_FD_COL,		/* LED1/P1: Full-duplex/Collision */
+		T_LINK_ACT,		/* LED2/P1: Link/Activity */
+		T_LINK100,		/* LED3/P2: Speed */
+		T_FD_COL,		/* LED4/P2: Full-duplex/Collision */
+		T_LINK_ACT,		/* LED5/P2: Link/Activity */
+	},
+	{
+		T_LINK10_ACT,		/* LED0/P1: 10Link/Activity */
+		T_FD_COL,		/* LED1/P1: Full-duplex/Collision */
+		T_LINK100_ACT,		/* LED2/P1: 100Link/Activity */
+		T_LINK10_ACT,		/* LED3/P2: 10Link/Activity */
+		T_FD_COL,		/* LED4/P2: Full-duplex/Collision */
+		T_LINK100_ACT,		/* LED5/P2: 100Link/Activity */
+	},
+	{
+		T_LINK100,		/* LED0/P1: Speed */
+		T_LINK_ACT,		/* LED1/P1: Link/Activity */
+		0,			/* LED2/P0: Unsupported */
+		T_LINK100,		/* LED3/P2: Speed */
+		T_LINK_ACT,		/* LED4/P2: Link/Activity */
+		0,			/* LED5/P0: Unsupported */
+	},
+	{
+		T_LINK100,		/* LED0/P1: Speed */
+		T_LINK,			/* LED1/P1: Link */
+		T_ACT,			/* LED2/P1: Activity */
+		T_LINK100,		/* LED3/P2: Speed */
+		T_LINK,			/* LED4/P2: Link */
+		T_ACT,			/* LED5/P2: Activity */
+	},
+	{
+		T_FD_COL,		/* LED0/P1: Full-duplex/Collision */
+		T_LINK,			/* LED1/P1: Link */
+		T_ACT,			/* LED2/P1: Activity */
+		T_FD_COL,		/* LED3/P2: Full-duplex/Collision */
+		T_LINK,			/* LED4/P2: Link */
+		T_ACT,			/* LED5/P2: Activity */
+	},
+	{
+		T_LINK100,		/* LED0/P1: 100Link */
+		T_LINK10,		/* LED1/P1: 10Link */
+		T_ACT,			/* LED2/P1: Activity */
+		T_LINK100,		/* LED3/P2: 100Link */
+		T_LINK10,		/* LED4/P2: 10Link */
+		T_ACT,			/* LED5/P2: Activity */
+	},
+	{
+		0,			/* Reserved */
+		0,			/* Reserved */
+		0,			/* Reserved */
+		0,			/* Reserved */
+		0,			/* Reserved */
+		0,			/* Reserved */
+	},
+	{
+		0,			/* Unsupported */
+		0,			/* Unsupported */
+		0,			/* Unsupported */
+		0,			/* Unsupported */
+		0,			/* Unsupported */
+		0,			/* Unsupported */
+	}
+};
+
+/* See LAN9303 datasheet Table 12-1. */
+static const unsigned long lan9303_led_fun_mapping[][LAN9303_NBR_LEDS] = {
+	{
+		T_LINK100,		/* LED0/P1: Speed */
+		T_FD_COL,		/* LED1/P1: Full-duplex/Collision */
+		T_LINK_ACT,		/* LED2/P1: Link/Activity */
+		T_LINK100,		/* LED3/P2: Speed */
+		T_FD_COL,		/* LED4/P2: Full-duplex/Collision */
+		T_LINK_ACT,		/* LED5/P2: Link/Activity */
+	},
+	{
+		T_LINK10_ACT,		/* LED0/P1: 10Link/Activity */
+		T_FD_COL,		/* LED1/P1: Full-duplex/Collision */
+		T_LINK100_ACT,		/* LED2/P1: 100Link/Activity */
+		T_LINK10_ACT,		/* LED3/P2: 10Link/Activity */
+		T_FD_COL,		/* LED4/P2: Full-duplex/Collision */
+		T_LINK100_ACT,		/* LED5/P2: 100Link/Activity */
+	},
+	{
+		T_LINK100,		/* LED0/P1: Speed */
+		T_LINK_ACT,		/* LED1/P1: Link/Activity */
+		0,			/* LED2/P0: Unsupported */
+		T_LINK100,		/* LED3/P2: Speed */
+		T_LINK_ACT,		/* LED4/P2: Link/Activity */
+		0,			/* LED5/P0: Unsupported */
+	},
+	{
+		0,			/* Unsupported */
+		0,			/* Unsupported */
+		0,			/* Unsupported */
+		0,			/* Unsupported */
+		0,			/* Unsupported */
+		0,			/* Unsupported */
+	}
+};
+
+static const struct lan9303_led_variant lan9303_led_variant = {
+	.fun_mask = LAN9303_LED_CFG_LED_FUN_MASK,
+	.fun_shift = LAN9303_LED_CFG_LED_FUN_SHIFT,
+	.n_preset_to_flags = ARRAY_SIZE(lan9303_led_fun_mapping),
+	.preset_to_flags = lan9303_led_fun_mapping,
+};
+
+static const struct lan9303_led_variant lan9354_led_variant = {
+	.fun_mask = LAN9354_LED_CFG_LED_FUN_MASK,
+	.fun_shift = LAN9303_LED_CFG_LED_FUN_SHIFT,
+	.n_preset_to_flags = ARRAY_SIZE(lan9354_led_fun_mapping),
+	.preset_to_flags = lan9354_led_fun_mapping,
+};
+
+int lan9303_leds_setup(struct lan9303 *priv)
+{
+	struct dsa_switch *ds = priv->ds;
+	struct dsa_port *dp;
+
+	switch (priv->kind) {
+	case LAN9303_KIND_9303:
+		priv->led_variant = &lan9303_led_variant;
+		break;
+	case LAN9303_KIND_9354:
+		priv->led_variant = &lan9354_led_variant;
+		break;
+	default:
+		return -ENODEV;
+	}
+
+	dsa_switch_for_each_user_port(dp, ds) {
+		if (!dp->dn)
+			continue;
+
+		/* Allow partial LEDs configuration, ignore return value. */
+		lan9303_leds_setup_port(priv, dp->index);
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(lan9303_leds_setup);
diff --git a/include/linux/dsa/lan9303.h b/include/linux/dsa/lan9303.h
index 3ce7cbcc37a3..2152bfecbfba 100644
--- a/include/linux/dsa/lan9303.h
+++ b/include/linux/dsa/lan9303.h
@@ -1,7 +1,20 @@
 /* Included by drivers/net/dsa/lan9303.h and net/dsa/tag_lan9303.c */
+#include <linux/leds.h>
 #include <linux/if_ether.h>
 
+#define LAN9303_NAME "lan9303"
+#define LAN9303_NBR_PORTS 2
+#define LAN9303_NBR_LEDS 6
+
 struct lan9303;
+struct lan9303_led;
+struct lan9303_led_variant;
+
+enum lan9303_chip_kind {
+	LAN9303_KIND_UNKNOWN,
+	LAN9303_KIND_9303,
+	LAN9303_KIND_9354,
+};
 
 struct lan9303_phy_ops {
 	/* PHY 1 and 2 access*/
@@ -27,9 +40,14 @@ struct lan9303 {
 	struct dsa_switch *ds;
 	struct mutex indirect_mutex; /* protect indexed register access */
 	struct mutex alr_mutex; /* protect ALR access */
+	struct mutex led_mutex; /* protect LED_FUN and LED state */
 	const struct lan9303_phy_ops *ops;
 	bool is_bridged; /* true if port 1 and 2 are bridged */
 
+	enum lan9303_chip_kind kind;
+	const struct lan9303_led_variant *led_variant;
+	struct lan9303_led *leds[LAN9303_NBR_LEDS];
+
 	/* remember LAN9303_SWE_PORT_STATE while not bridged */
 	u32 swe_port_state;
 	/* LAN9303 do not offer reading specific ALR entry. Cache all

-- 
2.56.1

