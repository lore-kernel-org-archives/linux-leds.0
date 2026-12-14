Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261739;
	b=4By9+EpcNIAXtgv9rqR+MKpuaLKlCYUIXgzXNn28Mpjd+lapfUPdMjptBtfSyhYXGHaq
	 lAzMwqxVQr4xkks5+esDj7U6XZN0rNSP9Lwv3WzUP5KHB18/5dQ2sv+zMINzsxjuCiTh0
	 AululJ6wxR3Z5vXKhvqBOF8CctmxISzqquYKxm2cw2gyroXA5xNhUB6tOHrFvZDWooD2O
	 plgNKqrrnl3A+EciwhECkC0KE23cpr1CZb3J8ws96fDmImizng73PbXpDRnepquGhcDYi
	 MoiGQI5kVCDlWEvC50ejo/u3yAlv28MCkdqF1piqJbd4NIe15OjzsNRHpvy0HaGficA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261739;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2sTFbvEUikdr4IWnF2l07LE5S2DXyXANREMwgJhOoY8=;
	b=KkLAvONvu7gAYvxwo65Qy8cyygCXNCPIoh1BNcHpv/sbpctYRb3o8uFMmfIRfzCO2cgr
	 eUlg+5MSyZ0IUSE3yCCjZLTW0tLdg8i1WtGLwpKF+BcDiFfpRcYCDHTXYZRBW9Ex27vur
	 eFpUc9ab4tnbkyVjdXnDa3qQ0tz/hCnnJlPl9hsjStxAncVUptEN1EQ7fNlv1CiMsG8yz
	 BTOOsrxf4aN2ZIzXiU/O3AXXcgGOzvx5ZZUeWPlctip7wGC1db6MtJr7UfnWrGDervQtx
	 d3wJHbPAFhUD0+JeC1lYXW2BgdSAfKrRPiCv7y+AUYQ1VCvwcElRmYtOpHk2jMWNHpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1Q0Oqcx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFFE0606A31D
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 15:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1Q0Oqcx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 242EF1F01563;
	Mon, 14 Dec 2026 15:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261739;
	bh=2sTFbvEUikdr4IWnF2l07LE5S2DXyXANREMwgJhOoY8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j1Q0OqcxaIP2n7vWH6AJnq+s8fIIaQlWg8lkKaGUYRK/Z9tIdtbvHQ6novc0ZTb7D
	 G2epyqTuuLKGk86NqJO5agRaoWAI1uimY36nLIo2sX2Jp2ghtTWsZYJeHByjzyn+M+
	 fQ1GaKQJ2K2NY/+vRESpoHHspu3a3j4207jxQrdXhmNn7lXN4TQNF1rzt8Ue/yUIWx
	 ahtMxUhRY7Qm5y7RWgeQVoVFCEjorAHSP3Uhh/62vZuzqTPlvBmIfjc6cER/J9MdGr
	 hBXkdwccpEEQtKyKtHT9FgP5Ep5qGJl7Qa++lt1csubiFP7YRClaU1aYv+75+IvdgG
	 RgGt4XRkxSgkA==
Message-ID: <sashiko-outbox-268850@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] leds: lm3533: Clean up probe and use managed
 helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261214151432.57753-2-clamor95@gmail.com>
References: <20261214151432.57753-1-clamor95@gmail.com>
 <20261214151432.57753-2-clamor95@gmail.com>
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
Date: Mon, 14 Dec 2026 15:22:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] leds: lm3533: lm3533_led_probe() drops cb.dev update, losing
  per-LED logs
--

commit fcc5845a67989de25229595ea9583d9e60655c44
Author: Svyatoslav Ryhel <clamor95@gmail.com>

leds: lm3533: Clean up probe and use managed helpers

This commit cleans up the lm3533 LED driver probe path by using devm
helpers for LED registration and ctrlbank teardown, removing the remove
callback, and switching to dev_err_probe().

> diff --git a/drivers/leds/leds-lm3533.c b/drivers/leds/leds-lm3533.c
> index d5997cbd88dfc..bafa2e6115bbb 100644
> --- a/drivers/leds/leds-lm3533.c
> +++ b/drivers/leds/leds-lm3533.c

[ ... ]

> @@ -683,45 +683,25 @@ static int lm3533_led_probe(struct platform_device =
*pdev)
> =20
>  	platform_set_drvdata(pdev, led);
> =20
> -	ret =3D led_classdev_register(&pdev->dev, &led->cdev);
> -	if (ret) {
> -		dev_err(&pdev->dev, "failed to register LED %d\n", pdev->id);
> -		return ret;
> -	}
> -
> -	led->cb.dev =3D led->cdev.dev;

[Severity: Low]
Was dropping the led->cb.dev =3D led->cdev.dev assignment intentional?

Without it, led->cb.dev stays set to the shared parent lm3533->dev, making
the comment above about temporary use until registration inaccurate.
Helpers like lm3533_ctrlbank_set_brightness() log with dev_err(cb->dev, ...)
without cb->id, so runtime errors lose per-LED attribution.

Restoring led->cb.dev =3D led->cdev.dev after devm_led_classdev_register()
would use a freed device if lm3533_disable_ctrlbank() logs during devres
teardown.  Initializing led->cb.dev =3D dev instead keeps per-LED attributi=
on
safely across probe, runtime, and teardown and drops the stale comment.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214151432.5775=
3-1-clamor95@gmail.com?part=3D1
