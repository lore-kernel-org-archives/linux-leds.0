Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797498542;
	b=z+nwbGH9W4aV34ksvtusVhoC76FIe1octvQ2/fDZXDqgHlZvt/hqbXsFeyOq4pZ684v0
	 XA4klnqRTWuWjX1RiK48wQISPKhGDxhuZgm6SziYLLzc8pLItu+Uj5fkiJolae6/I38Fn
	 H2qncyOx/Q33D0eavQae4/SPCS36ROFc6xsCy6IOn3Z+pcs8Ogp9jAeBbt888R9IZSxdn
	 6G36R7dZWYMG1DRcJLK4ktN9NyWfd1519ZQtuADNcbtd32/nhEBEjGquqSGI8+UzePu+o
	 sYXJXulB41j8USDSR9iiIshCspGXIKJiAncFQvXOQ/tQnr1gWj0hJlxP8Qom6rUvX8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=21ogcpTsvoI4dI+ff538MRUZ4KD6gfsjT5uvXHvxvzk=;
	b=NUCzqr924yBHGS2Z2MoUOT6FmtF6wRrPAK7L0NR16No8uZQW5jd/MemRUV8S7INtlT5Y
	 0es5MgjYSaPUjiem78TC8xEYLJTA6tTrZ/wphUfL3F+Clh2yoLfUg8qZjgyS/LXWVWERx
	 QYys3cEYr63Y/VA/qO4tAaDlT9OZyx4YtZm4sRZ8nV6NOkh690n1DB7zplBoesH5wlKWY
	 5MR2H4kd7YAvPDgWyLoNUXn9V+JvDEq/1w+7WiuDyl9Xo7o2QC0HuUaaA4/nnWGlzPL6y
	 WDa0+BP0eYyLfcpPnBJ4QruJmleVabgD0O/tMndwmQNm0fgrsMJjPucK+Z0YIx5FiVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=hifiphile.com;
	spf=pass smtp.mailfrom=hifiphile.com;
	dkim=pass header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=lrfEBraY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6772F606A32C
	for <linux-leds@vger.kernel.org>; Thu, 17 Dec 2026 09:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6772F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=lrfEBraY
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b00573377eso4179651fa.1
        for <linux-leds@vger.kernel.org>; Thu, 17 Dec 2026 01:09:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797498540; cv=none;
        d=google.com; s=arc-20260327;
        b=idAS2D9dhW5EWtrySGZtvFSv5oaF0raUF8NiwaKSPuHv8V+Ztjh1nLU4HnvR7pbzm1
         iFyNTAs3tQYdvyHYPye+Q3SneWxYAc85WOr3LpUsA3in2Fqp8SlakkmRXlbnryo4OrFJ
         ZfYnigGj6chW/7a87fRmwvgQlOyPJcbxNrA37tfldboiJ3on8km0MGXLejwWeidm9grh
         2tsBf4Vq6R6/UlRHlhIZJFR4ZwJoSCYs9NIXB/5iMv/kDxf2u0Qan8A+fULAQSthftiN
         LoiiFoNFfUbhTxo9J0ZX9A0WPytn0V3HWQXZnsvCdaG1PTHn4gHILzB3v/5A2Ezy5Fff
         kRLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=21ogcpTsvoI4dI+ff538MRUZ4KD6gfsjT5uvXHvxvzk=;
        fh=Xf/VKODBHhE5xQeMSOLkvijoCZkuJl1n7bm53ytzeJc=;
        b=Nu/YN3sz085bbu974k95nMhzM3o3XF788FrU4EaTPOKGolwyXcWEvoKg6Xt+JoXdV7
         8o1U9b+uiaqa7MtD4E/kX3RQX1JlLSuG8o4VPksIW3RSDJJfX0/qhtgoY6P4EGWygsub
         YuckvDOFEWDclRVOoWBMjMMzTCvdw6rxz4SoJzNyKb8wM/JK9Ml2cM/3RS5OiflB4WKU
         7Kbx+SzT4xUzFLZiqqS4m1Uyohwd20HqxPrWZqV7EIjAg9KdRusZUu9rcCfR3nMHl46G
         E+wEIB+RshzoWMTieUWAq0C9+NKDyGPSxmm0viCo8fqOdtjby+pFDQyyIjDk1RHFqFJv
         0B4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hifiphile.com; s=google; t=1797498540; x=1798103340; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=21ogcpTsvoI4dI+ff538MRUZ4KD6gfsjT5uvXHvxvzk=;
        b=lrfEBraYiqlhEm0Be4Lz+OfEptuIGCBOm8LxUFjg/ReVpq9Dn9bbnKpXbl6GDwlbAo
         io4uVhDXMYlY98dUoR8fh1V6b3A1B6T3Os39lJHAWknRI1bWzKwj40Eq0f7GlBclB1Ml
         j/7TNTbcM/z2MeKBbzozapE3u1PqIAbunrB5L56OA0wtYlqtWiaE4CTASTJ85FCCERbU
         +FVURMO8aeR1gC68OulzkYAKL2IbGW7C9db8vwMBA2CDS/EN7FZjtQKpFzd7riVCfYNR
         rxPwMQ9WBM1dCj3/DF/3cthRPsM/mMlEtvziNsDCFVFJ9ETThFtBKEKCITyPkq0DXg/m
         nhJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498540; x=1798103340;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=21ogcpTsvoI4dI+ff538MRUZ4KD6gfsjT5uvXHvxvzk=;
        b=avqxi8ai6B3U2mA2/VCOlELGxihfaHwDfQZFPXpxusbtxV70NeOC7oIrhyc9+0r7WG
         BlEnfco3UbPRGL3CxRqQ4nnv2O7ONrKretaFEIH6JN5Jx3ouFaX4EIsvApbW17bjLXhj
         X+OE/rHAbwhEP95xs2+0H0GZFDmGp3FwZLKfeb4BKqxwpeovOltMtV3fymGBMaKOFyzy
         ALstRTSqaYcaD1gYen08JfsDGb20uB70g0E9GC0RLxM/5OfCyefJGEKfA4W8OUgEU/7h
         W+XM+nool1RVFutqC1vJR53JDxabZe5FIajl+FcWHsLDHx7058jvfaT32JKKC4q3k4W8
         TYrw==
