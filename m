Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796460418;
	b=3ZtHZ+TlmePBGiNE5hJPAYWLdIZMQrufgx+6nhKDx+266u6xGGF9kWDNkXiWHCADrKtI
	 oonodtpF/4w+VXa4dvkUajNrHWl5IA3kgFZdEbg5gf2U145yVqrYtng89oo9ejnNiPep1
	 rblj/hi3PwLgRQ9aD5Y7GMWhukNLZhjGbbZULUx1H+G2Nsv7WOX/ahED5oTLk37yvFwEg
	 9K+dkQWmRQGqByLfAaDesarHcLQciiBikBUNhEEHVebRP9toGrJaikKSCWp8xLTIICpYG
	 cnKVM7KzV3Kx3WF5VsHGzM72oJ8xevzYtkkEhcCbh9nJlih/8I/gZzWko7HPhY8Yr+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=iH6YIDDnzApt8w4uVlrwzkAlPJJiFIFoiehM4jJUX5o=;
	b=HngcRrFfPbLqyTDtfsUGcxiue0Zve3GlwB8+tu/Y+GNaZYMqYNwVI4T1kU4DLWxDyx2i
	 xhbZjzCRaG4tP8vSwavKxneMhg4ma/2kuMXuWM69kadw7Ixvd1Eao+ZVaBzoEU6AmGEBd
	 LLMidAKMDMhrp4rbD5ocPVrDCigjs6xdCOpuJ/WFNrGZb+LOTwnWDdKq4Nwkr2MycCGgF
	 eFIeSengi571fma/+JOQJy6DXXkk92FgkOy+1qjoMqozh7CjAs3M9Fe9br0UeKtOR+wSS
	 0xuxPFbcZ++h0SM3su9iBNJS20sRhLdc7qDrGExXelWZ5qjWxKZTdnYrdkJPodZTDBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tISfbd1p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32DC7606A32F
	for <linux-leds@vger.kernel.org>; Sat,  5 Dec 2026 08:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32DC7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tISfbd1p
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386c71feeeaso2208174eec.0
        for <linux-leds@vger.kernel.org>; Sat, 05 Dec 2026 00:46:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796460417; cv=none;
        d=google.com; s=arc-20260327;
        b=Mbnp0jimM05kRn3lkFu9tmK8E0sG78sFv8UlArNFV/1XWHM/8RcJDO0Ne20XcVpvJg
         OKA2PWnTu72n7mNmJ2fKU6snw+vf5WdGJ4PWf8h79IWw/FWXRVyEBzbSbv+zLmuHnwnK
         UNdrnB+3VrzhXn0uw+Fyvxoe0ZjWs/mogeKkv0GNq3AJ8iBRguhi9ksUH0za54Udvz8E
         /eQAD9S/uQCxrCvRg6N0GcsFnb09s/DChBMmHrXX6UXqpknJYiqrJya1PtAmQy1G5Vt4
         LBcbYk80J9nJGfH6+sRllbEu/ote3jIA79mTUaAvEtXvIj17cE879dxwO7qVzHoW7IYy
         baUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iH6YIDDnzApt8w4uVlrwzkAlPJJiFIFoiehM4jJUX5o=;
        fh=aCyySzjA33WI2/rUnIcJjuor8GjgoohFQFoHv8I7yU8=;
        b=Y+lwqN4qAFGKPut0YRXvBRSi06OIl7rtGVEmDHeiVeKjDKRwrMzN+RTeXgaR4IAfPC
         IK44VWjlTNgzDnq9/RRl1U1xZzXFZWZ6qVBjj00T0R27qJz1oUGbcr7No5YbrNLJLfFb
         GAzWav57d8eDDfqtn097JNHNWCTOc00oC07HFfZ+EsOpvMO6oUJWamvHitTcKYeXI99B
         Rk0Ck/Fy6IJ8aVbm6aVVT3TkBM/myzYMG61v+WjpIFcvsvES9kPzqFkA8B8h016wJPMQ
         xtvCSp4MdmPhI7OBfvxs+Z/CS5u8WtkDlZUUHG5axeLQpQX3iHqpg4ayk/c9Qe+kqA0/
         nfLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460417; x=1797065217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iH6YIDDnzApt8w4uVlrwzkAlPJJiFIFoiehM4jJUX5o=;
        b=tISfbd1pYmSjHSNn798vcoPZyyrpGkxgoeVP7xicjJht+4R2B7wvWOdme+zjvt5GRo
         NopM6GzaDQ4ssUyhW4P8A3GwqWoPvqzWE6IhwXSKA/EpfC2d05lUPb/m/840/KxzouKa
         0cU76mgmEprlBDy2MG9uNOivy8qryt1N5JNtfwhVn/PXOWISpkrtF9h80nCSMEJuutcW
         tTQXVJIM0/FWao3k3Cr4PlLTrolvJMDfhiEeQA8OqxWoZfT8AHhHYiLTX9iSZ7XwNlEc
         pCSykeZUCGWqr2gkr65Qk/0rwDhvGit4ZvB2bH7/h0/zBrILrgnSLh4VxU/XUzwbTHsS
         k3gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460417; x=1797065217;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iH6YIDDnzApt8w4uVlrwzkAlPJJiFIFoiehM4jJUX5o=;
        b=z6s4ebegwK2zRef9TaRl+en+AsrfXg6jROVYFIcKzhayPBLC1UviqhaybkTLVKd1tO
         itIAq8H0EI8jRY0v/hh2idQPnVngMn0K5xEStBWIrDS39Q0mi69T6JjDiwJBxkYmf/pK
         x8O5zeu/G3kEvOCSixOePjMgOgHP98/WAH7RXETaCORaTWUq1pnwOIkeg4USWiPPfovH
         xR+ZMyXPcLvC3PYBmWKBDG2k+Q359fW0RQxgEujRrWzZMpaPuz875EDnuE/mTXtMVk1D
         BVXjpY5EOhfJVPHJm5F//b35d5hX5xWeBUjSb0VQ3qbi1ggnUfSBAPxFHEO5Rqun2kZG
         1jIA==
