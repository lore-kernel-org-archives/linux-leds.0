Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221204;
	b=HSK+JZDzj0llJlV+O350/ZFMDdni6Zb4YMJ+oUyb177s2O5LFT9tDEPixaez2yDNHktv
	 FtVPcOD0IgrKwlt4Vbq3HtaWlglg57fA09C1H8a5J1kHgkHh88nyk5QC/hQK8FW3Sm8HN
	 lNRzvSe0bYvwK2IjfCv0UQMhffpXsBGEAYINyS6wTzuXTMlGZeK8zfSA2ZO0iOD/GuO2E
	 7ECT09gM1wyuwbXPgg3w60JUfVEBGedZYjZODS/oBrQqnoV7XMyOO3b5UydcUHQinaUtK
	 wh53x/J8eFfvK1Oz1a0IrOaQhrl+zRdgdhqe1Lfe57+BfITyPyu2r0in4sFTwxksFJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221204;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XV9sZVeYVJ5unxPTYC6KSaYyfUbdf6HT0tuyAwE5Bbc=;
	b=k7IOttKF78y9SeV8j2JshlV2YWz5qiv+UHMJpw2FJx4AnX4tC11EpwxFN26NwXRwPrph
	 DPjXbasv0gzNRsJ2P8y8FuV73tXiippKpKYn6e0OBYMuvZesZwW9HO1Y1KEPNk84YEHsg
	 E5KsqfU/LnQWgf4hLo67HwKFmu0RdoTB+Dpy3Mag+9Ah2igXsAgyr8oOnuY2ao4mIwOcy
	 DPw9bhSaRCd5p8yqBKjkJKo1Crl9A5Tl3Nk74yu861ul+6WQnQlEgGpqJxpxMI62q+3Vi
	 3qiyzFl8XKRyUpAjRBGOsaYulkBFOxknE7jc1q5b7G7mO5PTfP8izye2vE566ogjNbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIbSfKwU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA46E606A31A;
	Fri, 25 Dec 2026 17:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIbSfKwU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D67D1F000D9;
	Fri, 25 Dec 2026 17:53:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798221204;
	bh=XV9sZVeYVJ5unxPTYC6KSaYyfUbdf6HT0tuyAwE5Bbc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DIbSfKwUXQFQpTLCzfslFvaB//BNhWpEXqhYL5WhziS3AArYuzQ0ysGbseschjg3d
	 kDpJVTxmf+rqSKs3Uj4NqFG1B6xTT5chdcPheY1h3FTuFB3M70aZXEYD0/q2g0Lvwr
	 VL/qdkfzv28tuxRHO/NjbmYc4Z5KmkkmYCWXFIUwy8OiOT36wozbnzjMEkpAA6o2X5
	 sgnclSoRO3sxoJXTS77wc5HvCTgTifunv6NQHybC7CAAit5UjvtYvgIU5YYzyXj5lI
	 5a8enHda9EcfH5MY8oI82tV1a/2G6FE575lYQ8wbu4n1b//xYxw3YdTUQG101TZau/
	 qiV72qPklexQw==
Date: Fri, 25 Dec 2026 18:53:20 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: lee@kernel.org, broonie@kernel.org, krzk+dt@kernel.org, 
	robh@kernel.org, andre.draszik@linaro.org, conor+dt@kernel.org, 
	lgirdwood@gmail.com, linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	dsankouski@gmail.com
Subject: Re: [PATCH v4 1/4] mfd: sec: Skip IRQ handling during sleep without
 an IRQ chip
Message-ID: <20261225-lemon-flamingo-of-perfection-c879bd@quoll>
References: <20261221-regulator-s2mpb02-v4-0-23b95da1b2c9@gmail.com>
 <20261221-regulator-s2mpb02-v4-1-23b95da1b2c9@gmail.com>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261221-regulator-s2mpb02-v4-1-23b95da1b2c9@gmail.com>

On Mon, Dec 21, 2026 at 01:27:32PM +0000, Jiang Tianyou wrote:
> S2DOS05 was added without an IRQ chip. Its probe could succeed
> without an interrupt because the driver ignored the result of
> sec_irq_init(). The suspend and resume callbacks still operated on
> IRQ 0. Returning NULL explicitly for S2DOS05 later allowed the same
> callbacks to mask a supplied interrupt that the driver never owned.
> 
> Clear the saved IRQ number when no IRQ chip was registered and skip
> both the wake and interrupt operations in that case.
> 
> Fixes: bf231e5febcf ("mfd: sec-core: Add support for the Samsung s2dos05")
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
>  drivers/mfd/sec-common.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
>

Sashiko and my previous comment seem to be valid...

Best regards,
Krzysztof

