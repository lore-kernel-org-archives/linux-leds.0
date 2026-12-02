Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796234691;
	b=ZHkohba1qFh/Iw5mEla3TU4xYpqYEzYmQT1OftYaQhJxZPzRwe3olf2l7G0IWsxPVwDZ
	 VL4ScJiLAAgn8RX/HR59apIr1W9+IgHZoBXtib/8Un227qIM2aV4UJDiIVfiMct1Dvtts
	 SFXZM75RCInfYKN4Tc40mqdyYiBEVIuQCbZoE60l/MSOPqhm46/4wuox0L+8RgUs1mBJJ
	 R76PpqNy12ooCsAXw0m2Oind/2sXGd6OPzpxlBjTXrmjJ5cJCAlNfayzL2/ExTyITqxei
	 gfkMVnIH6WoUzUv6H1DZZ2mOMu+6wfstpXPNB2XDyC2rdM95smTUwl3AOfsZE8b05Tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v1Qg07BkiJgne8TEBg5RyNMjHRaTPMkA1U4A3ggEpZ4=;
	b=4Yoj+/v0Ow/TTI5XEDwhCycxFIKD4StRgvgNKbP1a7D6rqOAOIsjsl3jQzb7DS+wq1s5
	 yS8/OTzSHYZvV+xCYs7f9AQD11ENJpzQEDn+8bF9vu72Sms4c3mzTn0iH9jB3BTsI6EV6
	 swJhWBXUvVB4iAmyMqUgYF8iv4ZT+gh9bvfLYM3wsUUXeLSfDjhbaECE69mX0txbsFKEM
	 LxDELThugO7FHUKYAOTABPuGfzFL2qKUz/VCuIqLricvnOtvvo1tN+M6IVhss0vONuK//
	 Xa1XFazHkJkx5UdsgMhTL+QjASxyeSuQQDEsLt7ZQI9AVw4MZd6Oekh8vVJ09819I9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FyTDYZOn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E33606A337
	for <linux-leds@vger.kernel.org>; Wed,  2 Dec 2026 18:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51E33606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FyTDYZOn
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4e2fcc300so121459277b3.2
        for <linux-leds@vger.kernel.org>; Wed, 02 Dec 2026 10:04:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796234689; cv=none;
        d=google.com; s=arc-20260327;
        b=g79hIvXwyFKCeFNy83VNuvmqDo129Oc4/mL5T6lPkL8ShNdIjqfJ6jhy7CxhO08Gq2
         DhHZ/CU68emt+uw+BimSffVdEm7j0PEiGNfJlVWv0qZK8HD3wKCazYWB+/W1r1cH8AHt
         aB+s7VC27a0VfV/CVqtOfGPzOCp6ijLCnsTYOii7repzvuCPTohUHcrx0ySW+Kgn+KlB
         THaIpM5cofUqyKIn5DdIUNBcZxZv5cguwDII5dr/604kVTZvg7vm4DqY9AVdnQ7HO5De
         33kGbH4xGFxAAlj6pYvN7AGmQEVi07lEftjRH81VEC6LuGn/flx80CEcI9iPznr3R22A
         ZU/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v1Qg07BkiJgne8TEBg5RyNMjHRaTPMkA1U4A3ggEpZ4=;
        fh=u4Qos1tFyfLji03cyDj4Op827ihoP+j090MDUxnwaxg=;
        b=HQbVDFbn5JaZedKGFDyR3d3xYautgDtwbxlzh4O6E5q0UVgHBf8edgxFBxWzr50LhJ
         w/JL+nvdVSqLUvxCDF37B+EsTnpc3npIJo4Hdw+jLmDeGJXCMX1Kdf2FONYi3GqLjm31
         Ad1JYc7G4R+Fi+xUzLUFsQXEJuPS1Odyqom75YVpE8i4dmOo+IVnKeiAKJyz/f2YAZsP
         4BRCrNMIFTyoIurrtMlj+fOYYuCgPRqcycPuO1S/LFJiMjqo744i2fF0+NlN1bHVn2cs
         sVW5l+yVw85yl3ZwbUKRo9om0oHNDLku8kE9/rb9EDoMOTAsEVvxHSe7K9vAqNzftBK7
         Reyw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234689; x=1796839489; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v1Qg07BkiJgne8TEBg5RyNMjHRaTPMkA1U4A3ggEpZ4=;
        b=FyTDYZOnRQKpFVfJk2s8SvLjCe/M7o6zdzFtNuxujF49Z6IzuchReF3E37RwPpIuL9
         y42AFTwKzli4JbAv7AxCmEUNQ5WRsb+SJzWgV6203x1g0gkIBGAJCliiD0UTsKHX8k2U
         rkZ7tQard2X98X2LI6iq8vcUesyu281OJFi6xL6WkUVGcJ7EnlyNzlrc7nCIw0bATuEI
         g+ae87hIPZGaFgpLDT9A//YdUrdP9DIYT0xbPWgL+vlmcdFr1a2tEB4RWSjbDZYsl8KS
         tIFP7CjOj8Ck7xlcpZABn2Z24jvelOD7v+eVx4r0GTI2bvzBZpcu1G+/UPWWX22Xt/pk
         ScNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234689; x=1796839489;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v1Qg07BkiJgne8TEBg5RyNMjHRaTPMkA1U4A3ggEpZ4=;
        b=bs2mvnaRodnRgyhOHoWzmiyo6E3UomiXs45zQ39Dzssb1zy4SpuOQYj/Td99ubHNgT
         YzJdSMv+xwRarne+HGliCxfNUwtUBOELSpI1Oa4RpAGAHMZS/uNhL/mjt5ebp1zzqvsr
         GwM5j251kbSFAJJ41atfSBOztscEzUc8wKzoe+1rVWdVlNn2x9gci9w7F9XHpXa8b3KN
         pJ8OVfzaBTS6/i7Pn+/7OoIAfLILPtRDRJEV6nTXKlq0sY/9q0yQRK5V90eAqsWkf3kG
         F3msGvc1pzc0cJ4rA6NvJXxMwnoeRt3NZuNzPHv8FPUyFATmyaSKgLopNJU4jPJb1WSt
         Ctpg==
