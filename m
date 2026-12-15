Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319902;
	b=GySKUumHsyDKhTtWxfubLT23R0yJuFUNT5JV2JcGZW+v3gTFCH+BuXaGkQ6mEjNTET7J
	 JG0HkT2uCZYPJsh7DDtj1cScjfEtCWPdmzxEJdxzQG8wBDY42hBhhVh0WdazgrWFd4vNG
	 JhlHWAjje5sKlxNMr0YUI6ZAajTlnj41Jg4NniYkGuuIHjS+YB8swIOC0DAThhauSrXfJ
	 +vADMrDBTAJZoZVCPiUUX0EeY2d3xvdJI1TG2q9KbcVZxN/ntae3uhp1Dn4Rp2IOLuuas
	 f4NlCBfAsCogPmff6Qp6p3tfXy34UuaD4SxI/aiM6U+r67ISJfyXuEEMgs/Vz+8N6TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=djKtrLh/yLHfkCC6/WGzcMUBtGHo7m0Kbla49VYihfE=;
	b=iNINBMY9dzlTzcZs0lU67qG4MrI5Inj3D9+q2ySKYCaC2KYjXTQx/4O9loKXFnSrs/Qm
	 /QJICIhNf7pASFcyxzBsoY+Rip4n8qFaotsCZacheInbQLC0cINXsrzxe80nLbmVVtIMC
	 YKo0A8z1NjZJXaZ2eXmN5iWeFki1HzoCDJY584VESr+EoMWoxBWB788cHAiLGVtsA+lxF
	 zG2531yHtGO/pvpj5NvNKjdLAZ2q1uyJ1WzYEw2MQ7BLReIDygLJfWMwKMv7BbD2/KNfz
	 wTxAA8HJMaHD+n4nbIaQ5DsH7XuERJ/tRIa64cYhaIiR12rrTmYFrIqti9FRIan4R9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCXEtHVy;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDE31606A322
	for <linux-leds@vger.kernel.org>; Tue, 15 Dec 2026 07:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDE31606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCXEtHVy
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386bd881d39so887789eec.1
        for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 23:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797319901; x=1797924701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=djKtrLh/yLHfkCC6/WGzcMUBtGHo7m0Kbla49VYihfE=;
        b=FCXEtHVyzTZPhLuSYwV3msZ6iyTMQf1JBJJC2ZhjPBKCthyqAwSI/q0jU/gjKaDP+7
         RoPkyszJIalNyBsyFzNXoEMSkKC+oznPCN1Kpyv68YEkOBuAj4ppQsnKrg23oFeiiMbg
         vfLMz88dA7wvT4CVNxWMnEueoFCmn6s0d/swtJsbC7vbD7SCiLx3eJPB2tVwovRUOzKl
         hOwToVtAJw8cOfnNtaJvN/uGGJ70JYlcLpPEvaRKPYBB11iD0S+5MpDTTx47RW97iOYS
         i3ZtQgoqbXSFHxFzknMi3FUafe7VbOt9+VKwlZnmtrtN2bg1ctmf70rYEpyLMz2a7AJD
         8ZfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319901; x=1797924701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=djKtrLh/yLHfkCC6/WGzcMUBtGHo7m0Kbla49VYihfE=;
        b=PMimtyqyFDdn+Q9lYWfyaJFohWFGczSqFZyzwgTL3W04ZtB6P9ZMSvx3IJ1H23lZPC
         3qAr+b56yvRkNq9M5pPx79uNt5urVwLlRC6VbKlj+cI7laiOgB6MgVSLsFfelAA3hUFC
         uzLtqfSnCVEOzDAOZKQoW3RB2vb27ynkM7MvY/4DO9hZPPqFKskyKLq1jsLf9skeSsUn
         zl4vDk6Ufm5OrarETzvX7lMEXWiGpmp2bOnJq/kmKh9LI/JlefdEWl3U6EEyr+zpfLPr
         nWZmIcxXmMdCxni1zROevM9jZgBh6M9PcU5IkR9xggcxyKUIyJdDRqa5PSGjpWJGUx7v
         iGZQ==
