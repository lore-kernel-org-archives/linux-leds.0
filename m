Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426426;
	b=pO17o7n6oufcPJ6ZV13veGSG5rmBSEK3+J+OX1ULkeuO+LQTVDYc+3yfTCnmYUPW0Ha3
	 lS+4/mSOqhhu2h7H+J1XarTsTWQB63cku2wt+VenAtKKEAj5trkeyEeYBFgBGqflLWqHk
	 VRHYgi6h7h7wHreDT0NpbfLHuQy7fmJjDqvaVYLYqQDrlNSFYzbr5x1cMowYNYydYUaRn
	 33TpjmRyVM5nXjna1KaOANYHRaQYxQD39onPaysW1QAs2DTByiurKXlg5+ZCfDAHSGXQi
	 let2HcufVnnnAoAQr/KmA0nNSDxCFv5jNOQT6x7uCtp7I2DcCLv/FQNyh/E1l9mW9MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426426;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=o3dZwPRzwaPDv7SGgxYenTR+FjlmPzqs19KshfSjyH4=;
	b=cFEhfTWqwHehWJnvBHTOdEN8j128e1w2O5sFKhLyuEp80pEzGZLF8oUWe9qb1T2t7Mkk
	 kLnow91nwRiGv7v4jKElU0bYMePs2GDsDQiR0T9qh2oJfPASAO6YMcEmwlT2cUFU6pcEa
	 khEGOitw8OKC4WfRJqvYScJgg3Jhr9IXuPBjjlLSky/aBu2wc8lZqmukdAROHQi78tJR3
	 cMimq1a2wRKaoPIor1QXbXp+z78malq/kaoQYjQExZQDh+uh6iQWJyyo5Ue5SZN0lY+UT
	 djDllJjI8eL0K5amKDnIj6Z9JnEiLixAtzHawRIocu9muQJxxa8EK2awiydr1OkSwog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GRyCt5Df;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB7F606A31D;
	Wed, 16 Dec 2026 13:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GRyCt5Df
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 596BD1F00936;
	Wed, 16 Dec 2026 13:07:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426426;
	bh=o3dZwPRzwaPDv7SGgxYenTR+FjlmPzqs19KshfSjyH4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GRyCt5Df5qW2btLkaeDHwB0fSYfL7X6S5cdz1rXKiAHKeCgR47RXzYwzrb1wo2NJi
	 WVuuZwq7JxQMK0NxxdwM6XNFlsFPzyKmzF7JZwuYX5VH70UsHzCtvt7jjZUFKD8NMW
	 UYKqRlGGOsqz1VX0S2g7rUXAL9jYWZnbQr74hO7EUVddWjiFIRqi/LkaCnK4MHGkTb
	 8cSONUcC03kPuXaWm8wL7I1gx9vFBM+sxQutPj/A88EhaW0VPLjYNmWIBpRr+5+hWC
	 XcwSh7xsMjTmRYyKBzxWhGH8LfRqUSzuu8bJT3pMfwBLHyNIkjR1uBvogFps9q0GBj
	 61mR7qSJrUbpw==
Date: Wed, 16 Dec 2026 13:07:01 +0000
From: Lee Jones <lee@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Pavel Machek <pavel@kernel.org>, linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shreshtha Kumar Sahu <shreshthakumar.sahu@stericsson.com>
Subject: Re: [PATCH] leds: lm3530: fix unbalanced regulator disable on unbind
Message-ID: <179689847868.50849.1445317618552919100@kernel.org>
References: <20261209215033.1109758-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261209215033.1109758-1-yuanfuxie@stu.pku.edu.cn>

On Thu, 10 Dec 2026, Yuanfu Xie wrote:

