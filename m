Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275213;
	b=L7cIWEbcXjLvba1emJIdLg2MrvkxJVPPCe9WtgHGJ8FTB/+OZNKyA7xB36pTxVvdtxo8
	 30QGdokHTqqGXw92N8EZBRMkX+QxkHJo8PZabVmOgvERIKEnDV0psO/NtuMUEz0syHfmo
	 9/yNoykbIITBU515ZiJtZkFqGLzh+5r4/r1Rx8cKe4SS8S39PCUJwE+ab+mfvkt003Mf5
	 mxE/aNgZQOikoEXUU+MCbKHRK0ZJz/YT/kGv3yKXVkWGytXMw6RjBQQrIsKudM8wgDDKu
	 osqWgFxRRaBeITPnMtAPb1Lmlj/sL5XtjVlJIeQkxLZKtUecTUMInnFPEZM+nQFL08A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275213;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=iy0Y7pudZ63od84Fu8M+WagP1HI/WLfsPXiIGwe/SUk=;
	b=wpGygfZWDzHa/N1vaSGoO+4EUvCihTjGYsAel3tYuhcQmU+7j++wCeN73eUjY1Pg9Rfa
	 IxqJgVKJ8arkYBskiguHLSaOq0bSjSs41TivJXII2IdCEzF3zUx0snl3pd34+5xP24Ene
	 zoJ/rjFRINy74rTM00qtRwvn0LxZzR7/KVJceGoxqIGj6g8TWQ/n/29FGfGHEiOR2s3Uj
	 SdGG6B2nELi3MNXTictnHSWZm0iF63RWz8A1Ca2XmolunBrkGFvB37P1t1TK2SjlGVtg8
	 7xqgCPYuFDD9FccjfkkO1K8ZbyCCGhL6rZPLYUxwXECSSRI+swBxVJhWatm8rDvZ+zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsSKeXQP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D59606A31D;
	Mon, 14 Dec 2026 19:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsSKeXQP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B8301F00936;
	Mon, 14 Dec 2026 19:06:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797275212;
	bh=iy0Y7pudZ63od84Fu8M+WagP1HI/WLfsPXiIGwe/SUk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nsSKeXQPghaGcacjGA1S3MZi5iY4Yu87mZwCeFRqlMG77r1izJylXXV1/ujtfXBzh
	 29USxAsw4leAgX5+ouh4DUsjQRJT7xJvOycn44FVc/CBa9Ua6Lwe+Tb1ZYjzkY/yRA
	 68scKD5srdy15+ka+gTRhAfpmavMmsghMv+Z/9GV8EwmrfTBmfLTKBruQgwMMD2zp7
	 dX7XjfzMOIo+iy53H8OFfl2/VUJqnvegNYC8AAPSbJ2/+YHNMTBcZ5mMOkzKXTGaC/
	 K9zc2hkJ/s8VPRJyRnGvyafmNUnJVFPibR51oXBgYh01Olorn7XPzChr7pnkNV0PMZ
	 StNR8KJ/TIz1A==
Subject: Re: [PATCH net-next 1/4] dt-bindings: net: dsa: lan9303: document LED
 subnodes
From: netdev-bot+sashiko@kernel.org
To: paul.louvel@bootlin.com
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, Frank.Li@nxp.com, lee@kernel.org,
 pavel@kernel.org, griffin@kroah.com, linusw@kernel.org, brgl@kernel.org,
 woojung.huh@microchip.com, UNGLinuxDriver@microchip.com,
 maxime.chevallier@bootlin.com, miquel.raynal@bootlin.com,
 thomas.petazzoni@bootlin.com, pascal.eberhard@se.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-leds@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org
Date: Mon, 14 Dec 2026 19:06:50 +0000
Message-ID: <179727521065.3136.1006271780151528748@kernel.org>
In-Reply-To: <20261210-lan9303-leds-feature-v1-1-9919377d2b93@bootlin.com>
References: <20261210-lan9303-leds-feature-v1-1-9919377d2b93@bootlin.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The new per-port schema in
  Documentation/devicetree/bindings/net/dsa/smsc,lan9303.yaml only…
- [Low] The binding limits the per-port LED index (`^led@[0-2]$`, `reg:
  enum: [0, 1, 2]`) but never says what an index means on the…
