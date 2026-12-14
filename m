Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275217;
	b=uI75OmfTbyxgH7wc9wvo9sVdjy2A6PHbCY0z9IBNlsZzvxLAuJYzILhLP5nZH04TpY3/
	 RHME7uriHzQQ/o11bvmp9vKW1nwpTjoKBYLQbAxWb8am2S5klO6LFME+eYUPPrjx3Bx1w
	 An5QV/Ywc36XdoRcdGImjoC8sDa0DNG+QHikE+CIgAvMchvVNspnWyS2ZDwWSxdQGQPW8
	 faMK72oaNCB1bjh1VDuQW+p8lTrn4OFmx+8cYJo0ybMl/SmQuWMcSVSVgKSZtD1buXaVM
	 MC9vghvFN4Vza4/KafSBCZ9iy4q0e6GAbst6lYtr8zooZKIXv9nsodzJ6yc+ScO3Nng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275217;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=SzpA+Q1br5oaQDIq8yX5exjio12zSEHCSFz/qpSkqBo=;
	b=k/CgFVd9OGCmQwNnX2wcV5fOXFv/Z8cBUtt3iYoQqtwGtawJ+2rM56XUDuVzgwm4W5x9
	 UhypscSY7yUiwsuO8k23H25+KiDJYrimzvX+tsY4TGOujIA0KHXFe84M+jp8CYNsBm0U8
	 IIu3Hg3DEtsZu7zkDKYXMrtqixJ8FD7RtcWOhW1XeQCuN69OSDIZF1H9gJepy7JXTecp7
	 PAioExCYRbV+3IHStDt4fHSpyiO2n6LsUg+dJ732BaiHhKORBwDq3FnTHFJgo68/crEU/
	 kJhGTGvo12ui3ilNzc42e5VCKQ3urMZeU5wHeN10MkwdwuGYqgw/vXYqee3DRzaHJLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BpifnVKH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250BA606A321;
	Mon, 14 Dec 2026 19:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BpifnVKH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 340C91F01567;
	Mon, 14 Dec 2026 19:06:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797275216;
	bh=SzpA+Q1br5oaQDIq8yX5exjio12zSEHCSFz/qpSkqBo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BpifnVKHj+km+8TtRWM0uNZMkWUry9xIF8VgzPWzrgS3WTwWlFNJPZyDJRiKd3ZqX
	 qbrl4mv7JHQUmX0i2Bm/Q58wo1MDMPaQrPWUE3027niPS0e9fgFSL9zNWWQrdIR42y
	 j/8VpQetGGp+qBmoQpAZ0csrVoigBIHHC2P3UPeJOhITTv9J6EcKrtfUnUxRgN5M31
	 4z7EHYMqd0vMAg6KzejQTV+JcRBrEJhpo326+54JgkWZY4JzIRGyNhe519NgkVhrj3
	 Ae+YULHYlmSw/0PCR3l/0CnvJUNVqk6HBSOUIHsIDRfPtlE66Obth2y6boVp6w5z+P
	 GeSIMewM3WD5g==
Subject: Re: [PATCH net-next 3/4] net: dsa: lan9303: add LED support
From: netdev-bot+sashiko@kernel.org
To: paul.louvel@bootlin.com
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, Frank.Li@nxp.com, lee@kernel.org,
 pavel@kernel.org, griffin@kroah.com, linusw@kernel.org, brgl@kernel.org,
 woojung.huh@microchip.com, UNGLinuxDriver@microchip.com,
 maxime.chevallier@bootlin.com, miquel.raynal@bootlin.com,
 thomas.petazzoni@bootlin.com, pascal.eberhard@se.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-leds@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org
Date: Mon, 14 Dec 2026 19:06:54 +0000
Message-ID: <179727521474.3136.6973814837243208708@kernel.org>
In-Reply-To: <20261210-lan9303-leds-feature-v1-3-9919377d2b93@bootlin.com>
References: <20261210-lan9303-leds-feature-v1-3-9919377d2b93@bootlin.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 12 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 3 · Low: 8

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] This is a use-after-free during driver unbind.
- [Medium] lan9303_hw_control_is_supported() in
  drivers/net/dsa/lan9303_leds.c returns the preset index from…
