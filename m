Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797063116;
	b=kNA7+HBp4UoBe/KvhCNozvBYQIdeMjOrTqNVyKCJvbQa3i1fGuJnYJeU1+Gg0SmfzV/j
	 CO7bS5GFfdRxaqL+sYkaaBOUQhg2ovcbqeanr3ZKRpwaNa+cGtvBl7wbPIwEssi7K7rBD
	 xiItn18j6JbqxNSGTvNkSU7LrT6ZWNJ/ILHyPpZJKzuHxhrEMD0AXOZGXRvkfUOA5GAJi
	 g3AsvqJ1KWJj0l3G2ieW1Js7S6WRpa4F1SlKYG4KIcTMPenqKnUrEYy1XpqrRuuD7uJWs
	 0MAXlJqU/HJRmD1io3CgKd9ti7nGt+66W33AufEqLG96WgnsfM+48wv4vJsUkzCYohw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063116;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=svzXqTAtajEWfp9NwZyghZPBusx98Z8lDsRKONTkq+E=;
	b=foafGJ5NasrlUEtax0QXhhtIpW/7z/UjeXezv+FIOFJSQdlsLBXptWdUiZASwfAl2Rai
	 xneOWOJzbDVUmI03/EPNUqw83g54FUeojrmnnw6mK7kGsUz9B6O0rx31VGLsnsCaAXg0n
	 FA174vrzRtod7kfkLxzQitmxOEXNs3hqpz1tzAueugYS/dlCEKTlgyxLiUeUOqk0j6OzO
	 L4AybKxleqg7EEqwEG9lOeoRzJyClpA17DIUyaZYmyGKuHwxCrxSHfNDvGn3BpAwHliaa
	 y3P5JfshkRVks8/l5Qr+SvikYR00MJwL+1c/vURWOHlkyGg7h04e8EjjSgxYPCEv/Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NduXiI6V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF29606A31A
	for <linux-leds@vger.kernel.org>; Sat, 12 Dec 2026 08:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NduXiI6V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 106121F00936;
	Sat, 12 Dec 2026 08:11:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797063116;
	bh=svzXqTAtajEWfp9NwZyghZPBusx98Z8lDsRKONTkq+E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NduXiI6VmZ50hyJ2o3lT9S2ReCpYLpt1gyxMXrfVl74uWBqwbvxIlt8Ow0OqcJ3+7
	 ETt9CNMJ5cp3VvwJHRUr1fg8DjQJZ2iZvmsCYSN/Zy4oBwVee0BR/VApLSZALt6hrB
	 ePKGCPemEYxJkkI8LlLA8MnBDX1DuTSIdu9lnHt7PokpOAbDqtYV0Y3apQiDlqfuV3
	 eclNAyHQzx/jiQ8lpuGsm5oio0KsUq6j2D5PDIYdA3NWRkDftwHsvvxRx7pdfP+NU/
	 opp/JdpCdTS/+vgrzupDLwjMMe7LS1IZqY1AA3H9/OoXeSX8NkQi3gFXZPUr0Jz2G4
	 qltNr4VA4S1Lg==
Message-ID: <sashiko-outbox-265196@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: mt6323: Fix premature mutex destruction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingfei Cheng" <chenglingfei@foxmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <tencent_DFF68241E854891A603FF240C4E1FD10400A@qq.com>
References: <tencent_DFF68241E854891A603FF240C4E1FD10400A@qq.com>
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
Date: Sat, 12 Dec 2026 08:11:55 +0000

> mt6323_led_remove() destroys leds->lock before devres unregisters the
> LED class devices. During unregistration, led_classdev_unregister()
> can queue a brightness update to turn off the LED. The worker calls
> mt6323_led_set_brightness(), which tries to acquire the destroyed
> mutex and triggers a warning when CONFIG_DEBUG_MUTEXES is enabled.
>=20
>   DEBUG_LOCKS_WARN_ON(lock->magic !=3D lock)
>   WARNING: kernel/locking/mutex.c:625 at __mutex_lock
>   Workqueue: leds set_brightness_delayed
>   Call Trace:
>    mutex_lock_nested
>    mt6323_led_set_brightness
>    set_brightness_delayed_set_brightness
>    set_brightness_delayed
>    process_one_work
>    worker_thread
>=20
> Use devm_mutex_init() before registering the LED class devices so
> that the mutex remains valid until all LEDs have been unregistered
> and their pending brightness work has been flushed. This also ensures
> proper cleanup on probe failure.
>=20
> Fixes: 216ec6cc4c19 ("leds: Add LED support for MT6323 PMIC")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_DFF68241E85=
4891A603FF240C4E1FD10400A@qq.com?part=3D1
