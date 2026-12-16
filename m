Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402616;
	b=I57vrcoA9sRC+w9/OZU4Ad+5MF+wtpx9FnMgJRmIPISYzEYpKNfelyBCcDcsMjORFnK2
	 Vdfvi0KRNJM5t9oQrTaUPo9dA4ZjgjqGGBFG7aXoCDBslLE1xWKrbmp/IA7cMFF7WamIZ
	 NMSsGhRoWb4SUfwd6+fsPBERjtCwuLQNM6sh0r3i/RCVA3R79PJ6Fc3MDvP0J+YvSGkNP
	 rArTFqnzlcCId8R+uWn+LeLs4RV0+ticNf7wAsa/xNorGL4IhuKXxzIEZbsT/0u56lmH0
	 mIUERqvGImYPl+o2+B2mNjlK0VKSlBwn0DPvNYwBouX+ksuoeC7TMocaW/nCtdC4+5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402616;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vlxcoYpUNuOw71PnjWV4YiQsmA/4s1DjuGHA/MkF580=;
	b=RsllgtcOPGLac4DC44cQIcoMZ+UeCip/bZy5+8CXkfEmPXHHjuxLxa2o50ty90HMs3uu
	 2ppybSCPTMzXs4HuNeQX/dBOtt6O2374AAbGqWji1F9cZImid6XvROYhwOSNhlfPyeGwI
	 OEz9xfwzZ3moVdS99ZVQrs4lSWrdJTTrbuQfTLty+GHUC/cQEVaUTd8PncOcedD20YavL
	 n9O+n4C2KgI2Q6D7C9JkdWmt3nizibPz7abHI9AMflBoVvfSEOFhRTb4uUvuDzXrS9ORu
	 rUK9JOXl8eCve+TSBKEhqjWyqqGUt6lkAAjIbyIWYb6Zeaw58WjlGZaXUPPxGkRw+lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kk/UtYgE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AEA4606A322
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 06:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kk/UtYgE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72C0C1F01562;
	Wed, 16 Dec 2026 06:30:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797402615;
	bh=vlxcoYpUNuOw71PnjWV4YiQsmA/4s1DjuGHA/MkF580=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kk/UtYgEgf7BXBOHhR+ltimtsHo90vB/NIMzTvf3Smx3z7UHYhafDUsCNK9rBwyzu
	 8RhtGZ5c/Hl/7vjU10MpTKGAKt3SxeBC/RErl6gIdnhJy1ODSA4q27IEhjWCb7V97b
	 faUuQd6U+H+zhHBymzCw3jGIJ3tciUUiKD2UjLtEUr41SQghf3SMRry+P15abIhB0B
	 d8tstK+aF5JIB/qHQz9qCmlnRAI9rqcFfAuCwyY6v6HC8yrGXZoZ6njEytW6WRCnUX
	 mwpgVKCtGd2ruGrOcLs+ewQ3werT9AY+ZeNi8reRcdiupqDf4LSJWB61zdC7goeHPo
	 oNR/zJ2RowfqA==
Message-ID: <sashiko-outbox-272313@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/3] ASoC: rt712-sdca: register mute and mic mute
 LEDs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Chiu" <chris.chiu@canonical.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261216054712.178992-4-chris.chiu@canonical.com>
References: <20261216054712.178992-1-chris.chiu@canonical.com>
 <20261216054712.178992-4-chris.chiu@canonical.com>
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
Date: Wed, 16 Dec 2026 06:30:15 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Medium] ASoC: rt712-sdca: rt712_sdca_leds_resume() re-queues work on
  runtime resume
- [Medium] ASoC: rt712-sdca: regcache_sync() glitches active-low LEDs on
  resume
- [Medium] ASoC: rt712-sdca: lost LED restore on resume under ACPI
  direct_complete
- [Medium] ASoC: rt712-sdca: use-after-free of cdev.dev in
  rt712_sdca_led_work()
- [Medium] ASoC: rt712-sdca: LED callbacks race with system suspend and
  cache_only
- [Medium] ASoC: rt712-sdca: TOCTOU race in rt712_sdca_led_set() drops
  LED updates
