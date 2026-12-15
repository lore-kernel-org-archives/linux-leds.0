Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345985;
	b=kD6JvXuaV5lhiYiZHT0b3CKQ7o3XhKYLB3I3DPe7kriyR18oLenhaNpfRXTlgOKuYOOT
	 CTcF4UxAZLpBVwgLoqeDJ92f4xD0D17cwdzdA7cwTbb3ozP/n5iHq+66t5w6VWUEBJkGC
	 nUdRF3d1gAMkrN2QwXeVrCJHaCn2ViGFMKkfyczRu3yg+iktGcyXPEq/qQvZAVh1cDC03
	 5b3BT1N/LPYTmVjGZ2dJ4eJEXqzYzYvoOs72J8m9Y0r3mS4ah17DMhVOgbUMddh2aC/+P
	 4EUCYz36ad4KxjZM7S53L7FHoY/PBRivZFJNjm1SPDxktx+f/7Y8zKa9dvIjPtGUTTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345985;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-AI-Review-Draft;
	bh=aDYj03f8gZ/Dpkc94FtT83GE6OXXDBCJn21ukseHhC4=;
	b=Xy15tM1R9P6+Z9X9Rp3XCXTRBAGWzQ69CC6Fwm3UQPpukCoOhUXy9rfclBSpc+ZHqGOz
	 Ebsnt5J2WBFcF6FpK4RJ3WjH6h8eu6V0tslUQsgd9SWLseJp93VXUvSVTqUMCq13+Gz4W
	 aTT4PmE8BmDIcE/v+1phtVsn2y47xgXow91xdyh/oqNwH24KixxKQv/qpWjW6us54m5kl
	 veW7rM2SJcXkLaEZQvB7dMaxFS3god5DaKdi1UHGEVvz/+dq1iVNq+2+KDIUYBvvK2hQi
	 jd5sn3AUwzUZEZ7CqSHKrhThlGejYfjkreVz9E0spml8EveskHCAlbgsFBZU8/ZTs/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TxiyTUoF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87370606A31D;
	Tue, 15 Dec 2026 14:46:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TxiyTUoF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A6721F01564;
	Tue, 15 Dec 2026 14:46:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345985;
	bh=aDYj03f8gZ/Dpkc94FtT83GE6OXXDBCJn21ukseHhC4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TxiyTUoFkd+0GAkqyglaPeINWmtufbDVZvYrcb8hPPGnI+NSRvzzIYcIidl0CrqYN
	 qhUjaH1btp0kyVG8CIvUH2gKfsCSMrAzGLVxxB3/C/L0MJcGkJoO5WPIFxT9Q5t+84
	 ORSp9LPjeVQHFnOE3kFxsMui6npwscnze89zRZzkcijmFgiaWo/fsOtLvBT4Lxmu77
	 ATgJ7dmMRVDAgJH30u8tqzZMh17jgycnUFhVmqdGdCdUX0iCeCAuBCsVkxPr1tEJOX
	 tunqRrns3QxG+/SpHj16PtR+SW9XkoPTTZpRk500p+xTjTa/qEDUUKxmHdisgbCdve
	 oKEqelUhwmNnw==
Date: Tue, 15 Dec 2026 14:46:17 +0000
From: Lee Jones <lee@kernel.org>
To: Markus Probst <markus.probst@posteo.de>
Cc: Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev
Subject: Re: [PATCH v2 4/4] leds: Add driver for disk leds in synology devices
Message-ID: <179689859434.50849.13114356620266677521@kernel.org>
References: <20261204-synology_disk_leds-v2-0-12815785ff8b@posteo.de>
 <20261204-synology_disk_leds-v2-4-12815785ff8b@posteo.de>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-synology_disk_leds-v2-4-12815785ff8b@posteo.de>
X-AI-Review-Draft: <20261204-synology_disk_leds-v2-4-12815785ff8b@posteo.de>

