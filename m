Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271957;
	b=JXLxARvdQ6EFGmgKHZJ/LQxEa7w1H4UkLwDiPRtWPuctZVi/lX3SEb9uOVEwqMqMD5q/
	 zpG/pKbfuuZBdQ47RX6XnKeyKwhylKmldM4xa1UQcZjCOncWFvLdFUIK7RBqyc73t0sjM
	 cZRPjRNCHGCXqtVLhH1cPmFSWzVBaErpVbcPWoblR5s4L26dBgDKlUIYYPeX5sTDwRP06
	 CVdMIwjPtWHxiK0aKvQpSgV4gQPmhUeyUNpSOKNBYwLC5Fz99dVtTKk8pD0gMw81nYvwG
	 8KmnCBYi5E0r96g3e/QAlbxEKyCkf7zHVzhdLhjsZPWWBXI0DFLHPHi9SJhX4L5mjog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=GAoCr99p1eJ9FyCgN37QaqQeCe9x201nPoIrIeJToPc=;
	b=zxPMOelP9czFa1ZK8SJG3R5Kb7ehUivjUuIT1u3OfiknjRihFaAvirXLZKlFq/h74vU4
	 hDEAHATwOHdtn5A6gyPa8y8QTd79Cp5mwqOdpAi+DNoY45k1clBsYFcIANa+TcCGWOpsX
	 /CNKFTmXALWw4WSRluXFHx5CjihwHjIh4dH/dGkOUzAMGYKOm5gEokdCFIe8W8x8u0Nl5
	 3i+BQ5sREJ9DqShx1MPPGqeyUkS4SeDaKv6spE5DsvxhIckUJPbrOq8dN7V7ubqPXXCU2
	 Ozo6pOhNigavxvb61howYnrs2H2xBdyDbBGhDQtlcx0CvRQ2FmbSC2dR3tUFldJfJtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h4q+RZ2M;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2074F606A681
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 18:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2074F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h4q+RZ2M
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f27b91so4314806c88.1
        for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 10:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797271956; x=1797876756; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GAoCr99p1eJ9FyCgN37QaqQeCe9x201nPoIrIeJToPc=;
        b=h4q+RZ2M+Af60jyFhiwE02PJOsloYrQnZPRcIB5WiDLRlALbCmzdMEyVMPS+rBNKXM
         pc+RBuw4Gsm8WYu/dMbVLDJ7UQZ9Tkn7GbonHUXeDW4lb8gytt75u/iFRb7En4RPhQyu
         DHermHFu04tGDctD8hY66n7IC3f1k7Tm1IdAFPAMJo6R9MDdUMA0oR4LBBNLIPpuAafe
         B7VeQnCZIU68KJzl9vMYnLcCdOetoysrSB/u1dePV8sW+8cggj/vH6DisVLIxUqs/+xl
         YEkbufVxAz4NuRR0DxUv2JYJGGMsWQXpGFKN9ffewuRIXXcpPObRbVTtz53DNqllGz6s
         dnGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797271956; x=1797876756;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GAoCr99p1eJ9FyCgN37QaqQeCe9x201nPoIrIeJToPc=;
        b=yziXbH7hKvJQJ+toI9Ngn1r4TkrTppKJ1bu6P5wmIHzhs76J1RM/83V9VFbuwvhiXJ
         RYpeIWQn6AcI9/bd46C9qvfV2/YwJfObfp0jWesMrBZ0WEbuV7KCZv7QcHSdvcQFSHSl
         fCI5CB8aQUJORtrut7EeuQf9uNfd11sG+0+0udLvwv7l/FMpBGaMLOrsx7HocZqu6Oy4
         FpMnmgx+HoyPEXTfos7CaLWw1sUJOpARY08CqWFuarcQAyPfnTD+yGwyiZMgtaZKx+Wh
         6I1ULRW2wHEpeyIf83SnMOmsy0j9nDR8lEIC9GuIJDmoFrO+cEmnRmvTvRKMky81yjQV
         X0MQ==
