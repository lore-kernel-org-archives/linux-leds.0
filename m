Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796029749;
	b=nP/4/kKSKndb7qEw7pAfJQ+Rd5TEsU8EJ9aR6QYgS21tV3XoGNm/AJGDKKxjk/p1KD33
	 rOfMsr5VsEAcjpz7hGFWkSlEo6rwxhxi5sp89CsPWjUWbOaeCK5MTDvceBDYB8Zdlo0XZ
	 ar9Uz93Y7fv1+UQ7hsd9uVQW4X0JBGiv96n4ScIbvd4PwwuBpicCmlKg2I1OZNayvuzTp
	 ZcFuHIukLR3RV8OjASgcvIicXt7Fpjfh/+8/eMSicDK7OMdPHwnXGAd5PYmiicxy57foh
	 0rrbf0WLlOQuONXru9ldVpsqWmQLbSFijQI0c83+fYB0uQm0dDCn0kYDKgRNVzppQzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iQq/S4JrbdG10bwaSdDfxqleka9mzsRBAjzgSe2/Azk=;
	b=iUFeJxawLKZTdSI2Xk4r67yQtgV+mDbi0aduoeLh7MbQmGFQYPDI2FAjAcTEOrzdSaAQ
	 kov6TUgg5Qt3V9Wpp0WeWl0/Lzfr1CXPui0SG1aaJYEcawtUpptRAIEs2ygBSNTTDJ1Jl
	 H1JqxeabhftBvEVt/biyXI/j7nc1QeP71Yrz4yl89p01uzO+8USvwY9CTpd/ED2L//Jm/
	 wahgEtfrcqCLcZZMvE7LVLrTE4chom0swEpcGqVNAcPM/5NaSytOyieGOmds0bnz6xUDS
	 jlU+kGMJJOJuwB/CIvlYsLtU4upo9F9Uj9nbCTSQ+3HGXmt08r/gpX46MdTj8KKMxPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FBLXJPiS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A1E6606A329
	for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 09:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A1E6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FBLXJPiS
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386bd881d39so2837082eec.1
        for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 01:09:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796029748; cv=none;
        d=google.com; s=arc-20260327;
        b=I5mxrhtJQ7uz8BiuqOft86Lm437UJjKp7MqHPEoj448I9zzWOnFejivSoh4SXcdytw
         S6hZTqrMxp7/salhrcsC7Us8FGO4br4CoYABHoGQIxzzDSVWcMVD30zJ1du3vkQ/OGPQ
         53foag3JHLVcNy6QQn1oGK5aF7/jmWl/ndrSYQ3+j0ltbVapE2PbcRnraOTUBGdzKRkP
         rO3PRiBjqzi7Ao/Qb2vYXonzmoemybaD5njYwoW5VccosJ+c5TgmXJan+9lSC4DGvywf
         YQuVsVbBurzInMH+7uTVK1+26ka0g1ipF3ETyJaGsJIX29DgEGpUVaxLXhv0XhmPUI1j
         NGTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iQq/S4JrbdG10bwaSdDfxqleka9mzsRBAjzgSe2/Azk=;
        fh=A4Vfm4YEerfTmCiTB9NKsy2CbZa7MYSxdFV6OGVMd8E=;
        b=LPt+XUQnM8CjJSapQdLx6oZ2zk6QprZcJeGmamKCyI3Cu3dXrW9u7bKLnexpU5Qwdq
         TNcsGj9WJzSf07Bk8kja35D9Jh3V/QyBQXKMKKgqgAjNhYFO2NPPeilz8j/I6ggjz1hx
         84+p9eQ/KdT7gERFZHOCdAecvEwJvSm8AmsiMMvXpkywmxwKtM1WW3JFWg5WQPdPba75
         9CQmLQR466WCURIGZrjUX+PvR237TAajGa8i2s7f+NBpZz8QY+wzq93atjDa+u3FD+h9
         ZqfWEy9FsSmxNZaOGr8ep4nqlm9tAhwm5Y9fG1e8Y468LFuXcKh8eeS5SXFnMDOthYC3
         /CQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796029748; x=1796634548; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iQq/S4JrbdG10bwaSdDfxqleka9mzsRBAjzgSe2/Azk=;
        b=FBLXJPiSpR13sdfUUhw781syorKkUIouZWwbDDtADffTh80EZRuTZzfAGaD1qR7ElZ
         JneUpfT1MqhrreKHcuSmpoSF72K+ECcxT0s69lRHXa7rOdGIbOghDoO/1g+maRzZGBH2
         j7cUCGQKsoFimfK6RtObl1zBh6BMy1PsqH/sXbORDtekPIYROsaThBER3cOoBf9qNVlV
         cIQA7QtloWVtFNJArwgRfzfCV0ocxO3wFsO7BYm/0MrEXWdx5i/B+wbKRYV2qRhGvbKF
         +7CHFpVdiHs4m+c6Yzfw/gTMAvx036QhW6kVYCFAfR8+MqpWcLPO+/R8YFQhfTNOZ4FU
         a7Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029748; x=1796634548;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iQq/S4JrbdG10bwaSdDfxqleka9mzsRBAjzgSe2/Azk=;
        b=vZAKfmPcQ8xwcssW/7pOL4khx4v4hOnfp66XXUiUrFHNsU47Op64OToioJLHGtL1nM
         XRqBsVIF5VOJWFpFdyhqRTPkTJ3VBafv4KJDlBG5bXzL+PWQEmKGrZXULPUs69N+yMUp
         jrFXtP19riUI/OF6gviG95T9ry26sacgCMpqq8SBZc7HOknuHVCaNAPgB44PYqMnFKmF
         rP4sdLpURPfRu2InSm+kDiAtjHn4gzXQFAmb+ZlJ1+yF844grVSxYvm+Wp+7h57n+FNk
         5YrU9JqjCiv8yOrBJU4MQPIAMWhlIH2aslVOc//rOK6IDBHlwADCBIvdS/DQu0N/ktXN
         C5+g==
