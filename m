Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846136;
	b=AkOwaNGnrd7A73WvDjXuXTbLvNCH2u2mtBUCFvdbtSgpmnYyouKEDvbhCu8aLtqseTXC
	 5hPoO8vX3ekISZOiR6jznMNI7QQUMOgJOCSR0n7NRWwnZn5QgwS4TYtBvc0QmMWjzgiyD
	 96zrN0R82bHreRxdy/zc8DFXvRm24D9ACMp117JecKvXASx+x7XEtVUjlmuZWF12fDEUF
	 rbL/iFQArceO7oDlV1shP+NxEhMymtgIwo6g5kT8Xz+fNsUZjIP02VNkW2jNXYRapZScK
	 odN3tu/ZZ/bZB5QwRfAErJaj+Ozznh/K9rCaQoXFxjHWhsDFdIfbu0pZx0tE7fQJo/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OdIcwhzRNdhs1uQU66+W/7SDdJhNJpqhEdq7o0zSpgg=;
	b=3y8QKcF8UzKPNAQjpirbFe8JcN3CvYGjfOroyD8cdGsVCCjItXgAssRw4OjF78tR9kty
	 5q7js36Y3zZ4hLgADrLyxqOCFgLY04hO0VNw9f7JKKxdz4JIbPieLMLCU7QKAuKVJLcl1
	 GFEPdbHxL0PsoSEtGfRYflbZjrD3Ttpd9fsrjKEv4N0aW1jTLA7Fm3ySzgdmZmY7S8gIf
	 U/mZj7S9T5fGnL8X9lzMuEp9jxE7qdpt+YRfpPI8oVZeCmW46wANrzaRFhCpNC40CM66a
	 XRO6UEvr+40k0znBWnfvBpMpen0qzhy6+etLpiQOKtj6Ckm4C+vDWTnvTrs5CppNMig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p4zhzKuS;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D1F606A325
	for <linux-leds@vger.kernel.org>; Wed,  9 Dec 2026 19:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50D1F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p4zhzKuS
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso11099135e9.1
        for <linux-leds@vger.kernel.org>; Wed, 09 Dec 2026 11:55:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796846135; x=1797450935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OdIcwhzRNdhs1uQU66+W/7SDdJhNJpqhEdq7o0zSpgg=;
        b=p4zhzKuSi2WpyVL4l0/GH/+Lg6EVg1ZzoNKLpFlWaYAvlIk5Yyg5d0hl13y2vUaP6v
         4E9+6s9+Gsz0w5KM9iuh5Vjg8dUhC4fmH5EmPyM+MVN477FcTSeDX86kjvjwD6j1SkEb
         cDlZ2cnLdGY3NbSvqVM4zDsSMm0i6PZJTMn80pSUD7FaTPK/n54k8cm9XwiX4Pcv+59z
         VQibFbjwNwku3aWKKltUDuWiRAS1dCyJlMBP1cbs9dNzDByVHzcdCQjqK8ApXQKsph8e
         XPKCOtbxkgUQoMyicoljHXgTyF/i1MW+fZIxC4tEYSPWqy0MdnDfB2QTvTZgkXvLAvL7
         5/7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846135; x=1797450935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OdIcwhzRNdhs1uQU66+W/7SDdJhNJpqhEdq7o0zSpgg=;
        b=ibyK97dLCBuzDlKKSrMOdR/VrGR85EsqN31SYd3Zya1RzU5j9MXPaG27a18XAvcqB1
         GAt+Vl/xXHl/TpOzVqdiRzBOuxpW2rIh0wDC5GaEghSv6D+i7p5wB/7LZaMoWaW8w3dJ
         JFlyKh1WKH9HsFfRQRBJkuX/SYgzzbYSxAFg602yGjkTqbcwF6MDvPnM99qV4CnvadGN
         AgCGhE/w+uOi9IdrupsMrGgFZUwds+1J+KAUTmPxoIIcXZv01w0IrRhwEw+2m4cvQegT
         tjyKSTSWzD6emFO9h+NSOn/J2hkT3dv4DVRCugQowBrY0wBFXO5GwpJZDiWcbrnpGwd6
         L69A==