X-Gm-Message-State: AB4q+uH9PINLZIekmFqaCVEkvbdMs4wcw4kEVxVzENJfb9i/pX1c9r/B
	LqHhxmNtFC3JYVdvlxfHgS0VUWtVUkXfu215oLgfIuv33AFf2luPRAC0bwNpP7hDiAz1fdTk4D8
	FaPFag+YYr6KFkaBh9H3jvh7qWGFcZub8gZyL
X-Gm-Gg: AZFdTZd9ejwDmW3SbZ6Y0YJuVc9nlhuS5VJCxzInxRFng5+NMsXpXUSkNxcIuy/ISct
	hrwPA6i725VsD2xIjMEwG6s8CB1nkHAnDEEKpmLEtX70tHzVd1Il1CGtEawtFL1D4Ibz0eyUfMI
	pSVoZVSfk5NHsF7LIjE+3xkbMiMz5GMVooYXxTkrvlTGitKwi4qu2DPSrgIJIX0Q9S0UUsQG7mX
	Zx7T7ucArXqZ7+2xIMMgg57iLoDbnbvU7n8B0g2cbs2KxPtFpR7faK1Pqvq53H+/7jPYPEAIq3r
	F1sDD7KBMkKORm2Yhgfj54fC5s8w455eP6BCuUrMXnmxlkKJu4NKAjNP+JbLqgBMuOkrNTptue5
	TZ/NM4/u7xwt8lErjB5kdfLm/UJwqIk/TmZyqtJTVO9fFNmiV/IDdrMj+RSKbKEpRHSYsRy3yAj
	nqHGoif8VnYfWBT8QXwnK6l/Wr85kZvSteesb6SBc7bUf2PCViCe0=
X-Received: by 2002:a05:693c:831a:b0:383:b90a:3535 with SMTP id
 5a478bee46e88-387521b3227mr4437025eec.24.1796460417211; Sat, 05 Dec 2026
 00:46:57 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204060605.20688-1-clamor95@gmail.com> <20261204060605.20688-4-clamor95@gmail.com>
 <sashiko-outbox-249210@kernel.org>
