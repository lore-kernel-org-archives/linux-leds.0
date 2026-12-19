Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674645;
	b=30tDsURH4h9T1TFxkdWUX3wll0KlMOY8HsDvTpsYaqjxHgdqZXWUGK3VtWAZdSvz0Lw8
	 zIu7nL0Zzelb1jR1JO1GDWjBhWcKCw1jSZeQnMAS8iLOsYGN0Nlb99TZOCicrpr8EQkwq
	 hEb/+mJ4kTzruUQfym8JVCQX4FNSq3oPXsBmpgbArMOTbFgrW7uX8b/CC/Ia/C+KPMYks
	 t1FgUwizn3sd3fmcP0lFxQ/sqravkKD5p5sq9yXiU9UpiznHtB7Ll6/E8Y//plwjRUfEj
	 dEKp4LhENbcIu9xFZC7CYjyzGQq3bnFoH820R5ekTwKRqf1r6sU5T+7aAnwxyoJCFIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674645;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bIxEsHas8+V3/ilSjgW52tRvaxExr41Kkpq5/XWons0=;
	b=fRgOWOzqlfgywuryildrBY8EMQoS99gqJGTLoAT2TcqyFfMDjiPy6JDRItkTcKVLlOHt
	 HrlmXoKvlpqesdgeP4z5av85e7mO3zblEmiDJrur9O8KHulA158fKEAeGvw88y+bU0ogR
	 fBtI+PypaZBpa++BJNXzZeO5cZoIzOeW4PiWOlxCoxE0DgSqwK4tnZoLDzN/+S5wozgQi
	 0hJoH9+40QXRhTLRQavZw0OlEU9FvxOPJPX5a+TNHC8uCqjhyawvti3jNCiQ35bAyI8XJ
	 K9X/Tr3mjWMXxVW7fOPHNZgUvkD88O2lM7yvX55qET3wGCj/ny/26HF1q8U/5NSZKtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bV3eMSci;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59A8606A32F;
	Sat, 19 Dec 2026 10:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bV3eMSci
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FE541F000D9;
	Sat, 19 Dec 2026 10:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797674645;
	bh=bIxEsHas8+V3/ilSjgW52tRvaxExr41Kkpq5/XWons0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bV3eMSciywZF2BKpzxcr8yQFV8CqtNxOjaKxeRVeq1FTdCsU9GlExVy7xsIxgOLcM
	 QIQ0zYDaoRKUVc0j7fYA7r6Ynbrl4FKSxorUi0UYNo430rXzCLzC9Ytm9Boqm/WNLp
	 G/bHeDnQ8prfPGL6nutpjv2LD2zZ1f/OZCU3ZwFTWeDnD00WA+EshYjzB8oErC8xBT
	 3A9kedukpYV9mBvSEmz8vbSbe3GNbZ9N5KIjSreips7pPqaPpI15fGQan0cpfbc+WR
	 WpI4GABRpLDZoP0m2X4eHHKbQ0E921KEfvRnfOHRuGrfXtGGveroiKhlHqvmB8vBw6
	 2vPt6e1Nt/OBw==
Message-ID: <sashiko-outbox-279316@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] dt-bindings: leds: issi,is31fl32xx: add support for
 is31fl3236a
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jun Yan" <jerrysteve1101@gmail.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219095622.112833-3-jerrysteve1101@gmail.com>
References: <20261219095622.112833-1-jerrysteve1101@gmail.com>
 <20261219095622.112833-3-jerrysteve1101@gmail.com>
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
Date: Sat, 19 Dec 2026 10:04:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: leds: issi,is31fl32xx: allOf excludes
  issi,is31fl3206 22kHz PWM
--

commit a9bbf8547a0dd98fcaf52a260a9c5a2830291fd0
Author: Jun Yan <jerrysteve1101@gmail.com>

dt-bindings: leds: issi,is31fl32xx: add support for is31fl3236a

This commit adds the issi,is31fl3236a compatible string, its datasheet
link, and the optional issi,22khz-pwm boolean property to the
issi,is31fl32xx binding, restricting issi,22khz-pwm to issi,is31fl3236a.

> diff --git a/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml =
b/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
> index 79b3f73c84e18..e02c284af7dc6 100644
> --- a/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
> +++ b/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml

[ ... ]

> @@ -64,6 +72,17 @@ patternProperties:
>        - reg
> =20
>  allOf:
> +  - if:
> +      not:
> +        properties:
> +          compatible:
> +            contains:
> +              enum:
> +                - issi,is31fl3236a
> +    then:
> +      properties:
> +        issi,22khz-pwm: false

[Severity: Medium]
Should issi,is31fl3206 also be allowed to use issi,22khz-pwm?

In drivers/leds/leds-is31fl32xx.c, is31fl3206_cdef sets
.output_frequency_setting_reg =3D 0x27, so is31fl32xx_parse_dt() supports
issi,22khz-pwm on both issi,is31fl3206 and issi,is31fl3236a.  Excluding
issi,is31fl3206 here will cause valid DT nodes to fail dtbs_check.

The commit message also states that issi,22khz-pwm is supported only by
the IS31FL3236A and should be updated to match.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219095622.1128=
33-1-jerrysteve1101@gmail.com?part=3D2
