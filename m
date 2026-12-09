Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817798;
	b=So++7JnraxolxBrzuvdAZQvt+r43z6tQUNkOUEBbXTI2DcuREDsgJZXgNlIPRtIhgUHT
	 nlQ/1n1MzV7Szy+mWTqjbhFjkA2dmCqWhE6nbSjlSOtBlPniLjhrCIjAVWfYmGp3AsAPb
	 soGdpJt/SJy2WnB50ov5vfMwm/fihNG2DklIT9STHmW90Qts+WVICo1LdHRDvZZRVvPBP
	 VucHXae7g4OYnWI3co81DrWdwfzkys630yF/eOVuysYSXCKjel9NZVc/Zu5lTbIesJnHC
	 MLzYSoMQVzuzQZarNj2nE10Yksp4nbF5Xj6U5NDwdivTnGl2CEjVz8cz8NQX54FkRAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
	b=K7d8fzZtUW36IK6qu7J4Vk8C/tH8WK4BcQRfDa0z8ToW0ZTsaz8KYB6QnKhGk88CKOh+
	 ecbgTBO4eA52pAPO7jENsV8hex7GGb/IXGbVO+qvQZEwYgFVf2AGA4yTmRD0nLQ9eIrzs
	 Phu9RLuWX6Ax7LCWhP/G1kIySTJ0HSYWKsYkOP70o+f+B7FHZGUQZ/BNiopYsQb6H3Liu
	 BxT5m0K5RUv5D2K8835p+4LnNyV7dy/4X5jKfSGMvz0mGfxGfwwi3gH27oPkYMkkTH85f
	 /xbScBY2yFnMbL8h2UPNR0o+/zf/mNbnZF1iWbb0Su6fVxVLsmtQUgKPfMlArCtPSIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b="Pt/g2EUM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA5D606A33C
	for <linux-leds@vger.kernel.org>; Wed,  9 Dec 2026 12:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCA5D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Pt/g2EUM
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c553eed3da8so90744266b.1
        for <linux-leds@vger.kernel.org>; Wed, 09 Dec 2026 04:03:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817796; cv=none;
        d=google.com; s=arc-20260327;
        b=VN8n6x5pgIEDoOm2QsNgwL6s2cigJkkuA892rD4hFZ5ns5pqNXVVPjp+ihfr85yvqD
         MJLuoYe3aHlZE9iEqEmNwtVqTJIBXnyCZQGmWrYdQVXcP4yfx76W7QmUjOWYcm/jat18
         UXRQGpRIJfpIetI4tL5SDbZ43VgyszJGRpHZhVblyr2Ve901V42ERjHzVJ7jxGhlhNjg
         Xpb7BPptOufURhkBlAbCo+bJTD241tiIxxZsy3nN9sVJ4oo5vxvGVSwgG90HxdNQXf/8
         sHgQsuTj9xCxYPWU95kYAs7xMkAzX47jM0UWiuQyTfXEhD6M+MMV5g1wEugIrBEE7qOB
         uaZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        fh=MSAhxCf+MAeUzgw9KfYIHnEjb/6TH1GlCUlkL5O9oC0=;
        b=qgrOXj03XL+xQooDpPZ4tmtSdhoKlKwQ2/Sj/0PYHERHafz7N0sCtPCP73E/fx/Yp4
         FNu6QXCEd7Yfad2eff1NTR1TlqItxhgWFjOWE+3nZ7IsThCeQfeL6aPg7PcltbfnfSkH
         bJiSLmcrGRyOS1p3G7kwjE5BKn+aNVS0zPQXT25wHHksBiAL5ejWt6NGTO9QB6oSgsRV
         UWi5zSUjpD4qOYo5I7HFPNHy2IqDQ2IFzKIHdhgzajRTrnJ5zxrfc+c67rWCYYh6wR2M
         IT1KlADgbE9MF3l+ZhQ4WR2cScANEIik6DhaS2e4R74+wKkVS/thUtaQoxF7iBdQWYE/
         50pw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817796; x=1797422596; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        b=Pt/g2EUM+CFOoFb5XOCL7KOY2fdI1WUfzIyDxoD2klrUufbkfxMPUWVANtwKsvv1F5
         vPcGhPQKNprkpLPSG7bXBxINwS2a849Gj6IHpqLMDCdEiMdklH2J42dRAaG+1jXIpGSJ
         bjTKssei1kYVgIRQZhYZ7uwt6KtRBJPjOlSdllwwPzF9EPSwTH2/dlZDAejwO2lQgcYP
         Ur42TdwOyvpkYujawsygIVRkYMxcX6kA2nWyA7WPea6CBoanwErpAIQkOzRn2eENUcxU
         +P7AZdlKh6zwtL+lrQGdgW54fNvqJja4U7fHCmO6eJJ1Y8qZ4siv/iSvStmkcPnXnW+C
         WVYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817796; x=1797422596;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        b=C+ZkPhTSiecN/jN3raPeKYeIo2zPMeTb9xjX2ky4vYsTLZ4+5po67uKPYqEW6eWa1s
         /6E19mdAlVDf3+QP17T6lec3X2pUDv4fu5g9lSgvv8C48FODIZkdQx2RjCcXJ4KTkWLX
         wqIOqZXtWBPbIXkFMGc6nPQdCM0EOfosbnAwoGbVSvldUMzMuSdvJDMfgIgwcW+RkqdK
         pVwtFcURg5j6dK+9pwCaNn9tf0xlfcoJbg4Cbho+ncFj7RjypUUoqtMb4etEVaRE7Dvn
         wVPQ0d5vol1TO2LCBsNwyYVs86wbKVIJBRwgm+OlxLU9JE9l8IGrvTSQ/tjULlVaZNge
         8RvQ==
