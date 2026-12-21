Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850291;
	b=ZGpsJ4O/mLpdRPwR1+OPct9gmhvytlt16eQIKtG6ztIqueE9JlYd+/60O5CunLjlJs32
	 1C+PA+l/NxkSFKvRqKORw4bdCboCUPUvOlODNCSQDFXpImLkn7RYaopjmjJgs/AAYK14l
	 xZJdNGQM5DgifYM8UDQJs+KQMIgSIYvLu6Ey/qVg7QpwJ1HkTs1T9p9QBv3rLF1JJ/pEs
	 xnGK+a4A+AHmPVp5U3MG45XQ8idnrbwEzQj8BjcorrwMMd6QHChzQxZ+scM+pn+D7Cpw+
	 apUv9XvIh3DuTqzetwL3h/OWJ10eGeyOX9J6rwNhwgYQ3iRR33Dg4H9iU3a3oww2mLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850291;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8xblztDX+ZXZFQhC7P2FxvwRrhQgGsteG6TsaGAEAM4=;
	b=AY9iDLc+bjaGCJnp2rAaQVUZFfH8ZJ3iY/1dUOXS9UMdh8fxLUZLSGPOqtudgnAwxLaI
	 1TY3sYagIxg5lPwFm0caAgQDxeR4ZrZmuAKHMeuH0RmWvBRcYV2zrt6ESK4wSXSieHApX
	 hDux3hS0HSME1xIcuB8OwZTSMILzFExthbUT7XhJYLOaLl/S7bqcmGiBz14APrVoj5JMR
	 Q7M0e91RmIofZzj8//iAbG88wEPNu+stf1k4nr0RPR4T7JHWt2wfs7AQY7VD8T0URyPQM
	 W08RBedod8d2/jnCDGMjRAjJgEFqmhIgME68lPlUNpiZbOdkyATqtcROxD2Lfyg8aIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFWEH8z3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E86A6606A31A;
	Mon, 21 Dec 2026 10:51:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFWEH8z3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2054C1F000DA;
	Mon, 21 Dec 2026 10:51:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850290;
	bh=8xblztDX+ZXZFQhC7P2FxvwRrhQgGsteG6TsaGAEAM4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TFWEH8z3q3+wZwqEWUPUQZzJcpEA13zUUbH7QX2DYpCv968JH7oV6DWaBUu9lGqdT
	 4bzZussBBVXMk+qwBfl9sVAZLeSNWdcVJx1+pBz9kDyPAWMrxBmWUp69RON5imCs2Y
	 Pke01SNZYfo3Y85dCATIVcVPlhXK35N2V0f3o7h7kqyrf8Gk66WOqWYzDrRMyGVj+/
	 ulHOLDRMnqJS/+EqKR37M0YJFQs6YsUlbp3phyN3wuVSnxy8Ph7K6sBfNZco3OOJPd
	 irLPGlEqctvVfhXZ+sumYs9so3Eu2ygy9kl8MeE7dQ96lw+qsbiDt3MeSjb5kd1pDr
	 H/l0pRFUnQ8pg==
Message-ID: <sashiko-outbox-281504@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] leds: flash: leds-qcom-flash: Add support for
 PMI8950 flash LED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261221-pmi8950-flash-led-v1-3-47b6344ae892@proton.me>
References: <20261221-pmi8950-flash-led-v1-0-47b6344ae892@proton.me>
 <20261221-pmi8950-flash-led-v1-3-47b6344ae892@proton.me>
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
Date: Mon, 21 Dec 2026 10:51:29 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] leds: qcom-flash: LED_OFF in qcom_flash_2ch_torch_set() kills
  active flash
- [High] leds: qcom-flash: 2ch strobe disable returns -EBUSY while torch
  is active
- [High] leds: qcom-flash: incomplete 2ch external strobe setup and
  shared bit clear
- [Medium] leds: qcom-flash: mA truncation breaks 12.5 mA V4L2 probe and
  odd steps
- [Medium] leds: qcom-flash: double floor truncation under-drives V4L2
  PMI8950 torch
- [Medium] leds: qcom-flash: FLASH_2CH_STROBE_HW stays latched in SW
  strobe and torch
- [Medium] leds: qcom-flash: 2ch strobe_set() clobbers shared
  MAX_CURR_REG ceiling
