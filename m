Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854171;
	b=UE1vbwrW1B5g0azKaJxww3c57IRtMKu1A55rglPPtwelIfCKZlkj8v9xk3yjghkO1XHb
	 qxj2Igmd9KM8IabhWCSDAwoY54fDFMuVy6wQe/cg/XmwAPAUrwjqhUqHIetSO6ttVLxei
	 8JHUIM8wwEEskC8UabDQe+/rXEaG4eVHoE2OdisMzUyjJ7FtT0z8HGo5wUYC7gtz3p4F2
	 RxAEylh0z9h68Fzsuj2g2waHoDf/nRwpv3CHaj4NzFeX8qGkwO+Vlqf67KTpxLUMcbnRy
	 RdsVsLXBg6tN2UysZdjK9YQBYt43Xb6Fg6kEhtTgvRb+HeRIDRLCFymQPiT4InGbLhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854171;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=127DniziWczu8TmROFALSBCz6ppB49EATatTYfYBwas=;
	b=ubcX18O5yrXOrgXVwkej/3wglrhFsahJFLBCg2ipl9l4b8IbuQHO2tzaKct+Xmigh8nL
	 X4f6M/+gE/YLqzCLrd4/aB8ugdmdvXnhcF564k/f7BNrHtlUuWUy5npUixOQQpM11poso
	 aPYkR9Rj6rpxQnFz/ZNR2yWsZFKT3H6kNOnlNi8DCz2wYDLe5kCkMn69tDLDfvNcMlmfa
	 K6iVOmlD7PfZsAmotE/WE6GJUNkSETfbQOZYe9bFb8k8D5GOkb8Cwst6Phpelppdan0WG
	 3GxDXYzeU5Ce3Tlh2uzVK97tac+Nn8TL/OMnGVyDSJUsv/7Bz6Eu+CYazh2FvXRm35w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XAYdcvCL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBD18606A695;
	Mon, 21 Dec 2026 11:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XAYdcvCL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 074E21F000E4;
	Mon, 21 Dec 2026 11:56:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797854171;
	bh=127DniziWczu8TmROFALSBCz6ppB49EATatTYfYBwas=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XAYdcvCLttaD/n1tOeuZsSCHR7bXPvjWKHvib5B0bIES1jSgUHoF1AV8C9WBgZt3l
	 YFau6+ySkLjeX8Y0y0BfgjhA+2jlkfMTHj1d5y0tu06Zq3SrBs4RNT0Wg6yQJttVgp
	 yn6qjdYNxN7tp9NBXuK+8fGXSQRqg68qjCMszDXZSsWOBXZUxttqDzvilu/RsKzb25
	 5YDrCtTCC6EZ7v590zhsWB3PnyFieuDuPPrQEFx9qcD+sRDjpO5YHTs8ZAMI+suTW0
	 CCpf7v0XqthVTT+AZIspxMg8lU1K//PpQhRSQbDruA6FotUcV/f6drf9xLulwwAXKw
	 GRP36/W2iUfrg==
Message-ID: <sashiko-outbox-281585@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] leds: flash: leds-qcom-flash: Introduce hardware
 operations structure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261221-pmi8950-flash-led-v2-2-03eea740e2b6@proton.me>
References: <20261221-pmi8950-flash-led-v2-0-03eea740e2b6@proton.me>
 <20261221-pmi8950-flash-led-v2-2-03eea740e2b6@proton.me>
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
Date: Mon, 21 Dec 2026 11:56:10 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] leds: qcom-flash: Incomplete shutdown serialization in
  qcom_mvflash_shutdown()
- [Low] leds: qcom-flash: Unnecessary switch from devm to unmanaged LED
  registration
- [Low] leds: qcom-flash: Undisclosed bug fixes and behavior changes in
  refactor
--

commit c520ad4abb213ef06247e57a2048af520928095a
Author: Devon Openheim <devopenm@proton.me>

> leds: flash: leds-qcom-flash: Introduce hardware operations structure
>
> Factor out the hardware-specific register programming for 3-channel and
> 4-channel MVFLASH controllers behind a qcom_flash_hw_ops structure and
> per-controller current/resolution limits, and add a shutdown callback so
> active flash channels are disabled on remove and system shutdown.
>
> This prepares the driver to support older 2-channel Qualcomm SPMI flash
> controllers (such as PMI8950) that have a different register layout and
> current resolution without complicating the existing MVFLASH paths.
>
> Signed-off-by: Devon Openheim <devopenm@proton.me>

[Severity: Low]
Should the bug fixes and behavioral changes in this patch be split out or
described in the commit message?

Beyond factoring out qcom_flash_hw_ops and adding shutdown support, the diff
silently fixes an out-of-bounds flash_data->v4l2_flash[leds_count] read, a
missed index-0 v4l2_flash_release(), and premature mutex_destroy() ordering
in probe error and remove paths.

