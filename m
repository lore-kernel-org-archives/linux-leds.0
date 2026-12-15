Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319898;
	b=K/ivFDbtdHSyvmGtFg5Di7+pcM2bEi7Ap1HBfxr+rdxs4qP6nYMgTXGjg7wOAgq3KCC8
	 kYQjpFe4Ou08ihIIU4z3pr29PQwhk7bHgLP2Xg23bdzDdrsz+rvhFrNkRnUypsMUlXEAf
	 Z81RHzmdmQv7nqx24WSAFoT18GswSln7NL8hVC3ihdEKuJH/7wbqtlGCKy7aUxgA0uQnZ
	 DyinoejSqFhyN2FDXyvdxY4NeiSWoG22CY6MSQpuHUPQ6bexCdS1zG26L3KNVH0BDX7CX
	 uREU9P2k617k0rtQYtbb65hsVI1fKt2mq9Z6ciQQ6lTSbxxW0RnH/stLwS/6K594asg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BtRggYrEsm7RzcyEbjTA1tS+hswIOLu7toFfi27/LOY=;
	b=uL5xQTuSabhRwkyXWss4yKLh1/uMNsu5CyxnDDQQ85oqfoEDMXxEkLj3bJ5BZr3Et0AZ
	 FuIi5nu2CfHM10wDCA8Avcrz8h7dNUj2E8S/EHQE/d7eqrod/luoE8f2gQ5F9EQA1Dru1
	 Jy930UnS3i2i1WP5CRZkTR48q4+odxz7Gsyl82AwnFNgKgATDEo5SmHlFa3XGy447ruJw
	 hMAZjmD3ca0fOEB6X4C0Es8NCESmPGDSGNgzmWB3Itm3nvLwfOK+I+nE3bSEKZ/vxurBY
	 rTzhHTBZvdQW91eQGYLYbOPmETvTKu39jB4k+h/r3uLVOb0ps7KDUhaUpnuCXMLNKhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TcsUZj22;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94381606A326
	for <linux-leds@vger.kernel.org>; Tue, 15 Dec 2026 07:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94381606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TcsUZj22
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a18d15c4cso599010eec.1
        for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 23:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797319897; x=1797924697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BtRggYrEsm7RzcyEbjTA1tS+hswIOLu7toFfi27/LOY=;
        b=TcsUZj22cnpPYg7Afz5Q361qn+p3HCmiRHdKRAyTHNqNlpSk8H9FbAPER4z0Zr22zh
         qAr0s28xGt8cHLxxJgeyOGw2fNThg9UnHpb8LF0kV2ieL1Z/y3unlNAwKnhK3dzqzi8M
         CmNR3bBl3da56Jo+0NRPL8NRB91dZP7Ygp+EXRetbEKjvvvRZrQmgGIZIIIY7oW7iC7Z
         3G/fDUqstlltXm6uR7pteGhsurIq+ePW453VBQ0VXC+XKaZvE5/XFVOOv3NUL3ebqPKL
         Bh8U2fuW0QpSKO8qzWNqXCtspqR55lZRTMavlUoYCNvxaBCIpdUZiWaCEYwy7CH1VPlC
         /3Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319897; x=1797924697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BtRggYrEsm7RzcyEbjTA1tS+hswIOLu7toFfi27/LOY=;
        b=FWJC6yQBP7SwgLF3RvE3vcw6T2MU8EqMZHVngrLX478kNbiTWcZwJPJgfG4uYTTiBu
         3gwpf1BOpybXSqCqOvVY85xiDoX85H27QNT1OuTRE5juUmL8NMraruPJHj8MXHHTOgOC
         S0RXWck+UDc0rz9eEKt54JSI6tt7FSR1Fp72fMCCtHnjP33lJbVY0/aPljUArpBHdoR6
         L+uXsz+mIbawhSVc0QGgjlimOfo9ecx8cKNPSNMsaPi+r7iGx/aoqnQf6FnSzZU2EgrQ
         DBrPfujVFIsN5BcmSaw5R4pyM3jbD8XC9U/rgXBsT+rwlQFS8gm2GkceTwqa6ERugHRW
         kbtg==
