Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504783;
	b=moEt+Mm61wYfgzjIchnRDJfqsJoBKh59H20eadYKsVl6TKonw5m0SPwGW1YOkP6va1U7
	 ausZmUqUNeE+HdudHe6jkwcTqNFq9d3jIBP5ouyJGhDwOZlJiFXB8QpMZI4d3V2PdDAHF
	 8YHaVY5YWwcSe1sl3vlrASerOybBQoNfqePX4DdWGPGr/pk/OTSPM/6aBNb5xd7BtlA2w
	 oWIZc65nVqPgDqZExH5PUnijDCDs3TkTB9Msb35Y4omoQEEdo4lhnQB4FfufQN4L4ao3R
	 F9XVzg5pgq7v7NNDm+eGfcxNG7n59mOJscKuVm1z/9ezNel+9c/L6HVpvSWLvuvrjXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504783;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Csr1aiC6gLUafH0jqfKtGZmLuEPN/svSOHFPddOx6CQ=;
	b=Juak8qAZH/EcLwJlq3iFky2ek1betiD84Oq1b6SUkIX5376DSJZnvcIpBDwQpqqP2M6F
	 E1TbCxJs+XPiHwHEnM5Uxz33DsoDSvm5kZdVM3G07io7qcsWG0TXkwX6rp7An+JKEcLBj
	 8veSYBazDUhzEZBqX+rDjZnDK2UkOn08VxMPaWgtumpOAp7ZEBVZeXSdf79+cg18ZmppG
	 pI99z6Wti3flar4bRbp/Fwnwsm9usrrC5ANWCYTNASSqQDYcHtXIZka2mROcyzwd8clWF
	 wXLa76ZJRT5Co0eEdYT1kQYmWxrhSb6g0VqQDypHBlOcyjnfLV+czn1/iNtmzHOj17A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+E44aV1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C03D606A32C;
	Thu, 17 Dec 2026 10:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+E44aV1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A65791F0156E;
	Thu, 17 Dec 2026 10:53:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797504783;
	bh=Csr1aiC6gLUafH0jqfKtGZmLuEPN/svSOHFPddOx6CQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=X+E44aV1u82McpZqi2aU7sf0/t5oI2cMsS2fEOBXx6eZ1ugiDKV/AYMxVzbWE9jmG
	 0c7c1XdVL5PQ/n2oGrljvfPuiEejleQSTpaSJUdwxtgek7YLNEsrjq9qB1dLr2Ehgm
	 08dbBXLC9/6aPkCflYdGkZQUTFmPAbFPF8lh9SQeGKmormXC++9WSAerZYa/dSlI/t
	 Rzu1PeslSx0lpRJ0GEtJ+Fd+XHxLPc8dMSI1XpohaLgLANZYyRqfJmoSl5JE5yGmRu
	 qI3KN7VUlYmQ6lwxfpa/dtzCwbR0fV1dI285ZCN+gfmUJuwfb7PEP1hG1kQTonWrOe
	 uotl6ZsfNOQTA==
Date: Thu, 17 Dec 2026 10:52:58 +0000
From: Lee Jones <lee@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Pavel Machek <pavel@kernel.org>, linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Linus Walleij <linusw@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Subject: Re: [PATCH] leds: rt8515: unregister the LED before destroying its
 lock
Message-ID: <179689846745.50849.13827069054983608671@kernel.org>
References: <20261210071014.3929190-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210071014.3929190-1-yuanfuxie@stu.pku.edu.cn>

On Thu, 10 Dec 2026, Yuanfu Xie wrote:

Please review, explain or fix the Sashiko review(s).

