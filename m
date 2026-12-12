Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057210;
	b=r1FahgZFJTG39clhC9ErxwmHqEBAWGHKBq1HI+4+nwCsX8LQp81xpvf5zSTB7dRI+VTu
	 y1uxV9xtNObA5sKoMcqTVwV1d6gb+/KGwYDECkM8FtXeR2byCBb8J2+7sgnDvFhEhZj/F
	 JwiodbDUEjGXLNUeZw3x1qmuEGJ8DmuHrqyi6Sy+t52V6lv+zgwXbCHXsTv12KmIWd9t7
	 zFbpCSIkfjWtZeSxRb456wgbVbblAXjI2oIeLnvxGZy5QM9FEG6d7SS3ordWF8mFSgRmP
	 SCvTJRekO1zxBRsRlGBVo0nlug6bS/prV2SgVy1JjyGN28yLqyG0VWM6zSq6lU0o0iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057210;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n0zQpTGH5lELGz/w7e+aw5pu4Z6KNOzaxNlRXLMCkVI=;
	b=tkr7CcKfUq9w5YCybxGO4VB9AgaaOrp5Ng0RutKpzwc9LNQfk49Cqj2tlY2GDNUoUaEw
	 LH1ym2b0q73HeJa8kDEHUAYpi3T494NjmMMlU8UDKmmn5zoL8ZF06xJbA8Vh2oulRKRrc
	 V0E2W4JxMJjoFprT7KBCYNuXvMjf4jT+qFYxGUAzYw3leZoxDhUf1mRsiRCxjehSpC/Tl
	 qo73BjV+xWbrtVMj/meIjQkBBZjn002XEf9U926ibnfXAsGsNR4jPPVT8ZW5IKIqoGTGN
	 sUtV+aZGZ5j1NtMmLyOTJnncgNZbZfhHnxlxOJR6Z5vISFYDWAVuGCXfRkKVZQMAkiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JmIVGbvY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44840606A31A
	for <linux-leds@vger.kernel.org>; Sat, 12 Dec 2026 06:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JmIVGbvY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B67261F01562;
	Sat, 12 Dec 2026 06:33:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797057209;
	bh=n0zQpTGH5lELGz/w7e+aw5pu4Z6KNOzaxNlRXLMCkVI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JmIVGbvYNOGuR8xgq396b3lqzfd3nDc7u67IFe8DqTG6rujjrIJnI0GNX1rEm4QmK
	 NyLP61NcPSSltnzw/YNY6si1OjF6mHIIugpk/D1ELkTWTiMftuoFB/WwFklFdR1OVr
	 k3Q8OPC8lkVHAQqPNLjXe4DPFWZNpzUy6oR6/T2nY6AWfhobRKI+Loajoex9kjny1/
	 VSMwU86z9kKlX4x7m7eKKaohxLWZ330LSw9zY4lbsCZQY1PU69c8yOEMj1pmx6+6wW
	 raBBtAvVeAzRau5VZJcicJd15oscpFWNXQiHGP5sldSS7uvV7rqGlBR0T+M2Ddq/IF
	 s5F7BwdTs7EvQ==
Message-ID: <sashiko-outbox-265125@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: lm3692x: Fix premature mutex destruction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingfei Cheng" <chenglingfei@foxmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <tencent_D502D8153CDB718C3F6490AD607C3A13A208@qq.com>
References: <tencent_D502D8153CDB718C3F6490AD607C3A13A208@qq.com>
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
Date: Sat, 12 Dec 2026 06:33:29 +0000

> lm3692x_remove() destroys led->lock before devres unregisters the LED
> class device. To turn off the LED, led_classdev_unregister() sets the
> brightness to LED_OFF and flushes the brightness work. The worker calls
> lm3692x_brightness_set(), which tries to lock the destroyed mutex. With
> CONFIG_DEBUG_MUTEXES enabled, this triggers a warning in __mutex_lock().
>=20
> Use devm_mutex_init() before registering the LED class device. Since
> devres releases resources in reverse order, the mutex remains valid
> until unregistration completes.
>=20
> Fixes: 9699cb6bbef2 ("leds: lm3692x: Introduce LM3692x dual string driver=
")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_D502D8153CD=
B718C3F6490AD607C3A13A208@qq.com?part=3D1
