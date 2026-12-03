Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299816;
	b=JYH9L2TVTwr7Ng0h6o6q6L0cezq+wSw6MfxTTvC3WP7CPGpRwoojkv5VFCUHzulP0fEX
	 PT7WnhkVs6TshsA6j8vcbBZ57/2yMjOfea/NZlsepBnAPjWXCLxCbfRq9WV8EEMiDg+lw
	 dJ0J1PFscIA4+xlIsdJ2NUw70xmup4pHcXOT8n8MzbEzrpQ1jiIiVWMZJ73gBsfQExgQr
	 6jw/9MWoudyqHN3Hl+QqoGMKQ25/6qCGOjMoYZEStJ7mUMLEDFN9ynp8ckEEjb8gW2lNN
	 lYovyL93yoPJz4XqWTw7sEcc8sEK1RYi3GUxbeYB7YOhUiRqGDCLIcSBgYOXyQsbQNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mqHqP0M5aeqeZ2PfbDkv9TVYu8OFTFAdbK8RTzQzPGM=;
	b=H9ALS1AbgWZA96TMTzIjTsuClh7Hpv7qenU36ozcczIBjHcbqeJjqB2HTkw4Yj3e9R9g
	 XEzstpeHDGCFk/HsGyj8015AFzXZNTXKxHEKnkvjx7UDZT0KP2WKCmGSvxk7sxUsYwh5u
	 38kEz7PMBIbW0FSFvSG5tuxahYVCRhdoVDoEiE+UmZUY8z37xKr8GoY+tqycVxmOgbQMF
	 K29c1hdvpNkb3gjPFji2GXkekJxwfJxlzCqiNZnrL7veece/hYf3N2thl7XwaQegkc7U6
	 K+wI3KwRAwT1OfTsuHzPwhTeB0eINscGTSIwOTdiQkh+GHCott8iErW/5JPPaHh8C/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhR93cQK;
	arc=none smtp.remote-ip=74.125.229.139
