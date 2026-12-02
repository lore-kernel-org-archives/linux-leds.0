Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230236;
	b=ZmrNOZUuk7VN6TU0POuvKc86RiNJuT76YIqE0HsEEd4IRx+fVU6IuVkYfOtNJzE0il34
	 +Br/Sf6f0xbEOcfR5QU8/FuTVLfpJXBJowXsLWaTMPmPhbjG0CkKOFuRP6nSFGLgKda81
	 6XoL96g2MlA7d57RuwW4eAGD5Ooy+dV7ClUOS7Clx4+TwxRxi/GbKhpwK9I6326lYOC5o
	 qwZY6KM+JG6wfEYD4kQhpb0HPM04Xbciay3MLrRswXwV44J8guAiAi7MA6GTWuxDVG3jW
	 yVeo6o5VbD3/5Xg4dBfKBboBDCX85d7GUjcX0zysEm8WfcBLqzjwCNtH3ouCLbbIMvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IcgG5v4KgAlFbSpSvK1XtFvFupH0WwBc3zAI7w/XWKQ=;
	b=ofUBScczX6lz+MVDewJ+h7IevggRamJj6HBrpVOvInog3NEusr5B3DECQL7Rb0ejaGXW
	 dQDjm1STGLhlng5H5P+CRyarqIIAEv6NXp2G0a0FhzD4yuRmyxvnPicljI4GXZm+VKvo6
	 ebsMNU7MGR1ifPynA3TLTBMvB+Z9k92ky8rD2MX3qn5sEcaO4jnwiZ7sh68VBmlNFXlru
	 QnsenrFitxm5Mv7MnkDSC7RWltb7G9yyuXWue+yWEPkdlNL+mmxrJVXuFFKqLHV3uSiSH
	 9AzXlylC1ZA5gF8JflEh72Tr/l/hUlPR6FRtkW5pdWDPvGNo/4KAA+9sX8Pippr9hNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5u9m7EZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83246606A329
	for <linux-leds@vger.kernel.org>; Wed,  2 Dec 2026 16:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83246606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5u9m7EZ
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386b8f2f671so8215835eec.1
        for <linux-leds@vger.kernel.org>; Wed, 02 Dec 2026 08:50:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796230235; cv=none;
        d=google.com; s=arc-20260327;
        b=ktRlbH5xa+DanYOI39kOZ5ly1Ls8ojyCoPpcp1CZcv/F1tIm5emb11QLwarbfteLgC
         Y+1rRCgiw0SMnSAg97L0ey0N4vAm9CNZZ6R+yR3Aely3ZHiQ2YXkKId/oJPs7n6WUQ2A
         VJRbszuJt/XvK7Ey+tIWcBRIk3U48WsaaAYtcctY97QJ5x2/NR7h3vibmU5PJkunfYoe
         hU0GyJDbz1KofNdgJGKveJgp//1lcfuspmmfELCIqHA/Nv9bN1d0DphvaFlWRPhjzJHJ
         qFmjFYDCvQz0/p1Paq5Pl37LScIfFXr7x/WiLCxlJP2ulZWgZ6zebvakvTB343pmDmI6
         f/sA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IcgG5v4KgAlFbSpSvK1XtFvFupH0WwBc3zAI7w/XWKQ=;
        fh=40o08m7m0a3WwictsBIDkJ/K5823g1M+D23oDE5dKqM=;
        b=bUNFj5M6aeooP6RVQ48T6wN8JGpDEKWkhFb02CpizAjmI0HobCfdy+9QajvVQBcvS8
         DYpghNjLqXbn/326oDdfoK8+z5BM/O4zJObKRV7/mXakEapo8XVFUvVXvjbYZw8Mhdgw
         TuBbbJr+8XmkQLuE7yvcjHwsLFik++dI8vN8PGjsSnbEmhQiyfQzhl5nt7N+g+9sP/6H
         ONGxtzdbIxFQAJjAi9TiLUMHGL1syp/7xu+nJuPfjHP9OR+b9/q0DOAcaWVNh6AT1KcF
         pIVkK8mPdGInTUGV0NE9N3Hec7NraGPD0xuCZJTbwRmOEZ5eAokuDhQWzeu9/iHg6WV+
         Cw0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796230235; x=1796835035; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IcgG5v4KgAlFbSpSvK1XtFvFupH0WwBc3zAI7w/XWKQ=;
        b=l5u9m7EZaX7x2nEJRv1VsjuBW/fzvlAJh+JnRGZ4RJ2LY0bCBgTHDs22fH4KAc/MeS
         LCXe87O5omnjYNnMfNOh4BaqjjiCHDZ6QUAC9C5gYQI1rWMlaygdVIUoAIgLzY0T7aiP
         xc1cDi3AUgYvLLOAp7oU720uHb5ShmBBH/oWd0Zbk9e+X+ZICWtSEPYLDMRQGSSqC7dp
         nOsGA5nz4TbuKhiqnl3Z+kxiTn820R4JriE10PSoae3AkBrl1ZaNan2q1eFOF4XEDvoQ
         vBj3vWUOr0cheioEGY3C0X9/GY3He9Be/xs9aFwSXtMEhQfEsqhJ+aNgeDr/mNrx0pc/
         +UoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230235; x=1796835035;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IcgG5v4KgAlFbSpSvK1XtFvFupH0WwBc3zAI7w/XWKQ=;
        b=doqeM9qtgFZCeRAdylaIy4zszGyeV1ma3sLi2iMMlix/8Rgj4BApQjz4Oxqns+Bgnx
         pWPFjaF6kGOQlzoXsK3OGk5nDP4rFx2r2qAvo0EVBh8qa8k5RH1KSU6bZfqxRqpqTnqi
         9QfuCF1QvJdaFLsAITW8sHEoZfF8LLHWeV8qmJaZvXlhhmLMhDBmRW9yG1Sy/CL7jA8H
         qorLAnLCGHYSEgMePtHpjdjHXyvB0SY2NP055X+77STaI+2+HtqhYR03ppqm/3hQB4mz
         jp2lTPE/vJjsz3JYvM96pEzpLdYAuChQzdiCgD4GTZsgu2tJXzwUUr9gH2c2qTGIqS2Q
         FLoQ==
