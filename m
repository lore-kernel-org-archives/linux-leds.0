Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798364438;
	b=SmixFxxBFxjfsq1Q23Mdvli24pNT+qt1hzbJw4i6aLquxq5f3H3ysPJbvyY8aZSQt5gM
	 UIlU7adCnr0I6d6ikav6Puu2wVbSowlnJ0+P82X/EhGCyqb7iDVWHmCODIgMWp5KH2bMK
	 n1pPDHFFLtFvwrI70ob5YX6T2rMuTb7wi8Z+X7YuF4QmhYwO8EaD080wFMd6CifcEqEJY
	 P2XBDBQacREA6pxE2gqRSkjL9yC44XxjfdJ2OREmsudPEORcmKa4S5d5jqEI52Sxh+X/4
	 JFe2BdmqZid+DpIsvZ4FO22/QT774YbTEhphMMxkNUj/YABnjQgZtWutjThEbR/V4Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798364438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=MbIpHNXVsxGC7kHxPTdHtR43TyOGTG0iKvUbg0Io674=;
	b=WXf/MkpQMfUK7ld74HWnbg4d/UnhMxJGTVT0/NZtvqEmdoaX4yvFkRT57I5MFXDH3wn5
	 DIVnisvXbTLAVKusUDw37ab5R2IouKmfzP6KuScNRm5nPXXFK/63Jl5dAM8ctj6p3WJgA
	 mIkIR+yYLXWtnoa9tBbVeoimsaP2MW1BMJspzxu6YrqyaAEJVb6RbnByiir7KGE7LHUdM
	 vkvO7quUPgh22TpxEv23jm4yqMMILxILiYYav4E2/OB5gC24K/6C92Z/5c7AfLEW66ZfN
	 KkzMSu0KmV6Wg/toFPvOZjw0ufU5NRBtOmZ4iEIQbq570THUAYSNe0YdLbxo3RXMsvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dn8ZTCNp;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C677606A320
	for <linux-leds@vger.kernel.org>; Sun, 27 Dec 2026 09:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C677606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dn8ZTCNp
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so31765855e9.2
        for <linux-leds@vger.kernel.org>; Sun, 27 Dec 2026 01:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798364436; x=1798969236; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MbIpHNXVsxGC7kHxPTdHtR43TyOGTG0iKvUbg0Io674=;
        b=dn8ZTCNpWNvZzIJ4Z/7TJbzdLKahx+lPlssrlakSMVru7GI5nf+Ms5wCSfsgF9lR6A
         VOMy4BENbxuS6eKmPvI2VxiKs8i1WbkZOixgw/ty9WH+dDKn6EN4WukEDsvvGy9Lf3Lu
         M9HUQE6/6f8qRYhYKmyhtQwm3ogTdmFkUmvFMr03bFYWN0hE507d6tDFURVC7rwzHjsd
         w9sNMot+qP6u6LjEwd/0K1Wp2pxwNJ6Sd1012WToaRWJJt+RytwKytkaPCvTt0iRvKCZ
         afHMjm18fjEKXs20QgFiOqFMM9pT3287Ts4Y1cGXHDuWVdO6Y606UdE7c0kdSJs7q30+
         vLkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798364436; x=1798969236;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MbIpHNXVsxGC7kHxPTdHtR43TyOGTG0iKvUbg0Io674=;
        b=nYY04YkGo913WfIT5cEOhdvSoUAISbYCjBrGUHk/Ucdx+I2OHIqVDJZyM9mOgzsYmH
         ygoHtkyWIZ4UQbJc7olS7XNgcpE4fA47tSr8ZXveCB+b5WP4+VZtL1FUKo77Yo/ZzbJN
         PiBevD7elIKwTt5Erv4SFb8so9zAOMNk2VpONnJa2h4Xjm2laP2z6xLsx8r+Y1ihnJvH
         rjhql7TrlyppZ5Nt82cNslp9XI/4pxGfSvjnaK8Cg5oKiwyIlIBgRFU05jfhcqoXPno9
         8BkBWhBkKYKOXxJzvDe13rDSyfxEwtCuNEs/ktxnvv2OJwpBLgknyqd2xCunaRsIyfRy
         27Vg==
