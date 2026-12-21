Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797859655;
	b=Bkpe08dLPo0LJXW6XsD5vkDX8s99n8nmsYbXXPmcN8m/mJvJvOL6ctWXPwZ1NNOVzDT7
	 ziilLcTHp7H0MKFof1QOxRvRNcYFuea2OPfJ9p80d3me+7aEbraPHSfqiqoqxLjP+nSOj
	 HNYLhgUpn9ek05ht/PFcl1ZRPGjgoJ7eaNHUu3rlm7QdDEf58Z6AU9OmLJ/GfgvtS78JX
	 IFWmYcf9bRnwSXL3vuho7dQS/XBG8yL066RHZLW8ZO3VxDLA9tmEvufmYu+25LmZ16uyD
	 ujdC78fDSMyyEjAzmH+XDeFiw9JKWar0T8Kk9wqysaPmGH96edc17SJdd3wmtxFl35g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859655;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4qddpxlhHpE4/aRMsMZyidRqC++YwpZ6t4geqkD75ek=;
	b=gLMOZVjFvX5EmPtwqg2G4AHZj1CImpbe4wbTC2rVrSvqzAXLPKE1qmuxgekRgDm8bLvp
	 qW3Trs3vT0QCnMdpRRlcDqkr1lnV/KNdKq0g6+qM9KQ3pu7RWAiIm4CeKWHDDDnXi3QES
	 nuJ3PxL++cjTSLFbxFWZUtT3Os8yeo0YUn5h3oF3v8UUFglU9KnzK5yAfFeuiq3qd7xMw
	 hYVqfX/qDVdOSMs42QaS+skdkSHaRGpZsUB4EkDSz0zWr4s6y7c3xJS3yTmKYFLC33SsL
	 T3cf0m/lYumTlf6nzOj/mT5cEB9r4PuRqKMr2G1/o13ccXOQNUjzBpjLWBq4obeKODg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZaK41Ky;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C77606A6B3;
	Mon, 21 Dec 2026 13:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZaK41Ky
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797859655;
	b=wRs5I3GEpg46qjs03Uewtfc4gCpMMqaEShlOmhbmq7jisaVQTyuDhErdPGVHfgiB6CF4
	 DNPOc2cHqpgzZwzGc0ByjjJjOr45FXnTdyn7PDWjO2L0shLzT5NX+BJgrMVpLn/CWcnd5
	 0dCXN/YfaXIIVk6kXX8aTZ3fAZYr9kQKZH32qkjMBWDEU47G7f2IsnTUvaLSEe/7RD4tm
	 ypCi9xEBoa+8Bo8Nn0n1x1zP2chI2mYXKvBnjX/usu30gtPo0Nf0EGfUOZItcmeymrE6E
	 SVoe8mw5UdvGGvqVB+8p4tJXZuC/A0W0PXuFTHNH7ckJIMyHUj4rNNV5N2pAygN7Dfg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797859655;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4qddpxlhHpE4/aRMsMZyidRqC++YwpZ6t4geqkD75ek=;
	b=L68VcxmYdZWQSWnmE03rzQ5HInROMPlzHQRlRNlCG32nTYuBSMmzNKS26nSk6aYnEFvp
	 fZX2aXn9X7kmjX4VxCYIw9It+yX8/Q+gdrgz5HBQ9piD1VPCeLiAoluva0wuDm1kbNJHv
	 By77OMO20kljraWZm+0Ml3f8rxMD1v/HgkU4BYMg1wbJY+vsOLMPOYv1AJjZOL3M2GPEs
	 uWd+fHrYltGkQZ7KtIall35PllNDnz9x0WYwiU8XKIDta16j+MYxDpNDFSGR7Y1KXA5AE
	 E8U646ButhC2FMAO/iraK4q3YQmU2eVnBRcNIv5VQAzQzQ6zkUDvNEfCoosdiNgOXMg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ACDFC1F008B5;
	Mon, 21 Dec 2026 13:27:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859655;
	bh=4qddpxlhHpE4/aRMsMZyidRqC++YwpZ6t4geqkD75ek=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eZaK41KymGyvsadVEoGwPdMJaWkrUMXGRkgEO8acB3oxcvQxAWY4TvKQxMH66PGqJ
	 JLPE9BXKhCqwt5XGMV3aeOxJrKgMhNm9QqAZjbcpnyID3PJ+vJ6dpWN17a+QsEEZnA
	 px0DBlq8kLnri2sKnyXQJKoCMaCxzSc+xyVRtoYr6eaMl2W8ukqWDKDmkBJdYWz48w
	 NNaTkTbLZX/F1cUwyEEimT0DX6y0Y/u10/ZxRI0ZcTUxN+lPJfaCalCym1OyI1jmbA
	 0SQi7xllXJZ64gJmOd/w+n2CqJ6JOCkqafzXsb8moDBcw40GBexA6jiMt8ywvQ599h
	 wBJQxLuj+EQwA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3C45D56292;
	Mon, 21 Dec 2026 13:27:34 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 13:27:34 +0000
