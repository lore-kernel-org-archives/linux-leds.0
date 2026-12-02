Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796234863;
	b=Uc8HFi3cDct7cmtBi7jQsx7UG2KHMQMghf2AIEbnsiXrpB5aS9/mcaCipKFLOajnPPeJ
	 R7hEn6uq6WrF6v4gpvTPvLtVI9fgO4KWqT62xTbyxjZzhDKGuLn30i53VtdEewkQhrGAs
	 CbLvc50j+9CBBIyh3CGwyi1Ia463m5HcHhhZzHykS0SW+a3Pa+ncIImjoGCXnwe2L28wY
	 8wbyNDlvGkBUHHwXQrKv/ggIhWso9XAGNZQSGUjawnbViUBVIe4YGZ2QX0f2xjd5IJ0Lo
	 vaHldqC30weIynoE/1Iia4ih5zX+8+jNbIzfm/6+TVSookewI1Nbjh/egTE0WeF2/EA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QVslJpLZva28iWjxK0IdLDZCzCOEKpJikU189i2tO5w=;
	b=4UOr4O4jK/+0wHhWr7dxroUy8nD7IzHnOnse9qXpRQ7LWJPFejk+ebJteuC49/WoyI3C
	 ul73Ti/2L4cZ4OJ/djQWZQsKZem2drtH9otCP++u/RvltkKpvKuITwNCnNyk2+HmaHPfx
	 l2Cvdid7lo5X+j9cqInEzvflsMf85MEeOd2TV3Cos0laYDPsTD4tmvfF44LcecibG1j2x
	 J4b8DRt2EnDrmPQJqRRaHLYhO/v6/2rZTl66VGR6V3i7tKWPyQvbyt6hevCJIrc+RUlsa
	 EwSfWAbhwL+RO8esHcHH3+4z3RUtAGYhERSIInoNLQ/M9d9YV2YIwbCNHkCKaQnLCJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=meCaSVDh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09030606A683
	for <linux-leds@vger.kernel.org>; Wed,  2 Dec 2026 18:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09030606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=meCaSVDh
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4efdc8c20so81254327b3.1
        for <linux-leds@vger.kernel.org>; Wed, 02 Dec 2026 10:07:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796234861; cv=none;
        d=google.com; s=arc-20260327;
        b=X0ihsfUdhi3+UWQS2A0llywQmhtr0t9g++CRO6JJy1cdZmmMF9g/NCRIpM/LnXpkyf
         EKLT2hStIL5olxfk9rs7/Otb5Wav1hmv3yZhYKB0BtvL1/OFj8vQRIGI3pe6jYGmG9a1
         4wDAGTl/9Skerlt/DTIojLOcGR8ewO885gdVdlektJrJ7X1CmPkC7+I6p0fsaQY2eWtC
         dvLZQ7oKF8P41k8His4Hvahp/frFvkYHRD50VIWcXeeN3gXKj2n99LjhgQeBCMINB6yK
         /i7waGRvxD7ZydqFHrFsl87JXQ6n5HNJEUcO8YL5LNmfj0cOk8yyAg3st/aQy4I6aHz+
         YU4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QVslJpLZva28iWjxK0IdLDZCzCOEKpJikU189i2tO5w=;
        fh=w5BP+gKcb5Co0BHiFvQUgFtDD4O80WBAtlA/H0MGjzE=;
        b=lcVnQ9WydyH8gv2v9Wc67uRvr8mTXZhXURT62wIKuNtmdmnf0A2m7cAcNczPWewYjt
         zfQfpXrogsiSC0IeCyjhjxHoP723r2TMAIHWuCWvPPUQ6Vyqy2yJg9uIe5uiJKMfEcsb
         /2EI/UFnzcBV111Kmgxbq/eDT4/vlQ1BfkYu5yo8l7Zb85ZN9Zit/DCWau0NxW1ffkIB
         r49vs791zpBkVk+pWfck6u/cVDo1A84ufx8s1qMi9QcR6RJlzi75ZVnGKuKYx0V7B8Zs
         ShjP6AJZXfdYDeonUY2LeWIUJa7KJjyO6o59vEZDCNSkK9I1vD2eGYRxh4gwDwi7IOuG
         anaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234861; x=1796839661; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QVslJpLZva28iWjxK0IdLDZCzCOEKpJikU189i2tO5w=;
        b=meCaSVDhXD64c9B5ZfZWjMcJs9BhDQjEulIbPYUI3f5L0ivIQTfnJzMYcIb5qRDdgs
         r5/c/yeLFm3Z+bUSqQINtQm67LV6iji+pC/q02g0NNYHry8nw+0zBUVfZUF8rcqCZsCi
         w4OhTXgTVapPMpebP7/mZe671hu6IeEwtnbOuxgi/cy4TwST4oYPbDfjIOi2onlUSKDV
         mpnJOOwAo7uBUVmqbDS38hcUNz56qNixyHL//2CN2NskC7aZhQT/a8vZj/tcHfcxpzgq
         4eVkeI9ThUfjCSymWfjMTb4uw3JcCTLEzIs4Rh7tJmtcq7VRDwrOLOKjZNmVHL5kTRM0
         LHKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234861; x=1796839661;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QVslJpLZva28iWjxK0IdLDZCzCOEKpJikU189i2tO5w=;
        b=Jcdl7dBJpqH8eBHckg8IiJUIfd9doSATKxMvGQuHvW82EjY/XT9sAk9J/Mv/8NrNsw
         vYAwysXXWozNcDFk1WndlSfB6QFvwb4VrWUTfvNlf8qf+a91mlcWMMFRCw1FByfEgI5s
         71Mgfy268Tb1BW+SEaaAg6sHD6yFA247fq//2DfMBL3/LQ2GPyDtU3ctLkxin8IUFWLe
         +i2BqTwW9+4MTsoYOfUWGFke4IDruKMzzxnY742/Dfy7+J9+xIdrR3tKrV7/Kh+fJ51T
         XRUEdKq2zR+1lAQALn11wk8oG6WkcD61HPDvtlI8HbL8bangLKFIwsXQ6KRywgJrStzf
         Pdpw==
