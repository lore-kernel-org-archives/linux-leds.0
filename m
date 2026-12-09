Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817821;
	b=gRo0WhQzF5TjJ9f+rrk00JqI+K6Vp1OZt26RntX3Svg5N0uid5OFn1fw/MVl2sL7wWcj
	 V2xK+CVENKlmI6VIbeZIXKxGNkk5+nV4Ug4VKAhCbpoRoPb0/3nYpDB3AxeLURebxNXGR
	 99/+MC36lUhEqQS80FQRpNVxr5hqsqfgwjfMdiwUhSestAqjr4IKY6cT9YMguD0Ch1DST
	 sxnDYYu6XDjCg2y6feqSazaCGrJAiCRNOik0sqa8q/lIDjvgvY1u/IQDmELjP/zycRd2u
	 J4EP+aHq6DPyt7qeR2GU8DXKARr5VpvZeUOBd5SMSnq+viSk01agAyvgJCGL69BCjDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
	b=a8KS5TuLxyN3qe2TzH0eyD06Wd+d/9CnkU7dDBhpM2cR9KemM1S6dD2wb/AIaLxwFVRJ
	 f9NgjjroEutRreywU42a7i+JqNVKETz0B4lZlGbH0Y0KScYtWG7F2uoMNOkYNEn4KIzDV
	 um2QkkSwsdD8q3H8LhZD2pv/gVvc47X2xPLzeNNtFA66kylyU/Cts5wGAofS9PfIfd3Je
	 NIWlLj+ERjk8cg4i5m5S7SH5mwCCZiJc6efKbYK2toN6j9EVIrhF5uxEuTY7sIFqhF9Jt
	 W+yD8/8SyNcklAeP46j7pZNaJB7K5V0Fr3MdzIhlHbmUL4nLCzGVX9YibNDzEg7txrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Ni7+qP6C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45207606A692
	for <linux-leds@vger.kernel.org>; Wed,  9 Dec 2026 12:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45207606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Ni7+qP6C
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so622517f8f.1
        for <linux-leds@vger.kernel.org>; Wed, 09 Dec 2026 04:03:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817819; cv=none;
        d=google.com; s=arc-20260327;
        b=cQTq2JXd5HlckJjIZodKyISdJFaXo7u50AFHWDOqUOGYxI4/dmTF91SslW/7+az505
         l5/voc1Rj64AxpO7BwWVj1SNcfgHz2vQoKy1uoy5zjmSOXfKztR9CI7cCuwejEe4uNDS
         IpPlryVfeIBtj236RPzKazN8rQnBMzNejJ2wTEpPeVXuVDghMCwm2QTKCSYRodglPI0+
         ltOBCYZudClKhbY2iZ7t41BUkBpIgPLcmgTxTxgx7ji66lYCeq9FH9gMwPl60gB3A7Uu
         wupwiLdl1XzdGxFBRN96tqUYxO4CVN7eyLWiFDwSMacrTaS75MMoiUZD0Z9o/jFhqWK1
         oy/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
        fh=NzEEBom6TrXBUZ5Qqs2Nh7WZKHN46BwY4UO6ha2af9c=;
        b=BflrOGvx/MfJhG2sh337WAKBNOV34h6f7dIWikb/Bg7vesHcEg1FyP73bPYPLAXi3k
         a+E2DKerwmw5ym5An09TBRGif0nEAjsHpzLiQdo8Z9ztadF+T+Nop7PJfl3Zk+CCvjVH
         dxY7zItBjApbAZ0ju8Ry4PI52ET6EW1cQEmwruxkGldYJni20FTtZr5Q6nQ4F7T5vSWf
         gKw8M59dGgWMnun0Q+84vWDZP3J+V/ptX7j6qClKDT5tuXUgtN1WaOnaLrMZijTpPhQs
         MKKXs/IlSwSflewYK2NrGvnGexv7UDnc7VypepsJCaoDNPyfYiKC59IWDV3G/5wVM38U
         bQNw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817819; x=1797422619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
        b=Ni7+qP6CiTRHisShr47wp2LmlifcUMpSy4pN6eS/xzccQqKJLFTPkGYXSou/6DeQ/c
         kavu1YFq89geg0tOmuREmLUaFtXz4AWt1a2nwZBhYrG72Ce1myEsfhNtCN68zSu4UZoC
         O6MNmCvLAMSMcJQR2GgAf+0BCxSCxFHGjl0hEqSSciFxy7g/oWzwts4LBt2raQCyno+u
         g03Qhb/lfaKz4Nchr/zlxxpxwuQTklM10l6VMw3s/oKSBblNiMR+xFy91f0TmxpWgQxy
         dgrz4pCNEN9N+EdoYVIOr4eI4Wda71BMjeJWBebGh+Z35zmwdkxq4SFyy7683l4bBqVR
         gLxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817819; x=1797422619;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
        b=m/UKE8Y/ZYTSJq0vKX7UAhpXCfq4uoAtF8Cxj9XrWXS104dbEXRwPMq1vzFhDVIAD+
         wv82NaJK3O4tGvrGiIYXuyEigQvKQrc+JpYwUcOWXKEBF65lsqCb7UPUe4xWFlyc07Xv
         s3wQyN/N3rqhCiBtPqK0Tg+PAlgb8LlMvhxnmBgQj0OX4eepf9oxpqTT9JggCnACHgG+
         MW1OH3pH8eVY5VbKm7Ali+dvI9kHHR7MP8L2y9LtwXAERqPPdofExn5AhLPz2C19/od3
         YH0xSRuXuKlsBX8jgzSmhlLFJNrd951vyoAq/JvRyQUThqzKmMlxIbGThe+of+w0gilP
         2LGw==
