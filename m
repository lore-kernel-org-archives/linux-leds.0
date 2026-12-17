Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797469059;
	b=uuxav/ZBDdKZ2dPr6iWgo1MxrE5ynAg0/apx1f+g5xngsUAwj5FfYYdW/4LsGRkeMRul
	 QDS/dj7+Q+jGirWRwBXPUC+aMPfs2cSGJ6AY2qlHsUUpjMwbCidci6OC75DQ+gkLEz9Ye
	 b0vk7nJlm9N3zIWnGcZg5QyTli1RwIrYTLzlHoNYPar8JKFHjMCwq+mJDLzFb07BiAJd/
	 Y9cJfoKNoeHVJaE3/JBU5FKt1KjHK47khWZcOWTtt7nk8RugvTea71uNiGvXPZt85OqM8
	 pj89WlcMx5wQG5J7+m68YmuZPEqsdeUXnHuoFJx5ihTkEBD7/QzgMkkivtZNnrEuE9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469059;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=T1OZduj7IXvf5PfEma4vkAHjmUtkEofQxQLFzwRlbX0=;
	b=t2ly2gtKqfl5rCEN7y5fBqAh4U0Aw4wCEte/BfliLrfiMfx8vLZogR8OaSKRuFN4Ad6q
	 V5K3UzF0GfzyxszeDajOpZIOj2RsE3dJWwdMAu+Ts5g9Tug9IqKZefMyj5N4TE/FVGz9R
	 GryB9anUNPeWzJ6kUAC3elhvU9PGfckIfNXTIS5QDsk5aObcaGWwklgBqjGhCFM1IQ/BK
	 NmpECZzCgbzuNXJJxqK1W6dN7zoTDZObbj6M0sdO087a487cbKv518PzWfgnUbhQtj4gt
	 p7WA1+6GIJXWEsf5qcBe0fcZ/QxSMo+GMpKbNkEDSnesDk1KIEc7zZ9TlEs9qshx96A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKx0Q8iW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76C9C606A31D;
	Thu, 17 Dec 2026 00:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKx0Q8iW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 365221F00936;
	Thu, 17 Dec 2026 00:57:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797469059;
	bh=T1OZduj7IXvf5PfEma4vkAHjmUtkEofQxQLFzwRlbX0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iKx0Q8iWcydYcfdpWZVxMa/OtUHvJZ7wBkMT0TPdOjipMBPSmuLHrLnzlewfWyIZ0
	 lSpszXIKsUJOSEHyztH0IrjMFvB1qWM8doJO7h4PYnwH7UONtAH4tsf/RhduEotmnc
	 gxs0qaOJt1MRBkZlbGnad1E4hIzJZFyWEm31GB66IUBKT+r1QXWOEBqLhNwJ9s88jg
	 7pKa3sYsHaegineetbK1ByEvjZuX46yoOGwCq+3C3/nh4hZGMokw+61TAv/ZmHdnlk
	 n1kPoFZIok3GonxHADnmysAtnGEOC0YuXipORP0psaQiQqIyPbqKndEu0LPh6T3VdO
	 oMMM1Xg377wlw==
Subject: Re: [PATCH net-next v2] net: dsa: b53: add LED support for BCM53125
From: netdev-bot+sashiko@kernel.org
To: joseph@telaak.dev
Cc: florian.fainelli@broadcom.com, jonas.gorski@gmail.com, andrew@lunn.ch,
 olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, linux@armlinux.org.uk, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, lee@kernel.org, linux-leds@vger.kernel.org
Date: Thu, 17 Dec 2026 00:57:37 +0000
Message-ID: <179746905776.3147.7056857010862041577@kernel.org>
In-Reply-To: <20261213-b53-leds-v2-1-e198fdd507b7@telaak.dev>
References: <20261213-b53-leds-v2-1-e198fdd507b7@telaak.dev>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 3 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] b53_led_hw_control_get_device() reads dp->user without a lock,
  READ_ONCE() or reference, and returns &dp->user->dev.
