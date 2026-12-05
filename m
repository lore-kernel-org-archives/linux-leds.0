Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796460254;
	b=puDhfoGjz4ZykOs9CM/66zcdW/geEc4qyOyg43q7Z9ap5ZV60E/kN9yk0fs6UfAyG8PF
	 Z/bSLjqK+ZmszTB6VgbmaYjHUhT8VsXcCWFPm5XfY3AHZkbRyIGmFfSbaywZGgJ5Ew3D+
	 SfGrsBV0aP6V8AE/wxfh29Pv0nxiLx6RUyBkx+IE5qW0DG723VeYf4kGyk5IQnAk9YgEB
	 ZQqsK30kib5NPrefsVVhefL9q4WnniHOgkgjX2rxmsLx5kc2XZTFumdW6jBdv2riTvTcH
	 VIS67FmoVtNPRAU9QP5glj2nNeehko6QLAwDGcWGx46rKPXMIXsmQf+bgfvYlNmkzwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=hzpenVGSg3RAREEkakb+yFRK3yQ7NLsWp1I5UNvthjs=;
	b=0QJc2lbvyKy69x44dTobGKoXRe3mwTb5mc/NgO7xbdyCcO/paNgJdoJxhPcTUYOrLXQI
	 2tfYU4F0/nssiGSS0t07Iut/SVLwzeArPGrsqDA5zg42y8TGw3smZqoJ4aLTAurzbOGPy
	 gFAA4dmH9XAaaXoaYDwmvHMvbjqZo4Bih2rc4Sf4wN54Zx9p3LN/d85lruQ3QymKJ8Gmu
	 ap/aDO2fllZ1vlBzwNuVfRnwvorvRCaGCLaP9FXbJ9ySyuN8CtcPPNHltWF2+hGSAEMP9
	 vdVTExGyvzcQVczMWvk9Tt9akL0AeWTp7vXS8xO+MgV20K6sQlTBeSU5UAuY6Z1V6HQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tO80+Kvm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F45F606A330
	for <linux-leds@vger.kernel.org>; Sat,  5 Dec 2026 08:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F45F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tO80+Kvm
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso2728903eec.0
        for <linux-leds@vger.kernel.org>; Sat, 05 Dec 2026 00:44:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796460253; cv=none;
        d=google.com; s=arc-20260327;
        b=W7/TQrn34IDr/qyXiV94iPFC0H2vvDk0I1e7TZqenVq57EbtpGS1kt8Qq6n66MBDk6
         fDb0eZaTXjkFWIFXlhJU2DKZ74B+dhjgmFygBqh33sPolfmoxxnkWbCXmjHZQPdjylSh
         9+yWNSoKGDSK5ratE5P4Xodhi8Is90yI06sKYclGpJagwl8sRL2Rw2/2gKLWs4vrE9BP
         0k3RHZ9SorZ7soi+rSf4aGp7bkM3IOICE3tKcWLsDhV9h44qm0m6Xf/sfsaUk4xAZJuA
         z/Vi8xxsWW4BqX+/dcPcpuca4IP68EIKPuc037gbJdBof9yK3l+19tBtpGFBIKoFPDoe
         M7JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hzpenVGSg3RAREEkakb+yFRK3yQ7NLsWp1I5UNvthjs=;
        fh=aCyySzjA33WI2/rUnIcJjuor8GjgoohFQFoHv8I7yU8=;
        b=gk5HMYwvXGJ/cR1wa9EqSu51+t6tt8A7ZpWHFW5HD0nP3Tm6odhYgRTkggUGmDTE6A
         fRpgaZ6JXR5r5mpKZ1W+ErZ8O/1f2xbJuMxweXADK/yGS7wrrRNdh4jDC8PlIc3yP4p2
         iXyyF9PlYRsElJ2n4/bM8qdYYEKFH9ZQVr+kER02SuPTSbBqXvYZPiO/HsZq9TcY9MqK
         YlW4AZpY/bTXCUcOVm+UQQScUZVZ63k0D3C8w5G4y1DQv6MkrHiwjbp/rWb994gv/rg5
         kmAj4fDaoioFaeM11EnqTtiiFOJ3KBUJ2K8ArU4pNEKp9IfrTJf4JrWzcZV4Q3Pxav/e
         eDpg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460253; x=1797065053; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hzpenVGSg3RAREEkakb+yFRK3yQ7NLsWp1I5UNvthjs=;
        b=tO80+Kvm9MRQ+HBAVtsabxWQ6KLSCL+XL/MlpKIicgKx4d50kX3BOmixgA+VTtEv1t
         6Yr9rIrwY9Y98MMoW7G34lNwtS9rbJRPI1EOqPRvWjsnsAWGiLwZZV6nA58Ctx/p+cOe
         389yffuWro3+PwMA4lRsea1qt77yAEI4tcdPZrL/GHbQAexP40AzkqCnojbsS19ctN/f
         YXBxfYGMqMEp9lOF5i1uSLcMF3300sYPMRiROon7yattAfSzO+LC6uvgoVXix8gAqdqT
         OhrFVntnFkXWAh83lQmLzDTzWjb18+rqVk7BHuSgSMZst3SmfP5abdUfyrrZxla9Al3M
         +eeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460253; x=1797065053;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzpenVGSg3RAREEkakb+yFRK3yQ7NLsWp1I5UNvthjs=;
        b=TDrcUFcMkcP3osDbXLN2se1Fhhd0lVjCeudBW6rPsG33uPgaDBSRdIh5NxdCrwORTk
         BE4dC8MRpa8Cu+rcZkkyDHeAwua1P619WSpvafW+xqeTjuOAQ5iMWt1AvsD7IJA3alMG
         hbMiDJKnvaBFm+GL3F6wNZeEAgq+HHXB7fcI0T4xU1mlx66/O6QP2j47f3pQD/RrOi+u
         hm2S+CIESvXQBxw/85ayOFlvKJ9uJlc/z5DkFmrJj2kXwCrwpfT86WGvpn0Ky4OzMo+j
         sfo5Tw+mDljtqrSGReviTP3zSldK+oLA3CCOOmaKT1ZWOTC6NA1k2464jwpu8DPkVB80
         vdvA==
