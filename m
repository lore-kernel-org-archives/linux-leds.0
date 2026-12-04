Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796344500;
	b=gdDwn9avNvCmlH6YpZlHX3OlIGGLUyhMxnRF+n6RvO7BoUlFvbkoieCSAduzvugQt0qw
	 wpY8qhbSUjlgKS43FH1q6y6BlMWwzU6E06cNPWq2Ff6qWR6kojtOG0cPa+jlrXmhS9DC6
	 u3+tkiJLKo+dBzzk+movKIwC0fP4seNXw4ciP4NyVBcSVYIePxE/++RASvBccoh9B0XjH
	 fGF/i4m3KXTuyXqy7iA1CI7gGbhLweZMdOlFO1ghwlOuq9t0wGMBS943dVY4vf/iS8Rhc
	 nI604JRrpJIv8H4FypJTv9EI5XDQfMbfYZoqXUqXscYOgoY9hEFQfcCAiF1Si6F6sxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344500;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=HBvUWIVJtzjoO4LKgxLKJ4ZzRQXaIjAWDrZ+GnojgN0=;
	b=mLspOlQuLjXFYhBTGX5YGcZBPlPd8qlU/qkIEOxRGa8MCryk6CFvLFwIBL4rcHIIxD5X
	 KABS6qAuFWsV6E/y4qOqFbcvxPAeZTqbOIydl2l5k5Orb1OKrmChVVvUszY3whJxtim8a
	 JsfPAvjn1FCL2qsZFSewSwurmk+/3yWIagPmLC/ZaBlZdbc8RyDpa7LkQgst+xrh19md2
	 5AgDKPsejl+o3DizWTBWFWMKCjiiPAHWbJkGBuZx1D7l8z3fW4IuhySAUpwmMKX654cTS
	 RU44Mkwn7OddQA9rPQ+8X3hL9nA0WrB25VEp77G2ZYg+N6TpBxOlhRjZSlRebk/XExQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQ6I+kGd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A807606A32C;
	Fri,  4 Dec 2026 00:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQ6I+kGd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796344500;
	b=Q95CJgvAhjPvAQTFg4hWoesSqeNasTU1dprj5VWlvHjtq4ZqEmMCPezdUQdgWDifDxz/
	 +aMrGaW28tRj4uSM1EIO3SuklfLuZ6FjbSyeCQmJE/phgO50PO6gNNe1lC7LoxNRyunJT
	 kZs9zA5nxw87Zgjx5EbgFc+2ncNkDbWxrNZgqo/+7LFu6s6nw0YFDPy6ckdG4pc85mVox
	 sMYFI41YZfiHQG44EXDxSkhauS8EyORg5VXLCFSXf5ADVkISL7Fk1YsZnXAnBHu/d8I97
	 iSro0NkSZP7arRdKLfAJEYrJYMZlnmidu+O1M9iC5dgISSfXCSpNRQ6NFSO/zQJddCA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796344500;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=HBvUWIVJtzjoO4LKgxLKJ4ZzRQXaIjAWDrZ+GnojgN0=;
	b=ycWJw5F3dEBwA3Woa9OWvgzbm49cKcyaGh+nj7HJ6FIUAU976gy80GxouAQcB+QvYJXy
	 gdNKkCxpfEaoRAbvHXOXDymJGI4VKT610FFHzcIPRQJ61+neF3WeQNsA4FGxZz4l2Gf8K
	 0PIEx71v+CBm4cbaPVZLHC6+lva0ePoZ86JkI+ZDb5/Nin1P4iXVIrr+/7mBQmEVkFzh3
	 GcGWvBxk/w/D4kzXf1JYdbJ5AZzmjyfSppi35gNFVC+NBp8CaKrhZSMAhijWh68XGTh68
	 3kDsPUYvpHF4CzQKjzRvBWywQSnpcNU5WIjAyEj1qVkyg7MijBR69KNQihXL9KqqKNA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5C8051F0092C;
	Fri,  4 Dec 2026 00:34:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796344500;
	bh=HBvUWIVJtzjoO4LKgxLKJ4ZzRQXaIjAWDrZ+GnojgN0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=RQ6I+kGdqI+35EXTMXm//E1hqpBMiFXtoLOVjBPtxpczy760Wkprlk21kHr6G8jmY
	 Mf16/1xb53+jjNVR6IYzaYv/O31liWrlWWxyc/KnuOD1Qszhv3Twctt30nbJMAzPQZ
	 H+/AHmFDvs1hqlD2J4qkvhGE4+zKbg3t+slRyjlsX/FtlwYexAbSujT+60KImqQnyY
	 bRfzx0MZOkDx/6LfmJqifv5tI2hVV8r2d5s1Yv7sKh9+rKhs1QOaZEXJMnmeHC5Yhi
	 COX2rL7IiksnbKpEYICa4qB/CyyAOBujWyUr0bF6PtoTl2Gy5lhC8EPsDALlRjnxX+
	 fGAvp1eEJqmRg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B29D1417FA;
	Fri,  4 Dec 2026 00:34:58 +0000 (UTC)