In-Reply-To: <sashiko-outbox-249210@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sat, 5 Dec 2026 10:46:45 +0200
X-Gm-Features: Aa3M54pvENreVrBrLdkaycmcU5BJIPRyPRb8HVSM8shBuZ4ITC6qaSkgErojhfw
Message-ID: <CAPVz0n38607froq2HMBi_A8zzbyeviU4dbAp8eKy7szX_Fhahg@mail.gmail.com>
Subject: Re: [PATCH v8 3/4] mfd: aat2870: Convert to use OF bindings
To: lee@kernel.org
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D1=82, 4 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 08:26=
 <sashiko-bot@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mfd: aat2870: unchecked NULL of_node in aat2870_i2c_probe()
> - [Low] mfd: aat2870: unused MFD_CORE select and missing OF Kconfig
>   dependency
> --
>
> commit 8eae6697bf7acb1c55037a0723f2cae6756c9ef2
> Author: Svyatoslav Ryhel <clamor95@gmail.com>
>
> mfd: aat2870: Convert to use OF bindings
>
> This commit converts the AAT2870 MFD core, regulator, and backlight drive=
rs
> to use Device Tree bindings and gpiod helpers, removing platform data
> support and the MFD cell registration table.
>
> > diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
> > index c7ff8997beb15..889155282b82f 100644
> > --- a/drivers/mfd/Kconfig
> > +++ b/drivers/mfd/Kconfig
> > @@ -130,7 +130,6 @@ config MFD_AAT2870_CORE
> >       select MFD_CORE
> >       depends on I2C=3Dy
> >       depends on GPIOLIB || COMPILE_TEST
> > -     depends on GPIOLIB_LEGACY
> >       help
> >         If you say yes here you get support for the AAT2870.
> >         This driver provides common support for accessing the device,
>
> [Severity: Low]
> Should MFD_AAT2870_CORE drop select MFD_CORE and add a dependency on OF
> (or OF || COMPILE_TEST)?
>
> The driver no longer uses the MFD core API after switching to
> devm_of_platform_populate().  Without CONFIG_OF_ADDRESS,
> devm_of_platform_populate() compiles to a stub that unconditionally
> returns -ENODEV, causing aat2870_i2c_probe() to always fail.
>
> > diff --git a/drivers/mfd/aat2870-core.c b/drivers/mfd/aat2870-core.c
> > index 5d43fd1da96e9..f5409dd91efb3 100644
> > --- a/drivers/mfd/aat2870-core.c
> > +++ b/drivers/mfd/aat2870-core.c
>
> [ ... ]
>
> > @@ -347,60 +307,27 @@ static int aat2870_i2c_probe(struct i2c_client *c=
lient)
>
> [ ... ]
>
> > +     ret =3D devm_of_platform_populate(&client->dev);
> > +     if (ret) {
> > +             gpiod_set_value_cansleep(aat2870->en_pin, 0);
> > +             return dev_err_probe(&client->dev, ret, "Failed to popula=
te cells\n");
> >       }
>
> [Severity: Medium]
> Can this populate the root Device Tree node and leak child devices if
> client->dev.of_node is NULL?
>
> Because aat2870_i2c_driver retains .id_table, an I2C client can still bin=
d
> without a Device Tree node (for example via sysfs new_device).  When root
> is NULL, of_platform_populate() falls back to of_find_node_by_path("/")
> and populates top-level DT nodes under &client->dev.
>
> On unbind, of_platform_depopulate() skips cleanup when parent->of_node is
> NULL, leaking any devices populated during probe.  Dropping .id_table or
> returning an error when client->dev.of_node is NULL would prevent this.
>

Should I drop .id_table? Since this driver was set for removal due to
lack of in-kernel users I see no benefit in keeping .id_table. The new
device using this driver (LG Optimus 2X P990) I am going to upstream
relies on device tree.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204060605.20=
688-1-clamor95@gmail.com?part=3D3
