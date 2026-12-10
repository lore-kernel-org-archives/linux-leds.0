Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887315;
	b=SaMOJrJxa3c7Hba1hN1K4ahlCnfDM9VXovnKixORpuvzpug1b9zxfqdazH3NamMLuqGV
	 fYfN3f23RFeLSdzKwKAVb66gZn2IWzQUhigeSUilQOcsQ7qv/WFgZRmCbKl7tL23/3cSW
	 eEJ1AZcOHveLcsKpTn1DGAGsJlraKY5ghP5W2DliChkJ+kAk3YDcZd5yTy2T3BnzW/eFv
	 2EubX3+1S0RPUeosrUstPtE2uKkA1iY3DEkqMMIciRcYjSTEX2SBKVttddXQWkifo1pdi
	 SwMWTVR0rvTNEmtNxZsVknlSW78eL7p/WpRvjlCMYxJgyMbcAQhayQS/unYiEahjuyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887315;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y4IWgX2XUTetQGMZQmhM3ofLt8hr0MxJ5wUY5a14FNM=;
	b=gMmqjGtrVCjg4Eol1PafhI27UcpWulUnVripNtc+vKwZ6vHVjAlw1q8wDpq/2VsCZ/EH
	 HD95qi6xwSj7vSjDAFwp2u7JHqHOp+HclUbpVjWV8F0DKcOtvtGhOUqo821Mf5LLilifx
	 GmtV+udEh6kcVS0xHefWuI6vmFiFBKpLsnVJk/cMyuhvtfm0MiDdEg1rqgwT7hv5CXjfR
	 MQri/jxG3MR9tvXV5LlWcTfGRt/8+VOHnhCI3gwJYh8aWwXKSmuhTpc/sBUBLA7fdcbKF
	 dmpD8ihGpLjVWcCFEh0xcPNcpCGLs6lbjZJBfD+lzsAjdhNdsohq6NjIBh/4U2IoDyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFUotvxL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B67606A31A
	for <linux-leds@vger.kernel.org>; Thu, 10 Dec 2026 07:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFUotvxL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6196F1F0092B;
	Thu, 10 Dec 2026 07:21:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796887315;
	bh=Y4IWgX2XUTetQGMZQmhM3ofLt8hr0MxJ5wUY5a14FNM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TFUotvxL1tckGq030XJw0ogkltVr4L5ZV2ne7WKqLZIvBqFZjHu7UlvZZBmtB6hnJ
	 SYQ4R9ewMuiVBKMjoh46U75aSpBRxOPZhwHbRvOCu24l1tYzc74K/1v16c6rD4ktZE
	 XGZ5fRmI0LT2FNqUjLORF/HBKs7A6zXuONHO3N9z7chb4IbE3lKoCyoP5thax3vq9y
	 2eDv4Xpomc0c6rM6WqODdAPxiREOec90Bu4g6QzYPrPB3PjSWrMDdNQekAMJTIagGY
	 oILB0dSEPUaeeQM+Phbe47BFEHIHsgYD48VVMzcCq3qe32AB3dG4HxM8gSx/sw7+vw
	 2ZV/qFP6XTAdQ==
Message-ID: <sashiko-outbox-260396@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: rt8515: unregister the LED before destroying its
 lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-leds@vger.kernel.org
Cc: lee@kernel.org
In-Reply-To: <20261210071014.3929190-1-yuanfuxie@stu.pku.edu.cn>
References: <20261210071014.3929190-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Thu, 10 Dec 2026 07:21:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] leds: rt8515: rt8515_remove() shuts down timer without
  turning off LED
- [Low] leds: rt8515: lowercase subject description violates LEDs
  convention
--

commit ade8b02a3d1c38797b7e9f14bdd782a72f87ecf6
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

leds: rt8515: unregister the LED before destroying its lock

This commit reorders rt8515_remove() to unregister the flash LED class devi=
ce
before shutting down the powerdown timer and destroying rt->lock.

Link: https://lore.kernel.org/r/20260913025029.34B121F000FF@smtp.kernel.org

> leds: rt8515: unregister the LED before destroying its lock

[Severity: Low]
The LEDs subsystem convention capitalizes the description after the prefix
("leds: rt8515: Unregister the LED before destroying its lock").

> diff --git a/drivers/leds/flash/leds-rt8515.c b/drivers/leds/flash/leds-r=
t8515.c
> index 8570db842aff5..54dcf9d2f0fdb 100644
> --- a/drivers/leds/flash/leds-rt8515.c
> +++ b/drivers/leds/flash/leds-rt8515.c
> @@ -371,7 +371,8 @@ static void rt8515_remove(struct platform_device *pde=
v)
>  	struct rt8515 *rt =3D platform_get_drvdata(pdev);
> =20
>  	rt8515_v4l2_flash_release(rt);
> -	timer_delete_sync(&rt->powerdown_timer);
> +	devm_led_classdev_flash_unregister(rt->dev, &rt->fled);
> +	timer_shutdown_sync(&rt->powerdown_timer);
>  	mutex_destroy(&rt->lock);
>  }

[Severity: Medium]
Can timer_shutdown_sync() cancel an active flash strobe timeout while leavi=
ng
rt->enable_flash asserted?

Inside led_classdev_unregister(), led_set_brightness(led_cdev, LED_OFF) and
flush_work() run before device_unregister() removes the sysfs attributes, a=
nd
led_sysfs_disable() is not called.  A concurrent write to flash_strobe can
re-enable the flash in that window:

CPU0                                CPU1
rt8515_remove()
  led_classdev_unregister()
    led_set_brightness(..., LED_OFF)
    flush_work(...)
                                    flash_strobe_store()
                                      rt8515_led_flash_strobe_set()
                                        asserts rt->enable_flash
                                        mod_timer(&rt->powerdown_timer)
    device_unregister()
  timer_shutdown_sync()  <-- timeout cancelled, flash GPIO stays high

Devres GPIO release via gpiod_free_commit() does not drive output lines low,
so the high-current flash LED can remain energized indefinitely after unbin=
d,
risking overheating or hardware damage.  Calling rt8515_gpio_led_off(rt) af=
ter
timer_shutdown_sync(&rt->powerdown_timer) would ensure both GPIOs are turned
off.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210071014.3929=
190-1-yuanfuxie@stu.pku.edu.cn?part=3D1
