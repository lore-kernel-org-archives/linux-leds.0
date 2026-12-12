Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070338;
	b=w8kssCcYIIlCUC515FbTNpueGU9q9Q898qz1WkSMoF75cUBfmLYoflOJVs3WSmx4/Krx
	 o4WVII75R4JVNa5aXvVldvsAyjNY9lpqY5Y7mC5PXz6lSoAV2oBOxCM/8uT2xmWaGGlk5
	 xVDGoFswaXgDwd0F91v62NeXZvFCHYNXFKseNZRBAQe7XF7PBohk9zx69+RMDzYQPRNKu
	 Wo5VCyVKM4deTrHWvcvxN4ktyKf6HTzhQVvr6hiYjv9zZPrCfDMUMuBc3Q0VbUU/HGzuI
	 yjW5OYHwQrciZncu8vxg/cJs3qR3KSnzIN4d9hsFDfE7PpBbEYwvKq1/NpjYwu2yB/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070338;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a4us3NVolriaMk/b9J/sTXIwj3KfN0edZhs5tKr7Qy0=;
	b=YrPHhiId7RMPvmAKBQav79DFYf8FUOyeFT0/5K9Hhb9rz7RIJ6mDB3T3g5p8eyXI4jeP
	 2Iq9o0CAXyWvEbLl3BDDED6PO8n6Z6Q8/V3DtgCkbSmSJXEye5ZXjXvKWkEa2fo2+cjDe
	 +HV4A1ExIkK0AeNr92KyNLm3rTz24dXawHH1QrxJiLd6JRzquZwQx4AJ8J/gsUZjmGKoL
	 qF+QaN3gSfLZk9cLcwflD+DQdkOvVhmAcwexBsxsXT80b8F7ueWb0DWQKUyGKz6tKTpyi
	 i2nXHV4tUcrIk/ClQ+VtkT+HL64UZeTCKGB7HMBpY4HWL/0A4emD7ONUUouAwq6gmwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lTVK3PL7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372E0606A698
	for <linux-leds@vger.kernel.org>; Sat, 12 Dec 2026 10:12:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lTVK3PL7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E37251F01568;
	Sat, 12 Dec 2026 10:12:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797070338;
	bh=a4us3NVolriaMk/b9J/sTXIwj3KfN0edZhs5tKr7Qy0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lTVK3PL7R3Icr553FOJDgjb1omc4VvrFPreiozf4yef4gj4g9I0++uTOePt36RTmU
	 1sJQPpZ5vD6dQelXZGPjTBQHxv63FsBohGQ4rhEcZqJQVZhnlM85+xh5gvEEak4Kf1
	 dv6AMVBnrQvDC/M5huezKnmNPC6ODZM9GCJC7aAigZmS/cvzey4WNCrEYn/MLAU5Md
	 vTvwHd5GkMB0FJMsJCesvGDShZeW/E9sKOoqjjda5tSiY1ZUjmZoEKbyOJzWfL6ON5
	 rKz0TOVR+gLHdKoafcfSZv183SdDxxPYNb7IbIryXyRe81fnucEiJqtinZLcgMUvLH
	 UodJgVQe6W8Vw==
Message-ID: <sashiko-outbox-265366@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: cr0014114: Fix premature mutex destruction on
 remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingfei Cheng" <chenglingfei@foxmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <tencent_60C1F675264517B0ED7998E3B07EB8200109@qq.com>
References: <tencent_60C1F675264517B0ED7998E3B07EB8200109@qq.com>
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
Date: Sat, 12 Dec 2026 10:12:17 +0000

> cr0014114_remove() destroys priv->lock before devres unregisters the LED
> class devices.
>=20
> During unregistration, led_classdev_unregister() normally sets the
> brightness to LED_OFF and flushes the pending brightness work. The work
> item calls cr0014114_set_sync(), which attempts to acquire the already
> destroyed mutex, triggering a warning with CONFIG_DEBUG_MUTEXES enabled.
>=20
> Use devm_mutex_init() so that devres destroys the mutex after all LED
> class devices have been unregistered and before freeing the driver data.
> This also ensures proper cleanup if probe fails after registering some
> of the LEDs.
>=20
> Fixes: 9e50d5fb0d18 ("leds: add LED driver for CR0014114 board")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_60C1F675264=
517B0ED7998E3B07EB8200109@qq.com?part=3D1
