Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498628;
	b=D7CBilKEb5ME+fy57hR8BwK4osJGqjgReBmMKkz9IL9IR7Lb+26Jui37oX5ZGsNPPAbV
	 9hhQGMgiC3iK1UUhkRftt54ap9W1GpP3mpEyjNu1vzni27mgFq+vJSq9Id9rcX8vaUtVm
	 WTfRdrMSqU+LIiVVu6PkW5VPQRyL47uQzBzC44mags/7PMD9ldbrdBtglYgSNyHXvsHrf
	 X27FaQLrRTlnuFHOF9iosVrr/v2y9l8YP2rb85+R2FvoJm4oUIgN9mglTPbnHLkOhgASp
	 vqv47i5mepSJyuFCXOIxEvvEoTt8t8/+KqvNMcUbOeRyT7qIzVrfqH91QefeufBdTKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498628;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+dOzCxEa4U8Mh/wZBepDZg+YfG3G9PkuSH3/pN+Vv5w=;
	b=3w9FgzCDIdGkAqx9ZFvXGCqYyLJc88+0UDkv8KFAs8pTWWiHbubS4E6ewmp9NjsUJq4e
	 wOqBCW7BuZMuN4nFIf6YJ2LYZHgTXdzBw51Myd32W71UUB7Ggqk2eNnCZj8JvHbPBLSLk
	 hKxPnG1bYYol7ftaLafMBt8aj5PQI7wzvMz9ezauGyFMZrkO0bCx+xa/LQ6GjPUmwzz55
	 5noRtJUCybXwc9CBsuWBnO1JWBBqbUyg+Tw2dmQMjChwGqaTJkhWbPmc84wHvL35t0JYq
	 uxfUi7aBQYuN9nli+CK+YUBb5a/892b36/dmZiDbAvksBO6S1MlKKSG8y4ymvE+EMLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kt947MJf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C92B606A31F;
	Mon, 28 Dec 2026 22:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kt947MJf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69ED41F000D9;
	Mon, 28 Dec 2026 22:57:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798498627;
	bh=+dOzCxEa4U8Mh/wZBepDZg+YfG3G9PkuSH3/pN+Vv5w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Kt947MJfDT/e1S2MDtiDUK8AMJcRavrSUGBs/ijRNX9ELQqB9cPbBu9r42WORgQ47
	 7Rf2WMzGSBsPzR0WQVpFH8PcPzlehPSpZQ4MAyC3+RF3z4eR0c7jFY+LS0Yz0i9Pin
	 zCSXyyv40ML01cf6Qre+pNVkOhpEQVDlNEsNrfJYwlMs/hKeqVMIBMhXB7AMqZdggo
	 o4HEiV6MOL+fiURQP/fi9FpsA3OD8Q2yuUAmZbMYPkmRfEfZa5omM+CWolq7xlw8g8
	 Vp3T3P6fMq6kKFDTJJguKM2RfPdFVBgZCEga+TQ92rY0fSDZXslcAs4Hr+0Po/s9ee
	 DpOvelhNEHopg==
Message-ID: <sashiko-outbox-290965@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH net-next v8 1/4] net: pse-pd: add
 devm_pse_poll_helper()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carlo Szelinsky" <github@szelinsky.de>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261227225624.445682-2-github@szelinsky.de>
References: <20261227225624.445682-1-github@szelinsky.de>
 <20261227225624.445682-2-github@szelinsky.de>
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
Date: Mon, 28 Dec 2026 22:57:06 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: pse-pd: coalesced polled events fail in
  pse_set_config_isr()
- [Medium] net: pse-pd: pse_set_config_isr() double-allocates budget on
  Tpon retry
- [Low] net: pse-pd: inverted registration order in
  devm_pse_poll_helper()
- [Low] net: pse-pd: unused exported devm_pse_poll_helper() with no
  in-tree caller
--

commit ab5a347856af9bdb88cd6dcdf0bc399e94097fcc
Author: Carlo Szelinsky <github@szelinsky.de>

net: pse-pd: add devm_pse_poll_helper()

This commit adds devm_pse_poll_helper() so PSE controllers without a usable
interrupt line can report events by polling their map_event() callback every
500 ms.

> diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
> index ae31175921a07..51913b0e62c5c 100644
> --- a/drivers/net/pse-pd/pse_core.c
> +++ b/drivers/net/pse-pd/pse_core.c
> @@ -14,10 +14,33 @@
>  #include <linux/regulator/driver.h>
>  #include <linux/regulator/machine.h>
>  #include <linux/rtnetlink.h>
> +#include <linux/workqueue.h>
>  #include <net/net_trackers.h>
> =20
>  #define PSE_PW_D_LIMIT INT_MAX
> =20
> +/* Fast enough for PD events, low load on the I2C bus */
> +#define PSE_POLL_INTERVAL_MS 500

