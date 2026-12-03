Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302229;
	b=Mz7bgowSTtPpi2BuG/6cYBN3KESCzdTBsA3ihhv6O0RDYS7ddedXvfoi+oVs9eKS5yj6
	 /FD3WlLLCntD8bzbxRlRiGKNo3ws6aI+fA4ze2Ddc+1JcPvZFw9KmBR21IsCjr254Q+uf
	 We0MKDbbLOHmoUqU504mr34s+nHg1G+bUdMlbmMAIqAzYw3cppMIy6p9t85JXK2K/opAi
	 W8l7e3LUHxUx5EGRLPLw+40lkByepbh9VVbCFlIyxJHTlkAtuciGHGqAXftbKu28S9lYR
	 3GJqzCTncQ8h/lyRdGIMuxkkXIr41kt0HsF+SzlvYAmUHGO/4QYuKL/nWG1hl5dGzSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302229;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dtxYTfxR2PLTqvbQd58nQ2r4pJibbMl3aEUFJtsNnkQ=;
	b=zhLQ+hCWq20ebEqfB1Pcg2TKMskL6U6AbqzFEGstavf75g7oBqS0S/xkV+8WS5HAS4Ej
	 7TKPOOj5EUZCYog3U52Tb6Chs7h7vrBSVn+OrTFJNgzHAAMAKdRBLPZzdqEXJrmtlMtjb
	 Jf+RGVXugSdbui8gXZalaxp0w6udlmh2/K+BE8tk8xtcPvxAyUECuTkk2B6JzNtCEh/VT
	 YkJVXtrUKJPHh3+aYsTEmlD576wgBVcgyqnbCdRmlbGyqfCIHJGkdW/sGKN+rXbDEHTE+
	 r6mxMvSGA4jmyrhMUT3O4wSOY5yDSqDGZOCeOvAsr8Ehs8ao2teI1gPdMCeEHn2Y1aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QlN16geO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA848606A32C
	for <linux-leds@vger.kernel.org>; Thu,  3 Dec 2026 12:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QlN16geO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58EE91F000C1;
	Thu,  3 Dec 2026 12:50:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796302229;
	bh=dtxYTfxR2PLTqvbQd58nQ2r4pJibbMl3aEUFJtsNnkQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QlN16geOZDNe0NUoNYGuQxISA2Q2vEJSO4ot8GZ5HsM5YKxxiKTE5T7g+NeiGi2a8
	 yYTp2nQ5gYxQSXNvDEftanZclq+bjw0N7ZM8GcZqqkz+RQpHfiqLVGVva95WF7z/Jy
	 rjnICllIVDHRGpi+bAZFC4Mjj9zl9BYvwmuzU4b5+IIeYpHN+g17dtKB4YN5Ymr56N
	 bi2xW3bFMx3ciW1k7OBwu2ESKA9aU0iIDqBRWFzHDGXCn0r6qFzmZTSpb0zldkZYev
	 wuz5WCBv/G2so99T08Iv7dOVJL3JFBb6m2UGCatQ6u73wvLWGJFv5QeqLzbGgQlp5t
	 9G7enabY1/lpw==
Message-ID: <sashiko-outbox-247790@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 6/6] platform/x86: thinkpad_acpi: Add a keyboard
 backlight auto-mode trigger
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiling Zhu" <kmatzkaczor244@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261203120704.41431-7-kmatzkaczor244@gmail.com>
References: <20261203120704.41431-1-kmatzkaczor244@gmail.com>
 <20261203120704.41431-7-kmatzkaczor244@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 12:50:29 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] platform/x86: thinkpad_acpi: kbdlight_auto_trigger_activate()
  races EC state
- [Medium] platform/x86: thinkpad_acpi: sysfs brightness write clobbered
  by auto trigger
--

commit 530265d2e67f80c165f57650f253fcb8bc085f3d
Author: Qiling Zhu <kmatzkaczor244@gmail.com>

platform/x86: thinkpad_acpi: Add a keyboard backlight auto-mode trigger

This commit exposes ThinkPad keyboard backlight auto mode (EC level 3) as a
private LED trigger named "tpacpi-kbd-auto" and wires hardware transitions =
to
led_trigger_notify_hw_control_changed().

> diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platfo=
rm/x86/lenovo/thinkpad_acpi.c
> index 8f73f87e929dc..af53117d554c6 100644
> --- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
> +++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
> @@ -5218,6 +5218,27 @@ static bool kbdlight_is_supported(void)
>  	return status & BIT(9);
>  }
> =20
> +static struct led_hw_trigger_type kbdlight_auto_trigger_type;
> +
> +static int kbdlight_auto_trigger_activate(struct led_classdev *led_cdev)
> +{
> +	return kbdlight_set_level_and_update(TPACPI_KBD_LIGHT_AUTO_LEVEL);
> +}

[Severity: Medium]
Can kbdlight_auto_trigger_activate() revert a newer hardware transition and
desynchronize the trigger from the EC?

When Fn+Space cycles rapidly past auto mode (level 2 -> 3 -> 0), the first
kbdlight_notify_level(3) queues trigger_hw_changed_work with activate =3D t=
rue.
__led_trigger_set() then blocks in synchronize_rcu() before calling
kbdlight_auto_trigger_activate(), opening a multi-millisecond window:

kworker                            ACPI notify (Fn+Space)
led_trigger_hw_control_changed_worker()
  activate =3D true
  __led_trigger_set(..., trig, true)
    led_cdev->trigger =3D trig
    synchronize_rcu()
                                   kbdlight_notify_level(0)
                                     led_trigger_notify_hw_control_changed(
                                       ..., false)
                                     kbdlight_brightness =3D 0
    kbdlight_auto_trigger_activate()
      MLCS(3); kbdlight_brightness =3D 3  <-- reverts EC to auto mode
led_trigger_hw_control_changed_worker()
  activate =3D false
  __led_trigger_set(..., NULL, true)    <-- detaches trigger, EC stays at 3

The resulting MLCS(3) EC echo is ignored by kbdlight_notify_level() because
kbdlight_brightness is already 3, and __led_trigger_set(..., NULL, true)
skips turning off the LED when hw_triggered is true.  The user's second
Fn+Space press is reverted, leaving the EC and kbdlight_brightness stuck in
auto mode while sysfs trigger reports [none] and brightness reports 0 inste=
ad
of -ENODATA.

A concurrent sysfs trigger write to tpacpi-kbd-auto racing with a pending
activate =3D false worker can similarly detach the trigger while leaving th=
e EC
in auto mode.

[ ... ]

> @@ -5295,6 +5349,12 @@ static void kbdlight_notify_level(int level)
>  	if (level =3D=3D kbdlight_brightness)
>  		return;
> =20
> +	was_auto =3D kbdlight_brightness =3D=3D TPACPI_KBD_LIGHT_AUTO_LEVEL;
> +	is_auto =3D level =3D=3D TPACPI_KBD_LIGHT_AUTO_LEVEL;
> +
> +	if (is_auto !=3D was_auto && led_cdev->hw_control_trigger)
> +		led_trigger_notify_hw_control_changed(led_cdev, is_auto);
> +
>  	kbdlight_brightness =3D level;
>  	led_classdev_notify_brightness_hw_changed(led_cdev, kbdlight_level_to_b=
rightness(level));
>  }

[Severity: Medium]
What happens if userspace writes a manual brightness to sysfs after
kbdlight_notify_level(3) queues trigger_hw_changed_work (and wakes listeners
via led_classdev_notify_brightness_hw_changed()), but before the worker
attaches kbdlight_auto_trigger?

userspace (sysfs brightness)      kworker
brightness_store(state)
  led_cdev->trigger =3D=3D NULL
  led_set_brightness(..., state)
                                  set_brightness_work:
                                    kbdlight_sysfs_set(state)
                                      kbdlight_set_level_and_update(state)
                                  led_trigger_hw_control_changed_worker()
                                    activate =3D true
                                    __led_trigger_set(..., trig, true)
                                      flush_work(&set_brightness_work)
                                      kbdlight_auto_trigger_activate()
                                        <-- overwrites EC back to level 3

Because led_cdev->trigger is still NULL during brightness_store(),
led_trigger_remove() / led_trigger_remove_hw_control() is a no-op and does
not clear trigger_hw_changed.  kbdlight_set_level_and_update() does not call
led_trigger_notify_hw_control_changed(led_cdev, false) either, and the EC
echo is ignored because level =3D=3D kbdlight_brightness.

When the worker runs, flush_work(&led_cdev->set_brightness_work) ensures the
manual write completes first, and kbdlight_auto_trigger_activate() then
silently overwrites the sysfs brightness write back to EC level 3 with
tpacpi-kbd-auto attached.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203120704.4143=
1-1-kmatzkaczor244@gmail.com?part=3D6
