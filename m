Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944053;
	b=2+dL2bmlmEuywg1dcvVgc5HLuCejfFNWEIsYVBQKQ1d7bIyuRGrwvaRvInZqs87tpsK0
	 7zA1a8Ygp65mjSWp8C9sj8r/5tIvGmGSfcGbGvbC6qBqysnjg56fUMk4WN9mXmbSq3oju
	 yBghji1C54jz6tXsuK5pECfQ82P05YJT/bJxVeIaTBRHyBI28ZqQsvD2ja2cfhO+ZsNse
	 kAT+biooMj+XFO+gs0aXZb2szDvokaOQgcFHH9N1JKhv+Z1SjlKqQpgOCcVO+YjrxAcpw
	 gFUiFprVzoqoe3UJwQ8p69tSBfSW8+tTDCdn7lpeFDxyb9yj3Ge5egWNLALZVKD2XHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ABYNGy3Wzr99Qdu+ZzDpXy0SAtCkZTusrRGHW4IVfE8=;
	b=1C3gAFgxN8QKYU+S2LHrsitTZIagPNT2jaYhTPYaExR9OkkjBeiGWbQHT3+PIGrqJezl
	 wrrQZX8NN3TT3OSFN3V6XOiTuyVSQKipreo8HW3w78rfBb7zYjPjz2SrV5eoi5q6uLLQy
	 yiJ6hKg6ocohPEQW/VI+vE+8PmrTHw4OG0kedQ5gN3W9Jm8GNXNhghZfDCYtnp3FcoGXN
	 3jRWYPWCUnJE1f2EWkNzsEu67el/T2DPsh3NXm9XxOWZ9SQIUjKNBhkdtogu9fnzrHI6t
	 atZca2Qm2xxR0myXpBw0sLgk/X987jTv7Wqt2o9z4SGtLBGq7mBsVKuJF5UW1bTydZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A1+o80dF;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A63606A323
	for <linux-leds@vger.kernel.org>; Sun, 29 Nov 2026 09:20:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9A63606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A1+o80dF
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso72404915e9.0
        for <linux-leds@vger.kernel.org>; Sun, 29 Nov 2026 01:20:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795944051; x=1796548851; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ABYNGy3Wzr99Qdu+ZzDpXy0SAtCkZTusrRGHW4IVfE8=;
        b=A1+o80dF0vKBH8qPis350arv35+FOsln7esv1Y9kmguDZgUC54SEBaBK9DXFH9fkhS
         hqyn40iljjYZtje8qpAE6WNEw7ZTjSbdwhT0f2wdff9jJqJ0ndhBOpwl88LrxQxs1Bnr
         kj/LSaQapIPUYxpYqh4O6uh3UYxGhXZehbLOUxv0qQZ/gc66FCmdYZC0DBoUxaFeBfmX
         ZrvnDmxHbYJZh0WT0+d8oaktOgpBQcuOiZG9JAtiU/c/Gxpqwuw+Jl/O+WD6qVZeem1q
         jOPnzqY8G4ERnUZuwy+nUHTKvKKZNKXN5Uv3MGSaAMynbSFRpks4rcBec7BendAPZ/A8
         K6Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944051; x=1796548851;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ABYNGy3Wzr99Qdu+ZzDpXy0SAtCkZTusrRGHW4IVfE8=;
        b=xOt2hIHQhaiIi0fg/BD2+pMQCkcOlV3ugVw97EyaL/5HXNg2u5r9zPUzdmv8UUgkNs
         dKgKxGuiLytG7wXJo6Z4i7ZBdMZkdqtfNEt3IW3EF2UdglGT8gw0ynn6vQSM/SuGn26n
         OkxbiwYcuSuBM4UeTKUHNDMPyNQU95A0LE41prjB+6Lr/BitKsuSz9bRgVGmt7zJSP8e
         HoxkzI2Gioau04WIJ0/6X3E47lUNQt9bQP/HsjSNkZbg+wzu5BzC4iS+rTbzF6J7HGLn
         bqu2AH3gDGkNBOjXCf8koiubYDIWsVEvIaeqxLjkBTK2P0gs7JBpnIBUOXT5a8BNor/S
         Nk+Q==
X-Forwarded-Encrypted: i=1; AL+hErE60tUtsqAUnTQ1hYAGbM5amfkZBbLSb3cdoZ3GoE0dqm9oSP5xdw0hb07LwefUtdidf7EJiap7KRpr@vger.kernel.org
X-Gm-Message-State: APuU4Z+wyrV1BkB+o5Lg27aWrNohCBGPSD0ZQQwsMtmoWyaNAF671xbA
	eYVmafQFzbAMq3B3cgTxH/HfW60qTzMd3xx5B1SBF4SIdBtLAXwJW0kSvn7uIIH2
