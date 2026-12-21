Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813306;
	b=yj2/62FiUnP1IRPFfsj2TndZNXd/P8XNxd18JMZZVlO1VFWaRBW91YtZH0+28M4om/FT
	 99ObVpB74FbG8Im38EXzU+WtppVdIb2B7SnB+FhofjHW7D8HkIeChmsgFwWhlCfcYEdXA
	 i5/bHw7p3GrPRR/DlJq8lDz6ZW/mylmR5+8Y2lDqycIRghwSCEyBVVTN7KucD3QYop3NH
	 gYFMZInLhYZMCSXkPrh2dBMdH98Q3dlVOeHXdqXpZeXxl+I4BImtpgin7nFxqOdAIHHAY
	 4UqnZBkY27QF/y+5NtBISOuM5dg+ygGRmKCE70HQt1MsKMQ2AIK1dlIr7J59/hOIc5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813306;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WnxKTHd9fuiWEfcxXYJXOD1VexHFR8uUQzl3TY0YbVI=;
	b=LmJZAyeCpqmFbo+RKNwELmBkL0Uj9iUkpg050fpWllqENeuKOih9ga98jdgTYNLI8nur
	 JFK+FoBJTRoGt565k2f5Ca1/9MKLPIFavUa9HcX/0t2PgcfDv5UscbMQUaVgVwarq3xco
	 zF3aSdgpnQS8dJ7PqaiKfjeaLrQbjq/9OCoOiIPB8Fc7Xd3zskJlaRvEsbvZPqvuokEZ4
	 eMdIkP6NrjR63tRkjU225sq83PTw0JRpI6Tu8+7Q9fNfZXwCJ2YhT0xSGFjOPcTKjUgXC
	 bEVwaEoasb9WblCUQ9E2KDSArjtYvqRfRHRe4bxY61nNVXW+GjfzlVtM7O09X5b6jdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KEV1TA6v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55CBA60A3820;
	Mon, 21 Dec 2026 00:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KEV1TA6v
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797813306;
	b=1jcdGZtnFcyjS6EfbsHLF1dpX7j6aXqPu3l0UrtIeXw5CM/uSeXwdTfHXaXGcAiXwxo7
	 Vrg6HaLhLGhE9raPeTvon6NIE1FrpEEUWyKlsTJO3tmVeLoe/XILXEd7W9hdhYHb8Uw8Y
	 FAf/kIoIXpBvg/fZnpoD7SChUv2uwkvJQPifkL5h1PtWmDfYdcOAo74haIAdOgngNvSXD
	 C5JGhlTnBOr3U5jnb04Cjlo6SY7H8reaur3mlTm/EaDcCKnRpv8HH828Y1RGx4OoBwP1N
	 eriOhPmJjBlTf9KlTOSGLUQ2yPBj6AGvZ5bvTySJsgfCD/4P9mSsAa65f7tcNtT2bdQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797813306;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WnxKTHd9fuiWEfcxXYJXOD1VexHFR8uUQzl3TY0YbVI=;
	b=N6Ok06S7WVpaV/Y6SGNGw0oRw3/Am0iOW+Rj4uG7/vVRZVwSDnx4lo5WoGxwq3FmcFNF
	 i3nUxe7151NFZPbodAyUTtZO4aPjH1SsI7GngiCKaUbQe7YfvBDyZImI6NXKe0H8f/XG3
	 +vIRgnEIGj79mebeAGSadovyap2VeRjQkzI/FG8fAJMqbEdRY+NNySZkynWZIh5Eedw9Q
	 8oDHHu6ynsSUMztVH1pdlY/M2JYHi9gxKH8GdxP3109QvbJNu9aRMH8qtIO5jw0z1/5mO
	 veQLxvdYfUfVPcs1J9w832scQReH45dVUKXUnbEVhN0YJpsHCboxGo/nk7ssj9G4xVg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B21621F00AF1;
	Mon, 21 Dec 2026 00:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813306;
	bh=WnxKTHd9fuiWEfcxXYJXOD1VexHFR8uUQzl3TY0YbVI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KEV1TA6vxUi/FPuao6VCIC3kbM1/C0onId8BkGCq3FLeJXdelqq+6hsPHxoRrluv3
	 KE8XMfbIZp6ftn9VdfToZF6VoDcjl/DyKcAVaR1AJYsZFVF5KGTBugTLXidMOedEbP
	 EFTZbL1K7umhdtHV9rAyWwBVVziWqPqgVXhRsQ+Xh9R4kqEWGqYO3HTyNhV2iYFNAx
	 JSgNt0gw7S+gf9WCoMT8KzXymZNcTYiVrJHdYFZz8qUDgbxO4ff2YmLqrrbfJqpCFD
	 MCxSi7k6C91paxnLCYz757Mqrm6/+4d4fwOmxUR6nHX+e4E9BXz9F1xo72LOZZacAE
	 Dl6xOySeZkWqw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3D13055E6D;
	Mon, 21 Dec 2026 00:35:03 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 00:35:05 +0000
