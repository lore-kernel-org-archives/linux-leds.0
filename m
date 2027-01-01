Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790422;
	b=XFQzbtnuSpe26e4oYuBkRCrNb2JgjDjx8Np7OTlbBrCQygKfTNq98DI6HK/Njr1jKEVd
	 wtVnqDo4J/C4NXjDwtEpl1+39hT6c5FJ4eAk7I5Mam0G7XmgYpCTknO8BIzvx0J7ZS3PO
	 fLW5v+YpzOacqdJuHhAC7KOHzZ1FqEs7hTsJQTwx923bqdexf92ZeodZg5MVDqvl8AGsE
	 xPFwRp091iZtnWJJiI6qjpyO6UHK69R/YWWtXuVJVZkOj+8+iH1/uccoZGgbn8zNXzdNl
	 JRRHquPifkFxh5ZvnQYhpJfCNEHEBNzGIfUB5rryylLvX7OdriZpOc2u9u7rmNBW9eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5jdwe7Aky5K3Jwo6le1N5/3aONUCIx1M64Dc9/Z75JQ=;
	b=gt62DGDnasAXPpAc0MqVGnzZQkjOKrOMi0a8S05aEbadLLLubyhuQrc/Z9A5fbrvuuhY
	 9Iv6Z30X6aptdOQTV/i11F+r86c6FEFRUTwGEbWu8bd4opvUDgyNokxDDj+SzVQ4Y+pAh
	 AyH5q3fQSI1FrEo5uTjB/c13lu+LRUBKbGRTmvTu9bPY3jd6C7ApjnJAIGZJTY2XAGwE8
	 mPavxXTlrmksYbNQgejz1xKxaurE5E1oPbzqWv3dZ9ZAiziTCdP5ZrIpV8JFujTnfZ4gA
	 v5GsOSOIEQMYvuJ0FP9ow8l78jifWId5fE+/cyiQMW36w/G85LGlti+HjknEYyxRT+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BWAML64Z;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3873606A31F
	for <linux-leds@vger.kernel.org>; Fri,  1 Jan 2027 08:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3873606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BWAML64Z
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c5d8986e6eso4512711e87.1
        for <linux-leds@vger.kernel.org>; Fri, 01 Jan 2027 00:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790420; x=1799395220; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5jdwe7Aky5K3Jwo6le1N5/3aONUCIx1M64Dc9/Z75JQ=;
        b=BWAML64Z3P4JvGWdcS4uvghBQN0XQCTEOrTG+cRywHJa100X3crmZligDFkiKS4sc0
         3L2ab1+zWQXnbZ/5ZqeHwsei1Pdr+V2p00xdxZ+ydDi5tg+ATCAww9DjO3kmiKMLDITW
         SX5xLM1N5W0BLcQz3K6ciazHBMgD/EwbSxvEbGk2RmLFblR1gBwAoDJ3DbfBiXkqXSu9
         h2GhJJvssdGUCJFDULHeJzBYidmpHG6DSyfQY579fk4yarymd4d2zFdcj74Ig/PL+47v
         dMY0i0aOtLxPKU7MLDWgWIE0vrE2Et3I769fOLZNLTMVI7Nj8s0RnBlRXyBVqXmcx7dq
         uaaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790420; x=1799395220;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5jdwe7Aky5K3Jwo6le1N5/3aONUCIx1M64Dc9/Z75JQ=;
        b=duCXH4SS8UJILefoUDgUcWVF4a2szgg4eYr6z+nAsfRe4zsLL03TlThNmmtrZg1Sq7
         3gsmX3N3hSb8Pg0wuT5VVs4aTrPRfQ7M4Vm0/mslBD81bpDDE6sYuW+T4rtKc75dFANJ
         syUxgSBjxwJrIAZTf+eqbYpVCkwPkJjC2ozmrvPPt/1moHvm8I77Vs9DWKhARE6S8n2U
         70jy0sILIHrHD2fnUBEgkqfCFDBfh3FiwvAaeoPAFDjN0S8gv0ljbL/0J1ODakaaKsXP
         GSfCsvcK5EYUdkPVBwE6jpjzG7Lbyndsx6dUseIe+n5Pfkr+QBjNhUXZTU3VyPHG09G3
         1nRg==
X-Forwarded-Encrypted: i=1; AL+hErFzchpSeMHi5sc0xG3a8zjyFS7odTY4PgM9cFYOowsGjI4pVY5ZaeLw/TNkQ1IIhrWNzcUhNhFNqT6W@vger.kernel.org
X-Gm-Message-State: AB4q+uHYLBApV2IGWq5cWH/GOrUtshaA6VPIJhMtnUC5ruq9n16uU6qe
	7Y7boZIsaWumyoJfLbMFMcAHFXfi/2DEKS8JXBXdVRyR9QXqdLzg4GxVqpS2795XsOc7uA==
