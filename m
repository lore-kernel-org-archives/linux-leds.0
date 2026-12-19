Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676515;
	b=Cw8MO746n8OGlafSCp/CGXtpse6Vsg0Q8KA6gYkvYnUBkRp2KxtxnCxYyP/sHL2SQLDZ
	 zOOp7MBxB+Mzgmfw5LbWELN11ZCfIIGwXazsTnwhcB2td7W5ZgDKehRQjkteeX+4cj44r
	 CP5MZffDaDeNeQEMRU9EoMEZuEVxCqLbGslq8RzdSKl/sG9iF57S8hkzSXdYpwvw+a+T1
	 KcOOFZOhRSZxGOdAwloQFR+SVgzEANWsPA3YUNUbRrpu6UnRE+stNOvgLzfUlSRSn9E/C
	 JWMLPmp6RbKLjyruGX3S2bqw/YuDWHJK4gpRoqID4BsZ/7Ythtpxyr9tCc9JK/eH6wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676515;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OhYm6M+w3uR3zhV81bVYV5DqeOdtcM8zEUE413hCsq0=;
	b=BKPVZhS/dQgPXo7tZZFRg5TBeyjy8IyKAMeLzIv3cmUwkgfwtE3Q+C2UnnKQaK2EZ6VF
	 spotu5jVClUYERH0Bal/KAuIdYJfjK/AX59ohwmv5XQDrsXI3dCSxFB6o48oO5yEb4r1u
	 BPjac+v1GcbLcGJuC+LwUsFhvxPsR4UBKD2Onj5V4ZmaOEcBZXmpax/jhL3zMijcUCqz/
	 DFHqAGQVD7a9aJAJuOEE42Wq0lbIDrR9FXgsf7wSO1TB0lVNljFykwvONJlUPkMtIcAzv
	 Uwju2AIW3U0Zwa1CXxOzfZAHvWO1w/0qjbW1Mkwr5N7UW5waJubWg9mByQn8cQUUQ8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V8cb/cBI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2229606A32F
	for <linux-leds@vger.kernel.org>; Sat, 19 Dec 2026 10:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8cb/cBI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7593F1F000D9;
	Sat, 19 Dec 2026 10:35:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797676515;
	bh=OhYm6M+w3uR3zhV81bVYV5DqeOdtcM8zEUE413hCsq0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V8cb/cBIyb0fNYuIWYuzZx6HLB+C/xb3eBD5WeHRIiOpn4GnBz8IpT5lE2V8GZR+p
	 WYUkyf58hye1kaWTqGQaGWitIuJe3+GXT5rNn1+Lkpyfwce60eu6mEPc+9HIkDSoLb
	 JDRkb4tl4NCMhcYbguGhim/E4ZZmIzhe08Bz5p5V4YKF5ZfCuFQKtGjJYOCMlMxuH2
	 U7jYp7WBWehDfd8pXYz7CM/uvd6IVnWlBMlYilYGNhy6u/r1VV5veokc2ddR0pKLnQ
	 OQbsI0R07Ai/iViSKhiVSrrwRXxAmP1sGBpIpzcTF5MBeF6NmlL+6Z6gEJ1aZZaB6X
	 SYg2UhqrMOg9g==
Message-ID: <sashiko-outbox-279346@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] leds: is31fl32xx: Register LED devices after
 hardware initialization
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jun Yan" <jerrysteve1101@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261219102632.120327-5-jerrysteve1101@gmail.com>
References: <20261219102632.120327-1-jerrysteve1101@gmail.com>
 <20261219102632.120327-5-jerrysteve1101@gmail.com>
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
Date: Sat, 19 Dec 2026 10:35:15 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] leds: is31fl32xx: unreferenced fwnode_handle stored in
  is31fl32xx_parse_dt()
- [Medium] leds: is31fl32xx: missing hardware reset on probe failure
  after init_regs()
- [Low] leds: is31fl32xx: missing Fixes trailer for probe ordering
  regression
--

commit 413b66a477bdd2ecfb7b0dc348f926b593332a4d
Author: Jun Yan <jerrysteve1101@gmail.com>

