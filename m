Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431889;
	b=oYDsvNIHcoXR9tgvO8f6If5N3ZRHlK/TM8DaokG8B3UJE6siq/tu7mzycaegTbeDOhco
	 aDTzAO+k0F0675osUX77QY2oaKDS8hwBEXly//9Yiep9aEa5O1alZxMtvzJQknKqaDWDt
	 7VltNaAM2kVNOYIeghF3edgtU87wiooIDbyRnm3+lu0eRrrcWFX64ECFf3HVcrCXzO/wm
	 4aY16Im1v7mV6nsipc3UbyZh05RNNBSwScjlT0kieOhqGQDlikVrH8/fiyc2Gfesf8Cyh
	 d7FOa+ftuWsmL20lpQft2d2emWCNtcnE4gMbB8/ONKHCTetBmG+NFQSOC9T34kP7wkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rZVBUu02xCI2A5MRbkDCsA9sdab8qJGqW34+A5YOA7o=;
	b=SU7XIqV07a5/tprvZKRMy6oyYJD2UNheWbHHETmVzRq5pIAEGOhL2y+avzaPsy1UR8Sm
	 wEVPzTAhWzx2j1YLrp8cuJ92jS0V5kj6FTw/S+Ht9CL6H/L10hXXRwnQ8Lqk6jkchI0kQ
	 v+191si3MlSO1314PKGpmtBT/mEdflcNA5z/4btlqV8NXY6WePMDuw06fesIc6D75ymgg
	 l5qn0MpIAHNNUiLree7bqEFr72kOv/Y3rAk2ml6KFGpNKSCxd9fYkAG74VrtiG0T5/MBI
	 H4KZPhoX9qvxwccSfvWOMdkAOPlzSPkzVUEi0vkYFduVnFVHTmSKOfmhit/VTO5ysxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7XqH0iv;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11ACE606A32D
	for <linux-leds@vger.kernel.org>; Sat,  5 Dec 2026 00:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11ACE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7XqH0iv
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo1040836f8f.0
        for <linux-leds@vger.kernel.org>; Fri, 04 Dec 2026 16:51:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796431886; x=1797036686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rZVBUu02xCI2A5MRbkDCsA9sdab8qJGqW34+A5YOA7o=;
        b=W7XqH0ivE0BWFJ8cFBcEFD9ttJVyY6eI/Vq7nLOXCtVqr8i15OM3ojrWxzidD99AXG
         QeZl4nbQAhx8auIspangzPhvfMwaQd4auTD9yqseVU9lzIko5jqU+TUtxPUI61kabaIi
         22Qor1ZxMoxhoFgz+CL0Lb+cRcJT5hlUo6e+ghpql7bWVs77QdyP+HcCu0K+4a3naHka
         T47iPNMdWqWit4fUAZTv/qMwhOqmqwoqL9ckuSD8Y5sTd/ACRD+O2fwJQQkiZ9tCFETE
         fOxG2WHaKZd95hy9NoWxAJlVJ6UXS1DfMaVXHi2hA6HlnoeAZ8QMyNjroZrIgc8W7zaL
         w2FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431886; x=1797036686;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rZVBUu02xCI2A5MRbkDCsA9sdab8qJGqW34+A5YOA7o=;
        b=gQzfADoW2GUv0u38FH/JzMMwClCSa4V/Hf0JIByb3FOOZXXnhOLQy64TWwmV9msMgF
         h1r3F86HZNfDAmbgO3Z0YFd91Z1M9Pc5V1LwPgwe8NDz3HFXCH/GKueMDlwyIq6jp29P
         fD0Ue3GhPQKGQHpgyCXICN/JDhqEZaArOxsdHWclRBJkVT8+Q5XFHGbc2jjiJwuUsOPM
         cyWJMUbysfa0wGYxHY3EHv06+OGwkALsyG/eTJNwLxFkat0et4p98urfzKZsnIHcXhl5
         s0NjwxWsi3bOzzIe6afIIETASAyCKN/iVn8HzMk7bAkdEoad3gT8UG7j7IeQixYMcLA5
         I6vQ==
X-Forwarded-Encrypted: i=1; AL+hErEpP22HY8SyyXu8eaLvE3N8ydZQXuH7duTo0Gs9VwWxZb9Q3aOPGXsMDF0epaXMPQpkYHdqgz4tcIpT@vger.kernel.org
X-Gm-Message-State: AB4q+uEMApMCGc3wI5uimguYTFh+QAs5qoaQERe/oD3+NYMVBDxekIXg
	kGDmkcstQdefA3+GHmocynlFxyi2sbXn8FepsMR724kXoeO4/d+TASTi
