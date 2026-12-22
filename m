Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948547;
	b=ynBCEhccj5Ez5wBOaGEIoQ4NTZg9n3P8fcng8KiKHL8DZV0WB9nVA1ufD1cSZZQsd3jq
	 4V/jm3Vo7mAMlXxkCMM8dvDgYxYtoO7u4zVVv818Dm6HUpsMZ/AAT8n3LI9BdMcqfhiJn
	 qoK8wr/XMaB2u60It/byQDVlsXpk1Lu4zTECwDzGkaoCRaRb8oZYVYjXgZC3hZIS7umrs
	 +hjyNVmkHUw5IxPQ4A6VxC1bq2MsAxUr53Ciaytmwhh5XC8zPQlRsdgLAR8SFyhzhVIVC
	 STUPbtL7VnwaTsLObalZiHQlIpmIoYJCEQNasjTHAWf2bQIy3Z7i6W0FHLh1MAmyJ+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948547;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y7lDC8/J0iSKCWtAvbrWNsJk70CdXvlMoRLvOClU1C8=;
	b=wVPGpcNSnxxQiGtzEJb33wJLv6BRepS1lxT6D/s3RNxz0lZh90Kq9sT9KWZdtTsqIcE7
	 JLNuejl70B9b983uudO8wq+wKSRlQvgA+wScn/vDRfghFsNXSjTJwgV3Rg4fzpqOOv4ce
	 /UVMOLOYpVJ9ivtD4VUBGksj8+EZ35dJAW9CZ7XRCxv//Os7b5zu9q+Np1pSwFxwiEtJT
	 o3lnNwgzBVMG5v2K8uVTlE2/AaLvFj0a+8mDbZxScXG7H/7SIN6BzGsialsJzptc8VTVm
	 wnWMW5v4nUNrezkkcgFRxA5EzaFJjqLQ22aHamqeXXeWFCtTeDS1RbqRZSHf6iWKdQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZMMHy2H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C443C606A333;
	Tue, 22 Dec 2026 14:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZMMHy2H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C0C11F000D9;
	Tue, 22 Dec 2026 14:09:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797948547;
	bh=y7lDC8/J0iSKCWtAvbrWNsJk70CdXvlMoRLvOClU1C8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DZMMHy2HhjeBREuqPDEiwtADo1jvHnPCWB/RWeo/FOXFRxexIvCkG48a2zMFAX9TC
	 fXA7MJf1kNLnOb94WelK+0yJXPbo5tx0JUuctyeuJZov2L5uv7ztB8XGGaRCrankEf
	 MCf068Plz9OSWqQQ+5/AvxEN0iaM4RXFkDZXgTkB51oUIsn9FkaCGKfE0QfoUaZ+bX
	 CWddm45R0EUY0M9dSEFs1rvUAAhdCyY6mdIaAjCeOHPwjINZKNpXC9DAf/SPbvP7NK
	 tS2HAbMRWVORZ5BJrnz5qcBI32NGaOgBt7c1o24e1z9cvRXEc6kmz+wAaouIoo3st4
	 o+AZVFj5CUD9g==
Message-ID: <sashiko-outbox-284445@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/4] leds: flash: leds-qcom-flash: Add support for
 PMI8950 flash LED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: linux-arm-msm@vger.kernel.org, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261222-pmi8950-flash-led-v3-3-c7502f8772c5@proton.me>
References: <20261222-pmi8950-flash-led-v3-0-c7502f8772c5@proton.me>
 <20261222-pmi8950-flash-led-v3-3-c7502f8772c5@proton.me>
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
Date: Tue, 22 Dec 2026 14:09:06 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] leds: qcom-flash: 2ch strobe_set(false) fails to disarm
  external HW strobe
- [Medium] leds: qcom-flash: 2ch external_strobe_set() rejects timed-out
  SW strobe
- [Medium] leds: qcom-flash: 2ch LED_TORCH_REG can stay latched after
  teardown error
- [Medium] leds: qcom-flash: 2ch clear_status() desyncs torch_chan_mask
  on restore error
- [Medium] leds: qcom-flash: 2ch failed re-strobe leaves sw_strobe_mask
  stale
- [Medium] leds: qcom-flash: 2ch reset_timeout() clears state despite
  STROBE_CTRL error
--

commit 6324ab8e47b95f7b59447f115a9f619ffc8c2418
Author: Devon Openheim <devopenm@proton.me>

leds: flash: leds-qcom-flash: Add support for PMI8950 flash LED

