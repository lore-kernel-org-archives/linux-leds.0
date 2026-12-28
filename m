Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498628;
	b=tcxehQGVhZGwUKSXYhfcQcyhvdqnJ7xNO2fpOh43Xwonc7CcWs9JFhx9tWt62Ouia0cu
	 /MOchT/abIneUcByNTmEBulYXhRlB7MPTUhpwPsrvmeUkwhKBaQWOfeABK+vH6djX7Mjq
	 BHXnqRWJDh8VbeTE/axunPlUYTXlMpp+U8WqscS140QyPpxEf9QTHO0IPu5rIQmOVhsq7
	 Z04cbT2UpU6Lhv6+XVCuCcGArd6oJKg66aKr5o1pnyaRHnAob+m5EupC0idzdT6cQiNqm
	 snNcg4iuy5i74L7uFLtuPmo5j4n46aUY6F8XwEboqOoEXYnAFof5Fn2tfTg+1FA7nlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498628;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=alXnezgslrUJ+YoUoUrjqYE2DWl7rlB9rotBZ9aG1Z0=;
	b=YrsYG7ttf975d87ZvolCTTreCxfNHP4vsoLcir7makUga7d2jipzlu9NIrqsFzsK4glB
	 yav9L9IXE2bRoZ7qrR9GZabiEXL+k86/oCOu5Km20chr28DDS3r8jod62jLHl6uj+pHZT
	 7+AqBiUtUtvK9rVhj74bF6ywNyOr3i4wbyatoiIR8tRVso8jhxh2m9lChxh84Pi5WvRO9
	 Z1nzfwLEiY4mReyOzIeFZWl4s81gpdsJ18iSgtHEO6YNHkZefbaTybFvlZUqYHgbfM7wC
	 GHN3dZ1vwpeNVuAsa5jQmktgb5uY25zx3KtQCM7Hp9tSkTLulKRQQ6Q9RxzrN3bD85A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S3R/Nik/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F4A606A685;
	Mon, 28 Dec 2026 22:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S3R/Nik/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30A4D1F000DA;
	Mon, 28 Dec 2026 22:57:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798498628;
	bh=alXnezgslrUJ+YoUoUrjqYE2DWl7rlB9rotBZ9aG1Z0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S3R/Nik/WcCJQQ9YkO6mRVA6LcBeyB2Dedo43cgn9wYQvrxw2bNA1VOz3/G7b8DNI
	 6wyNQPgxjz0MohNu/Z9XY+U4lpRedXHYk37tMNPFZxK4vbqNQoF44DBnFmMrOEgRXd
	 PxdOt7os1gxix+43+C2aizu40QetKHqVk8hWJB96Cidmf3+dsNS3EnXCm2RR8G+JEN
	 HzHsrrrR/OK6j0IQ006cK1t6FTH8tvxgl9zHOSpeIk/zeWBze8JzBtlQ13De8gCljr
	 AzJi3KYP+5+uFwqHqrdHzszKqJt13Uc8UZQAYtpuPvsQp96y2R85mC95/bGXeg/iyo
	 9wiwHw60RyaoA==
Message-ID: <sashiko-outbox-290968@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH net-next v8 4/4] net: pse-pd: add an LED trigger for
 PIs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carlo Szelinsky" <github@szelinsky.de>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261227225624.445682-5-github@szelinsky.de>
References: <20261227225624.445682-1-github@szelinsky.de>
 <20261227225624.445682-5-github@szelinsky.de>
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
Date: Mon, 28 Dec 2026 22:57:07 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] net: pse-pd: pse_led_activate() leaves LED on when no PI is
  bound
- [Medium] net: pse-pd: synchronous bus reads in pse_led_bind() stall
  probe and locks
- [Low] net: pse-pd: pse_led_bind() links LED before refreshing PI
  states
- [Low] net: pse-pd: pse_led_mode_store() clears unchanged mode on read
  error
- [Low] net: pse-pd: pse_led_sync_sw_pw_control() does redundant
  delivering bus reads
- [Low] net: pse-pd: pse_led_refresh_worker() repeats pd692x0 dev_err()
  every 10s
--

commit 7791a9a7e2be20007d41910cc670cbff6f4def1c
Author: Carlo Szelinsky <github@szelinsky.de>

