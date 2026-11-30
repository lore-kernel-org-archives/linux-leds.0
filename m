Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796062256;
	b=VPU3+db6RrbNEH7DP9PY0OOZvus7gidIzhCJMPd5zeaRWNWEZiDI9CBdLxWqf8qF73D2
	 NjDl76OVSzPyGhXjqfW9vb2sYMMIYO1kpS8/O0Jv9rkl8udkwShXGLRvaDtq5wbQ4EWDq
	 mG2xlM6wcYS3SNQq0K4jaiqC1N+6klZSmL5BCROtHx7CDxVXbWqxBF00R91Tyc4VpQdT/
	 0UNbIMx5eeCj7XM+KQMoMTYFoN45UK/f9jF826er4G65r+o1ZNWDdOo2Lkj/P7m+pvOls
	 +hMe9re6EMGkjsa9kqBRBEy/sLIjd+1sx8LZfJDLN+UuKhj8WnCu9fR25kr33sISFyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xCLfF0C83rbfmPcOkggOY80XGEu11TIDA55rQbMvMc4=;
	b=2rjg1NHXtLhJHDbHGDgCDB8JONibnxb5DTuymbwBoQojSDKt69FkJM5p+wbDL2Xvkb7i
	 tDOcIXY25YvRlFWloxdr4EDPpPbYl3xvShQ+PGJLBgPcx62AUaYd0H0UPTSrFPH57sWIU
	 XteOjcrgTmcf+Rs3T8BRm6PrYR1bL77l30IqzD5qQgEBEGu/0zPrSDUBsx5vFXS9gc4rc
	 fj13P6qj01hl8yaDFMxrI3qzTNUR3rFXVQxrR4WliB/aPYehoMED9txn82xASqM6MWjnw
	 3Plsdp2BGhMGUihn+17+xAk5EBVznTMOag/Dc8j1zkajuUWK/BptR9C5kejLc9gKwxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phxWZROX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 770DC606A320
	for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 18:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 770DC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phxWZROX
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c4203bbb1e9so1824305766b.3
        for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 10:10:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796062255; cv=none;
        d=google.com; s=arc-20260327;
        b=mwaojHe7vk9Ie+DoS0/9azkje4fOAi64n6D/6bPug5ZJWAErwYeSVOfbUyjNNIqIpW
         LCVjJ5EJsijMhI9GkTZBCbOqCaD6ObM4EvfJdudq6rQEG9TTtVFX4/rNe82mjt+cL+WS
         zT+CHjtosW2c/MY1M2esUrfS4KJWLKQOkhMX5DwY1NXanFJ59g3FpcuygpCW2l1uNWh8
         5+ovI6voXP0V+AK0K9bbUJ6M6IsnvjneUCCvLoU3pzkwTbAep/MsZu0VARE8ptZO5KhN
         gb5EFpjIdIuhnSuUHtW7euZNaJrqGIAMrBvAoDguNwsvmSugfXA0HjKUsKYr0plKbsV9
         v1Rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xCLfF0C83rbfmPcOkggOY80XGEu11TIDA55rQbMvMc4=;
        fh=nCCnsbvLkmpOxMOwtsvGs6XZWGSvfYMDkeY7k2M6SN8=;
        b=rFdxBuyavHuknShGtf1YU9y8RU02EoMZ8ogSvUiLdDSDy+5hWCQOopKhhwlF5gvsdu
         nMfYI1ZNaaRjAZZyOQi5GmPOp5KoYVyi6hsNkhDoznQDtEHZeuM/EzHuCo/yru4SF6ii
         2LyN76PnFciFpAofoLStm28n8mvS9BUg7e97rQn3v6iOAvsoWUfaqZrjPoMONfaTyumv
         y+VeFwBgAsCzzKoItRXgfGDgXkC8Fx+I5ePZlPmEueAwsLbDKCR0cMLu17RgxHadJzH6
         EsDqUlnspdUvE070llszRGpkR2Iy21FmFTYx7/xpvQBosZ9fYG0D0BdJnV4A8HG45IXW
         Z4kQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062255; x=1796667055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xCLfF0C83rbfmPcOkggOY80XGEu11TIDA55rQbMvMc4=;
        b=phxWZROXvg7SukroOB8IITrvaDpIMUlo/QMVOyGAiCOuQ/WDmAfqGubIzELNcUQwyC
         6srIiiaGQTgSJ3lhRBRm4HlhRcqsQHYRHP3zl4xcgrWzP+Zaaocm4dc2qBUDKw7X9pAy
         i47ROB4NOu0DX/he+q/igtSDe53auvuwFByRAHuhNKpclZobPM8SRugIQTZcWyiIM60U
         YNGKpYG1w3kjsHxWThvH+C5GRmaT9dZLgFK8z1O6KI1YNmsBKWx59lhJivSamGZNoEjx
         EP3FbT/6MTyjYBILe6hex8CvOsGXt2fyJVet6RwO0GksChMwJeiGxX8kxuDGw8YRwC1T
         NWVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062255; x=1796667055;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xCLfF0C83rbfmPcOkggOY80XGEu11TIDA55rQbMvMc4=;
        b=bFxgvxqmfBbGP8LKs//GiPgS2NcA7SzP90GG7voiYEadwV2ga/lrONzYRNNO9PMreo
         wqNpA9d4B7qnCIJrnLr1p36ldqY2kW9WZ3DD5WMHtpiFkhXtGsK80UPX2R3Gqc16Y1aK
         NdCQ/VlbX4zW+APXUc+aONMzeZNpYc5SvHvz8vRK9GLkNGi6nxurd+r0K3KoqBth08Yh
         IZe97fZP/qlCukk/5rk4JoabZ6bnYfuaEW8jvbpe9kPnLcxVoA7gVvTlBZYR0xNKcfmc
         DDGloCywGWKFuQuPuhXFUEDIHXJjCwSqJ/N9sjpTtOWeL1cwT/vBHbtshOF1gZMXQAj1
         UZoA==
