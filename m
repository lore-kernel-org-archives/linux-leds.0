Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067129;
	b=3hV+r9j7ILqKdzUgRhx9tj3e0jdgtPxsz+yvH+kU7igxaNYYgVstgo/lDLzmFc3SBLjN
	 uBSu038Bwf74cqD4XsxqMJX8SfWEaZe/gjLd2ctuHWQkiYQXLRRNzsiRe0CDVhKPQdSNy
	 dNTb/l2n9QaAaKgrHwoCCc5ccccmPLazDFQxxw6ReKU6qWh7XEVq180hbrmfyZfqHT3Xf
	 4b4b12R9jjMKGEJUf/lGIUCuWdz22X1riVK1JXV0AMPLnEjzkqjC2mc0MU1dpnMUg0VWW
	 HApN15uLvnXkxF5Kn+2Xt+kMRaJpb8mh0Pg1ciU8f81F7Y8thVos+ovLntAEKBY3WPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067129;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=gpzAutOdIT3kFbVVLBL8iM5dZSaimLfyd0YeunEqu9Y=;
	b=MVhvp5UqkxSgdG2r7OJ9YmSW+Acz63A8a8AFrqeiMH88t3EfKFfV6Fe4xSn/K+yVtlHP
	 GMCvypZ/FC3GON8PQveD08T2nSHusRKrgBWZ2bS1mhpfMzZt51vrkHyQfsfxKyAf84RLQ
	 PV7hY5tcmkz5w7SFw5m72xN5ktl0BQF2oKQeVAzTj+Bwwmg6zv0VL7szgL3F1j+ee62Mm
	 0wCFYmc/GUKUWtyzGtNgP+MLU3j/qdG5IXh4gIQfItcVz2lLQsUQ0EJbqF5k/J6yAV5WK
	 k2jtd0bwXRKWTQRxwDITSwdbjg9LrfQTi4HJ+ROr7ZxYombz3XScBdgMs+co5symOOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cy16kXZd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1344606A320;
	Mon, 30 Nov 2026 19:32:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cy16kXZd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C9541F00896;
	Mon, 30 Nov 2026 19:32:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796067129;
	bh=gpzAutOdIT3kFbVVLBL8iM5dZSaimLfyd0YeunEqu9Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cy16kXZdUErC7+xvP5x+rp9xvzxSm77VFgc6xL+hUMqVnQKzHd7SE1JVAX52tGeO+
	 azDjqxKp0khZJ1IBecJUc+EEPX2HGfgKdlZEuUfiM3VJDBsV8auiTatiXfpMXGXD11
	 B1wfLhzsvtWGx89rFZ5k3d+Mf4zJ9iU2pNgef8BiTObRITNol+2rkCmLo9it/UPs+4
	 +MOslu95aVsZX0AlUKrBymRDOtpcVSM8Cn6PzfcpRAtfhP2BCPIzO5/TTIGh7G2HYx
	 wy0YuSrR9IvAibN1j9dCtDob3QT/XmEKu055pTGOEqfL/PwkqAJZ8UW7FPJHIOtWGE
	 fk2GkK42+eulw==
Message-ID: <sashiko-outbox-241910@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] ARM: dts: imx: Add backlight for Kobo Clara 2e
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Kemnade" <andreas@kemnade.info>
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org, lee@kernel.org
In-Reply-To: <20261130-bl-aw99703-upstr-v1-3-986a15505ad7@kemnade.info>
References: <20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info>
 <20261130-bl-aw99703-upstr-v1-3-986a15505ad7@kemnade.info>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 19:32:08 +0000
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
- [Medium] ARM: dts: imx: missing IOMUXC pinmux for Kobo Clara 2E
  backlight GPIOs
--

commit ebce1ef7c96a74606867ed907a6a2fdadf34c40a
Author: Andreas Kemnade <andreas@kemnade.info>

ARM: dts: imx: Add backlight for Kobo Clara 2e

This commit adds the fixed power regulator and the two aw99703 backlight
nodes for the Kobo Clara 2e device tree.

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi b=
/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi
> index 6f2deb366e029..6b60c94e21579 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi
> +++ b/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi
> @@ -53,6 +53,14 @@ memory@80000000 {
>  		reg =3D <0x80000000 0x20000000>;
>  	};
> =20
> +	reg_bl: regulator-backlight {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "bl_power";
> +		gpio =3D <&gpio5 13 GPIO_ACTIVE_HIGH>;
> +		startup-delay-us =3D <20000>;
> +		enable-active-high;
> +	};
> +
>  	reg_wifi: regulator-wifi {
>  		compatible =3D "regulator-fixed";
>  		regulator-name =3D "SD3_SPWR";
> @@ -80,7 +88,18 @@ &i2c1 {
>  	clock-frequency =3D <100000>;
>  	status =3D "okay";
> =20
> -	/* backlight aw99703 at 0x36 */
> +	backlight@36 {
> +		compatible =3D "awinic,aw99703";
> +		reg =3D <0x36>;
> +		vin-supply =3D <&reg_bl>;
> +		enable-gpios =3D <&gpio2 10 GPIO_ACTIVE_HIGH>;
> +		label =3D "cold";
> +
> +		awinic,ovp-microvolt =3D <24000000>;
> +		awinic,ocp-microamp =3D <900000>;
> +		awinic,channel-mask =3D <1>;
> +		awinic,inductor-nanohenry =3D <10000>;
> +	};
>  };
> =20
>  &i2c2 {
> @@ -90,7 +109,18 @@ &i2c2 {
>  	clock-frequency =3D <100000>;
>  	status =3D "okay";
> =20
> -	/* backlight aw99703 at 0x36 */
> +	backlight@36 {
> +		compatible =3D "awinic,aw99703";
> +		reg =3D <0x36>;
> +		vin-supply =3D <&reg_bl>;
> +		enable-gpios =3D <&gpio2 10 GPIO_ACTIVE_HIGH>;
> +		label =3D "warm";

[Severity: Medium]
Are pinctrl configurations missing for the backlight GPIOs in reg_bl
(gpio5 13, MX6SLL_PAD_SD1_DATA2__GPIO5_IO13) and the backlight@36 nodes
(gpio2 10, MX6SLL_PAD_EPDC_PWR_CTRL3__GPIO2_IO10)?

On i.MX6SLL, imx_pmx_ops does not implement .gpio_request_enable, so
requesting a GPIO does not switch the IOMUXC pad mux mode to GPIO.  Both
pads reset to ALT0 rather than ALT5 GPIO mode, leaving the backlight
power and enable pins unmuxed unless configured by the bootloader.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-bl-aw99703=
-upstr-v1-0-986a15505ad7@kemnade.info?part=3D3
