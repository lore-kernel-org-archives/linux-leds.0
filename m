Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798791842;
	b=EW639Mm1oNx7efA4k7tpCrd00U71w6Eqrc8AxdWWmLz82KYo32sivVu07Ugm+F9WEjBP
	 Rsumkcpu9v27p4vVQzmFQZVSKAnVlsXgK9pwEIoLWD1/hV0Qf5UJqmyesJIwy5Ej/qE7O
	 NdpAxnZifFZoDGVFkdMIga+X51R5E18y6qsqqWBc/388IafIZXayTeN/LWQyyD1/Cyi9W
	 I6J9+01nBBvcevnWGbFZXlOsdkWGT9xKTjWdwkxJmJ8lHDFeucPVWzJx2rVJtqcF9VX7y
	 1MJ8e9ILgB9JWQE0mZ95NrzS+xyvjvtRfWUKSD6iBo83TzTXNqdV1kktochHGIvYSnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798791842;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6Z1qiZbD2iyCjWAqU+REv6ChuUwaaXO+rqoUAZI9CuI=;
	b=XEwPnoVa4ISpo9fFi4HXHvqL++88Z9gBT8aNQbiqGP3q2jMiNinQZNiWbw1ms5CiJs+0
	 aVfMdsddgAcubECTFaP01txcq7B3eSNGNOVyDYJ6KSfkt/RpDKCwCH6ADFrQusxLnZhDV
	 KPV+/zJgX9hYmr0Fcz/9NjaxrymX2xbyd/EwosZlvX2ZJX3TrpM/fwbHar7x7NuofDz9Z
	 BtN8YCDDC41wEuxKAT/tzsAJI56vCG21gsb+wKjuI/aZATEcJEhqeV8RuGgZfyr7lhOxO
	 jQdEaQl2gC47l8pcTHPuq0IA4zI09uiw9P/ktTqJSPJF5pxCncqZLhmQtTfs6lUP/sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hV/izcda";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38472606A31F
	for <linux-leds@vger.kernel.org>; Fri,  1 Jan 2027 08:24:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hV/izcda
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABCF61F000C4;
	Fri,  1 Jan 2027 08:24:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798791841;
	bh=6Z1qiZbD2iyCjWAqU+REv6ChuUwaaXO+rqoUAZI9CuI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hV/izcdaUtT3zns1u37u2t/JRrfpliykZjo94DSmw/AHaawqM2e4+LtAxtO/u4BqZ
	 xhBlc6/89fCy0lxVptbF+WPsgGqm94QeFQcIMugNUAz3LMgduGKHdGmuuNbpVmKR2z
	 MObygmjD9w6BDmNA9NxfQtnG0OTPuevXvmYRki7NZGKNDwXA/SLTyy1ry9qL3Vm2ue
	 0e28zDHwv7edyY65OamJVEe9LNSRyWEmreSDleHrHivEJKpjwuHE0k20UjyQS3cOxG
	 egJ2zAwdP8QvgPnYKSjxGgo4v0q31+tO/gt8P/8j2d1cCIhEUNXlgnEAFwW/XKSrUf
	 jai/fEcrgRwHw==
Message-ID: <sashiko-outbox-294573@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] power: supply: chagall-battery: use blocking LED
 callbacks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20270101074556.176-2-liu1298662399@gmail.com>
References: <20270101074556.176-1-liu1298662399@gmail.com>
 <20270101074556.176-2-liu1298662399@gmail.com>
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
Date: Fri, 01 Jan 2027 08:24:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] power: supply: chagall-battery: unclamped brightness written
  to 8-bit LED regs
--

commit 0dfdbdded23e16ba12f1f04288ce79e0b7b2d16e
Author: Jiawen Liu <liu1298662399@gmail.com>

power: supply: chagall-battery: use blocking LED callbacks

This commit switches the Chagall battery amber and white LEDs from
brightness_set to brightness_set_blocking and returns the regmap_write()
status from both callbacks.

