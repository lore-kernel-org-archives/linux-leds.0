Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796066168;
	b=KaAFIeVaMLhE2F9/alyd8NtwIPCiJg/dTHSQev9x/JpyEYF1xDC7T1IrK6zVpSUZb4bo
	 7ZZqp9JWj9HYuFfCccF23wwzFe1FSimuUcqr/D+qT5H4SnVkw8QsIZluJhKFguxxbu3lI
	 RG9Iat5QMXrryT9wd9cG9y0pPnRkpX/3N5/Lhfpzu+rgJMhJtk0ln5Aj7mag1ayB42Snj
	 MXEVEUJCiGEEc4sRmSNFL22vG3WWL4H9hC/vpDlBiWmono0m8BB85BqYDw0el7ytqJQGv
	 ZdYstqoTBW7cQEHPTzal6XRdkJgh8R2F1NFrRjY1GozhtflYmRwXMLD/46Ed1SoXN3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066168;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=XA0tFUCFLAz6lQqMDyGWiYgotJOChCe5d+kLzpnta74=;
	b=WcIDdbiDVxd3CLrzhcXyGULDeSmdI6NstH5lj/M/6I1NV2kePwB3gFbkco3kj+H54G3h
	 y2YYJbJbjZcu6gtMLiTHRwo7YdtORhwwSS/nMps1IDHdleY/MqT901RLzp/dLYt3aC0xt
	 x6OOZlEeiwzmdN8dCmaF57dk2GwhfChGGBvhL7QWkgQuB6KBE0Kv7Rq7gr6RyaU8I0o+I
	 bkTIyDMl/wsDr9uZh7qSENcj0HHvsiLmnT8HvEN8P1OAwW/Tv5eDKZDq3kQCI4XSP/8rm
	 lg1YamVX/SUQPG8RQVGf/eHL2WwwXsCUQto7405/0S5XQ4vsyH0ZJ/qTly4F8Ab0WHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnEzx0fX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 123D3606A31C;
	Mon, 30 Nov 2026 19:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnEzx0fX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 251BB1F00898;
	Mon, 30 Nov 2026 19:16:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796066167;
	bh=XA0tFUCFLAz6lQqMDyGWiYgotJOChCe5d+kLzpnta74=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BnEzx0fXSc9ySM02VGnJZOKj59NQzBzF6S4nnsn+MlDjHw937CSEJq2O9foS2n6Qv
	 tqrvc+h8/QLRP22Dpx4qV11Q/tBkChkxHgSZxCrnV4csV+x7uws+sVcGt+6s0n/Csh
	 Gq5jk+KvUOZuMK8sTTgp8csorDaIDtnjQ75dDc/pmFy+sjHk8jsncpQvgqkmPobPvH
	 99PCRaHaKpHRT3BihB9hrMHoJX8U7/BispiUo6/aD2IejikIoylA/7Dp1q8+R8KiRZ
	 baB8CeYXo/q1mbkTAcjOa1T4GBWDz7DNb9kCRAEj7ijxs1EbrxvbgcZqZ9akftmaBp
	 fjnQvz+qMZUYg==
Message-ID: <sashiko-outbox-241903@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: leds: backlight: Add Awinic AW99703
 backlight
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Kemnade" <andreas@kemnade.info>
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org, lee@kernel.org
In-Reply-To: <20261130-bl-aw99703-upstr-v1-1-986a15505ad7@kemnade.info>
References: <20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info>
 <20261130-bl-aw99703-upstr-v1-1-986a15505ad7@kemnade.info>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 19:16:06 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: leds: backlight: aw99703: invalid default for
  awinic,ovp-microvolt
- [Medium] dt-bindings: leds: backlight: aw99703: typo 34000000 in
  awinic,ocp-microamp enum
--

commit 58bb4029f54ecea50b107838df2d9b077b16d4f3
Author: Andreas Kemnade <andreas@kemnade.info>

dt-bindings: leds: backlight: Add Awinic AW99703 backlight

This commit adds the Device Tree binding schema for the Awinic AW99703
3-channel WLED backlight driver.

> diff --git a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99=
703.yaml b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.=
yaml
> new file mode 100644
> index 0000000000000..74214a1760622
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
> @@ -0,0 +1,96 @@

[ ... ]

> +  awinic,ovp-microvolt:
> +    enum: [ 17500000, 24000000, 31000000, 38000000, 41500000 ]
> +    default: 38000

[Severity: Medium]
Should the default for awinic,ovp-microvolt be 38000000 instead of 38000?
38000 is not in the enum list and causes dt_binding_check to fail.  This
vendor property is also missing a description field.

> +
> +  awinic,ocp-microamp:
> +    enum: [ 900000, 1800000, 2700000, 34000000 ]
> +    default: 2700000

[Severity: Medium]
Should the fourth enum value for awinic,ocp-microamp be 3400000 (3.4 A)
instead of 34000000 (34 A)?  The driver expects 3400000, so a board DT
using 3.4 A will either fail dtbs_check with 3400000 or fail to probe
with -EINVAL if set to 34000000.  This vendor property is also missing a
description field.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-bl-aw99703=
-upstr-v1-0-986a15505ad7@kemnade.info?part=3D1
