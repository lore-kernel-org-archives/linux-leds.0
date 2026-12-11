Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008241;
	b=Swh/weHM2OGs3iEw97sSMFSVnTaPX6AS07F8dDxL/EfcM9Hnz12s5lGqufMZI8u5xC1P
	 63Gs/pGwC7SiZ0DJ/K6+Dq8UPEGYOcezLu2GKAYZ8SivDvWZT3VUH1w9PCMBE35LygYBy
	 5QoBA9fFHM2ApEodJqXMqj3qjvtOzzFK4oW8vA4dYAl/i69byj725CkZ8f+5HqHVr/Kvu
	 xvM88DQhMoqPEAuce9M83gbEU/uMLyukOpYW9Q3WFEY4MbxQwYpZMWurDN59G22I59nIr
	 VPrGz3lNXBiO67BlOgluNj4JhLuybfViOhbIEpgB5yVveMMFuKmlB/5V0nagy3RwV9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008241;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GTVKQpJhNrFab/8bGw0CcdDETStN1ux2Mcyj99awry8=;
	b=tfk6RPtuJqj6IbbzLmxjzWlVN5EM12OMHx3hFY/csZQy7KlQTF4LcQAkH2p2j+bVmJ8Q
	 8EtNtSfawXt9vfWgb7TaVNkjm7yah3vjEcVIkk05m1oqsvUyl4oR41G+TIyfS3EW2KcO1
	 HoIppzeP+tEXPRC7+QFleIwAqwgkXEERBbU5gDfIAPT/p+OSBNfAP3nN/LBC6ZLpz+FhM
	 99vmu7mntppK+LwWeJUaEB5RsoeVyAfXwoZVRDPFkwAtNrGyfeKXlSVO7JXmAFFNNn4/r
	 RyXPJSbb+PHpVOItLQ1XCRZysMXRZSR2UypVagTw02U0BbywRWc19hitdFoPQtFOLkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NL6OgKfl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 629FA606A32D;
	Fri, 11 Dec 2026 16:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NL6OgKfl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC4F41F01563;
	Fri, 11 Dec 2026 16:57:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008241;
	bh=GTVKQpJhNrFab/8bGw0CcdDETStN1ux2Mcyj99awry8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NL6OgKflIfFxifFpu1p96hdtKRPkGgSbCmGciyWKAPCk+xcGCohFvc4xpElWkRJsv
	 BcfoX73LmMZDPdfk4RM8/7JlNL/okAprVlG8OSjCmo+SyHcHzwh8x1e/+kFCNFyxdG
	 tzZcgwKr2gUCr2JYqjA6DoVcJCL8zaA1pJc0KZn8JfR0vVyxSQOZNc7ughpDEZtM9U
	 TV6vRCaqv1atLTXgsnLige5lL0R/Ae548ziGgXlBSrpuTQEoqcIhPT2VvzCV7g6NAl
	 FAsK46hJJvamNSIPJFwetS9DWKKE5XgqlXijbD2OazGsQW7b9O6NLFzynzQ+G699h+
	 vdkNIFvewvszw==
Message-ID: <sashiko-outbox-264026@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 2/4] leds: trigger: netdev: flush pending sw
 work before calling hw_control_set()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Louvel" <paul.louvel@bootlin.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261210-lan9303-leds-feature-v1-2-9919377d2b93@bootlin.com>
References: <20261210-lan9303-leds-feature-v1-0-9919377d2b93@bootlin.com>
 <20261210-lan9303-leds-feature-v1-2-9919377d2b93@bootlin.com>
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
Date: Fri, 11 Dec 2026 16:57:20 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] leds: trigger: netdev: deadlock from flush_work() under
  rtnl_lock()
- [Medium] leds: netdev: flush_work() on leds_wq inverts lock order with
  wiphy.mtx
- [Low] leds: trigger: netdev: commit subject description is not
  capitalized
- [Low] leds: trigger: netdev: missing Fixes trailer for commit
  7c145a34ba6e
--

commit 49819f55b945e9aa772eb7c2b39e6c7ac4f4337e
Author: Paul Louvel <paul.louvel@bootlin.com>

> leds: trigger: netdev: flush pending sw work before calling hw_control_se=
t()

[Severity: Low]
Per the LEDs subsystem convention, the description after the prefix is
capitalized ("Flush" rather than "flush").

>
> Before an LED was offloaded to hardware, it might have controlled via
> software and scheduled a brigthness work.
> If a driver use the same bit for enabling hardware offload or gpio for
> software control, it might execute just after hw_control_set() has been
> called, and erase the setting.
>
> Disable software blink and flush any remaining work before calling
> hw_control_set().
>
> Signed-off-by: Paul Louvel (Schneider Electric) <paul.louvel@bootlin.com>

