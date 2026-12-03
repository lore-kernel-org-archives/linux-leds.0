Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321210;
	b=jGitDyl8Kakxol75mjHOl/AW0OiDxR8BPIQfJ6LGWI+z1BF/JZ6+SuHIkhYSkeoo1dsf
	 fp75OWE1sn/RdwpYt1uUd7i7Y+uUeHJniQsleQ6OTTrc45aNYWrxDCTNKgvL4cOwHQkG6
	 3XKyv8+JvWkw0mgb7ozg4c6rnWYtaFryOKwA7CMrac62FfowAHchizVdd9H050D6xp2mY
	 rFaWnrkeqFQLnqnEkEqYL97w6wNiZdmAzFF2cZyvLI680CxWoG2PgYGF17N259JPLlhGQ
	 9P4Kv/x1QQm53wbWXy+eAu/dU7phEr+WMVfcJZCf0AZocvTsJ+FOGMS4zE2G859bd1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321210;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=5xW23v0PyjULHbuwNikH4tLrd7i09FZYISBRHa94brQ=;
	b=IPmFNnFHNezGsNR1MBPblyFkA1YK/UXPgTnUgLga9HO6yB1dHAxuJM8NAOvBOQZcp/aG
	 5q8/rvoguUnz5WdZpWVKKQMaZrVNGgjSsAFPQPtAIdPM9c8UjCTcTjpcDYPIMzlSXBaqI
	 jXLoXX4yRHVYqv6ViI0MOgddNV2xoJlex+yu2ssgXRaaNWvacbWZI0eB04frTcfOkCjFU
	 S6OhE2rf8OzG5toNjPx7bfhqxUAIgxNjJ+cPEIUl9fWHow6dpsAzA/h6YJtIR5ktW5ysT
	 EvDxGei11egGKXdtq4OpVrw3XoHRimqGlgg5+GZaeco+16ajLw8+TqZz4Vdc2HT0tZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LxEOUQC6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B16606A32D
	for <linux-leds@vger.kernel.org>; Thu,  3 Dec 2026 18:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LxEOUQC6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E78C61F00896;
	Thu,  3 Dec 2026 18:06:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796321210;
	bh=5xW23v0PyjULHbuwNikH4tLrd7i09FZYISBRHa94brQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LxEOUQC6ghDXxSCmIuIIw3t/m4KFoprmV5OPSS89WEvLIDZw98/BoHHVccn373M1W
	 Ta537M599MS+Gi7ja8jxn+iMBomLOaEx6AFoOk5OBBBvH5612xIp7POAZIo5U3FG3s
	 sSpHrFYNhBdsKhoBN9fOly1FM3tghF7Fqc/hC63y8PY0oMpZL+FMDNYDHt9Ot7HAxL
	 rf7s63pIJhGd3ygdIDebKsDXugJivMiYnL1cEJYSxmqA0/qmq0oO0g8lc6Ew0U7wb9
	 TWVYhrIiXWzQZtBkdRfnGJ4QxtY7VvPCIYqvqiXVyOo5s3KJS9fT7GpSdb1jJMYQYl
	 OI1Z8m25rDr7w==
Message-ID: <sashiko-outbox-248337@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/1] leds: mlxcpld: Unify the close of the comment
 block
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>, linux-leds@vger.kernel.org
Cc: lee@kernel.org
In-Reply-To: <20261203165958.1734292-1-andriy.shevchenko@linux.intel.com>
References: <20261203165958.1734292-1-andriy.shevchenko@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 18:06:49 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

> Unify the close of the comment block by indenting it as it's done
> in more than 5500 other cases in the kernel.
>=20
> Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203165958.1734=
292-1-andriy.shevchenko@linux.intel.com?part=3D1
