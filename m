Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798364770;
	b=WUO3qD6Nj+3znSu+XhW65/hBlhd2TdF+KeWDe88L11U7ws3dnGB769YFv5wKAWd8ayLl
	 vZoMyRhKlBprkATMum8HpR1rnAdc2Sx6gJ5J3lVB50/8p9UtlXFDRzdarut3ZgMlXNhIt
	 xVFth4uCwx8zsPKWvoC0Bi8YXg+OAhNkhE9dDwm7tQOeuFHzfYLsxMxzGjERjtc4W9N52
	 Ycaf0/OleZ/xn/E4TpBoSK3saoLtjJmM0lrdbP9HK32o/N0OAmodpTO00ROzcxkBT/jA9
	 HPYsT8zcL+4dtMgcQX3w+d79oiYEHPcefe6ULy9PtJiHmrw2GdDymhvgkPT2He3qwJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798364770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=fzLIyveoS9U6i8yEBQha8UGLth1VtkNZtwlNNSGezyo=;
	b=bskg8Vplglu8OiMfZQzBGMfrSDIPIBLRkD+nML7DX4qoDqpF4siMezTfOEv5DrPBB3No
	 YtmP+twaFrMtT/9/AidMig1iika6S89UfBVtya0A3XlK1Eti82T+pGrQor8HgnClqRXFh
	 by4xv12X+wVnwO7ESFLQiGSWiKd3v2fqUyfRIHZZoAZJqmPWPeZiLt8fcnF3Yop0p+taD
	 9gZuJXckCbcwAt7+t+vWRu5shB8VjqeFd29LLjosdL3mKLNf1DBvcLLwCAyZCcs/0uje7
	 kyi7W93I4KOzI9WLskBN/BJXqKEFxpuxGTuh57ENqAbsxwXuWI8DkI3wj1E1zXcHFkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=U5L2W3wd;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BAB4606A322
	for <linux-leds@vger.kernel.org>; Sun, 27 Dec 2026 09:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BAB4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=U5L2W3wd
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so41084975e9.2
        for <linux-leds@vger.kernel.org>; Sun, 27 Dec 2026 01:46:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798364767; x=1798969567; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fzLIyveoS9U6i8yEBQha8UGLth1VtkNZtwlNNSGezyo=;
        b=U5L2W3wdH78Z/d27vyOkDZD+1PYl6BhNJgYj315baLRPMZkAsOfXBcVXJiMZB3CQfl
         gRaxxfWPNzh8Q+Dx7A5g6yK9c8hup4n/yoG3nAE745oYtlGR03mYiv6gYBUwn/2gcFoM
         Xbnwa2+6G6mFkTH2Q+Iz2hzmym04AE7zsKsJkknWG+hcU6Yqyy26CZYGsLDTMmYoR4RN
         nOBicJnyDTGodykSIcetpgo+xOMjCFM38ZLkUgDXbIBN67he8G+VfSOsXVpkhH3L5fmp
         9KWnggbigxHSb56ASs1QqBD8U9AWututTyajcwkTAgrsKpLwRaNWHd1S4NyUCQY5FBlY
         A9PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798364767; x=1798969567;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fzLIyveoS9U6i8yEBQha8UGLth1VtkNZtwlNNSGezyo=;
        b=SzY8um8cO5o7w4lZw/ioy0FvIR895fw5HSm8GUsxj7PvaMQJnQbPPwA/0/oj0Jnzdy
         Dx4ol4bRGSC4ydQsHh/PiWSAx87gnrh1XTymG7KdhZWqm96Olb/sWHsTreDY07T6xauk
         ukKIqVY1CZc2XnLxQoZuDyw2F5HDuh2UWTVh20FmHUt8xP44FljIP6rSVJzdVqWaSxGn
         cJhKYnFbdIlpACx/bw94Pc6m29q1GJrU+bvaw0JkDiKsYCeHW2y8bA0wpvibikbjbpsw
         1woleOPmjIC5fe85VQL5KiNGLnXuBZ1jdwm0V7aVDX9i9GfkuEaUCE2tE6pMlShsiBLH
         7cew==
X-Forwarded-Encrypted: i=1; AL+hErGyAQfNxZ5mEeNkvV1owpo6E45zH3RGRClrR5x+wyyfF+pw+v0qcsLF+wJJXPT0TVyKTDA4zf9qms22@vger.kernel.org
X-Gm-Message-State: AB4q+uFZCkro8AT8SxMzpUbsckKeoFoE5z11SLtms/Y5mo/E46IvM8Wo
	uVuC6/H2gULR0AhDppmyiW4Y38U6vym8V9+lccJm5H7LnF6ePWw0Eacp3CTyUwlNYAo=