X-Forwarded-Encrypted: i=1; AL+hErHRM7BmkovJfAi4TSGneogVNuLWpo/0gAeyMS8FJHAw6Mv0CTq3Wx3GyJEq83AKbYv5SjBIJ9dSE7Le@vger.kernel.org
X-Gm-Message-State: AB4q+uEpesZQtxYGcw2JalTyXEFXVSN19sFEvnGZP9t/2JI7+uAMk8fl
	NeUVz1RgdRvJDBMh7kqWypo9e4b6VL1ChVBohUI3Zjdq2tPceqP7s/TGQZm+FEDp1eU=
X-Gm-Gg: AZFdTZehSPeMrYJ4Nj0cYyY843OLWqItQXiBtHK1AS7WfYXJ/0pLkOav2DnH27/oIly
	YNIi55oXT0tk1yQjMlm0hDQ/LiWRDfJOlTRPpctdCG/Q/AoOk6ABcPVg6YTFzwcXjdsHlHiMSpU
	2ZojUk77/ZD7c1cZHJwBroJNKm6738dQrG+BB1dOMqFd1ctfQvtIEut/FJE1/LDeYNFaHq1SSIn
	GUYsaz6ufi4lUb5NmZNEJ5GVWg38b/IKc+lCAf9n4dYfBi0NYA0/kUj/RWdSaBwg0BjEUPwZUjv
	Ib5IHVyTH/mxOw+oVbtkCHKjfAPu3RaLndS/ZIgYWqzPHN0y1nOsWWlxI7ZpU03178oM2IjN4xo
	xHTq1jQuQECox70L9QArKVJcGlSwhMuRdouCI/i2uXFkzcrN4xjkU889UL+Nk9B51G/i7+LrJhH
	c1ybi6qu7f66p1qi6kb0JnBfC5Dt48rQsPgokJe7CF9x6U6UshINHHa6QadA7Eoqdtss4yTeP/E
	m2i7WXolzwhC5nQHh93eS3sNth+MWepNeJ7TkD6gMsPR5A9vlSI5j51ZRCpMD9KmoRSebRfJx9U
	UYX7xn2GimC66sINme0WgQH/v9TIilgaCc26K9eNaWliVxdA7xIHFqs=
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr277221495e9.24.1798364436369;
        Sun, 27 Dec 2026 01:40:36 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm555321235e9.1.2026.12.27.01.40.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 01:40:35 -0800 (PST)
Message-ID: <24cc18722111c87bc7d96026d2992b2ddec23414.camel@linaro.org>
Subject: Re: [PATCH v5 4/4] regulator: Add support for Samsung S2MPB02
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: jiangtianyou189@gmail.com, broonie@kernel.org, krzk+dt@kernel.org, 
	lgirdwood@gmail.com, conor+dt@kernel.org, robh@kernel.org, lee@kernel.org
Cc: dsankouski@gmail.com, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org
Date: Sun, 27 Dec 2026 09:41:24 +0000
In-Reply-To: <20261226-regulator-s2mpb02-v5-4-85b0775f4213@gmail.com>
References: <20261226-regulator-s2mpb02-v5-0-85b0775f4213@gmail.com>
	 <20261226-regulator-s2mpb02-v5-4-85b0775f4213@gmail.com>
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

On Sat, 2026-12-26 at 11:49 +0000, Jiang Tianyou via B4 Relay wrote:
> From: Jiang Tianyou <jiangtianyou189@gmail.com>
>=20
> Register both buck converters, the BB1 buck-boost converter and all
> eighteen LDOs using the Samsung MFD regmap. Look up constraints on the
> parent PMIC and tie the regulator lifetime to its platform child.
>=20
> The two-bit enable field also selects external control. Disabling a
> buck clears the whole field. The generic enable helper would then set
> both bits, bypassing PWREN on a rail such as the DDR supply on
> Zeroflte. Remember the boot mode for the next enable so the SoC can
> still control the rail during sleep. Use the always-on mode only if
> the rail was initially off and there is no mode to restore.
>=20
> Allow COMPILE_TEST builds like the sibling Samsung PMIC regulator
> drivers, since MFD_SEC_I2C depends on I2C=3Dy.
>=20
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
> =C2=A0drivers/regulator/Kconfig=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 11 ++
> =C2=A0drivers/regulator/Makefile=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 1 +
> =C2=A0drivers/regulator/s2mpb02-regulator.c | 190 +++++++++++++++++++++++=
+++++++++++
> =C2=A03 files changed, 202 insertions(+)

Reviewed-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
