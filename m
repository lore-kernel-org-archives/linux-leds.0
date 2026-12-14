Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797222181;
	b=SPL9nF6us1ze+PwZxISVNKV0I6LV963/Fb4KQ1rpeOVP7zYBiS4j+1x41+ot3t8/+B+c
	 bJb15SUYAMrmVpoZAX2fsu9WUzeLWbuhKBOAQLuLCNC4kPdkEreoOS/iY8rR3DeQfNLkS
	 2OECITwZ8mmgdTilkJ0iYDf7SbFjpF7MLK/j4SpKOgL6qMcvht+KZy8nc4xxCozGVAwV4
	 GPH0dLQN/qXlZ6ZAstUJVEUIo2jyJCg6ZpxrKHPw2cSYMwpqBgSFu+4KDj5YdqTS2J7Ki
	 WfQGUF9TIPmEAJ1yKN2q4QAtQegGIk3c4JVS36O6cW4eTp/GlEOC0ZdWTeSF8ZmrxuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222181;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zlWJ2uuufofbjXlPOEtrfNWMz54wIYGd1UV5oriqbk8=;
	b=GmHL9cY1edWxTlMy76PIpAVqBa9kas5Hd9euSmwBy1K+dCpSTcTn7BQSfWGr6dSmRIUk
	 WXIsCVU6ilOj7Upw0o4KxAIcaNlJQ21iJXYsc6Vyg1r8BJGFUmc0+NaPgitgEgkCAGxcl
	 c68ecrU4dSDdvIgISnsj+pwhhaPmLTEVdzxCBqG1vWJWkkd1kKvlMN7pIFxFnkrLcnY/N
	 wHygMwfAmp77S0MpsMoK6bzA8zj0sjUFDpf19vPmmwVyvZriFWfq4uLQzugsrD88cV0TB
	 BV1Q2M5XUfK6GBEg9WJnbw7n81bNyEna6rikY5qM6G71eTSUs5vUKkLNM9ocSIz9lnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jssQc4+6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1962B606A31D
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 04:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jssQc4+6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 667CD1F00936;
	Mon, 14 Dec 2026 04:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797222180;
	bh=zlWJ2uuufofbjXlPOEtrfNWMz54wIYGd1UV5oriqbk8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jssQc4+66IresqQVnGpBzXlHb7HlyMMJcL3fX2jT6t3OpRi+RfiKejvJkdtpajiNz
	 R237B8Ensmzy7qTcSdf0jUmXFDc8yEQSe6Z0KH0fRAqVN3mcXn8gOI0oS1HiEQuz7e
	 +ItID6CFgC7Fa2PzrM346mxhIbYRZOm658kBTRb3NNTG8gKN6MdZRuaJiGXEbtKCP0
	 PlJCl6Do8HUgwx4fGciaHtN1M6xn9SvxVH8jw2ZZGpnet72M3tXtc6RLypl12A1jfV
	 ibl1yeklWpjkHrhnZ9l2EZ37BTjEH9GjL8ZiIuwTWCVFKiLsUOrxM9uwlgGNmznU/e
	 7zXzLostZygLw==
Message-ID: <sashiko-outbox-267790@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] ASoC: rt712-sdca: register mute and mic mute
 LEDs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Chiu" <chris.chiu@canonical.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261214040340.3048851-3-chris.chiu@canonical.com>
References: <20261214040340.3048851-1-chris.chiu@canonical.com>
 <20261214040340.3048851-3-chris.chiu@canonical.com>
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
Date: Mon, 14 Dec 2026 04:22:59 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [Medium] ASoC: rt712-sdca: teardown race and missed LED off in
  rt712_sdca_sdw_remove()
- [Medium] ASoC: rt712-sdca: LED driver bypasses gpiolib ownership and
  couples to GPIOLIB
- [Medium] ASoC: rt712-sdca: regcache_sync() enables GPIO before output
  level on resume
- [Medium] ASoC: rt712-sdca: rt712_sdca_led_set() lacks suspend and
  unattach synchronization
- [Medium] ASoC: rt712-sdca: fwnode_property_read_bool() ignores ACPI
  _DSD integer 0
- [Medium] ASoC: rt712-sdca: led_set_brightness() in led_apply() kills
  software blinking
- [Medium] ASoC: rt712-sdca: lockless brightness read in led_apply()
  clobbers updates
- [Low] ASoC: rt712-sdca: Kconfig selects LEDS_CLASS/SND_CTL_LED without
  GPIOLIB
- [Low] ASoC: rt712-sdca: clearing hw_init in remove() suppresses
  LED_OFF shutdown
- [Low] ASoC: rt712-sdca: redundant rt712_sdca_gpio_direction_out() in
  led_set()
- [Low] ASoC: rt712-sdca: plain unlocked accesses and init ordering on
  rt712->hw_init
