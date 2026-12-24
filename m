Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798127309;
	b=KYqt9ChqadwaUQHS2+NZxmh+8pLuF0r1xGb8qtnfSKmLR2/FLLKQ0CKe8i6eAdqJ1SpP
	 uYbDX8tRIlI0m368ZaqOt1hItw13BMIH+F/Sn3G7NFfi3r7pMHrNMHytg4CpiiEVEfVBi
	 UexK2pACt7R5FF95hjPEHxgsL9r/1PYTqR4G4Gl0ku32nfWvV+dCpqchwtdrjAJyz2vme
	 hOjWHOnN/I6uDD65Zkk0mtYyi8HjGIUpD1tpX+sE0viZxGA70pv0vXj3VF9cip0vYudeQ
	 QsoMoMtPgH+ZO7ygaplrrYlgXXfj9zSu6+D5QKnFJ2p+4PLQ4pLVE9qT1vOEfC3se1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798127309;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W8l1WJclq/dVLxIT9y98Tb8wQw/KaiCj21R6DBjGpoQ=;
	b=Ol5x9yl87DvIflDppUskU0SMFj5qnliS7vXkGFHunDSTxmJ725X9N1uo8+ecJhBPKr3Y
	 anvuozD+Cv9DqZDRgh/V6o4n/lHAHhZuaMSBAGrZYvCX6zTJSgEO4GSmSXtfmCzYo/W5F
	 pCt9MGQitR8Dk/8HKxC54dHC6XIEmnH8cAT8D0OZ5dHMZB0M/OMJKVI3S3J2HFKG+PAd/
	 Q8OsZ2BtFNhzIVqqAPMSVyNfuzcjbf0tob9fsJ2Izxz3xLee2UITMhu9nTPVAIPuZkc77
	 oaDJG02S/gRfPnrkVs+QS1s4MtiwgyOxrBXECCDDhLXevABJanMCGnmFQXZjCBXdUxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j7bq2tXh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1641606A321
	for <linux-leds@vger.kernel.org>; Thu, 24 Dec 2026 15:48:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j7bq2tXh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31D6F1F000D9;
	Thu, 24 Dec 2026 15:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798127309;
	bh=W8l1WJclq/dVLxIT9y98Tb8wQw/KaiCj21R6DBjGpoQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j7bq2tXhZWHFZv6KzF9YipHAffNBWlP+GVKuo7RGkC7w3ixos+2ilo1QmMkPuV8xH
	 I4MevbEI/FCT31CGO67jQHDdFam36mqJ6XvtReH5tbeZ3QenDZcGTI7QadzBe6ODdD
	 V/5hMu+NkQfNNJtfj5yUXSw/zit/k7auqnr1FDGC5haYqG+yMuUWTfWzuM5vN5CKP0
	 E5RRbs3G7kTEFrJ4vvpmY6YZMz4kGgmaiHKlFt6RwfgPwqB7KveXD28dzZibf2F+EM
	 G7nm3KMV7JICNwyu0tUMbwgEEmHfMjF57TKdgCz/nsDG2YDFbifv6UbtzLH5RWyl2p
	 C4IeAY6TeL3Qw==
Message-ID: <sashiko-outbox-287472@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: lp55xx: Deassert enable GPIO when chip detection
 fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261224152643.1647430-1-congnt264@gmail.com>
References: <20261224152643.1647430-1-congnt264@gmail.com>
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
Date: Thu, 24 Dec 2026 15:48:28 +0000

> lp55xx_init_device() asserts the enable GPIO and then calls
> lp55xx_detect_device() and lp55xx_post_init_device(). When
> lp55xx_post_init_device() fails, the error path calls
> lp55xx_deinit_device() to deassert the GPIO. When
> lp55xx_detect_device() fails, the code jumps over that call and probe
> fails with the enable GPIO still asserted.
>=20
> Use the same err_post_init label for the detection failure.
>=20
> Fixes: e3a700d8aae1 ("leds-lp55xx: use lp55xx common init function - dete=
ct")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224152643.1647=
430-1-congnt264@gmail.com?part=3D1