X-Forwarded-Encrypted: i=1; AL+hErFcqWpSXnvJ/1jTsiIx3v0DFPd9Xc5yAIIbaNeHgcKsXb8+0Dqw4v1zU5oaxulIP5iP5K3IW0As6JHy@vger.kernel.org
X-Gm-Message-State: APuU4Z9oD1RMrbxbq4WYCmu+uPZahi/jooW7Z+4sGtu17wyiqgwm2Gcq
	1nqCqAP1xP+yn2OgmNZKwUQhN+q/KbzDBfKIrkjUzDhW00EmXwWxf6yJZCQwine0OED19rIjPnW
	O4fc6V0h3pD2cozyr4KUczgHKCsHJEP8=
X-Gm-Gg: AZFdTZdMZvu5+qdd4i9q+U18nhePF+qzkMqSBJ/XurzO+Hc6ztW/a8e+XDNBsSYoitQ
	vUzE/LbRWou/KnNiDNZLgVT3xsG3rgwsS5Oti4DcPuSB5672l2KnCg8YS6L3wwvNHo5fE9L0gaW
	z8vLgCzejjiTir0y5Z8epffUkhW4EPTlj5UuBRhlUrSQYh99lvpMAER1/TiaTHZAD1wX+nzm/KR
	hzbcyu1ifrsikLE9wmEzMCgoNQoys47NuR+0bUcNsKGakrTNq92Ln7o2hi932QvEopuGfYZoqa1
	Z/S95uMuPbi2UG5MFR31F+267+9Vxol1M95TWx9QmqjSFRaMVyJBwbA+SZKvjY1ycCTp93fahlH
	Rg/WxfKa6Q5sfD8Zuis4++J1+KStokV2uAwqpGnlLKAAf0Ey1WIDjx0mky05ghYpoXYyQdJSNJA
	cmngwn0+B+L7O1BgLIzbaVnvU4yNKP2g==
X-Received: by 2002:a05:693c:42c5:b0:386:bc42:b5bd with SMTP id
 5a478bee46e88-386bc42b660mr19899121eec.25.1796029748264; Mon, 30 Nov 2026
 01:09:08 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261115085826.89641-1-clamor95@gmail.com> <20261115085826.89641-5-clamor95@gmail.com>
 <20261126114728.GG38590@joneslee-macbookpro.roam.internal>
 <CAPVz0n138PXP88++q4QXiao-7=nzade=e_jAdfKK0_xsEyPtFg@mail.gmail.com>
 <20261126124719.GJ38590@joneslee-macbookpro.roam.internal>
 <CAPVz0n1xgOqusgO23pXzZdaq0A-j0NyX2PvYPyzrzrqUfYM+3Q@mail.gmail.com> <CAPVz0n3UgNrS1vJnPhbaEFN1rPMyM1eBHHhVt8X+Vq_Lvc8p1w@mail.gmail.com>
In-Reply-To: <CAPVz0n3UgNrS1vJnPhbaEFN1rPMyM1eBHHhVt8X+Vq_Lvc8p1w@mail.gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Mon, 30 Nov 2026 11:08:57 +0200
X-Gm-Features: Aa3M54ri_oTcTvMJgqNsgzXMUc8eDl52AcCyXeZ0AoQXKhgf0CzxsWZ5nTaRJo8
Message-ID: <CAPVz0n2Rj2EKpKtFcf7o3LbSQfsUJjgNFjFCPvVYLqE3P+tsMg@mail.gmail.com>
Subject: Re: [PATCH v7 4/4] mfd: aat2870: Add support for VIN and IN-LDO power supplies
To: Lee Jones <lee@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Daniel Thompson <danielt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>, linux-leds@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
	dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D1=82, 27 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 17:0=
0 Svyatoslav Ryhel <clamor95@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> =D1=87=D1=82, 26 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 14=
:50 Svyatoslav Ryhel <clamor95@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
> >
> > =D1=87=D1=82, 26 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE =
14:47 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> > >
> > > On Thu, 26 Nov 2026, Svyatoslav Ryhel wrote:
> > >
> > > > =D1=87=D1=82, 26 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=
=BE 13:47 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> > > > >
> > > > > On Sun, 15 Nov 2026, Svyatoslav Ryhel wrote:
> > > > >
> > > > > > The AAT2870 supports a dedicated main power supply input alongs=
ide parent
> > > > > > power supply for its internal regulators.
> > > > > >
> > > > > > Add support for retrieving and managing these supply regulators
> > > > > > (vin-supply and in-ldo-supply) using the regulator framework to=
 ensure
> > > > > > proper power supply dependencies and power-up sequencing.
> > > > > >
> > > > > > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > > > > > ---
> > > > > >  drivers/mfd/aat2870-core.c            | 5 +++++
> > > > > >  drivers/regulator/aat2870-regulator.c | 1 +
> > > > >
> > > > > Is this a build dep?
> > > > >
>
> On the second look, it is a build dependency. Since prev patch
> removing platform data changes regulator macro as well. It cannot be
> applied independently.

This driver additionally needs depends on GPIOLIB_LEGACY to be dropped
on conversion. Let me know if you are ok with all current changes and
I will push update removing GPIOLIB_LEGACY.
