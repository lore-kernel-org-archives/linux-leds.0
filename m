Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221258;
	b=qqNkNKy6Sd2qyk6c9kP9i65+pqZeU+JYaFmfxSgErm5ELad326/DiI8amfBsF4m04J9y
	 jdgwFXC/qFy+GOGEvOx0O13t3VQXnowgkuxZIz1++KTlk+sVjLc1hVP2gV0gpb0X16eWX
	 UYWaAjdWrCP1RxcTnIpow4AbmzZWxw+O4ZlUFs9MA2eobR8GZRPUT7afjb6ttuo9mAGti
	 RbJZwKesgQGoW1EwxTPQf2+YsM4L6RdquKvweK/AbgNz+seCeVxD9L9HNjnAWnaxAnCDa
	 xVof0oHO7E+NxqyFnbK7MMQ/a/BIR01ps1NRNMO+m5XDF46NVAeYNnjl84ilMrrTjaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221258;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vcX2w3FDJYnJvqb44aEItoIWjbtuqKRvRKEQ7/aEKPc=;
	b=PLXAaQABZsP4f8sxLtdFnogUqnS4IGBb0cYv74RdjEurcGp+CDFPsQpjmOOL5JoKEnM9
	 RqkMOdgkxrlE0xsRaV3NhWnU0N17zmcQ9OG/yRLPTTQYHd2VHhLByJDIXwOrIM+2VzCZ+
	 te6vsDxLhjFT9qvPWyi6JaKLdO7kuHir8ZOg4JKF5AfPLGEBuqXbUpCqRjw24lm5narTK
	 fEeMCAl3TF+SSFWLIQY8Mt5hrGRghdl2gV1mSTUJzp04v/VVL35QrOtGjMPP83Gn0KdZR
	 3YZI4PejD4Vt+xU0BKUt439PgoN7hgHuN1+2ULSQhLo3Z7E2i6VPxJFqgkziV6Zt52A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bi8M+SG1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27CA1606A32A;
	Fri, 25 Dec 2026 17:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bi8M+SG1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 548321F000DB;
	Fri, 25 Dec 2026 17:54:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798221258;
	bh=vcX2w3FDJYnJvqb44aEItoIWjbtuqKRvRKEQ7/aEKPc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bi8M+SG1wTm9OpsI+qMRRS7bYlCgJ0/yKQYgf5/kyOEH1fw9Ju8MTEX6FB1RaH+VP
	 oqdQHiL3C2AsNSr24qwb/NUCsLD0uuJNkdoHgnc8n2LliLOCfSM9Wkcfnry+Q4MM8B
	 /KJc40u1sKmVLx3C2O5Wv9bpU1NfwPdqlCJTAcvPcna76oKXAn0Lt8gqws1gqKDwln
	 Anfrw3HYeoJ9o2hqpg1YkzLcquzVn2NZ9TKaUaYp2q168fmE3QQsRxSqD+F5IIwIag
	 3Mm3r3IK2Feq/LuIjJI1UpOjHNXC93xUCKoe46BCnUahXKtPtkPKQAeBkLResVDcJ0
	 R+l4NnjZgTkkA==
Date: Fri, 25 Dec 2026 18:54:15 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: dsankouski@gmail.com, broonie@kernel.org, linux-kernel@vger.kernel.org, 
	robh@kernel.org, linux-samsung-soc@vger.kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, devicetree@vger.kernel.org, lgirdwood@gmail.com, 
	andre.draszik@linaro.org, linux-leds@vger.kernel.org, lee@kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH v4 2/4] dt-bindings: mfd: Describe Samsung S2MPB02
Message-ID: <20261225-modest-sincere-silkworm-67fe47@quoll>
References: <20261221-regulator-s2mpb02-v4-0-23b95da1b2c9@gmail.com>
 <20261221-regulator-s2mpb02-v4-2-23b95da1b2c9@gmail.com>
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
In-Reply-To: <20261221-regulator-s2mpb02-v4-2-23b95da1b2c9@gmail.com>


On Mon, 21 Dec 2026 13:27:33 +0000, Jiang Tianyou wrote:
> Describe the PMIC at its shared I2C address, including its interrupt,
> two buck regulators, the BB1 buck-boost regulator, eighteen LDOs and
> flash LED outputs.
> 
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
>  .../devicetree/bindings/mfd/samsung,s2mpb02.yaml   | 128 +++++++++++++++++++++
>  1 file changed, 128 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