Please review, explain or fix the Sashiko review(s).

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
> ---
> Tested on Linux 7.4-rc6 (commit 292ac9b693fa) with KASAN, lockdep
> and DEBUG_* options enabled.  leds-lm3530 was built out-of-tree
> from the unmodified driver source; a stub module supplies the i2c
> client and platform_data that probe() needs plus a fake "vin"
> regulator whose disable operation sleeps 500 ms to widen the
> unlocked window; the stub only provides the environment and does
> not call any of the driver's paths.  The reproducer writes to the
> brightness attribute on one CPU while unbinding the driver on
> another.  With the unmodified module the warning appeared in three
> of the unpatched runs, once in two of them and twice in the third:
>
> [   14.933642] ------------[ cut here ]------------
> [   14.933649] unbalanced disables for stub-vin
> [   14.933654] WARNING: drivers/regulator/core.c:3265 at _regulator_disable+0x14e/0x2c0, CPU#0: sh/97
> 	...
> [   14.952021] Call Trace:
> [   14.952682]  regulator_disable+0xa3/0x100
> [   14.955959]  lm3530_remove+0x61/0xb0 [leds_lm3530]
> [   14.956601]  i2c_device_remove+0x39/0xe0
> [   14.957150]  device_release_driver_internal+0x220/0x2f0
> [   14.957870]  unbind_store+0xb1/0xc0
>
>
> With the patched module, running the same test script unchanged,
> the warning did not appear; the brightness hammer loop completed
> and the driver unbound normally.  The patched module builds, and
> scripts/checkpatch.pl --strict reports no errors or warnings.
>
> A reproducer is available privately on request.
> ---
>  drivers/leds/leds-lm3530.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/leds/leds-lm3530.c b/drivers/leds/leds-lm3530.c
> index e3f25f3b626a..1c5f47362a9c 100644
> --- a/drivers/leds/leds-lm3530.c
> +++ b/drivers/leds/leds-lm3530.c
> @@ -141,6 +141,8 @@ static const u8 lm3530_reg[LM3530_REG_MAX] = {
>  	LM3530_ALS_Z4T_REG,
>  };
>
> +static DEFINE_MUTEX(lm3530_lock);

Why a global lock rather than a per-device mutex in 'struct lm3530_data'?

Also, please address the issues raised by the automated review (sleeping
lock in the non-blocking '.brightness_set' callback and the
use-after-free of 'led_dev.dev' when lm3530_led_disable() runs after
led_classdev_unregister()).

> +
>  static int lm3530_get_mode_from_str(const char *str)
>  {
>  	int i;
> @@ -311,6 +313,7 @@ static void lm3530_brightness_set(struct led_classdev *led_cdev,
>  	struct lm3530_pwm_data *pwm = &pdata->pwm_data;
>  	u8 max_brightness = led_cdev->max_brightness;
>
> +	mutex_lock(&lm3530_lock);
>  	switch (drvdata->mode) {
>  	case LM3530_BL_MODE_MANUAL:
>
> @@ -344,6 +347,7 @@ static void lm3530_brightness_set(struct led_classdev *led_cdev,
>  	default:
>  		break;
>  	}
> +	mutex_unlock(&lm3530_lock);
>  }
>
>  static ssize_t mode_show(struct device *dev,
> @@ -383,6 +387,7 @@ static ssize_t mode_store(struct device *dev, struct device_attribute
>  		return mode;
>  	}
>
> +	mutex_lock(&lm3530_lock);
>  	drvdata->mode = mode;
>
>  	/* set pwm to low if unnecessary */
> @@ -392,8 +397,10 @@ static ssize_t mode_store(struct device *dev, struct device_attribute
>  	err = lm3530_init_registers(drvdata);
>  	if (err) {
>  		dev_err(dev, "Setting %s Mode failed :%d\n", buf, err);
> +		mutex_unlock(&lm3530_lock);
>  		return err;
>  	}
> +	mutex_unlock(&lm3530_lock);
>
>  	return sizeof(drvdata->mode);
>  }
> @@ -472,8 +479,8 @@ static void lm3530_remove(struct i2c_client *client)
>  {
>  	struct lm3530_data *drvdata = i2c_get_clientdata(client);
>
> -	lm3530_led_disable(drvdata);
>  	led_classdev_unregister(&drvdata->led_dev);
> +	lm3530_led_disable(drvdata);
>  }
>
>  static const struct i2c_device_id lm3530_id[] = {
> -- 
> 2.43.0
>

-- 
Lee Jones
