Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796776850;
	b=kQgiMF0Kp38awCcwB29IkpwWrBPOvD6xI+9+CBzxVS09lRFQpggkGCe96kkQSFTLu2Yp
	 T+7oK7nn8C4Wft22S99QBqdAtEjDmsv1UK0slcyr7337u4/Mq2O4p+NRJeu4u6fbe+CQl
	 5N8jHf8ViglfGSNhZsoSrK0pK+cZompiq1MtoScyB/skLEg25fQJHEKB4usPHPbOokESr
	 FwJTA+UXSqxMjun2mqkQu9sJ2uCNzYlsl5+yaQYGOXsiN0ygMfCrx2CvON5zYLG62+RRb
	 4K2UeLPiNFmiSwgIbCnYd7atE/YFr1zrAYcwK1DhBtUEIdsh75+E79azLk3PPB5q7ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776850;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=NDWWZSBGBlFP6sslrnFK5gOVZBnZktmHwLAjJNTZAH4=;
	b=lv3Z8tDnTIhnpWMdnAuoUWoD9nWorVPOi6wwtUXtlkEbir9GfCJ1+aibczt4ofmdQmzk
	 v2fvHZRajWj51Yu5Yn8TAsywR/+3Om+W+MDIvq2CPIJIVwmY7mIJdnUBzlZoSpUWzGOoJ
	 IlaySqiKaz02u7gfgO95dRz7+JsuUdJ0ZI+eA8pSDChXSav+x3mf282IQGrS3uIxqSTT4
	 ElgDm3KMQmfX3WvT1A61p3da32YQjolHjRXvrCyBfEgAaUDfNJfEi17WmQDb2rKEbAy+5
	 Bux1ZKtQDWXx7OwNerPsgCXXMJ27WPfFY2h4dJ/K76C4NaLgm+cgT2jb+Od8gq906wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nOlN0J9/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA71606A333;
	Wed,  9 Dec 2026 00:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nOlN0J9/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 997681F00936;
	Wed,  9 Dec 2026 00:40:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796776850;
	bh=NDWWZSBGBlFP6sslrnFK5gOVZBnZktmHwLAjJNTZAH4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nOlN0J9/pwzkSgfxTIaNZY/WMRjggfr3Iaqx0zVHNUPiV2A6I0TlZ1ti8mdtFxq/H
	 jahjUBVm5vPuYajcGY3J8Cdk/fkwkF92YP4qNGCWaRg+FK4lhVAoOHK14LM4syiAiA
	 YChxqtGm+OTKJjMbRucLAcxPEmIRxUYGO5RuOxwPmWkO1wF3sVlW3OBN0xmzPmP1j8
	 DWmdZ4T+PtBwcOj2MQwp4whgqqCnn/viNPreSsZZruOEXypRAyxWHdw2E05Uso3gdb
	 YzK4SkW6YweaghUrfStavwGtTG4d+/JSnqIH0e1goXPrcXSob9qbRN8x8Xde5DbC9J
	 wnQwLm0O/zdJw==
Subject: Re: [PATCH net-next v7 2/2] net: pse-pd: add LED triggers for each PI
From: netdev-bot+sashiko@kernel.org
To: github@szelinsky.de
Cc: o.rempel@pengutronix.de, kory.maincent@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 lee@kernel.org, pavel@kernel.org, jelonek.jonas@gmail.com, ross@r-sc.ca,
 netdev@vger.kernel.org, linux-leds@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 00:40:49 +0000
Message-ID: <179677684920.3148.12008346487296489577@kernel.org>
In-Reply-To: <20261205133742.905114-3-github@szelinsky.de>
References: <20261205133742.905114-3-github@szelinsky.de>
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

- [Medium] On pd692x0, the new LED refresh worker reads the controller
  every second on its own, and nothing coordinates it with a firmware…
- [Medium] pd692x0_i2c_probe() registers the PSE controller, and so the
  new LED triggers, even when the firmware is FW_NEED_UPDATE or…
- [Low] The commit message says a board can bind an LED to the new
  triggers with linux,default-trigger.
- [Low] The kernel-doc of pse_pi_get_states() (pse_core.c:740) says
  @enabled is "true if the PI is admin enabled, as ethtool reports it".

--

net: pse-pd: add LED triggers for each PI

This commit adds two LED triggers per PSE PI, "delivering" and "enabled",
behind the new PSE_LED_TRIGGERS option. While an LED is bound to a
"delivering" trigger, a delayed work polls the power status of every PI
once per second. Several core paths now also update the LEDs under
pcdev->lock.

> Add two LED triggers per PI. "delivering" is on while the PI powers a
> PD, "enabled" while the PI is admin enabled. The triggers are named
> "pse-<dev_name>:pi<N>:delivering" and "...:enabled". Userspace binds an
> LED to them in sysfs, or a board with linux,default-trigger, like the
> PHY LED triggers.

[Severity: Low]
Can a board actually use linux,default-trigger for these triggers without
failing dtbs_check?

Documentation/devicetree/bindings/leds/common.yaml limits
linux,default-trigger to a oneOf. It allows a fixed enum plus these
patterns:

    - pattern: "^cpu[0-9]*$"
    - pattern: "^hci[0-9]+-power$"
    - pattern: "^mmc[0-9]+$"
    - pattern: "^phy[0-9]+(rx|tx)$"