- [Low] Through leds/common.yaml, the binding allows `active-
  high`/`active-low` on every `led@N`, and the example sets `active-…
- [Low] dt-bindings: net: dsa: inconsistent 2-space indent in 4-space DTS
  example

--

dt-bindings: net: dsa: lan9303: document LED subnodes

This adds a per-port schema to the smsc,lan9303 binding. It describes an
optional leds subnode with up to three led@N children, each referencing
leds/common.yaml. The MDIO managed mode example gets LED nodes on port@1
and port@2.

> diff --git a/Documentation/devicetree/bindings/net/dsa/smsc,lan9303.yaml b/Documentation/devicetree/bindings/net/dsa/smsc,lan9303.yaml
> index 42f8473538a07..afb67b03823fa 100644
> --- a/Documentation/devicetree/bindings/net/dsa/smsc,lan9303.yaml
> +++ b/Documentation/devicetree/bindings/net/dsa/smsc,lan9303.yaml
> @@ -47,6 +47,42 @@ unevaluatedProperties: false
>  allOf:
>    - $ref: dsa.yaml#
>  
> +patternProperties:
> +  "^(ethernet-)?ports$":
> +    type: object
> +    additionalProperties: true
> +    patternProperties:
> +      "^(ethernet-)?port@[1-2]$":
> +        type: object
> +        description: Ethernet switch ports
> +
> +        $ref: dsa-port.yaml#

[Severity: Low]
Should this pattern also cover port@0?

The binding references dsa.yaml# and not dsa.yaml#/$defs/ethernet-ports.
The ports object here also has additionalProperties: true. As a result,
port@0 only matches the bare type: object rule from ethernet-switch.yaml.
port@0 is the CPU port, and it carries the ethernet phandle in both
examples and in imx53-kp-hsc.dts.

Ports 1-2 are now checked against dsa-port.yaml with
unevaluatedProperties: false. On port@0, these would still pass
dt_binding_check and dtbs_check:

  - a misspelled ethernet, phy-mode or fixed-link property
  - a leds node with any led@N

With the later driver patch, a leds node on port@0 would be silently
ignored. lan9303_leds_setup() only walks dsa_switch_for_each_user_port(),
and lan9303_led_setup() rejects port_num < 1.

Other DSA bindings cover every port, for example renesas,rzn1-a5psw.yaml
(port@[0-4]) and the $defs/ethernet-ports block in dsa.yaml
(port@[0-9a-f]+).

Could port@[0-2] be matched against dsa-port.yaml, with the leds child
forbidden on port@0 if that is intended? The in-tree imx53-kp-hsc.dts
only uses reg, label and ethernet on its ports.

The commit message says "Describe the LEDs in the Device Tree bindings".
It doesn't mention that validation of the user ports gets stricter while
the CPU port is left out.

> +
> +        properties:
> +          leds:
> +            type: object
> +
> +            properties:
> +              '#address-cells':
> +                const: 1
> +              '#size-cells':
> +                const: 0
> +
> +            patternProperties:
> +              "^led@[0-2]$":
> +                type: object
> +                $ref: /schemas/leds/common.yaml#
> +                properties:
> +                  reg:
> +                    enum: [0, 1, 2]

[Severity: Low]
Could the binding say what the LED index means on this device?

Neither leds nor led@N has a description. ethernet-controller.yaml says
the reg index is "really driver dependent", so the device binding seems
like the place to define it.

In the later driver patch, lan9303_led_pin() maps reg N on port P to the
physical pin LED((P-1)*3+N). That gives LED0-2 for port 1 and LED3-5 for
port 2:

    (port_num - 1) * LAN9303_NBR_LEDS_PER_PORT + led_num

The binding doesn't describe this mapping. It also doesn't say that each
pin's hardware function comes from one chip-global LED_FUN preset, or that
the pins are shared with GPIO/strap functions.

As it stands, a reader can't tell from the binding which physical pins
reg = <0> and reg = <2> in the example refer to.

> +                required:
> +                  - reg
> +                unevaluatedProperties: false

[ ... ]

> @@ -112,11 +149,50 @@ examples:
>                  port@1 {
>                      reg = <1>;
>                      label = "lan1";
> +
> +                    leds {
> +                      #address-cells = <1>;
> +                      #size-cells = <0>;
> +
> +                      led@0 {
> +                        reg = <0>;
> +                        color = <LED_COLOR_ID_GREEN>;
> +                        function = LED_FUNCTION_LAN;
> +                        linux,default-trigger = "netdev";
> +                        active-high;

[Severity: Low]
The rest of this example uses four-space indentation at every nesting
level: mdio, switch@0, ports, and each port@N.

The new leds nodes under port@1 and port@2 switch to two-space
indentation. That covers #address-cells, #size-cells, the led@0 and
led@2 nodes, and their properties.

There is no runtime impact. However, binding examples are expected to
use a consistent four-space indent, and indentation style checks on
the bindings will flag the mismatch. The mix also makes the nesting
under port@N harder to read.

Could both leds blocks be re-indented to match the surrounding
example?

[Severity: Low]
How does active-high relate to the reset strap on these pins?

leds/common.yaml allows active-high and active-low on every led@N. The
later driver patch reads the property in lan9303_led_setup():

    led->active_low = !fwnode_property_read_bool(fwnode, "active-high");

That value is only used in software/GPIO mode, via lan9303_gpio_set().
Once the netdev trigger offloads the LED to hardware, the comment in
lan9303_hw_control_set() says:

    * If the LED is offloaded to hardware, open-drain/open-source depends
    * upon the strap value sampled at reset.

If active-high doesn't match the board strap on that pin, the LED would
be inverted whenever it moves between hardware offload and software
control. dt_binding_check can't catch that.

Could the binding document that the DT polarity has to match the strap?
It could also note that the driver defaults to active-low when neither
property is set.

> +                      };

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210-lan9303-leds-feature-v1-0-9919377d2b93%40bootlin.com
