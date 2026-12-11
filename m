Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025725;
	b=P5q9DT+5ENCM4yCZFGuYwhTEtHFdZ5qzDoWGYD5GqbQGl8qGwjSkRzKRZJjiZkusHtHi
	 Or1OIMdr4JYHNMr8+iqL+CdpmV+C9P0PGkOJ6/8KMTTm57ZT5a57uVbbnJ2wTI+SfusYw
	 Iaqzc8hEWeZ8CphI1VBbKVY47q1ggVPsM7moz2NGreUJrTPIhGLftbZ9uKL650hylcEZS
	 XNBQegp+ONrIvytAynns4N4HBkzWF2sj8hhGqq2kmKD0tITVoOvCUfNnPKkxAk8tpGvIl
	 Z01PX3KxeQOKZOJH25a8t5uzzINbl54twjrQ4WwwQCUlD7+Tpt5Kuwix/q2Ds9ZueDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025725;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g04H1UpoEiW508eZBoj82DII6TSXBkhODKyNqVixPMU=;
	b=rJzlmRFjS35W8n0Pk2B2eb38MVS/mYpT6ksRAq0t2/I53laaXnxOfaxI0BOFa/+i8bv4
	 UUFQpT1snSFHf/ovHDQ38gUDNap2OAjVKJ4fpEJ6FscfxvbqFXyYUF3Pb054FiLRwX3nD
	 PxiEZl7WgGYJD+jVa+2XXycYfAJ+GA+tu8UC1b/VwYcatx0qNeirdX/9H802VsRj1K0C8
	 Z8XyifFNPpRZNwdu9rkxC4ncy8MzmUKcV2LpMfKCjOd4r/v8CIjD4pe11aNhYeWe6MRiJ
	 mYGZ8GGmnlHCcjD9kigJE7sC7goofP7jHrDgsNCYSmRLNGtoaEhNBv1WEnlfdZi6saw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G0YMu5p3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97558606A31A
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 21:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G0YMu5p3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 724C81F01563;
	Fri, 11 Dec 2026 21:48:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797025725;
	bh=g04H1UpoEiW508eZBoj82DII6TSXBkhODKyNqVixPMU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G0YMu5p3yXZM25njWEWppThQ0mCtZ1maAj3uHWujkE8yweKWB9XsB9LKw/kg9NZ5e
	 zmaavC6u+O/vX6nfJZR1r+sh1Pw5+lrxy5gpbjU2y4EGKZfPgUlcQ8i+MYQBTyVKsb
	 HSu9xc1E+OEW98dcd16fFi+UZ/Nq7AozQlEo3Iz32DOyfTmxLcwYxhlYQvKgQuIcQv
	 pGsKwr84x9QN9CNGNSnLGfAYspF1TsqaJcP7l28m0bGc0Li7Ejs8j6ltEHwMI2rEqG
	 o5ryZm/R4h04/Fjs5LiE5gFnWCF6B0EloAsn0QJsU/Nztxlj5sLPvRPuQqVkxJhK2R
	 nQ1YsjkociZAg==
Message-ID: <sashiko-outbox-264652@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/1] leds: multicolor: Adjust maximum subled
 intensity during initialization
Reply-To: sashiko-reviews@lists.linux.dev
To: "Armin Wolf" <W_Armin@gmx.de>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261211213336.430872-2-W_Armin@gmx.de>
References: <20261211213336.430872-1-W_Armin@gmx.de>
 <20261211213336.430872-2-W_Armin@gmx.de>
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
Date: Fri, 11 Dec 2026 21:48:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] leds: NULL deref on subled_info in
  led_classdev_multicolor_register_ext()
--

commit 7015fd7a8a9d346229ce3602d44952626b961719
Author: Armin Wolf <W_Armin@gmx.de>

leds: multicolor: Adjust maximum subled intensity during initialization

This commit moves the fallback from a zero subled max_intensity to the LED's
max_brightness out of runtime sysfs callbacks and into
led_classdev_multicolor_register_ext() after led_classdev_init() has run.

> diff --git a/drivers/leds/led-class-multicolor.c b/drivers/leds/led-class=
-multicolor.c
> index 8a74334a801a6..3a0be1fe75625 100644
> --- a/drivers/leds/led-class-multicolor.c
> +++ b/drivers/leds/led-class-multicolor.c

[ ... ]

> @@ -190,6 +170,17 @@ int led_classdev_multicolor_register_ext(struct devi=
ce *parent,
>  	if (ret < 0)
>  		return ret;
> =20
> +	/*
> +	 * The maximum global brightness value might have been changed by
> +	 * led_classdev_init() using devicetree properties. Because of this
> +	 * we can only adjust subled_info[X].max_intensity after said function
> +	 * was called.
> +	 */
> +	for (int i =3D 0; i < mcled_cdev->num_colors; i++) {
> +		if (!mcled_cdev->subled_info[i].max_intensity)
> +			mcled_cdev->subled_info[i].max_intensity =3D led_cdev->max_brightness;
> +	}

[Severity: Medium]
Can this dereference a NULL mcled_cdev->subled_info?

led_classdev_multicolor_register_ext() validates mcled_cdev and num_colors
but never checks subled_info.  In drivers/hid/hid-lg-g15.c,
lg_g15_setup_led_rgb() sets num_colors to 3 and returns with subled_info
NULL if allocation fails, and lg_g15_register_led() still registers mcdev.

With this regression, registration hits an immediate NULL pointer
dereference in the new loop.  Checking !mcled_cdev->subled_info alongside
the existing parameter checks before led_classdev_init() would return
-EINVAL without leaking led_cdev->dev.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211213336.4308=
72-1-W_Armin@gmx.de?part=3D1