X-Gm-Gg: AZFdTZeAT3C6NxtLRQEthZDBmAaeHYtqcDwVM1AQy4H2YlaFFrmeBRBP+g4irRtvlG0
	yFevKqj5m7c1FnD5Xg/heax7qZFAQ3Qy5eNxqVi/AKdkiPeml7XL+rHUitcMHtuO+sqOY6QjIvM
	iIWlQzNS1s8PQaUNxheZkNNST6tbSpECoduf9wCZjxxIbzEg8coiKyGqerFt5qrkoS66FLQwnJS
	igVVlREpscGxk8NX8EPcozDaw7umHSFySCOD7N35g9CcNR4sphRsF/mVSw+tV6E5PgwxGRBZYCL
	fgDRs21oDzkPxcsB/NA4gLWPbW66e29uFoK3RpUfAWbhAlGBeTwUMQMk+KwfHQqsO7Xw5ZmC434
	qGdgnv6DzaYHJvAXIWvKAgof4D1vbb+aNTmCFXAWaOLXdaF4V3Jv5uUNHj8BUYmbgbwsiojS5Cp
	4B7JuUKIqVXtojEuIgVnUy2SYomK5vueI+/WU4jxAN3InQeY54lm60kCSykqDfJxYOp9UZ6iF1N
	Dq/B0x4x/LV0jtlBRVgqE2Rycf7co40BTFa4wfOocBkHsQobSqVx5xVmsQ/hZhBfPX/3M/eGTG8
	qeYIW4JJuTR6rCeBtg==
X-Received: by 2002:a05:600c:4514:b0:4bb:6823:3d3c with SMTP id 5b1f17b1804b1-4bb888169d0mr646389395e9.20.1795944050959;
        Sun, 29 Nov 2026 01:20:50 -0800 (PST)
Received: from averion.play.pl ([2a02:a313:21ec:9380::3e2b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849e598sm837877375e9.8.2026.11.29.01.20.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:20:50 -0800 (PST)
From: Daniil Demakov <t3127430@gmail.com>
To: lee@kernel.org
Cc: pavel@kernel.org,
	griffin@kroah.com,
	linux-leds@vger.kernel.org,
	Daniil Demakov <t3127430@gmail.com>
Subject: [PATCH] leds: tps6105x: add brightness_get callback
Date: Sun, 29 Nov 2026 09:20:17 +0000
Message-ID: <20261129092017.41185-1-t3127430@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Read the torch current setting from the hardware register when the LED

core requests the current brightness. Keep the reported brightness in

sync with the device state.

Signed-off-by: Daniil Demakov <t3127430@gmail.com>
---
 drivers/leds/leds-tps6105x.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/leds/leds-tps6105x.c b/drivers/leds/leds-tps6105x.c
index 71418fc28cd6..ea62b37efe33 100644
--- a/drivers/leds/leds-tps6105x.c
+++ b/drivers/leds/leds-tps6105x.c
@@ -33,6 +33,22 @@ static int tps6105x_brightness_set(struct led_classdev *cdev,
 				  brightness << TPS6105X_REG0_TORCHC_SHIFT);
 }
 
+static enum led_brightness tps6105x_brightness_get(struct led_classdev *cdev)
+{
+	struct tps6105x_priv *priv = container_of(cdev, struct tps6105x_priv,
+							cdev);
+	unsigned int reg;
+	int ret;
+
+	ret = regmap_read(priv->regmap, TPS6105X_REG_0, &reg);
+
+	if (ret)
+		return ret;
+
+	return (reg & TPS6105X_REG0_TORCHC_MASK) >>
+		TPS6105X_REG0_TORCHC_SHIFT;
+}
+
 static int tps6105x_led_probe(struct platform_device *pdev)
 {
 	struct tps6105x *tps6105x = dev_get_platdata(&pdev->dev);
@@ -58,6 +74,7 @@ static int tps6105x_led_probe(struct platform_device *pdev)
 		return ret;
 	priv->regmap = tps6105x->regmap;
 	priv->cdev.brightness_set_blocking = tps6105x_brightness_set;
+	priv->cdev.brightness_get = tps6105x_brightness_get;
 	priv->cdev.max_brightness = 7;
 	init_data.devicename = "tps6105x";
 	init_data.default_label = ":torch";
-- 
2.56.1

