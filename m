Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779054;
	b=VU6MF2adju1IFx6U1qNECWiCO6ReSoyI4/c2DJuyywzfnljdA4vaOAsuLak7cT4vNI7S
	 etEeq8Eiv1laYsmSNQEhZNoZT0qA7+RiJsSVtwnUI+RAKheap8uQlE6jZlaoqbtjT04xk
	 Hn3jUdjuwdxgOx9jEpXNN+aC1whrUeiBSKJSLwdULHoc/wIrzqtYB+Q8juK2ZFMZQi+ge
	 c2IvnGKX8oVgs/GaUBQzAo5YYax1Ti6Fb4n8tMkpmMZTdt2EPI6fHM54kQdTPeYcriSLM
	 W+54Bnv0sw3z9G/FPFZSMQg2doXo8bfdM3RjjuJoCDRIVSuKE2gqcFU/AlqbIMzTvWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779054;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F67vlUruCqZ9K/VCH0VjxP96SdLT5X+1Dcek/XyNbzI=;
	b=5izpIo9x7zmxH/vIjb4yWQTvM/yKqk8sALrUQlIVX1OAa2eAOoOpO1JgXxzsUYYqJE7r
	 dyjSYObIDj3c1gq9dM/L1kYgdYdGaCEs+ZwOzcP65JFAdYW7rERReTtdBNxHjw/OCGXww
	 CqsFAkLcbzMCkIIKGug78YL58DRTOyTrWYyWKAXjf+BDy9t/WvZxUgZAJAZxg3risVYQc
	 ju/kmGKqiGgcSRp0BW29SwYSfdvKc+Z69xmZoyGcMzt3ecoS+tHD3RUyRHTJ9enGQ0DAZ
	 FLuZNFz68OToaB0bQ/FjiIhUqbAu1uIjlIshjgrvFGEAwiF1rFGg575kBNKMN0C4z9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7Yns5tv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F15606A31A;
	Sun, 20 Dec 2026 15:04:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7Yns5tv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 203CC1F000D9;
	Sun, 20 Dec 2026 15:04:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779054;
	bh=F67vlUruCqZ9K/VCH0VjxP96SdLT5X+1Dcek/XyNbzI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J7Yns5tvmqOkDsmgrpMrI2o79WnAU+E2Zq9nxdgu3C7V87Toxxgh3AaOYEm1th5iX
	 SdV3VX3lY53dDSwaKUSuch/RSoRBaAaCPAn5pgtymP2xDfEY6OfV3jKuzKnznm1fyb
	 s55AUn0SliSJ7fDqi4iQbmHtkaarNohEY4+T945Mraticp1/0n53TAIVj9HGLNv7Bn
	 yxnMixvKSGuIS76YmTnZQ1efS+eECR+Elzvm9HICy+uGupfhQbtykTBZm2r60tB5ji
	 mvIYp/3kW5agO8AdGYNdkY5wWJuIov0UPLKyYgi4DXKhvcRFcNT0gxONFEnteMZevm
	 IETkn2HMWcB7Q==
Message-ID: <sashiko-outbox-280475@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] regulator: Add Samsung S2MPB02 PMIC regulator
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: mfd@lists.linux.dev, linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261220-regulator-s2mpb02-v2-0-cc370e902cb4@gmail.com>
References: <20261220-regulator-s2mpb02-v2-0-cc370e902cb4@gmail.com>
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
Date: Sun, 20 Dec 2026 15:04:13 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("regulator: Add support for Samsung S2MPB02"): 2 potential
  issues (2 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-regulator-=
s2mpb02-v2-0-cc370e902cb4@gmail.com