X-Forwarded-Encrypted: i=1; AL+hErFMIGfZrGzsQMTPZZh9yJhNK4RL3GNtwBlmQXy4QJ8JJkCM2rEDlAh0gO7SYil8ezv/lmFnftFNy1eA@vger.kernel.org
X-Gm-Message-State: AB4q+uGJBYgnIjSIv6kdDdGiCcEjoBAhK10iSEHqXkLAKYfOfVkHe65g
	ozdvIepfmVrjHTDkPlaah145uClFI8W1j5bOieRCzAjwbybx/WrY2B7hxWtK48xiErlmPQIE73K
	pr9ybG6XJsYWcrG2sLs6akWOsCErqst6OQ531pr7P2Q==
X-Gm-Gg: AZFdTZeYVAJvBCeqMQTPYu1PcKtjOpFRXmUPLlYb0ShvMxqIEVndHgVDCCmdFQcjMeT
	KzplYjP6KJNMAhCKZ5biGtdxSp1CH/KXgMsYEfQ2CmDLhoBA913WC5s7RZfPfLpQKG0klsDNi66
	xZ/7vsbCFd25tV75nzi4vb7H1tqybRhQ0BWCJs2nYPaxOpCNncR4TFP3pmBdudrOfA2ZbUG6MJx
	DUz7ROCe51NLpRsXMiLDoRVcd+6CIE/Cd6z2u6ojVWUOQDw0yllPaPzRPO5SXJfgv6Lw49QavWc
	Vr/HOXTzp7OYaHDxaaLIjgTGfLdakzChna5XtIFJY5CiMg4kSJ7B+0nQckX09TQkj+cPlcoyP4g
	iyooKYNazNEl8kKFap07nJprfA7AQ1EuFn7L+wCM2ScVFtTnwj6SUBP0wd+mLDFWOFDW4HEVIgW
	NerqTqbItL6ikBOnO5ozSAoOLmrHsj6r0bwyhfhCC5lgMoQGWxUnTu3xc9iK2lsEqwY4GlRWnFM
	rzfz+4=
X-Received: by 2002:a17:907:96a1:b0:c55:93b8:9de5 with SMTP id
 a640c23a62f3a-c55961d3cc0mr182454066b.1.1796817795872; Wed, 09 Dec 2026
 04:03:15 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-3-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-3-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:33:00 +0530
X-Gm-Features: Aa3M54q_KFHDejAGFs26CrKYwgUkrBkfpaV9bwrqftCO7l2wKOkIiTdU_f1Vr0o
Message-ID: <CAAhSdy0+dtXG8SW57i1bgv13CMzSZPoQvAu5tdRk6z85Kh8m1A@mail.gmail.com>
Subject: Re: [PATCH v2 03/15] riscv, cpu/hotplug: Update name & callbacks to
 match their hotplug states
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

On Tue, Dec 8, 2026 at 2:00=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The cpuinfo CPU hotplug callback is registered at CPUHP_AP_ONLINE_DYN,
> but its state name is "riscv/cpuinfo:starting". This is misleading
> because the 'starting' suffix denotes the earlier, interrupts-disabled
> STARTING section, and not the ONLINE section.
>
> Rename it to "riscv/cpuinfo:online", following the naming convention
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
>  arch/riscv/kernel/cpu.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/arch/riscv/kernel/cpu.c b/arch/riscv/kernel/cpu.c
> index af84b97af3a1..2eb4bd346f30 100644
> --- a/arch/riscv/kernel/cpu.c
> +++ b/arch/riscv/kernel/cpu.c
> @@ -192,7 +192,7 @@ unsigned long riscv_cached_mimpid(unsigned int cpu_id=
)
>  }
>  EXPORT_SYMBOL(riscv_cached_mimpid);
>
> -static int riscv_cpuinfo_starting(unsigned int cpu)
> +static int riscv_cpuinfo_cpu_online(unsigned int cpu)
>  {
>         struct riscv_cpuinfo *ci =3D this_cpu_ptr(&riscv_cpuinfo);
>
> @@ -221,8 +221,8 @@ static int __init riscv_cpuinfo_init(void)
>  {
>         int ret;
>
> -       ret =3D cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "riscv/cpuinfo:sta=
rting",
> -                               riscv_cpuinfo_starting, NULL);
> +       ret =3D cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "riscv/cpuinfo:onl=
ine",
> +                               riscv_cpuinfo_cpu_online, NULL);
>         if (ret < 0) {
>                 pr_err("cpuinfo: failed to register hotplug callbacks.\n"=
);
>                 return ret;
>
> --
> 2.43.0
>
>
