Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797285376;
	b=IM/yw2O4kSAUdjpQYlJuybuaMMpB5ILgGvjMi+xdwwyxrT9yBgSR+TsHgj52CwVBHyhH
	 1FL1UzQKy4aQHkRVMtjAOuVrCeLuJPHeQCstHVQyrHlkBRz7fuMq5YOORmLniMBnYlhsO
	 O+sRcXLVSNPX0AjzrCCyMgxO6rhk2ahoQ83Ei8+Ig15MSTFah3CeABNmsmqrQK6iE8yQv
	 Nu9qPMQpQXySqrV5GC2HAEVm1NONP0bUirRhEOFbvbo2xJV2n3cwf1UG904HRxE1pNEjR
	 MMnF75YVz41PLw4JUy/Fv1TnlXcendqs0KXjFfJtGHiM2UHYz/R8pw10ap6qNaJKiWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285376;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6+R+aihj1NlOOp66Ai9SGNrwz9491cPSZPTEjtfX/5o=;
	b=pFUoZVavkmvF/W4MKfVAcnd7asta8N4pyKiH4F8CHDlLhuGWVA5IGO12teogvLHN6vdF
	 MnytRYevhcxWrxbExJ5Pilr3nw08FYw0KUBHyTDPb8qk32odk1gusuG/vkQYdpS7mbSqc
	 Q2MKEcofIIgVt2JgUh0JCCk3TXXbTZAPRGW/fjx6/VaRdOv5HQ5wSOUX1bkDQ47N7zSNG
	 fFv8HNwrMcA4wzAPdQ+FtguAj/YnVDS3R7dHpftJKzSyLcjTGW3tMXbheWyVuQrhZaE+M
	 /gtCYujlQgOh8sNR6G3xfr5Ch8l5XyvZmZl+Q3ndLwKTl5lo/NzGVkXQOvO2iJ3c5Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Mj0O/6To";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D474C606A31D
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 21:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mj0O/6To
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D9C21F00936;
	Mon, 14 Dec 2026 21:56:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797285376;
	bh=6+R+aihj1NlOOp66Ai9SGNrwz9491cPSZPTEjtfX/5o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mj0O/6TofhLqgus3t2Y0HgXwodgVmgvpbA1+j/SFtmwv3eTKj4t1md/5CVuiAE+iu
	 6sSJCbwcNjSxpFnVVb6NqkgDj5KheGv+2mtkDH3zXtl/4/mN0fZhjxgKJWnbDKeaON
	 zC1L2VGjhtCmkp+PbJRSsmjDXgDdeEgbR0kkm25Dk/++ZxTBz7fJXbV4hBBMMr0bK7
	 9O40Ne6FzFCKvK/y2An9f/Wys1ROxvr5s4vzeT4wreLAW9WV4Yzev0YmswJn4WuVJz
	 anQDz1LJY6RJgRaWRXaImVuJgiG3tHZE4JQm9FTGJlSLaiMiU30AYCaCcQ3K656ybS
	 WeZJ27v4jsxbQ==
Message-ID: <sashiko-outbox-269514@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2] net: dsa: b53: add LED support for BCM53125
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261213-b53-leds-v2-1-e198fdd507b7@telaak.dev>
References: <20261213-b53-leds-v2-1-e198fdd507b7@telaak.dev>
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
Date: Mon, 14 Dec 2026 21:56:15 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: dsa: b53: DT default netdev trigger fails to bind in
  b53_setup_port()
- [Medium] net: dsa: b53: UAF on dp->user in
  b53_led_hw_control_get_device() on teardown
- [Medium] net: dsa: b53: NULL deref on dp->user in
  b53_led_hw_control_get_device()
- [Medium] net: dsa: b53: TOCTOU race between LED
  hw_control_is_supported() and set()
--

commit 68863d2292f1d06ec5766d18e1b5a0dfecb70bc2
Author: Joseph Telaak <joseph@telaak.dev>

net: dsa: b53: add LED support for BCM53125

This commit registers BCM53125 user port LEDs described in the device tree
as LED class devices that offload netdev trigger rules to the switch's
shared LED controller.

> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_c=
ommon.c
> index ee2d27732c0c8..98c527cfe99a5 100644
> --- a/drivers/net/dsa/b53/b53_common.c
> +++ b/drivers/net/dsa/b53/b53_common.c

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
Can concurrent writes to two LEDs on the same switch race between
b53_led_hw_control_is_supported() and b53_led_hw_control_set(), leaving
ledtrig-netdev reporting offload as active when the hardware rejected it?

