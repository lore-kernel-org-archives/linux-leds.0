Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421306;
	b=PqsMX4j77MrhK51vMeHRm/j1AsfjcxfkrLHkKxrKnYmSJONhJTSE2D9NtdLhz2P5Gf9W
	 b9u7blGimnVKe87O2qf10G8q2YARjxqG/GKOo/xse4hEaLRI1hsA5LcsOmwcCiicfVWfv
	 4HKTdFRsh+2C4U+B4gAhSvLqS/C6EcV0x1rmcCIX+WSiVjo7KE5vlWS6P8LDnKDDfFbOy
	 6/IGjF8BP2yO1VX4GBxPx9eaFQHLeAisld2VQp00pMWdwFX9j/aDxVQIctEefP12qK17q
	 QxWlchlywFxRDs+f2PufjimpH5xmyHPPJjxpOrxf3v6dFCiIB5Q6RkObXRQM/4JG1lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421306;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=eR9zXn96/dIabfyFXYvvT8HG6BqPMsMwjJcigeiEjIY=;
	b=K1wpqHQvTcLlu6K91j6na3ok7BVZM/HiEzg84qNFrHngKcY6YuQnGYvvdxZmBMII5tff
	 KihKYZLgYl+XSVu5q4uzWY60KvMTDUNHCXlQNATQR5XQ4ST/jV0EAum3ca+oy8Y8q3PnN
	 M904jCGpERu95QwSXlLtnf1ncLQKs9CuMmbhq16ngUM996P3fMjmO48s+DaDDiCtA3WkO
	 l2hqyLNynU+5J3KEbSKo7XrcNg8mBqyhHR8vq/kAtb5aGs++bjfZnyClMLc3xZt/F41Y4
	 yrcLa3q1R0rGNN+0iPBsZhaWR5PmrZXDg5x9iYqOJZcrGkep33s+vOsIbKAtFF4XZkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SQ/r6u13";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20469606A322;
	Fri,  4 Dec 2026 21:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQ/r6u13
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 724571F00936;
	Fri,  4 Dec 2026 21:55:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796421305;
	bh=eR9zXn96/dIabfyFXYvvT8HG6BqPMsMwjJcigeiEjIY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SQ/r6u13Fdfri6u/nd/hsKbdyyEQed2WM3OXT8NLqNFzKnhrYbsC6K9Vz+xPZVsGW
	 g/VTBTWVdCaPBKILYZaHyoZNwp7gug8ZAkj03yVqEBCOpdnlfczt+FloMeCzOCO2Ly
	 LBHeFp7shrnQPVysWWwh7Qr+FW+qFcWhy+Tl1BzJewkKP0CZKvF+NjPT5AR4cS3lJy
	 bscKq7fy2O/RowVrk1alwXfu2p5Cjq49aHqpjHBnGJ42D6fCVgWlW8y2PmKJIoPU33
	 nGRZbvsC09WTGRa50UlSMzc2fmjJ4cVVPqsVP3btfrZ/OIxs0od83C7R3N9isIiJt/
	 kMtfRMjhVi6gQ==
Message-ID: <sashiko-outbox-250711@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] arm: mach-imx: enable shared gpios
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Kemnade" <andreas@kemnade.info>
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org, lee@kernel.org
In-Reply-To: <20261204-bl-aw99703-upstr-v3-4-b98b78720ac2@kemnade.info>
References: <20261204-bl-aw99703-upstr-v3-0-b98b78720ac2@kemnade.info>
 <20261204-bl-aw99703-upstr-v3-4-b98b78720ac2@kemnade.info>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 21:55:05 +0000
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
- [Low] ARM: imx: Kconfig select HAVE_SHARED_GPIOS uses spaces and
  breaks sorting
--

commit e5a71f1f9ef86044b7dfd070df26f58e89b1325d
Author: Andreas Kemnade <andreas@kemnade.info>

arm: mach-imx: enable shared gpios

This commit selects HAVE_SHARED_GPIOS under ARCH_MXC to support the shared
backlight enable GPIO on the Kobo Clara 2e.

> diff --git a/arch/arm/mach-imx/Kconfig b/arch/arm/mach-imx/Kconfig
> index 3f0521c652cb0..67b1e9e4dd743 100644
> --- a/arch/arm/mach-imx/Kconfig
> +++ b/arch/arm/mach-imx/Kconfig
> @@ -10,6 +10,7 @@ menuconfig ARCH_MXC
>  	select PM_OPP if PM
>  	select SOC_BUS
>  	select SRAM
> +        select HAVE_SHARED_GPIOS

[Severity: Low]
This line is indented with spaces instead of a tab, and appending it after
select SRAM breaks the alphabetical ordering of the select list in
ARCH_MXC.  Should it be tab-indented and placed between select GPIOLIB and
select PINCTRL?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-bl-aw99703=
-upstr-v3-0-b98b78720ac2@kemnade.info?part=3D4
