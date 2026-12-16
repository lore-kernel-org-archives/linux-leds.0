Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400132;
	b=Nzv7BCuJhHqFJvS0zI3rHf/vwnH9hgOirWQamChx+iZv49niQCcmyaxUJj7ZpOvaAnLc
	 1QAafjSasSmU5slEUb54aM1cQBUM3UgY/mdTnCC+UsM/hBWWsBwOz9SseFg8uj16UyS0+
	 RZ1QMK6e7s6J0c5QTl2LXChXFaOtP9GMwFxVLxSIiNd0OfQbDoKGupTDFWDt/cUhEjyrB
	 moCqRE27ccb4OWBilvw04suWVJ20nW4ScOuqo7Nsj2Z8o7+qACqPmI0PFiNzwnGE8NI19
	 hMqKmk/wUhp6P2EKfBiZSl2FD6wQbRU9eJHOzbDPTHibEqfaavVSqzD8KaJqahlS6BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400132;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ej9mX9IRAIEEBHuY2Uq70sRlqS+L+RkrbMxI3CE84Dw=;
	b=no2M1MgiGP1UbxOGMy1W3ws8a+DeWtETAChjP6V4SPjoLSRqzhURF7pF5pzBGjqiqSBa
	 9kPFVAdZS0Y90AMD2Tifw3jQXJTDXb8EiABfcNPBEA5aYcmLeA6O1ehTtjtvXKDGYLTQ/
	 TezKFRTMa4rcRyciuDpzS6ugBk0v+97KyrnTchs6J31YdqVQh9bJx7oNi+aaCEBuITPdU
	 YfOBYYdd6MKr68GWROtq38kYLDVP5YU+k+3EpgfK6rg822/oyGY4fR0IByJbR8puIkxc8
	 fQBbNduANLANdqDoQTjIzZoYxUekppk7934RvHjUMDe2/Ms0w4A0TWescS/1/PmSNiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=Y0O0upQN;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E44E606A31D
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 05:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E44E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=Y0O0upQN
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 6C45E3F9B0
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 05:48:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797400130;
	bh=Ej9mX9IRAIEEBHuY2Uq70sRlqS+L+RkrbMxI3CE84Dw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version;
	b=Y0O0upQNehVTUo3EvMbLQ+iphpKfwLCTViPhDlOX/uX50skGzisFZxtW+KRELZyrT
	 9RA2urjSq94LKiyl1J3QulgLX+MxLH83I+BDMU/Lug4xHlKY69XpPYq49aokrDa5iR
	 4KKcziykV+V+K0LPmMIIWMzbmQN786Jm9bA8IwoWCSWrY7W9cZ0ehbhg/A1Rh4qDM8
	 yvxqzafBPnrOeFTBbBSGie92+sEtzIA2DLNp+99KoZ952oHB106+yvI+6ZDPGrK6UW
	 1fVX0pBY/EECgDVFHgtacGfQ8Wan0EkXPS1bCTaVCOoPZWC9S52PaiSiLOyMhty2Vc
	 /GKu8OQVE4ykYDIKIRGmk+KnZ2Ui8zZrWXFyjbZkL8cymMuxbnVuTKSyKsH2co28bB
	 TR8pSb15rK7U4G0lCfeBzebCQje0fuuj2NxxweN3KnmQSlQbfZX3101fciEVbZs6T/
	 smh1vrn8aWgdAFC0mfrZsAurbLacIBsgeES5tR/CxXH233LvYLAdG5Bi4vZON6U4HT
	 o3VtPc9U6P4/+0ynRlOdkpjqQR4BNEWalGkX+0NMjynTBgJMXlO/lOB1V1/WXHi0Dm
	 7y1CSnHCFKE79GVjbnuhCYbedeuxiGI79nUpK084xK/X9vKG8NrQ2/cRR0rmyaP9Py
	 AIdxOCEz7ZRH3QuXowxb5yco=
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0651873abso20304355ad.2
        for <linux-leds@vger.kernel.org>; Tue, 15 Dec 2026 21:48:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400129; x=1798004929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ej9mX9IRAIEEBHuY2Uq70sRlqS+L+RkrbMxI3CE84Dw=;
        b=lyWAYpMnNZM4haLHxdSOUX4XA5W0koYMFwTegBz0QNXi+zlv7OVgHfxgOjbQ2kgAQm
         eGD1pAAFH7OQjgR6fle+kJIx6/YYiDxoIyySX13R9uJitbjViap0Y6zcgT3A5O/0QVVc
         x+zJevRd2JK41ivtIAAQmiVarajZUbeJg1w4j2G/NrNvhVJ3e9SKvdzvKxcs1nnxe4kr
         r0ujjNrOseDjFBi3+CCmO5TsDdpW0pvdC+MCNavMU72G17p3bpBQpMiwwlRSbyCT0yxT
         AX/fMPp/cwrtepNBTKCPfDmUnOZVUNx9HnWjjveAr6w8pXIIrz+hrGyGaWXfBnuI77RH
         b0Bw==
