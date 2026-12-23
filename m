Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044888;
	b=X0ORAWK1kABVYwxK++B/fqgWNCaZ0gNJpjoaPy5eanRqdeuVL+TE8xV6KTkuMzabfwM0
	 egOXffFOaImN4gJFZrQVo5vjlkMTwP9Uxh+GrP1K/57Oyn6bk9GA3RLM0KY9cMe5NPOCb
	 lbrQn34Q4wCs6F3ROodFfB9RIwzUzo+2folYQplKc2GroyKTRDC6XYyp+EkKLrkr8sXlN
	 omGT2IpMXw2mUif5Hy46hjoODXVpEAY87PWAF0jWjxWWeuP8UBgpJDdlzD0CMNCiejE3U
	 Rv72EN02wQ5voRjbyGM3e6DpXG9nTwwC555R6uV7yCPecYAvovW+Ra33ghlGMxkaXzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044888;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=oPtm6HfTWMzy6EVwjI30F9dSaXwlhkyOSUJoAZqIbZs=;
	b=s7zcqrM/dk9wxOeErrTjsmVHeo9RrMiUIGikcsAS8i2KuGqRc8wZD14fbPk9twjQTGSe
	 gSyRkSjDB1H+c08aiReR5ZREuJRf9qIa3nQvxat6k4femI/8rYydUPTN8FRu0oO+2q2MX
	 iRdko2htcir9pz8a4KmzU4nd5sHKkzJl+IKA5dPCTmBKYyGGK0k1P2aiAep/G+Zo/tvq2
	 1DUyyxVvb69mCFhhbIT9nYwq3UKMhCvc8N6tkoLetQ74bEHsWNWA5eD3UuqHwnbVvCb5H
	 iRtodGPKJDs6eboSKdZozF698lOvbjJe3eE7tOlY2uXmnrgK2N+ik6hp03ItPlr+ptg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G8u/aTd2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13768606A31F;
	Wed, 23 Dec 2026 16:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8u/aTd2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D3661F000DB;
	Wed, 23 Dec 2026 16:54:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044887;
	bh=oPtm6HfTWMzy6EVwjI30F9dSaXwlhkyOSUJoAZqIbZs=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=G8u/aTd25iLoR0R8sfkTDiTqYeuu8YGTVn7xkjG0foBPMdvVeNzMUPYJ2+wDxjOu9
	 WmsZvpE8U3N1I0XN5+U0u8pcdJljmyV8lTSkfMJkLuZ/KieRBrapnazdIIzbwEcaAC
	 PCXOv3Frw/jJi8x3Y2qctRPsq4cX7/E5zrVoMdeWpZskv+yiCPp62KRSCGUiw1FabY
	 tsSZAqnAHx/FzjDRc9qtUVVKAhl2WPyr3PUeu5EddXVibLaylKeeOUaQzxRvretsLs
	 BNHSnu11dMYYQkdSAiMCQzVOabhxgn99tAGXLu+68fZ+3BVN5vPIdZ/K5sVxFKubTa
	 2ql55Bs4L/3QQ==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id 8F73B198003A;
	Wed, 23 Dec 2026 11:54:45 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Wed, 23 Dec 2026 11:54:45 -0500
X-ME-Sender: <xms:1Pwra2_bmjIKk6l39M0AQOzzY0aKEb-2-_b8EACxAb_5NFhWAN2NTw>
    <xme:1Pwraxj89xRjLNsqu2heoKX-COHIi-rCHxjkTt0Oj92UZRkXvOh-QbidMhiwxSuVa
    fLEKqCuxTxq7L1jLSFhR4VwxDwmGYgwT5L7Aib9g_tB-mM0ZcTraUbq>
X-ME-Proxy-Cause: dmFkZTGy2B1Pnx/BhgpZo6pbKcoRdVEXgRFBAtPNOzG8tfQ+8zAwKS01m05vKIvg3x2ayw
    LTBWzxUxHh4JoLk7kS1k+eha1lA3nYgW2RHfE2HJeXUOsqKLhQ2++vaThJrCjFw4f8rRrj
    PZqBDRp6Q3GH+PF2eesY/6i1S5qeurhi/WsfX80Vi5Ssa+2j1Noqq1fhiPJeaFZPt3U4DG
    Zgu6/YklL8HHfsLNO6SiIUH10Ct10cUKN287rm2L9Sk84RfkTbLJm6fKLDzq5UoR+knZTy
    8RfjJg96iMbUMjsYT+X8k1/ihw8hbqq+Apjlpchfg+rVmQSYoDlfJ6rWHS4Iq/9cfC75aC
    9ylJkieLvkK9mMbPBBvDF8ZWvWlmSncqPUO/Ja2sqd4La+01c3FAY2Ugwx03lUDjqe/d4m
    jI4E+aecA3GsO12HhMY1wmKxxbU1PIc3UacQoOTMH+cMrEEPVavs2oEQ/7JKvz7TFGsUiu
    2VHiC2MMPJuQnDsqG65RlhqnUVD5p6HRKsDW8f28yM16WmnfWq+wuhvwvGpHJL0Rr2PIbM
    yOvBgHASa3iWp05f3kXJmGxUSml+Sj2+OyHV8oVV7M445Ox5X7cUn9qiYTMjrB+anHW8BO
    TPE50MxpWI1ply742tjb8i3wkIb3VgirE00AkmzrfuTQedcjuAseY0dwa/OA