X-Gm-Gg: AZFdTZeGPjxmpRIn28cCnNn3zCAJ+ZGAn7yR7YOJ+i+uMaOXD0UrZKTAxAdW/PMf2nP
	9HWqBdhTT182eNguUexA4wNAkEu4n4M1MvtHyvQQX0mVoUB6eCpjfzgdCM9lWC7jcqJg/jyBVp2
	GPJEih8dcazDJXuvsrXgEdBeVEwyJSiaRyy0HPkLkrT0n8ZjdDELu6L5VE1wdrcf5fwgdMluKJB
	MC6keT+iuscFuowK02zvVdfZ0oKoKjrpSbsLl4uBXzcXew178x7zQH/yNiIeLqYQmfe9iL81Ljo
	Dc4Ci+nBB9Td8oyod/o4HAeHsC7dILVKNtQLJTjVfPl0e1OvXjc9z8PztOYZT1JvbrzEtfSNmAK
	40DCFv2O/QnDpPJNMrW/Xqgh9IWHvyWQlI6wftYnLy/slt8kIaNfDVbIEVOhGovq3LhItPN+x9Y
	FiUD8cwicnmiuI9+xU5INu/VQfYfkqTdkqR2gdoRU1depWSsfehtWqVvG3U6pLpOTuJytAh4WO9
	FoWnCLGzCFTiw2pXjGUy4r9d0n0tJ6QjohmjyB6sM515/RuDpFauGpkwIPCZISYmOoD76FlYhyd
	zFES+JKL2UyX5G7SykuTVkoYlTuq6w511HnI+ykxico6MB/PSPXk8sQ=
X-Received: by 2002:a05:600c:8287:b0:4bd:813f:5587 with SMTP id 5b1f17b1804b1-4bdcf8b5828mr273173135e9.21.1798364767630;
        Sun, 27 Dec 2026 01:46:07 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm704189235e9.3.2026.12.27.01.46.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 01:46:07 -0800 (PST)
Message-ID: <a87ffbd9e82d98dccd24bf26961645829ec15846.camel@linaro.org>
Subject: Re: [PATCH v5 3/4] mfd: sec: Add support for Samsung S2MPB02
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: jiangtianyou189@gmail.com, broonie@kernel.org, krzk+dt@kernel.org, 
	lgirdwood@gmail.com, conor+dt@kernel.org, robh@kernel.org, lee@kernel.org
Cc: dsankouski@gmail.com, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org
Date: Sun, 27 Dec 2026 09:46:56 +0000
In-Reply-To: <20261226-regulator-s2mpb02-v5-3-85b0775f4213@gmail.com>
References: <20261226-regulator-s2mpb02-v5-0-85b0775f4213@gmail.com>
	 <20261226-regulator-s2mpb02-v5-3-85b0775f4213@gmail.com>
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
> The S2MPB02 companion PMIC shares its I2C address between the
> regulators and a flash controller. Match it in the Samsung I2C
> transport and limit accesses to the common register range through
> LDO_DSCH3. As on S2MPS11 the revision register is at offset zero.
>=20
> Add a regmap_irq_chip for S2MPB02 in sec-irq.c so that, when
> interrupts is present in DT, all eight bits of INT1M (0x02) are
> masked at probe while future child drivers can consume the domain.
> Cover the documented IRLED_END source (bit 5) and group the seven
> undocumented bits under an explicit 8-bit _UNUSED mask matching the
> S2MPG10/S2MPG11 convention. INT1 (0x01) is clear-on-read in
> Samsung's vendor driver, so omit ack_base, set .init_ack_masked =3D true
> to perform an initial status read during probe, mark INT1 precious,
> and keep INT1M non-volatile under REGCACHE_FLAT_S so incidental reads
> do not clear pending status or trigger zero-initialized cache warnings.
> When interrupts is absent in DT, sec_irq_init() still returns NULL.
>=20
> Define the register offsets, regulator bitfield masks and regulator
> IDs shared with the regulator driver in
> include/linux/mfd/samsung/s2mpb02.h.
>=20
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
> =C2=A0drivers/mfd/Kconfig=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 2 +-
> =C2=A0drivers/mfd/sec-common.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 8 +++++
> =C2=A0drivers/mfd/sec-i2c.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 32 ++++++++++++++++++
> =C2=A0drivers/mfd/sec-irq.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 20 ++++++++++++
> =C2=A0include/linux/mfd/samsung/core.h=C2=A0=C2=A0=C2=A0 |=C2=A0 1 +
> =C2=A0include/linux/mfd/samsung/irq.h=C2=A0=C2=A0=C2=A0=C2=A0 | 12 ++++++=
+
> =C2=A0include/linux/mfd/samsung/s2mpb02.h | 65 ++++++++++++++++++++++++++=
+++++++++++
> =C2=A07 files changed, 139 insertions(+), 1 deletion(-)

Reviewed-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