X-Forwarded-Encrypted: i=1; AL+hErFL3j5sgw0gMmRRrEXRsE5MTkSeKvUdP06TmOtwly4uzMDRMowQvm5LeKrxrGnVpXw+BZwSYoM+xIVS@vger.kernel.org
X-Gm-Message-State: APuU4Z90XCy3zyZqWuHNbsL+uZuYF+Tobfs9VovMU2/q2ZhFv95yTGnh
	pfd7wbJGKS7Guz+RqcK0je/i8MN9zZQeTGonFvMZKAU9x11s3KcUc997
X-Gm-Gg: AZFdTZcprMp/MwYyPDaCWAvPS+qIe1YbbBGZ72Vhw0at418HaV/X44sffrUo/lnOQK3
	2uideNkZRugYza837Ieqtmc1oWLwrtsn2qEwG5Mp4dWszLNWWYG38lCjk6bGgH6jbnQ1KjojLSy
	/+udIvHZYtcVfTl1S0sPfhgNmvuuj9kLOqqIKDyQMdxZCt6xLm2HqaXXPRfHr9uosrvqiUUSXho
	ZwaffEyXhNwmMMHEguOE8i40wmc0NLrZh0YzY2uCcz2nj11yoG7DzqnBHiUrTM+UvkP48vR8hHf
	2NJErZYPuolrskg9Qkmd+Glmx/W+aDybJH7dtushFMVWap2zK3JCTZ+nzJruljpARDVDOenyS8o
	nq+Lvpji1odTl4FDZ3e9+fcBYnAVcVgTpDioR55AIejGPgAeqe7Yh0JBqeX3HlaoZ3Qk8LKdGFL
	ob1uu9DC1bX5Cq6hB/3F5HIYK6RB5+KF2TZaJttM/C3xK1UEp9aOzuqvW/85zEWjgpbXxlzUSIf
	6BW7Dbt+PkebxVb+xYRwCslKEMOD6kMoLhBblZh28R4+0j4CJdZZKM3w/tC/GvIIMgq3Rq/GNlK
	UU3os/+ovkmRWN810JnY942sEN1ivPi1sHoeu0utONjy
X-Received: by 2002:a05:600c:4e4e:b0:4b5:d95c:2378 with SMTP id 5b1f17b1804b1-4bc0ed402bdmr71349855e9.34.1796846134530;
        Wed, 09 Dec 2026 11:55:34 -0800 (PST)
Received: from Kyiv.home.arpa ([2a0e:1d47:4093:b600:7683:1bc:68d0:66e8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02e38bsm8397025e9.12.2026.12.09.11.55.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:55:34 -0800 (PST)
From: Volodymyr Chapman <volodymyrchapman@gmail.com>
To: andriy.shevchenko@intel.com
Cc: lee@kernel.org,
	pavel@kernel.org,
	griffin@kroah.com,
	hansg@kernel.org,
	andy@kernel.org,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] leds: flash: Add driver for the TI LM3554
Date: Wed,  9 Dec 2026 19:55:16 +0000
Message-ID: <20261209195516.11494-1-volodymyrchapman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <av1Ugv6BQYC3PS4Q@ashevche-desk.local>
References: <20261116180809.26946-1-volodymyrchapman@gmail.com> <20261117175745.11897-1-volodymyrchapman@gmail.com> <av1Ugv6BQYC3PS4Q@ashevche-desk.local>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Andy,

On Wed, Nov 18, 2026 at 09:32:18AM +0200, Andy Shevchenko wrote:
> Since lm355x has no fwnode support, I think we have no users for it
> in kernel (there are no users of platform data either).
>
> I would move the driver to the flash subfolder (and rename it back to lm3556
> as all those 'x' variants showed quite a confusion for the users and developers
> as we noticed in IIO and have now even requirement to not make any driver names
> with wildcard in it) and develop necessary support.
>
> Also the documentation Documentation/leds/leds-lm3556.rst needs to be amended.

Thanks, that makes sense to me. If Lee and Pavel agree, v2 would be a
series along these lines:

 1. move leds-lm355x.c to drivers/leds/flash/ and rename it to
    leds-lm3556.c (and the Kconfig symbol to LEDS_LM3556)
 2. drop the platform data, which has no users, and read the
    configuration from device properties instead
 3. add the HWEN enable GPIO
 4. register the flash and torch as a flash LED class device
 5. add the ACPI ID for the LM3554 on the ThinkPad 10
 6. update Documentation/leds/leds-lm3556.rst

I only have LM3554 hardware, so the LM3554 parts would be tested on the
ThinkPad 10, and the LM3556 parts only build-tested.

Thanks,
Volodymyr
