Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796397321;
	b=4VvykLV3xecxLB1Xc5sl5xaq5y/9Ww0ZirCqxLT9olypw1GyzUd1qhR/nPrJB4cTqigG
	 RkpUGpi2RJ741bfLQmz8IY2/kyM9IMFn3UgwYVhMVGZVZGmtRyIz4ATQT22T0Qj7pS31P
	 LAL9fCCKGjeFYvMExgF+zBDe4fnNQ4r1PrUKrGO+ABIZqwY12OkTiB2jZQtNkVpBdg4++
	 8qsgW1v+9UOo/VZB/x8ghNBPMUbVB4lVJ4GTSIMCjq3/orTU0GYC6Tdn5fGdPrzKbsWPe
	 PSW4VS/nN3eAMY06WZ5sCw7SesEkb9hKSt1pkE0ZB+JH4RqY3anPk71xtGoqZBxqQMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397321;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=D2VYvZ7HLjEHxW0KyQTeBJYXqboTRausQ9ty3UHCNNg=;
	b=44+3FeI1XvzWW0cd8G4zLsgJSaYvLqofd8vq+H2f5fhoP1yIXdCGSrcWZPgAX56qd4zL
	 cyhITM6aXj+1ymNkZ5xxt0pjae+UEL04xZBwVvBPavCk9J4NGqeU4sie1Y3NNKLL1N7r2
	 s4REsq3HJ9tVRscegx+SP4sur0Y4fK3vT3639HKP08zk3S/hVLTPbWANua/CeF7yCo0Wl
	 2wjqEloFBvI5BaO/tb/Z1NKwAvq474GLdXS9zxC6t8d54+fYERvNEQceJNjVfJVGg7vBz
	 NcWQRHd6864xVI8B8jGlsCaM0LWOFiGOrH1NVaY8013LgPsXmr9dhukuGYFMXpFqlTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8IGfDeW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6298606A332;
	Fri,  4 Dec 2026 15:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8IGfDeW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796397320;
	b=VLVYvfP0cR6c5yBxT5EaOJVNAkqCWjsba5z2iTyYXW1TF+cK3RCqwQ9XSaaC3tlUMbTW
	 asLj1KPrsVSIckxfqnaXj7WjGRriVq3Mv6HSbFgOTZOjGeuQweL9nPf+reHpAeV/gkr4O
	 G2+gwJ8tb0/84KUOXogYd+0hdhvp4UQg1d0Z1vjzedMSIh4dg0svOWD+wUd3i/w/rvb4t
	 PuAuridudljxjoqBlzNmPKhp9OeTcIAj83y5gTH1ktdc1d1ynuZnla+6ULjnfdiHOR6kL
	 aHlrD2jE4v83NreurYid8Vv9Qkt40fnh6UPM2KogIBReDD9OFIzyGF1ggyJtYyPE9GA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796397320;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=D2VYvZ7HLjEHxW0KyQTeBJYXqboTRausQ9ty3UHCNNg=;
	b=H/2oo3PbB78tJwL/o6FfiWvOX/qPoMf8k4xsaruDm93MLNkpt+2zJVZU8E1zmsSqnP4j
	 lVjeqpNcXlyCL4RRGj98gTQ3MnkIvPMHddYLKFPOTcAlsCTciwNVDAayhzbgJTSg6fxKl
	 ps8QadoW2hNtYh/GVUoUK09cQsnQ8xv1ypafufWdG3BMJVa0bj/Qt+9XpvZLhgJ52sOvZ
	 2VNIh+5pkoI6UqssWlyTlq6BRjnWw6xmETHatK3MbJ4Mv3yMLTX27fAbQTnPhygH46Oiu
	 d2j/nLt3nJrG0JTJKUWUvhWafPCyhdpxjA2nNDlze9+NVAkoUMF6T4wCa5DCRWgiMLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 99FFA1F000CE;
	Fri,  4 Dec 2026 15:15:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397320;
	bh=D2VYvZ7HLjEHxW0KyQTeBJYXqboTRausQ9ty3UHCNNg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=B8IGfDeWeddfRzRUMGQ0eztpFV8zfk2CgTWaYk3uA3qNV1na2NYmQmB+32nz8tEHA
	 49uxyAV3kJh8VpmBTCse3XLBGesf9mT/vUARJ2cikAo1eOqEfbjvl1nwb/mINGyGzs
	 a3DUjN5IOlxWJoGY7W79bAEl1FjODwsXI14uY7cQsMoiDWC7ndpa8HfRjStJm9oEIp
	 F80nFl7wXnVC9Jlqk8u429XvnxVVNc2HhQoe1LMHGL0t7r0P/hmIOsbGWDzOvH0F4k
	 GAZKVzAyI22jEUan2MHnpjq02qgwfLhSB4n3RWaMmaHaMm4Cf3R8NI0wKuG2dawXOk
	 mgVsEpe3QuaTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E93244DB85;
	Fri,  4 Dec 2026 15:15:13 +0000 (UTC)
