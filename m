Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044566;
	b=TyyEB4iH6gIE1YIuQLfKUGXhlfTmFTl232nzCcJn9M8g01uJNMI3c1aSNSe3ypAJuAYg
	 3zpCEoTbZX6AzSwjziEaEb71rbe+tXJ5ogThsmaech4t9/9if9LSjDQHhWhEAD7Ey1XmK
	 kf1kBCECkyRJhtV2tG02NCscAbkoJ31B+OYjkOdXxOw/i3iR5n+uwO5StMalAS4gB37QN
	 V141xXiNX38F6bINzy6YQNDFYP3XMRvFjs5NTmpsJGhvkoYDlTqqZwHRjsWGcvJB/40Yi
	 RfpaL6xl8c+ZB/bbcXsWApQC8oKrHM+FxJjkq0Yz3k+3Vxnd4re9oxjuDrPMKM2u6mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XS9SB+t3pm7GH6TgKy6ewWaWTrIdahOUvUWXmsQpS3g=;
	b=RThKToDEAqSeAR7PdMxl+L4SesqRwxkhIwFnHFoVHVy1xnXopjzGuvwQS4dcgkKDJ66m
	 2g1Wx5+sUmbL7WBD/NnG23/v6djFAiz0T71/wicaw+OqKqKZfubi9XUtffgfGi1tNR9Ew
	 ACTWee2VXh+LSZCHi6s213Ia4fbLTg3hjLAM73htEshpHkovSqLcZwEOFLhmFtaPTP+xi
	 QYI0YnXmeVxixjNrOU0r2NvmmWpPwKgiHan3luS1gJEOxYnCPWOwJf1V3fYtsXbZKaWJT
	 P5ZzaHgquKU7/m03+gggSkt6/J3/sMWe8wBzVvtapc8GUlu0TM1rCOd9kpLcTrrFDTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wXnY06fy;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1059606A320
	for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 13:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1059606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wXnY06fy
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3862cc30b3aso2530521eec.0
        for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 05:16:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796044565; x=1796649365; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XS9SB+t3pm7GH6TgKy6ewWaWTrIdahOUvUWXmsQpS3g=;
        b=wXnY06fya6hVsVx0vzT1zIS2ps8VPavebktJ59jrA3h2qJvqvzw/sQMPFFnhZPU+bW
         iC0CuXGF7N/LEI4DyosqlaPqUXbbnVnE+R2CIf2e7Cg0t51jisg/rR64p/nsBh1ov9US
         SrsnSGGSIF6eMnOduMUaDQbbOG30a1lYK6ezobivOJ5awOebZk9V+EV489ZSareS2AxV
         w49lpI77sa1okE41TpTjBMxJS6Ya/Lf3OCgF/orHbZ9p9+27v+sBSadYTLQ3ow8Loo6W
         g60Wrdb4woe7X1R58utBLisCEB05/7CAyOfLBqQh6eGTLvb6nGK589dEOQQsALxTNoAF
         o1uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044565; x=1796649365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XS9SB+t3pm7GH6TgKy6ewWaWTrIdahOUvUWXmsQpS3g=;
        b=Hh4LSZQaKLQ2JvFteY1rqLNDxvY1vXsXty8wCj3Azts3IzwwTcgfLVnV3lPqlBFcld
         jcX+LzK6neaMRaeR7ME5IqTIMJm4MMN0r02O8vH+ZbtsZr6ensYGRMkH6pFvIFuMSobx
         tCYARo3KK3A9f9u/J/++k5nIsisJyk4tq8V4+47Mti9Y4+P8ecgr0dFUk3gDm81Vdn9C
         BqHQQYZK7ugh5bo8qRFlAD9pPNkyKgNvUw073URMy99nLxoxY82tiF6Tu7prkPVcRzxt
         BoyJhCIjGcGutcan1RdNUvABGx0XYPeQk4b/qf+Vt18H31dVozPHvCtzFp5GS5CLNsAk
         58ZQ==
X-Forwarded-Encrypted: i=1; AL+hErE4mAVrXgpzJmXEnhIYN1jTKveMC0nNLWYOUCdM2Fyfl5RvlmJvYSdR6jPhLMEvurIUEDs/wZjRKJtJ@vger.kernel.org
X-Gm-Message-State: APuU4Z+sTRRiB2MFiHxBB/egX44FUIoD83goCg3lfmLNB54OJ43C0Zqx
	xw/GYiNQ0RgAp+4nMAoirJUQ9+0DKiYaV87L94bxu+xu7rGdCbMAjIUE
X-Gm-Gg: AZFdTZeV1tPOIwaN2V6UOacPyixQko7lH8wnzLWXcyTtq3VfwpzIX6KuceTQFhE6Y80
	EwpvoLuMuSBDs/YSTXpzli4wnFyL9HLToRxkjITyZguZ46p+TmCPGnkLTsNJwgPxuY3k5TyzrHl
	rcwYj73mJ31amw2Qk+NCsDeQrMM46Nsp4v3NyD9NcE4IWjEYoSCfLm+/zoCCV+16TT7LKII/92Y
	OVit8dlQNpAH/vXuPoEojMIz9EIZtMkwI/P4u7DjWF2qOrunkcKtBs5n6F0fuGtqeSePG1pgMx6
	TVtwJfndaoFd+oSPRELGapHDz/1LB7My7NBDftp/uerPNmXTXVZbeWaZaZGO+H62tq6eYvQbR/2
	Y3IBfhWMjUoU3AGR+ihw8ZELLCT40KRuphb9nAIUqXwKVpUdSf9NKR1F4erI6Y2r3P9v+ROSySn
	eGxOVznbg5Ho8PoV5/gn/95YtNqBppkgzI+/0ZB4ShBRXkbO7hfDB+0Myj4MHNvPNCSHJviaoKv
	9ajecLh01vJ75xPveOjKR+DoLo/n0ZmrbFgvFerFeF51StFWwq9eWhCRWKVOouaJjiVew/Irmwc
	ncv2cVdncXxavYEiQLe71zlspEiW
