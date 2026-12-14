Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221031;
	b=Ho3caqcwgVfZtvxWEZ8bT/hgZ19XxzFQilZ3erNb2a9qC1qmWOmwDxYXVEh++G1cRyK3
	 Prhq7oXc8JzwCVbuylXY5RSLzjvOHYSnT8XWpACZo3v/9tOTjX8b+B1idYcT4sM8Xrg90
	 GHIDTO4BBcTebStotwRDfE0vd3ClrtzXI8eNLVEn1OrkseuQv9ZpZHX5sDmJSKAgvi8Mv
	 2cmIbatdh6hEv1iEttBxAnDJaTzzCdBjL73kMVJLCnGM7Oa3PjcPzvV112U9dz0zfXxRn
	 SGM6X7fJHPDlI2AQIo/fKPnIXDGoedj2PvuiEOaj49sO5KxqZDB+YbMPxbRoPqGz1Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221031;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bKkwlvPFQISXDZXfCPMwlu9FZDUFu6qsNXVW7YanNVg=;
	b=zQGBkoNnvOAr0DWXhk1DBc7qJ9pQrpQvmrmmn4iDOlJ+RLfrYuW5rgnnusf3Lh2X62Qf
	 UL10g/hdGpkziJQW1u1ATJxf0GcSWqlshQh0AuXccZigOc8kVz8vgBnK2c6vj4WBRe3Cr
	 +lKh3eNDU87iyMvKGg4XYDmmwYPCfwEeE7UZ/R3bEln4JHDPbKZCHDApfU9PNrOhh9Gvh
	 GuFPRyWtigccU/Not5KGJBPTgWJ7TBcEYmV9x6cfB4NYcYHClmHdCwxMtsoBiGpJtqaj4
	 FSuRy4QG7mwz8cd/uAjTWLd7GLK2KsoiNvz/2cteD9HWLA6+ohRbLrOR2nUR5TxjkKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=HA44Opgw;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D80606A31D
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 04:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D80606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=HA44Opgw
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id E52243F12E
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 04:03:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797221028;
	bh=bKkwlvPFQISXDZXfCPMwlu9FZDUFu6qsNXVW7YanNVg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=HA44OpgwREk1gWoD/d14Y7HnwhLudjNotHgMHrA8b3lqL+U+r5ZuzM7Xo2Cewbs+S
	 +j4lKxT7gi9mCX5Cubjzl5PX2Gzi8SgVKO/Py9md0pDDOnaFHaaONF1E50xJDCoKzT
	 bvts2+7BI5AutvqiFmx1W/F2qSIcmrT3PGHu4Rb3/5A4BCTF+R6jgNEqyi3g0YWZEE
	 HjsYLRHw15VxxFNB5E+t5e90fieJDaBaHhHbtc8V+iCQMKEL2zoZUdIcdgz8deshah
	 PCZs3QdjXP5oPZPykOJvRXNaPhvichwr5VS/lHw9jt0bWAIWlrpqvBwUg3mfMrX21t
	 bk+3On0smjZmkpB+IIov0k9SuPUAENJ7GWpw1m+hgbUbL+0FjZ/r2mdPsz6F/VbnBf
	 nrWUPa8AZ3KUwazQ86HpgmfAF0379r+QHLfnQf5V591QxosBgKKTzJOriy6FoCctFp
	 gkXUHuArGHMWflJnC0zPRy28WYwmVpPXAF2zzxZKsww3ZouDZeRu4NYC9vqIdlm8k2
	 iE04AsV4RqovfIDTU1YkBc8Y5jbqUsqrYrgVLqtGi+nEpcE1fUe4PFGJ7jnQbrmAZB
	 pNJREC28s/ZbqiBupoowGRgyQNrs5BE7uU40u+pwAo9coxNNYytPYAp+8T/+tkCsZB
	 5/2GPTlQD6OeJ41MCT/qBBeE=
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e009724a28so3088910b3a.0
        for <linux-leds@vger.kernel.org>; Sun, 13 Dec 2026 20:03:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221027; x=1797825827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bKkwlvPFQISXDZXfCPMwlu9FZDUFu6qsNXVW7YanNVg=;
        b=SnkAGpwQb+C20AB5FVo/ShS346F8eeE/230axrusy+RnSKvuCVp8CQq5/gAmoVm2sP
         xzrv8jIbGUglTAwwlKozhvvTytDQnJz1cCH7/avP9tNbuFlu6rJdu1CXFYnVyfqw/MOU
         6vS1nmuv8mgOWFltOq72DafjeD6KVc48w4oYI6VWvWJrTPA0WFkKeXfhdJr8sd+3YL7Y
         X2oekU4W/CwzGDww1jeKAyLhmRbzGjZZbfFT9EOifQSSZfDeweLySUrF6QTNCh+lADqK
         trH2PxYDphwluZfulqsghKnrPO8sKeIcAYFIkIhVJEma19xObSLOp9nXzj19kfIeMSHE
         ZbmA==
