Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797859654;
	b=BUPvnzO9p13E+ZlToBvUkSr62FSa9LYh129HgTCfNqFExUbDjyQ/xwtF4JbtH3f7Mnsz
	 2sI/KSYxnx6PCizzO6QQS5HBzQ3LcwXanH+J17zKPo91/eZ0ubpqzUQRjqBeLjChpOqJq
	 yZrvCErfsxglI3Dw9OQG4gvI6x9Q20zWb3CyrTZHnxVGcaWWHINvY2iSxvTljwf6KLIx3
	 LfuNwHfVLaUlkX5cGUtVUNO2ierKI3PyiGW8kgmu6Z1To2F8proOzXcp2gxxjXwK9p4tS
	 yExedNIxQ+9LBHGunahHBMcsuMCsS+B4syVP57UpHzB3+uigiwB0NAaHRVtapq1UgNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859654;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=xltGp99yG6djFumj/bV97UOJaHM3xJ33L+LThr3yuq4=;
	b=2gKkOSvTMGY2jAI9COk5qug7fEwTv33NVRnb2SG/8uRa3OD+pD5O1GSi4xhMqKzt7AWC
	 /keAV0tTuHUYomUFmXLONEIvI00HFNak+efgp+1LWBY3O+KRhQpv+ZizeVzJLoNS4j6dA
	 4/Kjm60iUwgcj01kDUUmHPSORiH0IPQPzQRxVjqoH6XRbLrqu9WoD/6SZAwzakIiAtOYG
	 rcPc8cBNi7N2/2XxlWCQS6cdxIMmXN3YGDw548o+tnwl60u4dImRtT5udV2fAsGjxm93O
	 L2CXD6jYTVI9g/jJOBT52hl55WLvO9ZvwciRlrn8mB9E8ufz8WDz+hbvAa4ItHbcO8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jC7IlivC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EAE9606A335;
	Mon, 21 Dec 2026 13:27:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jC7IlivC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797859654;
	b=uYbgFdU7eWE2KAO0jDLD+cySzOWu14RMRRxMCk32bVYqdOCY964jP5iEpkepuNQjZVUF
	 nccgIIZdIxngvsm9X+WApfJfZLLHqp+BHdqZwBTxZSxC6GsuSEFBalj/JMTm/CdWbdZj1
	 sPKTw0zztWbtmolJqRK8Fi3R8B6g03aNQHA5zDmsyD+1r/AuMdQxBjpO4fZrJ320I4wkM
	 qtcfocHpIxzTphR3psrOpIwWUWjA9uWENOEuoUDCpiNQNtdZ7gOVYQw/8g8MIzRSjCVP9
	 B4xg8FInXQwurI+RNKO7Hs97s/yUjZIjpxmJPKEApYKl+1rtSmbxJz+8JJopauQKs1g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797859654;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=xltGp99yG6djFumj/bV97UOJaHM3xJ33L+LThr3yuq4=;
	b=ohmeFxpSAroDhLOnYqrd16lQOT6nzMqKZaEzm4vOgoZHa2k9Lm66r8cvvLOO9/AsOqN6
	 1/p2dz80n0mB4qtcKlmKTzPIjPSJq/ttmurnFJ7lDWCH1sU8AxACa8iTzQ8lcoyNsJwpu
	 p7k2ySYPR508SFahDXrOss80reDfDTrDaDw1xbQYphc5uXeU9b6+k7y50Iu12wYnyUbx5
	 uNByn7YtR1oxC618UzJxyHKHQw2clLpNhQckl3x/fhEq2ZKgleCxuYFjIhyMfv5U3I8oY
	 v+ojyxZMEIWGoZ0KbRSKi/rXprEC44YE9M3QecxXZni2AwszEs175kzW+VTbVG6g3sQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 01F8B1F000DD;
	Mon, 21 Dec 2026 13:27:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859654;
	bh=xltGp99yG6djFumj/bV97UOJaHM3xJ33L+LThr3yuq4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=jC7IlivC26g/WVqRmLcYtfeGgfhUnrN3QuULYQK+KpFc0hFvUU24IWJufW08py79R
	 eEW4IN0MsuazVtEPAzldA08F5xe/2+K5Hx400/piBduqcBgj8KTRthBjwSCSxV7TFf
	 QraQZDjXu1xtaDjJDCoMNdbQGD8VA4VCgx1l/TEUqGWtjfEEqGQENGuSULwnAnXF0R
	 LqtoQMcOQv5NdY+EtTEIacJ3YeXAYec7uG2tIKolKfdCum3ch0Uve+DZQIxUNZ0G17
	 hi1VuSwwG6g4XqW/OQMmoqM0jQxN3v2pugKGvLrAGyORENkKHSqf5w5cu9rCdcXHN6
	 GsBA8DYgpuoVw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 862255626E;
	Mon, 21 Dec 2026 13:27:33 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH v4 0/4] mfd: regulator: Add Samsung S2MPB02 companion PMIC
 support
