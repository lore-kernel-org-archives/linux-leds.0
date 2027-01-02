Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899059;
	b=ORjP9DxuBdoSM/tPxtc7h1yS+Yv7cjhJ1HiBh6pj8/1Fnb8WSFWptTbactfT+ksSOwk7
	 D/J8F6fvHuI41Iz7cqnYjJmgFOU0zUup4XP49qCQ+BSEs/SsK+5yhO9cGdZry7J6xDFZf
	 weWLNiZ5e7BTqBxvS8YvIzTuLMCtD52dNR/ixomqGmqKb0akSWVpMLkChdeMuojNq+1DT
	 0f+UOP9Pyg65gySQtsQNRuYam+F4K9f0FsVhXQik59UXb34Mks2cNZeubLCKGFsRYLzZ0
	 3MWEXluwhd9+Rd/u900fwaC6oZGo8247gWthajlxXWz80Kzym7qZjGO0r5jlA+GSvZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899059;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VW9phZlGoH2q7NGO5QkdE0gxd/qd6y0BFb3lN6yLwaQ=;
	b=SXqs+br3aSKNcxMliAJABRjvgN29VnZOp5V1GnxEXARhEf+Z1mw/hdbKNdbGeJfD8P0U
	 SfxdEVBIFORZKw2w7JANTC8gjZItKgeDXVWdZV+2fjzinAYRAYriL19Wfd/O6cVno+CLf
	 +dSITE8yX/p2H0aHA0pxhVG2bpMRMXbNhm8CM/ZYF18cd3usYu9+ZbDft7XzEec5KyXWs
	 Tpm1PpMlibKZBCtxzyQb/21+h49/xI+VrD5jNtvoJVXG/TmGCjDHUgZmJANr46nHL8l/H
	 FaPHLoNS9fydzk6UkclINFncNBbXuD9a+syP1yYeYbs/of8DgjvNVY+4iyrDTGlM1LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cTsPEN2q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A62F9606A31F;
	Sat,  2 Jan 2027 14:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cTsPEN2q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A81F1F000D4;
	Sat,  2 Jan 2027 14:10:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798899059;
	bh=VW9phZlGoH2q7NGO5QkdE0gxd/qd6y0BFb3lN6yLwaQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cTsPEN2qJIakqDT1lqpwoXh/soSDWs9lKkqIMKIC/NO80irhbaW7P31QziFFjxSs+
	 DZOrEYZjXw8OX6fqZ0Bt+hffTbYYeSCDMq9cLHPU3RsinobBgs2cxnZjVzoJn4bLS+
	 FLRDETAsxM/qbLfmdczDO4CEtZDpjZMishHOB+AGLNN79FPfjAnVeihI+oy+HojhcG
	 s8yaHC0hbrluhoWpMC03YGiFot66aHtN8S3M5KY24OHxW3I4HCeggiMjxN5J69I7yi
	 YKvz4Xq9FUFa2hNfr3rVDPUmPEXGZEaGfAUyAfCq+7DXr9aFYsYdWou4Yit7diXTfe
	 C+SOFabmoyIfQ==
Message-ID: <sashiko-outbox-295505@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/4] dt-bindings: leds: Add worldsemi,ws2812b
Reply-To: sashiko-reviews@lists.linux.dev
To: "Utsav Balar" <utsavbalar1231@gmail.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20270102140204.0a79062ee9e3c00b@lapis-mainline>
References: <20270102140204.027e74fabc082e1e@lapis-mainline>
 <20270102140204.0a79062ee9e3c00b@lapis-mainline>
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
Date: Sat, 02 Jan 2027 14:10:57 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dt-bindings: leds: out-of-spec ws2812b fallback for
  xinglight,xl-3210rgbc
- [Medium] dt-bindings: leds: spi-max-frequency hardcodes 4-cycle driver
  encoding
- [Medium] dt-bindings: leds: multi-led@10..3ff rejected by
  leds-class-multicolor.yaml
- [Low] dt-bindings: leds: multi-led child schema unnecessarily requires
  function
