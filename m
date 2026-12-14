Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797262886;
	b=PrMKHE47n6zGkNlxU0LH3Oi/Ex350KxUxamo/Yc9SMRFOejrM4kC274RDF27JnBSNW2Z
	 gdkdb6YNzhShXT2yFETXIJFkB0kNDuaM1zbiBd2jncCxo2xwwFHUqtQtNwxEeGwx2TDm+
	 bMVaRn9ByuxhbBLf2c+g9k82LQu3O79SgmNoEX6MLAmhiHYvOCdsmnMI5LXMFvi5R0D6R
	 39c60MGdxmqD0NvbEeD9h/4Ino1mT2+cWlpWX0QxmEK0F4/it7LVycSCSmCkjs0OH4pJJ
	 73zABiKCji+fo6j/ewFCzdpoazmnd5Qw9WFpF2MzZbSli9SU7Lyo9Dw9AIuxQRbZt1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=kJTgrDSatVLLU6CKoA/3Tx0bSutsuzpsBCdnzaWL958=;
	b=Zt1EZ0NX9Vyvt9QfS4bbvhLDUb9cYCHMIAH6zlvzRpmp6hP5/jsz5e+rhwYhl+dC1W8a
	 tbvMwzXdXv1lSCI9hPxzW9BoGzWXivSjv0pmZIKb2CWTyd6evGfjrcg5hB4nDmvBHkMUL
	 4/y94MS8XeDONqZ9jM9dC7Jdpqefa6A5Q8tP/dyTcxLBmj8AEPSdoL7uhOLGyk1I6+O3L
	 /48Ln3aGPAHvazKw2uHX0H7SNfyRBpMXnI5Qm9Y3nPb4i0Xjcjt48SUFzbqR+XUiNwna6
	 Wvdgap4jIojZ2jZ6qVBTdDlIoSbtLKChTcQfHyiAXjBgTNJGq/yNnFaPBFR9NyHY8Ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hfo6PsOh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 856A8606A329
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 15:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 856A8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hfo6PsOh
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3282db206d3so7972053eec.0
        for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 07:41:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797262886; cv=none;
        d=google.com; s=arc-20260327;
        b=qw+tQ5CpT0y772QDzyrWruszPqgXfC3LeZM/kt3tuE+xLyJsuodsx3DMe/R3FxnIGB
         GYpYx7lguOE9h51ZLFL2MsBspA8YOBdpcpJSrW2AhIiFbf2mgd8kdZDl9+UddSKm2KTk
         C211B6Nk6SaB1OmKWa4tNWFJRbMyEgV1aeyCy+L3b/pe0hHu3CaUC6WBOC9Wk/5mwcVD
         HIdBsDFyWYFrx4FNs2qL3PmB9WNqeyQ+8CqiNNolNDGNp0u8eEQbTKyC3qGiHZPYz8CT
         tBQoVxkkIS5nSYNkJCA/sn8w7mJwdQuWvfCW8c7SQbJDNQNPV03hSp+knhCdBemJeeJA
         jPHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kJTgrDSatVLLU6CKoA/3Tx0bSutsuzpsBCdnzaWL958=;
        fh=VizJ4VQljHghh68Ddvb0EmMbwuQqg2ISb+VtXQuXeJU=;
        b=ryS4sO9KA0tH1zI6Qk7XJvUQwt93WqxnSOSASzzvzIpzk4KqrzCaikTluO2UxVg83P
         cb9r8xonoA2kCLUqdk0Wyqwk33cDidGa3W3CPTNvNpE5Q9QvHlJMe893GXfBKcu0ZbRy
         tuRcautuBZYxe8ve7pwSNNX3ztmzKIE/vcnd93FApQJYYDOdMV5Rvti5RhAeCt4/G2aI
         JIiM/wkNBM6vXOVO0rDVs4LfONbnLYizMiljQLc0wPL/uus2MwRJnonqxHX0h2cbDA0O
         KjcVt8Zfmcq6IeT6P8mgI4zxTN4yduFYi1Uk09rnLHU7VbjcILyKP/JrKCHDEJJD+Y0K
         xtQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797262886; x=1797867686; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kJTgrDSatVLLU6CKoA/3Tx0bSutsuzpsBCdnzaWL958=;
        b=Hfo6PsOhIf7XiUXocxNc7YlJiP5nD7awqL50pWPREC/qRh3PxZZVMYAqPYAu6W29Xz
         UEHbeysXyhWLe4sHunMHkqBqfi//Igw8UunWBjjEkuaEylJrDvNKlwDJ+0AQF52o7rHK
         hgJuapOByoXJeh1sNOiYCVNvGtcdTUiQVrh0xN8hqxlPkmTGNDSc4Ava2Z+EVUfeZgI6
         Nw8A7Velnsv5zZcaaZ36PrGniaXwDGdoHgTYFFCVSBgOCFt5U9r3gxlFJJUGwzydQo9R
         6j53YVu6oLAw2ocyOHTXIlyClIOMk48/NHBTLrDqaOUc1+J/7xZE6K3efDjmbPoHbwLT
         myDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262886; x=1797867686;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kJTgrDSatVLLU6CKoA/3Tx0bSutsuzpsBCdnzaWL958=;
        b=jW4vEPysGX0/vBlyzGMCx6yDL3Rz0BUgxAaqkrUXr5/ZkzzVf2mNJVtV2AaRx++mhf
         DJpR8R7pMWFbjFIjudbZyZqjPNeq/iOg1UTKxhbYgkFfSf0jUMnIIkeBBly5zi/8Eb+7
         f5R28jP8TaZj8S2NTbiM61QKARH3mvY16UOb7wUV6gSv6F/HlTSF/Fe6B2cJE/qHVtU6
         tBLuhNX5qPsgovP7f/fpvBqjzpQm6eLUesy1HOr+nkoP0G9IwLqlGisaKC2mb5oLPmM8
         tJB8Hw6kd62wgqbXYhLLs3KHhu3Wi/emiiv5Z12nwSHgWRlg5kOUSiVVz8pbQgRWQTvj
         YzfA==
