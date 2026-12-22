Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.231.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797955690;
	b=EW7R/ia3ZbLkPfagqLlL7BD4ogUrwOE7l3c8eK576iVEEb/kmJKiAGyRSEh/JXE8fD4N
	 NpAJNUBpGemTReXzSH5B0J7RexSv4zGIZN4F71lPKbYSyqI2em55PUR+r2YlkO4n0zRzT
	 YUz48UauaUto99VpedAtrblKYw3sZsczsA7AOf4weq3w2yoZ8iz6Esn6ivHDLYcS1Taqq
	 htIPIqUbTREdKHg39P/l3cKYC7sGNd+IQ0gTpQ0bbVKBuSfOd1CX77Bn69lo/wSjw3MHt
	 EFiadXBXhBpta2KbyHi8OIjeoBLGHJ0bIa5glj30l54JuOmgjhoEBDyc62kzOexY92Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CjktddRfJ4tRCihE+JlKVSmd+yPlvDIjfE3G4UojJ8k=;
	b=QGgisMn3kzAWQ3k0soisSOFp77J+YTj/sV5WHh6Z5Pkr1qPK/cFUGbsokNysA5EcJf68
	 S8dibiu9RHKJvHe+lDaS7AUQAni35Pzhd9FDNVs83lF5BbuHSiJCAbUzXM/G1LEqFLupK
	 u2uocSWdKWkR5N8qtQwQ1KQItsKP1L2N35d2J8490a/DvOpRK+nSdZD2qmccoeSEhlb5K
	 f1ODtl82o/zJwFuTPmuTtptOhgSnIkJCTuUNaZGILCiqRDNj+WpKQp30zCxZghmCO0MvU
	 kqcXtlqx25n8X3ZtA0+/FSdxD4fYYSyR5WM9Af2LhUU30+CDBAAy6Qg6LMAgFam/TOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmzP4daG;
	arc=fail smtp.remote-ip=74.125.231.75
