Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796395242;
	b=sqYzInbvQPL/WAkeRaATsChIIIgJk3PPNUMG+aat3dXtEvOkUUQW/de2/Xb69q/TjEBk
	 rvCI/iyrYMa3O5494w5yreKUGPg9PxV+Y7RgfvSkm53oeesu3QTSQFW8WNMi0g5v7tkfZ
	 grO6NtSfXx450aQmIQudvQn9R8tw2bX13fEdyCcrkUhAq4WTa9DK37miAXizRMfyNizZx
	 sy1eJML3ok3nm2rOJCVDrDVJLQHdRKEOwN9oQ4pyA6rJJqoMk3aB6Qnj6KFDmvIlFwUsL
	 LNio9RIlqbTBYiF9ozMhU9YbsR9PzZln3LGkwUGw9ukBCmLd+6277Q5Kf1+xJCF2biw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395242;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=05Jb32U/fBD+ZrXFpnRAq1xfpU/9D4jdsLeHEpdnqUI=;
	b=RwphVi0up3MEZl7XXvA01tUKj/+NkPwKg0WVyqPBmj6YaOEumcw93EO+eVWKCXr+Cp0I
	 qd5F1GywX/HiZEvicfJWiupU9Pn8LklJs7HEpHtroYU/Rbn+jsTE8BlOS8ndHIANUsthH
	 2goYlVMqOV+cjdXRhxZn9yOAKvuOVdO39yZGSfTok6nub99EVjBpTwwvoSWGba3/nVLeO
	 yilLnN1sG6InWz/K76SRm7eIjKGwg/IahfVhnGGRZd3IZVlnTq1KyjfM0jXVrFtrsP4js
	 iF8A94NUWH0qgGOHKlELMSnxJI5Nk8/uchTiDQnWDhqtLtQfX9KP/ylyJCNUPmOKXJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vpy7YHNI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D527A606A682;
	Fri,  4 Dec 2026 14:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vpy7YHNI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796395242;
	b=KDmgIqulAftIin8yyUHI4v65YyRnmDBzLKMzu4TohVBIoOjHrF8uWd5z5Oqxlz0m4Myw
	 Hl71yccaxlWDQGshlmugQdjQ6SZK/yXTGVl2QyUlr3CCM/D/Vksr7pDWvwasc0fsRaxYW
	 cJNwm32kagQEftb6wwLq0UJdr3h9LA4GIwlJbO/M0MTc1DeKfRP6tS9BcBfXV5jPgf4+Q
	 Z+R3mFQZo3odO5Fe06U7Y1mjEEdpe48t+qosvftTQVlOPrb4/vlfk9572i+1RmqPu8ona
	 oMW9NRn1al3S8wED1tzVy9AIuDx95WOw7KIht9sgSp0b+iVPODIE0mstdNm3HCKrshA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796395242;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=05Jb32U/fBD+ZrXFpnRAq1xfpU/9D4jdsLeHEpdnqUI=;
	b=oAD2zhARc3gpErJPqgL4+1lJ1BPDX8cwgKnDtg4bOoIJoE1pw/EyYvT9GCYkMDEwvPeD
	 stjZsB9v0UUieLh51L1YuR251VzlgF/rsGGsBmcqyroIaCHi4y9x7z8haZjkg7Z1RUcc9
	 2z74npHkprtu6wQkNhHt+SFfPTapL6qF5RSpDDpXMbpCASh/xpf52DmWstkr78IjSfM0+
	 odQ8jCw3p6QOv/c8q22iM2Y7gEHSgQlebVTDOEiX+04sq/Mo3sGdZldIaKp5yT326ROca
	 kvkAtIl/c/qwJ84W1FWc1qOv7McWL5VoLxlhJZtdeor1w+LbQAN1t2iXPXubhf/uitA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B57341F0092C;
	Fri,  4 Dec 2026 14:40:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796395242;
	bh=05Jb32U/fBD+ZrXFpnRAq1xfpU/9D4jdsLeHEpdnqUI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Vpy7YHNIdwyvVQxG+SxLJPI2mJX6zzSmPZ79I+f+3fiaHoZli4LnecwDdi4Xy70QX
	 owPj3fAp3v2OUvLqVYL7c/R1fuDuSG9kG+g0Qo2qCu4gVLce3RCBHFxmKLGJUuAdIZ
	 CCKuGOWs4QiwXSWvpKR0sRsiq7iETQtQp7VOCPdj0lgOmiGzVKeCTu+41MjbdpCxJH
	 SoNlSFG9Qnb+Ok6Mle6nPg2LjaYM5bocIbZBOM+bLFMaSN66S1dcFVLrmT7uSL5ZUv
	 xJkD1XZn/1t+dtx9rL7sIQXqHTERdp/8P51HRdkjDThVn9heDBgb3OOstyintxub/O
	 E3FNKnvRkgeqA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 41C1E4DB68;
	Fri,  4 Dec 2026 14:40:41 +0000 (UTC)