X-Forwarded-Encrypted: i=1; AL+hErEVS6fUdJlniALmd9wjO4BpARb4127VYa6h/IUsmq/m1Doyi43PU6yvSEflErpleASN8ZWKHITTz/gd@vger.kernel.org
X-Gm-Message-State: APuU4Z8n4XOji24NhBrV5F1StyCAvkrK80Uf0Yrs2ci3LuCfQa18ocSn
	/RGxg1qtbtgImFlvWRn1DN7paDl+KSAQSGUVZYcpXTK/kqEBuechUVYnZ4LI2dKRzMEp6VubDg8
	qNLdwamL2rbSFDcmZXQayGfiJ6YNWPQpYZ1Ds
X-Gm-Gg: AZFdTZdoh5HbbtPAH37Pcrl5ct/01O9p+pAnFnOiF6pIZPl7ii9E/i5bxbOp1Uvz0qO
	YtxXCwlwfZWtZvnLv/SjVvZECwxLbS9g8/UfeLuthAvuvyNCXIIrvUfqBueycTYU2WOzODby29q
	/27Aud+6i0FGxDlYHYpXVKRiqxHRxMl21LtZXbujGNmsThTiVB7ZsD9Rqvv6PqR5gftVkeoHQFk
	iWrpnTykhihUFDRzY2x3oNgZB9xWjvOAu1VQTLLLBC62e/VIwp3YlgHkckGApRcrEy+JFmXx4WN
	8yX0jqkwEyLSPOdxGsbOnxbuLzOI8p/HYtiqBF/QBWJ93nPi9Ln1BqWwGx5MQd4r2ARCNBILOSc
	qR+JpN2vVQibxWb3547BneFOJVXRmh1ZCS6ayKQ==
X-Received: by 2002:a05:690c:f0d:b0:8b4:ca74:6f6b with SMTP id
 00721157ae682-8b5204ab28dmr173919367b3.36.1796234861023; Wed, 02 Dec 2026
 10:07:41 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125134013.2692510-1-congnt264@gmail.com> <20261202162158.GJ43081@kernel.org>
In-Reply-To: <20261202162158.GJ43081@kernel.org>
From: =?UTF-8?B?Tmd1eeG7hW4gQ8O0bmc=?= <congnt264@gmail.com>
Date: Thu, 3 Dec 2026 01:07:29 +0700
X-Gm-Features: Aa3M54ql2XiVa18Tr5Ex1IRMSVEuNMozWhmKjoNiQRO6vLmp1H-vi74uHI953fk
Message-ID: <CAJpJ=GuJiOSNL0xrhuYMDnWygdX882g3bvHarZf6ApiN6c0RCg@mail.gmail.com>
Subject: Re: [PATCH] leds: sgm3140: Put the child node reference on success
To: Lee Jones <lee@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>, Luca Weiss <luca@lucaweiss.eu>, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:22=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> On Wed, 25 Nov 2026, Cong Nguyen wrote:
>
> > sgm3140_probe() gets the LED child node with device_get_next_child_node=
(),
> > which returns it with its reference count raised. The error path puts t=
he
> > reference, but a successful probe returns before reaching that code, so=
 the
> > reference is never dropped. The v4l2 flash sub-device takes its own
> > reference on the node, and the LED class device only stores the pointer=
,
> > so nothing else needs the probe's reference after probe returns.
> >
> > Put the reference before returning success.
> >
> > Fixes: cef8ec8cbd21 ("leds: add sgm3140 driver")
> > Signed-off-by: Cong Nguyen <congnt264@gmail.com>
> > ---
> >  drivers/leds/flash/leds-sgm3140.c | 3 ++-
> >  1 file changed, 2 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/leds/flash/leds-sgm3140.c b/drivers/leds/flash/led=
s-sgm3140.c
> > index 107d02c3137f..5bc21b192d74 100644
> > --- a/drivers/leds/flash/leds-sgm3140.c
> > +++ b/drivers/leds/flash/leds-sgm3140.c
> > @@ -273,7 +273,8 @@ static int sgm3140_probe(struct platform_device *pd=
ev)
> >               goto err;
> >       }
> >
> > -     return ret;
> > +     fwnode_handle_put(child_node);
> > +     return 0;
> >
> >  err:
> >       fwnode_handle_put(child_node);
>
> Why not simply:
>
> -       return ret;
> -
>  err:
>         fwnode_handle_put(child_node);
>         return ret;
>
> --
> Lee Jones

Hi Lee,

That is what v3 does. It drops "return ret;" and the redundant goto,
so success falls
through to the common err: label that puts the node once:
https://lore.kernel.org/r/20261127071831.136694-1-congnt264@gmail.com

Please take v3 instead of this version.

Thanks,
Cong