Received: from mail-oa2-f11.google.com (mail-oa2-f11.google.com [74.125.231.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0E7606A333
	for <linux-leds@vger.kernel.org>; Tue, 22 Dec 2026 16:08:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F0E7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmzP4daG
Received: by mail-oa2-f11.google.com with SMTP id 586e51a60fabf-50b8c73eb35so340669fac.0
        for <linux-leds@vger.kernel.org>; Tue, 22 Dec 2026 08:08:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955689; cv=none;
        d=google.com; s=arc-20260327;
        b=CyvtpteO24G8bwZmApOzmcMlopy9kw8YE1zN7gXj0lVJ/ExAlid62mH+S3/6qvRHCW
         GrmP8vBTk3ZADJ84EbUCqxGUGWi2TLHtm42ocYAzSzibemDO/S6gehbpanr9FQfiqddI
         6x+EIBXo7m85suZ62YUxEpHWv8kxhaiswWfqO7eFFn0MdKeHd7umIT8awqfHRt8KsB4a
         2Al05Zl88ZQcDOZWM24mw1S9ajLG7ggwx344HhBb9pl3fMaVbK2CncuX4ADszO2g9qH9
         taB/SUUwTLiXKYI5actE7oArJqkh5VvrCCMk9OyPq2Zoo/XkpOrMTjutjHT5UKJ5jWr1
         XEfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=CjktddRfJ4tRCihE+JlKVSmd+yPlvDIjfE3G4UojJ8k=;
        fh=iZcrTrIJ9XlBr+e301ENbNJfCqoRvLXIEcjPRWtHEFg=;
        b=It9pXCA5HRjul/7roDT6DOJojmLnuHP43LVSEzXYcyvr7iUacvuxehMP1hZCPOkkB6
         W23WCiU3VRrk0jrmgJed01dLYTqTyf38FN6VoAB09KfSKJgDjFequutq/J2vD5+jjnTu
         WFeYrfuHEZcj5uYtA9SgHuIAWhLGyjumfzr+/HQt2bDjytNWZHykpACXUqW8oZC+fTJU
         BrbFfLsa/TjngJDihtqKjhKEzKPpT/hgCJ50WzoWKcpAuQbowuz5qzMvTvfAfPESouTY
         pSDk5KAMlKNqUZf2g744I2ruGzN8rqs2cPS5DKUs9Uhi461duR54g6+pvyc0E9Ocy7UX
         1URA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955689; x=1798560489; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CjktddRfJ4tRCihE+JlKVSmd+yPlvDIjfE3G4UojJ8k=;
        b=pmzP4daGsKfBcUawc5flEmoEvonuM3/aNx10AP1jMtDQEOodHfP06S6mPgVJ9o/LyK
         vDgUi7SDbXN+ieW8xcVtgaVRS4DTveKdhZW3zYWW1KWuVbsdLeB62lP8eReOl95SbFwX
         dDYMeEF6hxoDZMUHqUoLf6tdVHTpTGidzWbrip/UFw/O5W6mTeWJno+kvUv1BeONHCz7
         j/ttgOUARmmFeXUbebPGrOE1j1uyGe8UW1o9ybcoAVu8dmi9WDUCy+tKNXVsuVnzipQq
         75qQFVI9wCICJc8dSaLGFd2ex8TtkF4Z3lvl1qaFjiq6InniU/5tpl2GvCm74bDk27R0
         lAxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955689; x=1798560489;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CjktddRfJ4tRCihE+JlKVSmd+yPlvDIjfE3G4UojJ8k=;
        b=JP1rL7w2GW4mteDrMgTIYPN5GaHPOR+5bq9Ru4nybIeKKd+dK2gOd+5xxaeV1nJ8nS
         QWcT89DOKJScOL5VhsRnMAATj/YOWWt6/mQKYFKWmBYoY2XzQBlxoCHTildUPNgS/S+9
         sWaATRI8iDBtLyhxziIWcnCgDpcLOQcNKJGXwEETjDCfQwSIacpLbxgF+ddttAnPspUm
         +s2t9akvLBK5FYjs3YjK38sAO3iaZp6HzDUpwNqJYzdFfV7PADt5W8iy244D5eriJ2lC
         0ANR5FBOKkrP67GGJZCpszeYz46jmLxhW4RU3XM/7uMl4IJFK3a6150mI23GIToWj5WW
         uvtA==
X-Forwarded-Encrypted: i=1; AL+hErGpNKdFj+ovRJaHrDaa+W0QtiN+b+ToZuLW20evsR8MJPoxqJ8SprujEH/casuy01wzBy11S6tJ6QpN@vger.kernel.org
X-Gm-Message-State: AB4q+uEDEIONYJM+8mfnbjMzs+g1rarZfC08QP1181xR4snZVb4xiSJ2
	AIQybFviEeZ4Qm5ekiOXRP7i2xRC3+AfZ2gWgJjLwTMSKUzCro2lZWkP7JEjilUFEOMyKTYi+SD
	IzJcxmLuUKYLHK5b2Ls0rUyPtNw3I3+w=
X-Gm-Gg: AZFdTZfJeYS/6rM/aMloHUHNO0/WC+yW/x4whIIfcnLWc5euPPxRrzSudqKcOVvrC23
	JecPZGW4XSKmyOY8NEf2JZsN+UbSKsRlUeRnG3/6PUsaQjZSwKytd1pOt+30mWubPbIlMLDnm5a
	53n8C4VtGLQaUndrIBMwXp+uNu+nK7JxXPadaXz6WGMInArXpsUANnQ5Lzlgjip0s2o2ryvUm62
	7fcGCtek07iBdCAkz/bdZRMh2Gpb1V+OmzTu0IJ6JCt616llF/e2Hubm7ZqAgAu3sxmkbPU0hOf
	LzxyrsK70Ei/j1RBmckOU9OrHFfSdbC1knO8n/aT8NGyt2PaAPZhoxW9HPrtjApgQdaN9o2qPXp
	aezNDzm1aosQ4p0JtXJnQDYk1s/HE7A7Pqdb1cJEkl/qBMLmmq0AYzIkc
X-Received: by 2002:a05:6870:5cc7:b0:519:8e28:1dee with SMTP id
 586e51a60fabf-51a71ae233dmr2222272fac.3.1797955689512; Tue, 22 Dec 2026
 08:08:09 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:08:08 -0800
In-Reply-To: <20261221-debonair-voracious-guppy-3f323f@quoll>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
 <20261221-regulator-s2mpb02-v3-1-98160fd7eabf@gmail.com> <20261221-debonair-voracious-guppy-3f323f@quoll>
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
Date: Tue, 22 Dec 2026 08:08:08 -0800
X-Gm-Features: Aa3M54oodZfcg-Bymlj7d9qYsrfYF2vNRkCkj38gfzrLZQGhm_KzvNIR6vj70OY
Message-ID: <CANiBRxf_CsJNT5==gTqA3hzzvgBR=RkFC_=iLC1UXVnu_y1n=w@mail.gmail.com>
Subject: Re: [PATCH v3 1/4] mfd: sec: Skip IRQ handling during sleep without
 an IRQ chip
To: krzk@kernel.org
Cc: krzk+dt@kernel.org, andre.draszik@linaro.org, conor+dt@kernel.org, 
	lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> This does not look like right commit. It did not touch the seq-irq file,
> no?

You're right that bf231e5febcf added the S2DOS05 device support
without changing sec-irq.c. I also got the no-IRQ path wrong in the
v4 commit message.

At that revision sec_irq_init() returned 0 when no IRQ was supplied.
The PM callbacks could then call disable_irq(0) and enable_irq(0).
With an IRQ supplied, S2DOS05 hit the default case and returned
-EINVAL. Only in that second case did ignoring the error matter.

> Honestly, also 360d15d6ef6f is not buggy I think because each device had
> an IRQ that time.

I went back to the tree at 360d15d6ef6f. The I2C buses were enabled
on Origen and SMDK5420, but neither the S5M8767 nor the S2MPS11 node
specified an interrupt [1][2]. irq_of_parse_and_map() returned 0 in
that case. sec_irq_init() accepted it, and the DT parser left wakeup
clear [3][4].

Before 360d15d6ef6f both calls were inside device_may_wakeup().
Moving them outside the check exposed IRQ 0 on these non-wakeup DT
paths. That's why I'd keep 360d15d6ef6f for this case and drop
bf231e5febcf. The hardware having an interrupt doesn't by itself
give the driver a mapped IRQ. This is from reading the code and
DTs. I haven't reproduced the suspend issue on a board.

In my held local v5 draft I kept Fixes: 360d15d6ef6f, dropped
bf231e5febcf, omitted child regmap IRQ resources when no IRQ domain
exists, tracked enable_irq_wake() success before calling
disable_irq_wake() on resume, and removed the three stale kernel-doc
entries in struct sec_pmic_dev.

[1] https://github.com/torvalds/linux/blob/360d15d6ef6f/arch/arm/boot/dts/exynos4412-origen.dts#L193-L206
[2] https://github.com/torvalds/linux/blob/360d15d6ef6f/arch/arm/boot/dts/exynos5420-smdk5420.dts#L161-L172
[3] https://github.com/torvalds/linux/blob/360d15d6ef6f/drivers/mfd/sec-irq.c#L350-L361
[4] https://github.com/torvalds/linux/blob/360d15d6ef6f/drivers/mfd/sec-core.c#L208-L225

Best regards,
Jiang Tianyou