- [Medium] ASoC: rt712-sdca: led_lock across io_init() and RPM stalls
  global leds_wq
- [Low] ASoC: rt712-sdca: rt712_sdca_io_init() mixes guard(mutex) with
  goto unwind
- [Low] ASoC: rt712-sdca: misuse of dev_err_probe() and duplicate logs
  in LED init
- [Low] ASoC: rt712-sdca: unused active_low field in struct
  rt712_sdca_led
--

commit 404aafde9393c0fef782d65d3a233d721e73d88f
Author: Chris Chiu <chris.chiu@canonical.com>

ASoC: rt712-sdca: register mute and mic mute LEDs

This commit reads speaker mute and mic mute LED GPIO properties from the
SDCA function expansion node and registers "platform::mute" and
"platform::micmute" LED class devices driven through the codec's gpiochip.

> diff --git a/sound/soc/codecs/rt712-sdca-sdw.c b/sound/soc/codecs/rt712-s=
dca-sdw.c
> index 9b445e50e9eb6..9cfe482e870b8 100644
> --- a/sound/soc/codecs/rt712-sdca-sdw.c
> +++ b/sound/soc/codecs/rt712-sdca-sdw.c

[ ... ]

> @@ -494,6 +502,8 @@ static int rt712_sdca_dev_resume(struct device *dev)
>  		return ret;
>  	}
> =20
> +	rt712_sdca_leds_resume(rt712);
> +
>  	return 0;
>  }

[Severity: Medium]
Does calling rt712_sdca_leds_resume() from rt712_sdca_dev_resume() re-queue
rt712->led_work on every runtime resume?

rt712_sdca_pm shares rt712_sdca_dev_resume() between SYSTEM_SLEEP_PM_OPS and
RUNTIME_PM_OPS.  When rt712_sdca_led_work() starts, WORK_STRUCT_PENDING_BIT
is already clear and led->configured is still false; its
pm_runtime_resume_and_get() call synchronously runs rt712_sdca_dev_resume()
-> rt712_sdca_leds_resume() and schedules a duplicate run while the first is
still executing.

If rt712_sdca_led_sync() fails and leaves led->configured false, every later
runtime resume re-schedules led_work, which can turn into a continuous wake
loop if autosuspend delay is 0 or autosuspend is disabled.  Using a separate
system resume callback for rt712_sdca_leds_resume() avoids running it on
runtime resume.

[Severity: Medium]
Can regcache_sync(rt712->mbq_regmap) above glitch active-low mute LEDs on
resume after a codec reset?

rt712_sdca_mbq_regmap uses REGCACHE_MAPLE and keeps RT712_HDA_GPIO_EN_CTL
(0x6100009), RT712_HDA_GPIO_DIRECTION_CTL (0x610000a), and
RT712_HDA_GPIO_SET_CTL (0x610000b) non-volatile.  regcache_maple_sync_block=
()
writes dirty registers in ascending address order, so it enables GPIO output
direction before writing SET_CTL.  After a codec reset, SET_CTL defaults to
0x0020 (GPIO3 and GPIO4 low), which briefly drives active-low OFF LEDs ON.

In addition, brightness changes deferred in rt712_sdca_led_set() while
suspended or unattached do not update mbq_regmap, so regcache_sync() replays
stale pre-suspend SET_CTL values until rt712_sdca_led_work() runs.  Marking
those three GPIO registers volatile in rt712_sdca_mbq_volatile_register()
keeps the pins as inputs until rt712_sdca_led_sync() configures them in
glitch-free order.

> diff --git a/sound/soc/codecs/rt712-sdca.c b/sound/soc/codecs/rt712-sdca.c
> index 55f60533099d9..e396478901cfa 100644
> --- a/sound/soc/codecs/rt712-sdca.c
> +++ b/sound/soc/codecs/rt712-sdca.c

[ ... ]

> @@ -262,6 +266,296 @@ static int rt712_sdca_gpio_init(struct rt712_sdca_p=
riv *rt712)
>  	return ret;
>  }

[ ... ]

