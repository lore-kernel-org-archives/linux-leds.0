Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231965;
	b=LandVrMLVEzMNGLpIfiYiYRepDA8/P/RD/m/T6iykBvJSwNaDwIZ9aCj/DZAR6h5lVDq
	 mz/KvrOStwuNzuMoFnh2FRbAKYG4nYlSkDwixT6iXazxuCqdlyQjI+abyhhZI5ZWw5T6b
	 CEnauVBzZUJeVPYQGX3aSYhU0gS0iuUWf1i0Sq8CNEb+Tawm6C7x/SHOUn4Phao5BQpi+
	 vie9twMDNox7z1/3DPSlz7cIeyfFMCZzQtUEgeVqnDLrRmh8U0IaoEyL41K8tw1O4hoH0
	 jh4hj7k/26QSEWKYbPW2RQLOyxtriUgBDQKfpuEO3w6zYtdSaEZ3jdJOrrx7OuB/8tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231965;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Zbqhg/wy8OOMRlwqYd9ce9w8OBsLZgFQ2h0PPDzJSeo=;
	b=CG+mp+3wtOh2oeyezoe0I5tDs50jqaCDYGSw6DowAiw/0nLXrwrSJNxPv5NdNtY18kdF
	 NWiwsbVYhxoDiEOY2+DQIE1OxEOtb4GLbUS/IGGYFlQvb6kBUtLgXN4zX0ic2b+BqjZhn
	 0Fpjf6dBPBxjO3qoZk88ORWkXq2JP88kDfx1S+V074UHqG5KyB5lRhoDeulNMh3YUri78
	 3DFm4Cwe6P3KcduhCBnbfqmv9CsckzjBpbst/tGFc0LT0W3dfKn/RuqO9PE4JCIUD/CxW
	 bVIy8ElTKK2Owxbd5R6F84+IpXSNX/idjCAR7GHOuoYoMlRZNBmGNmA9+hzTyZEZDDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAcBvHYQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13BB6606A31D
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 07:06:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAcBvHYQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 816B71F01563;
	Mon, 14 Dec 2026 07:06:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797231964;
	bh=Zbqhg/wy8OOMRlwqYd9ce9w8OBsLZgFQ2h0PPDzJSeo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dAcBvHYQy7myQVxD2bPEHrj0ZFWr9eUv+AATh01UPYS67k6z6OMvOLGWSl2fOS7pF
	 uUVWF9nR3XDrEGAbAUwRuU+sB/6OvE3r4za4usBruxJfFufsYTnn2mI7fO3jqW1sVL
	 NmLZSKycpOpZROteSomFMyCowmCIXgSm0IxTMwRn8fR+C+IpyIKItInHEhXIs6eKnE
	 kk5sEw+H/wbaEPwE/FEvajj/P8QOXo1G/kI8egCjOugKqoZmePW4SDXAyFcoadOfFZ
	 +wCdAZCmNjCGHIK+kfWnMRuT9uhJmMfcl43r5pA1RSUFOOWcG5gEZB0hARUWihyivy
	 c67MgIiYeClug==
Message-ID: <sashiko-outbox-267953@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] ASoC: rt712-sdca: register mute and mic mute
 LEDs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Chiu" <chris.chiu@canonical.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261214064649.3158533-4-chris.chiu@canonical.com>
References: <20261214064649.3158533-1-chris.chiu@canonical.com>
 <20261214064649.3158533-4-chris.chiu@canonical.com>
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
Date: Mon, 14 Dec 2026 07:06:04 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] ASoC: rt712-sdca: uncancelled led_work races with system
  suspend
- [Medium] ASoC: rt712-sdca: LED callbacks race with unattach and
  io_init()
- [Medium] ASoC: rt712-sdca: regcache_sync() glitches active-low LEDs on
  resume
- [Medium] ASoC: rt712-sdca: TOCTOU race on hw_init between LED
  callbacks and SDW init
- [Medium] ASoC: rt712-sdca: LED_CORE_SUSPENDRESUME wakes suspended
  codec on suspend
- [Low] ASoC: rt712-sdca: led->cdev.name is always NULL after
  registration
- [Low] ASoC: rt712-sdca: LED GPIOs left unclaimed until async
  rt712_sdca_led_sync()
- [Low] ASoC: rt712-sdca: file-local LED helpers lack static and leak
  into header
- [Low] ASoC: rt712-sdca: rt712_sdca_io_init() schedules led_work with
  no LEDs
--

