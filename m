Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796057520;
	b=MmMvHWWytdisxaXQ+dbJgQvoW7HC0Ybj4aCyBt/6goJGE2V/zdQcechqOUtCfZFCye65
	 ef6fsh/4eukNbTYkqJULWgv09KsBdKXOwUPAbda8qDfQXA4TluBIvLMW/BFWHGIIlD2t6
	 LIr7/igQY3EW0Q8qlJtOkiGAjTKmFEU0LARk/SymRzGGE49ZriMNOekjCAV/ziOv5Rw+P
	 gMPxv6Fy8cbVB62/3j1hIX6oKtAS1xO6lWJhP2/TesIoelUrwPLNgaLGNGwOa21ZJ6O3f
	 kDNoBt90ni7ecWhVdZnzo5ECirK9JtV5p3XZOUUsJBfHInrIzw57FmaHjNV2XynlEgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EO3JbAedEiAodx9seqaCvErXEHLvUgBVPK/5b9R25FU=;
	b=wCZwzHxix2kf6NL4rn0QK9sd3Rd4mJxhm2zD1jh9X/HR0ushzPCwcPnmIiDMk7BJwx5o
	 GwVDJS9oqgo6tIL/kOrmF396DKrYMr2eGBe2BO5KWdemZT+jVzd6Xr4/yWHnJOGufTB+X
	 QBu2O6cQe2DCwjpK8pBfNhyf9p+z3QjAYxPBJXrIKC9/JaPYXGKJgNuUQQyOYHEmBeTB1
	 yt082DuAOjfeFp0oe8lV89HN7yzfI0tw45IFe1RbYWgFXxgEzqDr6i3LcDS6t+80nFA/k
	 EE9WxQxoeMqtiv5w4gubbmScEk98NNkvQCwi5IWt1zXH+UhyIhFKlEdAzuFiBQ3XHVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y16hQOnj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D42ED606A32C
	for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 16:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D42ED606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y16hQOnj
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c516a192844so1235117066b.1
        for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 08:51:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796057518; cv=none;
        d=google.com; s=arc-20260327;
        b=pRpGARk4mtKhDlcMAbeOvz9ToRU34J4MvoBTB33Idf+ydXsuJEZ6c8afGGmE2MyWnZ
         q+KmfRNxlmhkdCO/cZLRq6kUYO6YI8jm552lRHAOioT9iBWSA7+qBvmia9seoh9A2MyI
         HvNRrJVBtOyWU/3EQsbWRwKlLTuNl/dkQoR2ZL2Ehy44oVB9HTm3mvGNpOp9cdMsba8o
         TZBciT6bFTDCfIcSqMkLUi9twH6fKMLj3e1y71+gtA5ynIMC9Cs4LBThZD2AdQBSS0xQ
         kAv8Yz9D8j3fUzi64BqnDb8VCz/YCJGWDxNn0yBRItEjEjF7dgpTvj2Vm8EZ4WcbRbY/
         rSFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EO3JbAedEiAodx9seqaCvErXEHLvUgBVPK/5b9R25FU=;
        fh=oJHPKrieibZOT6P3Co/jBRitG73+xMyCR1vu3Lm2ezE=;
        b=XOpIkHLf5TuFQsTCsl9GyPmxHv1mmFHpTG6/Uoby5IJdR5rIpgsM8QWn8wv6tR483B
         6KhVVQQ6Y1i7sZoxUIV1v7Skw4JgHrqY6TMYzLzf9CDc3HcxqlP4bBPJ4qj3iySfgBJ5
         5N4sQDyMCQANMqkESXH7twjxdc6nvOKHxnv68VxzxEuhGDAhIlMZVfzSWgPbp31QTU0A
         saBk+QvHpVHnObR5f77F+RxT4SoB8iGrjyZHAlYwhWGmU+hIskxCWS9fQxkkLmvx2iVj
         mM1BGsLgScWItKkip46q/50FRspv1KZPoHQsavHqVeBBuR+5jYmJmcrqkc5RIKMv8//A
         fWfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057518; x=1796662318; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EO3JbAedEiAodx9seqaCvErXEHLvUgBVPK/5b9R25FU=;
        b=y16hQOnjpKfWg2/jI2FqUnAhE5vy8sN55hHWdYZaG21OHsIiObwrvyPOQDYj3Hs1Dh
         97Nf6QyrBQn4ZQnPwAa1RryBdGUsm3Rs7oz5mjRpjDZ3K+NzUWamw/2tBTOqlo718CFT
         FzowRLAtUs31dWuxqL91xfhmfXMg3YA5T2/KCszEAIJqX/peaRbSKO0KR1nnbOXzSQA3
         LnCY6rYtCYhct0oe1NPCB//jrhPP37jkNKfIl6x5Iwt0U7RaGO5DT9w8wg7CWEh3g0rA
         m/QmShn/54xQRO1zpVFu4LsmwGHz1MASBX+DFycrhdlPVKMDJ53fMneVu8LrzPHgFnN/
         Vu9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057518; x=1796662318;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EO3JbAedEiAodx9seqaCvErXEHLvUgBVPK/5b9R25FU=;
        b=kTQeCde0YS3McGpyvYfPzVUuir20L4NGJTDEYT/ssAkG8O34KZKOMGZib3L98r+sAZ
         bQ0NFjYcAw+FFnLTq4yfJnOuqbybUF8NO2WVYjVulqyVnM066vRO6asfOqQZdPrdO4yh
         4hcKljC4xIkIP4B0VxLfMzBKsQsAKGp2CTJs3sTjsA2fOT97Sqr5yP1N2qI1d3kt7pqm
         X6DT0ovX3RLNl+ClAS+bDpJQx911uSmphMYX57OBdlAE8m9gVkyUHi0L39otPN2pZERw
         EDttgCPOU+RyaVpuxYfqSotXQYjuVuzOHTtggLbFJlscAhWhE6atdZGQbxgXVDgX56dx
         2Q/w==
