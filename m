Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909335;
	b=eEiEAZcEr/Vgc3RCVFpbKcuAtbtKVXjXy7PnF9OfySuQcs2XqKiVwIB8wInf3m9l81fN
	 67HhalLSkm4O44+7TvvdCQll34NR6cohXLwDQCV9Lz4nvQnJ+5yAnGmgNjifGY77XPNqZ
	 G6Tj3u0ex8GsBLHnWe/9bM3LvcNOhaow5ik3dTAa9cgg/e2TaYyWd5K8LT4iEHZ0xDYer
	 SFY0ePwubw9qSrRCDUM+OUnXDZhybefmerEGFUJ6s+D6C626LaWh3VZQIhM28aNfE0dPe
	 mcTA7xeVnZDOiDMKZf01hPMbFxiAV8HLhelSsCM7apYhQziW22kMxz7zoKc7mptqnog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Uu+49taeHPR9NxZUDQH7lyy4ki1DfEU2cJ7aaFD+jNw=;
	b=cdPPL4IiQXbxrI/TjSkI7XFeSsWbKCQgI/b5boj3HieKrjT2CFWLeg1zfV/088AFXWEP
	 Ie5OwT9CpuxwvAMYeEyo/1C7WNilAmXvjkP049KXSO1iZkE1pKm3JA9PguS6zo1Amv5L/
	 fa3m+GTwXOUk7XHh1KX0Q85Y6+sgEEFlt2pS5pqpFos/KJyiLXWdBekHFyUSEqa7MVBrS
	 XXYSoP34QM3dOYLwKzsXRtLGxsTnvG4zngr40FeKiLh42/wA1c1E6X3og5ylpbvPoLTnV
	 w0JSm8N0NqA0xkjeNq+KgASbUK0z+xlH3M4ihyCTyCLAobV9KOqgc8XTEkFgo1cYjZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMclhqZa;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E7DA606A31C
	for <linux-leds@vger.kernel.org>; Sat, 28 Nov 2026 23:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E7DA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMclhqZa
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-49412eb1474so6089723f8f.3
        for <linux-leds@vger.kernel.org>; Sat, 28 Nov 2026 15:42:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795909333; x=1796514133; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Uu+49taeHPR9NxZUDQH7lyy4ki1DfEU2cJ7aaFD+jNw=;
        b=bMclhqZaiBDfQEznRXXORuaWXFzDcgkVZMpRDveeBBgILhGOLJuRj7lLqXaN8Rb+EC
         W6QWfPGp5ctxie907SVL7I/UdWZsx8L628QQMADq804wDYNg44HRRUgKaeeeu1TvA6pU
         Kwk6lqW7oS8oZRt7F4EpLcMXfjXFs0Y1dVmAh73AAKYYAyXYPLWfNRc4jWR9SmHEu3VL
         brufNwDX4U1BMeNP0cP9DzNpjgkMiS20PTbO/3dx6eHESE5cW9b9kZGuXraCyClx0vsM
         jEXsHlvi3s6KDWyiyfzRnFlGUUgMPf/BAtrUgkRyj8TpSqthBnPeofjyppZbB4fxDFFE
         wnLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909333; x=1796514133;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uu+49taeHPR9NxZUDQH7lyy4ki1DfEU2cJ7aaFD+jNw=;
        b=19R6hNm21M7Rp7vZOyViretu74sMNcm2z8nYhnPjTEStIylCxWHCccGVoIL7z4dRgd
         RM2g3rVkByNASC3zmixOaGfSK+F3xugxhPZIWlrSKP1uA//tR1fXR6Cn9nFBrYeiKsxK
         RRRnr2xdyCFj8dtvAJphhGOrVCj7BwdR9ovMz2kgy9C+BElsoNslLxJZVtasoTEcIvfp
         KHt8XY/vT1RMeAiNFCnkkFqnZNQJBfOx5Fr8qsG5pfZ05wSOKgSxEEWTrFQgDc9PD+E3
         nnmYEUQeTmRN2LwN0+jqeolbZuUx9EVXy51AWr+GmyLQuhBl7j5r33/QW6HHhk15ooNr
         Q0PQ==