commit 5d31feda9f1279d8afb4b71a6d6045683afb2596
Author: Chris Chiu <chris.chiu@canonical.com>

ASoC: rt712-sdca: register mute and mic mute LEDs

This commit reads board-specific mute and mic-mute LED properties from the
SDCA function expansion node and registers LED class devices driven through
the RT712 gpiochip.  It stores requested brightness in the driver, restores
LED state from a work item after codec initialization, and unregisters the
LEDs during SoundWire removal before runtime PM is disabled.

> diff --git a/sound/soc/codecs/rt712-sdca.c b/sound/soc/codecs/rt712-sdca.c
> index 3547293828253..1bd797b3a09da 100644
> --- a/sound/soc/codecs/rt712-sdca.c
> +++ b/sound/soc/codecs/rt712-sdca.c

[ ... ]

> @@ -265,6 +269,229 @@ static int rt712_sdca_gpio_init(struct rt712_sdca_p=
riv *rt712)
>  	return ret;
>  }
> =20
> +#if IS_ENABLED(CONFIG_GPIOLIB) && IS_REACHABLE(CONFIG_LEDS_CLASS)
> +/* Must be called with led_lock held and the codec initialized */
> +static int rt712_sdca_led_sync(struct rt712_sdca_led *led, bool replay)
> +{
> +	struct rt712_sdca_priv *rt712 =3D led->rt712;
> +	int value =3D !!led->brightness;
> +	struct gpio_desc *desc;
> +	int ret;
> +
> +	if (!led->desc) {
> +		desc =3D gpiochip_request_own_desc(&rt712->gpio_chip, led->offset,
> +						 led->cdev.name,
> +						 led->active_low ? GPIO_ACTIVE_LOW :
> +								   GPIO_ACTIVE_HIGH,
> +						 value ? GPIOD_OUT_HIGH : GPIOD_OUT_LOW);

[Severity: Low]
Is led->cdev.name always NULL here?

rt712_sdca_led_register() passes init_data to led_classdev_register_ext(),
which sets dev_name(led->cdev.dev) but never populates led->cdev.name.  As a
result, gpiochip_request_own_desc() falls back to the "?" label and
dev_err() in rt712_sdca_led_work() prints "(null)" on restore failures;
using dev_name(led->cdev.dev) after registration fixes both call sites.

[ ... ]

> +	/* The codec was reset, enable the pin again and restore its state */
> +	ret =3D rt712_sdca_gpio_request(&rt712->gpio_chip, led->offset);
> +	if (ret)
> +		return ret;
> +
> +	return gpiod_direction_output(led->desc, value);
> +}

[Severity: Medium]
Can rt712_sdca_led_sync() race with rt712_sdca_io_init() on
RT712_HDA_LEGACY_CONFIG_CTL0 and mbq_regmap cache bypass?

rt712_sdca_update_status() clears hw_init and runs rt712_sdca_io_init()
under slave->sdw_dev_lock without taking led_lock or gc_lock, while
rt712_sdca_led_sync() runs GPIO operations across separate runtime-PM and
gc_lock sections:

CPU0                              CPU1
rt712_sdca_led_set()              rt712_sdca_update_status()
  lock(&rt712->led_lock)            /* under slave->sdw_dev_lock */
  READ_ONCE(rt712->hw_init) =3D=3D 1    WRITE_ONCE(rt712->hw_init, false)
  rt712_sdca_led_sync()             rt712_sdca_io_init()
                                      regcache_cache_bypass(mbq, true)
    rt712_sdca_gpio_request()         rt712_sdca_vb_io_init()
      index_update_bits(CTL0)           index_write(CTL0, 0x8010)
        <-- races on CTL0 and bypasses cache

Because rt712_sdca_vb_io_init() writes RT712_HDA_LEGACY_CONFIG_CTL0 without
gc_lock, a concurrent rt712_sdca_gpio_request() for GPIO4 can clobber mux
or DMIC bits, and LED writes during cache_bypass leave the mbq_regmap cache
stale.

> +
> +static int rt712_sdca_led_set(struct led_classdev *cdev, enum led_bright=
ness brightness)
> +{
> +	struct rt712_sdca_led *led =3D container_of(cdev, struct rt712_sdca_led=
, cdev);
> +	struct rt712_sdca_priv *rt712 =3D led->rt712;
> +	int ret =3D 0;
> +
> +	guard(mutex)(&rt712->led_lock);
> +
> +	/* Remembered and applied by rt712_sdca_led_work() once the codec is in=
itialized */
> +	led->brightness =3D brightness;
> +
> +	if (READ_ONCE(rt712->hw_init))
> +		ret =3D rt712_sdca_led_sync(led, false);
> +
> +	return ret;
> +}

[Severity: Medium]
Is there a TOCTOU race on rt712->hw_init between rt712_sdca_led_set() and
SoundWire unattach?

CPU0                              CPU1
rt712_sdca_led_set()              rt712_sdca_update_status()
  lock(&rt712->led_lock)
  READ_ONCE(rt712->hw_init) =3D=3D 1
                                    SDW_SLAVE_UNATTACHED:
                                    WRITE_ONCE(rt712->hw_init, false)
  rt712_sdca_led_sync()
    gpiod_set_value_cansleep()
      pm_runtime_resume_and_get()
        /* already RPM_ACTIVE -> 0 */
      index_update_bits(...)      <-- I/O to unattached slave

READ_ONCE() alone does not keep the slave attached across the GPIO transfer,
so an ALSA mute toggle (or rt712_sdca_led_work(), which has the same check)
can issue SoundWire I/O to an unattached slave and fail with I/O errors.

> +
> +static void rt712_sdca_led_work(struct work_struct *work)
> +{
> +	struct rt712_sdca_priv *rt712 =3D container_of(work, struct rt712_sdca_=
priv, led_work);
> +	struct device *dev =3D &rt712->slave->dev;
> +	struct rt712_sdca_led *leds[] =3D { &rt712->mute_led, &rt712->micmute_l=
ed };
> +	int i, ret;
> +
> +	guard(mutex)(&rt712->led_lock);
> +
> +	for (i =3D 0; i < ARRAY_SIZE(leds); i++) {
> +		if (!leds[i]->rt712 || !READ_ONCE(rt712->hw_init))
> +			continue;
> +
> +		ret =3D rt712_sdca_led_sync(leds[i], true);
> +		if (ret)
> +			dev_err(dev, "Failed to restore %s: %d\n", leds[i]->cdev.name, ret);
> +	}
> +}

[Severity: Medium]
Can an uncancelled rt712->led_work race with system suspend?

rt712_sdca_dev_system_suspend() delegates to rt712_sdca_dev_suspend(), which
switches mbq_regmap to cache-only mode without cancelling rt712->led_work or
clearing hw_init:

dpm_suspend()                     kworker
led_classdev_suspend()
  rt712_sdca_led_set(0)
    pm_runtime_resume_and_get()
      rt712_sdca_io_init()
        schedule_work(&led_work)
rt712_sdca_dev_system_suspend()
  regcache_cache_only(mbq, true)
  /* hw_init stays true */
                                  rt712_sdca_led_work()
                                    READ_ONCE(rt712->hw_init) =3D=3D 1
                                    rt712_sdca_led_sync(led, true)
                                      rt712_sdca_gpio_request()
                                        <-- I/O on cache-only/suspended bus

When led_work runs while &slave->dev is still RPM_ACTIVE or after
__device_suspend_late() disables runtime PM (causing
pm_runtime_resume_and_get() to return -EACCES, which rt712_sdca_gpio_reques=
t()
ignores), it hits -EBUSY on uncached RT712_HDA_LEGACY_CONFIG_CTL0 or issues
SoundWire I/O during bus teardown.  Cancelling rt712->led_work in
rt712_sdca_dev_system_suspend() (not in runtime suspend, where
pm_runtime_resume_and_get() in led_work would deadlock) would avoid this.

[ ... ]

> +	led->cdev.max_brightness =3D 1;
> +	led->cdev.brightness_set_blocking =3D rt712_sdca_led_set;
> +	led->cdev.default_trigger =3D trigger;
> +	led->cdev.flags =3D LED_CORE_SUSPENDRESUME;

[Severity: Medium]
Does LED_CORE_SUSPENDRESUME wake an already runtime-suspended codec during
system suspend?

Runtime suspend leaves rt712->hw_init true.  During dpm_suspend(), child
led_classdev_suspend() runs before &slave->dev suspends and unconditionally
calls rt712_sdca_led_set(cdev, 0) even when brightness is already 0, which
calls pm_runtime_resume_and_get(&slave->dev).

Waking the codec and SoundWire link here defeats the
pm_runtime_status_suspended() fast path in intel_suspend() and forces an
immediate bus teardown afterward.  On resume after reset, both
rt712_sdca_led_work() and led_classdev_resume() also duplicate the GPIO
writes.

[ ... ]

> +/* The GPIOs need to be programmed again after the codec was (re-)initia=
lized */
> +void rt712_sdca_leds_apply(struct rt712_sdca_priv *rt712)
> +{
> +	schedule_work(&rt712->led_work);
> +}

[Severity: Low]
Should rt712_sdca_leds_apply() skip scheduling led_work when no LEDs are
registered?

rt712_sdca_io_init() calls this on every attach and post-reset runtime
resume, waking a kworker and acquiring led_lock only to skip both entries on
machines that do not describe mute LEDs.

[ ... ]

> @@ -1890,15 +2118,19 @@ int rt712_sdca_init(struct device *dev, struct re=
gmap *regmap,
>  	INIT_DELAYED_WORK(&rt712->jack_detect_work, rt712_sdca_jack_detect_hand=
ler);
>  	INIT_DELAYED_WORK(&rt712->jack_btn_check_work, rt712_sdca_btn_check_han=
dler);
> =20
> -	/* initialize GPIOs */
> +	/* initialize GPIOs and the LEDs wired to them */
> +	ret =3D rt712_sdca_leds_init(rt712);
> +	if (ret)
> +		return ret;
> +
>  	if (IS_ENABLED(CONFIG_GPIOLIB))
> -		rt712_sdca_gpio_init(rt712);
> +		gpio_ok =3D !rt712_sdca_gpio_init(rt712);

[Severity: Low]
Are the LED GPIO lines left unclaimed until rt712_sdca_led_sync() runs?

rt712_sdca_gpio_init() exposes GPIO3 and GPIO4 via devm_gpiochip_add_data()
here, whereas gpiochip_request_own_desc() is not called until
rt712_sdca_led_sync() runs asynchronously after hw_init becomes true.  A
competing consumer can claim the line during that window (including while
mbq_regmap is still cache-only for GPIO3), causing
gpiochip_request_own_desc() to fail with -EBUSY and leaving the LED
unusable.

[ ... ]

> @@ -2166,7 +2402,9 @@ int rt712_sdca_io_init(struct device *dev, struct s=
dw_slave *slave)
>  		rt712->first_hw_init =3D true;
> =20
>  	/* Mark Slave initialization complete */
> -	rt712->hw_init =3D true;
> +	WRITE_ONCE(rt712->hw_init, true);
> +
> +	rt712_sdca_leds_apply(rt712);

[Severity: Medium]
Can regcache_sync() briefly flash active-low LEDs ON during resume?

RT712_HDA_GPIO_EN_CTL (0x6100009), RT712_HDA_GPIO_DIRECTION_CTL (0x610000a),
and RT712_HDA_GPIO_SET_CTL (0x610000b) are non-volatile cached registers in
mbq_regmap.  On runtime resume, rt712_sdca_led_work() blocks on
pm_runtime_resume_and_get() until rt712_sdca_dev_resume() finishes
regcache_sync(), which writes REGCACHE_MAPLE entries in ascending address
order.

Enabling output direction before programming SET_CTL drives active-low OFF
LEDs low (ON) until 0x610000b is written, because SET_CTL resets to 0 on
bits 3 and 4.  In addition, brightness changes made while hw_init is false
are not reflected in the regmap cache, so regcache_sync() briefly restores
stale pre-suspend LED levels before led_work runs.

> diff --git a/sound/soc/codecs/rt712-sdca.h b/sound/soc/codecs/rt712-sdca.h
> index 80c50bf2dc900..fecec04088aad 100644
> --- a/sound/soc/codecs/rt712-sdca.h
> +++ b/sound/soc/codecs/rt712-sdca.h

[ ... ]

> @@ -279,6 +296,10 @@ enum {
> =20
> =20
>  int rt712_sdca_io_init(struct device *dev, struct sdw_slave *slave);
> +int rt712_sdca_leds_init(struct rt712_sdca_priv *rt712);
> +void rt712_sdca_leds_register(struct rt712_sdca_priv *rt712);
> +void rt712_sdca_leds_remove(struct rt712_sdca_priv *rt712);
> +void rt712_sdca_leds_apply(struct rt712_sdca_priv *rt712);

[Severity: Low]
Can rt712_sdca_leds_init(), rt712_sdca_leds_register(), and
rt712_sdca_leds_apply() be static in rt712-sdca.c and dropped from this
header?  Only rt712_sdca_leds_remove() is called outside rt712-sdca.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214064649.3158=
533-1-chris.chiu@canonical.com?part=3D3