From: Peter LaDow via B4 Relay <devnull+pladow.gmail.com@kernel.org>
Subject: [PATCH v6 0/4] leds: rgb: lp5860: Add I2C support
Date: Fri, 04 Dec 2026 07:15:09 -0800
Message-Id: <20261204-add-i2c-support-for-lp5860-v6-0-08ab1f8f4039@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAP3YEmsC/43Ny2rDMBCF4VcJWneK7na66nuULjyjUaKSxEZyT
 Evwu1dOFw1eBC9/OHznJgrnxEW87W4i85RK6i81/MtO0LG7HBhSqC201F4pLaELAZImKNdh6PM
 Isc9wGlzrJeybaFrUjKxIVGDIHNP3Hf/4/OtyxS+mcRGXxTGVsc8/9/dJLbtNR5MCBUYi7ZtAG
 Jv2/XDu0umV+rNYjia9ndKVQkJNLGXXRLemzD+lpXlKmUoxWu9DNKZqa8pupyxICKG1e6+N8aj
 WlHuk7FPKVcoSdq6NbMjhIzXP8y9yeWq9AgIAAA==
X-Change-ID: 20261120-add-i2c-support-for-lp5860-97f38b2ebe1c
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Steffen Trumtrar <kernel@pengutronix.de>, Nam Tran <trannamatk@gmail.com>, 
 Steffen Trumtrar <s.trumtrar@pengutronix.de>
Cc: Peter LaDow <pladow@gmail.com>, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796397313; l=3579;
 i=pladow@gmail.com; s=20261120; h=from:subject:message-id;
 bh=0mJco9jF7cyTqMyKyYCzlRcMNfxm+X4eWp7BOcRdJRY=;
 b=DU/ZwHds2ZqBUx4MCJdAdWoTml5WC8tApJoGTHtYBIVcXkxwhwtjOHHdU2KA3urhJFqg3Yowz
 dh828HN6F6AD6iKkuyO9DWLYMQmdJeGYT9iTSN0CYID98Wk/Ccwcbpr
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
Changes in v6:
- Call dev_err_probe() before fwnode_handle_put(led_node) in
  lp5860_iterate_subleds() to avoid a use-after-put when formatting
  %pfwP (1/4).
- Revert SPI example in leds-lp5860.yaml.
- Link to v5: https://patch.msgid.link/20261204-add-i2c-support-for-lp5860-v5-0-4cba58fe3c5b@gmail.com

Changes in v5:
- Split out off-by-one LED channel and dot bounds-check fixes into a
  standalone patch (1/4), and return -EINVAL instead of 0 when 'reg'
  exceeds LP5860_MAX_LED in lp5860_iterate_subleds().
- Remove redundant spi_setup() call in lp5860_probe() in the SPI probe
  consolidation patch (3/4).
- Link to v4: https://patch.msgid.link/20261203-add-i2c-support-for-lp5860-v4-0-dd84962336b1@gmail.com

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
To: Steffen Trumtrar <s.trumtrar@pengutronix.de>
Cc: linux-leds@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Peter LaDow (4):
      leds: rgb: lp5860: Fix off-by-one bounds checks for LED channels
      dt-bindings: leds: ti,lp5860: Document I2C interface
      leds: rgb: lp5860: Consolidate common probe setup in lp5860_device_init()
      leds: rgb: lp5860: Add I2C interface support

 .../devicetree/bindings/leds/leds-lp5860.yaml      |  44 ++++++++
 drivers/leds/rgb/Kconfig                           |  12 ++
 drivers/leds/rgb/Makefile                          |   1 +
 drivers/leds/rgb/leds-lp5860-core.c                |  43 +++++++-
 drivers/leds/rgb/leds-lp5860-i2c.c                 | 121 +++++++++++++++++++++
 drivers/leds/rgb/leds-lp5860-spi.c                 |  40 +------
 drivers/leds/rgb/leds-lp5860.h                     |   2 +-
 7 files changed, 222 insertions(+), 41 deletions(-)
---
base-commit: 6881bcee6db3a7a3f9ff2b5ff01a1b43ee97bc83
change-id: 20261120-add-i2c-support-for-lp5860-97f38b2ebe1c

Best regards,
--  
Peter LaDow <pladow@gmail.com>


