Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817877;
	b=A5cd8bukzaLJLRt9eXvF4XpYH/2ruR99kXlVa7H37WZYN48PnPzdVEr+m3rXVa/Hisia
	 d0MiBD3bMm2nw2l8h/drn6CP+P59hi5XBWyLAnKSzaIuf7lg1++JsXGiZgUd7kF/tNE9f
	 q51y9dLDTDlyhNf1DJ/GqDEsNj6RSB993LSeeNqtg2tkydVWN4ffxmDLsMrclxErufa4z
	 6kerKXl8davWjGituAvYIVzdHCJQ5uBpphADq6cH+0Ac6uwdgAGGPFxJJW1bVtTwJjj1k
	 D0bkeYE5BIgezHAfdjEHxYHnB7iiTKgJzZTmbUutJkCXfbd9Tovw54aO/unye7lTIOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
	b=46OJeB1c0WYRBHwOJdXv5HLr9LBUqlPWWx1unON78q2jf+1xz6xmCELWa18fu+aeDJS2
	 NfiQBDWbgiKO8uqjUmfZhfOWMbDy4nvY5Kej76izPD/5kWA/hiWyQImd6WsusV4/3q5l6
	 uMQYj4WskPA6i0Ys4HKU+zgcp6PNwtilqGF2nDDDrbSiDahMY8en+TQ7JF5FXFaKroPoG
	 q3jvrjhVpqYUkjaMY3COWJbYlMY7dzVWtv56mqSPkCUuY1OPOhk/1XK1ZkR3ugfRMt9b6
	 UGWk4M9VGyGWJHALyMPhBuPi/Qr4KiABo+ASRPoxy+ZAlVxSAmALKEMRKsyubGFxidg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=YUkhf0fW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59157606A336
	for <linux-leds@vger.kernel.org>; Wed,  9 Dec 2026 12:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59157606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=YUkhf0fW
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so5852375e9.3
        for <linux-leds@vger.kernel.org>; Wed, 09 Dec 2026 04:04:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817876; cv=none;
        d=google.com; s=arc-20260327;
        b=fctDodSchGzq3uZeXlYq+kwNej4WGqqEbFffjQuN5z0OCd7Tku/HO7tg6ALt8h0N27
         N4pZt9iY9m4HUydKRHO8XUX/d0plIJwOZYgmQDVuHDeeu456j3WRtG5LGVwgdAC3jsux
         Ftv/OzgPORRVaWOFl8N8p5FG/AhphyyQyp8z6gyo6v0f+yhMp4PyClLIO5wg8i2P/4k2
         Knyt/vmmYOiIB4oFi7nvNjSZ9WLy+L/IkJbn3DMmNVuj0ofEu+f0ZObjq/Ha7zhD2wPw
         fOqQjJHxjQOMiy4Y1ex+6L8dDe1OBMSIyyfLVc63vDErDW+1RcbXUl3skQ8dvfWkKTuq
         qIrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
        fh=1+8I1N4tnxnM8MYNo9PKKakD2l2YTnAsaUmfD+gnQyo=;
        b=ciazSBig2ztSG6zbLkbD+5dPE8Iv+lPu5vRxs+i8E7a+vljFPjG95ZC6yWgBh+hjye
         3v+A0ond3u+dARvMarbR75EJFd6CPlOx1kO9/J5sefqq0NGFHveiZOnCRqsFNWNXhHRC
         ee6d3TYFAkQ0I45Z4YMv8pdk8/Sxapdebhyrj76BN5bZBHLofl7JFRYL2JAoBbb99DtR
         nF2pUHJxpq8GBP8Pwm2kx0xrnScTvaoTQy7WXLmZyJP2aa5oH4+yUYAcDekhJG1tS1R8
         2S6jjiaW1YlQkXCApNNgGrEuCqQx+e+efzemCknR2aZFWH4TLp204364pULHbcpSwYVh
         rd9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817876; x=1797422676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
        b=YUkhf0fWAw2qmGgoQ0JjsWv6hDlYwKJ1PP5l+DV6SfpIQkIEUV6UjavuJRdb9Yqjc1
         32hhZ3TgoIzyZUVUrLLaKqy5NBzqI9kPDoBay2BA/hR7ylAhVnGJA7alLqUiNtZDQjH8
         nSa8uQhRkQOMBlJeHgeEKKXKzOrO2lIFCj1GEE3qZiIS5nREOA1RsdHaZKqQTT0F0v8P
         fLix6jPCqxl7Pjd3ss/2nn5z/Z3YQcMN6R6fehAZOVrXkiwJYjaBU3GlRX/Xr+tKpFoG
         4K1B2812YFvW+W9jyG4MP4UdH3WyABHbilgphzhOn5o/lAB1QixKFeIVLJUqWuT8hG1x
         UmKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817876; x=1797422676;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
        b=RrsJ66B8B+TEGJAth/r0KTtKJUUOpZsSuIpFxnTTvDGJi6MsvTaXXOgoCi7DWZIuVT
         QYWN1Sb0d43Dt3klU+DZnDl71qA3ed7IHT3eO0iXyFYm0Cv2O9sElaHNB33FpEktVCbP
         pvOuvN9VUwAEJ8lfmREETXaaWZ7OKqdPZXoRGv+eC4FcLTJCHF3VnYW41g+iBY3W3ih2
         aGs7pch2uBzsftvRRZ+q7p0BQSOtNrs0B4jATT6Sv8fOD7+Os+ncd1cNqD6Op6NCWeYC
         eWt5HpVd4VQSxa1b3Dt+QmfMxwjPdqR2zsHKrxWYAEfhTEng/I/Gz+fHgAB3S2Ytb6aC
         DUVw==
