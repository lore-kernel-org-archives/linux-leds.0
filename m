Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346782;
	b=DQFsFuY+KF5fPPCHm2fOAjYtJOUSB6hxWlo+GyGAjo6zTH8mkEB+i3LXN9ej+RZO2rei
	 DphrkZTzKO5PFfziQnHujEX1zrGJ0lV0mmPcaHV3bqvlwdUPeD30nti63lFkXORMG54Hd
	 xEm9IosNJP7S6M+P84e7DePTkQGLNOX7r8DWbhD3lACgrXFCEbujWP8v4cE6tagpNwG0s
	 zCDg90Mb/Z6T0rxbl1jpIPOnBlz8aKjA08sSAoepd7p82iz+lKEAAdLt7ujgJ4fUHDGO/
	 3ilAza9TtOSjdrzRZhrgDnOmeqMoA4bm5Mk4m5+y7qIyzzDi0iDUNS2rk26j9UmZskg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346782;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=akQESVYKwPGN7S9XB+YQBUQgfOeYnRZBZIIsTFl4mgc=;
	b=en4M0TOgoC31TJ6ficTg3yUSydxj4NC5qX/Bws8EFWSQhzhB9e2n/Lwym8qE7fNRELBS
	 w09VgSbgvWSi8nXqvJZr43brRQhg1Rj3ZxuFmQsysJLESlm8mPGV9HpeAKKJz+54Rcsex
	 lgctHm7Ygd/QaKKVF284xWKxRmK6LRoV5RZ3WqQNDW02ermFu0Sw/nmYmyKMvI+lLVc0K
	 ujrPwbA/nhucjq0E8ks7n1Ya/aTlZEaDSZXbpDe+Ny5E2KNzIajWfmZliqQ4mbZDdJZH7
	 wZhpqvWXNpR0lZIH6du6+iLxeZdd3iIAjHpgbL+XiKfkUajdzOPr9hQjigx1Z95AsIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BgBTAY+9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54492606A31D;
	Tue, 15 Dec 2026 14:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BgBTAY+9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 037B31F00936;
	Tue, 15 Dec 2026 14:59:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346782;
	bh=akQESVYKwPGN7S9XB+YQBUQgfOeYnRZBZIIsTFl4mgc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BgBTAY+9sWs+hVwUVkYdd0WqmQU/W84zIvsDfE87v/zeHGS1UYG6U5+Njs3EzXg3F
	 N5nvpfVyFEK/UnlKqZdbiH44a/SHFaFQWG6VTnHDfgyFKCOQ7EpObnn/Mm1TALQibG
	 L6Xr+oF3d8h91iRAF4fkenCLxC//5hJX+VHIo7/UHYR729T3D/BOBCfYpzoklZH7/O
	 8nplD6Rx4nxYQfzYRisRyFyng3n7d1yxTG68yJ6xbo+k+qs0m7SKK2Khnas15V1BC9
	 MChkVFRr7bYKHDs/gn4iN34tFzSZtuHcqHvZX6E7EjW1wHQP7WHHqUHQGmQ1o+qVnN
	 vp9mRu8NaN09g==
Date: Tue, 15 Dec 2026 14:59:38 +0000
From: Lee Jones <lee@kernel.org>
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
	mfd@lists.linux.dev, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v8 3/4] mfd: aat2870: Convert to use OF bindings
Message-ID: <20261215145938.GC4353@kernel.org>
References: <20261204060605.20688-1-clamor95@gmail.com>
 <20261204060605.20688-4-clamor95@gmail.com>
 <sashiko-outbox-249210@kernel.org>
 <CAPVz0n38607froq2HMBi_A8zzbyeviU4dbAp8eKy7szX_Fhahg@mail.gmail.com>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAPVz0n38607froq2HMBi_A8zzbyeviU4dbAp8eKy7szX_Fhahg@mail.gmail.com>

On Sat, 05 Dec 2026, Svyatoslav Ryhel wrote:

> пт, 4 груд. 2026 р. о 08:26 <sashiko-bot@kernel.org> пише:
> >
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [Medium] mfd: aat2870: unchecked NULL of_node in aat2870_i2c_probe()
> > - [Low] mfd: aat2870: unused MFD_CORE select and missing OF Kconfig
> >   dependency
> > --
> >
> > commit 8eae6697bf7acb1c55037a0723f2cae6756c9ef2
> > Author: Svyatoslav Ryhel <clamor95@gmail.com>
> >
> > mfd: aat2870: Convert to use OF bindings
> >
> > This commit converts the AAT2870 MFD core, regulator, and backlight drivers
> > to use Device Tree bindings and gpiod helpers, removing platform data
> > support and the MFD cell registration table.
> >
> > > diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
> > > index c7ff8997beb15..889155282b82f 100644
> > > --- a/drivers/mfd/Kconfig
> > > +++ b/drivers/mfd/Kconfig
> > > @@ -130,7 +130,6 @@ config MFD_AAT2870_CORE
> > >       select MFD_CORE
> > >       depends on I2C=y
> > >       depends on GPIOLIB || COMPILE_TEST
> > > -     depends on GPIOLIB_LEGACY
> > >       help
> > >         If you say yes here you get support for the AAT2870.
> > >         This driver provides common support for accessing the device,
> >
> > [Severity: Low]
> > Should MFD_AAT2870_CORE drop select MFD_CORE and add a dependency on OF
> > (or OF || COMPILE_TEST)?
> >
> > The driver no longer uses the MFD core API after switching to
> > devm_of_platform_populate().  Without CONFIG_OF_ADDRESS,
> > devm_of_platform_populate() compiles to a stub that unconditionally
> > returns -ENODEV, causing aat2870_i2c_probe() to always fail.
> >
> > > diff --git a/drivers/mfd/aat2870-core.c b/drivers/mfd/aat2870-core.c
> > > index 5d43fd1da96e9..f5409dd91efb3 100644
> > > --- a/drivers/mfd/aat2870-core.c
> > > +++ b/drivers/mfd/aat2870-core.c
> >
> > [ ... ]
> >
> > > @@ -347,60 +307,27 @@ static int aat2870_i2c_probe(struct i2c_client *client)
> >
> > [ ... ]
> >
> > > +     ret = devm_of_platform_populate(&client->dev);
> > > +     if (ret) {
> > > +             gpiod_set_value_cansleep(aat2870->en_pin, 0);
> > > +             return dev_err_probe(&client->dev, ret, "Failed to populate cells\n");
> > >       }
> >
> > [Severity: Medium]
> > Can this populate the root Device Tree node and leak child devices if
> > client->dev.of_node is NULL?
> >
> > Because aat2870_i2c_driver retains .id_table, an I2C client can still bind
> > without a Device Tree node (for example via sysfs new_device).  When root
> > is NULL, of_platform_populate() falls back to of_find_node_by_path("/")
> > and populates top-level DT nodes under &client->dev.
> >
> > On unbind, of_platform_depopulate() skips cleanup when parent->of_node is
> > NULL, leaking any devices populated during probe.  Dropping .id_table or
> > returning an error when client->dev.of_node is NULL would prevent this.
> >
> 
> Should I drop .id_table? Since this driver was set for removal due to
> lack of in-kernel users I see no benefit in keeping .id_table. The new
> device using this driver (LG Optimus 2X P990) I am going to upstream
> relies on device tree.

No complaints from me.

-- 
Lee Jones
