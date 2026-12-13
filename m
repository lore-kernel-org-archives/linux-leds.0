Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176024;
	b=lamhGlgzdsJbHaxu/3n0fiE3BxQtpqERTt8WWW3sn15/DeDw99qWnty4jbw1XJgexDtI
	 dyWTxw1W9GmSFIMAgR8fFjyTiuTcu9FQZD1u0Fke6ossbsRo13BM2s5kQxFuAhQEkr4LZ
	 LARkc4/Nsf4fPqgWRd5vMgRc214MWlkz6EcRtxjCEiNJZR19Jg8T1I/WcU/o8Jk1xrfYP
	 ve7NcBxpFV9Pag7wrRI3DT5FK6Q5grMIs2mKKzveoWAAz9txR3DVj8Qeb/Hds1q8RjLwz
	 77oPNvYmCUY+BlohyUw1zToSOkXgk7nR8h7GtnAtLFCvODH7F6DC9nSKw0diGc4BItA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176024;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-AI-Review-Draft;
	bh=q/NaNIobQoF/xpSMIEx1lf0q6jYi9rD5f3dXtBJ8rCI=;
	b=VIzQQ+8d8WY1E9/KYKPrGRhetBTwlWkOztkaleYfLzA/itVv9EsUTrxD1Y+4YivExA73
	 Vpw+qbS68QVV7h9csqRxoALtreOYogeXTNY4BqacCmKedookMBlpuPmv/YoYRbnRqOVER
	 581iF9RtK1iQ8QqJZuERgAVwXYqKfQ9YIY/BwdSq9S0HFGUhOasl4J777npuFf+KWbUqt
	 eH9vXkbn5OQAodJLqYBWXx+LM6o3Lr23Ugbcm0tl/XVuSwTl023TWJ3kGpyCBWYEOPzyq
	 r6ybTiIFv0+bPIFrsHEaI2C8izGB3+n5XRuypbL/AtRWtBhpDMlUmVcRgqGUJGBjflQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmr4JxmM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73CB3606A327;
	Sun, 13 Dec 2026 15:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmr4JxmM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55DB71F01563;
	Sun, 13 Dec 2026 15:33:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797176024;
	bh=q/NaNIobQoF/xpSMIEx1lf0q6jYi9rD5f3dXtBJ8rCI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nmr4JxmME0Qb2zw/0dihAse2DmcWjSosAUZq1sqsSQQpzXqSl/iwSyFtLFr4F/J4B
	 CuwFa1cCcVACSvvHSlMxq0RPtzgper4c/vQ63yixeMaMkXjWPdn3B69REvGTeMMRYp
	 GUek8QOEpEIyfC5IYFLe5w3IT1il0fixGf3qysNlizDJVhPWjpJ6U/bEh5i4xJOdXp
	 lBuq2QjbAKvfZ2GwUwpfnBTVviBthXRAsVkNfD5OiHFhBLtcFxdVrghAKyInIm7xlM
	 mfdyACfz2nPB05kfgev4l5CMgWiborUMoU835z/t2zop8OaE25f6F3uD3CR4vb/O7T
	 LaytQ23sForBw==
Date: Sun, 13 Dec 2026 15:33:34 +0000
From: Lee Jones <lee@kernel.org>
To: Tobias Johansson <tobias.johansson@axis.com>
Cc: Pavel Machek <pavel@kernel.org>,
	Jacek Anaszewski <jacek.anaszewski@gmail.com>,
	Johan Adolfsson <johan.adolfsson@axis.com>,
	Dan Murphy <dmurphy@ti.com>, linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org, Pavel Machek <pavel@ucw.cz>,
	kernel@axis.com, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v2 2/3] leds: lp50xx: Reject excessive component counts
Message-ID: <179689864361.50849.2802021343644219439@kernel.org>
References: <20261202-b4-leds-lp50xx-default-intensity-v2-0-786f9b0e39e8@axis.com>
 <20261202-b4-leds-lp50xx-default-intensity-v2-2-786f9b0e39e8@axis.com>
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
In-Reply-To: <20261202-b4-leds-lp50xx-default-intensity-v2-2-786f9b0e39e8@axis.com>
X-AI-Review-Draft: <20261202-b4-leds-lp50xx-default-intensity-v2-2-786f9b0e39e8@axis.com>

On Wed, 02 Dec 2026, Tobias Johansson wrote:

> Each multicolor LED has storage for LP50XX_LEDS_PER_MODULE components,
> but num_colors is incremented for every component child node. More than
> three children with repeated valid reg values therefore produce a count
> larger than the subled_info allocation.
>
> The brightness and multicolor sysfs paths trust this count, resulting in
> out-of-bounds reads and writes.
>
> Reject firmware nodes containing more components than the allocation can
> hold before parsing them. This bounds num_colors without changing the
> handling of configurations with up to three components.
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Link: https://lore.kernel.org/all/sashiko-outbox-204991@kernel.org/
> Fixes: 242b81170fb8 ("leds: lp50xx: Add the LP50XX family of the RGB LED driver")
> Signed-off-by: Tobias Johansson <tobias.johansson@axis.com>
> ---
>  drivers/leds/leds-lp50xx.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/drivers/leds/leds-lp50xx.c b/drivers/leds/leds-lp50xx.c
> index 4d4ad0db96af..4da78e6ad0aa 100644
> --- a/drivers/leds/leds-lp50xx.c
> +++ b/drivers/leds/leds-lp50xx.c
> @@ -496,6 +496,11 @@ static int lp50xx_probe_dt(struct lp50xx *priv)
>  		init_data.fwnode = child;
>  		num_colors = 0;
>
> +		if (fwnode_get_child_node_count(child) > LP50XX_LEDS_PER_MODULE) {
> +			dev_err(priv->dev, "Too many sub-LEDs\n");
> +			return -EINVAL;
> +		}

Shouldn't we be using dev_err_probe() here?

> +
>  		/*
>  		 * There are only 3 LEDs per module otherwise they should be
>  		 * banked which also is presented as 3 LEDs.
>
> -- 
> 2.43.0
>
>

-- 
Lee Jones
