Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300010;
	b=2+hrulA4osOexSs8F95xB2CIcKeuDtb0QVygXGlv+h47OpnvhYBb0sku7L6neZ+ATYrh
	 hRgxhb2jvnRDxYSS8v4I9nGUzwAYWo7JHEOjs1JQeK60RpJj+tK1KhuWpER5xkDirexkd
	 YVxgzZe179tC2gCkVqZxP0Ct200179HW2b4ZWZYhCSvgQ5sLontAJIZ5pog+NlHFGJM6U
	 eh72rPdm5+776zNjjHOrYUfbcCmra3hog9V6erJr6of4MlkVtfdojozIh2x5Iuka2U5mP
	 xAD/2gTusw8xrtXi+j+ovI1ADl0gqTIbCvSWogzcu+eeOJhEACeaFCvcbeGryBmm77A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bQWIPYvcxwxXU/7bTQM0ugKYNaOAlQ8S4L1nqjB9hrM=;
	b=D3N0MoJT9NYRxCOGI5IDkSvgsEBUDvLL9jeTB+juEbJsKGzptRdHlOE+vN0Vjb+dKW8X
	 1vC2FKACMPHjboXX9fmgR9XfrKyO1RMkcGIBtwZRc+Om2xp71NJoHszA+ML2a3fWKSbiz
	 fGxGu144T3lTJCWnxhNaBTzI5iJIjIl205NBltdW8rdRSPTEALc4JPQa1Z+JUW5D1xe/T
	 mNOAy3w4f0cNLLHW4qpb+TxZJjR47EI3AFdedVG6S991zMn0xxdPjLGrF0uVFn0+7NXxE
	 jM/2V5683P1JAei6dJUzv0f7b+36TGf1ufobQdkQ6VibZMykLQvSOcqJUMpvix720tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KqQYVopx;
	arc=none smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B03D4606B1E4
	for <linux-leds@vger.kernel.org>; Thu,  3 Dec 2026 12:13:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B03D4606B1E4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KqQYVopx
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-19305bcb6d5so1992529c88.0
        for <linux-leds@vger.kernel.org>; Thu, 03 Dec 2026 04:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796300009; x=1796904809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bQWIPYvcxwxXU/7bTQM0ugKYNaOAlQ8S4L1nqjB9hrM=;
        b=KqQYVopxSd0SjBtbjXOD1B/ZlTYv9Uk5Vzq6IZggScsq9tkVbSiHsuFuAVaN/FcwxS
         mn+45bhYSHI0Yt3e1tSpXmUnvoXlaEW26JWMpUhhTdAKhES6/AOdTajoS/bgoad7YSf1
         GH4nWA5yAESCTYj9aZAK3saSc3cBUMYgHaWRScdQrFM2cGSOV98K3oI24o6jz1gQL+qz
         85Sz0riUaEMTzF8jX9GsCMA6w7cKBnupA/r/Nk+fcFf71S7UMaQl3ETktvn5BvW9OlU8
         lTJVQYIUPGqMJXsQL1HTAdyjCukDXCq4VJk/AxFlhog8CXytdQjfQq4cYmqdmYZ9NDxS
         /3fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300009; x=1796904809;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bQWIPYvcxwxXU/7bTQM0ugKYNaOAlQ8S4L1nqjB9hrM=;
        b=U6PrZmighVqdbLC0TFV4fIQ8K50jW7kXTBHDLCH64TrqUG/sCshKMlpBIQBTJ+a3zY
         G2C0B++EOzHqsFl63ln/Z0oIJUq4Up+PUOLdLCA5eV/1ij23W7G+qx8GPqzmY8VtZtMl
         w84o+HgCxKqFkFZNlPwHOEL6gIIHbTNj1k0Dquxp8aZcAM3q9ZPWH6dM8+w9ciI8lnyZ
         FrM98jaqOeIbt576LF+LJDcHD06ZoWiDUgiHRZJBJ2QhreNgZEazhPPH2leGMy+8IIFC
         OcIMoJl3a165D/BKR4EEWNImZL9sIuf62NZPGx3Oi7qcyM4qMgxpmr9U6QSYyxmjKynL
         aMpQ==
X-Forwarded-Encrypted: i=1; AL+hErHL/89CWTMUCHiuqKvN3rnwYLw79v/XMrZTQNTysP+cu9MMvTuIMfR9OeG08Wa9wTTuT27uYZWDYSZ4@vger.kernel.org
X-Gm-Message-State: APuU4Z9kIHMEwhfjOlGX8rLc0snIQjp/ASXlTb01gJRPOYmhK+nlw69S
	Aqsi3GZ/7Cq9vNZJBdJFokS8IG1uBGO00cZ803T3SVfXu1j1NzYiMdAA
