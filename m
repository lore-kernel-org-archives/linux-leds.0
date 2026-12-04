Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364392;
	b=4EkHzZX8HjTc7RHmgEumsAjTJ61bpdp1aYx3wDah/fcHX/iW6jgG8bODlJFAqg5tzxYs
	 aEUszAVCKCW8XFNyNwUNRTDb6mYIahMj7SPRu7vSliPh8OQxDhok32Kz533l1WDVfTJBW
	 yck0nA/1WbsaleCYDTaP83UQGJ2rmZcG9GyW62/Pm9wO0JiEmpJM/HoefK91yoorKaSZO
	 IXgyFUz7ztRoibimkl26vi2aHODvWTTZmCaTtgn77TcaSf7gaRi8mZae8+XgLrf1iXT3f
	 sVmUYhQDwx1u9CPejmBJKt9esqExAaICjVEb14KPkAU9Qu9/SyA9AbehnTxAxGA7hng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lX4a0Ka8ixKkPEy+ySSNBY0xRQ2Dwb5GC2sClh81gUM=;
	b=IfBHLrOCysNLIpXypILV9FWzEj+aAPZJo3qSrvoKXyUE3YxzegQHnTEdUBbMfCqgijkg
	 uDvwpjjKduyRIP+1FDKzwJQlhGv4XGhJk2alRmntMitUravR8QWBAc3se8ARlMZCsoBhn
	 PKFkuKGeO72d1EWZ/gSetdwHw+Zq0vDkUKsr9xAD5DcLILKG5lxF4MMle4U17sidqMUVt
	 V1QHlt3ySA4+/jRIu+8TJ4DXhHerjvuXPB7kX4Ac5IAAdsWm1cO5LMa7XHx2iKqRgQHkc
	 BYI6ONC/rZ4l6KUgJvuL4N57EsC0j09jWDJp/mqt4NUfkAnl5bmbosJgQ6FKKGMC8LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CmkpbggV;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE220606A338
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 06:06:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE220606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CmkpbggV
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3683264fcso350643e87.2
        for <linux-leds@vger.kernel.org>; Thu, 03 Dec 2026 22:06:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364390; x=1796969190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lX4a0Ka8ixKkPEy+ySSNBY0xRQ2Dwb5GC2sClh81gUM=;
        b=CmkpbggVYGDDtTW6gaTCs2W7Sy+OsnCazU94uJHACa5lux9s5vLYPrzCAUNJWz/366
         nd8Te+tW7Dn/BoEI71zkX0exlm5jYdA7xLydKxc2+kbTNN0PYWygIxbi5zgHtD6Zjz/u
         S7AHRWLxyYemqG6XwgGH7kFsfF2Zxd2YOuiNrbhPd50+Rh7FdlZocHzgvEWp2xBCfV9g
         kWLWQ9XJ6P57Sy+us04L0p/TMptO5i5T9RnuDLs069O5cE85Ug4hVXPwr7CZoPD9LV74
         hGRa7/ZN9lRjHKMs/zqa0HQJufz+hDeFwjmH2Xjzi1zQ2P+GFrZPnCY095l1uSokTzgQ
         /RmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364390; x=1796969190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lX4a0Ka8ixKkPEy+ySSNBY0xRQ2Dwb5GC2sClh81gUM=;
        b=l0bUJxsfDYOfcWQSzms6IjIakBUyxGppIHgrNaLyRK2720Be24nLaohGaLHC7OziiG
         RaCKCk3xAppiqNcnmuOJA8zzGF2M+P/BrUyZcdkHV1oHrFjdkKlBZPGmjB4Bpm0NsTK4
         8mzFExxZRvI1k1uM/THEeFRh7R/uyKJVSzI6P8wBCZ/HhF2OitmMLgqHV6W0fKt7AA+K
         PaSKnEZORb9sCNb44opeA4OOmOzHpmYaihLX8OC+a6y0aoIzUJwvJ30z3LskPYN+6f3f
         3WfRZKbsxxFBwzaUAtdIDTp3DiBWwW//lirIaURJOxNV6XfKH1GaMNA3GRdwjQD5b0wJ
         6tyA==
X-Gm-Message-State: APuU4Z9iNEPfTMOLbawgyuINYzyBw6KQmmp+9IWuGBqLfMUVE0VPUkrN
	upQT+CUTpIoL2rmdQnEi07uatMRd7enf/1b7nzrwmkl5JVq7XS63g1iL
