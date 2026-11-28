Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795905099;
	b=HX58wwhAkdrOV9lJ3BNcVZFbxNDyi9mtmlfh1wfnDx91omAR4FZMMKCfs+WytHw0280p
	 AoLrGzii5j2fvx9kbGX6sBw6v0ePH2RdeKuohboNGv2JNZ0K/X21m3vkROrakqayI/3sF
	 9RtOtv9X83pRQICbk2SiiQ+eBfV+iEPMn3Q7FCjBjbTpblYCTHIRSArl+4qDK40tF4ZZv
	 NUABqtg0qsdA0xRLhPB1NiY5ijlsATZqyJrzMHvYwo3E8Ui1XAFuxYzi1zeEgjp3qCdBL
	 z1aTQ9zBpEMGTLNYE+cu9Ad/OywBCmmyn1nmaJizR+ZN4BwSkp1+aFeCJV1dQXfZoeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795905099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aQEsS3OMuXh7EGusvl+GqA/FmyD2rN+95kWSvKX3FKY=;
	b=qo1W/RogM0z+SiXZ/mc4U47KPvAZ0oZSRZcyWJbWJ6JfohR4PWXqMDvq+o4UyWpeEJ7m
	 Y8+jowOhbQienKYl6N7E9BKu5ot5Fyb4kYowZoMupFDtetmyV6NV7h3pfO+rZ0b8W0Lhg
	 LxvpSP3vbpgbMeOufgkBc+mLNgHKJvZsVgNCJjy3Eu0tz6VpU94iMsIlHFNLlEDrp+fI5
	 7SNNDUlNYXUHqdn7FC/CapCVRAqhsMBmJyqaBWdX5e8wjemgfiAVbrvYRdP8SJHKOZcOK
	 cbsnvrtspiu96T7XDwSyRb2wNOpQ7oCW5ZVWgpLsnRqnPYLRGd/0rSG5+v3GqziVhCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfLfTNUL;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09BCE606A31C
	for <linux-leds@vger.kernel.org>; Sat, 28 Nov 2026 22:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09BCE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfLfTNUL
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so7196902f8f.0
        for <linux-leds@vger.kernel.org>; Sat, 28 Nov 2026 14:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795905097; x=1796509897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aQEsS3OMuXh7EGusvl+GqA/FmyD2rN+95kWSvKX3FKY=;
        b=zfLfTNULnvOaX2a/4gXvItY9JeOo9VXMYNKbY8opyUFm3lZum3xlwe6XIsC6Kom+R9
         htwlLTf/tWHAnp37Jqu3v5peQQCqzaPCEN5U6q4XHhDVmg/NTIPDmPH2p/37UUoHErQZ
         gH6K1z4YrHlCUyIUb5Mb+VkcKZt8W3HH8vJipwqlStqjQ5Ta2CjNBc5dWbperH/z7EBf
         CfoC7HnSJi/7DonFrJYi+ftbmRTibTZqioodUHtU0XKYQRmSEFQWBwbqKMClx8K97UN/
         GZGUyM6mb/wcizG9bADosjEIagxx8oiynnXs/5W8owyGi+uiSq/KxcZKs6hgG3n2Tz8t
         R7fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795905097; x=1796509897;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aQEsS3OMuXh7EGusvl+GqA/FmyD2rN+95kWSvKX3FKY=;
        b=YbqSXTALqnQGEnreXvJ9Mla+fr5DzuPLvHU4AMM8PmQWTuqeNDsnpfiSGYgQ0rhRkZ
         5ha1cB8omjszegIkFNe6oajm3eYp1kHVZk+D5R0BSLR/+pMOsEzXNu2dmr8Vfe2oTMuX
         DFhjJuhxbcEmNBdHpNykU2iI6zn6xDTSi49+Uyj/WUqEvy9zboBVrqpJxdbvoo5d/ner
         FckqHFxgCgqrg58mhxoFlXvNWb6+dv4oUkk6n6bmUd/j37EdqRzkMfQ7E9NhAz2HWkvJ
         1h+EDwKQmayuxt891Rfn2mKChl4GjwVYU6+0081++oEfmBTHyKqN89j/dasCuTvfKRst
         KcWw==
