Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844874;
	b=0+pm+gL+JDfAWdlATkh2WZwW+H33r1AzgXDgcaCPBaqm/Iyr61vWH4kr41IGfppZWZt2
	 6yC8fyPbgZSMu/JouQF1Alu+Bi2JGPDSOGNQ0Qn1SiSbHJFy/9ZVxKgMA6+wKebRnPqJH
	 ozkWbjJJC0P1Uf3sfomP4UeVbv2SpS3HzZoqTQuqS3rUtAgz54757WpQr1odvvl1xm3E4
	 A3xlQTfivloc63Ef+EZnO+/cU2i4csjjnK4AHf6Pz6bypHkIpjOiFOYf5WjAfNKOFLTDc
	 hAlUlVec0HSKKSItJPGm4mYhTyAUex3kXpBkBHBWUnDCY/3oNkxI/shaGX+KEJZt+Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844874;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=V6z8NF/k2sXJ5W8YVLvriX39eiYDJA70G+YHtCMr2Ps=;
	b=ACl+iDNqlYrX01wYsQayNSH2By7XGutsaMCDcReaUMGUjGKMOJWSalRz8IIl6qMdQUJ1
	 YRpAVcuw8sJp237JlGZLuJGQAbsgQ4gZyIdO0NABkEv2EaZMqjRJa88pWxdLmBfk6QeKW
	 h9LdhcUJnHodm4722mdR7erqUSvHFtF3EejAjmkAOxV/P3iP/nQ3jCzLM2rwRIfmhAZFN
	 li7amZrYrLbzOwWGijY5D0Bjg9gQbaqar0L3g1OzX3HVzq3idU3RWx2Ftc2iZNh51VFFI
	 qCw4UWg7P/Qo+Bl1uionarY/CqEQ8JDmhQ5Q0gmjIuaRgYqOVBLURz+KkVhRoIHNk5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QF80VVJ2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8790F606A31A;
	Mon, 21 Dec 2026 09:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QF80VVJ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B00D1F000D9;
	Mon, 21 Dec 2026 09:21:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797844874;
	bh=V6z8NF/k2sXJ5W8YVLvriX39eiYDJA70G+YHtCMr2Ps=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QF80VVJ26NGVXIFLsaxbsbOSMZrUqu6+BcpTaloB5pK2cs/wtFUdjYMfIejoYDuW5
	 ujF5FH5f5Tf4fiJYnNNfVL9hiIhQvYvYh/A+NRPXvwuN06nfPjdRF+cJpfGICoAJar
	 DvEQ0DKxDtUpRg0S/j06DNTWZz2J47+/98AH2rYOlkV14hVNqxGUXxv9sZ+bLfzguB
	 tv1uuU5HE9VB3vY4ZyDrFZe6CbjCBYhkneHqYG5MF1FBxD9zlbLXnN1fHKT+wn2C8M
	 hWHGQBOY+9rwuZzCSjwiwc+2WyfOApvlFKg6ztOosDK5eViHX8GXrccNjrFHnYSgyB
	 nCDJJTUSeRidg==
Date: Mon, 21 Dec 2026 10:21:11 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: krzk+dt@kernel.org, andre.draszik@linaro.org, conor+dt@kernel.org, 
	lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org, 
	mfd@lists.linux.dev, linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
Message-ID: <20261221-therapeutic-amphibian-quokka-f5349e@quoll>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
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
In-Reply-To: <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>

On Mon, Dec 21, 2026 at 12:35:04AM +0000, Jiang Tianyou wrote:
> diff --git a/drivers/mfd/sec-i2c.c b/drivers/mfd/sec-i2c.c
> index 4eec8f7..b9589a1 100644
> --- a/drivers/mfd/sec-i2c.c
> +++ b/drivers/mfd/sec-i2c.c
> @@ -93,6 +93,11 @@ static const struct regmap_config s2mpa01_regmap_config = {
>  	.cache_type = REGCACHE_FLAT,
>  };
>  
> +static const struct regmap_config s2mpb02_regmap_config = {
> +	.reg_bits = 8,
> +	.val_bits = 8,
> +};

You should provide all the data of regmap or just re-use existing one.

Best regards,
Krzysztof