X-Forwarded-Encrypted: i=1; AL+hErGQpojr4zftb1mf6fL1aAG7Yxkhzd3tSp2Py33Stm/PDYGse9YH7WbsOza5AkDpW9eXmeuwXbpFKJmG@vger.kernel.org
X-Gm-Message-State: APuU4Z+YFXPiaWuku5DY+fYAYgylX/CjI27eeIDmpaRaIZF1PYhpm+8Q
	dcy+Tl27Kiw2hxDt7MA0Fs/uEz6QDAyx/gkyOBeTdcBoSei6qtWDHWiuhfGkFIqpOQIGbISd8NZ
	BAXxhYJr6zDWWYBjxz4k5KoFUSEO+UFz1u8AvLDUYYg==
X-Gm-Gg: AZFdTZdHdfZ6rP1zV5xoUEmBB5+THQ8M5uggwrcJq2TibLglneKr9r4wXVq8oTn7UwI
	23z4CjwpK2DiuXgx43ivxFs703VdSA+2WsOAJSB0Onc1QU08uhQRE7X7Ma/YHY+aNnN0BxocL9a
	YhS2pAx6tDlGH8dhhDge5rndggtLvdgpGzCc6Xj9yokP0FNo+QvD8k8BYgDTyoz2sE99X5TvGeE
	3akC5yx2oJKdNVD44TtQajqq4BnyTpHX4H9fXqIHQpajmqt8RuSLqvKZe0eyEfM8zE0DLIa1wZq
	AVmRgPfNTebnNhd592ZoFnH7Cta9oxviRpcNaCJJI3q7bzSs0V42Wcziq9fXQkdNqBZUOGo1hmj
	Q8bFRM+6eWb3t3pC/vYblbax7NjIBa4NxLpbGjt79xFLDMO5R863hu1IhJv5DhG/dbbyKxw1a44
	tyHRe3/ggEiILfX696STy4phxG8o6VO2dbffUIQjT1NvEaATlpGNdsg7009JHQPfU4X21xyBpj0
	0FnAw==
X-Received: by 2002:a05:600c:c48f:b0:4bb:aa4f:c027 with SMTP id
 5b1f17b1804b1-4bc0ec7006fmr50694105e9.0.1796817875531; Wed, 09 Dec 2026
 04:04:35 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-9-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-9-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:34:19 +0530
