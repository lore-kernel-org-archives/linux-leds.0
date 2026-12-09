Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808035;
	b=G5+V0doKU5/2ilhFWw+4OxNY+Df68ieocqi97uU4rVu1UrAa34+8XE+5TTBIbRJ2z9Kp
	 jjP6dn0actATkVhX0I5Q0NQddcPbv/tJqbrL2biEY0yc8m2LG5OGyY8NIRL7p+zTiXX1U
	 ENFYE7DurjG9eKrhPF80bR8iutJCC/W7D9LXtMHBcM/Sg4XfGoB9DqfioV4ggzWFWXqOk
	 tOrmYNPUTrBtMc04DPHn0IOFb931Fs9CfTfCRiUXL2c0GstTGt+s+yoFTAhUsAEb8VnJA
	 7TrrVX6KC2TAwsGm12yVmuukXJWZjeaf90lpV28KgNhT8vyif+FXOubZcVeCq1dadaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808035;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iNtellf/82qrEy40mRByWSD327WJOBXC+aRBrwrj0Rc=;
	b=5Q314bFtaXxIWmpotLZdqOejKC2Khj4eZLakVL5HwlsCdrSPTPQbHRAxeCnJEs5B0Hhj
	 gTx/z7PDPQJZnbviZb4wmmhSd56s1S4bk33yr8drREu6E9Hkpnj1sYR56sE95RbgAPghV
	 eEKxeLsPHkEi9yI7crzoEecehhhJsqhl5Gj4BATjYSnvNfgJzktzzIS7UAtdX46h1yTx9
	 dtKBL+dlPEWux8+4kDFT8XOTrTn60cO+G+UMHWMQQzUs5n/61S8ajtGUeQZbGsr8ZE+Lz
	 vw4l1OswFzHMUL7+OiYZDZ2kqBBrV5ytHHTte0K1fAhTZRLRXIQ1ZqEGq9cVTvv5siw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3sVukhP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D243F606A31D
	for <linux-leds@vger.kernel.org>; Wed,  9 Dec 2026 09:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3sVukhP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DC8B1F0092B;
	Wed,  9 Dec 2026 09:20:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808035;
	bh=iNtellf/82qrEy40mRByWSD327WJOBXC+aRBrwrj0Rc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f3sVukhPdbeMU/H+xFgl+XketFkBYnqlkdk6FUubCQYzACUqw3FhM9MnyGnFnYPXz
	 ZzLq/UWUamxeWeAWX0hnhqpL08UOU0+02vlhQC8J4EW4nMBzrVX/8yQKHG032kuaVV
	 lqoIOatoVRiF/sBrFI0qrXk77EV8rnDCHrge/ThMoc3vE4GvoZ4WFJCCLrxD1w+UEe
	 bz17L76gSWrxCqydoQttb5Do5WwhXvKEtW0epBHDO4kd27gFC+b4I72X3Hgmq2oC9a
	 T2fXvmINbNX0SnOX/MbBa5Ad0r5i53HcvwY0dmrouU8vyqi+lhGw/IliGHl0CKbAtr
	 iJnuN27Itu+8g==
Message-ID: <sashiko-outbox-258378@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: tca6507: cancel the work from devres, before the
 LEDs are removed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-leds@vger.kernel.org
Cc: lee@kernel.org
In-Reply-To: <4668F3AC-C018-4A60-8571-556DA4A22156@stu.pku.edu.cn>
References: <4668F3AC-C018-4A60-8571-556DA4A22156@stu.pku.edu.cn>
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
Date: Wed, 09 Dec 2026 09:20:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] leds: tca6507: commit subject contradicts teardown order and
  lacks capital
- [Low] leds: tca6507: devm_work_autocancel() cancels LED_OFF work on
  unbind
--

commit 1e5066dd99c4097d35d0be73d972708e6985fe60
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

leds: tca6507: cancel the work from devres, before the LEDs are removed

This commit replaces INIT_WORK() and tca6507_remove() with
devm_work_autocancel() so that tca->work is cancelled during devres
teardown instead of before the LED class devices are unregistered.

> leds: tca6507: cancel the work from devres, before the LEDs are removed

[Severity: Low]
Does the subject contradict the actual teardown order?

Because devm_work_autocancel() is registered before
devm_led_classdev_register(), devres tears them down in reverse order
and cancels tca->work after the LEDs are unregistered, as the commit
body describes.

Also, the LEDs subsystem convention capitalizes the description after
the driver prefix (for example, "leds: tca6507: Cancel the work from
devres after the LEDs are removed").

> diff --git a/drivers/leds/leds-tca6507.c b/drivers/leds/leds-tca6507.c
> index 07c8f8deeed8e..a728367265854 100644
> --- a/drivers/leds/leds-tca6507.c
> +++ b/drivers/leds/leds-tca6507.c

[ ... ]

> @@ -733,7 +734,9 @@ static int tca6507_probe(struct i2c_client *client)
>  		return -ENOMEM;
> =20
>  	tca->client =3D client;
> -	INIT_WORK(&tca->work, tca6507_work);
> +	err =3D devm_work_autocancel(dev, &tca->work, tca6507_work);
> +	if (err)
> +		return err;
>  	spin_lock_init(&tca->lock);
>  	i2c_set_clientdata(client, tca);

[Severity: Low]
Does devm_work_autocancel() discard the LED_OFF I2C writes queued
during unbind?

When an active LED is unregistered by devres, led_classdev_unregister()
calls led_set_brightness() -> tca6507_brightness_set() -> led_assign(),
which schedules tca->work, and only flushes set_brightness_work.

Immediately after, devm_work_drop() runs cancel_work_sync(&tca->work).
If tca->work has not started yet, this cancels the pending I2C writes
and leaves the LEDs stuck on after the driver detaches.

Since all LED and GPIO interfaces are already unregistered by then and
tca6507_work() never re-queues itself, a devm_add_action_or_reset()
action calling flush_work(&tca->work) would both prevent the
use-after-free and let the LED_OFF writes complete.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/4668F3AC-C018-4A60-=
8571-556DA4A22156@stu.pku.edu.cn?part=3D1
