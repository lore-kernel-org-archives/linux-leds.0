Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853728;
	b=anLGJ0UpATsKsb48Rz6Sets5UvvD4P05kVy6RvfrthtrY68mrVNggzGsSNEQQW6KakO1
	 muvYfvVUy5JOdxZCzFc8NQE9Vs4GHLrIFZIn9BC2gyoH6b2m8FJ9sO2nlpetJrDWfXbcO
	 1W6DveD/b3VWinqlPTzsYivPkvrjQH91c9aaBrtQZqAgEEdhDBsNXwBPCQ2WBIo+oyq7n
	 ALliZVSCeVt0MzB0dh1UtCgkpQvyoVx2N802nB/g2gV50X4nTGv2YRimbeh/KmPr35XVl
	 lnVpCNp+/kQre+7x8+JJjHybsRpJrF9aNijnoai+8dkpZxYnDL3F9lxNRj/3hmr5umg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853728;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xYj5LopaU0FXFnnBNAY375n4csOA61tOG5iC2OZSa8Y=;
	b=nRbvr8CQAaq9ADKakxMhCq6TeeGehY5zjFmJEr6AYTUyygJJWl4WXgAnpi27/UN1GcZQ
	 j73z9r3aCR3nCeTAIxBIbJ2+VoUOjGbC18DXNpx0yI5wiULgWBHCVWsQm1Rsnzzxv9xen
	 w7hOhxu53vgBxE9UesGj8rw7gYfy7niabaReAD7SfAroOAp0Q8v1DCOH2IC6qPciloMCR
	 3xHvxo+RmoNEY0FIE0BM+UwculDx6nrUdAez7WbNv5OZpJLSBABsF5S5bNp/cIci10VoY
	 qucTAF90PcP4jm7cObVZBwXNvA0seK/mK87Zewdyx8oeAP0wAbakBUvv6OrWkNgPFvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDbw3BAr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 696C5606A31D
	for <linux-leds@vger.kernel.org>; Wed,  9 Dec 2026 22:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDbw3BAr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27CBA1F0092B;
	Wed,  9 Dec 2026 22:02:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796853728;
	bh=xYj5LopaU0FXFnnBNAY375n4csOA61tOG5iC2OZSa8Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bDbw3BArSIZ2kBXVGfwWYyItDD8AvjEiOvFXSfQqBgxSDIMt6aPeuBTFQqSLBNysu
	 TdTx1RxMPPRHpZjubSfk0P3yoLz+psZTX9pRkN/kTcRHUvWLVwMrE9OLJf0x4qXhuS
	 awybai+783f5CV0X+EN2GDMRHoVu4/s+3jC9zeB5lxmd6c58AulHk1FtHiJvvKmmPl
	 syTzY/40hE5//VrzK41/8uDpevOcnfJPJyuxQao+2v2VciUXCDvrnZMcelQDSOvcy7
	 +yHB1+Uhdi0pLHJJ2dgEBgIzPTs1QsezxK6zz7I2oEhK76jj8avOstgxFRkxTRxlUa
	 o1vkaMSYx07yQ==
Message-ID: <sashiko-outbox-259769@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: lm3530: fix unbalanced regulator disable on
 unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-leds@vger.kernel.org
Cc: lee@kernel.org
In-Reply-To: <20261209215033.1109758-1-yuanfuxie@stu.pku.edu.cn>
References: <20261209215033.1109758-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Wed, 09 Dec 2026 22:02:07 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] leds: lm3530: sleeping mutex_lock() in non-sleeping
  brightness_set callback
- [Medium] leds: lm3530: use-after-free of led_dev.dev in
  lm3530_led_disable()
- [Low] leds: lm3530: global mutex lm3530_lock instead of per-device
  mutex
- [Low] leds: lm3530: Fixes trailer cites b1e6b7068f02 instead of
  9b2da53f7627
- [Low] leds: lm3530: commit subject does not capitalize description
  after prefix
--

commit 633e3d2b7eb80df836d84c1e89b342f27c167e3b
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

> leds: lm3530: fix unbalanced regulator disable on unbind

[Severity: Low]
In the LEDs subsystem, commit subjects capitalize the description after
the prefix, e.g. "leds: lm3530: Fix unbalanced regulator disable on
unbind".