X-Forwarded-Encrypted: i=1; AL+hErGlSmhIEP1kg/0ya4AAHyU7du+3XTJPa1yMrcW4uKdCojl3EmGulymYmZXKRSXwY4GgcpTZklt0lS+L@vger.kernel.org
X-Gm-Message-State: AB4q+uGEgJu5pWfQ6tzVAlS/tuYrVk3LRjVq8oIKBPjV4P4akUt5MF/b
	9QfedlYYd6BkaedTjn00NhzcIibRNL5+sxUOK3zhPg5b8V2uy5g1/rweIjmDy2PH32QyMwfsey4
	eMYiPmYHJLFKI0C51740Oo1ssoXT8KLorZNLxUXf7dg==
X-Gm-Gg: AZFdTZc7Qrxbvkx16chCG9c/jJwlMk2Qdr6UUNrVXfz0oRUbvOlYEkiphILIMe34fLh
	nOocnr7dcIrrUvP+eIvy7LVQ8oFOcazoWzPzY8RmNGoNnvPKhFW6wM+HTaTqw13m4L4SFpQ0O7u
	FzTARQvG9zLf0ZMfSvCa6vgvXqSBmS5iNo8lU7i0Nx2+h4x/6F1PzqOUa3d+Rg8VXhszA4TqsGM
	awnLRxbBsHDYF/ZSkHG5upQSg7+TgFkXDT1Oo43Yb3G2aNT5yJTj3Z5LG3lnRFgs7VVYM3p+C5T
	+x1Km8/14erRmgrfahhFDCldsa+AqoczR0NDnw3hwfEaKnQj89Yxl23KMAjqjF3rDyXqORyr9jS
	CTcxpgJbpbXRjZwlp6g0sdMXsG/PbrsDOQJNhISSs6IMtAhMFF+cucWjP+w==
X-Received: by 2002:a05:6512:32c9:b0:5bf:d6b6:888d with SMTP id
 2adb3069b0e04-5c55aef5a36mr326131e87.18.1797498540661; Thu, 17 Dec 2026
 01:09:00 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2026121639-surrender-nimbly-dc51@gregkh> <20261216161551.1120431-1-admin@hifiphile.com>
 <20261216161551.1120431-2-admin@hifiphile.com> <2026121645-exterior-gents-8e58@gregkh>
In-Reply-To: <2026121645-exterior-gents-8e58@gregkh>
From: Zixun LI <admin@hifiphile.com>
Date: Thu, 17 Dec 2026 10:08:49 +0100
X-Gm-Features: Aa3M54pj6oAuckr01HSKvwUEx0hmp7KEvsOaez7EG6B1X7T9O1Ta-dNbEKCUbek
Message-ID: <CA+GyqeYW3caO32j5qRqyAsz4FvoDiFz=Hz+fTfJ3dGXhud_Eqg@mail.gmail.com>
Subject: Re: [PATCH] vt: keyboard: only set the LEDs of the keyboard being started
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Samuel Thibault <samuel.thibault@ens-lyon.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, linux-serial@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 16, 2026 at 05:25:03PM +0100, Greg Kroah-Hartman wrote:
> On Wed, Dec 16, 2026 at 05:15:51PM +0100, Zixun LI wrote:
> > Fixes: 5235552273e6 ("tty/vt/keyboard: define LED triggers for VT LED states")
>
> A 10 year old issue, isn't really a regression :)

I agree.

> > + rcu_read_lock();
>
> Why this lock?
>
> > + for (i = 0; i < ARRAY_SIZE(kbd_led_triggers); i++) {
> > + trigger = &kbd_led_triggers[i];
> > +
> > + list_for_each_entry_rcu(led_cdev, &trigger->trigger.led_cdevs,
> > + trig_list) {
>
> why rcu?  For an LED?  Are you sure?

I admit VT keyboard is not my strength.

It copied how led_trigger_event() walks a trigger's LEDs, as
trig->led_cdevs is an RCU list.

Dmitry explained that setting every keyboard is the VT's design, I'll
test his patch based on K_OFF mode.

thanks,
Zixun
