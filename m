Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275214;
	b=eVyooUFc4qRHDgN4hdUWhws5vNzQLBJTHSWKEAvQx5GjL+4DzLekprkKYeFTzZtgL+Jx
	 x2YVpq2HKASWerVSOKw0bNVORJDv8IuG5TsN3mJxh8pO16nUx71UYD96VQjci8ZvofGf/
	 P1LIO1u7rixBsN+OuDJVAB8lpnURTh0xB4dkTe89SFH/mhAECu+AaU9fWxWUq0OmEmOVP
	 1xknY/4o6PW/QhVf1EFy4FHvk7sIqgUDbqZBfPo/Se3cGOGyQKWMXU/nbwXWUDjbCrtLi
	 IxPlL+7N73P+PvqeHU5rFE1OtHLQdTNdgsiTh8u0hEyE9bgJjB92ciXBuwhmfxan7+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275214;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=0ApQqRDbldPtjPCyr8Lnvwkiuy0yCyJ3egwlbHGfM7k=;
	b=dX8cXMfvV/n2cd0cG5LHyF2DHN+fu3yEhe8lqTFr+sk8WZhDOSIZu8MjSqDGD/4mWYXr
	 VdOVLicmdXQhiwRuNPqpeDmrbQ624zGbG5Pi6UmrwENmLevuop7Xo5nyM3p57puqN2Lvm
	 8guJmGeiR15aCcsBdMO93dqBZ/qqqfio6x+/1ewLtvckxe6252LSJ5QrI6PvR9Qu8Eia/
	 1K6snB19F1f29i37qu/iPUt9g5eGNKTnfiF6C2FDYEeAtohG4ZA+Yu9CmUU+P6o64NR16
	 l7LrvDViRBLBDo3Cw0weA0w10banlGz/depIz3ymrBs5uSV3Nx0LQmidE760Ovdu50g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRqosoUb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7073606A33C;
	Mon, 14 Dec 2026 19:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRqosoUb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 154D11F01564;
	Mon, 14 Dec 2026 19:06:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797275214;
	bh=0ApQqRDbldPtjPCyr8Lnvwkiuy0yCyJ3egwlbHGfM7k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HRqosoUb0n3LWg2vPdMxl4GxqXJdrl34n3aNY+sgDmFCJvvuRV7gGMUPewRlAm26h
	 wu33TqC1yV7BCSV1dqhDPfzlfyRRogpQzDkayQaOWjfWy+6XPBqGlo+YxU9QMCdhiJ
	 WkOwUggUtLFQkErq6YDtTNLK+8KqkVw6RLnZp4BOTAGyaFI/uO0xW7GfaELBGhkjlt
	 yzSGgyIDIHpTjX6F17R0tfGCbIzBFJY+QVtqXXSCygrw/ajDgXzAUHmclBNo/nr9Yf
	 NTT4O0EsyoJSBC9gDvTCvkNQHFpGxumeI3jzf9BjKzf01egsQD0h77dsgeUGxEBTD5
	 D0fK+ZRH1evig==
Subject: Re: [PATCH net-next 2/4] leds: trigger: netdev: flush pending sw work
 before calling hw_control_set()
From: netdev-bot+sashiko@kernel.org
To: paul.louvel@bootlin.com
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, Frank.Li@nxp.com, lee@kernel.org,
 pavel@kernel.org, griffin@kroah.com, linusw@kernel.org, brgl@kernel.org,
 woojung.huh@microchip.com, UNGLinuxDriver@microchip.com,
 maxime.chevallier@bootlin.com, miquel.raynal@bootlin.com,
 thomas.petazzoni@bootlin.com, pascal.eberhard@se.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-leds@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org
Date: Mon, 14 Dec 2026 19:06:52 +0000
Message-ID: <179727521263.3136.17041073388656536114@kernel.org>
In-Reply-To: <20261210-lan9303-leds-feature-v1-2-9919377d2b93@bootlin.com>
References: <20261210-lan9303-leds-feature-v1-2-9919377d2b93@bootlin.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 (1) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] leds: trigger: netdev: deadlock from flush_work() under
  rtnl_lock()
- [Low] The patch fixes a generic bug but carries no Fixes: tag (and no
  Cc: stable).
- [Low] The commit message understates and obscures the bug, and it
  breaks the LED subsystem subject convention.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  set_baseline_state() in drivers/leds/trigger/ledtrig-netdev.c ignores…

--

leds: trigger: netdev: flush pending sw work before calling hw_control_set()

This patch changes set_baseline_state(). Before it calls hw_control_set(),
it now stops the software blink timer and flushes the LED core's
set_brightness_work. Without this, a leftover software brightness update
can overwrite the hardware offload setting.

> leds: trigger: netdev: flush pending sw work before calling hw_control_set()
>
> Before an LED was offloaded to hardware, it might have controlled via
> software and scheduled a brigthness work.
> If a driver use the same bit for enabling hardware offload or gpio for
> software control, it might execute just after hw_control_set() has been
> called, and erase the setting.

[Severity: Low]
This isn't a bug, but I have a few comments on the commit message.

The LED subsystem convention is to capitalize the description after the
prefix, for example:

leds: trigger: netdev: Flush pending sw work before calling hw_control_set()

There are some typos: "brigthness", "it might have controlled" (missing
"been"), and "If a driver use".

Is the problem really limited to drivers that share a bit between offload
and software control? The hw_control_set kernel-doc in include/linux/leds.h
says:

    Deactivate hardware blink control by setting brightness to LED_OFF via
    the brightness_set() callback.