X-Forwarded-Encrypted: i=1; AL+hErEcnat24iDaSpCImvCfYw/SFMv9STNBnU3zUuJx9ELmJQ6IY6xbx+2/MtBs+RNpZDBeMW6lFPGTGigM@vger.kernel.org
X-Gm-Message-State: APuU4Z8noqc7Htm7prjVPyR4Ovo8dUne0n+7GnDE+R+hK/4EXtvaRs6u
	mXYYpts+Y3vORpzECv7blQIJVbaMq0MQmHBoM5qxjK3ZLtxnv4MbrB2U
X-Gm-Gg: AZFdTZchS4u9e0hgpO8FkCOXCqF0RPpPSL+fhWDnT8fz3XNTc0WjjtPtRVMnUpevcDF
	RBlVQv0QbBMB2GIjH1sJC353a9dfzDBkk7UCNPgmEy00vZRVVSo/xWIMJTGURILXH5j6fZJUpK7
	MAE7oK2N7/kOwT8fbB0LAgX6CYOs66gOHNWnCudBFe/oI+2Pt5j8j8D1ynWrBZuKkW7pb/byKdY
	4d3EtGc7MfzEcgKgv2bKpUZIlAmF6SxYMFpjq5/laZeb1boFigeWOxvC5oUsoTc3+mBv0uaWWwx
	ZHI8Aip9Lqrl3l9Op2v6qx9nsRJdLSn5COycZ4dfgCEomSKrGhkuxTxlXkN0jV/GjJnUUoWeHXh
	yCc7P9qaDnqXOzbt5j3kYiGp50hxHnADgPypaRzAL8ZDVcZfkJyFd3nq/ql0dBG1+PeH6YW1tj4
	f9XOlUA0IJIWuyn5d/M0a2H2z1UozgC18swZsmTgktEPLT8KoatSrWMiPq6lJuglVWhZSGflUSC
	rOjYTNwMQqdUF4O6Ki/ZkN6SjZ50YUQrpsPUWkVdGT+J0POgGn7Lv+khSJpVB/cz2Jn/D4HQyAw
	mcAkYrQEw0ABYQG/pw==
X-Received: by 2002:a05:600c:674b:b0:4b2:61e5:b2f4 with SMTP id 5b1f17b1804b1-4bb8880f25cmr547413445e9.11.1795909333573;
        Sat, 28 Nov 2026 15:42:13 -0800 (PST)
