Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409653;
	b=ypSOmwQb5YEUJimkTdAX89CpjiwtNUuP2CCfvUoZn3QSgXmm1CZKjFC5T7BneR7IcaBT
	 CLuXubyndd9vKJdHizYn5AkdjVk4PJFuam6co5wgjb0M3uJvjCTI1RmIXA8MtFG0GR3kL
	 nkPUx6v7GgvBGQZXcCWGl1TxfxexqkXk4UpB86rLuUVqJ/95k4BwjoY0ZJOUp2xD7s+2C
	 O+bPDGcjpPmXr+UxmXWGqUXW5QFpltBja9HSZKJlDex7qeqkpB5ZQmkgElne+ti590d2U
	 7KINdvAFzcZPIlNbLWRgt8JGKRU+wgUxW1LiJQc+wR/kzMAdctgR02xOkdF+DlLxO5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409653;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pdmQd90th7rT3bI6mGoxH+JJyeiQv2ZsSctrwvdDDNg=;
	b=r/YwT9b8HWva4asQOJyD/ZqUDWqanidHwymVJLcpOe3L1wL/5+ZyLDHkPMb3iFjS9T6x
	 7kBc+3aTNgpIlBwChTC7Nt6kZB1qbDNkBYkLe4XTxYsVwFgFmHEqF8Zy7Jgs73TPY05ma
	 +sF0rSLD8MFGCm80j0BFteTcc0NLw5SrJzQbvd9UyEsuw3Uo1hq2TiAKwOCnOsM1NjHT6
	 vbClaQyYNYKzPZJA24D5fmAo/KVPvGx88EiiWUpASILertUbxhLHoD7CXQdPIUGrNoe9r
	 afdbfvfojCDGBsdGPRiuBvxD5VDXXl0Kk/YPjWHG4OPG5Z6FjZqV3U7iaDuQ722GKBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=M41qWwAT;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A8B606A685
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 08:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A8B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=M41qWwAT
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 213863FB7C
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 08:27:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797409652;
	bh=pdmQd90th7rT3bI6mGoxH+JJyeiQv2ZsSctrwvdDDNg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version;
	b=M41qWwAT7y32JSxHLJoKFrkqlgrtpBpR6LgPYa0kS3GVHFVStQTXzUVjQy41qK4sa
	 JOYUqHd81VCLbjbKrpFVSoXJ/+xBfnCSiVZYhgd3b1S5l9bc52k3rqQYj+1RYM1Iia
	 XYhTek+sK9UoFK0+PHbMONhEk+wafcmJTZACcOrZl05cRcqN/gmXj+lKh2ruzsPSMJ
	 eQysDeCtGZHOGiX6B5i7a8Dig/xwOiZa1J1d6yeSjSHa5cEYsqpHAr5xOn6QdKHsIn
	 IxQ9ZDFzIwdYpC5q+mF+bEUYFb7BKJMPz+L2Y0oo48kkc5x+AYky2+sNA9aunhZHWp
	 1ntVQU3JwqfSL9P+wSQ92wdqC7fg4Hvrc5RwqGHzIKLgaJmwgMNMLYGqGXoLf4ZM+/
	 YtTh9hYlpkJRVT0ffQ7YtOdferNOiZpFvE8C/Ur9510g1GvR24ky2mavRWRLAe6mp3
	 RC1Ibmg/gVLw5rBUL9+Z87mAGfGBXqwkg3SuQMqzF2dJtEiXb5HSJN6S+ZNgQWUZmQ
	 R1s9hyTPiAabUMuX/Gy9WyhYcPxFbt5n2LYI8md3nYkt0hlLg4fqQZfdsB2AOar3+U
	 cFhutTzSO7dyocYPjWE0JQrIz4o90v936sRchyKYNUhWLHGGqgi14QFeTUEgevexhC
	 618E9w/RRTLaORjAuwiouWzU=
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0651873abso22037445ad.2
        for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 00:27:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409650; x=1798014450;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pdmQd90th7rT3bI6mGoxH+JJyeiQv2ZsSctrwvdDDNg=;
        b=gvvLwIWFCs3Am3ZY0uh87Hwnn4kIhSD72GK+a61OfpQb7UsqHa6p2Z67fG9o85rQZ/
         MRd6dnvcZqt/oy2oaFBw/e8zRUSUvJRtxvmd42T622cv/0HCXIyMmILOS6mXpIYL8Le4
         Lf3OuzbBInUq9arznVsdaDZBDGVGHAWKvftBCsIG+XSIh2BULZQa1Nd95awkSp+kkkPj
         R0tCR+bu7StJFTFH5AceYapAa/3bSP3t5gE2y3DdGzV0y97RLD1kZHgkdvT/WwL4ORjV
         Jr8Sv9iJ0ax09RA14oOhHISUUR199dTmWkOwUbI6FXm65wp83ke0gx2rduFmXxncuXxG
         UeTA==
