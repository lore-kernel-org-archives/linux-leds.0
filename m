Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300100;
	b=D0pVgNWw+fXp6nAT0UxSfO9WwRabz0DM6jtNDFVPSSRVrFkQxTsyFpK9nrE9vISWoWHF
	 2tEyf7Gq/DDJUslxmD+iGKOfNvcfPliDXSh2MwLFg3RMthfzCEuQj0DeEKKJeaCfaY7Kj
	 BQYH17xttR1ory/aXvucu6vXGHHctUMBhSotjX6NxL33xfyEv9nvgRMAuqO/IGPsmOG84
	 uDZ7JL2NwqBjZJ7OTthzIuvUXGJ8Tdc9Yh8FrmDbaDrJC/sb70JZAXI4xRGHX2L5P0oka
	 gtKn4rGWgBxwVGEmCxKtCdzwtRY1rD2/TAF9E8l8um106RRAliO/DPBn4VQbCY8NWqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GIeOqNb1dnPWzKbl6qkoDHF/aLIucnglGQVeXbD3xh4=;
	b=WOvDzAhMN+U/nqL7XCo/rVK0cl53faksJQcBnMJWSkvzsz0hyxd/oTLRrFFKp/pE19WW
	 VHGfe/UA/+IEVE6lcqmjmlso7gpLiM2yHvpGisfRZwzmAOcUJaNLaCnd9/W6g3kMbNtSm
	 uKUx1Nt4vJHZWagzTzfrBO0C23y/yaIo2JwhxrM2VHKvshDhdKxml5YDuOv1YuSxB0MrT
	 blP3/FTf/QbWGnDJp/IpnfbkxLvwFNobr8ciLQGuZbA6gR62dBtIMb50VnbhWb160VU1l
	 QjPXjs9S1lsLBYlHb+mlp+eRZl3/lZgY5J7XF3NvWK1f3RPylCgJmnbxRYKWHWGRoDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h0H4a5+J;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A0F606A683
	for <linux-leds@vger.kernel.org>; Thu,  3 Dec 2026 12:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33A0F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h0H4a5+J
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-384caecc2a3so1115661eec.1
        for <linux-leds@vger.kernel.org>; Thu, 03 Dec 2026 04:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796300097; x=1796904897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GIeOqNb1dnPWzKbl6qkoDHF/aLIucnglGQVeXbD3xh4=;
        b=h0H4a5+JhwLdX06E3ntu6zfRIUROBafxJRss2X7eTBMeOXPiWo9mpQvKWcNhgRinOQ
         ygb6EfZZxwRLQJAPyigIefGlzFUdsj+r3IrKk03hAz5zNJnaksqF+ORa0srkJ+QJyGNF
         s73dW+0cEtWEw2akiF76D0cNikvJ2B9v7bwLoH6/95hK5DdzXEAftRWCWbx115LkAm4E
         ml53Z/gdqizZv1Ss0mzaTPtEkJMXwkJc6XI2ATjy4pzloPx7hEJCTqqKSOpZRPLlmEWb
         uCyc18Qnggt4Fu+xKBrYr2u+3fL84TZXjnaQUjnreseisdzV9W6FHiS5+x6dCcjpfuSv
         BEVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300097; x=1796904897;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GIeOqNb1dnPWzKbl6qkoDHF/aLIucnglGQVeXbD3xh4=;
        b=Ce2JcEEAYS9ip31DJryaFphvJlWdyz86GSVRA3QPX5RASN3Y16Tax+UqwQNhLA7S2s
         QmbJvUKbAmjF8OhcxoXbqd+iPplxLmLjlWzD7HU2BOA2r8YPSPTg+8wm+QajVtO21nsG
         xA392sozsa63l2IjWk7Q9w/WInzn7AukUtt48pzQhrxmACsFv6hEwWDVEh8x7fy1al80
         yD9zngkQvMdADUbu7gqC2e1AW8vk99LaoxXxXxzrcspT34ZuMaELcUSwBqwIaXukOH6x
         9atCEllMsYlup/MDqZkYxVi2WwYzfp68NrDUTh+PvuWpEUPY5KdRlK5JOiX7wncmFTws
         QvNA==
X-Forwarded-Encrypted: i=1; AL+hErHGoAECxgKSu+VENWrafX8tDHPr2+NOGmtDcgRtOBGf2yo7YrhUuW0KEygItr0OLZGJ3S+1kAW7dDyJ@vger.kernel.org
X-Gm-Message-State: APuU4Z+8uIjb+rTQ6dCx2tW9cUUT08XhPIwqAuoBMRZi9OMQuHV5qMSH
	VjK7oe7HBaajhbx+42sHwU9Df1KrV2g6Ar4odbagmrShKtiXe5X1IO7V
X-Gm-Gg: AZFdTZf+7/Ji1liNBHLPQ1n5/SiYHSElHd2E/NJxjW9WlQFnSV72bKS18qva+aVd3aJ
	VoJabJqlhP5W0t21jbmzGWgoAr8YlQiEDPzOvmjMKWcMx7Z/ZaW6EQO77BfDccAuK1dZHANQe/2
	2uJtZ0Aqd6hU71GsYWKmaTnvCyy5L28PJvKg6neIGTP58nqKSWuWdf8HfoTAvYFUWdyo3IpdJyh
	t6TwTHr5gYuiQmNRnAtlIEc4KTLQb+kQknS0+na1CCPmffDqdRQP1KcYvXms71V8gaX6r5HISTF
	H9X+Hx1CRAtdhkVdlZZaGUh2P12qHTr9wz4PeoXiFi2r4OzTzw4md4iS+x62KClYETZZohXBl8V
	0Vq1pTauPoAfgl5uXAdahTcNSkmlsYM5ce5812zanfwQIpKEIxQ+5Wg5QpZqSBJLJ6KiQX4ME5V
	nWyyd7DBiawWGjVUb5K5YFRShBEk61/dthi3zzF+p2KDAYtnnl1uC/7vnIAzlrMMy1RrGZH1KCA
	UQ02g/UZHzRtRRHO0D3w1JDeeW7pnljEEkzqfNllQIk7ymfu82WKmRRTqg7hfvKBsLWLHs4y95o
	U4MkW/7Qw4YMAowyKU9YlbZHQh2fpACGcWfq7OeGzmAexnvAfQ==
X-Received: by 2002:a05:701a:c972:b0:1b2:6b17:28e6 with SMTP id a92af1059eb24-1b5cec9404dmr1411539c88.9.1796300097249;
        Thu, 03 Dec 2026 04:14:57 -0800 (PST)
Received: from ThinkPad ([192.220.23.71])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm101600588c88.12.2026.12.03.04.14.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:14:57 -0800 (PST)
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
Subject: [PATCH v6 6/6] platform/x86: thinkpad_acpi: Add a keyboard backlight auto-mode trigger
Date: Thu,  3 Dec 2026 20:07:04 +0800
Message-ID: <20261203120704.41431-7-kmatzkaczor244@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203120704.41431-1-kmatzkaczor244@gmail.com>
References: <20261203120704.41431-1-kmatzkaczor244@gmail.com>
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
index 8f73f87e9..af53117d5 100644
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

