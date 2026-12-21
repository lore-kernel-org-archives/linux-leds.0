Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844794;
	b=5rPRYXW2A/Gy+73UTza8Q2R8abcDQE1+rOnz+LlxtHtAcZoTHNG36u9NAduBc3muMBMq
	 beLC0QtorTbBHMDfj/wTMhKDCjZFPpsS/5DkmJS0MsnMbZwEO6grt/7umEBW4irEgjzC+
	 x2yEfBBAP5S7M4hjhPkdNEgZgb7bjXV9TJe+iFyo/Xez9p4MWg69MGmMIngHlPLXiuYIy
	 BaskwL7+HPvpvyPKUMdIQv/wjxJtCY15oIyiVLdg8zNw6i67RKIr2VMoIzTz2FnlvE/Bd
	 h1FvBeXpViZxHjFqQEsXbbR4Jl/TOVuTC2OL/fjZIh7ewEyLKSbPBg3Fvc+WqV+wdpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844794;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dBOKjmBtBNMrFQmoJOH+bAumrHiQZ9UkZMcL/hk5/o8=;
	b=u9h4bbEcdC7pX3GFUuNPSG8EYoN+jL0Tzmk8nElsxhy3sDCE5APqCCoTqFWeHq2wMEib
	 5wSY0Lk7Cp2FRd4T4eOxOJSfR+RzMCDb9xs7RtcHfKuzXXiA8Y8PXLblay9KVZj4VwEyi
	 IbEHeSIS8NLUdjAYmLrizRyHyIdIQOCE55w7cVnJDJCxxTxDSLW9h+LM2QRzg5Yh5xjU5
	 nn2UPYgklj43p00Mj9CtTuj+S1BK5V9VkykYZo9CZbzStp0XNdKbLkIqYM9Z3RIl4Y9aD
	 1250hXqce4juLsqOGaxuE9gzAizmtlvufEfaPhGrINydKx3Lk8oyXSfdYGupPE38i/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oIjyZLX/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F17E606A31A;
	Mon, 21 Dec 2026 09:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIjyZLX/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71D2D1F000DB;
	Mon, 21 Dec 2026 09:19:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797844794;
	bh=dBOKjmBtBNMrFQmoJOH+bAumrHiQZ9UkZMcL/hk5/o8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oIjyZLX/SBgCjiwoVocj/E/kxHI+slIoUQny+p+we+tHtFryLi76Hpv4M0bcvZGDE
	 7M6c23Mp0nasQ1e/jFu7ijQwi6xLnJtmQ0aX2CEcJAWn7j9bRkebR//viYHC9sCzev
	 XwqCagNjomeSITTK9qAI1JpOH9uodPUV26S5dW/AkHXtVCmfnO54fdDLUJO05TsslN
	 8MzJaf0YfgG8ozdFyvAKseorTlb4DIJR0Imx+f82SPQkjohrfYFTCe3hlfqGzB64Ct
	 At6nylXl2zu/T0zr06ueEI0ebjfKRSGEBDynSV5+zGNMdm63Jlb/c6Rxb97qGbUoR5
	 2aYX4xysvRzHQ==
Date: Mon, 21 Dec 2026 10:19:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: krzk+dt@kernel.org, andre.draszik@linaro.org, conor+dt@kernel.org, 
	lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org, 
	mfd@lists.linux.dev, linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH v3 2/4] dt-bindings: mfd: Describe Samsung S2MPB02
Message-ID: <20261221-caped-fossa-of-attack-c5cdc3@quoll>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
 <20261221-regulator-s2mpb02-v3-2-98160fd7eabf@gmail.com>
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
In-Reply-To: <20261221-regulator-s2mpb02-v3-2-98160fd7eabf@gmail.com>

On Mon, Dec 21, 2026 at 12:35:03AM +0000, Jiang Tianyou wrote:
> Describe the PMIC at its shared I2C address, including its interrupt,
> two buck regulators, the BB1 buck-boost regulator, eighteen LDOs and
> flash LED outputs. Boards can describe the functions they use.

Drop last sentence, pointless.

...

> +  leds:
> +    type: object
> +    additionalProperties: false
> +
> +    properties:
> +      "#address-cells":
> +        const: 1
> +      "#size-cells":
> +        const: 0
> +
> +    patternProperties:
> +      "^led@[01]$":
> +        type: object
> +        $ref: /schemas/leds/common.yaml#
> +        unevaluatedProperties: false
> +        properties:
> +          reg:
> +            description: Flash LED output index, starting at zero.
> +            enum: [0, 1]
> +        required:
> +          - reg
> +
> +    required:
> +      - "#address-cells"
> +      - "#size-cells"
> +
> +  regulators:
> +    type: object
> +    additionalProperties: false
> +
> +    properties:
> +      bb1:
> +        type: object
> +        $ref: /schemas/regulator/regulator.yaml#
> +        unevaluatedProperties: false
> +        description: Buck-boost regulator.
> +
> +    patternProperties:
> +      "^buck[12]$":
> +        type: object
> +        $ref: /schemas/regulator/regulator.yaml#
> +        unevaluatedProperties: false
> +        description:
> +          Properties for a single buck regulator.
> +
> +      "^ldo([1-9]|1[0-8])$":
> +        type: object
> +        $ref: /schemas/regulator/regulator.yaml#
> +        unevaluatedProperties: false
> +        description:
> +          Properties for a single LDO regulator.
> +
> +required:
> +  - compatible
> +  - reg
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    i2c {
> +        #address-cells = <1>;
> +        #size-cells = <0>;
> +

Make the example complete - interrupts, leds.

Best regards,
Krzysztof