X-Forwarded-Encrypted: i=1; AL+hErEdnWNXlbIsyMawpC/j02XJqyG8c7YsJb65BB1EQOQYi55B9vkNOWn8IpXXx2QQA4cvc42J55mibTML@vger.kernel.org
X-Gm-Message-State: AB4q+uEj3qA7dyR6pqW8AP6ObXLtxdm0Io/MYcKhlYi58FSnTL6SZCXy
	iexos1fYKKtaIiDxdWv7b6Y69pHe/BDg1T65Y6Q4wqxYmp/rf0suEz+rXevndXamGlHlrJXJpzm
	2OKXvLRYfcoISD8sCjDJLldI93OTltt60QaXAnZGqe7nJUf8FODyAtSqydTPVGRvUcbaBDyo1QK
	++qzw=
X-Gm-Gg: AZFdTZczXPMflusaOCuZKbr12qzTZzomK/PYDQaW2DT6OmXcBqTHxSRdCCQ+VqT7gWl
	8RoQ152f9pvp6DUCEskTUFgFmPVSCxmwrUKiIXSfdOcpJGjhYRRxdf9Ty/+c+wPI39d91zyDz5Z
	lJz/N2usnB1p63TsYnq3EuExCklGpcBLKjfrmtCeMDVIIWRk404JjcXdaK9dFNiGO7yddUc4DR8
	O8BY5jXIJw/b+dtBo2SaG2xgxDfaoWF8C6egxzjWzdcJ5qJrgMM4oA0zzifvc4zSRNgBzRFT0Y2
	o1GPxKtJwKAxeVloQZam55n52NT0kGGoZkqrhJ2JbsofopabFfedBk3z9AUJs5gH7aIwL6xDoqe
	wn+JmuUOtAISy6aKELpEgIv1EpkSb5hHXwiVR9Y6R7U3XgaV2E078NBzkZ76i8c9bq9KsidJnQx
	pfisuZWyPEibQE4SxMo9tHTTZBJnplxImCa0nja6BX1Lsl1xhuf9hSgrfqGgL8fA==
X-Received: by 2002:a17:902:c410:b0:2f0:dc93:78a4 with SMTP id d9443c01a7336-2f51f29088bmr19772805ad.26.1797409650577;
        Wed, 16 Dec 2026 00:27:30 -0800 (PST)
X-Received: by 2002:a17:902:c410:b0:2f0:dc93:78a4 with SMTP id d9443c01a7336-2f51f29088bmr19772725ad.26.1797409650132;
        Wed, 16 Dec 2026 00:27:30 -0800 (PST)
Received: from localhost.. (118-163-61-247.hinet-ip.hinet.net. [118.163.61.247])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52a5508b5sm8755885ad.34.2026.12.16.00.27.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:27:29 -0800 (PST)
From: Chris Chiu <chris.chiu@canonical.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	Chris Chiu <chris.chiu@canonical.com>
Subject: [PATCH v5 2/3] ASoC: rt712-sdca: set the GPIO output level before the direction
Date: Wed, 16 Dec 2026 16:27:19 +0800
Message-ID: <20261216082720.296843-3-chris.chiu@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216082720.296843-1-chris.chiu@canonical.com>
References: <20261216082720.296843-1-chris.chiu@canonical.com>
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
without setting it. It returns -ENODEV while the codec cannot be
accessed, before it is initialized or while it is unattached.
gpiod_get_direction() then leaves the cached direction unchanged.
gpiochip registration does not use that helper: it evaluates
!get_direction(), so any non-zero return, including -ENODEV, is stored
as an input. That matches the reset state.

