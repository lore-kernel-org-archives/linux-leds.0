Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340240;
	b=aBYt7pw6vtdWjs42WGGS+zVQ1OO4SZ3lUkANRKKSbWLtk+dQtINWG4HuPhUZP/LFOqgr
	 cFZ/t87b10hLU91vEnCqNEgmPzVfS6VwMPxNlDUZ8VXvMXf+6vsMY1H6KQMyhV441r3wu
	 Eqjd3RvW9i9/GV2lfWV2z5aJ9Jz5A7vEMvxaRQnaAy7Uk/NluCF7U1HL5qd37CEeKz7S9
	 wE6dZw7o2jdtcv6F2hFGvh4aSl/xRq5L5AK/Zs5ZSnc3a13caxNiMjRstv7m1ni8HiNM/
	 z3jjIYFtqkALWKvAS+huH961+W4CZsR41Mi0Ed80lCTVDz6AxjAKeaTMLZkuaRr7+lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340240;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-AI-Review-Draft;
	bh=L0mYZn6uabrWh6HaoqGTlnrAzFTWav0xFDYBYxirhcI=;
	b=QCSKUOfmF7XCdE932D9MSHA1Z3JAMYSgD/IGQb17gnJagmz0oUkOz9t969Ms1bW1AW8S
	 mrfBkGy/rZh/7sC04gIDAW50vHeHGWPRsxmhjlVI1VCxSK76IM0DFN0YW7Q5UF0mCfDO+
	 STeuQ55pFlH1/B+A/dsEgKSRuhefPfOYHdoz99d48eDVH/8ZFBgFMwZ65sx2vYRAlUoxc
	 sJq7D2zrQ8AJVD2jK04Tlg97p5gtBcFCRx0hgLh+6UNQjy/R236pvCgXzHSivMdPGW/iH
	 a5bT5MqILaIqOej/TlaSEpR9bqAGDnZn7v/m86P9kRtRH12o2e5vzUTuEe8JKxMy+iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BY2Z8ul6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9245A606A31D
	for <linux-leds@vger.kernel.org>; Tue, 15 Dec 2026 13:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BY2Z8ul6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DE8B1F01564;
	Tue, 15 Dec 2026 13:10:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797340240;
	bh=L0mYZn6uabrWh6HaoqGTlnrAzFTWav0xFDYBYxirhcI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BY2Z8ul6uPVzzmvv+6Ri0sYOE7cZqInZBtEjHWkBIvfqX1rP0TRt/ZKGrsYyIJ0XF
	 H07LNTwUfflN48wFJjrk7JJvDgL+s2TElFa+SBX6APTe+gGvOGhXG4ui45W8xGKzWq
	 SxS5yMAs8xp6ZuaVnOsj5CP/z5JHiVHn6ENUVvsqSvKC0MWLeFJ+5JOpvM9/Bj89FI
	 1vpGfHyo6A1/9kmhWZGHu6THhUJmwqpU6A38i15ygPTR0Gp0iZTfvqt6HK6ESATBkF
	 hYy2OkXEvx8H65dP0lmI/oqHAhimF2FdFlWnggi0X0WlOBoLOoF5RJplwf1k5bMhQi
	 HxKRrCPmJsqvA==
Date: Tue, 15 Dec 2026 13:10:36 +0000
From: Lee Jones <lee@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-leds@vger.kernel.org, Vadim Pasternak <vadimp@nvidia.com>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>
Subject: Re: [PATCH v1 1/1] leds: mlxcpld: Unify the close of the comment
 block
Message-ID: <179681569454.43862.3234450343949311532@kernel.org>
References: <20261203165958.1734292-1-andriy.shevchenko@linux.intel.com>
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
In-Reply-To: <20261203165958.1734292-1-andriy.shevchenko@linux.intel.com>
X-AI-Review-Draft: <20261203165958.1734292-1-andriy.shevchenko@linux.intel.com>

On Thu, 03 Dec 2026, Andy Shevchenko wrote:

> Unify the close of the comment block by indenting it as it's done
> in more than 5500 other cases in the kernel.
>
> Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> ---
>  drivers/leds/leds-mlxcpld.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/leds/leds-mlxcpld.c b/drivers/leds/leds-mlxcpld.c
> index abb416364c0e..a5f06ceb11ed 100644
> --- a/drivers/leds/leds-mlxcpld.c
> +++ b/drivers/leds/leds-mlxcpld.c
> @@ -66,7 +66,7 @@
>   * @offset: offset for LED access in CPLD device
>   * @mask: mask for LED access in CPLD device
>   * @base_color: base color code for LED
> -**/
> + **/

Can we take this opportunity to replace them with the single */?

Closing **/ is odd.

>  struct mlxcpld_param {
>  	u8 offset;
>  	u8 mask;
> @@ -77,7 +77,7 @@ struct mlxcpld_param {
>   * struct mlxcpld_led_priv - LED private data:
>   * @cdev: LED class device instance
>   * @param: LED CPLD access parameters
> -**/
> + **/
>  struct mlxcpld_led_priv {
>  	struct led_classdev cdev;
>  	struct mlxcpld_param param;
> @@ -92,7 +92,7 @@ struct mlxcpld_led_priv {
>   * @base_color: base color code
>   * @brightness: default brightness setting (on/off)
>   * @name: LED name
> -**/
> + **/
>  struct mlxcpld_led_profile {
>  	u8 offset;
>  	u8 mask;
> @@ -108,7 +108,7 @@ struct mlxcpld_led_profile {
>   * @profile: system configuration profile
>   * @num_led_instances: number of LED instances
>   * @lock: device access lock
> -**/
> + **/
>  struct mlxcpld_led_pdata {
>  	struct platform_device *pdev;
>  	struct mlxcpld_led_priv *pled;
> -- 
> 2.50.1
>

-- 
Lee Jones