X-Gm-Message-State: AB4q+uE9Yr+S0FqOpQjAr/MPMjty5lm8flv/7Sqme2tLzsX8kdDvh7QI
	tPHAGs+IfvAsuBGV0+dM2vJjaN8Van2VwOs21cbu2sIxA6klZ7R+CIoBTaxNKXPEXMMFhhHvx17
	rhHHxhdm92Oa4ft4vCEoyGzxvbv44MGo=
X-Gm-Gg: AZFdTZe1mrxAQrn7h8BTc/pwIIEjaMAJX474kyRmXvl3mzbgtPNE2gbhHKiUFxAZRGQ
	HsOQ32dZtBQ3257N85aPvKWii5UoY116Cfr84lkdcrMkc3DA1Uy1HvaG34PF1zHA+4OK5El/Yjl
	egBuc+d07FW93Bt8KjqEOAVNyoGEn3Q4M+WkVWE6JLB08oG0F7buAxh5vydACyzzANpZNUyzI1D
	lhiZFI2UD4uU2ktOFwvJZf1GvzZGqthOPng+1hsXMm/MoQPedxXKgLD5r/UJ/BwVlpER4xuXT7n
	PNUfifxvaPd4P7rJOxHAhoJOi6EBqHA0OgyO9nboYi+eB7ZL6qRZmzFf3IdWAha7CJgTuwC0YnR
	RngjCPOjYV9qc/7M87FOaC72gl+4q4Nr1koplcslU79XxnKG0JZ8RPs5CCU/6MiG/CERF9aWdcg
	NLskovB9j6iBeWMszM79Fj8Z0t6f/9Sw==
