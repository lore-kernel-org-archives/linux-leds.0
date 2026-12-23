Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798031565;
	b=04zixLeEbW9GJTu4/A2+DEHHorQFqdiYaOEbIW++Jr9nOgeYTWmx5s8JuxqFUDUDGxk6
	 sM0NqPmlJE8Iw1+IG06MqMvrKhc+Mjo849Suc5+bWUafNax2nNGyk016nG5/e29VzS6Um
	 crmfCsY2g+QLf2kJC1DB3ahzVl0cIL521kFLDAdsDZkEDKM9xJ0LDcc+Dl6GX72zEBg6I
	 ku6dtoo+9xZxZ4O6WTujs4orH3979Y3gbBG4oV2+4/SMnb/ioRcBFHwALHgcG6kXg0YEW
	 4JCH9ApizD6QIGMpANKS+uXZ4PiVAelFO32K4eiPKX9UmpF/UF19E0o2KQjCwMoVCgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vsIM0YFBg1Dj3PbhJJV1cU1O+66S4DqJUFi0I58XAgM=;
	b=typ67gFqcie9+gqfpDSK/3luVOkzZ/HWrkwFueBFemRQrqvwkKpg8EDz95DrDcMOXy/+
	 g/BFefBkmge491DDN6SIG5aG530oXN3/MmO+nulTi3Hk5XjCitnWjxaoV2J5bh1IULUZs
	 rvR/DTim4tM+sVMuqD0/DShxgOWX6pc0W9JOY0CTdX5Q5bdPdPPR61d5rZs0y3z5cgXkV
	 GJH7hxgpSFcb+lErA3cp/981fPZWnZU1sQ88ANLYJOpYH6hWaOyoUpkicqiOUfz919C9J
	 lwj+p7TU7whz+nfb+b3+dtHbpwZkpA7m7pPUyo0tA3pQWWQckrc/XBKqlE939GBalMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nqcakzj2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94054606A338
	for <linux-leds@vger.kernel.org>; Wed, 23 Dec 2026 13:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94054606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nqcakzj2
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-86656924352so432769a34.1
        for <linux-leds@vger.kernel.org>; Wed, 23 Dec 2026 05:12:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798031564; cv=none;
        d=google.com; s=arc-20260327;
        b=WJJfiClgF6Kwc+WmSNDdvK98ULv12MuHdZ3gIuHGRuKr03F+K88T1ZRMQmDGajxPIq
         2Y6rFxBJ0ojEK+GRujR6Dmmnu9VJIxNWR1n6jFCvdyTdS9DMSLqL5w/8fYLbT2O40DQB
         Z/hCzoWfXXWCBrTM+ZbrhSaTU4jTmJwRaXSCLn+BjpiiWHj1TRfvrHyicRaPeDrVykD9
         zisZqKlTOf/qfIcuKIV+4mTIA2fLJwhe5nQfPB45XeqZFkscsjWhzDIagag8Zrn3Xsuw
         WUSrR4efhbWiIwG6LAWZdmc2ifWxkkEnBABOUyLs5X5Fl2puWHb0nHi0r9DCqsTk6FCC
         V9Mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:references:in-reply-to:dkim-signature;
        bh=vsIM0YFBg1Dj3PbhJJV1cU1O+66S4DqJUFi0I58XAgM=;
        fh=S9nSI8y3lF38nM4rl2hojfUwE2ZNubgHRrsxrRfz9kg=;
        b=YmuqRmN8+Q6tJtqnDI5lNQe3mw/ZdODtQgjRZkwhsPnztKNCvQWQ0p/8wfMgphvwXQ
         T9VHj4dqMlwJSH4UsviEVOTfsF4rBZpWuNY3Fkn+s+y7zKMUpy0T7U8wgOP498cjRGQF
         9Xa/9ItFtBUtOhdbs3gAQ188+jD+JKIbraIX5JRsKktd7ivBNTE6RIWoFz74C41dd5RH
         tn2xkolkvIQ6OO0h5TzRMehbEuipPJ1wuyYtm/HcGUsc9HzRb5TEUkdgIMV1BtG7ElVG
         J4b/YgZNbeLsr2zGVpYOe5mkHUpfrM1jVXrs99VF3/7IC6tXmwpSJvKNqXgykbBIPgKB
         CO4A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031564; x=1798636364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vsIM0YFBg1Dj3PbhJJV1cU1O+66S4DqJUFi0I58XAgM=;
        b=Nqcakzj2/1i3cGG+ShCdL/Uw0rc2U7mcV2xRGHeKcY2Db53mrD+JZPDm5QkEFkZLvs
         hVimrCaMk4kgQ6t0uhiyd1SfIYHqcWEX29IAOr/w7n70PK1lVa4DHNCef7ytv2cfOBp7
         x4M4TT4ZEiggTQihcutFWw6vn5a/i0L1OfoHUJbG2iG3aNJ8utdBKBG46Go8feEM/UqE
         TOAHuon+WhDmt6qFcpohbrok7TBSoEicF4biSoAkXYd6ufcIjftqVLuWySmVl4GEZtKO
         1NEYG0yVZLZBTFI/CG7tZ4JzEAzqncv4NtgunGx4cMhYeHVMbiYCfpMsJ392k6YnW3sj
         wmXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031564; x=1798636364;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vsIM0YFBg1Dj3PbhJJV1cU1O+66S4DqJUFi0I58XAgM=;
        b=rcvXpPQYJh6epCMdK1gUPBTKtUkMsklBtT2lUBEhlWCaZOKeJUt8QGEFxeE1hA1ZtS
         lxQGhPJEDGK/yoIvH96qDOFbUsZBxbLERcOSOJ2gFUH2eJNgYe/X/cINYUQUnMqB2FF7
         eJC7SmLhs+NWEr1+dcVPySfDtKTolqL1P5i5vC1CGPW4HRBMVCLfpUlZfNgawAu2t31q
         xfqAaRBUxAe2fsYdCCuBbS83WkoAdC5Ft7U8dG5SjU6Jz0NwpZO+mIvIjChp637rcYvp
         ZV+ZOx0NnRXXS0peL9MfhQNORdfwLw4l1Sh3EjY5vGVY1HF7briS88Yx0tSCeEHjJcGG
         xyvw==
