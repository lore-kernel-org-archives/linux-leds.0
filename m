Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798726291;
	b=exDeRVf0t+llEpm4INPwa4vpzp6EtBUWbAWHvWgU/u7NMIRsbGea6QN6EZ8preC/7CB4
	 0Ok8DIK5mowWuHRnWVZGOfTpTRHGXWax3M0YuahselJBapt5t0uUSrIdCoPXsqJkph9Xl
	 PkI4qGwD2jdMoS9G9e5zXrud+i0h6WStXKkxbC3gK6ekujSG1mLtliz1q3QsILIxdyFXn
	 K6Ve/i10uNrTo+ckqWUl/wmHS3wm3MeFUIkGRZUnItVzzGcr3Et0VgASSSB6SpVkI2rk9
	 ZxJzbcAHhSRnwOvDAu//sNg57SwCn9TXyF6VnbHG2JwU8mI4VPsKG3ENlFLYd+hyboQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726291;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MOYjfJnp3tUCiWs1x9eeLePLPq0L1LSXzGnCs2uoRmw=;
	b=k7CLI5W8Bxsqdbs51mWFko35R/C5L1VrTI7SA2Gh34x78/UFP6YJYvKtpJjaug2QZOHH
	 qWLhSUF2+io/rEtTzdhgLoVT4XLvSQ9LFaKMifZJiQkoIK0RNqh7XCLRxW8DtreiFrJhW
	 Dh6xZrf70hg9Jy7Bb/5VxOexmtlgSOZ04lURPr22RQzEiRg9owAggCKi/yPZCAalVLO+1
	 M9KuHycc6pb5NC657nq0ZrmojWhKS2ba+YZ5H/WtofFV5wu8fMZIzaoTFN11Xg66nt3uk
	 wa4mutq0FDCFqzmxg+0VH0rl8iWNm/MsskoNLDTFTy2S4XqgMgMGhBReC1MupQXIDlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E60F6606A31F;
	Thu, 31 Dec 2026 14:11:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E60F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id DC15C20076;
	Thu, 31 Dec 2026 14:11:28 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	ChiaEn Wu <chiaen_wu@richtek.com>,
	Jacek Anaszewski <jacek.anaszewski@gmail.com>,
	ChiYuan Huang <cy_huang@richtek.com>,
	Alice Chen <alice_chen@richtek.com>,
	Roman Vivchar <rva333@protonmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH v2] leds: rgb: mt6370: Turn off unused indicator outputs
Date: Thu, 31 Dec 2026 16:10:50 +0200
Message-ID: <b660e401754b0db8452f91fe8559a117477ca544.1798725461.git.erik.inkinen@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The MT6370 binding requires an indicator node even on boards such as
the Volla Phone, which has no LEDs connected to the indicator outputs.
The node may have no LED children, but mt6370_leds_probe() rejects it
with -EINVAL before accessing the hardware. This can leave ISNK4 under
automatic charge control.

When there are no available LED children, disable all four current
sinks and return success without registering any LED class devices.
Clear the enable bits before switching ISNK4 to software control so
that a stale enable bit cannot turn it on. Keep rejecting a missing
firmware node and excessive child counts.

Fixes: 5c38376ef5b4 ("leds: rgb: mt6370: Add MediaTek MT6370 current sink type LED Indicator support")
Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
Dear Maintainers,

Please consider this revision for the LED tree. Thank you to
Krzysztof Kozlowski and Roman Vivchar for reviewing v1.

In v2 I dropped both the binding and MFD patches. The controller
remains present and enabled even when no indicator LEDs are wired.
The RGB driver now handles this case, including the fourth channel's
automatic charge indication mode.

On a Volla Phone running a staging kernel, the driver bound without
registering any indicator LEDs. All four enable bits were clear and
ISNK4 switched to software control. The separate rear flash driver
remained bound across an indicator reprobe.

I also tested the original failure, populated controllers and register
write errors under User-Mode Linux with a simulated I2C bus.

Yours sincerely,
Erik Inkinen

v1: https://lore.kernel.org/r/cover.1798619643.git.erik.inkinen@erikinkinen.fi

 drivers/leds/rgb/leds-mt6370-rgb.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/leds/rgb/leds-mt6370-rgb.c b/drivers/leds/rgb/leds-mt6370-rgb.c
index 2c0ccd1ba7fb..26c4b217d00e 100644
--- a/drivers/leds/rgb/leds-mt6370-rgb.c
+++ b/drivers/leds/rgb/leds-mt6370-rgb.c
@@ -908,9 +908,10 @@ static int mt6370_leds_probe(struct platform_device *pdev)
 	unsigned int i = 0;
 	int ret;
 
+	if (!dev_fwnode(dev))
+		return dev_err_probe(dev, -EINVAL, "Missing indicator node\n");
+
 	count = device_get_child_node_count(dev);
-	if (!count || count > MT6370_MAX_LEDS)
-		return dev_err_probe(dev, -EINVAL,
-				     "No child node or node count over max LED number %zu\n",
-				      count);
+	if (count > MT6370_MAX_LEDS)
+		return dev_err_probe(dev, -EINVAL, "Too many LEDs: %zu\n", count);
 
@@ -934,6 +935,19 @@ static int mt6370_leds_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to allocate regmap field\n");
 
+	if (!count) {
+		/* Clear the enables before taking software control of ISNK4. */
+		ret = regmap_field_write(priv->fields[F_RGB_EN], 0);
+		if (ret)
+			return dev_err_probe(dev, ret, "Failed to disable current sinks\n");
+
+		ret = regmap_field_write(priv->fields[F_CHGIND_EN], 1);
+		if (ret)
+			return dev_err_probe(dev, ret, "Failed to set CHRIND to SW\n");
+
+		return 0;
+	}
+
 	device_for_each_child_node_scoped(dev, child) {
 		struct mt6370_led *led = priv->leds + i++;
 		struct led_init_data init_data = { .fwnode = child };

base-commit: 811324a0480318c72c662f66b2f895998ded4be7