X-Gm-Message-State: AB4q+uGF5zx315MNCacAeCJh5jDqLTd+DdoV55wtxhx1jUdK539B6Uu2
	0Xvu4hVLzG1dEqNHksB6nudKn6V+HmNl7XZtuQm/0cn2JaKJibFPUPLD7GGpBq/ZNHGKsCnzGIY
	7m4NnqJ7R4PjL+lqV5KEJsuF8ZoflHAlxrg==
X-Gm-Gg: AZFdTZd6dNU7l4TsrdZHE/SUd3Ky6EVH+bFIaGo1POq/qsvB0najJqgzZfkpDWkjnLd
	g6/abZ/yvTZP7W5xLbNTqtasjNFmfCpXUxN6G5HNuyVJvSkwhdMWczwHSYihermlWzfqsNX1Orj
	nQ7EqR0kaL6xBy3QvLWiDqgxYgvM3KeyO3pBu669CJynDwFccPvnKEFkf0yro+v450pjCoagSrn
	oXdQQ6y5Ua3I6yIteX5/Mr2EEKFKBOg4X6thv7MPor9Ig01BV0y7ecMMTfHAxPcefKOgjUu0q13
	Qbf3xaDMhHaImKSzVmZfW5Is3dsYMsSDXrLGi/NSpr1/D8Oki4aY2RFA8OOav5XvyEfRv/OEukz
	oOvJP8lEkKeu9hoofqRZAtzo+hyT9U0hDBIuZ73BBnR/h+vuxTsLRoznJyw3dPWinMEJqNyDJbn
	bhXCVcOEW8KpTZHcQMHe1c/sPl/2chOw==
X-Received: by 2002:a05:7300:80ce:b0:389:f2a8:c1c7 with SMTP id
 5a478bee46e88-389fc95621emr8664833eec.22.1797262885568; Mon, 14 Dec 2026
 07:41:25 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214151432.57753-1-clamor95@gmail.com> <20261214151432.57753-2-clamor95@gmail.com>
 <sashiko-outbox-268850@kernel.org>
In-Reply-To: <sashiko-outbox-268850@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Mon, 14 Dec 2026 17:41:14 +0200
X-Gm-Features: Aa3M54pa33JB1jd4IZ7whsfLiPQ1iJriErw4WCh9kRGfucPI4ATRrR3q8bdjatI
Message-ID: <CAPVz0n2ghhJfESWGgg5cpiiBgovD2ejzYMkfyD__p-VKT7GMoQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] leds: lm3533: Clean up probe and use managed helpers
To: lee@kernel.org
Cc: linux-leds@vger.kernel.org, sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D0=BD, 14 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 17:2=
2 <sashiko-bot@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] leds: lm3533: lm3533_led_probe() drops cb.dev update, losing
>   per-LED logs
> --
>
> commit fcc5845a67989de25229595ea9583d9e60655c44
> Author: Svyatoslav Ryhel <clamor95@gmail.com>
>
> leds: lm3533: Clean up probe and use managed helpers
>
> This commit cleans up the lm3533 LED driver probe path by using devm
> helpers for LED registration and ctrlbank teardown, removing the remove
> callback, and switching to dev_err_probe().
>
> > diff --git a/drivers/leds/leds-lm3533.c b/drivers/leds/leds-lm3533.c
> > index d5997cbd88dfc..bafa2e6115bbb 100644
> > --- a/drivers/leds/leds-lm3533.c
> > +++ b/drivers/leds/leds-lm3533.c
>
> [ ... ]
>
> > @@ -683,45 +683,25 @@ static int lm3533_led_probe(struct platform_devic=
e *pdev)
> >
> >       platform_set_drvdata(pdev, led);
> >
> > -     ret =3D led_classdev_register(&pdev->dev, &led->cdev);
> > -     if (ret) {
> > -             dev_err(&pdev->dev, "failed to register LED %d\n", pdev->=
id);
> > -             return ret;
> > -     }
> > -
> > -     led->cb.dev =3D led->cdev.dev;
>
> [Severity: Low]
> Was dropping the led->cb.dev =3D led->cdev.dev assignment intentional?
>
> Without it, led->cb.dev stays set to the shared parent lm3533->dev, makin=
g
> the comment above about temporary use until registration inaccurate.
> Helpers like lm3533_ctrlbank_set_brightness() log with dev_err(cb->dev, .=
..)
> without cb->id, so runtime errors lose per-LED attribution.
>
> Restoring led->cb.dev =3D led->cdev.dev after devm_led_classdev_register(=
)
> would use a freed device if lm3533_disable_ctrlbank() logs during devres
> teardown.  Initializing led->cb.dev =3D dev instead keeps per-LED attribu=
tion
> safely across probe, runtime, and teardown and drops the stale comment.
>

YES! This is intentional! I am tired of this LLM slop!

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214151432.57=
753-1-clamor95@gmail.com?part=3D1