X-Forwarded-Encrypted: i=1; AL+hErE1DFuqHr+dC0YWWtDBuYvzssVNT4gqi1DuGzFJWdure0kzuRq0jrG0Kckc7SGEewg18sMs9F2MdD7S@vger.kernel.org
X-Gm-Message-State: AB4q+uHlDLgcJlnOeTC2ijMZNUsyfNAzobDzi3KccsnUl5ixnXi8q18G
	Jn8cWuFLrYJJS8wQ3/GxWWdtmuKrh6PAO26JauBqKw3VPZUzsKU3Md2/9GglqN86lR07ZqydRp6
	Iybs4JUa3Nb6L4dcsjnqMQ+UZm9N87qnwhSIWqQnAygDGzma25bnBX9Lb1Urdpuu2rb/OCv9Jkn
	dMr5uWHgiBtMta3Q==
X-Gm-Gg: AZFdTZc9K3y2/Y+QMs9EsDD1C9zOZtFuMVnQL3p1rVrUfub5rhhCqG9qMlbACtOy6sB
	1W2tgZGHQO9/w3SFAyE+YjB1Jn6gG+K5+NCHGwhaB2xYci9kjMkdEidkHaKFLHlsRtC2SVV9FUk
	9NcVU3MNb5YMiyG0SjKXHEH2r0ILuKNchp2j9IHMIlpP9V1GFFCUhErO3wJwctN/yT7tKREcwmE
	CdE5abU5bfF+JFI0oIXuSKKwE53P8hqdgFceh+QZx49x3UttYOa557T6pUZNs6W3ONuyfp24p62
	u5E0IAzxI/WiTiVQptS0YYlMjXuCosHnvH17yht1DXQ1VYXZzWXCBeVX8xONLh1hXB7bcm2Fig9
	W7lscCMMEzxPf0cwoV8onw5e/e6IfXA82yaOF7MqwNcEeXfTvOaudyNrc+p9hgzEm7jLyJ2Yv6P
	xptPQ2SVulP84uWg5kN2vwQpmtropbd9W+krp41UOvUphNcQrUaUw=
X-Received: by 2002:a05:6a00:4b0a:b0:8e3:9554:7012 with SMTP id d2e1a72fcca58-8e9e9dec92cmr3770564b3a.39.1797221027291;
        Sun, 13 Dec 2026 20:03:47 -0800 (PST)
X-Received: by 2002:a05:6a00:4b0a:b0:8e3:9554:7012 with SMTP id d2e1a72fcca58-8e9e9dec92cmr3770554b3a.39.1797221026883;
        Sun, 13 Dec 2026 20:03:46 -0800 (PST)
Received: from localhost.. (118-163-61-247.hinet-ip.hinet.net. [118.163.61.247])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea451741d2sm2228840b3a.34.2026.12.13.20.03.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:03:46 -0800 (PST)
From: Chris Chiu <chris.chiu@canonical.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	Chris Chiu <chris.chiu@canonical.com>
Subject: [PATCH v2 0/2] ASoC: rt712-sdca: register mute and mic mute LEDs
Date: Mon, 14 Dec 2026 12:03:38 +0800
Message-ID: <20261214040340.3048851-1-chris.chiu@canonical.com>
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
node. Patch 1 fixes runtime PM and locking problems in the existing
GPIO callbacks that the LED code would otherwise trigger.

Changes in v2:
 - Check the LED properties with fwnode_property_present() so a
   missing property is reported as -ENOENT, as the property read
   returns -EINVAL for absent and invalid values alike
 - select LEDS_CLASS instead of implying it, fixing the unmet
   LEDS_TRIGGERS dependency warning when SND_CTL_LED is selected
 - Resume runtime PM outside gc_lock in the gpiochip callbacks
   and only put the runtime PM reference when the get succeeded,
   avoiding a deadlock with codec initialization and a runtime
   PM usage count underflow
 - Clear hw_init before disabling runtime PM and stop destroying
   gc_lock in the SoundWire remove callback: the devm LED class
   devices are unregistered after remove() has run
 - Re-apply the remembered brightness with led_set_brightness()
   so the LED core serializes it with concurrent brightness
   updates; the driver side brightness field is gone
 - Program the GPIO output level before enabling the pin as an
   output, so active-low LEDs do not light up while the pin is
   being configured
 - Reject both LEDs being assigned to the same GPIO

Chris Chiu (2):
  ASoC: rt712-sdca: fix runtime PM and locking in the GPIO callbacks
  ASoC: rt712-sdca: register mute and mic mute LEDs

 sound/soc/codecs/Kconfig          |   2 +
 sound/soc/codecs/rt712-sdca-sdw.c |   8 +-
 sound/soc/codecs/rt712-sdca.c     | 245 ++++++++++++++++++++++++++----
 sound/soc/codecs/rt712-sdca.h     |  13 ++
 4 files changed, 236 insertions(+), 32 deletions(-)

-- 
2.43.0

