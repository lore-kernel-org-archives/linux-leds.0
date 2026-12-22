Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932919;
	b=1g0AHRkGx0dDXaja6oGorkCCiXZz2RvtpiN9VLhWOrpt2/GWZTOTP2imYBXyFIvEhQNo
	 MOJ/raHQrucRkSVMOA6BRCusUCpSm7nXLU7dLbpAsrh5S8YlO69TYDJhy8KoLaOBLiVzv
	 ebmKQiECf6TACeLUozNpEnpaM5xsftRNSGauhAoBMsLvp6GTCGzWyo2hp8m4bRn/1282B
	 blChGvaeOPOP54JSjPbGmtTk6lM9dUQKzulOldSPPgCCmwdRcIT4i7EQpafHc9cU9dhZu
	 746FJWWsMCu8HabWSafOZO+fNkfWjfN6BLrSNDEHvkniOukcpJga13Lbta9x3wkRfWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932919;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=01GIm5TvDsiTVjytiyRwzqCLGBYeydea+t8MeeNScWs=;
	b=wz52nldBZw183CumQrD0DwxExYIIsCmfk8cQ7tlD7dtSPYQPhCQ5DUWwzOYMKeWgv9fo
	 7nLTUDxJb8SpMm0FJbz8UJL+5wYbni8WexBSNPr8c7vvgT7OUm3itV8hZaqmkSNAkM3FC
	 P/apuufkrnEQHGS5CO9LsA7u/7xg2J/bv+FAgjCQtUXp7QuQcX7h37nNE7b06VQhGD5b5
	 EMeigTYlRsKOTLkYgVYyTGmg6vISe4NoHy1pBg6gG+Q2fqfDrk1v5wMP+kARgH+VxfKVq
	 PkMxGis9iPHqRBHbVfpdV8jgAZbi4iBJgHxjbPUcSNElD1S7E8D07DRyzYkVsTsuAVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gizs60Oc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7B3606A31A;
	Tue, 22 Dec 2026 09:48:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gizs60Oc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B00561F008B3;
	Tue, 22 Dec 2026 09:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797932919;
	bh=01GIm5TvDsiTVjytiyRwzqCLGBYeydea+t8MeeNScWs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gizs60Oco8epPcA/haI+cA7JZxEp5csoO5qpEBsq+9Hg8IWwM09RLOgrATruNlUJA
	 zRV+8GVdYQJcR9eaeJ/s6LqfGnOTZrVVTBzVpxQ2lAUnp/KMYVatiz9J7CCUNI0PHz
	 +hKaeXTYKoT2vJjK1E34Nt13pSJarguk5ZmSFKQuXVLtSummp7V66XsQ4c88mvpoQY
	 mqtNIwJ1RI6GVY64G8rKbfqV/KeKXJflHyWrmVJ3UcNkVLnCgDiLs1RYeNWU5EMfrK
	 VQW4Xn7hEAU/82rgFBTRgS1ndG6KO9+2qmBgIwYx24t5fzq/a+q5vLBZaBPHgB7gWK
	 j1uWW3pduZB7A==
Date: Tue, 22 Dec 2026 10:48:37 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Devon Openheim <devopenm@proton.me>
Cc: Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Lee Jones <lee@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	Fenglin Wu <quic_fenglinw@quicinc.com>, Pavel Machek <pavel@kernel.org>
Subject: Re: [PATCH v2 4/4] arm64: dts: qcom: pmi8950: Add flash LED node
Message-ID: <20261222-vivacious-crab-of-atheism-769fd0@quoll>
References: <20261221-pmi8950-flash-led-v2-0-03eea740e2b6@proton.me>
 <20261221-pmi8950-flash-led-v2-4-03eea740e2b6@proton.me>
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
In-Reply-To: <20261221-pmi8950-flash-led-v2-4-03eea740e2b6@proton.me>


On Mon, 21 Dec 2026 12:39:42 +0100, Devon Openheim wrote:
> Add the PMI8950 2-channel SPMI flash LED controller node at 0xd300 on
> USID 3 (pmic@3), disabled by default for board devicetrees to enable
> and describe their physical LED channels.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---
>  arch/arm64/boot/dts/qcom/pmi8950.dtsi | 7 +++++++
>  1 file changed, 7 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




