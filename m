Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797641476;
	b=Yz6HjVZIg+2bhU8xCzWWaF7WIS/A+s641+XTnF4d7vNFjAG1Cd5JQl6doBF1qLfVa6Lj
	 +loLPtjIHz6U2ilabDL9OLj04rtwdmvjeIkOL9kulefKZNxARwNoF6fsj7ZkLKYaWaBlb
	 mikVhu+4s6KSVTpafzL8H3WffJnJpvqIEBww9oHHXk9ym34tNTF3vI0uxpfi696G6vUAD
	 JM0s1vdgBb1fQWUCsYEvq499LT6MCmGrPZR9gJO+1XCW5R0Y5RijbKRw9VvtKC6dJrL17
	 DGVE3yPXMsBs71mPoRU6/9A1QdqMqHKdDmM0gAYXHOqiCurU+xVn0Mmky8PfWpAzLFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797641476;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qLQWVyVt1mFP0VjjC0pXcp+hDslcSeg0gfrnbkuuEQw=;
	b=VCI8zfD/irH0zxHaO0m2Jtl6LHk5PISSaMMEl2oT3D+CrrwTB1l5ikojTKtX9tCrm1c4
	 vG3Fj88jJwFGegNWkxi5oH8kXqDmQS4xt2DwvObc4G1jb306X8b0/jWYVDmKo3K9YpP9A
	 2BcrdaIlnv1RuJP+MqmBsvoytVH2JftadYZHUGFVl7ktqLdqMlnnfTqXIsWHFJBR1vlhN
	 NzVqsT1FLmP8TAZ3P45BvWInL2qIIcdRh4klDF5nwDgIoDIoMx1GvMFsm/ol3HsUDy26t
	 GwZyQoJQbZTDhY3EObdeOrKGHh4rLsaY/a9Syvd/d6kFQl74u5Nn5wa/uqVSEKEB1CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7mmUHeB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09EBA606A32D
	for <linux-leds@vger.kernel.org>; Sat, 19 Dec 2026 00:51:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7mmUHeB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 645111F000D9;
	Sat, 19 Dec 2026 00:51:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797641475;
	bh=qLQWVyVt1mFP0VjjC0pXcp+hDslcSeg0gfrnbkuuEQw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S7mmUHeBzfqAAPAengYhvDHQJJdK0vIt3HEoPE9iGJ8dv00TTLUyAEZWCYGZe96hV
	 CIHV0cbY2PTZ6p/37Gd86JpArwelZ044Rxvo9Nfw1wFKfgGTnBqHc+iGuVBs5fxvSn
	 QSY5t9HpdicJmBMAhaTnO/kfzDx9GuUe1QBC9QnNLTumxKfzq9onRiw8BZ3Wl5akdV
	 bgNWlE2qZfeZvqoKHnzronhLKZTbbu9m0UZNQoHmRiIm2QgNgybwKkqz5t9x5XoBl/
	 uYGiw0nAmtQLAfnKN85VS09ARo8SGwj4P0AF/GRDrUKbILNfSg5tp878B3W+EsJvx6
	 6bfqBWRddA5fA==
Message-ID: <sashiko-outbox-278867@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] platform/x86: intel: wmi: Add NUC LED driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Lechner" <dlechner@baylibre.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261218-nuc-led-v1-1-ea49c5eb1174@baylibre.com>
References: <20261218-nuc-led-v1-1-ea49c5eb1174@baylibre.com>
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
Date: Sat, 19 Dec 2026 00:51:14 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] platform/x86: intel-wmi-nuc-led: non-standard multi:power LED
  color prefix
- [Medium] platform/x86: nuc-led: stale cdev->brightness after
  nuc_led_pattern_clear()
- [Medium] platform/x86: nuc-led: insufficient priv->lock scope around
  led->behavior
- [Medium] platform/x86: nuc-led: unlocked brightness write in
  nuc_led_set_behavior()
- [Medium] platform/x86: nuc-led: hardware blink demoted to sw blink
  when channels off
- [Low] platform/x86: intel-wmi-nuc-led: missing depends on DMI in
  Kconfig
- [Low] platform/x86: nuc-led: racy double-read of color via
  nuc_led_color()
- [Low] platform/x86: nuc-led: partial SetState error desyncs HW and
  driver state
--

commit 5e9e294987287dad00d0268893b80c49bf9fd608
Author: David Lechner <dlechner@baylibre.com>

platform/x86: intel: wmi: Add NUC LED driver

This commit adds a WMI driver for the power button and ring LEDs on the
Intel NUC Kit NUC6CAY, registering LEDs configured for SW control in BIOS
as multicolor LEDs with hardware blink and fade pattern support.

