Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796344501;
	b=oxOLndMwRbKIpQj1u/WoMBRPenFggLAJypAK1ZlukI46mokpF0Dtbc7wUSiUCCtbgTVB
	 /gub/j7J5Z0uxIWDUcJ1mdr24teeNO1C/vMLOC8552Clasp5C9mMAlRDFBHoain8Xo7sc
	 Z3YkEZyI3h4wS7EV9hZLUgSxkOvT7XgLLXvpsgzMEvmU0a8xeuvXnAjVWR4ZN7HzIr+iC
	 IRWZkn6dyM6CubzaE7v3l+XJb/H3n5czIhJLvykXtqJjDkCRXb1+yb4h7ej3gu9jQLrXt
	 SiyWsLvwcKTK8r5mUBooeN+iehm/TivdWbN87qS82occoAQ6CsK5RO1pGwZDxCuCocw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344501;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GOyd22oRB4PLrt/CrcPAgWqPY7x8/m3kxUGoiVZdrO0=;
	b=5RnP4coTqTBEx047FtxhWvgiZuzDEq//DEO9fruu70ae+PHop57LWLiCHsBe4RZYCMR4
	 dCPAp7cfy6LOPwAnmve5WahNz1qY3F44T78yxW+TNTQ7RIWGC7owkhRyDqQloTN8KC9OC
	 cBlgfqUiC4YO5WRE0AFTsWUeuOMX0sQj5SrXxjYqJ/W0vkbiT6uLrQ+oN6d8XykbvQHxq
	 8HQ6syLiL73q7Mk0DNsjiUHns1nM/ipac4ZVLQ3wqItApbMRBLZBx7ex+YjGoLCyFABku
	 vgBaEZ+P+Dth/qxB3+OkfIci4WOn4d+F0v7qlLP8ptgx2de0SNq5ofBvJB/D9QltBdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6aPCHPE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F031606A33F;
	Fri,  4 Dec 2026 00:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6aPCHPE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796344500;
	b=LOzhf1BtBWx7yaLBc9SwDGiUNX7alDPq1UOj74TrVh3RC4V/gU39Q2R+hpALXEe3mBjA
	 h4VaPlh3IuNBehWclsuqoKenhHdA+ecxEfEIEIPp6db4sXQkcEdvmF1Q/DomXZYqJAaD1
	 NHunjMcTHz5rvd09JCscOfP1XTVJpxw3EQo9FNOdqWwheZAeWfsE8IWNsrsiB+/HepHKo
	 sr7DdM1z06uiqn0u3vv7ArVrCrAfsXow5qib+G8zOG80PgZVKShhhxbnzeFyelKDPEJdU
	 F6oAg9Tz7K+Iwim7fZ5ihtGHQ10ZcQYmvoZ+eFrjzPdqtYYEHhmwdtCx1xOYe09ks4A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796344500;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GOyd22oRB4PLrt/CrcPAgWqPY7x8/m3kxUGoiVZdrO0=;
	b=uasgZQhvW81J/ZYnzir3l8akEHSqH/uC/ft3zeZ8Gklc8SYaLzlOM2LC6HQO80MQaDLn
	 U7KqEGa7DYfSkVmgGm3e801Fm8lHqPzfRAmCfBUP1oECRPsR29Is1gLVqoutEqEIIl9yO
	 O2gYf34nJbwSwp3mIj/vFTYeXMhWmNZ/dXsNyVR9DS+lvqJ4bmc44A96yZvCCnCRHVA0I
	 YDDI3Pq2wAFvm8eRo7VYm3HsbFMiiX3pwplyCO1eMv2BwkOkUrNMO9CJD04ug/U2As3sv
	 Gxei8regUyWfLb8KtdkK1KzocWMj/Dl5EJ5X9CGYDucPXv4wRGpyHbGKjNO/jndsQYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A1BF91F000CE;
	Fri,  4 Dec 2026 00:34:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796344500;
	bh=GOyd22oRB4PLrt/CrcPAgWqPY7x8/m3kxUGoiVZdrO0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=g6aPCHPEZq2NurSQSQ2UxL+T2LN+iWc9UXzU/rDlJ4cA6Rtw4F1YTP0WuarwAK4Wt
	 TUHz/krEQu00Cl+ahH6DHEKKZ6ik8EWgMiJ21HVosDyo4+Q7sprQ+Y3aJiKvHwl/w1
	 vZpgDsf6kR2j635d3Xs8stra9gMw9TdZWS3uF0ShfIh9CV1WDZ6RliEucFduSd4gfD
	 X8fnUhRc1DxMMnEhoRmPUDKuibD6tWWMwNT+h0++QxcfeCz07ADK7xS5sMhpyJYwkQ
	 +sW+DIWAcoxFf/s+E6D1vz0FEwmxSK4X0JKyNH8oXO2IsnqS0hpzWZk3n3Q8SEAjZx
	 3u1ARzcuYqUpQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2F29141802;
	Fri,  4 Dec 2026 00:34:59 +0000 (UTC)
