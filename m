Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669080;
	b=pTvUCzT7/WZiCLdLnsKyIoiaSd3yuYQ9bWFcSUs8jfhCtFqY2TymLcAoABOLSBFnTyLH
	 /VaRjYbMRXikuNS7j4yDBchpRQ2+Qycsi8+8XJUPRZGUGlgtVaQE1Xo+EBAcyoJfneCsQ
	 hjDiSPqQx/sQWpSDu0mhK4tEVo2aAfkG6ftNuZuSlF/LVwezGMta3DFHLSMyz4wfuU/8y
	 7UMDmVbNNdWxUMwpsnOSXyg7vvHXj7GBgQVhcD69lymZtQjpsQtuW2/xIUfKxeIopKtOe
	 RQJhUXI1wYNcVPTmiS3/BRZfMNI7+8h63a3PCePMzvQRMm/rf2VlekmBjJuccNN1+Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669080;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=lcWwIn8ala5wQDi9evxwyhtCUTD/yWuOvHY7LErVD2U=;
	b=nV0klbhKdBRtx895rZpIj7pLT8HMSeQ2vMBywrvHn19JdT65uJbbpayekqFGIwad7n0i
	 jCIOPzyg+IfA0PoUdVbDCTLszD8fXRe9fkTzhN+5cKu5kd6j3sut3Kvq/UKml/BMsxs3j
	 5Y1YMleCRbrjMmkFIreXRgHotGHTdypBQpWF53xeDs2n2rkjKEhOGO0WLp6fozAFE8Sxu
	 gRmRnmitvW63xVJaeZqUgA23WE9pDrAAZlvlx+IZy5wVDJa89waeXnyQCbwYfDjPsyuHn
	 cnTDC97Jh+2PtfZq8fMYYwzmIgsvDiy/eR8h0K0+FatV5fNzodj3mn1Br60hVg1uGoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WRL7ma8j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BA6606A31D
	for <linux-leds@vger.kernel.org>; Mon,  7 Dec 2026 18:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WRL7ma8j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D98C1F00936;
	Mon,  7 Dec 2026 18:44:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669079;
	bh=lcWwIn8ala5wQDi9evxwyhtCUTD/yWuOvHY7LErVD2U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WRL7ma8jPQ66s0N/zd2V3a2BuqUZ8uu60SM336IWjroWzptk5emhEDGZE32IhACAh
	 unx8reMEnO90jxxb0KJhRWrhGrUZZAtKP0UqakTqT+rRL05lyFwX4GH11NxbH3KghM
	 uOr3gu9vP8/Lz875NKJb/xM1Q62uc6xVO/XInD5RbW+RUwufOuRnnfLD0xUQV6h19Q
	 XNCyXgkUqK5LmfQs+a5zvnFUF175eBOVusspfiwg1uKGSnPhgqOTd1kIMajX7vySp/
	 GiaMYqhOewBOOZmciyiTBueyodo2cWJkTiZGwq2PGh8H3xfVwnWsJR/RzgnBzHbFzy
	 pC96tySXE+qdQ==
Message-ID: <sashiko-outbox-254773@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] leds: multicolor: Align behavior between
 "brightness" and "multi_intensity"
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rong Zhang" <i@rong.moe>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261208-mcled-brightness-get-v1-3-d21cdff48269@rong.moe>
References: <20261208-mcled-brightness-get-v1-0-d21cdff48269@rong.moe>
 <20261208-mcled-brightness-get-v1-3-d21cdff48269@rong.moe>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:44:38 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] leds: multicolor: hardware control gating breaks Turris Omnia
  color updates
- [Medium] leds: multicolor: multi_intensity hw-control gating breaks
  turris-omnia
- [Low] leds: multicolor: missing sysfs ABI docs for multi_intensity hw
  control changes
--

commit 819802d48acd1e9ce15b9502608f0f737fdcd7c2
Author: Rong Zhang <i@rong.moe>

