Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002650;
	b=i9wbvzt3fBB9N+hRqgUW/5RPhBKQrEYNpWqY30u0lG0errCrHbNtSvnqVYo++ZUXcewb
	 +qgHU+DwHUYCkq/V2R0Q78Xy1DTpFt80OOP9u9c1RlzDjTG9mOTL5imsiJfP9RYle+DpJ
	 l1rzYtg5pHbZbwfCNWKcsA362pAKZoe3JGON/Xsb2PsZZCDEOjL9veK/bNvU9ufV2by3W
	 7CJxuDHUSVniGZPm+7N45RyXlMzboHawNLu/2JqCgXtmrQgD+MRAnNMVW6vEF+0/jobf7
	 cFjHNEfZQ25A5Uocacz3hGeVQQRr3pORrRpor9ymesOukUv9mBm1R57XQWLUaQef8YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002650;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=RSRcHhqYWlWlse/pJM0l0PCsajI1rRU1Kt7UgC0Fmnc=;
	b=xtnOFQdkyQgIA5tVm81IEXQP31+xkcsYSyAe1nuHnRNioFXvfR8G6MfB9iHwI9g739rI
	 T32PMbbPi3+THLpQ7P4hJNobzMjiEyt6+pZjDPiAK3LQRKK1HC5PgPUPfCzxau4Y89ppn
	 LgOC9Z+EB1L6YM0Gop/bKgAebI/G+H3aR++3gGe9mIji5B0tjM4EWHs2gYwEeaPqP9oBY
	 4ABd/LqYrQ8s6qf+ovBU/7rTfvRfUwk+4SfYjanCN06NNGCOMH3F/eGc7cOlnzuELQ0/7
	 0dSx2D2CVZIWmhrJd9YEw2aBEm9YFNJaqH+3+mB++I7LcE3HcxQ1OiZnjTX/W8ZUcvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GuVH2hUC;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD3A606A32F;
	Fri, 11 Dec 2026 15:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FD3A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GuVH2hUC
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id C9ABC4E41970;
	Fri, 11 Dec 2026 15:24:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8892360223;
	Fri, 11 Dec 2026 15:24:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E069411ED0B8F;
	Fri, 11 Dec 2026 16:23:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797002640; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=RSRcHhqYWlWlse/pJM0l0PCsajI1rRU1Kt7UgC0Fmnc=;
	b=GuVH2hUCuSdJY1UtpF3+EvMhicsQ3gbA7cY3WDa4teLsyXFJTL2X0901NnpTDVJoTpyXI2
	i3LweO8lJdhYU+XjDln+0jZuhuxRl2Q4cgCUJSIkpFIu1YxXjp6QF70oe8zIjmThymyFcG
	3kBiOGJAir21ttr5KYhm7N8MxZeUghRwglAzhoEw8uCjnX7E5i338ZgDavJe4Lemszuwe4
	rXWEplQaXJrHspCdYRY3OXszMhc/GkX0IXxUUijEnYhL0fq3wHQE8puPBZVEs9pJSfzmDJ
	p0KPtYoPaMuP9WDQj7hudU8lemlG4h+J6vyisyekURVzNDxEI7mvb1OQKoP7lA==
Message-ID: <0eb8a9c2-7c28-4327-83e1-ae363dcbc675@bootlin.com>
Date: Fri, 11 Dec 2026 16:23:51 +0100
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 3/4] net: dsa: lan9303: add LED support
To: Paul Louvel <paul.louvel@bootlin.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
 Griffin Kroah-Hartman <griffin@kroah.com>, Linus Walleij
 <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
 Woojung Huh <woojung.huh@microchip.com>, UNGLinuxDriver@microchip.com
Cc: Miquel Raynal <miquel.raynal@bootlin.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Pascal Eberhard <pascal.eberhard@se.com>, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-leds@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org
References: <20261210-lan9303-leds-feature-v1-0-9919377d2b93@bootlin.com>
 <20261210-lan9303-leds-feature-v1-3-9919377d2b93@bootlin.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261210-lan9303-leds-feature-v1-3-9919377d2b93@bootlin.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Paul,

