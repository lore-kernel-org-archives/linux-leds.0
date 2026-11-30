Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043456;
	b=Q3tudCSfF578SC6kaUsCeanbumCwgXQ1y3FTtffweAhm72tNrIYHagv0YNgyIwOB4tBM
	 t1rsDGjPKd5GG9aMLUkMS8EiTi6cN7FT40SU1TE1JhocbY5vDPJjxzIBmDNrzSZPcIpVF
	 vACkSgXLyilk9MoBVE1BwHxCF480fFvpF/VUd6Nf2ucXDr30qPvyKbwO5rEIgPAjlcpVS
	 cpAt2sGAAu5zPogjemGVPK9BrpPWlzzykxGDa2xwMXaMv2Fd9eH9Y8svj17T5LpxUAses
	 DZa52Hi+oY7P5JXVd6yxauvLUG4Im+7+szpRWKyTg09QhuwVB3tsUwYVtaL+99KOU4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043456;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=oNasLpCVixuFLO6Gdc1gRNJDNY2kD57ltgGdTW1TEWM=;
	b=Xa/q1aRsGSwGtQd+G7yK+EpVExk44wc35mAPpAj+nndS2HPel6wcZ+V4ncqHoLIK8lKg
	 aNLK9AGs6KlPzMXbOVhcvz9XRkGbHbtjRGJirBhYfHmlQ/wgHhjueIbF2jEpeZPnsyk9G
	 cVbtbATeZPyUBGkbX9Zay8wNRGlGHjhYN5PGeE2tklLJyfG8cBK2Q68qC5F4hP/sjVDrl
	 A1f/tsWC0+9P9L3Y5HatkaTMRRopLekG9LFYJD8MW8P7zqS64jNg+iqfV4wEurmTK6ndq
	 6Wfv1z3ILFXbqtrmXfsCcGumqDPu9TmiLBZKPf/jDrmn0Md8+iUTJzrRngRP5GGfjyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CrCrNm67;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9327606A325
	for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 12:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CrCrNm67
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 115AC1F00925;
	Mon, 30 Nov 2026 12:57:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043456;
	bh=oNasLpCVixuFLO6Gdc1gRNJDNY2kD57ltgGdTW1TEWM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CrCrNm67lM1CQofO++4Z9RW06rmBuH6SDPqatT/lOcWLBGZvfKOtjCj9ZmKSL0ZFV
	 jBMk89JlujcDb9JY2nc3tNOTv+B4dnIgkZtIWvBstL3I1K5TAXfne9oGZX9tvn1hmH
	 Gp5+wTAhrzGSf5puWG7druZxsjmFkUVqmWske7tnJo+yKSnyFymdHFCrijIAF/gFi1
	 YkPYsWf3NudjrpNtv5eOZ3QuOC80wfg5/puSwJ/LEFa58wghh08wcF/FZwbLb4NA+Q
	 I01oSOs7lABtjLV8lcdISfohFXv1jjFdr1xA0oPlYX7BZtHx5o9TQd/K34tUSzy7sg
	 VnMaItGsh1ZaQ==
Message-ID: <sashiko-outbox-241115@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: pca995x: select REGMAP_I2C
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengpeng Hou" <hppiscas@163.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261130125333.76493-1-hppiscas@163.com>
References: <20261130125333.76493-1-hppiscas@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 12:57:35 +0000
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
- [Low] leds: pca995x: lowercase commit subject description after prefix
--

commit f591635eddf42c9438864e8ba9585cb965f37892
Author: Pengpeng Hou <hppiscas@163.com>

leds: pca995x: select REGMAP_I2C

This commit selects REGMAP_I2C for LEDS_PCA995X in Kconfig so that
devm_regmap_init_i2c() is available when building leds-pca995x.c.

> leds: pca995x: select REGMAP_I2C

[Severity: Low]
This isn't a bug, but LED subsystem commit subjects capitalize the
description after the prefix (i.e., "leds: pca995x: Select REGMAP_I2C").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130125333.7649=
3-1-hppiscas@163.com?part=3D1
