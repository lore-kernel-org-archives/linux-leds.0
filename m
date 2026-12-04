Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398204;
	b=Iqv8zQEEme3+v2Sg4RhDKu+Q7TetN1kgoPJVIPXrmBVSQH3j93Wwt9c1BOeq6tZD9/sc
	 FCuIMrsvKRjOdlu/amE1bG5md0a3StPF6UDLNwWuRddF9XP9sgVXaG86hfzo4VuYM+qim
	 kL/S7Z8WqIoNggBwTdeOmfgHP90GC7gBHCruH1BDrdAh3+GFiBu0NpCOAYV9J3KeK6DQ3
	 /EGUiEhOLGmygwA7OxPqKOK+iYgAl8Qmpb53gelV07JBxV7jCDc5KN/ha+W46daDfngZQ
	 18NKJi/FQd0OwF8P26RhGgOBt6FyJ4jPNQGtxPJHPc+Ca6owSZIswqeAC6fH5ltTquA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398204;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=UKwwhvekUOauEMBzFJ3Dz2plnkfBCKI+cCRD7shBWUw=;
	b=rY53IH4wkAb/LkIqM3tXlgfbtBCKuuZq+8u8bgczBaazltmLlseGxpTpyNKCyuIIbHBs
	 NyATf8P/D2L/E0CdmdraQpf1CLJjcjQEmZWQQeqA3BVSYh4xvlh4MKoztzVkWpTex4m1h
	 iFgcYIuhU/sPUxOl9QHoOXNEr5oPROU2hm1cwAzM8NHQP53cOkW8YDiiE+Pi2PKC9WtOb
	 ShVTKUgMps0U2nUOgj64/qCQS7q4DHmDzxONVfTEdyKi783CzR2TvxgH48YBsYQdX33D/
	 uWS63Kw+A0T2+c8+x22qyp5Vm3/6sJ47hZjWjPS5gVawV/w7W1K/wSTd2xKoAWsonPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DbFrfbXc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D16D606A33B
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 15:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DbFrfbXc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 681D01F00A0D;
	Fri,  4 Dec 2026 15:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398203;
	bh=UKwwhvekUOauEMBzFJ3Dz2plnkfBCKI+cCRD7shBWUw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DbFrfbXcZzYJ0TBr31QxIKoyi1HsAe4vyIijCqD9rU2lvPwlpXdNQAWVcT11PMBGn
	 ROXth+xCYv8+tK6kPogFiFb1uAxvk8FGZhPUPG1z7i1V4S3Olqo/njKyvrGKaqy/7O
	 KdblA0vpqvNHNe1h2Rx5Ul3vSEaJGH4tkGPu4BOjCVMduu/QGdt126ibFOrWhR7fSA
	 lht+cTZGHpixrhnMAflcH8G88RN0nRb2ELhnc3FB+yWHolU/QOVl/vUDvNGU2oSVuh
	 AmsAUJ3x3KjY0S9/ngNJ0GPZsJUmh3Go5qTBH57jveN9UQ0OJ0tj7cG9Fm+nBIapp6
	 rv9yMSUuk/mZQ==
Message-ID: <sashiko-outbox-250112@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/4] leds: rgb: lp5860: Add I2C support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peter LaDow" <pladow@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261204-add-i2c-support-for-lp5860-v6-0-08ab1f8f4039@gmail.com>
References: <20261204-add-i2c-support-for-lp5860-v6-0-08ab1f8f4039@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 15:30:02 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-add-i2c-su=
pport-for-lp5860-v6-0-08ab1f8f4039@gmail.com
