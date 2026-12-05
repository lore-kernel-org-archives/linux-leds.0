Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796432482;
	b=uTRpxM6EozLLy/G3zWDDOFSinkJCgxqOgldlj2loD5wAHpSLXfrh9E7TCccTA7AdWvZ1
	 URdyUq6RxL5F4haDr/zZ6urWxa8WnODx8GWbtYhTlpeaNLlFdQw4/KORdZDlqT+kfvSsx
	 OeJbnIoqx6TdGBUB0M4HxAJvtatLjV5XiK03MvUsvvNj3xDNPbCnN7RZ8CWFFXLTdYqA7
	 fcny/hGBxlCA9ZHS1nYWOJ3juusdkEDgv+7n7f9eHMeHMnQA/aKbgHmXsaOeTbfFXQfWk
	 f+J2FyVdO2XYGKsK//q4Azke5pmYo58f7feJZtkpATVgAw4Q0U1VPWkXgoqsXC/C66Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796432482;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Y+jGuKJ/MzBJtTUHLxR0y6tftB/hgJW4KvqzZtYzHwM=;
	b=j1uAmESgilzAaQQ/dGMQFBMIRd6vlaPthLcrZUZ4zHhK9RGw0KA5TYfsMG2B1X01P+bD
	 z+WxAtiXATCcFWjnQiD0cnCCr9pJur0MrX9tJuItLWUlRcZCtPphUsCNQuGyvqOoiiEn4
	 Lh3TW/YASYiVKo+ijhFc162MOV32CSF2ba3pqeAWdvW3r5OwVuax1F+Zjm8ZlLls8UsG0
	 53oD6LyzuULjcBiIEi78qMxsNOG0SRACdvu7cbMPyvHGa9tdWmCpDoAmVpz4CEAk9Dfk5
	 DsDDMnna9vtEbztNkbhOFnDkJwJTS/u3FjEAyBQAFmqfj/cP69EYPeFJM90VBB+wkMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LgdQ3FYI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E14AC606A322;
	Sat,  5 Dec 2026 01:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LgdQ3FYI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30D311F0092B;
	Sat,  5 Dec 2026 01:01:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796432481;
	bh=Y+jGuKJ/MzBJtTUHLxR0y6tftB/hgJW4KvqzZtYzHwM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LgdQ3FYIbzmcfY45ZGsbK3TJ00MkmWOIgUc5jiJ9gbGsPp+MktVOuRMiNBKaRqAgh
	 ZklT5GmRFw1E7RiF4jXfjq1x5wCUDiDQh+673grFlEIYIYADaNwWaFrz3NO/iR6c5G
	 GZ8O6ix5vOWcC5Em/X+qba5ENfaLYyybaI0fqOKgYrkJHIVuL7HAfSm2LaNY313k80
	 CAudjsmuk+Xl9IeF3Y3nRXw455XSoIYLfNqg+BJYTo49TA6eIvvJt/Mj9C8PTWdhSx
	 DJuW9iDSo+E8gTcxYFDo7i2TQqSn62+j2/VvhsXdgmkChS4Hg1LGyGWf6Cb0PP323c
	 7UmRDfGlsTSsA==
Message-ID: <sashiko-outbox-250872@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/6] dt-bindings: leds: backlight: aw99706: Use
 standard led-max-microamp
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luka Panio" <lukapanio@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261205005118.884885-2-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
 <20261205005118.884885-2-lukapanio@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 01:01:20 +0000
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
- [Low] dt-bindings: aw99706: place led-max-microamp before vendor
  properties
--

commit b5cccb409159501f7c23d7b085592afcea3d6e74
Author: Luka Panio <lukapanio@gmail.com>

dt-bindings: leds: backlight: aw99706: Use standard led-max-microamp

This commit adds the standard led-max-microamp property to the AW99706
backlight DT binding, marks awinic,iled-max-microamp as deprecated, and
updates the example node.

> diff --git a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99=
706.yaml b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.=
yaml
> index 60eae50ff742f..0690e0e0de659 100644
> --- a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml
> +++ b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml
> @@ -45,12 +45,20 @@ properties:
>      enum: [ 1500000, 2000000, 2500000, 3000000 ]
>      default: 3000000
>
> +  led-max-microamp:
> +    description: Maximum LED current setting in uA.
> +    minimum: 5000
> +    maximum: 50000
> +    multipleOf: 500
> +    default: 20000
> +
>    awinic,iled-max-microamp:
>      description: Maximum LED current setting in uA.
>      minimum: 5000
>      maximum: 50000
>      multipleOf: 500
>      default: 20000
> +    deprecated: true
>
>    awinic,uvlo-thres-microvolt:
>      description: UVLO(Under Voltage Lock Out) in uV.
> @@ -93,7 +101,7 @@ examples:
>              awinic,sw-freq-hz =3D <750000>;
>              awinic,sw-ilmt-microamp =3D <3000000>;
>              awinic,uvlo-thres-microvolt =3D <2200000>;
> -            awinic,iled-max-microamp =3D <20000>;
> +            led-max-microamp =3D <20000>;
>              awinic,ramp-ctl =3D <2>;
>          };
>      };

[Severity: Low]
Should led-max-microamp be placed before the vendor-prefixed awinic,*
properties in both the properties block (before awinic,dim-mode) and the
examples node?  Per Documentation/devicetree/bindings/dts-coding-style.rst
and writing-schema.rst, standard properties without vendor prefixes belong
before vendor-specific ones.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205005118.8848=
85-1-lukapanio@gmail.com?part=3D1