X-Gm-Message-State: AB4q+uFYzTBi26azFqHNNBwn9E6d0/MgzteSpsb0XSNb2jULvOzWDP2S
	79SRsCaKbFosuRcZldAC14sNz6r5BAbp0L/8IzZoU9qPx8YceoXgOq+D
X-Gm-Gg: AZFdTZfGynA8mFPivTyxfXnwu/NbjildNsoY8kmOxAi2ABajJB8/M15xHBTSg0HYP7G
	E7GigRxRM6eC5Xlew7Avyr5WGnYWt6YUC+UKrCiP3/l5j5PiHe24ARX+toMvnD8Ml0pcw2J09Ic
	dkPolIhLvTPpH+hXH9r/PZ+LMkLPI+L9SLuZfXoy3Fwh5LVDRJz/G/JbfuFYd0XMDa1nHBzVw4r
	3kV195c8SC91DMvKj60tKOU0zG2xeohDh19C7VcXHb8d6S8gXOpzn2ChXTwzfUtpy4eo4zo2z6x
	bKlBtD7wE/cVb68jrBYKgmy7FYiZFgjbiimn2honKbEB6B9fb6W0KbDdhJz8vVNAdgoPYrXPinL
	A/4WVtFIuN5G5zzVjV+s6d6BIiOorC9q/7dzvCznJGOw0mHjaW7bxAgyiCBstv8S/0SFZ63RRbr
	W2R4gdjlqOF0EjEve+f3XrBtxyGVVNXqK4nsO/DGgQlWYYczT7NrsA5qNFfwLP7OEZc8hHqVJIc
	ivlG1Mox5xgdSlyrP8hGlvNv0nYlcrXyWBqz711AHo78zhEKEAZo0NVH1x61P4o4yTJqTrWkMuP
	nmea2ZWyVjP4PKBAqFcCsXK9/gNB+mNACk7YbnP7xjfJpFZpG+fJwkw8wLlY9n++OTF5kla65NA
	u9Q==
X-Received: by 2002:a05:7300:2146:b0:387:2fe5:907b with SMTP id 5a478bee46e88-38a40b6a3d7mr1732596eec.21.1797319896557;
        Mon, 14 Dec 2026 23:31:36 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb30dsm2667065eec.5.2026.12.14.23.31.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:31:35 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] leds: is31fl32xx: Fix missing brightness_steps for is31fl3236
Date: Tue, 15 Dec 2026 15:31:20 +0800
Message-ID: <20261215073121.565149-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215073121.565149-1-jerrysteve1101@gmail.com>
References: <20261215073121.565149-1-jerrysteve1101@gmail.com>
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

is31fl3236_cdef missed brightness_steps, so it stayed 0 instead of 256.
This set max_brightness to -1 and made is31fl32xx_brightness_set() skip
the PWM register write, leaving brightness uncontrollable.

Set brightness_steps to 256.

Fixes: a18983b95a61 ("leds: is31f132xx: Add support for is31fl3293")
Cc: stable@vger.kernel.org
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/leds/leds-is31fl32xx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/leds/leds-is31fl32xx.c b/drivers/leds/leds-is31fl32xx.c
index 513ada8445b4..a07f853c3b0f 100644
--- a/drivers/leds/leds-is31fl32xx.c
+++ b/drivers/leds/leds-is31fl32xx.c
@@ -490,6 +490,7 @@ static const struct is31fl32xx_chipdef is31fl3236_cdef = {
 	.pwm_register_base			= 0x01,
 	.led_control_register_base		= 0x26,
 	.enable_bits_per_led_control_register	= 1,
+	.brightness_steps			= 256,
 };
 
 static const struct is31fl32xx_chipdef is31fl3236a_cdef = {
