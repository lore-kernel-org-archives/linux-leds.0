Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849840;
	b=4JO0IAtvb2JUggMEwBytrwL1WBdnfeQYQ01XrJgRHv9nc3K0l5O3YdW3govdHLfzkz9p
	 Bh11rbLGk1AVoMwj/uoqLRvBMPxXMQjL11BxngnBh/ZmkB6Izb6n09uHAf+r9h192OE8i
	 u3ZiIwds7fE7qIFHjwGxkDSieb1uGZzyE186uNaWqwGbXddfHWdWXSrUXQWbu1WCZMnaS
	 q8WSrVF2Zb9wYd0WP/G7vVr5UklmsVhZlTj2KIbA2TioOmz4Q2YubqrVRvlndWRBA1qqi
	 lL6leur18L5MkqzeuM/6oZNzNk10eYVzAHTsuhG3G+BIrjn5w62o67OksLfVqnqY9Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849840;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=adgS+fTaZulfk8dT345oKk7fErXtfptQunVr9FjQ5jU=;
	b=ZqutgGu4euKU0uWEVTzRY5iWIuUqJWPhuLSAEOQfmORKEBaA4/5fWdSvotxSqEkHfhZa
	 BQjP1Mskbvtn6/5zMK0b9CdiKu4M8D6jf9hVeJntMKaBcYL74qhtj+I6IldfJKSaxBi/J
	 v7jLMeft+9Zr2CM9ufQ4zKA8xScfaHZJ1xaOyfmWH8prD8hLDNF/IVFlTfbE8eGNA8T1m
	 Bicihn3/94P8pL4rAMksOotTX7oK0nXBLVER4QMGEWqV81LZgxgjb1okjhI2GyM/gXqO5
	 Xq68qFPiQ/WNr++utQ+zr6kF3+c/3+wzkNXlAR7TPXnw5knQ1zjymXI40NrX0SZtEYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cBBh/vZA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D63DA606A685;
	Mon, 21 Dec 2026 10:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBBh/vZA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E288E1F000DB;
	Mon, 21 Dec 2026 10:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849840;
	bh=adgS+fTaZulfk8dT345oKk7fErXtfptQunVr9FjQ5jU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cBBh/vZAFIZhtVz0m674LS1mPyNSH8lvW8RZCxAXIBAsR0lG2Iwve33eLLjBa84y+
	 H7SndduZa/qolxVAOTPoUg/yizoNbTk0ax5fmE67QAMFcQBxVsaG2X0sIVe12hw+/E
	 Qwiav93j6//JE9NYn9X5xyfnS44MhPG3Tq/2lUEOo0Cq1amhuQEs+gzc/nj2OqBmIk
	 xO1p4TzFZAily4XW2q6PCeFhDJN5te8rHn1ITC0RwI0OJdSDb8+v6kXx6UJkw4c9eK
	 2ljIXbxBaDfZCPs/0ckDQgSNhetCf2ey+UM7HrDxeFLBiNmnNr3lTxdf5qqbNag71X
	 nl7AxvKQgMH7A==
Message-ID: <sashiko-outbox-281500@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] leds: flash: leds-qcom-flash: Introduce hardware
 operations structure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261221-pmi8950-flash-led-v1-2-47b6344ae892@proton.me>
References: <20261221-pmi8950-flash-led-v1-0-47b6344ae892@proton.me>
 <20261221-pmi8950-flash-led-v1-2-47b6344ae892@proton.me>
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
Date: Mon, 21 Dec 2026 10:43:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] leds: qcom-flash: hw_ops->shutdown() races with active LED
  and V4L2 callbacks
- [Low] leds: qcom-flash: duplicated MVFLASH subtype setup in
  qcom_flash_led_probe()
--

commit 6774b51419be82aeadea46109eeb33c6f0e5c6ed
Author: Devon Openheim <devopenm@proton.me>

leds: flash: leds-qcom-flash: Introduce hardware operations structure

This commit factors the 3-channel and 4-channel MVFLASH register programming
behind a qcom_flash_hw_ops structure and per-controller limits, and adds a
shutdown callback invoked on remove and system shutdown.

> diff --git a/drivers/leds/flash/leds-qcom-flash.c b/drivers/leds/flash/le=
ds-qcom-flash.c
> index 4e62a210cf98d..f9027f7269a56 100644
> --- a/drivers/leds/flash/leds-qcom-flash.c
> +++ b/drivers/leds/flash/leds-qcom-flash.c

[ ... ]

