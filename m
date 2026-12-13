Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156214;
	b=VR56lMX5442EJt2M4NCFVFLw8fI2q2Gpd3g0+li0bFvNnvHpOQroiO2wmE2+51akLDum
	 QLh6hB7AGoLi8YHyo51bMKgUndiAKbhOqYauezvStIDXzu2Zx5pH6YIK4hoine69r7dCt
	 lB0FhSVy78ozXHC+zg22IISvemD7NaWAYzKORdWAjRCQTZLwaqP5fvN6I6CNMBubHb3Ix
	 NImzbYbsJhXu88xEWut/5Uj4QHK/UYWxwzjPvAX3Zt7xHvit3N9PevMHlGF13EzFSLI+y
	 CVBcAHbpjnYaGYi5W2O61dubye/cxZIZl8GmnukAO/wv8Ip6K4R6FaIKTKbb7Iu9B4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156214;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=UxzBAdP/bqrA/7OCZD5LP1VGTu2JROvoi11cGzXgIz4=;
	b=bTDKAaAdJcmJsQiXDLHqsmTAJjjIlH+5rJM5SnzT7Sk46OYG/x70n+22EqA5o8cLT00U
	 ZdiS2W6CIQttRgiul5iAPTLHr2vOdrSQYcuqj8CbpD+/rc+tF0+UviwY+DBYCJHyuJJL9
	 appuh6VIA2TqJk6+V33B+RTA89CPXsI3pLghIRWL2nLRCHzVdiFT3n0fd0gV7EDRGIrDM
	 jdf4p+1iq5QSenjJvcxw3TPBAhZLsy6QzH43Lw1+X627KhahtSTQbu8dA6QdNADd282Pu
	 KOCiCVXAuVnBmu7SDd0JJoVlYReZIVyBI06dhvFOiYdcsFo5YEag0dT6Yd0BCADE16w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=M5zbqdQU;
	arc=none smtp.remote-ip=203.205.221.164
Received: from out203-205-221-164.mail.qq.com (out203-205-221-164.mail.qq.com [203.205.221.164])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A63B606A31D
	for <linux-leds@vger.kernel.org>; Sun, 13 Dec 2026 10:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A63B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=M5zbqdQU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797156201;
	bh=UxzBAdP/bqrA/7OCZD5LP1VGTu2JROvoi11cGzXgIz4=;
	h=From:To:Cc:Subject:Date;
	b=M5zbqdQUU+E/EgS4NP8+qIkzwn8QKHv5VOqcwcrWVpEEtnJpeKcv3UmTh4lGnpdAQ
	 uEcO82v1LA52kE+wANdRkJy8rP3EXjmLh/+jQ5o9qtYKDaFPZSiNGKr1D6Qi30LOlR
	 X1AIFtBTWaTfEAGk4fDxh7I7/TJSWgJMdOGO3AFY=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id D2994AA; Sun, 13 Dec 2026 18:03:18 +0800
