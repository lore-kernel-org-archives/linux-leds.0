Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676009;
	b=lOqMgFRLHgrImUj7sO5GCnDL6+/eJ/jnYbtrWmXZfv9+FOoNfSv/1rqWhu4YyX0vK/v6
	 KnhIWbrhxAoK4LoHVbffupKTo9VFRndxx/Ht2yrXhi0414aD9PX+31kuGnGkhaUSoskvX
	 k9VT5VZ81EzWODs8WAsm9IWaQm5aT+MmaAGgTga/SywsXQMuzUhWzZewocYpCu/BQf/f5
	 W8Ly7VoZZrv5ir1aBNxBZvCtY7BNWr9vPYba64iHaNr0fTx+wmsGuUYEvdZWkMUZ+cNUu
	 qt9Ve1zJ67vInCtSPoojELH6ssosKbRC6R4vpa4/K8Q9VmCk/yhbNgH3rXwOvQ9kUIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LJtI6is9HBgOTxtCWLWWbSnrUz1TNVJf+gAJ0GhmhP0=;
	b=2pJp6CR5Hmr/hgRyc5PO60Z9DFBgSLrR+SaDcwciAubltYnpZV3ri4ITCKiQfmy47Ti6
	 UX8B5ymqLuuCLvLKvGHhW0Jbh7ChpWYfh97R3KOezSEyzk4I2OSJLd8KxfNp0qO9d7Rxz
	 Qnh+APiTjo6n3dFViFdEq22wG9UMEXNNXm4mb3iBXFlFhlfqOA1Kf61Qsr0qVqM4Y4JVv
	 I9hoy7qQlOb42VPbZJxPyoZHwQl/BRngMjZNjt/Wm6yg28aSdqVmScTWPONUMjP4x6FGr
	 QZXrE3a2SYneLCed0fTLDB4+2SJyxMfBV66VHDIdj825nZge7dq97S1LdZrZZH8cSuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q84KLdVb;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ACE1606A331
	for <linux-leds@vger.kernel.org>; Sat, 19 Dec 2026 10:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ACE1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q84KLdVb
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so1574836a91.2
        for <linux-leds@vger.kernel.org>; Sat, 19 Dec 2026 02:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676009; x=1798280809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LJtI6is9HBgOTxtCWLWWbSnrUz1TNVJf+gAJ0GhmhP0=;
        b=q84KLdVbHJxuf0Uwlyk20f/wXeGQXFGjQFJU7V8XY8B440fJ8HBNJwYsac+iFbtzor
         GHJZqPVWAGV53P2LF5zC+iDReJmnAzg/YlqewyAj6oz1RpieThdFALiDCfHSwEItfwTX
         1P+J9EGfHhEscBhV9ib71np8BuMH3XwxAkhWuxUwO6rOn1Q2oQ+Dsmgnc7ge4GDy97WN
         pemGapK9XUb3AUHnO7vwHn79N3c/VgmmZHhGri4XYxaFR9Iki26vJuisiYK++VD+Hpii
         nh6284Pwp6cOAxJU7Lj0E15D+HOZGmQiOfzu/27OOqQ3yYwp7EQp1y2irru5Npj0981K
         JMnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676009; x=1798280809;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LJtI6is9HBgOTxtCWLWWbSnrUz1TNVJf+gAJ0GhmhP0=;
        b=nJfiJO6dGvncieygdNJ7V1bOA00wM51nymfmrHerfBh0F/6KPlmDMoCjlS9Xdk020n
         dUUIfOguRcwsMFBhe4O7HozaqFLKYEdA18l8JIvAUUl3Ly52FL0AmDhEvwYIb4DHDB+d
         WYaArZ/2hI7zG461MY90HGytn6I8wZkVfZ0GTfsPAVvyPiyGOX8izjnNWkvhX7jRBCZ5
         LyQQrXLWWJNMDx9aBtyt8eG1iYaPcuB2DC5Y0FrbvNon5XQ6zLZPS/PkKss8JfQj6hFQ
         6+jwIetxw+AjoNFCkoPY9LGeX7MDfAtKo5JtfzbH7Rt59T1sZ4hvGo+CmUOtPf+3QM9F
         VfEA==
X-Gm-Message-State: AB4q+uHg/9U+pTqlUXQZfSXHGYhAy/IA4iUCgP3CDuwrzy3KxERohs60
	EHONvdAXSHjAwVSybz/CNJ+LhGEScBMyMSLZ96Qu48AOkI2BMyptihmV6Gh1Zdltq5f3iw==
