Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797849256;
	b=ARjWx7x0ugzPdLANYzuMp5U3P2xqnmtHTm7w+hTVhm4vR4gPRHfl6EQAUURem70S9Ixy
	 aQ7YP+uisw7vvgpJxEUYFOLjgZwofW5Ui2UFmFFYENJa9TG5ADjItAoRzTp4+AZh8yBXC
	 WqptfhhHbG67gOBNQIPcKW2FvEhH6191uCgHgjq4NmT44Rlpc2Z76TO7dnW1x+N4K4Y5Z
	 GxmpoUfG49cjAoTm9889UhNeiQBZNeMgG1cRQkMp8q2/ebdLwxDLbptTFNDOXwcyTlweq
	 grgkuS6GJ7LQaTlisstyswqV8DGjtNl//7eWLMpMwrFneMr0SaDkSyVxM1VidLlLfug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849256;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aFi+NjGRmLdUBaxwWgTLii9EYpxlG96SyyLz7Hrk2WM=;
	b=D8zsI2h+FLJjXAVrbaCrX7dIaOzfGLhTf661Of3jmtd7lCewM4Tgw0rlYeALsFtb/Y4E
	 TJjAcvGo09zM5wzEGmxYHBfjjSuwt/KDTtGmiiMr6/J6Q9tnCnfZaOa0it7nqK5uXRcF9
	 RbbBqlPGRRCXe1DlnZCAtBUQ753XWVOctgYLLYW5z2g9GQQP0jz7lsQfP3g2drZYoxUc4
	 YvsBioIIBLNeA+rfLegM+N0gEiurbvH7xxxu39bNXfHDV+q8QI4FKlBAFLTn7unQRuWjm
	 hRot0CFshYIgRatTBWLvXT6RdOBUNaHyYOCzp0Qw+rT720fNYTuuL5kQ9gAWYzRtAAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAn7TnnC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4745606A68C;
	Mon, 21 Dec 2026 10:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAn7TnnC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797849256;
	b=uCGObn3LZBfd7zMwo9ilNvSqTlBfmZBrPvsGBskwpQFqedpjplKWtN8NxQ3EVQnzJcgC
	 Vk/lZK0kwXWy25NHxCkKN42DJRftGGLbZV3spNoSdPiE+OP6kCyoZY36m9Itf5S1q9a1v
	 RyRrpguVZrNCTJNvfWzaZb0+OC6evrjffORXaOYSU0LaNbBot82LB33QUmYJROD9j5amX
	 mN790ESk5eJUio1FH2LQrLeszyAm6ADnnFg/BsMQ2K4iYxeb52iOBnmyyo7WlUlqaCkKW
	 u0muw5hb9gsfQqVCgxDind4epau8gQj/avsyy1M1M6FAnBa2SlqF4D0BT7SxjfduHWg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797849256;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aFi+NjGRmLdUBaxwWgTLii9EYpxlG96SyyLz7Hrk2WM=;
	b=P0xQO4GQ5qFPNV2K72+S33EDBpIj4z3AIq0XQk2P3JRim7w+CyxQe4C7tBbkyqzNGLhv
	 fIHoMPGYEbX/31Ox3H/beEjf05UxrClRmOXpj+aPz3/W55/R/bIIfrnw6qaj6rh9GKeeK
	 pt4jw5aYuIWbQtgLZ3Xz+BvPOkvcDd1bYQH73skZqGKQy9/zFZft9gm6Zo71IVwmv01PC
	 DPq2JD/S/1IRu8B+70/CM82M7R74IJJY1LYMKHx59/l72LPzQETb6apPi7sEvoB+N5Te0
	 aMretPdCFE+bSghS95iXJKwFHeh27m5XgSE6YzI4Jf32JaRubrYHWftSr9PmaTz+Wcg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A1D261F000DE;
	Mon, 21 Dec 2026 10:34:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849256;
	bh=aFi+NjGRmLdUBaxwWgTLii9EYpxlG96SyyLz7Hrk2WM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IAn7TnnCuGc2LvIZwp2OTnqbmF9f40N7iiEhAZQeYBW7foFPsUZpfhNn8niWNjcIJ
	 hx3SkwVLuWkqI2HKZVb0dvlttsx6pqluu984t8RWyHOFQmqKixGxspbkDsr/lOyTR/
	 jBxZIpz6+0+khzXGA7BLjDj8qfOtmGi6UDr109qMxnB6K7Z80DjP3RjjFPKhhlRM8/
	 KM4b4gbtJ2DJpBfDM39Ct/w64ZPMOOQz8O3rCXgoFeQHVEuDvJlIaCU/GX+pJcIMP9
	 zpuGb+IraxmuOsdSF/4etmGWnpg8KZkUJXxC5kBVZwA6om64CI4bw00bx0Ye8jIY6C
	 ukHqDqNInz0lQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2DA92561A6;
	Mon, 21 Dec 2026 10:34:14 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 11:34:14 +0100
