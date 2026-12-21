Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854099;
	b=nUWfvrXBWVDPycJdW3YOxkCGnXLAY0eEd+8Aap5jpWK68kTHdpwhP1L0ffii8oGXCgWS
	 LeQo+ewPZrNdnyFSjGimHTuDBsYYfkhFY1BqTpeM1aN2Xmle+PkFsVk3/BaqByozVZGtx
	 BAu9hV/sbPkAEbLmy9eYOvsVXSMlLjZppP9QJM1zOS5q7C3ZTCXYIPNG2ie0QE+igLiyZ
	 1QgZV9HqKonqyd+N1ELWLlrTnBWbsjGDqnCbsfbfQE2ugPpJ4NBNsEpyErittoDgfGqrN
	 4uooLLEp46O+hFcKy39SutJkVfsnSlyljIqefZT6mY2IEFm6owsNqZCdvaVfpDXci6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854099;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wl6Xhem+qDQuJF7S9PO33ITb2fEoeHHI9VTY8oTjoxc=;
	b=3QXbaHeLpWcvKhRtzgaZMyJzpay05KDpOucZcTtWRSzU59vq1EpYTZPziyJYY2kmBC19
	 1iKU0YmrdC2U7Bklv7ZklZ+xorWjlREU1nyrm0q207XeSgB73zy73YqJ1tZ6XkoA/URp3
	 U6jTdoqCFTZjBfpgWvBBRnu1oVuLiIVq7l97BQW70Q9PP5hFWzCjS2CO7cn2hVzQHl/9/
	 jAO5cjFngA1A1yKiA3PxO8we8KePe14Z1KwF6QC2yXanjD4+PnPCGQoE1hLNT8yvXZDxr
	 0fdIi6IKZMcmcTK8bb6OeWsQJFRAZKBPdWrnqch5bR/4PJiFKyxXjNgaBNz8cPaa3CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ehhhgiN8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A2F606A31A;
	Mon, 21 Dec 2026 11:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ehhhgiN8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F14E1F000DA;
	Mon, 21 Dec 2026 11:54:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797854098;
	bh=Wl6Xhem+qDQuJF7S9PO33ITb2fEoeHHI9VTY8oTjoxc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ehhhgiN8BzDx9pnyd+Oe7At5zV9CZ1pIjqTs3jlSRPJUmQTGQtv0tCiHhFDAAj1bj
	 4ATvTGKUVFi+D2t/CO4v7D9sFDQgt9sBojRWAYwRYfqFRonyjgaQeMKkuhI//vbZqp
	 VrssRots4z6EHu9esX11wu/Sz/rpxOK01k0BkB2rREIi9NskAwL9ks6Vs29/l87W7h
	 5r7swg/yzH2VGiXv7y35zkMKCcfBTd9QV8xSsHYqbDpEjM7HhRwoGoY1GoJ9qEZ6dJ
	 K93g5364iOHad44WcB7HdZhr4TmDQM2RzxGadTKm1m6GWlhR+1r43AfRb1a6x+i4mg
	 RDaztT06zwdow==
Message-ID: <sashiko-outbox-281584@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] leds: flash: leds-qcom-flash: Add support for
 PMI8950 flash LED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261221-pmi8950-flash-led-v2-3-03eea740e2b6@proton.me>
References: <20261221-pmi8950-flash-led-v2-0-03eea740e2b6@proton.me>
 <20261221-pmi8950-flash-led-v2-3-03eea740e2b6@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 11:54:58 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] leds: qcom-flash: missing SW and HW strobe mutual exclusion
  on 2ch
- [Medium] leds: qcom-flash: qcom_flash_2ch_reset_timeout() wipes armed
  external strobe
- [Medium] leds: qcom-flash: qcom_flash_2ch_strobe_set() skips
  deasserting strobe bits
- [Medium] leds: qcom-flash: qcom_flash_2ch_program_flash() clobbers
  shared safety timer
- [Medium] leds: qcom-flash: regmap errors desync 2ch torch_chan_mask
  from hardware
