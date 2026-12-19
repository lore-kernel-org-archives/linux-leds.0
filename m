Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676003;
	b=EhPhhbBDfMduLYl8jF8bn4hgqinmsRwBV24xy1uXSWXcNKJFMVl1qKMNopZcuVVGVEjN
	 HwHw3pAuBctRjXeIbZAqlpvpGC0/zn3WJKfphanaUjgle3zludUSp0/AWjnr4stv8IQI7
	 swpsoz6V1JBE2e1e0inCG1r4EloMtP1utzlwPPgvCZCcC5yRzHtLR+XQMFYdQT5mK92ot
	 bZH67CZY5Mxi3lGzUm9ZTgidUVE9EZy2owRgv7X4EgAhz2/zaIb//VsncrZ3JhWXxmsiW
	 ekOSpyAGUdd6JHi1mCRHfwF98ibVF382i6Y6PyAF5oMc+/1KN/WKZCqasKNwFq0cnmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mrEXH4qH5F1GpW3FegMNty5j15+0Cf1uKz1tWHxkLA4=;
	b=eO0x9PSb/ckP5JzT97vfJIw1jzGEhbyrwKO9KG8QUwdHb9SupUr77HPSZVEnFJM9O+yo
	 y2XliIUeUu3rsAF7slw9GesnWc/GQCYlEr7U3zWyQDM7dO9HWT36L+Hwpr8Z2czVJVMlv
	 NZE9OQ1+T2kQVt3eYIEVnBcfl8fw3RGSlCpv7knsIR9e3wTGr4+Xh598HHQc8NGhXXDfE
	 H0DhtWMlEZyLXZu/mTZD04Ft6Gesyhh8mpJWEs0mbl6sFRLQttFaGqkqegAYv5AnaLF/X
	 fZOyBMx64es4WGNxpuoixZPAbTMeIj/TmwtpH69nh2CoH3cHhV6wtwzmXTGCVSDsCRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSENJx1Z;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D76CD606A680
	for <linux-leds@vger.kernel.org>; Sat, 19 Dec 2026 10:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D76CD606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSENJx1Z
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso1069033a12.3
        for <linux-leds@vger.kernel.org>; Sat, 19 Dec 2026 02:26:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676002; x=1798280802; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mrEXH4qH5F1GpW3FegMNty5j15+0Cf1uKz1tWHxkLA4=;
        b=pSENJx1ZmpZCNwQgsY+a34Gp+cuGOMiMvOBT8UfxnJ/4ffOv7K1mbBwvsCvWjAMXsH
         akJJTQT4P24kCg9kJF5WmTFRQnZxCJqQ5UWaU3QVibqKjN1mtjYkZ7MT6VvBEwhjQLtN
         0LmsgU7JYHL0xHMLXNV9QrjS6VACcXel4GXEG2Io0toDMVWFXTJq6ZXfYhk8Qzvf9vPT
         N4RMIbUhqqdp7sgv3hvIEWba2VzrB8Jxg02diFgMcMIXOpwGKsI2c/cNoDiQThcbbTCn
         GZk3dFXYzMr9IVyj+rPXmlRxgw1WKKNLGE/HHkAW5iWhy2M9K+oBAoFbyNStPYqyX+vK
         dAVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676002; x=1798280802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mrEXH4qH5F1GpW3FegMNty5j15+0Cf1uKz1tWHxkLA4=;
        b=BH+g/Upnmbqn7HBkOgRITLNeco2XFTJoBQF3kvwTvjCtwjpmIpLIeH7O9C6RjyuhTQ
         FQRfWa73jdhf1AzkEsGdfO4QaSkZrwDYCxln1OmR6mLdvJVuK2i1O8hrfuvOoxkKXKw7
         o4A+2XhIbIoXrWSzh3K9LwFQTL6OmsngPckbg63ca9E+raXiV7YAjJpA9ma7SdKNg+1v
         ithwj/cVVdEdhCFj+ctY9nNw4pH62wnyWzEPEuHbfr0SKGYVXyYEE4reSll3yjq8W2lo
         oJWtly8/ppIxtF2gwLBuWI0Ca7Zbq+TqAOyCLLPT3BO0NX67ephM6SSVmgJprKX47c+o
         MSMw==
X-Gm-Message-State: AB4q+uGS117VLknXrFiLIO9+PhiwnT3L+B63diPuEuWmghe5qL+xe7jr
	147fQJ95zNLCubRJHAq7waPtoEZy/YHJeoQc9YKhKKrh6GhpNOoxRbgc
X-Gm-Gg: AZFdTZeW0RhNbnsnfKVdsYcMbgltnZJCd7nFT7xMrgB1FlroDp0371QX1I4Z+FHVM0k
	J7Yf/w3A9Yev4AzxK5nS0UFw4ReU9BbiuyX1oG+frc/IuAaJmEm37Z4XVP7G8fvLaLiurtIPL9o
	+l4KAe3bk5+SNl+1JMmOR0tO40ecvtORs5ZIQ+5ECQvcSP8IHe+xc/LjmNSEs5hUn65ght0yEY0
	x2Itv9GXQhOBD0nS2Lt2Tms11LrkeemuehZhOO0S59t2iNyuBRcmi7BkNzWV5So9VuKzZRemRGQ
	hl5iMP1zoUttVuGZsnpbdrC7lVeyTEBZJNMjcvhf0xwwgRNnL0GP+XMtTrrpJ4z+l/nY3eoM4+w
	L6HQBCwD2HkpmBSAMP/rzdAl4o8Ud2sIT8fcCl9kih8brTddC9MSKyCwHa41X9xBU025oyULy2z
	hQUUs9YX804+MRSEp77Smv7TghhGYu0Fdl2TpA2Es+WlvBZDur20HFz1hIDMekby7PQkfpjQQvx
	QDVP+lmrucwYQcPGBCD14E2JzYsMgLEs95y8pFUWYu753qmbCcVZGWQxkOAfGswbhmTsIK0GvR0
	etWLcix1+FAK/TE3vRXkG6gm3ONGUUmCxCsP9tnjpU/1QDirAKVkkqWZ0Sa6BMp+60ctHrE5qaG
	AeOSNQrlgvZB85AL5tRatop8BM/HSjwfIpDUJ2vMzkptNUKsX7xPxtqmktNlaXQd5rsXElPv3s4
	lM2uPdhhpCJN5AYllzdKx6
X-Received: by 2002:a17:90b:1b0d:b0:3b3:b71e:b2f3 with SMTP id 98e67ed59e1d1-3b9b69620a5mr1127830a91.45.1797676002234;
        Sat, 19 Dec 2026 02:26:42 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm2313673a91.1.2026.12.19.02.26.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:26:41 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/4] leds: is31fl32xx: Fix missing brightness_steps for is31fl3236
Date: Sat, 19 Dec 2026 18:26:29 +0800
Message-ID: <20261219102632.120327-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219102632.120327-1-jerrysteve1101@gmail.com>
References: <20261219102632.120327-1-jerrysteve1101@gmail.com>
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
-- 
2.56.1

