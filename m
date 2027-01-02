Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899234;
	b=OSydRq8Lj3f6wZf2Z+SZ8kwvogmKXDhntlSC3gLcNGe8v+oOMKn/RkCKp1PWldbSkudm
	 QdbkkRQ6iNn6Zobal0vZ2DTqupTD3mMcGJzl+K2nx0OzHaeBemWGuLus40w0Ud5CnEy/w
	 hHgdmmH/AnQlv7lo2Z+FVbhS6ZVv1TImrgiZnj+XhnINmXpPPnW9vh4nvhBRMY3yYiwGr
	 ixE80C/rsBQJrsmn4494l29jSi9aumN38S8J3Yyv/eCLl8DbWUk9GIcL8laur+C8Nhugo
	 lgERVXeST3KgkoZHgAGuBMgNehArM0qwXcWu0f3PP/BNGveuQcPWNnq5Hhk3EgGT66g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899234;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0zT/TqGKth8y/jMkB+qjwyNd0b+3Bnp3BAl/nCivrOQ=;
	b=FAsz+ZBXIkwVT3i2UOD7yvmQdkcaUbhg1mNnoI9Fdu4tmeGC0ft9OheuHPyxIOP4i2kS
	 njYRuOBQ5gthZLkMEOEOtj24Uj6EnLxFVaqTvaH+zP4dqRtfy836U6V5dLJwlIlNtURnd
	 fO6WDgE+pRFR36oZNM06iNrF7JdkxuBCXoxyLsDr06qLpcp7lgAKEe+tNyxGCe5ultcG2
	 A6mr7ibLifZb1YwFI6FYa7kSTVwY2pm4j0tf62psN5DTBJTgwNPHUisGrY0N6lCYNTypn
	 KwjvD5dfsO/RY6byGfUoIPah0fbf8qsonQW96xjSQLdVS6eNWrG1WkHbjC9NR4Oarbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izEWxYXi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C695A606A31F;
	Sat,  2 Jan 2027 14:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izEWxYXi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5754B1F000C4;
	Sat,  2 Jan 2027 14:13:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798899234;
	bh=0zT/TqGKth8y/jMkB+qjwyNd0b+3Bnp3BAl/nCivrOQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=izEWxYXiFHwBs9pneUikP+48LWIkhY6da2o3CmqElYgfL6KKC2gt0dLMiFXVNlMK8
	 O+JqMwlNU5iLMk6Kja5+6Vaw8X3o4OM45+wyKSJrTsPqxMuL7JLOQGwvR0bC9lZCJd
	 y5z/j0n20T3PTWHe24lmBmC4kN6MPPQ8XkyLHx51FXngxUuybkspj3r/T4t/+cn05K
	 8uU86gkcSrRYcx8U9JaiJJB49iGJe311IbOfl3zQRnWiqfDahXJq4ILbROHBtZmt6I
	 BCy84rQz21PMzmMg0HmhRl7ax4up8nXw7k9o14J/9Nz18dtEWGR+RVSoZSrJ3txhX8
	 WGwa6GfetQ8uA==
Message-ID: <sashiko-outbox-295512@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/4] leds: rgb: Add driver for SPI driven WorldSemi
 WS2812B LEDs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Utsav Balar" <utsavbalar1231@gmail.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20270102140204.c890994975fe298c@lapis-mainline>
References: <20270102140204.027e74fabc082e1e@lapis-mainline>
 <20270102140204.c890994975fe298c@lapis-mainline>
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
Date: Sat, 02 Jan 2027 14:13:53 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] leds: ws2812b_probe() does not check spi_max_transfer_size()
  against buf_size
- [Medium] leds: ws2812b_probe() does not validate SPI speed, mode, or
  bits_per_word
- [Medium] leds: ws2812b_probe() uses high-order contiguous kmalloc for
  ddata->leds
- [Medium] leds: ws2812b per-LED suspend/resume and unbind cause O(N^2)
  SPI traffic
- [Low] leds: ws2812b_probe() accepts empty chains and enables vdd
  prematurely
--

commit a7926458a00520f9e2ac559c91d35871c6021e78
Author: Utsav Balar <utsavbalar1231@gmail.com>

leds: rgb: Add driver for SPI driven WorldSemi WS2812B LEDs

This commit adds a multicolor LED driver for chained WorldSemi WS2812B
(NeoPixel) RGB LEDs driven via an SPI controller's MOSI line.

Link: https://lore.kernel.org/r/20221212045558.69602-4-gch981213@gmail.com

> diff --git a/drivers/leds/rgb/leds-ws2812b.c b/drivers/leds/rgb/leds-ws28=
12b.c
> new file mode 100644
> index 0000000000000..c32c020d74832
> --- /dev/null
> +++ b/drivers/leds/rgb/leds-ws2812b.c

[ ... ]

