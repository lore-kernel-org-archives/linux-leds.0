Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798726762;
	b=SIkOKSx8uR0puyGFh8D0MRak9D03H5f8IT5jS8AElRdo2TVFAvSQ5khpZ9+n+pqdI9Hx
	 I8jahVmOJuoUktl5Q+fY5yh5A8pCz1y7FxJvjS+YqSunVLGUSxRlecaTnWHhe24ek3cv0
	 4amnSqg62hI2jm2iLZEKJ4bZaFDDDrAbO3Yt8gkfnIm7YdQwQfjL/NNTulfhdSudOZqb0
	 m5Mrs1bn5N2h4XiRW6/tAA2UjR6FSSTUtqTYZSsbNCC1Y0HyFFHlerZXK2cHDY/YPeHe4
	 oVwHUTJ8SyPSdYXzPwpOhY/UIOrK5YTLAC1nh+1nhCfMtadZBmXfVaf0JmZTM0LrqjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726762;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4lTmbXB/FGcjHaZFUVqVbZHkjMkdsL3N/+tE2DiVHHs=;
	b=yCEs8viy/+XuDb1nQO7da6qkJBAWlmErTIg+WC5gwAWuy58ZJRrN0F3GZfUl2wK86wIe
	 eKT51bw8p3Yf0XsuqQ6Ow5l4wraP8lcI5o3LYmwjN0WEFo0ECWjNRjb1Mzprmh1zFegt3
	 2Cp9gwzs2DS3ZTq/JNu+PdAdtb1pCaC7fxXe0rO4l8V5+m4R00dYGm9QLpH0odi5gEdmw
	 mhEpz7dr26AQbUWpzGyDG2F9opNqn1hgDC/NLtuL4edockflIM1v0O+Bvduuzn2skc4gh
	 n/c0n21DrWOCOEJYLmum+zFLUlgyDxE34YIlzLCfKJwJscGcyVcUpEFuqOFBjalSaCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ooLm2HUC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD416606A683
	for <linux-leds@vger.kernel.org>; Thu, 31 Dec 2026 14:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ooLm2HUC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6ABA71F000DA;
	Thu, 31 Dec 2026 14:19:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798726762;
	bh=4lTmbXB/FGcjHaZFUVqVbZHkjMkdsL3N/+tE2DiVHHs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ooLm2HUCipE1G+Q/rEqQyXUv1bJf8aCu8M5Dcpjwm/c3IwEmpHBG9zoF5BET1xoh4
	 xDBh4LpkKVJGKtII687SrbWvAZRGlHDrL3hYTRkMFZX21zAz0Y2E6/Sb+AmUtImr7v
	 twZzzv2x653fPINNa8KAgUnAbdrmdyS7yUjAZeDLX5DrBraEbisO1/hafvh+a6Uuy9
	 YudCf/esvDDFdh3/vpQXlyfw/zKIRrcuZJgzPJul5/p5WRF5zG9BapsTH5Vq5aPCPb
	 XsjIhF4jFDztL60p1ogZ7Pooxe+Ug06uEHQTNMQ0h989SR6GR/rxQ9qvmQsqrke4Xd
	 BLQ6/rkofD+0A==
Message-ID: <sashiko-outbox-294007@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] leds: rgb: mt6370: Turn off unused indicator outputs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Inkinen" <erik.inkinen@erikinkinen.fi>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <b660e401754b0db8452f91fe8559a117477ca544.1798725461.git.erik.inkinen@erikinkinen.fi>
References: <b660e401754b0db8452f91fe8559a117477ca544.1798725461.git.erik.inkinen@erikinkinen.fi>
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
Date: Thu, 31 Dec 2026 14:19:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] leds: mt6370: mt6370_leds_probe() counts and registers
  disabled DT children
- [Low] leds: mt6370: inconsistent ISNK4 and unused sink policy when
  count > 0
--

commit 97c4323f30ce17d3e15aca581ccdfb5a30242237
Author: Erik Inkinen <erik.inkinen@erikinkinen.fi>

leds: rgb: mt6370: Turn off unused indicator outputs

This commit allows mt6370_leds_probe() to succeed when an indicator node
has no LED child nodes, disabling all four current sinks and switching
ISNK4 to software control without registering any LED class devices.

> diff --git a/drivers/leds/rgb/leds-mt6370-rgb.c b/drivers/leds/rgb/leds-m=
t6370-rgb.c
> index 2c0ccd1ba7fbe..26c4b217d00e4 100644
> --- a/drivers/leds/rgb/leds-mt6370-rgb.c
> +++ b/drivers/leds/rgb/leds-mt6370-rgb.c
> @@ -908,11 +908,12 @@ static int mt6370_leds_probe(struct platform_device=
 *pdev)
>  	unsigned int i =3D 0;
>  	int ret;
> =20
> +	if (!dev_fwnode(dev))
> +		return dev_err_probe(dev, -EINVAL, "Missing indicator node\n");
> +
>  	count =3D device_get_child_node_count(dev);
> -	if (!count || count > MT6370_MAX_LEDS)
> -		return dev_err_probe(dev, -EINVAL,
> -				     "No child node or node count over max LED number %zu\n",
> -				      count);
> +	if (count > MT6370_MAX_LEDS)
> +		return dev_err_probe(dev, -EINVAL, "Too many LEDs: %zu\n", count);

[Severity: Medium]
Does device_get_child_node_count() skip disabled LED child nodes?

device_get_child_node_count() calls fwnode_get_child_node_count(), which
counts every child node without checking fwnode_device_is_available(),
and device_for_each_child_node_scoped() below also iterates unavailable
children.

If a board disables inherited LED child nodes with status =3D "disabled",
count stays non-zero, bypassing the zero-child shutdown path and
registering disabled LEDs instead of turning off the sinks.  Probe also
fails with -EINVAL if total children exceed MT6370_MAX_LEDS.

Using fwnode_for_each_available_child_node_scoped() to count and iterate
available children would match the commit message.

[ ... ]

> @@ -934,6 +935,19 @@ static int mt6370_leds_probe(struct platform_device =
*pdev)
>  	if (ret)
>  		return dev_err_probe(dev, ret, "Failed to allocate regmap field\n");
> =20
> +	if (!count) {
> +		/* Clear the enables before taking software control of ISNK4. */
> +		ret =3D regmap_field_write(priv->fields[F_RGB_EN], 0);
> +		if (ret)
> +			return dev_err_probe(dev, ret, "Failed to disable current sinks\n");
> +
> +		ret =3D regmap_field_write(priv->fields[F_CHGIND_EN], 1);
> +		if (ret)
> +			return dev_err_probe(dev, ret, "Failed to set CHRIND to SW\n");
> +
> +		return 0;
> +	}

[Severity: Low]
Should omitting channels in DT have the same policy whether count is zero
or non-zero?

When count > 0 and only a subset of channels is declared (such as led@0
without led@3), this block is skipped.  mt6370_led_register() only writes
F_CHGIND_EN when led->index =3D=3D MT6370_LED_ISNK4 to leave undeclared ISN=
K4
in hardware auto charge mode, and undeclared F_RGB_EN bits stay untouched.

Either partially-populated boards with 1 to 3 LEDs still leave unused
sinks and ISNK4 automatic charge control active, or forcing F_CHGIND_EN
when count =3D=3D 0 disables hardware automatic charge indication on boards
that intentionally omit OS-controlled LED children.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/b660e401754b0db8452=
f91fe8559a117477ca544.1798725461.git.erik.inkinen@erikinkinen.fi?part=3D1