X-Forwarded-Encrypted: i=1; AL+hErHFluc7T+pqCqlE0Z362g/BDocxF9nItOEo6mGr9Vm12db/kMLhHHS1frwhxnCGNiRpPGJeOLXvPEai@vger.kernel.org
X-Gm-Message-State: APuU4Z/DnqPN8ISgTY3MXEux9GyUYBL7mJylDQ8HG/8yKwCN47pShE6K
	iALyaf61LxRv+mdI2WsGMjnfAXiGnUlllVM3p/b3QrMWfPippE1fe9kZir60eGfHBegh3xQ78yr
	898/ZlwmoHdUzt0y7jC6rL4GCxSpITLc=
X-Gm-Gg: AZFdTZeCac3/Dou/8AkRzfSj6ERavctRaT5MxxxVw6889xz6bS8hDCwcJmwziPAC5kH
	xFgVJJ26GaKINkvtS/1aoF57PTYIM0WIIP7h244KR3XGXE5dMA801qMd/YQU5aarG8O3NWXRSQo
	c/CB1TXQ264VFSY0evedMLYKGoUX8TXqyV5e/2FQDfHptETiFdAPN6jA26MHfVjK8JmlTdxYkJJ
	Yvdqds5Gx/N5/VcDyJJ9iXDRqhmz1TDe4HtVP3z+Eb7Ude3OpDTMsO62RGiG5KuUuBuv/06JE8w
	fWbGcrT0aFwm8gfdi/BgEJlSP20UtCw76wzOYWzV8qy6itxfrHJd18hywy6ch3CO4k3iGp3BZNr
	i7PbSIZTgmynfHgE/l/2JeM+ODxc6ERWDqif0DQ==
X-Received: by 2002:a05:690c:e003:20b0:8b5:240a:1b12 with SMTP id
 00721157ae682-8b5240a1d93mr125053707b3.22.1796234689297; Wed, 02 Dec 2026
 10:04:49 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125125719.2565828-1-congnt264@gmail.com> <179568526384.32537.11533501956407076839@kernel.org>
In-Reply-To: <179568526384.32537.11533501956407076839@kernel.org>
From: =?UTF-8?B?Tmd1eeG7hW4gQ8O0bmc=?= <congnt264@gmail.com>
Date: Thu, 3 Dec 2026 01:04:37 +0700
X-Gm-Features: Aa3M54qpFJ9ZnhraIwfbiWFAtBbGbEjo8Ou1Ac5e9uCjhDdaaTGeWkHesvf8LK4
Message-ID: <CAJpJ=GtDnHDRQubN1H7jjEzXBqcCAbRP4kKkAS9UncnpFCZy7g@mail.gmail.com>
Subject: Re: [PATCH v2] leds: rgb: ktd202x: allocate the LED array for the
 chip's LED count
