Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152583;
	b=Sskrxu0gulvYiX18ArLwSVFHALkDbAajF1UtUJvM3NnMNncTiYScT9Ma/SjYScGmbCxR
	 3ta5xTJlusF1Z0ZmDjt9fsu9x5oVqcin1fwaidcsfFHAagJe5QQe5qh/o/XvsKdnLUVAU
	 s7Zs7m5kmuKIylJxoYuCLYK3IKyzJPbNeiHefCSlPbjG6XdoepzcOALU7pJVgtTX+Y01k
	 cCixhUGHWbJ+aHZTTl8NIGw5EOFd/s3H9J4dpNG4Smdx14m2ZR9PspawqfP/CG7V5doIp
	 Y7ML0UNVHkfMtzOMifONZCJE0u1QFWnK2CTmzdzvpXjAmrRPxFu2rb6OziKkRRZi5/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152583;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mBswxf4Vq0Q70Eqzp37qsKMNIeVsnWZxdyQDaMSaRvs=;
	b=dOL6BJYA0aDonktbfpgvvR3Tvqv08CLmERlY3/vK5TpTO7m8ElRAhFIrnAZLEatjwDmQ
	 b5zBaYykfkPyId+slRYsPFEeTJs45waCYAoHuElH0hnFs9Lj15qh2qwzAxdkAbeWaHTFN
	 hc79gr9iBwvXBEPwCPj6aDk/we4dsKZs9waQXW5FO/z0A9cmPH05tUWJa/3XBv8unuTJo
	 IVLNaaerqmGIRxcfjUiXfZ3qtxesurqyRqX3Dp91qh4wEHWXXfsA2/52gGAiZuknOajh6
	 JE6pduFzWlwpx8Cz8J3/ZwDoCdnKSrQykZh7WuKM3c+VHvj2bMam2UOu0n38zbrTX1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZumyYsce;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80397606A31D;
	Sun, 13 Dec 2026 09:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZumyYsce
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E3461F01562;
	Sun, 13 Dec 2026 09:03:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797152583;
	bh=mBswxf4Vq0Q70Eqzp37qsKMNIeVsnWZxdyQDaMSaRvs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZumyYsceHgqowqwj1PSP3rMnvdE7rcM3DEtBY+mDEWP0ObtfWhcMisx7RI+I+8L3F
	 UlqqW5LgU06BHVS2N8+hMI4VjBTAT/KsjnJoZG0lEffiInTM8toXImvn7OQ3zkQHta
	 3AtQ9f4DjnBN7h8ps98wQVjUbJ8n6zr+eLGmt1qs06UOJiQYeP2Y7+yx5iRox5vhSd
	 AfWUDtuykLNdA0K2+Ponpwq8cvi80b+/K5tnw7xj/xZIvJcN7nbxnMQ9Wjgpkwp5Qa
	 JvYTHVEnctK0Tu1TRvTyaqIZegvi/JEJW6s+vid5D/S8WIkr78pftl07vY15Em/LfV
	 4KFCloem681xQ==
Message-ID: <sashiko-outbox-266517@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/6] leds: flash: Add Awinic AW36515
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261213-aries-camera-v1-2-88d84cb310dc@yahoo.com>
References: <20261213-aries-camera-v1-0-88d84cb310dc@yahoo.com>
 <20261213-aries-camera-v1-2-88d84cb310dc@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:03:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] leds: aw36515: DT max-brightness overrides led-max-microamp
  and overflows reg
- [Medium] leds: aw36515: aw36515_shutdown() powers off HWEN without
  suspending LEDs
--

commit d2c2cd4f54c08c349888a842560dc857ded6c979
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

leds: flash: Add Awinic AW36515

This commit adds a driver for the Awinic AW36515 dual flash and torch LED
controller, registering both outputs as flash LED class devices and as V4L2
flash sub-devices when V4L2 flash support is enabled.

