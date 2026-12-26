Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285760;
	b=AocA4pBxV2Tva6BDXaAq21MM5JCa85nnE9Ra5vnRXi3auwZLJL2HgJFSJUbLhDzPd1BY
	 h/41hh9A3rIMuSSuIvLwAkGDvTD2PJSRVYwVWO+X2SQj+j60QPXq3a0TxBdNLBGJdIiQb
	 cXuo6zrJ7Rv3zBVEb2WWmZGtK44055PN7uFuJC+w7/twwpRVzxQHSD4Ak6Eb9OncucAiZ
	 2hOW/hUrZ9EGijdL+JuAO9lFKqWq+MltBvtupBe5EfOAm+ZPe4FGOyLauGuV/O2pRXtWq
	 IW2wvR51eQgMRhpEt3QudcOonEiWhXJW4al9In6mxyQimSz3rBD01XMGpxLS5dotEeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285760;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=k3TDVB/A/aaecfIGWpaskUJOyaNk05L3/RdDMXh1SrM=;
	b=lfrxRwIYqXhVHgpLZU4wX2SXPrcQgwjvnu8yRMJ7hUebdeg7SLZp7x6JZeHZZMREHN5j
	 gH40Ad5kQ9jOyV7igxKc5ZrETSJCAZOioitbWYLyB9PhIwd3qOYwx/ilacIps7og6ICRG
	 W+IJdkG896BhaHFxJakOXMng63STYFuZeDHNXxbfYoFkMwb6UziaSTwvPdk9NvZLsQI0G
	 gxVU6xpsZh/efdpUfkpmogRLlXdJb1SgW55JQpj1iOQFnDPDaCjLyijTcKrhad7CtJurf
	 jWuTVwlaN+HLM9PTAIo/z59dNJ4+J7YGPZkaDM3WKVEHivrdw6fJ2AhjCkUV/bipG9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m8ZHEB4o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA6CE606A31F;
	Sat, 26 Dec 2026 11:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m8ZHEB4o
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285760;
	b=a5fEl7hXMvFWiHRWIe8bEypQPJl1oRF0Ly5P05h/PiVDemioBzfPrx1J5Kw24bkonmbj
	 +gRSBxSwHM1eGStnaGUQ+csLB8o0MnEicdE+uyhjG/LEL1PtsGJhB83FwyizjXqA+bHTK
	 VG+wjXiYI3AH2/eg2vywpjvb/o0hVPUr17IpNqzHDH5iyYofGrGbybLmfec/8LXYJ1miN
	 6DaCWVJm7LhgtajVzu8mc+eYs/kNzPPImQ23UrsjBn/4CpF2Y65cUwQwV87sjk3h2uTZk
	 218qNGoq+MmOEWL8VejSW6T56lsmO1MIUNRaAdreIHTB1TL1SYJ7YDcvlJ+Sxp6rs4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285760;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=k3TDVB/A/aaecfIGWpaskUJOyaNk05L3/RdDMXh1SrM=;
	b=18fqlmoJm0qsBAhEFD5GKdk1aJi13H6wHuy/rObDvi7fwaAuADesfbmupWkC42wfdIc5
	 fyf6un6fEj9DkbzXkWau2MybLPairWAL/V+hTU2T+pCHVe/Dl92MU2EevLMyPGrWZcos7
	 7TnEMpdxsAQKLPtjbTb23KuGuZNsLpj275SnkuyC1wccx2RAmiD0zRiPVMGRhxlJ/Cj32
	 +iYZcRXDYpZbU2OvqChG/P03X/wc6BDJOrBilHUtMUe4RycP4r/34AEfwpcZ04OPNn3z3
	 SUHydODePPs55uHR6ohGPTY1ercbcr5/OAeCSrDZHYt3kOMezrHZarqA/aT+FotgV+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D33101F000D9;
	Sat, 26 Dec 2026 11:49:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285760;
	bh=k3TDVB/A/aaecfIGWpaskUJOyaNk05L3/RdDMXh1SrM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=m8ZHEB4ohKzw5Uns6+FNKvn9sMxcWXcExqF02zPDQ1H0iRa0LmSQ7ULSmdZRX4s23
	 B6v9hf1CYXiZrzid2IGBcafavKED0s7nWI9vTmYVWIP/v4hZTOJftT3x3CdAcGX5yT
	 Zx7wfmYkXxYBVytTUJAYu1leIXvxaUU8f68/cyLc2WP9MCIdzfITomXK+wPMZtK+cr
	 q20fyiR+T1tE9yMrwMuc81AAQjoLX8YJj3iB+A6uL8ndEcWTI6NMFtJvvVpdKelWhB
	 8Z21UWsuSwXmPYGU5/YlkC4hGuNPO+O6IanbIjba34EgHHqXEXQRfL3pEhYJ195dp1
	 /W6AQMDGL8G7w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6050757C46;
	Sat, 26 Dec 2026 11:49:19 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH v5 0/4] mfd: regulator: Add Samsung S2MPB02 companion PMIC
 support