From: Peter LaDow via B4 Relay <devnull+pladow.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 06:40:38 -0800
Subject: [PATCH v5 3/4] leds: rgb: lp5860: Consolidate common probe setup
 in lp5860_device_init()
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
Message-Id: <20261204-add-i2c-support-for-lp5860-v5-3-4cba58fe3c5b@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796395240; l=4334;
 i=pladow@gmail.com; s=20261120; h=from:subject:message-id;
 bh=XWop4F9rVvFID4o6nNLgK0hIEG8qJqchlfV0lhQAfYo=;
 b=SKBTPEp9QgytobpeBU67UQhv+Gdi3I1qITKQXdnXS/VyIj+6h9p9/EJ1MT25DkNyA1/5jcoKE
 A61ORawbz3gDsfceLRIFh/FO1gmc/qgOGgxegKZweaj7G+CIyyoga4h
X-Developer-Key: i=pladow@gmail.com; a=ed25519;
 pk=GEdL9uXOAV0PnykeFpXX87oqKs0/Ac0qAUc4Oow7WN4=
X-Endpoint-Received: by B4 Relay for pladow@gmail.com/20261120 with
 auth_id=1585
X-Original-From: Peter LaDow <pladow@gmail.com>
Reply-To: pladow@gmail.com
Content-Transfer-Encoding: 7bit

From: Peter LaDow <pladow@gmail.com>

Pass the initialized struct regmap pointer into lp5860_device_init() and
move child-node validation, struct lp5860 allocation, mutex setup, and
driver data assignment into the core initialization helper.

This avoids duplicating common probe boilerplate across bus front-ends in
preparation for adding I2C interface support.

Tested on ZynqMP (ZU3) via the I2C bus front-end; SPI changes were
compile-tested only.

Signed-off-by: Peter LaDow <pladow@gmail.com>
---
 drivers/leds/rgb/leds-lp5860-core.c | 26 ++++++++++++++++++++++--
 drivers/leds/rgb/leds-lp5860-spi.c  | 40 ++++++-------------------------------
 drivers/leds/rgb/leds-lp5860.h      |  2 +-
 3 files changed, 31 insertions(+), 37 deletions(-)

diff --git a/drivers/leds/rgb/leds-lp5860-core.c b/drivers/leds/rgb/leds-lp5860-core.c
index 0ad99d11dfdf..32b6601f9f5c 100644
--- a/drivers/leds/rgb/leds-lp5860-core.c
+++ b/drivers/leds/rgb/leds-lp5860-core.c
@@ -9,6 +9,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/of_platform.h>
+#include <linux/overflow.h>
 #include <linux/property.h>
 #include <linux/regmap.h>
 
@@ -195,11 +196,32 @@ static int lp5860_init_dt(struct lp5860 *lp)
 	return 0;
 }
 