To: Lee Jones <lee@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>, =?UTF-8?Q?Andr=C3=A9_Apitzsch?= <git@apitzsch.eu>, 
	linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 9:16=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> On Wed, 25 Nov 2026, Cong Nguyen wrote:
>
> > ktd202x_probe() allocates chip->leds[] with one entry per LED child nod=
e.
> > The allocation helper sets chip->num_leds to that count, but probe then
> > overwrites it with the number of LEDs the chip supports (3 for KTD2026,
> > 4 for KTD2027).
> >
> > If the firmware describes fewer LEDs than the chip supports,
> > ktd202x_chip_in_use() reads entries past the end of the allocation each
> > time a brightness is set.
> >
> > Allocate the array with the number of LEDs the chip supports, and set
> > chip->num_leds right after the allocation, because the helper only sets
> > the counter on compilers that support __builtin_counted_by_ref. Entries
> > without a firmware node stay zeroed.
> >
> > Fixes: 0ebdb7210943 ("leds: Add ktd202x driver")
> > Signed-off-by: Cong Nguyen <congnt264@gmail.com>
> > ---
> > Changes in v2:
> > - Set chip->num_leds explicitly after the allocation. v1 relied on
> >   devm_kzalloc_flex() to set it, but on compilers without a working
> >   __builtin_counted_by_ref() the helper does not set the counter, so
> >   num_leds stayed 0 and probe failed with -EINVAL.
> >
> > v1: https://lore.kernel.org/r/20261124095707.3852724-1-congnt264@gmail.=
com
> > ---
> >  drivers/leds/rgb/leds-ktd202x.c | 9 ++++++---
> >  1 file changed, 6 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/leds/rgb/leds-ktd202x.c b/drivers/leds/rgb/leds-kt=
d202x.c
> > index f1822281c3e6..bfb28c38ba14 100644
> > --- a/drivers/leds/rgb/leds-ktd202x.c
> > +++ b/drivers/leds/rgb/leds-ktd202x.c
> > @@ -533,6 +533,7 @@ static int ktd202x_probe(struct i2c_client *client)
> >  {
> >       struct device *dev =3D &client->dev;
> >       struct ktd202x *chip;
> > +     unsigned long num_leds;
> >       int count;
> >       int ret;
> >
> > @@ -540,10 +541,14 @@ static int ktd202x_probe(struct i2c_client *clien=
t)
> >       if (!count || count > KTD202X_MAX_LEDS)
> >               return dev_err_probe(dev, -EINVAL, "Incorrect number of l=
eds (%d)", count);
> >
> > -     chip =3D devm_kzalloc_flex(dev, *chip, leds, count);
> > +     num_leds =3D (unsigned long)i2c_get_match_data(client);
> > +
> > +     chip =3D devm_kzalloc_flex(dev, *chip, leds, num_leds);
>
> Shouldn't the array only be as large as the number of LEDs actually
> defined in the firmware ('count'), rather than over-allocating for
> unused channels?  Looking at the driver, 'chip->num_leds' is used both
> as the hardware channel limit in ktd202x_add_led() and as the array
> bound in ktd202x_chip_in_use() and ktd202x_probe_fw().
>
> Why not keep 'chip->num_leds' as the actual number of allocated LEDs
> ('count'), and check the hardware limit against
> i2c_get_match_data(client) during probe?
Hi Lee,

Thanks. This is already fixed in for-leds-next by 8cc3cc7d69ae ("leds:
rgb: ktd202x: Fix an
out-of-bounds read with unused channels"), which allocates one entry
per channel. Please
drop my patch. Sorry for the noise.

Cong
>
> >       if (!chip)
> >               return -ENOMEM;
> >
> > +     chip->num_leds =3D num_leds;
> > +
> >       chip->dev =3D dev;
> >       i2c_set_clientdata(client, chip);
> >
> > @@ -558,8 +563,6 @@ static int ktd202x_probe(struct i2c_client *client)
> >       if (ret)
> >               return ret;
> >
> > -     chip->num_leds =3D (unsigned long)i2c_get_match_data(client);
> > -
> >       chip->regulators[0].supply =3D "vin";
> >       chip->regulators[1].supply =3D "vio";
> >       ret =3D devm_regulator_bulk_get(dev, ARRAY_SIZE(chip->regulators)=
, chip->regulators);
> > --
> > 2.25.1
> >
> >
>
> --
> Lee Jones