net: pse-pd: add an LED trigger for PIs

This commit adds the "pse" LED trigger so LEDs can show whether a PSE PI
is delivering power or admin enabled, configured via sysfs or device tree
trigger-sources.  It also adds periodic refresh work for power delivery
status and updates LEDs when PI state changes.

> diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
> index 51913b0e62c5c..dd4beccaeb6d5 100644
> --- a/drivers/net/pse-pd/pse_core.c
> +++ b/drivers/net/pse-pd/pse_core.c
> @@ -698,6 +710,679 @@ static int _pse_pi_delivery_power_sw_pw_ctrl(struct=
 pse_controller_dev *pcdev,

[ ... ]

> +/* Let LED @d show PI @id of @pcdev. Called with pse_led_mutex held. */
> +static void pse_led_bind(struct pse_led_data *d,
> +			 struct pse_controller_dev *pcdev, unsigned int id)
> +{
> +	struct pse_pi_leds *leds =3D pcdev->pi[id].leds;
> +
> +	mutex_lock(&pcdev->lock);
> +	d->pcdev =3D pcdev;
> +	d->id =3D id;
> +	list_add_tail(&d->pi_node, &leds->list);
> +	if (d->delivering)
> +		pse_led_add_state(pcdev, id, &leds->nr_delivering,
> +				  &leds->delivering, true);
> +	if (d->enabled)
> +		pse_led_add_state(pcdev, id, &leds->nr_enabled,
> +				  &leds->enabled, false);
> +	pse_led_show(d, leds);
> +	/* Does not move a refresh that is already queued */
> +	if (d->delivering && !pcdev->unregistering)
> +		queue_delayed_work(system_freezable_power_efficient_wq,
> +				   &pcdev->led_work,
> +				   msecs_to_jiffies(PSE_LED_REFRESH_MS));
> +	mutex_unlock(&pcdev->lock);
> +}

[Severity: Low]
Can linking d into leds->list before both pse_led_add_state() calls
briefly blink the LED on with stale state?

When the last LED unbinds from an active PI, leds->delivering and
leds->enabled remain true while the counters drop to zero.  If an LED with
both delivering and enabled set later binds to that now-inactive PI, the
first pse_led_add_state() clears leds->delivering and calls
pse_led_set_state(), which drives d using the still-stale leds->enabled
until the second hardware read finishes.

Moving list_add_tail() after both pse_led_add_state() calls avoids
exposing the new LED to half-refreshed state and avoids a redundant
brightness update.

[ ... ]

> +/* A controller was registered. Bind the LEDs whose trigger-sources
> + * point to one of its PIs.
> + */
> +static void pse_led_bind_pending(struct pse_controller_dev *pcdev)
> +{
> +	struct pse_led_data *d;
> +	unsigned int i;
> +
> +	mutex_lock(&pse_led_mutex);
> +	list_for_each_entry(d, &pse_led_list, node) {
> +		if (!d->np || d->pcdev)
> +			continue;
> +
> +		for (i =3D 0; i < pcdev->nr_lines; i++) {
> +			if (pcdev->pi[i].leds && pcdev->pi[i].np =3D=3D d->np) {
> +				pse_led_bind(d, pcdev, i);
> +				break;
> +			}
> +		}
> +	}
> +	mutex_unlock(&pse_led_mutex);
> +}

[Severity: Medium]
Will synchronous hardware reads in pse_led_bind() stall controller probe
and hold global locks across slow bus I/O?

pse_led_bind_pending() holds pse_led_mutex across every DT-bound LED on
the controller, and pse_led_activate() calls pse_led_bind_np() while the
LED core holds leds_list_lock or triggers_list_lock.  Each pse_led_bind()
runs pi_get_pw_status() synchronously with no failure bailout.

On a 48-port pd692x0 controller, pd692x0_try_recv_msg() sleeps 30ms per
read, adding over 1.4 seconds to probe when healthy.  On communication
loss, pd692x0_recv_msg() sleeps over 10 seconds per PI, stalling probe
and global LED/PSE locks for more than 8 minutes across 48 LEDs.

Deferring the initial status read to pcdev->led_work scheduled with delay
zero would drop the global locks before bus I/O and reuse
pse_led_refresh_worker()'s per-PI locking and first-failure bailout.

[ ... ]

> +	/* A failed read can take long and fail again, for example while
> +	 * the controller updates its firmware. So wait longer after it.
> +	 * Else wait at least as long as this round took, so on a slow
> +	 * controller with many PIs, at most half of the time goes to the
> +	 * LEDs.
> +	 */
> +	if (failed)
> +		delay =3D msecs_to_jiffies(PSE_LED_RETRY_MS);
> +	else
> +		delay =3D max(msecs_to_jiffies(PSE_LED_REFRESH_MS),
> +			    jiffies - start);
> +	mod_delayed_work(system_freezable_power_efficient_wq,
> +			 &pcdev->led_work, delay);
> +}

