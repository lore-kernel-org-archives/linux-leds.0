Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797947717;
	b=iBL4GXRbGpwYHaNIpcIXYZ0QPylGm8+xsSmhqDRKJKJ+KcNIOSq9fvP/GvZJW0zGN2OR
	 Z2k+5ZiUo4YTuA2AObZWnZxeCGgL1y0JgoNtUj+SIenD5vm1qxtM6xr86M00N0ajmA5rM
	 gBP9ImMOKbsGJN8GJ5larHziq2svEMZe7PAu6wN5W6pgbOyTSsGD/89yd5zAyDt1K1zDo
	 jTtL1af1a99fk85tVh4Px/iYHkGqQN3ywsoouIinhm0brru/dlhQDmEQd+V5GAQipRJPG
	 YKLFI6B7uyOTMQ9WYMJ5puq8DeVOrAy9WesxoMzjzFiqME6NV4mYaj0MjLkNaoq7MHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947717;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=YxwjTAOu2WKP+sseQaBGJ7VsUKCWvR1Dv2GNPKsAEiQ=;
	b=JuhIJ5ZFVy9PY+CEFIbqMMM3R3GOt3zZITq5Y4pnLTPOTQYfXXEqdNqhsM+nb/UrSXr7
	 Ti3MLXSMYK9s9wOkVWrnL1hll802hHmuywkvSTxO9a8vG2EIZ/GoL2knHsD1ODv1mYIAl
	 M8aNRM7NVZOPh7Vk3AO9PRClLLIPhgDXvZc/c8KqizqMjiAK8rVjrEcqn7OGpT1/slTGm
	 DhZjYpvCLfbGg/CNNLzcjRdHQexz/fipu/ZlnC4pH/KOWX2uvyGqHvHGQZFzQqOm2rStO
	 TAVDFDvGk9BBNj0IvUR+T3QdgVZBsj5HrhK2Rmrz+8gg2/MI9hN8tkOAVZhKpN0iBUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7rXfrsh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4437606A31A;
	Tue, 22 Dec 2026 13:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7rXfrsh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797947716;
	b=p3n24a0bXGCdAVrRP4wkb29Tup+0mf8Z5gdLKoLFnznMQdzTGLyfvri+83QtiPU70Rst
	 3mtJGiLPm+1xRlCo9bPxHWqosYciukREsIfMF/nU4qaNMNFvFNkO7hQucm6M0mx7zozvV
	 sw9JM+8cIKWJ55/A205vfINU0EfDZiwmp2l8/L+3Qp8EW3OCK8OSAXPyCJ69jn1WONEIg
	 o68J8v6itXaK5hjGNa+QEMpVJ8nEsDxj1uaKluIbN39kqH0e8jkQ2a3GJAef1eKyq72Pv
	 O945D6vfWLfGji1n2zcKV+L6USbryQi4m0wi6kdEXs/subGlys5Rqxd9/wZwT9DXB9A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797947716;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=YxwjTAOu2WKP+sseQaBGJ7VsUKCWvR1Dv2GNPKsAEiQ=;
	b=s/oUxsnzVXPhqaUTIgbHU66H/H3tm0/QRVjKnMF+/tWjNthFIqxXS3F0AxT/XfvgmAU4
	 QRsKw4keM89a6TTx09YNOVKFYepRTtX0NBjT1pJJsparDC+zVVNzrbF0TGdmlEfX3FrBO
	 rE7lBSwehBW0xE5JGOGZK+duwGajA1mgrqzfoA2EsUwbr/hhjVSgd3OnXnFCaabdYeXFK
	 skC7esitfU0oZOtAWcDN9TF6nMRo1XsK7z1K/XWR/gY51H22SS9AoqL7+uAlYVVD2KXCw
	 Nms+Kyr4cHp/Cbq3zB6cuwrWKezfwm+bvck0/vx7Ojf4Un3uiZxxi8vr8wHALoo6Hfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 012AA1F000DA;
	Tue, 22 Dec 2026 13:55:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797947716;
	bh=YxwjTAOu2WKP+sseQaBGJ7VsUKCWvR1Dv2GNPKsAEiQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=L7rXfrshmg+PDlgN13u3eFp/JvTjtd12XttIaiMlSV75SPGEiQLyK3j2AtMvzDIrK
	 6cfupqyS274yIYFAIbmqvBs5/rqP6Fc1eZ/ThKj7q3OlRlGYsA/ZrEUfJI/G1GIgw+
	 23CmLmeoA41cBSBVnbGmgBM6zcwcz52dIM51w/svlYMcit+AHsWAg8XxHsVHJNKWo2
	 zVIpAgQ8d5DxoVpa07PGNXjIQ4Cp5Mc8UDRr6sHMyTk7IrIMYjQAcOq8bjzO5jNWHp
	 lTQy1379QrNqVk/aso/NaOhxQVZ3qF3+DsEvddjvJbpQ11PLq8UlEK1lC+aAKVDuGf
	 qdxavFoiz4gtQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 56EA85681E;
	Tue, 22 Dec 2026 13:55:15 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Subject: [PATCH v3 0/4] Add support for PMI8950 2-channel SPMI flash LED
