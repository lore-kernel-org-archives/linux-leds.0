Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796397327;
	b=x5C5cRijjdIOfmNZNlkauQG8OIuqFJCiL5bd/7T066GaGO8sLotvepSpXJ+m8Ypb+qdP
	 kasrKPmXSmNHVJPxqIq4R3LBOMd5XA8z3u2y//l2sIDpVVx1ulcLyVPZ5ZnX5yv3GXC+e
	 fsZ/gStdqZ/Nq6KMEahW+fgUt5dw7wlKEiaDM01iTklbcpvYPaJIysBluwfh4gf1X/uLw
	 n9l3N6U2mMsDE5/NeXJY6efkjnItP41PBVbSQtXC2kHg5i4bqEOmrTG5EqLXrYWfsgG1F
	 IGeYtnv2B7Rp+pcRyOKMBhm7gC1BEGkqQLq7TDnSJDfL+UmTes0d/VuiYugXC68jklQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397327;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=79Iq0PPtxCtwsXnnkFI9GVqi7WGyZDPQXmAseF8eWzM=;
	b=WD4UKOcveCw1WXg/hfROD28SrLcRxCZA/6JCCvRBc8LVNo+P5dlrzJ2SdIsdcjoiIFiz
	 //X8qRMzwTopxIiCiSunv/p/pcHAC1wCr2FaUuoMKN0lyA73xyITuINGUxeDgDjAnLZzk
	 Tkkt71zvsTpEKscaCxqrYvutZHZK6jRr0bqHMcbx8usg9phg64WoqsEKpSYXOWTBtFEMS
	 a1Uulu7JLwRI2Dx6FlLasjTRHRBxIVVu8isuU3EFFHv/pWoTqUSyn4PXwaHb08laKbkAi
	 xq8oiQmFCZ7Ji1WCcMVwIG/jSgrNYLtFTe7m+9QNE4m+s721fJMGDcWK4IljiX2x96w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=anwFOKUU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69DCC606A691;
	Fri,  4 Dec 2026 15:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=anwFOKUU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796397327;
	b=JF8G5uKW1fKkYuOGBxTrSFcQw6i4x3Yc47YriZxNHtSYZklOQTL/a+cUTFoWSQwcvxI/
	 Ypmmwnja+yA2HT66NPkLMiPfFH8Uxqfn/PvNWCn9FA2JQGad5B1ggQPPGfOshO9suq3lk
	 687DqjqCvP5CBH5Y+Sk86aZL9DxsrV+3ZtW0QkLdlHlGf8W+yddFPJYQ+EImZ95IlZF4L
	 6XvP7+lXtcZ+tYSQn82BxyOfPj0+2iEvm7Zg/1SmSk+tj5W7hielqvrsyj/HbsDz7cL8V
	 NqK+iNetDCfbeZLiR6LvXizGKaJSJDkaQiNKVIVowZm26FB9DWT1J8Hgs9PvgVXGVDw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796397327;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=79Iq0PPtxCtwsXnnkFI9GVqi7WGyZDPQXmAseF8eWzM=;
	b=BSSPXr/4fbzz5M7M3FUvXc8t8dBB+Xr6KoIjWYXfPd9x+sKnH+HbfuBfNmKMSGwC6RDm
	 cp2i7kWJRh0umKVSEtn0i9eMGUMadt5CFp9u21HwYhDwRuslqR1LRREubxfaPdcCSwUqi
	 J5WWbyd6ZzreAmkmCkaYSC+9f17Ziji9ocPgaonI6uE9eXVk9CluDENLfNcJUBHNOAwPF
	 2irywc0lZKDfh3DQOpbKTP3KvL3ZvxvofDUiE9q2GipUdgeL1tQ+HDQ7MxhnlkXPCc6Er
	 g0xK0ZafooS51dUR9MGI6sC3CeWOHUHXavNvzQjDY6WiQFu7js6OaPB3xeKL9ULsBCA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1040E1F00934;
	Fri,  4 Dec 2026 15:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397326;
	bh=79Iq0PPtxCtwsXnnkFI9GVqi7WGyZDPQXmAseF8eWzM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=anwFOKUUzje0iCtmjkWb8Ro+llKrxjOVx8Fjs0QYGmn1PtiRGOnwlWgTf27hT4fxr
	 HqB4Yf8pl1Pxx/scjqmYzhR/ECPG34aDksjyIA23f3sqP4QTI44MtyGJWMeiQjBajz
	 GLbl+vRgZE6gb14zjj+2jC9c1OkkIOT3WubAW4CrelFKAqdRAw4U6zu1+3JDFvxQ2K
	 UtFoIt6Z9d/IpfJrb+wfw//0DyoQr7ozNqlv78rCXsNnvI8b+dgCsCN+st7XFr/BhB
	 GciTHrLD/VqYCZq2m3HjJdZAEfmzTK9OAbHt/QoT5QAJ2jjGqtzGgNbcziaQ13XoiH
	 nlSeIrDyqOeZQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8CCDE4DB8D;
	Fri,  4 Dec 2026 15:15:14 +0000 (UTC)
From: Peter LaDow via B4 Relay <devnull+pladow.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 07:15:12 -0800
Subject: [PATCH v6 3/4] leds: rgb: lp5860: Consolidate common probe setup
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
Message-Id: <20261204-add-i2c-support-for-lp5860-v6-3-08ab1f8f4039@gmail.com>
References: <20261204-add-i2c-support-for-lp5860-v6-0-08ab1f8f4039@gmail.com>
In-Reply-To: <20261204-add-i2c-support-for-lp5860-v6-0-08ab1f8f4039@gmail.com>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Steffen Trumtrar <kernel@pengutronix.de>, Nam Tran <trannamatk@gmail.com>, 
 Steffen Trumtrar <s.trumtrar@pengutronix.de>
Cc: Peter LaDow <pladow@gmail.com>, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796397313; l=4334;
 i=pladow@gmail.com; s=20261120; h=from:subject:message-id;
 bh=Mexz0IzAdAPGQp6NAO7Eqzl9yDnJz8D6hLylbTKoutk=;
 b=xBLPwWPS0PvTPfWFuvmMKNrySZMJgR9aYBntvBbFJg7Q6lnHgRJzv2nOIOUXnJ3afI3adyjkc
 rPEI83TBt/wCnAhH/9+9RlPWSBFkSjNw6UL3bzoV3jIYQqWszmq3NGP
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
index e64bef73b843..f46a4dcde945 100644
--- a/drivers/leds/rgb/leds-lp5860-core.c
+++ b/drivers/leds/rgb/leds-lp5860-core.c
@@ -9,6 +9,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/of_platform.h>
+#include <linux/overflow.h>
 #include <linux/property.h>
 #include <linux/regmap.h>
 
@@ -197,11 +198,32 @@ static int lp5860_init_dt(struct lp5860 *lp)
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