X-Gm-Gg: AZFdTZds0X3+g29wod1rFaysCn5jul+HW6sexI5TtrmaO0acJyu18aapPdqsx+kh8Uf
	WEVBWDVSHpk5erSgKrzw9X4uK44li8eyKHbb61aHo5j+tjKy9usTBOR97J3MeN0b3iuCkf40zVz
	1BFPLNeZa38POi4QRyKasED3dxTvYWexaGF2VLwCY8q09zkUpNvHtySZRujSDJA6bp4cc/4442a
	g6MKXbDGDthkpOdIO/bfMHKFKI1BAYFW0N4u/x2oFqFSkpZ257y8jP3880wNBa+gcwT9JVSUKx8
	Jyzn3mzXCAWiZ6Egsn3IPCMr962b2qf/y09MCGFCDH+QZSgPsBqxYjRuQC8KVJtzvmQIlzJorH/
	0rnWBhHaZ49jl00Sukg3VQ/4ttwPk8A50oOy8P6nprhNg8OoCzsaAcDgmDvYa/1FaUyxf8bqQ2w
	A0iV6ywMESCkCoQB0lpPZnpX28sLzPb2xK6feIJTokTHZ5sRQyJ3a7K2gtaEyJqc0kuLhxdZH2+
	0uDOOzd2jXhn/K4mXmqAcT+htRgcSNdb4HginX/LG2G6HsDdsgH7mYpX/mI8AO2YXwkSMbPk9tA
	vrA5GT02LQwUDLelPoFKf1As+I0c3WJ1Ou8a0UHAHGUB1mTep+2CytEPMlFeCwwJvTUF0/pnXbS
	teyFn2IZEHLpkghoe/kIxId3ivACCjbovzYNe23yM7a+12Wgt+mUdh3UqcMzqekYmk9A9q5aR91
	Ve2HTal7E7qqzTDeELyxkVW1T9
X-Received: by 2002:a05:6000:1886:b0:4bb:5041:67f5 with SMTP id ffacd0b85a97d-4d1dd3af7cbmr8518558f8f.0.1796431886256;
        Fri, 04 Dec 2026 16:51:26 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::100a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm8901839f8f.41.2026.12.04.16.51.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:51:25 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com
Cc: pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	andreas@kemnade.info,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luka Panio <lukapanio@gmail.com>
Subject: [PATCH v2 0/6] backlight: aw99706: Add Awinic AW99703 support
Date: Sat,  5 Dec 2026 01:51:12 +0100
Message-ID: <20261205005118.884885-1-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The Awinic AW99703 is a 3-channel WLED driver with an integrated boost
converter and 11-bit brightness control over I2C, used for the panel
backlight of the Nexphone (QCM6490).

As suggested on v1, this version adds the AW99703 to the existing aw99706
driver instead of adding a new one. The two chips share the programming
model but have different register maps, so the driver is first converted
to per-chip data. Following the binding review, the AW99703 binding uses
the standard led-sources and led-max-microamp properties, and the
AW99706 binding gains led-max-microamp as well, with the vendor
awinic,iled-max-microamp property deprecated but still read.

Patch 3 is a fix for the existing driver: the chip ID was read before
HWEN was asserted.

Andreas, your Kobo Clara 2e series [1] adds a separate aw99703 driver
and binding for the same chip. Hopefully we can settle  on 1 driver,
please test this driver and let me know if it works for you, or you
have any other ideas.

[1] https://lore.kernel.org/all/20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info/

Changes in v2:
- Add AW99703 support to the aw99706 driver instead of a new driver
- Drop the ramp, transition and mapping properties; use led-sources and
  led-max-microamp
- Add led-max-microamp to the AW99706 binding, deprecate
  awinic,iled-max-microamp and keep reading it as a fallback
- Read the brightness properties into u32 variables
- Assert HWEN before reading the chip ID and drop it again on probe failure
- Add optional vin-supply and label

Luka Panio (6):
  dt-bindings: leds: backlight: aw99706: Use standard led-max-microamp
  dt-bindings: leds: backlight: Add Awinic AW99703 backlight
  backlight: aw99706: Enable the chip before reading its ID
  backlight: aw99706: Introduce per-chip data
  backlight: aw99706: Support the led-max-microamp property
  backlight: aw99706: Add AW99703 support

 .../leds/backlight/awinic,aw99703.yaml        | 118 +++++
 .../leds/backlight/awinic,aw99706.yaml        |  10 +-
 MAINTAINERS                                   |   2 +
 drivers/video/backlight/Kconfig               |   6 +-
 drivers/video/backlight/aw99706.c             | 434 ++++++++++++++----
 5 files changed, 488 insertions(+), 82 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml


base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.55.0

