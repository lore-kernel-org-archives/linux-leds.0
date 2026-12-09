Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835418;
	b=WZo1LZn9dwqpyiS788DjIRNRXTuH06ed62XSwrtEq4n64QKjZjoKXQCVf19tBl7tkio2
	 alE7E4LRIjEsa2oC5z2icT/BfthsJyHd06Mkto09rhy5dBV0Q5LYrAaVYy1IMVfF+E2qk
	 qQf1UfeMC0y7u9Cx1yDeEqtEPWmJRAaAVoGM8hvmo3ibp5GmDGRofqgDGIepLgYylawqa
	 RbwsY7+e1Leh9yWi+qjSUbTybIaP8cV6gDfPiHRp+/WxWPAvWfRjYMebW/H4PceCuS1VM
	 9EDPkwnmWasnsW+t5l2lgY7ef9UpiJNZJFViarCJZ0tqNbOJZfLhwJFn+RsoGqQGiDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835418;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-AI-Review-Draft;
	bh=qHvsJIjSjlEMFXvWWdMgKe2YlgbvkgO0bveGAkUKv10=;
	b=JBV1IPa8cVWu51yk///Zw01RSLLLUQPFgy7Bo0QCs52PkelG1SgVXhjSw8fPIsLhEbSY
	 lQgRFOj+V2ZIrziA5/htqwkLVk70vjPp56fWdo5ZMLNee1YCQBg5RchtXMpiz+H9YXGZY
	 FVvS7XqbpQwN5V2TcNVBPKe6g0J4dbY/coBRkPP4lUX5Cg+rhlgawoJLM8woFe4iRIbim
	 jfymHntKfyCA9F0cm/zl8OpmIsUkiFl+ul8O/uY4IKf3O6JjWQE8CXRjruDQqr/jkZbBQ
	 /27AqGdbGV8fLF+Xba4coiH7KJCNkoagopaLc6clrrfqHEWYbXh0lzrv0Ylquz5Re6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XvvDAsBx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2C7606A6B6
	for <linux-leds@vger.kernel.org>; Wed,  9 Dec 2026 16:56:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XvvDAsBx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 160EA1F01820;
	Wed,  9 Dec 2026 16:56:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835418;
	bh=qHvsJIjSjlEMFXvWWdMgKe2YlgbvkgO0bveGAkUKv10=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XvvDAsBxGSKJjrvZOu1OyaGg1bhjDHGzhDgt7ktRPyEGxyBAoVA4kHZdwqEqlgdtB
	 q8kHhoEy89VluF3updXfI0REaiKKfij/CTNz/kFABm6zu/ie1f4ZfUHQg1ty96ZCSw
	 1iR3s9RyExp+AguBdWrNbEeSebaXNVYWxTGNZd1G9oM9/ywC3piabnOLbR/RvzFBMc
	 8MYUNlnNb3UhcA/ikOv0pHkbf2W+vgCJCwaBp0PzYwAAZdm/qPDcWUUIDLMu1arqsk
	 ovOOvGV98+7NW78GVJloMkr/QthbfKd1ZiE4V7jqgNn3zPvDBWKwtrK6e/0VkRvxsS
	 5RciOZ3Ck6PWw==
Date: Wed, 9 Dec 2026 16:56:54 +0000
From: Lee Jones <lee@kernel.org>
To: Daniil Demakov <t3127430@gmail.com>
Cc: pavel@kernel.org, griffin@kroah.com, linux-leds@vger.kernel.org
Subject: Re: [PATCH] leds: tps6105x: add brightness_get callback
Message-ID: <179622733137.84330.15094083273403533545@kernel.org>
References: <20261129092017.41185-1-t3127430@gmail.com>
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
In-Reply-To: <20261129092017.41185-1-t3127430@gmail.com>
X-AI-Review-Draft: <20261129092017.41185-1-t3127430@gmail.com>

Subject line does not match that of the subsystem.

> Read the torch current setting from the hardware register when the LED
>
> core requests the current brightness. Keep the reported brightness in
>
> sync with the device state.

Why are you double spacing?

> Signed-off-by: Daniil Demakov <t3127430@gmail.com>
> ---
>  drivers/leds/leds-tps6105x.c | 17 +++++++++++++++++
>  1 file changed, 17 insertions(+)
>
> diff --git a/drivers/leds/leds-tps6105x.c b/drivers/leds/leds-tps6105x.c
> index 71418fc28cd6..ea62b37efe33 100644
> --- a/drivers/leds/leds-tps6105x.c
> +++ b/drivers/leds/leds-tps6105x.c
> @@ -33,6 +33,22 @@ static int tps6105x_brightness_set(struct led_classdev *cdev,
>  				  brightness << TPS6105X_REG0_TORCHC_SHIFT);
>  }
>
> +static enum led_brightness tps6105x_brightness_get(struct led_classdev *cdev)
> +{
> +	struct tps6105x_priv *priv = container_of(cdev, struct tps6105x_priv,
> +							cdev);
> +	unsigned int reg;
> +	int ret;
> +
> +	ret = regmap_read(priv->regmap, TPS6105X_REG_0, &reg);
> +

Please remove this blank line.  Wait, more importantly, does 'brightness_get'
expect a negative error code to be returned as an 'enum led_brightness' (or
'unsigned int'), or do the callers in the LED core treat the return value
directly as an unsigned brightness level?

> +	if (ret)
> +		return ret;
> +
> +	return (reg & TPS6105X_REG0_TORCHC_MASK) >>
> +		TPS6105X_REG0_TORCHC_SHIFT;
> +}
> +
>  static int tps6105x_led_probe(struct platform_device *pdev)
>  {
>  	struct tps6105x *tps6105x = dev_get_platdata(&pdev->dev);
> @@ -58,6 +74,7 @@ static int tps6105x_led_probe(struct platform_device *pdev)
>  		return ret;
>  	priv->regmap = tps6105x->regmap;
>  	priv->cdev.brightness_set_blocking = tps6105x_brightness_set;
> +	priv->cdev.brightness_get = tps6105x_brightness_get;
>  	priv->cdev.max_brightness = 7;
>  	init_data.devicename = "tps6105x";
>  	init_data.default_label = ":torch";
> -- 
> 2.56.1
>
>

-- 
Lee Jones