X-Forwarded-Encrypted: i=1; AL+hErHBth+wafZGbut1xBJjufSsKpBzwChKgs18+WZZ83e+2WgEPWDcLid0+YxMR1YEyjjjrmwG4nMoXjHI@vger.kernel.org
X-Gm-Message-State: AB4q+uHcya2jH8bNMOjKyqEAmheXnKbg/auFh+ZOFmMFlQOCQZ3Fys4X
	YfEpV++P2bazfc3GTTJfnfyrcHg+qG7Q8POvlWGzkVkQsLZozlY2ipDtyBH718yLrBZ6L9hs/YF
	nJbg+aYn+X/56Sida49ITTwTIfHHaXNvKuLld2rsyCQ==
X-Gm-Gg: AZFdTZeBh+8JohCJLRxeh3XF5imUiKD3FZ8xOgSUSMZ0Egq0zkE66orU4XIVF1G3OYj
	kgHeSmpFfBVmZxq706bVM6poCS0K59FFsBaCcSgjC63H5MKrJctRnKGPotV7dLXPnrAcRhR6Jee
	u0DqKgOj+A8/Cnzl8F25yT7Fk/sVYEu8L7FRQiHlCUcgK07YnfTA9gLOfZLFQ3z/QK2I5q61xjo
	iLby2PjUjzpq2fDYQQDY9tu6qKe6Wj/zTipf1h4ba82BArrns5LOK+2KX/20Hcfo96XQLOgYX37
	F7zZGv7rb0YSjjiVb98hvYW02w8+nm9NrzXAcrTEMLvbZxPhr654cW/zhCLiowGRYWHbyQway+s
	BT8fy5cyLaSO77E8BFF3Bz68iGd61L6kUn4wNL7JxbsAaHabeH9LCDCqou80JwXNION82Uvx+SK
	nHD+AhtzI67lUIucdso+/LUChGJk8KtvSBWdTy8QMS7iWtcy8eLuc1irPQ
X-Received: by 2002:a05:6000:112:b0:4bc:38c7:aad6 with SMTP id
 ffacd0b85a97d-4e04a07f9d1mr3543544f8f.36.1796817819147; Wed, 09 Dec 2026
 04:03:39 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-6-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-6-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:33:23 +0530
X-Gm-Features: Aa3M54pYACqgr4Q0aqZbWTnTvLCmz2_0oVW4lYPqd6qtv7J5Vp-Hun36hjJZTXk
Message-ID: <CAAhSdy1g+BF4Dt57RR5kPd6CTwJD1p9QCC1eVQ+xEcnGGyPgXg@mail.gmail.com>
Subject: Re: [PATCH v2 06/15] cpuidle/riscv, cpu/hotplug: Update name &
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

On Tue, Dec 8, 2026 at 2:01=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The RISC-V SBI idle driver registers its hotplug callbacks at
> CPUHP_AP_CPU_PM_STARTING, but its state name ends in ':online'. This is
> misleading because this state belongs to the STARTING section, whose
> callbacks run with interrupts disabled, and not to the ONLINE section.
>
> Change the suffix to ':starting', following the naming convention
> documented in Documentation/core-api/cpu_hotplug.rst.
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
>  drivers/cpuidle/cpuidle-riscv-sbi.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/cpuidle/cpuidle-riscv-sbi.c b/drivers/cpuidle/cpuidl=
e-riscv-sbi.c
> index eacffd4c02fe..94e9c54ebdd6 100644
> --- a/drivers/cpuidle/cpuidle-riscv-sbi.c
> +++ b/drivers/cpuidle/cpuidle-riscv-sbi.c
> @@ -144,7 +144,7 @@ static int sbi_enter_s2idle_domain_idle_state(struct =
cpuidle_device *dev,
>         return __sbi_enter_domain_idle_state(dev, drv, idx, true);
>  }
>
> -static int sbi_cpuidle_cpuhp_up(unsigned int cpu)
> +static int sbi_cpuidle_cpu_starting(unsigned int cpu)
>  {
>         struct device *pd_dev =3D __this_cpu_read(sbi_cpuidle_data.dev);
>
> @@ -154,7 +154,7 @@ static int sbi_cpuidle_cpuhp_up(unsigned int cpu)
>         return 0;
>  }
>
> -static int sbi_cpuidle_cpuhp_down(unsigned int cpu)
> +static int sbi_cpuidle_cpu_dying(unsigned int cpu)
>  {
>         struct device *pd_dev =3D __this_cpu_read(sbi_cpuidle_data.dev);
>
> @@ -175,9 +175,9 @@ static void sbi_idle_init_cpuhp(void)
>                 return;
>
>         err =3D cpuhp_setup_state_nocalls(CPUHP_AP_CPU_PM_STARTING,
> -                                       "cpuidle/sbi:online",
> -                                       sbi_cpuidle_cpuhp_up,
> -                                       sbi_cpuidle_cpuhp_down);
> +                                       "cpuidle/sbi:starting",
> +                                       sbi_cpuidle_cpu_starting,
> +                                       sbi_cpuidle_cpu_dying);
>         if (err)
>                 pr_warn("Failed %d while setup cpuhp state\n", err);
>  }
>
> --
> 2.43.0
>
