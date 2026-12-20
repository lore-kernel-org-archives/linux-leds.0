Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779048;
	b=3nGpbefb4mQscUdzFCkp/0ms+uLvoEY6dXRorD6KROHI7j4MExjcqWO8dvZA1ENaSBOV
	 mgNktEJ5BSvB+oXeiaVLs8se1gvI4CmBt9WOairXkOmno2hqGDrEDZMD5ozbKctg8AJUC
	 9ehndRZ6ZnAfyTHXLjzl07nAl3mCOP/hBk2a0f+rTeb1g2LnQuJHxplXMU2aq/f1QY2E1
	 CK/i0CFPHUN714EgYpS/4J6MXSN4cwz1WxW6SP2fmX5Y5cxP7W7gDm5PgKJRdCdPEUSdR
	 5lDPxkeFDfIOBFzy8jSLunhZL2A+GEr3We0uSfiwsKEZGB+kMT8J0jnz0FWVhV3XJBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779048;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pr4aLdUp35CvSQalL/xuRuhZ+QR5GO5TIg+I4CyOziA=;
	b=GAiXF9/EWb8RGMiYEn9V4R0C+XlF9HzBaByIOX/gIfzXWquqZwn+UvfN8rA0GSzaF2vS
	 S6b4WOn7ZoYkyDYus16GvM4XT/YHBw329fr8HLqcS3JIQkxhS3jc/6dTAaDlHApO5ZwdD
	 90nfrAf4e9sxFp4IPjtab++GDDKnpgrA1VglGE0Bx1YB2LYuZOkry6kY9nqNH8CDRPJeH
	 dap2DVwtGWvs5dd8jXGGQhI+PaRzjveS+UOCKKGMvmjM1567+Mmanl/n9yhVDBJCaqF86
	 06dOH5jl6iqos1iPCCdyrngWG0lXugLxmjO3uKh/lz7hBaPmP9KHKbqoILKvADnNUnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bww2AOpx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BDF606A31A;
	Sun, 20 Dec 2026 15:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bww2AOpx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFA9F1F000D9;
	Sun, 20 Dec 2026 15:04:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779048;
	bh=pr4aLdUp35CvSQalL/xuRuhZ+QR5GO5TIg+I4CyOziA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bww2AOpx3ZvIbqpJbJHz9nlKDbPR2+1gbpRaKvqw+kN0poLdUjeGVOxQbl5Kc56ur
	 rwGw4SwGmPXU+FKhqJJAjgm9ngg2sZOkcxPXHAzjVvE4AMtDJimFZ5mJ9SJhtfbu1r
	 Ujh9B4riKrsPwn2l1o9upqxjbvUIon2miv0to2XFf3/TZbV4H/z8EHywNDy3FbAzg1
	 aKrHj4SLO3SzqEjuGobaNfaXjx/dRBy4qVYAcpsC1EVr7dC+K8BPM9adgXoOzdNOHf
	 VBMi8+xUEA4MKtUFmOM6ZAaEvNIT+xPlTMvBl1QsbD7ytK07DiKt/vPy5P4eVwHVE/
	 xDW1JoFKjg3wQ==
Message-ID: <sashiko-outbox-280474@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] regulator: Add support for Samsung S2MPB02
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: mfd@lists.linux.dev, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261220-regulator-s2mpb02-v2-2-cc370e902cb4@gmail.com>
References: <20261220-regulator-s2mpb02-v2-0-cc370e902cb4@gmail.com>
 <20261220-regulator-s2mpb02-v2-2-cc370e902cb4@gmail.com>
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
Date: Sun, 20 Dec 2026 15:04:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] regulator: s2mpb02 binds directly as I2C driver instead of
  via sec-i2c MFD
- [Medium] regulator: s2mpb02 omits bb1 buck-boost regulator defined in
  DT binding
--

commit 009061d21b9fb9d85b81428f3e51cd08274e4325
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

regulator: Add support for Samsung S2MPB02