X-Forwarded-Encrypted: i=1; AL+hErFALSkEDH/C3Ly0z9gkN6j2iUyD/1HBmy5jL9/C0h5URuPaesxmzVpJc9FU69ygVsTyCXYsfTsSjFpH@vger.kernel.org
X-Gm-Message-State: APuU4Z9UYsCT0FCZthVKc/GulZ3EtZUIQuQU1QYFKR1SBZsGf/G2ETjI
	euG1WwPhTRV4ViLMGBHCe64oJLxdYts4SMrT9QQOlh31OKWm50E6/Pws1mv3/aNSeI7zXAmSpMT
	U9VWJjOL/Q7MV2fKM66+Kn2sI3uUnVJE=
X-Gm-Gg: AZFdTZdUcAWAvvhqZDOSfcg7vo3PTpzPoa/vE+Hrruwz2OrsdvI6Z2B/Els39Gm3u1b
	gFdX8GqzeXc1pp192P1ZQaK5QAFv6OkUHzr+xHdAWl+AtfwXD5a6yE0u6CJBMohhWDJO7jl5KF4
	59EYbhNoMFe0wOsLV0C+lYl+DVH6xgbGsqlh7UYmP99Cq+w83q5Hm8ieInfsN53qo7LbUj3HET9
	sTSNnAxVpCXc8M4V/lLZY0uhgBuwf3KczpOx8nzsw5insQmqsZQxDiS+GESpjK8/vmtSGyaj/9a
	ntMRFYJ2xOpwPZIJkRzlju1E3NQ1RNncKppX8uuZletNEX4G+3b7nWBYZGL6+xfo8WypmCuD9l/
	7SwwZNTepfOwy2zmchFJpSIeaEgvE8td9vscVbAOwlbABe00PNIcTIY/w4eW704RhZXsi700w/x
	190eGn4KvQrTOuHqfuN2QhIEqfYF6JnTNZPb3+4oOkCH9pC3k06PGHbg==
X-Received: by 2002:a17:906:9d04:b0:c44:9a32:b27 with SMTP id
 a640c23a62f3a-c513a846655mr2093343666b.25.1796057518010; Mon, 30 Nov 2026
 08:51:58 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-add-i2c-support-for-lp5860-v2-1-bcb2ce00a7f5@gmail.com> <179568570057.32537.6911328929277957458@kernel.org>
