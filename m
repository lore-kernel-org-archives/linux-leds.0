Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798893592;
	b=BGxiCJrefn215FXnoZN/W/sU//aG8VT9sngOlC+7oPcmXseKvIJQQp8stszlKqzgU3BA
	 cDTv2R4UhtzhAQxFWhVNcIgWpEhw8RqbqrDL081tQRik35Yk/szDbrAwl9aUNkPIx0ZEN
	 sFnh0ea3qXO2/oaTTq8KC4FUzuO6qA9Ohy3Dk3ENkipABdlHIoL5rwwA3WEAP61sPX6LL
	 eEBkwFTGPvMStoO/on3p97m+a4V7fsqWmrT51DqTmmFF7B435fDp0KHJRN15unXBJSco5
	 Mo6YNDfrajxZY49ev058BgTH2HR+2qupQ/X5UZLNUjPaChpWPLGCSDJ4yB72bVoir4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798893592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zGmGW7H+/wUHqBe0PZX/3bFY9yacQhyQwFc8tDuMYjM=;
	b=CXJZQcFQbuQrK3/DZeCjUDGYm0ppzlLfY5aejKxTvDZ2pvZEsqxA7Q+om4FHxap0LS2t
	 gz1t597Ge6Yd3POWQbOJS5kANHX6nbgUA1jtLxspvXj5aLTNv8S+GYotLr1yOkaPBghIz
	 MAGRG9T4UMxo61M7TR6abZZS7+CDIvelOxHcKzNwBE9+KIE/Oyf6TJ5kwOaxDtQiptI6U
	 mR+sYIxKJy82yrhVks/efwj9CJN6p7/J8Mca5FXihJKpYCwC8gTs9fye1ZnnDgsQzRTAX
	 zEcghuUHW+wJwCSg1LwZZO53z8FVPcrd5WpOpnO+JvIB23c4lmpBBHwykQoJ1RoCYCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="E/xZ21Ro";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F19606A683
	for <linux-leds@vger.kernel.org>; Sat,  2 Jan 2027 12:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66F19606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E/xZ21Ro
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8665dbe1d36so6115310a34.1
        for <linux-leds@vger.kernel.org>; Sat, 02 Jan 2027 04:39:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798893591; cv=none;
        d=google.com; s=arc-20260327;
        b=fWEByP//7o6aFUOUQiB4HyIcTZLFznKRay0+d1m93GHM2hgXs0lmDycYJ7plTJLCte
         SwI8on5SGN5ZqtdEG2qoGLghvUd6Dg1YCxRJJn3N2kjMBE+tnt/j2f2FS2W28MRH1Z9K
         S4x6bHmAImWyqbCdH4098CEWZR2QUUyohDGjRckFsIfsTKewpNzHqFrk0q1KibxFdRhv
         tnHENKMJlH8nyzsd0jLKgN+JwvhvydN/cgvlZDNJ4xJd09XPmC6Wj3GrmEkc9RlPPR3r
         oDHyGO/Jw9Vukh4hWsxCuvJLCjCYonFr/E3llAXPmySUyr/FnjNWkk172mcFkleVJdC/
         hzog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zGmGW7H+/wUHqBe0PZX/3bFY9yacQhyQwFc8tDuMYjM=;
        fh=Mm/gd7I7e5mljCizvvGr02m9M2lgISUN/qFa0zzbVkE=;
        b=Q6VRicZI7hQG8vNQ+VeHhAv00OCT6G3Rmp4TGYoa34t9w83CIOKG4hMT1BUVwCujo0
         FbBdwq+5zcid03AaMR7NGqRtWsUXyFd4NLGJCn1Q8RrEwUsLFf/YLLaC0HXka9Lo9Ka4
         OeT2yda1eMy4ncdSgrMs/SnEymMh+QQOUL08AHY/b+sjit4x/4hLY53V39vJY2B6ckQW
         Za1eayiJNLDVBEr1byI7qfwcujcQronWybUqN+XIpQuMIhmT+vBvfFcA5N608jwQVyVw
         oWuXHmVoYkbZg5t9xnwrFvEzxDQrum7adpS/opwm9Sxe/Ct+1hxi646OtR7xrEZ9JhHw
         Ew0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798893591; x=1799498391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zGmGW7H+/wUHqBe0PZX/3bFY9yacQhyQwFc8tDuMYjM=;
        b=E/xZ21RopirDgsnHeQX1a4hSLVMAlJtCoZ+SqurBgP8cJS52HxgaeyClpkPr7uy2Yz
         wRuYJ1KOGaIGHf21lFjB5iI/wBO5qyGYfRql+t4FTds/yYMxoR8Wdmn8633N2Jo16bL0
         4VnvoHI966b26LT+m1xwpZE8WbtBwW7eOFqjBuqFSeIVAcw+eXKJcajCD9Hk+WmW7k7I
         /U2HjsS2FSmmHw+r5XwrQBd/OJL+nll2syGtcHWutOc5FoocYmlJyoPbiN681txANtfn
         KKD+taMrdoOIP2YZmbvhFzYBPLQ4fbEqmSUBI/B5HD6Cb7p+/F2ZLdy6onDqp1I3PdoM
         EVpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798893591; x=1799498391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zGmGW7H+/wUHqBe0PZX/3bFY9yacQhyQwFc8tDuMYjM=;
        b=ICfm7zNuVtMTdaPQVeLVdFp6hgLQWZPUoVxnhQAdWt011guWMaMlOpsafsjNlR25jZ
         iIwYPD9jZpjhjf7aCv3kkyRGwUnFwfxhuPoRGU15eES1dCtfctfxfb+TMuNi+6aAqo97
         SKoPSoioBAk3un48M08BfrVFuAA1juEcs6/vskC/375WFNsAksZVLon63sS/lvyt7SNf
         xHA8eqVpHDtpbWnYavEPb9O1kS9fAIElYJE4i5nDhU3kcGNLTqRCBzj7oBmdwE/QtYlM
         u0SIf1N6RVN7uYwRpVSUL3R1a+fnufbtVoX6mCXRPQNVu4IheClFoaY+YPoIoiyu/Qdq
         eE4g==
