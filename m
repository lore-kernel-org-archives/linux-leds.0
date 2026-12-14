Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231508;
	b=2vF6d7zTNoip8mMuhzOBD8CpCLbe9O6N+8gM4Ek7HCpLXBMWqEaykG5mk18sAImqDYB2
	 lcMr4Sjxk4AIfX9qG9J9SfGT4Mo3EozJ664tb4xoj30dqdMpcFTwpbf2jqSCg2X9tlwOA
	 uMN5kPZUJJQC2s9kuZPuzCmLe3m1Ei8Nb/BAa7uPNBVew8TGr7dSZKCv/DfxUQS+zn0GK
	 k0YYSOZgg5qQnU3ZxUGq3wJT+NvmtNLHrRdd3BPz/rRtqpnFtgTInPQ7xu+pVJjWENUmt
	 WdzD8+AvVe68arwKMzDzaUAShxMZvi/dthherItWaAHE0Dw7OIIlcdjhgFpfPHPUKtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231508;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NE48xxydkcv/VD06NmSC8FTnBr8HlFv1U3oEGFv7ZsY=;
	b=oFG5nrdBOO4AGwMaFcpW4IhJU2frGbmsfQQsfvX3XndotqXFi/fq1aEeYwLoyRoGG0k/
	 YiMKbclHzZjRGMcJ5c3SQyCc+TrOP0WcOV8rZfbKxdssxFV151MpcYmK6Mu8LChCKxVXd
	 hVfOlbLL5z1h91ZAcPgO7Rj20WDqERMG8B8BgDAYOpJRCptnOrODV4Tp6eT3FShqIfFA9
	 XqK44uspyEwYEi8q7ieYPujJqxOf4oJNtaZzOESZLoCua9MC/0Ba6jGESWFGDUAvVTdyp
	 zC30OuyoBJwpGgkHkkLgQn0CuMWzljrgHxc813nqMfAtYFEyQYqrJL94jy2f3I946qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPn6hOKm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED61606A31D
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 06:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPn6hOKm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D8121F00936;
	Mon, 14 Dec 2026 06:58:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797231508;
	bh=NE48xxydkcv/VD06NmSC8FTnBr8HlFv1U3oEGFv7ZsY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YPn6hOKmRMi5JW9aiMj3YT5r1mV4fqcHDCMXb7iFaYWC6yZYryuhPldDiO3M5+ifQ
	 p5+bmQhVqKgPi7JTag9WytWiuTaGLO3Vd49jBBVmgLVZY4BbTR5sdrEEhLqed1niiI
	 hqhK75rt0PuQOX2kSqZCtS0v6uBoy7XInQq6Wqhf1bZVNfnLcwuGam+GSFiuYIy/Ac
	 /h8iXD7IST2PzinFj68xkRaMK+8sjE71/QJZbvmPFPOZ5DG51e2zFzZRogY4NCGrM0
	 38GpLxH9A5Fbbx4yuKrSb/e1kIBvzIYRJbd8IiaPjmGOXMI6rcC3B2Rw7PTSYbgKSH
	 wG4kDgX1bXVTQ==
Message-ID: <sashiko-outbox-267950@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] ASoC: rt712-sdca: set the GPIO output level
 before the direction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Chiu" <chris.chiu@canonical.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261214064649.3158533-3-chris.chiu@canonical.com>
References: <20261214064649.3158533-1-chris.chiu@canonical.com>
 <20261214064649.3158533-3-chris.chiu@canonical.com>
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
Date: Mon, 14 Dec 2026 06:58:27 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: rt712-sdca: missing get_direction() desyncs gpiolib
  output state
- [Low] ASoC: rt712-sdca: missing Fixes trailer for GPIO direction/level
  ordering bug
--

commit 68795df89f8a6441d877a5b66477c1a567b69d7e
Author: Chris Chiu <chris.chiu@canonical.com>

> ASoC: rt712-sdca: set the GPIO output level before the direction
>
> rt712_sdca_gpio_request() enables the pin and switches it to an output
> before the caller has chosen the output level, and
> rt712_sdca_gpio_direction_out() does the same before writing the level.
> After a reset the level register is 0, so a pin driving an active-low
> load is briefly driven low (load on) while it is being set up.
>
> Write the output level first and switch the direction afterwards in
> rt712_sdca_gpio_direction_out(), and leave the direction untouched in
> rt712_sdca_gpio_request(). gpiolib consumers set the direction with
> direction_output() after requesting the line, so nothing else changes
> for them.
>
> Signed-off-by: Chris Chiu <chris.chiu@canonical.com>

[Severity: Low]
This fixes a hardware glitch on active-low loads introduced when GPIO
support was added.  Should this include:

  Fixes: e845b86c58e8 ("ASoC: rt712: add GPIOs for LED control")

> diff --git a/sound/soc/codecs/rt712-sdca.c b/sound/soc/codecs/rt712-sdca.c
> index 5ca6f98bad6f7..3547293828253 100644
> --- a/sound/soc/codecs/rt712-sdca.c
> +++ b/sound/soc/codecs/rt712-sdca.c
> @@ -152,10 +152,6 @@ static int rt712_sdca_gpio_request(struct gpio_chip =
*chip, unsigned int offset)
> =20
>  	ret =3D rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
>  		RT712_HDA_GPIO_EN_CTL, (1 << gpio_pin), (1 << gpio_pin));
> -	if (ret < 0)
> -		goto unlock;
> -	ret =3D rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
> -		RT712_HDA_GPIO_DIRECTION_CTL, (1 << gpio_pin), (1 << gpio_pin));
> =20
>  unlock:
>  	mutex_unlock(&rt712->gc_lock);

[Severity: Medium]
Does dropping the direction write here leave gpiolib's output state out of
sync with the hardware?

rt712_sdca_template_chip defines neither .get_direction nor
.direction_input, so gpiochip_add_data_with_key() initializes
GPIOD_FLAG_IS_OUT to true for every line.  After reset, however,
RT712_HDA_GPIO_DIRECTION_CTL defaults to 0x0000 (input).

A consumer requesting a line with GPIOD_ASIS skips direction_output(), and
gpiod_set_value() then sees GPIOD_FLAG_IS_OUT set and returns 0 via
rt712_sdca_gpio_set() while the pin stays in input mode and never drives
the load.

Implementing .get_direction to read RT712_HDA_GPIO_DIRECTION_CTL would keep
GPIOD_FLAG_IS_OUT synchronized with the hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214064649.3158=
533-1-chris.chiu@canonical.com?part=3D2