> diff --git a/drivers/platform/x86/intel/wmi/Kconfig b/drivers/platform/x8=
6/intel/wmi/Kconfig
> index 8e159f712179d..149218b68a362 100644
> --- a/drivers/platform/x86/intel/wmi/Kconfig
> +++ b/drivers/platform/x86/intel/wmi/Kconfig
> @@ -6,6 +6,19 @@
>  config INTEL_WMI
>  	bool
> =20
> +config INTEL_WMI_NUC_LED
> +	tristate "Intel NUC LED WMI driver"
> +	depends on ACPI_WMI
> +	depends on LEDS_CLASS_MULTICOLOR
> +	select INTEL_WMI

[Severity: Low]
Should INTEL_WMI_NUC_LED also depend on DMI?

nuc_led_probe() unconditionally checks dmi_check_system(nuc_led_dmi_table)
and returns -ENODEV if it fails.  When CONFIG_DMI is disabled under
CONFIG_EXPERT, dmi_check_system() stubs out to 0, so the built driver can
never bind on any hardware.

[ ... ]

> diff --git a/drivers/platform/x86/intel/wmi/nuc-led.c b/drivers/platform/=
x86/intel/wmi/nuc-led.c
> new file mode 100644
> index 0000000000000..2c3c95bd327f8
> --- /dev/null
> +++ b/drivers/platform/x86/intel/wmi/nuc-led.c

[ ... ]

