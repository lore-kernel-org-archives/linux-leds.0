Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431902;
	b=qRaxQk964gW4qoCVQLP6OHTjwem6ysg7xX6/tl/oQnSObmmePPQ4zZMGzpcGlRhKx7od
	 cF7ZLXK/5TiTCDiUmKyv8OW6u0bRvpC/DqxoJSoWM5GJT0Aip9S/iTgvJEZ4KrCBhBVtq
	 cM9O2kxVyJo7xhFlquRhRCmZYTxUkjD+AkT/kX0hwRDwAs8AeoVcaNXEFKPZaM817n6M1
	 eMaVu9i1/KS0YmimmJW/zUSTbduahQNUOlbTqaGbVm8AqU/lnt24FoKKuSK3KJSdRTFcK
	 3FuKry26Gt5dstbC/STaYXhY1xt9x1a1AP20mNVoy0CjN35g9SUxq9NkykYNNUdIOuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KJ/asylHft8qeI8dYGDEeBJx4HVC2uh5t5gXtYr3C5k=;
	b=rGijGD5TEuAcgumm4jSGRpBWuGkSoNPqO+aoY4Tu55DcclnM6j2FhFS6VVhEaysK5yU4
	 EgNKrBdlrPW0av6Wa2A/7vQamiJ+uGMlufXHFccl2Js2f5DLk134X0e23M1BUn5RGIkdt
	 UddZlyJ6alCFCtCZHVT2IVuU+0dhEoGxRmP+w3ZxuIi3nAldpX/dY4vKjJG80gxvaIF6r
	 sQqFeRp3kmIHCP4HiViCB2v4dmjXH78FTznICTUiDBgkdFmeyz5PwklAviO1YronXhy9n
	 zOg96VqZa6ISJQmjSVGkq32g0ojkZM6oPmI7Ou3d6bdSmdl/4G4wptnQja4hTi1ZVrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OiQxr/18";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CBEF606A32D
	for <linux-leds@vger.kernel.org>; Sat,  5 Dec 2026 00:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CBEF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OiQxr/18
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1230868f8f.3
        for <linux-leds@vger.kernel.org>; Fri, 04 Dec 2026 16:51:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796431901; x=1797036701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KJ/asylHft8qeI8dYGDEeBJx4HVC2uh5t5gXtYr3C5k=;
        b=OiQxr/18mMrxOFnJb7cmdC+dsDuXcvZiMt4/zXsA5tmh+S6makJAxvXdQ5AC7NQwbB
         RwhH/YK85d1W4QYS+jSDyUMeIuZYoYxHrIMWDTaLFCk5kXYKCl+3jiiAyGVZjW+ynnxS
         9pHxJR3QvWWBHCmWgx5Kf4mdiDUsboN8AisQp4HSLCn5aaeVPPmVE6wdG1Myda1R26G/
         pcb9RwqcA0DAHQFsvqrofYpLx+yU5P7ocLumQ8gJBjndk7OG5hy0mVyjZcjlVXsWsaDu
         ZXr+3C8HjqPodGX7/XpSBqIIjFaaGXmcCTzP+q+PGGXrbAx49eYUaE6+PKlJB9m8HrB0
         cu/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431901; x=1797036701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KJ/asylHft8qeI8dYGDEeBJx4HVC2uh5t5gXtYr3C5k=;
        b=AXM0q1vjL2hTuhCtFjRuOdJsk/xQe03OoZonR3JlLjSsUGjRbY/tdGSC7QyiyEs/fc
         8cQ9lXtvx5w+WRsQbSwM4lfAechlku3jkgahiIW2w7v7c6JnEV1Iw3lHPtVSaiOf99OX
         Bd6BDcu0KEnxfxp2blonCWBx/vr5YCyztF4m4P5whb/bvquRWuuAz/sYBQTtum8VfTKM
         eBJrwPzEBY/Rq/WJycgoUBqZF2Ov+UOYUSWYXkXY6Auaip0Rs7BAIVS/QKEpxS9tTa9G
         wYrLRNfqamJPPkcCitnpHmnbvORoXso5lMfdj8RIAzDVwBA8VR0gRRIzEdI1UxnvjX5w
         32dw==
X-Forwarded-Encrypted: i=1; AL+hErFnuCfCnhy2IqznObPCNgCwmYmza6FI5RZlgUR6gR08qUhz3D4GDRqU65x0js/cP4ErgBBodBj6/00q@vger.kernel.org
X-Gm-Message-State: AB4q+uHFdQmT7B+tZcCIgqpCm21kJbWJdRCD40WjnC0oFG6X8PdOorek
	olqxvA7M/QubQQsy4BdR0pJchx/e5if+g9TW0/ph31dPoUimW04e6ys6
