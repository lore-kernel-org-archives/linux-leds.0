Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154407;
	b=SitVpN2O12SYANdvCvzgEFmTsf/fhBRter/hjaYKS+L6e7jfAKlvKG37ydHSQslRKnrf
	 RT39XT5ns2hqIzOZBTvpYJeqNciELes+uZ331qebUYa7hYfonwoH61DWaoy63VUaUkyYC
	 /Tx9SMLsRNVbsFUvgui7QN4dG8NV7uiHOnw1+U8+DJFv/dkJDLkrm6UdM8vvKDGCQBgJH
	 meRD1y5WNealOqJjJnZa21sgLNRXZ4VUEDpbnR9xX6KCLsEm74/doqBps8niqH5xuVnXQ
	 1QSwwjHcknLsf8M2lS/V6AMFmAdPuOWoeDGG2Tb/VpRqycagM2Lw+qbHedEtmyZ7n1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154407;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q5AxSXYy9pUUMo3sz/JTB5mbhJle6eOEf/NLyu7qDQ4=;
	b=yand3RmAJrU9MQmvdoRY+M0Y6UGNA6eVEWd5IFyKOBRxEnRys9zvB9qRVWQKUrr+vaoF
	 crK2QZaJDA/3xQ6ZA6kT1apdM2IFvAd4U2aZdgLIaXr6u3RKYWRnKFRVS3DyedAqOoylI
	 oVqHPTRigjD9jyxlggG0nASSyL5ZQZKaYAcIvzAuh96v+0QozyGMtzZ97Bf8jEZU8tJEF
	 jr6bxFJQ2hVJWjXxLeqBb9NpKX9hfAv4ujV9mCgFOa0RSRxENByBgj0sfVmLTUXZyc/ix
	 yakUMhp37EC8MN1rX3p+Sr7HH6aI5AIyO9Nvj/4mgJOCuSsFH0pv65MBj+YUkcnEwSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ulh26J9l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F50606A31D;
	Sun, 13 Dec 2026 09:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ulh26J9l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 562E71F00936;
	Sun, 13 Dec 2026 09:33:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154406;
	bh=Q5AxSXYy9pUUMo3sz/JTB5mbhJle6eOEf/NLyu7qDQ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ulh26J9lyNz/EHLXKoTXSSiVegZIqfXwto9I6KgP5BCRuK3EbZUHRQ46h4OZE8jRu
	 TaJ37unUeNzWgW7XdDbfTqD4nYdeL7xJgkuVuem4CRfPgRQmh6G5lSdpHBbxOafmWR
	 QiMTxd8A9rmabXwOcdzlfKB2n2FJhJBkMK34jDx3x0pJCVk+yHWD/E9iIKu7cPxf2S
	 Ik90HQpIm4yANtR024vIRRX7hnDrhUqpt78CR/5A09Fvkiv45yl+RLuUZWsp4VlWBU
	 Ap8zSp/zUfUoKjGWPWUOiia+XfrNt/Z4v6PwfW7DXads89GCtRXrihbZx30aMFEOiL
	 LX8+O1MTXgw3w==
Message-ID: <sashiko-outbox-266571@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] dt-bindings: media: Add the MediaTek MT6983 SENINF
 and CAMSV
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261213-aries-camera-v1-5-88d84cb310dc@yahoo.com>
References: <20261213-aries-camera-v1-0-88d84cb310dc@yahoo.com>
 <20261213-aries-camera-v1-5-88d84cb310dc@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:33:25 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] dt-bindings: media: interrupts listed before clocks in MT6983
  schemas
- [Low] dt-bindings: media: missing examples section in MT6983 schemas
- [Low] dt-bindings: media: SENINF data-lanes omits minItems and
  requires 4 lanes
--

commit 15c5bf340549b7152863c090e8b439f863b934e6
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: media: Add the MediaTek MT6983 SENINF and CAMSV

This commit adds Device Tree binding schemas for the MediaTek MT6983 camera
sensor interface (SENINF) and CAMSV camera DMA engine.

> diff --git a/Documentation/devicetree/bindings/media/mediatek,mt6983-cams=
v.yaml b/Documentation/devicetree/bindings/media/mediatek,mt6983-camsv.yaml
> new file mode 100644
> index 0000000000000..4b196c9ebfd8e
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/mediatek,mt6983-camsv.yaml

[ ... ]

> +  interrupts:
> +    maxItems: 1
> +
> +  iommus:
> +    maxItems: 1
> +
> +  clocks:
> +    minItems: 11
> +    maxItems: 11

[Severity: Low]
Should clocks and clock-names be ordered ahead of interrupts in both
properties and required here, and in mediatek,mt6983-seninf.yaml as well?

DT binding schemas follow the canonical property sequence of compatible, re=
g,
clocks, clock-names, interrupts, and power-domains (with iommus placed after
interrupts and before power-domains).

[ ... ]

> +additionalProperties: false

[Severity: Low]
Are examples sections missing from both mediatek,mt6983-camsv.yaml and
mediatek,mt6983-seninf.yaml?

Without an examples block in these standalone device bindings, make
dt_binding_check cannot compile or validate a concrete DTS node against
either schema, leaving the reg, clock, and graph port constraints untested.

> diff --git a/Documentation/devicetree/bindings/media/mediatek,mt6983-seni=
nf.yaml b/Documentation/devicetree/bindings/media/mediatek,mt6983-seninf.ya=
ml
> new file mode 100644
> index 0000000000000..5749028d0f4ac
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/mediatek,mt6983-seninf.yaml

[ ... ]

> +      '^port@[0-5]$':
> +        $ref: /schemas/graph.yaml#/$defs/port-base
> +        description: CSI-2 receiver input with the port number matching =
the physical port
> +        unevaluatedProperties: false
> +        properties:
> +          endpoint:
> +            $ref: /schemas/media/video-interfaces.yaml#
> +            unevaluatedProperties: false
> +            properties:
> +              data-lanes:
> +                items:
> +                  - const: 1
> +                  - const: 2
> +                  - const: 3
> +                  - const: 4

[Severity: Low]
Does omitting minItems on data-lanes cause dtbs_check to reject 1-, 2-, and
3-lane CSI-2 sensors?

dtschema infers minItems: 4 and maxItems: 4 from a four-entry items list
unless minItems is set explicitly, requiring all four lanes on every receiv=
er
port.  Adding minItems: 1 allows valid 1- to 4-lane sensor endpoints to
validate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-came=
ra-v1-0-88d84cb310dc@yahoo.com?part=3D5
