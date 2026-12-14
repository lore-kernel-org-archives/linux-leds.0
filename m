Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221033;
	b=0xX1wTLko7pujH6cLak81Q5Q/VlCiLS+I7gktuo6EDgdNITsTPnt8DFT492F9D5PM1U9
	 rFdPQAdPrJHmyDyj7QKq+n5eHuvABNHulzX36EdyWw+aIZTYTbH/+fLC4ZsQschnEkrsz
	 mRBx0qxP8Pokho01Afa9KOTWIx1VchTsj8Ivc35WQHSMtcm7zuuSDRNWEMUxbeMrXMCi1
	 ujXOP6h48B8P716wEC/DqzjU4mtvAdO4E+toiAVZku5/WqVj13nNnH1PWbBezt6DyjFKw
	 xPOd4s9H5pQY7h7YJgA4P/PjHuOlcQ0BV/KuVauqFg20Chhgw6EGiOOGKnzWovYgR6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221033;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EyoxbLaucSpc6QQ17ynyRkcYbHwRl4dzT0KWyXViGWA=;
	b=IdaOEDqtCudEXax1i5tHSq1U3Xkss7ecutpb4bPQPw4oWjtWxYIWEkR4ayVu2dfbay6S
	 9wh3Sd2jT7K7X0clKqRqloImxjQkyCUKTXEdnc1EbElmsfZeZIt+pidhCiI3BC8f9aHMu
	 f02T0qzdlfPFSG9eo41fc2sDsRZdspDiNLvOGxU5XWHjMcNUvrVcNz91J1BU8rBnlT/sF
	 MTWA7LfayJPe6LWbKIKlso8wXaYUDck+kogPKV4Vs2eER1KBAbPBuvgXA5Crf7LIUbTve
	 EjYMoEAzhtoEMcHF/rk2rXWa2zL0EBhvtbXOpM+MXAUyM5vKNQO534QVmiJ3oM/WscA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=h8UlxYqa;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D44606A31D
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 04:03:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00D44606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=h8UlxYqa
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id ABE6D3F1F7
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 04:03:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797221030;
	bh=EyoxbLaucSpc6QQ17ynyRkcYbHwRl4dzT0KWyXViGWA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version;
	b=h8UlxYqaGVDmtwAICoZW3IKPr51zq8BoDSN/qdTHxTP+aaJfJRoF8wf8vmJ5V6e5/
	 8sfwOrhfVurMXWyjavxi5WWGsmkOH/VnuyptdyWdC8xORn31gwmj9twfml+HhmVjuX
	 BYRYACtaN8NCUIst/IWzbz9mOYIUDlVyz+IEw6TPLLRHeMgV5KsFma2P60Yyc+Ci+X
	 Z6UubwHgpIOTsTpZsER4+0d+dKxiLIIoGZlHsNkT1TAMRz9xBm9RCFbYfRAIr4Bzwn
	 TwtU/hc6zX/qCLjsDN82yet4aR+/s9B4dRJtNTf/m3tyjP6BiCXzP3tVpIGNKrNOjS
	 CSxn/BVUZh7iPmOKB6vswh88Zed3POHb8o84fpc9LdoV+rQhs2O1Y8PC7Ys7T7qBqo
	 hJFL/0F4glnymVSFT8LXqFebqiotxkBZrGapBQyHKMnzkc+A4ICdWbF7sCvscd0U7I
	 DC2PFs/r6qpUqWL0yUYUYB+AqjzU7Mc8P59clgO+WBVekKt029fd+S2HOhF7L4qHqW
	 VwfGVclJCYCskDYjtUp8d0YTwl3aDwTiiKFnOwFvttZcxnCSCgewhLEMFit5P5cs91
	 LLA/bnL725ngZeL896IHek0SPLsS1SQUTN5hP1mZVfrchMLvcGM/cFqxdWwbiQYjyt
	 CLEqMP3wotIDRxYGdbLVRYTQ=
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e798e36558so1371306b3a.1
        for <linux-leds@vger.kernel.org>; Sun, 13 Dec 2026 20:03:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221029; x=1797825829;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EyoxbLaucSpc6QQ17ynyRkcYbHwRl4dzT0KWyXViGWA=;
        b=Bi5gHUG4iqzG38ecIsx97w1h5cyx2fjBtIj8FeDnK60by0ruxYtuUy2TdwZl/ZllXD
         j2hr+Sy5/SZP/0VUKcjTxxfZN2AHzH/B1AHuy8rPzqUyLhXnzdvDkol0B+AIIkqI8vyf
         iwwVI8lNb+TjwvjoSe9v24wH1cR6j5TUbFYEAhmtK9vpa7jq6zhv1Hv4PPbeswYGOg1B
         m10k/XWQPLpRGT1eDCKT4+WMRXniVPl+bOkz6r+ho5pJGoe72ckZlVdmi+lusXYnlxra
         kYt/egNTOn+kLnM/VYc8xK5+pAVAbjAf1J3n3a0ljLFQPmlEJ3OL2Mchiu3slg8NXU5D
         edGQ==