Subject: [PATCH v4 3/4] mfd: sec: Add support for Samsung S2MPB02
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
Message-Id: <20261221-regulator-s2mpb02-v4-3-23b95da1b2c9@gmail.com>
References: <20261221-regulator-s2mpb02-v4-0-23b95da1b2c9@gmail.com>
In-Reply-To: <20261221-regulator-s2mpb02-v4-0-23b95da1b2c9@gmail.com>
To: lee@kernel.org, broonie@kernel.org, krzk+dt@kernel.org, robh@kernel.org, 
 andre.draszik@linaro.org, conor+dt@kernel.org, lgirdwood@gmail.com
Cc: linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
 dsankouski@gmail.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859651; l=4486;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=CA0XPEydeK2pk2lVzEJ+RsEe7pLO07IEhsA9fxc64Ok=;
 b=76MGo02GcjsR03uLNmU6Fo6T1yI27KxzKs8aQCMo3ZX2X8J9NnOhkA9n750jVprpcohWXvfC/
 dxcAe9TnAb3BWKL3rKlMlUxLgwx6R++Tcq1GxJweaPe+7Iu3IPRGScY
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

The S2MPB02 companion PMIC shares its I2C address between the
regulators and a flash controller. Match the PMIC in the Samsung
I2C transport and provide a common regmap to the regulator cell.
Share the uncached 8-bit configuration with S2DOS05.

The interrupt used by Samsung's driver signals completion of an
LED pulse. The regulator cell neither consumes that interrupt nor
needs to clear INT1. Defer requesting the line until there is a
consumer for the LED events.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/mfd/Kconfig              |  2 +-
 drivers/mfd/sec-common.c         |  8 ++++++++
 drivers/mfd/sec-i2c.c            | 10 ++++++++--
 drivers/mfd/sec-irq.c            |  1 +
 include/linux/mfd/samsung/core.h |  1 +
 5 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index 87ed55c..246c744 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -1456,7 +1456,7 @@ config MFD_SEC_ACPM
 	  called sec-acpm.
 
 config MFD_SEC_I2C
-	tristate "Samsung Electronics S2MPA/S2MPS1X/S2MPU/S5M series PMICs"
+	tristate "Samsung Electronics S2MPA/S2MPB/S2MPS1X/S2MPU/S5M series PMICs"
 	depends on I2C=y
 	depends on OF
 	select MFD_SEC_CORE
diff --git a/drivers/mfd/sec-common.c b/drivers/mfd/sec-common.c
index 81d8ea8..96f6f49 100644
--- a/drivers/mfd/sec-common.c
+++ b/drivers/mfd/sec-common.c
@@ -93,6 +93,10 @@ static const struct mfd_cell s2mpa01_devs[] = {
 	MFD_CELL_RES("s2mps14-rtc", s2mps14_rtc_resources),
 };
 
+static const struct mfd_cell s2mpb02_devs[] = {
+	MFD_CELL_NAME("s2mpb02-regulator"),
+};
+
 static const struct mfd_cell s2mpu02_devs[] = {
 	MFD_CELL_NAME("s2mpu02-regulator"),
 };
