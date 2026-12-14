Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230913;
	b=DJVSl+luIxETiIF1Yuh7+rQ1XgAo+hDObcD1tf0/qSDVbEIncDe1gWny7usVZm+kwehU
	 ugx5DY3CNXjek4E+8Z0m+VH5jtUeiOt5WwBWaHf0zICaW9fdWqkP+D67M/dGJ/ZO8G90X
	 3cpPdZvImfaRkclOzvVBbQuOHTr5ElCHG3xi9HrVDuP5NcMKUbjdjwvoZgzp3oxhhIuHK
	 Dq+KF7/+hDlZJ3KCJSIMVfuKt6S3iQh6MCrs/uYqkQFd73WCASLbWsUpalr0UehXXvyg3
	 bpvnalk8zfx6mrY9WzXwaB9tdSN68nNVr1G+s+8UFIq5evHVgUj8uOgdEErR0dDYDUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230913;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fZhi9GnhOrv0Nx2QRgn+PxFU5Gy/Sz/ySOJsM4gLE/Y=;
	b=buM/LucoNtTP5fyNiREu3Ycf1B8t0kSl2ysieUOURqgMZCgGlWp0iAVs/sYAZn102XcG
	 fzkB72SD8LV5MxZfIP/efbyS9DFb/GP9FNPTL2f0pVRdWvrZaEqNG1i+jUBIQ6wOi/dRN
	 tNoaNSB0NUlO3cPL9NmkgZGC1Siap1MN/ooVOO3/3gOIPvr6/6L8RQ2SdIPHnZkQ4YAiZ
	 IIhMes2D6QCHANPsv7b7n7QztsapMFOjG3vabe6hQL/tL7NuMXl0vpPtUc8xsU3lxhIKz
	 TzoKndU0fNYtHSzwJ2Pte4JfrsretZOoncmNK4DdrM+zi4YqdP1VB8er50ceR4OFplA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=sL3eutxz;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2518D606A32F
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 06:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2518D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=sL3eutxz
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 69A763F2D2
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 06:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797230910;
	bh=fZhi9GnhOrv0Nx2QRgn+PxFU5Gy/Sz/ySOJsM4gLE/Y=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=sL3eutxz3vW69nhn7ppE4NnRBSq4m62UsNPdZ/icIuGP7rYyYjkcV8oprEJDhqufR
	 Xshrvgg+ncLF++fwA1HiHFtX+KbKXBoEEyldbzyoV2k5n44p5hDTc6dL2EVMcF21MT
	 pRDJZibU6HonSWEwCRFeEXqMLU1a1uwYvn9oimSb/AG92B/32dQj6qlELNSiNaDcyy
	 FZzEKeWUVXRS3MWHdgHIOahmWvO0qDhHAj+d21J86HfXVZTY5yqBqDrGU0uKP8GtRK
	 /Xtn9TgHuRgXMRqMwIDOeWgnn9sZfX5JqXOpPAFW90ZlfDEOg1vQB+JcfBwJq/qsN3
	 kaGGhjGjZDL7re87/PbpL1pfT6lWTFeRB0PLspyJbhyB58DcUsZp6BRuT4cNJSaSif
	 P1GO9u3Uyl1KitWKTC7QLMkvz/ipDvcISSd2JELNbyG/WB6dXwZefo577irmV2OvBR
	 amLP1wXoZz6OdOnyg2FjosToI12BA6vVevxLVo6r/0nznfMZ3CnQ/rX2/CEA82l1fe
	 6anUYDA9qgQYtxS/JZZp1nfENJHIYiFiMrdYs1BhDqsc/LPBCYhQEJdNVYSd/cmR0g
	 nbwoqyf/2Gp2MccOmhrO6WJ0M+lIhbA+4tYEQttuCrr5njXoTOvS1LnOQuvp86t0bJ
	 9KEIRm8VoCLhmtdTmZ4MKW1A=
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0e9e61bc9so1962134b3a.1
        for <linux-leds@vger.kernel.org>; Sun, 13 Dec 2026 22:48:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797230909; x=1797835709;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fZhi9GnhOrv0Nx2QRgn+PxFU5Gy/Sz/ySOJsM4gLE/Y=;
        b=HxAN0ST6lcjjMKuHb02wVKjQftaiK8uzLAjlC4V1Y4txHQr39NADNHKywZ6ogpVQPk
         IdimaYfpT/2eBQyuD5WOfEJLK9xfXEnLit0G9yWTqlDYfys1OrYvytmwHMW/a1rqJGT8
         gwKT0Pm/S+1Cl1YVja8O4r6WpR4dg2OYkpdQay1bg8/OjsLSTXPZuAPZAd2JTW6FnwGE
         v8486SB+sofEkAVoMdfbjcS8/BWcZKIqWVC+kKd5vIGW1xDpxy7qUdBL6fWn4krl34nC
         Ocq9FlBsfAp3K0GKPxn72FuLAGnYovKNh210P/H9QKVC1JKT0fr36d71xXSvKBXFhNKs
         m22A==
X-Forwarded-Encrypted: i=1; AL+hErEePty//bTqt+bMWpp87nXbOylPnIzRlxO2fbJ3j1nDkbbN1FZGr8J+HVh9nMK+kTeb2ChzeR6y7BVS@vger.kernel.org
X-Gm-Message-State: AB4q+uHwS1soib5mKkrw/eysWn5gx3wrWFFmHGPEUj4aMuB2Fz5gDTya
	OfLWzJ2yg6KU2HPpWscKcfYDAqyjbnzSw/2YjrIjcXfOJYWbgdVheuh4Axby5BPI5nSz9l6w1hT
	NRr5Zq5gZPiO0ReHqeFj84wXQbz8UB3GjUg0ifzfuuWSDNyVvkachpiu2sLoKkwfkB4fKnsIVa9
	o6DwQ=
