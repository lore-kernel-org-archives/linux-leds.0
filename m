Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796564302;
	b=ujsNNYVrexnvu0lprX9gkFfnn4yOYZpx2XJR6EQx02EzcdILg2m78MtkBJnjQz0xIQNd
	 2kC2ZlDxVNpuSJRnK+SQKqO0iEZGNIy5XablEhlmoqhCsZE7DJi13Nkn/FsTwJnLdvITH
	 pZxlk1EtBSGmBnpwACac3I/5M8fNroBcTTpJDITRHs79iytkBYCwKACiMzIlDiCfKj3iU
	 G2VIkkrPabFCT3mSnuHwy+FTZtkJjCbIERf0/TA6Y3M5srxCkjlVm3ygzgRCTnaMAUioi
	 wy5sYEQ4OW6dXExRNRa7UMVcqZZRnO1i5qoe82pm5UyfeECS4F1NRyc03jiBo3mjF6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564302;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=D1I5K7SuWrTYZ7izBYMDoBM0qsgFjOO1BQ6Knz8wrQA=;
	b=1bPBkTywdNfPM+Y3lIgcCQ8fSfGhgO65ccn5KyXPIa9r9KTnmgh4EeNCNs0DLaPlHJxd
	 TgKUxX94qtPCB1lflSmKOpQpNWj/97O5VooIMR92liVXfadttgTKXp8sRuDJIwg26KH2C
	 R6ohdD9PypB4njF2Be9zGGvW9jFy0Xf+pY/5mzS1hrdw+SiyIbw/P4MqF1W8mAXnUJ1B3
	 jWcCXlCQuvreOoAWIepBfOyuNO9dvp7kibrAUyuVnkxuSXvQLIW+t4C39BeZV2xdWTbhe
	 P0ApxwD3/xG2QhoQYjeaoJ0tJCXhUecxUWd69hP0PiYdnVy9zuOAgoR7WicYbZo/Cow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nc8EpVJZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB622606A338
	for <linux-leds@vger.kernel.org>; Sun,  6 Dec 2026 13:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nc8EpVJZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABAC31F0092B;
	Sun,  6 Dec 2026 13:38:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796564301;
	bh=D1I5K7SuWrTYZ7izBYMDoBM0qsgFjOO1BQ6Knz8wrQA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nc8EpVJZpuFNrm9imshNqqDfvUJtvQa8M6QHrRDjhBtcErGCxdby9D+GVhbjl3iEs
	 faiNaZjuB8hiNsMNpCv4BevPLRB8uVqDRAM3r6RoMqjeBajUprATJqgZ++tmU5npQW
	 cpKPHCv2JGfeipbdQYQBlZdLQFI5X2s7MPee7gmF4R3ao8/fW/WsLpkAqfZzpxipI5
	 WVCypwUg6MVwgOimTEZjLVCPLB3GWGAUX33H5d/XhIY60fy1O/uuGNaAgTvLWBaUFq
	 s0WvE4aAkpvKjlS6I2STA/Fw/R2lnsxFGnuM+RG5+bdRvX4Myf+BXEzZQVc8FmbK/4
	 hsW55/+LstQog==
Message-ID: <sashiko-outbox-252452@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v7 1/2] net: pse-pd: add devm_pse_poll_helper()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carlo Szelinsky" <github@szelinsky.de>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261205133742.905114-2-github@szelinsky.de>
References: <20261205133742.905114-1-github@szelinsky.de>
 <20261205133742.905114-2-github@szelinsky.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 13:38:21 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: pse-pd: inverted registration order in
  devm_pse_poll_helper()
--

commit e2fbe7aafec7805799282d4339591ebd91866c8b
Author: Carlo Szelinsky <github@szelinsky.de>

net: pse-pd: add devm_pse_poll_helper()

This commit adds devm_pse_poll_helper() so PSE controllers without a usable
interrupt line can report PD events by polling every 500 ms.

> diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
> index 0477cf6787bd3..07cbc585a8984 100644
> --- a/drivers/net/pse-pd/pse_core.c
> +++ b/drivers/net/pse-pd/pse_core.c

[ ... ]

> @@ -1448,6 +1539,50 @@ int devm_pse_irq_helper(struct pse_controller_dev =
*pcdev, int irq,
>  }
>  EXPORT_SYMBOL_GPL(devm_pse_irq_helper);

[ ... ]

> +int devm_pse_poll_helper(struct pse_controller_dev *pcdev,
> +			 const struct pse_irq_desc *d)
> +{
> +	struct pse_poll *poll;
> +
> +	if (!d || !d->map_event)
> +		return -EINVAL;
> +
> +	/* Call this once, and before registering, which sets pcdev->pi */
> +	if (WARN_ON(pcdev->pi || pcdev->poll || pcdev->irq))
> +		return -EBUSY;
> +
> +	poll =3D devm_kzalloc(pcdev->dev, sizeof(*poll), GFP_KERNEL);
> +	if (!poll)
> +		return -ENOMEM;
> +
> +	poll->pcdev =3D pcdev;
> +	poll->desc =3D *d;
> +	INIT_DELAYED_WORK(&poll->work, pse_poll_worker);
> +	pcdev->poll =3D poll;
> +
> +	return 0;
> +}

[Severity: Low]
Should devm_pse_poll_helper() be callable after
devm_pse_controller_register(), matching devm_pse_irq_helper()?

devm_pse_irq_helper() runs after devm_pse_controller_register() (as in
tps23881_i2c_probe()), once setup_pi_matrix() and hardware event setup have
finished.  Requiring the reverse order here keeps drivers with an optional
IRQ from sharing one post-registration event setup path.

Starting pse_poll_worker() inside pse_controller_register() also runs
before the driver can finish post-registration event configuration or clear
stale latches.

Allocating the poll buffers, registering a devm action to cancel
poll->work, and queueing the delayed work inside devm_pse_poll_helper()
would align both helpers and drop the poll hooks from
pse_controller_register().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205133742.9051=
14-1-github@szelinsky.de?part=3D1