dev->led_mutex is dropped between the two callbacks, and ledtrig-netdev's
set_baseline_state() ignores the return value of hw_control_set():

CPU0                              CPU1
netdev_led_attr_store()           netdev_led_attr_store()
  can_hw_control()
    ..._is_supported() -> 0
                                    can_hw_control()
                                      ..._is_supported() -> 0
  set_baseline_state()
    b53_led_hw_control_set()
      claims shared word -> 0
                                    set_baseline_state()
                                      b53_led_hw_control_set()
                                        b53_led_plan() -> -EOPNOTSUPP
                                    return size  <-- silent success

When two ports compete for the single unused function word, the losing
write returns success to userspace with trigger_data->hw_control left true
(so offloaded reads 1 and interval writes fail with -EINVAL) while
trigger_data->mode diverges from the hardware registers.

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
Can b53_led_hw_control_get_device() cause a NULL pointer dereference in
netdev_trig_activate() while dsa_user_create() is still running?

Because b53_setup_port() registers the LEDs before dsa_user_create() runs,
the LED class devices are live in sysfs when dsa_user_create() assigns
port->user =3D user_dev.  That assignment happens before sleeping PHY setup
and before register_netdevice() -> netdev_register_kobject() sets the
device name, so dev_name(&user_dev->dev) is still NULL:

CPU0                              CPU1
dsa_port_setup()
  b53_setup_port()
    led_classdev_register_ext()
  dsa_user_create()
    port->user =3D user_dev
    dsa_user_phy_setup()
                                  netdev_trig_activate()
                                    b53_led_hw_control_get_device()
                                      return &dp->user->dev
                                    dev_name(dev) -> NULL
                                    strlen(name)  <-- NULL deref
    register_netdevice(user_dev)

A udev rule or userspace write activating the netdev trigger on the new
LED in that window crashes the kernel in strlen().

[ ... ]

> @@ -693,10 +1111,18 @@ int b53_setup_port(struct dsa_switch *ds, int port)
>  		b53_write8(dev, B53_CTRL_PAGE, B53_PD_MODE_CTRL_25, reg);
>  	}
> =20
> +	if (dsa_is_user_port(ds, port))
> +		return b53_port_setup_leds(dev, port);
> +
>  	return 0;
>  }
>  EXPORT_SYMBOL(b53_setup_port);

[Severity: Medium]
Does registering the port LEDs in b53_setup_port() prevent a device tree
linux,default-trigger =3D "netdev" from binding to the port netdev at boot?

dsa_port_setup() calls ds->ops->port_setup() before dsa_user_create(dp),
so dp->user is still NULL when led_classdev_register_ext() runs
led_trigger_set_default() -> netdev_trig_activate().  Because
b53_led_hw_control_get_device() returns NULL, netdev_trig_activate()
leaves device_name empty and hw_control false, and skips
b53_led_hw_control_get().  The subsequent NETDEV_REGISTER event from
dsa_user_create() is then ignored by netdev_trig_notify().

> +static void b53_teardown_port(struct dsa_switch *ds, int port)
> +{
> +	b53_port_teardown_leds(ds->priv, port);
> +}

[Severity: Medium]
Is there a use-after-free on dp->user if the netdev trigger is activated
while a port is being torn down?

dsa_port_teardown() calls dsa_user_destroy(dp->user) and frees user_dev
before clearing dp->user and before calling ds->ops->port_teardown(), so
the LED class devices remain accessible in sysfs after free_netdev():

CPU0                              CPU1
dsa_port_teardown()
  dsa_user_destroy(dp->user)
    unregister_netdevice(...)
    free_netdev(user_dev)
                                  netdev_trig_activate()
                                    b53_led_hw_control_get_device()
                                      return &dp->user->dev
                                    dev_name(dev)  <-- use-after-free
  dp->user =3D NULL
  b53_teardown_port()
    led_classdev_unregister(...)

The same window exists on the dsa_user_create() error path, where
free_netdev(user_dev) also runs before port->user is cleared and before
b53_teardown_port() unregisters the LEDs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-b53-leds-v=
2-1-e198fdd507b7@telaak.dev?part=3D1
