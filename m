Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796432696;
	b=5sxIuyRWehctJdpqqD4MSmC4WgMLRrtY1zMmU/f8yUZ04Y8VN3/1pcMeah7CgjwrehCq
	 UogoDudWKSf0Iv3utIj8cc/IJWCb2JbMFxCaph433g2Od0oSFn5LGw68515T+yqShBJr9
	 9m1FqxUd746ZJzOylQEE13u2OVG9bP2jUkHJOxvapJyE56HnHjBUv7vX8gCzGXBPXxezn
	 xN4ZlAAzdghUo88K0tv3FD02Z2QHtBqzZ6BCtYulj/M0pRpdL11LlpAIc3HHWXZMLfixa
	 Kj6cWrNRSMchrdPxCAxwDrp/7UHkH/HWg02c55fUkLeSUj/B1gysooYkhbmdZ4J1Pmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796432696;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=eUW9hx5iO4SDLmxCsd0m9rOWtgWXfEbb8J2jrzx7buU=;
	b=5byOW7VGxb3VoBQni9qJP/SSGuBMBBZ8mtyeDuiVAZ+p5RSQT5hymygNy5dyT8aALX3A
	 EtO+VDPfMskIK842jYAwIrJOAcW5B2P5rQ0om3EoCzq426yEZ/7d+lrZ6ykKUEs4Q1Gaw
	 ius5Xh7PabjjItREu+uWchJ95vuTLSBXlWCV71m4dL4otxIAg8bCdvgnFfBfKOPvB+gRM
	 wU3IM1EpJ9pvM15qgT0PaA2utWVXqzDNaR8I2CXHYbtQ7ZcO79rIo1u9wegagYeA2WYNY
	 RkSfbIah8ph7wSnEyq7bvG5mc634hIOpD9qbOtGg9NNV+Aa3EWKQ7WMRwu6L0L3VgaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZjkyImM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA4E8606A322;
	Sat,  5 Dec 2026 01:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZjkyImM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 241961F00936;
	Sat,  5 Dec 2026 01:04:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796432696;
	bh=eUW9hx5iO4SDLmxCsd0m9rOWtgWXfEbb8J2jrzx7buU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YZjkyImM8TEBYxNILUr3CTXFyBILerxA06nhm/RDPXdeyNKYTij2Z+aBJduPC+k1s
	 UWfBqwCkbEf5FB2QnfAOuee7HBdMSvfF/GjR77wHDNsAMS/4qj+iIYBdiaJKXhkWyp
	 GdU9cL7Kb/YwHYhoVTuXMRWw233XEQgX9ox3wKJkM3vsUnnuCNZt7Z+bE6wU4pdA1g
	 PsuNZYDB2KhecStkmgY2m0psCwjShLfGvw4qPKZ0kpWDeFaOxwuEc0LhmjnrvjeB7E
	 2v4SWfFH8Nuu+SwCHB76cxYhVo14z4wk2qxDb+UfKeDRle4wuV4/ZNFPPcWbcV9sn6
	 7b073srxgm1Dg==
Message-ID: <sashiko-outbox-250881@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/6] dt-bindings: leds: backlight: Add Awinic AW99703
 backlight
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luka Panio" <lukapanio@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261205005118.884885-3-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
 <20261205005118.884885-3-lukapanio@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 01:04:55 +0000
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
- [Low] dt-bindings: leds: backlight: brightness properties after vendor
  properties
--

commit e73a777362909b5241688863c1637a75fd178b6d
Author: Luka Panio <lukapanio@gmail.com>

dt-bindings: leds: backlight: Add Awinic AW99703 backlight

This commit adds the Devicetree binding schema for the Awinic AW99703
3-channel WLED backlight driver and updates MAINTAINERS.

> diff --git a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99=
703.yaml b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.=
yaml
> new file mode 100644
> index 0000000000000..a08da356542ce
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml

[ ... ]

> +  awinic,pwm-input:
> +    description:
> +      The PWM input pin is connected and its duty cycle is combined with=
 the
> +      brightness set over I2C.
> +    type: boolean
> +
> +  default-brightness:
> +    maximum: 2047
> +
> +  max-brightness:
> +    maximum: 2047

[Severity: Low]
Should default-brightness and max-brightness be placed before the
awinic,* vendor-specific properties?

Documentation/devicetree/bindings/writing-schema.rst follows the property
ordering in dts-coding-style.rst, which groups standard properties before
vendor-prefixed ones.  Moving these two common.yaml properties above
awinic,ovp-microvolt keeps the schema consistent with that convention.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205005118.8848=
85-1-lukapanio@gmail.com?part=3D2