X-Gm-Gg: AZFdTZdXfWyPNjXbFbP0Qn6f0CNsMAh/Dxk7F9mmewdQnDgKKFQTNv3o6esENtRd2Vp
	IlQXOBAMiWF8lkW3u22L4N2030TzYpAFaTF57BA5NIcVV1KKVMBwe9NlOOIF0MjrnWTuaDUbYRb
	OH680OERn9eCEn+CwYegFG0Gvyli0UVudlyZX/cFjOgAuxM5BBlsn3zrZQnytVtJPQoZbclXdfx
	0DBaNlXmPFHQNmhdbCQV218aEVNFl00guoA8ZWnetwYTX7zdPFhM+2FD+WyV5qFtlJIt1L47HlA
	RWvKhOI9sEVdlkV9Edvrn0itLaT309Qp0XFj6X+afgIhp0wuyXvAnNlNT+/N1mTknWP72cBWDWG
	j1t1UEe6KeOBiVM2yEo2r4TyJEHezh5geK+KKWr2CYMi3mIhalvXbuN8QKM/MB+Y9kNB+OduXVA
	lu6y3KdryySRd+R/vv3PqximZ0v1uVkNwXWHy3B/Vjst8iRyQHsFdhD/V4Nl6sSkP/kfNGu4/rg
	ZkwHdfx+UIADCvJ+FCRxG7yCHxNXnS4rFVt/au0/W9wpol8TwmSCj5XKXXoKcElBqD3s+QECSTr
	q3edKU4+gFuth40aYf5Xqd7DywmS/sT6Is36MjrRbXm4sNMFfZi6AgQHstlI62+mVdsFMyECbOl
	mRf7T/ldG+0RFCJpzL4dLGJBBft3YEDrh+QpqlKdA856zBPe3wIEqG69CA+TyMXA5rf06i/of+i
	m+rNQ=
X-Received: by 2002:adf:ffd0:0:b0:4b3:f000:1bdc with SMTP id ffacd0b85a97d-4d1eb8cc6eemr5795933f8f.45.1796431900718;
        Fri, 04 Dec 2026 16:51:40 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::100a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm8901839f8f.41.2026.12.04.16.51.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:51:39 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com
Cc: pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	andreas@kemnade.info,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luka Panio <lukapanio@gmail.com>
Subject: [PATCH v2 5/6] backlight: aw99706: Support the led-max-microamp property
Date: Sat,  5 Dec 2026 01:51:17 +0100
Message-ID: <20261205005118.884885-6-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205005118.884885-1-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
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

Signed-off-by: Luka Panio <lukapanio@gmail.com>
---
 drivers/video/backlight/aw99706.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/video/backlight/aw99706.c b/drivers/video/backlight/aw99706.c
index db12ee1c979d..5e0f8ccd3c88 100644
--- a/drivers/video/backlight/aw99706.c
+++ b/drivers/video/backlight/aw99706.c
@@ -77,6 +77,7 @@ static const u32 aw99706_ulvo_thres_tbl[] = {
 
 struct aw99706_dt_prop {
 	const char * const name;
+	const char * const legacy_name;
 	int (*lookup)(const struct aw99706_dt_prop *prop, u32 dt_val, u8 *val);
 	const u32 * const lookup_tbl;
 	u8 tbl_size;
@@ -147,7 +148,8 @@ static const struct aw99706_dt_prop aw99706_dt_props[] = {
 		.def_val = 3000000,
 	},
 	{
-		.name = "awinic,iled-max-microamp",
+		.name = "led-max-microamp",
+		.legacy_name = "awinic,iled-max-microamp",
 		.lookup = aw99706_dt_property_range,
 		.min = 5000, .max = 50000, .step = 500,
 		.reg = AW99706_CFG2_REG, .mask = AW99706_ILED_MAX_MASK,
@@ -291,6 +293,10 @@ static void aw99706_dt_parse(struct aw99706_device *aw,
 	for (i = 0; i < chip->num_dt_props; i++) {
 		prop = &chip->dt_props[i];
 		ret = device_property_read_u32(aw->dev, prop->name, &dt_val);
+		if (ret < 0 && prop->legacy_name)
+			ret = device_property_read_u32(aw->dev,
+						       prop->legacy_name,
+						       &dt_val);
 		if (ret < 0)
 			dt_val = prop->def_val;
 
-- 
2.55.0