Date: Tue, 22 Dec 2026 14:54:53 +0100
Message-Id: <20261222-pmi8950-flash-led-v3-0-c7502f8772c5@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XOQQ7CIBAF0Ks0rMUARdq68h7GBdCpxbTQQCWap
 ncX6sbERJd/8uflLyiANxDQsViQh2iCcTaFclcg3Ut7BWzalBEjTFDGKJ5GUzcHgrtBhh4P0GK
 uoYIOhCSKovQ3eejMYzPPl3cOd3UDPWcoN5QMgJWXVvf59EXmTm/C7PxzGxZptn5tiBQTzCslS
 s4l1A07Td7Nzu5HQHlDZH8FlgRSAsiKE2BKfArrur4AbB5SrCoBAAA=
X-Change-ID: 20261221-pmi8950-flash-led-4ce7efe6a0b1
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fenglin Wu <quic_fenglinw@quicinc.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797947713; l=5062;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=3iSfJa0L27CP9YfNsub2QX9fvAAPxGPh0jIUj+NyavI=;
 b=k5BjrND0pnrdyS+PLxQZyw1pErjbMv95vU//A5VjyIyHWB9eVA9PCb2GI/SWWv6I6fGMj0yaI
 bXU/0kef9UwBVM6yK2ISo5/cYXUbN0gPJLJmlBdORUji1duYqnw0Z8X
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
Changes in v3:
- core: restore managed devm_mutex_init(),
  devm_led_classdev_flash_register_ext(), and devm_add_action_or_reset()
  for hardware shutdown and v4l2_flash_release() to guarantee LIFO
  teardown without a manual .remove callback or v4l2_flash tracking
  array; hold flash_data->lock across entire MVFLASH callbacks, reject
  all post-shutdown register accesses with -ESHUTDOWN (returning state
  false from strobe_get), and clear per-LED enabled and
  current_in_use_ma accounting on shutdown.
- core: explicitly document all intentional behavioral improvements in
  patch 2's commit message.
- pmi8950: narrow FLASH_2CH_STROBE_MASK to preserve PMIC OTP trigger
  bits [1:0]; track sw_strobe_mask separately from torch_chan_mask and
  hw_strobe_mask for strict 3-mode mutual exclusion and guard
  reset_timeout() against active HW strobe; deassert strobe bits before
  asserting them to force a rising edge on SW re-strobe; track
  active_timer_reg and return -EBUSY when a sibling channel requests a
  different shared safety timer; serialize fault_get() with
  flash_data->lock and -ESHUTDOWN and switch SEC_ACCESS + LED_TORCH
  writes to const regmap_multi_reg_write(); always invoke torch_reg_set
  on torch enable, disable ENABLE_CTRL_REG before LED_TORCH_REG on last
  torch off, and clear software masks whenever ENABLE_CTRL_REG is
  zeroed; guard timeout_ms and chan_ua against u32 underflow and
  validate DT lower bounds in qcom_flash_parse_led_dt().
- Link to v2: https://patch.msgid.link/20261221-pmi8950-flash-led-v2-0-03eea740e2b6@proton.me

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
 drivers/leds/flash/leds-qcom-flash.c               | 1454 ++++++++++++++++----
 4 files changed, 1278 insertions(+), 268 deletions(-)
---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261221-pmi8950-flash-led-4ce7efe6a0b1

Best regards,
--  
Devon Openheim <devopenm@proton.me>


