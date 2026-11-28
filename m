Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795908817;
	b=MMMiO2Ite+09J1Efc9B5w345yWuPNgcnkHkbCAK9PxSCK41k9O0qwkUkBT+/oUe8hsJw
	 F5pzwN2uf/zhqPNg4Cr1HvnE3SehCbpREfr+BreBkEdkr0K6kS8z6U4a0rmDLNQq9ZVxb
	 gjKiiZagWkmJxWJYuUih9ykHmPXoydxRh8/l90W0AMHJLeDfA0hNEp2TVc08m/iavk4MN
	 pYNLlYooGKYQTMgZ5igVfje4087FlajWkFamMk7IdwaywFg9swXtY7mF0WYRTw+x2+4FY
	 JLw72mEqa6sSlkWMQlKcSffkfxVSmSl4DVsfa1nPhThMQMEgXn4rYe1pATi7avhpOdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795908817;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=85nLPAqnyltfYpjwXOdbSqLVJD5Sy6yHzfqdK1amgYA=;
	b=qMZ0EeDZS/RWoNwCRbOIYFHkuy7oPUC8zzagkdt5hm/y3QL3hi+A6hWQFi1xTAOf2QLh
	 VCylhV70XgnQkDs+fXj1sDmbSacxnhm8tl/M7UuzHXfhH7CchOBr99+K7/PZ63O4/+d6b
	 oZgF/CpIQzVghtikjGydnoe1QmpqV3muEiGAUS645b1HaOur5if8IbseFvuJur61Ah9Vr
	 ZSr2h3aXGjGvv3JRxKFLPXTnBejUyRyuq4UYxgl7Gxrg6n+rKH+3BbMb2zRZyC7VoBLub
	 TcJF417X31BgOCq+76aBc6ufDn5dqecdgELn/rkcB7+jH8aAK/46A0S/AleqxNj85gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5W4uKa2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE5B606A31C
	for <linux-leds@vger.kernel.org>; Sat, 28 Nov 2026 23:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5W4uKa2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 449DC1F000C1;
	Sat, 28 Nov 2026 23:33:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795908817;
	bh=85nLPAqnyltfYpjwXOdbSqLVJD5Sy6yHzfqdK1amgYA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j5W4uKa2A32J+JNUFPhHwQ6CuLf0lQWC2JS66UvBc17ahcQbSRJDAxoatGEOX3Kh5
	 qFgI3rCQ3NS1oZ0fpo1HTenI1hPMj7GvykRVQvwNQ2RChfkjHP5YRUgHt4mLEz2eci
	 6rQtbtBxuLGi9kTW/jVfBqBMucNJGvRmmoxw3UZUb2XdKeaPZ7t5Xzs5XI2Uj8FhHY
	 7lSgOSf+FdAav1803GCj7lFHGsEzKUHKKP94riZYEg6C809hpXNjMx0X4veXqMI7ky
	 C02WJS2+D0bKuLHToYXbCCylxRTXvSSmfSpYhMxdzSxix1SCfoyN+iMWbULOaBIBxn
	 2p7PG34y7DUMg==
Message-ID: <sashiko-outbox-239143@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] leds: pca9532: Propagate I2C errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniil Demakov" <t3127430@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261128232411.238232-1-t3127430@gmail.com>
References: <20261128232411.238232-1-t3127430@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 23:33:36 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] leds: pca9532: unrestored led->state on error in
  pca9532_set_blink()
- [Low] leds: pca9532: LED registered before hardware init in
  pca9532_configure()
--

commit e8d5dfd57688ee1244a5bdcb71049f778af3c1b3
Author: Daniil Demakov <t3127430@gmail.com>

leds: pca9532: Propagate I2C errors

This commit checks SMBus read and write return values in pca9532_setled(),
propagates errors to callers, and unregisters the LED class device if
initial LED configuration fails.

> diff --git a/drivers/leds/leds-pca9532.c b/drivers/leds/leds-pca9532.c
> index c8085427696ff..e2772c7b23d92 100644
> --- a/drivers/leds/leds-pca9532.c
> +++ b/drivers/leds/leds-pca9532.c

[ ... ]

> @@ -257,9 +277,9 @@ static int pca9532_set_blink(struct led_classdev *led=
_cdev,
>  	if (err)
>  		return err;
> =20
> -	pca9532_setled(led);
> +	err =3D pca9532_setled(led);
> =20
> -	return 0;
> +	return err;
>  }

[Severity: Medium]
Does returning an error from pca9532_setled() here leave led->state stuck
at PCA9532_PWM1?

pca9532_update_hw_blink() sets led->state =3D PCA9532_PWM1 before
pca9532_setled() writes the LED selector register.  When pca9532_set_blink()
returns a non-zero error, led_blink_setup() falls back to software
blinking, which calls pca9532_set_brightness():

drivers/leds/leds-pca9532.c:pca9532_set_brightness() {
	if (value =3D=3D LED_OFF) {
		led->state =3D PCA9532_OFF;
	} else if (led->state =3D=3D PCA9532_PWM1) {
		return 0; /* Non-zero brightness shall not stop HW blinking */
	} else if (value =3D=3D LED_FULL) {
    ...
}

Because led->state was left at PCA9532_PWM1, pca9532_set_brightness()
silently ignores all non-zero brightness requests, breaking software
blinking and subsequent brightness updates.  pca9532_set_brightness()
likewise mutates led->state before pca9532_calcpwm() and pca9532_setled()
succeed, leaving led->state out of sync with the hardware on error.

[ ... ]

> @@ -442,14 +460,20 @@ static int pca9532_configure(struct i2c_client *cli=
ent,
>  					led->name);
>  				goto exit;
>  			}
> -			pca9532_setled(led);
> +			err =3D pca9532_setled(led);
> +			if (err) {
> +				led_classdev_unregister(&led->ldev);
> +			    goto exit;
> +			}
>  			break;

[Severity: Low]
Should pca9532_setled() be called before led_classdev_register() instead
of unregistering on failure?

led_classdev_register() exposes sysfs attributes and activates
led->ldev.default_trigger before the initial hardware state is written,
and calling led_classdev_unregister() when pca9532_setled() fails calls
led_set_brightness(&led->ldev, LED_OFF) and flushes set_brightness_work,
issuing a second pca9532_setled() SMBus transfer to the failing device.
Also, the "goto exit;" lines here and in the PCA9532_TYPE_N2100_BEEP case
below are indented with spaces instead of tabs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128232411.2382=
32-1-t3127430@gmail.com?part=3D1
