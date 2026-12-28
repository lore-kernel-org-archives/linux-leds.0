Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468864;
	b=S9V7f2774xiMI3JREaCdJ7EtyK+pEctHw0OUKbPNM/L7r1S4hoDn5RB2RUrgTPoeA9YZ
	 BFEF0A0bFbe1WeHrGudRa0eC9PY3y9IXS72QTSWxEGVF8l3XdeZVzb2ONWGIjWd/T7mxH
	 uIpBggD2GX0JDVkdy4hp87iYvv83wTp3TLce4Pj7FdJwm9F1cYrmIhHDt7zbayXKGDUY2
	 VK60e5/GpvLffE0JmnMAQYhwZ7GeiAquisgpI85ixxh8iFsm9JmcuYQBN3imy7BLOeOuw
	 tHjmTzc/gvGwDFmYiDY/lT2k0ZyRcl/4yLcSqhhb7To82CBHGvf0j0K1Jov6gw7/2GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468864;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KJ2CNcjbAQwrOVto7mVHxGPUUkG0UHnmEqwdMoNxUGs=;
	b=aL8WrPhnkc850A38ndRdso+qcCKOFKChvW6+K+3gRFgr68X52gG5PSQ5CaRgUksklsw2
	 pbE9Sos5LvcacRYA6H9N/iqGbjbIIemDA8INgVZ2mY600Qs/X3FYIc0ELf8XFf4mKPujJ
	 NK2haDxIQz/z8FD0mlXHdOnE2fyXsmbs/k2pI3eUxT2vZwmip+EniHlyWuav78+K/CJ0p
	 Yn8/Uj+8E0nQO34RAOagyPHWJ0lSR/N46C82svd2Qlm5XFM7fYSJ6XtQ4VMy46quu1Dpu
	 llIwGN6o8qGjqueG/CZCJIHZ792U33DS230PmqGrb87N1+o8C+mOj8WErfwd0jcb8bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjfp15ym;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF08F606A31F;
	Mon, 28 Dec 2026 14:41:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjfp15ym
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45E031F000D9;
	Mon, 28 Dec 2026 14:41:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798468863;
	bh=KJ2CNcjbAQwrOVto7mVHxGPUUkG0UHnmEqwdMoNxUGs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jjfp15ymidPJ0YmrVrIjRzhxcgrsmIbrXcf51W9Eo1AGyJBjHgoU7yxbRxtwGmWlI
	 g5LknCG6rCgoAlmFswFuzUbXwA4cHl+pKKUD6Xz02I8j4rL2gv4m+bMBniEUISt1PU
	 HtX1DsrjUB7YrFSEcertL7Ld1SSlRJQg2hEwqyT7IqClHOus+Z0hlYUeM2lAT5b54d
	 SlDPYaxBQIqJ2jOhEu6E48EvoeNWJJ9vw+QtXKo+m9CtvSv5q+5y9i/fjKyUFJvWzi
	 dHd2gxlcosN8jHveP8eVwIVw9QfDf6qfi8Jh26wGNta/K4GKfVC+36G7ftPeaivmDi
	 22vI+9xUKpD8Q==
Message-ID: <sashiko-outbox-290547@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: leds: lp55xx: allow chan-name in a
 multi-led
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julius Bairaktaris" <julius@bairaktaris.de>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <183ee9a2e82c6dd35a7cab3fdfa045e6d636b143.1798035621.git.julius@bairaktaris.de>
References: <183ee9a2e82c6dd35a7cab3fdfa045e6d636b143.1798035621.git.julius@bairaktaris.de>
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
Date: Mon, 28 Dec 2026 14:41:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: leds: lp55xx: legacy chan-name misplaced on
  multi-led sub-nodes
--

commit 7442163f4b4dafd3336a2b2fdcd77bc23b2dd8ca
Author: Julius Bairaktaris <julius@bairaktaris.de>

dt-bindings: leds: lp55xx: allow chan-name in a multi-led

This commit adds the chan-name property to the led@[0-8] sub-nodes under
multi-led@[0-8] in the LP55xx LED controller DT binding.

> diff --git a/Documentation/devicetree/bindings/leds/leds-lp55xx.yaml b/Do=
cumentation/devicetree/bindings/leds/leds-lp55xx.yaml
> index 67637efac3783..0a447badba635 100644
> --- a/Documentation/devicetree/bindings/leds/leds-lp55xx.yaml
> +++ b/Documentation/devicetree/bindings/leds/leds-lp55xx.yaml
> @@ -112,6 +112,10 @@ patternProperties:
>            reg:
>              maximum: 8
>=20
> +          chan-name:
> +            $ref: /schemas/types.yaml#/definitions/string
> +            description: name of channel

[Severity: Medium]
Should the legacy chan-name property be added to individual color channel
child nodes under multi-led@[0-8]?

multi-led@[0-8] already references leds-class-multicolor.yaml#, which
provides standard LED naming properties (function, color,
function-enumerator, and label) on the parent multicolor node itself, as
the binding's own multi-led@2 example already uses.

In drivers/leds/leds-lp55xx-common.c, lp55xx_parse_multi_led() calls
lp55xx_parse_multi_led_child() -> lp55xx_parse_common_child() for each
child led@[0-8] with the same child_number, writing chan-name into the
single cfg[led_number].name slot.

If more than one channel sets chan-name, as "name of channel" invites,
each sibling silently overwrites the previous one so only the last child
names the entire parent multicolor LED.

Multicolor LEDs fall back to <label>:channel<n> because lp55xx_init_led()
calls devm_led_classdev_multicolor_register() instead of the _ext variant
with the multi-led fwnode in struct led_init_data; fixing the driver to
use _ext would enable standard DT naming without extending the DT ABI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/183ee9a2e82c6dd35a7=
cab3fdfa045e6d636b143.1798035621.git.julius@bairaktaris.de?part=3D1
