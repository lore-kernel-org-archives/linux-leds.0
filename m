Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044642;
	b=4WU8pUmcv6/VyS4n5QoUkuO3G87a+NH7zHZHHz9EhaSNuu6Zg9qkc8Kf+94I8Gv95S0z
	 IBVFhXVwLpHb/iJKr8+XfM/RBqRSLXg4xG3ECohCeeyL9bBI5/wmNxhlfYkDppA4JKM0O
	 +hitkFa8oZMGVEeelx2RWMKkVBkh+eUfzkZPOa4OrqIbpRP0VAJNSu52DP3B+B0cBWXr3
	 rRucVRF/MqvCfuP0BSXNo5LWBQZb/0w/vJfNbrK+8Pnn+o57gDW1OtWnbxwF7IBfhim5b
	 Xf/NrQgT2bNVA+B499zYPfn5nupDhBWYDp4HbTHJEp/ric95lNHQOGY8Gp0w3Nvu9gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6fnAc31j9sF4iD/Xp3bOod3sklqU8MG79xhm4FEaFmM=;
	b=LQobWritQ1nOUCe6+PQXXniBt/D5fFtAe0uZj/7EbTnq6c/toNwOjp0i4VQzwTBOgggR
	 tMmDxc99xn6VozCksNxwB7Y6Tx9WqKHuXmyCeEm+l5V0seF7H3EalOtciG2p3x1oJL0AD
	 tHAQc+cZg7569L3je4zNXNrxVCWe2iIppSqsUpPzgPfhaFTKAFO4YWcqmyL7u4n3Qg8/f
	 T4Xr8PIZek4Z7b9Muor6TprniW59VLKO+yncKTuC7VPC7IQp6Y5tzMyzBNORT1+4U0Cpm
	 9+fnaWFDJqskzWCuf8xk2077Tz0xDColuDspS0JRypiQFEnpoFN/SzRT5/X9MJR7C/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T2SUiZqs;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 401C3606A329
	for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 13:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 401C3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T2SUiZqs
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3678f64d078so12227352eec.1
        for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 05:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796044640; x=1796649440; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6fnAc31j9sF4iD/Xp3bOod3sklqU8MG79xhm4FEaFmM=;
        b=T2SUiZqsgannk6am+Yu6otXMYdtXLuWPAc1TvDC08hdDoYlZVLqCHsuXxFy1SR45NZ
         1MMeM1td3MuTcC6jkvmE3MZMgsZtzWI+CFNt3qAYHgxhYJuq8NGK3p+XYu67mmj58rX7
         IwSkeLMxgClyG6y6UL15qQOrsdG7A8Nc5d4ghYcL9lwWKZv9i64WOxnCsR5zE+UcJKf+
         MvrihkWl0Ya3og71YJyLqPqAXTS/dO0M+0lhTQLToj0Rnwld0OU/MO6LmSDobG1pA2ip
         mIIUnI2ZnP7A/17dA9tm2l/i5f4LrQjg4tC/DScoIJuPoxLQt8BvIkshoS4QHO0kfyPT
         7XtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044640; x=1796649440;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6fnAc31j9sF4iD/Xp3bOod3sklqU8MG79xhm4FEaFmM=;
        b=0QgCskeER1UWNu7PsQRreyIbMtNmIQtcwOcf8HAS0EsmGJHTbmnA9vZ77iSm4XVgKo
         xr4gkpgky3h/IRJgLrK1zfL0RoWTEVFuIOUegl+Tcf8Zz+Ra9BDO9HPhITUtY2nj1rI5
         Nuh8uAbxqthc0lYmAy4Dpt+sxx+O5KdVqJZnfbWHmYxlccoH9cpp08uz4NtyXMhPhf9M
         +il0J5NOTtD4RoI0WbOn7LyiLo07Eg3H0+4G5fzUo+Wy6DaLL0Xs4QroF6EdDSHrQYPD
         +WB7TghO3kZTgV0oc1vh9oKE6fj9CSK0Cydhc/Luxiv1x4a+IcAxFzPh2nvKwhme2gfn
         3Jkw==
