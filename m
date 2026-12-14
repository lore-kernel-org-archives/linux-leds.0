Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241837;
	b=uT+MvE8khcjIAcfvDv09uBWsK07pE7UOS8l0KnZkS26u30lHuzwCLHLoIhg33hGVbuU9
	 v6hLd9p4ceqlA5TqkpcNG714ym9KoD8lBaTtES6FfjNA9nJ8LHPwLQb8YY7WuyDqgY1WH
	 ezyM1vzZ3hjiQBC5SVJlBnpUBCA6w32wc+y2fI4AmwjYD9WEPjGKZpkc+QXK8rLPISoB1
	 PIm5g/P4v0odrpSss7rWuRDu5n1vRJ/wnGrZgVMRhKBZlSEYXTQtL8EBviMi5fyB1GINw
	 qX4IDC4PGAMNuzFke8qOTYt7Yw2/IpYh/IVpXlWN5d59hGRRDWhX/onH2UmM+9rq8UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241837;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A6B4alzMbQyID6Y/oldjZc8uFWnjvjbDhuiAaJXI8P8=;
	b=FmNszCptFHW4VeSNAf96/VifVo9gOtMjv5vqkSu8KfcTX4/6m9BBCAhaPl/yoIy7vlne
	 iS92tvqFYfxoawBRGm7n2JAKVIqq0PrnaSpkPEEXW/WLi0hZwR7AAa2bHhz6V49Sb20lE
	 cGErBbeI9cbeLtqMQ6F9epkRD7Ex+dO/fDqR3TA/Swl/8pingVCrulRKlE1HhC6zx/9Z7
	 o000OO60x+9C+C0GI7rg2eIF4DwaIqt6JfypBHhrdUEOeqi9DwC9ptbSV0GxcsJRYyfdh
	 So9yKiKN9/834JFDxdc1p4Ig8pPV8JWXgDNaP9nmYIQuCe3fwnjKcpOp8gKcZE9W75Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KXLxwKTG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24799606A31D
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 09:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KXLxwKTG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E3421F00936;
	Mon, 14 Dec 2026 09:50:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797241836;
	bh=A6B4alzMbQyID6Y/oldjZc8uFWnjvjbDhuiAaJXI8P8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KXLxwKTGhFHDBaS/v9N58ZtLQoo1onhP0YYZa35Q22fuKc/STYhqZ/Ba/Yk94moMM
	 QgDmfrGvEHkH89tohe/O50NvxGcUiaPDCp/CvgHhPaj/25reG+BAgCFw09MoyKZXGc
	 JJzrnja9NWGefwZ4UAWXBpF76CF+mtHsdlV+V3pzqtOAk/W19/d5lez0Y/cUYbVTQ1
	 xZkQKlvYohlpysPJmFfyEEjvTS6VNDzZCpQpMjarhJWag9DVCLIfPrMNih0mM0m7xC
	 VcBLUwnVc9FLhvjbTpGf611MT6j4m9YL5iIAJsrsbSVQTuhP21WJ9ye/F2KwBVPep/
	 cibbNKe5z5F8g==
Message-ID: <sashiko-outbox-268221@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] leds: lp50xx: Read default intensity from
 devicetree
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tobias Johansson" <tobias.johansson@axis.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261214-b4-leds-lp50xx-default-intensity-v3-3-714b24cdf117@axis.com>
References: <20261214-b4-leds-lp50xx-default-intensity-v3-0-714b24cdf117@axis.com>
 <20261214-b4-leds-lp50xx-default-intensity-v3-3-714b24cdf117@axis.com>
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
Date: Mon, 14 Dec 2026 09:50:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] leds: lp50xx: unclamped default-intensity in
  lp50xx_probe_dt()
--

commit 8bd62e215dd919fe8517acb40cc644b2305ec342
Author: Tobias Johansson <tobias.johansson@axis.com>

leds: lp50xx: Read default intensity from devicetree

This commit reads the default-intensity devicetree property for each
LP50xx sub-LED during probe so multicolor intensities are initialized
before userspace writes multi_intensity.

> diff --git a/drivers/leds/leds-lp50xx.c b/drivers/leds/leds-lp50xx.c
> index ab69ac962e4df..7ec6a258d78af 100644
> --- a/drivers/leds/leds-lp50xx.c
> +++ b/drivers/leds/leds-lp50xx.c
> @@ -525,6 +525,8 @@ static int lp50xx_probe_dt(struct lp50xx *priv)
>  				dev_err(priv->dev, "reg %u out of range\n", multi_index);
>  				return -EINVAL;
>  			}
> +			fwnode_property_read_u32(led_node, "default-intensity",
> +						 &mc_led_info[multi_index].intensity);
> =20
>  			mc_led_info[multi_index].color_index =3D color_id;
>  			mc_led_info[multi_index].max_intensity =3D 255;

[Severity: Medium]
Should default-intensity be clamped or validated against max_intensity
(255)?

leds-lp50xx.yaml inherits default-intensity from common.yaml as an
unconstrained uint32, and unlike multi_intensity_store() this path does
not clamp the value to max_intensity.  lp50xx_brightness_set() then passes
subled_info[i].intensity directly to an 8-bit regmap_write().

With a value above 255, regmap_smbus_byte_reg_write() returns -EINVAL on
SMBus adapters, breaking brightness updates until userspace overwrites
multi_intensity.  On full I2C adapters, regmap_format_8() silently
truncates the write while regcache and sysfs keep the unclamped value.

Clamping to max_intensity (or rejecting values above 255 with
fwnode_handle_put(led_node)) and constraining default-intensity in
leds-lp50xx.yaml would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-leds-lp=
50xx-default-intensity-v3-0-714b24cdf117@axis.com?part=3D3