- [Medium] LED_FUN in LED_CFG is one global field, and every pin whose
  LED_EN bit is set follows it.
- [Medium] net: dsa: lan9303: lan9303_hw_control_set() clears state
  without disabling LED
- [Low] The commit message says the LAN9303/LAN9354 'have six LED pins,
  three per external port, and two for the CPU port'.
- [Low] NET_DSA_SMSC_LAN9303_LEDS is a 'bool' with 'default y' that
  depends on the tristate NET_DSA_SMSC_LAN9303, and…
- [Low] The LED nodes in smsc,lan9303.yaml use $ref
  /schemas/leds/common.yaml, which defines two separate opt-in booleans,…
- [Low] The kernel-doc for struct lan9303_led describes '@active_low:
  open-drain / push-pull', i.e. a buffer-type setting.
- [Low] lan9303_led_setup() stores the new LED in
  priv->leds[led->led_num] (line 342) before…
- [Low] On unbind, lan9303_remove() asserts the hardware reset GPIO
  (gpiod_set_value_cansleep(chip->reset_gpio, 1), line 1516) before the…
- [Low] lan9303_gpio_set() clears the LED_EN bit first (line 126), which
  hands the pin from the LED block to the GPIO block.
- [Low] net: dsa: lan9303: lan9303_hw_control_set() mixes guard() and
  goto

--

net: dsa: lan9303: add LED support

This commit exposes the six LAN9303/LAN9354 LED pins through the LED
class. The netdev trigger can offload link, activity, speed and duplex
indications to the global LED_FUN preset, and the driver falls back to
software control when no preset matches. It also records the detected
chip kind so the right LED_FUN mask and mapping are used for each chip.

> The LAN9303 and LAN9354 have six LED pins, three per external port, and
> two for the CPU port.

[Severity: Low]
Is this description accurate? Three per external port plus two for the CPU
port adds up to eight pins, not six.

The code only handles six pins on the two external ports.
LAN9303_NBR_LEDS is 6, LAN9303_NBR_PORTS is 2, and lan9303_led_setup()
rejects any port_num outside 1..2.

