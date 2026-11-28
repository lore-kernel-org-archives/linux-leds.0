Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795910326;
	b=nRKaFMA1wo1GsccjxA5yMES6nMgZ9PHF5r/1b+pSmxQqmZt7PL+rE/IBUDzd/WBdFoTc
	 3tj214J7a76WI2LvhYdrIFak6jmN/Z7Mmo/QaiJFmpNj6pQYxgCaTfkRYWxJ4LkirQAU+
	 16aQOjywWa7Jb2+FCfJxnVEMngA5oBikepvXZCz0aqtxQVmhw85LJjmdp0KBdSmbdUftB
	 +qqWBSjpM2+3joZcST+eLxY0pAFGANIZL+nKCGruod4xAueely5KPTjilmRCEQp5dLVmf
	 2JUPEE2g6UwGk+f8kLcgEf4KC6F3wlA089jWlQpsCjqI44MZ4gWKNWYiGD++6LS0UOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795910326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8fT7idZ+U3ATVb4233g+yViBSM7j6SVgAm4QsQDS7YQ=;
	b=yCfHyXtkxAt8X240ujaEAsSsnmWsciXg8dxbZdjHspT58mXv10YD/oB2Siv9B0C+BPv6
	 yB98nVf9+5xQDXCW6/dWvZJVoF+znYEnC8GiWOrF7x2Z6NeA3BljUAZQ0M8vvk9PXVDrB
	 PHTM71iwHwShOmfXBN5SNFXL1gw9W9WpfV/y+mXBcImN0fnJFPmqYTjANMX3rpyn5tnnd
	 RAw2RvR3Ypx3ubTSdtuCWgvbTu/CbLqqhqLwQ+91/QVgaeswWhfRyjtjjSO5rD5jNHaD3
	 U3yc1KH2PYWQKyrYCZyLoMLhFHbndxXFOtDk4kdGjqdP+D8Doao6qGRXnVqWW8HItxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAHFoFMk;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F9F606A329
	for <linux-leds@vger.kernel.org>; Sat, 28 Nov 2026 23:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01F9F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAHFoFMk
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so80198465e9.0
        for <linux-leds@vger.kernel.org>; Sat, 28 Nov 2026 15:58:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795910324; x=1796515124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8fT7idZ+U3ATVb4233g+yViBSM7j6SVgAm4QsQDS7YQ=;
        b=oAHFoFMkz9P8MPGGcI8UkE44+Tf+t2ZH6eDHp0+SuEE/u1CUtNf+lkczah9oS01fjG
         FJE+IhgvZ2IkdXrftQUDI6Le3soYo8Ioz63wPpt/214ELT/WgVKrihbpegLWKwK9Nzkc
         GmXQ/1znJqXaBz4juUZf7Jn/NN4X8Jhzr+Qz5Q1ZP0xO15gfazEm4ENTyShhdAuaDLNF
         lVGaJPocMQz3AL6cv0W7qwFiAAwuaKoEQhg2l1Mx5/XbXwJvzxzxORJmFsb1bYjKVgsT
         5oboMj/hitelRgPZXUUMZtqBL7tE3aVyxeo7TvG7yxEe5zVJe+q3MUyvmaJsXKlqCz28
         MuJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795910324; x=1796515124;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8fT7idZ+U3ATVb4233g+yViBSM7j6SVgAm4QsQDS7YQ=;
        b=URD09SQNepZqAp7RR98G2k/rs5QSMVFJiBGTRQ7glWksiTxV6So5mmLVkF2zVG7ET/
         /VcxxP4AAcqWCWMH9sHiymyuk8ILM6jdAj+c02xRiQbrfJTvHjeQVZ2MsSLjk+TVIRmz
         c7FtdhvVnvp/XNJ8jytmIQJP3brvxgFCWV/+OSHR8njJw0NFrxp+fNk9ledqM1BBcbpr
         2q4/3QTWZ2+Zb1lbMmRzQLLQVl4lUD47YMIrhy+nK495H7FPbswk17IyXytCrsI30a7D
         vS46eCGwF6ju/g5J60xKINUeXV4bPMlFJsL7Pjkm1ratYnU7Sb2XJOLR73kmOc5DCOCC
         ml7Q==
X-Gm-Message-State: APuU4Z94BinmZ0bgWoJgdimTgw9E+9Pk37h2YZ8OZ+8fL6LXI4UpKtSU
	Ir2gEwKRYCqVcfiwY3FDBlw4fz6GrsV4zRiyxMxDKfFtkglzJTwa2Q05
