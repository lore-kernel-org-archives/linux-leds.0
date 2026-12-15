Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321524;
	b=xvmLVF50Okq9tAftL9OPJK2OJFf46RMDHj6CjwuCR8zOSU1ARoKG8SoGwbcLvctPkk66
	 eDluBNPUrtXzRGzQqBtvA58Pcf3GvHGkvC/9f8DpNXmPPa4OGmwZoo0k4AQUlVPHcoB+Z
	 VjTcYGoRljCvcAVfDlDLp8+5rOklVhcRMjNHP9MqM3M6CUEucyuP3PBEKGR1jDtfgHvVo
	 ztgQ8Q+hjf2URDvzeXO629I4V+MSbr4tVl3BsJOnxNHzFGMPyRSf/7kn4ge9AqX6Oc7ud
	 fuusuCzgSKI+oXBMIjUFicQfirXQMAoZsnEkWX0glb5pGQbqpXzUEKoiUmtu2K3Mp6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321524;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GLUjvWn8bIXKw7v7jpdwT4tF21EdZCVkgiHNWQre7vU=;
	b=YgZDbNZwWm4c6o7DH+3S4pj5sNuUlENqR1by21UuhAfBd8e3uOG8KxGuNSzkZpxsTiuP
	 kgiQ9b0tC3a5/9TRJ0LK2jajmB3hEF5zFbR00YXN6P0g6jkCQwfzQrkv73jztDuXs/Avq
	 BcL7+TsjTKUb8+4Am60yg0iV8BU+W4guyh/nyxXL3eJDVIzMXjHnMXP0qERxNXKP2Ane4
	 snpBJuLvkb0ib3KN7KuQN+qoO+u7UjU8txSSZhnsqUsENxbf2/4XtkVrm7gs+3HavwS+A
	 qDVQWYD/EmXET8u7UCcdYqvszarC/daHAPZ9VaJ0WmnqvtdDZQoTWuPiKx8i9hTyPzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUvgPEjW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9763D606A31D;
	Tue, 15 Dec 2026 07:58:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUvgPEjW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6DC91F00936;
	Tue, 15 Dec 2026 07:58:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797321524;
	bh=GLUjvWn8bIXKw7v7jpdwT4tF21EdZCVkgiHNWQre7vU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NUvgPEjWNdjEM+2bW1W5keOr5Qy3gaInlgmj8Y+BlloTiwIcKlujT5Ba3Eh8ZMPYI
	 QH5fpEfvpSmjdhBc8lrvi7LN/fUIIIs+9ZKC/+iexcRftV0YuLDRV9mByQ5IC44hvO
	 ktI1OgD3RPAXCBpJDDzHuueXpqH05Vm6ml1VsLL+hAholXIwdxqzMBco/++zRzqcn1
	 4RjSZ3R/yJ11B3tzlsLSrkhCfx1pn0RFT+ASit+/rRwtvyfm99o/PImt6y2HpuPgQP
	 sFLAhRXNPlxhI1ztKNSxF3bL9nNXC5Enau3DnqAHsISFZjCTr70k1DhIDWgCymY1RE
	 imY4TobwEw7hA==
Subject: Re: [PATCH net-next] net: dsa: b53: add LED support for BCM53125
From: netdev-bot+sashiko@kernel.org
To: joseph@telaak.dev
Cc: florian.fainelli@broadcom.com, jonas.gorski@gmail.com, andrew@lunn.ch,
 olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, linux@armlinux.org.uk, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, lee@kernel.org, linux-leds@vger.kernel.org
Date: Tue, 15 Dec 2026 07:58:43 +0000
Message-ID: <179732152323.3136.1066908171572098645@kernel.org>
In-Reply-To: <20261211-b53-leds-v1-1-7570fd4b1a87@telaak.dev>
References: <20261211-b53-leds-v1-1-7570fd4b1a87@telaak.dev>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 8 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 4 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Asking for the function an LED already shows can fail or cause
  a rewrite.
- [Medium] The choice of function word is made twice, in two separate
  led_mutex critical sections.
- [Medium] net: dsa: b53: UAF on dp->user in
  b53_led_hw_control_get_device() on teardown
- [Medium] net: dsa: b53: NULL deref on dp->user in
  b53_led_hw_control_get_device()
- [Low] b53_port_setup_leds() sets `dev->led_ports |= BIT(port)` (line
  969) whenever the port has a `leds` child node.
- [Low] b53_port_setup_leds() sets only
  hw_control_is_supported/set/get/get_device, with no brightness_set,…
