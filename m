Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400138;
	b=GJMVfqkSbIOPUqGqN2xIuwNHOUnJvUusjRZDN6hJNYX7tDiu3j8i3h9o1VlautWoighL
	 5NLRtZnZBVRHYigPzIEiZufjHw/A51RG8r42eaeQ0Y7jY9GTazFcC6eOa/RmYSqggqKgJ
	 szqoGfXVNgLIuBw7n5OSgMyNmvU/bF78yNMF1s+gmcvWHagXJOSF1TTrLuDVNE0oSg55G
	 34PhM0lUV4NxTWq+5d3EAHXL5Gw7BF7j7hFrag5RWG3gagAhlji5VFZ4xjwY6FJkUztnx
	 zIThd8uNVsTbSdIc8+t2KVsfVHRKGuW0qw/5GLomVIDb6OpendD4SVei0Vf/kyAbTtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400138;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O33g25qtSJUVw+rvAQvj8jBxrhSe0iuHUMjaPVZAVVU=;
	b=xQq6I3RkKhwd024hcMPhx0eLc9jBHzTSKPj5Bagt1IWqDW56XzzSalm0Q+MkXdwjVQ+v
	 90N+B0kVHjUSpvxUK1UaszHwG8CVvfgE+ripEYbdPBZJfzTy7O+R8jYWCXwZzpUiPkyBa
	 m0MIcN8b2plmXUxjUdxz2KHjfQRqLTzPqQSrpauwq+sW+5gyDQ3CsTscVE62ZX8URo1M1
	 cWTf6GxCQgFARK69nDESt+euPp2GjufvSF0Ry4lw1iaJf7CG5HfsIf5S1ROyk2pux1WbE
	 1BvCPHIOCiP03PqiMWBtmNb+0MSnwvseMyr1Yd6luK/g+m5bAwOwdU9SM2GOxjlEwng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=OKpiGGJa;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E82A4606A329
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 05:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E82A4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=OKpiGGJa
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id B4B133FC9F
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 05:48:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797400136;
	bh=O33g25qtSJUVw+rvAQvj8jBxrhSe0iuHUMjaPVZAVVU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version;
	b=OKpiGGJafSg7deDduRl9u2KPX0ZgGbs/77nD5gZVJtPBK8Np4j79G6FyVcFp4PkQp
	 SQDI0wHd9yhez3W4QG1PPr7hDfjyqNNnLNJ0fJg1cT3FY1igMWfZLyIS9I08MpSSKf
	 So1wV6DiRPELK+QOxdTboBD4JwkQT/fxw/mDi6Lt6TAniWyhLXAle767PmQWh7mqZ8
	 e+wzsnHsPvJuuKxqEfGB+jcLS1DPNNvj4m6Iuw76PbTRDngxSqYLRrDCJmescFIgd8
	 qvGSi6SpI5ONssev1Zjrl2/zLyx7LuW4PQdUqGpIK5mB6YBsmJvWT3yFXZteietLa/
	 U6grl5+sdvff0KXrWjJq7+Q2UGYFCS70/+rBhMMYLD5WGLz/YyL5B/MzfPKLKIIyYf
	 4P7lEuzWo00bLhQSvFqPC+wknDq8DH+Wq0O1SbpnUbRfaDamHqxtrEaSOO9Sf6p1+y
	 z9yByL/Q6wuUJD+gHVXAvrzBmV8i+6ud/y9O5C2UjBLs8h3xZoQSE1bi/TOqpji8n3
	 zg5w/9S8GgztLxS1I3nUiokhpc9mz69AqREFcwVCln229RbJLHiXMQfQEyXmOCiLYp
	 gonACvMcxvrMDoodBrvWkZsyhd+SVvHNQ2YfkiWiCB/JJXwN60SpUhGuHs7icTRKmD
	 O+nEnz46AiHZvpsWq7J7N4WE=
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0a5868265so17183115ad.1
        for <linux-leds@vger.kernel.org>; Tue, 15 Dec 2026 21:48:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400135; x=1798004935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O33g25qtSJUVw+rvAQvj8jBxrhSe0iuHUMjaPVZAVVU=;
        b=ditkLQ7dnxLFtv5hWjp3JsAnxDG6Fo16X9NU31PzQl2zUmuDKb1JcHnAdIhopLoAbY
         r1cu4SiGM8UZ43tM4qCXTLY8HJEUqPsUdpe7/HpbP3k1G+2yYI4qV8nAJUrQ1FQeLoS0
         LXVZHTX0rpz+Z1wKunwp7AlxDPNpGOESFClho2J48n4ohUIufRlaY0bQ5tC0dQQhLoy2
         O+YyMo8EVc5dE2zHPjpQAvcX3TZjgaSrW6T0poibd5lO1tTAUOIOT1Juw/wGCH6HEZk6
         7tmK3zH9DuoPMOOlrk+LOQ2H/Apefzn++LP3oTFPupV2RKADq7VnlWGArY08YWP+L/WG
         3/0g==