Received: from averion.play.pl ([2a02:a313:21ec:9380::3e2b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm548901115e9.1.2026.11.28.15.42.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:42:13 -0800 (PST)
From: Daniil Demakov <t3127430@gmail.com>
To: riku.voipio@iki.fi
Cc: lee@kernel.org,
	pavel@kernel.org,
	griffin@kroah.com,
	linux-leds@vger.kernel.org,
	Daniil Demakov <t3127430@gmail.com>
Subject: [PATCH v3] leds: pca9532: Propagate I2C errors
Date: Sat, 28 Nov 2026 23:41:04 +0000
Message-ID: <20261128234104.242580-1-t3127430@gmail.com>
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

Check the return values of SMBus read and write operations
in pca9532_setled() and propagate errors to callers.

Unregister the LED class device if configuring the LED fails.

Propagate errors from pca9532_gpio_set_value() in
pca9532_gpio_direction_input().

Fixes: e14fa82439d3 ("leds: Add pca9532 led driver")
Signed-off-by: Daniil Demakov <t3127430@gmail.com>
---
 drivers/leds/leds-pca9532.c | 64 +++++++++++++++++++++++++------------
 1 file changed, 44 insertions(+), 20 deletions(-)

diff --git a/drivers/leds/leds-pca9532.c b/drivers/leds/leds-pca9532.c
index c8085427696f..e2772c7b23d9 100644
--- a/drivers/leds/leds-pca9532.c
+++ b/drivers/leds/leds-pca9532.c
@@ -158,22 +158,42 @@ static int pca9532_setpwm(struct i2c_client *client, int pwm)
 	return 0;
 }
 
-/* Set LED routing */
-static void pca9532_setled(struct pca9532_led *led)
+static int __pca9532_setled(struct pca9532_led *led)
 {
 	struct i2c_client *client = led->client;
 	struct pca9532_data *data = i2c_get_clientdata(client);
 	u8 maxleds = data->chip_info->num_leds;
-	char reg;
+	int reg;
+	int ret;
 
-	mutex_lock(&data->update_lock);
 	reg = i2c_smbus_read_byte_data(client, LED_REG(maxleds, led->id));
-	/* zero led bits */
-	reg = reg & ~LED_MASK(led->id);
-	/* set the new value */
-	reg = reg | (led->state << LED_SHIFT(led->id));
-	i2c_smbus_write_byte_data(client, LED_REG(maxleds, led->id), reg);
+	if (reg < 0) {
+		dev_warn(&client->dev, "Failed to read LED register: %d\n", reg);
+		return reg;
+	}
+
+	reg &= ~LED_MASK(led->id);
+	reg |= led->state << LED_SHIFT(led->id);
+
+	ret = i2c_smbus_write_byte_data(client, LED_REG(maxleds, led->id), reg);
+	if (ret < 0)
+		dev_warn(&client->dev,
+			 "Failed to write LED register: %d\n", ret);
+
+	return ret;
+}
+
+static int pca9532_setled(struct pca9532_led *led)
+{
+	struct i2c_client *client = led->client;
+	struct pca9532_data *data = i2c_get_clientdata(client);
+	int ret;
+
+	mutex_lock(&data->update_lock);
+	ret = __pca9532_setled(led);
 	mutex_unlock(&data->update_lock);
+
+	return ret;
 }
 
 static int pca9532_set_brightness(struct led_classdev *led_cdev,
@@ -196,7 +216,7 @@ static int pca9532_set_brightness(struct led_classdev *led_cdev,
 	}
 	if (led->state == PCA9532_PWM0)
 		pca9532_setpwm(led->client, PCA9532_PWM_ID_0);
-	pca9532_setled(led);
+	err = pca9532_setled(led);
 	return err;
 }
 
@@ -257,9 +277,9 @@ static int pca9532_set_blink(struct led_classdev *led_cdev,
 	if (err)
 		return err;
 
-	pca9532_setled(led);
+	err = pca9532_setled(led);
 
-	return 0;
+	return err;
 }
 
 static int pca9532_event(struct input_dev *dev, unsigned int type,
@@ -328,15 +348,15 @@ static int pca9532_gpio_set_value(struct gpio_chip *gc, unsigned int offset,
 {
 	struct pca9532_data *data = gpiochip_get_data(gc);
 	struct pca9532_led *led = &data->leds[offset];
-
+	int err;
 	if (val)
 		led->state = PCA9532_OFF;
 	else
 		led->state = PCA9532_ON;
 
-	pca9532_setled(led);
+	err = pca9532_setled(led);
 
-	return 0;
+	return err;
 }
 
 static int pca9532_gpio_get_value(struct gpio_chip *gc, unsigned offset)
@@ -352,9 +372,7 @@ static int pca9532_gpio_get_value(struct gpio_chip *gc, unsigned offset)
 static int pca9532_gpio_direction_input(struct gpio_chip *gc, unsigned offset)
 {
 	/* To use as input ensure pin is not driven */
-	pca9532_gpio_set_value(gc, offset, 1);
-
-	return 0;
+	return pca9532_gpio_set_value(gc, offset, 1);
 }
 
 static int pca9532_gpio_direction_output(struct gpio_chip *gc, unsigned offset, int val)
@@ -442,14 +460,20 @@ static int pca9532_configure(struct i2c_client *client,
 					led->name);
 				goto exit;
 			}
-			pca9532_setled(led);
+			err = pca9532_setled(led);
+			if (err) {
+				led_classdev_unregister(&led->ldev);
+			    goto exit;
+			}
 			break;
 		case PCA9532_TYPE_N2100_BEEP:
 			/* PWM1 is reserved for beeper so blink will not use hardware */
 			data->hw_blink = false;
 			BUG_ON(data->idev);
 			led->state = PCA9532_PWM1;
-			pca9532_setled(led);
+			err = pca9532_setled(led);
+			if (err)
+			    goto exit;
 			data->idev = devm_input_allocate_device(&client->dev);
 			if (data->idev == NULL) {
 				err = -ENOMEM;
-- 
2.56.1

