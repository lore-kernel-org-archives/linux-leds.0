Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431897;
	b=nBTlJrbgMZZEOJ1Aw50rc0OcqCpoVkAyDpMdvejSg4GJ0korqesP4KOOsXbwCgS29TVY
	 Ik3j78q4tigKqC0yLedFfJRTMjzPZDc6FMjg2dazb+IuYb6w2+w7nMb4zAQndytjrsH8Z
	 fygz1bBDOiS93qNxLTptJd7+ZaN0WJdfrDRrj1BLIjQEwYItod8eBLxCEtXwqYK46XbvF
	 bb8aNz2bz27F1/g4NBbxrKuJmHs9GeU2v5AgYA7R3Nj4Y8gUY9mOJahj11LCClVuVEafj
	 ZYHVCbeOJ4/a4/3ZE9GG/xHicdwJm2IZbvtLyrX7zA05npuBNSksI4hQ9/HbAXjY+cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9NxOPNTQIxvE2eMRd+LDzm7B5Kw7jG3bmhQ0dLcXWV8=;
	b=3SL/jpwjnvnJFhqv+2KIeUApLfuMuZmeR4JTBP24PLLJxqyO0TdfMHSddVLeIy/xwRjb
	 WSXwoeHCWzD+HXdMDbV0AVBKqlehyPEjWKzWgz1ifPvEh4ujX7Fm6847rS5AgvyGLMrg2
	 68dnnEwhXfWZY69ZBiwtpBiPueyY/drfINZfeTmta6oE2fQFUF8Z3S+VeHEJ77Al/FS76
	 Cy8e0JBtkK8Vwd5Ohd8gMj1QQCWNWmlO8RQvTKy4dghz36ija50DFQC+w/i8o0UBp6eB5
	 5niMAGR/VLM1gRGpyAL7+5mnsinjshZ6sJXeyj9Nvn2ptw684TF8Z0uLSi797Q53CQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OCfU/EPd";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20EAB606A337
	for <linux-leds@vger.kernel.org>; Sat,  5 Dec 2026 00:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20EAB606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OCfU/EPd
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso14002115e9.3
        for <linux-leds@vger.kernel.org>; Fri, 04 Dec 2026 16:51:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796431896; x=1797036696; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9NxOPNTQIxvE2eMRd+LDzm7B5Kw7jG3bmhQ0dLcXWV8=;
        b=OCfU/EPdxM2y6uxIApihO4dwIvWIkf14KciS+X3Dru57D385KLe3nxaj/zri+AxrgV
         TCfkpPhIt/iPqOpOO4UkCi54fEA0hXXz+xgoeK96+efXlmURXJysQ4OBObwfHZMcoMze
         WyHuF2OV52fiYhyclP/AwAwF9g+ihwkoP6OOhwOt84ed7duiOanIBl7mrz+ZnaT1kjw5
         ZBWl1ECKiuh8fOv9xeggiq6Sjn2FZtG5zVumPjWGQifBha+qKuXuUwCL7maIhM3JTiOn
         NFQ2qAiRy36t4sKRKxvyKWta1UnGhQQcko/a/w7IBCimy+tIiX92nitcUK8gPoUTd0na
         fxkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431896; x=1797036696;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9NxOPNTQIxvE2eMRd+LDzm7B5Kw7jG3bmhQ0dLcXWV8=;
        b=1DXNU5YdkE6F0xQah0eu5dw3kCxd1s3JhTp4MJWtYMhQXw8aNF6JbHQzoXYVxeG61f
         dG4ztiJmXtnGTkEQDJ0BCnMuWAvARcz22+DJgUL9eSWOIVkh2XApzC2T96mRLf4a7i8g
         2lU9fWq1FPjGThfmF47lqeCTPZdoHPD71LOEz0DZRaN80dIvpeiCoTekL6wtOsTbnuNk
         lpiHEyoKF3n8+HvN5+otH2XxuIk3sgKwyRgST5B18fsIHEAI6OFVg86ognSNkY5/tFXk
         F4QXCSWfuchGei4cRFinnxxgsBgUygFgboo4o49Cpfizk1Vxw+11FRhP8A+qPjhe1g+M
         wMTw==
X-Forwarded-Encrypted: i=1; AL+hErHn34r+iOmSmARh2CVzU7NSx7ccgkDTJZuiO5zUGleJeImaOLzwC+utcLL8W2KFSZGk4aHIPTyg+PXl@vger.kernel.org
X-Gm-Message-State: APuU4Z9cMe2LF8dtM3jNAp6TljqAdEN+XslOA/xMjBnaetOVqCkIJblN
	3hGpM3ZTH/FaNukNEJcD03Hak/c3eoYKwuA4i7YXGKiYyst0ymfWVQGK