X-QQ-mid: xmsmtpt1797156198teyh241vc
Message-ID: <tencent_3E482430311D0BD1216C621E99B8A51F3F07@qq.com>
X-QQ-XMAILINFO: MDbayGdXPuoeDXU+O4yvvU+DvdeIHwtspe8b8/NukqhN393N9gx6EHvSiafElr
	 8jXjbu1B0PT0xgPkxTvpUsBkGgshu8X8Q4ibFG2CnYnVl0+5+omzO8GMYDiiicRxARBvO3wCoU7a
	 rW1mFPbvBOhiT1nHg87oaXsuSIGKfC7KkAX7aq/oMxgKHoZuGQADuPOAvvFj0CcRE+Xzj7YB0wMW
	 qzzynpdSOiAJhpJ3GMOWjSJhGE6rwvo8z4AY+GezluJPiO0s3bMzc2iqB0YAYJvkS2Lk0L88y+GH
	 OF0aLlnMzDo+N4MM2Gaty0plUZo6deyopGScxZfD3rGweFENaKJFGkdDvEUGeqLwG2OBuc41WM7b
	 TkQIeMQEI9JoljKT4qcdYQBXZEmhVarwFQJNgqc3rs9TKLQQQZrNvQJqYbGI5h7oDD9ack58UY8E
	 ARAhpYP+7E17IaX1CpSPwZHSQH3gWrvzMeNlMiO18W1GA5znaDmfrv7OiSqXrj3QsFoUN4K/DQ40
	 2zyJeuKe0wzlICBKajeNU+cZJ7XhPmL2JbXrA9Hxu2+1BFK/QKyo2w0kdFiXH0aN67NYIUniskli
	 0sHQQm8cHjp+P/jQy4WlqaBzACSHs4k7oAgXRDjBQSKe6qHJ7cs4hNBSRP5rKaBYf29/IG1K/3Lp
	 tf5rziuiFelWddO4hMBTC7ZwaHZUWRrykKZJFV0rOUlDKyxzcIWx7BxKtCWA8vwku1MpRW39P5bt
	 Ef/5ShTvj7BrEUe29b5f/HaniMf4dHsMNmHpGitJRBa14TI7S4uVyM+pW4Ri74jPriue/2KFdKPj
	 Sg/e4hlJwrknVLzMX3iYWNmlTkyxwEzi1QEQ3vg49R62k11mD1KrfcTZnct8Nv68vWNyLnRUalKY
	 rus2Te7WzxgVkAUvzCiO3Cs3wCPsqXSmwFRaxM1QprIt4bexBFTaYyKl6FC0VZlPtrlCrFspEOCN
	 xrK2nQiEKvSfNanNiYjKyIHp20JAyyUjOuawEGFUpFhEcDINHr/j/ETNUTrvF/eVBI8WEV/Roh6C
	 mnD7AQV5fOWrWnGdTzv8M4ccZpZjph2TUbnEFnfvqu8h7cLPSAZzWB0GG0KLp4mtn+vVbxaaCa6W
	 FJGZvHkV9/6MhATWRPZ5/nDlbMZQ==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-leds@vger.kernel.org,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Lingfei Cheng <chenglingfei@foxmail.com>
Subject: [PATCH] leds: lp50xx: Fix premature mutex destruction
Date: Sun, 13 Dec 2026 10:03:16 +0000
X-OQ-MSGID: <20261213100316.401572-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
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

lp50xx_remove() destroys led->lock before devres unregisters the
multicolor LED. During unregistration, led_classdev_unregister()
sets the brightness to LED_OFF and flushes the pending brightness
work. The worker calls lp50xx_brightness_set(), which then locks
the destroyed mutex. With CONFIG_DEBUG_MUTEXES enabled, this
triggers the following warning during removal:

DEBUG_LOCKS_WARN_ON(lock->magic != lock)
WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0x899/0x1180
Workqueue: leds set_brightness_delayed
 mutex_lock_nested+0x1f/0x40
 lp50xx_brightness_set+0x5f/0x340 [leds_lp50xx]
 set_brightness_delayed_set_brightness+0x7c/0x140
 set_brightness_delayed+0x228/0x4c0
 process_one_work+0xbd6/0x1040

Initialize the mutex with devm_mutex_init() and remove
mutex_destroy(). The managed mutex stays alive through LED
unregistration, and devres destroys it afterwards in reverse
registration order.

Fixes: 242b81170fb8a4a9d84ae183a8e0b1aaf2554d89 ("leds: lp50xx: Add the LP50XX family of the RGB LED driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---

Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) with
CONFIG_DEBUG_MUTEXES=y, CONFIG_DEBUG_TEST_DRIVER_REMOVE=y and a
synthetic I2C client. A kretprobe added a 3-second delay on the
first mutex_destroy() return.

All three runs produced this warning during removal. With this
patch applied, all three runs completed LED unregistration
without this warning.

A reproducer is available privately on request.

 drivers/leds/leds-lp50xx.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/leds/leds-lp50xx.c b/drivers/leds/leds-lp50xx.c
index 583659d82e84..87cfb12d8f31 100644
--- a/drivers/leds/leds-lp50xx.c
+++ b/drivers/leds/leds-lp50xx.c
@@ -563,7 +563,10 @@ static int lp50xx_probe(struct i2c_client *client)
 	if (!led)
 		return -ENOMEM;
 
-	mutex_init(&led->lock);
+	ret = devm_mutex_init(&client->dev, &led->lock);
+	if (ret)
+		return ret;
+
 	led->client = client;
 	led->dev = &client->dev;
 	led->chip_info = device_get_match_data(&client->dev);
@@ -594,8 +597,6 @@ static void lp50xx_remove(struct i2c_client *client)
 		if (ret)
 			dev_err(led->dev, "Failed to disable regulator\n");
 	}
-
-	mutex_destroy(&led->lock);
 }
 
 static const struct i2c_device_id lp50xx_id[] = {

