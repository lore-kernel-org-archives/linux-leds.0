Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798373629;
	b=fxdFsCYFf0Ov5hHGTExX3vBokTPUwqhDqOgkgcdxAFwsRqC9exAxcBl3qZpBl8RfBsvv
	 aPUqZ5eSy1wauF/XWwwbX3LeoENLQ2PO6OK2BBR0M/FIzy8DZzep+4ylqbBA4zB5/sZbK
	 ppwmYzcsNTrAQlBnAgBRFL1LxX9Qbs+4a98nsSM1WZA1S2b+pJ3J5fpWi54C64e7fGPTl
	 9wKu0IsAtieRYA3GAu61Gjk4qb85UqsP2L8YGuFMxI35MP1uTRWt+7DEfLdtXjTcCFWBK
	 gJRdLp0gUOP99Ohe08MvQ+JFfl5g3JIkj61dWSNU242PMGDCQYTFtGyFv6QGXHVZkJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798373629;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xjB5yOHMj2dMTwP1S8Bbi4dmzzJSFqgrNz8HqmeaK3o=;
	b=qP9AmD6cr2Srj7OSKqfTaWCxrLg+ro5UgiuinwpQs42tCzoDBLfdjE7pWnhqZ/kyeubk
	 JhhUYaYvyQ7TWiCQGrkQIM6CV/DidnRbG6MTa6uyWhBC9dTvbmqTyzAqcPEuGaKqP9xpC
	 ZxCAW3WfQaIW/sZoAfcFxUapoFB9UmBpRNlmerIsm0M9T96yj614JQb7ZdZpVOjWUiq4S
	 e50gNSmVUp0wjRCPmrM9NRrI3PiUmL5DLU7AkImw1NEp1O0X6KEFT+DDM+gm9jLWusYBa
	 O/oDZSTBPN8zm+pQsb2aCBbUVzPPk67xUBsGromouAmSvEVXSE2BGTpUrkYwJ7NzB0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHPEX51p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE4D2606A31A
	for <linux-leds@vger.kernel.org>; Sun, 27 Dec 2026 12:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHPEX51p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 305C41F000D9;
	Sun, 27 Dec 2026 12:13:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798373629;
	bh=xjB5yOHMj2dMTwP1S8Bbi4dmzzJSFqgrNz8HqmeaK3o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VHPEX51plK1X3q+LE2iXH0noF8SoPvIlyV62s0zJKsW/PU/0NgIP/Bg24cfAyNwHz
	 2NldTOJZcqNDFkyC86TscGQA0gbsjcv47NbduKu3Uxe1SvykTfTAYEWNr93RA/9jpk
	 tSunaIS3Fi9rjC7kFlDfx1nIwzwGll9HlCRGGx4vGEyO63qz74qOFQpUcsnXM2ZLKH
	 SZ76SYDqkFGsCE/WpkNU/EF6RsC6+BE09bq0Bxlma/OiqCKqwIOj+rz21vyGC+h9f/
	 o1t1NtOVMjUhKFnlhuiWPhvLlD7Du6vuPuifszYl+NSg+sKtMTydYcFO7PjlKGUWai
	 fJ2A20AGGcsog==
Message-ID: <sashiko-outbox-289567@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: qcom-wled: add support for PM7325B
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leonardo Brstilo" <leonardobrs285@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <c8633a6e18596f5bfa1f2e83e42a4539.leonardobrs285@gmail.com>
References: <c8633a6e18596f5bfa1f2e83e42a4539.leonardobrs285@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 12:13:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: backlight: DT binding and driver changes combined
  in one commit
- [Low] dt-bindings: backlight: missing qcom,pm8150l-wled fallback
  compatible
--

commit 0ad33f7521778e80110049a66477d3a08bd71b92
Author: Leonardo Brstilo <leonardobrs285@gmail.com>

leds: qcom-wled: add support for PM7325B

This commit adds the qcom,pm7325b-wled compatible to the qcom-wled DT
binding and driver match table as a WLED5 device with 15-bit brightness.

> diff --git a/Documentation/devicetree/bindings/leds/backlight/qcom-wled.y=
aml b/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml
> index bca00b774bb0b..18110766e2929 100644
> --- a/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml
> +++ b/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml
> @@ -25,6 +25,7 @@ properties:
>        - qcom,pm660l-wled
>        - qcom,pm6150l-wled
>        - qcom,pm8150l-wled
> +      - qcom,pm7325b-wled
> =20
>    reg:
>      minItems: 1
> @@ -217,6 +218,7 @@ allOf:
>          compatible:
>            contains:
>              enum:
> +              - qcom,pm7325b-wled
>                - qcom,pm8150l-wled
> =20
>      then:

[Severity: Low]
Should qcom,pm7325b-wled use qcom,pm8150l-wled as a fallback compatible
instead of a standalone entry?

Because PM7325B shares the PM8150L WLED5 programming interface, using
qcom,pm8150l-wled as a fallback (per
Documentation/devicetree/bindings/writing-bindings.rst) lets older kernels
bind automatically and avoids duplicating the allOf and driver entries.

> diff --git a/drivers/video/backlight/qcom-wled.c b/drivers/video/backligh=
t/qcom-wled.c
> index a95eb67366429..49c32b6b30eba 100644
> --- a/drivers/video/backlight/qcom-wled.c
> +++ b/drivers/video/backlight/qcom-wled.c
> @@ -1836,6 +1836,7 @@ static const struct of_device_id wled_match_table[]=
 =3D {
>  	{ .compatible =3D "qcom,pm660l-wled", .data =3D (void *)4 },
>  	{ .compatible =3D "qcom,pm6150l-wled", .data =3D (void *)5 },
>  	{ .compatible =3D "qcom,pm8150l-wled", .data =3D (void *)5 },
> +	{ .compatible =3D "qcom,pm7325b-wled", .data =3D (void *)5 },
>  	{}
>  };
>  MODULE_DEVICE_TABLE(of, wled_match_table);

[Severity: Low]
Should the qcom-wled.yaml binding change be split into its own patch
before the driver change?

Documentation/devicetree/bindings/submitting-patches.rst requires DT
binding updates under Documentation/ to be submitted as a separate patch
with a dt-bindings: subject prefix, ahead of the driver patch, so DT
maintainers can review and apply them independently.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/c8633a6e18596f5bfa1=
f2e83e42a4539.leonardobrs285@gmail.com?part=3D1