> +static int rt712_sdca_led_set(struct led_classdev *cdev, enum led_bright=
ness brightness)
> +{
> +	struct rt712_sdca_led *led =3D container_of(cdev, struct rt712_sdca_led=
, cdev);
> +	struct rt712_sdca_priv *rt712 =3D led->rt712;
> +	struct device *dev =3D &rt712->slave->dev;
> +	int ret =3D 0, pm =3D -ENODEV;
> +
> +	/*
> +	 * Resume before taking led_lock, which rt712_sdca_io_init() holds
> +	 * while the resume may be waiting for it.
> +	 */
> +	if (READ_ONCE(rt712->hw_init))
> +		pm =3D pm_runtime_resume_and_get(dev);
> +
> +	mutex_lock(&rt712->led_lock);
> +
> +	/* Remembered and applied once the codec is initialized */
> +	led->brightness =3D brightness;
> +
> +	if (pm < 0 || !READ_ONCE(rt712->hw_init))
> +		led->configured =3D false;
> +	else
> +		ret =3D rt712_sdca_led_sync(led);
> +
> +	mutex_unlock(&rt712->led_lock);

[Severity: Medium]
Can this TOCTOU race drop an LED brightness update indefinitely?

Because hw_init is checked and pm_runtime_resume_and_get() is called outside
led_lock, rt712_sdca_io_init() and rt712_sdca_led_work() can finish before
rt712_sdca_led_set() acquires led_lock:

CPU0                              CPU1
                                  rt712_sdca_io_init()
                                    lock(&rt712->led_lock)
rt712_sdca_led_set()
  READ_ONCE(rt712->hw_init) -> 0
  pm =3D -ENODEV
                                    WRITE_ONCE(rt712->hw_init, true)
                                    rt712_sdca_leds_apply()
                                      schedule_work(&rt712->led_work)
                                    unlock(&rt712->led_lock)
                                  rt712_sdca_led_work()
                                    lock(&rt712->led_lock)
                                    rt712_sdca_led_sync()  /* old value */
                                    led->configured =3D true
                                    unlock(&rt712->led_lock)
  lock(&rt712->led_lock)
  led->brightness =3D brightness
  pm < 0 -> led->configured =3D 0   <-- update never applied
  unlock(&rt712->led_lock)

The same drop occurs if pm_runtime_resume_and_get() returns -EACCES right
before device_resume_early() re-enables runtime PM and
rt712_sdca_leds_resume() observes led->configured =3D=3D true.  In both cas=
es
nothing schedules led_work, leaving the physical mute LED out of sync with
the audio mute state until a later reset, resume, or brightness change.

[ ... ]

> +/* Restore the LEDs the codec lost, e.g. after a reset or a system resum=
e */
> +static void rt712_sdca_led_work(struct work_struct *work)
> +{
> +	struct rt712_sdca_priv *rt712 =3D container_of(work, struct rt712_sdca_=
priv, led_work);
> +	struct device *dev =3D &rt712->slave->dev;
> +	struct rt712_sdca_led *leds[] =3D { &rt712->mute_led, &rt712->micmute_l=
ed };
> +	int i, ret, pm;
> +
> +	if (!READ_ONCE(rt712->hw_init))
> +		return;
> +
> +	pm =3D pm_runtime_resume_and_get(dev);
> +
> +	mutex_lock(&rt712->led_lock);
> +
> +	for (i =3D 0; i < ARRAY_SIZE(leds); i++) {
> +		if (!leds[i]->rt712 || leds[i]->configured)
> +			continue;
> +
> +		/* The next initialization or resume restores it if the codec is gone =
*/
> +		if (pm < 0 || !READ_ONCE(rt712->hw_init))
> +			break;

[Severity: Medium]
Is the LED restore lost after s2idle resume when ACPI direct_complete is
used?

When the runtime-suspended RT712 slave enters s2idle under direct_complete,
device_suspend() disables runtime PM on the slave and skips
rt712_sdca_dev_system_suspend().  During dpm_resume(), the parent SoundWire
controller resumes first and re-attaches the codec, so rt712_sdca_io_init()
schedules led_work while runtime PM on the slave is still disabled.

If led_work runs before device_resume() re-enables runtime PM,
pm_runtime_resume_and_get() returns -EACCES and led_work aborts without
rescheduling.  Because direct_complete skips rt712_sdca_dev_resume() (and
rt712_sdca_leds_resume()), the mute LEDs stay unconfigured until an
unrelated resume or brightness write.

[ ... ]

> +	if (pin < RT712_GPIO_FIRST_PIN || pin - RT712_GPIO_FIRST_PIN >=3D rt712=
->gpio_chip.ngpio)
> +		return dev_err_probe(dev, -EINVAL, "%s: unsupported GPIO %u\n", prop, =
pin);
> +
> +	offset =3D pin - RT712_GPIO_FIRST_PIN;
> +
> +	other =3D led =3D=3D &rt712->mute_led ? &rt712->micmute_led : &rt712->m=
ute_led;
> +	if (other->rt712 && other->offset =3D=3D offset)
> +		return dev_err_probe(dev, -EBUSY, "%s: GPIO %u already used by the oth=
er LED\n",
> +				     prop, pin);
> +
> +	/* Claim the line now so that no other consumer can take it */
> +	desc =3D gpiochip_request_own_desc(&rt712->gpio_chip, offset, trigger,
> +					 active_low ? GPIO_ACTIVE_LOW : GPIO_ACTIVE_HIGH,
> +					 GPIOD_ASIS);
> +	if (IS_ERR(desc))
> +		return dev_err_probe(dev, PTR_ERR(desc), "%s: failed to request GPIO %=
u\n",
> +				     prop, pin);

[Severity: Low]
Should these use dev_err() instead of dev_err_probe()?

dev_err_probe() is intended for errors returned out of probe, whereas
rt712_sdca_leds_register() intentionally does not fail probe and also emits
a second dev_err() for every non-ENOENT error.

[ ... ]

> +static void rt712_sdca_led_remove(struct rt712_sdca_priv *rt712, struct =
rt712_sdca_led *led)
> +{
> +	struct gpio_desc *desc;
> +
> +	if (!led->rt712)
> +		return;
> +
> +	/* This turns the LED off while the codec and runtime PM are still usab=
le */
> +	led_classdev_unregister(&led->cdev);
> +
> +	scoped_guard(mutex, &rt712->led_lock) {
> +		desc =3D led->desc;
> +		led->desc =3D NULL;
> +		led->rt712 =3D NULL;
> +	}
> +
> +	gpiochip_free_own_desc(desc);
> +}

[Severity: Medium]
Can rt712_sdca_led_work() dereference a freed led->cdev.dev during remove?

rt712_sdca_leds_remove() calls rt712_sdca_led_remove() for both LEDs before
calling cancel_work_sync(&rt712->led_work).  Inside led_classdev_unregister=
(),
device_unregister(led->cdev.dev) frees cdev.dev while led->rt712 is still
non-NULL:

CPU0                              CPU1
rt712_sdca_led_remove()
  led_classdev_unregister()
    device_unregister(cdev.dev)
    /* cdev.dev freed */
                                  rt712_sdca_led_work()
                                    lock(&rt712->led_lock)
                                    leds[i]->rt712 !=3D NULL
                                    rt712_sdca_led_sync() -> err
                                    dev_name(leds[i]->cdev.dev)
                                      <-- use-after-free
                                    unlock(&rt712->led_lock)
  lock(&rt712->led_lock)
  led->rt712 =3D NULL
  unlock(&rt712->led_lock)

If rt712_sdca_led_sync() fails during unplug or unbind in this window,
dev_name(leds[i]->cdev.dev) reads freed memory.

[ ... ]

> +void rt712_sdca_leds_suspend(struct rt712_sdca_priv *rt712)
> +{
> +	/* The work runs runtime PM and must not run while the system suspends =
*/
> +	cancel_work_sync(&rt712->led_work);
> +}

[Severity: Medium]
Can LED callbacks race with system suspend and mbq_regmap cache_only after
rt712_sdca_leds_suspend() returns?

rt712_sdca_dev_system_suspend() runs in device_suspend() while runtime PM is
still enabled (pm_runtime_disable() runs later in device_suspend_late()),
and leds_wq is not freezable.  Without a suspended flag under led_lock,
rt712_sdca_led_set() can still run during system suspend:

- If slave->dev entered suspend in RPM_SUSPENDED, pm_runtime_resume_and_get=
()
  runs rt712_sdca_dev_resume() -> rt712_sdca_leds_resume() and re-schedules
  rt712->led_work after rt712_sdca_leds_suspend() already returned.
- If slave->dev entered suspend in RPM_ACTIVE, rpm_resume() keeps returning
  1 (so pm_runtime_resume_and_get() returns 0) even after
  pm_runtime_disable().  rt712_sdca_led_set() then enters
  rt712_sdca_led_sync() concurrently with or after rt712_sdca_dev_suspend()
  puts mbq_regmap into cache_only, hitting -EBUSY on uncached
  RT712_HDA_LEGACY_CONFIG_CTL0 or doing cache-only writes while setting
  led->configured =3D true.

[ ... ]

> @@ -2103,6 +2407,9 @@ int rt712_sdca_io_init(struct device *dev, struct s=
dw_slave *slave)
>  	if (rt712->hw_init)
>  		return 0;
> =20
> +	/* Keep the LED callbacks away from the codec while it is initialized */
> +	guard(mutex)(&rt712->led_lock);
> +
>  	regcache_cache_only(rt712->regmap, false);
>  	regcache_cache_only(rt712->mbq_regmap, false);
>  	if (rt712->first_hw_init) {

[Severity: Medium]
Can holding led_lock across rt712_sdca_io_init() stall the global leds_wq
workqueue for seconds?

drivers/leds/led-class.c creates a single system-wide ordered workqueue
(leds_wq) shared by all blocking LEDs.  rt712_sdca_io_init() only runs when
hw_init is already false (and SDW_SLAVE_UNATTACHED already drained LED
callbacks under led_lock), yet it holds led_lock across rt712_sdca_reset()
and rt712_sdca_calibration(), which polls with 10-11 ms sleeps for up to
about 2.2 seconds.

Any rt712_sdca_led_set() queued on leds_wq blocks on led_lock for the entire
calibration (or on pm_runtime_resume_and_get() for up to RT712_PROBE_TIMEOU=
T,
5 seconds), delaying unrelated LED updates across the system.  Narrowing
led_lock in rt712_sdca_io_init() to the final hw_init /
rt712_sdca_leds_apply() update and offloading hardware I/O to
rt712->led_work avoids blocking leds_wq.

[Severity: Low]
This isn't a bug, but rt712_sdca_io_init() introduces guard(mutex) while
keeping goto suspend unwinding in the same function.  Per the cleanup API
convention, a function should either use explicit mutex_lock()/mutex_unlock=
()
or convert its unwinding consistently rather than mixing both.

> diff --git a/sound/soc/codecs/rt712-sdca.h b/sound/soc/codecs/rt712-sdca.h
> index 80c50bf2dc900..5969805c0d780 100644
> --- a/sound/soc/codecs/rt712-sdca.h
> +++ b/sound/soc/codecs/rt712-sdca.h
> @@ -15,6 +15,19 @@
>  #include <sound/soc.h>
>  #include <linux/workqueue.h>
>  #include <linux/gpio/driver.h>
> +#include <linux/leds.h>
> +
> +struct rt712_sdca_priv;
> +
> +struct rt712_sdca_led {
> +	struct led_classdev cdev;
> +	struct rt712_sdca_priv *rt712;
> +	struct gpio_desc *desc;
> +	enum led_brightness brightness;
> +	unsigned int offset;
> +	bool active_low;
> +	bool configured;
> +};

[Severity: Low]
Is active_low used anywhere?  rt712_sdca_led_register() stores it, but
gpiolib tracks GPIO_ACTIVE_LOW on desc and nothing ever reads
led->active_low.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054712.1789=
92-1-chris.chiu@canonical.com?part=3D3
