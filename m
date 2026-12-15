Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373176;
	b=j/Q/jKI+kG94rGIJbJMJpwwgQzD0mBnmu8rb0ZkbExXqRVGxPWDSqPuCz2Cac2EcHaz/
	 XFH84u0t4pLVJQhgyW6aCz2s0FLtQDzB02B4N6hzWBACW9D19UOk/yxOefG8ou06BFLsV
	 ep/uT2JB9eNvZIQn4J2bKpZmFJSndZtyID0cO9wm7zkT3Bi2QkVJBIAHjkkRlWpGXSENn
	 MPF7n0PjRsF4LVnJnbB3wDk+yIUDxzcB3KDCj2fG3e6LThlBcNr71ITIhaJuOXYFLLAbu
	 r7ZrDjV8yHDuKa0rHxAvj5uFFyBXy1xW4jiZb612kMBqB+3Yoq43Lntymvn+wMMXHfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373176;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hniTKOV8NJcCElWQ5hnKywyHfxc6QhYrv1ZetTGxBYg=;
	b=cyxehc7nhL1lKB0sV5GgiK8n9irKkWIeDpyuH9WrS1JIOhX1mSa72ZiFL0VPxTcpfcv5
	 oJuBajriPZEaD1oPDVRLNxmquy8RNZYgVmzNrBDUP1ZzHapbEacpGzjl1eQe9QuwoCk1W
	 5vedRkKIBsawlvqG6/CniNsVKRJxXtr9nS9Ofui8j/SUv0xfrq3DaFu4hPkoKRAiKAXSC
	 dGPFcvVxkSd52acWGEyxMqNjPIYolR5YAP/+/h8aM+f5QiGPLFpSVff/xKsLgzV1i7JW1
	 3lFi2j/Q8FWZh0Hnlj2OBpMukLxI7FtKX082t4fNGWW2BLwdBm03ZZqh+Dr/hmnpTbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DM9MtOtZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F02B6606A31D
	for <linux-leds@vger.kernel.org>; Tue, 15 Dec 2026 22:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DM9MtOtZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9607D1F00936;
	Tue, 15 Dec 2026 22:19:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797373175;
	bh=hniTKOV8NJcCElWQ5hnKywyHfxc6QhYrv1ZetTGxBYg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DM9MtOtZHtYL6R4sl2fKe774jl6KY4T8jmVX9oGXrUQa3ERe9LGp9zTu/v1hUHbPw
	 P0S080kruveFIMDQ/8M4OqLbhGQm8utzw7i9lgrueEPYMgQN1z+zxqjjyFiFbavVnt
	 6WJbiXIgLULzDAAVcPskCC3cgaMHFjM2L6RWtMmROs/y36WwpjEzhtEu661A1ZK+dU
	 EHKUlgIAZLi8NW6/bi3dmwJGxfhbJlk0yGZwkgIYk066Ez07IUIfSVuiDWBZV6EVGb
	 TpxMfakFAZXOhbm5hCt7/sXr3mvRbseCrTZUnTu+rxWoTt279eKhZOR2XrvNge2tov
	 VbZc3IL/6oWug==
Message-ID: <sashiko-outbox-271511@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3] net: dsa: b53: add LED support for BCM53125
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261214-b53-leds-v3-1-df831e90b502@telaak.dev>
References: <20261214-b53-leds-v3-1-df831e90b502@telaak.dev>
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
Date: Tue, 15 Dec 2026 22:19:35 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: dsa: b53: UAF on dp->user in
  b53_led_hw_control_get_device() on teardown
- [Medium] net: dsa: b53: NULL deref on dp->user in
  b53_led_hw_control_get_device()
- [Medium] net: dsa: b53: DT default netdev trigger fails to bind in
  b53_setup_port()
- [Medium] net: dsa: b53: TOCTOU race between LED
  hw_control_is_supported() and set()
--

commit f8ba231b541ccb15e47b63957c9dee4715e616a6
Author: Joseph Telaak <joseph@telaak.dev>

net: dsa: b53: add LED support for BCM53125

