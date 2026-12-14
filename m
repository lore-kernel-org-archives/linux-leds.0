Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246225;
	b=V/ST+zqg4EId4zN3a972EaZPSWy0prKNLCl6917okVhzphDf49uhDoMaeZLLc7RyCvcr
	 8Gmg+JPN1xWdWucPwG/rTVq7MpbFx4UN4U+ZwquxChkEVVAVacwe1lXShlzpe09UUsdwp
	 UybAECul4WV1jjUi71qfT6qRrbNNJNNt8EbOooDv3JwpRzlgK5z+WwiJUmgo9Z4WFkc5N
	 ne9GSyXnEWX4b+00dsje8tUM19o2Enut1uQkh0kXIzRBIBxyuDrJ5fy0bKS87dQvg+P8h
	 E4YYxT2i5R6ckK4FmZmj8VyGrQZNgm4xqY2KdeOGvyXppDMcWHv/T2kvIhD9f3PsVIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246225;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qxTcaEbORsHVtWSoZBl7XGGn2DO/Ut1aHfNtZBBA16A=;
	b=xZJQ1L+5bjwZzpVYelbTwpDTwACxAC16sXBl9EzR/nHe5iQ7v5rfHsCimy18dDIK3NNa
	 75Ft3gDEkDX0AzuwqjpbmZ20UKSqXEWmQlCc0omEc8QxsmzUw62kiP7P2A3UxrDMOvfmw
	 5pBSeTkCa+aK/kPmvOdcbufh6x26sVN3aLIufieSamKAVO0MiaKi8uXuVGbDvqev4cEVW
	 HXJ1Uta+KBLGOPuL8cP3khoArqVr2xT7QGgPuir/iFod2tdCT1JanJQZIjF+Iz3Cq+s9X
	 Pp65JibnxUJBeeRuyOvc+QiOvQdTcuzM5Z8W9FtBf2Zpjtlr9Ae3h+b02LwmZzcN7YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fK2A+RIA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EED2606A331;
	Mon, 14 Dec 2026 11:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fK2A+RIA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E79381F00936;
	Mon, 14 Dec 2026 11:03:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246225;
	bh=qxTcaEbORsHVtWSoZBl7XGGn2DO/Ut1aHfNtZBBA16A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fK2A+RIAWAZefM5aZWg5EAXM3q+7eoLOJrGTqDbqZb1EXUVl/T1Gzez5rEpGdeti1
	 IL+roGbZj0bMEcl/zTyP4S2f3rRcEcTSPdcl1scCSFg4lz2T2MprzD3OJg7ft9iq7v
	 GnwX8a3W+3/2i0HS0UXhY3rA2UHpC1/IqySXGObyvmC3NqcaNHQ0lQ64vYOroxCGGc
	 kKjrz1g3tAFVl5HTGJkKqDRZJXYuzXoKATfod79t9c/INE7T9r1HO9XwlvJGj/+pfx
	 CljF4r/SoMS0ENLV87FsBvS1V7QTpKDNnTDZKwNLfm1zUZy9OwbYM2+ftDoudJePuh
	 chr5jgT3MywxA==
Date: Mon, 14 Dec 2026 11:03:40 +0000
From: Lee Jones <lee@kernel.org>
To: Peter LaDow <pladow@gmail.com>
Cc: Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Steffen Trumtrar <s.trumtrar@pengutronix.de>,
	linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] leds: rgb: lp5860: Fix DOTONOFF register offsets
Message-ID: <20261214110340.GI4353@kernel.org>
References: <20261202-fix-lp5860-dotonoff-register-offset-calculation-v2-1-341a53c20e6a@gmail.com>
 <20261210101646.GC12361@kernel.org>
 <CAN8Q1EcPAPcQWTuau7a=J2kuR0dwGAGiywHnaN3iTgJ4=Dentg@mail.gmail.com>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAN8Q1EcPAPcQWTuau7a=J2kuR0dwGAGiywHnaN3iTgJ4=Dentg@mail.gmail.com>

On Sun, 13 Dec 2026, Peter LaDow wrote:

> I'm happy to clean things up.  Just quick question on making things cleaner.
> 
> Perhaps move DIV_ROUND_UP into it's own macro?  Something like:
> 
> #define LP5860_REGS_PER_LINE DIV_ROUND_UP( LP5860_MAX_LED_CONSTANT,
> LP5860_MAX_DOT_ONOFF_GROUP_NUM)
> 
> Then the code becomes:
> 
> +     unsigned int line = dot / LP5860_MAX_LED_CONSTANT;
> +     unsigned int channel = dot % LP5860_MAX_LED_CONSTANT;
> +     unsigned int offset = line * LP5860_REGS_PER_LINE +
> +                           channel / LP5860_MAX_DOT_ONOFF_GROUP_NUM;
> +     unsigned int mask = BIT(channel % LP5860_MAX_DOT_ONOFF_GROUP_NUM);
> 
> Or perhaps push all this calculation into a local function to
> calculate the offset and mask?  But I don't think that makes it any
> easier to read.
> 
> I tried to stay in the lanes already defined with the existing macros.
> Alternatively, I could rework the macros and get something like:
> 
> #define LP5860_BITS_PER_LINE 24
> 
>         unsigned int line = dot / LP5860_MAX_LED_CONSTANT;
>         unsigned int bit  = line * LP5860_BITS_PER_LINE +
>                             dot % LP5860_BITS_PER_LINE;
>         unsigned int offset = bit / BITS_PER_BYTE;
>         unsigned int mask = BIT(bit % BITS_PER_BYTE);
> 
> Is this the cleaner?

A little.  What about?

	unsigned int line, bit, offset, mask;

	line = dot / LP5860_MAX_LED_CONSTANT;
	bit  = line * LP5860_BITS_PER_LINE + dot % LP5860_BITS_PER_LINE;
        offset = bit / BITS_PER_BYTE;
        mask = BIT(bit % BITS_PER_BYTE);

The bit part should have brackets too for human clarity.

-- 
Lee Jones