X-Received: by 2002:a05:7301:10c7:b0:387:4c27:ccf4 with SMTP id
 5a478bee46e88-38751fe211cmr6070567eec.4.1796460253322; Sat, 05 Dec 2026
 00:44:13 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204060605.20688-1-clamor95@gmail.com> <20261204060605.20688-5-clamor95@gmail.com>
 <sashiko-outbox-249205@kernel.org>
In-Reply-To: <sashiko-outbox-249205@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sat, 5 Dec 2026 10:44:02 +0200
X-Gm-Features: Aa3M54obz-GemfAjNUW0ccutuA1bCu_vYYLX1NLNIYqntBYy7rEpCjB_QKe2-CM
Message-ID: <CAPVz0n2noF_zfce5VEF3iDcQEZkP=cxCSGSi+1TgdgsH_GCaUQ@mail.gmail.com>
Subject: Re: [PATCH v8 4/4] mfd: aat2870: Add support for VIN and IN-LDO power supplies
To: lee@kernel.org
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D1=82, 4 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 08:19=
 <sashiko-bot@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mfd: aat2870: combines MFD and regulator supply changes in one
>   commit
> --
>
> commit 2458ac83db273f6f53662923eee50f2fd8a3f3f6
> Author: Svyatoslav Ryhel <clamor95@gmail.com>
>
> mfd: aat2870: Add support for VIN and IN-LDO power supplies
>
> This commit enables the vin supply in the AAT2870 MFD core driver and
> wires up the in-ldo supply for the AAT2870 LDO regulators.
>
> > diff --git a/drivers/mfd/aat2870-core.c b/drivers/mfd/aat2870-core.c
> > index f5409dd91efb3..9017960ee73b1 100644
> > --- a/drivers/mfd/aat2870-core.c
> > +++ b/drivers/mfd/aat2870-core.c
>
> [ ... ]
>
> > @@ -307,6 +308,10 @@ static int aat2870_i2c_probe(struct i2c_client *cl=
ient)
> >
> >       aat2870->reg_cache =3D aat2870_regs;
> >
> > +     ret =3D devm_regulator_get_enable(&client->dev, "vin");
> > +     if (ret)
> > +             return dev_err_probe(&client->dev, ret, "Failed to enable=
 regulator\n");
> > +
> >       aat2870->en_pin =3D devm_gpiod_get_optional(&client->dev, "enable=
",
> >                                                 GPIOD_OUT_HIGH);
> >       if (IS_ERR(aat2870->en_pin))
> > diff --git a/drivers/regulator/aat2870-regulator.c b/drivers/regulator/=
aat2870-regulator.c
> > index c2d67f99498e5..aea9a5526a110 100644
> > --- a/drivers/regulator/aat2870-regulator.c
> > +++ b/drivers/regulator/aat2870-regulator.c
> > @@ -105,6 +105,7 @@ static const unsigned int aat2870_ldo_voltages[] =
=3D {
> >  #define AAT2870_LDO(ids, match, vsel, vmask) {               \
> >       .name =3D #ids,                                   \
> >       .of_match =3D (match),                            \
> > +     .supply_name =3D "in-ldo",                        \
> >       .id =3D AAT2870_ID_##ids,                         \
> >       .n_voltages =3D ARRAY_SIZE(aat2870_ldo_voltages), \
> >       .volt_table =3D aat2870_ldo_voltages,             \
>
> [Severity: Low]
> As reported by Lee Jones on v7 [1], should this commit be split into
> separate MFD and regulator patches?
>
> The vin-supply lookup in aat2870_i2c_probe() and the in-ldo .supply_name
> entry in AAT2870_LDO have no build or functional dependency on each
> other.
>
> Even though the regulator hunk depends on commit "mfd: aat2870: Convert
> to use OF bindings", splitting them lets the MFD and regulator
> maintainers review and take the changes independently.
>
> [1] https://lore.kernel.org/r/20261126124719.GJ38590@joneslee-macbookpro.=
roam.internal
>

As I have answered in v7 this patch cannot be applied cleanly without
patch 3 of this series. So there is no point in splitting it into 2.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204060605.20=
688-1-clamor95@gmail.com?part=3D4
