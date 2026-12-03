Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299859;
	b=KAUmh7KDtxWigPfgme0OVBp21i0h/lZfr0CDgXw5t2E0JoTLFYnAtn8/23lx7UNF9phe
	 leICSF/J2+q6ZCe8++HopBTDXoqUD+Kpvjzepwt6c+cJ7f+u8CUYgt+UiR1R3eABP1XKF
	 NRjRkdQZlo6xcIgpLekJAlL2dlCAxaXdz3wvXqEBFql+v1xcZ9kS7mBVPv4eDSncczZ9o
	 xbUcbwJTKblMjeXKaZI/lJEWbG/neiVx0HS6K+1ajvYUIqDs5t6HC9rJ0vudItEEFHBzl
	 99d04HRIfbTuw/V0fyBdDVOJlO6RwQsAl30GuWoNLbke5YYsdzh2IXOvb8WzE41bGJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WjZwV3tRBuKKJYpDfpBM/jjxmBDFzflFQE+E+NZ8pkY=;
	b=aP9YMJXpw88XWt0w3ZoFLRbVIfNiwppkCQbuw/+OTSHjY6GrTBTjUFd27PyNlPNT+AmY
	 350teFeleKVrSlh1M5rXOSxOYbXG0HH6pLFADh+0CC8bjivOTWL8uRQkLxhvaJuKZ56Va
	 wTqGD0MgBCVlJqoZWUOmOfHXdO31loSrG2/AyuolfRnCcwwv8H5u8agBkDdStkmQXGS8f
	 HbZCx521QSWVqpgrgpJkh4HNyj+FrMePU0qP1W6LAadJ2sHL3y9xEbqaCPBJr6BSybtN9
	 RK4XjiEZ4gtozxJSUTnf7rhooXV96gVQzuV+KPoePD0HnRJgVVTL2WsCw8gtuHHrfhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwINBkYk;
	arc=none smtp.remote-ip=74.125.229.131
