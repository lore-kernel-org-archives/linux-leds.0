Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813303;
	b=hcEzBED0uU2NJq5FdJA+jNNM6Hx76IbI2AhOFDX6yPiZ29xFBqsJYRslgPX+e6Iw9KGK
	 2qOSw0i6/2Xo5LGznjBqU83bKf/rtNoJIB9eBofdzcYhKqrRM61EfZiTOyZxamf7U9g6H
	 dcNaoVsksML+piSgUTjMierdOiiq6yv/36Phr/fOHdK+auygHbSbNNgSv/4UkUfUzu7ik
	 0VH1fSsZ8HvPADXfZfK6bkNmaK066zKCgb/rQtvEpj72nonK4dyu4IesU0M3cXBvS0VpI
	 ienlMHuvX/5CFUhB4UxmGGeFk5p9HWruLTTCg6q+IvLWE+++Mk8ynS36T4u2qfSKs6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813303;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=FPwuFhyQ4aSIQEuoiQ3ql388emffbqC9QWJTCw0hPjU=;
	b=Qepsfe4CMw3QHvat9lLvQh2rzczbI0vRSOEgliWgYnGUTlU5exC4lSOIO/VdOjhXQaB6
	 CNR3jxelwSf/cKFtPZiMyoojs+FF/6pc9m9AIluVXiulBIi9jA2RGGd+pyeT5Pq8+IYWS
	 GnlA/hmxdBz4HIel7TVarAdFo9neqqP9rzwq/Tl/CdY5/aVt6BbBhIaG/zKAZMXUVfOwl
	 vkXlRXHMJKgA32tjSaEZe7tN6YkKqWMjKx5OxW3KpkivXbZ3lfoR63zZmz/DYPL6uZIRk
	 s9kvlI+6HjWYtYJbco8Ni2+bpdzchugII9SsodK9FdgICDen/JVcOGDwPvhJsOs9Tyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QVbZYFUl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96BE606A690;
	Mon, 21 Dec 2026 00:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QVbZYFUl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797813303;
	b=Agh48xY7DGZLswXXXHvofTUXK7IwzCJqJgx38QgLn5YQpETnrknzMNhV/o1d5Y3zXVJZ
	 3aa3wfSuqs7h0+LQeq4DWIqCqjzqydT7R9/9qghbRs2Clw2g4TxiT4Ulb/NIzC3KDWdQz
	 NA9SsummhWE03FE9n2u3hn5p1FB4aMonErocG+Ko626eARHTSSnWRtoC4vuBzp+zyokCV
	 7GQFr0a/lzwLt+YmEPi5hr3k6BN8/Wr1fZkpGf7BgGHYqdtz4B3LZxAIYviaiGPJ7u031
	 e53us24CgG+chjFAvNJkxeRn9rwGKLwGJ1pCE/wp1GxIDxmRaj9WKKvW2wnIXVezQlQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797813303;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=FPwuFhyQ4aSIQEuoiQ3ql388emffbqC9QWJTCw0hPjU=;
	b=u3SDl2TvDQRo0k4zyB0tI2Ojk3LBUSUZ1mwTX2+sE2+5k+OVPMIhfwwv/jzG8DghiRkM
	 EqccPGaA2MTc9LhL7A6IQEAHctDZO3RroU77ezz6z8bvwqTUa/CkhPE2o5ZSKgto5T1/v
	 PiTDkpIr+VtZyN0661R688BZNxwoMVoKaXjfsOb48UEVEcqcum1aGTe1St3DGFqBRtEez
	 so3n15G5CwpPv0dwySShUw75K1i51Zf183HXCtktkuvvduBowbak/gFwx6pF9ehFdzXyU
	 0fT7UrV/BPGe1/aZP4fTZOrLy/CLUc6KaS4v1HpyDQ76nSliPZUnzu4quvaWUaPpZEg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C23951F000DD;
	Mon, 21 Dec 2026 00:35:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813303;
	bh=FPwuFhyQ4aSIQEuoiQ3ql388emffbqC9QWJTCw0hPjU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=QVbZYFUluMemG2lT94zNLPpB72E1b9vHP0rVkyWCsozZ/7Fqtn81HBBQHVleozBfi
	 YJY48PWs/kCSXR1e3VRN1NQobHxpCUOHTnfobXWzjEfYrknVX7qfRxJexwyE5OX+UV
	 kLoImm7YpKFNlEcOB2MG8Qu1Kgpo+8KySXWJTLzudKK7UB2D4dRW4DOOclwO9+TLV9
	 iUqRj1to1oICPrefJsSM4AI2y3QgXMcenJycM6VmmjCOvsCOFu7/0BLjbj/x1e3grV
	 OtXrjqXPiqa5G5GQmpyu50lmL+qH+GHAAeKbyy59n6b5Am2f3lqZBj34+c4wX2bLny
	 YHUZGmYEMZ7Eg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 52E3055E5D;
	Mon, 21 Dec 2026 00:35:02 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH v3 0/4] mfd: regulator: Add Samsung S2MPB02 companion PMIC
 support
Date: Mon, 21 Dec 2026 00:35:01 +0000
Message-Id: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WPMW7DMAxFr2JorgqKlq0kU+8RZJAo2lERx6lkG
 y0C372M06FTOz7g8/3PuyqcExd1qO4q85JKGq8C9Uul6OyvPesUhRUCtgYRdOZ+vvhpzLrgcAu
 A2oBlAjIthE7J3S1zlz435/H05DKHd6bpIfpJZP6YpWx6xlTwhTWNw5CmQwWEgRw71+28ldYmt
 tHXzoPdCXXsYrSB0aqH/ZyKjPnaHljMJvtj62I06MY0+xqA923n3/rBp8urVG+2Bf81oBiIaif
 3gBTsb8O6rt+4JIHsUgEAAA==
X-Change-ID: 20261220-regulator-s2mpb02-104ec0c160bf
To: krzk+dt@kernel.org, andre.draszik@linaro.org, conor+dt@kernel.org, 
 lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
 linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797813301; l=2156;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=TN9n4GfLQOu19eqIzFh6YwYAeAwy54k25zs593bam4k=;
 b=y799L+qOfMleQtq8NiPkTyxZOGiPnTxkol67/S53QbSu4D3OMvr6XW4qX1r05BD0UgzSTlzBu
 6jT8G55pHZlCVfVCMvOh2gBsn/igEJCsnPemH7hqiWRhl48HL0xIJP9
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

 .../devicetree/bindings/mfd/samsung,s2mpb02.yaml   | 113 +++++++++++
 drivers/mfd/Kconfig                                |   2 +-
 drivers/mfd/sec-common.c                           |  16 ++
 drivers/mfd/sec-i2c.c                              |  11 ++
 drivers/mfd/sec-irq.c                              |   1 +
 drivers/regulator/Kconfig                          |  11 ++
 drivers/regulator/Makefile                         |   1 +
 drivers/regulator/s2mpb02-regulator.c              | 211 +++++++++++++++++++++
 include/linux/mfd/samsung/core.h                   |   1 +
 9 files changed, 366 insertions(+), 1 deletion(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-regulator-s2mpb02-104ec0c160bf

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