--

commit 850b4a8ff5860c688dd3b82fff6c29e4a69338d5
Author: Chris Chiu <chris.chiu@canonical.com>

ASoC: rt712-sdca: register mute and mic mute LEDs

This commit registers speaker mute and mic mute LED class devices backed by
RT712 GPIO3 and GPIO4 when described in the SDCA function expansion node.
It selects LEDS_CLASS and SND_CTL_LED, re-applies remembered brightness
after codec initialization, and clears hw_init in the SoundWire remove
callback.

> diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
> index f4f21560e5a3b..8f219487e3809 100644
> --- a/sound/soc/codecs/Kconfig
> +++ b/sound/soc/codecs/Kconfig
> @@ -2012,6 +2012,8 @@ config SND_SOC_RT711_SDCA_SDW
>  config SND_SOC_RT712_SDCA_SDW
>  	tristate "Realtek RT712 SDCA Codec - SDW"
>  	depends on SOUNDWIRE
> +	select LEDS_CLASS
> +	select SND_CTL_LED
>  	select REGMAP_SOUNDWIRE
>  	select REGMAP_SOUNDWIRE_MBQ

[Severity: Low]
Should these selects be conditional on GPIOLIB, or should LED support drop
its CONFIG_GPIOLIB dependency?

rt712_sdca_init() and rt712_sdca_io_init() gate rt712_sdca_leds_init() and
rt712_sdca_leds_apply() on IS_ENABLED(CONFIG_GPIOLIB), so when
CONFIG_GPIOLIB is disabled Kconfig still pulls in LEDS_CLASS and SND_CTL_LED
while the RT712 LEDs are never registered.

> diff --git a/sound/soc/codecs/rt712-sdca-sdw.c b/sound/soc/codecs/rt712-s=
dca-sdw.c
> index 9b445e50e9eb6..4704c19ff0a9d 100644
> --- a/sound/soc/codecs/rt712-sdca-sdw.c
> +++ b/sound/soc/codecs/rt712-sdca-sdw.c
> @@ -389,6 +389,13 @@ static void rt712_sdca_sdw_remove(struct sdw_slave *=
slave)
>  	cancel_delayed_work_sync(&rt712->jack_detect_work);
>  	cancel_delayed_work_sync(&rt712->jack_btn_check_work);
> =20
> +	/*
> +	 * The devm LED class devices are unregistered after this callback
> +	 * runs; keep their brightness callback from touching hardware or
> +	 * runtime PM.
> +	 */
> +	rt712->hw_init =3D false;
> +
>  	pm_runtime_disable(&slave->dev);

[Severity: Medium]
Can an in-flight set_brightness_work still access mbq_regmap and runtime PM
after pm_runtime_disable() runs here?

The LEDs are registered with devm_led_classdev_register_ext(), so
led_classdev_unregister() and flush_work(&led_cdev->set_brightness_work) do
not run until devres_release_all() after rt712_sdca_sdw_remove() returns.
Clearing rt712->hw_init is not synchronized with rt712_sdca_led_set():

CPU0                              CPU1
rt712_sdca_led_set()
  if (!rt712->hw_init) // false
                                  rt712_sdca_sdw_remove()
                                    rt712->hw_init =3D false
                                    pm_runtime_disable(&slave->dev)
  rt712_sdca_gpio_set()
    pm_runtime_resume_and_get()   // returns -EACCES (ignored) or 0
    rt712_sdca_index_update_bits() <-- I/O while runtime PM is disabled

Because rt712_sdca_gpio_set(), rt712_sdca_gpio_request(), and
rt712_sdca_gpio_direction_out() ignore -EACCES from
pm_runtime_resume_and_get(), CPU0 still acquires gc_lock and performs
regmap I/O after runtime PM is disabled.  Unregistering the LED class
devices before pm_runtime_disable() (or using devm_pm_runtime_enable()
before LED registration) would drain set_brightness_work while runtime PM
is still active.

[Severity: Low]
Does clearing rt712->hw_init before led_classdev_unregister() runs leave
lit mute LEDs stuck on after unbind or module unload?

Because LED_RETAIN_AT_SHUTDOWN is not set, led_classdev_unregister() calls
led_set_brightness(led_cdev, LED_OFF) during devres_release_all(), but
rt712_sdca_led_set() now returns 0 immediately without updating the GPIO.

> diff --git a/sound/soc/codecs/rt712-sdca.c b/sound/soc/codecs/rt712-sdca.c
> index 5ca6f98bad6f7..c13ef2a9733be 100644
> --- a/sound/soc/codecs/rt712-sdca.c
> +++ b/sound/soc/codecs/rt712-sdca.c

[ ... ]

