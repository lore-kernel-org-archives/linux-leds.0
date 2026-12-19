Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676006;
	b=TCBxJZS5OD+oxMBZM6sq5m6ZRnZa0+tnQLm3g5uPvXpjCJr4AgKD1OoKVzMnVEOH6Evw
	 WXPYmU3ISiXbYmdQ+OsDfImCP9MgpuZMGTmKdLyvA0NfN2VCKZcVr9Y9y9CpBoJtYaPCV
	 9Esu4nPUzI87Tz/K2kMq4szkrhLPuXF/bEEJaIni99NdpDflmWZ9FlM+hGcj3r9ZezIJb
	 uvimu6j6WXA+kB7JiNuJ6cwiunEcP4I+M7A8Cvm1xFS3AnPu0KysKyMsE6/kDi38FaMvY
	 a7wy4SyNFLz6UI+plbNB7vtQjqownauAxUckAwJPM74OjcaOy5EbFBAvo8sqrG9S5DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3fqCqZulj5Q5v2pnYUWU6EI7OU4xbj6PMLK9daKL5TE=;
	b=x1o0iAsvERnx98O4/vnnOwhT1ZaBzjJ1bDfxeUAg0hYonbJuN06XIJElqZf0ly1GqV9H
	 BFmUay4e4rPEi2NfL4OHgfmI1S9q1YXm5uBwNuFgP6o1quM9V953KTmVSrsDbRajYlZMd
	 ORNC0QuetQFbOlv69fUD81Arbfut45l4bb+1mC//qR0RELOg8bXtRFzv+9UhVbgxIBVRB
	 9c8KhrkjBJ5gfYqTF6k3O2xxt1DXCJNt1x8FnfH0zmWX96lOh0+A7C8hSrzewO9iQXJRm
	 QAlsIwFoBhhXzPT5wbc8eXWtyiydb3Rhbn4jgPZ01v6TwIuRJF1zN5/hO1ezHfFnlRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MO1eBE+d;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F3A606A33E
	for <linux-leds@vger.kernel.org>; Sat, 19 Dec 2026 10:26:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6F3A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MO1eBE+d
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b984e34ebaso1363640a91.2
        for <linux-leds@vger.kernel.org>; Sat, 19 Dec 2026 02:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676005; x=1798280805; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3fqCqZulj5Q5v2pnYUWU6EI7OU4xbj6PMLK9daKL5TE=;
        b=MO1eBE+dYssR1tQVPGpqFIaEhDnu2pnFbDhmaxlbysNg8Sq4NTRDCgTprVt6RoChP+
         GD/IatKTddY3bknARguWHFBQ9t2kq86CiWZ7EHyizUI3YQ1m8CHloQ4eoiTZ1imuL5Oi
         sPP6S2cq6xSEJL8NX88nM4zRYRkriIQpGZbyQXVB2ZCI72fIEDF3y1uDeCq2Yqq/1coX
         kxosfOI2dFtcZ1rKhFX8pGtIBcOGNUaKvR6rhuWF3JEzwF328R5awMVwcQoh3YnqgCko
         XHbBsmN72rwDZZPkW0EZHmJhdst/lz5huvk422dpcppEfOYKYxcR77IE1tztzhTNNrBp
         Puug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676005; x=1798280805;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3fqCqZulj5Q5v2pnYUWU6EI7OU4xbj6PMLK9daKL5TE=;
        b=FoGj7fm1XSZ7UJQ+eM7zqx9BmhQSHwzx5nPaxrvjJJTP6KFK9esA6h0tJ/az4/hmAD
         J7cnXnWSw+oKMK4dXvJyzLFja45kuAiyixAvdy6ROaDFLbA6zs5/HR2hs4wvmg/JRY5j
         IZsP0fLeSe/kAXs0QRhdTMv9hv6+JKHkywT1XmY/kgWLSZXeGTgDvdgP1WvcRJJYlY+f
         JMtRD5rEVFp74QEvXd3CK0e9CffijVivr8lqsgJyadXSkvJ6hwqRRDe+yLW7BAYvEhF5
         t58C/ERplJHeqmcvNLp6hsMCO8FUjE9hP3MFnLXfl5ByYjGFEsiijxLeov8LTDx2/CPg
         9mNg==
X-Gm-Message-State: AB4q+uHpCFGo0ST2LnMVFJ5s6nB2CSoAPYk0nxSpGxjkgxQTfjXTLtGB
	3cy97EBYCrj60ZW52Q3p8IbR93RhpTUNSAz/VPSqHYevdSZts+8lYl3m
X-Gm-Gg: AZFdTZc8/ze0kzUf2J0Fgk/iqnKIrzCrTxhOJQRSMZTLYaUUSAYoyFojpiqOAgoAEk1
	jLkub0SNBoDc3np2Opcd7r8QZavxIhjWjCM49rcvnopUkFYygPMZV8xmZpGjnAycYFDvzvGQHgL
	khF449DkkJwMUh/WL+3TAbHEupUBSqF44+9lPjvW+hLYznVfJTcErVkWsMQZ1q9jBD21NtOe0nz
	QfuWtUMCnGYFhMYUBZcj/Y86vxeUz8VWDXnOJbecVnbvib9sCIx1Pdzs3UgbCNMFjTVfsO1aIzu
	sLQipWqEDRmv/ya5TxK6JoIeBCYywGMEKQuWxA5GD77M7BrBkJIOrFEpedwtXgP8LT7Wd9oIaNg
	6dK5lyR01yG2CXRzoOMkzz0DAn9NBmUlbel2X4DtN/Th1mc33hXpkj3NHM6vwmD6VEvQNdEPpix
	2VhMdk+KtytkNHI96Cc+6T/I24a6P8bK2Xgdf77k+hNDv0TYZv1+07ilrWEdFy8T3WUzh9w2Fda
	iQt1si5/d7CblDF/9ZDSMmgIWATYtB6UZNS0Gv3dU8f7j0cjpkK2ttAYNROuer5IRgf5RjZuVf8
	yqN6JL9FuAp549rWgCIgXfrLQLYv/mEvp3TSe5nWxM+TKQuLGlzKcRnUhFVneqfoPNOSyG23v+M
	i+JJI1o1zsaaAzuz+mmMGLCaSbMxuaHclSVoCuJQ/Jy2AnefwK0AJ4EBUumE6K5BWf+m5Ou1ilN
	o=
X-Received: by 2002:a17:90b:3c8e:b0:3ad:a462:f07f with SMTP id 98e67ed59e1d1-3b9b424852bmr1059139a91.45.1797676005036;
        Sat, 19 Dec 2026 02:26:45 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm2313673a91.1.2026.12.19.02.26.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:26:44 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/4] leds: is31fl32xx: Fix undefined register write on is31fl3293 with 22khz-pwm
Date: Sat, 19 Dec 2026 18:26:30 +0800
Message-ID: <20261219102632.120327-3-jerrysteve1101@gmail.com>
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
-- 
2.56.1

