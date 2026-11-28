Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795906788;
	b=OBQ9JKHroygK1mUexdudPPjznpm5Dy5d0ErG0cRwqHhtbBo0904QKsdTG3DQUoUKXKiv
	 wwwbBYsNuN8joKcobgixjjVUtJz/EYbfStllILY/ld7Nt/XnFPShdQ1PzhbNwrbHz+m5t
	 65xanV+Y27G2NSBSpHSelS4NSOJDoREQNaQZ+KgMtbvt4x/muc4u1PNYsjLy4RwhCwzXW
	 hlQurh8XdiUd06//xUncgLGqjAJWEq2en7qxxYZE9hvDbfPYFaroT+Phm1j2uhEF1F07U
	 PQr+2fKc0zCltbYOiRdfWXOlr6cCJMWoLWVeIdjG946ufqQf8vFWtDa7108hgntaTIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795906788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7u8z80gW1ccS+0lnns0I8MrGM7uyqkt0WCmNZjOQxLc=;
	b=T81yGt9+1hkIJTPvFf1p+lEDbik7s6PIiwdU8FX0cMzDL34FD6ga62GZxye0XJxQMeHD
	 RulTrYLniR8UznmXt6Mz1jeRdo832bAVKC83n8R1cIjK0UQUqqDyEaFEvz0R62zQm63nI
	 krAjvO5p8C4AF+JuUERVGZsFOp0j144jZN32e6ejpr1lSibPEiHePzdLeG1gXhbsX9EKe
	 8upSrCfVsBFtR0x0X3JHo310Jpux5UJCxNeLWq/dCEtkzivPEQds1XYht0XC9w7kbvNwu
	 G9pOPk6SsLsOON33bCx0nIx8EGAnBnWYXCpp9kne3bhns+jyHGwBJ6tpGsaJ0/AkGjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mnQr3wzi;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D25606A31C
	for <linux-leds@vger.kernel.org>; Sat, 28 Nov 2026 22:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8D25606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mnQr3wzi
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so8356962f8f.0
        for <linux-leds@vger.kernel.org>; Sat, 28 Nov 2026 14:59:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795906786; x=1796511586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7u8z80gW1ccS+0lnns0I8MrGM7uyqkt0WCmNZjOQxLc=;
        b=mnQr3wzirQVsQo/kIGQ+hkmlM+aSZQVg9ra35qgY0tAh5qQjKPhvEacLKMweVXOSAI
         bpdvYbXlnZIUuhcC+tg600teXQCL9PKatqDCxLGKAcRluqxIvtOZ7o1ZDaItSnBfTeBl
         oGXv3mjkFJiK18sXA9nkBvwTSFi46iCvfhWBAzZbK0TrEXd60CY34ckYrq/oQ/tKrLSZ
         jylhxYpZHE3qw8yHewnGGMK6JZlsaO/yAcREZ/3Mj0pLdcX8rML5IuJ5fY50vveoLozH
         +R1dx2JHq+B80JcHfhiQGKwLUHxFw02R+UsQaf+i6twD1FGmujsZ+cKXqtOJEbT1Sxpg
         3zhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795906786; x=1796511586;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7u8z80gW1ccS+0lnns0I8MrGM7uyqkt0WCmNZjOQxLc=;
        b=15Zvto1KQKXt/TCeiX+sFWW+d8yAZUAE5Mq8jvAgzEFzq+iifzfS0fU92pxgxxzJU4
         JY2BtT0KOeDYsowtRgAPpEXLHzgU9IA0Vy83jJj6BsZrkMchEztDSjM9DqkFQkJ+p879
         BUaBMMJP3xJrKzjuRdfUKFwJB2+63qfeIukMXiEA6Jpqdw4pkthIuSzhIsBgBi6z0Z+j
         00F7wMPEasD4ki8Ap6WYTqGGrrGN6EFgrD7Lpl2RyUgmOZYEGEpJhG6Yk6fzrFJQ9frD
         +3dd1jghoHVHGOXmAi1+wM/4ChNSzZPsEG/37JiABU/ujjQ8kBp3tm0Ul0Kkv+7DNCOi
         8NJA==
X-Forwarded-Encrypted: i=1; AL+hErHgGtR4JGk8NpENGAoyMSSEoNF+hmxiCw0Vk7ao6HTPnJ7P9L8E2fwJrfVLWY0UntiqHe6dTPZpLM4z@vger.kernel.org
X-Gm-Message-State: APuU4Z/r6IV7p9Gaxhx244eMxwAx6XjIn4Ljr+wGipOVB4Cc2Flg4vtM
	cmPkaI1mn6vsjuBBneNhx2W2yl8sDP3BF5uzVE74FBZCWfZs1/M+beTS
X-Gm-Gg: AZFdTZdqfa/N5c6lWddHHcwnovZEtdCs6IY1M7Uz3QdNqGNRP8EhLVvcm2DDt/vEGBN
	/oA283um05KXIUdzAGEFHkUlpiHeclV6RH24zQFCe5xzUkzYPW05nYBPlpEiIsarZGsRRVSRDqz
	vAMvTjwC3AkOw7l9SF5te9Q7CI4mROcA4kV7+yL4qQqW3jbp9XgSag1F2cYsPchGcFhATgiqLxx
	FL8NsDhXQYqvrnVP9obKyt90B4iDFO7WWJFjk012XThUAa5uHChiqdqdQngWq33DV43dRQChAcH
	QU4QN50DPVkiTH56IXkA1PyzTxmhdpF6lnohELiPoSX0v4TZ9BaXqheEF+MJIhI/+ZIrm8QJXck
	xpCWXS9WRIT9kAN1Fso2A3+wHzZS1xZOMU/KqmDkroYQR71KXmwQb/efAR/b7qr3n4H9kMjn2Mp
	L2QN3J6NTVE6bjx8tIwUQCbYWA/VvbtX62SHk5C5ME8SZdtQpgXYs1IZqBM9t6HWFKIzW7ou92g
	BYbnA18iEnI6ALXGeInhptPna8wjXNV+rRqx4GX+wt8sDL3/XXaDpLnivgEQOkPO1H72WR3imwy
	5000rcBgwLG1Ui4tVA==
X-Received: by 2002:a05:6000:22c5:b0:4a6:5a2a:f4c4 with SMTP id ffacd0b85a97d-4b9aa3c6189mr28571464f8f.37.1795906785982;
        Sat, 28 Nov 2026 14:59:45 -0800 (PST)
Received: from averion.play.pl ([2a02:a313:21ec:9380::3e2b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b205443sm58377063f8f.39.2026.11.28.14.59.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 14:59:45 -0800 (PST)
From: Daniil Demakov <t3127430@gmail.com>
To: riku.voipio@iki.fi
Cc: lee@kernel.org,
	pavel@kernel.org,
	griffin@kroah.com,
	linux-leds@vger.kernel.org,
	Daniil Demakov <t3127430@gmail.com>
Subject: [PATCH] leds: pca9532: Propagate I2C errors
Date: Sat, 28 Nov 2026 22:59:01 +0000
Message-ID: <20261128225901.224593-1-t3127430@gmail.com>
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

Signed-off-by: Daniil Demakov <t3127430@gmail.com>
---
 drivers/leds/leds-pca9532.c | 60 ++++++++++++++++++++++++++-----------
 1 file changed, 43 insertions(+), 17 deletions(-)

diff --git a/drivers/leds/leds-pca9532.c b/drivers/leds/leds-pca9532.c
index c8085427696f..7a2c3ba5c9d8 100644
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
@@ -442,14 +462,20 @@ static int pca9532_configure(struct i2c_client *client,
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

