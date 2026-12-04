Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796395242;
	b=1VcESkDJZtYlRjNxBhmSHfjpGiKRExhjA+0cTLgeOn5gD3O2sr9C242EPxW0w7RWY0EV
	 jbtWtoKbF3+GDbY4P7rFhxb712jTAsC+VSIXYRolD0VHIimqUBdWhQMESQl1z0UQauH7l
	 Baq/raSQG/g1a5Y0YXKtKMwbry7THGAQIO5CGHA4dPF95l9pkibOp2qsN/9Rol9FNKfNN
	 JN2KQFYcW4Xjl98cBdIsYOxsrFTrSsiRFwPVsPiK8z6k13FyX5UoDVWoeraKWQiPGbkbj
	 CwM2fqbVLDSu7SPDkG1UaEJqm8dDKNhygQSbYVH7jiWRfh5WPTGBgyqSJ27DaK5W4UQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395242;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=o1wqmMx2eNzpJ/m0CnUKaQnVOgeURntOD1/Wot4RMpo=;
	b=fKrdFXkaI+URuAujFm8AsJyUmhj0gZ5/DzJt3GQIyEYCInINrPwDn6ldhDcksxv5O5Wr
	 qBf6g4CZ3YH2zrCMEGbETDAlVve7XNZEzSkR143BotqVPbX8hCP0EwfvBJdm/T9m+GpeD
	 G29yEvENCtFuH5lOb3L2clkQ86HbsM5DbpDyOSw9QhD1lkUEwjqN2/FLy2Q11CHtHyWgK
	 ii0eDHVlQ3ZvJCAGBYdyQabETtAzvB1NcfWTOF1K87Cg3UUwDezlK1w4f++F7h8/jbr3V
	 AyjbeGpv8N6aJuaffARgp91Wmhy3Uy3E6n4xp8RfldTD6H2S2QnNY9GDMfkXGx3p8rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iWmlpUfx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A21606A32C;
	Fri,  4 Dec 2026 14:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iWmlpUfx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796395241;
	b=naRz0+VAocpeRQAzAqlpLfO6eyY0A14897NyvSalASAcGO2zL13oXySF9K/3EIaZQjx6
	 qNS8AOizBhF0UWlw54rsq0EDrs4H/DW+gC2fAqxQYGXaI4ZKobXoRA3gjx7MYy7tIg0FV
	 Yo5f41i0/mgw1ED2fWosibuZMLTRKuFNgBJdi6zkJJFutegDoShmfuUf5ngVzszg2nwmd
	 3qpPs2hT53I72f4wCoryMtb/e+w0FCfjztc37TJ6EY/8qPZTC6SxXYVcWufl1QWNEPK5J
	 WjSyZ8l0VzgkW90wKKykVL7NGfhCbNQv86u90Ad90Exv95FeqheA5iA4qPRGDWGygcg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796395241;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=o1wqmMx2eNzpJ/m0CnUKaQnVOgeURntOD1/Wot4RMpo=;
	b=ckrcpcajITaaTqH6liGNf83JKYxUZvJgqy+nINmVxLttdtYxthFb6FIG8G9vXqmhkXNu
	 giGVm8dnQ52xAofRhkQhc345ATXRgmWzNGCqTOgWCh2YsbO5CSkeCUg0q7JZuoajXSc9i
	 htiftfxsERP6BFhKPFt8rL08cmSaZjMELh3YDblXH5CS8El1ijIQP0ZHzFigu/ySAS5ZK
	 na4B1CKFtUsTi+wrtuR/rgXKI+lb3/4RQ4Z5TTj0QjwvxfYznYXAEyvZAFSVHU2Cq3nvT
	 Dazs7LZjVmemxjwEFTZgrnJpLV29Pk4TFrild3BvcAwmADMKjlSh5YUzIR33JUDr0Xg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2B3C11F000C2;
	Fri,  4 Dec 2026 14:40:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796395241;
	bh=o1wqmMx2eNzpJ/m0CnUKaQnVOgeURntOD1/Wot4RMpo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=iWmlpUfxyWeb2JgJBX7/3D1cA0P6QMqGShwLRxWj/fGp5F8kdm5kS+KDA8ZzyTiv2
	 9gQ5VdZIi6Ne78ZTigBvjVel7g787EC12MfCAEChkPHB53jC8PrQkT3i5wc6cnu8CP
	 HCmYcjzKFHc20h+Zwr9uNyWV2rKzMBf2IC9arlLO/UWtgTLZdp8BiOGL8D1MBQwzH7
	 2FtcQyezdZEliETbYzLcdp7yhAiI246PzYfSoAJrftoYpsBBIh3m0QkNF6lkc3IYkl
	 6sCsTQAF9oqhvigxwe2v9rzKEnGDT6yFWOnxKcmfD4aSW/lNVCiTVUIl1x1pFLKsAp
	 zMs6PHvZtFauw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AE9B94DB58;
	Fri,  4 Dec 2026 14:40:40 +0000 (UTC)
From: Peter LaDow via B4 Relay <devnull+pladow.gmail.com@kernel.org>
Subject: [PATCH v5 0/4] leds: rgb: lp5860: Add I2C support
Date: Fri, 04 Dec 2026 06:40:35 -0800
Message-Id: <20261204-add-i2c-support-for-lp5860-v5-0-4cba58fe3c5b@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAOPQEmsC/43NQW7CMBCF4asgrxlkzyRO0lXvUXUR22MwAhzZI
 QKh3B2HLlqxqLL8pafvPUTmFDiLj81DJJ5CDvFSot5uhD30lz1DcKUFStRKoYTeOQhoIV+HIaY
 RfExwGupWS+gaT61BNqysKMCQ2IfbC//6/ul8NUe24yIui0PIY0z31/uklt2qo0mBApLGdo2zx
 jft5/7ch9POxrNYjiZcT2GhjDVoWcq+8fU7Rb8USvqXokKxqbR2nqho71S1nqpAgnNt1Wkk0kb
 9peZ5fgK8Utz/twEAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796395240; l=3267;
 i=pladow@gmail.com; s=20261120; h=from:subject:message-id;
 bh=yTSrwl/CHA2hC3k7busNj2GFRFDKetz/iesuf++Yp/c=;
 b=Htmp4UCMYDmdMkCa5J5kw/zOi5k2fUqBVrNJdxpmqfXNPYbH/lUyA5+HSsXEM9rNGOxE4vkdf
 xPyFqjVo70sDPUiftH9/XCJjS00MrSNuk5mcVX+xjO5aoPghtya7oGX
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

 .../devicetree/bindings/leds/leds-lp5860.yaml      |  45 ++++++++
 drivers/leds/rgb/Kconfig                           |  12 ++
 drivers/leds/rgb/Makefile                          |   1 +
 drivers/leds/rgb/leds-lp5860-core.c                |  43 ++++++--
 drivers/leds/rgb/leds-lp5860-i2c.c                 | 121 +++++++++++++++++++++
 drivers/leds/rgb/leds-lp5860-spi.c                 |  40 +------
 drivers/leds/rgb/leds-lp5860.h                     |   2 +-
 7 files changed, 222 insertions(+), 42 deletions(-)
---
base-commit: 6881bcee6db3a7a3f9ff2b5ff01a1b43ee97bc83
change-id: 20261120-add-i2c-support-for-lp5860-97f38b2ebe1c

Best regards,
--  
Peter LaDow <pladow@gmail.com>