- [Low] b53_led_hw_control_set() writes, in order, FUNC_CTL(plan.set) (if
  rewrite), FUNC_MAP, MODE_MAP(0), MODE_MAP(1) and EN_MAP.
- [Low] net: dsa: b53: per-port led_ports claim races with probe on
  earlier ports

--

net: dsa: b53: add LED support for BCM53125

This patch registers the port LEDs found under a user port's "leds" DT
node as LED class devices that the netdev trigger can offload. Each port
is given one of the two shared LED function words. A word used by another
port with LED nodes is never rewritten. Only the BCM53125 is enabled.

> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
> index ee2d27732c0c8..c287c6d7f6704 100644
> --- a/drivers/net/dsa/b53/b53_common.c
> +++ b/drivers/net/dsa/b53/b53_common.c

[ ... ]

> @@ -664,6 +666,372 @@ static void b53_eee_enable_set(struct dsa_switch *ds, int port, bool enable)

[ ... ]

> +static int b53_led_plan(struct b53_led *led, unsigned long rules,
> +			struct b53_led_plan *plan)
> +{

[ ... ]

> +	/* The order of the LEDs fixes the order of the bits */
> +	num_leds = dev->ports[led->port].num_leds;
> +	plan->word = 0;
> +	for (i = 0; i < num_leds; i++) {
> +		u16 bit = i == led->index ? func :
> +				b53_led_nth_func(word[cur], i);
> +
> +		if (!bit) {
> +			if (i < led->index)
> +				return -EOPNOTSUPP;
> +			break;
> +		}
> +		if (prev && bit >= prev)
> +			return -EOPNOTSUPP;
> +		plan->word |= bit;
> +		prev = bit;
> +	}
> +
> +	all = (en | dev->led_ports) & ~BIT(led->port);
> +	users[0] = all & ~map;
> +	users[1] = all & map;
> +	for (i = 0; i < 2; i++) {
> +		led_users[i] = users[i] & dev->led_ports;
> +		rank[i] = b53_led_word_rank(word[i], plan->word, users[i],
> +					    led_users[i]);
> +	}

[Severity: Medium]
Does this plan still work when the request is for the function the LED
already shows?

plan->word is cut down to num_leds functions, but b53_led_word_rank()
only returns 0 when all 16 bits match:

	if (word == new)
		return 0;

If the port's strap word has more functions set than the port has LED
nodes, a request for the LED's current function never gets rank 0. It is
handled as a request for a new word.

b53_led_hw_control_get() reports the function from the full word.
netdev_trig_activate() stores that as trigger_data->mode with hw_control
set. On each NETDEV_UP, netdev_trig_notify() calls can_hw_control(),
which comes back into b53_led_plan() with that same mode.

Take ports A, B and C, each with one LED node, all on a strap word 0 with
two or more functions. C offloads a different function and moves to the
free word 1. On A's next link up:

  word 0: used by B (LED port), differs from the cut word -> rank 3
  word 1: used by C (LED port), differs from the cut word -> rank 3

b53_led_hw_control_is_supported() then returns -EOPNOTSUPP and the
trigger drops hw_control, even though the LED already shows that mode.
b53_led_hw_control_set(), called from set_baseline_state() on netdev
events, also fails here and logs the "not offloaded" warning.

With only A and B, the same no-op request instead rewrites the free
word 1 and moves A to it. That uses up the spare word and drops the
extra functions from A's word without any need.

Should rank 0 compare only the functions this port's LEDs actually show?

[ ... ]

> +static int b53_led_hw_control_set(struct led_classdev *ldev,
> +				  unsigned long rules)
> +{

[ ... ]

> +	mutex_lock(&dev->led_mutex);
> +	ret = b53_led_plan(led, rules, &plan);
> +	if (ret) {
> +		dev_warn_ratelimited(dev->dev,
> +				     "port %d LED %u: rules %#lx not offloaded\n",
> +				     led->port, led->index, rules);
> +		goto out;
> +	}

[Severity: Medium]
Can this plan differ from the one b53_led_hw_control_is_supported()
already approved?

The netdev trigger calls hw_control_is_supported() through
can_hw_control(). That takes led_mutex, plans and drops the lock. Later,
set_baseline_state() calls hw_control_set(), which plans again from
registers it reads fresh. LEDs on other ports can change FUNC_MAP and
FUNC_CTL in between, because the trigger only serialises per LED.

For example, with LED ports A, B and C on word 0 and word 1 free:

  A: is_supported() sees word 1 free (rank 1) -> ok
  B: is_supported() sees word 1 free (rank 1) -> ok
  B: hw_control_set() takes word 1
  A: hw_control_set() sees word 1 used by B, word 0 used by C
     -> -EOPNOTSUPP

set_baseline_state() ignores the return value:

	led_cdev->hw_control_set(led_cdev, trigger_data->mode);

The trigger then keeps hw_control and the new mode, while the hardware
still shows the old function.

Does this leave trigger_data->mode out of sync with what
b53_led_hw_control_get() reports?

> +
> +	if (plan.rewrite) {
> +		ret = b53_write16(dev, B53_CTRL_PAGE,
> +				  B53_LED_FUNC_CTL(plan.set), plan.word);
> +		if (ret)
> +			goto out;
> +	}
> +	ret = b53_write16(dev, B53_CTRL_PAGE, B53_LED_FUNC_MAP, plan.map);
> +	if (ret)
> +		goto out;
> +
> +	/* The mode is per port, not per LED: auto lets the function drive */
> +	for (i = 0; i < 2; i++) {
> +		ret = b53_read16(dev, B53_CTRL_PAGE, B53_LED_MODE_MAP(i), &val);
> +		if (ret)
> +			goto out;
> +		ret = b53_write16(dev, B53_CTRL_PAGE, B53_LED_MODE_MAP(i),
> +				  val | BIT(led->port));
> +		if (ret)
> +			goto out;
> +	}

[Severity: Low]
This isn't necessarily a bug, but nothing is rolled back if a bus error
hits partway through these writes.

If the MODE_MAP(1) write fails after MODE_MAP(0) succeeded, the port's
2-bit mode is left at an intermediate value. FUNC_CTL(plan.set) may also
have been rewritten already, under other ports that share that word.

The error is returned to the caller, and a failing MDIO/SPI bus would
probably make rollback writes fail too, so this may be fine as it is.

[ ... ]

> +static int b53_port_setup_leds(struct b53_device *dev, int port)
> +{

[ ... ]

> +	for_each_available_child_of_node_scoped(leds, np) {
> +		if (of_property_read_u32(np, "reg", &reg) ||
> +		    reg >= B53_LEDS_PER_PORT || test_and_set_bit(reg, &seen)) {
> +			dev_warn(dev->dev, "port %d: ignoring invalid LED %pOF\n",
> +				 port, np);
> +			continue;
> +		}
> +		num_leds = max_t(u8, num_leds, reg + 1);
> +	}
> +	p->num_leds = num_leds;
> +
> +	init_data.default_label = ":port";
> +	init_data.devname_mandatory = true;
> +
> +	/* Claim the port's word before any of its LEDs can be offloaded */
> +	mutex_lock(&dev->led_mutex);
> +	dev->led_ports |= BIT(port);
> +	mutex_unlock(&dev->led_mutex);

[Severity: Low]
Can one port's LEDs be offloaded before the later ports have claimed
their bits in led_ports?

dsa_tree_setup_ports() calls dsa_port_setup() on the user ports one
at a time. For each port, that covers two steps: .port_setup, which
registers the LEDs here, and dsa_user_create(), which registers the
user netdev and can sleep in dsa_user_phy_setup(). Port 0's LEDs and
netdev are therefore visible to userspace, and to udev rules reacting
to their uevents, while the later user ports have not reached
b53_port_setup_leds() yet.

If port 0's LED is offloaded in that window, b53_led_plan() builds
led_users[] without those later ports. A word that port 0 shares with
a later port that has LED nodes then ranks 1 or 2 instead of 3, and
b53_led_hw_control_set() can rewrite it in place. Once the later port
is set up, its LEDs show port 0's functions. The commit message says
a word used by another port with LED nodes is never rewritten.

This needs root and a narrow probe-time window, so it is minor. Would
it work to fill in led_ports for every user port with LED nodes from
b53_setup()? That runs before dsa_tree_setup_ports(), and dp->type
and dp->dn are already set for every port by then.

[Severity: Low]
Should this bit be set only when at least one LED is found?

The port is added to led_ports whenever it has a leds child node, even
when num_leds is 0. This happens with an empty leds {} node, with only
disabled children, or with only children whose reg is missing or out of
range. In those cases the second loop registers nothing, ret stays 0, and
this cleanup is skipped:

	if (ret)
		b53_port_teardown_leds(dev, port);

b53_led_plan() then treats the port as a protected LED user:

	led_users[i] = users[i] & dev->led_ports;

b53_led_word_rank() returns 3 for whichever word that port selects. Any
offload request from a real LED port that needs that word fails with
-EOPNOTSUPP.

The led_ports field comment ("ports with LEDs") and the commit message
say this protection is for ports with LEDs. A port with no leds node at
all only gets rank 2.

[ ... ]

> +		led->dev = dev;
> +		led->port = port;
> +		led->index = reg;
> +		led->cdev.max_brightness = 1;
> +		led->cdev.hw_control_trigger = "netdev";
> +		led->cdev.hw_control_is_supported =
> +					b53_led_hw_control_is_supported;
> +		led->cdev.hw_control_set = b53_led_hw_control_set;
> +		led->cdev.hw_control_get = b53_led_hw_control_get;
> +		led->cdev.hw_control_get_device = b53_led_hw_control_get_device;

[Severity: Low]
This isn't a bug, and the commit message documents it, but these LEDs
have no brightness_set, brightness_set_blocking or blink_set callbacks.

The hw_control_set documentation in include/linux/leds.h says hardware
control is turned off by setting LED_OFF through brightness_set(). So
these LEDs never leave hardware control. When the trigger is removed,
FUNC_CTL, EN_MAP and MODE_MAP keep their values.

b53_led_hw_control_is_supported() also only returns -EOPNOTSUPP for
unsupported modes. The mode stored by the netdev trigger can then differ
from what the LED shows.

ledtrig-netdev.c does handle LEDs without brightness ops, and the
per-port mode maps rule out per-LED off and blink, so this looks
deliberate. Could a short comment near this setup say so?

[ ... ]

> @@ -693,10 +1061,18 @@ int b53_setup_port(struct dsa_switch *ds, int port)
>  		b53_write8(dev, B53_CTRL_PAGE, B53_PD_MODE_CTRL_25, reg);
>  	}
>  
> +	if (dsa_is_user_port(ds, port))
> +		return b53_port_setup_leds(dev, port);
> +
>  	return 0;
>  }
>  EXPORT_SYMBOL(b53_setup_port);
>  
> +static void b53_teardown_port(struct dsa_switch *ds, int port)
> +{
> +	b53_port_teardown_leds(ds->priv, port);
> +}
> +
>  int b53_enable_port(struct dsa_switch *ds, int port, struct phy_device *phy)
>  {
>  	struct b53_device *dev = ds->priv;

[Severity: Medium]
Can this hand the netdev trigger a net_device that has no name yet?

The LEDs are registered from .port_setup, which dsa_port_setup()
calls through dsa_port_devlink_setup() before dsa_user_create().
dsa_user_create() sets port->user early, before dsa_user_phy_setup(),
which can sleep, and before rtnl_lock() and register_netdevice().
Until register_netdevice() reaches netdev_register_kobject() and
calls dev_set_name(), dev_name() of &user_dev->dev is NULL.

The LEDs are already in sysfs and have sent their uevents by then, so
an admin or a udev rule can write netdev to the trigger attribute in
that window. netdev_trig_activate() gets a non-NULL device back from
b53_led_hw_control_get_device() and takes dev_name() of it. It then
passes the NULL straight to strlen(), which oopses.

A non-NULL dp->user doesn't mean the netdev is registered. Would it be
better to register the LEDs only once the user netdev exists, or to
also check the netdev's registration state here? I'm not sure the
second is enough without rtnl_lock, so how would you order this?

[Severity: Medium]
Can the netdev trigger reach a freed net_device through
b53_led_hw_control_get_device() during teardown?

dsa_port_teardown() destroys the user netdev first. Only then does it
call dsa_port_devlink_teardown(), which is what reaches
.port_teardown:

  dsa_port_teardown()
    dsa_user_destroy(dp->user)
      unregister_netdevice()
      free_netdev()
    dp->user = NULL
    dsa_port_devlink_teardown()
      b53_teardown_port()
        b53_port_teardown_leds()
          led_classdev_unregister()

The LED class devices stay in sysfs through all of this. If netdev is
written to an LED's trigger attribute after free_netdev() but before
dp->user is cleared, netdev_trig_activate() calls
b53_led_hw_control_get_device(). That reads dp->user without a lock
or a reference and returns &dp->user->dev. netdev_trig_activate()
then runs dev_name() and strlen() on the freed device. The error path
of dsa_user_create() has the same order: free_netdev() runs before
port->user is cleared, and the LEDs are only unregistered afterwards
from dsa_port_devlink_teardown().

The trigger path only holds the LED's own locks, not rtnl_lock or
dsa2_mutex, so nothing on the DSA side keeps it out.

Unbinding the switch needs root, but this is still a use-after-free.
Could the LEDs be unregistered before the user netdev is destroyed,
or could the callback pin the netdev somehow? I'm not sure where in
DSA that ordering is best fixed, so I'd like to hear what you think.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211-b53-leds-v1-1-7570fd4b1a87%40telaak.dev