This commit adds a standalone I2C regulator driver for the Samsung
S2MPB02 companion PMIC, registering two buck converters and eighteen
LDOs while preserving boot-time buck enable modes.

> diff --git a/drivers/regulator/s2mpb02-regulator.c b/drivers/regulator/s2=
mpb02-regulator.c
> new file mode 100644
> index 0000000000000..f96c8e7aa08e7
> --- /dev/null
> +++ b/drivers/regulator/s2mpb02-regulator.c

[ ... ]

> +static const struct regulator_desc s2mpb02_regulators[] =3D {
> +	S2MPB02_BUCK(1),
> +	S2MPB02_BUCK(2),
> +	S2MPB02_LDO(1, 12500),
> +	S2MPB02_LDO(2, 12500),
> +	S2MPB02_LDO(3, 12500),
> +	S2MPB02_LDO(4, 12500),
> +	S2MPB02_LDO(5, 12500),
> +	S2MPB02_LDO(6, 25000),
> +	S2MPB02_LDO(7, 25000),
> +	S2MPB02_LDO(8, 25000),
> +	S2MPB02_LDO(9, 25000),
> +	S2MPB02_LDO(10, 25000),
> +	S2MPB02_LDO(11, 25000),
> +	S2MPB02_LDO(12, 25000),
> +	S2MPB02_LDO(13, 25000),
> +	S2MPB02_LDO(14, 25000),
> +	S2MPB02_LDO(15, 25000),
> +	S2MPB02_LDO(16, 25000),
> +	S2MPB02_LDO(17, 25000),
> +	S2MPB02_LDO(18, 25000),
> +};

[Severity: Medium]
Does s2mpb02_regulators[] intentionally omit the bb1 buck-boost
regulator defined in the DT binding
Documentation/devicetree/bindings/mfd/samsung,s2mpb02.yaml?

Boards declaring or referencing bb1 per commit "dt-bindings: mfd:
Describe Samsung S2MPB02" will have the bb1 node silently ignored by
s2mpb02_probe(), leaving consumers stuck in -EPROBE_DEFER and bb1
constraints unenforced.

The REGULATOR_S2MPB02 help text in drivers/regulator/Kconfig also omits
the buck-boost converter, contradicting the DT binding.

[ ... ]

> +static const struct of_device_id s2mpb02_of_match[] =3D {
> +	{ .compatible =3D "samsung,s2mpb02" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, s2mpb02_of_match);
> +
> +static const struct i2c_device_id s2mpb02_i2c_id[] =3D {
> +	{ .name =3D "s2mpb02" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(i2c, s2mpb02_i2c_id);
> +
> +static struct i2c_driver s2mpb02_driver =3D {
> +	.driver =3D {
> +		.name =3D "s2mpb02-regulator",
> +		.of_match_table =3D s2mpb02_of_match,
> +	},
> +	.probe =3D s2mpb02_probe,
> +	.id_table =3D s2mpb02_i2c_id,
> +};
> +module_i2c_driver(s2mpb02_driver);

[Severity: Medium]
Should samsung,s2mpb02 bind through drivers/mfd/sec-i2c.c instead of a
standalone i2c_driver?

The DT binding in commit "dt-bindings: mfd: Describe Samsung S2MPB02"
defines a multi-function PMIC sharing one I2C address across regulators,
a flash LED controller, and interrupts, with no separate compatibles on
child nodes.

Claiming samsung,s2mpb02 directly exclusively occupies the i2c_client
with a regulator-only regmap capped at S2MPB02_REG_LDO18.  That blocks
future LED or IRQ drivers from binding without later migrating the
compatible to sec-i2c and breaking existing Kconfig and module bindings.

Other Samsung S2M/S5M I2C PMICs (including single-child regulator PMICs
such as s2dos05 and s2mpu02) already bind via sec-i2c and instantiate
regulator platform children.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-regulator-=
s2mpb02-v2-0-cc370e902cb4@gmail.com?part=3D2
