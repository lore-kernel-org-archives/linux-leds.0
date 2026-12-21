Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797853183;
	b=W7XsC8oBCDTxS6X9MG20PZ3oS7WagBy3ObB1UFsPw0Q3w4dCjJauVVWaaPU8l0ITOvie
	 quAmBU0sBHiJsdhyr5Lnn2n17ujHbGQ3Uu7RqU/qZF+MyMJGHVxIhuWt/aG5T3LxROadl
	 p5/FECDsIJGwEXYU0ZZnK8Y+xZ5lS3OZA7qzZgAlNZIKImH6WY7Ug8waWvaRjGMAclZve
	 cewfNuzSezKdI27qu1YZv3ZPtoyXS9Xe+CdmGyhvzZOPOZjvmcXMvr0/gsdpGzwq5lDr/
	 98zrkbJQvUc5EVK+viaaQrJwhRA5wvbhCQaQEaGYZ93LPlJdm2jPI+ixl+t+2N1DT+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853183;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=OQASFghQNTTtGGP/X0w8e92DFfQ5GJ/LQ9M3ZmnvC9I=;
	b=PT5+qvVjE+YYJvrJ6IA6UGDPbS6L7sCb0HaSTfan/8Kl9JiZ1Kcr082U9myYnuxJLxF6
	 KYTWZo56FOOtWzL/hEUA5A4SjDzEFxfImwk/CwOmE7eVtRQ7tbjI/Fd4OFySO3Qv2DG5U
	 eBO7XUvVMyANNxne8f3XacZkDSJYRwVbcrCoCZINN0J+RSmj0fJ/18q2GFRqNm/3JL6+H
	 ZRdViHvQ7wmft80mMWYplaWAhESaOut4EIuYDtHykr7206kO5+SEYN1GufqwW67TU0r/X
	 qU0mIlNROEPCM45exqtq14SZpYUsYZv6J51SEYVYpcs+8Eqk3GLWg3mAMpsn2FFWRQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JGn9ww9f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 701AC606A31A;
	Mon, 21 Dec 2026 11:39:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JGn9ww9f
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797853183;
	b=N5EBFUUiWZ87jez98NI6Tzl2ICeMneuLiQWxkkYR83as5+fqaJxwEuJkJsy1kTST6ijC
	 g85eh5eZlFKq1lNZsKfS7EAwp/q/s/J7CWAmlnN0fmv6i52qQlPCyq/OrSXZ3zYtmzX34
	 m1iVeYYppQmhGkojso2ndsvJst71ly+EZ78Qn/6GW1hFSYu3GD2Z7pfoZlRYeFSt5bDpt
	 yAQE223Gm1M9XQElg/ev+vv5K6y/GeJzPbQ/c6oNSr4JlrB1yZJ9muSwRDumqwZGRRyV3
	 okrKo6tsISUfGkn4nmOEhItMoozm7cwZdKjBWAEjuCTzMI8gybBYscSRO1U7OUYnt8w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797853183;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=OQASFghQNTTtGGP/X0w8e92DFfQ5GJ/LQ9M3ZmnvC9I=;
	b=0+fc3rCWycohvA4ulzCzjU4bYMf7a26IUOYrvbx1GB3J9kOwAsriA4LBiaqGRC3mr8K3
	 pFJhqPklRe0b1t0ZiuWVFAmI1jf1LYrecBvukK9hvw09ICsfYQ6O9UJKd61XS27O/wArT
	 pc5Bmcwj6AFFPpZIymhRIx4JZYI5jKfT9siJX8tP/Fa2wFWc1dbMtPy1MnUxf/8JblC7h
	 X2Llm3ekjLTgyZGBmiiOhDFyPQuYbnH2AFDzKG5Vh6rHT00MnzH3us4RtvsRTOzaJlVfG
	 gaK0m4iz8mkUsOhykbZ++A8biP/JdXqY2Lz0LsJ9mLV1Y9MrQAX/dKagq2K4fHsUWLQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 958891F000D9;
	Mon, 21 Dec 2026 11:39:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797853183;
	bh=OQASFghQNTTtGGP/X0w8e92DFfQ5GJ/LQ9M3ZmnvC9I=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=JGn9ww9f5xgCiIbjvsu86gJOJASFUOuByybyNBVZpGqtWYVXBqsPBZ9A8dcuy973d
	 xyRnMaLObjprBw6VDChi2HsNUMyVd6mMHJauLuegWpZEQNfRhaOOcsvcBxrzoCJ4TR
	 /6XbPWTFloIWhzN+jdx1XY3nUoxjW6GJ6dYl8GbXM9z7Tu7zUcGudriIo55Tnzu/WX
	 4OU44EfqFRdBp/pCCiYDHRe1/oPBb6Zgfh3vCgCmpQgT8kO6Y/BE3EYLRB5QDA9KH+
	 BZsoyh5Gsy8UNEJxuFZGztxdBXmwzU9vNWh4r0RtzJ0/Rzjrqv2AdOA7fAWKq8whtH
	 bbVp1gWrbthCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EA09C561FC;
	Mon, 21 Dec 2026 11:39:41 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Subject: [PATCH v2 0/4] Add support for PMI8950 2-channel SPMI flash LED