> diff --git a/drivers/power/supply/chagall-battery.c b/drivers/power/suppl=
y/chagall-battery.c
> index 23836ae961089..a7bdc6eab9729 100644
> --- a/drivers/power/supply/chagall-battery.c
> +++ b/drivers/power/supply/chagall-battery.c
> @@ -46,22 +46,22 @@ struct chagall_battery_data {
>  	u16 last_state;
>  };
> =20
> -static void chagall_led_set_brightness_amber(struct led_classdev *led,
> -					     enum led_brightness brightness)
> +static int chagall_led_set_brightness_amber(struct led_classdev *led,
> +					    enum led_brightness brightness)
>  {
>  	struct chagall_battery_data *cg =3D
>  		container_of(led, struct chagall_battery_data, amber_led);
> =20
> -	regmap_write(cg->regmap, CHAGALL_REG_LED_AMBER, brightness);
> +	return regmap_write(cg->regmap, CHAGALL_REG_LED_AMBER, brightness);
>  }
> =20
> -static void chagall_led_set_brightness_white(struct led_classdev *led,
> -					     enum led_brightness brightness)
> +static int chagall_led_set_brightness_white(struct led_classdev *led,
> +					    enum led_brightness brightness)
>  {
>  	struct chagall_battery_data *cg =3D
>  		container_of(led, struct chagall_battery_data, white_led);
> =20
> -	regmap_write(cg->regmap, CHAGALL_REG_LED_WHITE, brightness);
> +	return regmap_write(cg->regmap, CHAGALL_REG_LED_WHITE, brightness);
>  }
> =20
>  static const enum power_supply_property chagall_battery_properties[] =3D=
 {
> @@ -217,7 +217,7 @@ static int chagall_battery_probe(struct i2c_client *c=
lient)
>  	cg->amber_led.name =3D "power::amber";
>  	cg->amber_led.max_brightness =3D 1;
>  	cg->amber_led.flags =3D LED_CORE_SUSPENDRESUME;
> -	cg->amber_led.brightness_set =3D chagall_led_set_brightness_amber;
> +	cg->amber_led.brightness_set_blocking =3D chagall_led_set_brightness_am=
ber;
>  	cg->amber_led.default_trigger =3D "chagall-battery-charging";
> =20
>  	ret =3D devm_led_classdev_register(dev, &cg->amber_led);
> @@ -227,7 +227,7 @@ static int chagall_battery_probe(struct i2c_client *c=
lient)
>  	cg->white_led.name =3D "power::white";
>  	cg->white_led.max_brightness =3D 1;
>  	cg->white_led.flags =3D LED_CORE_SUSPENDRESUME;
> -	cg->white_led.brightness_set =3D chagall_led_set_brightness_white;
> +	cg->white_led.brightness_set_blocking =3D chagall_led_set_brightness_wh=
ite;
>  	cg->white_led.default_trigger =3D "chagall-battery-full";
> =20
>  	ret =3D devm_led_classdev_register(dev, &cg->white_led);

[Severity: Medium]
Can switching to brightness_set_blocking cause CHAGALL_REG_LED_AMBER and
CHAGALL_REG_LED_WHITE to receive unclamped brightness values?

Both LEDs declare max_brightness =3D 1, and both callbacks pass brightness
directly to 8-bit regmap_write().  Previously, brightness_set ran
synchronously through led_set_brightness_nosleep(), which clamped the
value to max_brightness without setting LED_SET_BRIGHTNESS in work_flags.

With brightness_set_blocking, each non-zero update sets LED_SET_BRIGHTNESS
and queues set_brightness_work.  If a second non-zero update arrives
before the worker clears that bit (for example, LED_FULL (255) from
power_supply_update_status_leds()), led_set_brightness() skips clamping:

drivers/leds/led-core.c:led_set_brightness() {
    ...
	if (test_bit(LED_SET_BRIGHTNESS, &led_cdev->work_flags) ||
	    test_bit(LED_BLINK_DISABLE, &led_cdev->work_flags)) {
		led_cdev->delayed_set_value =3D brightness;
		set_bit(LED_SET_BRIGHTNESS, &led_cdev->work_flags);
		queue_work(led_cdev->wq, &led_cdev->set_brightness_work);
		return;
	}
    ...
}

set_brightness_delayed() then writes 0xff instead of 1 to the EC LED
register (and overlapping sysfs writes such as 256 are truncated to 0x00
by 8-bit regmap formatting, turning the LED off while sysfs reports 1).

Normalizing the value with !!brightness in both callbacks prevents
out-of-range writes to the EC registers, and led_set_brightness() should
clamp delayed_set_value to led_cdev->max_brightness.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074556.176-=
1-liu1298662399@gmail.com?part=3D1