>
> lm3530_remove() calls lm3530_led_disable() before unregistering the
> LED class device.  lm3530_led_disable() reads drvdata->enable
> without holding any lock (drivers/leds/leds-lm3530.c:210) and then
> calls regulator_disable() (:213).  The brightness and mode sysfs
> attributes stay live until led_classdev_unregister() runs, so
> lm3530_brightness_set() can pass the same unlocked drvdata->enable
> check and call regulator_disable() as well.
>
> Both callers then disable the same regulator consumer, and the
> second call runs with enable_count already at zero.  Unbinding the
> driver while another CPU writes 0 to the brightness attribute
> triggers:
>
>   unbalanced disables for stub-vin
>   WARNING: drivers/regulator/core.c:3265 at _regulator_disable
>   Call Trace:
>   regulator_disable+0xa3/0x100
>   lm3530_remove+0x61/0xb0 [leds_lm3530]
>   i2c_device_remove+0x39/0xe0
>   device_release_driver_internal+0x220/0x2f0
>   unbind_store+0xb1/0xc0
>
> Fix this by unregistering the LED class device first, so no
> concurrent sysfs writer exists while lm3530_remove() disables the
> regulator, and by serializing lm3530_brightness_set() and
> mode_store() with a driver-level mutex: led_classdev_unregister()
> itself issues a synchronous LED_OFF write, which must not race
> with sysfs writers passing the unlocked enable check.
>
> Fixes: b1e6b7068f02 ("leds: add driver for LM3530 ALS")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

[Severity: Low]
Should this Fixes: tag cite 9b2da53f7627 ("drivers/leds/leds-lm3530.c:
add regulator") instead?  Commit b1e6b7068f02 ("leds: add driver for
LM3530 ALS") had no regulator support; regulator_disable() and its
ordering before led_classdev_unregister() were introduced later.

> diff --git a/drivers/leds/leds-lm3530.c b/drivers/leds/leds-lm3530.c
> index e3f25f3b626a5..1c5f47362a9c6 100644
> --- a/drivers/leds/leds-lm3530.c
> +++ b/drivers/leds/leds-lm3530.c
> @@ -141,6 +141,8 @@ static const u8 lm3530_reg[LM3530_REG_MAX] =3D {
>  	LM3530_ALS_Z4T_REG,
>  };
> =20
> +static DEFINE_MUTEX(lm3530_lock);
> +
>  static int lm3530_get_mode_from_str(const char *str)
>  {
>  	int i;

[Severity: Low]
Should lm3530_lock be a per-device struct mutex inside struct lm3530_data
initialized with devm_mutex_init() instead of a module-global mutex?  A
global lock serializes independent LM3530 instances across slow I2C
transactions and regulator_disable() sleeps.

Also, drivers/leds/leds-lm3530.c uses DEFINE_MUTEX(), mutex_lock(), and
mutex_unlock() without directly including linux/mutex.h.

> @@ -311,6 +313,7 @@ static void lm3530_brightness_set(struct led_classdev=
 *led_cdev,
>  	struct lm3530_pwm_data *pwm =3D &pdata->pwm_data;
>  	u8 max_brightness =3D led_cdev->max_brightness;
> =20
> +	mutex_lock(&lm3530_lock);
>  	switch (drvdata->mode) {
>  	case LM3530_BL_MODE_MANUAL:

[Severity: High]
Can this mutex_lock() sleep in atomic context or self-deadlock?

lm3530_probe() registers lm3530_brightness_set() as
drvdata->led_dev.brightness_set rather than brightness_set_blocking.
When brightness_set is non-NULL, led_set_brightness_nopm() invokes it
synchronously without deferring to set_brightness_work, including from
atomic callers such as led_timer_function() -> led_set_brightness_nosleep()
in softirq context and led_trigger_event() under rcu_read_lock().

Taking lm3530_lock unconditionally before switching on drvdata->mode
causes a sleeping-in-atomic-context regression in all modes (including
ALS and PWM) and can self-deadlock if a timer softirq or IRQ trigger
preempts a task already holding lm3530_lock in mode_store() or
lm3530_brightness_set().  Converting lm3530_brightness_set() to return
int and registering it as brightness_set_blocking (leaving brightness_set
NULL) avoids this.

[ ... ]

> @@ -472,8 +479,8 @@ static void lm3530_remove(struct i2c_client *client)
>  {
>  	struct lm3530_data *drvdata =3D i2c_get_clientdata(client);
> =20
> -	lm3530_led_disable(drvdata);
>  	led_classdev_unregister(&drvdata->led_dev);
> +	lm3530_led_disable(drvdata);
>  }

[Severity: Medium]
Can lm3530_led_disable() trigger a use-after-free on drvdata->led_dev.dev
here?

led_classdev_unregister() calls device_unregister(led_cdev->dev), which
frees led_dev.dev without resetting the pointer to NULL.  When
drvdata->enable is still true afterward (for example in ALS or PWM mode,
where LED_OFF does not disable the regulator) and regulator_disable()
returns an error, lm3530_led_disable() calls:

drivers/leds/leds-lm3530.c:lm3530_led_disable() {
    ...
	if (ret) {
		dev_err(drvdata->led_dev.dev, "Failed to disable vin:%d\n",
			ret);
		return;
	}
    ...
}

This passes the freed struct device to __dev_printk(), causing a
use-after-free read.  Logging with &drvdata->client->dev instead of
drvdata->led_dev.dev in lm3530_led_disable() (and lm3530_led_enable())
avoids dereferencing the unregistered LED class device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209215033.1109=
758-1-yuanfuxie@stu.pku.edu.cn?part=3D1