On 12/10/26 17:55, Paul Louvel wrote:
> The LAN9303 and LAN9354 have six LED pins, three per external port, and
> two for the CPU port.
> A single global LED_FUN field selects the function of all of them.
> 
> Expose the pins through the LED class, which gives userspace the
> expected interface and lets the netdev trigger offload link, activity,
> speed and duplex indications to the switch. When the requested
> indications do not match a hardware preset, fall back to software
> control.
> 
> The two chips have different LED_FUN masks and mappings, so use the
> detected chip kind to select the appropriate set.
> 
> Signed-off-by: Paul Louvel (Schneider Electric) <paul.louvel@bootlin.com>
> ---
>  drivers/net/dsa/Kconfig        |   9 +
>  drivers/net/dsa/Makefile       |   1 +
>  drivers/net/dsa/lan9303-core.c |  19 +-
>  drivers/net/dsa/lan9303.h      |   1 +
>  drivers/net/dsa/lan9303_leds.c | 544 +++++++++++++++++++++++++++++++++++++++++
>  include/linux/dsa/lan9303.h    |  18 ++
>  6 files changed, 589 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/net/dsa/Kconfig b/drivers/net/dsa/Kconfig
> index d62f0cccf13d..8f041254367c 100644
> --- a/drivers/net/dsa/Kconfig
> +++ b/drivers/net/dsa/Kconfig
> @@ -131,6 +131,15 @@ config NET_DSA_SMSC_LAN9303
>  	  This enables support for the Microchip LAN9303/LAN9354 3 port ethernet
>  	  switch chips.
>  
> +config NET_DSA_SMSC_LAN9303_LEDS
> +	bool "LED support for Microchip LAN9303/LAN9354"
> +	default y
> +	depends on NET_DSA_SMSC_LAN9303
> +	depends on LEDS_CLASS=y
> +	help
> +	  This enables support for the LEDs connected to the Microchip
> +	  LAN9303/LAN9354 switch.
> +
>  config NET_DSA_SMSC_LAN9303_I2C
>  	tristate "SMSC/Microchip LAN9303 3-ports 10/100 ethernet switch in I2C managed mode"
>  	depends on I2C
> diff --git a/drivers/net/dsa/Makefile b/drivers/net/dsa/Makefile
> index 7e637d56b35c..763ae3fa47bd 100644
> --- a/drivers/net/dsa/Makefile
> +++ b/drivers/net/dsa/Makefile
> @@ -9,6 +9,7 @@ obj-$(CONFIG_NET_DSA_MT7628) += mt7628.o
>  obj-$(CONFIG_NET_DSA_MV88E6060) += mv88e6060.o
>  obj-$(CONFIG_NET_DSA_RZN1_A5PSW) += rzn1_a5psw.o
>  obj-$(CONFIG_NET_DSA_SMSC_LAN9303) += lan9303-core.o
> +obj-$(CONFIG_NET_DSA_SMSC_LAN9303_LEDS) += lan9303_leds.o

I feel like it would be easier to do like the mv88e6xxx driver does,
and have the leds code linked into the same module as the core of
the driver. It would avoid exporting the symbol in this code,
and properly support the lan9303 being a module.

You'd have to stub the setup function when LEDS_CLASS isn't available
though.

>  obj-$(CONFIG_NET_DSA_SMSC_LAN9303_I2C) += lan9303_i2c.o
>  obj-$(CONFIG_NET_DSA_SMSC_LAN9303_MDIO) += lan9303_mdio.o
>  obj-$(CONFIG_NET_DSA_VITESSE_VSC73XX) += vitesse-vsc73xx-core.o

[...]

> +static int __maybe_unused lan9303_led_find_preset(struct lan9303 *chip, struct lan9303_led *target,
> +						  unsigned long requested_flags)

Networking uses 80 char lines

> +{
> +	struct lan9303_led *other;
> +	unsigned long preset_flags;
> +	unsigned int preset, i;

Reverse xmas tree please :)

> +
> +	if (!requested_flags)
> +		return -EOPNOTSUPP;
> +
> +	for (preset = 0; preset < chip->led_variant->n_preset_to_flags; preset++) {
> +		preset_flags = chip->led_variant->preset_to_flags[preset][target->led_num];
> +
> +		/*
> +		 * Preset must be supported and satisfy the target LED's
> +		 * requested function.
> +		 */
> +		if (!preset_flags || preset_flags != requested_flags)
> +			continue;
> +
> +		for (i = 0; i < LAN9303_NBR_LEDS; i++) {
> +			other = chip->leds[i];
> +
> +			/* Skip LEDs not configured, self, and those not offloaded to hardware. */
> +			if (!other || other == target || !other->en)
> +				continue;
> +
> +			preset_flags = chip->led_variant->preset_to_flags[preset][other->led_num];
> +
> +			/* All offloaded LEDs must be satisfied by this preset. */
> +			if (preset_flags != other->flags)
> +				break;
> +		}
> +
> +		if (i == LAN9303_NBR_LEDS)
> +			return preset;
> +	}
> +
> +	return -EOPNOTSUPP;
> +}
Maxime
