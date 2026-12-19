Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797676095;
	b=KbP/rwGg8KMqKubht6T8DypkRQmQLOZ/y1SAPmztUvEYX7Pdu4gd+iMkdyf45SuAQU9e
	 1Kgo9i5bx9Da9D5QNz4wWPweBzTqTkC3bNu1ve1OPNrlnXEbVuE+qqMTyGwESUm5Yn4d1
	 7V0WMlWYh8+WuasG2/mV2hzD6azhrPVi3zOibcu7UDLRyglsEAT1o7nUkQIJQ8Ji0+bQS
	 dxBu/Pg6nM+gaUerFDaE+j7b5lz+S76kQ850a9MVhQdcSZNEj73DDypqrNCQJ3xWeDGLb
	 m09JJoDA9163M1eiS3FyrTaeiuB6gP3CJ0R/XbNDTPB3QO3gfLvqZtlwgmUYDJmVqyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=yZ3z4mOATMz9nrCEzYo/3MfwVAg4l8hywlZUttR6SFQ=;
	b=3w96IeO5zRZ0hpxF9Dn6oPeRJjSDzUpsRxkExejU83pqcJwMJnBdcBloqS13sWPJQ7rf
	 by8dbyuUmDVef0/jC88i6cl7f5VfHgNOtzPvQE+irmWcX39xboCjugotcX3bcTEHqk4KZ
	 NDYCFFwdgllR5Q0keWqh0xIZKm3nA4YeYCf7znk0mQZ4iaboBedYczsL8HPyx6ieHVFas
	 3f769DNM285xt/fVGo6tSwiFQUvhFL7GI1J63S6cKR/3hz+XyDRjuGZcs/vZ7mi60hkPL
	 a5NneF/cMxMjJbOgLPk0VNuiWgEBklvb1x6k41NjadEJsh4XFXv49n+GkPl+KS/E0cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8kNytep;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08281606A32F
	for <linux-leds@vger.kernel.org>; Sat, 19 Dec 2026 10:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08281606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8kNytep
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c516a574bffso483059166b.3
        for <linux-leds@vger.kernel.org>; Sat, 19 Dec 2026 02:28:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797676093; cv=none;
        d=google.com; s=arc-20260327;
        b=kBPBNECWnF2XOBX2+ZHp9h7wrif3QPYzdR1IcXQdX/DNvorXdEToUFh/8HCptE964n
         MJXL6ruv128J9rDgWrbOdqYsMnNgsihQ4apSbUIIXgkZDwsnHW7RbslCYpn+dePY0pew
         00oFE7gRvwcr19L53pkQupxI23j8od3QLavaDmx7prMXwg6ZAnCjqpqq/cnLJz+ITvyl
         /T1GlX1RjV35NerU5PZPqWHgKWzMJ8TcomQ6NPvFXAFIHjR1BZhZCQJiEYNyMrXqzXy2
         ntMAvUbhOWoCUyOTX6qaPkTEv8FDal+EUolNVB2bEyf6C1kx5TPySNi8tuiNiDdtm3Gw
         S/rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yZ3z4mOATMz9nrCEzYo/3MfwVAg4l8hywlZUttR6SFQ=;
        fh=PC73ScoTiSaT7os+LQvtGkl2tgKoj6RiJxiwJ3UXa30=;
        b=SJOaCVrmh1iBvzJ3X2Z5vfk8bjP96Z78COi7nrGjPkK/InYAjcB7m+ytajm1e0s/oY
         vEHhV4bxkF7pVjM53owLGEerrdLsad1B8O3Hh7Ghialxu8Ja7v9YUZdymmn6xUmWkDLq
         +zNPnhq5HUd/8b6y7Ovur+yk2NYYx5IuVMAnOkjLnPvPW/p+03f4Uh5a9wE8ZJims/ti
         YgaZHGRDTuseJNpevG8oFRVCpvEbAtdTcclqU/nj6HMZT8joHzWeW7GWtP3dgCkS0HKy
         /9ngIidHYQn+8oFvi1YO/GM1ajsv2Q6BHdXIGP6DPDHN8IFSt/AaqfBT7Pz4fGF5NpOx
         jnwA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676093; x=1798280893; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yZ3z4mOATMz9nrCEzYo/3MfwVAg4l8hywlZUttR6SFQ=;
        b=I8kNytepS+r1iVJHAwvW1zSCEqpr1LyHFkKp2og+G6UEAUWtvwce+CdBJOn1BaM6Bj
         tQLZov8ys1NdINBHViWPLmCg0SqV1Cn+Rrkn1pjWlAuZq2LoBT8e9Ps1bbnTOENU/uFM
         kEaLk+2FGjxxUM9QYZVrBB7FUqUXEc5EY8Ce8hMbWuQr719aOU3dwUxZT72OFvCcEiWf
         BhKoXvKqpaBb3C3Pjq8uhWC9jDPi/a4p8sP6lOVTojujt1g1ePZIbNkoGiS24ZkzdgQg
         Wt4OhIOovCcTKQliWgOhN+CCvJ/AT13DUmKqX6VyThXoDYeWmkVn++1EjnVhlTzPsf9n
         WBpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676093; x=1798280893;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yZ3z4mOATMz9nrCEzYo/3MfwVAg4l8hywlZUttR6SFQ=;
        b=XD8qGTGpelBZ0NG5kUDJaw2mwCmSjmFVlLeIzwi7ovNFh4nnkvoEeAK1pq03bfAhb/
         3+IfSMcbqW7hliR8YyVzfzyz16MKFZoLkMJBgUUlfbpfBLkLurlDO0kGwUuzU2wrnOqR
         Zr+CJeZOgt4f76dyBLsScpqh1PcCqIgT6JNYfnQ+PbRPeXs2f7p3oJdlTano1dYTR/5g
         0aUf03LJsMymjQgqDtAhU/lA5SihHfjYMeSf9Vd0NyBu/SgUk0UWF2Ny6UZm9xGgRzW8
         8QBOQSpFYyPtmPVk0fxiTZJkLK3IOthWmU/SitkY5g5U4AFrvFo7THKGX+CCyPiTJhgr
         CQ4g==
