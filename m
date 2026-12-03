Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300047;
	b=ef7VOAJ0P3ZvMnCX0f1LA7SqecsKINuuVGHGn4r0mEoqyKHpZctfF0qIB6tRL1sy+7fO
	 nzEgWiLY5FrUrVwzQAiRzeHBtxIg/AZGJFPmK71Uj3fNWT3nHYa447w1hVgx23GMBTMQu
	 rhV9CDxd6Jp91Ik7nXnCXVAL+d71WOMyHRe3h1c8ufF96ewyEbXV8tXoMFqLcPnHMpsX3
	 RHvmBMa/fL0+X7BdxwZAhb5qsmNuUPdJGfgGr5sfboj1j1xXm93mGW+oRRPBiYEKah041
	 bBeZPBXkx/vajiIOxXu4a4Wt5bRtFQ0kx4TKT8vrYazKI9Bd2joybBEbwyDLBFFSe+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xfd9Gr1joJd0xe37dIhalAr/HWlJM3IFC96zY2Afx0c=;
	b=nMqT1RYYI8X2sV5opokU44goIg3PRTXMKd67j4wxN6hjPWn1u5bhD9gkguP6Z30YMjy6
	 KEQvAMEZ6UzrdTYP7HniGkvW15pNPvNpqcnSKr3/Nt/BJuljpjFJPuxgYV1qQq7qkoF9M
	 kXm+MEV3HI5eTOFFlNobXumQhS3FBPgDZAYLy57vAFHlTBH3KkbSbpEdrypKnbqLCDB3b
	 2YowZ5C9hO7NbMWGRVWIiMzImmSPtHq6wShvcH5W3XEzu3TaaK6ZWWTncFDgKpL1n6VCU
	 knZITX+VLInWMp4JYLJPH8oKQ60LXTKG2rqDp/ybWX/m5hll5NsvKEheiMowB8LVMBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7susgoQ;
	arc=none smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 702B3606BEB5
	for <linux-leds@vger.kernel.org>; Thu,  3 Dec 2026 12:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 702B3606BEB5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7susgoQ
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-1397ad3d891so2715255c88.0
        for <linux-leds@vger.kernel.org>; Thu, 03 Dec 2026 04:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796300047; x=1796904847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xfd9Gr1joJd0xe37dIhalAr/HWlJM3IFC96zY2Afx0c=;
        b=H7susgoQxxsoK+5r08RW8eT0cONaSD9zT3GjACwARD38rwF5eRV+l//tW9DSpx+Wxu
         9PU7HavplADoBCToh6j0ZOnuFcmp3WJxhAQzWzZAhpD22cCnDkR/44d2oaECot5PTe0k
         f6aUCpdoPP8SSSDpvFi314VGk+fL1CH/oZE1l0NNHYyNTLrEqLm4dkCAluCb4sRTef11
         cVIO8GPTZ+mr7ELSGl9NzCUsPllP9alWczmjlu2D8QWV4/hqM/0EYhY5OfTkKDSme1IW
         q6XJ1PMCIo0XpO4iabd9LyZ8f3/omZKgGHqEomey0bOu2m912F6w6Cit33L6twepxqzf
         hHaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300047; x=1796904847;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xfd9Gr1joJd0xe37dIhalAr/HWlJM3IFC96zY2Afx0c=;
        b=KNwju+YcZHaF/L4Gf6QTkS2BWauz7O9DJtzDVE90KdJ50QBiQkKhUPvyPu+be1IyVO
         10yY155FSdTwlDNBPkPdo+gRA5ufUzllmMmU+7qx1t/0NybXlyFGxiYW8mODHtYQXUL3
         yhnaIlrZvGKmX1mZHCipwRA6LJeAAcRr1foL4P+mwwMzMd5W8IfMgbAX2b/2RP/DC151
         /IW1r+kweOXeSS4xMXwG0+a1wAiumdbw7mLsfqDRFv4XB06eTi9+EtriFcvUm+0ybKcF
         VUUhv6Ez9q4XXar+80Hhg8cfckRNfxnaYjLGI4683iCMVGK5gGjBulXK2MzUW5K7GMNb
         IKXA==
X-Forwarded-Encrypted: i=1; AL+hErHtUYcHkaGcSGBRFILsegmyz3/+U3eDXaB47WsM5Wo9t/O3Cm/YvilKwzacakom5+EQ8UWYhnQHKURH@vger.kernel.org
X-Gm-Message-State: APuU4Z8dgf+Xzo75hNz1GqYJHnmwEgjuxHxzKeM0CJGDjML912Z1UBiZ
	jBgfGw/3hQDI64QHoJ4uLRWnh4gHP9ckRx7y40lZ9sJojy/UuMxZ2mUB
