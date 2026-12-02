Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229451;
	b=eMk3Jp4uij9h8SyoBtzgi15vYPJ8NlMk634EMUfOaj9E7YfhkEizdKW8ZE6+boXn2WhB
	 DYvou5un3tStDzvYGm/1f8U5CRvVrPcAjOS09kf31NKzcq1Kx9m66E+qTU4F5OjeEvRm5
	 PhUerHtHylxI9HKHjnQ2cP0rr8sIWuUGuE75JItyBNRDuCrebKs6wwiKqhgJyRp9d6A3E
	 Enk2wZsIP38A+idDectiuoJgBd6WN15w6kcwqRQG/pSbNEK+4asBuMYI4QZQuh/ahNFLy
	 ikS75X0FTby6l+BBXVP3wPTxcA2R3oxWAvj/W6p3M1m8Gc5ziKrBPbvI8jQf+b5Og7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=afjLcHZkY2BVxKRm1KbLmPQNZOHlDAe4D6g2JkE+zwM=;
	b=nrG2XXZCTUTKTaRal1LkOp0kZRaR60b8ocpDn0yZd57Q3qI1rHoLA5a59vsWKUrtKZFd
	 HiAwiF4SPBMZ7Onca62r3WP6ryfrsIOgE+ruK2blXhYmGr08qMXX1A/DZEe78dbtNH9Qq
	 3VloBof7unssiYjUgW0qtvCLUQckz4K3P940C6Kyn0/BVqYbprZ+Cyr5HGQoWXitM/eWQ
	 40+12e8ELjL4NYM1XxtNY8tp9omRF9uJpSQL0qLk71PIHZMXwCSsF+7dq/ccE6/3w3S+f
	 sWD+G1ZsRiHoJ/qXGw4+2wNd8MSa2EvxFozdA1RdY7H8K94qvoqKjl5I8cEMfVdTZyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TeKrJcI3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 397CA606A32D
	for <linux-leds@vger.kernel.org>; Wed,  2 Dec 2026 16:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 397CA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TeKrJcI3
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b563e32936so8859589c88.1
        for <linux-leds@vger.kernel.org>; Wed, 02 Dec 2026 08:37:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229450; cv=none;
        d=google.com; s=arc-20260327;
        b=lMOLG5PJIQI366hEHvXb/z5AhBudz9cH8wgTzv8/Rh4Xc2ryEYKWzVo3pAAgnskZJ/
         kWT3FMuODJLjeau0BGw5szmVwoOyr/z3ndmHIEdjxwIGjyWDBZY+fBEP7+tstjFnDiaB
         r4XVr4D0PzFYikfF+7lLZFmESGOBrQ8LvDMtQtZ9UufbD8fCRCszqsQzYXiwdeIF4vF5
         63c4Nk8hqdlry5cU1Pq/6B48ErAxxP6C+yQClB69ZuBTO146IfVr9GZcDEi7BtHH0/ue
         X/QVrKHSeGI0CMmi9cw/FKlLcFxmDhZvY1OH7LZisww9/quA3Afn/zYSC1EDTjaWKBLG
         LZ+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=afjLcHZkY2BVxKRm1KbLmPQNZOHlDAe4D6g2JkE+zwM=;
        fh=wyuu3pMXPhYCciu+PrA2a4p+LhUID+TuDrQSnKQL0uY=;
        b=CkkmFQd8hR/Yb9tgDsdLj9HGycVlgy1WGpHGF5NaKiY7Rx/R0/TWnl66q08BOoXY+c
         zMukpxTvWEvIKfEbwHwGZJ16kGPmUKtlwnGNR1Vt+kgL3k2hSd4RanvHG6rNn5vmUasJ
         QFF4q4Razzpey4xNIjhZ/PS7YSmNxSAzFmcDSCTAsrQJRmldiBBSiQLs8maWzvcv6l1C
         6+nPLgkYbsIO8HjtflP/ZlvNkwBmfZ2djoyMoMVjeKxZFITclzhkcDns6iLC51j7X229
         QnVzuqlyYdSuBM/KOaavcarnQg7JHcZln//SFqAkZg7JOgsPsvFEioM0+mSkPOUtzGb/
         y7JA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229450; x=1796834250; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=afjLcHZkY2BVxKRm1KbLmPQNZOHlDAe4D6g2JkE+zwM=;
        b=TeKrJcI3BoGOvoByajEX0GmJf3ewhsVtpNReF557DgaAgx77Wk2ezCENSzaMeb712K
         Eex0Tl/9ot/bIc4+Tf3rCjb0gTtTdi7Bhuc8ayFcQGo6buf7xfBJGAkkuyXt2QvgLqXo
         DO13MXSLkS5VnugprTht0N2o521bn/1VAY1ndrE8wOWx1x4il5c4G15AWCp5NV1Czw4d
         oQ4H3FQ5XUhkdcPFKAuKf2s3/Z1EU142inSOeV+ZeoIzg1mCnLpAh3OzNj3mPnj7FYY6
         7Mp2laVwtcYY/lCPVtoLF0N5pqp4tgRmdR4UCHFc2KdnfjPR2f9HNxkYdVVKMQRx6Lp6
         Wuqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229450; x=1796834250;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=afjLcHZkY2BVxKRm1KbLmPQNZOHlDAe4D6g2JkE+zwM=;
        b=c1/1XD+gzhWyBVqk/1qMwLleGp42M0znasZT/z+fAeNH95vakY3OvK/V45cOpi0e90
         KzSrvTs1LmBlQYaSB0pysXGZH13DtyJeXOVG+ebYAlb53vZWpgrs8sNg4tSHFR7oOgMU
         TRuZ59HZsdpEwacg2zPIhtXlJURfJoTxzXC/Nkw0Lt490bnb5Ln9b0dxy7y4XTHRxZAD
         iRGVcIzg1oMCUc9LJekRWBudJzxwYFdrmzIBiHsPmHdTB8ZfMSobVkaJNSkz9CLmiH8d
         ABEuThCsUbaIPrymD+nzZxUDWUEw8z6JubSfyA4JBiA7OfefsBbtPYmAJZzrIZ62PyO5
         A2Sw==