This commit adds support for the 2-channel SPMI flash LED peripheral
(subtype 0x01) found in Qualcomm PMI8950 PMICs to leds-qcom-flash,
including torch, software strobe, and optional V4L2 external hardware
strobe control.

> diff --git a/drivers/leds/flash/leds-qcom-flash.c b/drivers/leds/flash/le=
ds-qcom-flash.c
> index f1a7d64e1300a..7666032f0278c 100644
> --- a/drivers/leds/flash/leds-qcom-flash.c
> +++ b/drivers/leds/flash/leds-qcom-flash.c

[ ... ]

> @@ -718,6 +776,694 @@ static const struct qcom_flash_hw_ops qcom_mvflash_=
ops =3D {

[ ... ]

> +static int qcom_flash_2ch_clear_status(struct qcom_flash_data *flash_dat=
a)
> +{
> +	u32 enable_val;
> +	int rc;
> +
> +	rc =3D regmap_read(flash_data->regmap,
> +			 flash_data->reg_base + FLASH_2CH_ENABLE_CTRL_REG,
> +			 &enable_val);
> +	if (rc)
> +		return rc;
> +
> +	rc =3D regmap_update_bits(flash_data->regmap,
> +				flash_data->reg_base + FLASH_2CH_ENABLE_CTRL_REG,
> +				FLASH_2CH_ENABLE_MASK, 0);
> +	if (rc)
> +		return rc;
> +
> +	return regmap_update_bits(flash_data->regmap,
> +				  flash_data->reg_base + FLASH_2CH_ENABLE_CTRL_REG,
> +				  FLASH_2CH_ENABLE_MASK, enable_val);
> +}

[Severity: Medium]
Can a failed restore write here leave flash_data->torch_chan_mask out of sy=
nc
with hardware?

When qcom_flash_2ch_torch_set() calls qcom_flash_2ch_clear_status() while a
torch channel is already active, clearing FLASH_2CH_ENABLE_CTRL_REG turns t=
he
module off in hardware.  If restoring enable_val then fails, the caller jum=
ps
to unlock with torch_chan_mask and led->enabled still set, so later flash or
external strobe requests fail with -EBUSY even though no LED is lit.

> +static int qcom_flash_2ch_reset_timeout(struct qcom_flash_data *flash_da=
ta)
> +{
> +	int rc_strobe, rc_en;
> +
> +	if (flash_data->hw_strobe_mask)
> +		return -EBUSY;
> +
> +	rc_strobe =3D regmap_update_bits(flash_data->regmap,
> +				       flash_data->reg_base + FLASH_2CH_STROBE_CTRL_REG,
> +				       FLASH_2CH_STROBE_MASK, 0);
> +	rc_en =3D regmap_update_bits(flash_data->regmap,
> +				   flash_data->reg_base + FLASH_2CH_ENABLE_CTRL_REG,
> +				   FLASH_2CH_ENABLE_MASK, 0);
> +	if (!rc_en)
> +		qcom_flash_2ch_clear_state(flash_data);
> +
> +	return rc_strobe ? rc_strobe : rc_en;
> +}

[Severity: Medium]
Should qcom_flash_2ch_clear_state() only run when both rc_strobe and rc_en
succeed?

If clearing FLASH_2CH_STROBE_CTRL_REG fails while clearing
FLASH_2CH_ENABLE_CTRL_REG succeeds, sw_strobe_mask is cleared even though a
FLASH_2CH_STROBE_LEDx bit remains set in hardware.  Enabling torch mode on a
sibling LED later re-enables FLASH_2CH_ENABLE_MODULE without masking that
stale bit, turning on the untracked channel while LED_OFF on it becomes a
no-op.

[ ... ]

> +static int qcom_flash_2ch_strobe_set(struct qcom_flash_led *led, bool st=
ate)
> +{

[ ... ]

> +	if (!state) {
> +		u8 new_en, new_sw, clear_mask;
> +
> +		if (!(flash_data->sw_strobe_mask & chan_mask)) {
> +			rc =3D 0;
> +			goto unlock;
> +		}

[Severity: High]
Does this early return leave external hardware strobe armed when V4L2
transitions to V4L2_FLASH_LED_MODE_NONE?

When userspace sets V4L2_CID_FLASH_LED_MODE to V4L2_FLASH_LED_MODE_NONE,
v4l2_flash_s_ctrl() calls led_set_flash_strobe(fled_cdev, false) rather than
external_strobe_set(false).  Because only hw_strobe_mask is set, this retur=
ns
0 without clearing FLASH_2CH_STROBE_HW, FLASH_2CH_ENABLE_CTRL_REG, or
hw_strobe_mask.

On subdevice close, v4l2_flash_close() resets V4L2_CID_FLASH_STROBE_SOURCE =
to
V4L2_FLASH_STROBE_SOURCE_SOFTWARE, which v4l2_flash_s_ctrl() ignores because
LED_MODE is already NONE.  External trigger pulses can still fire the flash,
and all subsequent sysfs torch and software strobe requests fail with -EBUS=
Y.

[ ... ]

> +	/* Force a rising edge if this channel's strobe bit is already asserted=
 */
> +	rc =3D regmap_update_bits(flash_data->regmap,
> +				flash_data->reg_base + FLASH_2CH_STROBE_CTRL_REG,
> +				strobe_bits | FLASH_2CH_STROBE_HW, 0);
> +	if (rc) {
> +		regmap_update_bits(flash_data->regmap,
> +				   flash_data->reg_base + FLASH_2CH_ENABLE_CTRL_REG,
> +				   FLASH_2CH_ENABLE_MASK, prev_en_val);
> +		goto unlock;
> +	}
> +
> +	rc =3D regmap_update_bits(flash_data->regmap,
> +				flash_data->reg_base + FLASH_2CH_STROBE_CTRL_REG,
> +				strobe_bits, strobe_bits);
> +	if (rc) {
> +		regmap_update_bits(flash_data->regmap,
> +				   flash_data->reg_base + FLASH_2CH_ENABLE_CTRL_REG,
> +				   FLASH_2CH_ENABLE_MASK, prev_en_val);
> +		goto unlock;
> +	}

[Severity: Medium]
If re-asserting strobe_bits fails during a re-strobe of an already-active
channel, does restoring prev_en_val leave software state stale?

The preceding write already cleared strobe_bits in hardware without setting
FLASH_2CH_STS_TIMEDOUT, so the LED is off while sw_strobe_mask, chan_en_bit=
s,
and led->enabled stay set.  Subsequent torch requests then fail with -EBUSY
until strobe_set(led, false) is explicitly called, and active_timer_reg can
disagree with the timer value just written by qcom_flash_2ch_program_flash(=
).

[ ... ]

> +	if (brightness =3D=3D LED_OFF) {
> +		u8 new_torch;
> +
> +		if (!(flash_data->torch_chan_mask & chan_mask)) {
> +			rc =3D 0;
> +			goto unlock;
> +		}

[ ... ]

> +		flash_data->torch_chan_mask =3D new_torch;
> +		led->enabled =3D false;
> +
> +		if (!new_torch)
> +			rc =3D qcom_flash_2ch_torch_reg_set(flash_data, false);
> +		goto unlock;
> +	}

[Severity: Medium]
Can a failed qcom_flash_2ch_torch_reg_set(flash_data, false) leave
FLASH_2CH_LED_TORCH_REG latched in torch mode?

Because torch_chan_mask is cleared before disabling FLASH_2CH_LED_TORCH_REG,
retrying LED_OFF exits early as a no-op; qcom_flash_2ch_force_off() also
ignores errors from qcom_flash_2ch_torch_reg_set(flash_data, false) on torch
startup rollback.  Since qcom_flash_2ch_program_flash() never disables
FLASH_2CH_LED_TORCH_REG, subsequent flash strobes can run with the controll=
er
still in torch mode.

[ ... ]

> +static int qcom_flash_2ch_external_strobe_set(struct qcom_flash_led *led=
, bool enable)
> +{

[ ... ]

> +	if (flash_data->torch_chan_mask || flash_data->sw_strobe_mask) {
> +		rc =3D -EBUSY;
> +		goto unlock;
> +	}
> +
> +	rc =3D qcom_flash_2ch_program_flash(led, &timer_reg);

[Severity: Medium]
Will this reject switching to external strobe after a one-shot software fla=
sh
pulse finishes via the hardware safety timer?

When the safety timer expires, sw_strobe_mask stays non-zero until
FLASH_2CH_STATUS_REG is checked and qcom_flash_2ch_reset_timeout() is calle=
d,
as qcom_flash_2ch_torch_set() and qcom_flash_2ch_program_flash() do.
Switching V4L2_CID_FLASH_STROBE_SOURCE to V4L2_FLASH_STROBE_SOURCE_EXTERNAL
while in flash mode invokes external_strobe_set(true) directly without
strobe_set(false), so this fails with -EBUSY even when the hardware is idle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-pmi8950-fl=
ash-led-v3-0-c7502f8772c5@proton.me?part=3D3