From: Peter LaDow via B4 Relay <devnull+pladow.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 16:34:49 -0800
Subject: [PATCH v4 3/3] leds: rgb: lp5860: Add I2C interface support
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
Message-Id: <20261203-add-i2c-support-for-lp5860-v4-3-dd84962336b1@gmail.com>
References: <20261203-add-i2c-support-for-lp5860-v4-0-dd84962336b1@gmail.com>
In-Reply-To: <20261203-add-i2c-support-for-lp5860-v4-0-dd84962336b1@gmail.com>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Steffen Trumtrar <kernel@pengutronix.de>, Nam Tran <trannamatk@gmail.com>
Cc: Peter LaDow <pladow@gmail.com>, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796344498; l=7198;
 i=pladow@gmail.com; s=20261120; h=from:subject:message-id;
 bh=jvdtjVDEm7ynCZwbLlevLSfMrKQWyd3D/RQv7bwqn6Y=;
 b=hvBpwkiUyHiHE/26FrzW5gAsctoJfqNrFiBd5N8ERgDDrIYCVDDbneT3UvBn/6PbiDm/laebZ
 0Z8N+EYxDazAe81Fbelfh7O0afNqMnxQyDdSvMTQFQ9k/pGqewvKggy
X-Developer-Key: i=pladow@gmail.com; a=ed25519;
 pk=GEdL9uXOAV0PnykeFpXX87oqKs0/Ac0qAUc4Oow7WN4=
X-Endpoint-Received: by B4 Relay for pladow@gmail.com/20261120 with
 auth_id=1585
X-Original-From: Peter LaDow <pladow@gmail.com>
Reply-To: pladow@gmail.com
Content-Transfer-Encoding: 7bit

From: Peter LaDow <pladow@gmail.com>

The Texas Instruments LP5860 RGB LED matrix driver supports both SPI and
I2C communication buses depending on the IFS pin state, but the
existing driver only implements the SPI bus interface.

Add an I2C bus front-end driver (leds-lp5860-i2c) that reserves the
four consecutive 7-bit I2C addresses used by the LP5860 to map its
10-bit register space across dummy I2C clients, initializes a custom
regmap, and delegates device setup to lp5860_device_init(). Update
Kconfig and Makefile so I2C and SPI support can be built independently
or together.

Tested on ZynqMP (ZU3) with an LP5860 connected over an AXI IIC at
base address 0x40 (A1=0, A0=0) at 400 kHz.

Signed-off-by: Peter LaDow <pladow@gmail.com>
---
 drivers/leds/rgb/Kconfig            |  12 ++++
 drivers/leds/rgb/Makefile           |   1 +
 drivers/leds/rgb/leds-lp5860-core.c |   4 +-
 drivers/leds/rgb/leds-lp5860-i2c.c  | 121 ++++++++++++++++++++++++++++++++++++
 4 files changed, 136 insertions(+), 2 deletions(-)

diff --git a/drivers/leds/rgb/Kconfig b/drivers/leds/rgb/Kconfig
index c27d7ed516ac..ea86c27e3cd9 100644
--- a/drivers/leds/rgb/Kconfig
+++ b/drivers/leds/rgb/Kconfig
@@ -79,6 +79,18 @@ config LEDS_LP5860_SPI
 	  To compile this driver as a module, choose M here: the
 	  module will be called leds-lp5860-spi.
 