Subject: [PATCH v3 4/4] regulator: Add support for Samsung S2MPB02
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
Message-Id: <20261221-regulator-s2mpb02-v3-4-98160fd7eabf@gmail.com>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
In-Reply-To: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
To: krzk+dt@kernel.org, andre.draszik@linaro.org, conor+dt@kernel.org, 
 lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
 linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797813301; l=8735;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=PbJrOtOjiq+jlqMk+uZWcUwSHyPOskCYzMkBv+sTyVc=;
 b=bCG5YHaa4owEXwB/DdgDkxp01mI8OSfXeNy8U9dbvTBrjycfSNToEJptfe4Q0szTb4ohb/uUo
 O0jKEyMhcrcCfYPK7jKbT2wVHS+a6zbUY2g/joSQFStyWui3MedH6F7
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

The buck and buck-boost enable fields also select external control.
Preserve a nonzero boot selection across disable and enable. Use the
always-on mode when enabling an initially disabled output.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/regulator/Kconfig             |  11 ++
 drivers/regulator/Makefile            |   1 +
 drivers/regulator/s2mpb02-regulator.c | 211 ++++++++++++++++++++++++++++++++++
 3 files changed, 223 insertions(+)

diff --git a/drivers/regulator/Kconfig b/drivers/regulator/Kconfig
index 83a76b7..b671ef8 100644
--- a/drivers/regulator/Kconfig
+++ b/drivers/regulator/Kconfig
@@ -1480,6 +1480,17 @@ config REGULATOR_S2MPA01
 	 This driver controls Samsung S2MPA01 voltage output regulator
 	 via I2C bus. S2MPA01 has 10 Bucks and 26 LDO outputs.
 
+config REGULATOR_S2MPB02
+	tristate "Samsung S2MPB02 voltage regulator"
+	depends on MFD_SEC_I2C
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
index 0000000..5a73d9b
--- /dev/null
+++ b/drivers/regulator/s2mpb02-regulator.c
@@ -0,0 +1,211 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Regulator driver for the Samsung S2MPB02 companion PMIC.
+ */
+
+#include <linux/bits.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+#include <linux/regulator/driver.h>
+
+#define S2MPB02_REG_B1CTRL1		0x0b
+#define S2MPB02_REG_B1CTRL2		0x0c
+#define S2MPB02_REG_B2CTRL1		0x0d
+#define S2MPB02_REG_B2CTRL2		0x0e
+#define S2MPB02_REG_BB1CTRL1		0x0f
+#define S2MPB02_REG_BB1CTRL2		0x10
+#define S2MPB02_REG_LDO1		0x1e
+#define S2MPB02_REG_LDO2		0x1f
+#define S2MPB02_REG_LDO3		0x20
+#define S2MPB02_REG_LDO4		0x21
+#define S2MPB02_REG_LDO5		0x22
+#define S2MPB02_REG_LDO6		0x23
+#define S2MPB02_REG_LDO7		0x24
+#define S2MPB02_REG_LDO8		0x25
+#define S2MPB02_REG_LDO9		0x26
+#define S2MPB02_REG_LDO10		0x27
+#define S2MPB02_REG_LDO11		0x28
+#define S2MPB02_REG_LDO12		0x29
+#define S2MPB02_REG_LDO13		0x2a
+#define S2MPB02_REG_LDO14		0x2b
+#define S2MPB02_REG_LDO15		0x2c
+#define S2MPB02_REG_LDO16		0x2d
+#define S2MPB02_REG_LDO17		0x2e
+#define S2MPB02_REG_LDO18		0x2f
+
+#define S2MPB02_BUCK_ENABLE_MASK	GENMASK(7, 6)
+#define S2MPB02_LDO_VSEL_MASK		GENMASK(6, 0)
+#define S2MPB02_LDO_ENABLE_MASK		BIT(7)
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
+				  S2MPB02_BUCK_ENABLE_MASK, *mode);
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
+	.id = (n),							\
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
+	.id = 18 + (n),							\
+	.ops = &s2mpb02_buck_ops,					\
+	.type = REGULATOR_VOLTAGE,					\
+	.owner = THIS_MODULE,						\
+	.min_uV = 400000,						\
+	.uV_step = 6250,						\
+	.n_voltages = 256,						\
+	.vsel_reg = S2MPB02_REG_B##n##CTRL2,				\
+	.vsel_mask = 0xff,						\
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
+		.id = 21,
+		.ops = &s2mpb02_buck_ops,
+		.type = REGULATOR_VOLTAGE,
+		.owner = THIS_MODULE,
+		.min_uV = 2600000,
+		.uV_step = 12500,
+		.n_voltages = 256,
+		.vsel_reg = S2MPB02_REG_BB1CTRL2,
+		.vsel_mask = 0xff,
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
+			/* Keep any boot-time PWREN selection across disable. */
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
2.56.1


