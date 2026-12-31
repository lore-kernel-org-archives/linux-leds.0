Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699436;
	b=Oj2J35JjedXgXGD5syT7yQhZmsmwN+kwdXLLDD8X2N3u1+EmBpOiA744GYHkZ/ja8ZYe
	 P0tB8y2vvz9CtOgpFwpLfOqyNlmh7/X4h2/95za2rhmu0DeZvVmLxl9TGsDZz8mKVeE1P
	 WNxBWRs88HqlVadUPxbbsqb7IiEys90megRyRX8w/aQgyB6A6/oa2rJW1iw7ZvrP/91zY
	 G+ZgwTNqjwMPARABW3VXucJ9AC/Qlg6amri1xTb3UN3mdff7sSZJQFOfrlur8wwEMvzRy
	 ulOL0VwxbyqDLOPe9qu71cAiCKBtsVanssSnEPXnx/JQr5dw2NG0lKj+DMYzutb+8rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699436;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aESyaE+5PWFhcJn20kJ0EvMuV5aklkYsqIUn74fZIf4=;
	b=uTC/dsfUZLDaDiq7t9RGTOEJ7B2zCfuseeIp592jBv9aGcXoPEcvBl60G8zNAJttWIzO
	 64rDHlEAF2fN4UsxioNU3Ncxr8esrIe8knJXWmmOZVhKD483GeU84NKkfTxx+6yN5Fwz4
	 U4sR7fgkwmW6bse2Yzx2p2sU+9mA9a2SjYEB2oGe73NkKLIEKu/rQNPgGm2jlYmZexw81
	 1ynxDCwQtu6KEh5U69dvZ1toNhwJLRmOIMjRSEL0J6VGPxhl53EepZt39DTXwIF+UJzVF
	 CRScWMEaAiWTkZc6M/WXV+wx8P1cTZFsqcehzXqTudoeYdayOV4gfJ+q7lYpltEhkwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APZaPyf9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AFE9606A31F
	for <linux-leds@vger.kernel.org>; Thu, 31 Dec 2026 06:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APZaPyf9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4FA71F000DA;
	Thu, 31 Dec 2026 06:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798699435;
	bh=aESyaE+5PWFhcJn20kJ0EvMuV5aklkYsqIUn74fZIf4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=APZaPyf9ibVCnBf7yb4MWxmNpuvKl4PKvp0zzjhiplceKWPsXIhjDuGJMgO51cXX0
	 DJyexHLj7UwKnuBKcOnEsgB/NO+fn6mU/gg6dFXduMYEzNWsf7wNqkPZ41Y5ag4H1y
	 E58/XmYsMWjBTfvX+5+Yd59xXcs44/ej1UYVyOwkh+vqX10wNflPvi9W8ZmdULrFV2
	 nq/3uZKMltRw4UrhythKrAuB7djKAbPNxEpiVhxWTC6+4kCkTDGJtLxxuoeEKYylab
	 vKxggFIC7l2AaRq9Qui3WuTbPU5O/ST+W7HS/OYKzCV3e279urFxWt1wqG9wj8ghFk
	 OKUoN/zGaIhRg==
Message-ID: <sashiko-outbox-293643@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] leds: rgb: qcom-lpg: Keep long blink periods in 64
 bits
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carson White" <carsonwhite060@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261231063032.847-3-carsonwhite060@gmail.com>
References: <20261231063032.847-1-carsonwhite060@gmail.com>
 <20261231063032.847-3-carsonwhite060@gmail.com>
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
Date: Thu, 31 Dec 2026 06:43:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] leds: qcom-lpg: lpg_blink_set() clamps long periods instead
  of falling back
--

commit 9987bf718a53bbaeee4bdfdc21da3184791171de
Author: Carson White <carsonwhite060@gmail.com>

leds: rgb: qcom-lpg: Keep long blink periods in 64 bits

This commit widens blink period and duty calculations in lpg_blink_set()
and lpg_calc_freq() to 64 bits, clamps duty to chan->period, and uses the
selected PWM resolution for delay readback.

> diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qco=
m-lpg.c
> index 98e39e03b9a15..663791efc7028 100644
> --- a/drivers/leds/rgb/leds-qcom-lpg.c
> +++ b/drivers/leds/rgb/leds-qcom-lpg.c

[ ... ]

> @@ -901,14 +898,17 @@ static int lpg_blink_set(struct lpg_led *led,
>  		*delay_off =3D 500;
>  	}
> =20
> -	duty =3D *delay_on * NSEC_PER_MSEC;
> -	period =3D (*delay_on + *delay_off) * NSEC_PER_MSEC;
> +	if (check_add_overflow((u64)*delay_on, *delay_off, &period) ||
> +	    check_mul_overflow(period, NSEC_PER_MSEC, &period))
> +		return -EINVAL;
> +
> +	duty =3D (u64)*delay_on * NSEC_PER_MSEC;
> =20
>  	for (i =3D 0; i < led->num_channels; i++) {
>  		chan =3D led->channels[i];
> =20
>  		lpg_calc_freq(chan, period);
> -		lpg_calc_duty(chan, duty);
> +		lpg_calc_duty(chan, min(duty, chan->period));
> =20
>  		chan->enabled =3D true;
>  		chan->ramp_enabled =3D false;
> @@ -922,7 +922,11 @@ static int lpg_blink_set(struct lpg_led *led,
>  	triled_set(lpg, triled_mask, triled_mask);
> =20
>  	chan =3D led->channels[0];
> -	duty =3D div_u64(chan->pwm_value * chan->period, LPG_RESOLUTION_9BIT);
> +	if (chan->subtype =3D=3D LPG_SUBTYPE_HI_RES_PWM)
> +		resolution =3D lpg_pwm_resolution_hi_res[chan->pwm_resolution_sel];
> +	else
> +		resolution =3D lpg_pwm_resolution[chan->pwm_resolution_sel];
> +	duty =3D div_u64(chan->pwm_value * chan->period, BIT(resolution) - 1);
>  	*delay_on =3D div_u64(duty, NSEC_PER_MSEC);
>  	*delay_off =3D div_u64(chan->period - duty, NSEC_PER_MSEC);

[Severity: Medium]
Should lpg_blink_set() return -EINVAL instead of clamping when the
requested period exceeds hardware limits or duty reaches chan->period?

lpg_calc_freq() silently clamps periods above max_period (384 s on
standard channels) and rounds down.  For a request such as 400000 ms on
and 400000 ms off, chan->period is clamped below duty, so
min(duty, chan->period) programs a 100% solid-on duty cycle.

The readback then sets *delay_off =3D 0 (clobbering blink_delay_off in
led_delay_on_store()) and returns 0, preventing software blink fallback
in led_blink_setup().  Returning -EINVAL when period > max_period or
when *delay_off && duty >=3D chan->period would allow that fallback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231063032.847-=
1-carsonwhite060@gmail.com?part=3D2