X-Forwarded-Encrypted: i=1; AL+hErHYr0BZBDD/ah81xPQDIX7X26YjvZRrHMjkzHqbYhQHB2SeMwk4kta3/ylRRb1SqHuRUT8ZN/nx0zAT@vger.kernel.org
X-Gm-Message-State: APuU4Z8xKWmNh2i8tQUj2a9zs7v30wsnNwl3mZMLS4iLyFArTjslO/l8
	4XR2PzLPzwF7IZZmiE/2oeswbd8SQpX8cShCRU10POJY2jouMBd4eploej0W5sZEFM58uaBIuLQ
	NaN6BmGA3MA==
X-Received: from dlgw15-n1.prod.google.com ([2002:a05:701a:cc8f:10b0:1b6:27c4:9f76])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:699a:10b0:1b5:4b48:b9ee
 with SMTP id a92af1059eb24-1b6252bc7afmr4902233c88.26.1797271955827; Mon, 14
 Dec 2026 10:12:35 -0800 (PST)
Date: Mon, 14 Dec 2026 10:12:31 -0800
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181231.526268-1-irogers@google.com>
Subject: [PATCH] leds: max77705: Fix wrong container_of() member on multicolor
 LED paths
From: Ian Rogers <irogers@google.com>
To: Chanwoo Choi <cw00.choi@samsung.com>, Krzysztof Kozlowski <krzk@kernel.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>, Dzmitry Sankouski <dsankouski@gmail.org>, 
	linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In `struct max77705_led`, `cdev` and `mcdev` are separate fields rather
than a union, with `mcdev` placed after `cdev`. Two multicolor LED code
paths mix them up and compute out-of-bounds `struct max77705_led`
pointers:

1. In max77705_add_led(), the RGB branch calls
   `max77705_led_brightness_set_multi(&led->cdev, LED_OFF)` instead of
   passing `cdev` (`&led->mcdev.led_cdev`). Inside
   max77705_led_brightness_set_multi(), `container_of(mcdev, struct
   max77705_led, mcdev)` subtracts `offsetof(struct max77705_led,
   mcdev)` from `&led->cdev`, underflowing before the allocated slab
   object and reading garbage for `mcdev->num_colors` and `led->regmap`.

2. max77705_rgb_blink() is assigned as the `.blink_set` callback for
   both single (`led->cdev`) and multicolor (`led->mcdev.led_cdev`)
   LEDs, yet unconditionally uses `container_of(cdev, struct
   max77705_led, cdev)`. When invoked for a multicolor LED, `led` is
   shifted forward by `offsetof(struct max77705_led, mcdev)` and
   `led->regmap` reads past the end of `struct max77705_led`.

Pass `cdev` to max77705_led_brightness_set_multi(), remove the unused
shallow copy `led->cdev = *cdev`, and split the blink callback into
max77705_led_blink_set_single() and max77705_led_blink_set_multi()
matching max77705_led_brightness_set_{single,multi}().

Fixes: aebb5fc9a0d8 ("leds: max77705: Add LEDs support")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Found by GCC 15.2 (-Warray-bounds=2) on an x86_64 allyesconfig build
(which flagged the underflow in max77705_add_led(), and inspection of
`struct max77705_led` uncovered the matching bug in
max77705_rgb_blink()); Gemini helped audit the warning and draft the
patch.

Verified in QEMU (x86_64 + KASAN/UBSAN) via a temporary KUnit harness
exercising max77705_add_led() on an RGB OF node and the multicolor
blink_set callback with a RAM-backed regmap: before the patch, KASAN
reported a slab-out-of-bounds Read of size 8 (384 bytes past the
832-byte max77705_led object) followed by a null-ptr-deref in
regmap_write(); after the patch, both paths succeed with zero
KASAN/UBSAN errors.

 drivers/leds/leds-max77705.c | 35 ++++++++++++++++++++++++++---------
 1 file changed, 26 insertions(+), 9 deletions(-)

