Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421910;
	b=GJsPYbbzxpDjz81mkoQ5ztIQfmq/9usnfIt4xPhMJxwsDoSQZsWPHo3xWCNkS+4mtzN0
	 ZBjqD10QLocZ6ZovH+Z3P+jCCgfXW6IWQjE1si/DJDIPqMQDS8aKehUE+M8kU+/Cd5GGY
	 WE77yF5ZyrBrGfz8gdKL+bTg9ar81bBY+biYiWKyRA+cN3Gzlm1LCdsvvAxpH9qsNaDOI
	 +45IXA2wZG5dx39ChS+L6cMAmpjSfGGn9CVMh0MF3afEtVWDxCqqJ0HYYRXfsBuUP0V/W
	 0zJXl4aPQUpeT+BFlcPTPH4+DYYMk/pEV93TLoWL3BUXsnHhVKdaVhpXfReP3uX0RgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421910;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=a4Y+ZN9MnuLMHWWZx7tQZ9cgsUAJto0/lWqQJYwwW4A=;
	b=QkeLg4W+JyYzTJx+s0uIUn4n2MlhSmERhnNx4oFEBnV5Ub3Kb/rzTMmiGo3oLuIAHo/y
	 qXIFCQE/BUCv13d04xY0ES/Mifd5xwi34GD3NoPtxakvKcUDNEbhYqboYNhColgZxSdBb
	 8N2LAun9Cpz97+Z15udFkbfibZHY4hWzygHx7cTZCa7uM1vCby1txIcfh59E26eheWcMi
	 +TDBS8/14LrdBaVryCdYU5A0cDMx8OytFg8+RMgZHV+5Ysv/9/wcLr6CO9JbXp/+UQkeQ
	 CpNu4TDN/Djc2i+nZVXzeEz5/pEQR7SsQt95JHrqQK9XD7amSBHCwp6grdilp6vpozg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EIGPFWvr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7586606A690
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 22:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EIGPFWvr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D7DB1F00A06;
	Fri,  4 Dec 2026 22:05:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796421910;
	bh=a4Y+ZN9MnuLMHWWZx7tQZ9cgsUAJto0/lWqQJYwwW4A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EIGPFWvrd4CIfCKd4iJKjndDGu6dAmqM77EmDkdgYAf61cymytWYWI+iqk9ev+7fR
	 HFws0fLNqjRbQBBD5OrHsvMRIyodpdlJA7jtvJbKxxg887ApsatzdzNOIKYLFsszcG
	 u63apzG7z9ICcHWRnsC+dwIhx7HnigdRFPYvQzrBiAe6le/RZhaT9OtpxvRlDNYfyt
	 BKzQrQKawOyU0pvsRp1XNlU8ou78UZQLLaLDSm0lGU4lbgbY9Ig2Chrhi5+l+/Zdec
	 BWMuNlZcyTPA7k6Z+rXuNJJT90OWaJSM2x9q6EFkp8FUWJPrtVDzZliJRIVxVpEyPG
	 BETmRxA3UJlEw==
Message-ID: <sashiko-outbox-250718@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/4] video: backlight: Backlight for Kobo Clara 2e
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Kemnade" <andreas@kemnade.info>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261204-bl-aw99703-upstr-v3-0-b98b78720ac2@kemnade.info>
References: <20261204-bl-aw99703-upstr-v3-0-b98b78720ac2@kemnade.info>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 22:05:10 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 4-patch series:

- Patch 3: no issues found.
- Patch 1 ("dt-bindings: leds: backlight: Add Awinic AW99703 bac..."): 2
  potential issues (2 Low)
- Patch 2 ("video: backlight: Add Awinic AW99703"): 5 potential issues
  (4 Medium, 1 Low)
- Patch 4 ("arm: mach-imx: enable shared gpios"): 1 potential issue (1
  Low)

Detailed reviews have been sent as separate replies to patches 1, 2, and
4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-bl-aw99703=
-upstr-v3-0-b98b78720ac2@kemnade.info