> leds: is31fl32xx: Register LED devices after hardware initialization
>
> LED class devices were registered in is31fl32xx_parse_dt() before
> is31fl32xx_init_regs() reset the hardware. A default trigger activated
> during registration may set brightness before the reset, which then
> overwrites it.
>
> Split registration into is31fl32xx_register_leds() and call it after
> init_regs().
>
> Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>

[Severity: Low]
This fixes a probe ordering regression introduced by commit a18983b95a61
("leds: is31f132xx: Add support for is31fl3293").  Should this include:

  Fixes: a18983b95a61 ("leds: is31f132xx: Add support for is31fl3293")

> diff --git a/drivers/leds/leds-is31fl32xx.c b/drivers/leds/leds-is31fl32x=
x.c
> index f1c514d41e0e3..e91ab8fb4e88b 100644
> --- a/drivers/leds/leds-is31fl32xx.c
> +++ b/drivers/leds/leds-is31fl32xx.c

[ ... ]

> @@ -440,7 +441,6 @@ static int is31fl32xx_parse_dt(struct device *dev,
>  	priv->pwm_22khz =3D device_property_read_bool(dev, "issi,22khz-pwm");
> =20
>  	device_for_each_child_node_scoped(dev, child) {
> -		struct led_init_data init_data =3D {};
>  		struct is31fl32xx_led_data *led_data =3D
>  			&priv->leds[priv->num_leds];
>  		const struct is31fl32xx_led_data *other_led_data;
> @@ -462,21 +462,37 @@ static int is31fl32xx_parse_dt(struct device *dev,
>  			return -EINVAL;
>  		}
> =20
> -		init_data.fwnode =3D child;
> +		led_data->fwnode =3D child;
> +		priv->num_leds++;
> +	}
> +
> +	return 0;
> +}
> +
> +static int is31fl32xx_register_leds(struct device *dev,
> +				    struct is31fl32xx_priv *priv)
> +{
> +	int i;
> +
> +	for (i =3D 0; i < priv->num_leds; i++) {
> +		struct is31fl32xx_led_data *led_data =3D &priv->leds[i];
> +		struct led_init_data init_data =3D {};
> +		int ret;
> +
> +		init_data.fwnode =3D led_data->fwnode;
> =20
>  		ret =3D devm_led_classdev_register_ext(dev, &led_data->cdev,
>  						     &init_data);
>  		if (ret) {
>  			dev_err(dev, "Failed to register LED for %pfwP: %d\n",
> -				child, ret);
> +				led_data->fwnode, ret);
>  			return ret;
>  		}
> -
> -		priv->num_leds++;
>  	}
> =20
>  	return 0;
>  }

[Severity: Medium]
Can led_data->fwnode be left dangling after is31fl32xx_parse_dt() returns?

device_for_each_child_node_scoped() drops each child reference on loop
advance and exit, and device_set_node() does not take a reference either.
If a dynamic DT overlay is removed concurrently during probe, dereferencing
led_data->fwnode in is31fl32xx_register_leds() is a use-after-free.

Pinning child with fwnode_handle_get() and releasing it via
devm_add_action_or_reset() would keep the handle valid.

[ ... ]

> @@ -620,6 +636,10 @@ static int is31fl32xx_probe(struct i2c_client *clien=
t)
>  	if (ret)
>  		return ret;
> =20
> +	ret =3D is31fl32xx_register_leds(dev, priv);
> +	if (ret)
> +		return ret;
> +
>  	return 0;
>  }

[Severity: Medium]
Does a failure in is31fl32xx_register_leds() leave the controller powered
and out of software shutdown?

is31fl32xx_init_regs() has already enabled the channels and cleared
software shutdown, and the driver core will not invoke is31fl32xx_remove()
when probe fails.  Any earlier LED with LED_RETAIN_AT_SHUTDOWN set is also
left on when devres unregisters it.

Registering a devm_add_action_or_reset() callback for
is31fl32xx_reset_regs() right after is31fl32xx_init_regs() would reset the
hardware on both probe failure and removal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219102632.1203=
27-1-jerrysteve1101@gmail.com?part=3D4
