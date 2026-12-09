Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836608;
	b=dbTkk2470Sy+dyNpeYhk01pkx6E6PzPc/cgdmQHfLdGlsyFa/VT719qDprsoG4lR5wUL
	 lUY/1iXIHOhWStYfKMQEjFZGzPfzhooYNeT2vXbwVw7XVXumXZ6PUXb8JNJL0rpmlwALw
	 vZrbfYorIQo/CjqlnDLEKzL0vA3JQa2xsoPXfxKjkrCgSnKBw41+cwm4t4fHA2cTmUENN
	 b0j2EC41wDa57UvxUbXp3nn2UISoRbGV89Ho4wHfueETGg/KZnMU7wumvRex4H95IEyI7
	 uSpcwjUpngAH0kQF8eeaiQbYPS+6wsQoXnwoZjNayppqCo8Ctmz7H9eMl0iXFLrRVtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836608;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-AI-Review-Draft;
	bh=aPft4QRwIZkB6ximHkEZnKWJxdvp6wN4bfhNziQh2Eg=;
	b=5AkmwjiK6z36JC2GyjVE013vMhBON2auHFLhGva/CJlXOHmG45Ag8XB83UhwpT3/QJDe
	 9lVyuq1MlWjHzZYE7C88NeKjnLXLlr7bNwM3acUncpwv6fnAx7nu4r0SByuXY9KNjLONk
	 N3Rrb1UpEMI02fgps2gQ4ooS5eSDZ/G05lod8As7Ju8z+3jYrFfGp4bqya/1F/XeCxcN4
	 sQsn2qAYSEMbmHixbRe4+Y7vGdqa2RU9ocPnbQbrhAE28v5a4uHM0n/pVpvupz6lcGoW3
	 59dG7E6fOrrcy+GBax+LWPi4+tMFkZ0lzxk8QsXaMumDW2THdYIAoE91++KS9nXqehQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CyQLzmZu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF669606A31D;
	Wed,  9 Dec 2026 17:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CyQLzmZu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92EE21F0092B;
	Wed,  9 Dec 2026 17:16:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836607;
	bh=aPft4QRwIZkB6ximHkEZnKWJxdvp6wN4bfhNziQh2Eg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CyQLzmZuhfPAPjSj9zdHY0s42ef9vcdqySTqyemDE7Sfsz1QksDIKvFdD9OVA0F2P
	 CU4BoubmlHIEaXH+ZUUf5gmrrhqXHXhQQC4hkkjgpIga21ruMccXWbw/6QpEVISBNT
	 7mOj4yJGXs9MeKvoS5mJ44R/KLZbCpnaTpIsJjvmxnmcyyrB2UhiNF9RSq6IATAhcw
	 HLLSjh9Ps1yzMbbyTHsUBCbECuFO3BTt6rjfNzS3ILSiH0UkQYFKPImNCFOiAgOBUg
	 q2Jwne3yEifYiT4Y24SKS9vFfPsHT8rHcBZ5l8IYzCw16MOpnkurnPhdtvjvwJfvwv
	 sOUD1ANZg4ddA==
Date: Wed, 9 Dec 2026 17:16:43 +0000
From: Lee Jones <lee@kernel.org>
To: Armin Wolf <W_Armin@gmx.de>
Cc: pavel@kernel.org, linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org, i@rong.moe
Subject: Re: [PATCH v4 10/10] leds: multicolor: Adjust maximum subled
 intensity during initialization
Message-ID: <179683648047.3334.5336668104758572836@kernel.org>
References: <20261128135954.186682-1-W_Armin@gmx.de>
 <20261128135954.186682-11-W_Armin@gmx.de>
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
In-Reply-To: <20261128135954.186682-11-W_Armin@gmx.de>
X-AI-Review-Draft: <20261128135954.186682-11-W_Armin@gmx.de>

On Sat, 28 Nov 2026, Armin Wolf wrote:

> The maximum brightness of a LED device is fixed after having called
> led_classdev_init(), so performing the adjustment during runtime is
> no longer necessary.
>
> Reviewed-by: Rong Zhang <i@rong.moe>
> Signed-off-by: Armin Wolf <W_Armin@gmx.de>
> ---
>  drivers/leds/led-class-multicolor.c | 39 +++++++++++------------------
>  1 file changed, 15 insertions(+), 24 deletions(-)
>
> diff --git a/drivers/leds/led-class-multicolor.c b/drivers/leds/led-class-multicolor.c
> index 8a74334a801a..5b671daf700d 100644
> --- a/drivers/leds/led-class-multicolor.c
> +++ b/drivers/leds/led-class-multicolor.c
> @@ -14,24 +14,6 @@
>  #include <linux/uaccess.h>
>  #include "leds.h"
>
> -static unsigned int led_mc_get_max_intensity(struct led_classdev_mc *mcled_cdev, size_t index)
> -{
> -	unsigned int max_intensity;
> -
> -	/*
> -	 * The maximum global brightness value might still be changed by
> -	 * led_classdev_register_ext() using devicetree properties. This
> -	 * prevents us from changing subled_info[X].max_intensity when
> -	 * registering a multicolor LED class device, so we have to do
> -	 * this during runtime.
> -	 */
> -	max_intensity = mcled_cdev->subled_info[index].max_intensity;
> -	if (max_intensity)
> -		return max_intensity;
> -
> -	return mcled_cdev->led_cdev.max_brightness;
> -}
> -
>  int led_mc_calc_color_components(struct led_classdev_mc *mcled_cdev,
>  				 enum led_brightness brightness)
>  {
> @@ -53,12 +35,10 @@ static ssize_t multi_max_intensity_show(struct device *dev,
>  {
>  	struct led_classdev *led_cdev = dev_get_drvdata(dev);
>  	struct led_classdev_mc *mcled_cdev = lcdev_to_mccdev(led_cdev);
> -	unsigned int max_intensity;
>  	int len = 0;
>
> -	for (int i = 0; i < mcled_cdev->num_colors; i++) {
> -		max_intensity = led_mc_get_max_intensity(mcled_cdev, i);
> -		len += sysfs_emit_at(buf, len, "%u", max_intensity);
> +	for (unsigned int i = 0; i < mcled_cdev->num_colors; i++) {

Why did we change 'int' to 'unsigned int'?  As raised on v3, plain 'int'
is standard for small loop counters.

-- 
Lee Jones
