Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365020;
	b=RVqW1TfALf5Z23Ber4N7wROZYNq4gtce5NBemG/tfgSZuGp4BQQuUh+tQjpFukcHAFdr
	 tpQ+9C3sXGNuaL5DEM3Yi4t85RJYsnOBQAtXyWUHhpMknlw9RnkdOy9pwe0CeLZI4Kon+
	 fqXOo1zDm/oJqmlDXdUreYT32Oowj7RPCWKwD8zKMW8YOC7/5jV1SRhv9ejmH6L4jQGUo
	 N2YO+4z+voh3CAiFChWmxCAiTGF5M2GUODKnW5JO6nzhZBrVnwFL0iZ3JOyrMLTm8PdGZ
	 I07HHRpHEPMYDlvdUBSt2Kf0gI6CIGDLSHSJzxmA/rBCHVMXcRk6Fw2YukVQHZBxpww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zhIXIYYbQbzVvYA1NZGd/UmPPibYnsS/1HbSLpiIdRo=;
	b=h6H0ucz3+tj60rNqv2ARsxJYR382aFZgfHyiUe09+plGMj0l7h/TKRde4ioLN8aWIoyj
	 0we+y5HkqPQ4jCrZyEb3DPJ0FmmviBwqgcI6RlJOmJ4edlA0EsqbIzqObyLizU13q/I3E
	 RSbk0MGmV1WykkhMfCiX22ORz3rnphhIgecEeWLTYViVDjPueUGo31+IxcNVW1JLpcSBW
	 OmCM95rlBrk82MwLmrkHtgYcFW7qR4nvTo+eChVl0Xa3DymrfqdWf06rmPefhcAlm9GOt
	 VATo6IrFDF13qY1sXQJqa0HXgV1pkJHOi8/3jVrZzRPAwQY6e9LVjRD8yQ/PXnyLA5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=locYbASi;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A0A606A32C
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 06:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4A0A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=locYbASi
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c378567fefso328344e87.2
        for <linux-leds@vger.kernel.org>; Thu, 03 Dec 2026 22:16:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796365018; x=1796969818; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zhIXIYYbQbzVvYA1NZGd/UmPPibYnsS/1HbSLpiIdRo=;
        b=locYbASiG/AKAaRNlzg5avWIbSyv4KmR8wV71HvTs3LU7jvbbSjvY6WK8p2R+T/LId
         wFXTjb1iWGmFom2ItNEPnKnqE3fkQFkBuWk7hrfbIa0u5QRZl24oiE58+4pWfMk+lEx6
         1+XYVuZGKX9YczduaA9AKkQojliT7DEKiiI/K0Yezwxogs9/N8Ephqpnh3TU6iAl0jdV
         n/IGcvT/WgdvFpf98vAhr93gUhe6BvabMFhkQEj+7rYzgQBwWSmrGw055BJfCKSm7pgk
         jRq2uQcPqYhES/9XxeCZKO7qvVJBVBsz3XeIB6aMP7WJAeqyIVYR9daOYM3NRCHVV29Z
         Z0Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365018; x=1796969818;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zhIXIYYbQbzVvYA1NZGd/UmPPibYnsS/1HbSLpiIdRo=;
        b=Ykux3rW6sjgNeefzXWpJriJc3IC7zLQIxO5ZgfMcR1r15YdizS2efpd3GP11rSRhEh
         NXyPFfoe8j69/bu4MSbVSrrqF2YWFcspwnnaaZlpeCBDI6rI1aOlbwSrog51Wp/Vdb0l
         GFb1xercAA0yitDT/8jreeUOyJkm4xv5IrPDKhJz04bfz5shKtGozYemLVxaeGsKjkLx
         CkOp/6CschcpGMWKB6LOfQ5XhaLorDDoKGsr3cAXbXg8B1n5B/zP1BhBMI/7Hl08h+gQ
         eN2MgJsmMHReJ7ZZ4mUwStnw/cxZVF6+xewPRS34KkmD4ii2u4y6ENSZkyfI3bQWhhoI
         jRCg==