X-Gm-Gg: AZFdTZfM1wU16SD1A3DYH5heJRCBl2bw1yr5CAwN0AFX1eAYLMz+xs3L3aq9BNjvVOb
	1qjbMVVmSaqmLoIbGNu6XU+POy2g8PMt11STl177zkETMSGJU9jgumk05yFiH7TgUgoSkKbZe4C
	uWacemWDYImDXJQQo0aUz2YAs+l262Fckxfszcb/sd0x3/PpuZU23VOMqmjGlg3TsKVB2v9RPqE
	MwnFZDWNmRqSbyl9czphu3QgVTTebyQkmiYlnGS/y+usi8Nm9ZwezDNT0S3o74R0vS6O/Bqybx8
	bnmS2fXtMtTAZ9SHqncMp/rEOavQ6hhtDsfqdi6e/Cz8a/e2NE+atACmiaG6E+drzij7QcyGCnb
	0iEx28omXdKjkUWsiP/nw86jAvbai78GdTuZjuCScaDghRtKCzpNsNQJb1v9zE8gNcfDI5SoFaS
	6Nyj22Rxj9YxFlkN0vJUeqFYt89rzdhhmjoJ3xxeB5FClZXQn8qdsxPyUhmfivke+JrUTlaO5R1
	1cfWNXhIfuS0X1wT/T1YPCiH57odpGzv80z88ExYraheCiXao/KHePCX5KhLtzeDhzJuKePPfbi
	EFWgisPdpMrrbCFk+Rv/7htLzeb2SAmOnVgFQHTGXb476+vVWI8V4wprxE1guYwcr7CfGi5Sgdb
	Go6cK1SgRSg==
X-Received: by 2002:a05:6512:3f05:b0:5c1:49fa:a741 with SMTP id 2adb3069b0e04-5c3861f4118mr167260e87.51.1796364390158;
        Thu, 03 Dec 2026 22:06:30 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa35a4sm340857e87.69.2026.12.03.22.06.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:06:28 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v8 2/4] backlight: aat2870: Derive brightness steps from max current
Date: Fri,  4 Dec 2026 08:06:03 +0200
Message-ID: <20261204060605.20688-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204060605.20688-1-clamor95@gmail.com>
References: <20261204060605.20688-1-clamor95@gmail.com>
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

The AAT2870 allows only 32 steps of brightness, with this amount defined
by the maximum supported current. Remove the need for max_brightness by
calculating the allowed number of steps from the maximum current.

Reviewed-by: Daniel Thompson (RISCstar) <danielt@kernel.org>
Reviewed-by: Griffin Kroah-Hartman <griffin@kroah.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/video/backlight/aat2870_bl.c | 35 +++++++++-------------------
 1 file changed, 11 insertions(+), 24 deletions(-)

diff --git a/drivers/video/backlight/aat2870_bl.c b/drivers/video/backlight/aat2870_bl.c
index 5af36d3784f11..ea955b55bca18 100644
--- a/drivers/video/backlight/aat2870_bl.c
+++ b/drivers/video/backlight/aat2870_bl.c
@@ -20,22 +20,9 @@ struct aat2870_bl_driver_data {
 	struct backlight_device *bd;
 
 	int channels;
-	int max_current;
 	int brightness; /* current brightness */
 };
 
-static inline int aat2870_brightness(struct aat2870_bl_driver_data *aat2870_bl,
-				     int brightness)
-{
-	struct backlight_device *bd = aat2870_bl->bd;
-	int val;
-
-	val = brightness * (aat2870_bl->max_current - 1);
-	val /= bd->props.max_brightness;
-
-	return val;
-}
-
 static inline int aat2870_bl_enable(struct aat2870_bl_driver_data *aat2870_bl)
 {
 	struct aat2870_data *aat2870
@@ -69,10 +56,11 @@ static int aat2870_bl_update_status(struct backlight_device *bd)
 	dev_dbg(&bd->dev, "brightness=%d, power=%d, state=%d\n",
 		 bd->props.brightness, bd->props.power, bd->props.state);
 
-	ret = aat2870->write(aat2870, AAT2870_BLM,
-			     (u8)aat2870_brightness(aat2870_bl, brightness));
-	if (ret < 0)
-		return ret;
+	if (brightness) {
+		ret = aat2870->write(aat2870, AAT2870_BLM, (u8)brightness - 1);
+		if (ret < 0)
+			return ret;
+	}
 
 	if (brightness == 0) {
 		ret = aat2870_bl_disable(aat2870_bl);
@@ -143,15 +131,14 @@ static int aat2870_bl_probe(struct platform_device *pdev)
 	else
 		aat2870_bl->channels = AAT2870_BL_CH_ALL;
 
+	/*
+	 * The maximum number of brightness steps is determined by the max current.
+	 * The aat2870_current enum maps directly to the allowed brightness steps.
+	 */
 	if (pdata->max_current > 0)
-		aat2870_bl->max_current = pdata->max_current;
-	else
-		aat2870_bl->max_current = AAT2870_CURRENT_27_9;
-
-	if (pdata->max_brightness > 0)
-		bd->props.max_brightness = pdata->max_brightness;
+		bd->props.max_brightness = pdata->max_current;
 	else
-		bd->props.max_brightness = 255;
+		bd->props.max_brightness = AAT2870_CURRENT_27_9;
 
 	aat2870_bl->brightness = 0;
 	bd->props.power = BACKLIGHT_POWER_ON;
-- 
2.53.0

