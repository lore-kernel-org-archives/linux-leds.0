Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796564302;
	b=Pqx9VvbiLsB0eMkolGx2959phrX95jArjA/mNa3FNk1Fpr4Xkxe8FF0TuMu941MzOLPh
	 nWl/G2MRk87ektYNXvhCTDGkDCcDwY2jceWfQyh+a4uivOAxi4TmO/vQ2FQ8A7s7WTIkm
	 Of/kkyhmocLGaW9NmSJEp6aEgvPBlWk6KUY8c5c94p0eiaRciO6KQtPE+VZQ2BvH7Zqhs
	 bpyRVMPGbEEDPjRyvRqvPAvzrhSoZNcyy66MczQNobZU6PGJhkULwyg6u52PXAzzos7a+
	 CmMxVkmoGE6Pe07Y+nwZS/9WQ03TBnCaqk+RqfSmR4HqQ3EG4AB8rq8QXsI9iAMMVQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564302;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=lZk1W/E6JzGjTJCm/2tJ2vGeH0O9FsNccU4eYuJuzzw=;
	b=ygGoADmnbQmPOXBipsH1/CU2hEYghvUJly5U2c1Hq2w/kMAnV4GXsE8+Gmv97eSSOjLs
	 CN5Btj49qEhbh9RJTPOQ7iNbUGHXsR2bbUMyr00MD+51IlkbCfG8L5fbVtHahzuzAn8Pb
	 X8QVVkejve95OuPjHG4H9Gs24Zbg6rU45yMu8OSi3yC1kkOHN1QaqIED8KVzMoZsJEmld
	 sluwiuFyv9gLvZfixl9aF9aHCZ/howZoizcsryE6qqWxf7VxRzRvQgiJ5wUqrZpj/c9gj
	 DjIbPpACAhm7dnIl6Z6M26h4VvHMMV8HQ8xSCqDCr9OcofJ9um2lU7B/D8YwAqhMtxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LM+TDfIw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA0F606A338
	for <linux-leds@vger.kernel.org>; Sun,  6 Dec 2026 13:38:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LM+TDfIw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 496831F0093B;
	Sun,  6 Dec 2026 13:38:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796564302;
	bh=lZk1W/E6JzGjTJCm/2tJ2vGeH0O9FsNccU4eYuJuzzw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LM+TDfIwR4iTjkA0bgJlQd6JGEB7eP87tYbLr3z9ArcwXqOxaKwzDoc/WX6SeWfxQ
	 qGfvLkkM+HoPbu35eocA/tqoXoqLSOOICs6bR6i/OTg1fsqwxQZRHF5sl6iHrxH12D
	 9Vmadpha2Q2W6HU9tlV1VErFFib/xcJCStYmkvuFqNzwSqTRUZJvPKOzqwZgVGo6N0
	 TFgfQHWIK8v0SzxPiSyGSJiKDbHUTysZmGUteZhPf03eZTBnMUJlbsIuFtGGVk2tiw
	 Ed8CzFTK8wt6mGLWMau7j+GHNtWZizC6PP2WrjktVfabqjkGBdlYtMfBXjLM9+i5g6
	 7PvhcI2hO5bew==
Message-ID: <sashiko-outbox-252453@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v7 2/2] net: pse-pd: add LED triggers for each
 PI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carlo Szelinsky" <github@szelinsky.de>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261205133742.905114-3-github@szelinsky.de>
References: <20261205133742.905114-1-github@szelinsky.de>
 <20261205133742.905114-3-github@szelinsky.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 13:38:21 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] net: pse-pd: per-PI global LED triggers pollute namespace and
  break DT schema
- [Medium] net: pse-pd: early LED trigger registration causes defer
  churn and boot glitch
- [Medium] net: pse-pd: pse_led_refresh_worker() floods pd692x0 dev_err
  logs on fw error
- [Medium] net: pse-pd: pse_led_update() does redundant bus reads on
  errors and sync
- [Medium] net: pse-pd: pse_led_refresh_worker() ignores errors across
  all PIs
- [Medium] net: pse-pd: pse_led_triggers_register() ignores registration
  failures
- [Low] net: pse-pd: queue_delayed_work() in pse_led_activate() defeats
  backoff
--

commit 84422c680a021a2058937a54b231b6c72b811604
Author: Carlo Szelinsky <github@szelinsky.de>

net: pse-pd: add LED triggers for each PI

This commit adds "delivering" and "enabled" LED triggers for each PSE PI
under a new CONFIG_PSE_LED_TRIGGERS option, with a delayed worker that
refreshes the delivering state every second while an LED is bound.

> diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
> index 07cbc585a8984..f350e3c567d6a 100644
> --- a/drivers/net/pse-pd/pse_core.c
> +++ b/drivers/net/pse-pd/pse_core.c

[ ... ]

