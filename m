Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043268;
	b=AXXbVjV3XBYxiNXrqp89R11G0uLxjTyi6xaDvwO6P65Oo+nfrpDu/5/2bv8/Y8eYaTY3
	 oWbvbGrLeZs7qpw56jnQ0KZzvtLH9ikIYay9QdYM3AhrpRSRtY/ZtDCdpzLZc9haw7m4m
	 Wyq1QYJLz+yM0nbdNsqp3IoCAEDrCJmWA6Y5lHwudJ3A5w68DSJzGt2pF6FdziUNAmeW2
	 4XWsNSQGzKRnGulgqHsbIsGhZDa7sggBf2imJ58dVU/B3n2Hs5d2ZDMF1Ts0u7q5GasdM
	 4Smj2ostKJ49FjOrEfC6/22sZBPJFViLVsFJUMpnf25UNeO1dYlbL/qYS1iaBVFLLgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043268;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=OC5L3uIAmrSOlYDBmitID5dEHQO2ZA+vaUd+TpXN0rQ=;
	b=wekMGvuh4CVhZcPfIwDhP8btbSZaT1yqM5so/HiNZ59pd64ocBQpUBmzWWb7rRQI2DSQ
	 8XEtI6QRYTpcEGKVKNocw0ngWOXqEiXAOieab7wm++2JhAgCenAsd7TgNm52f4gytmGBo
	 CdIEL3YXJnUjAcQEfwjNRa2B2oP9VuBE9Yw2CpG/RCqv4NyVZy57JfqDxsddgcZltIrwK
	 VS0v/1f3BkSLmOcElpFDKAGT4Uo9LK1rdgOEQlHTsnCo6M6V1y9e1jbuY4MDrOU7kkWGY
	 brNNxNGdF8+VR+CScp3DLSy+fCJK58hHhi0R4AmbRMcpRSgnO4g/WwVJcaA+84bJeIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6EYLcaA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA6D0606A31C
	for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 12:54:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6EYLcaA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF2D71F0089B;
	Mon, 30 Nov 2026 12:54:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043268;
	bh=OC5L3uIAmrSOlYDBmitID5dEHQO2ZA+vaUd+TpXN0rQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K6EYLcaA8f8DKy2YPEjIRdamq1d0UDfhgSZh834GfpZHsreQeK3twhONYUFA1Xsrz
	 2EPCnCEHGFdNmfGEFOGXMkDWXEAPeLY22Ci+uZH0tSPjq75ac+qmgzsNs4t5GO9sAi
	 qVJAVfctoZvV+k8NZLmD0bpiexrapO34MeZx28n1orrUdu4UDSOqAcK3ml7NaLtypm
	 ETg9iMwiQp6uOC+utwXQF9tjfaESFLOaCKrQB08fyGpycDcsO/H+K5zluda3fMSsml
	 p2Kl4WqvU83uEF5s8SqHqTmd8szSrI4Zk+hVF1l430MybSyEWBsg5hkUAM0HjD5JHa
	 vl2SVQhSrg0nw==
Message-ID: <sashiko-outbox-241108@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: lm3697: select REGMAP_I2C
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengpeng Hou" <hppiscas@163.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261130125120.76022-1-hppiscas@163.com>
References: <20261130125120.76022-1-hppiscas@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 12:54:27 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] leds: lm3697: uncapitalized commit subject description after
  prefix
--

commit 31993a7d871a574b8547286e3665ae839dac32f5
Author: Pengpeng Hou <hppiscas@163.com>

leds: lm3697: select REGMAP_I2C

This commit selects REGMAP_I2C for LEDS_LM3697 in Kconfig so the I2C
regmap backend used by leds-lm3697.c is always built when the driver is
enabled.

> leds: lm3697: select REGMAP_I2C

[Severity: Low]
This isn't a bug, but LEDs subsystem commit subjects capitalize the
description after the prefix ("leds: lm3697: Select REGMAP_I2C").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130125120.7602=
2-1-hppiscas@163.com?part=3D1