X-Forwarded-Encrypted: i=1; AL+hErEnQJ7/0GWvvBDrTEs33bmrkKVIXfvc/v6H0u3damGhcG3q2P7qIeOqDjoljCLdcDsGBwLz31AFbHkj@vger.kernel.org
X-Gm-Message-State: APuU4Z8/4kgz7zEqJQg6+J4XRXxaUhVf7N8JzTyYwnkcF4jQOI7aaC/v
	pL69Z4inZtJcyj6HXizX03/XrVpMrkkFL97BqO+cGddCL+eSGq72NbftelfvEZtsjFcicWyqpQB
	ikvLuOhGqcys65GC/v4XdsVJZTMCMG0w=
X-Gm-Gg: AZFdTZfSh7WC6ACPrzcy/89LYZqokB7pS/Fb/1ebgebI1DQzq4k2aC5GFZFwfoDucGD
	xpcZez5niP7GkA/8UzKMtCmDxHTGgSBEWN/O+uF5P8cNbwtJ9cYup5/oN3Q/+cNL+WjudLnzoZt
	jLlPPu7BRKnChcP+7yOIh+SXqRB5Bgqp6cjQu17U5tCnix70Y2JvBWkjrDzJPDyhzfzVrxqBUg7
	BwwnSVyRonCaQiZCvBoUpoZ6XGsRF+aHaZfggk+A2E4ZjupCJ3fYRfjB9OUw7dChTsnGfwCkqX4
	wLvkFIgGK/5TJovSEOBAIDKVPCoZT8CkxylhBeJ/SdzHqqwDTGMgBowCBDRDHkVQ3ZpCPhCotu9
	UCKngCOVzMWJv+S5/Ldt1/gGibwoEjzCf8LROgxfz/Sd7IpVEtjYrgrUUAHhCU2EzjSuafK3vqS
	z/aBxap9LchJGeUwvQzgbtkRVoasaLyRO60god2gkn6TPKK40DIRFI9g==
