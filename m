Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836051;
	b=t5nhQubuVg/8FF+lBOzgFaQ4XqXPOgqdLF0U/k4GnUdGiHYa4mqkX/LrF6O0Nbcdv5DR
	 VX0hmzDdyQ2saDN2CfPe2YyqPtQbTbouQo5XieH/Jp2wQ1VySxyh4YT/2DCNMbzobV8xm
	 1lw9Vuktw/rRRj9aTPbdcHRwuLC/E8Ngv4JwniyqHH+puMt1luhO00sjv9HGFUsFiLhXf
	 6M03ywTGT9fC7pWsCD3ht8MqmfG0+MgRwG2qDsCBNnYNqSAJXTYSub6NWGwWHFuqcB242
	 i6qpEEqnmiFu/ZqUWiL7Lw3Ku0aW2RmlkU0n92uad/kC2bDDfmqPWRrR5mBGTRjEQyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836051;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-AI-Review-Draft;
	bh=Z/9ulDomTczVn09IkOENmwoTZpDi19bVzN4xtInKCrU=;
	b=ZHhA8B+fJdd4xWar/WaGCi9qCQJB/JYMR7/zNfBG0JahZ86LOSGB6c+HK+L8SNOQvgqg
	 I21iDrgwhWcfZeFb3kOpOApVS2wl+SWO5ghAH9ryfd+23/KyUO1jUvsWvpuNKJriIFAPB
	 hQzm73K+DrVaflo6xWD0JwEmMqDUTR22VMdZVmjcNT/IaFFmRh+lnPb4x3ka2txzXkg7/
	 VPvCiyhw++Bn1YunRKSEYyE5/fYEkcvSA9cs24guSaL5pCNc8Jq0HUnd7dcL+awLTTa9D
	 q71IcDDB1BB92JiUUuX0CJa3x+T1kcgt3kfHMPs5nccd7y9cG3g6VwcoN13OSQPLYXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PjEy/oBN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B5B8606A33F;
	Wed,  9 Dec 2026 17:07:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PjEy/oBN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE3A11F00A06;
	Wed,  9 Dec 2026 17:07:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836051;
	bh=Z/9ulDomTczVn09IkOENmwoTZpDi19bVzN4xtInKCrU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PjEy/oBNcKTXqTV6+dnbaRXQBgcsv2iRB/OEbRL+Vvrp3bOT/j4VfEv/JCvABLqCl
	 Yd1RRvS4t5nQISzYPwKRW8RZfQBlmgnwDoTBn1G0Vorz0Er9M1V/DVJ+JsviGp6Mh4
	 8IrHIkydZDLjPU881C9+hT3omg0SHOqaW+9UOFQYHHGMb8bbq/KbsrLBvw5s/ysCQn
	 JdIbXvmxOwJgcQ0LXCJ/OeVAJWNE9wi3fkx4pZiWZeUFc7dl4FGoV2LL8QwiZkKGXd
	 zhn5Yz/wi5KrmgBAFx+tgxR70MoaZ6s5LMhET8x+BvdYzNkUVHPMOglKu+pMRabvAW
	 QHf+Y1xesgp3w==
Date: Wed, 9 Dec 2026 17:07:27 +0000
From: Lee Jones <lee@kernel.org>
To: Jiawen Liu <1298662399@qq.com>
Cc: Pavel Machek <pavel@kernel.org>, linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] leds: rgb: fail grouped LED probe if cleanup cannot be
 registered
Message-ID: <179622732739.84330.4423888888893640289@kernel.org>
References: <tencent_492089751D9C72019D7FB92B87EAA98B5209@qq.com>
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
In-Reply-To: <tencent_492089751D9C72019D7FB92B87EAA98B5209@qq.com>
X-AI-Review-Draft: <tencent_492089751D9C72019D7FB92B87EAA98B5209@qq.com>

On Sun, 29 Nov 2026, Jiawen Liu wrote:

> The grouped multicolor LED driver disables sysfs write access for each
> member LED, then registers a devres action that restores access when the
> group is destroyed. If registering a restore action fails, the reset
> helper immediately re-enables writes for that member, but the probe
> ignores the error and successfully binds the group.
>
> Propagate the registration failure so the group cannot become available
> with a writable member LED.
>
> Fixes: 37d0849ed392 ("leds: rgb: Add a multicolor LED driver to group monochromatic LEDs")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>
> ---
>  drivers/leds/rgb/leds-group-multicolor.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/leds/rgb/leds-group-multicolor.c b/drivers/leds/rgb/leds-group-multicolor.c
> index 34c5ec2ea91f6..e548176d6abe6 100644
> --- a/drivers/leds/rgb/leds-group-multicolor.c
> +++ b/drivers/leds/rgb/leds-group-multicolor.c
> @@ -145,7 +145,12 @@ static int leds_gmc_probe(struct platform_device *pdev)
>  		mutex_unlock(&led_cdev->led_access);
>
>  		/* Restore the write access to the LED sysfs when the group is destroyed */
> -		devm_add_action_or_reset(dev, restore_sysfs_write_access, led_cdev);
> +		ret = devm_add_action_or_reset(dev, restore_sysfs_write_access,
> +					       led_cdev);
> +		if (ret)
> +			return dev_err_probe(dev, ret,
> +					     "failed to install cleanup for %s.\n",
> +					     led_cdev->name);

devm_add_action_or_reset() only fails on -ENOMEM, and memory allocation
failures already print a stack dump, so there is no need for
dev_err_probe() here.  Just return 'ret' directly.

-- 
Lee Jones