X-Forwarded-Encrypted: i=1; AL+hErHwyRK77CNLlAvNT3lh4JfDP44fRpP2zKp7hXLViMF302rNPl3WLzRh/xL3opwW+HLBJpHNtu2n8ysV@vger.kernel.org
X-Gm-Message-State: AB4q+uE6GhNlu4I4h4oa+Bi3eDyvwIuGveN/8+7hEgy1R0gRWa1++FwZ
	oACGkJkiQMtMza2rdhUFsLuzQDWFLQv30OlWKFUTU0iE0WVZ3fWwpkkgc25fTzWvojFdv/qcKe5
	mMpYn4BYJYKX8ZQ/ccm5ozKVp+KmpCrY6SndkqQ+IvDowFqcV+8mC+iult+cmUzvju1zKdU1IFZ
	r3rxo=
X-Gm-Gg: AZFdTZe4WqQ6GAnon0KWNCNlPhjwyVXFC7W5LNlVQrn1820zgRwdPxHZcb0gRa3ui0x
	fg0LYFrCfjDSa9dxhUoMGY92Y7nvxL7W+cixQwNo7UVwcBjxHeYc6Ve2Az7pjoH5HOArd2m74JX
	VlTrMtVPHbpm1itEjf82o3HWTAbV9zGX3HeblK/QKI1ySGHnn52SKDpNXka6GWxFeqLedYC2E4B
	rOaFGPQIQGQlneQWNueeVsbFpzACnh5CJnh+XrrXrs7A1yiDLF+bpD1+phQjGITeMvJm8HJZBQ1
	8uaxnRrHSbq5Bb2ltvFWTwMlklxxyVvc9+NZo0saoMbgB5TAKbHcimuixh19sIONvuM2cc46fRK
	5XEVuH7zVplKefy+vh8Q1q8kHq4Ljt8er8Ney1+QJaX0r4XmKfkCsOLS4in5JhVHazjA5xGtgtI
	hCOMQugAfL7rVTTJJdjYnSSoEZvrQwNFHZhvncXVxtjoKmLGzC75s=
X-Received: by 2002:a05:6a00:3319:b0:8e1:66e5:ae3a with SMTP id d2e1a72fcca58-8e93efe295dmr3244110b3a.46.1797221029141;
        Sun, 13 Dec 2026 20:03:49 -0800 (PST)
X-Received: by 2002:a05:6a00:3319:b0:8e1:66e5:ae3a with SMTP id d2e1a72fcca58-8e93efe295dmr3244101b3a.46.1797221028790;
        Sun, 13 Dec 2026 20:03:48 -0800 (PST)
Received: from localhost.. (118-163-61-247.hinet-ip.hinet.net. [118.163.61.247])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea451741d2sm2228840b3a.34.2026.12.13.20.03.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:03:48 -0800 (PST)
From: Chris Chiu <chris.chiu@canonical.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	Chris Chiu <chris.chiu@canonical.com>
Subject: [PATCH v2 1/2] ASoC: rt712-sdca: fix runtime PM and locking in the GPIO callbacks
Date: Mon, 14 Dec 2026 12:03:39 +0800
Message-ID: <20261214040340.3048851-2-chris.chiu@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214040340.3048851-1-chris.chiu@canonical.com>
References: <20261214040340.3048851-1-chris.chiu@canonical.com>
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

The gpiochip callbacks take gc_lock and then resume the device. The
resume path waits for the codec initialization, which can in turn run
GPIO operations under gc_lock, so the two can deadlock until the resume
times out. Resume the device before taking gc_lock.