So a stale brightness_set() or brightness_set_blocking() call that runs
after hw_control_set() would undo the offload on any driver that follows
this contract. For example, qca8k_led_brightness_set() in
drivers/net/dsa/qca/qca8k-leds.c writes to the same field that
hw_control_set programs for rule control:

    val = QCA8K_LED_ALWAYS_OFF;
    if (brightness)
        val = QCA8K_LED_ALWAYS_ON;

Could the changelog also describe the triggering sequence? First the LED
blinks in software (rx/tx via led_blink_set_oneshot()). Then a mode
attribute write or NETDEV_UP switches it to hw control.

> Disable software blink and flush any remaining work before calling
> hw_control_set().
>
> Signed-off-by: Paul Louvel (Schneider Electric) <paul.louvel@bootlin.com>

[Severity: Low]
Should this have a Fixes: tag and Cc: stable? The bare hw_control_set()
call in set_baseline_state() came in with:

Fixes: 7c145a34ba6e ("leds: trigger: netdev: add support for LED hw control")

Since that commit, netdev_led_attr_store() (which recomputes hw_control
through can_hw_control()) or netdev_trig_notify() on NETDEV_UP can move a
software-blinking LED to hw control. netdev_led_attr_store() cancels only
trigger_data->work. It does not touch led_cdev->blink_timer or
set_brightness_work, so a leftover oneshot tick can still run after
hw_control_set():

led_timer_function()
  led_set_brightness_nosleep()
    brightness_set() or queue_work(set_brightness_work)

That puts the LED back under software control while "offloaded" still
reads 1.

In-tree drivers such as qca8k are affected too, not only the lan9303 driver
added later in this series. Without the tag, stable kernels won't pick up
this fix automatically.

> diff --git a/drivers/leds/trigger/ledtrig-netdev.c b/drivers/leds/trigger/ledtrig-netdev.c
> index 870b374fd9c48..21543303a7159 100644
> --- a/drivers/leds/trigger/ledtrig-netdev.c
> +++ b/drivers/leds/trigger/ledtrig-netdev.c
> @@ -88,6 +88,8 @@ static void set_baseline_state(struct led_netdev_data *trigger_data)
>  
>  	/* Already validated, hw control is possible with the requested mode */
>  	if (trigger_data->hw_control) {
> +		led_stop_software_blink(led_cdev);
> +		flush_work(&led_cdev->set_brightness_work);
>  		led_cdev->hw_control_set(led_cdev, trigger_data->mode);
>  
>  		return;

[Severity: High]
Can this deadlock while rtnl_lock is held? set_baseline_state() runs
under rtnl_lock() when it is called from netdev_trig_notify() and from
device_name_store() via set_device_name(). With this patch it now
waits on leds_wq with rtnl held.

leds_wq is a single ordered workqueue shared by every LED class
device. leds_init() creates it with alloc_ordered_workqueue("leds", 0),
and led_classdev_register_ext() assigns it to led_cdev->wq. So
flush_work() on this LED's set_brightness_work also waits for any
unrelated LED work queued ahead of it.

One cycle looks reachable with igc LEDs (CONFIG_IGC_LEDS, runtime PM
set to auto):

  1. Runtime PM moves the igc device to RPM_SUSPENDING and calls
     igc_runtime_suspend() -> __igc_shutdown(). That path then
     blocks in rtnl_lock(), which is held by step 3.

  2. The leds_wq worker runs set_brightness_delayed() for an igc LED.
     igc_led_brightness_set_blocking() -> igc_led_set() calls
     pm_runtime_get_sync(). rpm_resume() then sleeps until the
     RPM_SUSPENDING transition from step 1 completes.

  3. NETDEV_UP arrives for another netdev-triggered LED, such as a
     PHY or DSA LED, and sets trigger_data->hw_control to true. That
     LED still has a set_brightness_work queued on leds_wq behind the
     igc one from software mode. With rtnl_lock() held,
     set_baseline_state() calls flush_work() on that work and waits
     behind step 2.

Step 1 waits on step 3, step 3 waits on step 2, and step 2 waits on
step 1. That wedges rtnl system-wide, along with every blocking LED
brightness update, until reboot.

Before this patch nothing flushed set_brightness_work under rtnl, so
this dependency is new. Because leds_wq is ordered, flush_work() also
makes lockdep record a rtnl_lock -> leds_wq dependency.

Would cancel_work_sync() be enough here? It removes this LED's queued
work without waiting for unrelated items ahead of it. The pending
LED_SET_BRIGHTNESS* bits in led_cdev->work_flags would then need
clearing so a later run doesn't replay them. It would still wait if
this LED's own work is already running, though. Or does the
stop/flush need to move out of the rtnl-held paths entirely?

[Severity: Medium]
This isn't a bug introduced by this patch, but should the return value of
hw_control_set() be checked here? The kernel-doc in include/linux/leds.h
says:

    Return 0 on success, a negative error number on flags apply fail.

lan9303_hw_control_set() can return regmap or preset-lookup errors, for
example. When that happens, trigger_data->hw_control stays true and
"offloaded" reports 1. set_baseline_state() then returns without falling
back to software control, so the LED is left uncontrolled.

The patch doesn't make this worse. Every caller (netdev_led_attr_store(),
netdev_trig_notify() and set_device_name()) already runs
cancel_delayed_work_sync(&trigger_data->work) first, so the end state on
failure is the same either way. The unchecked return dates back to commit
7c145a34ba6e.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210-lan9303-leds-feature-v1-0-9919377d2b93%40bootlin.com