X-Gm-Message-State: APuU4Z8Ym15J8HwyTAtKutAFz1BnmcxPruZ7umA4bDFx2aSXNek6mrDu
	hLIZBszn9E68lYNw7VWw/IlAubZPaZIivVbwYtpQjjFYI2ASxEwbFdEy
X-Gm-Gg: AZFdTZd+CpD9EW77c1nufRdvFZoPzeBAvGW501yCiU37hOX9NrLvigNPFnCRzJ/NQ07
	AhMCwEav3r6COCiG+feaKfR1N8d/m8TJ/kgfkG/GeLNb2YjYjAh9ofKkMy9BKTlK2gngEqgRHqX
	tf9+zicaWzLPTWshi6ezoaFsasUxmOw6WiB/MsxiniZm4+2QH+bGVNforIfcPhQIK4G55VePKq2
	eQE32kOjgUhQu2s6fYIkcLm8mrzSFtS9cI+Q31LNaWV+2mpWwJTJjsZINY1uuOfWb6CmnlHM5nR
	oEYwc6Kk9DEv8f3qRzbYymqVgLM4AmqhNixDeP93VdP3CHnUuGXGlqwFd46q83dDHXYQNaYFAq5
	4avgRwni4WxiPi27CzA23vvCNe5iFNyhTJCEU4Uw41Xr1wY5LlZErDzMvoQztQVNeh8oqG6HYyu
	fYYD1yg2v/hVwKBuGhTxcXD5y1Uu9S3Q4elz3U59yLK3Px/hXDJI5Ssgyn/2UX9kDa0lk82t+rv
	CP3P78qVSoV1gb7eY0WMWk+BDYkgFTftns6PBx7BNxg/4UFWuV6hBRwc+w3ZVwR1gsZXngP1Ola
	SfR59YL52s5AW8hcCiKPXi1JA8jXQbwwG4MLBfkQvAQ2HiYLl+NVsYDAQz3ihhgTiM6g4Hw0Hi2
	2q5gNBnzzlA==
X-Received: by 2002:a05:6512:6c3:b0:5be:4754:2297 with SMTP id 2adb3069b0e04-5c3861b6fffmr215073e87.58.1796365017798;
        Thu, 03 Dec 2026 22:16:57 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a91aa8sm358569e87.61.2026.12.03.22.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:16:56 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] leds: lm3533: Clean up probe and use managed helpers
Date: Fri,  4 Dec 2026 08:16:41 +0200
Message-ID: <20261204061642.40608-2-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204061642.40608-1-clamor95@gmail.com>
References: <20261204061642.40608-1-clamor95@gmail.com>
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

Clean up the lm3533 LED driver probe and remove routines by adopting
managed device helpers and modernizing error handling:

- Introduce a local `struct device *dev` variable to clean up repeated
  `&pdev->dev` references.
- Use `dev_err_probe()` for cleaner error handling on invalid IDs and
  LED class registration failures.
- Switch to `devm_led_classdev_register()` to automatically handle LED
  class device unregistration, removing the need for manual cleanup in
  error paths and the `remove` hook.
- Remove redundant `dev_dbg()` statements and cleanup unused cleanup
  labels.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/leds/leds-lm3533.c | 58 +++++++++++++++-----------------------
 1 file changed, 22 insertions(+), 36 deletions(-)

diff --git a/drivers/leds/leds-lm3533.c b/drivers/leds/leds-lm3533.c
index d5997cbd88dfc..25b2a9225af9e 100644
--- a/drivers/leds/leds-lm3533.c
+++ b/drivers/leds/leds-lm3533.c
@@ -631,24 +631,26 @@ static int lm3533_led_setup(struct lm3533_led *led)
 	return lm3533_ctrlbank_set_pwm(&led->cb, led->pwm);
 }
 