diff --git a/drivers/leds/leds-max77705.c b/drivers/leds/leds-max77705.c
index c5c0ce749277..a46a47dbf8e0 100644
--- a/drivers/leds/leds-max77705.c
+++ b/drivers/leds/leds-max77705.c
@@ -35,11 +35,10 @@ static const struct regmap_config max77705_leds_regmap_config = {
 	.max_register = MAX77705_LED_REG_END,
 };
 
-static int max77705_rgb_blink(struct led_classdev *cdev,
-				unsigned long *delay_on,
-				unsigned long *delay_off)
+static int max77705_led_blink_set(struct regmap *regmap,
+				  unsigned long *delay_on,
+				  unsigned long *delay_off)
 {
-	struct max77705_led *led = container_of(cdev, struct max77705_led, cdev);
 	int value, on_value, off_value;
 
 	if (*delay_on < MAX77705_RGB_DELAY_100_STEP)
@@ -73,7 +72,26 @@ static int max77705_rgb_blink(struct led_classdev *cdev,
 		off_value = 15;
 
 	value = on_value | off_value;
-	return regmap_write(led->regmap, MAX77705_RGBLED_REG_LEDBLNK, value);
+	return regmap_write(regmap, MAX77705_RGBLED_REG_LEDBLNK, value);
+}
+
+static int max77705_led_blink_set_single(struct led_classdev *cdev,
+					 unsigned long *delay_on,
+					 unsigned long *delay_off)
+{
+	struct max77705_led *led = container_of(cdev, struct max77705_led, cdev);
+
+	return max77705_led_blink_set(led->regmap, delay_on, delay_off);
+}
+
+static int max77705_led_blink_set_multi(struct led_classdev *cdev,
+					unsigned long *delay_on,
+					unsigned long *delay_off)
+{
+	struct led_classdev_mc *mcdev = lcdev_to_mccdev(cdev);
+	struct max77705_led *led = container_of(mcdev, struct max77705_led, mcdev);
+
+	return max77705_led_blink_set(led->regmap, delay_on, delay_off);
 }
 
 static int max77705_led_brightness_set(struct regmap *regmap, struct mc_subled *subled,
@@ -188,7 +206,7 @@ static int max77705_add_led(struct device *dev, struct regmap *regmap, struct fw
 		cdev = &led->mcdev.led_cdev;
 		cdev->max_brightness = MAX77705_LED_MAX_BRIGHTNESS;
 		cdev->brightness_set_blocking = max77705_led_brightness_set_multi;
-		cdev->blink_set = max77705_rgb_blink;
+		cdev->blink_set = max77705_led_blink_set_multi;
 
 		fwnode_for_each_child_node_scoped(np, child) {
 			ret = max77705_parse_subled(dev, child, &info[i]);
@@ -201,13 +219,12 @@ static int max77705_add_led(struct device *dev, struct regmap *regmap, struct fw
 
 		led->mcdev.subled_info = info;
 		led->mcdev.num_colors = num_channels;
-		led->cdev = *cdev;
 
 		ret = devm_led_classdev_multicolor_register_ext(dev, &led->mcdev, &init_data);
 		if (ret)
 			return ret;
 
-		ret = max77705_led_brightness_set_multi(&led->cdev, LED_OFF);
+		ret = max77705_led_brightness_set_multi(cdev, LED_OFF);
 		if (ret)
 			return ret;
 	} else {
@@ -219,7 +236,7 @@ static int max77705_add_led(struct device *dev, struct regmap *regmap, struct fw
 
 		led->subled_info = info;
 		led->cdev.brightness_set_blocking = max77705_led_brightness_set_single;
-		led->cdev.blink_set = max77705_rgb_blink;
+		led->cdev.blink_set = max77705_led_blink_set_single;
 		led->cdev.max_brightness = MAX77705_LED_MAX_BRIGHTNESS;
 
 		ret = devm_led_classdev_register_ext(dev, &led->cdev, &init_data);
-- 
2.56.1.987.g2ec0ab4260-goog