X-Forwarded-Encrypted: i=1; AL+hErH8XEXWeDdY5ezqg31l1qp9amzH/39ozwcbQAYJAwtm5NVJuu5c5zyoKJnm3tInNvY/tAmV6ufSo74d@vger.kernel.org
X-Gm-Message-State: AB4q+uGv9FqYipLpQHS2f0orPgjU1SQPk6ocivzQTRxJXGBKmA/iEqRv
	5+Cx7tu7JbJ2MITSg8gfNnNSh+7pQAdoZuVWBRkQ7t/NwhSfnmx0/8BUGmv75kFCqkXZZH5FeXv
	aMkW4AWsx/tEGcrxHN1PWeIDnHbIvGZYYDwBYWTNADkzP+x0eSw9KdIX/Nbg/wB6z7w0Wq0yc7K
	dhgRY=
X-Gm-Gg: AZFdTZfYeF/8dhFSlenWgjAPD/MBh+SoS+rJY2MXIDg+PWvKhN2w/MbQrimCaGHLLI6
	7S2NhcTCg5Ns7raD7SleLz0x28TvsP856toIZfjMOINK0i9mPZ82QDPwN1Tp4ioQCFgiqQ4hJk3
	9EKvgUm4mi0DTY5LKYCiSfd/LI8JDa8+eYEv6/dOM7+Un12e1BIXATeoQW2YfbktRTV/py0juOd
	l7VNViq1fSFw0jsOP0TuTaM4p/L57VxSxGkHC6yHaxyL7kTgGi/hrwlrkIxcc5cgi/gJK5qMVrX
	e8JaprCNWbOAC9EoRxWF6G+W6gZ26h947hsSlo5g8L97uJ7yhLTjuZXbgDKZYQ/pEhtmAroAoB5
	EDxEf3TXOa/y6hnqfmICl9Ds46imkD2Zr4I6BGxO+S3e0JnpSQ7KYMlEMU7gFVj0sI6rWLdkTLH
	wVjSgBKqxvJUdxDTm6tJouuCLXD4yl
X-Received: by 2002:a17:902:cf4c:b0:2f0:436d:bdc1 with SMTP id d9443c01a7336-2f51f2945e9mr13072085ad.33.1797400135179;
        Tue, 15 Dec 2026 21:48:55 -0800 (PST)
X-Received: by 2002:a17:902:cf4c:b0:2f0:436d:bdc1 with SMTP id d9443c01a7336-2f51f2945e9mr13071875ad.33.1797400134513;
        Tue, 15 Dec 2026 21:48:54 -0800 (PST)