X-Gm-Gg: AZFdTZfFncMdXMGwSwpDLc1gZGY8BMqUnj4kEI/JXk9PSeg3hR+or8CB7Wl8fQWQ/WG
	RjX70/3lWkuvkq/hDN/ggZjl0VtjNHrTSDbSxmQj2PAXaCt+umGLpmDFqAbkbQQCSWXDbTW5vth
	QI5SA9XtQQToZ4M81OqheiJKXvotqvUvpnrF/X6hV324ZJ8y2DSvbnhbNkVzZbkN+pdo9sLQpCq
	tKzSibc2XBKoJU35WYEPmY4/0eixPRTkO8JY6Q6OHsIP73MzgqI+nkhbUYEyl2l0gJhtndGL6/o
	sBd0yhsnxHZQiXDgvUTKLWJmQS7zz1f0h+AfI9lIDJ3qJneuw/AfMFVXice2HH/Rhs8ABDDwlvS
	boDPyL4SPLMOVH9rqpoqrcg4lkc9V8lybxLQz4jY+F3FVaEkxZtOv7SSFS0B26X9xE5H9RnrGQE
	lwQ6pvLnpIXah0wuJRDN5qNIlFUjg/R8WpJlr4bvJT277Q33viup1yBBAAojeQ/ffGUp7AKybGo
	3yTo63OAiwoEd4vXI6PMXvBoUqObmg1qL/jDSk4he4MAAYvQP7EfVAi5FQj7xV+m4ghoizKySjf
	+rxz7V1d6adNYPDIliDbWwOi8sbK
X-Received: by 2002:a05:701b:4306:20b0:1b2:4c54:d976 with SMTP id a92af1059eb24-1b55ff0e104mr38126345c88.31.1796300008584;
        Thu, 03 Dec 2026 04:13:28 -0800 (PST)
Received: from ThinkPad ([192.220.23.71])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm101600588c88.12.2026.12.03.04.13.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:13:28 -0800 (PST)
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
Subject: [PATCH v6 4/6] platform/x86: thinkpad_acpi: Restore keyboard backlight level ourselves
Date: Thu,  3 Dec 2026 20:07:02 +0800
Message-ID: <20261203120704.41431-5-kmatzkaczor244@gmail.com>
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

kbdlight_suspend() and kbdlight_resume() leave the keyboard backlight to
the LED core across sleep: the LED core caches the current brightness
and turns the backlight off on suspend, and writes that brightness back
on resume.

On a ThinkPad X1 Carbon Gen 14 with thinkpad_acpi unloaded, the firmware
turned the backlight off when entering both s2idle and hibernation.
After waking from s2idle the EC was back at its previous level, for each
of the four levels tested; after waking from hibernation it was at 0.

Drop kbdlight_suspend() and leave turning the backlight off to the
firmware.  On resume, write the cached level back to the EC on all
models, instead of relying on the LED core: this brings the backlight
back where the firmware came up with it off, and changes nothing
where the EC already has that level.  For this to hold for every
mode, have kbdlight_brightness track the EC level itself, 0 to 3,
rather than the brightness reported to the LED core, in which the auto
mode (level 3) shows up as 0.  kbdlight_init() accordingly reads the
level from the EC instead of the brightness; the notify helpers already
work in terms of EC levels.

Only s2idle and S4 were available on the test machine; S3-capable
models were not tested.

Signed-off-by: Qiling Zhu <kmatzkaczor244@gmail.com>
Reviewed-by: Rong Zhang <i@rong.moe>
---
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 28 +++++++++------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index 80601ed2c..764b1efa6 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -5105,7 +5105,12 @@ static struct ibm_struct video_driver_data = {
 /* EC level that selects the auto mode for the keyboard backlight */
 #define TPACPI_KBD_LIGHT_AUTO_LEVEL 3
 
-static enum led_brightness kbdlight_brightness;
+/*
+ * Cached EC level, including TPACPI_KBD_LIGHT_AUTO_LEVEL.  All state
+ * tracking compares EC levels; the auto mode is translated to a
+ * brightness value only when reporting to the LED core.
+ */
+static int kbdlight_brightness;
 static DEFINE_MUTEX(kbdlight_mutex);
 
 static int kbdlight_set_level(int level)
@@ -5247,7 +5252,10 @@ static int __init kbdlight_init(struct ibm_init_struct *iibm)
 		return -ENODEV;
 	}
 
-	kbdlight_brightness = kbdlight_sysfs_get(NULL);
+	kbdlight_brightness = kbdlight_get_level();
+	if (kbdlight_brightness < 0)
+		kbdlight_brightness = 0;
+
 	tp_features.kbdlight = 1;
 
 	rc = led_classdev_register(&tpacpi_pdev->dev,
@@ -5343,31 +5351,19 @@ static int kbdlight_write(char *buf)
 	return 0;
 }
 
-static void kbdlight_suspend(void)
-{
-	struct led_classdev *led_cdev;
-
-	if (!tp_features.kbdlight)
-		return;
-
-	led_cdev = &tpacpi_led_kbdlight.led_classdev;
-	led_update_brightness(led_cdev);
-	led_classdev_suspend(led_cdev);
-}
-
 static void kbdlight_resume(void)
 {
 	if (!tp_features.kbdlight)
 		return;
 
-	led_classdev_resume(&tpacpi_led_kbdlight.led_classdev);
+	guard(mutex)(&kbdlight_mutex);
+	kbdlight_set_level(kbdlight_brightness);
 }
 
 static struct ibm_struct kbdlight_driver_data = {
 	.name = "kbdlight",
 	.read = kbdlight_read,
 	.write = kbdlight_write,
-	.suspend = kbdlight_suspend,
 	.resume = kbdlight_resume,
 	.exit = kbdlight_exit,
 };
-- 
2.56.1

