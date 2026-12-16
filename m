Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426372;
	b=f+yTeRc7rd4s7PaXNWtEVGO6JxVtoiY+K6oF/E0fIb7nk36XNJdl/B6o4hkK8LakaatV
	 Hl4bluCBq5ZfGlwHTR5bwVktjfcxoL9Dri3SXPg7AGoLs7tUGK43vDrA+0/N7hWMcYBF3
	 yyhmIw48N4T+Yz1s+JXYEQw2mDilxt/7x94/hOQFbkLJ6EmxwUYFWGbJcoed15aOQ+ttD
	 DDZJFRqo5AMv4sl3arMdErNCeSgNPKbmU8jA3KbbxVU7eSp3XJLInsnWVxSpM8ct8qnjb
	 COOvgF9Ar9uA4eAjU4X1eRm4UTHlNYliW1Jmoe938NjFDWiXQyA5KAKi1LNuQSvwzaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426372;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VFUbBOm20S2d/kyEEUunb94rWv3BfjJBgd8qxHk56BA=;
	b=0SeXZ14oiPvLdNjhwzbkNKhqSZlnZYric5IZ0CSm8J9tYGYWCL+R1LouT5ubWv+I6wOO
	 2p67mcesXoTDxGiM1xhfJDKLRmCTbtFUkGl0kiLSSgUeFr+kyHQGh3gy0vtEszSZTDvZB
	 s+jyIP/u8d1UvbX3dn+zKLC34M4O45uh0khpWhFXG5Q56PjqfDKo+m1Z5658cqUBwyl0e
	 0RQhffTLvixfJ8JVj6oTd8HqL+d+a5bLaa0X59I4qW+aTqVPp/l/7ozPiu+9VsCpsiSJm
	 vLB952iVWFUrjbUxYZZkr5qpEIkilAglnyhM44pkfRb2IAT2ukBL25HC5x27rGH15dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fl+ThfB1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89439606A31D;
	Wed, 16 Dec 2026 13:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fl+ThfB1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E92B1F00936;
	Wed, 16 Dec 2026 13:06:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426372;
	bh=VFUbBOm20S2d/kyEEUunb94rWv3BfjJBgd8qxHk56BA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fl+ThfB1n+OpjRbCeQh/gf8XoEKeaaPLWnF3qBinJwSDQJzo642mw/ZDA+8KR9iRO
	 nPqZhq6K29TA+NVKcotKcRZRxHkq9uCatiT0sWQOO7Vxy077r6SXP/OxMRVDfD+cpC
	 Nu0tZGZudYrIiEqtlynjA47eU2pW24p73c/bEP9gyPu1PFwoI6N2j1QZnN/HOn6EWr
	 +XcRyQ7E0Iz2k+/mRH9LR2YfvrvIXeKhfQuNP/4rtPIskwgEorir7SU5Ivny8djsQu
	 hKsxbh/Dp/N++iHCZSC93fJuAhy5v2De3HhwIqspUWcxjD6PJmyS5xub2qmPiOI56r
	 q4ny0YpvV38dQ==
Date: Wed, 16 Dec 2026 13:06:07 +0000
From: Lee Jones <lee@kernel.org>
To: Volodymyr Chapman <volodymyrchapman@gmail.com>
Cc: andriy.shevchenko@intel.com, pavel@kernel.org, griffin@kroah.com,
	hansg@kernel.org, andy@kernel.org, linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] leds: flash: Add driver for the TI LM3554
Message-ID: <20261216130607.GO87716@kernel.org>
References: <20261116180809.26946-1-volodymyrchapman@gmail.com>
 <20261117175745.11897-1-volodymyrchapman@gmail.com>
 <av1Ugv6BQYC3PS4Q@ashevche-desk.local>
 <20261209195516.11494-1-volodymyrchapman@gmail.com>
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
In-Reply-To: <20261209195516.11494-1-volodymyrchapman@gmail.com>

On Wed, 09 Dec 2026, Volodymyr Chapman wrote:

> Hi Andy,
> 
> On Wed, Nov 18, 2026 at 09:32:18AM +0200, Andy Shevchenko wrote:
> > Since lm355x has no fwnode support, I think we have no users for it
> > in kernel (there are no users of platform data either).
> >
> > I would move the driver to the flash subfolder (and rename it back to lm3556
> > as all those 'x' variants showed quite a confusion for the users and developers
> > as we noticed in IIO and have now even requirement to not make any driver names
> > with wildcard in it) and develop necessary support.
> >
> > Also the documentation Documentation/leds/leds-lm3556.rst needs to be amended.
> 
> Thanks, that makes sense to me. If Lee and Pavel agree, v2 would be a
> series along these lines:
> 
>  1. move leds-lm355x.c to drivers/leds/flash/ and rename it to
>     leds-lm3556.c (and the Kconfig symbol to LEDS_LM3556)
>  2. drop the platform data, which has no users, and read the
>     configuration from device properties instead
>  3. add the HWEN enable GPIO
>  4. register the flash and torch as a flash LED class device
>  5. add the ACPI ID for the LM3554 on the ThinkPad 10
>  6. update Documentation/leds/leds-lm3556.rst
> 
> I only have LM3554 hardware, so the LM3554 parts would be tested on the
> ThinkPad 10, and the LM3556 parts only build-tested.

Sounds reasonable to me.

-- 
Lee Jones
