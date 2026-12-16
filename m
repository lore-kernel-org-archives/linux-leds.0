Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400128;
	b=o8jkqOIpIAMebm4XnNpEFVtwpMSzIIG6RRmJWacG4tjyXbGOrIqiFNF0NccABZKxoUS0
	 TAESK2LpTpud/Cy0277in1dMglgaBpRQxBQCfI9nsZTwWHKaJRCfJGtREcRUS7EMuMSKA
	 sD+ybkTkCHHroLrnuSR5YLdqJd2FwarN9+DzyXcnZ1uKwXB/j8pjmfdMwaqrOUNQN6S91
	 suZ4zrs9QboUQTng98XoXt5PiO5Fp7P9lijRsltO+SmLfxJI3gG7pHHQveZHS/jaK/IFa
	 jxCndgXnfWn2P5PEEJ2Ga3sLdPct1c555FraxJhjrGnz4nZ1XPwRABo1kfKKxguNVmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400128;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XRP0tXUsLieepAy/p0LD1b2jN6fL8b3BH8nzQz5c+Co=;
	b=EgVgcc1ulWdFaAnrsg1hhZbKIDUf0JaivxhEcdtdpcuxFDPZZthIqOrtYOAbaMi5kpY+
	 I+g1dfI+SoD9zcPZsOk47jvTX/uP/Pc39aDzWs+gMd/LRIi+W1K7dCV3l51daRPhE32aw
	 bUmUc5d6bWgkEPCeQN5dsXqMJZOzUAr5rakM8Qo4Lxwdr3+XnMLxaWGo/2ryQYXYMSn2B
	 DpPAmW0ZfE966Owi89YhpFMhGL90D1/8RVjtMf8zIsRL+GAj/KqvTuPmeMSyJ6OeB86bU
	 SxwQ/OyDqRJg3KdqdjERJKpYhTe2QQeZk1i6YRzPX92ASjkadxyNNbIJ68CR+CS3mSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=D96fM4d8;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 683CB606A31D
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 05:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 683CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=D96fM4d8
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id A1EEC3FC9F
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 05:48:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797400124;
	bh=XRP0tXUsLieepAy/p0LD1b2jN6fL8b3BH8nzQz5c+Co=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=D96fM4d8uqE1iSHv+8txQm26JiXKDrKxOype0Nz4yuwTpvMKGbEuBi5pu+20w7pCK
	 wuDGOlV65tHRFgSB+4IlCuekj9rjCAr0+A/InCHhAHSg6+FvcjEhf+BGcvY4+84ZlZ
	 NIp2HHAkinkdQCngpIqp3nhiR7mkpPGcLWJpkvC1PDJ/jPKs8lcAwKBSnk3Sh6hFDb
	 Vb3cJKnQAVZPlo0sqf2aJFeaVjjNCuPBihI39aGQouZFdxsueQXC/dUVojlnp7Di+l
	 MtqbIjBXOZJtPRJ/o2K7wBz5ftl08FbituqGI3hgumIz7D9mBsh5WxMiosXyfLQBNO
	 q2cgzxUBWQ7h3gYZgIzYJI7y3gCgdaG81npuzwV6qiaK7c0cwpjgMH9vKwngZ5hmk/
	 xlAogl9VdqSxCPanYsx6XtBSZosJLrfrlE4rXbcAKbmHsMibj6nT1oJOH8FYeXCrGv
	 o/osZ4v+LObHMKJ0thBnNlMrRvTPsNDlBPRqTaY1NMxfqSikszKGVrN9i6C2gnOf16
	 AznbejdU36hg/AOAkHHlqk+RA4BHKqFP+ZUeA+Cfz8RpHuqC/2IcPg3cZfgNWIsm2c
	 +RBnkV0qIWRCSFZCul+SLBgGrC+Y8OwES1tRiNNpBTtRGQq+9RNCDLCn+Kdtm/yczc
	 sX6tlnui1rrlpzmEyu/w5q0U=
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9136bc02fso1605290a91.1
        for <linux-leds@vger.kernel.org>; Tue, 15 Dec 2026 21:48:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400123; x=1798004923;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XRP0tXUsLieepAy/p0LD1b2jN6fL8b3BH8nzQz5c+Co=;
        b=hXo41U5hkFfiwIzmqito2xwpoQ9QRS4fRelmmFBwxPaaCmNuXRHxsi1aWfh9ws3sDP
         ZFe4lmE4W08hS15resaCjZJMn9qLUoVnPRLs9qh1b2lUnjI6uafJ3JUV5/AMNj5K5ToD
         oBwgRB4OzyQM+xUWWszbNZ4jMC/qXNZwfd73xQPaeBM5AAUY+xTfeU0VBLjMnl+KfJFx
         x+tqkK35a8ZrGyFd4bSnoopsThw+vExotQe4dgR5CchpuTVhYo69Dk7bs/y/bcfni2ya
         EGeNjSAP2i2H27gdO9keUXnYj1h1aOY0s39PFvectualDLwLGQQVIn9NaEtEN3lutgTE
         jAdg==
X-Forwarded-Encrypted: i=1; AL+hErEbvUc5LN8BzqVw/bVpVNPXMf9LuLxwwxKACT9sb6TYr15Sc3tL2qWK6/pQLpuC+f7262wChNuCpOeS@vger.kernel.org
X-Gm-Message-State: AB4q+uFOb8We6j8hsRj0Kl/X2ysk3MIB1k3Im5SHPYFQWPO5jJLCkfB8
	167TnLQrFZdTBwSYnZZg5xG3vO/8u2xe9v3ygGOo+bIlsyotPpchI/FY4bWCmUCMQVOKJ1Gwq+y
	I3sChquskgQ9C5DPZ9KEWkyLt8DLEXd83WYo1U1H62ZI81DmbAMGYBw3UFGkNTNTiPRC2eWBS6A
	VTvmE=