X-Gm-Gg: AZFdTZf7AZI6h7rj6UqL5qeU+PTNgACOcLKW91e91bzPGopWsuDPLaYrwiJ4HyiVz0O
	WxeGAPPFVmkpNJySApB+cwSm8Baa8z/gr8sCnOZV/AYPERFyLq1DHojLuvkV6iv6El7wZYWQOCi
	NpWcbCo6gAFpEbHojOqklh+5+21+0y/oWDVphWAMitcoACHwZ53lmFofrN2eVxxhcVGUMa/Bvif
	AsPPiqBu7n/Pg14hxrLshPUrfd6+X2u1Yws7Qo07agMUkWIprpx7QCbgZyRqlfKd0COmKNZPySp
	o5Z/RkOYeNy5WeKEe9reOHlmiUDcmmybeEB7tzxkD1l5kd5sLgPRebAsNRj7n8biyExDkweOeSL
	eHojLYM7ralI0WxeX7P27ynoZCtzx15nbYlRu0fmQQ+s4aSGPMQBYW/qQ1thxZw9nm5y7+r6aoT
	XFCLqAU1HC8mfNfBh+oCAb0D3XfoymDAe5NmCysFVwHsomkmMxaEPcXZqJF7QTIZHGDCcIdcMKX
	b+QbP8lvxVLj3BUo/JT0tcN5G/izxbC0yAmuA+jjPUi5oTeXc8VvakV1ulIpPrmwFSVwhHzGnA1
	4Yx8nOe6tOqEwpvrPDYWwawgmOrZYQ==
X-Received: by 2002:a05:7022:3c07:b0:1b5:514:6a23 with SMTP id a92af1059eb24-1b55689e9b5mr35845528c88.13.1796300046484;
        Thu, 03 Dec 2026 04:14:06 -0800 (PST)
Received: from ThinkPad ([192.220.23.71])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm101600588c88.12.2026.12.03.04.14.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:14:06 -0800 (PST)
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
Subject: [PATCH v6 5/6] platform/x86: thinkpad_acpi: Detect auto-mode capability via MLCG
Date: Thu,  3 Dec 2026 20:07:03 +0800
Message-ID: <20261203120704.41431-6-kmatzkaczor244@gmail.com>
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

MLCG bit 20 indicates whether the EC supports the auto mode of the
keyboard backlight (0 = manual levels only, 1 = auto mode available), as
defined by the firmware.

Record it in tp_features.kbdlight_auto, for use when registering the
auto-mode trigger in a subsequent change.

Link: https://lore.kernel.org/r/CABxCQKuEP5wMSstO0MK1MhaqXTKrPhUSN3V2mrE_42j4cXsXZQ@mail.gmail.com
Signed-off-by: Qiling Zhu <kmatzkaczor244@gmail.com>
Reviewed-by: Rong Zhang <i@rong.moe>
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
---
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index 764b1efa6..8f73f87e9 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -363,6 +363,7 @@ static struct {
 		TP_HOTKEY_TABLET_USES_GMMS,
 	} hotkey_tablet;
 	u32 kbdlight:1;
+	u32 kbdlight_auto:1;
 	u32 light:1;
 	u32 light_status:1;
 	u32 bright_acpimode:1;
@@ -5105,6 +5106,9 @@ static struct ibm_struct video_driver_data = {
 /* EC level that selects the auto mode for the keyboard backlight */
 #define TPACPI_KBD_LIGHT_AUTO_LEVEL 3
 
+/* MLCG bit that indicates whether the EC supports the auto mode */
+#define TPACPI_KBD_LIGHT_AUTO_CAPABLE_BIT BIT(20)
+
 /*
  * Cached EC level, including TPACPI_KBD_LIGHT_AUTO_LEVEL.  All state
  * tracking compares EC levels; the auto mode is translated to a
@@ -5189,6 +5193,9 @@ static bool kbdlight_is_supported(void)
 	}
 
 	vdbg_printk(TPACPI_DBG_INIT, "kbdlight MLCG returned 0x%x\n", status);
+
+	tp_features.kbdlight_auto = !!(status & TPACPI_KBD_LIGHT_AUTO_CAPABLE_BIT);
+
 	/*
 	 * Guessed test for keyboard backlight:
 	 *
-- 
2.56.1

