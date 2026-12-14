Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265505;
	b=Jk7wldPsvSwow4SPrUDINim0shDNO+dvxJqJ6CHIabX0jTNgWheiHjuw9NGB0eMfaf3v
	 kkiqN1PmwB3dKbh6WIU1xKUPZafhBiIqsYFt3TLQNq5lrsKMB5e0Lsjp3FPCgE9HDTdpT
	 sn37PWidwqcxWaPGziEVPDW/Uf7tJ5fMz4cOT8YswFZUxIJ8MiPztDr1ECWwBFJ9ELk4k
	 nLBj1iExW5R5Z4K7htUu7XmMJ0P2PiB+oZK484w1/uYKrUSie7O/rOqI/ixkm9Kw/JQgm
	 i8AUNSCeIiQ3B+T8epPKuifjkCgEFynfT1wV/fTVY5v4PESzkAqDPr8dPMGJSlQLLkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AQIjPlifSrCr3ZV1SOD6vkP6V4vrBoXIp2Q6FV89inQ=;
	b=ZAHSinVOeF+fZsKVxvARA4aGgxb1RUZ00brLXD3nJmC9X5+uADz1h2SEGqq6siOuCPi4
	 UupfG+9H1GLbdclnY6EoecM73yHR8awol36f49nTWgTU7rDjvQLHBePnaoEcbvkA9LfGM
	 wk1uO4+61x+Uqo8A+2Pt5wvmvKWr+2p/VZ+HvajXepmNzZDrsksAG+o5ZyttvdNCbPF7u
	 y5KPkcBCNKv0rcgnO9Vjg/TuNd1aD6stir8LFpiasXe5tjp6lpUy4qiA/zgVbtnxEU7Kx
	 T8SgbjCBo00rRIQRbXeQlbxWKr3X/tqCqFBV57oxs6WPtAWxnhpG9npw9pFBPMRzh6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VaNSWGtP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95430606A31D
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 16:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95430606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VaNSWGtP
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55435ba668so539917866b.0
        for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 08:25:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265503; cv=none;
        d=google.com; s=arc-20260327;
        b=J86CHwsEWcC0fyLbaW3Ypi4cGmOarU1HALgpkwg5nQ9e8o6ZgGKf3iZkP8kC9GGECg
         U4lufk5GVXdefwVHO3bFLUQuf3obfE3+7UMp7r5/l0Gm8TRfTuE3/ufMxlC74m8jzsFx
         aSLADgaNgeDJ8Jo3G4D2Q1BP9sF05EwW7h9S8xeNsOnKaTYGfMn+2qI9s958twxCCbaF
         P4f8A9HYKdM5q67PgprLlIf9zz91KDN7yTL0TVLipkocGRSTLSvUTjvJJDQDOt/mK9ZX
         oPE1GF0W2IAjznnwnIkpmoYa3zd2esFsG3or/LTA5VSfgqluzPunsASdgwa01Z+t/frT
         BrfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AQIjPlifSrCr3ZV1SOD6vkP6V4vrBoXIp2Q6FV89inQ=;
        fh=/5ibYUXo2Jg13r7x4qjzbDNn2REoLzJIrE42Oc5OFIE=;
        b=slv/a7BTWamWqyPhRa/RjqxAiWd27uSkwxJM110jtRMVmrs2tHSpwd2fD9RV0YsbCn
         EGVRSIwz4loT+UbwCAvWYuiLJLfIUoJKaH4gnSFsM8RVqUY7rrgMcsEHuy5YNf42qWxq
         KgPV4qdUcSGz8kuS6OIUIC0eB+l1S33kSZlBYCb1R9f3UQb22tcuweADd68MTN6lvu6q
         y3IGaETmy8ihOzmI0NEpZyW35lMFw+ncenW3+8BVJEzuHUoNfpjrb4u+qFrKN1Fj075X
         E0Un9qV9QXED4Hab27uPEbFfRl7WKMzA328UdwlRDUxv8tUfgcJZfw0vJfb0CCIy8jFl
         hBxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797265503; x=1797870303; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AQIjPlifSrCr3ZV1SOD6vkP6V4vrBoXIp2Q6FV89inQ=;
        b=VaNSWGtPB/UyKj6+bOFPqsjDUG6vemZTmwIh/WKO3AE8VZbz5R30Raqfa7rfqYUUQK
         6r4RpoYZsrKXiXuhm79TawP2SsfF0zp+W6MR702oU4b0JKN+gI2cvyRL7aIPcaOUX52S
         NEI1f75yoHaoXtl2+Qv/tXQzScIjEiyp8IMFRNmM8lQ4wVyCOPfGUbFYi7eCAVEF7pY1
         xSQcSF24bM7gqiU+zQI5eWEH0ujobB3wkJgCSuVXC7kXDUTlTYkNDV/pYzKuE6f3rNGT
         kLH69iePsD18aYWPFsH8Y32wrtidSBYxHrfkUn9S0WuHDT1vkEnUDBUcLrwNla40wem/
         +mQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265503; x=1797870303;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AQIjPlifSrCr3ZV1SOD6vkP6V4vrBoXIp2Q6FV89inQ=;
        b=1S9u1Ya7s1LbGbPBfuVxTz87UKwEz0LTPVCUls41dpPPH74tXnl8WuNGxy7MOtUpTu
         mBCGtZFJvk3V6hTB91eVQoPu+GGiV5i2wZQVUGRNjEtCTWtNwEHLlef8Mk9PJ6PW4Kxt
         DwBG/ORxTlENXWqyv+9C7UNLaHrFfcnA3W2kRfgBHExHZlc7hfRAoOccG6uSOUedPnG1
         0la/5xMGkHLVClVxSEogoikmUPNYG0bKYQBSB2dByG9UT5HMz9QPeeIdwx1aBisY0sSi
         N1aI1RVKxEZ/Zw2EadHv7KcVBqumO4a5EURCNit3Y7ar/nLXUL7P1QKA3SxQvHp1neN2
         Ru0A==