[Severity: Low]
This fixes a race introduced when hardware control support was added.
Should this include:

  Fixes: 7c145a34ba6e ("leds: trigger: netdev: add support for LED hw contr=
ol")

> diff --git a/drivers/leds/trigger/ledtrig-netdev.c b/drivers/leds/trigger=
/ledtrig-netdev.c
> index 870b374fd9c48..21543303a7159 100644
> --- a/drivers/leds/trigger/ledtrig-netdev.c
> +++ b/drivers/leds/trigger/ledtrig-netdev.c
> @@ -88,6 +88,8 @@ static void set_baseline_state(struct led_netdev_data *=
trigger_data)
> =20
>  	/* Already validated, hw control is possible with the requested mode */
>  	if (trigger_data->hw_control) {
> +		led_stop_software_blink(led_cdev);
> +		flush_work(&led_cdev->set_brightness_work);
>  		led_cdev->hw_control_set(led_cdev, trigger_data->mode);
> =20
>  		return;

[Severity: High]
Can calling flush_work() here deadlock with rtnl_lock() on the global
leds_wq?

leds_init() allocates a single global ordered workqueue (leds_wq) shared by
all LEDs, so only one set_brightness_work item can run at a time.
set_baseline_state() is called with rtnl_lock() held from
netdev_trig_notify() (for example on NETDEV_UP) and device_name_store().

On a system with an igc NIC using runtime PM and CONFIG_IGC_LEDS,
igc_runtime_suspend() sets RPM_SUSPENDING and calls __igc_shutdown() ->
rtnl_lock(), while igc_led_set() running on leds_wq calls
pm_runtime_get_sync() and waits for RPM_SUSPENDING to finish.  If an
unrelated netdev-triggered LED has set_brightness_work queued behind the
igc LED on leds_wq when it transitions to hw_control, flush_work() blocks
under rtnl_lock():

CPU0 (rpm)            CPU1 (leds_wq)          CPU2 (notifier)
----------            --------------          ---------------
rpm_suspend()
  RPM_SUSPENDING
  __igc_shutdown()
                      igc_led_set()
                        pm_runtime_get_sync()
                        <-- waits on RPM
                                              rtnl_lock()
                                              netdev_trig_notify()
                                                set_baseline_state()
                                                  flush_work()
                                                  <-- waits on leds_wq
  rtnl_lock()
  <-- waits on rtnl_lock

 *** DEADLOCK ***

This wedges rtnl_lock(), leds_wq, and the runtime PM worker permanently,
and also records an rtnl_lock -> leds_wq dependency in lockdep because
flush_work() on an ordered workqueue touches the workqueue-wide lockdep
map.  Using cancel_work_sync() (and clearing pending work_flags) would
cancel queued work without waiting behind unrelated items on leds_wq,
though it would still wait if this LED's own work item were already
running.

[Severity: Medium]
Does flush_work() here also invert lock ordering with cfg80211 wiphy.mtx?

rtw89_led_set() runs on the shared ordered leds_wq and acquires
wiphy_lock().  In the reverse direction, cfg80211_register_netdevice() and
_cfg80211_unregister_wdev() hold wiphy.mtx across netdev_trig_notify() ->
set_baseline_state() -> flush_work(&led_cdev->set_brightness_work).

Because brightness_store() does not synchronize with trigger_data->lock and
set_device_name() does not clear trigger_data->hw_control, a concurrent
brightness write can queue set_brightness_work while an offloaded LED is
rebound to a wireless netdev with hw_control still true:

CPU0 (cfg80211)                   CPU1 (leds_wq)
----                              ----
lock(&rdev->wiphy.mtx)
                                  lock((wq_completion)leds)
lock((wq_completion)leds)
                                  lock(&rdev->wiphy.mtx)

 *** DEADLOCK ***

CPU0: cfg80211_register_netdevice() -> netdev_trig_notify()
      -> set_baseline_state() -> flush_work()
CPU1: set_brightness_delayed() -> rtw89_led_set() -> wiphy_lock()

This triggers a lockdep circular dependency splat and can permanently
deadlock wiphy.mtx, rtnl_lock(), and leds_wq if rtw89_led_set() is
executing ahead of the pending work item.  Using cancel_work_sync()
instead of flush_work() avoids waiting behind unrelated LEDs on leds_wq
and avoids taking the workqueue-wide lockdep map.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-lan9303-le=
ds-feature-v1-0-9919377d2b93@bootlin.com?part=3D2