The callbacks also drop a runtime PM reference when
pm_runtime_resume_and_get() failed, although it already releases the
reference on failure, which underflows the usage count. Only put the
reference when the get succeeded.

Finally, gc_lock is destroyed in the SoundWire remove callback, but the
devm managed gpiochip is only removed afterwards and its consumers can
still use the lock. Initialize the lock with devm_mutex_init() so that
it is destroyed after the gpiochip is gone, and drop the
mutex_destroy() call.

Fixes: e845b86c58e8 ("ASoC: rt712: add GPIOs for LED control")
Signed-off-by: Chris Chiu <chris.chiu@canonical.com>
---
v2:
 - New patch, split out of the LED patch. It fixes problems in the
   existing GPIO callbacks that the LED code would otherwise trigger
 - Init gc_lock with devm_mutex_init() instead of leaving it undestroyed

 sound/soc/codecs/rt712-sdca-sdw.c |  1 -
 sound/soc/codecs/rt712-sdca.c     | 79 ++++++++++++++++++++-----------
 2 files changed, 51 insertions(+), 29 deletions(-)

diff --git a/sound/soc/codecs/rt712-sdca-sdw.c b/sound/soc/codecs/rt712-sdca-sdw.c
index c0385644cd22..9b445e50e9eb 100644
--- a/sound/soc/codecs/rt712-sdca-sdw.c
+++ b/sound/soc/codecs/rt712-sdca-sdw.c
@@ -393,7 +393,6 @@ static void rt712_sdca_sdw_remove(struct sdw_slave *slave)
 
 	mutex_destroy(&rt712->calibrate_mutex);
 	mutex_destroy(&rt712->disable_irq_lock);