This commit registers port LEDs described in the device tree on BCM53125
switches as LED class devices with hardware offload support for the netdev
trigger.

> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_c=
ommon.c
> index ee2d27732c0c8..05d1329448d22 100644
> --- a/drivers/net/dsa/b53/b53_common.c
> +++ b/drivers/net/dsa/b53/b53_common.c

[ ... ]

> @@ -664,6 +666,511 @@ static void b53_eee_enable_set(struct dsa_switch *d=
s, int port, bool enable)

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
Can concurrent writes to two LEDs on the same switch leave one reported as
offloaded even though hardware programming was rejected?

b53_led_hw_control_is_supported() drops dev->led_mutex before
b53_led_hw_control_set() runs, and ledtrig-netdev only holds a per-LED
lock across can_hw_control() and set_baseline_state().  Two concurrent
netdev_led_attr_store() calls competing for the same shared function word
or conflicting bit order on one port can both pass
b53_led_hw_control_is_supported(), after which the second fails
b53_led_plan() in b53_led_hw_control_set().

Because set_baseline_state() discards the return value of
hw_control_set(), netdev_led_attr_store() still returns success to
userspace with trigger_data->hw_control set to true (sysfs offloaded reads
1) while trigger_data->mode diverges from the switch registers.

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
netdev_trig_activate() during port probe?

b53_setup_port() registers the port LEDs before dsa_user_create() runs, so
the LED class devices are already live in sysfs while the user netdev is
being initialized:

CPU0                              CPU1
dsa_user_create()
  port->user =3D user_dev
  dsa_user_phy_setup()  (sleeps)
                                  netdev_trig_activate()
                                    b53_led_hw_control_get_device()
                                      returns &dp->user->dev
                                    name =3D dev_name(dev)  (NULL)
                                    strlen(name)  <-- NULL deref
  register_netdevice(user_dev)
    netdev_register_kobject()
      dev_set_name(...)

Until netdev_register_kobject() runs, dev_name(&user_dev->dev) is NULL.
If a udev rule or request_module_nowait("ledtrig:netdev") activates the
netdev trigger in that window, strlen(name) crashes the kernel.

[ ... ]

> @@ -693,10 +1200,18 @@ int b53_setup_port(struct dsa_switch *ds, int port)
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
Will a device tree linux,default-trigger =3D "netdev" property fail to bind
at boot when LEDs are registered here?

dsa_port_setup() calls ds->ops->port_setup() before dsa_user_create(), so
dp->user is still NULL when led_classdev_register_ext() runs
led_trigger_set_default().  When the netdev trigger is already built in or
loaded, netdev_trig_activate() gets NULL from
b53_led_hw_control_get_device(), leaves trigger_data->device_name empty
and hw_control false, and skips b53_led_hw_control_get().  Subsequent
NETDEV_REGISTER events are then ignored by netdev_trig_notify(), so the
LED never binds automatically.

> +static void b53_teardown_port(struct dsa_switch *ds, int port)
> +{
> +	b53_port_teardown_leds(ds->priv, port);
> +}

[Severity: Medium]
Is there a use-after-free on dp->user if the netdev trigger is activated
concurrently with port teardown?

dsa_port_teardown() destroys and frees dp->user before clearing dp->user
and before calling dsa_port_devlink_teardown() -> b53_teardown_port(),
while b53_led_hw_control_get_device() reads dp->user without a lock or
net_device reference:

CPU0                              CPU1
dsa_port_teardown()
  dsa_user_destroy(dp->user)
    unregister_netdevice(user_dev)
    free_netdev(user_dev)
                                  netdev_trig_activate()
                                    b53_led_hw_control_get_device()
                                      returns &dp->user->dev
                                    dev_name(dev)  <-- use-after-free
  dp->user =3D NULL
  dsa_port_devlink_teardown()
    b53_teardown_port()
      led_classdev_unregister()

A sysfs write activating the netdev trigger in this window dereferences
the freed struct net_device in dev_name() and strlen().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b53-leds-v=
3-1-df831e90b502@telaak.dev?part=3D1
