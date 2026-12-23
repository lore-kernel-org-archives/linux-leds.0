Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033910;
	b=wh25veVrpF+cNIG9nd5usQzI+RZOmuZnsmsMLjKu6U9njWmUT2xW8NW4UZ9pf/ELsfRC
	 VfYa6l88BoBDpI5vw/adKSxcS5QQ+bbO6cPVs4Rde9IIGVoqwG1lVLj+jKp18n6MW4N5l
	 Q6K8VMiQmo7StrsjUE12tmxlRsN4BvKnZSRE/+CPJjYeCRnHOexUJORx77r3H5jxi5Fv5
	 Ju+IwsMpSyNr6Ud2+asflGj2/3+FyVb57VxPXxd7ZkErxbCWPkejEYdn/r5Eu8iIA0iFS
	 8PKH7TF8jF+KZFDiZgxkYJKzy7P5pOtNvKatvUXgYqg8WZ/PMXGYCJoKvOuz1xKqoSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033910;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g91qI2gPbYFyH2COOZ1APtGyTKH39BM8xY6OqpVcMiY=;
	b=1DJz2ESl0e0MMiFB4bvfnXP7gh3y3vktOicyqnHtXfshOcovk7ekEkq2jLiBxTiuXNfm
	 afCqJPQZGQ9nsNnq2S8/uOY0+qejNUHt4k7Hwq+sCjl/9hp4dR5SfSaYVfOWFyl1Rlu4V
	 2uGGYP9SAOozliBe1EmabPkDoVBY43nZ4ChxtQEoZPE5ds4hgpfrI/raTWbR/18J+LvhR
	 rX19zNT2Awh/jNN5MVy4fOVrCMtNr63m2K+qrFxZWkfrr4qclqNeNQDoTA69idfq5Obfy
	 X8p0V13Q+4AH2XJeUiceggkVEZibI39um6PK/y/gMgAIcemf43z75ATDuvlybliR96Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UvMTA1au;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C973A606A31A
	for <linux-leds@vger.kernel.org>; Wed, 23 Dec 2026 13:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UvMTA1au
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86A241F000D9;
	Wed, 23 Dec 2026 13:51:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798033910;
	bh=g91qI2gPbYFyH2COOZ1APtGyTKH39BM8xY6OqpVcMiY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UvMTA1auKzBrXu0y/wpU3T3HLTuaxgUyT4CRfmDqP4TLAyQrxeYm/4xhzHLvQLcec
	 G+JYBsU1tw6L29o3gwllyrbQIo0WFt0AG4B1n9rL5R9MS7i9zOibspBwTj7V6WdbMX
	 ZB5Sam83RcOgn6ujPeteIIdt8WRsTcEB1ESaT+B+xTDjUP7RfKsfsi9OzsVybqdSjK
	 JUZtDje48jK2sc+h4OXwkEh+DOkYDoc50z8Vm8ACtX+Bm6zWslNGpUTTCh12DIihPJ
	 SZLTBjVpCsMuATbN1+zmjmNKCBzwCBZK9HjRxkHEjE/LDBVKIDwdXvXv+m0ZwVlcuo
	 rpUxYyeVHTwHg==
Message-ID: <sashiko-outbox-286257@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: trigger: netdev: Flush software state before
 hardware control
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imre Kaloz" <kaloz@kernel.org>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261223133836.18820-1-kaloz@kernel.org>
References: <20261223133836.18820-1-kaloz@kernel.org>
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
Date: Wed, 23 Dec 2026 13:51:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] leds: trigger: netdev: rtnl_lock to leds_wq deadlock in
  set_baseline_state()
--

commit bf483d6e86da3a48a4eed53eff768319fd606d50
Author: Imre Kaloz <kaloz@kernel.org>

leds: trigger: netdev: Flush software state before hardware control

This commit stops software blinking and flushes set_brightness_work in
set_baseline_state() before handing an LED over to hardware control via
hw_control_set().

> diff --git a/drivers/leds/trigger/ledtrig-netdev.c b/drivers/leds/trigger=
/ledtrig-netdev.c
> index 870b374fd9c48..4a381d8d38737 100644
> --- a/drivers/leds/trigger/ledtrig-netdev.c
> +++ b/drivers/leds/trigger/ledtrig-netdev.c
> @@ -88,6 +88,13 @@ static void set_baseline_state(struct led_netdev_data =
*trigger_data)
> =20
>  	/* Already validated, hw control is possible with the requested mode */
>  	if (trigger_data->hw_control) {
> +		/*
> +		 * A software blink, or a brightness change still queued for a
> +		 * driver that sleeps, would otherwise land after the hardware
> +		 * has taken over and override it.
> +		 */
> +		led_stop_software_blink(led_cdev);
> +		flush_work(&led_cdev->set_brightness_work);

[Severity: High]
Can flushing set_brightness_work here deadlock between rtnl_lock and
leds_wq?

set_baseline_state() is called under rtnl_lock() from netdev_trig_notify()
(for example on NETDEV_UP).  Because all LEDs share the single-threaded
ordered workqueue leds_wq, flushing set_brightness_work for any LED waits
behind whichever LED's work item is currently running on leds_wq.

On a system with an igc NIC (CONFIG_IGC_LEDS and runtime PM enabled),
igc_led_brightness_set_blocking() runs on leds_wq and calls
pm_runtime_get_sync(), while igc_runtime_suspend() -> __igc_shutdown()
acquires rtnl_lock() while the device is suspending:

CPU0 (runtime PM)         CPU1 (leds_wq)            CPU2 (netdev notifier)
-----------------         --------------            ----------------------
igc_runtime_suspend()
  [RPM_SUSPENDING]
  __igc_shutdown()
                            set_brightness_delayed()
                              igc_led_set()
                              pm_runtime_get_sync()
                              <-- waits for CPU0
                                                    [holds rtnl_lock]
                                                    netdev_trig_notify()
                                                      set_baseline_state()
                                                        flush_work(...)
                                                        <-- waits for CPU1
    rtnl_lock()
    <-- waits for CPU2

 *** DEADLOCK ***

This permanently wedges rtnl_lock and leds_wq, blocking network interface
management and all sleeping LED updates, and also triggers a lockdep
inversion splat.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223133836.1882=
0-1-kaloz@kernel.org?part=3D1
