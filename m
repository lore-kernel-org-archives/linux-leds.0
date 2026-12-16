Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409653;
	b=Aj5VDn9jFqcQPfider2Cvk+7GpZktdMIOAn6Ujl9OWIkQHdMz9PLO1NgyT6cC9ZCyiBQ
	 Hx6FOkKOgpJr71xsTE0Lsr/c/moupZgGcv8Hpcaq4GsimokbTLymMqim8DS+UqKZ8GxNG
	 eqtbq+rc8xRiRcPXinaVL4zp3luG/ghr68CS+ouBSap3RLcMQSjyA4pHt2Fh6zLzMtB5Y
	 hbZZy9Xs+e1WsqmqnJvvJUI9bHy1L6untqdSNY7mlX71NxTegAKLwjwV849JB6YTMMJ7a
	 EOtvnouhcfVYTdvGSJJeMU2uSNsVLAXDNuj54rWZuLtTfIQtI1Em7hnzh4EtLNoQ4AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409653;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FqsZD74yQMo/j+SUb8ZcAOACOdXb3xiBuWI98gNEOOY=;
	b=FTZjqxwOUai/mgt6iyjZnY2x945hqjl4c5z1LOxnB3o9CIsYPU3quJ0rBA/b8ZDN+Sh7
	 A593mVa6V3uB0Ae/V0YpsGnf5tc7NtX48mF7xJFRnCm32UzjQK7Aal9Yan1xBbpbxIvQC
	 Y+J+u003MNOgWLhMvgL/F8kAly+DNTsnTaUN5LuhPgtX72Om3Mx7nYnHucn4ULdv51tdq
	 Xxp6QvsVqdtsSoITMQ09cf1nzrXMjRvrMSEZRkna3N0XzvsHMe8VmWkaCNtlwPU66nJJw
	 qJ+3oILhQygMUbPJ0PLyRjIuaCMMJfqeCOs5GS0Xf59g6+UrgS+dXH23tlRy2O5WfNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=id7k5m6p;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B65606A32C
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 08:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1B65606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=id7k5m6p
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id A50BC3F85D
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 08:27:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797409650;
	bh=FqsZD74yQMo/j+SUb8ZcAOACOdXb3xiBuWI98gNEOOY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version;
	b=id7k5m6prRLtcSiIcXv5bfYiSvAYbNhnDeHts9QG1JrI2taINQ2YJpSN9pDJz4I8Y
	 Z8a/vLdg7Nmt1HXSC5agZJQ7twhAuKNGuxggq2qVZNYhpaXL/9SPp0PJMEH142be4r
	 guhkg5sg6fw5wmGkKWF/qno9/SbIqhjm170dVftOSUj5HeKMRCKRKqTIibV3CuIy98
	 NipNbKT85iAGUHbV+wsAnpa0S+dBOZ5b+cNIt88N2DuthvLjNd4zPKb/Pw+akRNgpI
	 TOJ6JPZgqx1ZdxSvayrNgGGTHr062vA8fsPqxuu9ANm3bgIahPGj1dUJ4Jq2x8TO7Y
	 07Ofg8Ehjq+vhChcO5fFqzyeMbzv2EFnmSWqdh2VtUTgCPD/gdsdFi/WsG1r75gS/D
	 y6DVbdlm5Qyj0fYTKRMla5KzEJ9xlPS+E4Q443LcXIROUTtA9vQjXXv7hMDUQBalBP
	 ZRmEa+YNTrJJkz7xAkugWtPecHh1z84b9VceqJGIFQJBz57sz2MKGnnDCqBj56668Y
	 C+lFJ502ZULs9OhrJe1o0NGynJcU3X8jE27IhVGICMD9zIFPAjJGZPL9gCKI1m/lhM
	 0mpHa2Lvb2BH32OSMap0i0A0R4dVeo85y5HSHbFrZ9ZivGlt4YXj/3rCOD4GpW/XvK
	 fQy87KlvFuk0hwP/EIMUfIbY=
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f3fd180b58so25615965ad.0
        for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 00:27:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409649; x=1798014449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FqsZD74yQMo/j+SUb8ZcAOACOdXb3xiBuWI98gNEOOY=;
        b=lDjCjNfXhHu/dJufMNfyyslq+N88XO6+FJk9trl4uH2XLzxruGc772lS4TfPSz10cK
         KDQyCHdVpc1eQXKjEvXbivks0B8NVfc5YrkQP7FwiFVBIDrxue1vPbH4hDmSACWt1Vc4
         2AmP56b2riBESmHtgvwyXUwCjW0beGaKNBqv0maQWT9+cqD4xatog1T5+rHZk6Egk+QS
         mpb7BljO9Lx/FgMsv32syj1vh4emnaQbsCdP8xY2uYmZlMBMKfdxSe7fDCyFhbUNw5hv
         e2tWB+9f8haKJF9S6DNOq2wM89Jss9aK/yUt5B5Z4lWkTPAIGiwBwSjS8q9F1P+e83Us
         MLCw==