- [Medium] leds: qcom-flash: unlocked qcom_flash_2ch_fault_get() breaks
  SEC_ACCESS unlock
- [Medium] leds: qcom-flash: 2ch strobe clear wipes bits [1:0] without
  restoring them
- [Low] leds: qcom-flash: u32 underflow in 2ch timer/torch math on
  sub-step DT limits
--

commit 03554da7c76a6e5155cf1676af37127dce2e2add
Author: Devon Openheim <devopenm@proton.me>

leds: flash: leds-qcom-flash: Add support for PMI8950 flash LED

This commit adds support for the 2-channel PMI8950 SPMI flash LED
controller (PERPH_TYPE 0x18, PERPH_SUBTYPE 0x01) in leds-qcom-flash,
including flash, torch, and optional V4L2 external strobe operations.

> diff --git a/drivers/leds/flash/leds-qcom-flash.c b/drivers/leds/flash/le=
ds-qcom-flash.c
> index 3e6580c1ae065..bb13b5db951da 100644
> --- a/drivers/leds/flash/leds-qcom-flash.c
> +++ b/drivers/leds/flash/leds-qcom-flash.c
> @@ -22,10 +22,55 @@
[ ... ]
> +#define FLASH_2CH_STROBE_CTRL_REG	0x47
> +#define FLASH_2CH_STROBE_LED0		BIT(7)
> +#define FLASH_2CH_STROBE_LED1		BIT(6)
> +#define FLASH_2CH_STROBE_HW		BIT(2)
> +#define FLASH_2CH_STROBE_MASK		(GENMASK(7, 6) | GENMASK(2, 0))

[Severity: Medium]
Should FLASH_2CH_STROBE_MASK clear bits [1:0] when nothing in the 2ch
backend restores them?

qcom_flash_2ch_init(), qcom_flash_2ch_reset_timeout(), and
qcom_flash_2ch_force_off() all zero FLASH_2CH_STROBE_MASK, overwriting
the PMIC OTP defaults for bits [1:0], while
qcom_flash_2ch_external_strobe_set() only sets FLASH_2CH_STROBE_HW
(BIT(2)).  In set_flash_strobe(), Qualcomm PMIC flash controllers use
bits [1:0] for trigger type and active-high polarity (BIT(0) =3D 1), so
leaving them cleared can prevent active-high external strobes from
triggering or misfire an idle-low strobe line.

[ ... ]

