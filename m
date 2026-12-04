Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365016;
	b=yKwEC8f4PaPz9AXFy+6SuAudb90xQAUvnlj5sQpbG6Kqdt18xe8rn3JTucY6LGESiG51
	 +AAtum9zfYRrLhTBfln5p4A5UwBXTl9T3G25XgqmZx1CzJrrsTAMHYf6VI+MRqWKCids8
	 GmbVY0j5GMvm569MAR/koKxM5r3ygIoTi77UXKhCY8jyAOTA6i0LdfdB+7N1GS8FhCOlK
	 aZrVVNPfRyWsDJNqey1cRr/i1XSc7nLqgJVtSa+jNGt266RKTj6Lixgtmbo6UMqZWQlFS
	 FhemnerMkqA2TAqbXLjP6zzkof4bkZ0SLGH0qDLs7rxnpt/Xes8XKMplyMK6sTmDLDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DEF3O82+spFZnmyStNFODii7iiKhp//NI4/RhF7ulR4=;
	b=afs7g4gnxZmGvdvBWz8xXPM3xa/9DGi4ZO4rkmEBD66/krLs1SXALaNtMB8/4RxUt6fc
	 H9ZuB0IJjA5XhDEa570ZowfUgTkPlqwLrlf+0+qEBPYYdIbjt9J5JkYxJIyZP0Oys429s
	 +eEVGpFR5HV2DC4CPtfDVHSKY6ZgiLUFwNHMcgvjWaGqzAUfdnmTV7XGcYE4Axl+AeQ0d
	 bTAXo+5xlxeppeVy4uHgFLLUMRFe4j93k9Fu6a+HqU+hnf0lO9U/guFpPUyKN1h77H/+n
	 tEjPKVepMdelySpplk6VRmu7dc9wczGhofCq8bZbQGkVMFaHEgRVpWkr77G/oD3Cncw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U2Hbj5fx;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CFE3606A32C
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 06:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CFE3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U2Hbj5fx
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c08539c827so485124e87.2
        for <linux-leds@vger.kernel.org>; Thu, 03 Dec 2026 22:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796365014; x=1796969814; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DEF3O82+spFZnmyStNFODii7iiKhp//NI4/RhF7ulR4=;
        b=U2Hbj5fxq8OfUv7PYJLuRdEsyKLCTPV4pWhJVbX2qtIwq4ym5fHfHs7k0osuR8xh6H
         F12XkotTQYKldjhO+dIxV0WTMGEuvoWSvvBKSLt+QtB26YPcXVo3FjRvwYhIuTNJRrJs
         V1FNf1bUcZO5fS3uwNSPXl6myIC656GtjL7eEBhgECrjYLrVQMV4DekJLe48RLmLrU6F
         s7BPVfkyfpB/KEi+67mbJbusnE30/yF5YSTu1y5gfq52HbpBA4O67/2UZT1CsL4sM3vc
         /8uMjqmLwD91+GIhJA4cZ/B38Tqz4Ap6atANBT3KTsrkUL3zi9UqsdK2mbInlpE+2KsI
         mAkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365014; x=1796969814;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DEF3O82+spFZnmyStNFODii7iiKhp//NI4/RhF7ulR4=;
        b=HlvvK9usxP5xu9eDE6Z1mg0GLc+rP7OeCYBp6hZUf9oqPnm7e2NEfwjoAYqirDT1Bn
         yD0QTxy/TpxKshwQSpP+h2nDulrE2clmMUCRvdBhnYxOOnvnCkvwIs3gDQDWOeEWkizS
         RkWaBtWNpWfUVGiRYK4o1r8pctlWNLnykrXTDESxAKpAOgJot6haB+NJk6snCbynoaON
         BJmmUHOARZALtDBN7I/LoNNOjd3QdXcUvY16Sa5j9uY0i3fKCrSsczBjTKDGSH32xBUA
         mXT6HR7p7zVj9SsN2DUxvzN/WeY/PJCX65Jb01o9GKjOGXnceQSlbzZ/n+ae+meJ0+a7
         Vzww==
X-Gm-Message-State: APuU4Z+4E9JQCLuRKKBM0kTIYvSS6g+IcZVrA2IJvZHKpCqsAetlIJFT
	4w1bszPEVguHjWqu6eLB1vJSCgrk+jGw9X8IaOVn1HtkRHdqfJ+b/3+h
X-Gm-Gg: AZFdTZc9h1MHvEHMsLFPZIO0gPZPwMYSMOxPPtdjLMh7IMqwlGsGZyMzYjk6mAV9eKN
	mKHa30shyP963+Jq3jqNH3fPoFDR37RipZ1PLhkqqzo3mq57WDBEovHEvs1JXO0xWy4sQGdhbYU
	ZddgMNyoSs1e3fsOzzq51Fgeth0AAp97FKWaM2wpOuHMDt+mYsGGAH2gAftOFPWGIwMcAPvJB4C
	4dhdus9ZwmQlbhbC3vduEbZHrPSNSY8GTgw5UBJbBJPZmB7DoWnvo/V50QcBGzjz+L6YwEqofxa
	zn0D2mTcWgJ++iTBhLENaVWU7JualidOA5l3EfQVO4nmdvI5wB1soN/58gWYsREebEjz8xHWhin
	FcmwEhFLMFhYy6xQ4kUFJn+fYUko4Q7McesfHl8dVniMV7nZIm9rWboEEJWAgaK1balgeua4LHP
	dgiWlyihUS6aqg+Gd7T1grK6mDvgAdQOMhNI0s/1lsYq4dQbnCxQ54mdc0L1rTGRxX4QYK1rA5e
	B9aTCG5F8nO0e98NtduqR0pRR/XHFbThr0aqaU2dr3r9JSTqy9n0SHk/tm/5p/G4Bzbb/ippuLf
	HdKIrRcNqKuL0eznAAo0/twyxJE6xpERHYQDt9mYPWBA6d2fL/F3yoVq0fauhMDY3WOJ2Iy0eK8
	3YjJRjIQKLw==
X-Received: by 2002:a05:6512:3b86:b0:5c3:2695:e4be with SMTP id 2adb3069b0e04-5c385f34755mr198213e87.8.1796365014181;
        Thu, 03 Dec 2026 22:16:54 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a91aa8sm358569e87.61.2026.12.03.22.16.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:16:53 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] leds: lm3533: cleanups and support getting LED sources from DT
Date: Fri,  4 Dec 2026 08:16:40 +0200
Message-ID: <20261204061642.40608-1-clamor95@gmail.com>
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
---

Svyatoslav Ryhel (2):
  leds: lm3533: Clean up probe and use managed helpers
  leds: lm3533: Support getting LED sources from DT

 drivers/leds/leds-lm3533.c | 120 ++++++++++++++++++++++++++-----------
 1 file changed, 84 insertions(+), 36 deletions(-)

-- 
2.53.0

