Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795908300;
	b=onOub79eH64uYqdrLI+kniwbecsOeyBZ+R98EhdfkDA+ZupA5D9ctmTPNqMbZw81QFU2
	 ovYMuEp9EZwOX7lxH8+ZgseGRj8zfbFTvJ5/Bv0Mu+0daF3BKQKFpEbR8W6ub+D+ubdzR
	 TxpsamhgIT/TMAUBvPFE+b1Pz2iME7KhNngfjUzILh+4MXlTJcZ1oaa9462kaPKEwIGkn
	 fHb885s2jhARNWK84k0mAkFw7QWH3LM0hDZKP9hj8maKwywSNjUugcwwdNeC9/HLZvGmk
	 l6pqKGYQbQqeAk4qX/H+Hd0tHNQWoxBECM+/ydnMFJ+F7MxJ2tOl6KzQ3zk/LYNGDGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795908300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Uu+49taeHPR9NxZUDQH7lyy4ki1DfEU2cJ7aaFD+jNw=;
	b=vjoQkmKq0uTwIPR5MJZYX83uzN0riJX3uD0xzrM7hwLlEUJvtH13nIkpWjgi3AVNB7A7
	 81AVlKPp4hC3s8nRI9oKAfwIJaip/96kKWF8UKoz2i5uKZ7lu1eAGSjZlrewior7INCWZ
	 aS4tzLL/Vv8JDpQjT6fppK5rPgNoXl991GVY8etPMrBK9CD8IyBnEr0wbaJ3Nq0UAN6yY
	 jH39cKdsBjnGY4pcqwx0yb44alIaCzeIofVMpQKgtjgC3H0H+7jS4CsTUBXjIAteWOJut
	 E+Ge+ImrRvD0DSAkc7ak+u8mVKG6l/3IP/HKMy7yB3mx6neDjqhB0byITH1EPJ/crdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kafwr13B;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12655606A327
	for <linux-leds@vger.kernel.org>; Sat, 28 Nov 2026 23:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12655606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kafwr13B
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so79219975e9.0
        for <linux-leds@vger.kernel.org>; Sat, 28 Nov 2026 15:24:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795908298; x=1796513098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Uu+49taeHPR9NxZUDQH7lyy4ki1DfEU2cJ7aaFD+jNw=;
        b=kafwr13BJdL9xQPk+DrlwemypiIQHWQ5GBrBfENaEkHkVNr+qB5e7B9xKJ1XX3BHom
         5VAYBoHjZP8DxRObGKxe8RxSDFodsYdq3Ag/Y4kwT/+ITqa8k1wEQrBSh3LeGXgu84N7
         z0/hQKmSSsVSOGH6O3oMv1UIvaZMyQM4B6vU8QUAckNGReGLcBMjNzI9qUxNBjAbEcTf
         SyOejW9a+3iV2AT4dPsIKX2Qs5L1TofBzGAeE9EYDi3EIGD8xF0HXs3pruVKH2z5Mk4w
         VKDmLaBiobvtN9FeXgmZLTwgH5rZbeYwRkBmrsm998LLR4kONbV+4S1dUad1puhJCLAD
         C47w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795908298; x=1796513098;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uu+49taeHPR9NxZUDQH7lyy4ki1DfEU2cJ7aaFD+jNw=;
        b=FwbXSa3EFtJCLCFti50CHnVtgdnIEtOYIEgA/RDqQUuoEF9SJXRMm+sipuqtFbIXsX
         hdGOBJJ7kHf7GpA99Hqs1wgMklKgbkH0T0cHnp4gq5Z9R9TGEr9gViOwxjnuLBZ5Cu+8
         tZMiaSrEkycd1EhMjAmWpDX+/aPk/pBIcjb0hFHmapNR3q4D+fjMj+hvfiQGLYAHQA+2
         3vTUUUiMyAHF8RMlgjbX8cBmb/pI4whLWuYUSluRtnIMG/+JLcLg4tdML4ltKy8ZvCt8
         eNwJpFBGDYInP6aNkem7jkMKTf0Ou/s7WvZYRdJkUkjGNlaqlkpHk4kmv3u/Ybfuru6j
         fJng==
X-Forwarded-Encrypted: i=1; AL+hErHi+srKFGCfi/CjLjhAEb3BVyUlsuhP81CujuExCekeVD5D1eKx6erM+R6WjXOtsr9oUFhqEyV8PohF@vger.kernel.org
X-Gm-Message-State: APuU4Z8n4ySwTXmG1iRcLMXx+USUM9gPPBzlxjRmdWh1ThPFuSgFdG+v
	+qKVOMF80fv2f7uUGAGJgwfY9evLxq+9iGKdEuZjro/dvkQyFzH6LNsA
X-Gm-Gg: AZFdTZfd3vftO4EDuxsyBfIsQl0R/q7Rj7xucZifd3k8WnBf4Tcz4DSbb3nm4MaWAGb
	6rHOAuSeWQ090Ra71b1Bu5Z+pQfkyscaQjsM1tS6jn44kNXfT2f0/P/0esbJnluw0rAOPbwG1PP
	UIvRAkd/8trJzk+/lI6jwcRnuVE/9ImuAkS5j+bFFAHvefFBm8YBEIcSRrtbzwAer5iErm7aHle
	BZ09z9rsS7rHqliihpctpdUp46F9zLfC26XyiRCqPUg0teDu4YJHnOl9owYg/PUyqOJ5dA4uKE1
	Xe5cmyUPIqzjOEqVoI9e4zT2UbRGE1LImcvti8wkiaIFROeaKYxdvgQklBEyjlYf6Id8cxW+YP5
	yI2Gu/HEorGxt5DFSGFur5cDWrcIl6eJQbNM39jQPKuveHsGKfn+Pn0HdnMc8ci7QOb6hQFzezo
	YJnoQXfdEYMqNhvE7ZEp2gESIFkZhnQBFB2Ev3HZWjPMp5TslQl2h3jJYF1CggflxjRyPSICo1M
	msGHS6rdz2EJwMTheLvA5rjN3EYg4a/yWFarlzM+fHkQeVbWDa7H2K/5H5p3rlUt+sa1vDuQbuS
	rl8r02RRGE9lM1EYyA==
X-Received: by 2002:a05:600c:1389:b0:4bb:6519:477e with SMTP id 5b1f17b1804b1-4bb88813b35mr592885785e9.17.1795908298337;
        Sat, 28 Nov 2026 15:24:58 -0800 (PST)
Received: from averion.play.pl ([2a02:a313:21ec:9380::3e2b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1455355835e9.4.2026.11.28.15.24.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:24:57 -0800 (PST)
From: Daniil Demakov <t3127430@gmail.com>
To: riku.voipio@iki.fi
Cc: lee@kernel.org,
	pavel@kernel.org,
	griffin@kroah.com,
	linux-leds@vger.kernel.org,
	Daniil Demakov <t3127430@gmail.com>
Subject: [PATCH v2] leds: pca9532: Propagate I2C errors
Date: Sat, 28 Nov 2026 23:24:11 +0000
Message-ID: <20261128232411.238232-1-t3127430@gmail.com>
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

