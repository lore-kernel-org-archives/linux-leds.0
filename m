Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502853;
	b=CsJ95q5TMqlC5WiGBbsK92fTCGtGjSFQVp5jNEHTFnLf+waSJ3o91GquV0tGFlxQ7Fmu
	 w8CtrGGVkg20LoJSX6w2ZLsmM3RasEBTrpvJlpIglCvtfsBEItM75oYEbq3NLxUirWyqR
	 2XkAa25lKLMHfvGowgpjq1jR1j8oJLTC8JEa4bfjcS+PUEpCVgHbNGndWefjnljp+dLCW
	 7Oz+Xw++MZYrUrl0nhAjN40wxP9y38J7IaJwMnJetS3K/tRgO4qWRFnOjhzh/sKSG9EZV
	 NBZzJY7S93kOzV2rbyqMMp3k0Gd/Xgc1DQQPfeNfz4PThXiZgcO2pEB5wpPuPfMlD7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502853;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VqfGLfBR0tJU2q0S5/f/HDQbDHERqgcI7fMaw05pIgs=;
	b=0XHMxMQmO5IdaKSylRcK5k8tHtdu9wcR9YOqe54rvq98fnhjc+Bpoz6EBVwdpyKdF5Gw
	 AHPRzxQ5EiWI6kXYkLmDzFrR0P3T/4lkhD3A1K2WpgDf8DbAQGPzhB2XXHykvF+10dXKj
	 r879LmlUgj4ad11hHnQmfHFwCWilrZ6YgmDPunDFIKcX2C23uKTKpIIzwYhNbiEeBO6tQ
	 YA08Uw80x5GCipn3qenNb61kEjoeJcvem+QOWcdCGRBJIvWlv9vabQVF36zA7mzA8Uv6S
	 OIpiBC9biJG6H46N3EgsMr4CfOiWDJPJMFu62JVkYumsmCIve1EDDwl4ULMeDoq+HbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dr3suThB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD2D606A31D;
	Thu, 17 Dec 2026 10:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dr3suThB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 938F01F00936;
	Thu, 17 Dec 2026 10:20:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502853;
	bh=VqfGLfBR0tJU2q0S5/f/HDQbDHERqgcI7fMaw05pIgs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dr3suThBL4zg6cNSMWx/+U+aoRHqP6SO4xGTuQyCkrTkV1EmZvQ/lyiptEsTPA0w/
	 9jdZ4p2Y7rUR1v5+dk8nzPxByNjBno+c5zNWOAuWr9nKDRSFOSnfjwn/ZdgPlA8t+f
	 8jkGKQ8bSgUMussZZ0Cvf82gy3Zvr53jByqF+NfQUzvHqu2QjVOoZ0hYIsHSxqL/L1
	 KOb1jnSmuoIaL/1aGTCbiljUl6J5nPfQDZHcnFhsYiLhUuT579ZpPuLWIe8J0nVwrF
	 FCjYYO72qzqx+pFTECw46vasb96MiU39IMlgxSdiZ+2Q8ojpPEUTvJHESoXQ4wlwcs
	 QDwDHpP7OjH6Q==
Subject: Re: [PATCH net-next v3] net: dsa: b53: add LED support for BCM53125
From: netdev-bot+sashiko@kernel.org
To: joseph@telaak.dev
Cc: florian.fainelli@broadcom.com, jonas.gorski@gmail.com, andrew@lunn.ch,
 olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, linux@armlinux.org.uk, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, lee@kernel.org, linux-leds@vger.kernel.org
Date: Thu, 17 Dec 2026 10:20:52 +0000
Message-ID: <179750285207.3147.2644482060991538304@kernel.org>
In-Reply-To: <20261214-b53-leds-v3-1-df831e90b502@telaak.dev>
References: <20261214-b53-leds-v3-1-df831e90b502@telaak.dev>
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

Thank you for your contribution! Sashiko AI review found 9 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 4 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The netdev trigger can follow the LED's hw_control_get_device()
  pointer into a user netdev that is either not yet named or already…
- [Medium] The commit message says the port's other LEDs "keep their
  functions if the order allows, else take others that fit".
- [Medium] The b53 LEDs set only hw_control_* callbacks and
  max_brightness = 1 (b53_port_setup_leds(), line 1123).
