Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401729;
	b=O1xQQbAYZxXUZV2mCk1z9lWrJtnOb6BusoF79BjUyiOQkGnREti8pVEak4wYRIDqyYYY
	 vKmAugjidg1r47Rv9X3S6jbo+dhoZZw+qeuQZVOf9Ky+9iY7W/I4BTjcPLPYzko0dfU+5
	 oA5Q5ZWFh85mlyK2X64aTA+em3mCT3bXHkOu70BnYCejCQUtvrvtoZ77/EGfb8WwIHw9W
	 3n8C5Bxc8EyaqPj3pzK322z8G8CcAgnx4DSvy6ecg4TlJN5bmqzTg5CRUT1qZCYH5scxL
	 ZHrYL0JwOLOF9IrGCF7FC5vsLHfUzWWrcywGcbH9gG9NqUxceS0nQxhB1p+IKdzHPxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401729;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pqKNEHCjnn+EZGE1oyXj/+/acT/O9szADXfd8NJ+IW4=;
	b=AN6In0ioebMT50g+sO6hyvuinSKgxFTFqGsgk0mY1HfoASda/WEtguy6Ff0c6/UY8FyT
	 xmfFVFw9BwgIgGB38FWZBzgPD6WToBwwCjz0VkjwH1M1F/kX3SlNojEDr6zBRJJKPrBqx
	 DQJxVBacmoxZm12ld/YQVgUvo4NCIFAJsC26VNf4vaLrATcFD91ZxTPzQGlrUw5F6y66v
	 urmX05b2YFbn0yN75EIQzdfXswPaQN9aksJazMC53lN5T9wX81pQRY3QhSQF8ljmnt4nX
	 FZHnpU3xJ5XDn1ph9yoLj/AnCS41qx2gHYYw6tmdZw1JA8TBd29ujeRzIt1SId6Cjew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D61PoYQ+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD23606A31F
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 06:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D61PoYQ+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD2AB1F00936;
	Wed, 16 Dec 2026 06:15:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797401728;
	bh=pqKNEHCjnn+EZGE1oyXj/+/acT/O9szADXfd8NJ+IW4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D61PoYQ+dhk0A/ZuB13cV8avD+6GMAa68UeKj5BbpUVblHDr5FsphYo8HFutzTWbd
	 3nShPEjmBr6laHl67jxqMvrMuffC+htPa/3G7fee+H3qp35MEQQ2Lb4M2ZemhZrAmg
	 MlJt2to8TULBPaz6tmQVsk6yr/Z4HJcP0RnR7Vpm+rqRVxxMr1SN8bJs5KVKv/NX7I
	 FNdSfE7CMVhAGWjwPMOGbApCRz/botM/wLvA/HUgOX7PxKOS0ow1obWagR0TnOXi/T
	 AQyyxPKlM4kUiTWjWwCFhq7PXOaLj7mO+ngJbqyF+TJMIoq+YOSzaYZPuHDhvxpSIB
	 AB28bD23/xWgw==
Message-ID: <sashiko-outbox-272277@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/3] ASoC: rt712-sdca: set the GPIO output level
 before the direction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Chiu" <chris.chiu@canonical.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261216054712.178992-3-chris.chiu@canonical.com>
References: <20261216054712.178992-1-chris.chiu@canonical.com>
 <20261216054712.178992-3-chris.chiu@canonical.com>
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
Date: Wed, 16 Dec 2026 06:15:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: rt712-sdca: rt712_sdca_gpio_get_direction() checks
  hw_init
--

commit e10a7241d16b4f65e2b440c267dda6d5704d630a
Author: Chris Chiu <chris.chiu@canonical.com>

ASoC: rt712-sdca: set the GPIO output level before the direction

This commit drops the GPIO request() callback so pin setup happens in
direction_output() with the output level written before enabling the
output, and adds a get_direction() callback.

> diff --git a/sound/soc/codecs/rt712-sdca.c b/sound/soc/codecs/rt712-sdca.c
> index df75f2446e9a6..55f60533099d9 100644
> --- a/sound/soc/codecs/rt712-sdca.c
> +++ b/sound/soc/codecs/rt712-sdca.c

[ ... ]

> @@ -168,25 +143,25 @@ static int rt712_sdca_gpio_request(struct gpio_chip=
 *chip, unsigned int offset)
>  	return ret;
>  }
> =20
> -static int rt712_sdca_gpio_set(struct gpio_chip *chip, unsigned int offs=
et,
> -			   int value)
> +static int rt712_sdca_gpio_get_direction(struct gpio_chip *chip, unsigne=
d int offset)
>  {
>  	struct rt712_sdca_priv *rt712 =3D gpiochip_get_data(chip);
>  	struct device *dev =3D &rt712->slave->dev;
>  	unsigned int gpio_pin =3D offset + 3;
> +	unsigned int val;
>  	int ret, pm;
> =20
> -	dev_dbg(&rt712->slave->dev, "%s: gpio_pin=3D%d, value=3D%d\n", __func__=
, gpio_pin, value);
> +	/* The pins are inputs after a reset, and the codec is not accessible b=
efore it */
> +	if (!READ_ONCE(rt712->hw_init))
> +		return GPIO_LINE_DIRECTION_IN;
> =20
>  	pm =3D pm_runtime_resume_and_get(dev);

[Severity: Medium]
Should this check rt712->first_hw_init instead of rt712->hw_init?

rt712_sdca_update_status() clears rt712->hw_init to false on every
SDW_SLAVE_UNATTACHED transition during runtime suspend, while
rt712->first_hw_init stays true and mbq_regmap retains the configured
direction to restore on resume.

If gpiod_get_direction() is called while the codec is suspended and
unattached (for example when reading /sys/kernel/debug/gpio), returning
GPIO_LINE_DIRECTION_IN causes gpiolib to clear GPIOD_FLAG_IS_OUT on the
live output descriptor.  Subsequent gpiod_set_value*() calls then fail
with -EPERM until gpiod_direction_output() is called again.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054712.1789=
92-1-chris.chiu@canonical.com?part=3D2
