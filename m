Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.82.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796229528;
	b=YZJZKQ2SZJ5bQxM0dciV2QLbJAGUIugGHktrqPnO/wldkCGL8YEby0ecdJvOZbwPW08E
	 q/oaKGuWZ+cRLkeaonImDJMEqpjB2yCu+4iWTMNozRVj1jwDYhmZJARYkX99iegKq48N0
	 v9HIC7mtmXwWtEKSDPDyoFsRGNk7/SaXivXL+HzluQ5frxcAqQ+5kwN1czQQ+9+LKKwL4
	 HWRrnCor8YcFSvAkDC7NIZkfCOGz6+nKZin0+APd8aff46O3KjkflW9ffEjr5q/yaV18/
	 DygraGM2vJUSI7Vhw5fPd0bXz5UkY55GzBrvcznHskn1gBRmbHqAnKm/Nx1GzYqLzCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8nwDm7SJibo52PineH/SerLkBuuV7gQ5Y+6OGC6t1w8=;
	b=jMJRm2UrzB+DW+hx0PElMv8wtfz46MzEnxsgVgkC/A/1ShHoSkkQJorUNz7sRySc0aXg
	 9belx4YN7daZjMUhdnB2tTaCzrELjIiUSJ768/StRPPAVpK7nnU5et/mYK71ppcOzNJHd
	 T//eGcNMo7Ie0I/XpO0NR5lT00qlCWMTE2NUbHP6HH04B7nVxSOSEiK+QDHQCEqQKik1n
	 ZFepWnjLkLlUeBxaBzEzx9B27KTYGh2ebao3/8ukuqmuKUiivlbZ8sR50kKwMBTNXx8PQ
	 bQ+Q1U2Gh/iF0NXuGaoi3pY8I1mGUg8w+RmoZjFnINSb1bEBNq+aqs9joYkTE7qhpZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9fTC0q9;
	arc=fail smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54943606A334
	for <linux-leds@vger.kernel.org>; Wed,  2 Dec 2026 16:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54943606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9fTC0q9
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38692f62b22so3306157eec.0
        for <linux-leds@vger.kernel.org>; Wed, 02 Dec 2026 08:38:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229527; cv=none;
        d=google.com; s=arc-20260327;
        b=CNGN61ZkO4XHmZb/bM4yNeOAaeK3gdc+Ru6ABK40DO9+wI6U9sMSAPHZZX2Apz8n26
         nWP38e2QyCKEzsS0M6iujJWelc27/ECnTjcee0VWB0lCObfhJcVl0Gq5TLpPYM6eVCxO
         v28Bhodlacdn/cYNqUI+IEU/Zatd701KnJtDs3VO7jammh4DxlXz5yv0rfWua8DylbMs
         9jAy2UhBv423GZwpmyRbzC1+lbag/rBtdfaEfpFekJZBP6ciszYXWP3oX2j2JjV+Ak3q
         66pSVmH2mi/6T+q4EWtZGD923tyJ+TBe0/Gq+2pofqaM5UX271Hzi8KH1BoVHP98qOOK
         bFMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8nwDm7SJibo52PineH/SerLkBuuV7gQ5Y+6OGC6t1w8=;
        fh=l66VDNBOxPMqwwdKcjCAKsDEuNiAVfdGLxto+ZfgO+U=;
        b=YTHFwaR1jfggfT0vb8rsePBqlBurdwALEFVzCIbX34FxUaj/nbjWYkZWrXOeo704jG
         L/GDgQlLh6o4/Q7H/PFZ3MIGL4Ntu/Tvph/9M6XcuMpmMUtTOOTVCjtihKFk4SlpvsTt
         iBBX4So3WlaqA0AfvL5Uudvipnughz/ttOmfJAyXoHO3EPyoSo6AWAD8IrDFZT7jImot
         nFkc84rOHPPqSG7EdQh2wftXGVQBgHHbgLZPh7YADppl4B6BCjPAKGyPHt6wLgUtJV1p
         j8KrMUW97OWrdfxExCtcfbV6EC2hgSKXUhLhVoW4953fdgsjVrdKxEs2KzU1dwbVHJul
         9u1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229527; x=1796834327; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8nwDm7SJibo52PineH/SerLkBuuV7gQ5Y+6OGC6t1w8=;
        b=L9fTC0q9SwrLpACbinv9KTV6pkalTgKh05WBYc4ZIBt2MTGOo3edCpCHeXEEvhhxqd
         bX2DbBdT30nUE+9DD6tarOpagHHMr66rZ7qk+Edb9SxqKEN5nI5D2a7VKS9aGxIL9T4r
         U4BfraYPgOzVQ2HoN3myD72Anwp4mW88OwUGrIPauoBuJwYUAfzVfUC49gmWMCuuRBds
         76iByC6Ut4AdoL3hK0LLKDqLbe/rJtoSrhQ/+l8daCb13lqLkknIa7CPrI6m55UYvFY4
         1HzRx9954Hir+ZkOYEVcA5X57svlUaCTWXnT6yipHoLqtRNqHOovzfu7zkGZdObHPGZa
         6Zww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229527; x=1796834327;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8nwDm7SJibo52PineH/SerLkBuuV7gQ5Y+6OGC6t1w8=;
        b=2EPPgJwRW2WTLaa5BuLSSRWNQgcX1cOiBgJoS4pN2weaQn6H70/mj7jy+Yob7icq1j
         SNZwvT5v2OivMkQroDm8RH7iexC+ev7Ia+fOTM1GsVz78LNdQQnL+DQez0duhzJ8JNWj
         NS42H+jvyW/FN9sxmyn23bdk0XOCJHhPVPXHbZkb4rhiUSbTloZRI52hOoOwZURrrlcN
         vPgZvPmgtQ8ossIOB3MYzi6Wot1e51SOYFkAfg3r6FusL9eBOvu0uIGYQLsrVA0OUF0z
         z103V54yXw3psxfFhn6+/hGrihFsMwOFC80PQf8kWUgveEhRNhVY10iAxn84QsGra+vM
         t7QA==
