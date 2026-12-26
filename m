Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286447;
	b=IuZkCwUjxK4txE0GaK9FIrZ3LO0tE2+1gFYv7gmtPJZ5AHEdEnZB3znoQAU3lhVZOmBP
	 8uB52fGeW/yySZDCYEdvawzbekoE1oKZzJmRz44q4FDQelUZ69+pEXyg7b8V/j6tknYKZ
	 J1flYE0j3tyRR1WousFEjbqp7UdNy2juEl7qOSP5yohrB4czA9ISaZnphw5q5TXtkrqgK
	 y70eyTbtUrXAYKpOzuhw1axJzHXXl88bYcV9q9wmuQ1/NWt19h+iE7ELklXzGdjxSeq6U
	 vXRLeJCbcnzyA7GcVB4Hs+VOG7hiXLSl2+OxStfXnGw3PS/A1gXQ1QIDnZYcO2N+tRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286447;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1JR+03A4vpgSRkkYCDMs5cnXcIAfqfG/gRLbaReJ3l0=;
	b=brUCj23S5X6LGAGIPno45Ymxr2dZnLH+J85vHkeuZoqV63OSolaRkA3seepqM9AKbuEJ
	 ZvTw2IDl+MEgIDBhhOJXFto8g+MYyi9Nyxua7W7rU7dGlGb2FYfmmwmAGUgi40LZnxKWS
	 FhrllwzB/Q3we1gU/nikzmUaBToJLLp78CtFFWh8GwsnNN/mvglTmN7bvxAoAjZJSMTXn
	 CtVemPdxuDc7eyPAiH2Mfa81Mxd6b9uNXi+Mj5kWB1jpSNVc/zclHQyjxGV/RzgXUq0gN
	 FpkpHo7Z9cpvyPfJW0V1w0G6725SWHtG73BkO/ETgeAesrXS+fHvr9kk+tYzhGCogpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Owr2MxoF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9671606A329;
	Sat, 26 Dec 2026 12:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Owr2MxoF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 384821F000DB;
	Sat, 26 Dec 2026 12:00:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798286447;
	bh=1JR+03A4vpgSRkkYCDMs5cnXcIAfqfG/gRLbaReJ3l0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Owr2MxoFihIN/FizVoOWHByCEVrP8KkTiRLVf8v/dJ+j0jIwoOb9+RvjvrSEaFWYc
	 F0LfkXyAYIbf7DN6qKundcg9Rb2htsHqm88LXxwLQkHQl1YTMpTH7rM9a0dzChRYTp
	 qzUhPQWRRZh0wElaZXRvnqqqVpe9ILIvLhxf//e1noIDf3SgugTQBZSYWWYVLYAFec
	 qW9p5Ym91Y7YRw7k+WuIXjazNFLh+3g5mhVYIqMdTqFrFT1RLZwi0rOls4m4qNwbOs
	 4NAGi4nhLRrjw9OH2xbLvmSK6OfQXhT7VrbOSHDQdvbnZ+CvFcULOVb9FeWkXxJvOh
	 kzTm/QHf3ktLg==
Message-ID: <sashiko-outbox-288893@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/4] mfd: sec: Skip IRQ handling during sleep without
 an IRQ chip
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: linux-leds@vger.kernel.org, mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261226-regulator-s2mpb02-v5-1-85b0775f4213@gmail.com>
References: <20261226-regulator-s2mpb02-v5-0-85b0775f4213@gmail.com>
 <20261226-regulator-s2mpb02-v5-1-85b0775f4213@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 12:00:46 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] mfd: sec: sec_mfd_add_devices() clones and mutates static
  mfd_cell arrays
- [Low] mfd: sec: missing Fixes tag for 153ae5c52b70 child IRQ resource
  regression
- [Low] mfd: sec: inaccurate commit message claim about wakeup-source at
  360d15d6ef6f
--

commit fb00914b17bb3037c4329ed82e22e155554ed8ed
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

> mfd: sec: Skip IRQ handling during sleep without an IRQ chip
>
> Moving disable_irq() and enable_irq() outside device_may_wakeup()
> made the PM callbacks call disable_irq(0) and enable_irq(0)
> unconditionally regardless of device_may_wakeup() for PMICs with
> no interrupt specified. For example, at that commit the
> Origen S5M8767 and SMDK5420 S2MPS11 nodes already had wakeup-source;
> without interrupts. The I2C client got IRQ 0 and sec_irq_init()
> returned success without registering an IRQ chip.

