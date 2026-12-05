Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796433115;
	b=YOFqEQ8G5i+OybfXI+W+4yuWIb0ydoUmXEYQh1Gcy2QgHdmQO3UdLxy3jPPdLCCdToAD
	 H5ATxKaS7ut160bJwHwZb9B4Vg/nl98aAHHDtr/V2JECQRvPrawlBTYw+ZUHuMmexuhhp
	 5GDNjAuVHMnldoosspM2jJV16omqIWgkxy/FjqNsaFrU8IJLueKaH6WFYbOw5Bf6iYHoy
	 /yKskSvDIOTYK1MCE3w7dmpiBvLmXVw9fM6ZI1BVKWDoLi74554FvqV55+WctZ+9lXu19
	 DCl6Lac100LZgPAizkKKc8mGAndSziBlMAh7X7E5a9VbjL36NlRTVv/u6ccbsgbv04Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433115;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=FwZECkeoAtZYfCaIbmbFukW/fKRFmPqDBZyouHpOHrw=;
	b=eubkhJMMnc/nw1OQRmj0I5rHVxNa+/JGS7y4lzKrOjqGuZhjej2tRlkHpTjBuk/B8SKL
	 mzJ0Iy2mjSwkr/mOz+zpSq93bx49PdpW5HqhKu9q+v8kyanhoMXztZewy3yui8rfLp1f1
	 mcJSUQluhuZpA1bIU59x5LsrA76iM5XenH2MeuYzHlTpWSAUTXIQ1Gnm4wTROs6v+eRqY
	 LL1+eOTj7n8uieQIm6VWQE+wj7RbzJG/gwwJnVrJ1n470ToYCEzewFra0V7sHv1/Nx7Bs
	 21YL5CQFWyo/DVCwbCKUNGr0dIpVm5juisi7SRzq4rjJ1o3oDw4eQt4Xa9ivTvEwQvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mToTma/M";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E199606A322
	for <linux-leds@vger.kernel.org>; Sat,  5 Dec 2026 01:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mToTma/M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF8D01F00A10;
	Sat,  5 Dec 2026 01:11:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796433115;
	bh=FwZECkeoAtZYfCaIbmbFukW/fKRFmPqDBZyouHpOHrw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mToTma/MYc9uxXTNG6sLR5Qf7Y8jqSv1R9XPc4yQdOiJtN8bjkviZaxu11TsbBqcv
	 usUGgj8TSzU7oYTDtWubeusUPMs5AOkjaIxMBuylwfvj333X3JT3lFkoIId1CjVJYn
	 smOcxBbU1tThaySeBnZjuYbz/z+BzWfSi4XYMMsAmAcVEL4ploULI/+Nz178gZCWI9
	 Nf99rkK7RA06ge9o2WPEiEarsTGVklG/DTwAFbfT2NGTnE+bk0QTtIZIpkp6sP43De
	 KPityfsLhvhDjGYKmNz2WK1p2lACYK5o5goFCK7yweV3VC2NUwJaJfHbZIPL+tjLyP
	 qyvBIngZwcDUw==
Message-ID: <sashiko-outbox-250887@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/6] backlight: aw99706: Add Awinic AW99703 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luka Panio" <lukapanio@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261205005118.884885-1-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 01:11:54 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 6-patch series:

- Patch 4: no issues found.
- Patch 1 ("dt-bindings: leds: backlight: aw99706: Use standard..."): 1
  potential issue (1 Low)
- Patch 2 ("dt-bindings: leds: backlight: Add Awinic AW99703 bac..."): 1
  potential issue (1 Low)
- Patch 3 ("backlight: aw99706: Enable the chip before reading i..."): 1
  potential issue (1 Medium)
- Patch 5 ("backlight: aw99706: Support the led-max-microamp pro..."): 2
  potential issues (2 Low)
- Patch 6 ("backlight: aw99706: Add AW99703 support"): 3 potential
  issues (3 Medium)

Detailed reviews have been sent as separate replies to patches 1-3, 5,
and 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205005118.8848=
85-1-lukapanio@gmail.com
