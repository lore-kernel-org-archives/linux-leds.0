Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797058821;
	b=qMVAElM0RMxij6E0y85ZfXVyZJHBTErvr+1fkGyyQTIZ269WH2XhJ07lk0nL7xLwheNG
	 1qk9p7qsSghPhtjXRZDnGF4Uit59A75O3FtpGBbyASDSCLftEuZRwMxNTqW0r0n3LikyS
	 htd10YPFcHqz00+Qnm98ZYwoKZvlsJjkDopTh/IsYzr4rmWFs2l69VU/ndi4tqMZrfTqB
	 surSETBzNnBKMPhJMIjHPZKVLwLufyOko2TxSaA/s3EcNs5RaM7be2qxX6n/KCn7MSdYd
	 Whjuu3FVOxLV09EbKMCiaLJ2aFAbU+lW7oPrjetkYiSEUNrz+6gfwKVLZ06cZl+T+vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058821;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ASUI5fVVdBlW8LDvelGiGrsW9Qidtjel+jC80GSDpNc=;
	b=242KacVvcEh+NzYp2NM8/Ag57crCv3WxdOBOFs4nyVOVwyhWHv29HYsIB6yFWh61JJ1L
	 dmCkmPJaF++WQUaWBDA6khNj/6SYFl+grCd/0ptaYciGIEA3TAgG8sQxrJkqmugLUHPNG
	 GnGI6jVHs6b43Ac3ufzFsBvgy4uSvGgW6e2SXuj3eKjeIxVx3J2VeXLMiLuVtcBoCCXnC
	 zHX1pZoIfIA6jn3J60UPehdBh6VHZy904o0jMHtCmhhHe1bYSOe+ro+z91PeTCLcjnz7h
	 AZZ+9M9gMfQy2uT5iNgDNVyistpjhimjkMW4slEAAVc1V96t8ePoKHqO6VMaBIoXGHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJJY5HVv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01EF606A31D
	for <linux-leds@vger.kernel.org>; Sat, 12 Dec 2026 07:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJJY5HVv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C5E01F00936;
	Sat, 12 Dec 2026 07:00:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797058820;
	bh=ASUI5fVVdBlW8LDvelGiGrsW9Qidtjel+jC80GSDpNc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fJJY5HVvyg+ri5eFErNIXpQwl0kUSAukSH6oUumqDj93pyZoVRnNBGBubgLaXC2Q7
	 2sR1eaCk4UjQWwEg8WRuZE2rm+r/nRSNExQTJ8rMRhB4+8fF8/2auHhxihfp6zFCNR
	 a82K7JA9Bh0h2LlO8oNvpXBxLKr34OEPhx5u7pWaWEiphDNhV7O3vLhTgb5HSOVz9U
	 GkFstq0WT1ddjzeTIWcRYX29Y1RDgYunVhSOBsZ8uYuYvYpG2LcSrJ8rcmnH1vD3gU
	 x9+ZNGkZI/9aL8WN/y+i8cpWIjfWbxfMFx6KIHDlXt0SZejxpIzIUA04k0nMGI5Eje
	 u2/lLIJ52iCxQ==
Message-ID: <sashiko-outbox-265147@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next] net: dsa: b53: add LED support for BCM53125
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261211-b53-leds-v1-1-7570fd4b1a87@telaak.dev>
References: <20261211-b53-leds-v1-1-7570fd4b1a87@telaak.dev>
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
Date: Sat, 12 Dec 2026 07:00:19 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] net: dsa: b53: exact word match in b53_led_plan() breaks LED
  word sharing
- [Medium] net: dsa: b53: b53_port_setup_leds() pins led_ports when
  num_leds is zero
- [Medium] net: dsa: b53: UAF on dp->user in
  b53_led_hw_control_get_device() on teardown
- [Medium] net: dsa: b53: NULL deref on dp->user in
  b53_led_hw_control_get_device()
- [Medium] b53: TOCTOU race between LED hw_control_is_supported() and
  hw_control_set()
- [Low] net: dsa: b53: per-port led_ports claim races with probe on
  earlier ports
--

commit 4aeb84d8349b32eb0ffe0fffb66866c204807900
Author: Joseph Telaak <joseph@telaak.dev>

net: dsa: b53: add LED support for BCM53125

This commit adds hardware-offloaded port LED support for BCM53125
switches via the netdev LED trigger, sharing the switch's two 16-bit LED
function words across user ports.

> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_c=
ommon.c
> index ee2d27732c0c8..c287c6d7f6704 100644
> --- a/drivers/net/dsa/b53/b53_common.c
> +++ b/drivers/net/dsa/b53/b53_common.c

[ ... ]