- [Medium] leds: qcom-flash: 2ch timeout reset shuts down active sibling
  flash channel
- [Medium] leds: qcom-flash: missing regmap error rollback and early
  state clear in 2ch
- [Medium] leds: qcom-flash: qcom_flash_2ch_init() runs unlocked after
  registration
- [Medium] leds: qcom-flash: regmap_update_bits() breaks SEC_ACCESS
  unlock sequence
- [Low] leds: qcom-flash: qcom_flash_2ch_fault_get() reports sibling
  channel timeouts
--

commit e0498f2343ca1fe493e2c33f52170864e22c1cb3
Author: Devon Openheim <devopenm@proton.me>

leds: flash: leds-qcom-flash: Add support for PMI8950 flash LED

This patch adds 2-channel PMI8950 flash LED support (subtype 0x01) to
leds-qcom-flash, implementing hardware ops for initialization, flash and
torch control, fault reporting, optional V4L2 external strobe, and
shutdown.

> diff --git a/drivers/leds/flash/leds-qcom-flash.c b/drivers/leds/flash/le=
ds-qcom-flash.c
> index f9027f7269a56..e09c1ed65ddba 100644
> --- a/drivers/leds/flash/leds-qcom-flash.c
> +++ b/drivers/leds/flash/leds-qcom-flash.c

[ ... ]

> @@ -665,6 +713,525 @@ static const struct qcom_flash_hw_ops qcom_mvflash_=
ops =3D {
>  	.shutdown =3D qcom_mvflash_shutdown,
>  };

[ ... ]

> +static int qcom_flash_2ch_torch_reg_set(struct qcom_flash_data *flash_da=
ta, bool enable)
> +{
> +	int rc;
> +
> +	/*
> +	 * LED_TORCH (0xe4) is secure-access protected; SEC_ACCESS (0xd0) must
> +	 * be unlocked with 0xa5 immediately before each write.
> +	 */
> +	rc =3D regmap_write(flash_data->regmap,
> +			  flash_data->reg_base + FLASH_2CH_SEC_ACCESS_REG,
> +			  FLASH_2CH_SEC_ACCESS_UNLOCK);
> +	if (rc)
> +		return rc;
> +
> +	return regmap_update_bits(flash_data->regmap,
> +				  flash_data->reg_base + FLASH_2CH_LED_TORCH_REG,
> +				  FLASH_2CH_TORCH_MASK,
> +				  enable ? FLASH_2CH_TORCH_ENABLE : FLASH_2CH_TORCH_DISABLE);
> +}

[Severity: Medium]
Does calling regmap_update_bits() after writing FLASH_2CH_SEC_ACCESS_REG
break the secure-access unlock sequence?

The parent Qualcomm SPMI PMIC regmap is uncached and has no
.reg_update_bits callback, so regmap_update_bits() always issues an SPMI
read of FLASH_2CH_LED_TORCH_REG before writing and skips the write when
the bits already match.  That inserts a read between unlock and write
(which can clear SEC_ACCESS on SPMI peripherals so the write is ignored)
and leaves SEC_ACCESS unlocked on no-op updates such as init or force_off.

Reading FLASH_2CH_LED_TORCH_REG first, returning early if unchanged, and
then writing SEC_ACCESS immediately before regmap_write() avoids both.

[ ... ]

