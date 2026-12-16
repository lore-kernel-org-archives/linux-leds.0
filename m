Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409651;
	b=kOZGBBAabM6NTmh0z0XCvL5S9BTkBI5GHG8QKQY+4cW1W8yjJzzXL1T+ZS61+ieLtaCc
	 yREzi3R8pnoeE2CtREZG7iMKIfeqrlHsUkiC805QRxuKvNnajFS30XQyvt5WHH2LqqCck
	 uwV4QkbXExTbSNycUDzXf75tNPEC7EzTqst8PtDjeHWYbEYMjpjP4pGYxBSqlHkg6X0tT
	 0DUsjjMW3/PI7ZomWZ/hgul5oDMwWE+uDpBmYjIrxctfX9AfegMWNF/PnphwMVVuzCMiM
	 Xid+RyLnB6o+qsR5jA2CHVE9YUy9khX5GWf3TfwlurXfTC3348aPZ8eSKeFo2WxaH7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409651;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=g9JUT9DRzEjaOFrkCUm8znuWfAedWcj938t7xuREwJI=;
	b=e7FtRpIaFeTiqXJHTacSsshFXrQrzTnp1zyYbH/oplh15z5YCosAVxCZz3tybjq1yjc4
	 gxsIp+TPXt0tjgwMvnGWVIxIIa8WiqxyTRrU/9HKjzOvVkXQvFEen8rftUGHKnQpjmlju
	 dwSJIq8FaDk0seSD2iV37kWnZ0KLBqqpucWrCgOyjJ9MCFmi3J2CdzYcs0kPT+OflXbJX
	 UmqeZAr1HvW1kB9k9/kBik3rLPzvTRJxLsq8pGN4MBLwQADEbotrWnts8iIAVcauMOUKd
	 p72f2RlRofoYzV1tj49A2Pn3Ez133+5K7Elz2yQ24IXNeiM2drdMfp2PwMtqsZ6VXxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=PY7y4dS9;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 541E2606A32D
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 08:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 541E2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=PY7y4dS9
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 9BE4D3F15E
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 08:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797409648;
	bh=g9JUT9DRzEjaOFrkCUm8znuWfAedWcj938t7xuREwJI=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=PY7y4dS9FVYlU6QqlgU8s5yblSMlo/Ll/y8wNyhTIFFyaMAATFQXu286wtkw9kA70
	 ahdNxXfga+sot7LOmS4C0UTmoFK3MmykDtsiP8or0HUBGoMXe49hhkJhzoj9BAvPcF
	 1duk9PVMDBu4vRpc2pH+5CcyBhLJTAujpRL3CMl8rHtRuPk1MOj9ZLF5qVwvp6GCGP
	 e80B2PW+MAdaiHcxSYOwH9eQkjHh7aCsBytDqx7msPILJQztRqZFvzx4Rytb+ZLY5b
	 b/OAu+ERIYyJ3UfjXGYoKDqyHuDLF6Nq8wgpCnEfy/MOybbLqyx6DnCgoMqdhqvDF2
	 uVHauritFLhw90+Pq+VdMeKlRc+M4NkqMf3h2WOlchpxH+FJstnAh461mOQIRmr6tT
	 OY/iK/dIuhQplWFD9xsisiWw9crtBUIBeG/k094r1Y3yFcQk6if7lM3uprQqVhJEkP
	 9y8l2BuI12zDlZcIEa047aA89Wu6NykwD4tHm5h+ty010bBSP+QmUUyAVcZp3w+rlR
	 OFlsG8NkTwbDR5Lgkc8nMwaspmyGQir1KPN6+PigAhVWDURfJM6G4/X4jE+ywnfGvj
	 Q0oI2u2BXW1x6hMnNdcgdU6ta3K/PLZPTPmaLeKEAhKdwVT/BHTKQHvvhko0QrYWXz
	 yzLYKb8o+GfIQek7EYOxUfWE=
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f20fbb4420so20279475ad.1
        for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 00:27:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409647; x=1798014447;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g9JUT9DRzEjaOFrkCUm8znuWfAedWcj938t7xuREwJI=;
        b=zIF+4KsN03zgt9+JNAVQlWmFa1J72w2bIpOwn2X2wT6dvRNJq7F1gr5tR1G4b/RdYL
         jVG23Qy0tUW0Y5nKQNI86erOU6Ze+s6jlkaBgcA3hecrKYSWk0a68BXbuSKEhPZhnbeU
         j+amhPQIoN/hMnXD5s5mSjsnsz61jk/cNsKK3kuwmKkwBmZ2B5ojLNx79eY5uZ44xGVZ
         dciJY7cMNcBiA59v08mUL7jzSpntIpIXMdfhEDu0UYuejcAZKKgUJ0c8PFjzBJtKST43
         rcQXMT+l38uQCcyEpAg0oCS8Ah0+zgHspKZJVRojFkdswIyDfxhVGTfTUSwqeS+7rGPP
         FZxg==
X-Forwarded-Encrypted: i=1; AL+hErHVm/8w4X7CyiFx7NqjkUGA9lCB9BPnbhgO9WHF3qOALfpQ6QvUOch3Le5/mdCsFLVMzmiLefF2aTRU@vger.kernel.org
X-Gm-Message-State: AB4q+uHJE1+T2KfnKgOwEhkHyiZfY4MeutG9oXD7MDZ74nWD5xMNZuL2
	I3Qi/b5xQ+j45FfokuuIQ+SWkd/NVhETJkVUgsn3uki8R/xfkfkU6n2w9qqNqtTKRb+XKsyrHOU
	URixl7Qo4Uzy2BQwKYcZM6QaezjnbDrO4TeBOJYzVNlBocsZLGjn8nr6hl5f3hqcFdYSs2BGr8G
	o4ACif0GsQ63Xt4jHe
