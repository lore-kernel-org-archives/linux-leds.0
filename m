Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959536;
	b=CzWKEKE6laNHrXZ4RJ+YHyYdPx/E4kug63RxkCy4lm/0d1Zppp/N4nwLqGj8uxPxiB8O
	 8272iVTZZa/PeEeLtJIG0ZFoBvv4MFemfuZRUAYQDx4RIbrKeg9i/04+fADDA1kvEYWGv
	 rzHspHpwtCGebtKFUZ4wcpBy46A6EQBmUNVwfFFxBIvzNjnbCe97dKZA5SsMydHlsHvcN
	 9+ucKhbrr40+AIGgJQKFNkY78+GrYLLZ+v/mZQQtJVKxxCEtgcvjmgpqn5r9QKa2YGh9F
	 e4ngPdVANsL0tfTeXsp9AGe33TulqHQkJCr2KPdVKFdqGvkCHfqQ0gei0MDPREFMO2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=5wrDO+MXfFCJ+PvVr/Ph5bGDdCYQ5faUgU+6aVxy614=;
	b=omH41FimLGiZku0+jlb6jV2tgi7HaZ+w/mwm9lXTvwlx8+gyeUJiljlXJzdcz9FGMSsG
	 vIPUmr1Vh3zqssUdDdatL3EfnmJ8/inU+OnA4CK08dR4YOXcvklBw/4eh+1uqnYZ8Rof3
	 bi2ee5zWBObHSpM9Q0s5oW7QbCOy+zT0iw2x5UdnSEujz334MqoIhLY5Qm9flwFeGmFml
	 ve53VPaXipFMw+YFHGIO4o8nuStYXEXy8lMaYtd2hNktFyVb84vxfxXjD0RWl4p43N7YK
	 muDdoRjxxbunrhLwD2J8LzR2XBlzpwSWdpOzk8ET/jmCOZ7UNTqZvmI5O5/242cUUfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CufCONjV;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06024606A339
	for <linux-leds@vger.kernel.org>; Tue, 22 Dec 2026 17:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06024606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CufCONjV
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso8738825e9.1
        for <linux-leds@vger.kernel.org>; Tue, 22 Dec 2026 09:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797959534; x=1798564334; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5wrDO+MXfFCJ+PvVr/Ph5bGDdCYQ5faUgU+6aVxy614=;
        b=CufCONjVIblYr2SrUYrjT7Qvr4B03I2gB7sxlm8UfxaTbmXBuvK4m+FAw2+i/tyMmS
         bJR6efkE85TVJG2gDribkq5TyhkyPsM+66TdqU6LCkX9uE7NaQdVIRn2mVaxpf8CwQRH
         feJRTokqbZWe5uEnno5VT1lq1Ry56r2HT41dgEW9iW9igL8MmJfROz0A7xkSsJPraEdy
         o0cmmrh1v/UVG515lfjOm5UjK9CnfuRSAH3vNlgPckoL4INnjPZAf6DleA8n/6nAdarL
         tCfQSYW1FGdId3S8RiNJbKM8gkg3cB4stpbNJKabJVqr5vh5VYxEg5osOSvKXtnpnNQx
         K6Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959534; x=1798564334;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5wrDO+MXfFCJ+PvVr/Ph5bGDdCYQ5faUgU+6aVxy614=;
        b=Kl5Iy6CVHvIiD91xyBwb1JHuxIQg7NGx8AQrUiZLwWKeJFUZxZxJ4iI1ntFAlwtqhe
         baFNfphRkQy+8FRdbP0ZTX/ouwqoDbuAQ9jstL58XOecuPJAJ51YQ56jjyw29nZtonPx
         GwRbCT3ToeWI8NdF347z+ctSEYn/uz9gHtZa5tmvZMWxac8IWRl3S0mvaX5QLv/1lvY1
         R/lYAOxHOxD335cf2VT+e71PncvuKwGIRRFSqXb5Vfgbca6iPg1cRmPccsEveYL0V/uz
         xGgbwRmaUa/GqWzMZvaA/gPwYwOk5QO1VgIjPFlmggZXYnFNXUS2AyI05R5y00iY6UPP
         Ry8w==
X-Forwarded-Encrypted: i=1; AL+hErFk2kqan+3Hzb3cc0BClv8MskfZ/TrC+geOWIRvAjkNg71rn7qEoKFii97kM7wBopoIzvN2ymVVSmFv@vger.kernel.org
X-Gm-Message-State: AB4q+uHM2tFx7KVg2kBr9fA2wzPk3E60zpLqR5Css+yk6J4FiguFkfnH
	87f0GElwNM5wxHZwB008S5lUR4FCQoS2hrUOmf5A6HD0f1UA85nC6kss4yOsR2lOA8g=