Received: from mail-dl2-f11.google.com (mail-dl2-f11.google.com [74.125.229.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D026079CCA
	for <linux-leds@vger.kernel.org>; Thu,  3 Dec 2026 12:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7D026079CCA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhR93cQK
Received: by mail-dl2-f11.google.com with SMTP id a92af1059eb24-1b345449fcbso649608c88.1
        for <linux-leds@vger.kernel.org>; Thu, 03 Dec 2026 04:10:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299815; x=1796904615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mqHqP0M5aeqeZ2PfbDkv9TVYu8OFTFAdbK8RTzQzPGM=;
        b=hhR93cQK1V3FycWecyYMgDr5db3IVvk+AGCst4IUFSiKgIc4MNHEYV61iRM4cEk6o1
         SwvzAoN7Weer3+m8kfSr3OUK5hTlsGmkINa5t+ANWOmolxZ/H5qL7Gb06o2RfDm6chRj
         eH11MM+6Aue5Y9xFvMBb8cBu2CYm1UTc656S0wVrt1gjEs8FzjYUpSpVC/ehD9MkYuNE
         19gercdZb4evsF0+QclsAcUzRUtkuQdAbfbAhGR3PdhkLHn7C5Jde7/3DoVvw/m19y7u
         u2ra9+R26d29K3Avd6GeuNlNItFedD+94Rf5nJe4Aa7vCK5FJA8P4fvjJR9jQDcagVBv
         ZJgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299815; x=1796904615;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mqHqP0M5aeqeZ2PfbDkv9TVYu8OFTFAdbK8RTzQzPGM=;
        b=2SOy64zEe46eF3NZv20agn0znWOaqluDcL5j0KLszwSg01OQe99AwFIpNCnS2+sJ8f
         cds4C0zPOIDN+pA/an4BqZLOORGrq7hBDriCXpduIg0B51pUDIM1EeCy5e7lwhQJ0xr8
         fVfDYa2nOjAcjg/GSiSzcgEh5a3mi3hcWuK3yx/TQakWag6XOfxJKQCr7ST/wcTIpdr0
         xVDZuPZ6B51S0Fj6we0FJnOx3O+xSSViMnolbsvFnRkjm31W89g6mWv1NR1uWMM19aPg
         xoZ5R3eID1uNKyAHSiqK1NgTETDm/WSFouTlQNUoV/ixSRJZqFh6VrIgvdsaE84eJiXW
         jldA==
X-Forwarded-Encrypted: i=1; AL+hErFa7Lf+/hGYyprZfySMIZHLRStAxjd/qL5OP+9dojkGjRkgu1Ni6U0jYKdp9/hW6B3BzAO6MSy+wXQ6@vger.kernel.org
X-Gm-Message-State: APuU4Z9gbXd1rCbPhwbMxkzWeEBdo7YyWISi4ib2YjD/aMdsyZBRh29O
	zYsRqzv5filUVdEkFWD/ffdnAL4AbR9YXe1z0aofISeLiMBYo3GI+tNl
X-Gm-Gg: AZFdTZfV5h2JcmBlNh1ttp5fii69zFEKbm9ri9t/swZ6WZ94rP8i2t1ZU/a1agGRmli
	7oKo4F3wQYc0jAT99n3HKGpWxRkYOQHuOmbZ5SkUVAvDBUroyHm46vuI38nHEbLGa4CUpkMK+kd
	clBw8Vfon6qF8lHSbJdGbDgOGH75TvoSuonyDGacrkpMdfETo9q49yBYvns+qLTh/J+EUX07l3W
	LcA3fEd+QaxiqyMglrVdeTAWazsNG+eZPg1FT89va0IsEDRECsTkn3YeXB7tAJwwN7jcosRaPIG
	E7O8LCZ9G5OMffgL3sl6R0IKQiWTR3dzMP592tjpTOPifDF6Hrwh5hfyAlAyWe6s/xaD6zmieyh
	En3r+NJRZSzuy+psjU5krGVK83aKXVQsl9spinTHxZfZ/84MV41zF0WLYe8cj5S+e7LmFJoY/Dg
	s43zRynUI/xTcNjtG5B2U+tc0EdMKH8MVugBbhYMixCe5eLCG0It+nMvtFC2uVn6LoAccZtDK2Z
	MbxTswHXoe/OxKyLXd+nr171lKN3/6ssM1YYCib/IdMJGS0G7sj07tC+g54tV8iIBETCykQsdgO
	5rVFp6PSEniWtDSTAg5QOCfd7fUuovcvJfWPmkqx0cu/JpGO/Q==
X-Received: by 2002:a05:7022:b189:20b0:1b2:4e29:92f4 with SMTP id a92af1059eb24-1b5d1a4dce0mr710131c88.39.1796299814702;
        Thu, 03 Dec 2026 04:10:14 -0800 (PST)
Received: from ThinkPad ([192.220.23.71])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm101600588c88.12.2026.12.03.04.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:10:14 -0800 (PST)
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
Subject: [PATCH v6 1/6] platform/x86: thinkpad_acpi: Report auto keyboard backlight mode as off
Date: Thu,  3 Dec 2026 20:06:59 +0800
Message-ID: <20261203120704.41431-2-kmatzkaczor244@gmail.com>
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

The EC keyboard backlight level 3, which selects the auto mode, is
passed to the LED classdev verbatim by kbdlight_sysfs_get().  The LED
then reports a brightness of 3 with max_brightness 2, both through the
brightness sysfs attribute and through brightness_hw_changed
notifications.

This is not only cosmetic.  According to a report on a ThinkPad X9-14
Gen 1, UPower 1.91.x treats the out-of-range value as invalid and stops
watching brightness_hw_changed, so the desktop no longer follows the
Fn+Space hotkey after auto mode has been entered.

The auto mode is not a brightness level.  Report it as 0, which is
within the exported brightness range, in a new helper,
kbdlight_level_to_brightness(), as ideapad-laptop does for its auto
mode.

Fixes: bb28f3d51ff5 ("thinkpad_acpi: Add support for keyboard backlight")
Reported-by: Andrea Rabbaglietti <rabbagliettiandrea@gmail.com>
Closes: https://lore.kernel.org/r/CAENjc+w0Rqy=kDSew7XtNJCSvyPiXPJ5faWdmCr5RGYFhpunCA@mail.gmail.com
Cc: stable@vger.kernel.org
Signed-off-by: Qiling Zhu <kmatzkaczor244@gmail.com>
Reviewed-by: Rong Zhang <i@rong.moe>
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>

---
With this patch on its own, on kernels that still use the LED core
suspend/resume path, a backlight that went to sleep in auto mode comes
back off after resume; before, it came back in auto mode, since that
path wrote the unmapped value back.  The rest of this series restores
the level the EC had.
---
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index 4f81855ad..31d3721bb 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -5102,6 +5102,9 @@ static struct ibm_struct video_driver_data = {
  * Keyboard backlight subdriver
  */
 
+/* EC level that selects the auto mode for the keyboard backlight */
+#define TPACPI_KBD_LIGHT_AUTO_LEVEL 3
+
 static enum led_brightness kbdlight_brightness;
 static DEFINE_MUTEX(kbdlight_mutex);
 
@@ -5135,6 +5138,15 @@ static int kbdlight_get_level(void)
 	return status & 0x3;
 }
 
+static int kbdlight_level_to_brightness(int level)
+{
+	/* Auto mode is not a brightness level; report it as off. */
+	if (level == TPACPI_KBD_LIGHT_AUTO_LEVEL)
+		return 0;
+
+	return level;
+}
+
 static bool kbdlight_is_supported(void)
 {
 	int status = 0;
@@ -5194,7 +5206,7 @@ static enum led_brightness kbdlight_sysfs_get(struct led_classdev *led_cdev)
 	if (level < 0)
 		return 0;
 
-	return level;
+	return kbdlight_level_to_brightness(level);
 }
 
 static struct tpacpi_led_classdev tpacpi_led_kbdlight = {
-- 
2.56.1