Date: Mon, 21 Dec 2026 12:39:38 +0100
Message-Id: <20261221-pmi8950-flash-led-v2-0-03eea740e2b6@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Oyw7CIBREf6Vh7TWA2Icr/8N0AfRWMC0QqI2m6
 b9b6tLE5ZnMnMxCEkaLiVyKhUScbbLebcAPBdFGujuC7TYmnPKScc4gjLZuzhT6QSYDA3YgNFb
 YYympYmTbhYi9fe3OW/vl9FQP1FMW5YaSCUFF6bTJ0Y8yd4xNk4/v/djMsuvfh5kBBVGp8iSEx
 Lrh1xD95N1xRNKu6/oBdEJyb+gAAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797853179; l=3466;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=IawYs0eFjoEMYu++LmR7qDL4wcuk955cy5S8fVtX2ME=;
 b=0KkBk9a30PeN2I7Ay9059HJZzWvA1/uPxzrIRCU58yQ3ez/UPcIVjrJp4c/6gtu8rjS9EZ8rv
 O13GJC3iwaGD0XLqF9yOOO1PNjR8UiP+7x3Muo07cGep9iN5GVTJjsm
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
Changes in v2:
- dt-bindings: scope PMI8950 led-sources, led-2/led-3 rejection, and
  12.5 mA current limits in an allOf if/then/else block so 3/4-channel
  bindings keep their original constraints.
- core: deduplicate shared MVFLASH setup in qcom_mvflash_setup(), add
  shutting_down guards across all enable paths under flash_data->lock,
  parse all DT children and run hw_ops->init() before registering LED
  and V4L2 devices, unregister LEDs/V4L2 explicitly before shutdown and
  mutex_destroy(), store per-LED limits in microamps, and use
  DIV_ROUND_CLOSEST() for V4L2 intensity conversion.
- pmi8950: read-compare LED_TORCH and write via SEC_ACCESS followed
  immediately by regmap_write(); make LED_OFF/strobe-off/external-off
  no-ops when not active; use DIV_ROUND_CLOSEST() for torch stepping;
  track hw_strobe_mask and clear FLASH_2CH_STROBE_HW only when unused;
  share flash programming helper between strobe_set and
  external_strobe_set; compute controller-wide max_flash_curr_reg;
  reset timeouts only when both channels are off and mask fault bits
  per channel; commit state and roll back ENABLE_CTRL_REG only on
  regmap success/failure.
- Link to v1: https://patch.msgid.link/20261221-pmi8950-flash-led-v1-0-47b6344ae892@proton.me

---
Devon Openheim (4):
      dt-bindings: leds: qcom,spmi-flash-led: Document PMI8950 flash LED
      leds: flash: leds-qcom-flash: Introduce hardware operations structure
      leds: flash: leds-qcom-flash: Add support for PMI8950 flash LED
      arm64: dts: qcom: pmi8950: Add flash LED node

 .../bindings/leds/qcom,spmi-flash-led.yaml         |   83 +-
 arch/arm64/boot/dts/qcom/pmi8950.dtsi              |    7 +
 drivers/leds/flash/Kconfig                         |    2 +-
 drivers/leds/flash/leds-qcom-flash.c               | 1154 +++++++++++++++++---
 4 files changed, 1099 insertions(+), 147 deletions(-)
---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261221-pmi8950-flash-led-4ce7efe6a0b1

Best regards,
--  
Devon Openheim <devopenm@proton.me>


