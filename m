Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261287;
	b=fq1TUTWkbMPHjujjK9rLAQCxAVb/kJxD/y0mMto8gNLm/C8S4PAMjdgRJJZPRWpPz1H8
	 LltSmdUt3PyFQY30fpJ50Y79Xrqi+BNwkdhRbM/cMEbWDU44ez8uVRRp1ld1hx5X/PL3/
	 w9+fpIOGp10k3eWk0rlvlgKYc6zV6EbtmIiAQCuISNWde7zO3VyXwqCJnArh37tEmd7DQ
	 NjsJuC9aOGmlhzyZqji37gk5MJU+TRbgQjJNBYWtEMnG7ijU9HIUE5bo8zRAuSnmf5Cn3
	 9/Xf11uOP4WbmGuHenw2Ts4WadkzQgqY23gxXueg1COiYjCzZ9n7JLLAy6sKTyPGwrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=cPRY1zgxhbHCMlXCEz6MZ7JTTsRSpLmhlJBTHyEMruE=;
	b=eE2J4DFTC/m166uy34F6N94G2Jt2bYHsbjzZOOwBkwhlVOFLiMkcIksF9okykKmTLDaS
	 bV50W6n+Diox9T2yAfNLvbMudfPOb8UNQuhj6XhfdAwbmJ0Tixzrcu4BAcpdrEPd5aLmm
	 JtMihgWDlP8XS0aK3rOOz1Hv0MqehFfGLKmdrHbKxt0DvZDh1o2ro06e0xtAlG46a0ovn
	 +HOJloP2JfWFFG0KrGQQbHgn4FXVQU3phmggpqkYZ/LxOkm4VsSaKiPGz9R+7YShj/Mdn
	 qDSC4enjvzLzSTO0UAJvNHYNeABRXTXMOIo4YcgQASuVnuaaQ7n05NfyDK15ftab8dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fhiGHTPp;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BDE606A31D
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 15:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11BDE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fhiGHTPp
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c526cd606f0so500748666b.3
        for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 07:14:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797261285; x=1797866085; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cPRY1zgxhbHCMlXCEz6MZ7JTTsRSpLmhlJBTHyEMruE=;
        b=fhiGHTPpRnNrjKOFIxIqtgjaK47EwWCic8vTOyjx3ulQgGqD+ftuE3fIUluXd6Jd/u
         /o68nrxw9oWsXwy6PAA1jXssQe1YbYl50fHl94ZewwshKCaYU3HpIWd8EJzgMwF93UfN
         L672eXQO3O6avOp0XrlDi/BAS6GWfhFIsXFjB09wwQWSu79ddL7wajKCimBsnkGn3Yj6
         PNJr7lvvZYbgZce/T6vHm//Ny1KE1LTjA4hcY3EWo6JLkq9TxcuePvwIwSdxVhUlp+SZ
         6NuZBItjYa6TjuNK3p9ZsgsYKGDnLHpjZSF4PJzIp33W3YkHjqPSMJwL397KH1Dosg4Z
         OiZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261285; x=1797866085;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cPRY1zgxhbHCMlXCEz6MZ7JTTsRSpLmhlJBTHyEMruE=;
        b=sxp5Jip68rFuXr9MiuA9FTUFVWHE5bUtuxGXH4xB3K6ypL15u6ctUUJIx/1Sp4iqr9
         dB+bp/ZRG8SGHrWzgH8nodcqIg8XvEirIekOrDe4NJtXbibNDDY3ngJhhlhNKpsX0E9+
         fc8GunCsX92OQfrHv+3HBtbKHJaBLwFEijvVFPiPNhzyn96WneGvLetkH7fiwlk2DnXs
         tlShBMAXEu0NYXso8hK/jxAH68FFpRcT0RfIUk3Pxsd+XdXqaY1SeOcP7bo6nFb8noYM
         x6bmGPFkkSiMAw3SsX793UmV5+p7h5iAcbY62XnLUBcEX50aQGD73wHpQXZ+d4UwTi+D
         yxTA==
X-Gm-Message-State: AB4q+uFDepNBZJv07LtVFGpLAWINi4oJQRPWC7L7ToC2298U7fPJTcP3
	KFyeYUYsjNJfV18uPPRo/gWcm6x7zZf5h4ghHIbbGJO8hhNHZJAmF6l8
X-Gm-Gg: AZFdTZc9Qnw1nqfDIML7LKO4crV1Cn8xfJv5SeXIIIAh4z5yrDsF8bI5riuTPOBqa5Y
	Ucb07PFolGOEkoBd/KOVTTekYs/PsGTliUxspwUSrPRSnJVRnS+gHftJXMBQzkDJYnV/Vdp3jAR
	XY4G8gQ0C+0K6VF9UTBosgfuCFTNB/G1NpxnGYXrD1CIGU1eAIWM2S7TiAoLNaMWMx+JO6omnJC
	P8CdnIF/e7MhDlGZy5O2ocMOjit24hLC9DNhoMTAUfdy6S8+8WZgV3r0uwlVOM79TDc9DpPKJwU
	mEdl6KNxqJSYLVfdevei3d7zI/X/RwVad+1R6qldMtdg3/cdkDuE7rQiUs9WSXKiBuub90QxX8X
	RQHQ/JqWNgcicUKUJ2k5cH5dQW/ahd6TCQ/wYJf7/7T44NRWuvhn/SpGM9mHxTG8jVRb84us7TN
	Bvg5hVYdj6CxYxuaUM/c5l8mV1GjU+RB4b+GR40GEPBXh4P5M8q8t9aEFydbsL2zQr0hoJx2Njw
	p9m+4VB1Jgxs7kjdih12uyxJszb5GVFHetOmk4yCw6C6P0Fdk8A52dvy464JenppWqx51SJ1gkt
	Iw8fc/a+bdciqOvBltvv49ydkLNqu/FvGp+ve/RqwPEkizHIBciavVKlenS8izoujVrnNhcVtkv
	6ICEXBdt+JA==
X-Received: by 2002:a17:907:5189:b0:c31:c767:adfb with SMTP id a640c23a62f3a-c55f3535fa9mr414150366b.0.1797261285146;
        Mon, 14 Dec 2026 07:14:45 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b7413sm192069766b.59.2026.12.14.07.14.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:14:44 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] leds: lm3533: cleanups and support getting LED sources from DT
Date: Mon, 14 Dec 2026 17:14:30 +0200
Message-ID: <20261214151432.57753-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Refactor probe and switch do managed helpers, add support for configuring
LED sources from DT.

This patchset was derived from
https://lore.kernel.org/lkml/20261112081941.41363-1-clamor95@gmail.com/

---
Changes in v2:
- lm3533_ctrlbank_enable() placed before devm_led_classdev_register() and
  added devm_add_action_or_reset() to auto disable
- dropped remove() callback from platform_driver
- "led-sources" configuration consolidated in lm3533_led_setup()

Changes in v3:
- remaining &pdev->dev in probe switched to dev
- assigning led->cdev.dev to led->cb.dev removed, &pdev->dev is used
  instead
- error message for devm_led_classdev_register() removed and output
  is returned directly
- updated commit messages
- pass device pointer to lm3533_led_setup()
---

Svyatoslav Ryhel (2):
  leds: lm3533: Clean up probe and use managed helpers
  leds: lm3533: Support getting LED sources from DT

 drivers/leds/leds-lm3533.c | 126 ++++++++++++++++++++++++-------------
 1 file changed, 83 insertions(+), 43 deletions(-)

-- 
2.53.0