Received: from localhost.localdomain ([2001:67c:1560:8007::aac:c1a2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f51ba87aa0sm13409145ad.76.2026.12.15.21.48.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:48:54 -0800 (PST)
From: Chris Chiu <chris.chiu@canonical.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	Chris Chiu <chris.chiu@canonical.com>
Subject: [PATCH v4 2/3] ASoC: rt712-sdca: set the GPIO output level before the direction
Date: Wed, 16 Dec 2026 13:47:11 +0800
Message-ID: <20261216054712.178992-3-chris.chiu@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216054712.178992-1-chris.chiu@canonical.com>
References: <20261216054712.178992-1-chris.chiu@canonical.com>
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

rt712_sdca_gpio_request() enables the pin and switches it to an output
before the caller has chosen the output level, and
rt712_sdca_gpio_direction_out() does the same before writing the level.
After a reset the level register is 0, so a pin driving an active-low
load is briefly driven low (load on) while it is being set up.

The chip only supports outputs, so a pin is only useful once
direction_output() has been called. Drop the request() callback and do
the pin setup there instead, in an order that never drives an unset
level: program the output level first, then enable the pin and make it
an output last.

Since the pins are inputs after a reset, also implement get_direction()
so that gpiolib knows the real direction of a line that is requested
without setting it. It does not access the codec before it is
initialized, where the pins are inputs.

Fixes: e845b86c58e8 ("ASoC: rt712: add GPIOs for LED control")
Signed-off-by: Chris Chiu <chris.chiu@canonical.com>
---
v3 -> v4:
 - Add the Fixes tag
 - Drop request() and enable the pin in direction_output()
 - Add get_direction(); it does not access the codec before it is
   initialized

v3:
 - New patch, split out of the LED patch

 sound/soc/codecs/rt712-sdca.c | 75 ++++++++++++++++-------------------
 1 file changed, 34 insertions(+), 41 deletions(-)

diff --git a/sound/soc/codecs/rt712-sdca.c b/sound/soc/codecs/rt712-sdca.c
index e3b5c4fd503a..cc96d554deb4 100644
--- a/sound/soc/codecs/rt712-sdca.c
+++ b/sound/soc/codecs/rt712-sdca.c
@@ -113,50 +113,25 @@ static void rt712_sdca_clk_patch2(struct rt712_sdca_priv *rt712)
 	rt712_sdca_index_write(rt712, RT712_VENDOR_REG, 0x65, 0x0000);
 }
 
-static int rt712_sdca_gpio_request(struct gpio_chip *chip, unsigned int offset)
+static int rt712_sdca_gpio_set(struct gpio_chip *chip, unsigned int offset,
+			   int value)
 {
 	struct rt712_sdca_priv *rt712 = gpiochip_get_data(chip);
 	struct device *dev = &rt712->slave->dev;
 	unsigned int gpio_pin = offset + 3;
 	int ret, pm;
 
-	dev_dbg(&rt712->slave->dev, "%s: gpio_pin=%d\n", __func__, gpio_pin);
+	dev_dbg(&rt712->slave->dev, "%s: gpio_pin=%d, value=%d\n", __func__, gpio_pin, value);
 
-	/*
-	 * Resume before taking gc_lock so that the lock is never held across
-	 * a runtime PM transition, which can wait for the codec initialization.
-	 */
 	pm = pm_runtime_resume_and_get(dev);
 	if (pm < 0 && pm != -EACCES)
 		return pm;
 
 	mutex_lock(&rt712->gc_lock);
 
-	/*
-	 * Only support GPIO3 and GPIO4 for now
-	 */
-	switch (gpio_pin) {
-	case 3:
-		break;
-	case 4:
-		ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
-			RT712_HDA_LEGACY_CONFIG_CTL0, 0x000c, 0x0004);
-		if (ret < 0)
-			goto unlock;
-		break;
-	default:
-		ret = -EINVAL;
-		goto unlock;
-	}
-
 	ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
-		RT712_HDA_GPIO_EN_CTL, (1 << gpio_pin), (1 << gpio_pin));
-	if (ret < 0)
-		goto unlock;
-	ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
-		RT712_HDA_GPIO_DIRECTION_CTL, (1 << gpio_pin), (1 << gpio_pin));
+			RT712_HDA_GPIO_SET_CTL, (1 << gpio_pin), (!!value << gpio_pin));
 
-unlock:
 	mutex_unlock(&rt712->gc_lock);
 
 	if (!pm) {
@@ -167,25 +142,25 @@ static int rt712_sdca_gpio_request(struct gpio_chip *chip, unsigned int offset)
 	return ret;
 }
 