- [Medium] b53_led_hw_control_is_supported() runs b53_led_plan() under
  led_mutex and drops the lock before returning.
- [Medium] b53_led_plan() can change how many functions a port shifts
  out.
- [Medium] net: dsa: b53: DT default netdev trigger fails to bind in
  b53_setup_port()
- [Low] In b53_led_plan() (drivers/net/dsa/b53/b53_common.c), plan->word
  is built only up to the requesting port's num_leds, which is the…
- [Low] b53_port_setup_leds() walks the DT LED nodes a second time and
  calls of_property_read_u32(np, "reg", &reg) without checking the…
- [Low] b53_led_hw_control_set() programs registers in sequence:
  B53_LED_FUNC_CTL(plan.set) when a rewrite is needed, B53_LED_FUNC_MAP,…

--

net: dsa: b53: add LED support for BCM53125

This patch registers BCM53125 user port LEDs from a "leds" DT node as LED
class devices that the netdev trigger can offload. A planner picks one of
the two shared function words and a function map setting that can show the
requested rules. It rewrites a word only when the word is free or used only
by ports without LED nodes.

> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
> index ee2d27732c0c8..98c527cfe99a5 100644
> --- a/drivers/net/dsa/b53/b53_common.c
> +++ b/drivers/net/dsa/b53/b53_common.c

[ ... ]

> @@ -664,6 +666,422 @@ static void b53_eee_enable_set(struct dsa_switch *ds, int port, bool enable)

[ ... ]

> +static int b53_led_word_rank(u16 head, u16 new, u16 users, u16 led_users)
> +{
> +	if (head == new)
> +		return 0;
> +	if (!users)
> +		return 1;
> +	if (!led_users)
> +		return 2;

[Severity: Low]
The commit message says a word used only by ports without LED nodes can be
taken over, and that those ports "then show the new functions too". Is that
the whole effect?

b53_led_plan() builds plan->word only up to the requesting port's num_leds
(highest reg + 1). When rank 2 wins, b53_led_hw_control_set() writes that
shortened word to B53_LED_FUNC_CTL(plan.set). Every port without LED nodes
that selects that word then shifts out only num_leds functions. Their LEDs
past that count go dark, and the first ones can change meaning.

The users are computed as:

	all = (en | dev->led_ports) & GENMASK(B53_LED_PORTS - 1, 0) &
	      ~BIT(led->port);

So this covers any non-LED port 0-5 with its EN_MAP bit set, including a
CPU port in that range.

Here is an example. The strap map is 0 and two LED-node ports get different
rules. The first one moves to the free word 1 (rank 1). For the second,
word 1 is rank 3 and word 0 is rank 2, so word 0 is rewritten under all of
the non-LED ports.

Could the commit message describe this? Or should a rank 2 rewrite keep the
shared word's functions beyond num_leds?

> +
> +	return 3;
> +}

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
> +	all = (en | dev->led_ports) & GENMASK(B53_LED_PORTS - 1, 0) &
> +	      ~BIT(led->port);
> +	users[0] = all & ~map;
> +	users[1] = all & map;
> +	for (i = 0; i < 2; i++) {
> +		led_users[i] = users[i] & dev->led_ports;
> +		rank[i] = b53_led_word_rank(b53_led_head(word[i], num_leds),
> +					    plan->word, users[i], led_users[i]);
> +	}

[Severity: Medium]
Can this change how many functions the port shifts out? plan->word holds at
most num_leds bits, so a rewrite drops any strap bits past num_leds. If
led->index is past the current word's bit count, the word grows instead.

The rank 0 case also compares only the head of each word,
b53_led_head(word[i], num_leds). So B53_LED_FUNC_MAP can move the port onto
a word with more set bits than it shifted out before.