> @@ -691,6 +745,649 @@ static const struct qcom_flash_hw_ops qcom_mvflash_=
ops =3D {
[ ... ]
> +static int qcom_flash_2ch_reset_timeout(struct qcom_flash_data *flash_da=
ta)
> +{
> +	int i, rc;
> +
> +	rc =3D regmap_update_bits(flash_data->regmap,
> +				flash_data->reg_base + FLASH_2CH_STROBE_CTRL_REG,
> +				FLASH_2CH_STROBE_MASK, 0);
> +	if (rc)
> +		return rc;
> +
> +	rc =3D regmap_update_bits(flash_data->regmap,
> +				flash_data->reg_base + FLASH_2CH_ENABLE_CTRL_REG,
> +				FLASH_2CH_ENABLE_MASK, 0);
> +	if (rc)
> +		return rc;
> +
> +	flash_data->chan_en_bits =3D 0;
> +	flash_data->hw_strobe_mask =3D 0;
> +	for (i =3D 0; i < flash_data->leds_count; i++)
> +		flash_data->leds[i].enabled =3D false;
> +
> +	return 0;
> +}

[Severity: Medium]
Can qcom_flash_2ch_reset_timeout() silently disarm a sibling LED that is
still armed for V4L2 external hardware strobe?

If led0 is armed in external strobe mode and a pulse hits the hardware
safety timer (FLASH_2CH_STS_TIMEDOUT set, FLASH_2CH_STS_ANY_ON clear), a
later qcom_flash_2ch_torch_set() or qcom_flash_2ch_program_flash() on
led1 calls qcom_flash_2ch_reset_timeout() without checking
flash_data->hw_strobe_mask.  This clears FLASH_2CH_STROBE_HW,
ENABLE_CTRL_REG, and hw_strobe_mask while V4L2 still considers led0
armed, and lets torch mode proceed instead of returning -EBUSY.

[ ... ]

> +	timeout_ms =3D clamp_t(u32, led->flash_timeout_ms,
> +			     FLASH_TIMER_STEP_MS, led->max_timeout_ms);
> +	timer_reg =3D min_t(u8, (timeout_ms - FLASH_TIMER_STEP_MS) / FLASH_TIME=
R_STEP_MS,
> +			  FLASH_2CH_SAFETY_TIMER_MASK);

[Severity: Low]
Can (timeout_ms - FLASH_TIMER_STEP_MS) underflow when a Device Tree sets
flash-max-timeout-us below 10000 us?

qcom_flash_parse_led_dt() does not enforce a lower bound on
flash-max-timeout-us, so led->max_timeout_ms can be less than
FLASH_TIMER_STEP_MS (10 ms).  clamp_t() then returns led->max_timeout_ms,
the u32 subtraction underflows, and min_t(u8, ...) clamps the truncated
quotient to 0x7f (1280 ms maximum safety timer) instead of 10 ms.

A similar inverted clamp_t() exists in qcom_flash_2ch_torch_set() when
led-max-microamp is below FLASH_IRES_UA * led->chan_count, underflowing
chan_ua - FLASH_IRES_UA in DIV_ROUND_CLOSEST().

> +
> +	rc =3D regmap_update_bits(flash_data->regmap,
> +				flash_data->reg_base + FLASH_2CH_SAFETY_TIMER_REG,
> +				FLASH_2CH_SAFETY_TIMER_MASK, timer_reg);

[Severity: Medium]
Can this overwrite the shared safety timer while a sibling channel is
actively strobing?

PMI8950 has only one FLASH_2CH_SAFETY_TIMER_REG for both channels, and
qcom_flash_2ch_program_flash() writes led->flash_timeout_ms without
checking whether another channel is active in flash_data->chan_en_bits.
Starting a strobe on led1 while led0 is strobing alters led0's active
timeout and can exceed led0's max_timeout_ms limit.

[ ... ]

> +	if (flash_data->torch_chan_mask) {
> +		rc =3D -EBUSY;
> +		goto unlock;
> +	}

[Severity: Medium]
Should qcom_flash_2ch_strobe_set() and
qcom_flash_2ch_external_strobe_set() enforce mutual exclusion between
software strobe and hardware external strobe?

FLASH_2CH_STROBE_HW is a single module-wide bit shared by both channels.
If led0 is armed in external strobe mode and led1 enables software
strobe, qcom_flash_2ch_strobe_set() leaves FLASH_2CH_STROBE_HW set while
latching ENABLE_LED1 and STROBE_LED1; led1 fails to software-strobe, and
later disabling led0's external strobe clears FLASH_2CH_STROBE_HW without
clearing STROBE_LED1, unexpectedly firing led1.

Conversely, qcom_flash_2ch_external_strobe_set() does not reject active
software-strobed channels and sets FLASH_2CH_STROBE_HW mid-flash, while
mixing both modes on the same LED leaves STROBE_LEDx latched after
external strobe disable.

[ ... ]

> +	rc =3D regmap_update_bits(flash_data->regmap,
> +				flash_data->reg_base + FLASH_2CH_ENABLE_CTRL_REG,
> +				FLASH_2CH_ENABLE_MASK, en_val);
> +	if (rc)
> +		goto unlock;
> +
> +	strobe_mask =3D strobe_bits |
> +		      (flash_data->hw_strobe_mask ? 0 : FLASH_2CH_STROBE_HW);
> +	rc =3D regmap_update_bits(flash_data->regmap,
> +				flash_data->reg_base + FLASH_2CH_STROBE_CTRL_REG,
> +				strobe_mask, strobe_bits);

[Severity: Medium]
Does qcom_flash_2ch_strobe_set() become a silent no-op when re-strobing a
channel whose enable and strobe bits are still set in hardware?

qcom_flash_2ch_program_flash() only resets the strobe bits when
FLASH_2CH_STS_TIMEDOUT is set and FLASH_2CH_STS_ANY_ON is clear.  If led0
times out while led1 is still ON (or is re-strobed without an intervening
disable), ENABLE_LED0 and STROBE_LED0 remain 1, so regmap_update_bits()
sees no bit change, skips the SPMI write, and returns 0 without
retriggering the flash.  Deasserting strobe_bits before reasserting them
(as qcom_mvflash_strobe_set() does) would ensure a rising edge.

[ ... ]

> +static int qcom_flash_2ch_fault_get(struct qcom_flash_led *led, u32 *fau=
lt)
> +{
> +	struct qcom_flash_data *flash_data =3D led->flash_data;
> +	u8 timeout_bits =3D qcom_flash_2ch_timeout_bits(qcom_flash_2ch_chan_mas=
k(led));
> +	u32 status;
> +	int rc;
> +
> +	rc =3D regmap_read(flash_data->regmap,
> +			 flash_data->reg_base + FLASH_2CH_STATUS_REG, &status);
> +	if (rc)
> +		return rc;
> +
> +	*fault =3D (status & timeout_bits) ? LED_FAULT_TIMEOUT : 0;
> +	return 0;
> +}

[Severity: Medium]
Can an unlocked read in qcom_flash_2ch_fault_get() break the SEC_ACCESS
unlock sequence in qcom_flash_2ch_torch_reg_set()?

qcom_flash_2ch_torch_reg_set() relies on flash_data->lock to keep its
SEC_ACCESS unlock and LED_TORCH writes back-to-back, but
qcom_flash_2ch_fault_get() reads FLASH_2CH_STATUS_REG without holding
flash_data->lock and is reachable by any local user via the
world-readable flash_fault sysfs attribute:

CPU0                              CPU1
qcom_flash_2ch_torch_set()
  mutex_lock(&flash_data->lock)
  qcom_flash_2ch_torch_reg_set()
    regmap_write(SEC_ACCESS, 0xa5)
                                  flash_fault_show()
                                    qcom_flash_2ch_fault_get()
                                      regmap_read(STATUS_REG)
    regmap_write(LED_TORCH, ...)  <-- silently ignored by PMIC

Any intervening access to the peripheral consumes the SEC_ACCESS unlock,
so the LED_TORCH write is dropped while returning 0, leaving torch mode
stuck and desynchronized from flash_data->torch_chan_mask.  Holding
flash_data->lock in qcom_flash_2ch_fault_get() (and using
regmap_multi_reg_write() in qcom_flash_2ch_torch_reg_set()) would close
this race.

[ ... ]

> +		if (!new_torch) {
> +			rc =3D qcom_flash_2ch_torch_reg_set(flash_data, false);
> +			if (rc)
> +				goto unlock;
> +
> +			rc =3D regmap_update_bits(flash_data->regmap,
> +						flash_data->reg_base + FLASH_2CH_ENABLE_CTRL_REG,
> +						FLASH_2CH_ENABLE_MASK, 0);
> +			if (rc)
> +				goto unlock;
> +		}
> +
> +		flash_data->torch_chan_mask =3D new_torch;
> +		led->enabled =3D false;
> +		goto unlock;

[Severity: Medium]
Can a regmap failure here desynchronize flash_data->torch_chan_mask from
the hardware?

When turning off the last torch channel, qcom_flash_2ch_torch_reg_set()
disables LED_TORCH_REG before FLASH_2CH_ENABLE_CTRL_REG is cleared.  If
clearing ENABLE_CTRL_REG fails, torch_chan_mask remains non-zero, so the
next torch enable sees torch_chan_mask !=3D 0 and skips re-enabling
LED_TORCH_REG while returning 0.

Similarly, if the second write in qcom_flash_2ch_clear_status() fails
after zeroing ENABLE_CTRL_REG, an active sibling torch is extinguished in
hardware while torch_chan_mask still marks it enabled and blocks flash
mode with -EBUSY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-pmi8950-fl=
ash-led-v2-0-03eea740e2b6@proton.me?part=3D3
