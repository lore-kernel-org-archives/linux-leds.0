Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331204;
	b=wykGoURGdruWWYJ5jjyPn/78rhV47THQMaXQRRbk7JYaXwczDvn6Hfcqync28+gi8Tdo
	 J5OHaCl0pCCfQcos3c3K8YeOFSgzy+H9vsY5Bjxgi+4LmgKNeAsj6EL5ntHkE/LeZ688v
	 m+v9UMQGyctdjcqQqLlW+RP8t3MmIS8H/keLSdi8Q91EiEr1ILku0bCvO9D6gCCP5eQGv
	 wTvE0JDkqdd9TcQ9GPNS5ySJcRtU0h8rZ7NDLXS/K5NANVR3A6KLgmAcyczMEbxVyc/Y4
	 pmht9mSsstOXMaf7EZjClTOXNlayaJost885hqifKUIM9hMekWBUlstG5bzhstqSJlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331204;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ni4zTwC1xNaVO6X0EndElGBqUJtOEJ6JB5n2EtwrLV0=;
	b=bF1Vz5Ij/1Ri1i3k+ztYtfZDnUCitKZ3RbaQRFSkzgUzAlW8d7WRUNWSWCF9Ex9WpaQX
	 YSiL5tYdGTnqUsJT+CGXTQZjPgkgydfp5+Fvp3aBB4EJQhizVdwsiDaob1BgIrjUWMQWT
	 jw96Vjm8/Dn8pCRO8slyL2liHMmJAe7B1Stwpu+Z74FuttHFqwQbB1YBvLlvQN0AViftm
	 rhWqur1CsC2YYECOQI5+cyaAN0hUxIaPRLYtnbxM+4N4RzeB+wkNdUP1JI1+5ufvpuABj
	 5M/Ijzj/3uOPtCR2v2+2Kklsu8EYs9qbqczgMS221bzT1KSEdfgKMqXSFiAlymXFIvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RB05Lbwi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCEC606A321
	for <linux-leds@vger.kernel.org>; Tue, 15 Dec 2026 10:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RB05Lbwi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 683661F00936;
	Tue, 15 Dec 2026 10:40:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331204;
	bh=Ni4zTwC1xNaVO6X0EndElGBqUJtOEJ6JB5n2EtwrLV0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RB05Lbwi7peZlmRb/w4t70ATwcTZQJwszQR4EqDxaILAsh73r6wLykZ0i6fxqqf+w
	 fzZaHTK8CpHKe1+z+GF1gmqfYSeZC0XGjVE2Whuy2XJ+jz+jp4tHXNA0MpTq4xt0Uh
	 fub0DVIV/FgKf0BrMErmO0JsP+Pn/32LcLT2Zn/WTpRJgDWaahwCwiB/r+1UKt4MYq
	 RKwCMVH0nBBN2gz21SVrN/tALpAUdhGoYvkgRd+I+povX/ndmhhbDAnjrBXHLGnPro
	 Me3rWynN+Qth6a2c8hHa52X106rM4fLA388udgv8UP7UZZAlidPJZ85M1MMN62/NaC
	 w4eMlJ+olmaiw==
Message-ID: <sashiko-outbox-270395@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] leds: lp55xx: Use gpiod_set_value_cansleep() in
 deinit function
Reply-To: sashiko-reviews@lists.linux.dev
To: "Francesco Lavra" <flavra@baylibre.com>, linux-leds@vger.kernel.org
Cc: lee@kernel.org
In-Reply-To: <20261215103029.1884905-1-flavra@baylibre.com>
References: <20261215103029.1884905-1-flavra@baylibre.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 10:40:04 +0000

> Commit 7c977019c53e ("leds: lp55xx: Use gpiod_set_value_cansleep()")
> changed the lp55xx_init_device() function to avoid WARNs during LP55xx
> initialization when the enable pin is connected to a GPIO chip which can
> sleep (e.g. a GPIO expander). Likewise, the lp55xx_deinit_device() functi=
on
> should be changed to avoid a WARN during LP55xx deinitialization.
>=20
> Fixes: 30dae2f98612 ("leds: lp55xx: handle enable pin in driver")
> Signed-off-by: Francesco Lavra <flavra@baylibre.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215103029.1884=
905-1-flavra@baylibre.com?part=3D1
