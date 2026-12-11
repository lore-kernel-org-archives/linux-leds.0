Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008242;
	b=JavZx1dwQFeEAhssraWvWjbSuWUfZM8cno5yLkXg8scrtEWjO1g3FC/448IbocQFFgd7
	 5zPyo74/Gsxg9eDqVurEqPraCk2coL9vPK9qc1j+xxxp+6++TTK2AqVMFacPJjbZvK3+M
	 APv+/ENHBAyg3xWTFrQSUE2hrADi85fAC0lm5J7vntsFK9RmVaOBgDPo3L0fh6tszdSsJ
	 ERvfV1+1LHoE1gB3OyrE6SgJMUMmiV0KB2sj+yZMOxGcqRRdSWvG5B814Xoa8nsAmsqg3
	 2RxsdD+4Gn0U+LR5qNL7Y84zZMK9gGvxJ3Zkw56m+3JRnx0EDH6C6Bp3giHox/o2uNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008242;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8tzdHsIPrHclBNR3HVIWSZdETIrVRp088v4qSClOg7Y=;
	b=GfuLa77zExHb1tJRfSUXTiBRZgLftrjRgsq5PKga5IjobIpRzHxiAAfHzQsJNaHMOpcI
	 ohUOnX+awLMAMAAUiRyHxE5ezugePSDY9mSvaQc/vUqX6Dj/zMzqnDv4H1qFBZR+68TD2
	 qHixHHnIlyYJGH8aUFQ7/4Ayh6sd3Ts8GtHYaQ4UFMl9R7n0/lTLEQYTOdQWmiTYAin3e
	 WA1/sfpFTSAa/CbwsQnU2FZxFjnVG3CXH3TXVHFVya6JvOI/vutgPmO8s8LTnmdxABN6B
	 5621z1cNtsF1bLmDNhAMG7naMt2TkKTZ9XhP5ioedlrcxGRto4nppxN/uc45pyvRLTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Eic/tVlN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B9C2606A31A;
	Fri, 11 Dec 2026 16:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eic/tVlN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB9091F01564;
	Fri, 11 Dec 2026 16:57:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008242;
	bh=8tzdHsIPrHclBNR3HVIWSZdETIrVRp088v4qSClOg7Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Eic/tVlNKJzD8wcMnDPh+JkIXCbv5QZ8rFlEux7rVU9Aes868I8Eu6kVBldam86sy
	 8RcKfh9s303Mh4sVFPKGFAZ5g2+kcD9ydIsejOytGa8GO2JBoTLQIb6xCDEkbisV52
	 SdmYq3dNUUROyBy3oouNtAWFoten2UEcghMkXYYsORwtoVhbP8EQ/OajlTy2Vx1iZJ
	 DHC78gUT7HsKUELrF+CJdLY58e0TWCkVGXi+BEJIz9zTE0gEYeL0/fOKvw05uJnGxM
	 D6i6wWVA1TcuYX0AkBganIs+ryxGWmiM/iHi6fItDERmg+5fBEcBGx9eyCZIk4foGQ
	 a93DG9UZ1E8Eg==
Message-ID: <sashiko-outbox-264027@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 3/4] net: dsa: lan9303: add LED support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Louvel" <paul.louvel@bootlin.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261210-lan9303-leds-feature-v1-3-9919377d2b93@bootlin.com>
References: <20261210-lan9303-leds-feature-v1-0-9919377d2b93@bootlin.com>
 <20261210-lan9303-leds-feature-v1-3-9919377d2b93@bootlin.com>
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
Date: Fri, 11 Dec 2026 16:57:21 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] net: dsa: lan9303: lan9303_hw_control_is_supported() returns
  preset index
- [High] net: dsa: lan9303: missing LED teardown before switch removal
  and chip reset
- [Medium] net: dsa: lan9303: lan9303_hw_control_is_supported() mutates
  offload state
- [Medium] net: dsa: lan9303: lan9303_hw_control_set() clears state
  without disabling LED
- [Medium] net: dsa: lan9303: lan9303_hw_control_get() sets en on
  unsupported preset
