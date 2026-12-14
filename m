Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230914;
	b=sms0NgJeE/1ZwJKCrfJdkjCBftrgRgjHXWUUvqCiZYooEnvwTSWvi1aWlFSUhzo8Ovz6
	 kcMRLIpiggdv5Xbh3RYU6XABtdxX9HVoUTlf9/vjY0SwUMamzlliZaIGsD6irJrrLtgul
	 UTVbqNWoqfJrIEVzpTMrJrnsJckU9cD8sWHYxuQr42/NC5jHY5XlO1MrL+10+fA39iIEf
	 eNin1NM8quqyu/XVTRcaeYLLsq8w3/25d5FwMynrUoECbjABewxuIZmD+62+PK0NWtDij
	 D/awGQxk8TCUtkkxnfCIFouxKEmsr7y23FLjnMZI1WKoya+MLH7iMvpoBiCLNRlMmEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230914;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ylbEYV7FTGjgiDi5H8GKsfs7rU93N5QLXpfnDInJovQ=;
	b=vplJraQjtNDJMnovVXCv3NytEx3Tx+2GoPGj3J5DLNP6f4VmTJ8oGJlNv3QcswhYlJwc
	 q6PKDxe3y3maWmTc52DUPBEdv8F4HwJQ/5F56wKGtAWXHu/37G8VsxxIEMzHjfJaZfCap
	 mAOhlHEV0g6hK6MC1r8uMLnx9it8l9bHUgqaCuX1NYhLbb8O+BelJ5SD/A4Q+7HZaIzen
	 UUdfrocYZOPYrx4SHtn4lgTdlHMLH4ib/wv3ag8sPgSEMKXE0FWShQfr4NW8Gtl/LD/RY
	 Zk7vdM9xwyW8S8RgrM5KYZYBteagnewjiVrC05RTax9XKeYvaN/9urtala0pGeya4tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=jEkxwWcL;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52A8606A32E
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 06:48:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B52A8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=jEkxwWcL
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 718553F528
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 06:48:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797230912;
	bh=ylbEYV7FTGjgiDi5H8GKsfs7rU93N5QLXpfnDInJovQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version;
	b=jEkxwWcLw1vDP3gw4uih0zkEOhtdGemZY58SqxbU2jf/1ansjpW5Y7ldE9B+1hCmI
	 utPm8riLWWvEhqEPPh8QRhME+wOeUmTwb9CNlymieVQTvMZBphqCey/wXAdQ3/lPGZ
	 Oi/kKkBh3ljDNpd31zokeJObZGluW1DvlZZ/AYFwOwnCP3IGGwr18Xo1Gx9ZY1iX0+
	 smWSv0Aa1c5k7/+19TCQfTp4d5tUFk2z5lhF4cPFECOHDDjY+RaiJBLbwbikihZ2AP
	 Wz6SrZ+LKTLZuVaPf488U75eaZ7fhxOYTHAkGqdT8gW3n/xJCVyaJzxg83VQYqgVTt
	 b616ctqFP8uAa6MX4SfkvqFMPDFjR418njD3er0s4/Nkn3Phaer9/qVweKDc22VTFL
	 dNQ4oZgT9Ba5tz0Doz888rbsFp/0Gxso/mDflRe8Z86YRG++97MstNv9oDcs5KRldA
	 V2bA8N6rpfrrk0Bh8bqZT+uBAa4eOwNNwql/vEdCCQpzaZAey2A+v+xnBldfLH8luU
	 iPbIYpE43Pj6iHyfDwmS5jLtjjX1x2opvzjXh5ASND4TJBUQF86G0S1CUhsLDsd/n4
	 nE6RHIVtgumjUSNwiE3JbAlUxOZ5+WM94SLGdY4+qQONYLeBfTr5gbndDoX23S3z5W
	 u19pNrvscjhg6EN+CPBMnkDI=
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1a8a7930cso789645a12.2
        for <linux-leds@vger.kernel.org>; Sun, 13 Dec 2026 22:48:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797230911; x=1797835711;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ylbEYV7FTGjgiDi5H8GKsfs7rU93N5QLXpfnDInJovQ=;
        b=DR6lRAgtKYca8iLh5liQO4m6z284qzbSpK4kxQb9j4TwCc3xuuSvUrcYzdKdmGTj4M
         8Ld6axWoBQIqzad9B0ngw0iPQnNo2moSUzAuipDyGr1VxhgrSOUg2jkEu/2Lkx9jeNl5
         iFiivB1WEtYjntmYyb7s1WC+tgDXeoTXwLvUgdFvbLXXvUJrVNPR5WO7izBCsOO9ED12
         olTCX371f1Z4xF4UPQRRzuRaGWHctPHjSVa/8YyXfk0Z5aVeLT9L9kUTHJ2jdCyCciYb
         S2w/dI4RkaNBx1YejeXeY1AKPITmJ3aolWYMHRxj1vV5noNpbDpuglw6b+IpcPszKAM3
         ODVA==