Date: Mon, 21 Dec 2026 13:27:31 +0000
Message-Id: <20261221-regulator-s2mpb02-v4-0-23b95da1b2c9@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XQTU7DMBAF4KtUXmM0njhx0hX3QCz8M06Nmqa1k
 whU5e5MUxYVQrB80sz3xr6KQjlREfvdVWRaUknjiYN+2gl/sKeeZAqcBQI2ChFkpn4+2mnMsuB
 wdoBSgSYPXjXgouC9c6aYPjbz9e2ey+zeyU836Hsi02Xmsuk+JpwtJP04DGna78Cj84aMia3V3
 FqHJtjKWNAtp0gmBO0Itbjph1T4mM/tAYvasD9uXZQEWau6qwCoa6J96Qebjs9cvWkL/isgC95
 XhvcBvdM/hepRUL8JFQtdy/8VgyHr4qOwrusXsWz4r5QBAAA=
X-Change-ID: 20261220-regulator-s2mpb02-104ec0c160bf
To: lee@kernel.org, broonie@kernel.org, krzk+dt@kernel.org, robh@kernel.org, 
 andre.draszik@linaro.org, conor+dt@kernel.org, lgirdwood@gmail.com
Cc: linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
 dsankouski@gmail.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859651; l=2686;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=BacAo1V0kAL1yPjvfFK2MEGy3s5DPWubyBmARwrXOFE=;
 b=XcGiWSeDHRiKMSBiwF1l5CkaNgjXGMrgbHMJbT9jkkR3QWFFkdDCb60Ug3V2T6DrpNrC9kqBp
 NdG4s4tpB47CSvG4xd1TR5vHxlg5fIgpUZua3VoCInFXyUTJExEtDL1
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

The S2MPB02 shares a single I2C address between the regulators and
flash controller. Use the Samsung MFD core and register 21 regulators.
Flash and interrupt support can be added separately.

The first patch also fixes suspend on existing PMICs without an IRQ
chip. It can be applied independently. Enable MFD_SEC_I2C and
REGULATOR_S2MPB02 for the new device.

Changes in v4
- Trace the sleep failure to S2DOS05, the first user without an
  IRQ chip, and drop the earlier Fixes tag.
- Show the interrupt and flash LED in the binding example.
- Reuse the uncached 8-bit regmap. The downstream interrupt handler
  services LED completion, so defer IRQ support to an LED consumer.
- Explain why enabling a buck must preserve PWREN control and drop
  the redundant device table include.
- Link to v3: https://lore.kernel.org/r/20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com

Changes in v3
- Guard PM operations for devices without a registered IRQ chip.
- Move I2C matching to sec-i2c and use a regulator platform child.
- Add BB1, including its voltage range and boot enable mode.
- Link to v2: https://lore.kernel.org/r/20261220-regulator-s2mpb02-v2-0-cc370e902cb4@gmail.com

Changes in v2
- Put the shared PMIC binding in mfd/ and describe BB1, IRQ and LEDs.
- Use a named initializer for the I2C ID.
- Link to v1: https://lore.kernel.org/r/20261220-regulator-s2mpb02-v1-0-5159300e96fa@gmail.com

Sashiko flagged issues in v2. OpenAI Codex (GPT-6) assisted with
review, code, commit messages and local testing. The changes were
built on v7.4-rc7. They have not been tested on hardware.

---
Jiang Tianyou (4):
      mfd: sec: Skip IRQ handling during sleep without an IRQ chip
      dt-bindings: mfd: Describe Samsung S2MPB02
      mfd: sec: Add support for Samsung S2MPB02
      regulator: Add support for Samsung S2MPB02

 .../devicetree/bindings/mfd/samsung,s2mpb02.yaml   | 128 ++++++++++++
 drivers/mfd/Kconfig                                |   2 +-
 drivers/mfd/sec-common.c                           |  16 ++
 drivers/mfd/sec-i2c.c                              |  10 +-
 drivers/mfd/sec-irq.c                              |   1 +
 drivers/regulator/Kconfig                          |  11 ++
 drivers/regulator/Makefile                         |   1 +
 drivers/regulator/s2mpb02-regulator.c              | 214 +++++++++++++++++++++
 include/linux/mfd/samsung/core.h                   |   1 +
 9 files changed, 381 insertions(+), 3 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-regulator-s2mpb02-104ec0c160bf

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