X-Forwarded-Encrypted: i=1; AL+hErF9Zv4M0hp+OpIDqH8HKNGsuKHUnBgnn0NtuLU3SN9fLY+1wsWUI/Ss7z7PbnZF9fwVJyJGqRQw5u9R@vger.kernel.org
X-Gm-Message-State: APuU4Z+3a/Qg1pvmIUDsGIKyS8ZCUjF4YbjvUtq7+SkM0GLYa5z9bQvL
	NqsKMOCWoiXD29Xzwc7J+3Cv+LxoGwG6QCjxkKcVFqt8Qi9jEXDkeIqbDhOion3l/VEtqV9KiEx
	BBycYeDyCd1ytr97gBq5VqnNk/ED9Qkk=
X-Gm-Gg: AZFdTZc3n3bj93f6QqmSPhFITzBdHNVY1svqyGQkQnTxVseHSgwJRvQsSPQAJwFZ5xl
	uJ9IbywztGjaPt6sY89HB6i1o1Gd4zuURoq6S+XAVr9AONK2YPpIPXsQeXg3lEEqEMiYa86MqYn
	7Jn0m46M6I5jND2pB+q9jMteKVJVcVoOKxw+Lh0vw3TdVhZOmy/ZfQUPmKxxJUEpJa9F4oDBHKm
	JT3wKdVITTpXbFmZrtCDmvx+aAtAOKmYKL+FXJQUp/ii0NSyyzu5a9kWWMccM4EMFlyl04+bcz7
	BcNZiHRoJ+hNsBVTW8O9JEJCqTe0+EkEVMFO+TwkV1qc0duAKq2GzgFQfU27nBHU0l/dmMSZ6ty
	tpRHXivP2d6wRE9EffsQyol7O8f0NPwgacADKrsv7JcLvQGXHhkZd8wmJKoEp4XVWrM+G6xFFuc
	lckNaWxPPdsuhtG9Lybh5s3aN1GjBopw==