--- checkpatch.pl (1 issue) ---
Line 43: WARNING: please write a help paragraph that fully describes the config symbol with at least 4 lines
----------------------------------

On Fri, 04 Dec 2026, Markus Probst wrote:

> Synology uses an atmega1608 microcontroller as led controller for disk
> leds via the I2C bus on its NAS devices. This adds the driver to control
> those leds.
>
> Successfully tested on a Synology DS923+.
>
> Signed-off-by: Markus Probst <markus.probst@posteo.de>
> ---
>  MAINTAINERS                        |   7 +
>  drivers/leds/Kconfig               |   9 +
>  drivers/leds/Makefile              |   1 +
>  drivers/leds/leds_synology_disk.rs | 453 +++++++++++++++++++++++++++++++++++++
>  4 files changed, 470 insertions(+)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index d4fc9f48db34..ef1db5f95a37 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -27144,6 +27144,13 @@ F:	drivers/dma-buf/sync_*
>  F:	include/linux/sync_file.h
>  F:	include/uapi/linux/sync_file.h
>
> +SYNOLOGY DISK LED CONTROLLER DRIVER
> +M:	Markus Probst <markus.probst@posteo.de>
> +L:	linux-leds@vger.kernel.org
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/leds/synology,disk-leds.yaml
> +F:	drivers/leds/leds_synology_disk.rs
> +
>  SYNOPSYS ARC ARCHITECTURE
>  M:	Vineet Gupta <vgupta@kernel.org>
>  L:	linux-snps-arc@lists.infradead.org
> diff --git a/drivers/leds/Kconfig b/drivers/leds/Kconfig
> index 7ec2c8d78542..f8d543971847 100644
> --- a/drivers/leds/Kconfig
> +++ b/drivers/leds/Kconfig
> @@ -332,6 +332,15 @@ config LEDS_WRAP
>  	help
>  	  This option enables support for the PCEngines WRAP programmable LEDs.
>
> +config LEDS_SYNOLOGY_DISK
> +	tristate "LED Support for disk leds used in Synology devices"
> +	depends on LEDS_CLASS=y && LEDS_CLASS_MULTICOLOR=y
> +	depends on I2C=y
> +	depends on RUST
> +	help
> +	  This option enables support for the led controller for disk leds in
> +	  synology devices.

Please capitalise 'LED' and 'Synology' here, and consider expanding the
help text a little to describe the hardware (e.g.  the ATmega1608 I2C
controller) and the module name.

> +
>  config LEDS_COBALT_QUBE
>  	tristate "LED Support for the Cobalt Qube series front LED"
>  	depends on LEDS_CLASS
> diff --git a/drivers/leds/Makefile b/drivers/leds/Makefile
> index 4d4b089156e2..0c53186e819a 100644
> --- a/drivers/leds/Makefile
> +++ b/drivers/leds/Makefile
> @@ -91,6 +91,7 @@ obj-$(CONFIG_LEDS_SC27XX_BLTC)		+= leds-sc27xx-bltc.o
>  obj-$(CONFIG_LEDS_ST1202)		+= leds-st1202.o
>  obj-$(CONFIG_LEDS_SUN50I_A100)		+= leds-sun50i-a100.o
>  obj-$(CONFIG_LEDS_SUNFIRE)		+= leds-sunfire.o
> +obj-$(CONFIG_LEDS_SYNOLOGY_DISK)	+= leds_synology_disk.o
>  obj-$(CONFIG_LEDS_SYSCON)		+= leds-syscon.o
>  obj-$(CONFIG_LEDS_TCA6507)		+= leds-tca6507.o
>  obj-$(CONFIG_LEDS_TI_LMU_COMMON)	+= leds-ti-lmu-common.o
> diff --git a/drivers/leds/leds_synology_disk.rs b/drivers/leds/leds_synology_disk.rs
> new file mode 100644
> index 000000000000..6ae60bc89cac
> --- /dev/null
> +++ b/drivers/leds/leds_synology_disk.rs

This needs a Rust review.

-- 
Lee Jones
