Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572326;
	b=2vArJvWx/j9KZp0e3J5zLC100pj/jsJ/cU4pE0gCAAB88/ka39F0j0wwe2c9t3HcLhVM
	 IX/cSc8F5qou9O4AfnkV0Ubf+wWdRA0yKHXARszx7cTFdaMTOsjlUllncdScNhCdSeGve
	 xM27UZfWxfT5xntUSet60qNZjl/MOY3ISoNnnuZ/ztLZR3ClsSPdHlKp9/BWSjdKFhGJJ
	 ZhENKVsl36/CFJ6nvqdrFlI75EBMpZ6pCUNikMXqs7f75h3kCUqBNWJ0eNKfwrl7kS3Hb
	 b13eVI4MVkR+lr5yo+A8f3kx1C4/KoB9Or5ebzO/j837R4pGZGohgvqtyu6zFGjDV+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572326;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Mj9x8wMDqubHAIkjX17Tj0pK45J1CtirVbVCgylmk9E=;
	b=5aDjIq+PoX56nGNElkhFOY1iu13OLWnbKpgYsIuwvNnjOnvMBlvAbipeFoap1MEWIkXi
	 K9Og2GYqLxKiDf8i0r0qgB3uYfoOcQ5h6/H93azOyvbI9UB3557+5EWSq3ohYhQTvzUV1
	 lVrkMEh23KRjDbvaiWEKYrp1wDExHnoWvGS70Ob3uEXbzOCbHYxLcDc8/fheEbVK5tbub
	 3dlQ18OgjLVXfc98hxhZy4wISVSumLlI+W1lHFucTlvDPNZDTm66bX7hCV11Bys4Lsow+
	 sbHBgj2esuQ61lguOtJBC1ZkNsDATqzq9/mmhjlAu5giaWZ2newsO/23CRcrVNNiwBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdSG3GkQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D65606A31F;
	Tue, 29 Dec 2026 19:25:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdSG3GkQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A27FC1F000D9;
	Tue, 29 Dec 2026 19:25:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798572325;
	bh=Mj9x8wMDqubHAIkjX17Tj0pK45J1CtirVbVCgylmk9E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gdSG3GkQ5ynlAhn5ntjdVK5ErJYP4MH8Xjx+7YCyiBUJPjzmgMBDJ/hrTIODRA0FZ
	 TqsBzylBeX5HPrfstwvfW47TByWn7/Y+I1I3bFTg60nIABruObOgLF8tDjP7udk/e9
	 iyK/ysLb3kfslRHNk8WIKF7hUaaEweRJa5Be8G57IufkeIMktoRxzUd6sM9iaEu3Bw
	 ko2BpcpFJMRGM3latqNST9LpXBfKXYmYBpCgNT5rfs+KQMIUUwOc83QRsjSqDmHXKC
	 4pInV36NkvEcBMCgB2TQXbAI3aauchptWJM53CmDBcRZwppyvfpwYgbD2JBlIQAYYj
	 dcq9uB9b/YfLw==
Message-ID: <sashiko-outbox-291996@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] leds: flash: lm3643: Add support for the TI
 LM3643 dual LED flash driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rillian Grant" <rillian.grant@gmail.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261229190601.231571-3-rillian.grant@gmail.com>
References: <20261229190601.231571-1-rillian.grant@gmail.com>
 <20261229190601.231571-3-rillian.grant@gmail.com>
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
Date: Tue, 29 Dec 2026 19:25:25 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] leds: lm3643: lm3643_torch_set_brightness() can abort active
  flash strobe
- [Medium] leds: lm3643: lm3643_probe() never deasserts enable GPIO on
  teardown
- [Low] leds: lm3643: clear-on-read fault registers not marked precious
  in regmap
- [Low] leds: lm3643: unaligned flash brightness max/val in
  lm3643_apply_fw_limits()
--

commit 7bc02d29f5ed62c87ccf551a3e17dffba6d3c240
Author: Rillian Grant <rillian.grant@gmail.com>

leds: flash: lm3643: Add support for the TI LM3643 dual LED flash driver

This commit adds an I2C flash and torch LED driver for the Texas Instruments
LM3643 dual LED flash controller, supporting independent and joint current
sources, fault reporting, and V4L2 flash integration.

> diff --git a/drivers/leds/flash/leds-lm3643.c b/drivers/leds/flash/leds-l=
m3643.c
> new file mode 100644
> index 0000000000000..34ee53285a490
> --- /dev/null
> +++ b/drivers/leds/flash/leds-lm3643.c

[ ... ]

