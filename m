Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436794;
	b=yKt+q+QxuG5bnqSPqBQTw3Ts2MoYs+CWIIEHTUAU4Qj0mFvX7gGCfT1N15S5n4iK5g8a
	 WhTDnjby1KqyKueemk1d5N1O5Llzz0PXNgQD+0GwyxrVSgwwfXwWLXslln0pk2npiijbd
	 OPwwKfLFK2VbqZgiKXK+tV/NiLW1CCNz9Hp0DTffk8v70DL3Bk6u21BJFFqAZ7k+Ku7NZ
	 ffC9SsoVvowi4vrzemMby1zR7Lt24XqZT4MVbr9BfTAFE3enW39OqxKp+VTt3QNb0iFHd
	 zgmqc93tAKtpHXv1xntk3djoY4ABfvb8/icKkFm7IAaBlMVT8/0bkl6443dA+ZefI6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qy/UT9wWP5iwsqVWhmrxDBwuBH+65SnuA3qWtcNQOoA=;
	b=Wm3IdMzRU/t/PaT+Yxba0M91Ss6gxtREhAqQZMLIteRAKbwBoAMdE04FpRhdP0iDbafJ
	 owbKwtimw2bWFtNJTJRs3BA/FLI3UmV2ZABKIf5azb/VXp70JN07FocraWKlUSeaqwm9S
	 hLTBiRGUYs5v/mwc8BO0mUqP62WVuOv75CaL5oUzoGWZwMOIaS3i7/dGyadWX/StJBgpp
	 sMsGKlc16gtincIch3w2KnDSziGNTUEnEtxG0EO5+0AuuCgs01yi0k9sXUMlkzmnD+Upy
	 zwjWfaDH3kNJhoPXEF9g3+VFL1isNKAW4lsiJs+RpgTEzOWpMWSz0/pnqjzahden4wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sqguAMVt;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB588606A33B
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 15:59:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB588606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sqguAMVt
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b035644debso21694351fa.3
        for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 07:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436792; x=1798041592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qy/UT9wWP5iwsqVWhmrxDBwuBH+65SnuA3qWtcNQOoA=;
        b=sqguAMVt82tAhxG9bWytPmaSZ/Nvlt9MNEk6Jk82+doy0zALU3vFCJbIwdy4kKVZrU
         gAJk/9c94aBuTM5hBRRPtA1eBvHVpW0lBxeUAyn2Y/t48lmYV6z/bFYiVpSItZE4FmGM
         AIkP5yjyrV/1RhC1X6gkcvcTbUkH1CoHzjDbUSzHuGYtE4J1h1g5h+8TsvbwCc7oAQaQ
         3Zr36DTaei93SbtjGBvwVF6AGEWyxnsvBHUvrRPEaygI7kvg+i7tWCTq5tk7b3MnChEc
         N1JFikwXOOuIZBEQd1CaEGYF2GfQ/X2YczrNc3zh0lERSZ3H6ZgSpjCXkaDParBeHK5i
         uWXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436792; x=1798041592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qy/UT9wWP5iwsqVWhmrxDBwuBH+65SnuA3qWtcNQOoA=;
        b=yo7s6+c4DVNRXM5zGBdfB7YxfZpUqc8AorM5CE97nbDYsvqVmrfDsld6SyV0HTia8/
         RLyste2LE4hq2P3Tmtqm1ptRo/hCSedUeaoQUHOIoNKpeDyF6d2urhoxKlN2Pfvm6b/y
         kuAXeUBHSxz1WQC/iWd6gMGAdvl3euPmh/JX6bQV83uNE970xyew8Z8prW5W46oBYfYD
         t0UXgtrp29+oXOFJg+aBjWcnNn8EGoFzYhpqSYUDxmdSKxjxeZuWEfcXnmNHQE+N8bEu
         7B3jUQh51eSJKm2MX7LZCRwFexo9QF0ZN0In0MSt9SDAcxRGEgr55ViXotHOb62rBCwI
         lV/Q==
X-Gm-Message-State: AB4q+uGV4R26FzN569loAEaRrlGGg29gM3sDppBOISlj1OVUgJ8XNGTw
	Ymhg2SvQfE0etQWYvoshd79PGd9CMaHTzh9iuXfsa7/ldRIEsHoAp6oU