X-Forwarded-Encrypted: i=1; AL+hErHVr7bnPh/fUWEPdOsX9/t7fzy7QUQW/YuhSYqI9eKv4CXLfrXs1FYl9B+t/QT8p+55/itcWR/gMOQ6@vger.kernel.org
X-Gm-Message-State: AB4q+uEdFL/YkFkDT+4NJBnpEWT+0nK1sOrrVcOPsDi0hAiwGf+avEjj
	2HSef62xFSr/XZlzFiuYdeNAlSkyZHZrDxNGHiLyav6yTzTNmXgTbPDk9UHrNKYanYfixu4kncJ
	eqVpFnNXJWreoDccgawk+5V/Nol5aKLo=
X-Gm-Gg: AZFdTZenNFJpV3wot/XPXXEqG5L+CWRnNIfYCEEAxn2pU7ExaE6tQYitSMFk9NLCIkq
	1AqTEOAiLHkz1Y7NpmU/iyslp4dUouT5WiYoxdzeboy0ctfe7MpoI1UY9aK9rTxWd7oeXG2gCrK
	dLH3Rs8a2U09DzR6Sank/gviFmOwubZBwh3U5kUM4ntswMWMhAgpjCeM98GVhkicbvTWNqA4oTC
	caNF1Ee+ASGtpGoGx1MXn/CP5QUJMHI7sye0HksbF9bpLpsb/cwbLTcWFH8I8KA+89gYq31W1j2
	d363ZqncduqdDAQyaqvQTYe5+N7nFTpXgGj53QjssRr5N9MiWKohZnLQe+8KA02R1MAkAZoeiVV
	PzT0Z+7o7ULwIxcDEiwElkeih+OGEkEc+BBZs2IGGW7pKrOLrYOzod2QT