X-Gm-Gg: AZFdTZfhec2AeUc84MLQj3lwm3kpeeVPLVGzZcgei/cZOJF4PTnG33cXsds964D7Hja
	LrJBIRf/fnVbGOkrIFSMGWjl6BbE4SLixfAjB6edVJwiVQSx0KCt7EfThjNpywlSipjCAoHYAzP
	5D/nI9T+9dqf8v9MfW9pewqy3gwZEUkdbhycdYARDpEsgyLQiNHA+hmj3sfwLb6N/bz2/kqq1pX
	BLxl6dVRlUG5x0OhqPDrJIoroUgcuaf3RntxSQaRQaiRdV2ERFa1UeCeh9wV/v5tkxwUMoNO7m3
	OY7XalbqJJIX1ftjOlAFEFZxnzJD2i/ZbkVum2a7oilwCx2C2kOG/eU7Z0+BfEfuPDQh6k4XRu8
	aRa+7JwEq4EgFhTxNd43rx+euYAngwNWqu3doDOOdKPi1XGVAEg151Mf9rghWTdW61gNIwcqtiz
	73Mv4hqM9W/i34z/DQqO/nHZb3eKkxjiAcNJeiULZIoCTolAVTCHOa5LgFSWz2hYsoa3SPoz6sX
	3Ika8+OCxrTz1UiVqDFxZUlc5NjBKVLCPVdCxJaBLYsS788D4H2ahaabCK9plAq0MR1l0dn24Ar
	a/nAwnWSxRWBrpGP7ErfO16pgfYz+sXun/fKCXLRy6WuNLfk1xhEGzQ=
X-Received: by 2002:a05:600d:18:b0:4bd:d53c:a399 with SMTP id 5b1f17b1804b1-4bdd53ca3b2mr17239525e9.27.1797959534315;
        Tue, 22 Dec 2026 09:12:14 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm21039249f8f.38.2026.12.22.09.12.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:12:13 -0800 (PST)
Message-ID: <6b9249c94c4e036fc1d9bfcf506e382f13900314.camel@linaro.org>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: krzk+dt@kernel.org, conor+dt@kernel.org, lee@kernel.org,
 broonie@kernel.org, 	lgirdwood@gmail.com, robh@kernel.org,
 devicetree@vger.kernel.org, 	linux-kernel@vger.kernel.org,
 linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Date: Tue, 22 Dec 2026 17:12:59 +0000
In-Reply-To: <CANiBRxfM4Edo0YRWFeyGUQqrB1J-WgJkdSrbnUoj9-Jg0-Wouw@mail.gmail.com>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
		 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
	 <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
	 <CANiBRxfM4Edo0YRWFeyGUQqrB1J-WgJkdSrbnUoj9-Jg0-Wouw@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Jiang,

On Tue, 2026-12-22 at 08:09 -0800, Jiang Tianyou wrote:
> The chip does have an interrupt. The Samsung driver maps one source,
> IRLED_END, to INT1 bit 5 [1]. The regulator driver doesn't use that
> event. The binding describes the interrupt line, but the only child
> I register in this series is the regulator.
>
> I'd leave the line unrequested until there's a consumer for the LED
> event. In particular, the parent shouldn't disable the line during
> suspend when it hasn't registered an IRQ chip.
>
> In my held local v5 draft INT1 (0x01) is marked precious in
> s2mpb02_regmap_config so incidental reads don't clear pending status.
> I haven't written INT1M (0x02) yet because its reset default and
> interaction with the flash LED block haven't been tested on hardware;
> would you prefer masking INT1M at probe until an LED child is added?

I'd prefer adding a regmap_irq_chip for S2MPB02 in sec-irq.c to match
the other Samsung PMICs rather than special-casing it together with
S2DOS05 (which has no interrupt support at all).

Both S2MPU02 (regulator child only) and S2MPG11 (no child consuming a
PMIC IRQ) already register their regmap_irq_chip in sec-irq.c even
without an active consumer. That way:

- With 'interrupts' in DT: regmap_add_irq_chip() masks the
  interrupts in INT1M at probe and avoids potential spurious
  interrupts.
  For the remaining undocumented bits in INT1/INT1M, you can add an
  _UNUSED entry covering the rest of the register (similar to
  S2MPG10_COMMON_IRQ_UNUSED / S2MPG11_COMMON_IRQ_UNUSED) so all 8
  bits get masked.
- Without 'interrupts' in DT: sec_irq_init() already returns NULL
  without requesting an IRQ (and with your patch 1, suspend/resume
  won't touch it).
- Future child drivers (like the flash LED) get the IRQ domain
  without needing another MFD change.

Marking INT1 (0x01) as precious in s2mpb02_regmap_config (and INT1M
as non-volatile if cached) does make sense.

Cheers,
A.