@@ -241,6 +245,10 @@ int sec_pmic_probe(struct device *dev, int device_type, unsigned int irq,
 		sec_devs = s2mpa01_devs;
 		num_sec_devs = ARRAY_SIZE(s2mpa01_devs);
 		break;
+	case S2MPB02:
+		sec_devs = s2mpb02_devs;
+		num_sec_devs = ARRAY_SIZE(s2mpb02_devs);
+		break;
 	case S2MPG10:
 		sec_devs = s2mpg10_devs;
 		num_sec_devs = ARRAY_SIZE(s2mpg10_devs);
diff --git a/drivers/mfd/sec-i2c.c b/drivers/mfd/sec-i2c.c
index 4eec8f7..26e4ffd 100644
--- a/drivers/mfd/sec-i2c.c
+++ b/drivers/mfd/sec-i2c.c
@@ -79,7 +79,7 @@ static bool s2mu005_volatile(struct device *dev, unsigned int reg)
 	}
 }
 
-static const struct regmap_config s2dos05_regmap_config = {
+static const struct regmap_config sec_8bit_regmap_config = {
 	.reg_bits = 8,
 	.val_bits = 8,
 };
@@ -186,7 +186,7 @@ static void sec_pmic_i2c_shutdown(struct i2c_client *i2c)
 }
 
 static const struct sec_pmic_i2c_platform_data s2dos05_data = {
-	.regmap_cfg = &s2dos05_regmap_config,
+	.regmap_cfg = &sec_8bit_regmap_config,
 	.device_type = S2DOS05
 };
 
@@ -195,6 +195,11 @@ static const struct sec_pmic_i2c_platform_data s2mpa01_data = {
 	.device_type = S2MPA01,
 };
 
+static const struct sec_pmic_i2c_platform_data s2mpb02_data = {
+	.regmap_cfg = &sec_8bit_regmap_config,
+	.device_type = S2MPB02,
+};
+
 static const struct sec_pmic_i2c_platform_data s2mps11_data = {
 	.regmap_cfg = &s2mps11_regmap_config,
 	.device_type = S2MPS11X,
@@ -238,6 +243,7 @@ static const struct sec_pmic_i2c_platform_data s5m8767_data = {
 static const struct of_device_id sec_pmic_i2c_of_match[] = {
 	{ .compatible = "samsung,s2dos05", .data = &s2dos05_data, },
 	{ .compatible = "samsung,s2mpa01-pmic", .data = &s2mpa01_data, },
+	{ .compatible = "samsung,s2mpb02", .data = &s2mpb02_data, },
 	{ .compatible = "samsung,s2mps11-pmic", .data = &s2mps11_data, },
 	{ .compatible = "samsung,s2mps13-pmic", .data = &s2mps13_data, },
 	{ .compatible = "samsung,s2mps14-pmic", .data = &s2mps14_data, },
diff --git a/drivers/mfd/sec-irq.c b/drivers/mfd/sec-irq.c
index 4286280..6f5d2ac 100644
--- a/drivers/mfd/sec-irq.c
+++ b/drivers/mfd/sec-irq.c
@@ -487,6 +487,7 @@ struct regmap_irq_chip_data *sec_irq_init(struct sec_pmic_dev *sec_pmic)
 		sec_irq_chip = &s5m8767_irq_chip;
 		break;
 	case S2DOS05:
+	case S2MPB02:
 		return NULL;
 	case S2MPA01:
 		sec_irq_chip = &s2mps14_irq_chip;
diff --git a/include/linux/mfd/samsung/core.h b/include/linux/mfd/samsung/core.h
index e489ca0..8b571c6 100644
--- a/include/linux/mfd/samsung/core.h
+++ b/include/linux/mfd/samsung/core.h
@@ -39,6 +39,7 @@ enum sec_device_type {
 	S5M8767X,
 	S2DOS05,
 	S2MPA01,
+	S2MPB02,
 	S2MPG10,
 	S2MPG11,
 	S2MPS11X,

-- 
2.56.1