[Severity: Low]
Can re-arming pcdev->led_work unconditionally after a failure spam the
kernel log on pd692x0 controllers with unavailable firmware?

pd692x0_i2c_probe() still registers the PSE controller when firmware is
broken or outdated, and pd692x0_fw_unavailable() logs an unratelimited
dev_err() on every status read before returning -EOPNOTSUPP.  With a
bound LED, pse_led_refresh_worker() retries every 10 seconds indefinitely,
repeating that dev_err() over 8,000 times a day.

[ ... ]

> +	mutex_lock(&pse_led_mutex);
> +	/* Unbind and bind again, so the counters and the LED follow */
> +	pcdev =3D d->pcdev;
> +	id =3D d->id;
> +	if (pcdev)
> +		pse_led_unbind(d);
> +	if (is_delivering)
> +		d->delivering =3D val;
> +	else
> +		d->enabled =3D val;
> +	if (pcdev)
> +		pse_led_bind(d, pcdev, id);
> +	mutex_unlock(&pse_led_mutex);

[Severity: Low]
Can unbinding and rebinding in pse_led_mode_store() clear a valid cached
state for the unchanged mode on a transient read error?

When d is the only LED bound to a PI with delivering active and a write
to enabled (or a no-op write) arrives while hardware reads fail,
pse_led_unbind() drops leds->nr_delivering to zero.  pse_led_bind() then
sees *nr =3D=3D 1 in pse_led_add_state() and overwrites leds->delivering wi=
th
false on error, turning the LED off until the next refresh.

Returning early when the flag is unchanged and updating only the modified
mode under pcdev->lock avoids both redundant bus reads and clearing the
unchanged mode.

[ ... ]

> +	mutex_lock(&pse_led_mutex);
> +	list_add_tail(&d->node, &pse_led_list);
> +	if (d->np)
> +		pse_led_bind_np(d);
> +	mutex_unlock(&pse_led_mutex);
> +
> +	return 0;
> +}

[Severity: Medium]
Does pse_led_activate() leave the LED on when no PI is bound?

__led_trigger_set() only resets brightness to LED_OFF when replacing an
existing trigger.  When an already-lit LED switches from the "none"
trigger to "pse" without a DT trigger-sources phandle (or before its
controller registers), d->pcdev stays NULL and the LED remains lit until
a PI is later bound.

Calling led_set_brightness(led_cdev, LED_OFF) when !d->pcdev would match
pi_store() and pse_led_detach().

[ ... ]

> +/* Software power control has just started for some PIs. Their "enabled"
> + * LED must now show the admin state that the core keeps.
> + */
> +static void pse_led_sync_sw_pw_control(struct pse_controller_dev *pcdev)
> +{
> +	int i;
> +
> +	/* Not registered yet, so no LED shows a PI */
> +	if (!pcdev->pi)
> +		return;
> +
> +	for (i =3D 0; i < pcdev->nr_lines; i++) {
> +		mutex_lock(&pcdev->lock);
> +		if (pse_pw_d_is_sw_pw_control(pcdev, pcdev->pi[i].pw_d))
> +			pse_led_update(pcdev, i);
> +		mutex_unlock(&pcdev->lock);
> +	}
> +}

[Severity: Low]
Should this call pse_led_update_enabled() instead of pse_led_update()?

devm_pse_irq_helper() does not change hardware power delivery, and
pse_led_bind_pending() already read delivering for DT-bound LEDs.
Calling pse_led_update() performs redundant pi_get_pw_status() bus reads
for every bound PI under software power control, whereas
pse_led_update_enabled() reads no hardware here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227225624.4456=
82-1-github@szelinsky.de?part=3D4
