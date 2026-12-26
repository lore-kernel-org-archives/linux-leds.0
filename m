Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285762;
	b=DK6S6n5XbO8Xg0mRoPSVirji8/TURUItQdNZtVNQs8KS+Abelj64oj7GmaX6Iz7fyKCJ
	 3iWSz4MmFmHMHnMpCzW1NVTc5wzVCkYMJfPK5iAPof87xpailX1mz9Jowfa27hx8cZfAd
	 4eqOfF7xPeZ5o0gSxuiwyVcF62DdsIyN6BSqLZIyu1kmKVOguRWVdzw47t+ovz7NDhtOa
	 NoR02B9uyD+wQD6qI5xYU55gGnErnCHMpn+FD9Fx0OKDH5RR1/GH4JERh85X8GerAjACY
	 9ZlYFDwx/glYY4uS3RuckNyLW4vVJ5qrAOt6W5mhd02OXlKtwbJDEgX9uWh36pPc5lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285762;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1kBin0vDJNS0qr7g7Qvs6DyKy47NkLQ2D1N/AvJ3kw0=;
	b=fmIGCI+7+Cy68hKCYkuDcUfPQ6QiZbuaODniptlW05pDx8FEzNDjK5gonuJdHJ2ZwZaP
	 Fx55x+bamh5BWxaekOxyTxGc0SsNHWQSmhZg5Ibjk5sI7R1czEuW4JSYlGAoPO8IfXogw
	 21vxDlSm0iNAxwrFUszgWHz1PUIILSVjVS29RaS5khywsB9XCzktnnXRS1yqts2AOSd45
	 jIiEAIWeM/v5DDv6dbj1rcQWr0xNr+a4oHs5FrBA+OMGmtH8R1EIEs76rAjTlz0ZOEp4f
	 0VA/uK2kfvkkITzS6G03MJvrZcCnKNpR7HZ9kw4hbeGLy2DkoXGTMHUrR2AAIEFv/3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrnjsDzZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA9AA606A339;
	Sat, 26 Dec 2026 11:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrnjsDzZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285761;
	b=qkdjQE7l+foRDO7gmLd1lIBvM6LfsYM5ELMCho2cVHTZY4B9Kfm3WI1mhgZKJxZO0yyQ
	 0aajW5igrS4bv8BmzrjwA/iqL/fJMnKOHL0I13t4HpnQCVzqdGrospHyb8gEvGOJF/uJj
	 8x6wRSNnSUYh1HU8j8ce/02ysggvr48jM5UbQ6GUiCmVpVCl13rgG0PHveQbG3gMVre4h
	 xHFD+OWY5O0C08oYHDHedUsS0/hXzThA+eH34QgK9Avk3qYZvfCpLPkCXYRTxVsli3Cae
	 +6h8y3gmY2cd/ixeRZHUNg6wAAvZOlKccL2w2oaKgvHHawIFcgKDzJPs5BGCaQ7HThA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285761;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1kBin0vDJNS0qr7g7Qvs6DyKy47NkLQ2D1N/AvJ3kw0=;
	b=OnlBgnuB0W150dnGKgsQwZcM+L2WvYWBQmnRtsdu7n6URb/kGQ1P8z2f+G6vCpJAy+3t
	 AdUyAg/UISTMvkifmP47VJOrkfLWFTP8xNz6HrY0/1WzdCYnpxt9b9Y5UAmK0o1dEN2c+
	 CyTOvrxyosQpApgvTjEu9sAcdGbxyzqSbiasezRdRSPNZYBa58yMuUZeDzfAfDhK7+2pu
	 WqD7Quwa5hwoSgdPdGBMpGrImAxvUBOtImpmDNG1s2FFtjtgR3YnqX5a6OEthHr5uc55U
	 UVNAfaNkvxJpjvBZ3/79ac9fgbHuSgenezK9nJHmI2PjP5jmkeHy6VU6tmQgyQSs8gg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C6A121F000DB;
	Sat, 26 Dec 2026 11:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285761;
	bh=1kBin0vDJNS0qr7g7Qvs6DyKy47NkLQ2D1N/AvJ3kw0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mrnjsDzZaaGYb97Dvt8PikbRQxzNA8n9n4fRhr9Gt0pCDSaAoKRA5dvRA+18x89ND
	 J0YmE83q/hT+BHT7bGgdqvHgdWjhAoZz6YbRLPi7j99hb6nmVBmjgg5T1LDm0Utbqy
	 8gGxw+4T5h+pwitAaTSwaonei7KHJC9xx/FkrmecmQoiPLgzRlN7bwsTJtH6GWF8+e
	 TPnxAyDpfTznuox8U1j8YSbNxugzSn3jKfASZNDWamv0JDw0rEovMA1BH530wdeh68
	 b9JE7njgaxzY1fZ1L6WiO/KOA5mNAJh2h6bsSqbXtThYc8qXFZeAepqe2y4vgzmbbp
	 yzACYl5oHfufA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5303557C69;
	Sat, 26 Dec 2026 11:49:20 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:49:21 +0000
