Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845262;
	b=bFGVHlp959dogs9uxbalhYlkwuJWN05PVkmNyaElvnLnuI21ZScaXmpn/QGkfUS4hyho
	 ZTIkaf57ttDXURuaLEQXxes8DHy+R45L9I7XiOhyT4SQg6TNs3LvXeNbFO0RcbgpWpcP4
	 EI0rmoQTyFY86o6X0ncV/mYYTYc4XUDRkfdz38JyDpv5yxYUJqYJKvCvHsdT7zCzufJwV
	 79w4O5eERchqHj/eyRc/fZHmxznwqy4z9EIdRsnbbHwKPXkEF3IrF59lhdf0AROSYvcM8
	 7ErZ8Y8pPhZgICEleR+/Zuf6/dYrhJu0YKp1Mmjq9NR+cfE+UKGow8/2YMDwuS+kqsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845262;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aiScmNqcIjDQbNRYXF/J5Z7HQzeTGCYT3XEmyUP1fIQ=;
	b=ZGth1YnuEa+ZbJhxMYCx7IeaRC54KVDamGS5LfVIMLtiy0iaCYVD773ImFp7wYXSNA8D
	 +FI7n+vm4g3mldpFqQ0Ugx7z9I3QPnTLQXwuol/PgjpK5rUznT/0flbH6GpW21bom09tM
	 Q6e62aKWcbdfF3kIkfZhdfR7dVG82r/QXYcNizDOetGt8FX5RxBj6xRycl9ta7xK83Dcy
	 oi4I/hpIpRGKfwjCT/+zK63YIG280Hw3Q9H7AJr2O1uNRGOZ8Zmiw/qrRTRB0Ej7QjizG
	 nVGzyPWklh7cQoKNkGPk/6z5eEVsvcicNHZah+pDg1vIeAJtY0G9D7X8MPCfOSCfRcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=matHK0DC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBBE3606A31A;
	Mon, 21 Dec 2026 09:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=matHK0DC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18FEE1F000D9;
	Mon, 21 Dec 2026 09:27:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797845262;
	bh=aiScmNqcIjDQbNRYXF/J5Z7HQzeTGCYT3XEmyUP1fIQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=matHK0DCUOZUzBcM4eyQSydnXbrfg2kzNYBFBo0EyExv6NCdm35/OsRaJvjRumHgJ
	 FDBa7rU87RMwfgaUnySK31jFgeU5sAFcpID75L1g628vn1JB/VO4ABUpaQGZNYEYZr
	 tmmqGpMhMLs/eRkw0+EWUFjt7rkLsKqUJZzJL5l0JM1rjfHPlkp76Is+vdQYiqsL03
	 OktfQhir72d7HbKDmEd2X5oFPCs8mJpBFhp2rtYaHCGeiWAVTc1Y6NQt+QTzC8Eba1
	 AND2BtunOYLrFFAZvQStS6KrGGl2l8ktw5Up+0d0MvwqSanwZVBjyCCxgB8zsxYoSH
	 BBPCYpQIxORfA==
Date: Mon, 21 Dec 2026 10:27:40 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: krzk+dt@kernel.org, andre.draszik@linaro.org, conor+dt@kernel.org, 
	lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org, 
	mfd@lists.linux.dev, linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH v3 4/4] regulator: Add support for Samsung S2MPB02
Message-ID: <20261221-passionate-gifted-beluga-4eeac0@quoll>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
 <20261221-regulator-s2mpb02-v3-4-98160fd7eabf@gmail.com>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261221-regulator-s2mpb02-v3-4-98160fd7eabf@gmail.com>

On Mon, Dec 21, 2026 at 12:35:05AM +0000, Jiang Tianyou wrote:
> +static int s2mpb02_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct regulator_config config = { .dev = dev->parent };
> +	struct regulator_dev *rdev;
> +	unsigned int i;
> +	int ret;
> +
> +	config.regmap = dev_get_regmap(dev->parent, NULL);
> +	if (!config.regmap)
> +		return dev_err_probe(dev, -ENODEV, "Missing PMIC regmap\n");
> +
> +	for (i = 0; i < ARRAY_SIZE(s2mpb02_regulators); i++) {
> +		const struct regulator_desc *desc = &s2mpb02_regulators[i];
> +
> +		config.driver_data = NULL;
> +		if (desc->ops == &s2mpb02_buck_ops) {
> +			unsigned int *mode;
> +
> +			mode = devm_kmalloc_obj(dev, *mode);
> +			if (!mode)
> +				return -ENOMEM;
> +
> +			ret = regmap_read(config.regmap, desc->enable_reg, mode);
> +			if (ret)
> +				return dev_err_probe(dev, ret, "Failed to read %s mode\n",
> +						     desc->name);
> +
> +			/* Keep any boot-time PWREN selection across disable. */

You should explain WHY. I think none of the existing drivers did that
way...

Best regards,
Krzysztof