X-Forwarded-Encrypted: i=1; AL+hErHHgEmW7VlJxpoeM8PCTclIPzzIVQW7/6sGH0GHWKU5BdRTBHM8l3dQYPH83GWzunb+o5kaXToxOUDw@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZIPaM2VaaBAcXS5XiNRKIu8cu9e85IQYWpQAkqeDuKJiYIHs5
	5wsrhXOC/K5C+SsvFvkWWupvWFIFE7karSUVAB0vrO6maFbJhg7BfTnP6oUMyA3rHnMkD13Uzmr
	aepVQIyg8/5Gpiu30s6AOHl1Nw28jFNI=
X-Gm-Gg: AZFdTZdAiJnZbOiD00kKyHHcO3G01CuN0QBqoi8n8ikr42wzryzorDXKsEe8PDolAxL
	wrDXhXJXrCurbPLeU4xmQnDAdakQFEjCeTGHIBlRJUGFMgd7byNHK7ab/NIA8zvDe6jHgYAArqw
	qmmP/gkP1VT9CwMePvNB8/PelGGSmMgY7++HjZ50nJv+IIEQXcZszTQ4ba0sYlAj626UKtTPSk8
	zHQjiTGyH2wopkfDvid5TelOrs3Na5Yx6NLRwhjslOmmZBmDCGAcmgiyQ7h1jVRL982EPb0sSCt
	77dvWBJNyaSimymlaZXnZqewoXkoC2PPYVkfsK7k/5OYNLLINz36j43ZWXjtiZ3GYCF6fBjtGnn
	pBQDV2tX4wCoH+57onLsTHnSr2SwQmM57w1Kr0KFIvokuWKZnTawplBqoviHkURiPmZnJL6NNTC
	sx+zRQCYSDxDpUtcWRxs8/6rgf8bn1sbN42T24/wIFPdBh0TFirJg=
X-Received: by 2002:a05:7301:6408:b0:383:1bfc:f1c0 with SMTP id
 5a478bee46e88-38570f27a56mr38022341eec.32.1796230235411; Wed, 02 Dec 2026
 08:50:35 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261115090520.102216-1-clamor95@gmail.com> <20261115090520.102216-2-clamor95@gmail.com>
 <0670d537-0f9a-43dd-9d48-90272f04f1e2@sirena.org.uk> <20261126122936.GH38590@joneslee-macbookpro.roam.internal>
 <c0bc9e91-fe8d-4c0c-a6c0-f7c8d4d086a9@sirena.org.uk> <CAPVz0n3tpcEteSfU+51_FeJaYYMwz522h968nWHSw2gz6+336g@mail.gmail.com>
 <20261202161150.GH43081@kernel.org>
In-Reply-To: <20261202161150.GH43081@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 2 Dec 2026 18:50:24 +0200
X-Gm-Features: Aa3M54rWs7Cg8xQ9D6ZbkhsJfQDDY5emvCueqMX5YKSSjkoeq3-0E5nbN5mTltU
Message-ID: <CAPVz0n3k=N4aZGQdQXU+Y=WYAJ4Gu4-saLVQ2EF72TCWN2eJmw@mail.gmail.com>
Subject: Re: [PATCH v6 1/3] regulator: dt-bindings: maxim,max8907: Document
 LED support
To: Lee Jones <lee@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-leds@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:11=
 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Thu, 26 Nov 2026, Svyatoslav Ryhel wrote:
>
> > =D1=87=D1=82, 26 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE =
15:24 Mark Brown <broonie@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> > >
> > > On Thu, Nov 26, 2026 at 12:29:36PM +0000, Lee Jones wrote:
> > > > On Sun, 15 Nov 2026, Mark Brown wrote:
> > > >
> > > > > On Sun, Nov 15, 2026 at 11:05:18AM +0200, Svyatoslav Ryhel wrote:
> > > > > > The Maxim MAX8907 PMIC supports a single LED; document it.
> > > > >
> > > > > Acked-by: Mark Brown <broonie@kernel.org>
> > > >
> > > > You should just apply this, I think.
> > >
> > > Well, it doesn't apply so...  :/
> >
> > Obviously, Lee did not pick up
> > https://lore.kernel.org/lkml/20261123150224.199601-1-clamor95@gmail.com=
/
>
> No, it's still in my review queue.
>
> Why are you sending patches based on other sets which haven't been merged=
 yet?
>

Because I don't have all the time of the Universe to wait till you
check and return previous patchset. I am not hurrying you nor asking
to accelerate, but mainlining of asus-ec for example took 10 month.

I have clearly state that this series depends on
https://lore.kernel.org/lkml/20261123150224.199601-1-clamor95@gmail.com/
in the series description.

All patches in this series and in ADC series for max8907 are built in
a way that ADC and LEDs drivers can be applied independently, others
should go via mfd. But you asked to apply schema separately hence all
this discussion popped up.

> Let's put this one on hold then.
>
> --
> Lee Jones