A name like "pse-1-0020:pi0:delivering" matches none of them, and the
patch does not change the binding.

The name is also built from dev_name() in pse_led_trigger_register()
("pse-%s:pi%d:%s"). For I2C controllers that is the bus number plus the
address, so a DT string would depend on how Linux enumerates the buses.

Apart from the Kconfig help text, nothing documents these new trigger
names. The PHY LED triggers cited as precedent have the same schema gap.

> diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
> index 07cbc585a8984..f350e3c567d6a 100644
> --- a/drivers/net/pse-pd/pse_core.c
> +++ b/drivers/net/pse-pd/pse_core.c

[ ... ]

> +#if IS_ENABLED(CONFIG_PSE_LED_TRIGGERS)
> +/**
> + * pse_pi_get_states - Read the delivering and enabled state of a PI
> + * @pcdev: PSE controller device
> + * @id: PI index
> + * @delivering: out, true if the PI delivers power. NULL to not read it.
> + * @enabled: out, true if the PI is admin enabled, as ethtool reports it.
> + *	     NULL to not read it.

[Severity: Low]
This isn't a bug, but does "as ethtool reports it" hold for PIs without a
power domain?

pse_ethtool_get_status() only fills the admin state when pw_d is set:

    if (pi->pw_d) {
        status->pw_d_id = pi->pw_d->id;
        if (pse_pw_d_is_sw_pw_control(pcdev, pi->pw_d)) {
    ...

With pw_d == NULL, ethtool reports no admin state at all. Here,
pse_pw_d_is_sw_pw_control(pcdev, NULL) returns false, and the code below
reads the hardware state through ops->pi_get_admin_state().

[ ... ]

> +static void pse_led_refresh_worker(struct work_struct *work)
> +{
> +	struct pse_controller_dev *pcdev =
> +		container_of(work, struct pse_controller_dev, led_work.work);
> +	unsigned long start = jiffies;
> +	bool bound = false;
> +	int i;
> +
> +	for (i = 0; i < pcdev->nr_lines; i++) {
> +		struct pse_pi_led_triggers *trigs;
> +		bool delivering;
> +
> +		mutex_lock(&pcdev->lock);
> +		trigs = pcdev->pi[i].led_trigs;
> +		if (trigs && trigs->nr_delivering && !pcdev->unregistering) {
> +			bound = true;
> +			if (!pse_pi_get_states(pcdev, i, &delivering, NULL))

[Severity: Medium]
Could this periodic read collide with a pd692x0 firmware upload?

Before this patch, pd692x0 had no IRQ or poll source, so all of its I2C
traffic came from user actions. This worker now sends
pi_get_pw_status() commands on its own every second.

pd692x0_pi_get_pw_status() only checks priv->fw_state through
pd692x0_fw_unavailable(), and nothing synchronizes that check. The
firmware upload ops talk to the same I2C client and never take
pcdev->lock. pd692x0_fw_prepare() just does:

    priv->fw_state = PD692X0_FW_PREPARE;

and then enters program mode.

Suppose a refresh read passes the fw_state check just before
pd692x0_fw_prepare() runs. Its write, the 30 ms sleep and the
i2c_master_recv() would then overlap with the DOWNLOAD_CMD and "TPE\r\n"
handshake.

If the reply is lost, pd692x0_recv_msg() falls back to this:

    msleep(10000);

    ret = pd692x0_send_msg(priv, msg);
    ...

and finally pd692x0_reset(). Those keep reaching the bus for more than
10 s while the bootloader erases flash and receives S-records.

Can the refresh steal the reply bytes that pd692x0_fw_recv_resp()
expects as exact strings, or insert command and RESET frames into the
programming stream? That could fail the update and leave the controller
in PD692X0_FW_BROKEN.

> +				pse_led_set(&trigs->delivering,
> +					    &trigs->last_delivering,
> +					    delivering);
> +		}
> +		mutex_unlock(&pcdev->lock);
> +	}
> +
> +	/* Stop when no LED uses "delivering". Binding one starts it again. */
> +	if (!bound)
> +		return;

[Severity: Medium]
What happens when the read keeps failing, for example on a pd692x0 with
outdated or broken firmware?

pd692x0_i2c_probe() still calls devm_pse_controller_register() when
fw_state is PD692X0_FW_NEED_UPDATE or PD692X0_FW_BROKEN, so the triggers
get registered. In that state, and during an update, every
pd692x0_pi_get_pw_status() call hits pd692x0_fw_unavailable():

    case PD692X0_FW_PREPARE:
    case PD692X0_FW_WRITE:
    case PD692X0_FW_COMPLETE:
        dev_err(&priv->client->dev, "Firmware update in progress!\n");
        return -EBUSY;
    case PD692X0_FW_BROKEN:
    case PD692X0_FW_NEED_UPDATE:
    default:
        dev_err(&priv->client->dev,
            "Firmware issue. Please update it!\n");
        return -EOPNOTSUPP;

The worker sets bound = true regardless of the error and requeues
without any back-off.

With a "delivering" LED bound, for example through
linux,default-trigger, would this log one dev_err() per bound PI per
second until the firmware is updated, and during the update as well? On
a PD69200 system that is up to 48 lines per second.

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

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205133742.905114-1-github%40szelinsky.de
