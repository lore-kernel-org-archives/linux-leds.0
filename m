Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364893;
	b=q7svZnakxZ6G2U9rjwWjTC+Ashpw0zqi5BlWj+9wMCanP/wCSIOmsGaQEvKq2arDbJOd
	 NpLQIa+oUSyQU4zxSM3ZHlrijQ8latUruC2Kql33W7JS4qNk5YFm0LjknLC5W37w1b5yD
	 4d35DxTwbJoALVoeSMwCROD+QfGpGnRgL0nGUTl8Sao6oa06PiMxJ4hpsldC3SMalqwei
	 cBA1/NPSi/WV7MYULFJeZiPgriyYqIqGhESqiRVUP/XTxKopz5ESiImDi8Ki/X78j0nBt
	 TyB+8vx5JhpSKXGP9HFtahfB+F7ySv4KqqRbRjqyk76PS4pKy1dCXMngdOiEEwOrsvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364893;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=pe7Kx5QSKoiGTW1qhyLEGXPxrXM4Lh0tJqHHI5SmUYE=;
	b=XIO5iu6gezKcCwU02AQYJ3tcFaviC43dtKyuoGvFs6FqrjlEHvpukJjyDPxV55BkRQ/A
	 7gTUk75hVMiDMPQdxjQgknsxu4Dk3D+Ue+LpZ7RnEYceMmcoi2+ijaVnzAZ91D8LtDzc5
	 YGbz9iPqsIZyToz7jFe7FSsYEd1hZCY8WXciQnvwyoB/Elp55CUHPjWYteiJWXCA3Luue
	 rYm72TBZ01Eud5bb+aVnLMWCNxFf4wc0Vb0Dm2c3IKJSMrm9htV5FKElJiuJHxZ9e97dc
	 nKbYUIThIgi/vx3cV8oiDzfDPT2rNDab7pK1zf6GgoAP9LATV1nCJ1hbKDk1N7bFsPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNJizLVQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 363B9606A32D;
	Fri,  4 Dec 2026 06:14:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNJizLVQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7105A1F000CE;
	Fri,  4 Dec 2026 06:14:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796364892;
	bh=pe7Kx5QSKoiGTW1qhyLEGXPxrXM4Lh0tJqHHI5SmUYE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dNJizLVQoR5Hn+EnQxctdl7U0bROIeA4DSAPU4anMfhR6u8H9oHGc45a1bS8rmwOU
	 DdGeFFTT6q39QlDn9AuRShtLEVem3hH2pB8xyS7IH1PbRJwNKN0EocyvPunkAsVWz5
	 efRuVW1iinp5PmIIe/ATi0gBEylSoBcphPAddH0Xfx3K0X7DrtRFobo6YJakxSsIpL
	 QKQrM9tubr/qEqXnJMZcqa+i7TxNwz2wDFM0J11gO6uXl/VkiCyIbOtmBLLQ5xuth6
	 t8tCqQS/Z/bVgOtFe5Sdt8YU7qXTd1AjL7gBoQMt3GtShnCpQKq27JEZAA75lnI4J6
	 2Cwpg8cZjxU5Q==
Message-ID: <sashiko-outbox-249199@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/4] dt-bindings: leds: Document Skyworks AAT2870
Reply-To: sashiko-reviews@lists.linux.dev
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261204060605.20688-2-clamor95@gmail.com>
References: <20261204060605.20688-1-clamor95@gmail.com>
 <20261204060605.20688-2-clamor95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 06:14:52 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: leds: non-canonical property order in
  skyworks,aat2870 example
--

commit 159c4325297acf20ce4712dd9ff17ec116c71379
Author: Svyatoslav Ryhel <clamor95@gmail.com>

dt-bindings: leds: Document Skyworks AAT2870

This commit adds the Device Tree binding schema for the Skyworks AAT2870
LED backlight driver and multiple LDO lighting management unit.

> diff --git a/Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml=
 b/Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml
> new file mode 100644
> index 0000000000000..3f3f3058af52d
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml
> @@ -0,0 +1,124 @@

[ ... ]

> +            backlight {
> +                compatible =3D "skyworks,aat2870-backlight";
> +
> +                skyworks,channels =3D /bits/ 8 <0xff>;
> +                led-max-microamp =3D <27900>;
> +            };

[Severity: Low]
Should led-max-microamp be listed before skyworks,channels here?

Standard properties precede vendor-specific ones under
Documentation/devicetree/bindings/dts-coding-style.rst (as in the schema's
properties block above), and placing skyworks,channels first triggers a
property-ordering warning from scripts/dtc/dt-check-style in strict mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204060605.2068=
8-1-clamor95@gmail.com?part=3D1