X-Gm-Gg: AZFdTZezjyYm6o86Ri7UrNZy57RC3K6aS9VuvGWk5G5FBrSAyrTkKxKgG2EAo/J4+sj
	MHYFK7p4r7gFE/Qw6VifT7lkNvHUTPjq/ujrXutIo78G8u6ydEjvGMa0Tp056gLg5mPiHXRmXyp
	0LInQfI6BYjAaJ4WoyZUFOKuVRl2bL4fc2PaS32dUBOEezOXIe9Te5nES2S/KvI4+hBSWZug/EM
	dLurVAsrIsiRtY5YA7cvTAbRYGeRax0xfwQuGkd1IwpfbnP6ifBCZ10Q9wc39rKPxedfveOk0sL
	x/ABbienjcaPU3i1C0XKYVTvHLkdNUVdkXmZW7986KnbDEbS6vj16S+/m+uX2q5fvYqM/ICL130
	NGiDWqpeXJmrVXhO38Lmgo3ji3XXlj0/nTLSa4yStnVOSd2aKlidP57F2L68gIt5elj9L1HBUgI
	TXZv0Yogtrop3wjF2Ymxz6c9iqLK1Rmbjjh3SuaPCrIaVU6PPQ1siAieuRZQXJyA==
X-Received: by 2002:a17:902:d2c7:b0:2e3:643:279b with SMTP id d9443c01a7336-2f5227c6507mr10507895ad.31.1797409647054;
        Wed, 16 Dec 2026 00:27:27 -0800 (PST)
X-Received: by 2002:a17:902:d2c7:b0:2e3:643:279b with SMTP id d9443c01a7336-2f5227c6507mr10507835ad.31.1797409646593;
        Wed, 16 Dec 2026 00:27:26 -0800 (PST)
Received: from localhost.. (118-163-61-247.hinet-ip.hinet.net. [118.163.61.247])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52a5508b5sm8755885ad.34.2026.12.16.00.27.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:27:26 -0800 (PST)
From: Chris Chiu <chris.chiu@canonical.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	Chris Chiu <chris.chiu@canonical.com>
Subject: [PATCH v5 0/3] register mute and mic mute LEDs
Date: Wed, 16 Dec 2026 16:27:17 +0800
Message-ID: <20261216082720.296843-1-chris.chiu@canonical.com>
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

The properties are realtek,speaker-mute-led-pin, realtek,mic-mute-led-pin
and the optional realtek,mute-led-active-low. They live on
mipi-sdca-function-expansion-subproperties. Pin values are the RT712
GPIO numbers 3 and 4, not the gpiochip offsets. The active-low flag
applies to both LEDs.

GPIO enable, direction and level are restored on every resume in that
order, after being left out of regcache_sync(), so an active-low load
is not flashed and non-LED GPIO users keep their state. System sleep
always reprograms registered LEDs from .complete, including when the
suspend callbacks were skipped.

Test plan:
- With both properties, the mute and mic-mute LEDs follow the
  audio-mute and audio-micmute triggers, including active-low wiring.
- No flash of an active-low LED on probe, runtime resume, system
  suspend/resume, or SoundWire unattach/reattach.
- A brightness change made while the codec is suspended is applied
  after resume, including system sleep where the sleep callbacks are
  skipped.
- A machine without the properties is unchanged.
- Both properties set to the same GPIO: the second LED is not
  registered, the failure is logged, and codec probe still succeeds.

Changes in v5:
 - Patch 2: get_direction() returns -ENODEV while the codec cannot be
   accessed, so gpiod_get_direction() keeps its cached direction.
   gpiochip_add() treats that non-zero return as an input, which is
   the reset state
 - Patch 2: mark the gpiochip can_sleep; dropping request() has no
   in-tree user and is safe to backport with the glitch fix
 - Patch 3: restore the LEDs from a .complete PM callback instead of
   the resume callback shared with runtime PM, so runtime resume does
   not queue the work and system sleep with direct_complete is covered.
   Always reprogram registered LEDs there: system sleep can drop the
   pins even if the last update succeeded
 - Patch 3: keep the GPIO enable, direction and level registers cached.
   Drop them around regcache_sync() and write them back level, enable,
   direction on every resume, including for other GPIO consumers. Do
   not mark them volatile
 - Patch 3: when the LED cannot be updated, including when the GPIO
   write itself fails, keep the brightness and reschedule the restore
   work, so an update racing with the codec initialization or a resume
   is no longer lost
 - Patch 3: block LED hardware access between system suspend and
   complete with a flag checked under led_lock
 - Patch 3: do not hold led_lock across rt712_sdca_io_init(), only
   around setting hw_init and applying the LEDs; this avoids stalling
   the shared LED workqueue and the guard()/goto mix
 - Patch 3: do not use cdev.dev in the error message of the restore
   work, it can already be freed on remove
 - Patch 3: use dev_err() instead of dev_err_probe() and avoid
   duplicate messages
 - Patch 3: remove the unused active_low member
 - Patch 3: select NEW_LEDS and LEDS_TRIGGERS as well as LEDS_CLASS,
   and document the expansion-node properties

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

-- 
2.43.0

