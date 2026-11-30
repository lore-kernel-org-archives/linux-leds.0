Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044550;
	b=qkK5LgBc62/QsEN03QvU1CpanEXqE+HUtPCjv0qGybsSDv5QNwRCT2irfDufQ41ySO8H
	 RzJWGPXZwSpYCHdzoCR9KsxMlH7wm1SCOIz11dfepCqbk3VeKrq9kBB9xnBuLYCokClYs
	 DItZBr8Ucs65MY3v3A2+KvG0T8NF5yHySZIkDbeRFZ7tFOhTlIBLvkgRC6plr3oNUDTv6
	 bSvxbnlF0g51mtknC9VTExQkW7aXYuHCQ0ak2IvYMbfhFwv7cVaO2l1D+d83j3A2y1Rh+
	 u0h0JZH1DkgwQaHrwAXVUk8YgYi7wgygJLceTLo23C3mgQQwFTIVlywiqC+7vN9hIAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WjZwV3tRBuKKJYpDfpBM/jjxmBDFzflFQE+E+NZ8pkY=;
	b=QcPkH9WKqW1E6KwKGwfaNXMhYNNCIqf6esESLfKMDyXMWWp/4s22vjquBYkbWr4AJCKF
	 Ur1bhgFDnuylFTZW27fzqCNAFt0BaEl3MBUyQtKnyicZdLBBCs4O5GkX3ZYK1Gj6E8QHI
	 h0qLi7E4oz51FkcjqDkDYxciGW52gMvS3L3gRoVY2jjyl2jMtfti62tZBfm2jCYFHnE8L
	 +uNQkpU0cr5rB6Cb3h8rU9kjs+XDuYHoz9RDz9pqFaNB/anOW/ZzS5aOSGsUjTg9f/Wj6
	 aKTCjPDjueAmLEUBhz5n7LdFZQdRjPo19qWJMi43DBAZXM6grQkM55RaIXBSinCfvAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GcSQ0Dh8;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78DA5606A320
	for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 13:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78DA5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GcSQ0Dh8
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-36a6ce64b95so3783408eec.1
        for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 05:15:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796044548; x=1796649348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WjZwV3tRBuKKJYpDfpBM/jjxmBDFzflFQE+E+NZ8pkY=;
        b=GcSQ0Dh8YRyUCxdggD6w5bq/ERDoGjGiUTA43f3ElQjFELBer7ptuOlmU+laCkbkR/
         Lz+6fTn7pql06WlN/G4xJPmKDofU0Izh7Chbqi4VkuGmsuZCiN5cVSqlGXy6/S8aF1Vq
         kCKbGRhAGK46Ut7etetfR4pYE9BKHOqeooZyvWOX674RnetdbgzGbBIwlagoD5BTp5fv
         70TDQhySvN54EZfjtxY3uQjs60teCel3MTh3jCrY3Q0tjzJ7cnVOROzQs5AkFA2gTgHs
         kxn7ACoAdSoGRkqox7/hvogS5RzOjqvXl9ySzDm3fi5906RYYPnQyQnqcWrHhdB99Rke
         gilg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044548; x=1796649348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WjZwV3tRBuKKJYpDfpBM/jjxmBDFzflFQE+E+NZ8pkY=;
        b=DLwQJWwKSbc1pBi+FVTY5lXnCv4BOssIeDt5RzULqcPGkn/F5YNj61nMxCX21Jj9Fr
         dM+kLE3SU71NV2Bg4uoT7fL6w21o+AhyZ+VPpiV8eAYZ1L2wLmHzJi44fXXqg4bgWF/f
         w7MOefDQkYqUbg/Vyzbg9/qTh5A1cEL5V80slnzYeAs7JcgeikOKWeBSoTys8JMsAUWG
         DfBPGZI5F5mbMkr7ZHcNZNBjDSOULij39wt5KkJ8NTZG2/EOoVy5ZZH0ge7QugeWZuDg
         bsvo87g+CrhRekatyYGsPGWboTE3TQCk2Rt3+U72vQfUn7cGgmdNhWY7UDjgabGa//qB
         u+gg==
X-Forwarded-Encrypted: i=1; AL+hErFA9L8NhKDekTo2oQMNufiGTN9NHK6lRSd+p4mUMb8UPiA0LdMp5WD69Kuh9ABml7yCyALMemaxvs16@vger.kernel.org
X-Gm-Message-State: APuU4Z9ee9q0VuTr1WrxUvP5jB67YOUew7MsuNrijR0AVN+oiPuigHKd
	wJYJrEJaSR7gVbTZ+iYTYktxiddXc5Oe0yIKsNm4Sucr8uTy7Vuio1Ro
X-Gm-Gg: AZFdTZfJXSSu0U+6BivOsi2cihktCnA/bAFTyRPC/Qn81usSjj6T9lvByUexd80B0nl
	FrJRL+yNW/UZfz55lQhhurASg2SKyjBhHZ5RDzZYZaJrC6YppF0hXmv1rcmBNqrCFOhdIDHUGui
	sM1I9sz/Xok1h//TfQGalP3Xx4dPv8iGpnNMy+wjQSzSVN53qW5A+8HLfWP+fo9zb8fRDDq+Y73
	J+n0RUSakkELrD7FQuaLRzZBe2Cj8ERpp4aoTz7FRUEKxVjX7jdmn0RaX6fmsyZ/1g6xoqwRn2P
	4Zrq4S+AxOvu2RKU9LPfOugDJPYTG5Ukv7nZ6hYXsmH+27/ZyaOcYV6vs63N/gTFo2S7Elkx7LR
	0pnwOpwp0XvZzyhIMETKaE3ZI5n9Ywrdy0DhtRQbgOSyUjvCBNJ69D///vHyDkfo0mY7saeS8JK
	dYO3D7j675y9eOteF6N/fDrSu+p+Gedj/OplMbcGxJy4jR0eiHgPYuA+OisiKGmXBioINGSEiP5
	p7wzpUXRmZG6Cw3MmRYBdkOG1l68F0RVAvJR1wi08beH0WPjqRxtfZlxvmQz127XQ3Xm+4S5FQO
	lIecmUG/gAAD08lZEdnnJ6wvamYK
X-Received: by 2002:a05:7301:5f84:b0:385:f410:fe74 with SMTP id 5a478bee46e88-385f4110110mr44467464eec.26.1796044548496;
        Mon, 30 Nov 2026 05:15:48 -0800 (PST)
Received: from ThinkPad ([192.220.23.71])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386992b404bsm84150401eec.1.2026.11.30.05.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:15:48 -0800 (PST)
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
Subject: [PATCH v5 2/6] platform/x86: thinkpad_acpi: Extract kbdlight notify helpers
Date: Mon, 30 Nov 2026 21:12:48 +0800
Message-ID: <20261130131252.80436-3-kmatzkaczor244@gmail.com>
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