X-Forwarded-Encrypted: i=1; AL+hErEswJA3g6qESJhDJEt2Jjyhw64dsX7KpvFTkv5bd0OHL5fCgjvlujNEx1VTeyb407eZmCZVIiTJJ5Tw@vger.kernel.org
X-Gm-Message-State: AB4q+uE2b5nHF3YGQpsMyK4ZdDLnsifccYZTGE+Sj96lmReaK7G369Cl
	A04TeAfs3UZwRVg02aNl4GSiqxhBrXMe+5AE+9BoghsgCw2CTF1xhsD/VL1h5X2O2ZX4PLwBBkg
	FdCUgzQ/QVTWknjQmBngAd1yTQN7AI7Nb0N1A3lx0EnaD1NeM9Bj7xy7wN9yuKMYfwPJF4FJhK/
	8cPCc=
X-Gm-Gg: AZFdTZe0hEVoLdkz+yPrRWW0YX9KyjMBIH/7s0pgDA8nbAIF30SctcLnlWsdyDQy2AQ
	Z0mJp/zXB9AGZLyTOpVKnX7J7ZbCUJZb9NblvpD0fDeO6KqeliGVh1WLsLFjOvByRpzWvepWD9W
	goXtzccuZveyxflrizFMgdncSiIfrE5uJFwKzaVBrcmU3AF2YdVU8+VWXBHBjOtxa++atfiEXUU
	EX7/pROhErt/x6QteIg5sSE1Lhaww8hqPlE5QwrDcbQvw7LTK1A64LkNsTryB+vhTSDqZ5GihqP
	esuj/7lal9nr5lGlzdfNcVU6+qkg91IODCg279PTfqV9zIhRfRHyOQ8+GbrqgL9ZwUXWaqoSdPV
	JKkniWBrEL9027sjGj9drNRHWZVEgUVg6O/JxIS95SA5A3vZBBYkwbOPpSfvqjSnkWddVxIksEz
	RbTAsrczgH9gkWFiQ/E/uaGdJ3Y45FoI2M2wNJsls3UL3NIhKhjQINWX7XOZX3Uw==
X-Received: by 2002:a17:903:3d06:b0:2ef:d54b:fb64 with SMTP id d9443c01a7336-2f521276330mr14311395ad.47.1797409649088;
        Wed, 16 Dec 2026 00:27:29 -0800 (PST)
X-Received: by 2002:a17:903:3d06:b0:2ef:d54b:fb64 with SMTP id d9443c01a7336-2f521276330mr14311245ad.47.1797409648627;
        Wed, 16 Dec 2026 00:27:28 -0800 (PST)
Received: from localhost.. (118-163-61-247.hinet-ip.hinet.net. [118.163.61.247])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52a5508b5sm8755885ad.34.2026.12.16.00.27.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:27:28 -0800 (PST)
From: Chris Chiu <chris.chiu@canonical.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	Chris Chiu <chris.chiu@canonical.com>
Subject: [PATCH v5 1/3] ASoC: rt712-sdca: fix runtime PM and locking in the GPIO callbacks
Date: Wed, 16 Dec 2026 16:27:18 +0800
Message-ID: <20261216082720.296843-2-chris.chiu@canonical.com>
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
v4 -> v5:
 - No changes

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