X-Forwarded-Encrypted: i=1; AL+hErHEkgjlQuQZ0URu3Z29DO2BBC3QalqHPSBlNXbrnUkUoqK46utTFWClrtUAWzz7qzGW/bN7ybwB8eRZ@vger.kernel.org
X-Gm-Message-State: APuU4Z+HXrQvQdm/hcXrschPea25Zkmj47sTGimPGCp9ImdxcumJw+Jf
	UOKR7mZzkrPKVd3PFOjh5reh9fjQhbUr69f96wIrxckpreBZAClIDlxjKeFf/XpicKpnGFXsohW
	YS7RaFzXcCGBdqfM70uwGesnqAOxLwfQ=
X-Gm-Gg: AZFdTZcX9CY8etL8DMR0LE89yloSECnWMJaP90WRa9kaigAQvcSMc4TutX4dxLd1zVC
	J1rTdDRmOYo8eJMCcnjrUcxCqPawxQj7BwAAbOnLRPxxHsguyjp8NOMUedbUwrHCHM5KgvF8gGq
	+s7O5zdjt72oyqVrLhr/gsHwgIHDWUhmYy6joedWpzwZwmAbYv5UJFNyik99Z5iUqll64a2d+qh
	/aLdCEtJgGIJxQp2ZyQqGQRyzbVXjSdHA3R96Er4+fBO3DlVzcuYznE/gZoNr0pBVmPZKosype6
	nxfaavoTbCp/pUhkacexATz7+z3Zhb9HW8I8zldHgNrAFo7fPKisY3GlUjoF5nmNNI+c3WLPzFT
	j6L5PAvJLbUvvMyzuVMOtk2GjPwJyAzxTz5AxIOuZfQ9zr+Xq+90ZL+4t56Vg+6SPJYA4ivMk/I
	z4hDAVemMGn5ZkEpkXPRg9nnBqU/KdWg==
X-Received: by 2002:a05:693c:880e:20b0:386:b54a:7f6e with SMTP id
 5a478bee46e88-386b54a8032mr31082996eec.6.1796229449911; Wed, 02 Dec 2026
 08:37:29 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261115084347.70592-1-clamor95@gmail.com> <20261115084347.70592-3-clamor95@gmail.com>
 <179510281165.63755.6096974058338821986@kernel.org> <CAPVz0n3abYU7BfjcXPb-tZOpw0UbsKS2WTVYqCZhrm_4biH3UA@mail.gmail.com>
 <20261202150348.GE43081@kernel.org>
