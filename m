Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797677045;
	b=M3LI7+WYY/6dOQJ7vokytruALY3xyrG0lVSwyZLHzD7J1XGX4W7aOKd6Bb0xCxnnd3WL
	 CvXhdu6g/WCCYgSby1xwLEoeBdloZeQiyn8yaiGOyAdpsIMPidGnwqbXNcBX7YPZzX97A
	 qGxYavme9o4jjUPBblHXfwXgmyoDRbX0vfa0d8SNFN3vR96IFjl+nPI92IQ1T0vYko1RJ
	 jFgMn2Zm7ZpvR9LDaswPR6OhkS76zVRsBzGoyVqsjp/OPdCiCJ0O09D3jVt2glqVv1+d/
	 I8Rh0ZjyUPJ2Ae1/AkqfjX4N2JDkM2iBKMEDSyxYKj5tGd4R8lP1Al11UjxuVXuRFeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=vvVN8Sbe+N1UlMFETq6ivlGzDaC0ySXPWGs9RU/RUIU=;
	b=as1kT74Hpcc7TFX/8uQrYTZ3KvpRb3d5oGRj7JleZL/S6HuQST4JtQI+/hyb5vkSPH7J
	 16bJvqej0sbgQt9udS3/749R69DVUxji1m4lnl+ksN7vTOPZC2HlIa6vFzOhYJdIsAHdj
	 ve3FSsEbZm8KX5WqyYDpFV+fXjgI4bkZUW+xq9gH4LN0ig3XzPUXZEpiCVZcuNUAyAvvO
	 7ph9it/pR62eknMUpSJNiCH5dIFPSkn9ktAIPiyKzPKc+mmAY263S8VpdrY9wvMhT3jTk
	 8I50dwoVXTX4u55PMhFfdfUWUwHw3oLP4EkaIQMgRfbw+lrYz5IqIOdJprhO9RAybQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2i0Lm+x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE14606A32F
	for <linux-leds@vger.kernel.org>; Sat, 19 Dec 2026 10:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BE14606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2i0Lm+x
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so3457363a12.0
        for <linux-leds@vger.kernel.org>; Sat, 19 Dec 2026 02:44:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797677044; cv=none;
        d=google.com; s=arc-20260327;
        b=pQrOV6GN9AdzdYQhhexSWLaDO/nld4wBQTByIMxBK7Ecuc8AWotO/3gmSWSXovPBYa
         GFvoYA6/rwwAB1SrD9VPOEUMzt+jjtaOYG1s8t5kjnu3xJb5Jz2lVQD10PdnEtRW91Eg
         NmNPEQzvgtAoq9ChzmHEN7a4lJEbiUs7mLMX9LDX91IL81itnI5fHDKsFs727lN+Fm0W
         iVtUR3ROxA/vGlU+QrSPKexsmPlL9YTTRdP+kw9TETzt+Q+Mlq/8+CKB8BHGkgJG1k4d
         Tm8csajwwevZ90GdV8yhIb/lU9UoWHsRMo6TTv6XF+kN79YSeNJH8qt46FGQXfFI1c3j
         tSCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=vvVN8Sbe+N1UlMFETq6ivlGzDaC0ySXPWGs9RU/RUIU=;
        fh=PC73ScoTiSaT7os+LQvtGkl2tgKoj6RiJxiwJ3UXa30=;
        b=Swr49rpBmcDH/VaCiUmarq+sxnLRkn6i4GnyBn6NwRKMz77qx4DwHeOVjJE1+hdqPL
         MVslIiKeK/LMmmVE726f3vB20ZLtxS7Pn7RxeHuJ1/dvLNYDzn5vsYzTcIRCJ6YMWHNc
         pQJxqeO88xUBdmnmqdFFFInhpzPbCqDCqd6nSlsW8E9k7f73Nz1/ccvcikJYH1owMCCI
         ss8wA+0hjtmI+Tj6CMKhUIntB3+kK0gxBdDof/sGJ1Orw9CacuQ7omx7QjyG0fdPX08S
         WdSa1CKfmo5+94k2Bv0h30vj0jPSgLEe6+5qjPQIgD4DgwyFhvNJDBJALMewa+wMzE1m
         Ql1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797677044; x=1798281844; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vvVN8Sbe+N1UlMFETq6ivlGzDaC0ySXPWGs9RU/RUIU=;
        b=m2i0Lm+x5VGqp4BLhwMMOYiVr7VbeUgFpMIx2t9qII7qCoM1RKLVdkVoATfdJs2M5s
         SEasKy6h2SvU6TSxhaPnX47cAtl4p6VDvWtXf4vcAgN6afcWyZFZQYF6+qEZ76YjF0Wg
         AFFccc7J0PdSW6q4AscMJIJp3k37nqk/Pjl4/9Sm2dzZFSqMeVJyHQzuSt1NspoN0Kfq
         xNv0km5bvv06oxMDKro1jHxu1JS0feuYTl2m7ip2X+7Cpcm6mE2uBRobyaBNwU8an7Ob
         kV4Dvn1t5z5uIRRoR4xrjXfXd2M5zCw0BpxNGCTs2KhTgWHxXm1MW2WzoiaAyJnjOY0L
         7EAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797677044; x=1798281844;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vvVN8Sbe+N1UlMFETq6ivlGzDaC0ySXPWGs9RU/RUIU=;
        b=b5S/6CFm/OGkOuBSZlwl6wU2DtkU7FiRaWNNCKrheKTATvH2CN8YMOlHBlLQgjisAf
         eBEltkNU6GPxCHx81MeN8PdJziuwcZZ9AVxpETd8E4tJOhw3uJ1IbxvL8QEDQ01iIdTU
         0uKo/ktkwsjVVrqn42c6IC50aeKp2vZVhJh7PqB8VZ96SidrsLNWQMUkmYn1c4L9pvjV
         0iWwMNf96vT04PLUs1O9w0x+dE/jHxYPwFjHcQp+TPKnQXz2wLCWGYiA35mEBxndJF8U
         iODynhHVwZALOpkIncSdqFG3iZa/eSsugNenQx82/XVQOtQVtmzg81lg7YHhDkJctd77
         SJXA==