Received: from mail-dl2-f3.google.com (mail-dl2-f3.google.com [74.125.229.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC53606BCEC
	for <linux-leds@vger.kernel.org>; Thu,  3 Dec 2026 12:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CC53606BCEC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwINBkYk
Received: by mail-dl2-f3.google.com with SMTP id a92af1059eb24-1afb6473195so675736c88.0
        for <linux-leds@vger.kernel.org>; Thu, 03 Dec 2026 04:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299858; x=1796904658; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WjZwV3tRBuKKJYpDfpBM/jjxmBDFzflFQE+E+NZ8pkY=;
        b=UwINBkYkOEuGL3THIXuK7KHWhs6r5aJycEExVL1TWmSkPgfqof/Xfvmh2lx8iwWCUS
         4X/Y56/RbpXCdilU8ayHs8vSL8k01i62l2762sjBnz730jt82J/4CBHPd/i/724Z5HFl
         wpFP4YmIX1DwTWBCOHj+4B4NDndi4zqS7zXYSWgwvN6j0jNxoAaGdhjHElu+9baiGAGl
         xah61GLwppllMbMCPhToxx19SaZ/yNRrpUu3vRJ8tiJ1ovLZk9adWQD084ibd6rSDeQ6
         Y4jOylT0mxrMZ++fqMZvIhwSj6n6Sjd+HgxKLqE3cqLH/1Lkbjjn11yXOzW/9n2cDz1h
         rN8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299858; x=1796904658;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WjZwV3tRBuKKJYpDfpBM/jjxmBDFzflFQE+E+NZ8pkY=;
        b=VdmzUu5T8jU9VgIe89fWeydMWc4TtWfeCJeKDBNQjtI/RjeVKheya8bI1cmhLA8XW2
         kdyZ2/jvt4abY7iVWWLVliI4VktoeGSBc0lQrAavXNpfdHpDdJdf1Y6MMu552hSy/u+1
         hQ4GkVjQKFTd5DkIljC8jc1c1xtpQk4bxGp10qDcJnKvrM7M1jBGFEqtA27+am2ufiVR
         3pDAXrbl4Kz0y0j3R2NAf5g7g4QilxbxHpLMO66iUMSRXsWQ2UPZaCdIk3Omvi82O0Jn
         8/2BvoFbInu5y1HbaoM2LmdysIqgwi3gSSyw840WkxFr78X2vTHQZA5ICpxsJgjeSg2C
         1cBw==
X-Forwarded-Encrypted: i=1; AL+hErGsxtxHTrZah6tsYWzUUtfsftHQHQfPtYALCLCEyetKm66DOSFU96sCIcGcvJ2lHzBYl1gEt2OG3oXC@vger.kernel.org
X-Gm-Message-State: APuU4Z87PQdhX7hVGtSEvGLHdyGd5LpJNeuaIhcWKAtaAcyGo4yFcD3N
	GjAvGXm8u8IBGUY+qaATA89lvGcnww2i1FyMyfUnnJa4MOCQaZYDvnAE
X-Gm-Gg: AZFdTZe1zWDpt3kpdATzL11NT8YD2lh9ixepy21M9Ph9bQggf2hbw12yDVY8ChUwUls
	U/kxkBuDRL6Vkm2RVZehaM4+sEMdMIU760ihatcxEnLpUaKZDaKgePfcLDIQwLceGxl4fARF6Bg
	e2csRImLyeRaT4r63ejPEX2KGXQSlGl2TiEQV66DWnNizE4SRewqknMqZWA4eJQ6otf7wzd/WkF
	RCZ60vmNFPu7+uh9peruPar/b2i9nPyF3XR3hFqRiA45fbSf9fHZkaKLXKVBp+L4OFn7sYLEF/H
	0vjNcsD5/XeMs8N+N/9kcfrT+rWp3VJXeOlR8SqBvYX2rMMUDsVe0R39KsU+28Nn68/geNpB3qL
	t2Qp7SlY5U4WYUX5D07BbYUWep3gXdAeNPKYVyQODgnakXLx1vaeLMJyYd/cXHQXlUPv8mcsjme
	vU7UckFuFsVlg2y6f+oXJ5escjgGHMVSqbXSQ2PDtZPO2OiUH8zi1WNgpHFcqSiPn0iKgIFoMKc
	xa97Q72XJKAKPOWV1dySdYOQrJoeT+BVJXvn9ntAvRZhfb06LwQuLAijrJdkz/+EYew774NFqvq
	lzwF34j8KOyPhiRv6xubHCN5HBHB
X-Received: by 2002:a05:7022:130d:b0:136:c443:80e5 with SMTP id a92af1059eb24-1b5568a15b7mr37331762c88.6.1796299858124;
        Thu, 03 Dec 2026 04:10:58 -0800 (PST)
Received: from ThinkPad ([192.220.23.71])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm101600588c88.12.2026.12.03.04.10.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:10:57 -0800 (PST)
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
Subject: [PATCH v6 2/6] platform/x86: thinkpad_acpi: Extract kbdlight notify helpers
Date: Thu,  3 Dec 2026 20:07:00 +0800
Message-ID: <20261203120704.41431-3-kmatzkaczor244@gmail.com>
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

TP_HKEY_EV_KBD_LIGHT handling in tpacpi_driver_event() reads back the
brightness, compares it with the cached value and notifies the LED core
inline.  Extract this block into two helpers: kbdlight_notify_level()
takes an EC level, compares it with the cached value, updates the cache
and notifies the LED core, translating the level to a brightness on the
way, as kbdlight_sysfs_get() does; kbdlight_notify_change() reads the
level back and calls the former under kbdlight_mutex.

kbdlight_notify_level() expects the caller to hold kbdlight_mutex, so
that the proc write path can reuse it with the level it has just
written in a subsequent change.

The helpers work in EC levels rather than brightness values, as the
rest of the series builds on that.  This differs from the original code
in two situations: a change from off to the auto mode or back, which
reads back as the same brightness, now produces a notification
reporting 0 when the cached value holds the EC level, where the
original code sent none; and a failed read of the level now sends no
notification and leaves the cached value alone, where the original code
went on with a brightness of 0.

kbdlight_brightness is still an enum led_brightness at this point, and
kbdlight_init() still fills it in from the reported brightness; a later
change in this series makes it an int that tracks the EC level from
init on.

Signed-off-by: Qiling Zhu <kmatzkaczor244@gmail.com>
Reviewed-by: Rong Zhang <i@rong.moe>
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
---
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 48 ++++++++++++++-------
 1 file changed, 32 insertions(+), 16 deletions(-)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index 31d3721bb..3ef857542 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -5267,6 +5267,36 @@ static int kbdlight_set_level_and_update(int level)
 	return ret;
 }
 
+static void kbdlight_notify_level(int level)
+{
+	struct led_classdev *led_cdev = &tpacpi_led_kbdlight.led_classdev;
+
+	lockdep_assert_held(&kbdlight_mutex);
+
+	/*
+	 * Check the level actually changed, setting the level
+	 * through kbdlight_set_level() also triggers this event.
+	 */
+	if (level == kbdlight_brightness)
+		return;
+
+	kbdlight_brightness = level;
+	led_classdev_notify_brightness_hw_changed(led_cdev, kbdlight_level_to_brightness(level));
+}
+
+static void kbdlight_notify_change(void)
+{
+	int level;
+
+	guard(mutex)(&kbdlight_mutex);
+
+	level = kbdlight_get_level();
+	if (level < 0)
+		return;
+
+	kbdlight_notify_level(level);
+}
+
 static int kbdlight_read(struct seq_file *m)
 {
 	int level;
@@ -11593,22 +11623,8 @@ static bool tpacpi_driver_event(const unsigned int hkey_event)
 		/* Key events are suppressed by default hotkey_user_mask */
 		return false;
 	case TP_HKEY_EV_KBD_LIGHT:
-		if (tp_features.kbdlight) {
-			enum led_brightness brightness;
-
-			guard(mutex)(&kbdlight_mutex);
-
-			/*
-			 * Check the brightness actually changed, setting the brightness
-			 * through kbdlight_set_level() also triggers this event.
-			 */
-			brightness = kbdlight_sysfs_get(NULL);
-			if (kbdlight_brightness != brightness) {
-				kbdlight_brightness = brightness;
-				led_classdev_notify_brightness_hw_changed(
-					&tpacpi_led_kbdlight.led_classdev, brightness);
-			}
-		}
+		if (tp_features.kbdlight)
+			kbdlight_notify_change();
 		/* Key events are suppressed by default hotkey_user_mask */
 		return false;
 	case TP_HKEY_EV_DFR_CHANGE_ROW:
-- 
2.56.1