> +static int qcom_flash_2ch_init(struct device *dev, struct qcom_flash_dat=
a *flash_data)
> +{
> +	u8 clamp_reg =3D min_t(u8, flash_data->torch_clamp, FLASH_2CH_TORCH_MAX=
_LEVEL);
> +	int rc;
> +
> +	/*
> +	 * Ensure strobes and module are disabled and hardware safety timer mode
> +	 * is selected while preserving PMIC OTP headroom, ramp, and VPH droop
> +	 * configuration.
> +	 */
> +	rc =3D regmap_update_bits(flash_data->regmap,
> +				flash_data->reg_base + FLASH_2CH_STROBE_CTRL_REG,
> +				FLASH_2CH_STROBE_MASK, 0);

[Severity: Medium]
Can qcom_flash_2ch_init() race with live LED and V4L2 callbacks during
probe?

qcom_flash_led_probe() registers all LED class devices and V4L2
subdevices before calling flash_data->hw_ops->init(), and
qcom_flash_2ch_init() writes the control and SEC_ACCESS registers without
holding flash_data->lock or resetting chan_en_bits and torch_chan_mask:

CPU0                                  kworker / CPU1
qcom_flash_led_probe()
  qcom_flash_register_led_device()
    devm_led_classdev_flash_register_ext()
      led_trigger_set_default()       qcom_flash_2ch_torch_set()
  ...                                   lock(&flash_data->lock)
                                        enable torch, torch_chan_mask !=3D 0
                                        unlock(&flash_data->lock)
  qcom_flash_2ch_init()               <-- unlocked write disables hardware
                                          while torch_chan_mask stays set

Hardware ends up disabled with non-zero software masks, wedging opposing
mode requests into -EBUSY, and concurrent torch_reg_set() calls can
interleave on SEC_ACCESS.  For a 2-LED setup, iteration 2 of
qcom_flash_register_led_device() also updates flash_data->torch_clamp
without flash_data->lock while LED 0 can already read it in
qcom_flash_2ch_torch_set().

Parsing DT limits and initializing hardware before registering the LED
and V4L2 devices would eliminate this window.

[ ... ]

> +static int qcom_flash_2ch_strobe_set(struct qcom_flash_led *led, bool st=
ate)
> +{
> +	struct qcom_flash_data *flash_data =3D led->flash_data;
> +	u8 chan_mask =3D qcom_flash_2ch_chan_mask(led);
> +	u8 strobe_bits =3D qcom_flash_2ch_strobe_bits(chan_mask);
> +	u32 status, chan_ua, max_chan_ua, timeout_ms;
> +	u8 curr_reg, max_reg, timer_reg, en_val;
> +	int rc;
> +
> +	mutex_lock(&flash_data->lock);
> +
> +	if (flash_data->torch_chan_mask) {
> +		rc =3D -EBUSY;
> +		goto unlock;
> +	}
> +
> +	if (!state) {

[Severity: High]
Should disabling flash strobe return -EBUSY when torch mode is active?

v4l2_flash_s_ctrl() calls external_strobe_set(false) and
led_set_flash_strobe(fled_cdev, false) before enabling
V4L2_FLASH_LED_MODE_TORCH and when transitioning to
V4L2_FLASH_LED_MODE_NONE, and v4l2_flash_open() calls
external_strobe_set(false) via __sync_device_with_v4l2_controls().
Because both qcom_flash_2ch_strobe_set() and
qcom_flash_2ch_external_strobe_set() reject any call when
torch_chan_mask is non-zero, opening a sibling V4L2 subdevice, enabling
torch on a second LED, or turning off one of two active torch LEDs all
fail with -EBUSY.

Disabling flash or external strobe when this LED is not active in flash
mode should return 0 as a no-op.

[ ... ]

> +	if (status & FLASH_2CH_STS_TIMEDOUT) {
> +		rc =3D regmap_update_bits(flash_data->regmap,
> +					flash_data->reg_base + FLASH_2CH_STROBE_CTRL_REG,
> +					FLASH_2CH_STROBE_MASK, 0);
> +		if (rc)
> +			goto unlock;
> +
> +		rc =3D regmap_update_bits(flash_data->regmap,
> +					flash_data->reg_base + FLASH_2CH_ENABLE_CTRL_REG,
> +					FLASH_2CH_ENABLE_MASK, 0);
> +		if (rc)
> +			goto unlock;
> +
> +		flash_data->chan_en_bits =3D 0;
> +	}

[Severity: Medium]
Can this timeout reset shut down a sibling channel that is still actively
strobing?

FLASH_2CH_STS_TIMEDOUT combines both channels' timeout bits, and neither
this check nor the matching one in qcom_flash_2ch_torch_set() verifies
that both FLASH_2CH_STS_LED0_ON and FLASH_2CH_STS_LED1_ON are clear
before disabling the whole module and zeroing chan_en_bits.  If channel 0
timed out while channel 1 is still strobing, re-strobing channel 0 or
requesting torch kills channel 1's flash, and qcom_flash_2ch_torch_set()
proceeds to enable torch instead of returning -EBUSY.

> +	max_chan_ua =3D min_t(u32, (led->max_flash_current_ma * UA_PER_MA) / le=
d->chan_count,
> +			    FLASH_2CH_CURRENT_MAX_UA);
> +	chan_ua =3D clamp_t(u32, (led->flash_current_ma * UA_PER_MA) / led->cha=
n_count,
> +			  FLASH_IRES_UA, max_chan_ua);
> +	curr_reg =3D qcom_flash_2ch_ua_to_reg(chan_ua, FLASH_2CH_MAX_LEVEL);
> +	max_reg =3D qcom_flash_2ch_ua_to_reg(max_chan_ua, FLASH_2CH_MAX_LEVEL);
> +
> +	rc =3D regmap_update_bits(flash_data->regmap,
> +				flash_data->reg_base + FLASH_2CH_MAX_CURR_REG,
> +				FLASH_2CH_CURR_MASK, max_reg);

[Severity: Medium]
Does writing max_reg from only the current LED clobber the shared ceiling
for an active sibling channel?

FLASH_2CH_MAX_CURR_REG is a single controller-wide ceiling shared by both
channels.  If LED 0 (1000 mA max) is strobing at 800 mA and LED 1
(400 mA max) starts strobing, overwriting FLASH_2CH_MAX_CURR_REG with
400 mA silently throttles LED 0.

[ ... ]

> +	en_val =3D FLASH_2CH_ENABLE_MODULE |
> +		 qcom_flash_2ch_enable_bits(flash_data->chan_en_bits | chan_mask);
> +	rc =3D regmap_update_bits(flash_data->regmap,
> +				flash_data->reg_base + FLASH_2CH_ENABLE_CTRL_REG,
> +				FLASH_2CH_ENABLE_MASK, en_val);
> +	if (rc)
> +		goto unlock;
> +
> +	rc =3D regmap_update_bits(flash_data->regmap,
> +				flash_data->reg_base + FLASH_2CH_STROBE_CTRL_REG,
> +				strobe_bits, strobe_bits);
> +	if (rc) {
> +		if (!flash_data->chan_en_bits)
> +			qcom_flash_2ch_force_off(flash_data);
> +		goto unlock;
> +	}

[Severity: Medium]
Can regmap write failures leave hardware enable registers out of sync
with chan_en_bits and torch_chan_mask?

Here, if writing FLASH_2CH_STROBE_CTRL_REG fails while a sibling channel
is active (chan_en_bits !=3D 0), the newly set channel enable bit in
FLASH_2CH_ENABLE_CTRL_REG is never rolled back.  The same class of state
desynchronization appears on several other error paths:

- qcom_flash_2ch_external_strobe_set() never rolls back
  FLASH_2CH_ENABLE_CTRL_REG if writing FLASH_2CH_STROBE_HW fails.
- The disable paths in qcom_flash_2ch_strobe_set(),
  qcom_flash_2ch_external_strobe_set(), and qcom_flash_2ch_torch_set()
  clear chan_en_bits or torch_chan_mask before the ENABLE_CTRL_REG write
  succeeds.
- qcom_flash_2ch_clear_status() leaves hardware disabled while
  torch_chan_mask remains set if restoring enable_val fails.

[ ... ]

> +static int qcom_flash_2ch_fault_get(struct qcom_flash_led *led, u32 *fau=
lt)
> +{
> +	struct qcom_flash_data *flash_data =3D led->flash_data;
> +	u32 status;
> +	int rc;
> +
> +	rc =3D regmap_read(flash_data->regmap,
> +			 flash_data->reg_base + FLASH_2CH_STATUS_REG, &status);
> +	if (rc)
> +		return rc;
> +
> +	*fault =3D (status & FLASH_2CH_STS_TIMEDOUT) ? LED_FAULT_TIMEOUT : 0;
> +	return 0;
> +}

[Severity: Low]
Should qcom_flash_2ch_fault_get() mask the timeout bits to the channel(s)
owned by led?

Checking FLASH_2CH_STS_TIMEDOUT globally reports LED_FAULT_TIMEOUT on an
unaffected sibling LED when only the other channel timed out.

> +static int qcom_flash_2ch_torch_set(struct qcom_flash_led *led,
> +				    enum led_brightness brightness)
> +{
> +	struct qcom_flash_data *flash_data =3D led->flash_data;
> +	u8 chan_mask =3D qcom_flash_2ch_chan_mask(led);
> +	u8 strobe_bits =3D qcom_flash_2ch_strobe_bits(chan_mask);
> +	u32 current_ua, max_chan_ua, chan_ua, status;
> +	u8 curr_reg, max_reg;
> +	int rc;
> +
> +	mutex_lock(&flash_data->lock);
> +
> +	if (brightness =3D=3D LED_OFF) {
> +		rc =3D regmap_update_bits(flash_data->regmap,
> +					flash_data->reg_base + FLASH_2CH_STROBE_CTRL_REG,
> +					strobe_bits, 0);
> +		if (rc)
> +			goto unlock;
> +
> +		flash_data->torch_chan_mask &=3D ~chan_mask;
> +		led->enabled =3D false;
> +
> +		if (!flash_data->torch_chan_mask) {
> +			rc =3D qcom_flash_2ch_torch_reg_set(flash_data, false);
> +			if (rc)
> +				goto err_off;
> +
> +			rc =3D regmap_update_bits(flash_data->regmap,
> +						flash_data->reg_base + FLASH_2CH_ENABLE_CTRL_REG,
> +						FLASH_2CH_ENABLE_MASK, 0);
> +		}
> +		goto unlock;
> +	}

[Severity: High]
Does brightness =3D=3D LED_OFF here extinguish an active flash or external
strobe and wedge torch mode?

v4l2_flash_s_ctrl() calls led_set_brightness_sync(led_cdev, LED_OFF)
whenever switching an LED to V4L2_FLASH_LED_MODE_FLASH or
V4L2_FLASH_LED_MODE_NONE.  If a channel is actively flashing or armed for
external strobe (chan_en_bits !=3D 0, torch_chan_mask =3D=3D 0), this branch
clears strobe_bits and writes 0 to FLASH_2CH_ENABLE_CTRL_REG without
clearing chan_en_bits.

Because the module is shut down without tripping the safety timer,
FLASH_2CH_STS_TIMEDOUT never asserts, and subsequent torch requests then
fail with -EBUSY indefinitely until strobe is manually disabled.
Returning 0 as a no-op when !(flash_data->torch_chan_mask & chan_mask)
would avoid this.

[ ... ]

> +	max_chan_ua =3D min_t(u32, (led->max_torch_current_ma * UA_PER_MA) / le=
d->chan_count,
> +			    FLASH_2CH_TORCH_CURRENT_MAX_UA);
> +	current_ua =3D DIV_ROUND_UP(brightness * led->max_torch_current_ma * UA=
_PER_MA, LED_FULL);
> +	chan_ua =3D clamp_t(u32, current_ua / led->chan_count, FLASH_IRES_UA, m=
ax_chan_ua);
> +	curr_reg =3D qcom_flash_2ch_ua_to_reg(chan_ua, FLASH_2CH_TORCH_MAX_LEVE=
L);

[Severity: Medium]
Does double floor truncation here under-drive V4L2 torch intensity by a
full 12.5 mA step on every intermediate level?

On a 1-channel LED with led-max-microamp =3D 200000,
qcom_flash_intensity_to_led_brightness() floor-divides
(current_ma * LED_FULL) / led->max_torch_current_ma, mapping 25 mA to
brightness 31.  Reconstructing current_ua yields 24314 uA, which
qcom_flash_2ch_ua_to_reg() then floor-divides to level 0 (12.5 mA).  The
same off-by-one-step drop hits 14 of the 16 torch levels (25 mA through
187.5 mA).

[ ... ]

> +	rc =3D regmap_update_bits(flash_data->regmap,
> +				flash_data->reg_base + FLASH_2CH_STROBE_CTRL_REG,
> +				strobe_bits, strobe_bits);

[Severity: Medium]
Can FLASH_2CH_STROBE_HW stay latched across subsequent software flash and
torch activations?

When V4L2 leaves external strobe mode via V4L2_FLASH_LED_MODE_NONE,
v4l2_flash_s_ctrl() calls led_set_brightness_sync(LED_OFF) and
led_set_flash_strobe(false) without calling external_strobe_set(false).
Neither qcom_flash_2ch_strobe_set() nor qcom_flash_2ch_torch_set() clears
FLASH_2CH_STROBE_HW (they only mask strobe_bits), leaving hardware strobe
selection latched until a timeout reset or shutdown clears
FLASH_2CH_STROBE_MASK.

[ ... ]

> +	if (enable) {
> +		en_val =3D FLASH_2CH_ENABLE_MODULE |
> +			 qcom_flash_2ch_enable_bits(flash_data->chan_en_bits | chan_mask);
> +		rc =3D regmap_update_bits(flash_data->regmap,
> +					flash_data->reg_base + FLASH_2CH_ENABLE_CTRL_REG,
> +					FLASH_2CH_ENABLE_MASK, en_val);
> +		if (rc)
> +			goto unlock;
> +
> +		rc =3D regmap_update_bits(flash_data->regmap,
> +					flash_data->reg_base + FLASH_2CH_STROBE_CTRL_REG,
> +					FLASH_2CH_STROBE_HW, FLASH_2CH_STROBE_HW);
> +		if (rc)
> +			goto unlock;
> +
> +		flash_data->chan_en_bits |=3D chan_mask;
> +		led->enabled =3D true;
> +	} else {
> +		rc =3D regmap_update_bits(flash_data->regmap,
> +					flash_data->reg_base + FLASH_2CH_STROBE_CTRL_REG,
> +					FLASH_2CH_STROBE_HW, 0);

[Severity: High]
Does qcom_flash_2ch_external_strobe_set() omit hardware current/timer
programming on enable and break a sibling channel on disable?

qcom_flash_brightness_set() and qcom_flash_timeout_set() only cache
values in software, so enabling external strobe without programming
MAX_CURR_REG, CURR_LED0/1_REG, SAFETY_TIMER_REG, TMR_CTRL_REG, or the
strobe trigger/polarity bits (zeroed by qcom_flash_2ch_init()) leaves
hardware at stale defaults, such as clamped to torch current after torch
mode.

On the disable path, clearing the controller-wide FLASH_2CH_STROBE_HW bit
unconditionally breaks an active sibling channel's hardware strobe
whenever the sibling V4L2 subdevice is opened (via
__sync_device_with_v4l2_controls() calling external_strobe_set(false)).

[ ... ]

> @@ -992,7 +1559,16 @@ static int qcom_flash_led_probe(struct platform_dev=
ice *pdev)
>  		return rc;
>  	}
> =20
> -	if (val =3D=3D FLASH_SUBTYPE_3CH_PM8150_VAL) {
> +	if (val =3D=3D FLASH_SUBTYPE_2CH_PMI8950_VAL) {
> +		flash_data->hw_type =3D QCOM_FLASH_2CH;
> +		flash_data->max_channels =3D 2;
> +		flash_data->hw_ops =3D &qcom_flash_2ch_ops;
> +		flash_data->torch_ires_ua =3D FLASH_IRES_UA;
> +		flash_data->max_flash_current_ua =3D FLASH_2CH_CURRENT_MAX_UA;
> +		flash_data->max_torch_current_ua =3D FLASH_2CH_TORCH_CURRENT_MAX_UA;
> +		flash_data->max_total_current_ua =3D FLASH_TOTAL_CURRENT_MAX_UA;
> +		flash_data->flash_faults =3D LED_FAULT_TIMEOUT;
> +	} else if (val =3D=3D FLASH_SUBTYPE_3CH_PM8150_VAL) {

[Severity: Medium]
Does setting torch_ires_ua to 12500 uA break probe at the 12.5 mA minimum
and drop every odd 12.5 mA step due to integer mA truncation?

qcom_flash_register_led_device() stores DT limits in integer milliamps
(current_ua / UA_PER_MA), so a single-channel PMI8950 node with
led-max-microamp =3D 12500 truncates max_torch_current_ma to 12.
qcom_flash_v4l2_init() then sets intensity->min =3D 12500 and
intensity->max =3D 12000 (min > max), causing v4l2_ctrl_new_std() to fail
probe with -ERANGE.

The same mA truncation in qcom_flash_register_led_device() and
qcom_flash_brightness_set() also passes inverted bounds (12500 > 12000)
to clamp_t() at 12500 uA and causes qcom_flash_2ch_ua_to_reg() to drop
every higher odd multiple of 12500 uA (e.g. 37500 uA -> 37000 uA ->
25 mA) by a full 12.5 mA hardware step.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-pmi8950-fl=
ash-led-v1-0-47b6344ae892@proton.me?part=3D3