> rt8515_remove() deletes the powerdown timer and destroys rt->lock, but
> the LED class device stays registered until the devres list of the probe
> is released after remove() has returned.  Unregistering it switches the
> LED off, which runs rt8515_led_brightness_set() on the LEDs workqueue;
> that takes rt->lock after mutex_destroy().  With CONFIG_DEBUG_MUTEXES=y
> every unbind prints
>
>   DEBUG_LOCKS_WARN_ON(lock->magic != lock)
>   WARNING: kernel/locking/mutex.c:625 at __mutex_lock
>    rt8515_led_brightness_set+0x25/0xd0 [leds_rt8515]
>    set_brightness_delayed_set_brightness+0x4b/0xa0
>
> Without CONFIG_DEBUG_MUTEXES no warning is printed for it.
>
> Until the class device is unregistered its sysfs attributes are still
> there as well; a strobe write in that time arms the powerdown timer
> again, and the structure holding the timer is freed shortly after.  The
> ordering was already pointed out in the review of the single-GPIO
> series for this driver.
>
> Unregister the LED class device first, which also drops its devres
> entry, and shut the timer down instead of only deleting it so that it
> cannot be armed again.
>
> Fixes: e1c6edcbea13 ("leds: rt8515: Add Richtek RT8515 LED driver")
> Link: https://lore.kernel.org/r/20260913025029.34B121F000FF@smtp.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested in QEMU on 7.4-rc6 (KASAN, CONFIG_DEBUG_MUTEXES=y) with the
> leds-rt8515 and led-class-flash modules built out-of-tree from the
> 7.4-rc6 source, a stub platform device whose two GPIO lines come from
> gpio-mockup, and the strobe switched on before the unbind.  Unbinding
> the driver gives the warning below in 3 of 3 boots; with this patch
> applied, the same sequence gives no warning, and the driver still
> probes and strobes as before (1 boot).  The patched modules build
> without warnings and checkpatch --strict is clean.
>
> A reproducer is available privately on request.
>
> [    4.899879] ------------[ cut here ]------------
> [    4.899881] DEBUG_LOCKS_WARN_ON(lock->magic != lock)
> [    4.899883] WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0xa5d/0x1510, CPU#1: kworker/u8:3/52
> [    4.900761] Modules linked in: leds_rt8515(O) led_class_flash(O) lc_dt(O)
> [    4.902340] Workqueue: leds set_brightness_delayed
> 	...
> [    4.906196] Call Trace:
> [    4.906305]  <TASK>
> [    4.907842]  rt8515_led_brightness_set+0x25/0xd0 [leds_rt8515]
> [    4.908093]  set_brightness_delayed_set_brightness+0x4b/0xa0
> [    4.908331]  set_brightness_delayed+0x1e6/0x220
> [    4.909083]  process_one_work+0x5a7/0xcf0
> [    4.910042]  worker_thread+0x30f/0x5b0
> [    4.910391]  kthread+0x1dc/0x220
> [    4.911530]  ret_from_fork_asm+0x1a/0x30
> ---
>  drivers/leds/flash/leds-rt8515.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/leds/flash/leds-rt8515.c b/drivers/leds/flash/leds-rt8515.c
> index 8570db842aff..54dcf9d2f0fd 100644
> --- a/drivers/leds/flash/leds-rt8515.c
> +++ b/drivers/leds/flash/leds-rt8515.c
> @@ -371,7 +371,8 @@ static void rt8515_remove(struct platform_device *pdev)
>  	struct rt8515 *rt = platform_get_drvdata(pdev);
>
>  	rt8515_v4l2_flash_release(rt);
> -	timer_delete_sync(&rt->powerdown_timer);
> +	devm_led_classdev_flash_unregister(rt->dev, &rt->fled);

If you have to explicitly call devm_led_classdev_flash_unregister() in
remove(), why use the devm_*() variant to register it in the first place?

Wouldn't it be cleaner to register the mutex and timer teardown with
devm_mutex_init() and devm_add_action_or_reset() before
devm_led_classdev_flash_register() in probe() so the devres release order
is naturally inverted?

> +	timer_shutdown_sync(&rt->powerdown_timer);
>  	mutex_destroy(&rt->lock);
>  }
>
> -- 
> 2.43.0
>

-- 
Lee Jones
