Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795874940;
	b=IcFl3Gl2qyp20uZl3hLKTetrI4+ftj/X13ZDx/ea28ZogvwoMRgxwcyGSKVaC+SVvK6o
	 PzGcIPjP5KDTe8mkNIGpuF5hVbnDmbZStP1sDHtzmsySynV3Cwj53091FpfITsyTuH476
	 9teQQJP4QntmGN5j+nTmkqGZt3whQlJsNL1nYfp6rVLdmwYwEyFwJFsgPJGdveo9hoz/G
	 LGOK2yb+GgNvXX56hXAmL3FVDEAnDJ689r7ZC9ygwsP9ib1G1UaCzrwZzrjeTgbiF+mni
	 7y3EdFBPByTvFQY6bGIgZ+MPdHKT+1qFty/Sn5so4DvHutlK4mkygTXtIoF7vuOvq0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795874940;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=C2KgSWyFn7AoxvpMCqrOCmo9+E3chqPyXpOlujxNr/Y=;
	b=s0cDtZ/v14ONUkKcQV3TvrKKIuEQEaTj9jwQBbdlDh4AeeCGTjlU4yX3v4c75MZByVJh
	 fnBghr0MqzYGwsPYRXLH84EJmV6C6/9MVAL/41beHwY0aq5rmDai7RxhMoNKyACK+UECD
	 O087XKFG1Fxkhgq6OsyFD2mPFZZoBFFi7klXhe6ComsTMjm62dUj463iyEeO7Rk5xI66x
	 pdhexdTq5qjJxt7re2/RCtbLs9Ta0qvww5YbjP67Pt0n+gljNlnIV5xpablM5bq88wB24
	 SxOq6VA0zRIwfTwXYkVk1san4/qEzdl9JOnjflZHeW8wSBIZOkXpnO7kk1iTpFg8APQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nnsAD9lC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B3E606A31C
	for <linux-leds@vger.kernel.org>; Sat, 28 Nov 2026 14:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nnsAD9lC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4F591F000C1;
	Sat, 28 Nov 2026 14:08:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795874939;
	bh=C2KgSWyFn7AoxvpMCqrOCmo9+E3chqPyXpOlujxNr/Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nnsAD9lCHpFOgk2uAVQAFvvLJNLLAJZedn2k3d0AF4EioNbn1IOakHlISFC1NhixN
	 j6bpBOyUWSbehCFEZ+r+I5Aq7rEdFXQlKuuNqdhowlm0fZPZnm/o6bjixfBjsPU/iA
	 Q2psPv6Z62X2G8kJQXXhBDtYpYTG89e52zwSfnj4Vl53cPQ6hwv5rFUT4FnqVcFVY4
	 RcrIC7d1Zq11BvWCcH3lKd/OXr3d0mPeFcIcTYDJ3wDssCxCUAoilf9IiBWOvURZjT
	 m3Kz83fvhkdnDuEPcHvk0u9ZTZOFWykeX++uVDqFTh7H5zV5AQaTu++VG3C9X657ab
	 VvtrRI+yiRiNQ==
Message-ID: <sashiko-outbox-238757@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 00/10] leds: class: Support custom sysfs groups on
 multicolor and flash LEDs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Armin Wolf" <W_Armin@gmx.de>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261128135954.186682-1-W_Armin@gmx.de>
References: <20261128135954.186682-1-W_Armin@gmx.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 14:08:59 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 10-patch series:

- Patches 1-3 and 5-10: no issues found.
- Patch 4 ("leds: class: Create "brightness_hw_changed" attribut..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128135954.1866=
82-1-W_Armin@gmx.de
