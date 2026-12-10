Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897810;
	b=uRvGzEoIXdprQf0wG/JjWZsbY7iVJ2kzxDr05iDg+HCrZqFFF2ZmYlQlhUVeQbJcskNP
	 3luafzcSQO6pFhrhN2YCpvVD7IXXs+dxYgYU87tDXvkOD8OCvffdKp7CSFXjrXpYlCLad
	 Fn3FEhsLseCGp6RENm1a9mrz/RMvbNMfgx9evC1FKBzZQ4rh3YFRgsWAeAgxsl5KDJ8pH
	 iZI8vQ3yxzMbjHT6tO7qkY/xJgSAscDT/Qi6lkg1rdIMUCIYExZslLd9WevV/x88IV8Iv
	 acCECrtAxG0F6ah6yJDqZv9lNXj12Ix0j0qp2NUWAcooE1Et4FfCiBvEyMG2CNtfi8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897810;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NRc2ELk4/sRPt1tujBGOCjDHRGenfTS0htNup93+9OE=;
	b=AHAnlYrPLYQqwqHKiim/eaWYJT+5+6TqXEZayWKrrRNyDuZG0al2iO3KN4NvLrykpZ6c
	 IAZLeaT6ymJx/MORpSKIHFhxJB2EpFFWTp0VHWkcH/ofYqTKRgaSnLf178vkEJBHFLKvG
	 AagjQnBg6RmBBb52OXNinOz8UA2HmRhigz14lKNzmRUz/CzXcv0L/p+/JQwvt++tdCDxR
	 oD7WGDT8kqFnzUJUh4nrlUlcTjE8xHq0p/7lmE8p/e3eTQJoJ9AFX6GhLK0I352KFs5VJ
	 uI/8PiRdQxErW1yXTzXVoELy2kPJF8rHyb4KvYJRdRP7AoZU97C6Cife4NoyfHlJyBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L/ZQfl3m";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF7DE606A695;
	Thu, 10 Dec 2026 10:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L/ZQfl3m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39F7B1F00A06;
	Thu, 10 Dec 2026 10:16:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897810;
	bh=NRc2ELk4/sRPt1tujBGOCjDHRGenfTS0htNup93+9OE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L/ZQfl3mzL57UqJVsAV6k9ABJa/GBRXyUZcL+gIKb6QjFu3aDx0CqCnP6HIjLO49G
	 bNgE5wh/Wu/xgG3sBjPhu4dmPfSkTsFttv3pS9N0c/d4cxLnwxgGTa6BTYALV4vVRo
	 5EHNn94SBZ3OJc0ZcARF6UkFD+p8/h9mXMr9BDs511AIMYuLJMdqQX19kx1nRXizUy
	 GZfM3KpaQK68/zqTOGYb7R8KVSn/m8iYkqZozcWLz6GHvLNAxzqUOBAeoWDZhFMWkv
	 v3iJ/6huR8w5JWHmRThaX/s5D9NSP7ueI+6h3MvS7Q3emrSDi639kNJ+PF6EAbAB1l
	 jRLpIJb6CWkbw==
Date: Thu, 10 Dec 2026 10:16:46 +0000
From: Lee Jones <lee@kernel.org>
To: pladow@gmail.com
Cc: Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Steffen Trumtrar <s.trumtrar@pengutronix.de>,
	linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] leds: rgb: lp5860: Fix DOTONOFF register offsets
Message-ID: <20261210101646.GC12361@kernel.org>
References: <20261202-fix-lp5860-dotonoff-register-offset-calculation-v2-1-341a53c20e6a@gmail.com>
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
In-Reply-To: <20261202-fix-lp5860-dotonoff-register-offset-calculation-v2-1-341a53c20e6a@gmail.com>

On Wed, 02 Dec 2026, Peter LaDow via B4 Relay wrote:

> From: Peter LaDow <pladow@gmail.com>
> 
> In the TI LP5860, the 18 current sinks for each scan line are spread
> across three 8-bit registers (Dot_onoff0..2 for L0, Dot_onoff3..5 for
> L1, and so on, with bits [7:2] reserved in the third register of each
> line). The current driver assumes the dot enable bits are tightly
> packed across consecutive registers without padding, resulting in
> incorrect register offsets and bitmasks for lines after L0.
> 
> Calculate the target scan line first to determine the base register
> offset for that line, then compute the sub-register offset and bitmask
> for the current sink.
> 
> Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222303
> Fixes: f0a66563aa2d ("leds: Add support for TI LP5860 LED driver chip")
> Signed-off-by: Peter LaDow <pladow@gmail.com>
> ---
> Changes in v2:
> - Remove the long ASCII register table and inline comments
> - Wrap the register offset calculation to stay under 100 columns
> - Include <linux/math.h> for DIV_ROUND_UP
> - Add Closes: tag for Bugzilla #222303
> - Link to v1: https://lore.kernel.org/r/20261120-fix-lp5860-dotonoff-register-offset-calculation-v1-1-ec1e78842380@gmail.com
> ---
>  drivers/leds/rgb/leds-lp5860-core.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/leds/rgb/leds-lp5860-core.c b/drivers/leds/rgb/leds-lp5860-core.c
> index e21d5f2302be..6310fb21894c 100644
> --- a/drivers/leds/rgb/leds-lp5860-core.c
> +++ b/drivers/leds/rgb/leds-lp5860-core.c
> @@ -8,6 +8,7 @@
>  #include <linux/led-class-multicolor.h>
>  #include <linux/module.h>
>  #include <linux/mutex.h>
> +#include <linux/math.h>

Nit: Alphabetical.

>  #include <linux/of_platform.h>
>  #include <linux/property.h>
>  #include <linux/regmap.h>
> @@ -21,8 +22,13 @@ static struct lp5860_led *mcled_cdev_to_led(struct led_classdev_mc *mc_cdev)
>  
>  static int lp5860_set_dot_onoff(struct lp5860_led *led, unsigned int dot, bool enable)
>  {
> -	unsigned int offset = dot / LP5860_MAX_DOT_ONOFF_GROUP_NUM;
> -	unsigned int mask = BIT(dot % LP5860_MAX_DOT_ONOFF_GROUP_NUM);
> +	unsigned int line = dot / LP5860_MAX_LED_CONSTANT;
> +	unsigned int channel = dot % LP5860_MAX_LED_CONSTANT;
> +	unsigned int reg_per_line = DIV_ROUND_UP(LP5860_MAX_LED_CONSTANT,
> +						 LP5860_MAX_DOT_ONOFF_GROUP_NUM);
> +	unsigned int offset = line * reg_per_line +
> +			      channel / LP5860_MAX_DOT_ONOFF_GROUP_NUM;
> +	unsigned int mask = BIT(channel % LP5860_MAX_DOT_ONOFF_GROUP_NUM);
>  
>  	if (dot > LP5860_MAX_LED)
>  		return -EINVAL;

Rest looks fine, if a little messy / hard to read.

-- 
Lee Jones