> @@ -269,6 +271,161 @@ static int rt712_sdca_gpio_init(struct rt712_sdca_p=
riv *rt712)
>  	return ret;
>  }
> =20
> +#if IS_REACHABLE(CONFIG_LEDS_CLASS)
> +static int rt712_sdca_led_set(struct led_classdev *cdev, enum led_bright=
ness brightness)
> +{
> +	struct rt712_sdca_led *led =3D container_of(cdev, struct rt712_sdca_led=
, cdev);
> +	struct rt712_sdca_priv *rt712 =3D led->rt712;
> +	int level =3D (!!brightness) ^ led->active_low;
> +	int ret;
> +
> +	/*
> +	 * The request is remembered by the LED core in cdev->brightness
> +	 * and re-applied from rt712_sdca_io_init() once the codec is
> +	 * initialized.
> +	 */
> +	if (!rt712->hw_init)
> +		return 0;
> +
> +	/*
> +	 * Program the output level before enabling the pin as an output
> +	 * so that active-low LEDs do not light up while the pin is being
> +	 * configured.
> +	 */
> +	ret =3D rt712_sdca_gpio_set(&rt712->gpio_chip, led->offset, level);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D rt712_sdca_gpio_request(&rt712->gpio_chip, led->offset);
> +	if (ret)
> +		return ret;
> +
> +	return rt712_sdca_gpio_direction_out(&rt712->gpio_chip, led->offset,
> +					     level);
> +}

[Severity: Medium]
Should the LED driver claim exclusive ownership of its GPIO lines from
gpiolib instead of calling internal gpio_chip callbacks directly?

rt712_sdca_gpio_init() exports GPIO3 and GPIO4 to /dev/gpiochipN, and
rt712_sdca_led_register() only checks conflicts against the other LED.
Because the lines are never claimed (for example via
gpiochip_request_own_desc()), another GPIO consumer can claim and clobber
them without -EBUSY, and can interleave between the three separate gc_lock
sections in rt712_sdca_led_set().