- [Medium] Checking support and applying the change happen in separate
  critical sections.
- [Medium] The planner changes how many functions are set in a port's
  function word, and the commit message says that count is what the port…
- [Low] b53_led_hw_control_set() writes FUNC_CTL(plan.set) if rewrite is
  set, then FUNC_MAP, then MODE_MAP(0), MODE_MAP(1) and EN_MAP (lines…
- [Low] The LED class devices are registered with unmanaged
  led_classdev_register_ext() on kzalloc'd b53_led objects…
- [Low] Known user-visible limitations are documented only below the
  '---' line and will not reach git history.
- [Low] When a non-held LED can neither keep its current function nor
  take one of the current word's that fits, b53_led_build_word() takes…

--

net: dsa: b53: add LED support for BCM53125

This patch registers the BCM53125 port LEDs described under a user port's
"leds" DT node as LED class devices that the netdev trigger can offload
to the switch's LED controller. It plans the shared function words and
maps under a new led_mutex. Only chips flagged with has_leds, today the
BCM53125, register LEDs.

> The mode maps act per port, so one LED cannot be switched on, off or
> made to blink alone: there are no brightness or blink operations,
> default-state is not applied, and an LED keeps its hardware function,
> and its place in the order, when its trigger is removed.

[Severity: Low]

This isn't a bug, but some user-visible limitations are only described
below the --- line, so they won't reach git history.

A DT linux,default-trigger = "netdev" can't bind at boot. The LEDs
register from .port_setup before dp->user exists, so
b53_led_hw_control_get_device() returns NULL. netdev_trig_activate() then
leaves the trigger with no device and no hw control.

An LED can also be reported as offloaded when b53_led_hw_control_set()
failed its recheck, because the netdev trigger ignores the return value.

The trigger can also reach the user netdev outside its registered
lifetime. See the comment on b53_led_hw_control_get_device() below.

Could these be mentioned in the commit message itself?

> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
> index ee2d27732c0c8..05d1329448d22 100644
> --- a/drivers/net/dsa/b53/b53_common.c
> +++ b/drivers/net/dsa/b53/b53_common.c

[ ... ]

> +static int b53_led_build_word(const u16 *funcs, u16 cur, u16 *word)
> +{

[ ... ]

> +			if (keep & fits)
> +				bit = keep;
> +			else if (cur & fits)
> +				bit = BIT(__fls(cur & fits));
> +			else if (fits)
> +				bit = BIT(__fls(fits));

[Severity: Low]

Can this fallback pick a function the driver doesn't model? The candidate
mask includes B53_LED_PHYLED3, B53_LED_PHYLED4, COL and DPX_COL:

#define B53_LED_FUNCS	(GENMASK(13, 0) | B53_LED_PHYLED3)

Suppose LED1 is held as 1G_ACT (bit 13) and the current word has nothing
above it. For LED0, b53_led_between(bit 13, 0) leaves only bit 15. LED0
then shows the integrated PHY's LED3 signal, which depends on PHY LED
registers this driver never programs.

If LED0 has a DT node, b53_led_hw_control_get() then returns -EOPNOTSUPP,
because PHYLED3 has no b53_led_funcs[] entry.

> +			else if (i < last)
> +				return -EOPNOTSUPP;
> +		}
> +		if (!bit)
> +			break;

[ ... ]

> +static int b53_led_word_rank(u16 word, u16 new, const u16 *funcs,
> +			     u16 users, u16 led_users)
> +{
> +	if (b53_led_head(word, hweight16(new)) == new)
> +		return 0;
> +	if (!users)
> +		return 1;
> +	if (b53_led_word_shows(word, funcs))
> +		return 2;

[Severity: Medium]

The commit message says the port's other LEDs "keep their functions if
the order allows, else take others that fit". The v3 changelog says "LEDs
without a DT node no longer go dark". Does that still hold when the
chosen word ranks 2 here?

b53_led_word_shows() only checks the held positions, and b53_led_plan()
doesn't rewrite a rank 2 word:

	plan->rewrite = rank[plan->set] == 1 || rank[plan->set] == 3;

So the plan->word that b53_led_build_word() built to keep the other LEDs
lit is dropped. The port just switches FUNC_MAP to the other word.

For example, port A has a DT node only for LED0 and requests LNK. A's
current word is shared with another LED port and ranks 4. The other word
is used by an LED port and holds only LNK, so it ranks 2. After the
switch, LED1 shows b53_led_nth_func(word, 1) == 0 and goes dark.

b53_led_build_word() can also return success with fewer LEDs lit. Take
funcs = {LNK, 0, 0, 0} and a 4-function current word. LED1 gets PHYLED4
(bit 0). For LED2, b53_led_between(0, BIT(0)) is 0, so nothing fits and
the loop ends at:

	if (!bit)
		break;

That leaves LEDs 2 and 3 dark. The comment above b53_led_build_word()
says an LED "keeps one if it had one, as it may have no DT node".

Should the commit message and changelog be adjusted, or should these
cases be handled?

[ ... ]

> +	plan->set = rank[!cur] < rank[cur] ? !cur : cur;
> +	plan->rewrite = rank[plan->set] == 1 || rank[plan->set] == 3;
> +	plan->map = plan->set ? map | BIT(led->port) : map & ~BIT(led->port);

[Severity: Medium]

Can this change how many functions are set in a word, and so how many
bits a port shifts out?

The commit message says "A port shifts out the functions set in its
word".

b53_led_build_word() can shrink the word. A 4-function strap word with
LED0 = LNK becomes LNK | PHYLED4, which is 2 bits. It can also grow the
word when a DT LED index is past the current count.

The rank 0 check in b53_led_word_rank() only compares the head of the
candidate word, and rank 2 only the held positions. So switching FUNC_MAP
can also change the port's count.

Rank 1 and rank 3 rewrites never compare popcounts. A rank 3 rewrite also
changes the count for every port without LED nodes that selects that
word.

Suppose a board feeds the serial LED stream into a chain of external
shift registers, with positions fixed by the strap layout. Wouldn't a
different bit count for one port move every later port's LEDs onto the
wrong physical LEDs? This depends on how the BCM53125 lays out the
stream, which I couldn't confirm from the code.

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

b53_led_hw_control_is_supported() computes the plan under led_mutex and
drops the lock, and this function computes it again. The plan depends on
state shared by every LED on the switch: FUNC_CTL(0/1), FUNC_MAP,
EN_MAP, the other LEDs' led_funcs and dev->led_ports.

If another LED's hw_control_set() commits in between, this recheck fails
and nothing is written. set_baseline_state() in ledtrig-netdev.c ignores
the result, after can_hw_control() has already set hw_control = true:

	led_cdev->hw_control_set(led_cdev, trigger_data->mode);

Wouldn't the LED then stay in hardware mode, showing a stale function
while offloaded reads 1 and with no software fallback?

The netdev trigger only serializes per LED. Two LEDs on the same port, or
on ports sharing a function word, can be configured at the same time
from sysfs. The cover letter notes this, but nothing in the driver closes
the window.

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
> +	ret = b53_read16(dev, B53_CTRL_PAGE, B53_LED_EN_MAP, &val) ?:
> +	      b53_write16(dev, B53_CTRL_PAGE, B53_LED_EN_MAP,
> +			  val | BIT(led->port));
> +	if (!ret)
> +		dev->ports[led->port].led_funcs[led->index] = plan.func;

[Severity: Low]

What happens if one of these register accesses fails part way through?

Nothing is rolled back, and led_funcs[] is only updated when every step
succeeds. Hardware and software state can then diverge, and later
b53_led_plan() calls copy stale held functions into funcs[].

A rank 3 FUNC_CTL rewrite followed by a FUNC_MAP failure changes other
ports' LEDs without moving this one.

If MODE_MAP(0) is written and MODE_MAP(1) fails, the port is left in a
non-auto mode. All its LEDs are then forced on, off or blinking, and
b53_led_hw_control_get() returns -EINVAL.

The netdev trigger ignores the error. Is there anything that would bring
this back in sync?

[ ... ]

> +static struct device *b53_led_hw_control_get_device(struct led_classdev *ldev)
> +{
> +	struct b53_led *led = container_of(ldev, struct b53_led, cdev);
> +	struct dsa_port *dp = dsa_to_port(led->dev->ds, led->port);
> +
> +	return dp && dp->user ? &dp->user->dev : NULL;
> +}

[Severity: High]

Can the netdev trigger follow this pointer into a user netdev that isn't
named yet, or has already been freed? There is no lock and no reference
on dp->user here.

The LEDs are registered from .port_setup, which runs before
dsa_user_create():

dsa_port_setup()
  dsa_port_devlink_setup()
    b53_setup_port()
      b53_port_setup_leds()

They are unregistered from .port_teardown, which runs after
dsa_user_destroy().

Before registration, dsa_user_create() sets port->user before
dsa_user_phy_setup() and register_netdevice():

	port->user = user_dev;
	dsa_user_setup_tagger(user_dev);
	...
	ret = dsa_user_phy_setup(user_dev);
	...
	ret = register_netdevice(user_dev);

The device name is only set later, by netdev_register_kobject() calling
dev_set_name(). In this window dev_name() returns NULL, and
netdev_trig_activate() does:

	const char *name = dev_name(dev);

	trigger_data->hw_control = true;
	set_device_name(trigger_data, name, strlen(name));

This can be reached at boot with no user action. With
linux,default-trigger = "netdev" and the netdev trigger built as a
module, led_trigger_set_default() calls
request_module_nowait("ledtrig:netdev") when the LED registers.

When the module loads, led_trigger_register() activates the trigger on
the b53 LED. That can happen between setting port->user and
register_netdevice().

At teardown, dsa_port_teardown() frees the netdev before clearing the
pointer:

	dsa_user_destroy(dp->user);
	dp->user = NULL;

The LEDs stay registered until .port_teardown runs afterwards, from
dsa_port_devlink_teardown(). A trigger activation in between would make
dev_name() read freed memory.

The dsa_user_create() error path has the same ordering: free_netdev()
runs before port->user = NULL.

The cover letter says the fix belongs in DSA, but this patch adds a new
reachable instance. Could the driver avoid it, for example by returning
NULL until the netdev is registered, or by not letting the LEDs outlive
the user netdev?

[ ... ]

> +static int b53_port_setup_leds(struct b53_device *dev, int port)
> +{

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

[Severity: Medium]

These LEDs have no brightness_set or brightness_set_blocking. What does
the netdev trigger do when it falls back to software mode?

include/linux/leds.h describes leaving hw control as "setting brightness
to LED_OFF via the brightness_set() callback". The netdev trigger calls
led_set_brightness() from set_baseline_state(), netdev_trig_work() and
__led_trigger_set() on trigger changes.

Here __led_set_brightness() just returns, though led_cdev->brightness is
still updated:

	if (!led_cdev->brightness_set)
		return -ENOTSUPP;

Software fallback happens in three cases:

- any mode b53_led_hw_control_is_supported() rejects (tx-only, rx-only,
  half duplex, link_2500 and so on)
- no netdev is attached
- the interval is changed

In those cases, doesn't the LED keep showing its previous hardware
function while sysfs reports a different state? And aren't brightness
writes silently dropped?

The commit message says there are no brightness operations. qca8k,
mv88e6xxx and others provide brightness_set_blocking for this path.

> +		init_data.fwnode = of_fwnode_handle(np);
> +		init_data.devicename = kasprintf(GFP_KERNEL,
> +						 "b53-%u.%u:%02d:%u",
> +						 dev->ds->dst->index,
> +						 dev->ds->index, port, reg);
> +		if (!init_data.devicename) {
> +			kfree(led);
> +			ret = -ENOMEM;
> +			break;
> +		}
> +
> +		ret = led_classdev_register_ext(dev->dev, &led->cdev,
> +						&init_data);

[Severity: Low]

These registrations are unmanaged, and their only release is
.port_teardown from dsa_unregister_switch(). What happens on the
.shutdown path?

b53_mdio_shutdown() calls b53_switch_shutdown(), which calls
dsa_switch_shutdown() and doesn't tear down ports. It then clears
drvdata, so a later .remove does nothing:

	b53_switch_shutdown(dev);

	dev_set_drvdata(&mdiodev->dev, NULL);

The mmap, spi and srab drivers do the same.

If the device is unbound after that, devres frees the b53_device. The LED
classdevs stay on leds_list with led->dev pointing at freed memory, and
the hw_control callbacks use it through led->dev->led_mutex.

Would devm_led_classdev_register_ext(), as mv88e6xxx and qca8k use, avoid
this?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-b53-leds-v3-1-df831e90b502%40telaak.dev
