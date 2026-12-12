Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053104;
	b=0BrszgEXk7FD4Bk7pNs3bgB/ssRqm8s6ZtSdF5pttaM8ax7eM0oWSCnyW5DhBWkv+YZg
	 yt3ovASTOQK3eVzu5ets+H5nbqCb7BLdspS/9+y5+AQwuJqNaMzF6BUhCCD9HV5ttpphq
	 UVN6Z19GP8mN5lXonoSJA7qlkFxEPacfYRfusknCbZtjwga5jYRyaVMntV2x5wBStmmK0
	 ZqHIUPsuvL/3/V2kKFhVsZyIDymD6zyAxptub8y8LWGfHTQAXN5gEclBQZc18VB68zL6R
	 hQSh4S9mDnx+a3F9Fg02jD+Cqto6uTcgghYfCPn6e9h+Hnu763f60CMBGQ/Kkg4sVzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053104;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FnxRbsCFxbX+LPYwru0JYSarme+QTi1VhUFrV6jlYgE=;
	b=t+N2pygc09P9EFvLd7ecJjEmk/KTZkZkDuAW6KD/PgFsJbhPXTNZNFSAV4cIN6gjgLMf
	 4cfrm4guxkJx5H9gOTBF2DXiH5qAX6021Ff+OY5kbN7is+TAkT0kJLKbf34sffPSaRfej
	 YnFTECX4RkEf89hVbGbkIuJXyeDri3Ocx7vKKCsHPFguv4UXdAekJVKVoYtbWpfgzWUhk
	 RoyKXt41IEk88+8AfIxPw3y+qhNeTc1f0Q5TjkSpm4qfThDFTRCAFwwHO/7bdirvqAjxv
	 ulo/5sqZ0KfIjKCOtdiSa0nnAt1TK+VF3NJsXcq39Kckg6cC+2HLzDDzzSr58fOLWNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UadbTtn/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB68606A31D
	for <linux-leds@vger.kernel.org>; Sat, 12 Dec 2026 05:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UadbTtn/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FA7F1F01562;
	Sat, 12 Dec 2026 05:25:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797053103;
	bh=FnxRbsCFxbX+LPYwru0JYSarme+QTi1VhUFrV6jlYgE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UadbTtn/CjqmwNYzaql+yuUjUOXYY7v3WP0+GcvPaEI955U4Z5jqy7TFiidHS7qzV
	 nheX9T0YwSKth9YnQPhyeJt8qHoq9JhbaxVZViEd+ue+dyVfZYLzC/6pHFPi1P9I8y
	 MRdtwq0Nmq4HTGfklkNxJ+rAeIqrkCN2g4o3EzldsPoJy5S1gewv09Kn7lfdwq9cau
	 /Nt7v0peSUYLoHLMNM1vJnFmjLyTmVfkSSxw8DBNOKjnqsnsAIkE9bVE5kib//sHpV
	 7RXEgZu2sUQ0MYLdvZuansvJP40xOxGo1VlqM3RfghG0G9ZImydv+DwFnnkhV/zpbi
	 m542X4Pj3WvKQ==
Message-ID: <sashiko-outbox-265070@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: lm3697: Use devm_mutex_init() to avoid premature
 mutex destruction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingfei Cheng" <chenglingfei@foxmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <tencent_5C7EF620F9C1A874D444B3B04B7932E30409@qq.com>
References: <tencent_5C7EF620F9C1A874D444B3B04B7932E30409@qq.com>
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
Date: Sat, 12 Dec 2026 05:25:03 +0000

> lm3697_remove() destroys led->lock before devres unregisters the
> LED class devices. During unregistration, led_classdev_unregister()
> sets the brightness to LED_OFF and flushes the pending brightness
> work. This can cause lm3697_brightness_set() to acquire an already
> destroyed mutex, triggering a warning with CONFIG_DEBUG_MUTEXES
> enabled.
>=20
> Use devm_mutex_init() so that the mutex is destroyed after the LED
> class devices have been unregistered.
>=20
> Fixes: 5c1d824cda9f ("leds: lm3697: Introduce the lm3697 driver")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_5C7EF620F9C=
1A874D444B3B04B7932E30409@qq.com?part=3D1