The binding added earlier in the series ("dt-bindings: net: dsa: lan9303:
document LED subnodes") also only allows leds under port@[1-2].

Could the commit message be corrected, or explain why the CPU port is not
covered?

> diff --git a/drivers/net/dsa/Kconfig b/drivers/net/dsa/Kconfig
> index d62f0cccf13d5..8f041254367cc 100644
> --- a/drivers/net/dsa/Kconfig
> +++ b/drivers/net/dsa/Kconfig
> @@ -131,6 +131,15 @@ config NET_DSA_SMSC_LAN9303
>  	  This enables support for the Microchip LAN9303/LAN9354 3 port ethernet
>  	  switch chips.
>  
> +config NET_DSA_SMSC_LAN9303_LEDS
> +	bool "LED support for Microchip LAN9303/LAN9354"
> +	default y
> +	depends on NET_DSA_SMSC_LAN9303
> +	depends on LEDS_CLASS=y

[ ... ]

> diff --git a/drivers/net/dsa/Makefile b/drivers/net/dsa/Makefile
> index 7e637d56b35c8..763ae3fa47bd1 100644
> --- a/drivers/net/dsa/Makefile
> +++ b/drivers/net/dsa/Makefile
> @@ -9,6 +9,7 @@ obj-$(CONFIG_NET_DSA_MT7628) += mt7628.o
>  obj-$(CONFIG_NET_DSA_MV88E6060) += mv88e6060.o
>  obj-$(CONFIG_NET_DSA_RZN1_A5PSW) += rzn1_a5psw.o
>  obj-$(CONFIG_NET_DSA_SMSC_LAN9303) += lan9303-core.o
> +obj-$(CONFIG_NET_DSA_SMSC_LAN9303_LEDS) += lan9303_leds.o

[Severity: Low]
With NET_DSA_SMSC_LAN9303=m, does this link lan9303_leds.o into vmlinux?

The option is a bool that defaults to y, so this line becomes obj-y. The
LED code is then built in and exports lan9303_leds_setup() to the
lan9303-core.ko module.

The LEDS_CLASS=y dependency also rules out LEDS_CLASS=m with a modular
driver.

Other DSA drivers link the LED file into the driver module instead. For
example, mv88e6xxx uses:

    mv88e6xxx-$(CONFIG_NET_DSA_MV88E6XXX_LEDS) += leds.o

together with "depends on LEDS_CLASS=y || LEDS_CLASS=NET_DSA_MV88E6XXX".
qca8k, rtl8366rb and yt921x do the same. Would that pattern work here?

The later commit "net: dsa: lan9303: move driver under microchip/" moves
these lines into drivers/net/dsa/microchip/lan9303/ but leaves this
behaviour unchanged.

[ ... ]

> diff --git a/drivers/net/dsa/lan9303_leds.c b/drivers/net/dsa/lan9303_leds.c
> new file mode 100644
> index 0000000000000..8e3f8501e6aa1
> --- /dev/null
> +++ b/drivers/net/dsa/lan9303_leds.c
> @@ -0,0 +1,544 @@

[ ... ]

> + * @en: offloaded to hardware
> + * @active_low: open-drain / push-pull
> + */

[Severity: Low]
Is this kernel-doc accurate for active_low?

lan9303_led_setup() fills the field from the DT "active-high" property.
lan9303_gpio_set() then uses it both to select the GPIO_CFG buffer type
and to invert the value written to GPIO_DATA_DIR. The comment only
mentions the buffer type.

[ ... ]

> +		for (i = 0; i < LAN9303_NBR_LEDS; i++) {
> +			other = chip->leds[i];
> +
> +			/* Skip LEDs not configured, self, and those not offloaded to hardware. */
> +			if (!other || other == target || !other->en)
> +				continue;

[Severity: Medium]
Can this pick a preset that changes the function of pins the hardware is
still driving?

LED_FUN is one global field. Every pin with its LED_EN bit set in LED_CFG
follows it, but this loop only checks pins that have a chip->leds[] entry
with en set.

Pins with no DT child node never get a chip->leds[] entry. They still
follow LED_FUN if strap or bootloader set their LED_EN bit.

For default-state = "keep", lan9303_led_set_default_state() returns
early:

	case LEDS_DEFSTATE_KEEP:
		return 0;

The lan9303_led is allocated with devm_kzalloc(), so en is false and flags
is 0. Nothing reads LED_CFG at probe to sync them, so the pin stays in
hardware LED mode while the driver treats it as not offloaded.

Suppose the netdev trigger then offloads another LED with a mode that
needs a different preset, for example "link_10 tx rx" (preset 1).
lan9303_hw_control_set() writes the new LED_FUN:

	ret = regmap_update_bits(chip->regmap, LAN9303_LED_CFG, mask, bits);

Wouldn't that silently turn a Link/Activity pin into a Speed or FD/COL
pin?

[ ... ]

> +static int lan9303_gpio_set(struct led_classdev *led_cdev, unsigned int value)
> +{
> +	struct lan9303_led *led = to_lan9303_led(led_cdev);
> +	unsigned int mask, val, gpio = led->led_num;
> +	struct lan9303 *chip = led->chip;
> +	int ret;
> +
> +	/* Enables the associated pin as GPIO output. */
> +	ret = regmap_clear_bits(chip->regmap, LAN9303_LED_CFG, BIT(gpio));
> +	if (ret)
> +		return ret;

[Severity: Medium]
If this LED is already offloaded, can this error path leave the
driver's view of the pin out of sync with the hardware?

On entry, the pin's LED_EN bit in LAN9303_LED_CFG may already be set
by an earlier successful call. lan9303_led_find_preset() can now
return -EOPNOTSUPP, for example because another LED changed mode
between can_hw_control() and this call. regmap_update_bits() can also
fail.

In either case the fail label sets led->en to false and led->flags to
0. It leaves the LED_EN bit set and LED_FUN unchanged.

set_baseline_state() in drivers/leds/trigger/ledtrig-netdev.c ignores
the return value of hw_control_set(). The trigger therefore keeps
trigger_data->hw_control set and never falls back to software
blinking. The pin keeps following LED_FUN in hardware.

>From then on, lan9303_led_find_preset() skips this LED because en is
false. Offloading another LED can then pick a different preset and
rewrite the global LED_FUN field underneath this pin. Wouldn't the pin
then show a function nobody asked for?

Should the fail path keep the previous en and flags values? Or should
it hand the pin back to GPIO control by clearing LED_EN, so the cached
state matches the hardware?

[Severity: Low]
Can clearing LED_EN first make the LED glitch when control passes from
hardware to software?

Clearing LED_EN hands the pin to the GPIO block. GPIO_CFG (buffer type,
and 1588_EN on LAN9354) and GPIO_DATA_DIR (direction and data) are only
programmed after more MDIO/I2C read-modify-write cycles.

Until then, the pin follows its previous GPIO configuration. That is
typically input after reset, or the 1588 event output on LAN9354.

Would programming GPIO_CFG and GPIO_DATA_DIR before clearing LED_EN
avoid this? The function also repeats all three read-modify-writes on
every software brightness change.

[ ... ]

> +static int __maybe_unused lan9303_hw_control_is_supported(struct led_classdev *led_cdev,
> +							  unsigned long flags)
> +{
> +	struct lan9303_led *target = to_lan9303_led(led_cdev);
> +	struct lan9303 *chip = target->chip;
> +	int ret;
> +
> +	guard(mutex)(&chip->led_mutex);
> +
> +	ret = lan9303_led_find_preset(chip, target, flags);
> +	if (ret < 0) {
> +		target->en = false;
> +		target->flags = 0;
> +
> +		return ret;
> +	}
> +
> +	target->en = true;
> +	target->flags = flags;
> +
> +	return ret;
> +}

[Severity: Low]
This function takes chip->led_mutex with guard(mutex) and then handles
errors through goto fail.

The lock is still released correctly, because neither goto jumps over
the guard declaration. However, include/linux/cleanup.h asks that
goto-based cleanup and scope-based helpers are never mixed in the same
function.

Could the error handling be done inline instead? For example, a small
helper could clear led->en and led->flags before each return.
Alternatively, this function could use plain mutex_lock() and
mutex_unlock() and keep the label.

[Severity: Medium]
Should this return 0 on success? lan9303_led_find_preset() returns the
preset index. include/linux/leds.h documents hw_control_is_supported as:

	 * Return 0 on success. Return -EOPNOTSUPP when the passed flags are not
	 * supported and software fallback needs to be used.

can_hw_control() in drivers/leds/trigger/ledtrig-netdev.c treats any
other non-zero value as an error:

	ret = led_cdev->hw_control_is_supported(led_cdev, trigger_data->mode);
	/* Fall back to software blinking if not supported */
	if (ret == -EOPNOTSUPP)
		return false;
	if (ret) {
		dev_warn(led_cdev->dev,
			 "Current mode check failed with error %d\n", ret);
		return false;
	}

That means only preset 0 modes can be offloaded. Any mode that this
patch's tables put at preset 1 or higher falls back to software and logs
this warning every time it is checked. Examples are T_LINK10_ACT,
T_LINK100_ACT, T_LINK_ACT on LED1/LED4, and LAN9354 presets 3 to 5.

This callback also sets target->en and target->flags without programming
the hardware. Until the software path calls lan9303_gpio_set() and clears
them, lan9303_led_find_preset() treats this LED as offloaded when other
LEDs pick a preset. Won't that wrongly restrict their choice?

[ ... ]

> +static struct device __maybe_unused *lan9303_hw_control_get_device(struct led_classdev *led_cdev)
> +{
> +	struct lan9303_led *led = to_lan9303_led(led_cdev);
> +	struct lan9303 *chip = led->chip;
> +	struct dsa_port *dp;
> +
> +	if (!chip->ds)
> +		return NULL;
> +
> +	dp = dsa_to_port(chip->ds, led->port_num);
> +	if (!dp)
> +		return NULL;
> +
> +	return dp->user ? &dp->user->dev : NULL;
> +}

[Severity: High]
Can this be called after the DSA tree has been freed during unbind?

The LEDs are registered with devm_led_classdev_register_ext() on
priv->ds->dev, which is chip->dev. They are only unregistered at devres
release, after the remove callback returns.

lan9303_remove() calls this first:

	dsa_unregister_switch(chip->ds);

That ends up in dsa_switch_remove():

	dsa_tree_teardown(dst);
	dsa_switch_release_ports(ds);
	dsa_tree_put(dst);

This unregisters the user netdevs, frees each dsa_port and drops the last
reference on dst. ds->dst still points at the freed tree.

During that window, the LED sysfs attributes still work. Writing "netdev"
to the trigger attribute goes through netdev_trig_activate(). Writing a
mode attribute goes through can_hw_control()->validate_net_dev(). Both
call this function, and dsa_to_port() walks the freed tree:

	struct dsa_switch_tree *dst = ds->dst;
	...
	list_for_each_entry(dp, &dst->ports, list)

Isn't that a use-after-free on dst and the ports? The trigger would then
also call dev_name() on a user netdev that may already be freed.

Would unregistering the LEDs before dsa_unregister_switch() avoid this?

[ ... ]

> +	led->chip = priv;
> +	led->port_num = port_num;
> +	led->led_num = lan9303_led_pin(port_num, led_num);
> +	led->active_low = !fwnode_property_read_bool(fwnode, "active-high");

[Severity: Low]
Is active-low meant to be the default when neither polarity property is
set?

The LED nodes reference leds/common.yaml, which defines "active-high" and
"active-low" as separate opt-in booleans with no default. "active-low" is
never read here.

lan9303_gpio_set() also uses active_low to choose the GPIO_CFG buffer
type. An LED node with no polarity property therefore gets inverted
polarity and a different drive mode. In the binding example, port@1
led@2 and both port@2 LEDs have no polarity property.

Could the smsc,lan9303.yaml binding document this default, or could the
driver honour "active-low"?

> +
> +	mutex_lock(&priv->led_mutex);
> +	if (priv->leds[led->led_num]) {
> +		mutex_unlock(&priv->led_mutex);
> +		dev_err(dev, "LED %u for port %d already configured\n", led_num, port_num);
> +		return -EEXIST;
> +	}
> +	priv->leds[led->led_num] = led;
> +	mutex_unlock(&priv->led_mutex);

[Severity: Low]
Should this slot be cleared when a later step fails? Both
lan9303_led_set_default_state() and devm_led_classdev_register_ext()
below can fail, and neither error path resets priv->leds[led->led_num].

The unregistered lan9303_led then stays in chip->leds[] for the rest of
the binding. lan9303_led_find_preset() still dereferences it and only
skips it because en is false. Any later attempt to configure that pin
returns -EEXIST.

Publishing the pointer only after registration succeeds would avoid
this.

[ ... ]

> +	ret = devm_led_classdev_register_ext(dev, led_cdev, &init_data);
> +	if (ret) {
> +		dev_err(dev, "Failed to register LED %s: %d\n", name, ret);
> +		return ret;
> +	}

[Severity: Low]
Does devres teardown of these LEDs access the chip after it has been put
in reset? lan9303_remove() ends with:

	/* assert reset to the whole device to prevent it from doing anything */
	gpiod_set_value_cansleep(chip->reset_gpio, 1);

Only after that does devres call led_classdev_unregister(), which sets
LED_OFF and flushes set_brightness_work. Since only
brightness_set_blocking is provided, that runs:

lan9303_brightness_set_blocking()
  lan9303_gpio_set()

These are read-modify-write cycles on LED_CFG, GPIO_CFG and
GPIO_DATA_DIR of a chip held in reset.

Over I2C the accesses fail, and set_brightness_delayed_set_brightness()
logs "Setting an LED's brightness failed". Its LED_UNREGISTERING check
only suppresses -ENODEV with LED_HW_PLUGGABLE, so it does not cover this.
Over MDIO the reads return garbage.

Could the LEDs be unregistered or quiesced before reset is asserted?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210-lan9303-leds-feature-v1-0-9919377d2b93%40bootlin.com