+config LEDS_LP5860_I2C
+	tristate "LED Support for TI LP5860 I2C LED driver chip"
+	depends on I2C
+	depends on OF
+	select LEDS_LP5860_CORE
+	help
+	  If you say yes here you get support for the Texas Instruments
+	  LP5860 LED driver for I2C bus connections.
+
+	  To compile this driver as a module, choose M here: the
+	  module will be called leds-lp5860-i2c.
+
 config LEDS_NCP5623
 	tristate "LED support for NCP5623"
 	depends on I2C
diff --git a/drivers/leds/rgb/Makefile b/drivers/leds/rgb/Makefile
index a59c13396a22..0e35bf16d615 100644
--- a/drivers/leds/rgb/Makefile
+++ b/drivers/leds/rgb/Makefile
@@ -6,6 +6,7 @@ obj-$(CONFIG_LEDS_KTD202X)		+= leds-ktd202x.o
 obj-$(CONFIG_LEDS_LP5812)		+= leds-lp5812.o
 obj-$(CONFIG_LEDS_LP5860_CORE)		+= leds-lp5860-core.o
 obj-$(CONFIG_LEDS_LP5860_SPI)		+= leds-lp5860-spi.o
+obj-$(CONFIG_LEDS_LP5860_I2C)		+= leds-lp5860-i2c.o
 obj-$(CONFIG_LEDS_NCP5623)		+= leds-ncp5623.o
 obj-$(CONFIG_LEDS_PWM_MULTICOLOR)	+= leds-pwm-multicolor.o
 obj-$(CONFIG_LEDS_QCOM_LPG)		+= leds-qcom-lpg.o