X-Gm-Message-State: AB4q+uHErGexpdzANvoAd9+m1Tv0ICtpRTuEa/kAG4LgAp55hlxvRc8H
	KuYFG2Lcgpe0iQ6TevBWOzvYVGifzPd3gcl7T3pzJ7DY4u3u2PzpT1zO
X-Gm-Gg: AZFdTZerF5RafBRPN87FwjKwMTF4srVuNLhdJBlwsY9rb8YLQg8T20Lt22F5xHBz0lL
	NO52rR3EAQnP7OGv9v8qL7AVcu7ZsKvkppCEO2diV85mr5X1s6KFLrfdIbcwQxfTh3jfmGmybcW
	1M8Qn49LPEIFspebjNWDj9yEJ9+pkKxhrw2ebJsBPindnor9NlgG7bi4KQMeDDP6pPElJZdvzJx
	Me3z/HAXnQy1QU7TRRe0R/tYVHAIWtjKeCgeSoc2lpOLzgRvCr4+82K+ukt17FgXMxH68rpG6TV
	8ZNlZvLxEpYVKgYl2ZJY9Ue7IADpCSQVxZ2AmmtLHhkViYhEYs2YFSQWhYuY4Vrp4nBj1+XeKfk
	oGMwAB53VVjdVHsItNsLRi1xcXm7ovJIjdyPSO4EcG2zhyACL9qjASRaA1jdasibOjD7sLr0t4W
	D4cO8Ly33rECLVSI6KTfOHFLCfl2qscvNRka3duo0asN1PK99GsFYIqcciD/bqKWPJwavaxAdpl
	c3p3ySVvstA9m2uP0tuj3gTiDP5qoM2a28Zy0KMvavxh9Q4wReJOqfK/v/snqSc/097M5wTSmSe
	tVFnbHNjzUmLPx1bGzM7rHDWxkEkQqqyMNWQX1H5bBk9QMlvVm/gNpSG5HrCJyA79LCqpOXH9Sf
	yY7I=
X-Received: by 2002:a05:7300:c88:b0:389:e910:b742 with SMTP id 5a478bee46e88-389fc97569bmr10739215eec.32.1797319901072;
        Mon, 14 Dec 2026 23:31:41 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb30dsm2667065eec.5.2026.12.14.23.31.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:31:40 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] leds: is31fl32xx: Fix undefined register write on is31fl3293 with 22khz-pwm
Date: Tue, 15 Dec 2026 15:31:21 +0800
Message-ID: <20261215073121.565149-3-jerrysteve1101@gmail.com>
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

is31fl3293_cdef left output_frequency_setting_reg uninitialized, so it
became 0x00 instead of IS31FL32XX_REG_NONE (0xFF). With issi,22khz-pwm in
the device tree, is31fl32xx_parse_dt() passed the REG_NONE check and wrote
the 22 kHz setting to undefined register 0x00.

Set output_frequency_setting_reg to IS31FL32XX_REG_NONE until output
frequency adjustment is implemented for this chip.

Fixes: a18983b95a61 ("leds: is31f132xx: Add support for is31fl3293")
Cc: stable@vger.kernel.org
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/leds/leds-is31fl32xx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/leds/leds-is31fl32xx.c b/drivers/leds/leds-is31fl32xx.c
index a07f853c3b0f..934028925cbb 100644
--- a/drivers/leds/leds-is31fl32xx.c
+++ b/drivers/leds/leds-is31fl32xx.c
@@ -555,6 +555,8 @@ static const struct is31fl32xx_chipdef is31fl3293_cdef = {
 	.pwm_update_value			= 0xc5,
 	.global_control_reg			= IS31FL32XX_REG_NONE,
 	.reset_reg				= IS31FL32XX_REG_NONE,
+	/* Output frequency adjustment is not implemented for IS31FL3293 yet */
+	.output_frequency_setting_reg		= IS31FL32XX_REG_NONE,
 	.pwm_register_base			= 0x19,
 	.led_control_register_base		= IS31FL32XX_REG_NONE,
 	.brightness_steps			= 4096,
