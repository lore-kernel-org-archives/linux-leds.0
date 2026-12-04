Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796344500;
	b=i9VppAIBVmqE8sm58MkMwL7ZVT6WaN9RcCgYlxG5Y07vnow45NWgN+eoEscbo7yJSCRJ
	 EtI/+Igc/Oqvu5m+9m25eACUJczZTKMhvnisgjl6UEdB6AQnYZAXCwEi/15+YAnUTpHv3
	 B1fysodFd/ls76L0naSFNPQC3jugAWuqyz/BOWea0e9+xs4piCV+g8EfiWJWTjneWw+1R
	 G3+GtkyRfqvXUAkIovETXxCl7Qtdb5ooDLFGAbKxPD47bsLHyQ7jYfZUeI0XDRBxt1xg6
	 WEj3bYxsD3oPz32+mrsPZab4agJuBl6EHNRWetAIE+/9CjtvEqDXu84sLLmL0FkL/aA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344500;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Avo2wb8afTu5znCGjqoVHKCxylpFO15kk3Cjxzn2hpU=;
	b=O4IO+8+MJbadfUtTPY+gB70uT3JtGi1N1Ob6/7+sf2y5z4Lv2lDlBzrREK3wxbeaZ6/Z
	 Z48rPONwttNFWSiQK36y+ovD3uhInD4gVPCpCxtRRiaiHm5TyvMfGwVMZyC8n2uB9XOVQ
	 rIQHgM84Qpew1bqODAF9pFjacHFQjpRgbp1rkW3OPT7BwcHmpt8QRSlDNfBmoyY1r5Viy
	 bJOZSODHgHsHQMpQYexu66Ef1ETAXwGE26P2dWfRCIt/6jLKgBH8IKFDePf25hSlCFju/
	 nq+dZY5wHxX6sdOmC9MQI+wXM2lZotpWQ1JYjNIjY9nOCF20uEdDHhI6c7KC/p+//vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSNFzlEi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF6C606A32D;
	Fri,  4 Dec 2026 00:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSNFzlEi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796344500;
	b=clujM4Jc/7y8fnKGvIh50ODgJbGAcH9GnD1IU2vJwqep6ZO5QYVd9GMsSiBn8v0DLjpP
	 7CeZmTOMJcoUz/muLkLsZtBH5Gz6xY8BiFcgnb9jHVO+lEeGO74ce5S2kOf9/dNK1qF0E
	 B2w3+tkd1p1H0IJ1dXqe155orjdzwt+tvGlaFEDsqTJcb1EcuEgAeDMjjNhGXXUe6h4n3
	 TlAgPnqtu48Ka2IMX3W1/t1WudEMZWWYgnIy96fj2OYRtOux4CS5/9/FVWg8bjMwSzHMV
	 jjIO1Fur49L8qI86fMQ+rNrA4Bgx3RmpiOprMPAHeb7nkjSo4Foaoudse0tRvQtdP2Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796344500;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Avo2wb8afTu5znCGjqoVHKCxylpFO15kk3Cjxzn2hpU=;
	b=lAeWYrY+rT0aEUHMTqnR9a8fnHUHthN3o9zLgR3d/a8xFA04/zVjQZpi4ViTQwW0kHpH
	 ohZ+vCDZif7etwsEIuzBFWJ6viV8lyDK7atc4yBPccow22KY5XdzyTn2szYDiFO9JcXc+
	 7T36VAqejvM0LLNhHXW4zky2vLX1Rs+sitvCG6I8Pe6M8ZomuVg+q/FDjz3Nc9Iq5BgE0
	 VgWpgTgC1crr3o+ZzkWl/7i98rmbBQeD267IOtA8KaMJky44F7yMJYTYD4u/bNEDRBkRu
	 /jdZB2rPpqKYoVLH6h/9EltW9DXQFVByk3Z5DZy2Rx10rKB/gLFHbeEu3KO0fS9j1Dg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7E8831F00931;
	Fri,  4 Dec 2026 00:34:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796344500;
	bh=Avo2wb8afTu5znCGjqoVHKCxylpFO15kk3Cjxzn2hpU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bSNFzlEiXrrb6XX+E7i/qn7s96cSTp9fzflsd46xbDvJm5VF5RMFrwJj4E39KX81W
	 QCPT+a9OQLsfXdWM+IT9RhC5HF7Io2fnquOd1J8t8HBv1c3/aF7UKWEyleV5pZrdA8
	 lvu3zfzsFU1UcemFhHASzDQ/Xd4c5QnGrGPaqPAH34XaRfM4GhdpSZaj38ebErlc9b
	 hyEQ9zkaJ0y3g2YrMpabrhm4MJomfW5VIKW2pT0NlyQObEEw47pYQ+zTuxba8gClKS
	 +UITmgqxSV9cTb4SwAIuVyW6P11FzbEXDN+h5He4aY1ahsKL+LhE34H2JCGVVIPfVd
	 rpPog8Uy0ZbYw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 097D9417FE;
	Fri,  4 Dec 2026 00:34:59 +0000 (UTC)