Date: Sat, 26 Dec 2026 11:49:17 +0000
Message-Id: <20261226-regulator-s2mpb02-v5-0-85b0775f4213@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XQTW7DIBAF4KtYrEsFAzZ2Vr1H1QU/g0MVxwnYV
 qvId+/E6SKKqmb5pJnvDVxYwZywsF11YRmXVNJ4pFC/VMzv7bFHngJlBgIaCSB4xn4+2GnMvMB
 wcgK4FBq98LIRLjLaO2WM6Wsz3z9uuczuE/10hX4nMp5nKptuY8zZgtyPw5CmXSU8OG/QmNhaT
 a11aIJVxgrdUopoQtAOQbOrvk+FjvneHrDIDfvn1kVywWtZd0oI7Jpo3/rBpsMrVW/aAk8FIMF
 7ZWhfgHf6UVD3gvxLUCR0Lf1XDAati4+CfipoEkC5rg5WOvDdvbCu6w+EStzJ1gEAAA==
X-Change-ID: 20261220-regulator-s2mpb02-104ec0c160bf
To: broonie@kernel.org, krzk+dt@kernel.org, lgirdwood@gmail.com, 
 conor+dt@kernel.org, robh@kernel.org, andre.draszik@linaro.org, 
 lee@kernel.org
Cc: dsankouski@gmail.com, linux-kernel@vger.kernel.org, 
 linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
 linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285757; l=4145;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=BLkwfiz4jQJDRz+jniEdJvNORjmSW3vJJpKeSk2+MR4=;
 b=J3uawxjgkMb1Mio+6dU/xTjetIzEJJQ1SGQGF6mU+ut3Vpg9+GBkbqNvsSPecaecgm0oYFtNI
 Z/ud2d/lGwmCMvyuKqglaS4KkoKq5jMOdAtepWFrxtqNllztThlOBh1
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

The S2MPB02 shares a single I2C address between the regulators and
flash controller. Use the Samsung MFD core and register 21 regulators.
The MFD driver registers the PMIC interrupt chip when interrupts is
present in DT; flash LED support can be added separately.

The first patch also fixes suspend on existing PMICs without an IRQ
chip. It can be applied independently. Enable MFD_SEC_I2C and
REGULATOR_S2MPB02 for the new device.

Changes in v5
- Correct the no-IRQ probe explanation and give two examples from
  the DTs at the commit that changed non-wakeup PM handling.
- Give S2MPB02 its own register bounds, add s2mpb02_irq_chip in
  sec-irq.c with an 8-bit _UNUSED mask and .init_ack_masked = true
  (per Andre Draszik's review), mark INT1 precious, cache INT1M under
  REGCACHE_FLAT_S, document the ID register and share register offsets
  with the regulator.
- Omit child regmap IRQ resources when sec_irq_init() returns NULL and
  track enable_irq_wake() success so resume stays balanced.
- Share S2MPB02 register offsets, regulator bitfield masks and
  enum s2mpb02_regulators in include/linux/mfd/samsung/s2mpb02.h,
  add explicit <linux/array_size.h>, <linux/dev_printk.h> and
  <linux/err.h> includes, use rdev->desc->enable_mask in
  s2mpb02_buck_enable() and replace raw 0xff with
  S2MPB02_BUCK_VSEL_MASK (GENMASK(7, 0)) (per Andre Draszik's
  2026-12-26 review).
- Allow COMPILE_TEST for REGULATOR_S2MPB02 like the sibling drivers.
- Carry Krzysztof Kozlowski's Reviewed-by on patch 2/4 (unchanged
  since v4) and drop his v4 Reviewed-by on patch 4/4 due to the
  regulator driver updates.
- Link to v4: https://lore.kernel.org/r/20261221-regulator-s2mpb02-v4-0-23b95da1b2c9@gmail.com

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

OpenAI Codex (GPT-6) assisted with development, commit messages and
local tests. Sashiko assisted with review. No hardware testing yet.

---
Jiang Tianyou (4):
      mfd: sec: Skip IRQ handling during sleep without an IRQ chip
      dt-bindings: mfd: Describe Samsung S2MPB02
      mfd: sec: Add support for Samsung S2MPB02
      regulator: Add support for Samsung S2MPB02

 .../devicetree/bindings/mfd/samsung,s2mpb02.yaml   | 128 ++++++++++++++
 drivers/mfd/Kconfig                                |   2 +-
 drivers/mfd/sec-common.c                           |  92 +++++++++-
 drivers/mfd/sec-i2c.c                              |  32 ++++
 drivers/mfd/sec-irq.c                              |  20 +++
 drivers/regulator/Kconfig                          |  11 ++
 drivers/regulator/Makefile                         |   1 +
 drivers/regulator/s2mpb02-regulator.c              | 190 +++++++++++++++++++++
 include/linux/mfd/samsung/core.h                   |   6 +-
 include/linux/mfd/samsung/irq.h                    |  12 ++
 include/linux/mfd/samsung/s2mpb02.h                |  65 +++++++
 11 files changed, 550 insertions(+), 9 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-regulator-s2mpb02-104ec0c160bf

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