X-Received: by 2002:a05:7301:4d0c:b0:376:a6d7:8f6f with SMTP id
 5a478bee46e88-3856ec3ec8bmr43084768eec.17.1796229526938; Wed, 02 Dec 2026
 08:38:46 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261115084347.70592-1-clamor95@gmail.com> <20261115084347.70592-2-clamor95@gmail.com>
 <179510287166.63755.11402400428284590628@kernel.org> <CAPVz0n32D79qTnhpVmMD5AHfVG+BRMKCkdDx1eDBLJQogr3bcw@mail.gmail.com>
 <20261202153309.GF43081@kernel.org>
In-Reply-To: <20261202153309.GF43081@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 2 Dec 2026 18:38:34 +0200
X-Gm-Features: Aa3M54rpuwN0J7DFsqiZpfrtXnsLgd0ZMQxxvfbth1ZtLdkZ-NuT1nox00e9mBc
Message-ID: <CAPVz0n3G9ApurueBwf56PRPGeV6AdfXJKB_PSLKQyXkG0oOEQQ@mail.gmail.com>
Subject: Re: [PATCH v1 1/2] leds: lm3533: Clean up probe and use managed helpers
To: Lee Jones <lee@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 17:33=
 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Thu, 26 Nov 2026, Svyatoslav Ryhel wrote:
> > =D1=87=D1=82, 26 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE =
13:41 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> > >
> > > On Sun, 15 Nov 2026, Svyatoslav Ryhel wrote:
> > >
> > > > Clean up the lm3533 LED driver probe and remove routines by adoptin=
g
> > > > managed device helpers and modernizing error handling:
> > > >
> > > > - Introduce a local `struct device *dev` variable to clean up repea=
ted
> > > >   `&pdev->dev` references.
> > > > - Use `dev_err_probe()` for cleaner error handling on invalid IDs a=
nd
> > > >   LED class registration failures.
> > > > - Switch to `devm_led_classdev_register()` to automatically handle =
LED
> > > >   class device unregistration, removing the need for manual cleanup=
 in
> > > >   error paths and the `remove` hook.
> > > > - Remove redundant `dev_dbg()` statements and cleanup unused cleanu=
p
> > > >   labels.
> > > >
> > > > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > > > ---
> > > >  drivers/leds/leds-lm3533.c | 48 +++++++++++-----------------------=
----
> > > >  1 file changed, 14 insertions(+), 34 deletions(-)
> > > >
> > > > diff --git a/drivers/leds/leds-lm3533.c b/drivers/leds/leds-lm3533.=
c
> > > > index d5997cbd88dfc..7db1105bee5c2 100644
> > > > --- a/drivers/leds/leds-lm3533.c
> > > > +++ b/drivers/leds/leds-lm3533.c
> > > > @@ -633,22 +633,19 @@ static int lm3533_led_setup(struct lm3533_led=
 *led)