From: Peter LaDow via B4 Relay <devnull+pladow.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 16:34:48 -0800
Subject: [PATCH v4 2/3] leds: rgb: lp5860: Consolidate common probe setup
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
Message-Id: <20261203-add-i2c-support-for-lp5860-v4-2-dd84962336b1@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796344498; l=4422;
 i=pladow@gmail.com; s=20261120; h=from:subject:message-id;
 bh=+HukWpVFLyoFLM9KxPZr2+rJ7CcNNUt3WsncrTBlAxQ=;
 b=YeriOESOvv/FoXpP2Ws3tPtyTaLp1k5Q/1jCOseMz6B6GRrQYhUVo5R5DYVGBI3/h+SQkwJzL
 7JXkTTEN4zyBMgTx4v8meTq9PYs4CLwz4zZIoGSxq0uqwH1m2IkQXC1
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
 drivers/leds/rgb/leds-lp5860-core.c | 26 +++++++++++++++++++++++--
 drivers/leds/rgb/leds-lp5860-spi.c  | 39 ++++++++-----------------------------
 drivers/leds/rgb/leds-lp5860.h      |  2 +-
 3 files changed, 33 insertions(+), 34 deletions(-)

diff --git a/drivers/leds/rgb/leds-lp5860-core.c b/drivers/leds/rgb/leds-lp5860-core.c
index e21d5f2302be..84eb4635dafb 100644
--- a/drivers/leds/rgb/leds-lp5860-core.c
+++ b/drivers/leds/rgb/leds-lp5860-core.c
@@ -9,6 +9,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/of_platform.h>
+#include <linux/overflow.h>
 #include <linux/property.h>
 #include <linux/regmap.h>
 
@@ -188,11 +189,32 @@ static int lp5860_init_dt(struct lp5860 *lp)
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
index 6bf6a625c28a..94b645556c32 100644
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
 
@@ -36,40 +34,19 @@ static const struct regmap_config lp5860_regmap_config = {
 static int lp5860_probe(struct spi_device *spi)
 {
 	struct device *dev = &spi->dev;
-	struct lp5860 *lp5860;
-	unsigned int multi_leds;
+	struct regmap *regmap;
 	int ret;
 
-	multi_leds = device_get_child_node_count(dev);
-	if (!multi_leds) {
-		dev_err(dev, "LEDs are not defined in Device Tree!");
-		return -ENODEV;
-	}
-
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
+	ret = spi_setup(spi);
 	if (ret)
-		return ret;
+		return dev_err_probe(dev, ret, "Failed to setup SPI.\n");
 
-	spi_set_drvdata(spi, lp5860);
+	regmap = devm_regmap_init_spi(spi, &lp5860_regmap_config);
+	if (IS_ERR(regmap))
+		return dev_err_probe(dev, PTR_ERR(regmap),
+				     "Failed to initialize regmap.\n");
 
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


