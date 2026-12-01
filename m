Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130281;
	b=QvrgCrsRv9TmA6XvSJLljtjB5Wly+QFYwFBZhZx2W5lzgQ/lj+1UVFMy5gKNpnn/iBxp
	 BxT1fo5YSb0mL0doy/G7BI+EmG8LmbVCUN8746zbKro7Bk2QgOV9cKZFSYY3vgBYg8En/
	 0UkihMlZp1oZ6QYqLhXxPglvD8/2mDjJ24bpfh2IJzZzKJEoHAnVx/5bnZ5kbK9DmPc0A
	 xmwAmbsDdF7nRsQwzUMifMwRZweM8tU0linW095XrK1xryj3KYOYCjgVj6n7pHr+op7/7
	 aWH8zvJnN3QKuQhNJAmHx2JZllsGkVfW1Q4WN1OnYyLgsyv3f8qlMdnguSMUylN960A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130281;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=Eq0x0L/KWjl/1I1bXVjz0jZWsZlSI6K2qUL2odUMvtw=;
	b=fbmRBTIfrQg3VdM2qI3iafEEUcD7MOjoo9CAWdrOy1Ioo0nsuughnziZugzaEWx/uzwq
	 HZZ8xvmS9K3mO3XAZ7QBXyS61X/EuSCw60EWMp7iljJfcFnw3wckIGwyodb8fDzphxSF2
	 GiWLsw8S/77W8v3Ojw8ExHJ0UtPYwQhNQWoP5tHel7D9GYN7Ho0gu915O3dQAslg5Stup
	 2gm1WzSQKbeEvkpEw2PlkiRHnJA8BbDy1X+QWgQNo9dV7AFvaBQW23OahDzM4T4G9Nv3k
	 g6Mi2sR0cTdC6SUgWuIA5Z3WsyY7galJRV7vD+8HKC7PcDyQkAkkEYYXCeiIz0zBO1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A+fzLvsK;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B20C606A31A;
	Tue,  1 Dec 2026 13:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B20C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A+fzLvsK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796130281; x=1827666281;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=Eq0x0L/KWjl/1I1bXVjz0jZWsZlSI6K2qUL2odUMvtw=;
  b=A+fzLvsK+vUZMQGe9tS70f7ZovN7C3+X9r0zKZ8shepQwbSx13PggKUe
   WTytJ6GiwFcEoDGeabwmFJkgce/DEJCr4vvjQsjdvxbmOnvX3hfXVCYo4
   au9MfCznD4gT19vxki9A33DmT62wasYikaP/1kaiHjqQwT0p/3NceoJ25
   1a5H/QmcffopAkxN6VyIhVWhuHtXIwW7cCQt0OGApK8HHAOKRGDNzvAm/
   n/OuIsP49Y3hRMCizc4pS06vtEwFmQb9bNqYRpwRd0sjMV5eni7zSrdxP
   9xXyGtjmmzPeHGYAlmw1KrOXA2VfCCZXJ7v8ln2nZforgDgqvpH9KaugE
   Q==;
X-CSE-ConnectionGUID: P42amMToRT+HEftG59FnLg==
X-CSE-MsgGUID: EONLW9iPRruRMLVSnk3Tqg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5009983"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5009983"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 05:04:40 -0800
X-CSE-ConnectionGUID: gEDjoRVTRtaxuQQdsbIERQ==
X-CSE-MsgGUID: iAUiVyZ4Q9Gl6mkkmyia8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4694071"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 05:04:35 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Tue, 1 Dec 2026 15:04:31 +0200 (EET)
To: Qiling Zhu <kmatzkaczor244@gmail.com>
cc: Mark Pearson <mpearson-lenovo@squebb.ca>, 
    "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
    Hans de Goede <hansg@kernel.org>, 
    Henrique de Moraes Holschuh <hmh@hmh.eng.br>, 
    platform-driver-x86@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>, 
    ibm-acpi-devel@lists.sourceforge.net, Lee Jones <lee@kernel.org>, 
    Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
    linux-leds@vger.kernel.org, vishnuocv@gmail.com, vsankar@lenovo.com, 
    Andrea Rabbaglietti <rabbagliettiandrea@gmail.com>
Subject: Re: [PATCH v5 5/6] platform/x86: thinkpad_acpi: Detect auto-mode
 capability via MLCG
In-Reply-To: <20261130131252.80436-6-kmatzkaczor244@gmail.com>
Message-ID: <1992233b-7204-65c2-191b-ae3c47eda227@linux.intel.com>
References: <20261130131252.80436-1-kmatzkaczor244@gmail.com> <20261130131252.80436-6-kmatzkaczor244@gmail.com>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Mon, 30 Nov 2026, Qiling Zhu wrote:

> MLCG bit 20 indicates whether the EC supports the auto mode of the
> keyboard backlight (0 = manual levels only, 1 = auto mode available), as
> defined by the firmware.
> 
> Record it in tp_features.kbdlight_auto, for use when registering the
> auto-mode trigger in a subsequent change.
> 
> Link: https://lore.kernel.org/r/CABxCQKuEP5wMSstO0MK1MhaqXTKrPhUSN3V2mrE_42j4cXsXZQ@mail.gmail.com
> Signed-off-by: Qiling Zhu <kmatzkaczor244@gmail.com>
> Reviewed-by: Rong Zhang <i@rong.moe>
> Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
> ---
>  drivers/platform/x86/lenovo/thinkpad_acpi.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
> index 764b1efa6..c81f36775 100644
> --- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
> +++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
> @@ -363,6 +363,7 @@ static struct {
>  		TP_HOTKEY_TABLET_USES_GMMS,
>  	} hotkey_tablet;
>  	u32 kbdlight:1;
> +	u32 kbdlight_auto:1;
>  	u32 light:1;
>  	u32 light_status:1;
>  	u32 bright_acpimode:1;
> @@ -5105,6 +5106,9 @@ static struct ibm_struct video_driver_data = {
>  /* EC level that selects the auto mode for the keyboard backlight */
>  #define TPACPI_KBD_LIGHT_AUTO_LEVEL 3
>  
> +/* MLCG bit that indicates whether the EC supports the auto mode */
> +#define TPACPI_KBD_LIGHT_AUTO_CAPABLE_BIT 20
> +
>  /*
>   * Cached EC level, including TPACPI_KBD_LIGHT_AUTO_LEVEL.  All state
>   * tracking compares EC levels; the auto mode is translated to a
> @@ -5189,6 +5193,9 @@ static bool kbdlight_is_supported(void)
>  	}
>  
>  	vdbg_printk(TPACPI_DBG_INIT, "kbdlight MLCG returned 0x%x\n", status);
> +
> +	tp_features.kbdlight_auto = !!(status & BIT(TPACPI_KBD_LIGHT_AUTO_CAPABLE_BIT));

Why the BIT() isn't in the define?

> +
>  	/*
>  	 * Guessed test for keyboard backlight:
>  	 *
> 

-- 
 i.