X-Gm-Message-State: AB4q+uGSXG0a9s4pTBWYPuNs081qnZ+HaPnxPwVGU4TclO7vcHaIRHmr
	aL1FytAUVPauqM6wwXIrbfmaUhSU2zleUrpchm6rAUYQ2Tu2WDIHsOmhnEX3yN9nV6K3VScmTyE
	0MHkOLl/IEqFwxv8VhgagBDI456QaA4E=
X-Gm-Gg: AZFdTZfVMtzP9310/hFYEuk9fDDDhcnohvELBcQ+bhJsLye8sEoCmB3UfRFQr2Rk5hE
	cLYI69J+C4MZD7TL+TkLfG2nVWq6QpUX/HbrXpCMBIyepm1CbYHAgPGe7vjA+K47b2MRtvtYDUZ
	YBt3YrwA7RpZ1RlcHaGpfdMmlLvtct8ogSH0xsQiLeiKSVEC4xPD3x5jxN1Y6h9BjocnQ1sFn2E
	fx/flNxa9dkR7RYLTtgbqt7qrCut1RWV6dfTeaJlsCefaO2BcAFjcFMkpdFdrR3arSJZpoSOYKX
	VBj7yAn6c/d42U9ZZJL2BpVX58QskoLh78oinl3LWQUqPRxEJ0Yw5hWXQHUr+abrY9HshJWaYjD
	UlITyFG7IEccJi7oWJzVQK45P8kbJYoEv7ZQPN2xYm5Q99hYzItCGVzeLPxJZfhQCqWagWF7JIr
	UFGVZzOsDY9f/SVs/MAA==
X-Received: by 2002:a17:906:c142:b0:c58:7560:6909 with SMTP id
 a640c23a62f3a-c599c20aee5mr64844466b.2.1797676093289; Sat, 19 Dec 2026
 02:28:13 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219095622.112833-1-jerrysteve1101@gmail.com>
 <20261219095622.112833-2-jerrysteve1101@gmail.com> <sashiko-outbox-279325@kernel.org>
In-Reply-To: <sashiko-outbox-279325@kernel.org>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Sat, 19 Dec 2026 18:28:01 +0800
X-Gm-Features: Aa3M54pnsknyRtBhOXTMDkUrfnpSskcAMGIBaTXt42_2MnRcGLl6V8wfmscmxm4
Message-ID: <CADOC9A_ZT3+s31xwVq019qj9cjSR7CDGr1UB6KQfJCe_o1jqsg@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: leds: issi,is31fl32xx: convert the
 binding to yaml
To: sashiko-reviews@lists.linux.dev
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, lee@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sashiko,

<sashiko-bot@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8819=E6=97=A5=E5=91=
=A8=E5=85=AD 18:07=E5=86=99=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: leds: redundant word binding in commit subject
> --
>
> commit 90fd2141c2b71b101a5acfa4fc1f4666476fb42f
> Author: Jun Yan <jerrysteve1101@gmail.com>
>
> dt-bindings: leds: issi,is31fl32xx: convert the binding to yaml
>
> This commit converts the IS31FL32xx and Si-En SN32xx LED controller
> binding from text to DT schema YAML format, adding per-chip LED channel
> maximums and updating the datasheet links and example.
>
> > dt-bindings: leds: issi,is31fl32xx: convert the binding to yaml
>
> [Severity: Low]
> The dt-bindings: prefix already indicates this patch touches a binding,
> so repeating "binding" in the subject is redundant.  Could this be
> shortened to "dt-bindings: leds: issi,is31fl32xx: convert to DT schema"
> or "dt-bindings: leds: issi,is31fl32xx: convert to yaml"?
>

OK, I'll fix this in v2.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219095622.11=
2833-1-jerrysteve1101@gmail.com?part=3D1
