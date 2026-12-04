Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796395243;
	b=FUrHrLxRXsq33yroQHvuI30uEqUYeo8fpir/Haqs0MEdgGNLlUUxxacxaIqXtYipBRLA
	 k2re5J+qeriGlptmWvEivv4HSZG7P+tUTQ8adR7B9Z4upiv+EoUiF1OzsxX/Uh9pq82kD
	 QrhOQQvTS9WlsLAfvf5muQ372YBqlye02RSFEIUsTnL9S7Th/2mgtssfoK5k1O7ynzPW4
	 Y6dlwb7ZiJOH2bS8gP3czDF8OyseYvnB6qWtwQRU/WhnVIfx8jSU27Z3TmJMvPT479ri7
	 dyEZmdbWbhzKnr9Ag10kvTSA0l74yNNIcuQgtKyVz6rrfW2oRPq6TZtscVVO3qgrv1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395243;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YUGR1CuiqO9QDfv0V8O4mRqtgUzlGxieYYq8nJQlufY=;
	b=kdogxcXUL8YXfVme26eWBo7vb0a5yJxBp19JobBmRWo3WkmodtIp9JH4CGxYyCZ6gsmu
	 yCOWX5WNbaKSK4/IVlAgJ9QTB4AnW5i+wtl0WSqwh3IzkmwC89w0wvlfbPZRh7Y0q6tJL
	 JUGLasSQqeL7HL6SKnPm+owpiJPBGMuPLPJTWXtM/RL8Us08zge5v+JRxCZOJpLQGSno/
	 aI9yMRQp1xvUQxWQOwL22oOGA5XfxzowgC0/2NFx6PgSPvkCTimbXSQNbn4qXKh7FqAKE
	 espKUAZdV9dVaDR3a8b68yAb4Ra+VnXGZts+g6Xpzn6r5BUEGfnh+7HqOK5dm4QWTWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InU2ijpX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3225606A68C;
	Fri,  4 Dec 2026 14:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InU2ijpX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796395243;
	b=t4cQnr48GUyZd0ghGwc+Wvv4Eu85v3WIHBSIvznc2agwCOHafnT5Kh8i9GmU4KjEhGFf
	 EOGbGaPNlj4tI3LF7TqCUx20x/U/sTDC/cDoh9LloVUauYeRQhMSPuW8izwwhr/cUracQ
	 GFNU94cYwn/YhJj+tyrqHc/w8Yf9AFEdLfco8DQhK3atYi8U0cVH3+J0Li2Iz37Rp96O+
	 DzK4ssduvyWShc3D445Z1c17pLeMQwPrBGMfDiDZQg+qheCmQPhkiotp4J314Vvmlrqne
	 0PV7DBUpbCC8QLKGtwB9FJJXVSNPgnbAaQVu/RfNcB/uWIgozEWOKtSItPlobImTn2A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796395243;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YUGR1CuiqO9QDfv0V8O4mRqtgUzlGxieYYq8nJQlufY=;
	b=q8cFnzZ/8W22QbuJOwM9bGvYTatij9Y6i8zW5nNUVXatg3QcdQv+fDL60SC0zYb5f4dn
	 f89gwuwLRyHvHCJfo6DLo0w1aWQDX+ViVaSM55j49jHtIb6HeOvIgPdmp2wWWAtCTTtII
	 FSuwqqtOGTO37gACgieupHX7mhufwkH8jmR+9lMRC4IM1byPhr8dXUyrkDdYyu8cImAwy
	 usc74TLwsmx9b1xIxHaU9ozN0GW/3ByUj7s+5mbeAHPxwW53vuQdjrR8EwRRDg1IvRTmM
	 C8inaw+QxZrrwX8EcWyIX9ukgJ6cWe0fPvDwwZZ4VQLlrK4TOeEu6fadJf5UOdT8vBw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DF6FC1F00939;
	Fri,  4 Dec 2026 14:40:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796395243;
	bh=YUGR1CuiqO9QDfv0V8O4mRqtgUzlGxieYYq8nJQlufY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=InU2ijpXXQ0fi44Ka0FmZrNDeV3FdJcJENRPU4sUtAk0x8xa1nafOoZqf6UmoyP74
	 hpu3zkmXEf+zAyiBdvOEbcRFn/+pNEQCxRWQThDx6OHsN+fEPBqhxyG1Lpcc1XmJjY
	 MXxjMuK93TzkQ382LUZk9lGQ+c3YiNeIim7flY4MHUoquhNFdhQZaivFXwy2ErIjxo
	 VOQ91I5eaumIVIHvBGnGfBFcg2ZT1DKC2M4A6WFedwUj7xmp4/W9i8x/BcwciBYhJh
	 06SoEENFoiYqmO9zJHK1JztHm8FHTA77Mpt+gtPRkXE2bUvdqWtVK5QYnnXnbJ8B3L
	 O/INT2xdLOi3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6AF9E4DB6C;
	Fri,  4 Dec 2026 14:40:41 +0000 (UTC)
From: Peter LaDow via B4 Relay <devnull+pladow.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 06:40:39 -0800
Subject: [PATCH v5 4/4] leds: rgb: lp5860: Add I2C interface support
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
Message-Id: <20261204-add-i2c-support-for-lp5860-v5-4-4cba58fe3c5b@gmail.com>
References: <20261204-add-i2c-support-for-lp5860-v5-0-4cba58fe3c5b@gmail.com>
In-Reply-To: <20261204-add-i2c-support-for-lp5860-v5-0-4cba58fe3c5b@gmail.com>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Steffen Trumtrar <kernel@pengutronix.de>, Nam Tran <trannamatk@gmail.com>, 
 Steffen Trumtrar <s.trumtrar@pengutronix.de>
Cc: Peter LaDow <pladow@gmail.com>, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796395240; l=6141;
 i=pladow@gmail.com; s=20261120; h=from:subject:message-id;
 bh=ap8mjjxcFO7zPO7/PYG9eMQaRNT44fMxfN9SC6bORGA=;
 b=1ychNsQ/1VeTEHvUH5GP+yMP00xq3h3QV7kGbJTsi+twNL47e/K9Dx+10vhhiaEd5wX+dZRZA
 LfFIuRVyDk8DcV7vMlhHLJgemmaQRyQ8P5nRoxPY2Vkf9TaJJg47n74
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
 drivers/leds/rgb/Kconfig           |  12 ++++
 drivers/leds/rgb/Makefile          |   1 +
 drivers/leds/rgb/leds-lp5860-i2c.c | 121 +++++++++++++++++++++++++++++++++++++
 3 files changed, 134 insertions(+)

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