Subject: [PATCH 3/4] leds: flash: leds-qcom-flash: Add support for PMI8950
 flash LED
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
Message-Id: <20261221-pmi8950-flash-led-v1-3-47b6344ae892@proton.me>
References: <20261221-pmi8950-flash-led-v1-0-47b6344ae892@proton.me>
In-Reply-To: <20261221-pmi8950-flash-led-v1-0-47b6344ae892@proton.me>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fenglin Wu <quic_fenglinw@quicinc.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797849251; l=20353;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=GZFjyxCpad+sSJl7lv/+Flx5CC2uCBGXm5AH9X58zOw=;
 b=cN7qod6pNAzGbxKDVfGHpNrqCj7MLBKw8OGpsZJAhEIkj+m2UZ5bOs2tnB7ofPln+ighJTwJ0
 twcWLHlLlJmBtrIYvc3vez130LMls9+A8RiPQSJTL3ibCFZzM9oGydt
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Add support for the 2-channel SPMI flash LED peripheral (PERPH_TYPE 0x18,
PERPH_SUBTYPE 0x01) found in Qualcomm PMI8950 PMICs.

Unlike the newer 3-channel and 4-channel MVFLASH blocks, the PMI8950
2-channel controller uses a single shared safety timer (0x40), shared max
current ceiling (0x41), per-channel current registers (0x42/0x43) at a
fixed 12.5 mA step for both flash and torch modes (up to 1 A flash and
200 mA torch per channel), and a secure-access protected torch enable
register (0xe4 unlocked via 0xd0).

Implement full led-class-flash and optional V4L2 flash integration with
safe initialization, mutual exclusion between torch and flash modes, and
clean hardware disable on remove and shutdown while preserving PMIC OTP
headroom, ramp rate, and VPH droop defaults.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 drivers/leds/flash/Kconfig           |   2 +-
 drivers/leds/flash/leds-qcom-flash.c | 580 ++++++++++++++++++++++++++++++++++-
 2 files changed, 579 insertions(+), 3 deletions(-)

diff --git a/drivers/leds/flash/Kconfig b/drivers/leds/flash/Kconfig
index 9b6dd3f1f..848bd128c 100644
--- a/drivers/leds/flash/Kconfig
+++ b/drivers/leds/flash/Kconfig
@@ -83,7 +83,7 @@ config LEDS_QCOM_FLASH
 	select REGMAP
 	help
 	  This option enables support for the flash module found in Qualcomm
-	  Technologies, Inc. PMICs. The flash module can have 3 or 4 flash LED
+	  Technologies, Inc. PMICs. The flash module can have 2, 3 or 4 flash LED
 	  channels and each channel is programmable to support up to 1.5 A full
 	  scale current. It also supports connecting two channels' output together
 	  to supply one LED component to achieve current up to 2 A. In such case,
diff --git a/drivers/leds/flash/leds-qcom-flash.c b/drivers/leds/flash/leds-qcom-flash.c
index f9027f726..e09c1ed65 100644
--- a/drivers/leds/flash/leds-qcom-flash.c
+++ b/drivers/leds/flash/leds-qcom-flash.c
@@ -7,6 +7,7 @@
 #include <linux/bits.h>
 #include <linux/leds.h>
 #include <linux/led-class-flash.h>
+#include <linux/math.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
@@ -21,10 +22,50 @@
 #define FLASH_TYPE_VAL			0x18
 
 #define FLASH_SUBTYPE_REG		0x05
-#define FLASH_SUBTYPE_3CH_PM8150_VAL	0x04
+#define FLASH_SUBTYPE_2CH_PMI8950_VAL	0x01
 #define FLASH_SUBTYPE_3CH_PMI8998_VAL	0x03
+#define FLASH_SUBTYPE_3CH_PM8150_VAL	0x04
 #define FLASH_SUBTYPE_4CH_VAL		0x07
 