X-Forwarded-Encrypted: i=1; AL+hErEZBE3UGWRJUYA/N7SAHKK2j3CDuByujo30q+B1THbqhrPGVBxiGpvq0+LwDsX2Vl+BF2VVq3b4kbid@vger.kernel.org
X-Gm-Message-State: AB4q+uH0shxr1t8WFROPMLZnLdYnkn2joz5DEHh2OmiRlQf5v2SkWGiH
	3d2WJL06Koxr67GEu9H7+qhu14wG1gL+QSkChJURyrnG/tbDH21WZ5G5dNG5zTaKJ9NVI3LLGGv
	DX3HfDWRnXBgqZXcRlTGOOfQzOmpVy1PjBItN
X-Gm-Gg: AZFdTZcH/Y0NK99eU6J9MwEiPIiQ5qaW3LWaRn9NTAh8dL24kjhy37pQp+b0WMQOwZI
	t0ya8E8RZZwSlW3xdNC0oFBQJqK1BFmyqaKSjtvqhJl4NRaNG+E2kMy0LvFRiLXK6tvMMPlACbu
	ukXaTMOf+we0GwG7aSg641w1f+VLOJ2MBgyi9dyQjnt1g5MzkkB0EVshcGMN0DRrux60115gKCw
	XFSCCQ4Xl+3A+AK/C3Lh/vhPFQgioj3wT8xXb3h6jw8yT6wFehfRx9Bvisxv1AGEaRIlVvSUO1t
	kvc+2dNmlaBO9paD8woMTdgmCkB7c+/ZRzCB//mvPCWhV+eVYDqRkiWT+I32KIGg30aXEQop8cc
	ubT1IqxpVVyU1PqeCHnasvbshR8cUKj4brW6gimWdIcVY62KWRY28823RocYVHRvDXJMjn7q73S
	uHcz4jhHxevgZYiS5fdzuJveiAizInQaWnFp0Lh/CL9amPOP4X+YDNMGICLYIIgTW0UDBJEkloW
	jY=