X-Received: by 2002:a17:906:2b0c:b0:c51:22b1:e797 with SMTP id
 a640c23a62f3a-c513a5e20f4mr2291098166b.10.1796062254682; Mon, 30 Nov 2026
 10:10:54 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-fix-lp5860-dotonoff-register-offset-calculation-v1-1-ec1e78842380@gmail.com>
 <179568568416.32537.15684051697969054731@kernel.org> <CAN8Q1Ed697+gdNPdb4i2-p5NG-BkRTQv7GR-vnEbvGcoSbRM9w@mail.gmail.com>
In-Reply-To: <CAN8Q1Ed697+gdNPdb4i2-p5NG-BkRTQv7GR-vnEbvGcoSbRM9w@mail.gmail.com>
From: Peter LaDow <pladow@gmail.com>
Date: Mon, 30 Nov 2026 10:10:43 -0800
X-Gm-Features: Aa3M54qdiq6wgnI9Z6rn9VQaZ-hxEXIYkOfBrFd7RiXc64rIgYHBSh0ov0biNfQ
Message-ID: <CAN8Q1EfFPgKnfEKp0OhTrU9BYDZ41G3jFGZep=L0sHQ0ts4S2A@mail.gmail.com>
Subject: Re: [PATCH] leds: lp5860: Fix DOTONOFF register offsets
To: Lee Jones <lee@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Steffen Trumtrar <s.trumtrar@pengutronix.de>, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Also here, before I submit the updated patch, I have just one real
question on the last comment.

On Fri, Nov 27, 2026 at 1:57=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
> > From: Peter LaDow <pladow@gmail.com>
>
> Also, please keep lines within the 100-character limit and consider
> making this comment block much more concise - we don't need to duplicate
> the entire datasheet register table and repeat the C arithmetic in
> prose.

Fair enough.  I was quite verbose.  I've removed the block comment.
and corrected the C++ style comments.

> If you must provide this level of documentation, put it in Documentation.

I don't think it necessary other than to explain the math for the
patch reviewers.  Perhaps better to put into the cover letter on why
the original code was problematic?

> >  static int lp5860_set_dot_onoff(struct lp5860_led *led, unsigned int d=
ot, bool enable)
> > >  {
> > -     unsigned int offset =3D dot / LP5860_MAX_DOT_ONOFF_GROUP_NUM;
> > -     unsigned int mask =3D BIT(dot % LP5860_MAX_DOT_ONOFF_GROUP_NUM);
> > +     unsigned int line =3D dot / LP5860_MAX_LED_CONSTANT;
> > +     unsigned int channel =3D dot % LP5860_MAX_LED_CONSTANT;
>
> What's the difference between a line and a channel?

For the LP5860 there are 11 scanlines (line) each made of 18 channels
(current sinks).  The original code called these channels dots.

>
> > +
> > +     // Calculate the register offset.
> > +     unsigned int offset =3D line * DIV_ROUND_UP(LP5860_MAX_LED_CONSTA=
NT, LP5860_MAX_DOT_ONOFF_GROUP_NUM) +
> > +             channel / LP5860_MAX_DOT_ONOFF_GROUP_NUM;
> > +
> > +     // The bit within the register.
> > +     unsigned int mask =3D BIT(channel % LP5860_MAX_DOT_ONOFF_GROUP_NU=
M);
> >
> These comments merely state the obvious from the variable names and can
> be dropped.  Please also keep all variable declarations together at the
> top of the function without blank lines in between, and wrap lines at
> 100 characters.

Done.

> >       if (dot > LP5860_MAX_LED)
> >               return -EINVAL;
>
> If you used AI to draft this patch, you need to teach it about the
> kernel coding guidelines.  Did you / it run checkpatch.pl?

Is this in regard to the code above? This code is already present in
the kernel (see drivers/leds/rgb/leds-lp5860-core.c#L27-L28).

I did run checkpatch.pl, it only complained about the long lines for
the comments.  Which is why I mentioned in cover letter about
exceeding the line lengths for the comments.

--=20
To love for the sake of being loved is human, but to love for the sake
of loving is angelic. -- Alphonse de Lamartine.
