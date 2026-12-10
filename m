Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921728;
	b=wkkBBOdWK/Ox6+LA2dSJVCNZP7KGpsCKgc91pzo3HkR4lW/dIMqagSOqox5E/3iNdHj8
	 RGMkZBRUFtmrHPQ5GHDTgLYwxamPvhslgG9L+bprJXGMvcqKSt15SuAu9QGy/Xi5OYGbl
	 Drzc45P8IVhGFDQd9NtDDAfai2L5q6ephC78kkDG/WEiGfV8EITu5BsxkXfgXqeXVingd
	 vixpzgKisTndWg3RI4P6SCnbI42k/pnrUs0pexpf8JTRy/GDIERESobw6+vdGSuXEMHJF
	 GQ9ICfHaWl7uxL0S8Jh5qiGsGIcpgZE3SNOFim0V3fvzf9A5iMhn64SoMfw5h44ePJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921728;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Last-TLS-Session-Version;
	bh=XzltDd8BiLrnyzj1amOeC3hOotDJvt2XPyhDRv/XjGM=;
	b=IBUYHvvQEVuR9cCMDx0pP+utvbWbhTYj9QCtqST10gEgHdlFd9ulSoiEyk99F7WKqQBa
	 fGwzZc5ryuMSFkkkoK/kTGiPJeYXUpIZB5OB2BnbaOq8i22+Wj4KoMn4bE4ES5+b1yrRR
	 /q+XmWtRGArHL+5D/C2MBk0a8oh9CAfCYK2Zz3wc9kNdZNecg+nTXGedx9h63Ny/o/E9U
	 basR2ml5JvIsefYaCVhLRyOOJz5ZxkqZfuQLLa0FFSw+Jn8dv+l93TIqiGvrmObcjF1ef
	 4aB3ZUzUMVSDaXHlJZbyfmmq8D9DTq3L9ShQerps1uRo1+IZ4lv0fE0r/8+r7qDYNTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="wtslCI/7";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 715E7606A31D;
	Thu, 10 Dec 2026 16:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 715E7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wtslCI/7
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id F2DCB4E41946;
	Thu, 10 Dec 2026 16:55:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C3C6060861;
	Thu, 10 Dec 2026 16:55:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2B36711ED0046;
	Thu, 10 Dec 2026 17:55:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796921723; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=XzltDd8BiLrnyzj1amOeC3hOotDJvt2XPyhDRv/XjGM=;
	b=wtslCI/7bqbFqtnxmQcB7sXvbq750riTDMOpLx/6m5ZhU19WA6b1K5uQV2KWcBKGRIspzP
	KbjKJYTKc6ZxGQmKPqEd+KBN37EkzdtQeYrucXma8q/zVRm8AbJHq9DPR6zntc590egWyd
	kX9qsDhgrqjouQX7T0WZZIWCI1d04QHh5hR8hBJPO3FzNmDZ4p4zFz3JL3pVZ/4Ar8wyr1
	Aa2IyPpruH/2aLQNE4VV8UiM2vj5Ag+nzP/oq1sk2ALU49heHq5/MNpENZ6LAlxKCGPAws
	HxOYxnwRCku3lKg4UKUrtsnDomjt8zFst7Vuqzu/domKqSFuaTvnDJkTxu91xg==
From: Paul Louvel <paul.louvel@bootlin.com>
Subject: [PATCH net-next 0/4] net: dsa: lan9303: add LED support
Date: Thu, 10 Dec 2026 17:55:03 +0100
Message-Id: <20261210-lan9303-leds-feature-v1-0-9919377d2b93@bootlin.com>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQrCMBAFf6Xs2YUkpcH6K+Ihti8aKatkUymU/
 ntjPQ7DzEqKnKB0aVbK+CZNb6lgTw0NzyAPcBorkzPOW2cNT0H61rQ8YVSOCGXOYG+6vvPRnaM
 H1fSTEdNybK8kKCxYCt3+Ruf7C0P5XWnbdjZjUoiCAAAA
X-Change-ID: 20261210-lan9303-leds-feature-605956f28f6e
To: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
 Woojung Huh <woojung.huh@microchip.com>, UNGLinuxDriver@microchip.com
Cc: Maxime Chevalier <maxime.chevallier@bootlin.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Pascal Eberhard <pascal.eberhard@se.com>, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-leds@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org, 
 "Paul Louvel (Schneider Eletric)" <paul.louvel@bootlin.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796921716; l=2274;
 i=paul.louvel@bootlin.com; s=20260313; h=from:subject:message-id;
 bh=dz8hGBEbc300XyezbjmEi57v+alBXAWPiNt8e3oyH/U=;
 b=ghHW3TgzPtDLL2PS/WmaYoGFVUhA26nMoEDYLVylr/qdZpA6PkgS8h4hjBPtp0h4YYSsxMc1N
 1Mc8Wc4fCHmDbeGzetnNf1AYImOcqrs6L0sY4tSv0V8x/03nOOlUYVJ
X-Developer-Key: i=paul.louvel@bootlin.com; a=ed25519;
 pk=eLW50NT18UAvUT5cAcYf88zNbBCZDLFXuptpyLVhVIU=
X-Last-TLS-Session-Version: TLSv1.3

Hi,

This series adds support for the external port LEDs on the LAN9303 and
LAN9354 switches.

Both devices have six LED pins, three per external port. The function
of all pins is selected by a single LED_FUN field in the LED
Configuration Register.
Since a preset assigns a fixed function to each pin, an individual LED
cannot be given an arbitrary hardware function. Pins enabled through
LED_EN are driven as LEDs; the others remain available as GPIOs.

The driver exposes the pins as LED class devices and implements the
netdev trigger hardware offload.
LED_FUN is shared, so the driver programs a preset only when that preset
matches the functions requested for every LED currently offloaded to
hardware. Otherwise it declines the offload and the trigger falls back
to software control.

The last patch is a cleanup.

Signed-off-by: Paul Louvel (Schneider Eletric) <paul.louvel@bootlin.com>
---
Paul Louvel (4):
      dt-bindings: net: dsa: lan9303: document LED subnodes
      leds: trigger: netdev: flush pending sw work before calling hw_control_set()
      net: dsa: lan9303: add LED support
      net: dsa: lan9303: move driver under microchip/

 .../devicetree/bindings/net/dsa/smsc,lan9303.yaml  |  76 +++
 drivers/leds/trigger/ledtrig-netdev.c              |   2 +
 drivers/net/dsa/Kconfig                            |  29 +-
 drivers/net/dsa/Makefile                           |   3 -
 drivers/net/dsa/microchip/Makefile                 |   1 +
 drivers/net/dsa/microchip/lan9303/Kconfig          |  36 ++
 drivers/net/dsa/microchip/lan9303/Makefile         |   5 +
 .../net/dsa/{ => microchip/lan9303}/lan9303-core.c |  19 +-
 drivers/net/dsa/{ => microchip/lan9303}/lan9303.h  |   1 +
 .../net/dsa/{ => microchip/lan9303}/lan9303_i2c.c  |   0
 drivers/net/dsa/microchip/lan9303/lan9303_leds.c   | 544 +++++++++++++++++++++
 .../net/dsa/{ => microchip/lan9303}/lan9303_mdio.c |   0
 include/linux/dsa/lan9303.h                        |  23 +-
 13 files changed, 705 insertions(+), 34 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261210-lan9303-leds-feature-605956f28f6e

Best regards,
--  
Paul Louvel, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