-	mutex_destroy(&rt712->gc_lock);
 }
 
 static const struct sdw_device_id rt712_sdca_id[] = {
diff --git a/sound/soc/codecs/rt712-sdca.c b/sound/soc/codecs/rt712-sdca.c
index d15b1563b9ca..07da63eeeb6c 100644
--- a/sound/soc/codecs/rt712-sdca.c
+++ b/sound/soc/codecs/rt712-sdca.c
@@ -118,14 +118,19 @@ static int rt712_sdca_gpio_request(struct gpio_chip *chip, unsigned int offset)
 	struct rt712_sdca_priv *rt712 = gpiochip_get_data(chip);
 	struct device *dev = &rt712->slave->dev;
 	unsigned int gpio_pin = offset + 3;
-	int ret;
+	int ret, pm;
 
 	dev_dbg(&rt712->slave->dev, "%s: gpio_pin=%d\n", __func__, gpio_pin);
 
+	/*
+	 * Resume outside of gc_lock: the resume path may wait for codec
+	 * initialization, which can run GPIO operations under gc_lock.
+	 */
+	pm = pm_runtime_resume_and_get(dev);
+	if (pm < 0 && pm != -EACCES)
+		return pm;
+
 	mutex_lock(&rt712->gc_lock);
-	ret = pm_runtime_resume_and_get(dev);
-	if (ret < 0 && ret != -EACCES)
-		goto io_error;
 
 	/*
 	 * Only support GPIO3 and GPIO4 for now
@@ -137,24 +142,28 @@ static int rt712_sdca_gpio_request(struct gpio_chip *chip, unsigned int offset)
 		ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
 			RT712_HDA_LEGACY_CONFIG_CTL0, 0x000c, 0x0004);
 		if (ret < 0)
-			goto io_error;
+			goto unlock;
 		break;
 	default:
 		ret = -EINVAL;
-		goto io_error;
+		goto unlock;
 	}
 
 	ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
 		RT712_HDA_GPIO_EN_CTL, (1 << gpio_pin), (1 << gpio_pin));
 	if (ret < 0)
-		goto io_error;
+		goto unlock;
 	ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
 		RT712_HDA_GPIO_DIRECTION_CTL, (1 << gpio_pin), (1 << gpio_pin));
 
-io_error:
+unlock:
 	mutex_unlock(&rt712->gc_lock);
-	pm_runtime_mark_last_busy(dev);
-	pm_runtime_put_autosuspend(dev);
+
+	if (!pm) {
+		pm_runtime_mark_last_busy(dev);
+		pm_runtime_put_autosuspend(dev);
+	}
+
 	return ret;
 }
 
@@ -164,22 +173,26 @@ static int rt712_sdca_gpio_set(struct gpio_chip *chip, unsigned int offset,
 	struct rt712_sdca_priv *rt712 = gpiochip_get_data(chip);
 	struct device *dev = &rt712->slave->dev;
 	unsigned int gpio_pin = offset + 3;
-	int ret;
+	int ret, pm;
 
 	dev_dbg(&rt712->slave->dev, "%s: gpio_pin=%d, value=%d\n", __func__, gpio_pin, value);
 
+	pm = pm_runtime_resume_and_get(dev);
+	if (pm < 0 && pm != -EACCES)
+		return pm;
+
 	mutex_lock(&rt712->gc_lock);
-	ret = pm_runtime_resume_and_get(dev);
-	if (ret < 0 && ret != -EACCES)
-		goto io_error;
 
 	ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
 			RT712_HDA_GPIO_SET_CTL, (1 << gpio_pin), (!!value << gpio_pin));
 
-io_error:
 	mutex_unlock(&rt712->gc_lock);
-	pm_runtime_mark_last_busy(dev);
-	pm_runtime_put_autosuspend(dev);
+
+	if (!pm) {
+		pm_runtime_mark_last_busy(dev);
+		pm_runtime_put_autosuspend(dev);
+	}
+
 	return ret;
 }
 
@@ -189,14 +202,15 @@ static int rt712_sdca_gpio_direction_out(struct gpio_chip *chip,
 	struct rt712_sdca_priv *rt712 = gpiochip_get_data(chip);
 	struct device *dev = &rt712->slave->dev;
 	unsigned int gpio_pin = offset + 3;
-	int ret;
+	int ret, pm;
 
 	dev_dbg(&rt712->slave->dev, "%s: gpio_pin=%d, value=%d\n", __func__, gpio_pin, value);
 
+	pm = pm_runtime_resume_and_get(dev);
+	if (pm < 0 && pm != -EACCES)
+		return pm;
+
 	mutex_lock(&rt712->gc_lock);
-	ret = pm_runtime_resume_and_get(dev);
-	if (ret < 0 && ret != -EACCES)
-		goto io_error;
 
 	switch (gpio_pin) {
 	case 3:
@@ -204,19 +218,23 @@ static int rt712_sdca_gpio_direction_out(struct gpio_chip *chip,
 		ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
 			RT712_HDA_GPIO_DIRECTION_CTL, (1 << gpio_pin), (1 << gpio_pin));
 		if (ret < 0)
-			goto io_error;
+			goto unlock;
 		ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
 			RT712_HDA_GPIO_SET_CTL, (1 << gpio_pin), (!!value << gpio_pin));
 		break;
 	default:
 		ret = -EINVAL;
-		goto io_error;
+		goto unlock;
 	}
 
-io_error:
+unlock:
 	mutex_unlock(&rt712->gc_lock);
-	pm_runtime_mark_last_busy(dev);
-	pm_runtime_put_autosuspend(dev);
+
+	if (!pm) {
+		pm_runtime_mark_last_busy(dev);
+		pm_runtime_put_autosuspend(dev);
+	}
+
 	return ret;
 }
 
@@ -231,11 +249,14 @@ static const struct gpio_chip rt712_sdca_template_chip = {
 	.base = -1,
 };
 
-static void rt712_sdca_gpio_init(struct rt712_sdca_priv *rt712)
+static int rt712_sdca_gpio_init(struct rt712_sdca_priv *rt712)
 {
 	int ret;
 
-	mutex_init(&rt712->gc_lock);
+	ret = devm_mutex_init(&rt712->slave->dev, &rt712->gc_lock);
+	if (ret)
+		return ret;
+
 	rt712->gpio_chip = rt712_sdca_template_chip;
 	rt712->gpio_chip.parent = &rt712->slave->dev;
 	rt712->gpio_chip.fwnode = dev_fwnode(&rt712->slave->dev);
@@ -243,6 +264,8 @@ static void rt712_sdca_gpio_init(struct rt712_sdca_priv *rt712)
 	ret = devm_gpiochip_add_data(&rt712->slave->dev, &rt712->gpio_chip, rt712);
 	if (ret != 0)
 		dev_err(&rt712->slave->dev, "Failed to add GPIOs: %d\n", ret);
+
+	return ret;
 }
 
 static int rt712_sdca_calibration(struct rt712_sdca_priv *rt712)
-- 
2.43.0