In-Reply-To: <20261202150348.GE43081@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 2 Dec 2026 18:37:17 +0200
X-Gm-Features: Aa3M54oCIl_BT9dS6-7zX25KCwf_S3LMtWTKpS1Y1teiBQxRDic9aOjHfnWXDQc
Message-ID: <CAPVz0n1g_=rvEH3ERF9DuT4A5vsXdyDDPuJqSHdp3h8801Tdug@mail.gmail.com>
Subject: Re: [PATCH v1 2/2] leds: lm3533: Support getting LED sources from DT
To: Lee Jones <lee@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 17:03=
 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Thu, 26 Nov 2026, Svyatoslav Ryhel wrote:
> > =D1=87=D1=82, 26 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE =
13:43 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> > >
> > > On Sun, 15 Nov 2026, Svyatoslav Ryhel wrote:
> > >
> > > > Add support for the standard `led-sources` device tree property to
> > > > configure the mapping between control banks and physical low-voltag=
e LED
> > > > (LVLED) outputs.
> > > >
> > > > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > > > ---
> > > >  drivers/leds/leds-lm3533.c | 57 ++++++++++++++++++++++++++++++++++=
++++
> > > >  1 file changed, 57 insertions(+)
> > > >
> > > > diff --git a/drivers/leds/leds-lm3533.c b/drivers/leds/leds-lm3533.=
c
> > > > index 7db1105bee5c2..ad8bc3751e3e5 100644
> > > > --- a/drivers/leds/leds-lm3533.c
> > > > +++ b/drivers/leds/leds-lm3533.c
> > > > @@ -26,6 +26,14 @@
> > > >  #define LM3533_ALS_CHANNEL_LV_MIN    1
> > > >  #define LM3533_ALS_CHANNEL_LV_MAX    2
> > > >
> > > > +#define LM3533_REG_OUTPUT_CONF1                      0x10
> > > > +#define   OUTPUT_CONF1_SHIFT                 2
> > > > +#define   OUTPUT_LVLED_MASK                  0x3
> > > > +#define   OUTPUT_CONF1_PREP(x)                       (((x) << OUTP=
UT_CONF1_SHIFT) & 0xff)
> > > > +#define LM3533_REG_OUTPUT_CONF2                      0x11
> > > > +#define   OUTPUT_CONF2_SHIFT                 6
> > > > +#define   OUTPUT_CONF2_PREP(x)                       (((x) >> OUTP=
UT_CONF2_SHIFT) & 0xff)
> > > > +
> > > >  #define LM3533_REG_CTRLBANK_BCONF_BASE               0x1b
> > > >  #define LM3533_REG_PATTERN_ENABLE            0x28
> > > >  #define LM3533_REG_PATTERN_LOW_TIME_BASE     0x71
> > > > @@ -54,6 +62,9 @@ struct lm3533_led {
> > > >       u32 max_current;
> > > >       u32 pwm;
> > > >
> > > > +     int num_leds;
> > > > +     u32 leds[LM3533_LVCTRLBANK_MAX];
> > >
> > > Since LM3533_LVCTRLBANK_MAX is 5 (matching the maximum control bank I=
D)
> > > and there are 4 low-voltage LEDs, shouldn't this array size and the
> > > bounds checks below use LM3533_LVCTRLBANK_COUNT (4) instead?
> > >
> >
> > No, leds are referring to number of LVLED, and there are 5 of those.
>
> Right, there are 5 LVLED outputs and 4 low-voltage control banks (C, D, E=
, F =3D=3D
> IDs 2..5).  Using LM3533_LVCTRLBANK_MAX here is a bit misleading though s=
ince
> that constant represents the highest control bank ID (5), not the LVLED o=
utput
> count.  Could we define a dedicated LM3533_LVLED_COUNT (or similar) so th=
e
> distinction between control banks and physical LVLED outputs is clear?
>

Sure

> > > Also, are 'num_leds' and 'leds' used anywhere after probe()?  If they
> > > are only consumed by lm3533_led_setup(), could they live on the stack
> > > instead of here?
> > >
> >
> > and in lm3533_led_setup() which means that I have to pass there leds,
> > num_leds and lm3533_led itself
>
> Why doesn't the 'led-sources' parsing live inside lm3533_led_setup() (or =
a small
> helper called from probe()) where the stack array is directly consumed?  =
There
> is no need to keep probe-only configuration data around in 'struct lm3533=
_led'
> for the lifetime of the device.
>

If you are fine with parsing `led-sources` inside lm3533_led_setup(),
I have no objections

