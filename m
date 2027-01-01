Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792183;
	b=ScmSPdnx5hv+nwRYsEzI3uRjn6UDl03LLRW3AinN8lljN0qEwcsGVzcNTUznNfHtwLXa
	 Q+NrvDkSCz/NiDLlruO9cCE8reKh0v+Ef1yzRd0Xto+t7GJIOZmWNY+bXvsEuR8bY1cuP
	 ZVtiQ6u4vLl4gJKYqIcTujz3/pNr1NNwUQ61Z8J2CpGgNTp6BoDa/plHPf2JvGnScHqtD
	 eaBymfQRgQTx5Vc59CC2m5Iz9YDlJvR0fKHrdBikgLuJ8Arg/7AuoC/VMVV89jXRw6JfB
	 Ee70V6I3iJC+WtbBpEhS7FgV6/z5mmaA6iLwH2UVBpHHHRRy01aT+F6mnlsJkB0kH7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792183;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/0vT0ZYRp/k1cVqUxZtDr7xq87vMRdPH5wz4fOvUyuQ=;
	b=D/sesuMAmUCGaGthnP3Bam7l5dxRhZlLCl79YdJCiTd3yf5iPhcJl5ehSmXrxTjYG8E5
	 1v1ztVuixdNwlyn5qyEdXSyGyks2H6SjD30v3r9EZ3bpAf9ezo1X19hXgb8wfPTBnn/AM
	 ICBYJ9CS+8Y5ZrJmHWq7SI18+rfkPhZ7alY01rFUC56kBvYzQ6jTg3dmcA3ovkAKpJ0aq
	 jBpAZ8bd1OXrbtjJ91K2i2sRYzTk3BaJxj6vL6cqm1/WgD0/33Ytiz7BlJVhRN/a9+NUI
	 P9vHYTp+U3BA7N94+1rm3Uk7R5eixiK/Szrwh518Bhxq7THjBihsDLd8qxJVrgkChCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QBenkZfi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C683C606A683
	for <linux-leds@vger.kernel.org>; Fri,  1 Jan 2027 08:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QBenkZfi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 806271F000C4;
	Fri,  1 Jan 2027 08:29:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798792183;
	bh=/0vT0ZYRp/k1cVqUxZtDr7xq87vMRdPH5wz4fOvUyuQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QBenkZfibKd51MQUouPa4KaZ+Jf30dnv8ncBIg4C4xUaV3Ofu6yHpHHNImYTUucy/
	 b9ziRzgBsIxLfzHc4hoClwb2iMQhqbzLq5xzF3oesQdgddYHntOsw8vT/nUgzuqDXg
	 NzvO6w0/8AjpDMdAU7uYoqkP+NnaK4YcPuZuWw1exc+uPgoRkJ7oYqc+oh9vFoDf5a
	 RPP7DsofGuguLkMFe+klRoNWGwUgXMnAwC0jeeGN2sawaxH45tB1z1fBrRz/PLHc2r
	 d79U1qL6XnBkBjbk+2GSbGMDgb06Q0q4eHVkgDtbgoYUHYaO8jH6Z/ssjhSmnSyX6v
	 3bwLSJh4/gvqA==
Message-ID: <sashiko-outbox-294580@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: as3668: use blocking brightness callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20270101074557.366-1-liu1298662399@gmail.com>
References: <20270101074557.366-1-liu1298662399@gmail.com>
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
Date: Fri, 01 Jan 2027 08:29:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] leds: as3668: lowercase description in commit subject
--

commit d7943e5a66e95ad7d7aefadb6940f89531636f6a
Author: Jiawen Liu <liu1298662399@gmail.com>

leds: as3668: use blocking brightness callback

This commit switches the AS3668 LED driver from brightness_set to
brightness_set_blocking so I2C register updates run in a sleepable context
and return I2C errors to callers.

> leds: as3668: use blocking brightness callback

[Severity: Low]
The LEDs subsystem convention capitalizes the first word after the prefix in
commit subjects ("leds: as3668: Use blocking brightness callback").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074557.366-=
1-liu1298662399@gmail.com?part=3D1
