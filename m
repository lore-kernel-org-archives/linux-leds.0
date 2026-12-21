Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813305;
	b=mqRgal9xGAFYhRaC2/0SfEZ0vMvcCUHb52Osxdw35K4OfWblIJbr5wOLH3UpoZ0xwED9
	 AQ0ftP2Ut5YD3ai6tJWmi/bwoe0ZF+TOA/BBunsA71/7Bg1pebTF/tV5gNLxMFhHfitbH
	 1YenMTmzAJ5OEcOxtQa/jep4k/eSfiTa5auxED+RusBj/UEGIy7txdbAqzppEAwtThUlC
	 4o7kfCv0IOd0p/+aqtp3+kM19sxwlKwfvjW2N+KOqX70dzHlbeitbFumhI7vHZdHmIN7t
	 r2IweMSwwnmDP8To8wxY2NSF/lNf1zt8ogAydMfEWsyQW3aRN+TpjXL/cXcBpxLJctg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813305;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lk+6odClu8+mDrcgzino6t6oG50a6QvCW+HlCpr0uqo=;
	b=3PDtIdyCHTCUXIpz3EQZLnf7XJKtnUO7VIMIQdiptQWRtY6lqVpfU03fbf75/EgEKtTS
	 28nRYrQwung00gFfdsmZGuBwG9sVUj4g4ZAk0CkEjFCsT+2Qu3SYUpbzXEBvrYxUWAuS9
	 zIk3As+ou2ilitOusdC/71Hdm5dANrNEvKxpICU/usKPbwM5i82K0WnsSpzbS/rmB6Fty
	 XlOt5pEX3j8G6X2NVF043lTUiv+fvYOrK0qCYwHp2GhgJw/5syXItOHWTKTBHWTOsWrTh
	 OegVU+mMik9DCVKKBUwlOudYYBiH/eJ0lLzCbgkwkhAl/6QH4j7JRewThd4Ufej90VA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQCOLGIc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77BC160A3812;
	Mon, 21 Dec 2026 00:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQCOLGIc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797813305;
	b=xerBb4EMWz/VS9rX2GOteYWHiSl7bTM8Nvbj8FLqOGKdyYdnnnP5hG3E86Op0EC3bnDw
	 EnwxMLbu2BkMMQn4Hes6j8h3R31sC2P1NVaTlnK5/kAxd1xRXkp7rE22UtTUnp6it48ly
	 oNQbPxM1qcV7oz0ALqEMmY/3GcYhpmp78k9cFYMc/BG44esBZOeBQEj4G2qk6KcJbjPTN
	 fhaL73BpWlkpXx8n6YXF5wgdiO5+jD4pVhzU9RfLmvFmKVM+NGt9ZAlEZM3Q/crOEUtyx
	 gOJ7/EKoXm5j5X6+VXvdBH3Ke4FBjDQSBibetFvdz6yJ9B+8Gy/6lJExTJDoW5rC9Cw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797813305;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lk+6odClu8+mDrcgzino6t6oG50a6QvCW+HlCpr0uqo=;
	b=KVvwcZMXFNqbz2/hUKns+AwX32OqWlDp0CMw6bEl+ANsn1R0T75RTwlrKX0SEi2wRB9F
	 vhXKZyoPyUlc/NBq+TFE0CAuhjyvoAyPNyxmX8JHeqkJ6Q3k+44mAwsxttMh2QMW5UrBm
	 FS6rpdbSwSbFXFHlB/1POlYCHC4gzT89EaMwEtQcwem9v3Ds7QAwj6wM6q7cjLQPsqguC
	 CiuW3JL+RL88w3ljWZkJlkmPvBrHf21QruvjO8jS3tbE/2Yvwm/G/Up+qK2Ke49L0pqir
	 tGQ7Rr4ZPmDSYX2l4E+LjbrGkc/fvIpz9vKBZwINMV+UxFsAUACdT5OGH6TMRSHpjMg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7BDD31F00AEF;
	Mon, 21 Dec 2026 00:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813305;
	bh=lk+6odClu8+mDrcgzino6t6oG50a6QvCW+HlCpr0uqo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HQCOLGIcHpyQKJD2UMPHonNzcBY55XteBBI6kAV5HSxNe2Eia+ZtBC3/RTORU6++p
	 kIh7Tzx5hgJqdS6m9m5cA8Qxk7RPysrDWijXQhFaB4IOJeKBfR1dnXXhlMtegSTEhE
	 phZVRmP4yBuz4+PwyvUUl90strj8mOTVNNOhj2Vu/XaitEjXt8MpRmEwtEyj6AtLUM
	 RDMZG8RTclcuFzo2Axne79Bpwfb/NKAPfh8yczJms1MtfIvFkL+hBMqH68kVBSE587
	 J2AbIvZ0FZKMS+tBG0YHL1woxqJKn5qNtt44Lv/gUmVK9zgAZIwNzWOXzL3XVr14Pz
	 y9C5eJWtZsxIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 070C555E69;
	Mon, 21 Dec 2026 00:35:03 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 00:35:04 +0000
Subject: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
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
Message-Id: <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
In-Reply-To: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
To: krzk+dt@kernel.org, andre.draszik@linaro.org, conor+dt@kernel.org, 
 lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
 linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797813301; l=4097;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=ucVyC5xOIALQox1Sb8h65vozCVMx0vv/tQn08HOF4fA=;
 b=NV3t0HnxTWpCzIDqTVN6OvjG/JLCbSiKav4/hvzy9CWafT9XfYjoyWn34Y2ht2U1b9r3+suIx
 871mOO+L1WwBV318sLdv9omKM5ck9lv5lB3AnKwZFrPf3SC9D+goAy5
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
The regulators do not need an IRQ. Leave the flash controller and
its interrupts for a future driver.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/mfd/Kconfig              |  2 +-
 drivers/mfd/sec-common.c         |  8 ++++++++
 drivers/mfd/sec-i2c.c            | 11 +++++++++++
 drivers/mfd/sec-irq.c            |  1 +
 include/linux/mfd/samsung/core.h |  1 +
 5 files changed, 22 insertions(+), 1 deletion(-)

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
index 4eec8f7..b9589a1 100644
--- a/drivers/mfd/sec-i2c.c
+++ b/drivers/mfd/sec-i2c.c
@@ -93,6 +93,11 @@ static const struct regmap_config s2mpa01_regmap_config = {
 	.cache_type = REGCACHE_FLAT,
 };
 
+static const struct regmap_config s2mpb02_regmap_config = {
+	.reg_bits = 8,
+	.val_bits = 8,
+};
+
 static const struct regmap_config s2mps11_regmap_config = {
 	.reg_bits = 8,
 	.val_bits = 8,
@@ -195,6 +200,11 @@ static const struct sec_pmic_i2c_platform_data s2mpa01_data = {
 	.device_type = S2MPA01,
 };
 
+static const struct sec_pmic_i2c_platform_data s2mpb02_data = {
+	.regmap_cfg = &s2mpb02_regmap_config,
+	.device_type = S2MPB02,
+};
+
 static const struct sec_pmic_i2c_platform_data s2mps11_data = {
 	.regmap_cfg = &s2mps11_regmap_config,
 	.device_type = S2MPS11X,
@@ -238,6 +248,7 @@ static const struct sec_pmic_i2c_platform_data s5m8767_data = {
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