Subject: [PATCH v5 4/4] regulator: Add support for Samsung S2MPB02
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
Message-Id: <20261226-regulator-s2mpb02-v5-4-85b0775f4213@gmail.com>
References: <20261226-regulator-s2mpb02-v5-0-85b0775f4213@gmail.com>
In-Reply-To: <20261226-regulator-s2mpb02-v5-0-85b0775f4213@gmail.com>
To: broonie@kernel.org, krzk+dt@kernel.org, lgirdwood@gmail.com, 
 conor+dt@kernel.org, robh@kernel.org, andre.draszik@linaro.org, 
 lee@kernel.org
Cc: dsankouski@gmail.com, linux-kernel@vger.kernel.org, 
 linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
 linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285757; l=8420;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=LWVfF5aAGcvSCtRDmhLMeSnpvtS+5HgECeI1FSrc2/w=;
 b=3auUugTKztQbWWQFI59TBgGlY+Ui/a+aFblMk72qKSWh6bxlelXAq+P/2JsHMNdf/qS17gn8Z
 u7Ka1MNbdMwBRbvDaGnZPbgyHipD3sMWJDAKejTepBjhzHPlpp4zewe
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Register both buck converters, the BB1 buck-boost converter and all
eighteen LDOs using the Samsung MFD regmap. Look up constraints on the
parent PMIC and tie the regulator lifetime to its platform child.

The two-bit enable field also selects external control. Disabling a
buck clears the whole field. The generic enable helper would then set
both bits, bypassing PWREN on a rail such as the DDR supply on
Zeroflte. Remember the boot mode for the next enable so the SoC can
still control the rail during sleep. Use the always-on mode only if
the rail was initially off and there is no mode to restore.

Allow COMPILE_TEST builds like the sibling Samsung PMIC regulator
drivers, since MFD_SEC_I2C depends on I2C=y.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/regulator/Kconfig             |  11 ++
 drivers/regulator/Makefile            |   1 +
 drivers/regulator/s2mpb02-regulator.c | 190 ++++++++++++++++++++++++++++++++++
 3 files changed, 202 insertions(+)

diff --git a/drivers/regulator/Kconfig b/drivers/regulator/Kconfig
index 83a76b7..21406af 100644
--- a/drivers/regulator/Kconfig
+++ b/drivers/regulator/Kconfig
@@ -1480,6 +1480,17 @@ config REGULATOR_S2MPA01
 	 This driver controls Samsung S2MPA01 voltage output regulator
 	 via I2C bus. S2MPA01 has 10 Bucks and 26 LDO outputs.
 
+config REGULATOR_S2MPB02
+	tristate "Samsung S2MPB02 voltage regulator"
+	depends on MFD_SEC_I2C || COMPILE_TEST
+	help
+	  Support the two buck converters, one buck-boost converter and
+	  eighteen low-dropout regulators of the Samsung S2MPB02 PMIC.
+	  The Samsung I2C PMIC driver creates this regulator device and
+	  provides access to the shared register map.
+
+	  If built as a module, it will be called s2mpb02-regulator.
+
 config REGULATOR_S2MPS11
 	tristate "Samsung S2MPS11/13/14/15/S2MPU02/05 voltage regulator"
 	depends on MFD_SEC_CORE || COMPILE_TEST