X-Received: by 2002:a17:906:c112:b0:c51:40e:847a with SMTP id
 a640c23a62f3a-c55ed6357ccmr465807466b.0.1797265502634; Mon, 14 Dec 2026
 08:25:02 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-fix-lp5860-dotonoff-register-offset-calculation-v2-1-341a53c20e6a@gmail.com>
 <20261210101646.GC12361@kernel.org> <CAN8Q1EcPAPcQWTuau7a=J2kuR0dwGAGiywHnaN3iTgJ4=Dentg@mail.gmail.com>
 <20261214110340.GI4353@kernel.org>
In-Reply-To: <20261214110340.GI4353@kernel.org>
From: Peter LaDow <pladow@gmail.com>
Date: Mon, 14 Dec 2026 08:24:51 -0800
X-Gm-Features: Aa3M54pnscnETBkTHd74ryMWRK7DgX24KWNPODn3qvwNHQFuEvDwu_5bBF-ltRE
Message-ID: <CAN8Q1EfxT_q9x7m2b+PE2v+u3A_xkWbkTHExeMvUt=PStdDY6g@mail.gmail.com>
Subject: Re: [PATCH v2] leds: rgb: lp5860: Fix DOTONOFF register offsets
To: Lee Jones <lee@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Steffen Trumtrar <s.trumtrar@pengutronix.de>, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Ah!  Good suggestion.  Much cleaner and all fit on one line:

        unsigned int line, bit, offset, mask;

        line =3D dot / LP5860_MAX_LED_CONSTANT;
        bit  =3D (line * LP5860_BITS_PER_LINE) + (dot % LP5860_BITS_PER_LIN=
E);
        offset =3D bit / BITS_PER_BYTE;
        offset =3D BIT(bit % BITS_PER_BYTE);

I need to test it on my hardware and I'll submit an updated patch.

Thank you for the help.

On Mon, Dec 14, 2026 at 3:03=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> On Sun, 13 Dec 2026, Peter LaDow wrote:
>
> > I'm happy to clean things up.  Just quick question on making things cle=
aner.
> >
> > Perhaps move DIV_ROUND_UP into it's own macro?  Something like:
> >
> > #define LP5860_REGS_PER_LINE DIV_ROUND_UP( LP5860_MAX_LED_CONSTANT,
> > LP5860_MAX_DOT_ONOFF_GROUP_NUM)
> >
> > Then the code becomes:
> >
> > +     unsigned int line =3D dot / LP5860_MAX_LED_CONSTANT;
> > +     unsigned int channel =3D dot % LP5860_MAX_LED_CONSTANT;
> > +     unsigned int offset =3D line * LP5860_REGS_PER_LINE +
> > +                           channel / LP5860_MAX_DOT_ONOFF_GROUP_NUM;
> > +     unsigned int mask =3D BIT(channel % LP5860_MAX_DOT_ONOFF_GROUP_NU=
M);
> >
> > Or perhaps push all this calculation into a local function to
> > calculate the offset and mask?  But I don't think that makes it any
> > easier to read.
> >
> > I tried to stay in the lanes already defined with the existing macros.
> > Alternatively, I could rework the macros and get something like:
> >
> > #define LP5860_BITS_PER_LINE 24
> >
> >         unsigned int line =3D dot / LP5860_MAX_LED_CONSTANT;
> >         unsigned int bit  =3D line * LP5860_BITS_PER_LINE +
> >                             dot % LP5860_BITS_PER_LINE;
> >         unsigned int offset =3D bit / BITS_PER_BYTE;
> >         unsigned int mask =3D BIT(bit % BITS_PER_BYTE);
> >
> > Is this the cleaner?
>
> A little.  What about?
>
>         unsigned int line, bit, offset, mask;
>
>         line =3D dot / LP5860_MAX_LED_CONSTANT;
>         bit  =3D line * LP5860_BITS_PER_LINE + dot % LP5860_BITS_PER_LINE=
;
>         offset =3D bit / BITS_PER_BYTE;
>         mask =3D BIT(bit % BITS_PER_BYTE);
>
> The bit part should have brackets too for human clarity.
>
> --
> Lee Jones



--=20
To love for the sake of being loved is human, but to love for the sake
of loving is angelic. -- Alphonse de Lamartine.
