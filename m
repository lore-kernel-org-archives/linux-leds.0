Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790255;
	b=O5nzDtO4P4jkcUayVQSjpePoGW4vDL6D4dIRli+Zab/irA6i4YIjvwLLbigVelMmcqCH
	 4tr5BJ+hMV8BS5eKieFAnWcXAtQ3q3jYurguQjGoKRyBhE23sEy7fi3fP7HnKqYP3+gmS
	 jl6gs97vj5OzJOdPQ9GQfyPfA1a+VZ8TgwM3oRc0A/CqWwPzlFwm8fvrOwEWLltUWbrvN
	 eEC/5ttfiStxxg4t1JuIZ9o1uFmvautaINkPbkQ0YdEJsgPqBDXuItwNSPdWcUQBr+h0w
	 QYToB2uPklDyHfWXQHn9+E91hMyypHrrhaTGqV5QBnA9tsOMS/zZb6szZ/9S2QZ3nTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=27gKDm/mwgip3zR5dw1FLEplVzxhHmA0U6OaEgRvHb4=;
	b=ApmSe/IkKlRo8LTtEN56ivgOO5PExY3MIM6PRQNswOn+TIzSe9At2WLuHURsYpzIR2iN
	 +vzOCUfbP3J+xzRNYxSEvhWRxgKwkraU55qzbqeP1CdSqrHIc2YF/HY8IgakC4rK9DQgs
	 +Nq+52zjnUHFQGYE7tGYsxN8YdHc+MZajna2SgGbKTrERzb7T8flTRLwp5Yjx7i+V7+5J
	 KMoe3nGFvy0XzKhbouZ1CXl7M47u3ws3YqaX+AKVt5kYsi1KnUvcEc936t2iFpdtVXaKn
	 58Rb6WbYqstNRRBmNObVaEDQGMkkgO3QmvNARP7uZc5R9hEyjZI7l93XFzWhmF9izSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Yn4m/y7y";
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 418BB606A683
	for <linux-leds@vger.kernel.org>; Fri,  1 Jan 2027 07:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 418BB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yn4m/y7y
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso67661811fa.3
        for <linux-leds@vger.kernel.org>; Thu, 31 Dec 2026 23:57:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790253; x=1799395053; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=27gKDm/mwgip3zR5dw1FLEplVzxhHmA0U6OaEgRvHb4=;
        b=Yn4m/y7ybn2hTbxYaYDj6t7tXdIVogSabRemCoL5BO7jhrdEXAG/r68RLH7ynAFOnI
         SRDebf+6RFMHIK+OCGTuu3tYaVZE/lkCtd6WbsTnrUmzxYESFIWIOU5NAiMOHZ5oBZRc
         3O2ShrHARZxU9di6k89he6lx32jMdz14S2y7jhnPyJuklcO69pA+R+0fgYMTw2rEB+27
         QTC9LcUxjlI0Qwd6YUJ7IQIklNA+OKnBdy2sOjPUZy3yvDcvEVDeFsCOnEbCp9lBBf+c
         1pSd48fnf8A6AVu9iGuW7HtF+9JfkFh+xjBp+Q+CefIJTEr4g+eLcYkdtq7Cbg8Yi4fr
         RHxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790253; x=1799395053;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=27gKDm/mwgip3zR5dw1FLEplVzxhHmA0U6OaEgRvHb4=;
        b=I3IJpaM+RoDeU2p5I894L+ivMV569/VJPl5PT6aolUC6r2Jl68MIM7L+J1SF5AJNOv
         X+Eo6LLq/1yPi/XTiQiA8oRofJcRPBx1cEJ9gEK1X0hA7Bj5zY77JCw9DWFdaAeWolDR
         f2GHPmNJ35q2Ou1BGcc/NSsqgpJaNni1A7A2djZsjU0IF947Vmh37XhjmHVdNJVjyPXT
         2MzlXF/9S/w30qDgNFS+8T7t+JFXNkxAbCV16jHuccdx5PGaGAUYXn60jV8Im0DY/W38
         zG6heaKKDBsJ5Cjk9W65xyPe9UGaySELBY7wKPZ8u5q+ZNRnnIII2CI6XTiV3UJ9MBLw
         thNg==
X-Forwarded-Encrypted: i=1; AL+hErGcB5SFhyNxGftlazTD5FkCaJ2PP6Juqje57PX2hCx/kX8ocsetmsoe+PVackVW9vw88fP6GBrWO6A3@vger.kernel.org
X-Gm-Message-State: AB4q+uHJh9RukgROWcaSfqjjq8/xDOOH9TkwIIjKWo+vdOw5m29Ag2vR
	J8PJh16wZnXh9vcEq4BJqRX+S1IsJijeiPatvSD3sjr2JeTVkzhT2kJk