> +static int b53_led_word_rank(u16 word, u16 new, u16 users, u16 led_users)
> +{
> +	if (word =3D=3D new)
> +		return 0;

[ ... ]

> +	/* The order of the LEDs fixes the order of the bits */
> +	num_leds =3D dev->ports[led->port].num_leds;
> +	plan->word =3D 0;
> +	for (i =3D 0; i < num_leds; i++) {
> +		u16 bit =3D i =3D=3D led->index ? func :
> +				b53_led_nth_func(word[cur], i);
> +
> +		if (!bit) {
> +			if (i < led->index)
> +				return -EOPNOTSUPP;
> +			break;
> +		}
> +		if (prev && bit >=3D prev)
> +			return -EOPNOTSUPP;
> +		plan->word |=3D bit;
> +		prev =3D bit;
> +	}
> +
> +	all =3D (en | dev->led_ports) & ~BIT(led->port);
> +	users[0] =3D all & ~map;
> +	users[1] =3D all & map;
> +	for (i =3D 0; i < 2; i++) {
> +		led_users[i] =3D users[i] & dev->led_ports;
> +		rank[i] =3D b53_led_word_rank(word[i], plan->word, users[i],
> +					    led_users[i]);
> +	}
> +	if (rank[cur] =3D=3D 3 && rank[!cur] =3D=3D 3)
> +		return -EOPNOTSUPP;
> +
> +	plan->set =3D rank[!cur] < rank[cur] ? !cur : cur;
> +	plan->rewrite =3D word[plan->set] !=3D plan->word;

[Severity: Medium]
Does exact equality in b53_led_word_rank() reject a function word that
already displays the requested rules?

plan->word only keeps the top num_leds set bits from word[cur],
discarding any lower bits.  When a port has fewer DT LEDs than bits set
in its hardware word (for example a multi-bit strap default or a word
shared with a port that has more LEDs), word[cur] !=3D plan->word even
though the top num_leds bits already match.

If both words are used by other ports in dev->led_ports, b53_led_plan()
returns -EOPNOTSUPP for the function b53_led_hw_control_get() just
reported, so netdev_trig_notify() drops hardware offload on NETDEV_UP.
Otherwise the port unnecessarily consumes the second word or rewrites
word[cur] with the truncated value, stripping lower-index LEDs on ports
without DT LED nodes.

Comparing only the top num_leds set bits for rank 0 and setting
plan->rewrite =3D (rank[plan->set] !=3D 0) would avoid both problems.

[ ... ]

> +static int b53_led_hw_control_is_supported(struct led_classdev *ldev,
> +					   unsigned long rules)
> +{
> +	struct b53_led *led =3D container_of(ldev, struct b53_led, cdev);
> +	struct b53_led_plan plan;
> +	int ret;
> +
> +	mutex_lock(&led->dev->led_mutex);
> +	ret =3D b53_led_plan(led, rules, &plan);
> +	mutex_unlock(&led->dev->led_mutex);
> +
> +	return ret;
> +}
> +
> +static int b53_led_hw_control_set(struct led_classdev *ldev,
> +				  unsigned long rules)
> +{
> +	struct b53_led *led =3D container_of(ldev, struct b53_led, cdev);
> +	struct b53_device *dev =3D led->dev;
> +	struct b53_led_plan plan;
> +	int i, ret;
> +	u16 val;
> +
> +	mutex_lock(&dev->led_mutex);
> +	ret =3D b53_led_plan(led, rules, &plan);
> +	if (ret) {
> +		dev_warn_ratelimited(dev->dev,
> +				     "port %d LED %u: rules %#lx not offloaded\n",
> +				     led->port, led->index, rules);
> +		goto out;
> +	}

[Severity: Medium]
Can concurrent LED configuration race between
b53_led_hw_control_is_supported() and b53_led_hw_control_set(), leaving
ledtrig-netdev out of sync with the hardware?

CPU0 (port 0 LED)                 CPU1 (port 1 LED)
netdev_led_attr_store()           netdev_led_attr_store()
  can_hw_control()                  can_hw_control()
    b53_led_hw_control_is_supported()
      b53_led_plan() -> 0 (word 1 free)
                                      b53_led_hw_control_is_supported()
                                        b53_led_plan() -> 0 (word 1 free)
                                    set_baseline_state()
                                      b53_led_hw_control_set()
                                        claims word 1
  set_baseline_state()
    b53_led_hw_control_set()
      b53_led_plan() -> -EOPNOTSUPP  <-- error ignored

set_baseline_state() in drivers/leds/trigger/ledtrig-netdev.c discards
the return value of hw_control_set(), assuming hw_control_is_supported()
remains valid.  When two threads concurrently configure different ports
(or sibling LEDs on the same port), the second write returns success to
userspace with offloaded still reporting 1 and trigger_data->mode
diverging from the hardware.

[ ... ]

> +static struct device *b53_led_hw_control_get_device(struct led_classdev =
*ldev)
> +{
> +	struct b53_led *led =3D container_of(ldev, struct b53_led, cdev);
> +	struct dsa_port *dp =3D dsa_to_port(led->dev->ds, led->port);
> +
> +	return dp && dp->user ? &dp->user->dev : NULL;
> +}

[Severity: Medium]
Can b53_led_hw_control_get_device() return a freed struct net_device
during switch teardown?

b53 unregisters port LEDs in b53_teardown_port(), which runs inside
dsa_port_devlink_teardown() after dsa_port_teardown() has already
destroyed dp->user:

CPU0                              CPU1
dsa_port_teardown()
  dsa_user_destroy(dp->user)
    unregister_netdevice()
    free_netdev(user_dev)
                                  netdev_trig_activate()
                                    b53_led_hw_control_get_device()
                                      returns &dp->user->dev
                                    dev_name(dev)  <-- use-after-free
  dp->user =3D NULL
  dsa_port_devlink_teardown()
    b53_teardown_port()
      led_classdev_unregister()

Because dp->user is cleared only after free_netdev() and the LEDs remain
registered in sysfs until b53_teardown_port(), a concurrent netdev
trigger activation can dereference freed memory in dev_name() and
strlen().

[ ... ]

> +	for_each_available_child_of_node_scoped(leds, np) {
> +		if (of_property_read_u32(np, "reg", &reg) ||
> +		    reg >=3D B53_LEDS_PER_PORT || test_and_set_bit(reg, &seen)) {
> +			dev_warn(dev->dev, "port %d: ignoring invalid LED %pOF\n",
> +				 port, np);
> +			continue;
> +		}
> +		num_leds =3D max_t(u8, num_leds, reg + 1);
> +	}
> +	p->num_leds =3D num_leds;
> +
> +	init_data.default_label =3D ":port";
> +	init_data.devname_mandatory =3D true;
> +
> +	/* Claim the port's word before any of its LEDs can be offloaded */
> +	mutex_lock(&dev->led_mutex);
> +	dev->led_ports |=3D BIT(port);
> +	mutex_unlock(&dev->led_mutex);

[Severity: Medium]
Does b53_port_setup_leds() still set BIT(port) in dev->led_ports when
num_leds is zero?

If a port's leds node is empty or has only disabled or invalid children,
no LED class devices are registered, yet BIT(port) stays set in
dev->led_ports.  b53_led_plan() then treats that port's function word as
rank 3, permanently preventing other ports from rewriting one of the two
shared words.  Returning early when !num_leds would avoid pinning it.

[ ... ]

> +		ret =3D led_classdev_register_ext(dev->dev, &led->cdev,
> +						&init_data);

[Severity: Low]
Can registering a port's LEDs before later ports run
b53_port_setup_leds() allow an earlier port to rewrite their shared
function word?

CPU0                              CPU1
dsa_tree_setup_ports()
  dsa_port_setup(port 0)
    b53_port_setup_leds(port 0)
      dev->led_ports |=3D BIT(0)
      led_classdev_register_ext()
                                  b53_led_hw_control_set(port 0)
                                    b53_led_plan()
                                      led_users =3D=3D 0  <-- rewrites word
  dsa_port_setup(port 1)
    b53_port_setup_leds(port 1)

dsa_tree_setup_ports() sets up user ports sequentially, so port 0's LEDs
are live in sysfs while later ports with DT LED nodes do not yet have
their bits set in dev->led_ports.  Populating dev->led_ports for all
ports with valid LED nodes before registering any LEDs (for instance in
b53_setup()) would preserve the invariant.

[ ... ]

> @@ -693,10 +1061,18 @@ int b53_setup_port(struct dsa_switch *ds, int port)
>  		b53_write8(dev, B53_CTRL_PAGE, B53_PD_MODE_CTRL_25, reg);
>  	}
> =20
> +	if (dsa_is_user_port(ds, port))
> +		return b53_port_setup_leds(dev, port);

[Severity: Medium]
Can exposing the port's LEDs in b53_setup_port() trigger a NULL pointer
dereference in netdev_trig_activate() during probe?

dsa_port_setup() runs port_setup before dsa_user_create(), so the LED
class devices are already live in sysfs while the user net_device is
being initialized:

CPU0                              CPU1
dsa_port_setup()
  b53_setup_port()
    led_classdev_register_ext()
  dsa_user_create()
    port->user =3D user_dev
    dsa_user_phy_setup()
                                  netdev_trig_activate()
                                    b53_led_hw_control_get_device()
                                      returns &dp->user->dev
                                    name =3D dev_name(dev)  /* NULL */
                                    strlen(name)  <-- NULL deref
    register_netdevice(user_dev)
      netdev_register_kobject()
        dev_set_name()

Until netdev_register_kobject() sets the device name, dev_name() returns
NULL, and netdev_trig_activate() passes it directly to strlen().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b53-leds-v=
1-1-7570fd4b1a87@telaak.dev?part=3D1
