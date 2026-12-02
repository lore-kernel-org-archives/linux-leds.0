Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228522;
	b=nkG9l2uFMl0hSnkVVy8EkLhb5Adzr6dsyLz9ia7UIr75FTa4a4o08rj5mMp7jw46qNIN
	 KOjPDPlu264JKJTIsIF/i1PycNPPuoVk+EeFNtDwcQEUC6xEr3NmgMXVBQwLhogJDPL5Q
	 jeAhujahnTkZV+H5Dg6w7LARTld4hANlGcH+6MZf0Re9o0nWEZ9292G4fUZ68yhBXSa9G
	 SZWiEwKovs5/ofow84ZFFqGA2PeuJXAl1IaUC4tMmsS16OKYTkTxAHhoJToi65pSu7LzB
	 +LlFIdBto7mFWr+K/Wt3XP63WVujWD6kMXS9qg8HPXk0UPskx19wcCHb+JIVwYxyPZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228522;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wVKnpekaytKWlj4LO3Hrbkg9KicJ+JbXLJJOAv3poc4=;
	b=pWzc8Wz2K+k8zom/K3CIAs6F/6o7WVS6xgjHARiHSl+h4EghtcETXrwFH/FfCADRefOH
	 nMv978LfG7USXM5D+MsqkrShFeIzjA6El1d3J8gBp5LH1fooidO9vF8+UIGq+av6lWi5P
	 24asiTtQQ+p069N9oF7qNvxrmXXQNIZvJmzgBfdT4Yv8YCUPhuE4W7nD7l0mpFJM9tlkb
	 1lmwMeCW+wX3IYOk4mevhiY67iiaYJiZpJdiyvuOOXTk5AAFdvnRA0ua5ixR9DjY7Ipqi
	 NcQjDzUaEJtf4zc+dbx/991S1MLBlh7slG6KhTnknYLRA7yEbIIgaBCiYwA4NVSCb5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PYUhKMxV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C42F6606A31A;
	Wed,  2 Dec 2026 16:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PYUhKMxV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 539FA1F00896;
	Wed,  2 Dec 2026 16:22:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796228522;
	bh=wVKnpekaytKWlj4LO3Hrbkg9KicJ+JbXLJJOAv3poc4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PYUhKMxVq773WkGTQI0jRoG9r0G/Kmpt8Lkci9ilFRwxhBjzj2IuKPzzcqEsYvU/p
	 f4meQD0KXCI2BaRWSEyXgPZBNGfCqjGVzBWd6yXQyqaKX7VjvMqvjhrw8Kv0pqUD0p
	 cQ4/81f3bblTxr6si5xAx9TdX2FZ7K0M7UKismemw9vhM103Yjv3ebqSyrKkBpCyZQ
	 bKAUCqCkLHQJNHgrg6xSUsZNJ2twCGyD8GYEyW5I/QTa0aoQyc/CEV1k1F1kb+7FyP
	 ex+Akg6ZZuxKeFmllm+kgylu7TtHjaOmuNqh2jFRlFRRy2Wuu9amah/UKiTUcqC3cS
	 fIczaLeSswHaA==
Date: Wed, 2 Dec 2026 16:21:58 +0000
From: Lee Jones <lee@kernel.org>
To: Cong Nguyen <congnt264@gmail.com>
Cc: Pavel Machek <pavel@kernel.org>, Luca Weiss <luca@lucaweiss.eu>,
	linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] leds: sgm3140: Put the child node reference on success
Message-ID: <20261202162158.GJ43081@kernel.org>
References: <20261125134013.2692510-1-congnt264@gmail.com>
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
In-Reply-To: <20261125134013.2692510-1-congnt264@gmail.com>

On Wed, 25 Nov 2026, Cong Nguyen wrote:

> sgm3140_probe() gets the LED child node with device_get_next_child_node(),
> which returns it with its reference count raised. The error path puts the
> reference, but a successful probe returns before reaching that code, so the
> reference is never dropped. The v4l2 flash sub-device takes its own
> reference on the node, and the LED class device only stores the pointer,
> so nothing else needs the probe's reference after probe returns.
> 
> Put the reference before returning success.
> 
> Fixes: cef8ec8cbd21 ("leds: add sgm3140 driver")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>
> ---
>  drivers/leds/flash/leds-sgm3140.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/leds/flash/leds-sgm3140.c b/drivers/leds/flash/leds-sgm3140.c
> index 107d02c3137f..5bc21b192d74 100644
> --- a/drivers/leds/flash/leds-sgm3140.c
> +++ b/drivers/leds/flash/leds-sgm3140.c
> @@ -273,7 +273,8 @@ static int sgm3140_probe(struct platform_device *pdev)
>  		goto err;
>  	}
>  
> -	return ret;
> +	fwnode_handle_put(child_node);
> +	return 0;
>  
>  err:
>  	fwnode_handle_put(child_node);

Why not simply:

-       return ret;
-
 err:
        fwnode_handle_put(child_node);
        return ret;

-- 
Lee Jones
