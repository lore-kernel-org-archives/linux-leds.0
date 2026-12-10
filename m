Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897534;
	b=vZkwR7Sz3sdSjAaSmopjGGUTsuDwua359cBTes1b6UkTonDMG9nXbCTKcLBjmHCMLYZn
	 r6C5F58JEyzLgKXhk5XVdGpvn23FYrlbtoG3XVaZYNyGhU1twl3flVXGn+yG9B584rY3l
	 4yNnIpn42KX3Bi1IKFqD2X3rnamRbWSw9xX8sFGXhBp8LouuJ4fO394ZzVHwO5tVasOCm
	 105XLsLEZ+TKDxB4c2QCM/M2EwvCT6M04JrhaQZTsk8tMEyMWGpxP20Je/HQ13ZeJmCAg
	 QK1n4KN6RTDZ8Ber6KXMMNOGBdMbFCQg/cSVRwoZ/z8P76SveBe4p90GykQju2aaQnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897534;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=SLgZkoY+W1uMSq3Q9AR+V8mf4cKRq1p+q34YzljxZNs=;
	b=v5W61M1hjCBFAAKt+GxoEW/n60kD6PVGKqovkNPAFTiroHsOEaMFnzR2GMyxUF35obIR
	 jDu3YDyDWfqTaqscDGZKmLxByNQzL6WDfKCRLar3STNLwlMQaf78VhG5IC3FAcXiMjS5B
	 e+WPKWd65myHfyvIn7hGK0Q8SWdPs7So6IS9Wtc6DShGyibfjzHhslPCJb5xZXVDFsD00
	 JoAsIbALL8sMMyBGXmI1zpmN3VNqCPWGlEeKELSzDK5rEva4cQ+QBTeYXc4qy7CO9PskW
	 EqruWfv+V5f+VN6qbciD3SW6jpjJj07vdfhY0C/BornaHGMmE3bBAyAkyJmTsLAXVGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WRb9xvjH;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C119E606A682;
	Thu, 10 Dec 2026 10:12:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C119E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WRb9xvjH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796897534; x=1828433534;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=SLgZkoY+W1uMSq3Q9AR+V8mf4cKRq1p+q34YzljxZNs=;
  b=WRb9xvjHwSGvhjkZvj3Wc+22UYOQrXzT+fiD6Dg4w//ls01IBr4arXwF
   MQ2fO4RjmDAZjEno7/IzhOEGMxANpxBdKtlL7Dk421ErXvr15Hxp7zmpy
   zcwZQGcK43+uWfUw85r1isCe2hvCcSIAU1DVcDclfGUR8iD/z5RVlWLt3
   UC6r2i3S1ka5LzyWgDJpSVvwVs709FuPb0pJCbYvIPGKT9XsAn3s8cNd5
   P0rGOiusSziTf9EFfaoGahnug5slyepUjrPnUz/8R7So1QfOARQhKIqt/
   dw8U+KQiNHAFsayAk1Bh0gVL5I4TwGLg8Ja8jOnat0m+Zbf82ww8l240D
   g==;
X-CSE-ConnectionGUID: IiqoLMJDT+uN5FsePfFyWQ==
X-CSE-MsgGUID: +oQvQNiMRBGyw2eAnJtgOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5934218"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5934218"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 02:12:13 -0800
X-CSE-ConnectionGUID: 57pBh8d3QR6F/jFkf7jvFw==
X-CSE-MsgGUID: wGfUfSOSQXaeWsEODWubUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15577557"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 02:12:08 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Thu, 10 Dec 2026 12:12:04 +0200 (EET)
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
Subject: Re: [PATCH v6 0/6] platform/x86: thinkpad_acpi: Add a keyboard
 backlight auto-mode trigger
In-Reply-To: <20261203120704.41431-1-kmatzkaczor244@gmail.com>
Message-ID: <3ece8cf6-46d1-0edf-e10f-f9b11e81d39b@linux.intel.com>
References: <20261203120704.41431-1-kmatzkaczor244@gmail.com>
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

