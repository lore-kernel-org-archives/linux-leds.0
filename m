Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153328;
	b=LIM5dplfZo1FH28QWk1ycO52/kPGRuSaWLTBBBhaiuw9l7Xk6JQC8XM1xp9GbKBloPrM
	 jAm2Xd997AK395WfTdUmjvr8dbyC7scOSARFKXOwGI4d07AaXQypj3+28BQd+t8dtMjDK
	 FjpskobHzEG9N2rM28VNLlvhDfiF2EQl5Gygqox/MiMXyju6b4AgCu4s5vE/fDehyHxO6
	 rBUVSG0viXodxpv5IFxI3YKhr5XOL8GO0lqB/fnKdQCtj+nyS0ECkj6ZMfENK4MyUqclv
	 6P0fq4/nAgic/LV/uXbMr9P3NljjNt2JRkg0RaAnf6/qfJ6dYL6i5BTfHzQ0J51xxSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153328;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ArZKdGmquk6us/eCeeVAciN8sMCG8KnwjHxl9YrfoYI=;
	b=kvAoUErZ8F4QI7oDwUECZzZutI32lMrFFdbNI4z1+heeUoMO3rvpSnxwc34w2dtVhv/q
	 w+S6GLYAmkAqpPaWuXvdF/wU5ITUJgBrLBuvgCk88z7lO3CawPMu0Mt7H+IRS0MFnfnjb
	 1Dzewgx3eEPvwQ6u0WvUUqD8ZKL58F10pxq2ig7s4p8DJKux9dWDNvgqewENK4VeNObWw
	 MM8axT59LjOLCy4npPM7uMnTIEJYn+bJR/NstY43DAqVUjwxtVA0up9SsK0NTP62SBifH
	 tTJt6w9rq53BCSoi9jEvhsCLi8bWQTztayuN6ii1GYwA8DTyPMj6b+EsUAffeLFvFIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlzG+BC8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08CB0606A31D;
	Sun, 13 Dec 2026 09:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlzG+BC8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCE251F00936;
	Sun, 13 Dec 2026 09:15:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153327;
	bh=ArZKdGmquk6us/eCeeVAciN8sMCG8KnwjHxl9YrfoYI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RlzG+BC8T3fegKiMo//fdGKLr7MrvLwedLRWCklln+1F7dqfAd/2GHzQFtGek9jTV
	 9Cif1nSHpQXHWabaHPAnoUnJ8wEu5xpNkl2fTcLYYt/ZzGoVut98w/3ICwo9bDwLID
	 5aAmp2FUNCD2WNxvWBjuiaHr6HY0jxDCbi2EJ3KJHKOHTnwARaP5n7bsFGM3uujjlb
	 1jIvH1SKvpYkq8KMjlWdSCyivh4uClZ7W1fl9Xs0B4QECL6qBImVH3304yOXRZkhvW
	 tLGFaiKo/eDRv+1YjUsytGPxnDaNSXc0tHMSr2ARG0QqmWtdATF5fOpUoGgYL2TCB8
	 759og++qHZ6VQ==
Message-ID: <sashiko-outbox-266521@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] dt-bindings: media: i2c: Add SK Hynix HI1336
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261213-aries-camera-v1-3-88d84cb310dc@yahoo.com>
References: <20261213-aries-camera-v1-0-88d84cb310dc@yahoo.com>
 <20261213-aries-camera-v1-3-88d84cb310dc@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:15:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: media: i2c: hynix,hi1336.yaml omits top-level
  examples section
--

commit a6fbd396bbfab7fc05c4d134758a51aa869a926b
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: media: i2c: Add SK Hynix HI1336

This commit adds the Device Tree binding schema for the SK Hynix HI1336
four-lane MIPI CSI-2 image sensor.

> diff --git a/Documentation/devicetree/bindings/media/i2c/hynix,hi1336.yam=
l b/Documentation/devicetree/bindings/media/i2c/hynix,hi1336.yaml
> new file mode 100644
> index 0000000000000..6fd0e36a88b23
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/i2c/hynix,hi1336.yaml

[ ... ]

> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - reset-gpios
> +  - vddio-supply
> +  - vdda-supply
> +  - vddd-supply
> +  - port
> +
> +unevaluatedProperties: false

[Severity: Low]
Should this binding include a top-level examples section?
Documentation/devicetree/bindings/writing-schema.rst expects an examples
block for standalone device bindings.  Without one, make dt_binding_check
does not validate any example DTS node against this schema.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-came=
ra-v1-0-88d84cb310dc@yahoo.com?part=3D3