In-Reply-To: <179568570057.32537.6911328929277957458@kernel.org>
From: Peter LaDow <pladow@gmail.com>
Date: Mon, 30 Nov 2026 08:51:46 -0800
X-Gm-Features: Aa3M54oudQN5UnMmh6YnyeVvQ2LdbNpenXrrgyjDBLloywPSkG5JVfIqIqCE3AI
Message-ID: <CAN8Q1EfnpvQfun_o0khp+v8BScXi=3fho+AKXxtsq3W38jds3w@mail.gmail.com>
Subject: Re: [PATCH v2] leds: lp5860: Add I2C interface support
To: Lee Jones <lee@kernel.org>
Cc: Nam Tran <trannamatk@gmail.com>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Before submitting an updated patch, I have some questions on the feedback.

On Fri, Nov 27, 2026 at 6:30=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
> On Fri, 20 Nov 2026, Peter LaDow via B4 Relay wrote:

> > Changes include:
> > - Adding the leds-lp5860-i2c bus driver module to handle the LP5860's
> >   10-bit register addressing scheme over I2C.
> > - Updating Kconfig and Makefile so I2C and SPI bus support can be built
> >   independently or together.
>
> This is also not expected / wanted.

This is unclear.  What is expected?  What is wanted?  This device can
operate in either SPI or I2C mode.  And it is possible to have both in
the same system.  Or are you thinking it better to do so through the
device tree?  That is, the driver would support both SPI _and_ I2C
mode simultaneously?

> Take a look at the Git history to see how we usually describe changes.

Or is this a commenting issue?

