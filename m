Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756195;
	b=aFPoYZXzolclTDwiRtPMVxL1yu1JLgUMNh3tInsKmjJcPt9N4seDJjCUOUxuwIDMh8Ir
	 mJLZqWw/yYAzl3IBpbgOImMLCnW+Rgn1cKr1in1ZBSjiM6GTNfzuzzf7StP5O/2Peitqj
	 a3qvQrwt3Y6aBll3a6UBhlyyea3wI9gy1iGpHnX/OOQed5HyFi3LzWztbE39eCiUhcleG
	 DvJwhByEy2sI+FBVKbrBm1p8ol5ERrqRSOCa6+iOb/yAC3JlJ89CfC0vfWTZqLzWtxaXH
	 7jmNUdogjyRJxr9KwwR0gwv3izzNspPFdEj/jdWFGWoYvDse6J4yI5S/T3Gon+vI7OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756195;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WuNB4DS343ichtcCOFxEGmFaNHsIBdSMXawxasAMeZw=;
	b=OOaAX77Z4/HLLDXmeBHvlNpCJDg8rySTbwCmFn4mu9NiEtLe8PZKkqbF8JRjVLrmk1K+
	 bwK+CV6Q3ENBz4QbxtCVNxx4zPAt03AkG6B41tUCNBhjNOcJgBlyYv1T1kgE+KFkTlZvv
	 l1dFuQEF8bq4Tr4S6BTDnoqqUk0As20hNmixCS1XeQjwVpAnxNkcb/ax/GxIjkwg5l/+M
	 r4HFW1sIu6EFtxleZ52k7Q6GOzefMSYxQjCC/xdbLImd33StcU8w7wlPuvcYXucSyUbAd
	 Ekz4KBvNa3ww7rX+gmsc87Lltanr32VENrgXWYyrAg9zdzKfGagjnnMR9UCeunN3qTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzlFGfAA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CB9606A32D;
	Tue,  8 Dec 2026 18:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzlFGfAA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 897FF1F0092B;
	Tue,  8 Dec 2026 18:56:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756194;
	bh=WuNB4DS343ichtcCOFxEGmFaNHsIBdSMXawxasAMeZw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AzlFGfAATDsVziypd661oGhitfGDQA4kiPaK/GUDqBICd23p6En/JTMcxVBPNTyGX
	 +POqOxB9LUttwvV/MFLY19gzNUA/MzkB5TunjPpArwXRyNTaYlxnuJITz1CYWiAt3k
	 PpKQLcz50JPHPGGwCA0hqELRqIyTXUc0+Klik2mSybqsVA1sq1dexYfDBYoG9ROUKX
	 muJwc/mRO8XMQMb3VLugaxjIpJxXpGfGIsFu0sjusiFPDiFFgNZrG0/F+5dDc+ItEC
	 iC18wxTUd+T1iPJtSv2ks3y5jBMBmNlF87KvWLxpcWviRBCo+C68n7UMi8veA15ABO
	 5sYHxdKkDUcUw==
Date: Tue, 8 Dec 2026 12:56:32 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
Cc: Pavel Machek <pavel@kernel.org>, Lee Jones <lee@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev,
	linux-leds@vger.kernel.org,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Samuel Holland <samuel@sholland.org>
Subject: Re: [PATCH] dt-bindings: leds: sun50i-a100: Add Allwinner A733
 compatible
Message-ID: <179675619257.1877058.16816899302443416224.robh@kernel.org>
References: <20261202150426.174248-1-tien.nguyenminh@embeddedlinux.blog>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202150426.174248-1-tien.nguyenminh@embeddedlinux.blog>


On Wed, 02 Dec 2026 22:04:26 +0700, Nguyen Minh Tien wrote:
> The A733 LED controller shares the A523 register interface and can use
> the existing A100 driver. Add its compatible with the A100 fallback.
> 
> Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
> ---
>  .../devicetree/bindings/leds/allwinner,sun50i-a100-ledc.yaml     | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

