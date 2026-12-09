Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796776849;
	b=0rDuiVp/F8QRpbq/0WV3cBWM0S4s8Wwvjn9erk+SduU9n+uKpH5h8q4SZGmVnGbo64I9
	 FpOu7buUovngzxZiBfEj48HCnAGuYz4imYx0zz8gvJu+78Xkwir66igdm7QTodgjbRwyc
	 5FHbdGE84YVjxCXR4js391f7udVXA6e7iDQqZ/9imsKNLC3llkzxETpLZ12qJD0H0irIa
	 qbbdXs9INs5elg0VKrlFp9DGgIMmRAsXfjpipZpXu/J10YXCoG7exBwBA8JlkMvET3V1p
	 aJPosjl9pWk+JU6PBP7puKHbX2/8bJkxtro6UCWwMqL0Rle4+U3oNDTCtjlBEnZMY4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776849;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lOfWOAkfID+oIm6Gxs9NHXALD7sp0kHMl+hIbRob8Us=;
	b=g7YjN3ilHBc6EVchq+7nxnWsLen5ABO7gATjAM25jwqXGLciCz30aO/MY+hxOkJtpTTI
	 oBlfoE9DfIoTa5PSOOBio4jRYyXPqfYE6A/GO+CDVKR7KOVZEECODpJGRMTsJs3m81dxf
	 5m4kgOmaw6dehZJcmMqS4H0djG3GJJJSsOWi+NGHZ0v5GFKEYgIfRWj0MA1Ev3fQB+ZAC
	 0yVMjSQsU6T7PY6I6rZhaCpQmBK/Gig6NYgtb7gIP51GkZqIwDE3y0WfXtExOUr5LY92c
	 nIcCmaewPOUrV0jwC8YwjtZI5tFCWGieiD9LqZyIkQo0TPcZQzlb7nxjV6H47rQ9lzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OT6sb3JP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2DBA606A31D;
	Wed,  9 Dec 2026 00:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OT6sb3JP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AC8A1F0092B;
	Wed,  9 Dec 2026 00:40:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796776849;
	bh=lOfWOAkfID+oIm6Gxs9NHXALD7sp0kHMl+hIbRob8Us=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OT6sb3JPcRQqpnax8DPNcgZGiWZSn8de0lEhzW14WEz9t6eDduPJ7vBZK41UPsIei
	 bM+GJLQgQaOzj3t7Vlx/RLwd05vYlCdUJ1dTWmfyhOa+6E9d9vrfvfOf8DWhlhJp86
	 a45BxlXpgBCHb+q+2ZhxpGZZgE7KGNhjL3bIo3lERcHE34WuZbX0FgjLyj6XxlbLvx
	 PQblsqfr77/KA8xS2z3RLhYpbXkjxvep8lyphaROuU6aIrQfKAKipGOtvRj2jowQBB
	 mUQAtO6E8Zz1aeLf9bPlmveDq4Xrv94INVeujUV1sLhVm5r7WeuflCnCG3TMsLQb+D
	 RlQ5CXA2CuyrA==
Subject: Re: [PATCH net-next v7 1/2] net: pse-pd: add devm_pse_poll_helper()
From: netdev-bot+sashiko@kernel.org
To: github@szelinsky.de
Cc: o.rempel@pengutronix.de, kory.maincent@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 lee@kernel.org, pavel@kernel.org, jelonek.jonas@gmail.com, ross@r-sc.ca,
 netdev@vger.kernel.org, linux-leds@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 00:40:47 +0000