> > +static int lp5860_i2c_reg_read(void *context, unsigned int reg, unsign=
ed int *val)
> > +{
> > +     struct lp5860_i2c *i2c =3D context;
> > +     int ret;
> > +
> > +     ret =3D i2c_smbus_read_byte_data(i2c->clients[reg >> 8], reg & 0x=
ff);
>
> What prevents 'reg >> 8' from exceeding 'LP5860_I2C_NUM_PAGES - 1' if a c=
aller
> or debugfs passes an out-of-range register?  Setting 'max_register' in
> 'lp5860_i2c_regmap_config' bounds normal regmap accesses as long as
> 'LP5860_MAX_REG' is strictly less than 0x400, but guarding or masking the=
 page
> index (or checking 'LP5860_MAX_REG') makes the invariant explicit.
>
> Also, no magic numbers.  You should define these.

I went too far here.  I was debugging things through debugfs and left
this in.  I will remove it as it is not necessary.

> > +     if (ret < 0)
> > +             return ret;
> > +
> > +     *val =3D ret;
> > +     return 0;
> > +}
> > +
> > +static int lp5860_i2c_reg_write(void *context, unsigned int reg, unsig=
ned int val)
> > +{
> > +     struct lp5860_i2c *i2c =3D context;
> > +
> > +     return i2c_smbus_write_byte_data(i2c->clients[reg >> 8], reg & 0x=
ff, val);
> > +}
> > +
> > +static const struct regmap_bus lp5860_i2c_regmap_bus =3D {
> > +     .reg_read =3D lp5860_i2c_reg_read,
> > +     .reg_write =3D lp5860_i2c_reg_write,
> > +};
> > +
> > +static const struct regmap_config lp5860_i2c_regmap_config =3D {
> > +     .name =3D "lp5860",
> > +     .reg_bits =3D 16,
> > +     .val_bits =3D 8,
> > +     .max_register =3D LP5860_MAX_REG,
> > +};
> > +
> > +static int lp5860_i2c_probe(struct i2c_client *client)
> > +{
> > +     struct device *dev =3D &client->dev;
> > +     struct lp5860_i2c *i2c;
>
> 'i2c' makes this sound like it's part of the I2C API, and it only
> contains an array of i2c_clients, making the whole thing superfluous.
>
> Why not just:
>
>         clients =3D devm_kcalloc(dev, LP5860_I2C_NUM_PAGES, sizeof(*clien=
ts), GFP_KERNEL);
>
> > +     struct lp5860 *lp5860;
> > +     unsigned int multi_leds;
> > +     unsigned int page;
> > +     int ret;
> > +
> > +     if ((client->flags & I2C_CLIENT_TEN) ||
> > +         client->addr < 0x40 || client->addr > 0x4c || (client->addr &=
 0x03))
>
> Please define the magic numbers.
>
> Use tabs not spaces - and they are 8 not 4.
>
> > +             return dev_err_probe(dev, -EINVAL,
> > +                                  "Use the page-zero I2C address (0x40=
, 0x44, 0x48 or 0x4c).\n");
>
> Don't list out raw values in user-facing documentation like this.
>
> > +     if (!i2c_check_functionality(client->adapter, I2C_FUNC_SMBUS_BYTE=
_DATA))
> > +             return dev_err_probe(dev, -EOPNOTSUPP,
> > +                                  "SMBus byte-data transactions are no=
t supported.\n");
> > +
> > +     multi_leds =3D device_get_child_node_count(dev);
> > +     if (!multi_leds)
> > +             return dev_err_probe(dev, -ENODEV, "LEDs are not defined =
in Device Tree!\n");
> > +
> > +     if (multi_leds > LP5860_MAX_LED)
> > +             return dev_err_probe(dev, -EINVAL, "Too many LEDs specifi=
ed.\n");
> > +
> > +     lp5860 =3D devm_kzalloc(dev, struct_size(lp5860, leds, multi_leds=
), GFP_KERNEL);
> > +     if (!lp5860)
> > +             return -ENOMEM;
> > +
> > +     i2c =3D devm_kzalloc(dev, sizeof(*i2c), GFP_KERNEL);
> > +     if (!i2c)
> > +             return -ENOMEM;
> > +
> > +     i2c->clients[0] =3D client;
> > +     for (page =3D 1; page < LP5860_I2C_NUM_PAGES; page++) {
>
> for (int page =3D 1; ...
>
> > +             i2c->clients[page] =3D devm_i2c_new_dummy_device(dev, cli=
ent->adapter,
> > +                                                            client->ad=
dr | page);
>
> This last part needs a comment.
>
> > +             if (IS_ERR(i2c->clients[page]))
> > +                     return dev_err_probe(dev, PTR_ERR(i2c->clients[pa=
ge]),
> > +                                          "Failed to reserve I2C regis=
ter page %u.\n", page);
> > +     }
> > +
> > +     lp5860->regmap =3D devm_regmap_init(dev, &lp5860_i2c_regmap_bus, =
i2c,
> > +                                       &lp5860_i2c_regmap_config);
> > +     if (IS_ERR(lp5860->regmap))
> > +             return dev_err_probe(dev, PTR_ERR(lp5860->regmap),
> > +                                  "Failed to initialise Regmap.\n");
> > +
> > +     lp5860->dev =3D dev;
> > +
> > +     ret =3D devm_mutex_init(dev, &lp5860->lock);
> > +     if (ret)
> > +             return ret;
> > +
> > +     i2c_set_clientdata(client, lp5860);
> > +
> > +     return lp5860_device_init(dev);
> > +}
> > +
> > +static void lp5860_i2c_remove(struct i2c_client *client)
> > +{
> > +     lp5860_device_remove(&client->dev);
> > +}
> > +
> > +static const struct of_device_id lp5860_i2c_of_match[] =3D {
> > +     { .compatible =3D "ti,lp5860" },
> > +     {}
> > +};
> > +MODULE_DEVICE_TABLE(of, lp5860_i2c_of_match);
> > +
> > +static const struct i2c_device_id lp5860_i2c_ids[] =3D {
> > +     { .name =3D "lp5860" },
> > +     {}
> > +};
> > +MODULE_DEVICE_TABLE(i2c, lp5860_i2c_ids);
> > +
> > +static struct i2c_driver lp5860_i2c_driver =3D {
> > +     .driver =3D {
> > +             .name =3D "lp5860-i2c",
> > +             .of_match_table =3D lp5860_i2c_of_match,
> > +     },
> > +     .probe =3D lp5860_i2c_probe,
> > +     .remove =3D lp5860_i2c_remove,
> > +     .id_table =3D lp5860_i2c_ids,
> > +};
> > +module_i2c_driver(lp5860_i2c_driver);
> > +
> > +MODULE_DESCRIPTION("TI LP5860 RGB LED I2C driver");
> > +MODULE_LICENSE("GPL");
> >
> > ---
> > base-commit: c016466c8c8b01af27ac66d97b64fa9c9e431a3d
> > change-id: 20261120-add-i2c-support-for-lp5860-97f38b2ebe1c
> >
> > Best regards,
> > --
> > Peter LaDow <pladow@gmail.com>
> >
> >
>
> --
> Lee Jones



--
To love for the sake of being loved is human, but to love for the sake
of loving is angelic. -- Alphonse de Lamartine.