X-Gm-Gg: AZFdTZcHYs7dXJVEg36/+5u+EQWN9vC0ZZdPwkeIyZ3nJGIiBBL6KfUzZGnWYRwUWll
	XtrOYXyVCmAtEYBKChkGh7JRDD7/sAihx7xKGtAS1AExG9piNhj9/H5SpCoR8sRI8xEl6eL1WzU
	5vlDcBoyFeaOBKZjEuI9OLYkSg5Ty1zgBseNGUQ/w+PWqIcMG8wF9TISGiiUYldKVZyJnjJxPGS
	yqYqTbjduLn11kAc4rOiGHhW6aTZ+m9rbCs8IlE25zbMuq551FiKud/Tt3T1Luugu7sCCMEV0pm
	3O/D1MuaDp2mS4hv5Y9YTreixNAyO4WgaV3WWHHhR2KluEgXM++zmFLp+cPQSducpRJ2CZ+oMb3
	4pwB8xa9YSHUZk5YeUrW/JGrAtdCBo85jJfU+qgbG+DUKhhxBaIhmwTfYLvtUKoq8ah07rU28nv
	Z/YpeOvUJGG1JWtYqbdZaDVD1LOAA1OIqjl0yzFcruDJDZ93VFGbU=
X-Received: by 2002:a17:90b:1807:b0:3b0:ce1c:e74f with SMTP id 98e67ed59e1d1-3b8e9fd33ddmr4013386a91.27.1797230908848;
        Sun, 13 Dec 2026 22:48:28 -0800 (PST)
X-Received: by 2002:a17:90b:1807:b0:3b0:ce1c:e74f with SMTP id 98e67ed59e1d1-3b8e9fd33ddmr4013374a91.27.1797230908446;
        Sun, 13 Dec 2026 22:48:28 -0800 (PST)
Received: from localhost.. (118-163-61-247.hinet-ip.hinet.net. [118.163.61.247])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm16002936a91.9.2026.12.13.22.48.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:48:28 -0800 (PST)
From: Chris Chiu <chris.chiu@canonical.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	Chris Chiu <chris.chiu@canonical.com>
Subject: [PATCH v3 0/3] ASoC: rt712-sdca: register mute and mic mute LEDs
Date: Mon, 14 Dec 2026 14:46:46 +0800
Message-ID: <20261214064649.3158533-1-chris.chiu@canonical.com>
X-Mailer: git-send-email 2.43.0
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

Some laptops wire the mute and mic mute LEDs to GPIO3 and GPIO4 of the
RT712. This series registers LED class devices for them in the codec
driver, using board specific properties in the SDCA function expansion
node. Patches 1 and 2 fix problems in the existing GPIO callbacks that
the LED code would otherwise trigger.

Changes in v3:
 - Split the output level/direction ordering out of the LED patch
   (new patch 2)
 - Claim the LED GPIO lines through gpiolib with
   gpiochip_request_own_desc() and drive them with gpiod_*(), so other
   consumers get -EBUSY and the polarity is handled by gpiolib; this
   also removes the redundant direction_out call per update
 - Register the LED class devices without devm at the end of init and
   unregister them from the SoundWire remove callback before runtime PM
   is disabled, so LED_OFF reaches the hardware; drop the hw_init
   clearing from remove()
 - Keep the requested brightness in the driver under a mutex and
   restore it from a work item after (re-)initialization instead of
   calling led_set_brightness(), which avoids clobbering concurrent
   updates and stopping software blinking, and does not run runtime PM
   from rt712_sdca_io_init()
 - Set LED_CORE_SUSPENDRESUME so the LEDs are not touched while the
   codec is suspended
 - Read realtek,mute-led-active-low as an integer when it has a value,
   so an ACPI _DSD value of 0 means false
 - Use READ_ONCE()/WRITE_ONCE() for hw_init and run the LED setup
   before hw_init is initialized
 - Select LEDS_CLASS and SND_CTL_LED only if GPIOLIB is enabled, and
   guard the LED code the same way
 - Known limitation: regcache_sync() on resume still writes the GPIO
   registers in address order, so an active-low LED may flash briefly;
   it is corrected by the restore work

Changes in v2:
 - Check the LED properties with fwnode_property_present() so a
   missing property is reported as -ENOENT
 - select LEDS_CLASS instead of implying it
 - Resume runtime PM outside gc_lock in the gpiochip callbacks and
   only put the runtime PM reference when the get succeeded
 - Program the GPIO output level before enabling the pin as an output
 - Reject both LEDs being assigned to the same GPIO
 - Split the gpiochip fixes into their own patch (new patch 1)

v1 was a separate leds-rt712 driver:
https://lore.kernel.org/linux-leds/20261119055755.1714527-1-chris.chiu@canonical.com/

Chris Chiu (3):
  ASoC: rt712-sdca: fix runtime PM and locking in the GPIO callbacks
  ASoC: rt712-sdca: set the GPIO output level before the direction
  ASoC: rt712-sdca: register mute and mic mute LEDs

 sound/soc/codecs/Kconfig          |   2 +
 sound/soc/codecs/rt712-sdca-sdw.c |   6 +-
 sound/soc/codecs/rt712-sdca.c     | 331 ++++++++++++++++++++++++++----
 sound/soc/codecs/rt712-sdca.h     |  21 ++
 4 files changed, 321 insertions(+), 39 deletions(-)

-- 
2.43.0

