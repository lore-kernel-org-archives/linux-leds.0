Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699326;
	b=EF6FiQvQHs1oq+VLBZchosAUdMzg6JfZOqZet90DIlugAMWI+LG+Uo0z7JElRH6mtIQu
	 BmsZLMhdv5W7Yq/hCTBVjIUjzW/UJtJsubG1fP0s8HYgWPNbGKtqddCeoF/iVwbQ23SD8
	 tyG6P/r1tSz5yUNwE3vnKE3Is1a9nLNjxilmpMa60eQUvRGpyQvO5sWQtcJitbEkvQI5i
	 1F3tXy0IxgF7FgJFK277vqiZko5hsXdrX/hUVygDVYTxlQxIbGpiprJAMNvNOk5c+cToo
	 2EZW75ArIEJ9PPbImKJv3KRdJBji7z9Cr7MEimun0RbOEOHiM5RdhpGtHAyEVwyROtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699326;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fhYU1xNPdlI57qA3IA7J1bO7R0SgAB7ynPHnFvHVWUY=;
	b=KC/JyEqpmHva5u9QsdEVKF0FBYZpIF2gKGZ5h8hVDnbRkGOu83m+tPU3Q+BM87FLiyxI
	 Oemf03bjY5pSqcbG6sh89WXdfanx+ENTSCH93zBCA2Ztala1fI0tlt/AC1fSUNuMNp2fw
	 zRNjtKrL1wUCtzICq+NjQYuWmw6WLtwEHJ6hFP93pUwjPHmkBY0rLzCAeWBqtCP9Qoxe7
	 i7eyVtBQI0yfwbIVUIMcRZN3hPXq4Jli54XOfddM6RTyON0eFdaKwNxft/Vhbvq598C8K
	 TCQC3mXCQ1zeCK0O4vpJ0NE/3FwZLIAT/Jcf7UsQSVALGjr/1CLDQMBeBfLKROXh5ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKntrcrL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CC4606A31F
	for <linux-leds@vger.kernel.org>; Thu, 31 Dec 2026 06:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKntrcrL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 075441F000DA;
	Thu, 31 Dec 2026 06:42:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798699326;
	bh=fhYU1xNPdlI57qA3IA7J1bO7R0SgAB7ynPHnFvHVWUY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KKntrcrLXt62boFaEz6rV5bBdG/s1BZwv7j81chY15I35Ow7U9S0hc0LCEj+9OovB
	 eW+kqKDfx6FMcRd7ppazIyYTMxmVW7ViC1PPrSDJH2uSDqGMUoneMb8G2g1paTFNEO
	 c0+RxO4NIps/u5950SJK7v+qru5uUymbnLONpVJ2CUqV+QuQIGskOpRxW/wq3kVT0z
	 EUw76odRLKE5nre/syy0mRw4tfOUCwTJ3fsPaR0MVnLD4PNqQBCBOZxLhnvGZvLuim
	 GmXhdsUxKWDLijS6WD2E9/CEFEAEAcEMEJSZl4MBZvpRMJZltlJtdSAc9cKMk8FRJm
	 bxiAkOYQqeqyA==
Message-ID: <sashiko-outbox-293642@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] leds: rgb: ktd202x: Keep dark components off when
 changing blink mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carson White" <carsonwhite060@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261231063032.847-2-carsonwhite060@gmail.com>
References: <20261231063032.847-1-carsonwhite060@gmail.com>
 <20261231063032.847-2-carsonwhite060@gmail.com>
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
Date: Thu, 31 Dec 2026 06:42:05 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] leds: ktd202x: blink mode lost in ktd202x_blink_set() when
  all subleds are 0
- [Medium] leds: ktd202x: stale subled brightness in
  ktd202x_blink_mc_set() async race
- [Medium] leds: ktd202x: unlocked cdev->brightness read in
  ktd202x_blink_single_set()
--

commit 5347c5dfbf8baa81af61c98afe0006730cb4406c
Author: Carson White <carsonwhite060@gmail.com>

leds: rgb: ktd202x: Keep dark components off when changing blink mode

This commit skips setting the ON and PWM1 bits in ktd202x_blink_set() for
subleds with zero brightness, and populates info.brightness in
ktd202x_blink_single_set().