> > > >
> > > >  static int lm3533_led_probe(struct platform_device *pdev)
> > > >  {
> > > > +     struct device *dev =3D &pdev->dev;
> > > >       struct lm3533 *lm3533;
> > > >       struct lm3533_led *led;
> > > >       int ret;
> > > >
> > > > -     dev_dbg(&pdev->dev, "%s\n", __func__);
> > > > -
> > > > -     lm3533 =3D dev_get_drvdata(pdev->dev.parent);
> > > > +     lm3533 =3D dev_get_drvdata(dev->parent);
> > > >       if (!lm3533)
> > > >               return -EINVAL;
> > > >
> > > > -     if (pdev->id < 0 || pdev->id >=3D LM3533_LVCTRLBANK_COUNT) {
> > > > -             dev_err(&pdev->dev, "illegal LED id %d\n", pdev->id);
> > > > -             return -EINVAL;
> > > > -     }
> > > > +     if (pdev->id < 0 || pdev->id >=3D LM3533_LVCTRLBANK_COUNT)
> > > > +             return dev_err_probe(dev, -EINVAL, "Illegal LED id %d=
\n", pdev->id);
> > > >
> > > > -     led =3D devm_kzalloc_obj(&pdev->dev, *led);
> > > > +     led =3D devm_kzalloc_obj(dev, *led);
> > > >       if (!led)
> > > >               return -ENOMEM;
> > > >
> > > > @@ -662,14 +659,12 @@ static int lm3533_led_probe(struct platform_d=
evice *pdev)
> > > >       led->cdev.groups =3D lm3533_led_attribute_groups;
> > > >       led->id =3D pdev->id;
> > > >
> > > > -     led->cdev.name =3D devm_kasprintf(&pdev->dev, GFP_KERNEL, "%s=
-%d",
> > > > -                                     pdev->name, led->id);
> > > > +     led->cdev.name =3D devm_kasprintf(dev, GFP_KERNEL, "%s-%d", p=
dev->name, led->id);
> > > >       if (!led->cdev.name)
> > > >               return -ENOMEM;
> > > >
> > > >       led->cdev.default_trigger =3D "none";
> > > > -     device_property_read_string(&pdev->dev, "linux,default-trigge=
r",
> > > > -                                 &led->cdev.default_trigger);
> > > > +     device_property_read_string(dev, "linux,default-trigger", &le=
d->cdev.default_trigger);
> > > >
> > > >       mutex_init(&led->mutex);
> > > >
> > > > @@ -683,45 +678,30 @@ static int lm3533_led_probe(struct platform_d=
evice *pdev)
> > > >
> > > >       platform_set_drvdata(pdev, led);
> > > >
> > > > -     ret =3D led_classdev_register(&pdev->dev, &led->cdev);
> > > > -     if (ret) {
> > > > -             dev_err(&pdev->dev, "failed to register LED %d\n", pd=
ev->id);
> > > > -             return ret;
> > > > -     }
> > > > +     ret =3D devm_led_classdev_register(dev, &led->cdev);
> > > > +     if (ret)
> > > > +             return dev_err_probe(dev, ret, "Failed to register LE=
D %d\n", pdev->id);
> > >
> > > Using devm_led_classdev_register() here while keeping lm3533_ctrlbank=
_disable()
> > > in remove() reverses the teardown order: on unbind, the control bank =
will now be
> > > disabled before the LED class device and its active triggers/sysfs at=
tributes
> > > are unregistered.
> > >
> >
> > This is exactly the order which originally was: disable bank >
> > unregister dev. I did not change it with this adjustment.
>
> Yes, it was already that way in lm3533_led_remove().  However, mixing
> manual teardown in remove() with devm_led_classdev_register() makes the
> lifecycle harder to follow and leaves the LED class device exposed after
> the bank has been disabled.
>
> Generally mixing managed and manual resource handling is a bad idea.
>

I will wrap lm3533_ctrlbank_disable() in devm_add_action_or_reser(),
would that be acceptable?

> > > Also, shouldn't the hardware setup and lm3533_ctrlbank_enable() happe=
n
> > > before registering the LED class device (or be wrapped with
> > > devm_add_action_or_reset() prior to registration) so that the teardow=
n
> > > order remains symmetric and the LED is ready as soon as it is exposed=
 to
> > > userspace?
> > >
> >
> > lm3533_ctrlbank_enable() requires led device to be passed to it so no.
>
> 'led->cb.dev' is only used for dev_dbg() and dev_err() inside the ctrlban=
k
> helpers, and notice the comment and assignment just above
> led_classdev_register():
>
>     /* The class framework makes a callback to get brightness during
>      * registration so use parent device (for error reporting) until
>      * registered.
>      */
>     led->cb.regmap =3D lm3533->regmap;
>     led->cb.id =3D lm3533_led_get_ctrlbank_id(led);
>     led->cb.dev =3D lm3533->dev;
>
> So 'led->cb.dev' is already populated with a valid 'struct device *' (or =
could
> simply be set to 'dev') before registration.  There is no reason
> lm3533_led_setup() and lm3533_ctrlbank_enable() cannot run before
> devm_led_classdev_register().
>

Ok, fine.

> --
> Lee Jones