The callbacks sleep on runtime PM and on gc_lock, so mark the gpiochip
can_sleep.

Dropping request() enables the pin from direction_output() instead of
from request(). Nothing in-tree requests these lines, and firmware does
not hog them, so that behavior change is safe to take with the glitch
fix.

Fixes: e845b86c58e8 ("ASoC: rt712: add GPIOs for LED control")
Signed-off-by: Chris Chiu <chris.chiu@canonical.com>
---
v4 -> v5:
 - get_direction() returns -ENODEV while the codec cannot be
   accessed, so gpiod_get_direction() keeps its cached direction.
   gpiochip_add() treats that non-zero return as an input, which is
   the reset state
 - Mark the gpiochip can_sleep; the callbacks take a mutex and may
   resume the codec
 - Note that dropping request() has no in-tree user and is safe to
   backport with the glitch fix

v3 -> v4:
 - Add the Fixes tag
 - Drop request() and enable the pin in direction_output()
 - Add get_direction(); it does not access the codec before it is
   initialized

v3:
 - New patch, split out of the LED patch

 sound/soc/codecs/rt712-sdca.c | 79 +++++++++++++++++------------------
 1 file changed, 39 insertions(+), 42 deletions(-)

diff --git a/sound/soc/codecs/rt712-sdca.c b/sound/soc/codecs/rt712-sdca.c
index e3b5c4fd503a..07d8b9dd4fa6 100644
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
-	ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
-		RT712_HDA_GPIO_EN_CTL, (1 << gpio_pin), (1 << gpio_pin));
-	if (ret < 0)
-		goto unlock;
 	ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
-		RT712_HDA_GPIO_DIRECTION_CTL, (1 << gpio_pin), (1 << gpio_pin));
+			RT712_HDA_GPIO_SET_CTL, (1 << gpio_pin), (!!value << gpio_pin));
 
-unlock:
 	mutex_unlock(&rt712->gc_lock);
 
 	if (!pm) {
@@ -167,25 +142,29 @@ static int rt712_sdca_gpio_request(struct gpio_chip *chip, unsigned int offset)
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
+	/*
+	 * The codec cannot be accessed before it is initialized or while it is
+	 * unattached. Fail instead of reporting an input so that gpiolib keeps
+	 * the direction it has, which is an input at the start.
+	 */
+	if (!READ_ONCE(rt712->hw_init))
+		return -ENODEV;
 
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
@@ -193,7 +172,10 @@ static int rt712_sdca_gpio_set(struct gpio_chip *chip, unsigned int offset,
 		pm_runtime_put_autosuspend(dev);
 	}
 
-	return ret;
+	if (ret < 0)
+		return ret;
+
+	return (val & BIT(gpio_pin)) ? GPIO_LINE_DIRECTION_OUT : GPIO_LINE_DIRECTION_IN;
 }
 
 static int rt712_sdca_gpio_direction_out(struct gpio_chip *chip,
@@ -212,21 +194,36 @@ static int rt712_sdca_gpio_direction_out(struct gpio_chip *chip,
 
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
 
@@ -241,9 +238,10 @@ static int rt712_sdca_gpio_direction_out(struct gpio_chip *chip,
 static const struct gpio_chip rt712_sdca_template_chip = {
 	.label = "rt712-sdca",
 	.owner = THIS_MODULE,
-	.request = rt712_sdca_gpio_request,
+	.get_direction = rt712_sdca_gpio_get_direction,
 	.direction_output = rt712_sdca_gpio_direction_out,
 	.set = rt712_sdca_gpio_set,
 	.ngpio = 2,
+	.can_sleep = true,
 	.base = -1,
 };
-- 
2.43.0