- [Medium] net: dsa: lan9303: default-state keep skips LAN9303_LED_CFG
  state sync
- [Low] net: dsa: lan9303: Kconfig/Makefile force lan9303_leds.o
  built-in
- [Low] net: dsa: lan9303: lan9303_hw_control_set() mixes guard() and
  goto
- [Low] net: dsa: lan9303: missing error rollback in lan9303_led_setup()
--

commit 3073cd1b446b687eba5d3c143587ea788bb05eff
Author: Paul Louvel <paul.louvel@bootlin.com>

net: dsa: lan9303: add LED support

This commit adds LED class support for the Microchip LAN9303 and LAN9354
switches, exposing their six LED pins with hardware netdev trigger offload
via LED_FUN presets and GPIO fallback.

> diff --git a/drivers/net/dsa/Kconfig b/drivers/net/dsa/Kconfig
> index d62f0cccf13d5..8f041254367cc 100644
> --- a/drivers/net/dsa/Kconfig
> +++ b/drivers/net/dsa/Kconfig
> @@ -131,6 +131,15 @@ config NET_DSA_SMSC_LAN9303
>  	  This enables support for the Microchip LAN9303/LAN9354 3 port ethernet
>  	  switch chips.
> =20
> +config NET_DSA_SMSC_LAN9303_LEDS
> +	bool "LED support for Microchip LAN9303/LAN9354"
> +	default y
> +	depends on NET_DSA_SMSC_LAN9303
> +	depends on LEDS_CLASS=3Dy
> +	help
> +	  This enables support for the LEDs connected to the Microchip
> +	  LAN9303/LAN9354 switch.
> +
> diff --git a/drivers/net/dsa/Makefile b/drivers/net/dsa/Makefile
> index 7e637d56b35c8..763ae3fa47bd1 100644
> --- a/drivers/net/dsa/Makefile
> +++ b/drivers/net/dsa/Makefile
> @@ -9,6 +9,7 @@ obj-$(CONFIG_NET_DSA_MT7628) +=3D mt7628.o
>  obj-$(CONFIG_NET_DSA_MV88E6060) +=3D mv88e6060.o
>  obj-$(CONFIG_NET_DSA_RZN1_A5PSW) +=3D rzn1_a5psw.o
>  obj-$(CONFIG_NET_DSA_SMSC_LAN9303) +=3D lan9303-core.o
> +obj-$(CONFIG_NET_DSA_SMSC_LAN9303_LEDS) +=3D lan9303_leds.o
>  obj-$(CONFIG_NET_DSA_SMSC_LAN9303_I2C) +=3D lan9303_i2c.o
>  obj-$(CONFIG_NET_DSA_SMSC_LAN9303_MDIO) +=3D lan9303_mdio.o
>  obj-$(CONFIG_NET_DSA_VITESSE_VSC73XX) +=3D vitesse-vsc73xx-core.o

[Severity: Low]
Should NET_DSA_SMSC_LAN9303_LEDS stay modular when NET_DSA_SMSC_LAN9303=3Dm
and allow LEDS_CLASS=3Dm?

Because NET_DSA_SMSC_LAN9303_LEDS is a bool with default y and
obj-$(CONFIG_NET_DSA_SMSC_LAN9303_LEDS) +=3D lan9303_leds.o, lan9303_leds.o
and its EXPORT_SYMBOL_GPL(lan9303_leds_setup) are linked into vmlinux even
when NET_DSA_SMSC_LAN9303=3Dm, while depends on LEDS_CLASS=3Dy disables LED
support when LEDS_CLASS=3Dm.  Linking lan9303_leds.o into the lan9303-core
module and depending on LEDS_CLASS=3Dy || LEDS_CLASS=3DNET_DSA_SMSC_LAN9303
would avoid both.

> diff --git a/drivers/net/dsa/lan9303-core.c b/drivers/net/dsa/lan9303-cor=
e.c
> index 17189bda07c8b..82ff06c1bc89e 100644
> --- a/drivers/net/dsa/lan9303-core.c
> +++ b/drivers/net/dsa/lan9303-core.c

