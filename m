Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221289;
	b=TUvM3Qzk6Ah9s/vI2quGwZjhLVJ/IUA7ZAbhq7+VTDRYlm/vjj9G5X8tpqYoOdN+pcwC
	 L49jw6lPtMzYoT9BfttAgyGcTR+bBc8ZFgPY5WjdsdB4oW8if0BbUnmTdHFA4maDezi7F
	 y8K2gZ/1koJCc2ysZlkoljZHli5EIsnDmdQwvn5BqrKRYsqeIYp9ZOoMSsdaWeku8I21T
	 6B4J1rdMoH4IUne+yNi8vN6JMujV+VJVHx7K8uvtf2lBK7UuRQma4FB8jTMLq9iwmzuT1
	 2SpKONxYxM/7ehOlBCSUVOltopp9hUZOaDj5+B6CZXdu2BDguOmu8sbZLbb4zH2UrCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221289;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=88XWI4Nv+1udfcDkMZpQeO2BCQLXDKjXkKFMyRpGF50=;
	b=V3SoxfDfUW8a6lIDw9/mM93DvJ+XoBMwrj0anqDSfmyaUM8asWXPoQqZ0gIss9/w+TRW
	 3Y+k3Qsm7wPIrJfcbYFuUwZmOeFD58Mny0M1gyIxDbXuusPMGtoPX1BK+XuHU7OdROAwY
	 ITPnNWB98uUPfzGMXORHWjlJFHwugUCGzRKFW6ooibVVx1RkUBdNywW4OBFtDajKqll1J
	 uWcfCnVGNprY7CiWzJ+HI6EZndeZKfNxMgG6lOVbR10mC54gSTZg1e7ANECPC+bPkJ6TX
	 ofk4fDW1AWn0omBTKC7juFYR31SW8bFpHFN0jdM4tVy5Fqi+JEIGjijSruzmBdLs0zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MUjRu0lj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B84606A31A;
	Fri, 25 Dec 2026 17:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MUjRu0lj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6A3C1F000D9;
	Fri, 25 Dec 2026 17:54:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798221289;
	bh=88XWI4Nv+1udfcDkMZpQeO2BCQLXDKjXkKFMyRpGF50=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MUjRu0lju8J31tIkdB2C8BrZnmbuT2748G087D6MXEkxgaPgWoX+QaisSM2GAfd2J
	 M8lX8Ig7Punz2rp7XDd7wj/Jm3qGlMpZv/xQRgpvw576+54k5fq0WoNWEN6f4tBzSZ
	 wQKVxKuM9xO++oVoSN0CaZrY6qnO2vSOQgNS6fgnhd3qKL4h0EgZ75BRE6ShEB/x3m
	 pezmWLLED1IPj8+l2MOYBxyd7nTAmlUV6rKg/Y7qXGfdLhmfmIvfCp8zEycmUgR/59
	 iFeJT29jKqP7wV0QKi2BPjR0HrIFfOprAk6ncfrf9G6sFa843H8HZFNznLay0WkImG
	 F9HEawpof2u2w==
Date: Fri, 25 Dec 2026 18:54:46 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org, lgirdwood@gmail.com, 
	andre.draszik@linaro.org, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	dsankouski@gmail.com, linux-samsung-soc@vger.kernel.org, broonie@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, mfd@lists.linux.dev, robh@kernel.org
Subject: Re: [PATCH v4 4/4] regulator: Add support for Samsung S2MPB02
Message-ID: <20261225-flawless-arrogant-mustang-0fe6ad@quoll>
References: <20261221-regulator-s2mpb02-v4-0-23b95da1b2c9@gmail.com>
 <20261221-regulator-s2mpb02-v4-4-23b95da1b2c9@gmail.com>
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
In-Reply-To: <20261221-regulator-s2mpb02-v4-4-23b95da1b2c9@gmail.com>


On Mon, 21 Dec 2026 13:27:35 +0000, Jiang Tianyou wrote:
> Register both buck converters, the BB1 buck-boost converter and all
> eighteen LDOs using the Samsung MFD regmap. Look up constraints on the
> parent PMIC and tie the regulator lifetime to its platform child.
> 
> The two-bit enable field also selects external control. Disabling a
> buck clears the whole field. The generic enable helper would then set
> both bits, bypassing PWREN on a rail such as the DDR supply on
> Zeroflte. Remember the boot mode for the next enable so the SoC can
> still control the rail during sleep. Use the always-on mode only if
> the rail was initially off and there is no mode to restore.
> 
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
>  drivers/regulator/Kconfig             |  11 ++
>  drivers/regulator/Makefile            |   1 +
>  drivers/regulator/s2mpb02-regulator.c | 214 ++++++++++++++++++++++++++++++++++
>  3 files changed, 226 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