+static void lm3533_disable_ctrlbank(void *cb)
+{
+	lm3533_ctrlbank_disable(cb);
+}
+
 static int lm3533_led_probe(struct platform_device *pdev)
 {
+	struct device *dev = &pdev->dev;
 	struct lm3533 *lm3533;
 	struct lm3533_led *led;
 	int ret;
 
-	dev_dbg(&pdev->dev, "%s\n", __func__);
-
-	lm3533 = dev_get_drvdata(pdev->dev.parent);
+	lm3533 = dev_get_drvdata(dev->parent);
 	if (!lm3533)
 		return -EINVAL;
 
-	if (pdev->id < 0 || pdev->id >= LM3533_LVCTRLBANK_COUNT) {
-		dev_err(&pdev->dev, "illegal LED id %d\n", pdev->id);
-		return -EINVAL;
-	}
+	if (pdev->id < 0 || pdev->id >= LM3533_LVCTRLBANK_COUNT)
+		return dev_err_probe(dev, -EINVAL, "Illegal LED id %d\n", pdev->id);
 
-	led = devm_kzalloc_obj(&pdev->dev, *led);
+	led = devm_kzalloc_obj(dev, *led);
 	if (!led)
 		return -ENOMEM;
 
@@ -662,14 +664,12 @@ static int lm3533_led_probe(struct platform_device *pdev)
 	led->cdev.groups = lm3533_led_attribute_groups;
 	led->id = pdev->id;
 
-	led->cdev.name = devm_kasprintf(&pdev->dev, GFP_KERNEL, "%s-%d",
-					pdev->name, led->id);
+	led->cdev.name = devm_kasprintf(dev, GFP_KERNEL, "%s-%d", pdev->name, led->id);
 	if (!led->cdev.name)
 		return -ENOMEM;
 
 	led->cdev.default_trigger = "none";
-	device_property_read_string(&pdev->dev, "linux,default-trigger",
-				    &led->cdev.default_trigger);
+	device_property_read_string(dev, "linux,default-trigger", &led->cdev.default_trigger);
 
 	mutex_init(&led->mutex);
 
@@ -683,14 +683,6 @@ static int lm3533_led_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, led);
 
-	ret = led_classdev_register(&pdev->dev, &led->cdev);
-	if (ret) {
-		dev_err(&pdev->dev, "failed to register LED %d\n", pdev->id);
-		return ret;
-	}
-
-	led->cb.dev = led->cdev.dev;
-
 	device_property_read_u32(&pdev->dev, "led-max-microamp",
 				 &led->max_current);
 	led->max_current = clamp(led->max_current, LM3533_MAX_CURRENT_MIN,
@@ -700,28 +692,23 @@ static int lm3533_led_probe(struct platform_device *pdev)
 
 	ret = lm3533_led_setup(led);
 	if (ret)
-		goto err_deregister;
+		return ret;
 
 	ret = lm3533_ctrlbank_enable(&led->cb);
 	if (ret)
-		goto err_deregister;
-
-	return 0;
-
-err_deregister:
-	led_classdev_unregister(&led->cdev);
+		return ret;
 
-	return ret;
-}
+	ret = devm_add_action_or_reset(dev, lm3533_disable_ctrlbank, &led->cb);
+	if (ret)
+		return ret;
 
-static void lm3533_led_remove(struct platform_device *pdev)
-{
-	struct lm3533_led *led = platform_get_drvdata(pdev);
+	ret = devm_led_classdev_register(dev, &led->cdev);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to register LED %d\n", pdev->id);
 
-	dev_dbg(&pdev->dev, "%s\n", __func__);
+	led->cb.dev = led->cdev.dev;
 
-	lm3533_ctrlbank_disable(&led->cb);
-	led_classdev_unregister(&led->cdev);
+	return 0;
 }
 
 static void lm3533_led_shutdown(struct platform_device *pdev)
@@ -747,7 +734,6 @@ static struct platform_driver lm3533_led_driver = {
 		.of_match_table = lm3533_led_match_table,
 	},
 	.probe		= lm3533_led_probe,
-	.remove		= lm3533_led_remove,
 	.shutdown	= lm3533_led_shutdown,
 };
 module_platform_driver(lm3533_led_driver);
-- 
2.53.0

