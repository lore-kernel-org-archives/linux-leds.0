Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797849254;
	b=VvpGzp2dBfgjYMWZCiRbfnIGdUYEun2rxNyYI+4Li+xM8jfaXD7p5eWScP+FmPpVDdzi
	 jJJk3Ca7XZXGQmrkMGgEEPHkkLssvNzukt4u/cZ7tJ29tzQMoQ/M/ud6/kh26PyYylvCN
	 +qnnMfDRaP/IUSbdFBPx4E4vwxW4Awb1OG4sKQIkYu7GIR1oeaH2nsdE02sfcz8PNl+3P
	 AATUGNUzbIr0RXC4qjhMUZ/6F+vqi1RRNJOozped7kfEjThzGmpkt+ibh3Nq34rOQ9/cU
	 DImB58EXq7Ul9iTymgRbxhT6i1efzM7mFey5kx/pGgvkB3fZ70SE3obwixnfZVhiIEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849254;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=k5IrLd9t+jpBCLUqxgAfQFbwl/XCn6LhqB35pIWkayE=;
	b=2OHzIZUf2J28RoboJtSC9llmmcYYT2FghMTzfaCMi0zdeHD0YQejY9PkgF1hT5ZuaKO1
	 x+5GrY64kQzckjGyCmUh+E2mHAclthVbA5zaOex5cQ/EVdlE++L9T54RYLo8q0D0qShBN
	 FJ0+uJbDa04oX9i5G5ELQcYfyBLC+TiC9cqMPXCFTfUQHv1UVUy9yRQ6cYuE7Uh/lOLHZ
	 184NJ6evkkU9U9j4vO1qR3zsWwd80HwrsOeaARvzz7pdP/MZuvAABJnHHdphDFwbSqQ6C
	 iLqUYWbCK3j0q2MTa4KcTAc/X0NeZjJWy5zUJuSMwE4yUJt1Lh3WgW7UFjEJko2z+NQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKgDAFKq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFFE3606A31A;
	Mon, 21 Dec 2026 10:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKgDAFKq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797849254;
	b=BovWWqzG8Zr9h22Dy03EyiUIvN40lXa2f76Qbeosj1UvXQ8nCL3n+/q9yw0PGZSzFolo
	 oLRL8dCQpHKoUTXzzjEOfreFzenvcO8gYAH60GoXPHw+2MWMyeZ5hyKbRAbZ329JS4leO
	 Qy5+YMSIwl1xtk9GG3YAfk2f6cOGzOy1qqU40vUvFqmrbLzhjWVLpog6LEXtAMp+J/DB1
	 KRD9S7h5nuMVBjZ/w+zpm0sk8KUHYNNUNHkJ566TNgzCPPta6P6t4aMkNf/L4fnzeos0D
	 LzoyRcd2cGnBAtKH02EZfvwXIQtlDHi+Wmf8NcIEUjC8pWJyWFN0bCqhUiHguvgbpCQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797849254;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=k5IrLd9t+jpBCLUqxgAfQFbwl/XCn6LhqB35pIWkayE=;
	b=lMlDv5HYJDsLoKiT8es4UNbBzhtju7lMefPJSNrYuq4dPGCfpbF4HyyW5ViJ/MCDodPR
	 GSm9jjcwgCs6Xlj24YKW8vXmvgto0UZbPC7TUrx8xv8uGJIYVyYR6rK/n7xLVm9Tc/GLS
	 MNX2979IGVypexP3V4I0yf8FxsNNhnztuDJ1qW2wTCx6etX5/njZeWOnMpJyJ6GWp0ueX
	 8T/7UMMBLZVqTBUgb0nIRQh0NnTj45lg/7gGvNbcahT3eBJQH9pZbVVYgUhbz2jzBgdbE
	 0weEaD0v/5+s+rtHbedLFtiFc+5S9/Z+hFPh3Lpw6pGTvxUTsGa6nvJXUmYFC5Qxo5w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E6D751F000DC;
	Mon, 21 Dec 2026 10:34:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849254;
	bh=k5IrLd9t+jpBCLUqxgAfQFbwl/XCn6LhqB35pIWkayE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=BKgDAFKqg7rcPYBZPqMdVdH4uV6p5yMlDKA3AuF95J0MvfE4qo9GBQqALdP1PeqSz
	 Pi6TG+gLeOnTSC59VXgst2g+rdSXyEm+quNhdZX3mtYobBTxPy+shljwBOnQkHk7GI
	 k9xxA3wrrqUvCDvBwIiKzY8jr7gSGxg54E21X9Ouia3bpREn4BoHLhhvPDiXaq1I37
	 KGOGW3R3R8/fKuF5hzu4RGwIxH9HrEZbwi2oWME6O+oj4kvoKuLFIMUhQESWLX4Y8O
	 Ys8wkJBClKX6TZiyonDiG4mTl2VrSQD7UlaRJi4MRl8RFxT0aVKk+o8A522BlyzyEA
	 1DZNgUDHxIGXg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 64CEF56194;
	Mon, 21 Dec 2026 10:34:13 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Subject: [PATCH 0/4] Add support for PMI8950 2-channel SPMI flash LED