X-Gm-Gg: AZFdTZfe9ECb+tOR1Z2g5XJVhDsFK4zlg4+aSqB2OaGU3Ni9kiSuPDncGY/8L4Ua3Rr
	Isupg/ikkuCcjh2rZhJp/DL81q2X+fdVYeAemymdnp8fO4PvwJyrWsz00pfPrFbiyWRJ6hlgosa
	V1Dq/f0+h6caaLTt9weZaEI3vHVY8D7G4Jf1MNuo0er1x57jGC2xELxdbSTdrgTyVvbUPcJez6X
	8bm2Z//5vKNhDme+k7lPY1KA1baGxhxo1FOPSHVDyrqm2jj9RGTciAoiU6TPgXSLXk7iDrSLFvl
	uZFJewXWcZLDMJe3S0iZUv9awZ62NWEJTTzzWYsD0DZx/91NCZbgwAzUA3bwl5FxSnkfefNWvjv
	+SlRdfu3eZ2f34JaoEMBhca4emnsmQ1AW3oPa6FQ4gQgWHN42/uyGGG3P+PgCyBMVnqI76vjPAv
	FBLPT9MIh1UnMHf30HIC6bnF8wIJRK0Im6PX3hHeNYWDKm+2POBFFHMZdrbOZPBXoCuQZ7Sc9tu
	UJ7WhN7GKMHakBH4owx+8iTGD7NHYvOJS8hhF4vHceBipF2VMRA9sateoeo/BGoLk/NK9zf5SFg
	/SoHLHkBzbeRtSZmi2JZodkyr9IGthb3TuAID4bVt2Jp6lIm8yc=
X-Received: by 2002:a2e:be9e:0:b0:3b0:24f1:3eff with SMTP id 38308e7fff4ca-3c254b207bdmr69010261fa.25.1798790253262;
        Thu, 31 Dec 2026 23:57:33 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.57.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:57:32 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-leds@vger.kernel.org
Subject: [PATCH 1/2] power: supply: chagall-battery: use blocking LED callbacks
Date: Fri,  1 Jan 2027 11:45:55 +0400
Message-Id: <20270101074556.176-2-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270101074556.176-1-liu1298662399@gmail.com>
References: <20270101074556.176-1-liu1298662399@gmail.com>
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

Both Chagall brightness callbacks write LED registers over I2C. The
LED core may invoke brightness_set() where sleeping is forbidden, while
those register writes can sleep.

Use brightness_set_blocking() for both LEDs. The LED core can then
defer updates from atomic context, and synchronous callers receive
I2C write errors.

AI helped review and draft the changes. QEMU/KUnit checked context and
injected regmap write errors.

Fixes: fbc1d056d3f3 ("power: supply: Add driver for Pegatron Chagall battery")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Validation: ARM32 object and Tegra30 Chagall DTB; QEMU/KUnit LED core
callback context and synthetic regmap failure. No Chagall board test.

diff --git a/drivers/power/supply/chagall-battery.c b/drivers/power/supply/chagall-battery.c
index 23836ae96108..a7bdc6eab972 100644
--- a/drivers/power/supply/chagall-battery.c
+++ b/drivers/power/supply/chagall-battery.c
@@ -46,22 +46,22 @@ struct chagall_battery_data {
 	u16 last_state;
 };
 
-static void chagall_led_set_brightness_amber(struct led_classdev *led,
-					     enum led_brightness brightness)
+static int chagall_led_set_brightness_amber(struct led_classdev *led,
+					    enum led_brightness brightness)
 {
 	struct chagall_battery_data *cg =
 		container_of(led, struct chagall_battery_data, amber_led);
 
-	regmap_write(cg->regmap, CHAGALL_REG_LED_AMBER, brightness);
+	return regmap_write(cg->regmap, CHAGALL_REG_LED_AMBER, brightness);
 }
 
-static void chagall_led_set_brightness_white(struct led_classdev *led,
-					     enum led_brightness brightness)
+static int chagall_led_set_brightness_white(struct led_classdev *led,
+					    enum led_brightness brightness)
 {
 	struct chagall_battery_data *cg =
 		container_of(led, struct chagall_battery_data, white_led);
 
-	regmap_write(cg->regmap, CHAGALL_REG_LED_WHITE, brightness);
+	return regmap_write(cg->regmap, CHAGALL_REG_LED_WHITE, brightness);
 }
 
 static const enum power_supply_property chagall_battery_properties[] = {
@@ -217,7 +217,7 @@ static int chagall_battery_probe(struct i2c_client *client)
 	cg->amber_led.name = "power::amber";
 	cg->amber_led.max_brightness = 1;
 	cg->amber_led.flags = LED_CORE_SUSPENDRESUME;
-	cg->amber_led.brightness_set = chagall_led_set_brightness_amber;
+	cg->amber_led.brightness_set_blocking = chagall_led_set_brightness_amber;
 	cg->amber_led.default_trigger = "chagall-battery-charging";
 
 	ret = devm_led_classdev_register(dev, &cg->amber_led);
@@ -227,7 +227,7 @@ static int chagall_battery_probe(struct i2c_client *client)
 	cg->white_led.name = "power::white";
 	cg->white_led.max_brightness = 1;
 	cg->white_led.flags = LED_CORE_SUSPENDRESUME;
-	cg->white_led.brightness_set = chagall_led_set_brightness_white;
+	cg->white_led.brightness_set_blocking = chagall_led_set_brightness_white;
 	cg->white_led.default_trigger = "chagall-battery-full";
 
 	ret = devm_led_classdev_register(dev, &cg->white_led);

