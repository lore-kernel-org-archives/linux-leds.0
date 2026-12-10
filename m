Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931403;
	b=069QyOAjBvgsVg96BtAob08UWPJduq3lBTZ+uQyBinEN4YZUt5VnSBnsvtF4z4MUK90Z
	 Y6K5LMj6MYA5J6MXliNFLWaqujL9KDIWo7XTEtEYmIMinMV6m1OZWimMt1fjD8wCrxlqb
	 t6qzVnuxLfEh38rl/bzD7y4PT55VKX6uy/4YGRCSZM+iCcdSWnss/zsUN63FmmI4au/Mv
	 GkquB9/8MHb1MusTQvZZqe5foxMih3iNUB0OPAvgu2MPRWmooazG34ukeTmKc6vAoApTM
	 QfHTCTqVmfOD8FpjVlFKTwfz9AXZ2PWctXKNFj6Nwovh4Cn/sHz+kLxBR6aJacJLlIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931403;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CRi96rin69q7R9Wbj4Jk1ZK9CaGYUWQ8tl3GgRwioy0=;
	b=GoqIklYGaeYAu9EzGqbd84hyisi0gnWQ97hv3Cu919hH9eZYxlrnAOywx2MXbqwGx9QS
	 nw+ZL7TRCY2mbabai2VsgCSRTvpObXsxZeUatnmnew1J5aJQqOt/I6spnLBwXKNg+Lkkw
	 u5G1KVWyVmLFqB9TSMmS6eOZTy1+Bmb7ATsUkxDz8NwC0hGtgAr74jD72udzdL+hjxmrv
	 OsW3qjPWSgq1VLEpywxZMqszT7kMGD8HRNWBLWHKXpASnvTGgeYaJTzpP3kjZ+TTAm8ld
	 GjwuxEhweKYOCesO/xXryMY9an4i+X8HmWQJZyNAM0YsSzqe+40qMY1W03ypJcWNvJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xu0CvccZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6245606A31D
	for <linux-leds@vger.kernel.org>; Thu, 10 Dec 2026 19:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xu0CvccZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BE291F00A04;
	Thu, 10 Dec 2026 19:36:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796931403;
	bh=CRi96rin69q7R9Wbj4Jk1ZK9CaGYUWQ8tl3GgRwioy0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xu0CvccZLjgjG//kQbNL9W+1RE4RNLuzTqDVvb/t1pQpPeo1l/T2y5jjbQ/+JkXYA
	 dvHpRRo0j82LyMRZ8rniupqjhruBsTtaaKhYhxcYcwDLTg3pGJtowJUKqj2yGvRglr
	 7/C5yHUAt73/EF0tZA3ryH3C0E66i8lrKasbtB1anG+rdA+ceDKzh+YQf5cH5cqBEC
	 g1Qgfae+kdhuROhVvnHzRbec0XwEx7Axrz3bM0wKqeaoK1fg2O95ia2qp7lFmbjD5u
	 Q5tCXFh+V3cuso01/LfnSTGjEbnYrOakRpSe3vmb5l4UtTQN+sTS1BksyG48p8I4RN
	 cFk/8zmkcIZDA==
Message-ID: <sashiko-outbox-261933@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: lp55xx: Use gpiod_set_value_cansleep() in deinit
 function
Reply-To: sashiko-reviews@lists.linux.dev
To: "Francesco Lavra" <flavra@baylibre.com>, linux-leds@vger.kernel.org
Cc: lee@kernel.org
In-Reply-To: <20261210192712.1549149-1-flavra@baylibre.com>
References: <20261210192712.1549149-1-flavra@baylibre.com>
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
Date: Thu, 10 Dec 2026 19:36:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] leds: lp55xx: missing Fixes trailer for sleeping GPIO bug fix
--

commit 661f26a6e6446e37a07d4822a06e667944264e19
Author: Francesco Lavra <flavra@baylibre.com>

> leds: lp55xx: Use gpiod_set_value_cansleep() in deinit function
>
> Commit 7c977019c53e ("leds: lp55xx: Use gpiod_set_value_cansleep()")
> changed the lp55xx_init_device() function to avoid WARNs during LP55xx
> initialization when the enable pin is connected to a GPIO chip which can
> sleep (e.g. a GPIO expander). Likewise, the lp55xx_deinit_device() functi=
on
> should be changed to avoid a WARN during LP55xx deinitialization.
>
> Signed-off-by: Francesco Lavra <flavra@baylibre.com>

[Severity: Low]
This fixes a gpiolib warning when the LP55xx enable pin is on a sleeping
GPIO controller.  Should this include a Fixes tag?

  Fixes: 30dae2f98612 ("leds: lp55xx: handle enable pin in driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210192712.1549=
149-1-flavra@baylibre.com?part=3D1