> +	led->mc_cdev.led_cdev.flags =3D LED_CORE_SUSPENDRESUME;
> +	led->mc_cdev.led_cdev.brightness_set_blocking =3D ws2812b_set;

[Severity: Medium]
Can setting LED_CORE_SUSPENDRESUME on each LED cause O(N^2) SPI traffic on
suspend and resume?

led_classdev_suspend() and led_classdev_resume() run once per LED, and
ws2812b_set() unconditionally transmits the full chain buffer. For a
1024-LED chain (12,544 bytes, ~32 ms at 3.2 MHz), N full-chain writes take
over 30 seconds on suspend and queue 1024 items onto the global ordered
leds_wq on resume, starving all other blocking LEDs.

The same fan-out happens in led_classdev_unregister() on unbind or probe
rollback, because ws2812b_set() writes the full chain even when the LED's
encoded words did not change. Implementing driver-level dev_pm_ops for a
single chain transfer and skipping spi_write() in ws2812b_set() when
led->wire[] is unchanged would avoid this.

[ ... ]

> +static int ws2812b_probe(struct spi_device *spi)

[Severity: Medium]
Should ws2812b_probe() validate spi->max_speed_hz, spi->mode, and
spi->bits_per_word?

The fixed 4-bit encoding in ws2812b_encode() and the 1024-bit reset
sequence require a 3.0 to 3.2 MHz clock, MSB-first bit order, and
continuous 8-bit transfers. __spi_setup() silently clamps spi->max_speed_hz
to the controller maximum when it is 0 or exceeds what the controller
supports, leaving slower controllers or non-DT instantiations outside the
WS2812B timing window with no error.

SPI_LSB_FIRST also reverses bit order inside each byte, and SPI_CS_WORD
causes spi_split_transfers() to split transfers into 1-word chunks with
pauses. Rejecting speeds outside 3.0 to 3.2 MHz, non-8 bits_per_word, and
incompatible mode flags during probe would prevent silent wire-protocol
corruption.

[ ... ]

> +	device_for_each_child_node_scoped(dev, node) {
> +		if (!fwnode_property_read_u32(node, "reg", &cascade) && cascade < WS28=
12B_MAX_LEDS)
> +			num_leds =3D max(num_leds, cascade + 1);
> +	}

[Severity: Low]
What happens when no child LED nodes are defined and num_leds stays 0?

ws2812b_probe() never checks for an empty chain, so it allocates a
reset-only buffer, enables the vdd regulator, transmits 256 zero bytes, and
succeeds with zero registered LEDs while leaving vdd powered on. When child
nodes exist with invalid reg properties, it also powers on vdd and runs
spi_write() before ws2812b_register_led() rejects them.

Validating child positions and rejecting num_leds =3D=3D 0 before enabling =
vdd
and issuing spi_write() would avoid powering hardware for an empty or
invalid configuration.

> +
> +	ddata =3D devm_kzalloc_flex(dev, *ddata, leds, num_leds);

[Severity: Medium]
Can devm_kzalloc_flex() here turn into a high-order contiguous allocation
that fails on fragmented systems?

Each struct ws2812b_led embeds a full struct led_classdev_mc (~500 bytes on
64-bit kernels), so num_leds up to WS2812B_MAX_LEDS (1024) requests a
512 KB to 1 MB physically contiguous kmalloc block via devres, exceeding
PAGE_ALLOC_COSTLY_ORDER starting around 65 LEDs and wasting memory on
sparse chains.

Unlike ddata->buf, ddata->leds[] is never passed to SPI DMA. Allocating
struct ws2812b_led per child node with a small bitmap for duplicate
position checks (or using kvcalloc()) would avoid high-order kmalloc stalls
and -ENOMEM probe failures.

[ ... ]

> +	num_words =3D num_leds * WS2812B_NUM_COLORS + 2 * WS2812B_RESET_WORDS;
> +	ddata->buf =3D devm_kcalloc(dev, num_words, sizeof(*ddata->buf), GFP_KE=
RNEL);
> +	if (!ddata->buf)
> +		return -ENOMEM;
> +	ddata->buf_size =3D num_words * sizeof(*ddata->buf);

[Severity: Medium]
Does ws2812b_probe() need to check that ddata->buf_size fits within
spi_max_transfer_size(spi)?

For up to 1024 LEDs, ddata->buf_size reaches 12,544 bytes. When a transfer
exceeds the controller's limit, spi_split_transfers() silently splits it
into multiple transfers instead of returning an error, introducing
inter-transfer pauses that corrupt WS2812B bit timings or trigger the
280 us reset latch mid-chain.

Checking ddata->buf_size against spi_max_transfer_size(spi) and
spi_max_message_size(spi) during probe would fail unsupported chain lengths
explicitly instead of producing garbled LED output.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102140204.027e=
74fabc082e1e@lapis-mainline?part=3D4