diff --git a/drivers/regulator/Makefile b/drivers/regulator/Makefile
index 6aabcc5..25063cf 100644
--- a/drivers/regulator/Makefile
+++ b/drivers/regulator/Makefile
@@ -170,6 +170,7 @@ obj-$(CONFIG_REGULATOR_RTQ6752)	+= rtq6752-regulator.o
 obj-$(CONFIG_REGULATOR_RTQ2208) += rtq2208-regulator.o
 obj-$(CONFIG_REGULATOR_S2DOS05) += s2dos05-regulator.o
 obj-$(CONFIG_REGULATOR_S2MPA01) += s2mpa01.o
+obj-$(CONFIG_REGULATOR_S2MPB02) += s2mpb02-regulator.o
 obj-$(CONFIG_REGULATOR_S2MPS11) += s2mps11.o
 obj-$(CONFIG_REGULATOR_S5M8767) += s5m8767.o
 obj-$(CONFIG_REGULATOR_SC2730) += sc2730-regulator.o
diff --git a/drivers/regulator/s2mpb02-regulator.c b/drivers/regulator/s2mpb02-regulator.c
new file mode 100644
index 0000000..750aae0
--- /dev/null
+++ b/drivers/regulator/s2mpb02-regulator.c
@@ -0,0 +1,190 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Regulator driver for the Samsung S2MPB02 companion PMIC.
+ */
+
+#include <linux/array_size.h>
+#include <linux/dev_printk.h>
+#include <linux/device.h>
+#include <linux/device/devres.h>
+#include <linux/err.h>
+#include <linux/mfd/samsung/s2mpb02.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+#include <linux/regulator/driver.h>
+
+static const struct regulator_ops s2mpb02_ldo_ops = {
+	.list_voltage = regulator_list_voltage_linear,
+	.map_voltage = regulator_map_voltage_linear,
+	.get_voltage_sel = regulator_get_voltage_sel_regmap,
+	.set_voltage_sel = regulator_set_voltage_sel_regmap,
+	.is_enabled = regulator_is_enabled_regmap,
+	.enable = regulator_enable_regmap,
+	.disable = regulator_disable_regmap,
+};
+
+static int s2mpb02_buck_enable(struct regulator_dev *rdev)
+{
+	const unsigned int *mode = rdev_get_drvdata(rdev);
+
+	return regmap_update_bits(rdev->regmap, rdev->desc->enable_reg,
+				  rdev->desc->enable_mask, *mode);
+}
+
+static const struct regulator_ops s2mpb02_buck_ops = {
+	.list_voltage = regulator_list_voltage_linear,
+	.map_voltage = regulator_map_voltage_linear,
+	.get_voltage_sel = regulator_get_voltage_sel_regmap,
+	.set_voltage_sel = regulator_set_voltage_sel_regmap,
+	.is_enabled = regulator_is_enabled_regmap,
+	.enable = s2mpb02_buck_enable,
+	.disable = regulator_disable_regmap,
+};
+
+#define S2MPB02_LDO(n, step) {						\
+	.name = "LDO" #n,						\
+	.of_match = "ldo" #n,						\
+	.regulators_node = "regulators",				\
+	.id = S2MPB02_LDO##n,						\
+	.ops = &s2mpb02_ldo_ops,					\
+	.type = REGULATOR_VOLTAGE,					\
+	.owner = THIS_MODULE,						\
+	.min_uV = 600000,						\
+	.uV_step = (step),						\
+	.n_voltages = 128,						\
+	.vsel_reg = S2MPB02_REG_LDO##n,					\
+	.vsel_mask = S2MPB02_LDO_VSEL_MASK,				\
+	.enable_reg = S2MPB02_REG_LDO##n,				\
+	.enable_mask = S2MPB02_LDO_ENABLE_MASK,				\
+	.ramp_delay = 12000,						\
+	.enable_time = 180,						\
+}
+
+#define S2MPB02_BUCK(n) {						\
+	.name = "BUCK" #n,						\
+	.of_match = "buck" #n,						\
+	.regulators_node = "regulators",				\
+	.id = S2MPB02_BUCK##n,						\
+	.ops = &s2mpb02_buck_ops,					\
+	.type = REGULATOR_VOLTAGE,					\
+	.owner = THIS_MODULE,						\
+	.min_uV = 400000,						\
+	.uV_step = 6250,						\
+	.n_voltages = 256,						\
+	.vsel_reg = S2MPB02_REG_B##n##CTRL2,				\
+	.vsel_mask = S2MPB02_BUCK_VSEL_MASK,				\
+	.enable_reg = S2MPB02_REG_B##n##CTRL1,				\
+	.enable_mask = S2MPB02_BUCK_ENABLE_MASK,			\
+	.ramp_delay = 12000,						\
+	.enable_time = 100,						\
+}
+
+static const struct regulator_desc s2mpb02_regulators[] = {
+	S2MPB02_BUCK(1),
+	S2MPB02_BUCK(2),
+	{
+		.name = "BB1",
+		.of_match = "bb1",
+		.regulators_node = "regulators",
+		.id = S2MPB02_BB1,
+		.ops = &s2mpb02_buck_ops,
+		.type = REGULATOR_VOLTAGE,
+		.owner = THIS_MODULE,
+		.min_uV = 2600000,
+		.uV_step = 12500,
+		.n_voltages = 256,
+		.vsel_reg = S2MPB02_REG_BB1CTRL2,
+		.vsel_mask = S2MPB02_BUCK_VSEL_MASK,
+		.enable_reg = S2MPB02_REG_BB1CTRL1,
+		.enable_mask = S2MPB02_BUCK_ENABLE_MASK,
+		.ramp_delay = 12000,
+		.enable_time = 210,
+	},
+	S2MPB02_LDO(1, 12500),
+	S2MPB02_LDO(2, 12500),
+	S2MPB02_LDO(3, 12500),
+	S2MPB02_LDO(4, 12500),
+	S2MPB02_LDO(5, 12500),
+	S2MPB02_LDO(6, 25000),
+	S2MPB02_LDO(7, 25000),
+	S2MPB02_LDO(8, 25000),
+	S2MPB02_LDO(9, 25000),
+	S2MPB02_LDO(10, 25000),
+	S2MPB02_LDO(11, 25000),
+	S2MPB02_LDO(12, 25000),
+	S2MPB02_LDO(13, 25000),
+	S2MPB02_LDO(14, 25000),
+	S2MPB02_LDO(15, 25000),
+	S2MPB02_LDO(16, 25000),
+	S2MPB02_LDO(17, 25000),
+	S2MPB02_LDO(18, 25000),
+};
+
+static int s2mpb02_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct regulator_config config = { .dev = dev->parent };
+	struct regulator_dev *rdev;
+	unsigned int i;
+	int ret;
+
+	config.regmap = dev_get_regmap(dev->parent, NULL);
+	if (!config.regmap)
+		return dev_err_probe(dev, -ENODEV, "Missing PMIC regmap\n");
+
+	for (i = 0; i < ARRAY_SIZE(s2mpb02_regulators); i++) {
+		const struct regulator_desc *desc = &s2mpb02_regulators[i];
+
+		config.driver_data = NULL;
+		if (desc->ops == &s2mpb02_buck_ops) {
+			unsigned int *mode;
+
+			mode = devm_kmalloc_obj(dev, *mode);
+			if (!mode)
+				return -ENOMEM;
+
+			ret = regmap_read(config.regmap, desc->enable_reg, mode);
+			if (ret)
+				return dev_err_probe(dev, ret, "Failed to read %s mode\n",
+						     desc->name);
+
+			/*
+			 * Disabling clears both mode bits. Setting both bits on
+			 * enable would force a PWREN-controlled rail on even
+			 * when the SoC deasserts PWREN during sleep.
+			 */
+			*mode &= desc->enable_mask;
+			if (!*mode)
+				*mode = desc->enable_mask;
+			config.driver_data = mode;
+		}
+
+		rdev = devm_regulator_register(dev, desc, &config);
+		if (IS_ERR(rdev))
+			return dev_err_probe(dev, PTR_ERR(rdev),
+					     "failed to register %s\n",
+					     desc->name);
+	}
+
+	return 0;
+}
+
+static const struct platform_device_id s2mpb02_id[] = {
+	{ .name = "s2mpb02-regulator" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, s2mpb02_id);
+
+static struct platform_driver s2mpb02_driver = {
+	.driver = {
+		.name = "s2mpb02-regulator",
+	},
+	.probe = s2mpb02_probe,
+	.id_table = s2mpb02_id,
+};
+module_platform_driver(s2mpb02_driver);
+
+MODULE_AUTHOR("Jiang Tianyou <jiangtianyou189@gmail.com>");
+MODULE_DESCRIPTION("Samsung S2MPB02 regulator driver");
+MODULE_LICENSE("GPL");

-- 
2.98.0


