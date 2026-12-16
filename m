Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428935;
	b=qgSKMxSJUEY7bviGdEmpFfQ0b1ikRnuTII4T4V2HfrGyJe71Io/3rpOdnpZw7tVpjv9O
	 ZzbsBS2t+/UxuZazSbTAA4r2kl0sN50Vow4QVQLbuTBk6jrtLeGQ2ypeQw+zpxnSFh7XN
	 1jsARQrvNSwbghvsJNY7vUtLKRxwV+54dRqaob/OHLCznBUp3iwW2fc5zywaU8lYdVFju
	 9kWvxwPlSRmhfDU5uKo4RLD5u4DzoW3Vnyd3J7y+hQ3TBpZRDc/FgIFVJblYtv/tWt5OG
	 QMZKyQpRMzmq2V5YyAViti/0x782RbunPGBz0GaZNHuTmBN4NbHsK4N228LOonmlVgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428935;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IbLc6BGmIcs9Lq2dpRk+g1rNjo4tZhNEqjMXSZgJ8VM=;
	b=0jgvaFBxEl0T8bN7hs3CyXPH7T9OOmQjIkPE/9HSv8+z9O0WYydkCHpHxEiT3Ycev+Ix
	 dZDmT7uHnRxeT6bYtlqV779dyzCWYiE5V6tq3BodVVl5B2GXuDTDujanh8R4B2a1E/aGF
	 dNXMK6yHvRJa+pnTlM4yIOKPFxvt9rlikcahGomdCttzTPpHxmhHAFtI38Js7X2p+056H
	 AFpHgoOYq3CJlW1CK0eDEUTFup8GtDwyW9UBOyfz6lyFGCqyGM/YZac2EBYVsZ++OSypP
	 evcNhM5k4FaQCTerfk/RDNwU2/yKQVIYdkVaj4mHftRYcP5iL8Qa8adDp514AxPAoaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZK1B5ku;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E940B606A338
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 13:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZK1B5ku
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A19FC1F01566;
	Wed, 16 Dec 2026 13:48:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797428934;
	bh=IbLc6BGmIcs9Lq2dpRk+g1rNjo4tZhNEqjMXSZgJ8VM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DZK1B5kuuiztaYaVOcV1RPO5VWqFFd5d2MfpgiatUkUWPdxGrBWrSzWntodtvUVgl
	 nZhsBBM2cCeVYD0KVtOGTpQE/go+4VJkYX54zylKasNfqi+/tWxPjg7J3Rz8MDD1kL
	 td/Um4KGQ+/ZpmXy4B8L1v/kOLIeUekQX7DQZtqMXmRDJlqrlqmxKdWv51Q/6DupEt
	 IsV20nWCu7cO73897DJyC54Hcz85RS9ywNq24d0PI8DZu7/fLn5V5Y18i1o+65ljAu
	 BR57d71mCUenHx/XtTz2K5+7Zgey2yTedvKwzWCCU99E/bamDv+NZptceRtIMqHlNo
	 tsu9yR5vtOVWg==
Message-ID: <sashiko-outbox-273108@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: lp8864: release the child device node on every
 probe path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minwoo Choi" <binast.c@proton.me>
Cc: =?utf-8?b?bGludXgtbGVkc0B2Z2VyLmtlcm5lbC5vcmc=?= <linux-leds@vger.kernel.org>, lee@kernel.org
In-Reply-To: <ol8tQzWgAoSVv9t-hs2TqwCPIbsGn2EwrNUg5RJzn8HZGgQ1zlvi9rUV-r6_ZM3kvf8ypSE2dfEpHWZ4wRUa23haCLY10cXokCIVgJPy05I=@proton.me>
References: <ol8tQzWgAoSVv9t-hs2TqwCPIbsGn2EwrNUg5RJzn8HZGgQ1zlvi9rUV-r6_ZM3kvf8ypSE2dfEpHWZ4wRUa23haCLY10cXokCIVgJPy05I=@proton.me>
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
Date: Wed, 16 Dec 2026 13:48:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] leds: lp8864: Commit subject description is not capitalized
- [Low] leds: lp8864: Split declaration and initialization of __free()
  child_node
--

commit 4ad564a8a5e54bb6777a758a36243b9ca15301ae
Author: Minwoo Choi <binast.c@proton.me>

leds: lp8864: release the child device node on every probe path

This commit annotates child_node in lp8864_probe() with __free(device_node)
so the reference returned by of_get_next_available_child() is released on
every exit path.

> leds: lp8864: release the child device node on every probe path

[Severity: Low]
In the LEDs subsystem, commit subjects capitalize the description after
the prefix (for example, "leds: lp8864: Release the child device node on
every probe path").

> diff --git a/drivers/leds/leds-lp8864.c b/drivers/leds/leds-lp8864.c
> index db81fe3b19a3b..cf1957c4c9179 100644
> --- a/drivers/leds/leds-lp8864.c
> +++ b/drivers/leds/leds-lp8864.c

[ ... ]

> @@ -210,7 +211,7 @@ static int lp8864_probe(struct i2c_client *client)
>  	int ret;
>  	struct lp8864_led *led;
>  	struct device_node *np =3D dev_of_node(&client->dev);
> -	struct device_node *child_node;
> +	struct device_node *child_node __free(device_node) =3D NULL;
>  	struct led_init_data init_data =3D {};
>  	struct gpio_desc *enable_gpio;

[Severity: Low]
Can child_node be declared and initialized in a single statement at the
of_get_next_available_child(np, NULL) call instead of being initialized
to NULL at the top of lp8864_probe()?

The cleanup.h convention prefers defining __free() variables at their
acquisition site to avoid reverse-order cleanup issues if more scoped
resources are added later.  Since lp8864_probe() acquires child_node
unconditionally at top-level scope and uses no goto unwinding, moving the
declaration there gives the same lifetime.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ol8tQzWgAoSVv9t-hs2=
TqwCPIbsGn2EwrNUg5RJzn8HZGgQ1zlvi9rUV-r6_ZM3kvf8ypSE2dfEpHWZ4wRUa23haCLY10c=
XokCIVgJPy05I=3D@proton.me?part=3D1