X-Forwarded-Encrypted: i=1; AL+hErF1sxMtE72AbPY6jazNBgAFT56pDu/+pgGF+YAwV5IG+dOYhDHtfk0RM6Z7lPj5M3HeIOoFqd9o7Zxy@vger.kernel.org
X-Gm-Message-State: AB4q+uHybgNm2NqGQj1ZKZpW+cqYzpiEKZWU0W4L8Umwk/HV1RiYbjYy
	yYSBqA3AGfn5+D0p1+ouyS3+bqdunTFXHrv/vcoStVR1sCpjaR3cuxL/w4f5DvwoRVcIqRJLbBE
	gnJehyCCeoXGFog41MGL6h3TbV7etX9lgrSS65pzUzEkxAWjJGlWHw6o4L1TMYWsu6MvKzLN+Ar
	uSwEo=
X-Gm-Gg: AZFdTZeo8pRCT9tW+REx5X5o+53pKTxCG7IL50KuvVgXTtfT9O4ZAB3X9W84TgC/oTc
	Mb4+NPToEGGcY2ONCfwB3hzlbhJp3Afb6qjrCob7GoI5Ec9mX6gqRlpGuxyi7wmfcVY1LNz6oNp
	IuP1McbyBkpqHboqpv4bUEDjl+SineRQA2OEf9sJo9icuZmZnkVmHny4CjnBe6JqH1xuipVfVqi
	2wq7t0vVl4bMiQ89lbJ00rkqRfyTvryaJJisOruCTi1kJ7ae0xkBvKryz8HiKw+XEVGzcZY+3eb
	F7YCRy37RziYm28Byko+M97XfEY/DHY8dhqPp253l0nidfnJbE4VQ0r7PmVvPLdifcPwlTk4EHc
	2tUYmUyvCRmur/Syjp2CRRfk7dTQDz+WKYyQfb8YnXIvi7nycYLe3e60AmxWPT0oe8BIwvM6v8n
	2phwEwSZmyyMcRBMOgX/t1TrEtgD4u0BIdl5XjRSI9d+omXtEoOBU=
X-Received: by 2002:a17:90b:540e:b0:3ac:4e18:237c with SMTP id 98e67ed59e1d1-3b8e028ee6fmr5053403a91.0.1797230910799;
        Sun, 13 Dec 2026 22:48:30 -0800 (PST)
X-Received: by 2002:a17:90b:540e:b0:3ac:4e18:237c with SMTP id 98e67ed59e1d1-3b8e028ee6fmr5053396a91.0.1797230910439;
        Sun, 13 Dec 2026 22:48:30 -0800 (PST)
Received: from localhost.. (118-163-61-247.hinet-ip.hinet.net. [118.163.61.247])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm16002936a91.9.2026.12.13.22.48.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:48:29 -0800 (PST)
From: Chris Chiu <chris.chiu@canonical.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	Chris Chiu <chris.chiu@canonical.com>
Subject: [PATCH v3 1/3] ASoC: rt712-sdca: fix runtime PM and locking in the GPIO callbacks
Date: Mon, 14 Dec 2026 14:46:47 +0800
Message-ID: <20261214064649.3158533-2-chris.chiu@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214064649.3158533-1-chris.chiu@canonical.com>
References: <20261214064649.3158533-1-chris.chiu@canonical.com>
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
v3:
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