X-Gm-Gg: AZFdTZfFi9lJ63cSTG3S8lGx1SGtKTEQs1KsKzXY3gRaxcsnlJT+MkGyUUwlRVAAU9m
	ZQhCDuxVzpiDdHGmWPYe+Vi6OU+gYNWLm3dlpwIbV77U5p3DpqtQ7GnM/x0as3EVf0pqrmTL1Ok
	TOEAjatYc/0fCjFU36zzv4I1qAhefv5ns9bAkowqwwPCpxPe5ypQ7KP/8P3aNnmMtQ/04QEUjWk
	OLbhIE4GrJfEbUyZzt3eDxatf9v12taRgrte2fGQVSYklkORgsPZ/501HZzqENPQJxYAQM73JFb
	xQpKkjPr5ftO8MU3RMyP5/w1c7IuB/fQKl1lOxlLaj/F+FINYELUUK/2t8w/jT+ajvwXBdq603a
	Ff+N4rvEAthz+IfjkMAMk6tI6fB5DWfngCEeq7WRE0CdUBXu4FaBUYl05s22/N0RYFhh452MZlt
	dO9GLaBI+QrF5euCv1to48eC8SAsxaLDm/maNPhQaMbQcdb7jDPJXytCFt7POukXLKjZ8+dzcJH
	xEy3HxPMBZV3jtBGaKFsLdoaZRmdgRUkE8gAk/1WFO1tJrWzsmVkCHLMbV4RE8kxwKLoQwObNdP
	7EWfGMhGdv6y6t6yc3oAHlO8y9CEBvIGVD+UP+KLZsu0MRDwIAIwYGZE0qayXMadEGhfUgLBCBX
	p4YNySlhYJbWCT9lG6xiOHz5e7pnOe5I=
X-Received: by 2002:a05:6512:10d1:b0:5c3:aa1a:5200 with SMTP id 2adb3069b0e04-5c54c02a6eemr1182206e87.30.1797436791313;
        Wed, 16 Dec 2026 07:59:51 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1289434e87.70.2026.12.16.07.59.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:59:50 -0800 (PST)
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
Subject: [PATCH v9 2/4] backlight: aat2870: Derive brightness steps from max current
Date: Wed, 16 Dec 2026 17:59:29 +0200
Message-ID: <20261216155931.420378-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216155931.420378-1-clamor95@gmail.com>
References: <20261216155931.420378-1-clamor95@gmail.com>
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
 drivers/video/backlight/aat2870_bl.c | 38 ++++++++++------------------
 1 file changed, 13 insertions(+), 25 deletions(-)

diff --git a/drivers/video/backlight/aat2870_bl.c b/drivers/video/backlight/aat2870_bl.c
index 4fc2febd07b25..304f036414373 100644
--- a/drivers/video/backlight/aat2870_bl.c
+++ b/drivers/video/backlight/aat2870_bl.c
@@ -20,22 +20,9 @@ struct aat2870_bl_driver_data {
 	struct backlight_device *bd;
 
 	int channels;
-	int max_current;
 	int brightness; /* current brightness */
 };
 
-static inline int aat2870_brightness(struct backlight_device *bd,
-				     int brightness)
-{
-	struct aat2870_bl_driver_data *aat2870_bl = bl_get_data(bd);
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
-			     (u8)aat2870_brightness(bd, brightness));
-	if (ret < 0)
-		return ret;
+	if (brightness) {
+		ret = aat2870->write(aat2870, AAT2870_BLM, (u8)brightness - 1);
+		if (ret < 0)
+			return ret;
+	}
 
 	if (brightness == 0) {
 		ret = aat2870_bl_disable(aat2870_bl);
@@ -128,18 +116,18 @@ static int aat2870_bl_probe(struct platform_device *pdev)
 	else
 		aat2870_bl->channels = AAT2870_BL_CH_ALL;
 
-	if (pdata->max_current > 0)
-		aat2870_bl->max_current = pdata->max_current;
-	else
-		aat2870_bl->max_current = AAT2870_CURRENT_27_9;
-
 	memset(&props, 0, sizeof(struct backlight_properties));
 
 	props.type = BACKLIGHT_RAW;
-	if (pdata->max_brightness > 0)
-		props.max_brightness = pdata->max_brightness;
+
+	/*
+	 * The maximum number of brightness steps is determined by the max current.
+	 * The aat2870_current enum maps directly to the allowed brightness steps.
+	 */
+	if (pdata->max_current > 0)
+		props.max_brightness = pdata->max_current;
 	else
-		props.max_brightness = 255;
+		props.max_brightness = AAT2870_CURRENT_27_9;
 
 	aat2870_bl->brightness = 0;
 	props.power = BACKLIGHT_POWER_ON;
-- 
2.53.0