[Severity: Medium]
Can a Tpon miss under PSE_BUDGET_EVAL_STRAT_STATIC double-allocate power
budget when the port retries detection?

Because PSE_POLL_INTERVAL_MS is 500 ms, a classification event can be polled
after IEEE 802.3 Tpon (400 ms) expires.  If hardware ignores the late enable
command, ops->pi_enable() still returns 0 (as in tps23881_pi_enable()),
leaving pi->pw_allocated_mW set.

Hardware then re-detects and re-classifies the PD without a disconnection,
so pse_set_config_isr() calls _pse_pi_delivery_power_sw_pw_ctrl() ->
pse_pi_allocate_pw_budget_static_prio() again.

Unlike pse_pi_update_pw_budget(), pse_pi_allocate_pw_budget_static_prio()
requests pw_req again and overwrites pi->pw_allocated_mW without freeing the
prior allocation.  That leaks pw_req mW from the supply regulator or hits
-ERANGE, disabling lower-priority PIs or leaving the port unpowered.

[ ... ]

> +static void pse_poll_worker(struct work_struct *work)
> +{
> +	struct pse_poll *poll =3D container_of(work, struct pse_poll,
> +					     work.work);
> +	struct pse_controller_dev *pcdev =3D poll->pcdev;
> +	int ret;
> +
> +	memset(poll->notifs, 0, pcdev->nr_lines * sizeof(*poll->notifs));
> +	bitmap_zero(poll->notifs_mask, pcdev->nr_lines);
> +	mutex_lock(&pcdev->lock);
> +	ret =3D poll->desc.map_event(0, pcdev, poll->notifs, poll->notifs_mask);
> +	/* Log only changes, not an error at every poll */
> +	if (!ret !=3D !poll->err) {
> +		if (ret)
> +			dev_err(pcdev->dev, "Failed to poll events: %pe\n",
> +				ERR_PTR(ret));
> +		else
> +			dev_info(pcdev->dev, "Event polling works again\n");
> +		poll->err =3D ret;
> +	}
> +	if (!ret && !bitmap_empty(poll->notifs_mask, pcdev->nr_lines))
> +		pse_handle_events(pcdev, poll->notifs, poll->notifs_mask);
> +	mutex_unlock(&pcdev->lock);
> +
> +	queue_delayed_work(system_freezable_power_efficient_wq, &poll->work,
> +			   msecs_to_jiffies(PSE_POLL_INTERVAL_MS));
> +}

[Severity: Medium]
What happens here when a PI disconnects and re-detects within one 500 ms
poll interval (or across system suspend while the workqueue is frozen)?

Because map_event() reports all events since the last poll, a quick
unplug/replug can set both ETHTOOL_C33_PSE_EVENT_DISCONNECTION and
ETHTOOL_C33_PSE_EVENT_DETECTION or ETHTOOL_C33_PSE_EVENT_CLASSIFICATION in
poll->notifs[i].

Under PSE_BUDGET_EVAL_STRAT_STATIC, pse_set_config_isr() rejects that mask
with -EINVAL and returns early.  This skips _pse_pi_disable() (leaking
pi->pw_allocated_mW and leaving pi->isr_pd_detected stale) and
_pse_pi_delivery_power_sw_pw_ctrl(), leaving the new PD unpowered.

[ ... ]

> +int devm_pse_poll_helper(struct pse_controller_dev *pcdev,
> +			 const struct pse_irq_desc *d)
> +{
> +	struct pse_poll *poll;
> +
> +	if (!d || !d->map_event)
> +		return -EINVAL;
> +
> +	/* Call this once, and before registering, which sets pcdev->pi */
> +	if (WARN_ON(pcdev->pi || pcdev->poll || pcdev->irq))
> +		return -EBUSY;

[Severity: Low]
Should devm_pse_poll_helper() follow the same post-registration call order
as devm_pse_irq_helper()?

devm_pse_irq_helper() is called after devm_pse_controller_register() (as in
tps23881_i2c_probe()), whereas this WARN_ON() requires the opposite order.
That keeps an optional-IRQ driver from falling back to polling in the same
setup path, and starts polling before post-setup_pi_matrix() event setup.

Allocating poll->notifs and poll->notifs_mask, registering teardown with
devm_delayed_work_autocancel(), and queueing poll->work inside
devm_pse_poll_helper() would keep both event helpers consistent.

[ ... ]

> +EXPORT_SYMBOL_GPL(devm_pse_poll_helper);

[Severity: Low]
Is there an in-tree user for devm_pse_poll_helper()?

No driver in this series calls it (tps23881_setup_irq() still requires a
non-zero IRQ), which leaves the new polling path and map_event() polling
contract unexercised in-tree.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227225624.4456=
82-1-github@szelinsky.de?part=3D1