> diff --git a/drivers/leds/rgb/leds-ktd202x.c b/drivers/leds/rgb/leds-ktd2=
02x.c
> index f1822281c3e61..31ac9f8810dec 100644
> --- a/drivers/leds/rgb/leds-ktd202x.c
> +++ b/drivers/leds/rgb/leds-ktd202x.c
> @@ -282,6 +282,9 @@ static int ktd202x_blink_set(struct ktd202x_led *led,=
 unsigned long *delay_on,
>  		int channel =3D subleds[i].channel;
> =20
>  		ctrl_mask |=3D KTD202X_CHANNEL_CTRL_MASK(channel);
> +		if (!subleds[i].brightness)
> +			continue;
> +
>  		ctrl_on |=3D KTD202X_CHANNEL_CTRL_ON(channel);
>  		ctrl_pwm1 |=3D KTD202X_CHANNEL_CTRL_PWM1(channel);
>  	}

[Severity: Medium]
Can this silently drop hardware blink mode when all multicolor subleds
have zero brightness?

If hardware blinking is enabled while multi_intensity is 0 0 0, every
iteration continues and ktd202x_blink_set() writes 0 (all channels off)
to KTD202X_REG_CHANNEL_CTRL while returning 0 to the LED core.  Because
ktd202x_brightness_set() infers mode_blink solely from finding a channel
in KTD202X_CHANNEL_CTRL_PWM1 state, a later nonzero multi_intensity write
sees all channels off and turns the LED on steady instead of blinking.

Tracking blink mode in struct ktd202x_led would avoid losing it when all
channels are dark.

[Severity: Medium]
Can ktd202x_blink_mc_set() pass stale subled_info[].brightness values to
ktd202x_blink_set() when a delay_on or delay_off write races ahead of
set_brightness_work?

brightness_store() and multi_intensity_store() update cdev->brightness
and subled_info[].intensity synchronously, but defer
ktd202x_brightness_mc_set() (and led_mc_calc_color_components()) to
set_brightness_work.  led_delay_on_store() and led_delay_off_store()
call ktd202x_blink_mc_set() synchronously without flushing that work, and
ktd202x_blink_mc_set() skips recalculating subled brightness whenever
cdev->brightness is already nonzero:

CPU0                                    kworker
brightness_store(192)
  cdev->brightness =3D 192
  schedule_work(&set_brightness_work)
led_delay_on_store(500)
  ktd202x_blink_mc_set()
    cdev->brightness !=3D 0 (skip calc)
    ktd202x_blink_set()
      subleds[i].brightness =3D=3D 0        <-- stale; writes CHANNEL_CTRL =
=3D 0
                                        set_brightness_delayed()
                                          ktd202x_brightness_mc_set()
                                            CHANNEL_CTRL is 0 -> steady on

When brightness_store() moves brightness from 0 to nonzero (or
multi_intensity_store() changes color) right before a delay_on write,
ktd202x_blink_set() either clears KTD202X_REG_CHANNEL_CTRL and loses
blink mode or enables the previous color's channels.

> @@ -349,6 +352,7 @@ static int ktd202x_blink_single_set(struct led_classd=
ev *cdev,
>  		return ktd202x_brightness_single_set(cdev, LED_OFF);
> =20
>  	info.channel =3D led->index;
> +	info.brightness =3D cdev->brightness;
> =20
>  	return ktd202x_blink_set(led, delay_on, delay_off, &info, 1);
>  }

[Severity: Medium]
Does this unlocked read of cdev->brightness introduce a race in
ktd202x_blink_single_set()?

led_delay_on_store() and led_delay_off_store() invoke
ktd202x_blink_single_set() without holding led_access, and
ktd202x_brightness_single_set() updates cdev->brightness before locking
chip->mutex.  Because ktd202x_blink_single_set() snapshots
cdev->brightness into info.brightness before ktd202x_blink_set() acquires
chip->mutex, a concurrent LED_OFF can race in between:

CPU0                                    CPU1
led_delay_on_store(500)
  ktd202x_blink_single_set()
    cdev->brightness !=3D 0
                                        led_delay_on_store(0)
                                          ktd202x_brightness_single_set(0)
                                            cdev->brightness =3D 0
                                            CHANNEL_CTRL =3D 0
    info.brightness =3D cdev->brightness  <-- reads 0 unlocked
    ktd202x_blink_set()
      writes CHANNEL_CTRL =3D 0
  cdev->blink_delay_on =3D 500

This leaves blink_delay_on nonzero while KTD202X_REG_CHANNEL_CTRL is off,
so a subsequent brightness update sees all channels off and switches to
steady on instead of blinking.  Conversely, if CPU0 snapshots a nonzero
info.brightness right before CPU1 turns the LED off and calls
ktd202x_chip_disable(), ktd202x_blink_set() can write registers to a
disabled chip or turn the channel back on.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231063032.847-=
1-carsonwhite060@gmail.com?part=3D1
