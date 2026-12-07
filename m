Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663367;
	b=1Wgxns91L8Q3uJZ3WZaibyXIcUKX9XIKgvJLa7AeNzOLBgMuNw8sW1/Hn4x9th1ug4TF
	 NOWGqpUHjcLpKmOaKB7Re0VManPHZA82wDx1hcteuiQ1V1cK5aeEyu0fFf2pk7+YZlKeh
	 1FfEpEDe31smGB4UrvPOgDuQ8PmHxKSGGPziblKaylYP+TATiRB2BhlYdHSJ8spun1z3g
	 4VfGS8ZqAbjKAlaCVH9fXMFmj7upkxGXgqP2UTQR7yk5zrdsAWD/31C8ANQLHGVYnlya0
	 N8xCnMkqMoBKHvQ61JuDyRObitNzCU6eb6pAMIOLHt2BcnR0kNCjN/vT3acZT5Fnkhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663367;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OwS6rUNlqWNgl2usFVgtNbDM8qQSAYQ3FzgcOprad6o=;
	b=j5TYjK5Shy2E/fflsheeMwQgFva0lzKtFxi+BiMwsVaBVMEe/GMcqLBBZbL1EFSS6PSR
	 bLRgjZJWDHV678GOeZAPESPg1/3imMYaYajWP4a/lrkKodXTRNB+x04QnwCYeTv6l3Mzv
	 kSChiTE6Dz/SyzFYZz85iaoBgGZOkoEg8kTfOYj88FKrUufxfDUswdleIW8ihAsiV/l2j
	 twfdl8dklAmuzgfpGuUDD4AMP1dEcsvAkdCVbFWhfaW6gkVxJ5zYl6A480FXpjgEbDsiX
	 tuME9ljY9L9lTQr+pEr6eswhIZeidVQuPDu4mzlInQ9p/aSILvepFaL/a5t1y0D9HTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzFLLKeS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3CFA606A681;
	Mon,  7 Dec 2026 17:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzFLLKeS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 347E01F00936;
	Mon,  7 Dec 2026 17:09:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663366;
	bh=OwS6rUNlqWNgl2usFVgtNbDM8qQSAYQ3FzgcOprad6o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PzFLLKeS2BEoyOWlB0mvGkb7cl9mRTUxSccDoxkqZ1n3OG5f2GDmhA4Meu8DeEqr4
	 hpY30H4QgEsyFnl1okfZhTsmG588Qky2qksaJR+b3H3ZU2qxExHvmrH/BEgK6nWMu3
	 KJ20O6siyfeT4x8+tfVBKYcYkALPEuakB6OwBZ1trEcQwvSkOGwYfscnmpocFUMSCB
	 EM7otKuNIcgqP3Vz66qqCJnr8tJm8SktVrrO2u0Ci9PPxqYraGWmhGCHntYT6XkEAm
	 rwwug2a/ppyUc4BDZZDbSdZDNL1EGZBs3DXvCz21F/X4yrPZhQYkgJf+Rbfftq3ZIU
	 5MT4Nv5rHVuwg==
Date: Mon, 7 Dec 2026 11:09:24 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Abel Vesa <abelvesa@kernel.org>, Pavel Machek <pavel@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Luke Macken <luke@phorex.org>, devicetree@vger.kernel.org,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Bjorn Andersson <andersson@kernel.org>, linux-leds@vger.kernel.org,
	Lee Jones <lee@kernel.org>
Subject: Re: [PATCH v2 1/3] dt-bindings: leds: qcom-lpg: add qcom,pmk8850-pwm
 compatible
Message-ID: <179666336423.1016435.2189053692927975369.robh@kernel.org>
References: <20261125195226.1563577-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261125195226.1563577-2-srinivas.kandagatla@oss.qualcomm.com>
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
In-Reply-To: <20261125195226.1563577-2-srinivas.kandagatla@oss.qualcomm.com>


On Wed, 25 Nov 2026 19:52:24 +0000, Srinivas Kandagatla wrote:
> The PMK8850 sleep-clock PMIC on Snapdragon X2 Elite (Mahua) exposes
> the same two-channel LPG/PWM block as PMK8550 and reuses the same
> programming model, so list it with qcom,pmk8550-pwm as a fallback
> compatible.
> 
> Used on the Lenovo ThinkPad T14s Gen 7 to drive the eDP backlight
> (EDP_BL/PWMR_BV_PS).
> 
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/leds/leds-qcom-lpg.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

