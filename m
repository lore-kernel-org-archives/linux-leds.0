Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004027;
	b=Yh3Eef0kN6HZQULulugJU+b/bH3iuz++t5LOMn+E+VdjL99vDg1ZkwiV+3OadxxoPD8U
	 n35IbusgpiIBXbanh8OzCtwy7MnLTsJqRzdNA8hpTSm+lr8+HD4TeDlQXwjSPFksUcBrU
	 6Aaiw2G6oohIJOr3b671pYeP2HOZBUsZrOS/ixhXR4dwICNi9pbLETYprwHgcI3/j9cin
	 9tDNAHk9Ys09RRUEQr20t2GspIzSKHfu2DSKPrgmu7Yj/ntX+cWj4HwqgUsH25rVXTKSS
	 T2oYqY+/So0aJ0vEXvmo+r+Azu7PA42AdsxbSDtZuqrnF9UwEFVJcW5yQumGJfyI/xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004027;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tC8LPuxdXfFDpDyGzR3P4XparnntmEpG+OYi+tNKyF0=;
	b=nTVfpFRWHBn1Gffjao0xOisz6BoOpD1irKbZHfLp0DyzrPv2Q1fDgpUX9ssxP25MK3dX
	 TZYEMurwxbByXxqGougu6thcGL4nASn6D152q2Za8P3z9YJerEZBcFdvFNmGhslunu5/6
	 RPNwk7xnBKbr9mSR2ZHv9UkKQYiss9ShcnSYfu05JkZ17rYL6g7sNTXRAj4WWgOwBT5Na
	 4kBN4aNq3xyfPOsZwSGOmEHVi36d+ABlJxPDqUxh3YGbYdi2mTTRqjFfmG8qUaCWzKq1N
	 MvjRkomaG9QPxZcGsCafTwv6KsgUslTKzO/Tx1+qn/8QxlP4Xt27EtxzvibqfSTszxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIunddPA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3EF4606A6A4;
	Fri, 11 Dec 2026 15:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIunddPA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56F0B1F01562;
	Fri, 11 Dec 2026 15:47:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004027;
	bh=tC8LPuxdXfFDpDyGzR3P4XparnntmEpG+OYi+tNKyF0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HIunddPAbB4D5GGc1+BFuKVWbcIOyKqXekIFjyIVWtrJPXO7XD96HYCQju+jxrDn6
	 4P/z3UFP/rXTddnG9lKd1cast5wFC6ZCb1/qsUZQP4J7gGLWs5bHSMQcExeOEu6F54
	 c8/A1Hh0lbVE4B95+NvXbhnEGviMc9iUtf0xR/1VYbAXxfRyiJU8q5IIMLV7TaJjJu
	 4Zj2ldOK7RMPfQ5z9f4ZMM9fkV7wjduoIkZU5AXacUlHf2Ye5Gr/mgkPdPP/YoC84q
	 Wdn9t7Ab5DsaZIRJ7KloSsOcReVPJuXYAzhH0/LYwGcH0HRyEBkgzTa4LhmTeQJ+7W
	 uZXoModiGsS3Q==
Message-ID: <sashiko-outbox-263863@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ARM: dts: kirkwood: fix netxbig regulators bus and
 net5big LEDs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gregory CLEMENT" <gregory.clement@bootlin.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261211153450.2260429-1-gregory.clement@bootlin.com>
References: <20261211153450.2260429-1-gregory.clement@bootlin.com>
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
Date: Fri, 11 Dec 2026 15:47:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dts: kirkwood: regulators simple-bus violates schema and
  creates bogus MMIO
- [Low] dts: kirkwood: missing Fixes trailer for net5big SATA LEDs
  bugfix
--

commit 68e10a9bfacb295288ca4f1a753735cd8d020b80
Author: Gregory CLEMENT <gregory.clement@bootlin.com>

> ARM: dts: kirkwood: fix netxbig regulators bus and net5big LEDs
>
> The regulators node was not a valid simple-bus: it had #size-cells =3D 0,
> no ranges and a name not matching the bus pattern, and net5big put the
> G762 clock and a second LED container inside it. The extra SATA LEDs
> were then never part of the lacie,netxbig-leds device.
>
> Turn regulators into a valid simple-bus, move the clocks to the root and
> merge the net5big extra LEDs into the netxbig LEDs node. This fixes the
> dtbs_check warnings on all netxbig boards and makes the 5Big SATA LEDs
> usable.
>
> Signed-off-by: Gregory CLEMENT <gregory.clement@bootlin.com>

[Severity: Low]
Since moving the net5big SATA LEDs into netxbig_leds fixes a functional
bug, should this include:

  Fixes: 767361fac0f7 ("ARM: Kirkwood: add LED DT entries for netxbig board=
s")

[ ... ]

> diff --git a/arch/arm/boot/dts/marvell/kirkwood-netxbig.dtsi b/arch/arm/b=
oot/dts/marvell/kirkwood-netxbig.dtsi
> index 23e8e8b4597d4..addbdc2c0d87d 100644
> --- a/arch/arm/boot/dts/marvell/kirkwood-netxbig.dtsi
> +++ b/arch/arm/boot/dts/marvell/kirkwood-netxbig.dtsi
> @@ -83,16 +83,16 @@ gpio-poweroff {
>  		gpios =3D <&gpio0 7 GPIO_ACTIVE_HIGH>;
>  	};
> =20
> -	regulators: regulators {
> +	regulators: regulators-bus {
>  		status =3D "okay";
>  		compatible =3D "simple-bus";
>  		#address-cells =3D <1>;
> -		#size-cells =3D <0>;
> -		pinctrl-names =3D "default";
> +		#size-cells =3D <1>;
> +		ranges;
> =20
>  		regulator@1 {
>  			compatible =3D "regulator-fixed";
> -			reg =3D <1>;
> +			reg =3D <1 0>;
>  			regulator-name =3D "hdd0power";
>  			regulator-min-microvolt =3D <5000000>;
>  			regulator-max-microvolt =3D <5000000>;

[Severity: Medium]
Does keeping the regulator-fixed nodes inside regulators-bus with
reg =3D <N 0> still fail dtbs_check and attach bogus MMIO resources?

Documentation/devicetree/bindings/regulator/fixed-regulator.yaml sets
unevaluatedProperties: false and neither it nor regulator.yaml defines
reg, so regulator@1 through regulator@5 (here and in kirkwood-nas2big.dts,
kirkwood-net2big.dts, and kirkwood-net5big.dts) still fail dtbs_check.

In addition, adding #size-cells =3D <1> and empty ranges causes
of_translate_one() to 1:1 translate reg =3D <1 0> through <5 0> into
physical addresses 0x1..0x5 inside SDRAM.

of_device_alloc() then attaches zero-length IORESOURCE_MEM resources
(start =3D N, end =3D N - 1) to each regulator platform device, and
of_device_make_bus_id() renames them in sysfs to
1.regulator..5.regulator.

Removing the regulators-bus wrapper and reg properties, and placing the
regulator-fixed nodes directly under the root node without @N unit
addresses, would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211153450.2260=
429-1-gregory.clement@bootlin.com?part=3D1