X-Forwarded-Encrypted: i=1; AL+hErG9t/dm2NAGP/QhmmNyBoysyr2JtCogvV0WasjpeXsfVSD3ueqJx3sEomIL/cwZ7pKm+7749RS41CJd@vger.kernel.org
X-Gm-Message-State: AB4q+uFgYE+nGybR4JtCKyF/VR8F8RyOlGRnjA03R+/GETQzZRKevUQA
	sZwiqjK92eETfiwKhGQ/XbQGFV6s6M1janAx1Axs38oyY5em8/cLZK7GzP+lbbbcSizVdo2znSg
	q254aY6uQ6xLuja4AjtopL4NcfQHNLRTDBARGsharx0lEIAWqiyKVtawTaYuc+Vo6y3o4L1CFf2
	wQsCQ=
X-Gm-Gg: AZFdTZfJABO5bFXNPtU5+caya6mXQYIlREZwreT66UsM1n3/XHgKu6Ovr68kjWJPzj4
	SIIjY6y9mPlVwEEDZMgUxnMGRFxxeHCjgMGqtbXyq3QZZE7QPZpSPeVJMWohQy9b5GcZzAhjbUJ
	k2Ich5zTNH3kBXERUBT2BOIc01LZzxjXrM/mDsyZIIO+R+gRjMfaU2gpK/Vu0Vf1P5w7Jb4ht+/
	ErpA/Q7YD3iB1/WSWTQkgnQ0ZxeUGBNzEzagECMKqDu873aBJdhDCWfu5bgxQuG5uA285+YFleQ
	Net1wDudyBzkPpSK/4hBsAR5PnR8zcv5s9kUoF7svivVF0hWxevIpgsjDSq8FcD1hEOsAlb71qd
	hC3WTKbKTroWgp/JBgq7AZqalSAftMW/hi+CRX2omocprKCw0qBMts/9/jdqRVz6T8VZueco34O
	b9gMTpZf912VauLrsPMPWNR2i4wnAI
X-Received: by 2002:a17:903:2289:b0:2e9:821a:5527 with SMTP id d9443c01a7336-2f51f26ab43mr13596895ad.12.1797400128899;
        Tue, 15 Dec 2026 21:48:48 -0800 (PST)
X-Received: by 2002:a17:903:2289:b0:2e9:821a:5527 with SMTP id d9443c01a7336-2f51f26ab43mr13596755ad.12.1797400128440;
        Tue, 15 Dec 2026 21:48:48 -0800 (PST)
Received: from localhost.localdomain ([2001:67c:1560:8007::aac:c1a2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f51ba87aa0sm13409145ad.76.2026.12.15.21.48.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:48:48 -0800 (PST)
From: Chris Chiu <chris.chiu@canonical.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	Chris Chiu <chris.chiu@canonical.com>
Subject: [PATCH v4 1/3] ASoC: rt712-sdca: fix runtime PM and locking in the GPIO callbacks
Date: Wed, 16 Dec 2026 13:47:10 +0800
Message-ID: <20261216054712.178992-2-chris.chiu@canonical.com>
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

The gpiochip callbacks take gc_lock and then resume the device. A
runtime resume can wait for the codec initialization, so gc_lock ends up
held across a potentially long wait, and anything that needs gc_lock
meanwhile is blocked until the resume times out. Resume the device
before taking gc_lock so that the lock is never held across a runtime
PM transition.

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
v3 -> v4:
 - Reword the comment and commit message: gc_lock must not be held
   across a runtime PM transition, there is no deadlock today

v2 -> v3:
 - No changes

v2:
 - New patch, split out of the LED patch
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
index d15b1563b9ca..e3b5c4fd503a 100644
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
+	 * Resume before taking gc_lock so that the lock is never held across
+	 * a runtime PM transition, which can wait for the codec initialization.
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