> @@ -697,6 +706,340 @@ static int _pse_pi_delivery_power_sw_pw_ctrl(struct=
 pse_controller_dev *pcdev,

[ ... ]

> +static void pse_led_update(struct pse_controller_dev *pcdev, int id)
> +{
> +	struct pse_pi_led_triggers *trigs =3D pcdev->pi[id].led_trigs;
> +	bool state;
> +
> +	lockdep_assert_held(&pcdev->lock);
> +
> +	/* No triggers for a PI that is not described */
> +	if (!trigs)
> +		return;
> +
> +	if (trigs->nr_delivering &&
> +	    !pse_pi_get_states(pcdev, id, &state, NULL))
> +		pse_led_set(&trigs->delivering, &trigs->last_delivering,
> +			    state);
> +
> +	if (trigs->nr_enabled &&
> +	    !pse_pi_get_states(pcdev, id, NULL, &state))
> +		pse_led_set(&trigs->enabled, &trigs->last_enabled, state);
> +}

[Severity: Medium]
Can calling pse_led_update() unconditionally after failed hardware ops
and ignoring errors between its two reads amplify rtnl_lock() stalls?

On netdevs using rtnl_lock() for ETHTOOL_MSG_PSE_SET, pse_pi_enable()
and pse_pi_disable() invoke pse_led_update() even when ops->pi_enable()
or _pse_pi_disable() fails.  On pd692x0, a failed transaction sleeps
over 10 seconds on communication loss, so issuing both status reads
after a failed enable or disable triples the global rtnl_lock() stall
to over 30 seconds.

In addition, pse_led_sync_sw_pw_control() and pse_control_get_internal()
only update the in-RAM admin_state_enabled, yet pse_led_update() still
performs a synchronous pi_get_pw_status() read if a delivering LED is
bound.  Skipping pse_led_update() on hardware errors, aborting the
second read if the first fails, and adding an enabled-only helper for
software-control sync paths would avoid these redundant bus reads.

[ ... ]

> +	if (is_delivering && !pcdev->unregistering)
> +		queue_delayed_work(system_freezable_power_efficient_wq,
> +				   &pcdev->led_work,
> +				   msecs_to_jiffies(PSE_LED_REFRESH_MS));
> +	mutex_unlock(&pcdev->lock);
> +}

[Severity: Low]
Can queue_delayed_work() in pse_led_activate() defeat the round-duration
backoff in pse_led_refresh_worker()?

While pse_led_refresh_worker() loops over PIs, WORK_STRUCT_PENDING_BIT
is clear and pcdev->lock is dropped between iterations:

kworker (led_work)                sysfs / LED bind
pse_led_refresh_worker()
  for (i =3D 0; ...; i++)
    mutex_unlock(&pcdev->lock)
                                  pse_led_activate()
                                    mutex_lock(&pcdev->lock)
                                    queue_delayed_work(..., 1000 ms)
                                    mutex_unlock(&pcdev->lock)
  queue_delayed_work(...,
    max(1000 ms, jiffies - start))  <-- no-op, already pending

Because queue_delayed_work() does not extend an already-pending timer,
a slow round can re-run immediately with no pause, increasing bus and
pcdev->lock contention until the following round.

> +static void pse_led_refresh_worker(struct work_struct *work)
> +{
> +	struct pse_controller_dev *pcdev =3D
> +		container_of(work, struct pse_controller_dev, led_work.work);
> +	unsigned long start =3D jiffies;
> +	bool bound =3D false;
> +	int i;
> +
> +	for (i =3D 0; i < pcdev->nr_lines; i++) {
> +		struct pse_pi_led_triggers *trigs;
> +		bool delivering;
> +
> +		mutex_lock(&pcdev->lock);
> +		trigs =3D pcdev->pi[i].led_trigs;
> +		if (trigs && trigs->nr_delivering && !pcdev->unregistering) {
> +			bound =3D true;
> +			if (!pse_pi_get_states(pcdev, i, &delivering, NULL))
> +				pse_led_set(&trigs->delivering,
> +					    &trigs->last_delivering,
> +					    delivering);

[Severity: Medium]
Will ignoring -EOPNOTSUPP and -EBUSY from pse_pi_get_states() flood the
kernel log on pd692x0 controllers when firmware is unavailable or being
updated?

pd692x0_i2c_probe() still registers the PSE controller in
PD692X0_FW_BROKEN and PD692X0_FW_NEED_UPDATE states so firmware can be
uploaded, and pd692x0_pi_get_pw_status() calls pd692x0_fw_unavailable(),
which logs an unratelimited dev_err() on every call.  With up to 48 PIs
bound to delivering triggers, re-queuing every second emits up to 48
error lines per second indefinitely.

> +		}
> +		mutex_unlock(&pcdev->lock);
> +	}
> +
> +	/* Stop when no LED uses "delivering". Binding one starts it again. */
> +	if (!bound)
> +		return;
> +
> +	/* Wait at least as long as this round took. So on a slow
> +	 * controller with many PIs, at most half of the time goes to the
> +	 * LEDs.
> +	 */
> +	queue_delayed_work(system_freezable_power_efficient_wq,
> +			   &pcdev->led_work,
> +			   max(msecs_to_jiffies(PSE_LED_REFRESH_MS),
> +			       jiffies - start));
> +}

