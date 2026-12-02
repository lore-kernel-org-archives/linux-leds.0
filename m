Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231004;
	b=NJi/eLLD9QcjhkTr1EO3F1nx+It4QpOVhF8oMfrvHk74udgTabTomfejoDMSaKyrkDsQ
	 gO8upwzHgMVg1ZecJ8J3QGiKI8sYXedhN6u1+Dp8G51BxnfwuJewvePXzhRpDc9t6ygme
	 ZVgFGsb3psd3nyxTrji6N+br7bo1lXedTIHI/IUJzU3Vhcrnohyl4s29C/qJncBGAUot+
	 /a6t3XbTpa5s8YKPKRLp6ckbHf+Jox5am1E1CZdDQJq3nKNoqeShzbsvOURmMFYSuFEHV
	 nVRgpy6EtGqNZeFh2sU7GifYkJSCX4EfWgzsDrCewPzY2Kx0nMRjQ7TFbBjiBKrIbWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231004;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=bgQzVq7Ur5l48wivOfD5AzRmXSGkywgM3xeoqAPpCfE=;
	b=W40YxnEmK0my9X01nP3FKEKTRmmqh4rr4H5a0genuAN5BXh16CIKS61XMmwfYujCGE1n
	 G9rungJcNgR48r1RT/v9uIDeNk71XwZeX483WedUkDqamjVaGKpW63P4VrxsxsR1QYaL6
	 uv48sWQ8q/3I1GT839sY0fOfYBvvp7mfC3UbAmG9Famv4dsL66eG7SELcVOUoor7go2ik
	 ZnN6hoEHXsgZDLPmfOQBTRk1cH6jCt8bopGy/fKebIS5JjIXdbTryOlW+pNoN64l5doSl
	 0gXZaQvwiLMMsTLHNVOyuqlUgQ5dUuTyZTkI7nX6+gBzuIvB6+cS/RSBKELPpwTc7PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bqf6uJkD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F71606A31A
	for <linux-leds@vger.kernel.org>; Wed,  2 Dec 2026 17:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bqf6uJkD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 427041F0092B;
	Wed,  2 Dec 2026 17:03:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796231003;
	bh=bgQzVq7Ur5l48wivOfD5AzRmXSGkywgM3xeoqAPpCfE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bqf6uJkDaAMHwi/6yNw8Ghpk2TxdYHj+THSmkfOCMidv8ykHXia8xH+6eTgyKDVRv
	 IgF0m1Wt+dVPyCAsvI2OTx3ULxplM0H+YwYjSCXlao/c13njv4uzhMpvq5+vkBQuHc
	 +sVZ36eOCMFVfoKWNJfyIL4CPzcxz6LDO2NBtSH2xh+YXJcekVcuJGCFhBONPPqAqN
	 vd0RG9nY518Ks//YKyhUCPNs00BIWcdZQp/DOGF0TdNpD6vxnpXZ3OcpfkeDs9ei1R
	 a/hlGBLTV4QT2MemOPKWTjjisxkKEpm7a6Iyq7794w994RXfCb/knZkyFLWa94c4K+
	 JmySpMNyd+z6Q==
Message-ID: <sashiko-outbox-246283@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] PMI632 flash/torch support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261202-topic-pmi632_flash-v1-0-b4a092729377@oss.qualcomm.com>
References: <20261202-topic-pmi632_flash-v1-0-b4a092729377@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 17:03:22 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-topic-pmi6=
32_flash-v1-0-b4a092729377@oss.qualcomm.com