X-Gm-Gg: AZFdTZeRFH/0LAZcd/DnEOTZfbaa0m+R1MHL845TXhW2VkS7U/Visa10P6BJlP3cu+T
	tMxIslAXRhggiTxGmZoTALT1B+DmuOp2gouQZdsNJwDVxG54N4LK0zjjE5umroHc8/nUuZc65fW
	mlp0JCa3RB7mnMIWSNUxXlwPxOx5TJ4KfPUftVPHkcg1Uxux68nw2TeBBYH9YN3amKoHBeD3UxC
	NS/FLqgWWM7LsIWkGPP5bJIcGcpwLbYYfIrLIRguzDkhBSuRqihpSVTiNyVWdyOOLFxRgBEpI5G
	5maZugxt+XrIWvbc5Ak3wHBKbOq7vC2KDmj8iclyr56mdfgB7F2j7dz1C2Pl7uZ3i6TgHXFBW9e
	jrTtgg4nA3U4bKNqy0Zyz0hBaj79RMLC0vkHv+/dXF7D2iSR/Y7oOYO+PA1gASx9ONWr0Jp2bI1
	Eeod0DGFDYQRcoYJ4GzUUvFzTbGQpnJlFS0qn18kWmEwxh1HplPXvGDkDrDlnVIMbghb50Y886q
	ckz2huOVNa74yJBfNh64pgoMZWN+O7OZyYX8RnqVpHgBEEGaVGD2fzBXwFVAdi/9bcmsf10UXHE
	WYreopPcoaDSm9M8hD4=
X-Received: by 2002:a05:600c:1d0a:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bb8880ef6amr619882505e9.14.1795910324226;
        Sat, 28 Nov 2026 15:58:44 -0800 (PST)
Received: from averion.play.pl ([2a02:a313:21ec:9380::3e2b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm531157605e9.2.2026.11.28.15.58.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:58:43 -0800 (PST)
From: Daniil Demakov <t3127430@gmail.com>
To: riku.voipio@iki.fi,
	lee@kernel.org,
	pavel@kernel.org
Cc: linux-leds@vger.kernel.org,
	griffin@kroah.com,
	Daniil Demakov <t3127430@gmail.com>
Subject: [PATCH v4] leds: pca9532: Propagate I2C errors
Date: Sat, 28 Nov 2026 23:57:35 +0000
Message-ID: <20261128235735.246391-1-t3127430@gmail.com>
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

Check the return values of SMBus read and write operations in pca9532_setled() and propagate errors to callers.

Unregister the LED class device if configuring the LED fails.

Propagate errors from pca9532_gpio_set_value() in pca9532_gpio_direction_input().

Restore the previous LED state if hardware blinking setup fails.

Configure the LED before registering its class device.

Fixes: e14fa82439d3 ("leds: Add pca9532 led driver")

Signed-off-by: Daniil Demakov <t3127430@gmail.com>
---
 drivers/leds/leds-pca9532.c | 71 ++++++++++++++++++++++++++-----------
 1 file changed, 51 insertions(+), 20 deletions(-)

diff --git a/drivers/leds/leds-pca9532.c b/drivers/leds/leds-pca9532.c
index c8085427696f..1c85e97e964b 100644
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
 
@@ -242,6 +262,7 @@ static int pca9532_set_blink(struct led_classdev *led_cdev,
 	struct pca9532_led *led = ldev_to_led(led_cdev);
 	struct i2c_client *client = led->client;
 	struct pca9532_data *data = i2c_get_clientdata(client);
+	int old_state = led->state;
 	int err;
 
 	if (!data->hw_blink)
@@ -255,11 +276,18 @@ static int pca9532_set_blink(struct led_classdev *led_cdev,
 
 	err = pca9532_update_hw_blink(led, *delay_on, *delay_off);
 	if (err)
-		return err;
+		goto restore_state;
 
-	pca9532_setled(led);
+	err = pca9532_setled(led);
+	if (err)
+		goto restore_state;
 
 	return 0;
+
+restore_state:
+	led->state = old_state;
+
+	return err;
 }
 
 static int pca9532_event(struct input_dev *dev, unsigned int type,
@@ -328,15 +356,15 @@ static int pca9532_gpio_set_value(struct gpio_chip *gc, unsigned int offset,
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
@@ -352,9 +380,7 @@ static int pca9532_gpio_get_value(struct gpio_chip *gc, unsigned offset)
 static int pca9532_gpio_direction_input(struct gpio_chip *gc, unsigned offset)
 {
 	/* To use as input ensure pin is not driven */
-	pca9532_gpio_set_value(gc, offset, 1);
-
-	return 0;
+	return pca9532_gpio_set_value(gc, offset, 1);
 }
 
 static int pca9532_gpio_direction_output(struct gpio_chip *gc, unsigned offset, int val)
@@ -435,6 +461,10 @@ static int pca9532_configure(struct i2c_client *client,
 			led->ldev.brightness_set_blocking =
 						pca9532_set_brightness;
 			led->ldev.blink_set = pca9532_set_blink;
+			err = pca9532_setled(led);
+			if (err)
+				goto exit;
+
 			err = led_classdev_register(&client->dev, &led->ldev);
 			if (err < 0) {
 				dev_err(&client->dev,
@@ -442,14 +472,15 @@ static int pca9532_configure(struct i2c_client *client,
 					led->name);
 				goto exit;
 			}
-			pca9532_setled(led);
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

