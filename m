Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008240;
	b=zU2+vR9bOt6Rxoe44kKih40DR8tg0pqY2SCQsL1SkHWBZ3qIkXCqO+tIytGKGCAWpc6h
	 ZuYVUTMJMCcCfhibLzIj4q2NQSAOjCopXXcI5Ihf4VlNVjpIAI5VtjcGfRxBO0MA3LhKt
	 5AFnFjpLNtlqEiF6JvwBZXOEG2GHSa/qfnFScTwIBjODx+kueLi5jfzwnWPjksGeCJkod
	 JBd/TA3ggB7ym/x/6A9ZpuuTbNaJUvL4PidH1THYZetUXS3ZFP3ShgeyAB0HtDha5Z3pT
	 ftSeTrUXxOKhBZb1zTDsuX/6A2O3vbJQMrNLZjpEjNRfxCW3wRboC8VlaOD9WLeml8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008240;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1MeYqtSAdcBLZJTOUwH8Oh8E4uiERcC135k5ipmQpVo=;
	b=aMWmzmWybAG+0SGCmZUgykSHtWxGg9edRvXJnXGXmmbuM6+Z+Qt7pFl9vS/AOpncqOio
	 EucQQ980T3skNyppjWmueJoRG8u1X5vYr87x6ISWpVnQ1wovC7U5Pdw2jWra9yePdSIuM
	 5/tU4rRwqEcsc58QVJ0aoOuiI0UmgpH2eo+8j2yX9iPz3D4g4N2+io+oIpyHJHu0r94AN
	 96Bj67IHBjAIIBhOYbCiuNWbLH+gRMj68NAqYuIQu7mxwEbqzhNqLYx81IOwS/0t0ZYoG
	 IyNw/rzeMEAtZuPgLW+xu4gA7+pdevdK+v/FWAP3GKQg6r/QGlJ37fuNBGIn7wWTucQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRpL3h9d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D1F5606A325;
	Fri, 11 Dec 2026 16:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRpL3h9d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F7921F01563;
	Fri, 11 Dec 2026 16:57:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008240;
	bh=1MeYqtSAdcBLZJTOUwH8Oh8E4uiERcC135k5ipmQpVo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dRpL3h9dzxvskFf/WcVHGfwnGHfaLgyj+CstWBRMob2nNe5784okkhJkjlWibBYpe
	 K+g+6aKsRloCnMCvLr/nVoVKQlImYBxVckRc/MJzkK1xiEWsdY+WLinKbO/eTKE5Li
	 hCYEGGTo6k+x7nFurCpzl5XI9NSYNuG3oQiz4TgNA7Rwb8UsqIYGQVCy+mN9+BTQNN
	 ewCtMFVFB8aQ3Y9DQB/FBUc4LYgeab0LA5V/R6oWbRYh0ITYryKM/54jireieYNrQp
	 /0XrULlPLUc0NgaI8I1cKgcXoTPzV9X8Yj+5I+SVtaaGs+OL0OXAkvNxzOg2wAgo1Q
	 ymifiBHBYkRTA==
Message-ID: <sashiko-outbox-264025@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 1/4] dt-bindings: net: dsa: lan9303: document
 LED subnodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Louvel" <paul.louvel@bootlin.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261210-lan9303-leds-feature-v1-1-9919377d2b93@bootlin.com>
References: <20261210-lan9303-leds-feature-v1-0-9919377d2b93@bootlin.com>
 <20261210-lan9303-leds-feature-v1-1-9919377d2b93@bootlin.com>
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
Date: Fri, 11 Dec 2026 16:57:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: net: dsa: port@[1-2] pattern leaves other ports
  unvalidated
- [Low] dt-bindings: net: dsa: inconsistent 2-space indent in 4-space
  DTS example
--

commit a527c01813ae68f9e0e1604f9fe47e6829516c82
Author: Paul Louvel <paul.louvel@bootlin.com>

dt-bindings: net: dsa: lan9303: document LED subnodes

This commit documents the leds subnodes for the external switch ports in
the LAN9303 Device Tree binding and adds them to the MDIO example.

> diff --git a/Documentation/devicetree/bindings/net/dsa/smsc,lan9303.yaml =
b/Documentation/devicetree/bindings/net/dsa/smsc,lan9303.yaml
> index 42f8473538a07..afb67b03823fa 100644
> --- a/Documentation/devicetree/bindings/net/dsa/smsc,lan9303.yaml
> +++ b/Documentation/devicetree/bindings/net/dsa/smsc,lan9303.yaml
> @@ -47,6 +47,42 @@ unevaluatedProperties: false
>  allOf:
>    - $ref: dsa.yaml#
> =20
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
Does combining additionalProperties: true with ^(ethernet-)?port@[1-2]$
leave port@0 and out-of-range ports unvalidated?

Because dsa.yaml# inherits ethernet-switch.yaml#, ports other than port@1
and port@2 fall through to a bare port@[0-9a-f]+ object without
unevaluatedProperties: false.  Out-of-range ports like port@3, or leds and
unknown properties under port@0, are then silently accepted.

Matching ^(ethernet-)?port@ with reg limited to 0..2 and handling port@0
conditionally (disallowing leds while accounting for existing port@0 nodes
such as arch/arm/boot/dts/nxp/imx/imx53-kp-hsc.dts that omit phy-mode)
would validate all ports without breaking dtbs_check.

[ ... ]

> @@ -112,11 +149,50 @@ examples:
>                  port@1 {
>                      reg =3D <1>;
>                      label =3D "lan1";
> +
> +                    leds {
> +                      #address-cells =3D <1>;
> +                      #size-cells =3D <0>;
> +
> +                      led@0 {
> +                        reg =3D <0>;

[Severity: Low]
The new leds subnodes under port@1 and port@2 switch from 4-space to
2-space indentation.  Mixing indentation widths in the same DTS example
triggers dt-check-style indent-consistent warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-lan9303-le=
ds-feature-v1-0-9919377d2b93@bootlin.com?part=3D1