-int lp5860_device_init(struct device *dev)
+int lp5860_device_init(struct device *dev, struct regmap *regmap)
 {
-	struct lp5860 *lp = dev_get_drvdata(dev);
+	struct lp5860 *lp;
+	unsigned int multi_leds;
 	int ret;
 
+	multi_leds = device_get_child_node_count(dev);
+	if (!multi_leds)
+		return dev_err_probe(dev, -ENODEV, "LEDs are not defined in Device Tree!\n");
+
+	if (multi_leds > LP5860_MAX_LED)
+		return dev_err_probe(dev, -EINVAL, "Too many LEDs specified.\n");
+
+	lp = devm_kzalloc(dev, struct_size(lp, leds, multi_leds), GFP_KERNEL);
+	if (!lp)
+		return -ENOMEM;
+
+	lp->dev = dev;
+	lp->regmap = regmap;
+
+	ret = devm_mutex_init(dev, &lp->lock);
+	if (ret)
+		return ret;
+
+	dev_set_drvdata(dev, lp);
+
 	ret = lp5860_chip_enable(lp, LP5860_CHIP_ENABLE);
 	if (ret)
 		return ret;
diff --git a/drivers/leds/rgb/leds-lp5860-spi.c b/drivers/leds/rgb/leds-lp5860-spi.c
index 6bf6a625c28a..1d9657da7958 100644
--- a/drivers/leds/rgb/leds-lp5860-spi.c
+++ b/drivers/leds/rgb/leds-lp5860-spi.c
@@ -7,9 +7,7 @@
 
 #include <linux/init.h>
 #include <linux/module.h>
-#include <linux/mutex.h>
 #include <linux/of.h>
-#include <linux/platform_device.h>
 #include <linux/regmap.h>
 #include <linux/spi/spi.h>
 
@@ -36,40 +34,14 @@ static const struct regmap_config lp5860_regmap_config = {
 static int lp5860_probe(struct spi_device *spi)
 {
 	struct device *dev = &spi->dev;
-	struct lp5860 *lp5860;
-	unsigned int multi_leds;
-	int ret;
+	struct regmap *regmap;
 
-	multi_leds = device_get_child_node_count(dev);
-	if (!multi_leds) {
-		dev_err(dev, "LEDs are not defined in Device Tree!");
-		return -ENODEV;
-	}
+	regmap = devm_regmap_init_spi(spi, &lp5860_regmap_config);
+	if (IS_ERR(regmap))
+		return dev_err_probe(dev, PTR_ERR(regmap),
+				     "Failed to initialize regmap.\n");
 
-	if (multi_leds > LP5860_MAX_LED) {
-		dev_err(dev, "Too many LEDs specified.\n");
-		return -EINVAL;
-	}
-
-	lp5860 = devm_kzalloc(dev, struct_size(lp5860, leds, multi_leds),
-			      GFP_KERNEL);
-	if (!lp5860)
-		return -ENOMEM;
-
-	lp5860->regmap = devm_regmap_init_spi(spi, &lp5860_regmap_config);
-	if (IS_ERR(lp5860->regmap))
-		return dev_err_probe(&spi->dev, PTR_ERR(lp5860->regmap),
-				     "Failed to initialise Regmap.\n");
-
-	lp5860->dev = dev;
-
-	ret = devm_mutex_init(dev, &lp5860->lock);
-	if (ret)
-		return ret;
-
-	spi_set_drvdata(spi, lp5860);
-
-	return lp5860_device_init(dev);
+	return lp5860_device_init(dev, regmap);
 }
 
 static void lp5860_remove(struct spi_device *spi)
diff --git a/drivers/leds/rgb/leds-lp5860.h b/drivers/leds/rgb/leds-lp5860.h
index 940be0c6e8da..85f6a4d0f167 100644
--- a/drivers/leds/rgb/leds-lp5860.h
+++ b/drivers/leds/rgb/leds-lp5860.h
@@ -262,7 +262,7 @@ struct lp5860 {
 	DECLARE_FLEX_ARRAY(struct lp5860_led, leds);
 };
 
-int lp5860_device_init(struct device *dev);
+int lp5860_device_init(struct device *dev, struct regmap *regmap);
 void lp5860_device_remove(struct device *dev);
 
 #endif /* _DRIVERS_LEDS_RGB_LP5860_H */

-- 
2.43.0