X-ME-Proxy: <xmx:1fwrayiLgRJ6dzHYgCLyQSi4y5bgm32fXiyItDDoRORObN28SJe4Dw>
    <xmx:1fwrazKxn0ffzlL1G6syWLeWlIDbXjaZ_ZAry2kG6_BVUO_d_3ta4A>
    <xmx:1fwrayBoHBxbxRSuBc7IoWihuT2EPETJi7zsCfS0HE8bFqnfIZky_A>
    <xmx:1fwrazjWU55lAQ9fYllpxL5k1fsz6aRi3e3UgVJCuj4P76wHe_cbkQ>
    <xmx:1fwra6mTsjUY1A0rTwmqisGym4FrhKUxS1CxPpUQ0Zq5uAtu-p7xEoUf>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 993062F8005B; Wed, 23 Dec 2026 11:54:44 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AA2aFCeYIk9g
Date: Wed, 23 Dec 2026 17:54:24 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-leds@vger.kernel.org, "Lee Jones" <lee@kernel.org>
Message-Id: <c5c2a4a2-6a77-4bdf-83c4-5f9b33c1cee0@app.fastmail.com>
In-Reply-To: <sashiko-outbox-286257@kernel.org>
References: <20261223133836.18820-1-kaloz@kernel.org>
 <sashiko-outbox-286257@kernel.org>
Subject: Re: [PATCH] leds: trigger: netdev: Flush software state before hardware
 control
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 23, 2026, at 14:51, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] leds: trigger: netdev: rtnl_lock to leds_wq deadlock in
>   set_baseline_state()
> --
>
> commit bf483d6e86da3a48a4eed53eff768319fd606d50
> Author: Imre Kaloz <kaloz@kernel.org>
>
> leds: trigger: netdev: Flush software state before hardware control
>
> This commit stops software blinking and flushes set_brightness_work in
> set_baseline_state() before handing an LED over to hardware control via
> hw_control_set().
>
>> diff --git a/drivers/leds/trigger/ledtrig-netdev.c b/drivers/leds/trigger/ledtrig-netdev.c
>> index 870b374fd9c48..4a381d8d38737 100644
>> --- a/drivers/leds/trigger/ledtrig-netdev.c
>> +++ b/drivers/leds/trigger/ledtrig-netdev.c
>> @@ -88,6 +88,13 @@ static void set_baseline_state(struct led_netdev_data *trigger_data)
>>  
>>  	/* Already validated, hw control is possible with the requested mode */
>>  	if (trigger_data->hw_control) {
>> +		/*
>> +		 * A software blink, or a brightness change still queued for a
>> +		 * driver that sleeps, would otherwise land after the hardware
>> +		 * has taken over and override it.
>> +		 */
>> +		led_stop_software_blink(led_cdev);
>> +		flush_work(&led_cdev->set_brightness_work);
>
> [Severity: High]
> Can flushing set_brightness_work here deadlock between rtnl_lock and
> leds_wq?
>
> set_baseline_state() is called under rtnl_lock() from netdev_trig_notify()
> (for example on NETDEV_UP).  Because all LEDs share the single-threaded
> ordered workqueue leds_wq, flushing set_brightness_work for any LED waits
> behind whichever LED's work item is currently running on leds_wq.
>
> On a system with an igc NIC (CONFIG_IGC_LEDS and runtime PM enabled),
> igc_led_brightness_set_blocking() runs on leds_wq and calls
> pm_runtime_get_sync(), while igc_runtime_suspend() -> __igc_shutdown()
> acquires rtnl_lock() while the device is suspending:
>
> CPU0 (runtime PM)         CPU1 (leds_wq)            CPU2 (netdev notifier)
> -----------------         --------------            ----------------------
> igc_runtime_suspend()
>   [RPM_SUSPENDING]
>   __igc_shutdown()
>                             set_brightness_delayed()
>                               igc_led_set()
>                               pm_runtime_get_sync()
>                               <-- waits for CPU0
>                                                     [holds rtnl_lock]
>                                                     netdev_trig_notify()
>                                                       set_baseline_state()
>                                                         flush_work(...)
>                                                         <-- waits for CPU1
>     rtnl_lock()
>     <-- waits for CPU2
>
>  *** DEADLOCK ***
>
> This permanently wedges rtnl_lock and leds_wq, blocking network interface
> management and all sleeping LED updates, and also triggers a lockdep
> inversion splat.

The chain it describes is there in the code. set_baseline_state() runs
from netdev_trig_notify() under rtnl, so the flush_work() waits for
set_brightness_work with rtnl held. leds_wq is an ordered workqueue,
igc_led_set() calls pm_runtime_get_sync() from that work, and the
runtime suspend path reaches __igc_shutdown(), which takes rtnl_lock().

flush_work() only blocks when this LED's own work is pending or
running, so the sequence needs a second LED's work queued behind the
running igc one while a runtime suspend is in flight. I think that is
narrow, but I have not reproduced it. I have no igc hardware, and I
tested only with the BCM5481 PHY LEDs.

If you would like it handled, I can send a v2 that avoids the flush
under rtnl. If you are happy with the patch as it is, I will leave it.


Thanks,
Imre