+/* 2-channel (PMI8950) register definitions */
+#define FLASH_2CH_STATUS_REG		0x10
+#define FLASH_2CH_STS_LED0_ON		BIT(3)
+#define FLASH_2CH_STS_LED1_ON		BIT(1)
+#define FLASH_2CH_STS_TIMEDOUT		(BIT(2) | BIT(0))
+
+#define FLASH_2CH_SAFETY_TIMER_REG	0x40
+#define FLASH_2CH_SAFETY_TIMER_MASK	GENMASK(6, 0)
+
+#define FLASH_2CH_MAX_CURR_REG		0x41
+#define FLASH_2CH_CURR_LED0_REG		0x42
+#define FLASH_2CH_CURR_LED1_REG		0x43
+#define FLASH_2CH_CLAMP_CURR_REG	0x44
+#define FLASH_2CH_CURR_MASK		GENMASK(6, 0)
+
+#define FLASH_2CH_ENABLE_CTRL_REG	0x46
+#define FLASH_2CH_ENABLE_MODULE		BIT(7)
+#define FLASH_2CH_ENABLE_LED0		BIT(6)
+#define FLASH_2CH_ENABLE_LED1		BIT(5)
+#define FLASH_2CH_ENABLE_MASK		GENMASK(7, 5)
+
+#define FLASH_2CH_STROBE_CTRL_REG	0x47
+#define FLASH_2CH_STROBE_LED0		BIT(7)
+#define FLASH_2CH_STROBE_LED1		BIT(6)
+#define FLASH_2CH_STROBE_HW		BIT(2)
+#define FLASH_2CH_STROBE_MASK		(GENMASK(7, 6) | GENMASK(2, 0))
+
+#define FLASH_2CH_TMR_CTRL_REG		0x48
+#define FLASH_2CH_TMR_CTRL_MASK		GENMASK(1, 0)
+#define FLASH_2CH_TMR_SAFETY		0x00
+
+#define FLASH_2CH_SEC_ACCESS_REG	0xd0
+#define FLASH_2CH_SEC_ACCESS_UNLOCK	0xa5
+
+#define FLASH_2CH_LED_TORCH_REG		0xe4
+#define FLASH_2CH_TORCH_MASK		GENMASK(1, 0)
+#define FLASH_2CH_TORCH_ENABLE		0x00
+#define FLASH_2CH_TORCH_DISABLE		0x03
+
 #define FLASH_STS_3CH_OTST1		BIT(0)
 #define FLASH_STS_3CH_OTST2		BIT(1)
 #define FLASH_STS_3CH_OTST3		BIT(2)
@@ -68,6 +109,11 @@
 #define FLASH_CURRENT_DEFAULT_UA	1000000
 #define TORCH_CURRENT_DEFAULT_UA	200000
 
+#define FLASH_2CH_CURRENT_MAX_UA	1000000
+#define FLASH_2CH_TORCH_CURRENT_MAX_UA	200000
+#define FLASH_2CH_MAX_LEVEL		0x4f
+#define FLASH_2CH_TORCH_MAX_LEVEL	0x0f
+
 #define TORCH_IRES_UA			5000
 #define FLASH_IRES_UA			12500
 
@@ -93,6 +139,7 @@
 					 LED_FAULT_TIMEOUT)
 
 enum hw_type {
+	QCOM_FLASH_2CH,
 	QCOM_MVFLASH_3CH,
 	QCOM_MVFLASH_4CH,
 };
@@ -204,6 +251,7 @@ struct qcom_flash_data {
 	u8				leds_count;
 	u8				max_channels;
 	u8				chan_en_bits;
+	u8				torch_chan_mask;
 	u8				revision;
 	u8				torch_clamp;
 };
@@ -665,6 +713,525 @@ static const struct qcom_flash_hw_ops qcom_mvflash_ops = {
 	.shutdown = qcom_mvflash_shutdown,
 };
 