leds: multicolor: Align behavior between "brightness" and "multi_intensity"

This commit adds LED_SYSFS_DISABLE gating, hardware control trigger
removal, -ENODATA reporting for hardware-controlled LEDs, and a
led_update_brightness() call to the multi_intensity sysfs attribute to
align it with the brightness attribute.

> diff --git a/drivers/leds/led-class-multicolor.c b/drivers/leds/led-class=
-multicolor.c
> index 57319f63c7fd8..0976659c321c7 100644
> --- a/drivers/leds/led-class-multicolor.c
> +++ b/drivers/leds/led-class-multicolor.c

[ ... ]

> @@ -98,6 +101,8 @@ static ssize_t multi_intensity_store(struct device *de=
v,
>  		mcled_cdev->subled_info[i].intensity =3D min(intensity_value[i], max_i=
ntensity);
>  	}
> =20
> +	led_trigger_remove_hw_control(led_cdev);
> +
>  	if (!test_bit(LED_BLINK_SW, &led_cdev->work_flags))
>  		led_set_brightness(led_cdev, led_cdev->brightness);
> =20

[Severity: High]
Does removing the hardware control trigger unconditionally break color
updates on drivers where hardware only offloads blinking?

In drivers/leds/leds-turris-omnia.c, omnia_led_register() sets omnia-mcu as
both default_trigger and hw_control_trigger, and omnia_hwtrig_hw_offloaded()
always returns true.  The MCU only controls blinking while RGB color stays
under software control via multi_intensity:

drivers/leds/leds-turris-omnia.c:omnia_led_brightness_set_blocking() {
    ...
	if (brightness || led->hwtrig) {
		led_mc_calc_color_components(mc_cdev, brightness ?:
						      cdev->max_brightness);
    ...
		if (omnia_led_channels_changed(led))
			err =3D omnia_led_send_color_cmd(leds->client, led);
	}
    ...
}

With led_trigger_remove_hw_control() here, writing multi_intensity calls
led_trigger_set(led_cdev, NULL) -> omnia_hwtrig_deactivate(), clearing
led->hwtrig, switching the LED to software mode, and resetting
led_cdev->brightness to LED_OFF.  The subsequent led_set_brightness() then
runs with both brightness and led->hwtrig false, so OMNIA_CMD_LED_COLOR is
never sent and the LED is left off with hardware blinking disabled.

> @@ -113,6 +118,13 @@ static ssize_t multi_intensity_show(struct device *d=
ev,
>  	int len =3D 0;
>  	int i;
> =20
> +	guard(mutex)(&led_cdev->led_access);
> +
> +	if (led_trigger_is_hw_controlled(led_cdev))
> +		return -ENODATA;
> +
> +	led_update_brightness(led_cdev);
> +
>  	for (i =3D 0; i < mcled_cdev->num_colors; i++)
>  		len +=3D sysfs_emit_at(buf, len, "%u ", mcled_cdev->subled_info[i].int=
ensity);

[Severity: Medium]
Can returning -ENODATA here break reading multi_intensity on drivers where
hardware control does not override color?

On Turris Omnia (drivers/leds/leds-turris-omnia.c), omnia-mcu is active by
default, so led_trigger_is_hw_controlled() returns true even though software
still controls the RGB intensities.  Reading multi_intensity now fails with
-ENODATA instead of returning the configured color.

[Severity: Low]
Should Documentation/ABI/testing/sysfs-class-led-multicolor be updated to
document the new multi_intensity behavior?

Like commit 96b4ddd6d2d8 ("leds: class: Remove hardware control trigger
when writing brightness") did for Documentation/ABI/testing/sysfs-class-led,
the multicolor ABI doc does not yet mention returning -ENODATA on read,
deactivating a hardware control trigger on write, or returning -EBUSY when
LED_SYSFS_DISABLE is set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-mcled-brig=
htness-get-v1-0-d21cdff48269@rong.moe?part=3D3