X-Received: by 2002:a05:6820:341c:20b0:717:da:ba2f with SMTP id
 006d021491bc7-73ac62a34abmr3321929eaf.49.1798031564482; Wed, 23 Dec 2026
 05:12:44 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 05:12:44 -0800
In-Reply-To: <6b9249c94c4e036fc1d9bfcf506e382f13900314.camel@linaro.org>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
		 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
	 <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
	 <CANiBRxfM4Edo0YRWFeyGUQqrB1J-WgJkdSrbnUoj9-Jg0-Wouw@mail.gmail.com> <6b9249c94c4e036fc1d9bfcf506e382f13900314.camel@linaro.org>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Wed, 23 Dec 2026 05:12:44 -0800
X-Gm-Features: Aa3M54qQmCWQkQ1wxMvOFkOQiGb6Ckl4vwVd20NrOVN49HubTZcekJv9-ImBV5s
Message-ID: <CANiBRxdxe7OSKOeyyK2NCR-jWpgRL5xWtQnoJvWhQX7QhdJW9w@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
To: andre.draszik@linaro.org
Cc: krzk+dt@kernel.org, conor+dt@kernel.org, lee@kernel.org, 
	broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andr=C3=A9,

On Tue, 2026-12-22 at 17:12 +0000, Andr=C3=A9 Draszik wrote:
> I'd prefer adding a regmap_irq_chip for S2MPB02 in sec-irq.c to match
> the other Samsung PMICs rather than special-casing it together with
> S2DOS05 (which has no interrupt support at all).
>
> Both S2MPU02 (regulator child only) and S2MPG11 (no child consuming a
> PMIC IRQ) already register their regmap_irq_chip in sec-irq.c even
> without an active consumer. That way:
>
> - With 'interrupts' in DT: regmap_add_irq_chip() masks the
>   interrupts in INT1M at probe and avoids potential spurious
>   interrupts.
>   For the remaining undocumented bits in INT1/INT1M, you can add an
>   _UNUSED entry covering the rest of the register (similar to
>   S2MPG10_COMMON_IRQ_UNUSED / S2MPG11_COMMON_IRQ_UNUSED) so all 8
>   bits get masked.
> - Without 'interrupts' in DT: sec_irq_init() already returns NULL
>   without requesting an IRQ (and with your patch 1, suspend/resume
>   won't touch it).
> - Future child drivers (like the flash LED) get the IRQ domain
>   without needing another MFD change.
>
> Marking INT1 (0x01) as precious in s2mpb02_regmap_config (and INT1M
> as non-volatile if cached) does make sense.

That makes sense, and I have updated my local v5 draft accordingly:
adding s2mpb02_irq_chip in sec-irq.c with S2MPB02_IRQ_IRLED_END
(BIT(5)) and S2MPB02_IRQ_UNUSED (GENMASK(7, 6) | GENMASK(4, 0)),
marking INT1 (0x01) precious, and keeping INT1M (0x02) non-volatile
under REGCACHE_FLAT_S.

I also checked INT1M on an SM-G9209 (Exynos7420) board: its boot
value is 0xdf (bit 5 unmasked, matching the remaining 7 bits), and
masking it to 0xff works cleanly without affecting the regulator rails.

One small detail: since INT1 is clear-on-read in Samsung's vendor
driver (so ack_base is omitted), would you prefer setting
.init_ack_masked =3D true on s2mpb02_irq_chip so regmap_add_irq_chip()
performs one initial read of INT1 to clear any bootloader-latched
status, or keeping it omitted to match s2mpg10/s2mpg11?

I'll hold v5 until the rest of the review comments settle so we don't
reroll too quickly.

Best regards,
Jiang Tianyou
