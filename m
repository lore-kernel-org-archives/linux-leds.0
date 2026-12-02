Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220775;
	b=zowSVQLcwF5lDHHjoT+fVI6voBxxlyxEgdp2FKo44uXlrss2ieaMfP4BgNKaGx1Sclhp
	 L82N9G2Ebd54ylvkt3HKsM+QaBG4krbHqNlzn8Fjms3/0XVHEFRNi1X+V4V8hezJj1RSO
	 eBvKLNZaS6PJwHokwllaUcPPy1imDa+6HSNDLtfx71EHzgxfuqOOWHq4z7OJ7Z/RWy/t2
	 l4X9Wl/Sj8Wz0ekEMuLE1L8MzTeBNhn4cp4hTd11yxbbl5Sn/QgSpFlMJzE9r1aEgobnr
	 iH/+NNqSw1bwFGFNrs7jA9jtOM5yTFAs8yUj9D5elOEbUTvreXBxQrD71rWHlmAvVtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220775;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eh1+/keLPNyD3DOpYpRoYLbs2NLOEZ5uX6tkTEuUt88=;
	b=QHbFZGH2vXQ3WJVK6+yrofXeHk69CwX1EJycqScVLYNrnJhOKRXa4u1Sn5KHHvvk4eji
	 5lYvzqWx+2j7O1W1cHEiJHq87BCDnmAOZKN/nVy+/S0gvlZgfhhl71iOrZ7ZQCT9QFHaT
	 gRuxI3UZ9sn1jpXqTEvQGz9uIa31tE0tK/ZJyQ6gxAqmLgHSzG2ajxsFcJtGRNc4vh9ZL
	 UAc8LxeDDkFzLiSTYcswsXy3cB2+kiv90uLuAgUIkD08+MEvFIzwLlNQ+OBH2Ra7zqt6M
	 yeFQk8Z66z2IgseIeD3KkcLcAWfeuYHgIsI6aUPpT8amkwmi1cIFJQrJ5o6sFHS6DGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TeglkraA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C82B606A336;
	Wed,  2 Dec 2026 14:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TeglkraA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4DBE1F00A1C;
	Wed,  2 Dec 2026 14:12:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796220774;
	bh=eh1+/keLPNyD3DOpYpRoYLbs2NLOEZ5uX6tkTEuUt88=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TeglkraASLyTJK0+pKMBB0EtBWT4OvI4z8jhMy8pnxe5+y1ZyLFEf9ajFJoTlBGxx
	 c+7y9FTsiSynept7drENW9vujZjFQwObpz++Wva1c7ESMm7yBKVtAS62JNO6aAgf5J
	 9ayTeDMLz9WRJNK1o0Icty2Qa43HutBOHGhlqp98kKp/K/0U4A6WjyRfit98bNJzF5
	 ToWUn3CxKGvAGf/azutM0ozyUuu2pksCcN0SVYDODjyzdARubP6FgehaItOyUhciqJ
	 dblvanAra/utCcBNBIIlPd7M8ClbWRir7lYC9qvKMrJYx9cobLWTby+NbQXqSM3wDk
	 hlv4dID1yM3Pw==
Date: Wed, 2 Dec 2026 15:12:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Artem Shimko <a.shimko.dev@gmail.com>
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk, 
	davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	maxime.chevallier@bootlin.com, pavel@ucw.cz, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-leds@vger.kernel.org, netdev@vger.kernel.org, 
	andrew+netdev@lunn.ch
Subject: Re: [PATCH net-next v7 2/3] dt-bindings: net: dptel,dap8211r: add
 LED nodes
Message-ID: <20261202-vagabond-metal-hyena-8a2bfd@quoll>
References: <20261127063708.3074433-1-a.shimko.dev@gmail.com>
 <20261127063708.3074433-3-a.shimko.dev@gmail.com>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261127063708.3074433-3-a.shimko.dev@gmail.com>

On Fri, Nov 27, 2026 at 09:37:04AM +0300, Artem Shimko wrote:
> Document the optional "leds" node supported by the DAP8211R PHY.
> 
> The PHY exposes three configurable LED outputs, each of which can be
> assigned a color, a function and a default trigger.
> 
> Signed-off-by: Artem Shimko <a.shimko.dev@gmail.com>
> ---
>  .../bindings/net/dptel,dap8211r.yaml          | 41 +++++++++++++++++++
>  1 file changed, 41 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml b/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml
> index 4cd0f9730d95..84efee27400e 100644
> --- a/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml
> +++ b/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml
> @@ -20,6 +20,7 @@ description: |
>      - IEEE 802.3az-2010 Energy Efficient Ethernet
>      - IEEE 1588 SyncE support
>      - Internal packet generator and checker for link diagnostics
> +    - Three configurable LEDs (link, speed, duplex, TX/RX activity)
>  
>  allOf:
>    - $ref: ethernet-phy.yaml#
> @@ -45,10 +46,31 @@ properties:
>      maximum: 2250
>      default: 1950
>  
> +  leds:
> +    type: object
> +
> +    properties:
> +      '#address-cells':
> +        const: 1
> +      '#size-cells':
> +        const: 0
> +
> +    patternProperties:
> +      '^led@[0-2]$':
> +        type: object

missing additionalProperties/unevaluatedProperties false

missing $ref to led common schema


> +        properties:
> +          reg:
> +            items:

Drop items.

Best regards,
Krzysztof