The commit message describes a serial interface ("A port shifts out the
functions set in its word"). If each port sends one bit per set function,
each LED's position on the external shift register chain depends on how
many bits the earlier ports send.

In that case, two things here would move every later port's LEDs onto the
wrong outputs, including unconfigured and already offloaded ports:

- changing one port's bit count
- setting a previously clear EN_MAP bit in b53_led_hw_control_set()

A DT that describes only reg 0 on a board with more LEDs per port would be
enough to trigger this.

Should the planner require the new word to keep the same number of set
bits that the port and the other users of that register shift out today?
This depends on the hardware working as the commit message describes. I
couldn't check that against a datasheet.

[ ... ]

> +static int b53_led_hw_control_is_supported(struct led_classdev *ldev,
> +					   unsigned long rules)
> +{
> +	struct b53_led *led = container_of(ldev, struct b53_led, cdev);
> +	struct b53_led_plan plan;
> +	int ret;
> +
> +	mutex_lock(&led->dev->led_mutex);
> +	ret = b53_led_plan(led, rules, &plan);
> +	mutex_unlock(&led->dev->led_mutex);
> +
> +	return ret;
> +}
> +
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
b53_led_hw_control_is_supported() drops led_mutex after planning, and
b53_led_hw_control_set() plans again. Can a hw_control_set() on another
port's LED take the last free or rewritable word in between?

If so, the second plan fails, nothing is written and only a warning is
printed. The netdev trigger ignores the return value:

drivers/leds/trigger/ledtrig-netdev.c:set_baseline_state() {
	...
	if (trigger_data->hw_control) {
		led_cdev->hw_control_set(led_cdev, trigger_data->mode);

		return;
	}
	...
}

So trigger_data->hw_control stays true. The LED is reported as offloaded
while the hardware still shows the old or strap function, and no software
fallback runs.

Here is an example. Three LED-node ports are on word 0 and word 1 is free.
With concurrent writes to their netdev mode attributes, every
is_supported() call can see word 1 as rank 1. The first set takes word 1,
and the others then hit rank 3 on both words.

The cover letter mentions this case and leaves it as is. Is there a way to
keep the reported offload state consistent with the hardware here?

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
> +	ret = b53_read16(dev, B53_CTRL_PAGE, B53_LED_EN_MAP, &val);
> +	if (!ret)
> +		ret = b53_write16(dev, B53_CTRL_PAGE, B53_LED_EN_MAP,
> +				  val | BIT(led->port));
> +out:
> +	mutex_unlock(&dev->led_mutex);
> +	return ret;
> +}

[Severity: Low]
What happens to the registers already written if one of these accesses
fails partway through? Nothing saves the old values of
B53_LED_FUNC_CTL(plan.set), B53_LED_FUNC_MAP or the mode maps. The goto out
paths leave them as they are.

That can leave a shared function word rewritten under other ports, rank 2
non-LED users included, while this port still selects its old word.

It can also leave MODE_MAP(0) set and MODE_MAP(1) clear, so the port is not
in auto mode. b53_led_hw_control_get() then returns -EINVAL. The netdev
trigger ignores the return value of hw_control_set(), so it still treats
the LED as hardware controlled.

[ ... ]

> +static struct device *b53_led_hw_control_get_device(struct led_classdev *ldev)
> +{
> +	struct b53_led *led = container_of(ldev, struct b53_led, cdev);
> +	struct dsa_port *dp = dsa_to_port(led->dev->ds, led->port);
> +
> +	return dp && dp->user ? &dp->user->dev : NULL;
> +}

[Severity: Medium]
Does linux,default-trigger = "netdev" on one of these LED nodes bind
to the port at boot?

led_classdev_register_ext() reads linux,default-trigger from the
fwnode and calls led_trigger_set_default() before it returns.
b53_port_setup_leds() runs from .port_setup, and dsa_port_setup()
reaches that through dsa_port_devlink_setup() before
dsa_user_create(). At that point dp->user is still NULL.

