Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231677;
	b=aig6zxAPct9Y4VFVEdgJdl4IiXtSld5EYtksKT9C0IKyARyE1CzlKyfcRtPaJfMWs8MU
	 encphygwCaWQ/YNwo5t7z1ik9xw+8wJP4WDjKZ5FLIy0qoqdtTOXVKGBOAmTQdboFyonZ
	 cKNYUIbiG/HIXVHiBK1VUZexGZtvAL57rwDXbcSsk5O/eUzLiSNboCq6Ki/bPAAR8B/O0
	 XxtVh6ldMOvL+iFeZECEq1tWAt4a4yqvsxCI66Ed/pJVXl6q46WiR7/fDTKo6p/XbKd3B
	 7nuxLEswHhpUHhbri3cx2BoCSjNtOYvqJnQzdgljGKxSZ2Y2r1nlosnhILhKlUl75zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231677;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p7sw4EeOCjvq5Mw/4T+848egj4imj2jIOtTS5GcRQBo=;
	b=uoNQ0141O8lDGj6cvPUOwYEl6vgf+hl6AvNgioFOpWvqWLHvcsS9LPYgLMB/BqVISv6B
	 UN6aRQpcCc6DkxgOgz5eJsvrjY+vsARS2mmABemEVAM24EO3lKHTjxYHFSP35W5yBiGBy
	 r5nJ6WdIwEo0c0tfxV+Z6ZpgZqBnmaiaouo+rLXu4j8ouF+3OUO+4vxHzc8FY9R2Z5MmA
	 gcqEusGYOTQCs8uTbGCuk9LJqNG0ziNkA5I/UvjipzIwNAgfGP2Q/qSDNvbaMsAB0Pv4L
	 aZRf9Ac0mLoJaP7KccmuI3VZHTOUsB5X6mKFgTI++ou/kEzsM8/3oGKmZtOPz5FMw0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AL/eugPV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 149D6606A32D
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 07:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AL/eugPV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F30A1F01569;
	Mon, 14 Dec 2026 07:01:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797231676;
	bh=p7sw4EeOCjvq5Mw/4T+848egj4imj2jIOtTS5GcRQBo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AL/eugPVzCyb1NwYLI8/iklsxNgoH+Lml25q9UgtEu4EBi/PPO91XwcuMCH4/Dz0x
	 99LjpdF1ULFQR3kYkEM0tkFLvdvwDOEXIChoB4HHxyvmzHUDKkK5VKTYok19qAVFGV
	 ByR/e5Xyzu0QfY7MM+igGOeM5bkKAaAfJ4JloUFLG+RXxWxEH/w+x310A+eLLycDmO
	 GH+K6uhPV4ZHi5cf5vok8Emg5z7X7H+6k1Xn4KbTKcjsqJYB3GYsTe93IPMnRbfInT
	 4jV0lR2wLDDqM0zI3jSGkFjeyceLiNulJr7VeINKQYny7WV5CWblgR+vfbFI2agJ0W
	 C9NQ9jiCQkKnw==
Message-ID: <sashiko-outbox-267951@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] ASoC: rt712-sdca: fix runtime PM and locking in
 the GPIO callbacks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Chiu" <chris.chiu@canonical.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261214064649.3158533-2-chris.chiu@canonical.com>
References: <20261214064649.3158533-1-chris.chiu@canonical.com>
 <20261214064649.3158533-2-chris.chiu@canonical.com>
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
Date: Mon, 14 Dec 2026 07:01:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: rt712-sdca: inaccurate deadlock rationale in
  rt712_sdca_gpio_request()
--

commit 2a125d82e87f782472e09bb7704e3b1bdf954339
Author: Chris Chiu <chris.chiu@canonical.com>

ASoC: rt712-sdca: fix runtime PM and locking in the GPIO callbacks

This commit moves pm_runtime_resume_and_get() outside gc_lock in the RT712
SDCA GPIO callbacks, skips dropping the runtime PM reference when the get
fails, and switches gc_lock to devm_mutex_init().

> diff --git a/sound/soc/codecs/rt712-sdca.c b/sound/soc/codecs/rt712-sdca.c
> index d2ca67390b040..5ca6f98bad6f7 100644
> --- a/sound/soc/codecs/rt712-sdca.c
> +++ b/sound/soc/codecs/rt712-sdca.c
> @@ -119,14 +119,19 @@ static int rt712_sdca_gpio_request(struct gpio_chip=
 *chip, unsigned int offset)
>  	struct rt712_sdca_priv *rt712 =3D gpiochip_get_data(chip);
>  	struct device *dev =3D &rt712->slave->dev;
>  	unsigned int gpio_pin =3D offset + 3;
> -	int ret;
> +	int ret, pm;
> =20
>  	dev_dbg(&rt712->slave->dev, "%s: gpio_pin=3D%d\n", __func__, gpio_pin);
> =20
> +	/*
> +	 * Resume outside of gc_lock: the resume path may wait for codec
> +	 * initialization, which can run GPIO operations under gc_lock.
> +	 */
> +	pm =3D pm_runtime_resume_and_get(dev);
> +	if (pm < 0 && pm !=3D -EACCES)
> +		return pm;
> +
>  	mutex_lock(&rt712->gc_lock);

[Severity: Low]
Is the deadlock rationale in this comment and the commit message accurate?

Every path taking gc_lock is a GPIO callback, and all three now call
pm_runtime_resume_and_get() first.  If codec init synchronously ran a GPIO
callback before sdw_handle_slave_status() signals initialization_complete,
it would still deadlock until RT712_PROBE_TIMEOUT in rpm_resume():

CPU0                              CPU1
rt712_sdca_gpio_request()
  pm_runtime_resume_and_get()
    rpm_resume() [RPM_RESUMING]
      rt712_sdca_dev_resume()
        sdw_slave_wait_for_init()
                                  sdw_handle_slave_status()
                                    rt712_sdca_io_init()
                                      rt712_sdca_gpio_*()
                                        pm_runtime_resume_and_get()
                                          rpm_resume()  <-- waits for CPU0

Because rt712_sdca_io_init() does not synchronously invoke the GPIO
callbacks, there is no deadlock today, but this comment could mislead future
changes into calling them directly during codec initialization.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214064649.3158=
533-1-chris.chiu@canonical.com?part=3D1