+/* 2-channel PMI8950 (subtype 0x01) helpers */
+static u8 qcom_flash_2ch_chan_mask(const struct qcom_flash_led *led)
+{
+	u8 mask = 0;
+	int i;
+
+	for (i = 0; i < led->chan_count; i++)
+		mask |= BIT(led->chan_id[i]);
+
+	return mask;
+}
+
+static u8 qcom_flash_2ch_enable_bits(u8 chan_mask)
+{
+	u8 bits = 0;
+
+	if (chan_mask & BIT(0))
+		bits |= FLASH_2CH_ENABLE_LED0;
+	if (chan_mask & BIT(1))
+		bits |= FLASH_2CH_ENABLE_LED1;
+
+	return bits;
+}
+
+static u8 qcom_flash_2ch_strobe_bits(u8 chan_mask)
+{
+	u8 bits = 0;
+
+	if (chan_mask & BIT(0))
+		bits |= FLASH_2CH_STROBE_LED0;
+	if (chan_mask & BIT(1))
+		bits |= FLASH_2CH_STROBE_LED1;
+
+	return bits;
+}
+
+static u8 qcom_flash_2ch_status_on_bits(u8 chan_mask)
+{
+	u8 bits = 0;
+
+	if (chan_mask & BIT(0))
+		bits |= FLASH_2CH_STS_LED0_ON;
+	if (chan_mask & BIT(1))
+		bits |= FLASH_2CH_STS_LED1_ON;
+
+	return bits;
+}
+
+static u8 qcom_flash_2ch_ua_to_reg(u32 ua, u8 max_level)
+{
+	if (ua <= FLASH_IRES_UA)
+		return 0;
+
+	return min_t(u8, (ua - FLASH_IRES_UA) / FLASH_IRES_UA, max_level);
+}
+
+static int qcom_flash_2ch_torch_reg_set(struct qcom_flash_data *flash_data, bool enable)
+{
+	int rc;
+
+	/*
+	 * LED_TORCH (0xe4) is secure-access protected; SEC_ACCESS (0xd0) must
+	 * be unlocked with 0xa5 immediately before each write.
+	 */
+	rc = regmap_write(flash_data->regmap,
+			  flash_data->reg_base + FLASH_2CH_SEC_ACCESS_REG,
+			  FLASH_2CH_SEC_ACCESS_UNLOCK);
+	if (rc)
+		return rc;
+
+	return regmap_update_bits(flash_data->regmap,
+				  flash_data->reg_base + FLASH_2CH_LED_TORCH_REG,
+				  FLASH_2CH_TORCH_MASK,
+				  enable ? FLASH_2CH_TORCH_ENABLE : FLASH_2CH_TORCH_DISABLE);
+}
+
+static int qcom_flash_2ch_clear_status(struct qcom_flash_data *flash_data)
+{
+	u32 enable_val;
+	int rc;
+
+	rc = regmap_read(flash_data->regmap,
+			 flash_data->reg_base + FLASH_2CH_ENABLE_CTRL_REG,
+			 &enable_val);
+	if (rc)
+		return rc;
+
+	rc = regmap_update_bits(flash_data->regmap,
+				flash_data->reg_base + FLASH_2CH_ENABLE_CTRL_REG,
+				FLASH_2CH_ENABLE_MASK, 0);
+	if (rc)
+		return rc;
+
+	return regmap_update_bits(flash_data->regmap,
+				  flash_data->reg_base + FLASH_2CH_ENABLE_CTRL_REG,
+				  FLASH_2CH_ENABLE_MASK, enable_val);
+}
+
+static void qcom_flash_2ch_force_off(struct qcom_flash_data *flash_data)
+{
+	regmap_update_bits(flash_data->regmap,
+			   flash_data->reg_base + FLASH_2CH_STROBE_CTRL_REG,
+			   FLASH_2CH_STROBE_MASK, 0);
+	qcom_flash_2ch_torch_reg_set(flash_data, false);
+	regmap_update_bits(flash_data->regmap,
+			   flash_data->reg_base + FLASH_2CH_ENABLE_CTRL_REG,
+			   FLASH_2CH_ENABLE_MASK, 0);
+	flash_data->chan_en_bits = 0;
+	flash_data->torch_chan_mask = 0;
+}
+
+static int qcom_flash_2ch_init(struct device *dev, struct qcom_flash_data *flash_data)
+{
+	u8 clamp_reg = min_t(u8, flash_data->torch_clamp, FLASH_2CH_TORCH_MAX_LEVEL);
+	int rc;
+
+	/*
+	 * Ensure strobes and module are disabled and hardware safety timer mode
+	 * is selected while preserving PMIC OTP headroom, ramp, and VPH droop
+	 * configuration.
+	 */
+	rc = regmap_update_bits(flash_data->regmap,
+				flash_data->reg_base + FLASH_2CH_STROBE_CTRL_REG,
+				FLASH_2CH_STROBE_MASK, 0);
+	if (rc)
+		return rc;
+
+	rc = regmap_update_bits(flash_data->regmap,
+				flash_data->reg_base + FLASH_2CH_ENABLE_CTRL_REG,
+				FLASH_2CH_ENABLE_MASK, 0);
+	if (rc)
+		return rc;
+
+	rc = qcom_flash_2ch_torch_reg_set(flash_data, false);
+	if (rc)
+		return rc;
+
+	rc = regmap_update_bits(flash_data->regmap,
+				flash_data->reg_base + FLASH_2CH_TMR_CTRL_REG,
+				FLASH_2CH_TMR_CTRL_MASK, FLASH_2CH_TMR_SAFETY);
+	if (rc)
+		return rc;
+
+	return regmap_update_bits(flash_data->regmap,
+				  flash_data->reg_base + FLASH_2CH_CLAMP_CURR_REG,
+				  FLASH_2CH_CURR_MASK, clamp_reg);
+}
+
+static int qcom_flash_2ch_set_chan_curr(struct qcom_flash_led *led, u8 curr_reg)
+{
+	struct qcom_flash_data *flash_data = led->flash_data;
+	int i, rc;
+
+	for (i = 0; i < led->chan_count; i++) {
+		u32 reg = flash_data->reg_base + FLASH_2CH_CURR_LED0_REG + led->chan_id[i];
+
+		rc = regmap_update_bits(flash_data->regmap, reg,
+					FLASH_2CH_CURR_MASK, curr_reg);
+		if (rc)
+			return rc;
+	}
+
+	return 0;
+}
+
+static int qcom_flash_2ch_strobe_set(struct qcom_flash_led *led, bool state)
+{
+	struct qcom_flash_data *flash_data = led->flash_data;
+	u8 chan_mask = qcom_flash_2ch_chan_mask(led);
+	u8 strobe_bits = qcom_flash_2ch_strobe_bits(chan_mask);
+	u32 status, chan_ua, max_chan_ua, timeout_ms;
+	u8 curr_reg, max_reg, timer_reg, en_val;
+	int rc;
+
+	mutex_lock(&flash_data->lock);
+
+	if (flash_data->torch_chan_mask) {
+		rc = -EBUSY;
+		goto unlock;
+	}
+
+	if (!state) {
+		rc = regmap_update_bits(flash_data->regmap,
+					flash_data->reg_base + FLASH_2CH_STROBE_CTRL_REG,
+					strobe_bits, 0);
+		if (rc)
+			goto unlock;
+
+		flash_data->chan_en_bits &= ~chan_mask;
+		en_val = flash_data->chan_en_bits ?
+			(FLASH_2CH_ENABLE_MODULE |
+			 qcom_flash_2ch_enable_bits(flash_data->chan_en_bits)) : 0;
+
+		rc = regmap_update_bits(flash_data->regmap,
+					flash_data->reg_base + FLASH_2CH_ENABLE_CTRL_REG,
+					FLASH_2CH_ENABLE_MASK, en_val);
+		if (!rc)
+			led->enabled = false;
+		goto unlock;
+	}
+
+	rc = regmap_read(flash_data->regmap,
+			 flash_data->reg_base + FLASH_2CH_STATUS_REG, &status);
+	if (rc)
+		goto unlock;
+
+	if (status & FLASH_2CH_STS_TIMEDOUT) {
+		rc = regmap_update_bits(flash_data->regmap,
+					flash_data->reg_base + FLASH_2CH_STROBE_CTRL_REG,
+					FLASH_2CH_STROBE_MASK, 0);
+		if (rc)
+			goto unlock;
+
+		rc = regmap_update_bits(flash_data->regmap,
+					flash_data->reg_base + FLASH_2CH_ENABLE_CTRL_REG,
+					FLASH_2CH_ENABLE_MASK, 0);
+		if (rc)
+			goto unlock;
+
+		flash_data->chan_en_bits = 0;
+	}
+
+	max_chan_ua = min_t(u32, (led->max_flash_current_ma * UA_PER_MA) / led->chan_count,
+			    FLASH_2CH_CURRENT_MAX_UA);
+	chan_ua = clamp_t(u32, (led->flash_current_ma * UA_PER_MA) / led->chan_count,
+			  FLASH_IRES_UA, max_chan_ua);
+	curr_reg = qcom_flash_2ch_ua_to_reg(chan_ua, FLASH_2CH_MAX_LEVEL);
+	max_reg = qcom_flash_2ch_ua_to_reg(max_chan_ua, FLASH_2CH_MAX_LEVEL);
+
+	rc = regmap_update_bits(flash_data->regmap,
+				flash_data->reg_base + FLASH_2CH_MAX_CURR_REG,
+				FLASH_2CH_CURR_MASK, max_reg);
+	if (rc)
+		goto unlock;
+
+	rc = qcom_flash_2ch_set_chan_curr(led, curr_reg);
+	if (rc)
+		goto unlock;
+
+	timeout_ms = clamp_t(u32, led->flash_timeout_ms,
+			     FLASH_TIMER_STEP_MS, led->max_timeout_ms);
+	timer_reg = min_t(u8, (timeout_ms - FLASH_TIMER_STEP_MS) / FLASH_TIMER_STEP_MS,
+			  FLASH_2CH_SAFETY_TIMER_MASK);
+
+	rc = regmap_update_bits(flash_data->regmap,
+				flash_data->reg_base + FLASH_2CH_SAFETY_TIMER_REG,
+				FLASH_2CH_SAFETY_TIMER_MASK, timer_reg);
+	if (rc)
+		goto unlock;
+
+	rc = regmap_update_bits(flash_data->regmap,
+				flash_data->reg_base + FLASH_2CH_TMR_CTRL_REG,
+				FLASH_2CH_TMR_CTRL_MASK, FLASH_2CH_TMR_SAFETY);
+	if (rc)
+		goto unlock;
+
+	en_val = FLASH_2CH_ENABLE_MODULE |
+		 qcom_flash_2ch_enable_bits(flash_data->chan_en_bits | chan_mask);
+	rc = regmap_update_bits(flash_data->regmap,
+				flash_data->reg_base + FLASH_2CH_ENABLE_CTRL_REG,
+				FLASH_2CH_ENABLE_MASK, en_val);
+	if (rc)
+		goto unlock;
+
+	rc = regmap_update_bits(flash_data->regmap,
+				flash_data->reg_base + FLASH_2CH_STROBE_CTRL_REG,
+				strobe_bits, strobe_bits);
+	if (rc) {
+		if (!flash_data->chan_en_bits)
+			qcom_flash_2ch_force_off(flash_data);
+		goto unlock;
+	}
+
+	flash_data->chan_en_bits |= chan_mask;
+	led->enabled = true;
+
+unlock:
+	mutex_unlock(&flash_data->lock);
+	return rc;
+}
+
+static int qcom_flash_2ch_strobe_get(struct qcom_flash_led *led, bool *state)
+{
+	struct qcom_flash_data *flash_data = led->flash_data;
+	u8 on_bits = qcom_flash_2ch_status_on_bits(qcom_flash_2ch_chan_mask(led));
+	u32 status;
+	int rc = 0;
+
+	mutex_lock(&flash_data->lock);
+	if (flash_data->torch_chan_mask) {
+		*state = false;
+		goto unlock;
+	}
+
+	rc = regmap_read(flash_data->regmap,
+			 flash_data->reg_base + FLASH_2CH_STATUS_REG, &status);
+	if (!rc)
+		*state = !!(status & on_bits);
+
+unlock:
+	mutex_unlock(&flash_data->lock);
+	return rc;
+}
+
+static int qcom_flash_2ch_fault_get(struct qcom_flash_led *led, u32 *fault)
+{
+	struct qcom_flash_data *flash_data = led->flash_data;
+	u32 status;
+	int rc;
+
+	rc = regmap_read(flash_data->regmap,
+			 flash_data->reg_base + FLASH_2CH_STATUS_REG, &status);
+	if (rc)
+		return rc;
+
+	*fault = (status & FLASH_2CH_STS_TIMEDOUT) ? LED_FAULT_TIMEOUT : 0;
+	return 0;
+}
+
+static int qcom_flash_2ch_torch_set(struct qcom_flash_led *led,
+				    enum led_brightness brightness)
+{
+	struct qcom_flash_data *flash_data = led->flash_data;
+	u8 chan_mask = qcom_flash_2ch_chan_mask(led);
+	u8 strobe_bits = qcom_flash_2ch_strobe_bits(chan_mask);
+	u32 current_ua, max_chan_ua, chan_ua, status;
+	u8 curr_reg, max_reg;
+	int rc;
+
+	mutex_lock(&flash_data->lock);
+
+	if (brightness == LED_OFF) {
+		rc = regmap_update_bits(flash_data->regmap,
+					flash_data->reg_base + FLASH_2CH_STROBE_CTRL_REG,
+					strobe_bits, 0);
+		if (rc)
+			goto unlock;
+
+		flash_data->torch_chan_mask &= ~chan_mask;
+		led->enabled = false;
+
+		if (!flash_data->torch_chan_mask) {
+			rc = qcom_flash_2ch_torch_reg_set(flash_data, false);
+			if (rc)
+				goto err_off;
+
+			rc = regmap_update_bits(flash_data->regmap,
+						flash_data->reg_base + FLASH_2CH_ENABLE_CTRL_REG,
+						FLASH_2CH_ENABLE_MASK, 0);
+		}
+		goto unlock;
+	}
+
+	if (flash_data->chan_en_bits) {
+		rc = regmap_read(flash_data->regmap,
+				 flash_data->reg_base + FLASH_2CH_STATUS_REG, &status);
+		if (rc)
+			goto unlock;
+
+		if (status & FLASH_2CH_STS_TIMEDOUT) {
+			rc = regmap_update_bits(flash_data->regmap,
+						flash_data->reg_base + FLASH_2CH_STROBE_CTRL_REG,
+						FLASH_2CH_STROBE_MASK, 0);
+			if (rc)
+				goto unlock;
+
+			rc = regmap_update_bits(flash_data->regmap,
+						flash_data->reg_base + FLASH_2CH_ENABLE_CTRL_REG,
+						FLASH_2CH_ENABLE_MASK, 0);
+			if (rc)
+				goto unlock;
+
+			flash_data->chan_en_bits = 0;
+		} else {
+			rc = -EBUSY;
+			goto unlock;
+		}
+	}
+
+	max_chan_ua = min_t(u32, (led->max_torch_current_ma * UA_PER_MA) / led->chan_count,
+			    FLASH_2CH_TORCH_CURRENT_MAX_UA);
+	current_ua = DIV_ROUND_UP(brightness * led->max_torch_current_ma * UA_PER_MA, LED_FULL);
+	chan_ua = clamp_t(u32, current_ua / led->chan_count, FLASH_IRES_UA, max_chan_ua);
+	curr_reg = qcom_flash_2ch_ua_to_reg(chan_ua, FLASH_2CH_TORCH_MAX_LEVEL);
+
+	rc = qcom_flash_2ch_set_chan_curr(led, curr_reg);
+	if (rc)
+		goto unlock;
+
+	if (flash_data->torch_chan_mask) {
+		rc = qcom_flash_2ch_clear_status(flash_data);
+		if (rc)
+			goto unlock;
+	} else {
+		rc = regmap_read(flash_data->regmap,
+				 flash_data->reg_base + FLASH_2CH_STATUS_REG, &status);
+		if (rc)
+			goto unlock;
+
+		if (status & FLASH_2CH_STS_TIMEDOUT) {
+			rc = regmap_update_bits(flash_data->regmap,
+						flash_data->reg_base + FLASH_2CH_ENABLE_CTRL_REG,
+						FLASH_2CH_ENABLE_MASK, 0);
+			if (rc)
+				goto unlock;
+		}
+
+		max_reg = min_t(u8, flash_data->torch_clamp, FLASH_2CH_TORCH_MAX_LEVEL);
+		rc = regmap_update_bits(flash_data->regmap,
+					flash_data->reg_base + FLASH_2CH_MAX_CURR_REG,
+					FLASH_2CH_CURR_MASK, max_reg);
+		if (rc)
+			goto unlock;
+
+		rc = qcom_flash_2ch_torch_reg_set(flash_data, true);
+		if (rc)
+			goto err_off;
+	}
+
+	rc = regmap_update_bits(flash_data->regmap,
+				flash_data->reg_base + FLASH_2CH_ENABLE_CTRL_REG,
+				FLASH_2CH_ENABLE_MASK, FLASH_2CH_ENABLE_MODULE);
+	if (rc)
+		goto err_off;
+
+	rc = regmap_update_bits(flash_data->regmap,
+				flash_data->reg_base + FLASH_2CH_STROBE_CTRL_REG,
+				strobe_bits, strobe_bits);
+	if (rc)
+		goto err_off;
+
+	flash_data->torch_chan_mask |= chan_mask;
+	led->enabled = true;
+	goto unlock;
+
+err_off:
+	if (!flash_data->torch_chan_mask)
+		qcom_flash_2ch_force_off(flash_data);
+unlock:
+	mutex_unlock(&flash_data->lock);
+	return rc;
+}
+
+#if IS_ENABLED(CONFIG_V4L2_FLASH_LED_CLASS)
+static int qcom_flash_2ch_external_strobe_set(struct qcom_flash_led *led, bool enable)
+{
+	struct qcom_flash_data *flash_data = led->flash_data;
+	u8 chan_mask = qcom_flash_2ch_chan_mask(led);
+	u8 en_val;
+	int rc;
+
+	mutex_lock(&flash_data->lock);
+
+	if (flash_data->torch_chan_mask) {
+		rc = -EBUSY;
+		goto unlock;
+	}
+
+	if (enable) {
+		en_val = FLASH_2CH_ENABLE_MODULE |
+			 qcom_flash_2ch_enable_bits(flash_data->chan_en_bits | chan_mask);
+		rc = regmap_update_bits(flash_data->regmap,
+					flash_data->reg_base + FLASH_2CH_ENABLE_CTRL_REG,
+					FLASH_2CH_ENABLE_MASK, en_val);
+		if (rc)
+			goto unlock;
+
+		rc = regmap_update_bits(flash_data->regmap,
+					flash_data->reg_base + FLASH_2CH_STROBE_CTRL_REG,
+					FLASH_2CH_STROBE_HW, FLASH_2CH_STROBE_HW);
+		if (rc)
+			goto unlock;
+
+		flash_data->chan_en_bits |= chan_mask;
+		led->enabled = true;
+	} else {
+		rc = regmap_update_bits(flash_data->regmap,
+					flash_data->reg_base + FLASH_2CH_STROBE_CTRL_REG,
+					FLASH_2CH_STROBE_HW, 0);
+		if (rc)
+			goto unlock;
+
+		flash_data->chan_en_bits &= ~chan_mask;
+		en_val = flash_data->chan_en_bits ?
+			(FLASH_2CH_ENABLE_MODULE |
+			 qcom_flash_2ch_enable_bits(flash_data->chan_en_bits)) : 0;
+
+		rc = regmap_update_bits(flash_data->regmap,
+					flash_data->reg_base + FLASH_2CH_ENABLE_CTRL_REG,
+					FLASH_2CH_ENABLE_MASK, en_val);
+		if (!rc)
+			led->enabled = false;
+	}
+
+unlock:
+	mutex_unlock(&flash_data->lock);
+	return rc;
+}
+#endif
+
+static void qcom_flash_2ch_shutdown(struct qcom_flash_data *flash_data)
+{
+	mutex_lock(&flash_data->lock);
+	qcom_flash_2ch_force_off(flash_data);
+	mutex_unlock(&flash_data->lock);
+}
+
+static const struct qcom_flash_hw_ops qcom_flash_2ch_ops = {
+	.init = qcom_flash_2ch_init,
+	.flash_strobe_set = qcom_flash_2ch_strobe_set,
+	.flash_strobe_get = qcom_flash_2ch_strobe_get,
+	.flash_fault_get = qcom_flash_2ch_fault_get,
+	.torch_brightness_set = qcom_flash_2ch_torch_set,
+#if IS_ENABLED(CONFIG_V4L2_FLASH_LED_CLASS)
+	.external_strobe_set = qcom_flash_2ch_external_strobe_set,
+#endif
+	.shutdown = qcom_flash_2ch_shutdown,
+};
+
 static inline struct qcom_flash_led *flcdev_to_qcom_fled(struct led_classdev_flash *flcdev)
 {
 	return container_of(flcdev, struct qcom_flash_led, flash);
@@ -992,7 +1559,16 @@ static int qcom_flash_led_probe(struct platform_device *pdev)
 		return rc;
 	}
 
-	if (val == FLASH_SUBTYPE_3CH_PM8150_VAL) {
+	if (val == FLASH_SUBTYPE_2CH_PMI8950_VAL) {
+		flash_data->hw_type = QCOM_FLASH_2CH;
+		flash_data->max_channels = 2;
+		flash_data->hw_ops = &qcom_flash_2ch_ops;
+		flash_data->torch_ires_ua = FLASH_IRES_UA;
+		flash_data->max_flash_current_ua = FLASH_2CH_CURRENT_MAX_UA;
+		flash_data->max_torch_current_ua = FLASH_2CH_TORCH_CURRENT_MAX_UA;
+		flash_data->max_total_current_ua = FLASH_TOTAL_CURRENT_MAX_UA;
+		flash_data->flash_faults = LED_FAULT_TIMEOUT;
+	} else if (val == FLASH_SUBTYPE_3CH_PM8150_VAL) {
 		flash_data->hw_type = QCOM_MVFLASH_3CH;
 		flash_data->max_channels = 3;
 		flash_data->hw_ops = &qcom_mvflash_ops;

-- 
2.56.1


