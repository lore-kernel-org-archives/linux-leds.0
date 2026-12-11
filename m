Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020205;
	b=hrD7GGMjXCAooZ8WI/yRaPe/eICRzMt6yndJGbSYUXvGMHKochM5B+q7/RdEdTW2bvvf
	 B0/psZjP3wqgWDmJgqwOsZMMHKwYpdXOg+FEh+bC0BZ3OpwVqrRsznyaKpY+OOcFq+5AB
	 xrwSIRj66FQ0Bzrn8Wn3ZjVe2MmKcDOSrBlu3Jbcz35ZsJWzZdP7ctzrVBV0MOuAJYIAo
	 TnBjMjF0Rbhnqk4ed8JvWR6qHUEkGTlXs6YES4k0UI6j2QBRCAtKPi+GMWiorpHwLGAFf
	 jL1Otv1muNGN7SZepb9ZP3fsrvapTkfG462LuO9JK229A/wdkP7AXALbhQafXGeyoHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020205;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=95Dbw5xQ9/6A/1CD5uzScXaaSiBUII6axaP5pz/d3cs=;
	b=yy52GI+gFHPWnXunc7zuSZO8tjGAkQErr0wsBVUrBqhkPzueUuc7md2uwY57VA3wDl55
	 5rTbkiDEHa0qeWqL0L1/rIhSH6Mia6HT4ZOYecY+l6Izt8oEhpvQtagOvYTXdWknzgewJ
	 3FyHzfPiN7mJ29/gWkR51+FnYAAJNZpcKY57rQRA0LkWnlpGvk3LuRhvOsGzxdW3dSIOg
	 vEvDT5LkItcAlrhZViu37UXQTqA+3ignFkL+2eQz9MQTlAtwwMwvoMSYdwQQugjmdXtrX
	 oXzKWvo6tDxMG7d/utZSeFoiyQDjDc8DlGpQ5WUeop0GvV5hbFA0P/gazNc4sJD8jxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F86Njr3r;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51CE1606A31A;
	Fri, 11 Dec 2026 20:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51CE1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F86Njr3r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797020204; x=1828556204;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=95Dbw5xQ9/6A/1CD5uzScXaaSiBUII6axaP5pz/d3cs=;
  b=F86Njr3rl2hMQQCotNfYdTtxKeyWT/+n+zmzJT6IbCDDfU/B1TaQsxhi
   KE1LJ7H0MiWVrPfVtbY0XubE0bAm6ajTWyArsFxvyd/IwPfUe7NVK70oK
   rLbmXUIOmDZGuToiVkWHlGDpHRR7EocYGSH3XysTk5KcprM3XFC1TuWY1
   +bK6yd+gfXoOsYqlPPA2KyTYzhDNTtz+IcE2E6NYUwe8efnXKJ4Uv7A2x
   Qvoi9A/7CiPlLgodQa9AMT1djPaX09IlOFQLsSUNug45DXvrvPUU6YnwS
   uUkXJUZsS3K65P3ggI6yZw8Qr2Ea2oH/P06VeezaiNjL4vSlz/dUT/nqI
   w==;
X-CSE-ConnectionGUID: dJ9bEYNqSvGZykMuEsvBZg==
X-CSE-MsgGUID: UKCNXDxBS2KW/3SAW/Wwpg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6032601"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6032601"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 12:16:43 -0800
X-CSE-ConnectionGUID: ozJr68kDS/SSIDX9popX3w==
X-CSE-MsgGUID: IzfXlAVeRqStAbWEO/bMOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16144224"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 12:16:38 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Hans de Goede <hansg@kernel.org>, 
 Henrique de Moraes Holschuh <hmh@hmh.eng.br>, 
 Qiling Zhu <kmatzkaczor244@gmail.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 ibm-acpi-devel@lists.sourceforge.net, Lee Jones <lee@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
 linux-leds@vger.kernel.org, vishnuocv@gmail.com, vsankar@lenovo.com, 
 Andrea Rabbaglietti <rabbagliettiandrea@gmail.com>
In-Reply-To: <20261203120704.41431-1-kmatzkaczor244@gmail.com>
References: <20261203120704.41431-1-kmatzkaczor244@gmail.com>
Subject: Re: [PATCH v6 0/6] platform/x86: thinkpad_acpi: Add a keyboard
 backlight auto-mode trigger
Message-Id: <179702019391.6969.2530938276720607446.b4-ty@b4>
Date: Fri, 11 Dec 2026 22:16:33 +0200
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Thu, 03 Dec 2026 20:06:58 +0800, Qiling Zhu wrote:

> On supported ThinkPads, Fn+Space can select automatic keyboard
> backlight control.  This series exposes that mode through the private
> LED trigger "tpacpi-kbd-auto", following the hw control trigger
> framework and its ideapad-laptop example.  The first patch fixes an
> out-of-range brightness value that was reported to make UPower stop
> tracking hotkey changes on a ThinkPad X9-14 Gen 1.
> 
> [...]

Thank you for your contribution, it has been applied to my local
review-ilpo-next branch. Note it will show up in the public
platform-drivers-x86/review-ilpo-next branch only once I've pushed my
local branch there, which might take a while.

FYI [if applicable to your patch], as per Linus' policy change, also
fixes are mostly routed through for-next unless the fix is for a
commit introduced in the most recent cycle or is clearly a regression
fix.

The list of commits applied:
[1/6] platform/x86: thinkpad_acpi: Report auto keyboard backlight mode as off
      commit: 7f87a9cf83b3b55e7f3958c973a94354082b7185
[2/6] platform/x86: thinkpad_acpi: Extract kbdlight notify helpers
      commit: 52ec4e028225d2544444cceeafadeff32f098ba3
[3/6] platform/x86: thinkpad_acpi: Don't poke keyboard backlight's LED core brightness
      commit: fe89dbc415687d4a9446cf47c8ffa8517e329c93
[4/6] platform/x86: thinkpad_acpi: Restore keyboard backlight level ourselves
      commit: 56b94d0313408d85089523b51fa78fc9ca3818d3
[5/6] platform/x86: thinkpad_acpi: Detect auto-mode capability via MLCG
      commit: 25c1d9f419a40eebe25b5d8a4fd325069ed803ab
[6/6] platform/x86: thinkpad_acpi: Add a keyboard backlight auto-mode trigger
      commit: 98cb5733b2254ada642ae2f42d83d790c9625018

--
 i.