X-Forwarded-Encrypted: i=1; AL+hErFfqf4vqYNPUmwohki6TnSQIhuax7kUHGq1tJkel2qmuFZAOt9gAlAUjudSEAcgNArtNgCij1pzXfSR@vger.kernel.org
X-Gm-Message-State: APuU4Z+yK+BDm2ZkX7SFmPY/sEKsKDtSylXTxbjXTOxWCtsUCzIwzWD9
	kNXSjrvR05Y/t6zeZoFOD3jDoz1KzyBdEjfPb6+a6rLmspKMAJlVNxTM
X-Gm-Gg: AZFdTZfZ5xvnOtgRnPc2ksHtfKrAs29VtYtRVLwqtdC2BI8Bgu8EDgmzi7KOrAp025u
	eEx5bO4WFcbr1LLyuwysWVCFSHyX7nksnHabHfe+Xrq/f6dsM3z5jd9jpaae1QRNsHs/m0EPil4
	bLdsk3QNmindHPdFFt5JoXZjBNJ0TLSe8VEI6pMuk6+0I2E03IcfG2lWyCzyNwC/kbEN7ey1xMG
	0/B0PUlh4lRTnm1un8pJP2Erw46uFJe/FCFzz6YooW7p/2iCfioDgwAQfNIMyAo2snsOgnAFEWa
	CEl7PPA36Feet0HLE1VmbH//sHz9JWHEt9qy7EQeQhUQ/+ZvBV8YvRGzfvlF0JNBc2LTs3RCeD5
	6Q78hZyBgHx6tmjkzoG7imVxgNSJh+b0Ki07mDJUx9O+O8k3zavjLZsn9yiFebJMMAzfropqyfA
	8eNEVhbkMWqWGpASe7rc5k44aLlJUfEqc+1uyV68rU1ErvpN3C1X5CojLb4aGP37xQpwF8FwXbc
	QYqANfNCI9CAr1942ypK4Mr9C2xDzt10k0UgCcuob92HNI13lsyRO4S8Crl4maWzap4Zm+aWhHi
	+rDzglB3fbAXWQuAxQEsCPkN5vEX
X-Received: by 2002:a05:7300:f797:b0:386:95e7:848c with SMTP id 5a478bee46e88-38695e79009mr29724963eec.7.1796044640297;
        Mon, 30 Nov 2026 05:17:20 -0800 (PST)
Received: from ThinkPad ([192.220.23.71])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386992b404bsm84150401eec.1.2026.11.30.05.17.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:17:19 -0800 (PST)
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
Subject: [PATCH v5 6/6] platform/x86: thinkpad_acpi: Add a keyboard backlight auto-mode trigger
Date: Mon, 30 Nov 2026 21:12:52 +0800
Message-ID: <20261130131252.80436-7-kmatzkaczor244@gmail.com>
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

On ThinkPads that advertise the auto mode in MLCG bit 20, expose EC
level 3 as a private LED trigger named "tpacpi-kbd-auto".  Select
LEDS_TRIGGERS so that the trigger is available in stripped-down
configurations.  If registering the trigger fails, register the
keyboard backlight LED as before.

Activating the trigger writes EC level 3 and records it in the cached
level; whether the LED is hardware-controlled is derived from that
cached level, so reading brightness returns -ENODATA while the trigger
is active and the EC is in auto mode.  If the EC is already in auto
mode when the driver loads, make the trigger the default one, to
reflect a selection made before the driver was loaded.

A sysfs brightness write leaves auto mode through the LED core's own
trigger removal.  With CONFIG_LEDS_TRIGGERS_HW_CHANGED enabled, the LED
core also switches between "none" and the trigger in response to
Fn+Space, or to a procfs write that leaves auto mode.

Deliberately unchanged: max_brightness stays 2.

Signed-off-by: Qiling Zhu <kmatzkaczor244@gmail.com>
Reviewed-by: Rong Zhang <i@rong.moe>
---
 drivers/platform/x86/lenovo/Kconfig         |  1 +
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 60 +++++++++++++++++++++
 2 files changed, 61 insertions(+)

diff --git a/drivers/platform/x86/lenovo/Kconfig b/drivers/platform/x86/lenovo/Kconfig
index 516594993..77d159a3a 100644
--- a/drivers/platform/x86/lenovo/Kconfig
+++ b/drivers/platform/x86/lenovo/Kconfig
@@ -83,6 +83,7 @@ config THINKPAD_ACPI
 	select NVRAM
 	select NEW_LEDS
 	select LEDS_CLASS