From: Peter LaDow via B4 Relay <devnull+pladow.gmail.com@kernel.org>
Subject: [PATCH v4 0/3] leds: rgb: lp5860: Add I2C support
Date: Thu, 03 Dec 2026 16:34:46 -0800
Message-Id: <20261203-add-i2c-support-for-lp5860-v4-0-dd84962336b1@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAKYKEmsC/43NQQrCMBCF4atI1o4kE22rK+8hLprJpEbUlKQWR
 Xp3U10oLqTLHx7fe4jE0XMSm9lDRO598uGSYzmfCTrUl4bB29wCJRZKoYTaWvBIkK5tG2IHLkQ
 4tauqkLAuna4MsmFFIgNtZOdvL3y3f3e6miNTN4rj4uBTF+L99d6rcTfpqFegQEtD69KScWW1b
 c61Py0onMV41ON0CjNlyCCxlHXpVr+U/lAo9V9KZ4rNsiis0zpr39QwDE9DXBO8bAEAAA==
X-Change-ID: 20261120-add-i2c-support-for-lp5860-97f38b2ebe1c
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Steffen Trumtrar <kernel@pengutronix.de>, Nam Tran <trannamatk@gmail.com>
Cc: Peter LaDow <pladow@gmail.com>, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796344498; l=2723;
 i=pladow@gmail.com; s=20261120; h=from:subject:message-id;
 bh=p+S5fERJ+SNeY0zMcvfFTCDEWqs5DVqUmh5Uiy2rumY=;
 b=2zslNivAx7+BbMuEgrvGzXmMOegM5aqeyN4TqnDVO7u0MbQfmFC1nCZ2EGfO8oYlaPzCHQNJ/
 ep2HekGSv+YCFq0sWARm9fZlZyHKWCwc1xVH+M9X32Ds7TMIJt3UbUJ
X-Developer-Key: i=pladow@gmail.com; a=ed25519;
 pk=GEdL9uXOAV0PnykeFpXX87oqKs0/Ac0qAUc4Oow7WN4=
X-Endpoint-Received: by B4 Relay for pladow@gmail.com/20261120 with
 auth_id=1585
X-Original-From: Peter LaDow <pladow@gmail.com>
Reply-To: pladow@gmail.com

This series adds I2C bus support for the Texas Instruments LP5860 RGB
LED matrix driver, documents the I2C Device Tree binding, and
consolidates common bus initialization logic into the core driver.

Signed-off-by: Peter LaDow <pladow@gmail.com>
---
Changes in v4:
- Add a dt-bindings patch documenting the LP5860 I2C 7-bit page-zero
  base address convention (0x40, 0x44, 0x48, or 0x4c) and adding an
  I2C example node to leds-lp5860.yaml.
- Consolidate common child-node validation, struct lp5860 allocation,
  mutex setup, and driver data assignment into lp5860_device_init().
- Simplify leds-lp5860-i2c to delegate common device initialization to
  lp5860_device_init(dev, regmap).

Changes in v3:
- Replace magic numbers with named defines for page shift, masks, and counts
- Drop struct lp5860_i2c wrapper and allocate struct i2c_client array directly
- Guard page index bounds explicitly in reg_read and reg_write callbacks
- Remove raw hex slave addresses from the probe error message
- Declare loop variable inline and document dummy client page addressing
- Link to v2: https://lore.kernel.org/r/20261120-add-i2c-support-for-lp5860-v2-1-bcb2ce00a7f5@gmail.com

Changes in v2:
- Use designated initializer (.name = "lp5860") in i2c_device_id table
- Link to v1: https://patch.msgid.link/20261120-add-i2c-support-for-lp5860-v1-1-30bc97dcbf78@gmail.com

To: Lee Jones <lee@kernel.org>
To: Pavel Machek <pavel@kernel.org>
To: Griffin Kroah-Hartman <griffin@kroah.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Steffen Trumtrar <kernel@pengutronix.de>
To: Nam Tran <trannamatk@gmail.com>
Cc: linux-leds@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Peter LaDow (3):
      dt-bindings: leds: ti,lp5860: Document I2C interface
      leds: rgb: lp5860: Consolidate common probe setup in lp5860_device_init()
      leds: rgb: lp5860: Add I2C interface support

 .../devicetree/bindings/leds/leds-lp5860.yaml      |  45 ++++++++
 drivers/leds/rgb/Kconfig                           |  12 ++
 drivers/leds/rgb/Makefile                          |   1 +
 drivers/leds/rgb/leds-lp5860-core.c                |  30 ++++-
 drivers/leds/rgb/leds-lp5860-i2c.c                 | 121 +++++++++++++++++++++
 drivers/leds/rgb/leds-lp5860-spi.c                 |  39 ++-----
 drivers/leds/rgb/leds-lp5860.h                     |   2 +-
 7 files changed, 214 insertions(+), 36 deletions(-)
---
base-commit: 6881bcee6db3a7a3f9ff2b5ff01a1b43ee97bc83
change-id: 20261120-add-i2c-support-for-lp5860-97f38b2ebe1c

Best regards,
--  
Peter LaDow <pladow@gmail.com>