[ ... ]

> @@ -1485,6 +1492,12 @@ int lan9303_probe(struct lan9303 *chip, struct dev=
ice_node *np)
>  		return ret;
>  	}
> =20
> +#ifdef CONFIG_NET_DSA_SMSC_LAN9303_LEDS
> +	ret =3D lan9303_leds_setup(chip);
> +	if (ret)
> +		dev_err(chip->dev, "failed to setup LEDs: %d\n", ret);
> +#endif
> +
>  	return 0;
>  }
>  EXPORT_SYMBOL(lan9303_probe);

[Severity: High]
Can lan9303_remove() free the DSA switch structures and assert reset while
the LED class devices are still registered?

lan9303_led_setup() registers LEDs with devm_led_classdev_register_ext(), so
led_classdev_unregister() runs in device_unbind_cleanup() only after
lan9303_remove() returns.  In between, lan9303_remove() calls
dsa_unregister_switch(chip->ds), which frees chip->ds->dst and all dsa_port
entries while leaving chip->ds non-NULL:

CPU0                              CPU1
lan9303_remove()
  dsa_unregister_switch(chip->ds)
    dsa_switch_release_ports(ds)
    dsa_tree_put(dst)
      kfree(dst)
  gpiod_set_value_cansleep(...)
                                  netdev_led_attr_store()
                                    can_hw_control()
                                      lan9303_hw_control_get_device()
                                        dsa_to_port(chip->ds, ...)
                                          <-- use-after-free
device_unbind_cleanup()
  devm_led_classdev_release()
    led_classdev_unregister()

Even without a concurrent sysfs access, led_classdev_unregister() turns the
LED off via lan9303_brightness_set_blocking() -> lan9303_gpio_set() after
gpiod_set_value_cansleep(chip->reset_gpio, 1) has already asserted hardware
reset, issuing regmap writes to a chip held in reset.  Unregistering the LE=
Ds
explicitly before dsa_unregister_switch() in lan9303_remove() would avoid
both issues.

> diff --git a/drivers/net/dsa/lan9303_leds.c b/drivers/net/dsa/lan9303_led=
s.c
> new file mode 100644
> index 0000000000000..8e3f8501e6aa1
> --- /dev/null
> +++ b/drivers/net/dsa/lan9303_leds.c

[ ... ]

> +static int __maybe_unused lan9303_hw_control_is_supported(struct led_cla=
ssdev *led_cdev,
> +							  unsigned long flags)
> +{
> +	struct lan9303_led *target =3D to_lan9303_led(led_cdev);
> +	struct lan9303 *chip =3D target->chip;
> +	int ret;
> +
> +	guard(mutex)(&chip->led_mutex);
> +
> +	ret =3D lan9303_led_find_preset(chip, target, flags);
> +	if (ret < 0) {
> +		target->en =3D false;
> +		target->flags =3D 0;
> +
> +		return ret;
> +	}
> +
> +	target->en =3D true;
> +	target->flags =3D flags;

[Severity: Medium]
Should lan9303_hw_control_is_supported() leave target->en and target->flags
unchanged?

This callback is a capability check invoked by ledtrig-netdev before
set_baseline_state() updates hardware, and chip->led_mutex is dropped in
between.  When a hardware-offloaded LED switches to an unsupported mode,
clearing target->en here lets another LED reprogram the shared LED_FUN field
before asynchronous set_brightness_work runs lan9303_gpio_set() to disable
the pin.

Conversely, when a software-blinking LED transitions to hardware offload,
set_baseline_state() flushes set_brightness_work before calling
hw_control_set():

CPU0                              CPU1
lan9303_hw_control_is_supported()
  target->en =3D true
set_baseline_state()
  flush_work(&set_brightness_work)
    lan9303_gpio_set()
      target->en =3D false
                                  lan9303_hw_control_set(other, ...)
                                    commits incompatible LED_FUN
  lan9303_hw_control_set(target)
    returns -EOPNOTSUPP  <-- ignored by set_baseline_state()

Because set_baseline_state() ignores the error from hw_control_set(),
trigger_data->hw_control stays true while the LED remains in GPIO mode.

> +
> +	return ret;
> +}

