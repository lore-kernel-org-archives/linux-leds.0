Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064341;
	b=wIZTqJKGMHTO3YMRqn6mgKsP/qltn5dcYE8pMzdK+QnKPG8ytCLq67I9dBWj9Pl1ZLFi
	 yyY0H8grkIecb6Vkyq1U2WRMeDhgL0y/6bFRw+AnjvFHhEvlosH5NqW8RY5BCE1Z9xK/5
	 87bv64UlHfbKnbgrQVK48Fj/2Z/Qkw2Q5kZcEwXVgRaV3ZxbAoMG/Cg9UGhBms+GeYTgG
	 Q0xJJv3AvB7dUIK8ps7Qf2OeRD4VRD2mTukSPcUFaCSK9qEDeQ9m8yb7gWfvyxaRGoFxi
	 m8ZOXzKz9h357ZCgOH6hxDgqby4tG5sIVyPIY4bg6eTYJfYlPzi6qhMW7QNi/uvp9oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064341;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z8S6FbckCXJr6kTyHgFrfOzdq+zu0UbYSt1TPewtSr8=;
	b=QVyym7k5nuwhnYK7nDis/DXzs7nYMsXeZLhcFoRTLLSUpYnItbDxwQWwUt6YXulT6iPu
	 RwPL6UArOsneEFi0j3eua8Nm5WD4C4uguc66OAt+tnrvW1iNFJR5TbINAlINVH+ORRZnd
	 L0JVzKREnDsUtfJ5OnnD3jr32B4RNJ5mWtzMtxoqjUyPyK8WoSMMa3aHk3AkVIHL7AGXi
	 bm8YRBao0JuBxC3Qbr+OnOyyZrkfW8jZydJ+/A/uDoGSrdKQm5LMuRJ3JJdtGmM1pgtEi
	 ALZjLAK8OXc4jtzKL7BQhDUnEbXw2IDfFpmWYvHm7vHOOQmlaSLDsx/OG8S1sr83cjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPBVKmzq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1064A606A31D
	for <linux-leds@vger.kernel.org>; Sat, 12 Dec 2026 08:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPBVKmzq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3A881F00936;
	Sat, 12 Dec 2026 08:32:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797064340;
	bh=Z8S6FbckCXJr6kTyHgFrfOzdq+zu0UbYSt1TPewtSr8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YPBVKmzqVwDw15mnvMzPKw9Y1v1PD/s9jdM5DJsO5qSm54zBqCuwns98nuQW7bWNI
	 cwwYp1r0Ks3PoMT8GVzr5cnGKeGU1VZciGmEkDC5qiP/jFth/aB3PrWR6CLQbZ0s5F
	 WNO+0cEz+gnsFG8AzczhCJLXiH7g1xkMpgovga75YZ550iHmn55Vq9/cOjhzL2t/0V
	 PfASOFvYsv4p3abyrx4VfkVB/N0ppM2Zt1NoQGjUNsikwsuRffmFW739n4k9sTLX2z
	 l+RyoH3tvUHos3J4pGRBOU5BP6VNflNd7XmzwuifPLw1hkfPhHH3d6SuJDbqnDtUji
	 CREq+OVnyrE1g==
Message-ID: <sashiko-outbox-265222@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: sc27xx: use managed mutex initialization
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingfei Cheng" <chenglingfei@foxmail.com>, linux-leds@vger.kernel.org
Cc: lee@kernel.org
In-Reply-To: <tencent_335AA233D84A3C3371563F039007608E3A08@qq.com>
References: <tencent_335AA233D84A3C3371563F039007608E3A08@qq.com>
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
Date: Sat, 12 Dec 2026 08:32:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] leds: sc27xx: commit subject description is not capitalized
- [Low] leds: sc27xx: unused platform_set_drvdata() left in
  sc27xx_led_probe()
--

commit e43b4e7254090e664edd4bd9dc8a6316ae7672cb
Author: Lingfei Cheng <chenglingfei@foxmail.com>

leds: sc27xx: use managed mutex initialization

This commit switches priv->lock to devm_mutex_init() so the mutex is
destroyed after the managed LED class devices are unregistered, and
removes sc27xx_led_remove() along with the manual mutex_destroy() calls.

> leds: sc27xx: use managed mutex initialization

[Severity: Low]
LED subsystem commit subjects capitalize the description after the
prefix, so this should be "leds: sc27xx: Use managed mutex
initialization".

[ ... ]

> diff --git a/drivers/leds/leds-sc27xx-bltc.c b/drivers/leds/leds-sc27xx-b=
ltc.c
> index 9a5977b62ca3d..e5204107a6b5e 100644
> --- a/drivers/leds/leds-sc27xx-bltc.c
> +++ b/drivers/leds/leds-sc27xx-bltc.c
> @@ -316,22 +316,15 @@ static int sc27xx_led_probe(struct platform_device =
*pdev)

[ ... ]

> -static void sc27xx_led_remove(struct platform_device *pdev)
> -{
> -	struct sc27xx_led_priv *priv =3D platform_get_drvdata(pdev);
> -
> -	mutex_destroy(&priv->lock);
> -}

[Severity: Low]
With sc27xx_led_remove() gone, can platform_set_drvdata(pdev, priv) in
sc27xx_led_probe() be removed as well?  Nothing else in the driver reads
the platform driver data, so it is now unused.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_335AA233D84=
A3C3371563F039007608E3A08@qq.com?part=3D1