> @@ -881,24 +995,39 @@ static int qcom_flash_led_probe(struct platform_dev=
ice *pdev)
>  	if (val =3D=3D FLASH_SUBTYPE_3CH_PM8150_VAL) {
>  		flash_data->hw_type =3D QCOM_MVFLASH_3CH;
>  		flash_data->max_channels =3D 3;
> -		regs =3D devm_kmemdup(dev, mvflash_3ch_regs, sizeof(mvflash_3ch_regs),
> -				    GFP_KERNEL);
> -		if (!regs)
> -			return -ENOMEM;
> +		flash_data->hw_ops =3D &qcom_mvflash_ops;
> +		flash_data->torch_ires_ua =3D TORCH_IRES_UA;
> +		flash_data->max_flash_current_ua =3D FLASH_CURRENT_MAX_UA;
> +		flash_data->max_torch_current_ua =3D TORCH_CURRENT_MAX_UA;
> +		flash_data->max_total_current_ua =3D FLASH_TOTAL_CURRENT_MAX_UA;
> +		flash_data->flash_faults =3D MVFLASH_FAULTS;
> +		rc =3D qcom_mvflash_setup_regmap(dev, flash_data, mvflash_3ch_regs);
> +		if (rc < 0)
> +			return rc;
>  	} else if (val =3D=3D FLASH_SUBTYPE_3CH_PMI8998_VAL) {
>  		flash_data->hw_type =3D QCOM_MVFLASH_3CH;
>  		flash_data->max_channels =3D 3;
> -		regs =3D devm_kmemdup(dev, mvflash_3ch_pmi8998_regs,
> -				    sizeof(mvflash_3ch_pmi8998_regs), GFP_KERNEL);
> -		if (!regs)
> -			return -ENOMEM;
> +		flash_data->hw_ops =3D &qcom_mvflash_ops;
> +		flash_data->torch_ires_ua =3D TORCH_IRES_UA;
> +		flash_data->max_flash_current_ua =3D FLASH_CURRENT_MAX_UA;
> +		flash_data->max_torch_current_ua =3D TORCH_CURRENT_MAX_UA;
> +		flash_data->max_total_current_ua =3D FLASH_TOTAL_CURRENT_MAX_UA;
> +		flash_data->flash_faults =3D MVFLASH_FAULTS;
> +		rc =3D qcom_mvflash_setup_regmap(dev, flash_data, mvflash_3ch_pmi8998_=
regs);
> +		if (rc < 0)
> +			return rc;
>  	} else if (val =3D=3D FLASH_SUBTYPE_4CH_VAL) {
>  		flash_data->hw_type =3D QCOM_MVFLASH_4CH;
>  		flash_data->max_channels =3D 4;
> -		regs =3D devm_kmemdup(dev, mvflash_4ch_regs, sizeof(mvflash_4ch_regs),
> -				    GFP_KERNEL);
> -		if (!regs)
> -			return -ENOMEM;
> +		flash_data->hw_ops =3D &qcom_mvflash_ops;
> +		flash_data->torch_ires_ua =3D TORCH_IRES_UA;
> +		flash_data->max_flash_current_ua =3D FLASH_CURRENT_MAX_UA;
> +		flash_data->max_torch_current_ua =3D TORCH_CURRENT_MAX_UA;
> +		flash_data->max_total_current_ua =3D FLASH_TOTAL_CURRENT_MAX_UA;
> +		flash_data->flash_faults =3D MVFLASH_FAULTS;
> +		rc =3D qcom_mvflash_setup_regmap(dev, flash_data, mvflash_4ch_regs);
> +		if (rc < 0)
> +			return rc;

[Severity: Low]
Can the six shared MVFLASH field assignments (hw_ops, torch_ires_ua,
max_flash_current_ua, max_torch_current_ua, max_total_current_ua, and
flash_faults) be moved into qcom_mvflash_setup_regmap() instead of repeating
them across all three subtype branches?

[ ... ]

> @@ -962,12 +1081,23 @@ static void qcom_flash_led_remove(struct platform_=
device *pdev)
>  {
>  	struct qcom_flash_data *flash_data =3D platform_get_drvdata(pdev);
> =20
> +	if (flash_data->hw_ops->shutdown)
> +		flash_data->hw_ops->shutdown(flash_data);
> +
>  	while (flash_data->v4l2_flash[flash_data->leds_count] && flash_data->le=
ds_count)
>  		v4l2_flash_release(flash_data->v4l2_flash[flash_data->leds_count--]);
> =20
>  	mutex_destroy(&flash_data->lock);
>  }
> =20
> +static void qcom_flash_led_shutdown(struct platform_device *pdev)
> +{
> +	struct qcom_flash_data *flash_data =3D platform_get_drvdata(pdev);
> +
> +	if (flash_data->hw_ops->shutdown)
> +		flash_data->hw_ops->shutdown(flash_data);
> +}

[Severity: Medium]
Can active LED or V4L2 callbacks race with hw_ops->shutdown() and re-enable
the flash channels on remove or system shutdown?

qcom_flash_led_remove() runs hw_ops->shutdown() before v4l2_flash_release()
and before devres calls led_classdev_unregister() to stop triggers, delete
blink_timer, and flush set_brightness_work.  In qcom_flash_led_shutdown(),
leds_class has no shutdown_pre callback to quiesce LEDs either.

Inside qcom_mvflash_shutdown(), flash_data->lock is only held while clearing
REG_CHAN_EN and REG_MODULE_EN, whereas set_flash_strobe() writes REG_CHAN_EN
without holding flash_data->lock:

CPU0                              CPU1
qcom_mvflash_torch_set()
  set_flash_module_en(..., true)
    lock(&flash_data->lock)
    ...
    unlock(&flash_data->lock)
                                  qcom_flash_led_shutdown()
                                    qcom_mvflash_shutdown()
                                      lock(&flash_data->lock)
                                      write REG_CHAN_EN =3D 0
                                      write REG_MODULE_EN =3D 0
                                      unlock(&flash_data->lock)
  set_flash_strobe(..., true)
    update REG_CHAN_EN            <-- re-enables channel after shutdown

Even without racing mid-call, any queued set_brightness_work or active
trigger can re-enable REG_MODULE_EN and REG_CHAN_EN once
qcom_mvflash_shutdown() drops flash_data->lock, because nothing rejects
subsequent enables.  qcom_mvflash_shutdown() also zeroes chan_en_bits and
total_ma without clearing per-LED led->enabled or led->current_in_use_ma,
leaving per-LED state out of sync with the controller if later callbacks ru=
n.

Gating enables with a shutdown flag under flash_data->lock (including
set_flash_strobe()) and quiescing V4L2/LED callbacks before shutting down t=
he
hardware would keep the channels disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-pmi8950-fl=
ash-led-v1-0-47b6344ae892@proton.me?part=3D2
