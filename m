Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932919;
	b=K0S7lG6FYg6pK4p6fAvIzkWYBcoEqI5a3UR3dOvUp/hfNySAGTK4vJvdNAHXj8nHzZbS
	 +doLObgMutWjwHAulWz4JS8GBRgOwFw6w1q2IeEhkxY3Cw8ybOScvy3ujuTIyjeVOxpF6
	 uqUW/dRDHpB1GVA1lKkPOWapggXLS0iKL4/CEOeB1/lBLAF5CrKVcoSsmsHwvXV5OL1yS
	 UPbjwEZxXWt0glGz+VJ0wte8qqG4v2amcjDYYaRsT5BvquG+68P3y9+RmOp6lSvJOba/0
	 MIm7mdtLok0+y1fhbKMQfsVu68rT50d22NyhY66Iu/6ZTGUhqLdwURr9vGPrjqAu0yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932919;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8fCtr1/HrSfkH2rgwEof1M8UyTpRdp0rladYbYPMrWg=;
	b=0jx/h0eexbpOrnC21mJ7Wz67KEOHDyWWCsPbYTDjbX7mx94FZPoQolhIGjx/RqgnbfFC
	 24Sf0TsL8Hw2L947zJ6W55OjojN9ycMSHXVc3NlU9qoe/WNtuCtN5VLe2fblQEGGmtgD9
	 gJFsblcQ4QDFHbAXawbKhVFI2MptFD4kAEZww2dNyQBvy4pPqBxrAuCsSKaXVufEmV/tY
	 KHuvUHjpQRieuHeXIbsCR1eaPfuFySOBPZj0KY0zNM7dm+RDhteZAs5ReRPpiY7hX+UaP
	 eIMb3Af6F46CBTU4z16+veseVhyRtnOy3ufKencm13QEoP3K70/MyHTMcIURGr0gJpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EYm9/GAu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D80606A33C;
	Tue, 22 Dec 2026 09:48:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EYm9/GAu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D4A91F000DD;
	Tue, 22 Dec 2026 09:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797932919;
	bh=8fCtr1/HrSfkH2rgwEof1M8UyTpRdp0rladYbYPMrWg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EYm9/GAuFIZGpF4awfzq9XBkmeTUVDKtxvI4cf1DGxA1yH1kEbQWuydQkeWwQ10cI
	 brFM57CogK+ZrWde6xdLVPEEU3Z4j62+InHMh51DaIm8CyRau36DHozqS6uiFBsPdb
	 Ab3CMDN2LFA7+nBqD+qNrzhdnGNxhSKdoVZu2qbnbl5SMoppKSKE23Hw6ad1TSJ8m7
	 Xlp+XESjfG45xc5aAAQyZdwQIfLQnaVbuIVnpJxlU2HBehvDXtZOpBmCx5lT5azqmq
	 80ohtBhCAasc6KYuYoHTfTbyIZ82MkUaeB/XPv9pGrLlg6KExo0Q5p4sQJ1gR49RTB
	 S6KeTCVPpaHPg==
Date: Tue, 22 Dec 2026 10:48:37 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Devon Openheim <devopenm@proton.me>
Cc: devicetree@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org, Pavel Machek <pavel@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-leds@vger.kernel.org, 
	Fenglin Wu <quic_fenglinw@quicinc.com>
Subject: Re: [PATCH v2 1/4] dt-bindings: leds: qcom,spmi-flash-led: Document
 PMI8950 flash LED
Message-ID: <20261222-wakeful-tungsten-serpent-95bdeb@quoll>
References: <20261221-pmi8950-flash-led-v2-0-03eea740e2b6@proton.me>
 <20261221-pmi8950-flash-led-v2-1-03eea740e2b6@proton.me>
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
In-Reply-To: <20261221-pmi8950-flash-led-v2-1-03eea740e2b6@proton.me>


On Mon, 21 Dec 2026 12:39:39 +0100, Devon Openheim wrote:
> Document the Qualcomm PMI8950 2-channel SPMI flash LED controller
> compatible string and scope its channel count, led-2/led-3 restriction,
> and 12.5 mA step current limits (torch up to 200 mA/ch, flash up to
> 1 A/ch) in an allOf if/then/else block so existing 3- and 4-channel
> controllers retain their original constraints.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---
>  .../bindings/leds/qcom,spmi-flash-led.yaml         | 83 ++++++++++++++++------
>  1 file changed, 61 insertions(+), 22 deletions(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




