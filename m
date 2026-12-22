Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938638;
	b=Ee3uV35Zdpkt0BUue1hKxJsoffPoBiO0x7JE8vK4V6/ON475C/a2xKegPhZWmOV2eJTV
	 GRw+Edj5RKnyBiZTDXSvH6bIvjXHo1TanI6aUZ3cvpTXElFoc6EJzUkfBsAC4NF4qLQsC
	 ul9+pjMam/pskq90ZQpnfvy3Qq+XVKVpZ0MGWDMbs0ckKrMOPNkBcpWmEclP07r8coRmB
	 hih/K69F+QgnOFa/1mhtIfgiYsOu+v1I2Ek1XXNa+6esrl/KeRZdpTjuOzhHxrUKDWPYh
	 KiIn0uZCV9QXcPa1mUKwN7gxY4fBKnxwBiIUW69ocwfbpmTFdH5We4NPvIhMLfRsv7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938638;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BYKJC5VpOrQyNsz6cv58F2fXBHElKNfuymZfP65iOes=;
	b=KcmKKqXUbHBt62UZUivd8nJGY7YOYRsvMQ1XUjP3H7vuYnkoAPg8oBv8qhYaMxcCTFtb
	 ns9J9A8Khz3oldH1r7k61mXAzLTH8ehGCk5lH1jW59zA2F2fAh3r3J5FMvE3+YTGojDB8
	 /6YegIWjbQ0q7eH58i5fLMEd+NZnvg8GNNmML3Ws5zuD/JUMGiz/eJ/7FTa59p/jLVwJq
	 pQBe0JHmtNzmAaODfNAhcFIeRfr5xqLjwHUagNJD/RXTIS8w4bwZ9b2MEfnIOmCUB96Ox
	 spWTlb0Y9SBp1flH0rL+FrjYxkkfH+7GXA13fp3wbhdfhNHHZhtnrefLw93gd+ZcP4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CyucBY4Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE41606A31A;
	Tue, 22 Dec 2026 11:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CyucBY4Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1E971F000DA;
	Tue, 22 Dec 2026 11:23:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938638;
	bh=BYKJC5VpOrQyNsz6cv58F2fXBHElKNfuymZfP65iOes=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CyucBY4QCzRQB36TjoVGJ0sHKahriG48FGZMyzCXfF7PX+e/3YxlWPRuPOfxc/JsE
	 If1D6xL/pofJesf6ygjLtQ0deIm3ZFdieaQgEMgGvSvbu5pazlCPxHspfHONJjU9Tq
	 7crab/XSpIu50YAjMylbfTjWvTw0r3BHPkbVAj+bzor6sAXeZ92Rc/bbey2T5bAfsG
	 8YbrtxeZCeAvi3wFwbG5ybR1wncE2p1cbthkLer/aVS2pH6fdZ8NWIAgi8minW0Pns
	 FiYEprhJAIcj5tmng2HGntiz4TwL9t9bD2twRc5yEjrlJ8J9LGhWgRxof9Fq8HFgeD
	 3EblV2zPrli8Q==
Date: Tue, 22 Dec 2026 12:23:55 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>, 
	Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>, linux-kernel@vger.kernel.org, 
	Pavel Machek <pavel@kernel.org>, Lee Jones <lee@kernel.org>, linux-leds@vger.kernel.org, 
	devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 2/2] dt-bindings: leds: issi,is31fl32xx: add support for
 is31fl3236a
Message-ID: <20261222-fanatic-paper-raccoon-b3ad23@quoll>
References: <20261219095622.112833-1-jerrysteve1101@gmail.com>
 <20261219095622.112833-3-jerrysteve1101@gmail.com>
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
In-Reply-To: <20261219095622.112833-3-jerrysteve1101@gmail.com>


On Sat, 19 Dec 2026 17:56:22 +0800, Jun Yan wrote:
> Add the compatible string and datasheet link for the IS31FL3236A, along
> with the optional issi,22khz-pwm property for setting the output PWM
> frequency to 22kHz instead of the default 3kHz. The property is supported
> only by the IS31FL3236A.
> 
> The driver already supports the chip and the property since commit
> 758e743362cd ("leds: leds-is31fl32xx: Add support for is31fl3236a").
> 
> Co-developed-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
> Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
> Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
> ---
>  .../bindings/leds/issi,is31fl32xx.yaml        | 19 +++++++++++++++++++
>  1 file changed, 19 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