X-Gm-Gg: AZFdTZdM8/yEbmI9jRc0nLxZ1prRx+HZhYekQigCihAHgstLvOVsESzuwCWFxjE5dDx
	cE9ObD3Qbu9u/2CrFuMcqQdi07o8kz/+SJMieuzgCMiYNJZrsWRH2v4wEhka3JgYrqpXEvCiAoB
	1GjUbuxptr24ZCN85KJCRL2rlpD79cYS5JnD0bG7BOCEwHI1NaT5gDQjD48lsWY3rOfe4EwunLt
	t5lsRauxH/3pLE38NBpZZjohwNiJ/BoNKqeQpuSv3oqNYMsm+dG8spaL6fGcT8V/kNiCsVIn0Q9
	ZcoNuYwK+zCSnze2fsgV1AtHJBncJ0dPergcY+oGK9JTQmpxfQP29EQOAvMw/J4xqc4Gf3QmAD2
	6r+kFBR7Jq3KqKt/QTu9ZsQMzzU4A/end6YJZ2FKmSrRG1TOgYeAgtLPU59V6xZzMCR2gTx0cb8
	2W1280LhiqDqJyfVvJDbxkUnCD6ROYvLbizPov+ITDlUWb2cMYEpaDEpRjln1i55TOFTbL5NR9c
	nmP2O8QOIWWF5whSvEUMyj66+mNsrfmcdB7ujrDfb6INPsV4+PCmo2JNbuLP7QAmNwTNkOCYtD7
	JTSHwnLCoqNZogphXEAcNJdVp98+zc+Tii2FXQt92RIc1706XpI=
X-Received: by 2002:ac2:4e01:0:b0:5c7:7d1d:159e with SMTP id 2adb3069b0e04-5c77d1d3209mr339242e87.43.1798790419735;
        Fri, 01 Jan 2027 00:00:19 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.00.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:00:19 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Lukas Timmermann <linux@timmermann.space>
Cc: Pavel Machek <pavel@kernel.org>,
	linux-leds@vger.kernel.org
Subject: [PATCH] leds: as3668: use blocking brightness callback
Date: Fri,  1 Jan 2027 11:45:57 +0400
Message-Id: <20270101074557.366-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AS3668 brightness updates read and write registers over I2C, but the
driver uses brightness_set(), which the LED core may call where sleeping
is forbidden. An update can therefore sleep in atomic context.

Use brightness_set_blocking() and return I2C errors to synchronous
callers. If selecting the channel mode fails, do not write brightness
as though the mode had changed.

AI helped review and draft the changes. QEMU/KUnit exercised LED core
dispatch with SMBus errors.

Fixes: c7dd343a3756 ("leds: as3668: Driver for the ams Osram 4-channel i2c LED driver")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Validation: ARM32 object and Exynos5250 Manta DTB; QEMU/KUnit LED core
callback context and synthetic SMBus failure. No Manta board test.

diff --git a/drivers/leds/leds-as3668.c b/drivers/leds/leds-as3668.c
index 004a570224f1..7b8b46b2ae4d 100644
--- a/drivers/leds/leds-as3668.c
+++ b/drivers/leds/leds-as3668.c
@@ -75,18 +75,17 @@ static enum led_brightness as3668_brightness_get(struct led_classdev *cdev)
 	return i2c_smbus_read_byte_data(led->chip->client, led->current_reg);
 }
 
-static void as3668_brightness_set(struct led_classdev *cdev, enum led_brightness brightness)
+static int as3668_brightness_set(struct led_classdev *cdev, enum led_brightness brightness)
 {
 	struct as3668_led *led = container_of(cdev, struct as3668_led, cdev);
 	int err;
 
 	err = as3668_channel_mode_set(led, !!brightness);
 	if (err)
-		dev_err(cdev->dev, "failed to set channel mode: %d\n", err);
+		return err;
 
-	err = i2c_smbus_write_byte_data(led->chip->client, led->current_reg, brightness);
-	if (err)
-		dev_err(cdev->dev, "failed to set brightness: %d\n", err);
+	return i2c_smbus_write_byte_data(led->chip->client,
+					 led->current_reg, brightness);
 }
 
 static int as3668_dt_init(struct as3668 *as3668)
@@ -115,7 +114,7 @@ static int as3668_dt_init(struct as3668 *as3668)
 
 		led->cdev.max_brightness = U8_MAX;
 		led->cdev.brightness_get = as3668_brightness_get;
-		led->cdev.brightness_set = as3668_brightness_set;
+		led->cdev.brightness_set_blocking = as3668_brightness_set;
 
 		init_data.fwnode = led->fwnode;
 		init_data.default_label = ":";