X-Gm-Gg: AZFdTZe5bj+i2PMuVk2AZ1Cq57a3jIMv/5JPowGeRYyX7G33N46ySF9W4kN5m3VOFDv
	9TP7qkrWvSGbzB1H95EytUyck2R1J3lqVLcGMf4X9Ba9wktmKfpX5h0w21lEEbFzPypH3r3LDq8
	AF2EMKzmZxrdLlXeiUcevu+6kCW38YSMy0UhdXL7INp32ErBg155z3Y+/Pz0FiPGNov5PPgs1e/
	SXQW4RX2M0ninGDYq1+KcIsNzjGzckBhVq0MYWJr4hJ0F5tCh+ww1Ix3VQkYEngnAc+qHqiU6gg
	JVfgTuhohj8CMYud+LxDJ7DjXOcXtaYOELjmFUli4U00LOc9CUHYIlfMmkBJi3JZHcJBoaRnGbi
	RZsCXJ8SwHUs/P/nAeXeu4GmH8yNRlqmSrJMltXskdRJQJDV+sWb/ii70vYsV+CSXZNtNe1/y8K
	t8VxgJcSgzGlD5VaXC3Y4YQG0Q/ZQf
X-Received: by 2002:a17:90a:e70b:b0:3ac:9ad9:6afe with SMTP id 98e67ed59e1d1-3b94d20408fmr575933a91.39.1797400122705;
        Tue, 15 Dec 2026 21:48:42 -0800 (PST)
X-Received: by 2002:a17:90a:e70b:b0:3ac:9ad9:6afe with SMTP id 98e67ed59e1d1-3b94d20408fmr575927a91.39.1797400122313;
        Tue, 15 Dec 2026 21:48:42 -0800 (PST)
Received: from localhost.localdomain ([2001:67c:1560:8007::aac:c1a2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f51ba87aa0sm13409145ad.76.2026.12.15.21.48.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:48:41 -0800 (PST)
From: Chris Chiu <chris.chiu@canonical.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	Chris Chiu <chris.chiu@canonical.com>
Subject: [PATCH v4 0/3] ASoC: rt712-sdca: register mute and mic mute LEDs
Date: Wed, 16 Dec 2026 13:47:09 +0800
Message-ID: <20261216054712.178992-1-chris.chiu@canonical.com>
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

Changes in v4:
 - Patch 1: reword the comment and commit message, gc_lock must not be
   held across a runtime PM transition; there is no deadlock today
 - Patch 2: add the Fixes tag; drop request() and enable the pin in
   direction_output() instead; add get_direction() so gpiolib knows
   that the pins are inputs after a reset
 - Patch 3: claim the LED GPIOs when the LEDs are registered instead of
   when they are first used
 - Patch 3: resume the codec before taking led_lock, and take led_lock
   in rt712_sdca_io_init() and when hw_init is cleared on unattach, so
   the LED callbacks cannot race with the codec (re-)initialization or
   access an unattached slave
 - Patch 3: drop LED_CORE_SUSPENDRESUME, which woke a runtime suspended
   codec on system suspend; cancel the restore work on system suspend and
   restore LEDs that could not be updated during the sleep on resume
 - Patch 3: only restore the LEDs that need it, and only schedule the
   work when LEDs are registered
 - Patch 3: use dev_name() of the LED instead of the unset cdev.name
 - Patch 3: make the file-local LED helpers static and keep only the
   functions used by rt712-sdca-sdw.c in the header
 - Not changed: regcache_sync() on resume still writes the GPIO
   registers in address order, so an active-low LED may flash until the
   restore work runs; the existing regmap cache cannot order the writes
   and the platform this is for (Y90) uses active-high LEDs

Changes in v3:
 - Split the output level/direction ordering out of the LED patch
   (new patch 2)
 - Claim the LED GPIO lines through gpiolib with
   gpiochip_request_own_desc() and drive them with gpiod_*()
 - Register the LED class devices without devm at the end of init and
   unregister them from the SoundWire remove callback before runtime PM
   is disabled
 - Keep the requested brightness in the driver under a mutex and
   restore it from a work item after (re-)initialization
 - Read realtek,mute-led-active-low as an integer when it has a value
 - Use READ_ONCE()/WRITE_ONCE() for hw_init
 - Select LEDS_CLASS and SND_CTL_LED only if GPIOLIB is enabled

Changes in v2:
 - Check the LED properties with fwnode_property_present()
 - select LEDS_CLASS instead of implying it
 - Resume runtime PM outside gc_lock in the gpiochip callbacks and
   only put the runtime PM reference when the get succeeded
 - Program the GPIO output level before enabling the pin as an output
 - Reject both LEDs being assigned to the same GPIO
 - Split the gpiochip fixes into their own patch

v1 was a separate leds-rt712 driver:
https://lore.kernel.org/linux-leds/20261119055755.1714527-1-chris.chiu@canonical.com/

Chris Chiu (3):
  ASoC: rt712-sdca: fix runtime PM and locking in the GPIO callbacks
  ASoC: rt712-sdca: set the GPIO output level before the direction
  ASoC: rt712-sdca: register mute and mic mute LEDs

 sound/soc/codecs/Kconfig          |   2 +
 sound/soc/codecs/rt712-sdca-sdw.c |  15 +-
 sound/soc/codecs/rt712-sdca.c     | 453 +++++++++++++++++++++++++-----
 sound/soc/codecs/rt712-sdca.h     |  21 ++
 4 files changed, 424 insertions(+), 67 deletions(-)

-- 
2.43.0

