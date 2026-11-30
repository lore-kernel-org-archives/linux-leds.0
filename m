Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044532;
	b=tluRhjThxWkf7TALYAnFxbU++hOaUCtI+hqKlhG0mRwitDspTTbpOW5sgYC4dqZRyO/b
	 MuHlEx/JXgpgV2Kky/fnxuHnZbr1hXU3pv62LBaWg+Je8HzOkiOZafzLO2mTXCgIkR9AQ
	 fg9rL1vTXQ0VfYM4xmDB2uqvBUp3P81XTbHu0urBm307Lt8jDRefsnnztk7jpnvlO7vVv
	 JMTCMMmMx+JZ+XOx0/t1L9J6Dzrzd971WowbrkvcIm1pFtMmZfCWhUcjJiBQvJS8q/Nnl
	 xt9wtbtvgv9Fkx+wKeTf5irRp0YnThOCd+RamuFLfIdKGyVKy+UxeYrQzOK4ooUyRjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mqHqP0M5aeqeZ2PfbDkv9TVYu8OFTFAdbK8RTzQzPGM=;
	b=V9O1hKvwilEC0Teb7CRFwsqDafbymV1r0ha7ixAxWzl1C1ntEy/aU2IKY527sR156Z82
	 SDJCZ/dAmNzXnabLQX6Pg54mhi9yJMewonNQRI9F1TSf5ZJTPnx7O8c88K/Zz3r1OMYf+
	 BpI8OJR3iz/xxktzQz73c9PfgOp33sxCDS1RgIu8t35ZEG3qZ1t+hX0EV/2QnQRPAc3/A
	 zLrTkTwkk7eWI/AAGkkBFiOMIFVpm2fS0IBBbAki27f73IMJq3DzuyygiKQDygzVr9tLT
	 sNASz0aYGFfq5GNVOfxjg9rfKm9aFGM/Rj/1RGecYQAoOVfcyfPo+qpTw9oNEtHxtVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usPuMeB8;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E60606A329
	for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 13:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5E60606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usPuMeB8
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-3869c1275bdso2858773eec.1
        for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 05:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796044531; x=1796649331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mqHqP0M5aeqeZ2PfbDkv9TVYu8OFTFAdbK8RTzQzPGM=;
        b=usPuMeB8jLqpNA0U6qdwqkD5OgkoPP5NAe6b+fofAYnZ572RzTturJlYUIm4bo/233
         h0jz0X2AJggSzlKvOPepyVa3l5nSDhWLBYZj9SyIIbOVBIG6mij4IzS37e7oaBsT2glZ
         fQWMK+f0Qwbmfomt0GpwqC4jL4Gizd5WVmD3KarcUEaJJABmjf+rdNyLsMfLHSxTBMpE
         QrRWpJK0I7oX3tzJlDW0ENj6470mVajb06ACsyQF8nmGOLSlxQAqicg4hRwxua0FMIsX
         nxbma8dgJuU0EImUvbOs6FFWupQ6VE23KAYaYLu4V93OxfZBC0FvTLbenWIIMzCEVa3d
         h5Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044531; x=1796649331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mqHqP0M5aeqeZ2PfbDkv9TVYu8OFTFAdbK8RTzQzPGM=;
        b=2683ALSqrL9tJ1Szk+7crRaT7ZMmDexaV42J+mqMUP8ftBS7UcBABe63A2lpepTLzr
         B1NXAtPm2XBpTUIWAoy1Gobl+ecWOVowLPQJMc3OwIoRCS8wEEGUHKQRQLiODPGesotj
         iDVumby58Z3vxa3FIV0YUCfZIj8I4904TtWmweI4Qlps1xvQ2q82PGUDw8PV4Zdnuqx6
         +IhOzz+SBI/vXpHluAtILl+lgmQGFpDPGwMd9zTl4MC6dHik+GV7mQnHwacbM43/P/CC
         8P52Aif5Pij8C+8TKq2CGID0h9mWtGg56RXHKzdKBWkYufZsox4mFliiYt6B0+Qt7xYE
         rbeA==
X-Forwarded-Encrypted: i=1; AL+hErH3HI9Wr73+B++0UVXrJNWJnXreAfDnDFfZxLEl/EnR84xCgvM13d5MWUIA1j2T7C8TJEKJI4dNqQY+@vger.kernel.org
X-Gm-Message-State: APuU4Z8RhCKVdrF7r5BwZ5oe5EROM7tENgrJoJX1vPadTuPivWZGwxos
	RGO8q2oB3Gdem4XSqEB0C8+oGg+/U9Rp8JSao8huWwQjvV2cpEDDgXvd
X-Gm-Gg: AZFdTZdJvKy02SmcnUEvqZg6lecFpWtyFNIgcl9JTN0V95Cj2pphU2xqBgwZWLdlw7V
	s0KuMRJQJmw4pxrHDpQ7uq2uTIHXe01YSLdzWXwZjzdCx9AkJNMeRYaS+Pc3phN5+HEJUvuBN5S
	5UInb2S1Si71zkrIH1yYnakMwnAtC36ufzEm495pjOzY+7HXD4F1rWeOL9CrWllkN/Jirizh31i
	I6bK/enfGUzr3ftUrqp6krI2iWrrLiqh6og7qIHZjIf9J9HMrL7Cqrg2gSdXPEbieBMpZ9N2uPC
	QbwI1Q67RC21rlF9OTfPzUYtPIJfciQP8wRZwBnhHSj5SgQi2iQnbhXt23ITJnW55/85UjiigvE
	xWt7Toq69Fk7f0mDIaqiTAJSGkuzTI1BmHEnwBGRXi9iPex/HlFg5El2gowKbZ7PKM4V8CXuVAh
	CxRgjixelBLGojYQRsrDHHGNM+qi7wHhQAO7ZOwaChuhpFJxLgQ5kefl5MSBug3kRrSiM3D57JQ
	7aKqjR1MEszC25nyhRc+JMPTdI/byLbQPYce8X6eMT8sbAHR3SfnPTJ0P1+0wlfIy9ptT3XepMp
	Tp6xnJSFLtHRtnWFbV2tnkbwqJI6qw==
X-Received: by 2002:a05:7300:a9c:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-386a8a1ade6mr25271509eec.1.1796044530717;
        Mon, 30 Nov 2026 05:15:30 -0800 (PST)
Received: from ThinkPad ([192.220.23.71])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386992b404bsm84150401eec.1.2026.11.30.05.15.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:15:30 -0800 (PST)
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
Subject: [PATCH v5 1/6] platform/x86: thinkpad_acpi: Report auto keyboard backlight mode as off
Date: Mon, 30 Nov 2026 21:12:47 +0800
Message-ID: <20261130131252.80436-2-kmatzkaczor244@gmail.com>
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