In addition, rt712_sdca_init() and rt712_sdca_io_init() gate LED support on
IS_ENABLED(CONFIG_GPIOLIB) even though LED operations bypass gpiolib, while
Kconfig unconditionally selects LEDS_CLASS and SND_CTL_LED (making the
#else stubs under #if IS_REACHABLE(CONFIG_LEDS_CLASS) unreachable).

[Severity: Medium]
Is rt712_sdca_led_set() synchronized with system suspend and SoundWire
unattach/re-attach?

LED_CORE_SUSPENDRESUME is not set on led->cdev.flags, leds_wq is not
WQ_FREEZABLE, and rt712_sdca_dev_suspend() puts mbq_regmap into cache_only
mode without flushing set_brightness_work or clearing hw_init.  If
set_brightness_work runs during system suspend, the GPIO helpers ignore
-EACCES from pm_runtime_resume_and_get() and call
rt712_sdca_index_update_bits() on cache_only mbq_regmap, which fails with
-EBUSY for GPIO4 because RT712_HDA_LEGACY_CONFIG_CTL0 is not in
rt712_sdca_mbq_defaults.

Between the unlocked hw_init check and the three separate gc_lock sections,
SoundWire unattach and rt712_sdca_io_init() can also run concurrently with
cache_bypass enabled, letting rt712_sdca_vb_io_init() write
RT712_HDA_LEGACY_CONFIG_CTL0 without gc_lock while
rt712_sdca_gpio_request() is doing a read-modify-write on the same
register.

[Severity: Low]
Is the rt712_sdca_gpio_direction_out() call here redundant?

rt712_sdca_gpio_set() already writes RT712_HDA_GPIO_SET_CTL and
rt712_sdca_gpio_request() already sets RT712_HDA_GPIO_DIRECTION_CTL to
output, so calling rt712_sdca_gpio_direction_out() repeats the runtime PM
refcount cycle, gc_lock acquisition, and two SoundWire MBQ writes on every
LED update.

[ ... ]

> +		active_low =3D fwnode_property_read_bool(ext, "realtek,mute-led-active=
-low");

[Severity: Medium]
Will fwnode_property_read_bool() misread an ACPI _DSD integer 0 as true?

In drivers/acpi/property.c, acpi_fwnode_ops.property_read_bool points to
acpi_fwnode_property_present(), which ignores the property value and
returns true whenever the key exists.  ACPI _DSD tables for SoundWire/SDCA
often encode false booleans as integer 0 (compare
mipi_fwnode_property_read_bool() in drivers/soundwire/mipi_disco.c), which
would invert the polarity of both mute LEDs.

Reading the property with fwnode_property_read_u32() when present (treating
non-zero or -ENODATA as true and 0 as false) handles both ACPI integer
booleans and valueless DT properties.

[ ... ]

> +static void rt712_sdca_led_apply(struct rt712_sdca_led *led)
> +{
> +	/*
> +	 * Push the last requested brightness through the LED core so that
> +	 * the re-application is serialized with concurrent brightness
> +	 * updates. Errors are logged by the LED core.
> +	 */
> +	if (led->rt712)
> +		led_set_brightness(&led->cdev, led->cdev.brightness);
> +}

[Severity: Medium]
Does calling led_set_brightness() here terminate active software blinking?

During software blinking, led_timer_function() sets led->cdev.brightness to
0 during the off phase while LED_BLINK_SW stays set.  If the codec
re-attaches during that off phase, led_set_brightness(cdev, 0) sets
LED_BLINK_DISABLE and queues led_stop_software_blink(), permanently
stopping the blink; during the on phase it hits
LED_BLINK_BRIGHTNESS_CHANGE and skips queueing set_brightness_work.
led_classdev_resume() uses led_set_brightness_nopm() instead to avoid
disabling software blinking.

[Severity: Medium]
Can the lockless read of led->cdev.brightness overwrite a concurrent mute
state update?

Neither led_set_brightness() nor led_trigger_event() holds a lock that
serializes brightness updates, so rt712_sdca_led_apply() can pass a stale
value back into the LED core:

CPU0                              CPU1
rt712_sdca_led_apply()
  val =3D led->cdev.brightness // 0
                                  led_trigger_event(..., 1)
                                    led_set_brightness(cdev, 1)
                                      cdev->brightness =3D 1
                                      queue_work(set_brightness_work)
  led_set_brightness(cdev, 0)
    cdev->brightness =3D 0          <-- overwrites new state back to 0

Both the physical LED and sysfs cdev->brightness then remain out of sync
with the ALSA mute state until the next mute toggle.

[ ... ]

> @@ -1894,9 +2051,9 @@ int rt712_sdca_init(struct device *dev, struct regm=
ap *regmap,
>  	INIT_DELAYED_WORK(&rt712->jack_detect_work, rt712_sdca_jack_detect_hand=
ler);
>  	INIT_DELAYED_WORK(&rt712->jack_btn_check_work, rt712_sdca_btn_check_han=
dler);
> =20
> -	/* initialize GPIOs */
> -	if (IS_ENABLED(CONFIG_GPIOLIB))
> -		rt712_sdca_gpio_init(rt712);
> +	/* initialize GPIOs and the LEDs wired to them */
> +	if (IS_ENABLED(CONFIG_GPIOLIB) && !rt712_sdca_gpio_init(rt712))
> +		rt712_sdca_leds_init(rt712);
> =20
>  	/*
>  	 * Mark hw_init to false

[Severity: Low]
Can rt712_sdca_leds_init() trigger a data race on rt712->hw_init before
rt712->hw_init =3D false is written?

devm_led_classdev_register_ext() activates the default audio trigger via
led_trigger_set_default(), which can immediately queue set_brightness_work
to read rt712->hw_init in rt712_sdca_led_set() concurrently with the plain
store below it.  Across runtime transitions as well, rt712->hw_init is
accessed without READ_ONCE()/WRITE_ONCE() or a lock between
rt712_sdca_led_set() and rt712_sdca_io_init(), rt712_sdca_update_status(),
and rt712_sdca_sdw_remove().

[ ... ]

> @@ -2172,6 +2329,9 @@ int rt712_sdca_io_init(struct device *dev, struct s=
dw_slave *slave)
>  	/* Mark Slave initialization complete */
>  	rt712->hw_init =3D true;
> =20
> +	if (IS_ENABLED(CONFIG_GPIOLIB))
> +		rt712_sdca_leds_apply(rt712);
> +
>  	dev_dbg(&slave->dev, "%s hw_init complete\n", __func__);

[Severity: Medium]
Does regcache_sync() on resume momentarily glitch active-low LEDs on?

rt712_sdca_io_init() marks mbq_regmap dirty and queues LED re-application
asynchronously via led_set_brightness(), while rt712_sdca_dev_resume()
synchronously runs regcache_sync(rt712->mbq_regmap).  The GPIO registers
(0x6100009, 0x610000a, 0x610000b) are non-volatile and REGCACHE_MAPLE syncs
them in ascending address order, so RT712_HDA_GPIO_EN_CTL and
RT712_HDA_GPIO_DIRECTION_CTL are written before RT712_HDA_GPIO_SET_CTL.
Because the reset default of RT712_HDA_GPIO_SET_CTL (0x0020) has bits 3 and
4 cleared to 0, active-low LEDs are driven on until 0x610000b is synced.

In addition, if brightness changed while hw_init was false,
rt712_sdca_led_set() skipped updating the cache, so regcache_sync() replays
the stale pre-suspend state until set_brightness_work runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214040340.3048=
851-1-chris.chiu@canonical.com?part=3D2