If ledtrig-netdev is built in or already loaded, netdev_trig_activate()
runs right away and b53_led_hw_control_get_device() returns NULL. It
then skips set_device_name() and hw_control_get(). So
trigger_data->hw_control stays false and trigger_data->device_name
stays empty.

When dsa_user_create() later registers the user netdev,
netdev_trig_notify() drops the NETDEV_REGISTER event.
trigger_data->net_dev is NULL, and the empty device_name does not
match the new interface name. The LED stays on the netdev trigger with
no device bound, and the hardware keeps its strap function. The
current rules are never read back or offloaded until someone writes
device_name from userspace.

This happens on every boot of a BCM53125 board whose port LED nodes
set linux,default-trigger = "netdev", whenever the trigger is
registered before the switch probes. It only binds when ledtrig-netdev
is loaded after the user netdevs exist.

Could the LEDs be registered once the user netdev exists, or does DSA
need a hook for that? If the ordering stays as it is, could the commit
message say that a netdev default trigger does not bind at boot?

[Severity: High]
dp->user is read here without a lock or a reference. Can the netdev trigger
get a device that isn't registered yet, or one that was already freed?

The LEDs are registered from .port_setup, which DSA calls from
dsa_port_devlink_setup() before dsa_user_create(). They are unregistered
from .port_teardown, which runs from dsa_port_devlink_teardown() after
dsa_user_destroy().

On creation, port->user is set before register_netdev() names the device:

net/dsa/user.c:dsa_user_create() {
	...
	p->dp = port;
	INIT_LIST_HEAD(&p->mall_tc_list);
	port->user = user_dev;
	...
}

netdev_trig_activate() then does:

	dev = led_cdev->hw_control_get_device(led_cdev);
	if (dev) {
		const char *name = dev_name(dev);

		trigger_data->hw_control = true;
		set_device_name(trigger_data, name, strlen(name));

In that window this is strlen(NULL).

On teardown, the netdev is freed before the pointer is cleared, and the
LEDs are unregistered only after that:

net/dsa/dsa.c:dsa_port_teardown() {
	...
	case DSA_PORT_TYPE_USER:
		if (dp->user) {
			dsa_user_destroy(dp->user);
			dp->user = NULL;
		}
		break;
	}

	dsa_port_devlink_teardown(dp);
	...
}

The dsa_user_create() error path also calls free_netdev(user_dev) before
port->user = NULL. A trigger activation in either window would call
dev_name() on a freed net_device.

Activation can come from a sysfs write, from a udev rule on the LED add
uevent, or from ledtrig-netdev loading and applying
linux,default-trigger = "netdev". None of these is serialized with DSA port
setup or teardown.

The cover letter says mv88e6xxx and qca8k have the same problem and that
the fix belongs in DSA. This patch makes it reachable on b53. Should the
DSA fix land first?

[ ... ]

> +	for_each_available_child_of_node_scoped(leds, np) {
> +		struct b53_led *led;
> +
> +		/* Checked by b53_setup_leds() */
> +		of_property_read_u32(np, "reg", &reg);

[ ... ]

> +			kfree(led);
> +			break;
> +		}
> +		p->leds[reg] = led;
> +	}

[Severity: Low]
The return value of of_property_read_u32() is ignored here, and reg has no
initializer. reg is then used for led->index, for the devicename and as the
index in p->leds[reg], with no range or duplicate check.

The only validation is in b53_setup_leds(). That is a separate, earlier
walk that keeps only num_leds.

The second walk could see different children or reg values, for example
after an OF_DYNAMIC overlay or property update between ds->ops->setup and
ds->ops->port_setup. Could this then write past p->leds[] into num_leds and
the next dev->ports[] entry?

A duplicate reg would also overwrite an entry in p->leds[]. That LED would
stay registered and b53_port_teardown_leds() would never unregister it.

Would it be worth checking the return value, and reg < B53_LEDS_PER_PORT
&& !p->leds[reg], here as well?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-b53-leds-v2-1-e198fdd507b7%40telaak.dev