Date: Mon, 21 Dec 2026 11:34:11 +0100
Message-Id: <20261221-pmi8950-flash-led-v1-0-47b6344ae892@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WMSw7CMAwFr1J5jaUkgvK5CurCSR1iVEIVA0Kqe
 ncSWLKcpzezgHIRVjh1CxR+ico9V7CbDkKifGGUsTI443rrnMX5JofjzmCcSBNOPOI28J4j92S
 8herNhaO8v83z8GN9+iuHRwu1hydl9IVySG36S8K6fgCEf2eemQAAAA==
X-Change-ID: 20261221-pmi8950-flash-led-4ce7efe6a0b1
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fenglin Wu <quic_fenglinw@quicinc.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797849251; l=2181;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=MPISiaFWE+nNGsmX7l//Z38fRPIb0t7xF0yoZ4no9Ew=;
 b=GchGBfGE4tp7V3oZ9JgdEQW4HX90hwS6CVHPxYcybB72/oP7qp8bPu5oJ6go0aPJSvbJp/5cj
 Kmh+gif9e3ADtt9QPWSz8rswP0FYjE8Y+fBhLyndHn/u5Fsa3Pf9YDo
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me

This series adds support for the older 2-channel SPMI flash LED
controller found on Qualcomm PMI8950 PMICs (register block at 0xd300),
reusing the existing qcom-flash driver via a small hardware operations
table so MVFLASH support remains unchanged.

Patch overview:
1. Document the qcom,pmi8950-flash-led compatible in the existing
   qcom,spmi-flash-led DT binding.
2. Introduce a qcom_flash_hw_ops vtable in leds-qcom-flash for the
   existing MVFLASH implementation.
3. Add the PMI8950 2-channel flash/torch/external-strobe backend,
   including reaping timed-out flash strobes before enabling torch mode
   so subsequent torch requests do not get stuck returning -EBUSY.
4. Add the disabled-by-default pmi8950_flash node at 0xd300 to
   pmi8950.dtsi.

Board-level enablement for Motorola Moto G5S (montana) is kept separate
because its devicetree series is still under review.

Tested on Motorola Moto G5S (MSM8937 + PMI8950) running 7.4.0:
- Both torch channels (white:flash and white:flash-1) verified at low
  current (~25 mA) with regmap verification on 0-03 (0xd310/0xd342/
  0xd343/0xd346/0xd347/0xd3e4).
- Short flash strobe (250 mA, 100 ms safety timer) verified; hardware
  safety timer expires cleanly (flash-timeout-exceeded).
- Phosh Flashlight toggle via feedbackd verified on hardware.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
Devon Openheim (4):
      dt-bindings: leds: qcom,spmi-flash-led: Document PMI8950 flash LED
      leds: flash: leds-qcom-flash: Introduce hardware operations structure
      leds: flash: leds-qcom-flash: Add support for PMI8950 flash LED
      arm64: dts: qcom: pmi8950: Add flash LED node

 .../bindings/leds/qcom,spmi-flash-led.yaml         |  15 +-
 arch/arm64/boot/dts/qcom/pmi8950.dtsi              |   7 +
 drivers/leds/flash/Kconfig                         |   2 +-
 drivers/leds/flash/leds-qcom-flash.c               | 903 ++++++++++++++++++---
 4 files changed, 823 insertions(+), 104 deletions(-)
---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261221-pmi8950-flash-led-4ce7efe6a0b1

Best regards,
--  
Devon Openheim <devopenm@proton.me>