[Severity: High]
Should lan9303_hw_control_is_supported() return 0 on success instead of the
preset index from lan9303_led_find_preset()?

Per struct led_classdev, hw_control_is_supported() must return 0 when the
flags are supported.  In drivers/leds/trigger/ledtrig-netdev.c:
can_hw_control(), any positive preset index (1..2 on LAN9303, 1..5 on
LAN9354) hits if (ret), logs "Current mode check failed with error N", and
falls back to software blinking while target->en was already set to true.

> +static int __maybe_unused lan9303_hw_control_get(struct led_classdev *le=
d_cdev,
> +						 unsigned long *flagsp)
> +{

[ ... ]

> +	preset =3D (val & chip->led_variant->fun_mask) >> chip->led_variant->fu=
n_shift;
> +	en =3D (val & BIT(led->led_num)) !=3D 0;
> +
> +	if (en)
> +		*flagsp =3D chip->led_variant->preset_to_flags[preset][led->led_num];
> +	else
> +		*flagsp =3D 0;
> +
> +	led->en =3D en;
> +	led->flags =3D *flagsp;
> +
> +	return 0;
> +}

[Severity: Medium]
What happens in lan9303_hw_control_get() if hardware has BIT(led->led_num)
set while LED_FUN points to a preset whose table entry is 0 (such as preset
2 on LED2/LED5, preset 3 on LAN9303, or presets 6/7 on LAN9354)?

Setting led->en =3D true with led->flags =3D 0 and returning 0 leaves the n=
etdev
trigger in hw_control mode with mode 0, and makes lan9303_led_find_preset()
require preset_to_flags[preset][other->led_num] =3D=3D 0 for this LED.  Eve=
ry
other LED on the switch is then blocked from selecting compatible hardware
presets until this LED is forced into GPIO mode.

[ ... ]

> +static int __maybe_unused lan9303_hw_control_set(struct led_classdev *le=
d_cdev, unsigned long flags)
> +{
> +	struct lan9303_led *led =3D to_lan9303_led(led_cdev);
> +	struct lan9303 *chip =3D led->chip;
> +	unsigned int bits, mask;
> +	int preset, ret;
> +
> +	guard(mutex)(&chip->led_mutex);
> +
> +	ret =3D lan9303_led_find_preset(chip, led, flags);
> +	if (unlikely(ret < 0))
> +		goto fail;

[Severity: Low]
This isn't a bug, but lan9303_hw_control_set() mixes scope-based
guard(mutex) with goto-based error handling.  Handling the error paths
directly without goto, or using mutex_lock()/mutex_unlock(), matches the
cleanup API convention.

> +	preset =3D ret;
> +
> +	/* Enable the associated pin as LED output and select the function. */
> +	mask =3D chip->led_variant->fun_mask | BIT(led->led_num);
> +	bits =3D (preset << chip->led_variant->fun_shift) | BIT(led->led_num);
> +
> +	/*
> +	 * If the LED is offloaded to hardware, open-drain/open-source depends
> +	 * upon the strap value sampled at reset.
> +	 */
> +	ret =3D regmap_update_bits(chip->regmap, LAN9303_LED_CFG, mask, bits);
> +	if (ret)
> +		goto fail;
> +
> +	led->en =3D true;
> +	led->flags =3D flags;
> +
> +	return 0;
> +
> +fail:
> +	led->en =3D false;
> +	led->flags =3D 0;
> +
> +	return ret;
> +}

[Severity: Medium]
Can the fail path in lan9303_hw_control_set() desynchronize led->en from
LAN9303_LED_CFG?

If this LED is already hardware-enabled and either lan9303_led_find_preset()
or regmap_update_bits() fails, fail: clears led->en and led->flags without
clearing BIT(led->led_num) in hardware, and set_baseline_state() ignores the
error.  Subsequent preset lookups on other LEDs will then skip this pin and
can overwrite the shared LED_FUN field underneath it.