[Severity: Medium]
Should pse_led_refresh_worker() abort the round and back off when
pse_pi_get_states() fails with a controller-wide error?

On pd692x0, losing I2C communication makes pd692x0_recv_msg() sleep over
10 seconds and call pd692x0_reset() under pcdev->lock.  Continuing the
loop across all 48 PIs repeats that stall and reset 48 times per round
(roughly 8.5 minutes), blocking ethtool callers on pcdev->lock.

[ ... ]

> +static int pse_led_trigger_register(struct device *dev,
> +				    struct led_trigger *trig, int id,
> +				    const char *state,
> +				    int (*activate)(struct led_classdev *),
> +				    void (*deactivate)(struct led_classdev *))
> +{
> +	trig->name =3D devm_kasprintf(dev, GFP_KERNEL, "pse-%s:pi%d:%s",
> +				    dev_name(dev), id, state);
> +	if (!trig->name)
> +		return -ENOMEM;
> +	trig->activate =3D activate;
> +	trig->deactivate =3D deactivate;
> +
> +	return devm_led_trigger_register(dev, trig);
> +}

[Severity: Medium]
Should this register a single global trigger rather than two global
triggers per PI with dev_name(dev) in their names?

On a 48-port pd692x0 controller, this adds 96 global entries to
/sys/class/leds/<led>/trigger for every LED on the system, which
drivers/leds/led-triggers.c:trigger_read() explicitly warns not to copy.

In addition, dev_name(dev) embeds unstable Linux bus numbering, and
Documentation/devicetree/bindings/leds/common.yaml enforces a closed
oneOf schema on linux,default-trigger that rejects
pse-<dev_name>:pi<N>:* strings.  A single global trigger selecting the
PI via per-LED sysfs attributes and Devicetree trigger-sources would
avoid both issues.

[ ... ]

> +static void pse_led_triggers_register(struct pse_controller_dev *pcdev)
> +{
> +	int i, ret;
> +
> +	for (i =3D 0; i < pcdev->nr_lines; i++) {
> +		/* Skip PIs not described in device tree */
> +		if (!pcdev->no_of_pse_pi && !pcdev->pi[i].np)
> +			continue;
> +
> +		ret =3D pse_led_pi_triggers_register(pcdev, i);
> +		/* LEDs are optional and must not stop PoE */
> +		if (ret)
> +			dev_warn(pcdev->dev,
> +				 "PI %d: LED triggers failed: %pe\n", i,
> +				 ERR_PTR(ret));
> +	}
> +}

[Severity: Medium]
As reported by Jakub Kicinski on v5 [1], shouldn't
pse_led_triggers_register() propagate registration errors to fail probe
instead of swallowing them with dev_warn()?

If pse_led_pi_triggers_register() fails on delivering or enabled, probe
still succeeds so devm cleanup does not run, leaving half-registered
triggers in sysfs and unused devm_kzalloc() memory on
pcdev->pi[id].led_trigs until unbind.  Returning the error to
pse_controller_register() and jumping to free_kfifo would match the rest
of probe.

[ ... ]

> @@ -1173,6 +1531,12 @@ int pse_controller_register(struct pse_controller_=
dev *pcdev)
>  			goto free_kfifo;
>  	}
> =20
> +	/* Register the LED triggers before the regulators: the regulator
> +	 * ops update the LEDs, so devres must remove the triggers after
> +	 * the regulators.
> +	 */
> +	pse_led_triggers_register(pcdev);
> +
>  	/* Each regulator name len is pcdev dev name + 7 char +
>  	 * int max digit number (10) + 1
>  	 */
> @@ -1204,6 +1568,9 @@ int pse_controller_register(struct pse_controller_d=
ev *pcdev)
>  	if (ret)
>  		goto free_kfifo;
> =20
> +	/* LEDs bound so far did not know the power domains yet */
> +	pse_led_sync_sw_pw_control(pcdev);
> +
>  	mutex_lock(&pse_list_mutex);
>  	list_add(&pcdev->list, &pse_controller_list);
>  	mutex_unlock(&pse_list_mutex);

[Severity: Medium]
Does registering LED triggers before PI regulators and power domains
cause probe-deferral churn and an enabled LED boot glitch?

devm_led_trigger_register() synchronously activates matching default
LEDs, performing hardware reads and queueing pcdev->led_work.  If
devm_pse_pi_regulator_register() then returns -EPROBE_DEFER waiting for
vpwr-supply, those triggers are torn down and re-activated on every
retry, repeating slow bus I/O and flickering the LEDs.

For software-power-controlled PIs already enabled in hardware, an
enabled LED bound here also sees pw_d =3D=3D NULL and turns on from hardware
state, only for pse_led_sync_sw_pw_control() to turn it back off because
admin_state_enabled is still 0 until a PHY attaches.  Registering
triggers after fallible setup succeeds and clearing
pcdev->pi[id].led_trigs under pcdev->lock in a devres cleanup action
would avoid both issues.

[1] https://lore.kernel.org/r/20260505015759.831393-1-kuba@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205133742.9051=
14-1-github@szelinsky.de?part=3D2