X-Received: by 2002:a05:693c:88ce:10b0:387:13e7:d0bf with SMTP id 5a478bee46e88-38713e7d611mr1361809eec.12.1796044564841;
        Mon, 30 Nov 2026 05:16:04 -0800 (PST)
Received: from ThinkPad ([192.220.23.71])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386992b404bsm84150401eec.1.2026.11.30.05.15.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:16:04 -0800 (PST)
From: Qiling Zhu <kmatzkaczor244@gmail.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Henrique de Moraes Holschuh <hmh@hmh.eng.br>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ibm-acpi-devel@lists.sourceforge.net,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	linux-leds@vger.kernel.org,
	vishnuocv@gmail.com,
	vsankar@lenovo.com,
	Andrea Rabbaglietti <rabbagliettiandrea@gmail.com>
Subject: [PATCH v5 3/6] platform/x86: thinkpad_acpi: Don't poke keyboard backlight's LED core brightness
Date: Mon, 30 Nov 2026 21:12:49 +0800
Message-ID: <20261130131252.80436-4-kmatzkaczor244@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130131252.80436-1-kmatzkaczor244@gmail.com>
References: <20261130131252.80436-1-kmatzkaczor244@gmail.com>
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

A write to /proc/acpi/ibm/kbdlight writes the EC level and updates the
cached level under kbdlight_mutex, but then assigns led_cdev->brightness
directly after releasing the lock, without telling the LED core.
Commit 06da5325d02e ("platform/x86: thinkpad_acpi: Stop setting
led_classdev brightness directly") already removed this pattern from the
sysfs path but had to keep it for the proc interface, which has no LED
core path of its own.

Stop writing to that cache.  kbdlight_set_level_and_update() now only
writes the EC level and updates the cached level, under kbdlight_mutex;
the sysfs path uses it, as a write that already goes through the LED core
does not need to be reported back to it.  The proc write path instead
calls kbdlight_notify_level(), which updates the cached level and reports
the new one through brightness_hw_changed, like commit 07f48f668fac
("platform/x86: ideapad-laptop: add FnLock LED class device") did for
the ideapad FnLock LED.

Signed-off-by: Qiling Zhu <kmatzkaczor244@gmail.com>
Reviewed-by: Rong Zhang <i@rong.moe>

---
After a procfs write, led_cdev->brightness can retain its previous
value.  This is acceptable:

- Reading the brightness attribute calls brightness_get(), which reads
  the level back from the EC and refreshes the cache.
- At this point in the series, kbdlight_suspend() also refreshes the
  cache before suspend, so led_classdev_resume() does not write a stale
  value back.
- Software blinking may pick up the old value as its "on" level, as it
  can after a Fn+Space change.
---
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 44 ++++++++++++---------
 1 file changed, 26 insertions(+), 18 deletions(-)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index 3ef857542..80601ed2c 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -5113,12 +5113,11 @@ static int kbdlight_set_level(int level)
 	if (!hkey_handle)
 		return -ENXIO;
 
-	guard(mutex)(&kbdlight_mutex);
+	lockdep_assert_held(&kbdlight_mutex);
 
 	if (!acpi_evalf(hkey_handle, NULL, "MLCS", "dd", level))
 		return -EIO;
 
-	kbdlight_brightness = level;
 	return 0;
 }
 
@@ -5147,6 +5146,21 @@ static int kbdlight_level_to_brightness(int level)
 	return level;
 }
 
+static int kbdlight_set_level_and_update(int level)
+{
+	int ret;
+
+	guard(mutex)(&kbdlight_mutex);
+
+	ret = kbdlight_set_level(level);
+	if (ret)
+		return ret;
+
+	kbdlight_brightness = level;
+
+	return 0;
+}
+
 static bool kbdlight_is_supported(void)
 {
 	int status = 0;
@@ -5195,7 +5209,7 @@ static bool kbdlight_is_supported(void)
 static int kbdlight_sysfs_set(struct led_classdev *led_cdev,
 			enum led_brightness brightness)
 {
-	return kbdlight_set_level(brightness);
+	return kbdlight_set_level_and_update(brightness);
 }
 
 static enum led_brightness kbdlight_sysfs_get(struct led_classdev *led_cdev)
@@ -5253,20 +5267,6 @@ static void kbdlight_exit(void)
 	led_classdev_unregister(&tpacpi_led_kbdlight.led_classdev);
 }
 
-static int kbdlight_set_level_and_update(int level)
-{
-	int ret;
-	struct led_classdev *led_cdev;
-
-	ret = kbdlight_set_level(level);
-	led_cdev = &tpacpi_led_kbdlight.led_classdev;
-
-	if (ret == 0 && !(led_cdev->flags & LED_SUSPENDED))
-		led_cdev->brightness = level;
-
-	return ret;
-}
-
 static void kbdlight_notify_level(int level)
 {
 	struct led_classdev *led_cdev = &tpacpi_led_kbdlight.led_classdev;
@@ -5332,7 +5332,15 @@ static int kbdlight_write(char *buf)
 	if (level >= 3 || level < 0)
 		return -EINVAL;
 
-	return kbdlight_set_level_and_update(level);
+	guard(mutex)(&kbdlight_mutex);
+
+	res = kbdlight_set_level(level);
+	if (res)
+		return res;
+
+	kbdlight_notify_level(level);
+
+	return 0;
 }
 
 static void kbdlight_suspend(void)
-- 
2.56.1

