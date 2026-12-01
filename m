Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123981;
	b=VL8emi7NdBn/mFuXf0XwY+zH9g4dvXDdcH6oy9+7LjdRTldCtAqKP0j+NVztbLI8EMG/
	 LrblJLkXZM2+fX04WWmjtn5/jZn2USbIgpdRpJ5TOlhWhkz3NWYLv2Izix6vxoXdkSIRQ
	 stCBsjypnuZnru6KdpXN3LKnAoHYEMmhuQMGeE7NBfdcmg7hB2e7ZCddVRlvkyRvmwPdZ
	 ROMp6gTP443pz/zSwbg2d65hxo7OJKs8nmXqwnGT14Agrpk4h5N1MuT/V2QSQ5k6nXuiA
	 rbbVZKgZ86kqFJqFCWMeg/wn9cPMtuRSXi+9hzNLR9ewz1PK/Kxy3sBHu04QPsTrW9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123981;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5ZV7thRVQvF5BDC5PWzuPfMBpTLHh8uzAYBatrmDBK4=;
	b=47KyU8MVHjW7JNlhHVaIo8uDxRe5QCvSPrUITi/1NI1QCRctDIumzZ0AjvaGzrLKCgYs
	 TqA9gqbeRq7TT5lH6T2IP7LUfd6SWnzcuNdyGU6OaJtlwo6zAZo7jFmtmqldP4nxRy32g
	 jpfH6ltR5v/h+McBYU1BcgPjmF1QctktWsKgiheVMpXlJ8IbWv+4agfLfYZKUj4u8eJqG
	 k5iqZMUTqUVuKRzQ++18sJzWHGHv3NlS3wkfRkxF8tGvtn7FyWwGDILnvFXBxtEO8TpzE
	 a6P90iEN8keeYXEVzidLFot237TzaJfYTjulBKBg0WRH+lmffsyR+X4KQJxHbMEV49w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFjabF9j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FFA5606A31A;
	Tue,  1 Dec 2026 11:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFjabF9j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97B641F000C1;
	Tue,  1 Dec 2026 11:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796123980;
	bh=5ZV7thRVQvF5BDC5PWzuPfMBpTLHh8uzAYBatrmDBK4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FFjabF9jJlP3XDt0USNPnGQAbM6VzahYTEUN31PQxph0qjDi+86e0dN8VdfmakZz9
	 zXMoDphpUHGywzlr0BkMxYT2JYqSBVc7pHEpy2LPT2yfxcrivvkfM7tu1Uhez/Icni
	 rFEIVGKJBMaROhf3XiX6Ena+cPXvUQPLMC0MX7gCp1Dxjq1SqqSsqwdW9jROVRPN1O
	 kOtoIc4EoFZJSFVgx7fqb1byPy4wtbThzVKEoeaKHu+MLsb++biYZEUtQGVIIMgHTl
	 s52NJ1EAsrA9ALAMzblbiehfNVTPCuuZ/6ykxT5LhLykGmpoEE+l5TS00/cmr/b9Ts
	 H66tNmvcMIXgQ==
Date: Tue, 1 Dec 2026 11:19:35 +0000
From: Lee Jones <lee@kernel.org>
To: Qiling Zhu <kmatzkaczor244@gmail.com>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>, Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Henrique de Moraes Holschuh <hmh@hmh.eng.br>,
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
	ibm-acpi-devel@lists.sourceforge.net,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	linux-leds@vger.kernel.org, vishnuocv@gmail.com, vsankar@lenovo.com,
	Andrea Rabbaglietti <rabbagliettiandrea@gmail.com>
Subject: Re: [PATCH v5 0/6] platform/x86: thinkpad_acpi: Add a keyboard
 backlight auto-mode trigger
Message-ID: <20261201111935.GN90630@joneslee-mac.roam.internal>
References: <20261130131252.80436-1-kmatzkaczor244@gmail.com>
 <20261130150444.GD90630@joneslee-mac.roam.internal>
 <aw2XQemQqNQBPjFw@ThinkPad>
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
In-Reply-To: <aw2XQemQqNQBPjFw@ThinkPad>

On Mon, 30 Nov 2026, Qiling Zhu wrote:

> Hi Lee,
> 
> On Mon, Nov 30, 2026 at 03:04:44PM +0000, Lee Jones wrote: 
> > How did you create this cover-letter?
> > 
> > Where is the diff-stat?
> 
> Sorry about that, and thank you for pointing it out.  I wrote the cover
> letter by hand and sent it together with the patches from git
> format-patch, instead of starting from the cover letter that
> git format-patch --cover-letter generates, so the shortlog and the
> diffstat were left out.
> 
> For the record:
> 
> Qiling Zhu (6):
>   platform/x86: thinkpad_acpi: Report auto keyboard backlight mode as
>     off
>   platform/x86: thinkpad_acpi: Extract kbdlight notify helpers
>   platform/x86: thinkpad_acpi: Don't poke keyboard backlight's LED core
>     brightness
>   platform/x86: thinkpad_acpi: Restore keyboard backlight level
>     ourselves
>   platform/x86: thinkpad_acpi: Detect auto-mode capability via MLCG
>   platform/x86: thinkpad_acpi: Add a keyboard backlight auto-mode
>     trigger
> 
>  drivers/platform/x86/lenovo/Kconfig         |   1 +
>  drivers/platform/x86/lenovo/thinkpad_acpi.c | 183 +++++++++++++++-----
>  2 files changed, 142 insertions(+), 42 deletions(-)
> 
> I will start from the generated cover letter from now on.  If you would
> prefer a resend or anything else, I am glad to do that.  I am still
> learning the upstream conventions, so thank you again for the
> correction.

Thanks.

This is super helpful for maintainers trying to figure out if they need
to take notice to a given set or not.

-- 
Lee Jones