X-Gm-Message-State: AB4q+uF3STpu9ZlK2iNRN5Q9eu9WQio7M+tM+8h1QmjSFYDCllq37OOB
	A53QlA828P2z+4An15f5uW5oKzszZQSLUHHFjkoIpUY+TJlPLgDfAxZXoYsS43+WgLTglMnaCrV
	RBQVYeRuUd4Td74Sdrk++fsgGAI/SkOk4i74aVESQ4ZIn
X-Gm-Gg: AZFdTZfgTn97BiVGl/KNDgdVOx1LBm5J31dOMH4lXqXZIUZJl7eE5pAGWaJa95zYnEp
	BYkJEFOv1aOlsjcMf5wC07EeHG3R8PFJUXQ8NHvZPW88TKgc28KxlgdnyUTxSeeQ94+EgCzVm2m
	SD1VO3SlIVhh7yMnviyVdT0PBh5W4iGyy26DdR9k6cJ4eH+BuIbTDmHhPNUS/wFdJdck727aGM+
	laUCO+uFjvpPzfOThaL8FAPPMEIliDX9RGL7gDM+t++4Gvl8LpNmUdLxNqGeYwNefq+kcG0FMfX
	sv2yh482ux8hG0wy14pNqqyaV6NR8vR4G7l5hUPsKw0eAwV923ZIg01Wg41gMFEyE082B8e+7Ta
	7JEOyvSf8LbPQ20hDGj/rU3zgvokb4oyS4a5dn5moFpBh5OzqnCYN1HSADFGbYTGUCFf53B74Gn
	w4mG0/FcRWC9NldmtE1w==
X-Received: by 2002:a05:6402:1eca:b0:6b8:7dd3:b587 with SMTP id
 4fb4d7f45d1cf-6ce637db2ccmr514661a12.19.1797677043712; Sat, 19 Dec 2026
 02:44:03 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219095622.112833-1-jerrysteve1101@gmail.com>
 <20261219095622.112833-3-jerrysteve1101@gmail.com> <sashiko-outbox-279316@kernel.org>
In-Reply-To: <sashiko-outbox-279316@kernel.org>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Sat, 19 Dec 2026 18:43:52 +0800
X-Gm-Features: Aa3M54pDly31m1WnK6h2PbWyUx3LG57BIjJK1pgbBrHi7F9tztfEZCPGq3QwZbI
Message-ID: <CADOC9A9yyEuzhn8o3ekhVUa-zL8rMZqpnSyPjn9U0QWYkTLS3w@mail.gmail.com>
Subject: Re: [PATCH 2/2] dt-bindings: leds: issi,is31fl32xx: add support for is31fl3236a
To: sashiko-reviews@lists.linux.dev
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, lee@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Sashiko,

> >  allOf:
> > +  - if:
> > +      not:
> > +        properties:
> > +          compatible:
> > +            contains:
> > +              enum:
> > +                - issi,is31fl3236a
> > +    then:
> > +      properties:
> > +        issi,22khz-pwm: false
>
> [Severity: Medium]
> Should issi,is31fl3206 also be allowed to use issi,22khz-pwm?
>
> In drivers/leds/leds-is31fl32xx.c, is31fl3206_cdef sets
> .output_frequency_setting_reg = 0x27, so is31fl32xx_parse_dt() supports
> issi,22khz-pwm on both issi,is31fl3206 and issi,is31fl3236a.  Excluding
> issi,is31fl3206 here will cause valid DT nodes to fail dtbs_check.
>

The IS31FL3206 does not support 22 kHz. As documented in the datasheet
[1], Its output frequency register (0x27) selects 0x00 = 24 kHz (default)
or 0x01 = 3.6 kHz, so issi,22khz-pwm is not applicable to this chip and is
intentionally allowed only for the IS31FL3236A.

The driver's is31fl3206_cdef currently sets
.output_frequency_setting_reg = 0x27, which makes it write 0x01
(3.6 kHz) when issi,22khz-pwm is present. That is a separate driver
bug.

[1] https://www.lumissil.com/assets/pdf/core/IS31FL3206_DS.pdf

> The commit message also states that issi,22khz-pwm is supported only by
> the IS31FL3236A and should be updated to match.