[Severity: Low]
Is this example accurate about the state at 360d15d6ef6f ("mfd: sec-core: F=
ix
IRQ handling after resume if this is not a wakeup source")?  Neither the
Origen S5M8767 nor the SMDK5420 S2MPS11 node had wakeup-source at that
commit; it was added later by commits 765210e19859 ("ARM: dts: exynos: enab=
le
PMIC wakeup from suspend on Origen4412") and a145cc05cb2c ("ARM: dts: exyno=
s:
enable PMIC wakeup from suspend on SMDK5420").

Saying they already had wakeup-source also contradicts the previous sentenc=
e,
since that commit exposed those boards specifically because they were not
wakeup sources yet.

> An IRQ number alone is not sufficient either. S2DOS05 can have
> an interrupt specified but sec_irq_init() returns NULL for it.
> The driver must not disable a line it never requested.
>
> Clear the saved IRQ number when no IRQ chip was registered and skip
> both wake and interrupt operations in that case. Also omit child
> regmap IRQ resources when no IRQ domain exists (cloning the cell
> array only if any cell carries an IORESOURCE_IRQ resource, and
> clearing resources only on those cells) so mfd_add_device() does
> not expose raw chip-local hwirq offsets as Linux virq numbers, and
> track enable_irq_wake() success so resume only disables wake when
> suspend actually enabled it. Drop the stale @irq_base, @irq_data
> and @wakeup kernel-doc entries for previously removed members in
> struct sec_pmic_dev.
>
> Fixes: 360d15d6ef6f ("mfd: sec-core: Fix IRQ handling after resume if thi=
s is not a wakeup source")
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>

[Severity: Low]
This also fixes exposing raw hwirq offsets as Linux virq numbers when no IRQ
domain exists, which was introduced by 153ae5c52b70 ("mfd: sec: Add rtc ala=
rm
IRQ as platform device resource").  Bundling that with the 2014 PM sleep fix
complicates backporting to stable kernels that predate it.

Should the child-resource fix be split into a separate patch with that Fixes
tag, or at least include:

  Fixes: 153ae5c52b70 ("mfd: sec: Add rtc alarm IRQ as platform device reso=
urce")

> diff --git a/drivers/mfd/sec-common.c b/drivers/mfd/sec-common.c
> index f8525645c7301..362d5825f43ab 100644
> --- a/drivers/mfd/sec-common.c
> +++ b/drivers/mfd/sec-common.c

[ ... ]

> +static int sec_mfd_add_devices(struct device *dev,
> +			       const struct mfd_cell *sec_devs,
> +			       int num_sec_devs, struct irq_domain *domain)
> +{

[ ... ]

> +	/*
> +	 * Without an IRQ domain, mfd_add_device() would treat regmap hwirq
> +	 * offsets as raw Linux virq numbers.
> +	 */
> +	cells =3D kmemdup_array(sec_devs, num_sec_devs, sizeof(*cells), GFP_KER=
NEL);
> +	if (!cells)
> +		return -ENOMEM;
> +
> +	for (i =3D 0; i < num_sec_devs; i++) {
> +		if (sec_mfd_cell_has_irq(&cells[i])) {
> +			cells[i].resources =3D NULL;
> +			cells[i].num_resources =3D 0;
> +		}
> +	}
> +
> +	ret =3D devm_mfd_add_devices(dev, PLATFORM_DEVID_NONE, cells,
> +				   num_sec_devs, NULL, 0, NULL);
> +	kfree(cells);
> +	return ret;
> +}

[Severity: Low]
Can this use static const mfd_cell references instead of cloning and mutati=
ng
sec_devs at probe time?  MFD drivers are expected to keep cell definitions
static const rather than making temporary copies for dynamic amendments.

Clearing resources and num_resources wholesale on any cell matching
sec_mfd_cell_has_irq() would also drop non-IRQ resources if a cell ever mix=
es
resource types.  Since each PMIC table here has at most one IRQ-bearing chi=
ld
cell, using static const cell arrays for the no-IRQ case avoids both the
temporary allocation and blanket resource clearing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-regulator-=
s2mpb02-v5-0-85b0775f4213@gmail.com?part=3D1