X-Gm-Gg: AZFdTZdkoJ8TSYIoq+uQNrXm/Ble8MkYvLyUjMTvq6yKwrApJ3W739hPUFHriepEQbj
	ptQShKu4/UWMqd69aHIs/7zU6RZu63+sKFIijDh11owC/B71J+E33KABWU0dLGSyMMy/ZPVRtCO
	iPBkY7wxQ1wuuC04+o61W8x/CY1MXb41PTCAqZfx64I2VgJI0fCRO8//10bRGTb/M0+ttDR8yMG
	KJuVtqKxr13H1AYBQ7ctZCk7NWdpuPFI2zkylidJoO2XcDJ/SeqGh6SKbPVoseCkfirenOlGqeP
	Lj+NYVM1bf9bIwCT+bDDrgXbAEUhPZCAcWXJKTz/zItxvcDgDCGNyHjdOZf4W9KoyZ/3j3DAEXy
	ug65cwAeY17GtaUjybsAATUQIXr38PVWHZhu9isJDvY6gvLN3BXiE2DWaJ06b53pBkuVVFOVVa7
	1P3Ryf5lgTvoIk5hv7hbGDQKTaDyMrHvfAtDBPW2bqTC8XCMHgW0msPP4dlayOIP2DFMg5q3dLj
	5MCAB7DGoZxtwUbleYWJzp3bA2hE7z5P1CMcqmPJYmTC/rZeu3peH0DA5iqOTocuPfgnP8mxVc4
	jQQ+1HfIMUGpnaBx7wjhis+Pi0zXhsZ04CQlgmYFX2WO+LcWj4Sg7sYa/BpPoumXmD0rHv5tVG9
	XW2/AqHJzt16bp3OKj0VMEh1CGE3+LeaRAC/kqxYR+N5xyQmq1CTBH3CLkiW0LXVJ/0ETaxzbyF
	HgJQQ=
X-Received: by 2002:a05:600c:1da2:b0:4bb:8701:a2df with SMTP id 5b1f17b1804b1-4bbeb895a79mr69866565e9.17.1796431895485;
        Fri, 04 Dec 2026 16:51:35 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::100a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm8901839f8f.41.2026.12.04.16.51.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:51:34 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com
Cc: pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	andreas@kemnade.info,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luka Panio <lukapanio@gmail.com>
Subject: [PATCH v2 3/6] backlight: aw99706: Enable the chip before reading its ID
Date: Sat,  5 Dec 2026 01:51:15 +0100
Message-ID: <20261205005118.884885-4-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205005118.884885-1-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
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

The chip ID is read before the HWEN GPIO is requested, so the check only
passes if the chip was already enabled, e.g. by the bootloader. Request
and assert HWEN first, and de-assert it again if probe fails afterwards
so the chip is not left powered.

Fixes: 147b38a5ad06 ("backlight: aw99706: Add support for Awinic AW99706 backlight")
Signed-off-by: Luka Panio <lukapanio@gmail.com>
---
 drivers/video/backlight/aw99706.c | 33 ++++++++++++++++++++-----------
 1 file changed, 22 insertions(+), 11 deletions(-)

diff --git a/drivers/video/backlight/aw99706.c b/drivers/video/backlight/aw99706.c
index 43f82c83f91a..c6b0d0122ad6 100644
--- a/drivers/video/backlight/aw99706.c
+++ b/drivers/video/backlight/aw99706.c
@@ -389,11 +389,6 @@ static int aw99706_probe(struct i2c_client *client)
 		return dev_err_probe(dev, PTR_ERR(aw->regmap),
 				     "Failed to init regmap\n");
 
-	ret = aw99706_chip_id_read(aw);
-	if (ret != AW99706_ID)
-		return dev_err_probe(dev, -ENODEV,
-				     "Unknown chip id 0x%02x\n", ret);
-
 	aw99706_dt_parse(aw, &props);
 
 	aw->hwen_gpio = devm_gpiod_get(aw->dev, "enable", GPIOD_OUT_LOW);
@@ -401,23 +396,39 @@ static int aw99706_probe(struct i2c_client *client)
 		return dev_err_probe(dev, PTR_ERR(aw->hwen_gpio),
 				     "Failed to get enable gpio\n");
 
+	gpiod_set_value_cansleep(aw->hwen_gpio, 1);
+
+	ret = aw99706_chip_id_read(aw);
+	if (ret != AW99706_ID) {
+		ret = dev_err_probe(dev, -ENODEV, "Unknown chip id 0x%02x\n",
+				    ret);
+		goto err_power_off;
+	}
+
 	ret = aw99706_hw_init(aw);
-	if (ret < 0)
-		return dev_err_probe(dev, ret,
-				     "Failed to initialize the chip\n");
+	if (ret < 0) {
+		dev_err_probe(dev, ret, "Failed to initialize the chip\n");
+		goto err_power_off;
+	}
 
 	props.type = BACKLIGHT_RAW;
 	props.scale = BACKLIGHT_SCALE_LINEAR;
 
 	bl_dev = devm_backlight_device_register(dev, "aw99706-backlight", dev,
 						aw, &aw99706_bl_ops, &props);
-	if (IS_ERR(bl_dev))
-		return dev_err_probe(dev, PTR_ERR(bl_dev),
-				     "Failed to register backlight!\n");
+	if (IS_ERR(bl_dev)) {
+		ret = dev_err_probe(dev, PTR_ERR(bl_dev),
+				    "Failed to register backlight!\n");
+		goto err_power_off;
+	}
 
 	aw->bl_dev = bl_dev;
 
 	return 0;
+
+err_power_off:
+	gpiod_set_value_cansleep(aw->hwen_gpio, 0);
+	return ret;
 }
 
 static void aw99706_remove(struct i2c_client *client)
-- 
2.55.0