X-Gm-Features: Aa3M54oXnhjtAyU12SJv5Zwcfs7-pV9ZpHc0jt_xB9YaOLbCfg-rJyYQlo3fr6w
Message-ID: <CAAhSdy3gnV=k0Q62r7cN-r32pkyZHujt-wMXyXH5pHkCnsFh+A@mail.gmail.com>
Subject: Re: [PATCH v2 09/15] irqchip/riscv-aplic, hotplug: Update name &
 callbacks to match their hotplug states
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>, 
	Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, 
	Anup Patel <apatel@ventanamicro.com>, Conor Dooley <conor.dooley@microchip.com>, 
	Caleb James DeLisle <cjd@cjdns.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Herve Codina <herve.codina@bootlin.com>, 
	Chris Packham <chris.packham@alliedtelesis.co.nz>, 
	Markus Stockhausen <markus.stockhausen@gmx.de>, Sander Vanheule <sander@svanheule.net>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, 
	Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Christian Loehle <christian.loehle@arm.com>, Atish Patra <atishp@rivosinc.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>, 
	Radu Rendec <radu@rendec.net>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>, 
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Zqiang <qiang.zhang@windriver.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, Guo Ren <guoren@kernel.org>, Mao Han <han_mao@c-sky.com>, 
	Mete Durlu <meted@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, 
	linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, 
	coresight@lists.linaro.org, linux-leds@vger.kernel.org, 
	op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org, 
	linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, 
	Prasanna Kumar T S M <ptsm@linux.microsoft.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, 
	Thara Gopinath <tgopinath@linux.microsoft.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 2:02=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The APLIC direct-mode driver registers its CPU hotplug callbacks at
> CPUHP_AP_ONLINE_DYN, but labels the state "irqchip/riscv/aplic:starting".
> This is misleading because the 'starting' suffix denotes the earlier,
> interrupts-disabled STARTING section, and not the ONLINE section.
>
> Rename it to "irqchip/riscv/aplic:online", following the naming
> convention documented in Documentation/core-api/cpu_hotplug.rst.
>
> Also, rename the registered CPU hotplug startup and teardown callbacks
> to match the states that they are associated with.
>
> No functional change intended, except for the update to the name string,
> which gets reflected in sysfs output and instrumentation.
>
> Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Regards,
Anup

> ---
>  drivers/irqchip/irq-riscv-aplic-direct.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/irqchip/irq-riscv-aplic-direct.c b/drivers/irqchip/i=
rq-riscv-aplic-direct.c
> index bfd11a884316..2b58db452824 100644
> --- a/drivers/irqchip/irq-riscv-aplic-direct.c
> +++ b/drivers/irqchip/irq-riscv-aplic-direct.c
> @@ -181,7 +181,7 @@ void aplic_direct_restore_states(struct aplic_priv *p=
riv)
>                 aplic_idc_set_delivery(per_cpu_ptr(&aplic_idcs, cpu), tru=
e);
>  }
>
> -static int aplic_direct_dying_cpu(unsigned int cpu)
> +static int aplic_direct_cpu_offline(unsigned int cpu)
>  {
>         if (aplic_direct_parent_irq)
>                 disable_percpu_irq(aplic_direct_parent_irq);
> @@ -189,7 +189,7 @@ static int aplic_direct_dying_cpu(unsigned int cpu)
>         return 0;
>  }
>
> -static int aplic_direct_starting_cpu(unsigned int cpu)
> +static int aplic_direct_cpu_online(unsigned int cpu)
>  {
>         if (aplic_direct_parent_irq) {
>                 enable_percpu_irq(aplic_direct_parent_irq,
> @@ -314,9 +314,9 @@ int aplic_direct_setup(struct device *dev, void __iom=
em *regs)
>                          * interrupt on all CPUs
>                          */
>                         cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
> -                                         "irqchip/riscv/aplic:starting",
> -                                         aplic_direct_starting_cpu,
> -                                         aplic_direct_dying_cpu);
> +                                         "irqchip/riscv/aplic:online",
> +                                         aplic_direct_cpu_online,
> +                                         aplic_direct_cpu_offline);
>                 }
>         }
>
>
> --
> 2.43.0
>