[ ... ]

> +static int lan9303_led_set_default_state(struct lan9303_led *led, struct=
 fwnode_handle *fwnode)
> +{
> +	struct led_classdev *led_cdev =3D &led->cdev;
> +	enum led_default_state state;
> +
> +	state =3D led_init_default_state_get(fwnode);
> +
> +	switch (state) {
> +	case LEDS_DEFSTATE_KEEP:
> +		return 0;
> +	case LEDS_DEFSTATE_OFF:
> +	case LEDS_DEFSTATE_ON:
> +		led_cdev->brightness =3D state =3D=3D LEDS_DEFSTATE_ON;
> +		break;
> +	}
> +
> +	return lan9303_brightness_set_blocking(led_cdev, led_cdev->brightness);
> +}

[Severity: Medium]
Does the LEDS_DEFSTATE_KEEP path leave led->en, led->flags, and
led_cdev->brightness out of sync with the hardware registers?

Because lan9303_led_setup() zero-initializes struct lan9303_led and does not
reset LAN9303_LED_CFG, an LED configured with default-state =3D "keep" keeps
led->en =3D false if the netdev trigger is not attached.  Configuring hardw=
are
offload on any other LED will then skip it in lan9303_led_find_preset() and
silently overwrite the shared LED_FUN field; kept GPIO-mode LEDs will also
report brightness 0 since no brightness_get callback is implemented.

> +static int lan9303_led_setup(struct lan9303 *priv, int port_num, struct =
fwnode_handle *fwnode)
> +{

[ ... ]

> +	led =3D devm_kzalloc(dev, sizeof(*led), GFP_KERNEL);
> +	if (!led)
> +		return -ENOMEM;
> +
> +	led->chip =3D priv;
> +	led->port_num =3D port_num;
> +	led->led_num =3D lan9303_led_pin(port_num, led_num);
> +	led->active_low =3D !fwnode_property_read_bool(fwnode, "active-high");
> +
> +	mutex_lock(&priv->led_mutex);
> +	if (priv->leds[led->led_num]) {
> +		mutex_unlock(&priv->led_mutex);
> +		dev_err(dev, "LED %u for port %d already configured\n", led_num, port_=
num);
> +		return -EEXIST;
> +	}
> +	priv->leds[led->led_num] =3D led;
> +	mutex_unlock(&priv->led_mutex);

[ ... ]

> +	ret =3D lan9303_led_set_default_state(led, fwnode);
> +	if (ret) {
> +		dev_err(dev, "Failed to apply default state to LED %u for port %d: %d\=
n", led_num,
> +			port_num, ret);
> +		return ret;
> +	}
> +
> +	snprintf(name, sizeof(name), LAN9303_NAME "-%u:%02d:%02u", priv->ds->in=
dex, port_num,
> +		 led_num);
> +
> +	init_data.fwnode =3D fwnode;
> +	init_data.devicename =3D name;
> +	init_data.default_label =3D ":port";
> +	init_data.devname_mandatory =3D true;
> +
> +	ret =3D devm_led_classdev_register_ext(dev, led_cdev, &init_data);
> +	if (ret) {
> +		dev_err(dev, "Failed to register LED %s: %d\n", name, ret);
> +		return ret;
> +	}

[Severity: Low]
Does lan9303_led_setup() leak the devm_kzalloc() allocation until unbind and
leave a stale entry in priv->leds[] when setup fails?

lan9303_leds_setup_port() ignores errors from lan9303_led_setup() so probe
succeeds with partial LED configuration.  Allocating led before checking
priv->leds[led->led_num] leaves it allocated on -EEXIST, and failing in
lan9303_led_set_default_state() or devm_led_classdev_register_ext() neither
clears priv->leds[led->led_num] under priv->led_mutex nor frees led with
devm_kfree().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-lan9303-le=
ds-feature-v1-0-9919377d2b93@bootlin.com?part=3D3