> diff --git a/drivers/leds/flash/leds-aw36515.c b/drivers/leds/flash/leds-=
aw36515.c
> new file mode 100644
> index 0000000000000..6990e5d50983d
> --- /dev/null
> +++ b/drivers/leds/flash/leds-aw36515.c
> @@ -0,0 +1,392 @@

[ ... ]

> +	cdev->max_brightness =3D torch_code + 1;
> +	cdev->brightness_set_blocking =3D aw36515_torch_set;
> +	cdev->brightness_get =3D aw36515_torch_get;
> +	cdev->flags =3D LED_DEV_CAP_FLASH | LED_CORE_SUSPENDRESUME;
> +	flash->brightness =3D (struct led_flash_setting) {
> +		.min =3D AW36515_FLASH_MIN_UA, .max =3D flash_ua,
> +		.step =3D AW36515_FLASH_STEP_UA, .val =3D flash_ua,
> +	};
> +	flash->timeout =3D (struct led_flash_setting) {
> +		.min =3D AW36515_TIMEOUT_STEP_US, .max =3D timeout_us,
> +		.step =3D AW36515_TIMEOUT_STEP_US, .val =3D AW36515_TIMEOUT_STEP_US,
> +	};
> +	flash->ops =3D &aw36515_flash_ops;
> +
> +	ret =3D devm_led_classdev_flash_register_ext(dev, flash, &init_data);
> +	if (ret)
> +		return ret;
> +
> +	strscpy(config.dev_name, dev_name(cdev->dev));
> +	torch_ua =3D AW36515_TORCH_MIN_UA + torch_code * AW36515_TORCH_STEP_UA;
> +	config.intensity =3D (struct led_flash_setting) {
> +		.min =3D AW36515_TORCH_MIN_UA, .max =3D torch_ua,
> +		.step =3D AW36515_TORCH_STEP_UA, .val =3D torch_ua,
> +	};

[Severity: Medium]
Can a Device Tree max-brightness property override the led-max-microamp
limit and overflow the 7-bit torch current register?

devm_led_classdev_flash_register_ext() calls led_classdev_init(), which
reads max-brightness from init_data->fwnode (permitted by common.yaml) and
unconditionally overwrites cdev->max_brightness, replacing 0 with LED_FULL
(255).  Since aw36515_torch_set() writes brightness - 1 directly to
AW36515_REG_TORCH_CURRENT + led->index without clamping or masking to
AW36515_TORCH_MAX_CODE (127), a larger max-brightness lets userspace exceed
the board led-max-microamp limit and write into bit 7 (or wrap modulo 256).

If max-brightness is instead smaller than torch_code + 1, config.intensity
is still derived from torch_code, leaving V4L2 torch intensity limits out of
sync with cdev->max_brightness.

[ ... ]

> +static void aw36515_shutdown(struct i2c_client *client)
> +{
> +	aw36515_power_off(i2c_get_clientdata(client));
> +}

[Severity: Medium]
Can active LED triggers or queued brightness work still issue I2C transfers
after aw36515_shutdown() pulls enable_gpio low?

Unlike system suspend, leds_class has no shutdown_pre callback, so
device_shutdown() invokes aw36515_shutdown() without suspending the child
LED devices or draining set_brightness_work.  Because aw36515_power_off()
does not record a powered-off state under chip->lock, callbacks such as
aw36515_torch_set() still talk to the powered-down chip:

CPU0                      kworker
aw36515_shutdown()
  aw36515_power_off()
    lock(&chip->lock)
    enable_gpio =3D 0
    unlock(&chip->lock)
                          set_brightness_delayed()
                            aw36515_torch_set()
                              lock(&chip->lock)
                              regmap_read(...)  <-- chip is powered off

This can fail with I2C NACK errors and "Setting an LED's brightness failed"
messages during shutdown or reboot.  Suspending the registered LEDs with
led_classdev_suspend() before powering off would flush pending work and
prevent further register accesses.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-came=
ra-v1-0-88d84cb310dc@yahoo.com?part=3D2
