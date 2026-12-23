Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020658;
	b=tlhEkJSE0n1CvM4uA1kSjVdNdDNUA13LfKR4yQooDO9P1U0KZiIIetCUj/czzp1DGM/z
	 wYYC/Ywg4QFSQhI0wb7cxWa+0nK8uiPdmUY17q+v+XZUFB738b5+lQJxMIp3sttrnr22H
	 lQ9eVmZOosmIFK9FIuVxzRxMW5vEai/Bwq80QRXl/BXbbR+pbi/W47/QwjxAEKr9w0/xC
	 1WrNT37QcV56PVo8jEcz5i2C7Zw3LLSxX+kBSqEf4WWQchgR/DAfKQjRqqINFnWXF6WJ5
	 OF2IThUhRdWts6sO4/7bA0mbcrO5oaZ5rsNIbytEiZtFab7yQem6jk2xzRcvni+VKHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020658;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=e9Nek/CCOaTylKGz/RBXuZAII6LTcm90A+CWBQDoiOc=;
	b=3NP1ir/NkOQrYGZPLlwIszAJ5xtnNPqEq8NYJocIhzYqYd4bBMfTWy8I4tf5fSZU8w4t
	 EBxPcKHXr4qV2dgfGh9Iugd+BOfWU2z+A8kZG6SFnyb65/9tFrCQkZilBuBSRvLLsyLgA
	 +BVnyDmzlIxlDR883y5ajECHmVeKHIhuyASYq0/khzzMHSdtyzoXl15JGYGIBVxWoHLoy
	 jUEfDTfl9VKL7NHLfWo+GGN2iT4f1eLtlsvZbwK/d2fB07BmsXmuoAY8f8vb8x90AuaQ5
	 YCWjpK0xpJQH/pU6iKP0k7A4l9a2OcaKO6TbAPnEAg6Kg64dfvz6Ls6+f6UtKpS/bvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIFOnKWv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF6C8606A31A;
	Wed, 23 Dec 2026 10:10:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIFOnKWv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B6E91F000D9;
	Wed, 23 Dec 2026 10:10:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798020658;
	bh=e9Nek/CCOaTylKGz/RBXuZAII6LTcm90A+CWBQDoiOc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HIFOnKWvyH4b4Lth5XN/s9tckqp7E+S+q5HaV3DzIfXt5fCtdPy9wt8K2FShxpcf6
	 GkmX8s75yn/OhEEe+dW9FNUZE6h/YPk0khDuiDMQAm75WJKvDetNpqeOl+7OmGOG3G
	 vTEDFod9QEKxSmzq7BPQ+AX59C8eKd1k8FjzIinw28BrDgMGuRLbeXqZzbJGxphJw4
	 6TMwnJPQq0rQJOPXJZnTkM+Y84AKCO7SLxl24PWj4RtmcqNy4IpXpqbK2WHKAy4xrS
	 l+6KXWGzdzsuxizC0cZnZHOCNWdihr4q/zgonQf6quSBUxrp3d9kE8/VQYBibG2/SI
	 KbOVTU3QxIXhA==
Date: Wed, 23 Dec 2026 11:10:55 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Lucca Fachinetti <luccafachinetti@gmail.com>, 
	Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>, linux-leds@vger.kernel.org, Pavel Machek <pavel@kernel.org>, 
	Lee Jones <lee@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: leds: issi,is31fl32xx: convert to DT
 schema
Message-ID: <20261223-hysterical-free-leopard-dfdd10@quoll>
References: <20261222132506.337248-1-jerrysteve1101@gmail.com>
 <20261222132506.337248-2-jerrysteve1101@gmail.com>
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
In-Reply-To: <20261222132506.337248-2-jerrysteve1101@gmail.com>


On Tue, 22 Dec 2026 21:25:05 +0800, Jun Yan wrote:
> Convert the IS31FL32xx/SN32xx LED controller binding from text to DT
> schema format.
> 
> The LED child nodes now reference common.yaml, the product links are
> updated to the individual chip datasheets, and per-chip constraints are
> added for the maximum LED channel number. The example is updated to use
> color and function instead of the deprecated label property.
> 
> Co-developed-by: Lucca Fachinetti <luccafachinetti@gmail.com>
> Signed-off-by: Lucca Fachinetti <luccafachinetti@gmail.com>
> Co-developed-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
> Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
> Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
> ---
>  .../bindings/leds/issi,is31fl32xx.yaml        | 167 ++++++++++++++++++
>  .../bindings/leds/leds-is31fl32xx.txt         |  54 ------
>  2 files changed, 167 insertions(+), 54 deletions(-)
>  create mode 100644 Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
>  delete mode 100644 Documentation/devicetree/bindings/leds/leds-is31fl32xx.txt
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