diff --git a/drivers/leds/rgb/leds-lp5860-core.c b/drivers/leds/rgb/leds-lp5860-core.c
index 84eb4635dafb..132ada3ea4b9 100644
--- a/drivers/leds/rgb/leds-lp5860-core.c
+++ b/drivers/leds/rgb/leds-lp5860-core.c
@@ -25,7 +25,7 @@ static int lp5860_set_dot_onoff(struct lp5860_led *led, unsigned int dot, bool e
 	unsigned int offset = dot / LP5860_MAX_DOT_ONOFF_GROUP_NUM;
 	unsigned int mask = BIT(dot % LP5860_MAX_DOT_ONOFF_GROUP_NUM);
 
-	if (dot > LP5860_MAX_LED)
+	if (dot >= LP5860_MAX_LED)
 		return -EINVAL;
 
 	return regmap_update_bits(led->chip->regmap,
@@ -115,7 +115,7 @@ static int lp5860_iterate_subleds(struct lp5860_led *led, struct led_init_data *
 		}
 
 		ret = fwnode_property_read_u32(led_node, "reg", &channel);
-		if (ret < 0 || channel > LP5860_MAX_LED) {
+		if (ret < 0 || channel >= LP5860_MAX_LED) {
 			dev_err_probe(led->chip->dev, ret,
 				      "%pfwP: 'reg' property is missing. Skipping.\n", led_node);
 			fwnode_handle_put(led_node);
diff --git a/drivers/leds/rgb/leds-lp5860-i2c.c b/drivers/leds/rgb/leds-lp5860-i2c.c
new file mode 100644
index 000000000000..adb61201cfb0
--- /dev/null
+++ b/drivers/leds/rgb/leds-lp5860-i2c.c
@@ -0,0 +1,121 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <linux/i2c.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/regmap.h>
+
+#include "leds-lp5860.h"
+
+#define LP5860_I2C_NUM_PAGES	4
+#define LP5860_I2C_PAGE_SHIFT	8
+#define LP5860_I2C_PAGE_MASK	0x03
+#define LP5860_I2C_REG_MASK	0xff
+
+static int lp5860_i2c_reg_read(void *context, unsigned int reg, unsigned int *val)
+{
+	struct i2c_client **clients = context;
+	unsigned int page = reg >> LP5860_I2C_PAGE_SHIFT;
+	int ret;
+
+	if (page >= LP5860_I2C_NUM_PAGES)
+		return -EINVAL;
+
+	ret = i2c_smbus_read_byte_data(clients[page], reg & LP5860_I2C_REG_MASK);
+	if (ret < 0)
+		return ret;
+
+	*val = ret;
+	return 0;
+}
+
+static int lp5860_i2c_reg_write(void *context, unsigned int reg, unsigned int val)
+{
+	struct i2c_client **clients = context;
+	unsigned int page = reg >> LP5860_I2C_PAGE_SHIFT;
+
+	if (page >= LP5860_I2C_NUM_PAGES)
+		return -EINVAL;
+
+	return i2c_smbus_write_byte_data(clients[page], reg & LP5860_I2C_REG_MASK, val);
+}
+
+static const struct regmap_config lp5860_i2c_regmap_config = {
+	.name = "lp5860",
+	.reg_bits = 10,
+	.val_bits = 8,
+	.max_register = LP5860_MAX_REG,
+	.reg_read = lp5860_i2c_reg_read,
+	.reg_write = lp5860_i2c_reg_write,
+};
+
+static int lp5860_i2c_probe(struct i2c_client *client)
+{
+	struct device *dev = &client->dev;
+	struct i2c_client **clients;
+	struct regmap *regmap;
+
+	if ((client->flags & I2C_CLIENT_TEN) || (client->addr & LP5860_I2C_PAGE_MASK))
+		return dev_err_probe(dev, -EINVAL,
+				     "Invalid I2C address: must be a 7-bit page-zero base address.\n");
+
+	if (!i2c_check_functionality(client->adapter, I2C_FUNC_SMBUS_BYTE_DATA))
+		return dev_err_probe(dev, -EOPNOTSUPP,
+				     "SMBus byte-data transactions are not supported.\n");
+
+	clients = devm_kcalloc(dev, LP5860_I2C_NUM_PAGES, sizeof(*clients), GFP_KERNEL);
+	if (!clients)
+		return -ENOMEM;
+
+	/*
+	 * The LP5860 encodes the upper two bits of its 10-bit register address
+	 * in the two least-significant bits of the 7-bit I2C slave address.
+	 * Reserve the three consecutive dummy addresses for register pages 1..3.
+	 */
+	clients[0] = client;
+	for (unsigned int page = 1; page < LP5860_I2C_NUM_PAGES; page++) {
+		clients[page] = devm_i2c_new_dummy_device(dev, client->adapter,
+							  client->addr | page);
+		if (IS_ERR(clients[page]))
+			return dev_err_probe(dev, PTR_ERR(clients[page]),
+					     "Failed to reserve I2C register page %u.\n", page);
+	}
+
+	regmap = devm_regmap_init(dev, NULL, clients, &lp5860_i2c_regmap_config);
+	if (IS_ERR(regmap))
+		return dev_err_probe(dev, PTR_ERR(regmap),
+				     "Failed to initialise Regmap.\n");
+
+	return lp5860_device_init(dev, regmap);
+}
+
+static void lp5860_i2c_remove(struct i2c_client *client)
+{
+	lp5860_device_remove(&client->dev);
+}
+
+static const struct of_device_id lp5860_i2c_of_match[] = {
+	{ .compatible = "ti,lp5860" },
+	{}
+};
+MODULE_DEVICE_TABLE(of, lp5860_i2c_of_match);
+
+static const struct i2c_device_id lp5860_i2c_ids[] = {
+	{ .name = "lp5860" },
+	{}
+};
+MODULE_DEVICE_TABLE(i2c, lp5860_i2c_ids);
+
+static struct i2c_driver lp5860_i2c_driver = {
+	.driver = {
+		.name = "lp5860-i2c",
+		.of_match_table = lp5860_i2c_of_match,
+	},
+	.probe = lp5860_i2c_probe,
+	.remove = lp5860_i2c_remove,
+	.id_table = lp5860_i2c_ids,
+};
+module_i2c_driver(lp5860_i2c_driver);
+
+MODULE_DESCRIPTION("TI LP5860 RGB LED I2C driver");
+MODULE_LICENSE("GPL");

-- 
2.43.0