> > > >       bool have_als;
> > > >  };
> > > >
> > > > @@ -622,8 +633,36 @@ static const struct attribute_group *lm3533_le=
d_attribute_groups[] =3D {
> > > >
> > > >  static int lm3533_led_setup(struct lm3533_led *led)
> > > >  {
> > > > +     u32 output_cfg_shift =3D 0;
> > > > +     u32 output_cfg_val =3D 0;
> > > > +     u32 output_cfg_mask =3D 0;
> > > >       int ret;
> > > >
> > > > +     for (int i =3D 0; i < led->num_leds; i++) {
> > > > +             if (led->leds[i] >=3D LM3533_LVCTRLBANK_MAX)
> > > > +                     continue;
> > >
> > > If an out-of-range source index is provided in DeviceTree, shouldn't =
we
> > > fail probe() with -EINVAL rather than silently ignoring it?  Note tha=
t
> > > with LM3533_LVCTRLBANK_MAX (5), an index of 4 would pass this check a=
nd
> > > corrupt bits 4:5 (HVLED2) of LM3533_REG_OUTPUT_CONF2.
> > >
> >
> > How index 4 will corrupt bits 4:5?
>
> Ignore the bit 4:5 part - as above, I had 4 LVLEDs in mind rather than 5 =
(LVLED5
> sits at bits 3:2 of LM3533_REG_OUTPUT_CONF2, which is fine).
>
> The main point still stands though: if the DT specifies an invalid source=
 index
> (>=3D 5), shouldn't we reject it and fail probe() with -EINVAL rather tha=
n
> silently skipping it with 'continue'?
>

Ok, I don't mind.

> > > > +
> > > > +             output_cfg_shift =3D led->leds[i] * 2;
> > > > +             output_cfg_val |=3D led->id << output_cfg_shift;
> > > > +             output_cfg_mask |=3D OUTPUT_LVLED_MASK << output_cfg_=
shift;
> > > > +     }
> > > > +
> > > > +     if (led->num_leds) {
> > > > +             /* LVLED1, LVLED2 and LVLED3 */
> > > > +             ret =3D regmap_update_bits(led->regmap, LM3533_REG_OU=
TPUT_CONF1,
> > > > +                                      OUTPUT_CONF1_PREP(output_cfg=
_mask),
> > > > +                                      OUTPUT_CONF1_PREP(output_cfg=
_val));
> > > > +             if (ret)
> > > > +                     return ret;
> > > > +
> > > > +             /* LVLED4 and LVLED5 */
> > > > +             ret =3D regmap_update_bits(led->regmap, LM3533_REG_OU=
TPUT_CONF2,
> > > > +                                      OUTPUT_CONF2_PREP(output_cfg=
_mask),
> > > > +                                      OUTPUT_CONF2_PREP(output_cfg=
_val));
> > > > +             if (ret)
> > > > +                     return ret;
> > > > +     }
> > > > +
> > > >       ret =3D lm3533_ctrlbank_set_max_current(&led->cb, led->max_cu=
rrent);
> > > >       if (ret)
> > > >               return ret;
> > > > @@ -690,6 +729,24 @@ static int lm3533_led_probe(struct platform_de=
vice *pdev)
> > > >
> > > >       device_property_read_u32(dev, "ti,pwm-config-mask", &led->pwm=
);
> > > >
> > > > +     /*
> > > > +      * If led-sources property is not set then either this Contro=
l Bank uses
> > > > +      * its default LVLED or is not linked to any LVLED at all.
> > > > +      */
> > > > +     led->num_leds =3D device_property_count_u32(dev, "led-sources=
");
> > > > +     if (led->num_leds > LM3533_LVCTRLBANK_MAX)
> > > > +             return dev_err_probe(dev, -EINVAL, "Number of LED sou=
rces exceeds max %d: %d\n",
> > > > +                                  LM3533_LVCTRLBANK_MAX, led->num_=
leds);
> > > > +
> > > > +     if (led->num_leds < 0)
> > > > +             led->num_leds =3D 0;
> > > > +
> > > > +     if (led->num_leds > 0) {
> > > > +             ret =3D device_property_read_u32_array(dev, "led-sour=
ces", led->leds, led->num_leds);
> > > > +             if (ret)
> > > > +                     return dev_err_probe(dev, ret, "Failed to get=
 led-sources\n");
> > > > +     }
> > > > +
> > > >       ret =3D lm3533_led_setup(led);
> > > >       if (ret)
> > > >               return ret;
> > > > --
> > > > 2.53.0
> > > >
> > > >
> > >
> > > --
> > > Lee Jones
> >
>
> --
> Lee Jones