On Thu, 3 Dec 2026, Qiling Zhu wrote:

> Hi all,
> 
> On supported ThinkPads, Fn+Space can select automatic keyboard
> backlight control.  This series exposes that mode through the private
> LED trigger "tpacpi-kbd-auto", following the hw control trigger
> framework and its ideapad-laptop example.  The first patch fixes an
> out-of-range brightness value that was reported to make UPower stop
> tracking hotkey changes on a ThinkPad X9-14 Gen 1.
> 
> The patches:
> 
>   1/6  Report auto keyboard backlight mode as off          (stable)
>   2/6  Extract kbdlight notify helpers                  (refactor)
>   3/6  Don't poke keyboard backlight's LED core brightness (writes)
>   4/6  Restore keyboard backlight level ourselves       (sleep/wake)
>   5/6  Detect auto-mode capability via MLCG             (groundwork)
>   6/6  Add a keyboard backlight auto-mode trigger         (feature)

Please check what sashiko has to say about this series.

--
 i.

> A few notes on the design:
> 
> - The auto mode is EC level 3 and not a brightness, so it is reported
>   as 0 to the LED core.  The trigger is registered when MLCG bit 20
>   says the EC supports the auto mode, and it is attached by default if
>   the EC is already in auto mode when the driver loads.
> 
> - 4/6 drops kbdlight_suspend() and has kbdlight_resume() write the
>   cached EC level back on every model: with thinkpad_acpi unloaded,
>   the firmware turned the backlight off for s2idle and hibernation on
>   my machine, and the EC came back at its previous level after s2idle
>   and at 0 after hibernation.  No LED_SUSPENDED gate is kept: this LED
>   does not set LED_CORE_SUSPENDRESUME, and with the suspend callback
>   gone I do not see what would set the flag for it.  With 1/6 on its
>   own, a backlight that went to sleep in auto mode comes back off
>   after resume on kernels that still use the LED core suspend/resume
>   path; the rest of the series restores the level the EC had.
> 
> - kbdlight_brightness now holds the raw EC level, including the auto
>   mode, rather than a brightness; a comment above the variable says
>   so, and the name is unchanged.
> 
> Changes since v5:
> 
> - 5/6 defines TPACPI_KBD_LIGHT_AUTO_CAPABLE_BIT with BIT(), as Ilpo
>   suggested; the name is kept.  No other code change, and the
>   Reviewed-by tags are unchanged.  Sent following Ilpo's suggestion on
>   the timing.
> 
> Changes since v4, in short: 2/6 now contains the changes to the notify
> helpers that 4/6 used to make, 4/6 shrank accordingly, and 5/6 dropped
> a redundant comment.  Details are in the v5 thread:
> 
>   https://lore.kernel.org/r/20261130131252.80436-1-kmatzkaczor244@gmail.com/
> 
> Testing was done on a ThinkPad X1 Carbon Gen 14 (linux-next
> next-20261030): the software paths, the trigger following Fn+Space in
> and out of auto mode, and suspend/resume from manual levels and from
> auto mode.  S3-capable models and other models are still untested, and
> testing there would be very welcome.  One observation from testing
> with a desktop session: KDE's power management can write back the
> keyboard brightness it last knew about after resume, so a level
> written directly through sysfs may be replaced by it.  The series also
> applies cleanly to the current linux-next.
> 
> The checkpatch.pl --strict warnings I see are for three commit IDs that
> are missing from my shallow clone.
> 
> This series was developed with LLM assistance; I reviewed every design
> decision against the framework sources and validated the behavior on
> real hardware myself.
> 
> Thank you all for your time and for the reviews of the earlier
> versions.
> 
> Regards,
> Qiling Zhu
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
> 
> base-commit: 7649ba73f9e7e1e04d0b46213e39c79ae09dd55c
> 

-- 
 i.

