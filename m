Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043344;
	b=ckx9lF1o9/QHaUjpxzdfhVjjBPgfHKGv6VAkFAN2Qlc45ntwFlh5JxUNAkB4seWzHyDe
	 CtEhVt/4COSbQPGCeXKX9+7dfMLZa28DWvu2MLbqrN69zaADXCkopeAu+Vq8uSqDT+4cf
	 FnqYk4FPDi3hsYSIGiezQaSxc6UEWapuK/e+Wh8PkUx7a6jMEzSfpOMr/+lsRhxYFznqe
	 Lmfe3L08ZwuQQTCvK7i7x6dp0kS2oOC/GkWmb5b4e09Uy2hjvEhsiR7hoV7TurddeIGK/
	 KKFhrN2+g5Uw/QJdr6Uuy6Ff5U9DiuhFM+MESmM7FreEP8F/sxIbLWlsCZZTeey3UQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043344;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=UeQqM1tY6YJp20QXEPmbiQDBbq8Iahc9/Blbniw4HNo=;
	b=JxozLVDjuwFEQ+Uhc5tJCNaW4GSsSaLYuhoElWRGmYvLBhS9JpKP9qIeGT4hiIm9I/4H
	 LluWlplWEAdHIE5CP+reJhUk7DOSfGM7hCUe6eCyhNaNHDGASPmWsHEnPN+7tmAeDbQXb
	 XxjrqB8cS4dJq41AzMa6JRzPTM1ODuSx2OtoxtzF/ydsfWeGG7f3iFBj4L+NwNx4/RUtm
	 vCFHlsxHQn1IQ4xN5zBgy7NoS13P2BEQzHQv/ZFXfgpi2G6srxpprmGygIIb5+0w1C3ba
	 Lr4elXQ8QPvaUhiTIr2x1N7M98zM8XPN44NCiCGzCosrhkTJjvoUdaUlOueh4l8RyKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQfwVwrb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B641C606A31C
	for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 12:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQfwVwrb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 285501F00897;
	Mon, 30 Nov 2026 12:55:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043344;
	bh=UeQqM1tY6YJp20QXEPmbiQDBbq8Iahc9/Blbniw4HNo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mQfwVwrb81ylXIldchu3BT02Y0U1r9PGbT66H9axGgA42q3Z3CuvoBrug9sa+ivZk
	 fBL+vMrAzawmaTRrUQBocua/ZmEDbZaMp+r0FzFZ8T0jdM09kBbtT/CDmeJBaFQH2w
	 zNxmQpdshtNGmnM83R+zH8xrDTtawbNayAM+k1r9jA0KC8MlZd9LWM7vdKDygTz77Y
	 jNaom8D6LC3j2O5SDUIA1eCPbUBBeue+LkoB9fCRmH5BXDv9k4DwiYNKmNcmLvq9JC
	 iYGmc+5e0pKKXAzmmjMT+7A7QHNJ/YcSrG5EtKvCelfy+cvgnUY9wqn9vOBnY1k1Kg
	 5gDx3ptiah1EA==
Message-ID: <sashiko-outbox-241113@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: lp5860: select REGMAP_SPI for the SPI interface
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengpeng Hou" <hppiscas@163.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261130125221.76259-1-hppiscas@163.com>
References: <20261130125221.76259-1-hppiscas@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 12:55:43 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

> leds-lp5860-spi.c initializes an SPI regmap using
> devm_regmap_init_spi(), but LEDS_LP5860_SPI does not select
> REGMAP_SPI. The driver can therefore be enabled without the required
> register-transport implementation and fail to build.
>=20
> Select REGMAP_SPI so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
>=20
> The issue was found by our static-analysis tool and manually reviewed.
>=20
> Fixes: f0a66563aa2d ("leds: Add support for TI LP5860 LED driver chip")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130125221.7625=
9-1-hppiscas@163.com?part=3D1