+	select LEDS_TRIGGERS
 	select INPUT_SPARSEKMAP
 	help
 	  This is a driver for the IBM and Lenovo ThinkPad laptops. It adds
diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index c81f36775..f8d2f2eb6 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -5218,6 +5218,27 @@ static bool kbdlight_is_supported(void)
 	return status & BIT(9);
 }
 
+static struct led_hw_trigger_type kbdlight_auto_trigger_type;
+
+static int kbdlight_auto_trigger_activate(struct led_classdev *led_cdev)
+{
+	return kbdlight_set_level_and_update(TPACPI_KBD_LIGHT_AUTO_LEVEL);
+}
+
+static bool kbdlight_auto_trigger_hw_offloaded(struct led_classdev *led_cdev)
+{
+	guard(mutex)(&kbdlight_mutex);
+
+	return kbdlight_brightness == TPACPI_KBD_LIGHT_AUTO_LEVEL;
+}
+
+static struct led_trigger kbdlight_auto_trigger = {
+	.name		= "tpacpi-kbd-auto",
+	.trigger_type	= &kbdlight_auto_trigger_type,
+	.activate	= kbdlight_auto_trigger_activate,
+	.hw_offloaded	= kbdlight_auto_trigger_hw_offloaded,
+};
+
 static int kbdlight_sysfs_set(struct led_classdev *led_cdev,
 			enum led_brightness brightness)
 {
@@ -5245,6 +5266,35 @@ static struct tpacpi_led_classdev tpacpi_led_kbdlight = {
 	}
 };
 
+static void __init kbdlight_init_auto_trigger(void)
+{
+	struct led_classdev *led_cdev = &tpacpi_led_kbdlight.led_classdev;
+	int rc;
+
+	rc = devm_led_trigger_register(&tpacpi_pdev->dev, &kbdlight_auto_trigger);
+	if (rc) {
+		/*
+		 * Auto-mode trigger unavailable; basic backlight
+		 * control keeps working.
+		 */
+		dev_warn(&tpacpi_pdev->dev, "auto-mode trigger unavailable\n");
+		return;
+	}
+
+	led_cdev->flags |= LED_TRIG_HW_CHANGED;
+	led_cdev->trigger_type = &kbdlight_auto_trigger_type;
+	led_cdev->hw_control_trigger = kbdlight_auto_trigger.name;
+
+	/*
+	 * The EC does not keep the level across boots, but it may already
+	 * be in auto mode when the driver loads: Fn+Space works at the
+	 * BIOS or disk-encryption prompt, and while the module is
+	 * unloaded.  Sync the initial trigger state with the EC then.
+	 */
+	if (kbdlight_brightness == TPACPI_KBD_LIGHT_AUTO_LEVEL)
+		led_cdev->default_trigger = kbdlight_auto_trigger.name;
+}
+
 static int __init kbdlight_init(struct ibm_init_struct *iibm)
 {
 	int rc;
@@ -5265,6 +5315,9 @@ static int __init kbdlight_init(struct ibm_init_struct *iibm)
 
 	tp_features.kbdlight = 1;
 
+	if (tp_features.kbdlight_auto)
+		kbdlight_init_auto_trigger();
+
 	rc = led_classdev_register(&tpacpi_pdev->dev,
 				   &tpacpi_led_kbdlight.led_classdev);
 	if (rc < 0) {
@@ -5285,6 +5338,7 @@ static void kbdlight_exit(void)
 static void kbdlight_notify_level(int level)
 {
 	struct led_classdev *led_cdev = &tpacpi_led_kbdlight.led_classdev;
+	bool was_auto, is_auto;
 
 	lockdep_assert_held(&kbdlight_mutex);
 
@@ -5295,6 +5349,12 @@ static void kbdlight_notify_level(int level)
 	if (level == kbdlight_brightness)
 		return;
 
+	was_auto = kbdlight_brightness == TPACPI_KBD_LIGHT_AUTO_LEVEL;
+	is_auto = level == TPACPI_KBD_LIGHT_AUTO_LEVEL;
+
+	if (is_auto != was_auto && led_cdev->hw_control_trigger)
+		led_trigger_notify_hw_control_changed(led_cdev, is_auto);
+
 	kbdlight_brightness = level;
 	led_classdev_notify_brightness_hw_changed(led_cdev, kbdlight_level_to_brightness(level));
 }
-- 
2.56.1