> +static int lm3643_torch_set_brightness(struct led_classdev *led_cdev,
> +				       enum led_brightness brightness)
> +{
> +	struct lm3643_led *led =3D container_of(lcdev_to_flcdev(led_cdev),
> +					      struct lm3643_led, flash_cdev);
> +	const struct lm3643_chan *chan =3D led->chan;
> +	struct lm3643 *chip =3D led->chip;
> +	unsigned int sibling_bit, keep, enable, mode;
> +	int ret;
> +
> +	guard(mutex)(&chip->lock);
> +
> +	ret =3D regmap_read(led->regmap, LM3643_REG_ENABLE, &enable);
> +	if (ret)
> +		return ret;
> +	sibling_bit =3D LM3643_ENABLE_LED_MASK & ~chan->enable_bit;
> +
> +	if (brightness =3D=3D 0) {
> +		unsigned int mask =3D chan->enable_bit;
> +
> +		/* Last active output: leave torch mode, back to standby */
> +		if (!(enable & sibling_bit))
> +			mask |=3D LM3643_MODE_MASK;
> +
> +		return regmap_update_bits(led->regmap, LM3643_REG_ENABLE, mask, 0);
> +	}
> +
> +	mode =3D enable & LM3643_MODE_MASK;
> +	if ((enable & sibling_bit) &&
> +	    mode !=3D LM3643_MODE_STANDBY &&
> +	    mode !=3D LM3643_MODE_TORCH)
> +		return -EBUSY;

[Severity: Medium]
Can lm3643_torch_set_brightness() abort or overwrite an active flash strobe?

When brightness is 0, this path omits a LM3643_MODE_TORCH check.  During a
flash strobe, enable & sibling_bit is 0, so a deferred set_brightness_work
from sysfs brightness=3D0 clears LM3643_REG_ENABLE to standby and aborts the
strobe.

For brightness > 0, gating -EBUSY on enable & sibling_bit misses an active
flash strobe on the same channel or in joint mode (where sibling_bit is 0),
allowing a torch update to overwrite LM3643_MODE_FLASH with
LM3643_MODE_TORCH.

[ ... ]

> +static const struct regmap_config lm3643_regmap_config =3D {
> +	.reg_bits =3D 8,
> +	.val_bits =3D 8,
> +	.max_register =3D 0x0D,
> +	.cache_type =3D REGCACHE_NONE,
> +};

[Severity: Low]
Should lm3643_regmap_config define a precious_reg callback for
LM3643_REG_FLAGS1 and LM3643_REG_FLAGS2?

Because those fault registers are clear-on-read and cache_type is
REGCACHE_NONE, dumping registers via regmap debugfs reads 0x0A and 0x0B
directly from hardware and silently clears latched faults before
lm3643_fault_get() can report them.

[ ... ]

> +	ret =3D lm3643_read_limit(dev, fwnode, "flash-max-microamp",
> +				LM3643_FLASH_BR_UA_MIN * num_sources, &max_flash_ua);
> +	if (ret)
> +		return ret;
> +	flash_cdev->brightness.max =3D min3(flash_cdev->brightness.max, max_fla=
sh_ua,
> +					  LM3643_FLASH_BR_UA_TOTAL_MAX);
> +	flash_cdev->brightness.val =3D min(flash_cdev->brightness.val,
> +					 flash_cdev->brightness.max);

[Severity: Low]
Should flash_cdev->brightness.max be rounded down to an achievable hardware
step before clamping brightness.val?

Unlike led-max-microamp and flash-max-timeout-us below, max_flash_ua and
LM3643_FLASH_BR_UA_TOTAL_MAX are stored unrounded.  For 750000 uA in joint
mode (min 21800, step 23450), sysfs max_flash_brightness and
V4L2_CID_FLASH_INTENSITY advertise 750000 uA while hardware uses 748750 uA.

[ ... ]

> +	ret =3D devm_regulator_get_enable_optional(dev, "vin");
> +	if (ret && ret !=3D -ENODEV)
> +		return dev_err_probe(dev, ret, "failed to enable vin-supply\n");
> +
> +	hwen =3D devm_gpiod_get_optional(dev, "enable", GPIOD_OUT_HIGH);
> +	if (IS_ERR(hwen))
> +		return dev_err_probe(dev, PTR_ERR(hwen), "failed to get enable GPIO\n"=
);

[Severity: Medium]
Is the enable GPIO ever deasserted on probe failure or driver removal?

devm_gpiod_release() frees the descriptor without changing the output level,
so HWEN stays high while devres disables vin-supply right afterward.  A
devm_add_action_or_reset() callback calling gpiod_set_value_cansleep(hwen, =
0)
would put the chip into shutdown before regulator teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229190601.2315=
71-1-rillian.grant@gmail.com?part=3D2