X-Gm-Gg: AZFdTZdN4uKCCOJ6Bwecff5WCqrdcZSdtWsNpmTq00Lf7bRXObGu8nUHvV4v4LZww5o
	0DP+JfQr6CpikKZkXcHgXioRmlHTV81jeozr08cWZp+tsIZN5DOvRw9uD2FY6DguifvwKiE4URA
	OPw/DkmmxvYmiv3f9a1kNboB0pLMgOxUfrtlp11VvV+N3SP4iidBD03PEyH6FOmLO3ihL3MiUpJ
	DToujeyShTpWZxYmCBoTvpJF7jW425jbO2KBGso4TxhF7QdQ8pkA+Z4Z9oRUKzjJylMFt3hXPmW
	7L/gBME4ADB+tsrmIK8GeuFmNeaqKBAOVVJH74/lqJqtCPTnNtObhhrDqfJV56AosZOzj64VJtp
	DmiexU0oH5ca6Ot1SfxdwKMKxMuQE+Td3v9oUc7I+DL4w/d5HIKejKXqXlDgSDOP4hdl3UY7rHJ
	0UisUGEfCBzGrJx9we+FozU49+yjq0LI37ntCNsZASPnwoTfjUUuHcp50sQ6NHLaDpjxEkXw86U
	BbyvikPhJPJ2rPVZWz3PQ1rc5MaZlbrEoAyNPWRLwkssBD9Kii3N5JWZ5GocwtzbampN2lSKslk
	rRqx4CCiMkbKso/bULgnfM/jQDcVpdigfchdnIbbCNLdYjnNvhxoRO1tnc2R9pRSU1+a7Z0RBDv
	Uj9kj1EcR/4PoelEkEnqEIb6RPqnSeEU2gtDDjgfb67U+HipG8hmrTTKA8J3TynjyUjGcrNMf9D
	vBS/dPCChWTUhs1XrrcGnF
X-Received: by 2002:a17:90b:5907:b0:3b9:bf0f:8c12 with SMTP id 98e67ed59e1d1-3b9bf0fa35bmr489786a91.17.1797676008760;
        Sat, 19 Dec 2026 02:26:48 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm2313673a91.1.2026.12.19.02.26.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:26:47 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v2 3/4] leds: is31fl32xx: Move pwm frequency setting to init_regs()
Date: Sat, 19 Dec 2026 18:26:31 +0800
Message-ID: <20261219102632.120327-4-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219102632.120327-1-jerrysteve1101@gmail.com>
References: <20261219102632.120327-1-jerrysteve1101@gmail.com>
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

commit a18983b95a61 ("leds: is31f132xx: Add support for is31fl3293")
swapped the order of is31fl32xx_parse_dt() and is31fl32xx_init_regs().

This causes the PWM frequency configuration programmed in
is31fl32xx_parse_dt() to be overwritten by the register reset
operation performed in is31fl32xx_init_regs().

Move the PWM frequency setting logic from is31fl32xx_parse_dt() to
is31fl32xx_init_regs() and separates device tree parsing from hardware
initialization.

Fixes: a18983b95a61 ("leds: is31f132xx: Add support for is31fl3293")
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/leds/leds-is31fl32xx.c | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/drivers/leds/leds-is31fl32xx.c b/drivers/leds/leds-is31fl32xx.c
index 934028925cbb..d031a86c66f3 100644
--- a/drivers/leds/leds-is31fl32xx.c
+++ b/drivers/leds/leds-is31fl32xx.c
@@ -61,6 +61,7 @@ struct is31fl32xx_priv {
 	const struct is31fl32xx_chipdef *cdef;
 	struct i2c_client *client;
 	unsigned int num_leds;
+	bool pwm_22khz;
 	struct is31fl32xx_led_data leds[];
 };
 
@@ -353,6 +354,13 @@ static int is31fl32xx_init_regs(struct is31fl32xx_priv *priv)
 	if (ret)
 		return ret;
 
+	if ((cdef->output_frequency_setting_reg != IS31FL32XX_REG_NONE) && priv->pwm_22khz) {
+		ret = is31fl32xx_write(priv, cdef->output_frequency_setting_reg,
+				       IS31FL32XX_PWM_FREQUENCY_22KHZ);
+		if (ret)
+			return ret;
+	}
+
 	/*
 	 * Set enable bit for all channels.
 	 * We will control state with PWM registers alone.
@@ -427,20 +435,9 @@ static struct is31fl32xx_led_data *is31fl32xx_find_led_data(
 static int is31fl32xx_parse_dt(struct device *dev,
 			       struct is31fl32xx_priv *priv)
 {
-	const struct is31fl32xx_chipdef *cdef = priv->cdef;
 	int ret = 0;
 
-	if ((cdef->output_frequency_setting_reg != IS31FL32XX_REG_NONE) &&
-	    device_property_read_bool(dev, "issi,22khz-pwm")) {
-
-		ret = is31fl32xx_write(priv, cdef->output_frequency_setting_reg,
-				       IS31FL32XX_PWM_FREQUENCY_22KHZ);
-
-		if (ret) {
-			dev_err(dev, "Failed to write output PWM frequency register\n");
-			return ret;
-		}
-	}
+	priv->pwm_22khz = device_property_read_bool(dev, "issi,22khz-pwm");
 
 	device_for_each_child_node_scoped(dev, child) {
 		struct led_init_data init_data = {};
-- 
2.56.1