X-Forwarded-Encrypted: i=1; AL+hErFs3AtQK/ydcvY12Yll9Yx9rJ0HK8gvcfBK18DVGLBWlvqhvVD6z6lB4mz5GJ/P9cFbHFfbYnzzzpht@vger.kernel.org
X-Gm-Message-State: APuU4Z+SFNiyVmlRJn2Oua9fH2WQP5J7x0zCJblGd1baMg/5JBbvY1t0
	m5Qb0jMpnb7ZuzDF9p4j64fNatF+mgkDy80wSLrY+56pjY9dRvtgnggLB26f9zC+
X-Gm-Gg: AZFdTZeIul5gjgEOnp01JsyF6hQwRXqISnkLON3dPQ3qI3DlIJ1yPhMy5NFkRVMLvJ5
	as8tn42L15/Fs6uCPlR1n27fLHUm7oueRk6ozv6+NlOJm3MKNkyfjNzeoQuYcYWkQ5s7OHeH+9V
	HbgWGw5MNVqPTyXF+bFXwKZJ2dj2C2j37Har+ioFPhDZ/jy77Wbjl+3iDteUOK8+F46GE3iASRU
	bpSwpHdDqO36wPj8gmdPT6GQXbvX2Bfk3nO9aJEkN8x891LHZ15ZpCvZW5jt6OjBlGmaG/4I+Fe
	AiqR1SDiwTmin21Jt5uRAyGDU5HPkbr55U9BfAaGMY/ot4QEuISb3HwrgwZr//uiExlSnUdHGO5
	GfFL/jIecyC3N4Vea6ttW4GZoxcICdxLsx2rHmTv/5tOw1anMJnB6mVxeVSRPS0nGDXPio31N9u
	rOw/40psc66+fGua8VCTJjizsPxC3Xb+9o+4dEEcZHmTSKeMS+aNI6pw4hefGnWW7OuaUd0vmPT
	2yi4VFA7oCj2Ee5oUUEPSVuTkJ/ihzQhCSzj51C5Qkqb4D5l1rqu3fS0nAOpt1lC8iAUaTqgO63
	p8PlsV2VMCBmJQSQaA==
X-Received: by 2002:a5d:64c8:0:b0:493:c0a:507d with SMTP id ffacd0b85a97d-4abaab633c7mr62280157f8f.1.1795905097224;
        Sat, 28 Nov 2026 14:31:37 -0800 (PST)
Received: from averion.play.pl ([2a02:a313:21ec:9380::3e2b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a680355sm45489071f8f.27.2026.11.28.14.31.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 14:31:36 -0800 (PST)
From: Daniil Demakov <t3127430@gmail.com>
To: riku.voipio@iki.fi
Cc: lee@kernel.org,
	pavel@kernel.org,
	griffin@kroah.com,
	linux-leds@vger.kernel.org,
	Daniil Demakov <t3127430@gmail.com>
Subject: [PATCH] leds: pca9532: Propagate I2C errors
Date: Sat, 28 Nov 2026 22:30:52 +0000
Message-ID: <20261128223052.215375-1-t3127430@gmail.com>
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

Signed-off-by: Daniil Demakov <t3127430@gmail.com>
---
 drivers/leds/leds-pca9532.c | 58 ++++++++++++++++++++++++++-----------
 1 file changed, 41 insertions(+), 17 deletions(-)

diff --git a/drivers/leds/leds-pca9532.c b/drivers/leds/leds-pca9532.c
index c8085427696f..09735f06c890 100644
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
@@ -442,14 +462,18 @@ static int pca9532_configure(struct i2c_client *client,
 					led->name);
 				goto exit;
 			}
-			pca9532_setled(led);
+			err = pca9532_setled(led);
+			if (err)
+			    goto exit;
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