--

commit cd7885e4374b29db92d98b8ddb5d2f1704d48f03
Author: Utsav Balar <utsavbalar1231@gmail.com>

dt-bindings: leds: Add worldsemi,ws2812b

This commit adds a Devicetree binding schema for WorldSemi WS2812B
(and compatible Xinglight XL-3210RGBC-WS2812B) RGB LED chains driven
over an SPI MOSI line, along with a MAINTAINERS entry.

Link: https://www.world-semi.com/web/userfiles/productfile/WS2812B_V5WDatas=
heet_V6.1_EN.pdf
Link: https://www.xinglight.cn/uploadfile/202508/4726637b4f95172.pdf
Link: https://lore.kernel.org/r/20221212045558.69602-3-gch981213@gmail.com

> diff --git a/Documentation/devicetree/bindings/leds/worldsemi,ws2812b.yam=
l b/Documentation/devicetree/bindings/leds/worldsemi,ws2812b.yaml
> new file mode 100644
> index 0000000000000..dcab64e4e0514
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/leds/worldsemi,ws2812b.yaml

[ ... ]

> +properties:
> +  compatible:
> +    oneOf:
> +      - const: worldsemi,ws2812b
> +      - items:
> +          - const: xinglight,xl-3210rgbc-ws2812b
> +          - const: worldsemi,ws2812b

[Severity: Medium]
Should xinglight,xl-3210rgbc-ws2812b declare worldsemi,ws2812b as a
fallback compatible?

At 3.0 to 3.2 MHz with four SPI cycles per bit, the only in-spec
worldsemi,ws2812b logic-1 pulse is 625 to 667 ns, which is 233 to 275 ns
below the Xinglight datasheet minimum of 900 ns.  Relying on bench
measurements from one board means drivers matching worldsemi,ws2812b can
corrupt LED color data on other Xinglight lots or operating conditions
that adhere to the datasheet timing.

> +  reg:
> +    maxItems: 1
> +
> +  spi-max-frequency:
> +    minimum: 3000000
> +    maximum: 3200000

[Severity: Medium]
Should spi-max-frequency be required and constrained to 3.0 to 3.2 MHz,
with the description fixing four SPI clock cycles per data bit?

spi-max-frequency is defined in spi-peripheral-props.yaml as an upper
bus speed ceiling that controllers may round down, not a fixed operating
band.  Four clock cycles per LED bit is a driver encoding choice rather
than a hardware property of the WS2812B protocol.

Baking this into the binding rejects boards whose SPI controllers cannot
synthesize 3.0 to 3.2 MHz or need finer timing (such as 8 cycles at
6.4 MHz).  Leaving spi-max-frequency optional and unconstrained, as in
ir-spi-led.yaml, would avoid locking the ABI to one encoding.

[ ... ]

> +patternProperties:
> +  "^multi-led@[0-9a-f]+$":
> +    type: object
> +    $ref: leds-class-multicolor.yaml#
> +    unevaluatedProperties: false
> +
> +    properties:
> +      reg:
> +        maximum: 1023

[Severity: Medium]
Will dtbs_check reject multi-led@10 through multi-led@3ff because of
leds-class-multicolor.yaml?

This binding allows reg up to 1023, but the referenced schema in
Documentation/devicetree/bindings/leds/leds-class-multicolor.yaml only
matches a single hex digit in its $nodename pattern:

  pattern: "^multi-led(@[0-9a-f]|-[0-9]+)?$"

Any chain with more than 16 LEDs will fail schema validation unless
leds-class-multicolor.yaml is updated first to allow @[0-9a-f]+.

[ ... ]

> +    required:
> +      - reg
> +      - color
> +      - function

[Severity: Low]
Does each multi-led child node need to require function?

Neither leds-class-multicolor.yaml nor common.yaml requires it, and
led_compose_name() already handles nodes with color and no function.
Making it required causes dtbs_check failures on general-purpose RGB
strips without a fixed LED_FUNCTION_* role.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102140204.027e=
74fabc082e1e@lapis-mainline?part=3D3