-static int rt712_sdca_gpio_set(struct gpio_chip *chip, unsigned int offset,
-			   int value)
+static int rt712_sdca_gpio_get_direction(struct gpio_chip *chip, unsigned int offset)
 {
 	struct rt712_sdca_priv *rt712 = gpiochip_get_data(chip);
 	struct device *dev = &rt712->slave->dev;
 	unsigned int gpio_pin = offset + 3;
+	unsigned int val;
 	int ret, pm;
 
-	dev_dbg(&rt712->slave->dev, "%s: gpio_pin=%d, value=%d\n", __func__, gpio_pin, value);
+	/* The pins are inputs after a reset, and the codec is not accessible before it */
+	if (!READ_ONCE(rt712->hw_init))
+		return GPIO_LINE_DIRECTION_IN;
 
 	pm = pm_runtime_resume_and_get(dev);
 	if (pm < 0 && pm != -EACCES)
 		return pm;
 
 	mutex_lock(&rt712->gc_lock);
-
-	ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
-			RT712_HDA_GPIO_SET_CTL, (1 << gpio_pin), (!!value << gpio_pin));
-
+	ret = rt712_sdca_index_read(rt712, RT712_VENDOR_HDA_CTL,
+				    RT712_HDA_GPIO_DIRECTION_CTL, &val);
 	mutex_unlock(&rt712->gc_lock);
 
 	if (!pm) {
@@ -193,7 +168,10 @@ static int rt712_sdca_gpio_set(struct gpio_chip *chip, unsigned int offset,
 		pm_runtime_put_autosuspend(dev);
 	}
 
-	return ret;
+	if (ret < 0)
+		return ret;
+
+	return (val & BIT(gpio_pin)) ? GPIO_LINE_DIRECTION_OUT : GPIO_LINE_DIRECTION_IN;
 }
 
 static int rt712_sdca_gpio_direction_out(struct gpio_chip *chip,
@@ -212,21 +190,36 @@ static int rt712_sdca_gpio_direction_out(struct gpio_chip *chip,
 
 	mutex_lock(&rt712->gc_lock);
 
+	/*
+	 * Only support GPIO3 and GPIO4 for now. Program the output level
+	 * first and make the pin an output last, so that the level is
+	 * already valid when the pin starts driving the load.
+	 */
 	switch (gpio_pin) {
 	case 3:
+		break;
 	case 4:
 		ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
-			RT712_HDA_GPIO_DIRECTION_CTL, (1 << gpio_pin), (1 << gpio_pin));
+			RT712_HDA_LEGACY_CONFIG_CTL0, 0x000c, 0x0004);
 		if (ret < 0)
 			goto unlock;
-		ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
-			RT712_HDA_GPIO_SET_CTL, (1 << gpio_pin), (!!value << gpio_pin));
 		break;
 	default:
 		ret = -EINVAL;
 		goto unlock;
 	}
 
+	ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
+		RT712_HDA_GPIO_SET_CTL, (1 << gpio_pin), (!!value << gpio_pin));
+	if (ret < 0)
+		goto unlock;
+	ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
+		RT712_HDA_GPIO_EN_CTL, (1 << gpio_pin), (1 << gpio_pin));
+	if (ret < 0)
+		goto unlock;
+	ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
+		RT712_HDA_GPIO_DIRECTION_CTL, (1 << gpio_pin), (1 << gpio_pin));
+
 unlock:
 	mutex_unlock(&rt712->gc_lock);
 
@@ -241,7 +234,7 @@ static int rt712_sdca_gpio_direction_out(struct gpio_chip *chip,
 static const struct gpio_chip rt712_sdca_template_chip = {
 	.label = "rt712-sdca",
 	.owner = THIS_MODULE,
-	.request = rt712_sdca_gpio_request,
+	.get_direction = rt712_sdca_gpio_get_direction,
 	.direction_output = rt712_sdca_gpio_direction_out,
 	.set = rt712_sdca_gpio_set,
 	.ngpio = 2,
-- 
2.43.0