X-Forwarded-Encrypted: i=1; AL+hErH1uAZHDeETVW4criQGF13RbiRYDeRRpTKnYWGwqRBFYnHPW30pySChxTYQfu1iOSfeA+76eooxg0Zc@vger.kernel.org
X-Gm-Message-State: AB4q+uFKzVFb1pzMbIPHXcHx/HzFieFlvpcTyYHgV0hsq7tK6Lo3msAo
	Lhqr13O5pVsULnai13owKdB//v70ucCBe6uOnEHoyDusY6vEE3AF/9W/WBD/BXhUW+NCQDEUgMJ
	biEvqvNNktRLl3VIS0htS9YURwNqKMlA=
X-Gm-Gg: AZFdTZfvA46WzGLmkH7foO7fa02xpA2FvHyudCxDjhzVbz+/ZPiBoVnCQl5GEyrfLov
	7Sz69TfnzGcpGAuBPF6NAsP8c1YatxVqo9necFQnqNN33gg6L/qfN6h42DDWLHTOFnhdxGUXY7P
	AK1CiGpBZaflVIUrqYSnptRQatdGvYz4ieDUwik4Q4MWKNMKqGk1L9pycu+DzHcempXmSzP8S6z
	in2JgzvWpkFXrLOuUbsXol8xfOaeN+AETfQJEgLiLX+OSXjUnB0pbWbrQKIP36c/AYu9e9I2t+r
	8sW2NWMsuvcLYqWgmyRCHr7vYCGdXM8bA8h0gw60KWbUeHeMmqe1FkedCuc/a8yDdDRHiTzv6Pc
	NFjg5Pmr6aQ25CRf0U4iIkbpilQvDyayvQIpJx48BIFkJt7ue09nAok1A4MymjHX+D/jJbI79Lc
	WeQLmSlpechihW19KUEWr5j7E=
X-Received: by 2002:a05:6808:6712:b0:587:8a9:4652 with SMTP id
 5614622812f47-589a0594323mr24279772b6e.2.1798893591271; Sat, 02 Jan 2027
 04:39:51 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20221212045558.69602-1-gch981213@gmail.com> <20270102121949.3089a87e3773d6f3@lapis-mainline>
In-Reply-To: <20270102121949.3089a87e3773d6f3@lapis-mainline>
From: Chuanhong Guo <gch981213@gmail.com>
Date: Sat, 2 Jan 2027 20:39:40 +0800
X-Gm-Features: Aa3M54q0CVOZpAPQXtsAaX0_qCIr7m1x05459lKqJHLy6bXqP1ygC5i9fjjZYJM
Message-ID: <CAJsYDVJzviGJSJJ3cHT+yQcOKmaHDNA_A9ujAgjwSAW8K0Dd3g@mail.gmail.com>
Subject: Re: [PATCH v4 0/3] leds: add driver for SPI driven WorldSemi WS2812B
 RGB LEDs
To: Utsav Balar <utsavbalar1231@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski+dt@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi!

On Sat, Jan 2, 2027 at 8:20=E2=80=AFPM Utsav Balar <utsavbalar1231@gmail.co=
m> wrote:
>
> Hi Chuanhong,
>
> are you still working on this driver?

No. I'm not working on upstreaming that anymore.

> I need it for the LEDs of a PamirAI Lapis One (RK3576). I have reworked
> your v4 along the review comments: the colour order comes from the
> compatible, as you and Krzysztof agreed,

I later felt this idea was annoying to implement. There are so many
WS2812B clones with unknown vendor and model names. Figuring
out the exact part names will be difficult so it's likely to end up being
the ws2812b-rgb form which is already NACKed...

I don't mind seeing how far the original compatible idea can go.

> the color-index property and the
> remove function are gone, and a data bit is sent as four SPI bits, so tha=
t
> the timing fits the current WS2812B datasheet.
>
> If you don't plan a v5 yourself, I would like to post mine. Your vendor
> prefix patch stays yours, and the driver keeps your copyright line. If yo=
u
> would rather continue, I can send you my changes and test on my board.

Go for it :)

--=20
Regards,
Chuanhong Guo
