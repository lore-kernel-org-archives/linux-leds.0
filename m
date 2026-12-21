Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860243;
	b=hNPC9I+F1uYsdDUsdihm0xuZzVoSSG+0vjWrQNRsa+XwZpOYAth5hfeTiXp0J6lIyNpU
	 mpYcoOkz57mdksT9URxeLwCSdl4Il53x6bLrGps1QQUlMeBiZb1/gco2Y2EKV1GplNGhL
	 InlKnuunznCrBTE/hl9t4Ya7SEOxfA5ei1HfsIE5QU+uEmCaJqlCUA8FCq1YJ7iyeRpLo
	 P7nOxORpSW/flz3HILRVJebU86Ermck5Y9bSLlsuknWoAYATYhHxqKS7aoWn3IFjvPYg0
	 78Zn8Zf+MBsRvX1iA4rByq8O+p4Cf3ekygjWT66Ftcyg9/HgCB3XGXL8GdrFHrkDEXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860243;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=T8m46cMSiCoO4K4XEhmN6WAu9e5tHNOJbI4+qV34k+w=;
	b=mqtDrALLx+pUudBPWTBwkpSi0tdK6ZoUIPDZM5aoOPy8WUl07Ku18WhJqJ8N/Pn1sLRY
	 W19a2fod/6cCPlxT7CQTcHegPkvGBb0Ux3BFObVrzvUSQwRQna+6g0xtckBsf5vHNz9d+
	 eqnVAFZYqKOZN5BK26SoOXWrTC7l1o/ujBHN/VZ6iYsljZJcfizQvBvrTmphOoG8eAekG
	 hcH7sWSfMH8MKcAKiQM/7BebUQuKHib0Ogmh3CDhJMMrfI199jHdNFl9B8C9UeH7H3Oya
	 tx/v+fnBa0nPyDYJqwNV/bVfKYKklsymMxYkKnw+TM0DYAuOxWcnRbCaBT1YEd4Qqjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+JDwPg6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7135E606A33A;
	Mon, 21 Dec 2026 13:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+JDwPg6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD2AE1F000D9;
	Mon, 21 Dec 2026 13:37:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860243;
	bh=T8m46cMSiCoO4K4XEhmN6WAu9e5tHNOJbI4+qV34k+w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V+JDwPg6IiO0mc2NhVEuBZSnycKNnsKtSiX5cvBL1oES0mMCP+x+cTRgEAy3BZFAR
	 ihPKX8K4nrrOUYXbSkZXdCZygsGke3DF9AgZN1bdCPf59uaPWTkBHzOsyE8RlOysKe
	 9WfbYBiRSw/+VUnR9rBoqgn/ZNlWL/NCdG83G4SJnQYQm9MfVsrHCWgA4UJr2vU6iY
	 /LRbA6i8AMseaD6wQbAbUiHv9qxn1XmUuOYCDXgYnf4xfkbB+uMlpugF4l8ZPhxvGL
	 JEcUBgfJPijKvG21bimfYbcXm3NLd5WZgzysa0bfDY7T1iiuQyrlwxb/4wJFRrOnGM
	 i41lwehA+QtWA==
Message-ID: <sashiko-outbox-281714@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/4] mfd: sec: Add support for Samsung S2MPB02
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261221-regulator-s2mpb02-v4-3-23b95da1b2c9@gmail.com>
References: <20261221-regulator-s2mpb02-v4-0-23b95da1b2c9@gmail.com>
 <20261221-regulator-s2mpb02-v4-3-23b95da1b2c9@gmail.com>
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
Date: Mon, 21 Dec 2026 13:37:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mfd: sec: sec_pmic_dump_rev() reads INT1 instead of revision ID
  on S2MPB02
- [Low] mfd: sec-i2c: sec_8bit_regmap_config duplicates
  s2mpu05_regmap_config
--

commit b14dff8bb5f8ba1724cf0c1cef23bd8b7add4b32
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

mfd: sec: Add support for Samsung S2MPB02

This commit adds Samsung S2MPB02 PMIC support to the Samsung MFD I2C
driver, registering the s2mpb02-regulator child cell and skipping IRQ
chip setup.

> diff --git a/drivers/mfd/sec-common.c b/drivers/mfd/sec-common.c
> index 81d8ea86c5f2c..96f6f49c8133b 100644
> --- a/drivers/mfd/sec-common.c
> +++ b/drivers/mfd/sec-common.c

[ ... ]

> @@ -241,6 +245,10 @@ int sec_pmic_probe(struct device *dev, int device_ty=
pe, unsigned int irq,
>  		sec_devs =3D s2mpa01_devs;
>  		num_sec_devs =3D ARRAY_SIZE(s2mpa01_devs);
>  		break;
> +	case S2MPB02:
> +		sec_devs =3D s2mpb02_devs;
> +		num_sec_devs =3D ARRAY_SIZE(s2mpb02_devs);
> +		break;
>  	case S2MPG10:
>  		sec_devs =3D s2mpg10_devs;
>  		num_sec_devs =3D ARRAY_SIZE(s2mpg10_devs);

[Severity: Low]
Does sec_pmic_dump_rev() read INT1 instead of a chip revision register
on S2MPB02?

sec_pmic_probe() calls sec_pmic_dump_rev() unconditionally, and S2MPB02
falls into its default case, which reads register 0x00 (S2MPS11_REG_ID).
On S2MPB02, 0x00 is the clear-on-read INT1 status register, so probe
logs interrupt status bits as the revision and clears latched INT1.

Handling case S2MPB02 explicitly in sec_pmic_dump_rev() (returning early
or reading the actual revision register) would avoid this.

> diff --git a/drivers/mfd/sec-i2c.c b/drivers/mfd/sec-i2c.c
> index 4eec8f7ceee33..26e4ffd0c3d57 100644
> --- a/drivers/mfd/sec-i2c.c
> +++ b/drivers/mfd/sec-i2c.c
> @@ -79,7 +79,7 @@ static bool s2mu005_volatile(struct device *dev, unsign=
ed int reg)
>  	}
>  }
> =20
> -static const struct regmap_config s2dos05_regmap_config =3D {
> +static const struct regmap_config sec_8bit_regmap_config =3D {
>  	.reg_bits =3D 8,
>  	.val_bits =3D 8,
>  };

[Severity: Low]
Should S2MPB02 define its own s2mpb02_regmap_config with max_register
instead of re-introducing a shared bare config?

Renaming s2dos05_regmap_config to sec_8bit_regmap_config leaves an
identical s2mpu05_regmap_config duplicated in this file.  It also
reverses commit 1cea1b6b2c89 ("mfd: sec-i2c: s2dos05/s2mpu05: Use
explicit regmap config and drop default").

If a shared 8-bit config is preferred, s2mpu05_data could reuse
sec_8bit_regmap_config and drop the duplicate s2mpu05_regmap_config.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-regulator-=
s2mpb02-v4-0-23b95da1b2c9@gmail.com?part=3D3