It also moves REG_TORCH_CLAMP initialization before LED/V4L2 registration,
stops thermal derating in qcom_mvflash_strobe_set() from permanently
overwriting the configured flash current, and changes torch and V4L2
intensity conversions from mA floor division to uA DIV_ROUND_CLOSEST()
rounding.  Bundling these silently inside a refactor makes review, git
bisect, and stable backport tracking harder.

> diff --git a/drivers/leds/flash/leds-qcom-flash.c b/drivers/leds/flash/le=
ds-qcom-flash.c
> index 4e62a210cf98d..3e6580c1ae065 100644
> --- a/drivers/leds/flash/leds-qcom-flash.c
> +++ b/drivers/leds/flash/leds-qcom-flash.c

[ ... ]

> +static void qcom_mvflash_shutdown(struct qcom_flash_data *flash_data)
> +{
> +	mutex_lock(&flash_data->lock);
> +	flash_data->shutting_down =3D true;
> +	regmap_field_write(flash_data->r_fields[REG_CHAN_EN], 0);
> +	regmap_field_write(flash_data->r_fields[REG_MODULE_EN], 0);
> +	flash_data->chan_en_bits =3D 0;
> +	flash_data->total_ma =3D 0;
> +	mutex_unlock(&flash_data->lock);
> +}

[Severity: Medium]
Can concurrent or post-shutdown LED operations still issue SPMI register
accesses after qcom_mvflash_shutdown() returns?

qcom_mvflash_strobe_set() and qcom_mvflash_torch_set() drop flash_data->lock
between sub-helpers, and set_flash_current(), set_flash_timeout(), and
qcom_mvflash_fault_get() do not take flash_data->lock at all:

CPU0                                CPU1
----                                ----
                                    qcom_mvflash_strobe_set(..., true)
                                      update_allowed_flash_current()
                                        mutex_lock(&flash_data->lock)
                                        ...
                                        mutex_unlock(&flash_data->lock)
qcom_flash_led_shutdown()
  qcom_mvflash_shutdown()
    mutex_lock(&flash_data->lock)
    shutting_down =3D true
    regmap_field_write(CHAN_EN, 0)
    regmap_field_write(MODULE_EN, 0)
    mutex_unlock(&flash_data->lock)
                                      set_flash_current()
                                        <-- SPMI write after shutdown

In addition, set_flash_module_en(), update_allowed_flash_current(), and
set_flash_strobe() only check flash_data->shutting_down when enabling, so
post-shutdown disable calls -- as well as the initial disable step of
qcom_mvflash_strobe_set() and qcom_mvflash_torch_set() -- still write
REG_CHAN_STROBE, REG_CHAN_EN, and REG_MODULE_EN.

qcom_mvflash_shutdown() also leaves leds[i].enabled and
leds[i].current_in_use_ma untouched, so qcom_mvflash_strobe_get() can report
stale enabled =3D true after shutdown.

Holding flash_data->lock across the full hardware callbacks (including
qcom_mvflash_fault_get()), rejecting all post-shutdown register accesses
regardless of enable/disable state, and clearing per-LED state in
qcom_mvflash_shutdown() would close these windows.

[ ... ]

> -	rc =3D devm_led_classdev_flash_register_ext(dev, flash, &init_data);
> +	rc =3D led_classdev_flash_register_ext(dev, &led->flash, &init_data);
>  	if (rc < 0) {
>  		dev_err(dev, "Register flash LED classdev failed, rc=3D%d\n", rc);
>  		return rc;
>  	}
> =20
> -	return qcom_flash_v4l2_init(dev, led, node);
> +	led->registered =3D true;
> +	return qcom_flash_v4l2_init(dev, led, node, index);
> +}
> +
> +static void qcom_flash_led_unregister(struct qcom_flash_data *flash_data)

[Severity: Low]
Is it necessary to drop devm_led_classdev_flash_register_ext() in favor of
unmanaged registration and manual teardown?

LED drivers prefer managed registration, and switching to unmanaged
led_classdev_flash_register_ext() and mutex_init() adds the per-LED
registered flag, qcom_flash_led_unregister(), qcom_flash_led_remove(), and
extra probe error unwind paths.

The required LIFO teardown order (v4l2_flash_release(), then LED
unregistration, then hw_ops->shutdown(), then mutex_destroy()) can be kept
with devm_mutex_init(), devm_add_action_or_reset() for shutdown after
hw_ops->init(), devm_led_classdev_flash_register_ext(), and
devm_add_action_or_reset() for v4l2_flash_release(), matching sibling drive=
rs
such as drivers/leds/flash/leds-mt6370-flash.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-pmi8950-fl=
ash-led-v2-0-03eea740e2b6@proton.me?part=3D2