Message-ID: <179677684786.3148.11114577762734083179@kernel.org>
In-Reply-To: <20261205133742.905114-2-github@szelinsky.de>
References: <20261205133742.905114-2-github@szelinsky.de>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch adds and exports devm_pse_poll_helper(), but nothing
  calls it, either at this commit or at the end of the series (the only…
- [Medium] pse_poll_worker() throws away every event map_event() has
  already decoded into poll->notifs/notifs_mask whenever map_event()…
- [Low] Under the "disabled" budget strategy, the commit message says the
  core takes over power control only for IRQ controllers, "which it…
- [Low] PSE_POLL_INTERVAL_MS is fixed at 500 ms, and drivers cannot
  change it.

--

net: pse-pd: add devm_pse_poll_helper()

This adds devm_pse_poll_helper(), which lets PSE controllers without a
usable IRQ report PD events by polling. A delayed work in the core calls
the driver's map_event() every 500 ms. It handles the results through a
new pse_handle_events() that pse_isr() also uses.

> diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
> index 0477cf6787bd3..07cbc585a8984 100644
> --- a/drivers/net/pse-pd/pse_core.c
> +++ b/drivers/net/pse-pd/pse_core.c
> @@ -14,10 +14,33 @@
>  #include <linux/regulator/driver.h>
>  #include <linux/regulator/machine.h>
>  #include <linux/rtnetlink.h>
> +#include <linux/workqueue.h>
>  #include <net/net_trackers.h>
>  
>  #define PSE_PW_D_LIMIT INT_MAX
>  
> +/* Fast enough for PD events, low load on the I2C bus */
> +#define PSE_POLL_INTERVAL_MS 500

[Severity: Low]
Is 500 ms short enough when software does the power-on?

Under PSE_BUDGET_EVAL_STRAT_STATIC, pse_pw_d_is_sw_pw_control() returns
true without looking at pcdev->irq. For a polled controller, the port is
therefore only powered once pse_poll_worker() sees the CLASSIFICATION
event:

pse_poll_worker()
  pse_handle_events()
    pse_set_config_isr()
      _pse_pi_delivery_power_sw_pw_ctrl()
        ops->pi_enable()

A PD that finishes classification just after a poll waits about 500 ms.
The map_event() I2C transfers and any wait on pcdev->lock add to that.
IEEE 802.3 Clause 33 allows 400 ms (Tpon) from valid detection to power
applied.

Some controllers in semi-auto mode may handle a late power-on with an
extra detection cycle, not just a slower power-up. Was this timing
considered? The comment only says "Fast enough for PD events".

[ ... ]

> @@ -392,8 +415,8 @@ static void pse_pw_d_retry_power_delivery(struct pse_controller_dev *pcdev,
>   * @pw_d: a pointer to the PSE power domain
>   *
>   * This function determines whether the power control for a specific power
> - * domain is managed by software in the interrupt handler rather than directly
> - * by hardware.
> + * domain is managed by software in the event handler (IRQ or poll) rather
> + * than directly by hardware.
>   *
>   * Software power control is active in the following cases:
>   * - When the budget evaluation strategy is set to static

[Severity: Low]
Just after this hunk, the kernel-doc still says:

 * - When the budget evaluation strategy is disabled but the PSE controller
 *   has an interrupt handler that can report if a Powered Device is connected

The code only checks pcdev->irq:

	if (pw_d->budget_eval_strategy == PSE_BUDGET_EVAL_STRAT_DISABLED &&
	    pcdev->ops->pi_enable && pcdev->irq)
		return true;

The commit message gives this reason:

  With the "disabled" budget strategy, a polled controller keeps the
  power control in hardware, like a controller without events does today.
  The core only takes it over for an IRQ controller, which it expects to
  report a PD while the port is off.

The same message says polling makes the static strategy work. Static
already relies on the event handler seeing a CLASSIFICATION event while
the port is off. Both paths call the same map_event() and
pse_handle_events().

Is the stated reason accurate? Under "disabled", the same chip and
driver get software-gated power-on when the board wires the IRQ, and
hardware auto-power when polled.

Should the kernel-doc line above mention polling? Or could the commit
message explain why a polled controller can't report a PD while the
port is off?

[ ... ]

> +static void pse_poll_worker(struct work_struct *work)
> +{
> +	struct pse_poll *poll = container_of(work, struct pse_poll,
> +					     work.work);
> +	struct pse_controller_dev *pcdev = poll->pcdev;
> +	int ret;
> +
> +	memset(poll->notifs, 0, pcdev->nr_lines * sizeof(*poll->notifs));
> +	bitmap_zero(poll->notifs_mask, pcdev->nr_lines);
> +	mutex_lock(&pcdev->lock);
> +	ret = poll->desc.map_event(0, pcdev, poll->notifs, poll->notifs_mask);
> +	/* Log only changes, not an error at every poll */
> +	if (!ret != !poll->err) {
> +		if (ret)
> +			dev_err(pcdev->dev, "Failed to poll events: %pe\n",
> +				ERR_PTR(ret));
> +		else
> +			dev_info(pcdev->dev, "Event polling works again\n");
> +		poll->err = ret;
> +	}
> +	if (!ret && !bitmap_empty(poll->notifs_mask, pcdev->nr_lines))
> +		pse_handle_events(pcdev, poll->notifs, poll->notifs_mask);

[Severity: Medium]
Can events be lost here when map_event() fails partway through?

The only map_event() in the tree is tps23881_irq_handler(). It reads the
clear-on-read event registers, such as TPS23881_REG_DET_EVENT, in a loop
and adds to notifs on each pass. It can return an error after the
hardware latches are already cleared:

- a later i2c_smbus_read_word_data() of TPS23881_REG_IT fails
- the TPS23881_REG_DISC read in tps23881_irq_event_detection() or
  tps23881_irq_event_classification() fails after DET_EVENT was read
- the retry loop ends with -ETIMEDOUT

Then pse_set_config_isr() never runs for those PIs:

- A lost CLASSIFICATION event leaves a static-budget port unpowered,
  with isr_pd_detected still false.
- A lost DISCONNECTION event leaves isr_pd_detected true and
  pw_allocated_mW still allocated.

The next poll only sees new latches. The "Event polling works again"
path does not resync this state.

pse_isr() already drops events the same way, so this copies the IRQ
path. Could the events already in notifs_mask be handled even when ret
is non-zero? Alternatively, the map_event() contract in pse.h could
require the callback to either succeed fully or leave the events
latched.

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

[Severity: Medium]
Is there a user for this new export? A grep finds only this definition
and the prototype in include/linux/pse-pd/pse.h. The other patch in the
series ("net: pse-pd: add LED triggers for each PI") does not add a
caller.

The commit message says a controller with no IRQ line never reports
events, so the static budget strategy doesn't work. That is still true
for every in-tree controller.

The only driver with a map_event() is tps23881. It uses
PSE_BUDGET_EVAL_STRAT_STATIC, and it still fails probe when there is no
IRQ:

drivers/net/pse-pd/tps23881.c:tps23881_setup_irq() {
    ...
	if (!irq) {
		dev_err(&client->dev, "interrupt is missing");
		return -EINVAL;
	}
    ...
}

Converting it also looks like more than a one-line change:

- tps23881_i2c_probe() calls devm_pse_controller_register() before
  tps23881_setup_irq(). The WARN_ON(pcdev->pi) above rejects that order.
- tps23881_irq_handler() relies on TPS23881_REG_IT_MASK, which only
  tps23881_setup_irq() programs.

So no driver exercises pse_poll_worker() or the new map_event() contract
(irq == 0, report only events since the last call). Could a driver
conversion be part of this series? netdev usually does not take new
exported core APIs without a user.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205133742.905114-1-github%40szelinsky.de
