Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156716;
	b=xZVfi3XpwNVX3hIUpZpj9GrOorg06AoMY/WituX+Evzp3IeCKsRQenOq/dpq8EP+WoTD
	 2mNtDDVszhp1EdVtMdWEQz5nbHjDSvIoUED9VzFRBIVZkbMhz4Mw5gcQfALbHC8+Baz4b
	 3wcJp5owxBMoBLDTCGQkPQPuLVnL8cWEgGgnfuSkhzGEbjy1GhFqdr9azlNKVegL2+deJ
	 KKHrCF1GN1TUDxC1QY9ogWhMdv+3788KjD2foIk7MWwIra5TYD5MKxcDmNnFnQN8CfMCw
	 iCxpjfrUGyzWVxGWWAscXUGYLm5cyEmeBZgwOMHhLwtgGzilI4wI8nnmauLKoJB3MWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=REvtXE5eowyRSpByeiahws5WxO5Vi1fdLrZ6DQs8ff0=;
	b=dEjfGe78qIkdHJ+GZMNYHKo8K9/jSrgMnKxgoKnTPqRZq/BKbRbYIwp3bKQNd2dE6uT9
	 a7Xj+VL/3VOUH3vauBkz9cbQKnMAJfrB9puHcdZUJlGuN/0xgHuhYF3FR/OIZtuTsgH1E
	 lP5eU9qkqwZuakM8+4PkSuwLDd7v7WyikGhdiLTxZdOelNb0PKQZQ5SlIo+IupJmheT1r
	 CqEC/pjnOr+Dkq8+BP0K4tlctEkluqg9CtBBE7cFYOTQsgERQS+iPQw+uajeRKNyuWWc9
	 eDrDdLIhrPhMsKvEBa/A2Q1OcT7N8PE4caNBOIs5+yGKKrfWwITrYEukC8uGpM8cguA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGgws8k8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E608606A6AD
	for <linux-leds@vger.kernel.org>; Sun, 13 Dec 2026 10:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGgws8k8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59DCF1F00936;
	Sun, 13 Dec 2026 10:11:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797156716;
	bh=REvtXE5eowyRSpByeiahws5WxO5Vi1fdLrZ6DQs8ff0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fGgws8k8q9olv87kcr2pbjw8F06wptQrxCiw3i82mbPqbbKeLwzrRx2s5b9ELMLMD
	 M9ExPFH24kaOL5RGp6Bo8xAviALZt3ipJZmjS+OPvIJCgFVsSmSX6PgyMJUgfKcaHO
	 090US854XotU+hztKep9Ujh0BytAUaX5dgSMKJ1g1miRDjUSHq2WPqO3ta8enFd2cx
	 6pLdlB2iTnkjHjkwT4iRCTVvqChjE4SKsYo0wNsiP6Az28D5OW25ZzH84vDqN/Yb74
	 VDxFHSof4BoDiabOskMskh7b6Pl4WWRVDtQ00gOCEDyGqD0S2SnZyHv297zGlMZS70
	 FiVaZff3lwUFA==
Message-ID: <sashiko-outbox-266611@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: lp50xx: Fix premature mutex destruction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingfei Cheng" <chenglingfei@foxmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <tencent_3E482430311D0BD1216C621E99B8A51F3F07@qq.com>
References: <tencent_3E482430311D0BD1216C621E99B8A51F3F07@qq.com>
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
Date: Sun, 13 Dec 2026 10:11:56 +0000

> lp50xx_remove() destroys led->lock before devres unregisters the
> multicolor LED. During unregistration, led_classdev_unregister()
> sets the brightness to LED_OFF and flushes the pending brightness
> work. The worker calls lp50xx_brightness_set(), which then locks
> the destroyed mutex. With CONFIG_DEBUG_MUTEXES enabled, this
> triggers the following warning during removal:
>=20
> DEBUG_LOCKS_WARN_ON(lock->magic !=3D lock)
> WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0x899/0x1180
> Workqueue: leds set_brightness_delayed
>  mutex_lock_nested+0x1f/0x40
>  lp50xx_brightness_set+0x5f/0x340 [leds_lp50xx]
>  set_brightness_delayed_set_brightness+0x7c/0x140
>  set_brightness_delayed+0x228/0x4c0
>  process_one_work+0xbd6/0x1040
>=20
> Initialize the mutex with devm_mutex_init() and remove
> mutex_destroy(). The managed mutex stays alive through LED
> unregistration, and devres destroys it afterwards in reverse
> registration order.
>=20
> Fixes: 242b81170fb8a4a9d84ae183a8e0b1aaf2554d89 ("leds: lp50xx: Add the L=
P50XX family of the RGB LED driver")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_3E482430311=
D0BD1216C621E99B8A51F3F07@qq.com?part=3D1