> +static const struct nuc_led_desc nuc_led_descs[] =3D {
> +	{
> +		.id =3D NUC_LED_ID_POWER,
> +		.label =3D "multi:" LED_FUNCTION_POWER,
> +		.num_channels =3D 2,
> +		.channels =3D { LED_COLOR_ID_BLUE, LED_COLOR_ID_AMBER },

[Severity: Medium]
Should the power LED label use "multicolor:" instead of "multi:"?

In drivers/leds/led-core.c, led_colors[LED_COLOR_ID_MULTI] is "multicolor",
which Documentation/leds/leds-class-multicolor.rst and other multicolor
drivers use.  Using "multi:power" here (and in
Documentation/leds/leds-intel-wmi-nuc.rst) introduces a non-standard sysfs
ABI name under /sys/class/leds/.

[ ... ]

> +static int nuc_led_call(struct nuc_led_priv *priv, u32 method_id,
> +			const u8 in[NUC_LED_ARGS_SIZE], u8 out[NUC_LED_ARGS_SIZE])
> +{
> +	u8 args[NUC_LED_ARGS_SIZE];
> +	const struct wmi_buffer input =3D { .length =3D sizeof(args), .data =3D=
 args };
> +	struct wmi_buffer output;
> +	int ret;
> +
> +	memcpy(args, in, sizeof(args));
> +
> +	scoped_guard(mutex, &priv->lock)
> +		ret =3D wmidev_invoke_method(priv->wdev, 0, method_id, &input, &output,
> +					   NUC_LED_ARGS_SIZE);

[Severity: Medium]
Does holding priv->lock only around wmidev_invoke_method() leave
led->behavior and SetState ordering racy across concurrent LED callbacks?

The LED core does not serialize brightness_set_blocking(), blink_set(), and
pattern_set() against each other: set_brightness_delayed() runs without
led_access or trigger locks, and led_delay_on_store() / led_delay_off_store=
()
call led_blink_set() unlocked.

CPU0                              CPU1
nuc_led_set_behavior(led, fade, B)
  led->behavior =3D fade
                                  set_brightness_delayed()
                                    nuc_led_brightness_set(LED_OFF)
                                      nuc_led_update(led, 0)
                                        led->behavior =3D ALWAYS_ON
                                        SetState(0, ALWAYS_ON, 0)
  nuc_led_update(led, B)
    SetState(B, ALWAYS_ON, color)  <-- turns LED back on steady

Because led->behavior is updated outside priv->lock, an intervening LED_OFF
can be overwritten by a steady-on SetState, or a failing SetState can roll
back led->behavior after another caller already sent it to firmware.
Extending priv->lock to cover the full state update in the LED callbacks
would serialize both led->behavior and the WMI call order.

[ ... ]

> +/* The firmware color for the channels that are currently on */
> +static u8 nuc_led_color(struct nuc_led *led)
> +{
> +	unsigned int i;
> +	u8 mask =3D 0;
> +
> +	for (i =3D 0; i < led->mc_cdev.num_colors; i++)
> +		if (led->subleds[i].intensity)
> +			mask |=3D BIT(i);
> +
> +	return led->desc->mask_to_color[mask];
> +}

[Severity: Low]
Can nuc_led_color() observe a transient all-zero state while
multi_intensity_store() updates subled intensities?

multi_intensity_store() updates subled_info[i].intensity one element at a
time under led_cdev->led_access, whereas nuc_led_blink_set() and
nuc_led_pattern_set() call nuc_led_color() without holding led_access and
then call it a second time inside nuc_led_update().

CPU0 (multi_intensity_store)      CPU1 (led_delay_on_store)
subleds[0].intensity =3D 0
                                  nuc_led_blink_set()
                                    nuc_led_color() =3D=3D 0  <-- returns -=
EINVAL
subleds[1].intensity =3D 1

When switching from red (1, 0, 0) to green (0, 1, 0), a concurrent blink or
pattern store can see all channels as 0 and spuriously fail with -EINVAL,
forcing a fallback to software blinking.  Conversely, if all channels are
cleared between the pre-check and nuc_led_update(), the pre-check is
bypassed.

[ ... ]

> +/* Light the LED with a hardware blink or fade. */
> +static int nuc_led_set_behavior(struct nuc_led *led,
> +				enum nuc_led_behavior behavior,
> +				enum led_brightness brightness)
> +{
> +	int ret;
> +
> +	led->behavior =3D behavior;
> +
> +	ret =3D nuc_led_update(led, brightness);
> +	if (ret) {
> +		led->behavior =3D NUC_LED_ALWAYS_ON;
> +		return ret;
> +	}

[Severity: Low]
Does this error path leave the hardware and driver state out of sync when
SetState partially succeeds?

As documented in Documentation/wmi/devices/intel-wmi-nuc-led.rst, SetState
applies brightness, behavior, and color independently, and BIOS versions
before AY0038 reject behaviors 5 to 7 with 0xE4 (-EINVAL).  When
nuc_led_pattern_set() requests a 0.5 Hz or 0.25 Hz fade on such a BIOS,
the firmware still applies the new brightness and color, lighting the LED
steady while nuc_led_set_state() returns -EINVAL and leaves cdev->brightness
unchanged.  Unconditionally resetting led->behavior to NUC_LED_ALWAYS_ON
also discards a previously active hardware behavior retained by the EC.

> +
> +	/*
> +	 * The LED core doesn't record the brightness of a hardware blink or
> +	 * pattern, but reapplies cdev->brightness when the color changes.
> +	 */
> +	led->mc_cdev.led_cdev.brightness =3D brightness;
> +
> +	return 0;
> +}

[Severity: Medium]
Can this unlocked assignment to led_cdev.brightness clobber a concurrent
brightness_store()?

brightness_store() updates led_cdev->brightness synchronously under
led_cdev->led_access and defers the hardware update to set_brightness_work.
nuc_led_set_behavior() writes led_cdev.brightness after the blocking WMI
call without holding led_access:

CPU0 (hw_pattern_store)           CPU1 (brightness_store)
nuc_led_set_behavior(..., 100)
  SetState(100, FADE_1HZ, ...)
                                  lock(&led_cdev->led_access)
                                  led_cdev->brightness =3D 20
                                  schedule set_brightness_work
                                  unlock(&led_cdev->led_access)
  led_cdev.brightness =3D 100  <-- clobbers 20

set_brightness_delayed() then programs 20 into hardware while sysfs
brightness reports 100, and any later multi_intensity write reapplies the
stale 100.

[ ... ]

> +	rate =3D *delay_on =3D=3D *delay_off ? nuc_led_find_rate(*delay_on) : -=
EINVAL;
> +	if (rate < 0 || !nuc_led_color(led)) {
> +		led->behavior =3D NUC_LED_ALWAYS_ON;
> +		return -EINVAL;
> +	}

[Severity: Medium]
Does returning -EINVAL when !nuc_led_color(led) permanently demote a
hardware-supported blink rate to software blinking?

When blink_set() returns -EINVAL, led_blink_setup() falls back to
led_set_software_blink(), setting LED_BLINK_SW and arming blink_timer.
That causes continuous timer wakeups and WMI SetState calls even while all
channels are off, and once a color channel is later enabled via
multi_intensity_store(), the LED core skips led_set_brightness() because
LED_BLINK_SW is set and never retries blink_set().  Since nuc_led_update()
already preserves led->behavior while color is 0, dropping the
!nuc_led_color(led) rejection here would keep hardware blink active.

[ ... ]

> +static int nuc_led_pattern_clear(struct led_classdev *cdev)
> +{
> +	return nuc_led_update(to_nuc_led(cdev), LED_OFF);
> +}

[Severity: Medium]
Should nuc_led_pattern_clear() also reset cdev->brightness to LED_OFF?

nuc_led_set_behavior() records the fade peak brightness in
cdev->brightness, and pattern_trig_store_patterns() calls pattern_clear()
without clearing cdev->brightness when hw_pattern is cleared.  Since the
driver does not implement brightness_get, sysfs brightness continues
reporting the old pattern brightness while the LED is off, and a subsequent
multi_intensity write calls led_set_brightness(led_cdev, led_cdev->brightne=
ss)
and turns the off LED back on steady.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-nuc-led-v1=
-1-ea49c5eb1174@baylibre.com?part=3D1
