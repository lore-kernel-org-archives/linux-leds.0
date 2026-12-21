Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844668;
	b=NE274j+mC90cUh2n8npKeSdPBVpDxTkRFXlgiy7l5raVd5Tk4Ur0rtaR5+2I6p12QmAm
	 OMJZqP9py+2Y2mF4QkAFwoQ/pBt+r6bjRQ4bIRxdi3IZZDQb2JqO4N6Siwndrk9lPlQcI
	 uSiLig9jPSUZWiI7aM5kiI0yh/VA76XVNKiEUSdxQlpzk+BEM1dHyXe4E3n0zgNnK8u/4
	 2l9zFPSsp8zt7OwdyUJCf+yq/APDkYHkKuepTkT7z/Ka5Fz94+7bo+BKsBu+LnFlpDoFn
	 u/n0ObXCrRUY12uQdRkInF9H2lgNyiLwb2W589Zconx+pFkEGyDzQlgRYV9NMhznz2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844668;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BBuT5Nc5jD/FZW9CsZprkXb295uYFvPFt6UlSjPj3gU=;
	b=a7v6ROczsJmKe5LN6jxeX5U2dB/rNXEUxNUiP8UsGaYVkL+yM7V7JdDfL9EFtaFdWbOF
	 apdBGUX0ujBWFq/guKfLcJNGYRuKpr39F/TgHFpeczQch6rmhCj5d0+Id/My3EDjM01+F
	 9VlaQouHiLOg5W5Ch1fbz0NEoDxqIso8fk/h2qlWZzchrVmgwBzU5Ioq4ZRj/PhWHkEqM
	 xbE3tnUbDzL+GVJ7XyQhfef/bkVXdBw8/VTP0+9x96WtwtYbhKlZwKq3aG7+aOKfMjTIu
	 cNDFaRpZUgFlLDrXpr0/YWI6WtR+7neNTRQboe4Gj9n81Nhq3srLRXq6huZtbwa7QjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bB2wKGYF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7322606A31A;
	Mon, 21 Dec 2026 09:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bB2wKGYF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CA151F000D9;
	Mon, 21 Dec 2026 09:17:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797844668;
	bh=BBuT5Nc5jD/FZW9CsZprkXb295uYFvPFt6UlSjPj3gU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bB2wKGYFSU8RjhPr8vhGlLvPUP7/lcrWFKFYYDRxAYjPc8Il31tl6KKFX5SZ1Foe0
	 721iBgGxYKYGwsJZImwGA2Dw2SnL936j/VvFfeqWOCCcL3UZIf4QIHR9irN6Cjb1Sc
	 m7zrYbJRVT2VyVIb/vREG5xA3vmVqe3NKxejqYjRAUZjR4D4nUEI+rzKZFUpvpufUj
	 I+rAiMIzBnsIkvjtgnT9s8G23zxVMASMLxjRp3hsW1e28zsEs+9Sx0rakfYcza6ypw
	 SnaqelSf5BMhp4aoRWUKUPWtaDS47++u8Jt9MLl27sLd4aXnY0+W8J0YYhfhWfV/4O
	 c5h0301KeREzA==
Date: Mon, 21 Dec 2026 10:17:44 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: krzk+dt@kernel.org, andre.draszik@linaro.org, conor+dt@kernel.org, 
	lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org, 
	mfd@lists.linux.dev, linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH v3 1/4] mfd: sec: Skip IRQ handling during sleep without
 an IRQ chip
Message-ID: <20261221-debonair-voracious-guppy-3f323f@quoll>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
 <20261221-regulator-s2mpb02-v3-1-98160fd7eabf@gmail.com>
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
In-Reply-To: <20261221-regulator-s2mpb02-v3-1-98160fd7eabf@gmail.com>

On Mon, Dec 21, 2026 at 12:35:02AM +0000, Jiang Tianyou wrote:
> The PM callbacks unconditionally disable and enable the PMIC IRQ.
> Without an interrupt in DT this operates on IRQ 0. For S2DOS05 the
> IRQ setup also returns NULL even if firmware supplies an interrupt,
> so the driver could mask an IRQ it never requested.
> 
> Clear the saved IRQ number when no IRQ chip was registered and skip
> both the wake and interrupt operations in that case.
> 
> Fixes: 360d15d6ef6f ("mfd: sec-core: Fix IRQ handling after resume if this is not a wakeup source")
> Fixes: bf231e5febcf ("mfd: sec-core: Add support for the Samsung s2dos05")

This does not look like right commit. It did not touch the seq-irq file,
no?

> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
>  drivers/mfd/sec-common.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/mfd/sec-common.c b/drivers/mfd/sec-common.c
> index f852564..81d8ea8 100644
> --- a/drivers/mfd/sec-common.c
> +++ b/drivers/mfd/sec-common.c
> @@ -220,6 +220,8 @@ int sec_pmic_probe(struct device *dev, int device_type, unsigned int irq,
>  	irq_data = sec_irq_init(sec_pmic);
>  	if (IS_ERR(irq_data))
>  		return PTR_ERR(irq_data);
> +	if (!irq_data)
> +		sec_pmic->irq = 0;

Honestly, also 360d15d6ef6f is not buggy I think because each device had
an IRQ that time.

Best regards,
Krzysztof

