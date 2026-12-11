Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008454;
	b=cE5QkQEYb1MXrjyoy54djEcsGy5RwdJBfMRN6XwmynLgj51gdvYlX/VNOgiCTJ3EfJmm
	 rKbI9X+cVvES/g57QeOFwBTrv/6RQFWppSn+Agph6Bagxu3ydOYnf37/jxZo5n7eTfeul
	 Iv9fyEUsszke6bFSe5wThgTlbpR3nTaCWDTEIznLcQyUes0MeQCQJihlqJtuQ9j+9pwSt
	 3oidhDxgF8hAYvrTs7C8uAFTsUGHMy33NXYckFOo+sPZ0xr4/n1oMTeoZpmHWD+LrCcf/
	 wXigw++drBEyuCA0eHrK8mfdZdf/C0peJ3n7cpOh+hOq4UNdZ0+3rbq3uvA9m63TIJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008454;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=k/3VWgnFrhUR3BnrqAwb8ZhZCofVN/YuQnhaZ4jg8EY=;
	b=fbBWSrU4FDUicsJF7xIGdvTVTzeKoEAvk6itUDPDBhwSrUp3SjxeO5QYtw6SHqHT3kWb
	 yFzuAICG4a7xAdxEGHBWpzNcZAb/l/gsoIQYKL8ZFgPtjglrWNjEVBWNYkH1Ti2CMO6dU
	 cpoFfwq7X9LcLRHonK8QGEprdPfU5zI0qzw57qJ5kHBVoYzTZM65xxxbZHFQToN/Il5SQ
	 GqfGU+UA3oeGFsK9WwYj777sYaQDyltuRP8y+KAU4ipANnq7s35yuhEkICOtJ/38cbg2c
	 /EOvOTzLYnhbRLTtN+2orePY1xFwqXoIK9zTk2IT6CuMBa3kBGfgYBOor/ExLyVFPKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gB5KQRHK;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B74606A31A;
	Fri, 11 Dec 2026 17:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0B74606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gB5KQRHK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797008454; x=1828544454;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=k/3VWgnFrhUR3BnrqAwb8ZhZCofVN/YuQnhaZ4jg8EY=;
  b=gB5KQRHKGOQG6Uxv2nSmrqJVSOqHjfoPDtYj39UhJS0ou34hTrdS+Ww+
   4jGv8yY4t3cokV2arH4ofVVO0vBUWkOsa4owJYQlTVGOW/MjbK751o2xc
   z30pYs+tq7q/H52/fem1guCTUysGI4a9ZBGhhaD4822BxXHimGnGFtPmV
   1+W0sajjTf+DPHzt5/bdIoKxkEYj7GHKn6qunpdyEz9zfnWWaEbDG3RWi
   l6tRK0dNOZcOAH7n5jWCUkVsXu3v6qIEsvzzZ4CwobqQShvLOGJ9Qmvxy
   WlcZrljCteJ6yGyrCQyE4B1MlalQbETZJchlIgg9xCghobrYTlCOk6O91
   A==;
X-CSE-ConnectionGUID: ako5YXPaTb6k6sb1Qhld0g==
X-CSE-MsgGUID: 7nmruTQLQKuYBInvhW6DzA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5885071"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5885071"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:00:53 -0800
X-CSE-ConnectionGUID: sBlpAznBTvOXjU06jdnfxQ==
X-CSE-MsgGUID: plaZhmMrTMyJlaPyv5BmFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15871678"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:00:48 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Fri, 11 Dec 2026 19:00:45 +0200 (EET)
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
In-Reply-To: <axtLDAoUSROyFOeF@ThinkPad>
Message-ID: <260a4a90-2017-7a87-a1a3-d32a87d611c6@linux.intel.com>
References: <20261203120704.41431-1-kmatzkaczor244@gmail.com> <3ece8cf6-46d1-0edf-e10f-f9b11e81d39b@linux.intel.com> <axtLDAoUSROyFOeF@ThinkPad>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-932587720-1797008445=:1256"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-932587720-1797008445=:1256
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Fri, 11 Dec 2026, Qiling Zhu wrote:

> Hi Ilpo,
>=20
> On Thu, Dec 10, 2026 at 12:12:04PM +0200, Ilpo J=C3=A4rvinen wrote:=20
> > Please check what sashiko has to say about this series.
> >=20
> > --
> >  i.=20
>=20
> Thanks for the pointer. I went through all six findings and have not
> changed the code for now. The two on 6/6 look like the deferred trigger
> transition that Rong and I discussed earlier. The four on 4/6 are a mix
> of the intended trade-offs and cases I can't verify on my machine; my
> current understanding is below.
>=20
> 6/6:
>=20
> Both findings are about the deferred transition in the trigger core:
> the worker reads the state flag before taking trigger_lock, and
> ->activate() runs after a synchronize_rcu(), so a second key press or
> a sysfs write inside that window can be overtaken by the stale
> transition. Sashiko raised similar races for v1 and v2. Rong and I
> discussed them in the v2 thread, and my understanding of his reply
> was that he would look into a workaround in the trigger core's worker,
> and that this series need not wait for it:
>=20
> https://lore.kernel.org/r/c1bfa5151bbe73977725305613842f94616a8dbb.camel@=
rong.moe/
>=20
> I also don't see a good way to close the window from the driver alone,
> since as far as I can tell the activate callback can't distinguish a
> stale hardware-initiated activation from a user's own trigger write.
> The ideapad-laptop wiring uses the same deferred activation pattern,
> so a fix in the trigger core would cover both drivers.
>=20
> 4/6:
>=20
> 1. Backlight left on in sleep where the firmware doesn't turn it off.
>=20
>    This one is a behavior change: the driver no longer writes 0 at
>    suspend. It follows the v3 discussion, as I understood it: v3
>    already left the turn-off to the firmware on machines with the auto
>    mode (Mark reviewed that); Rong then suggested removing
>    led_classdev_{suspend,resume}() on all models, with the driver
>    restoring the level itself, and Mark's reply went along with that:
>=20
>    https://lore.kernel.org/r/8184c823-eb90-4b71-9892-4e8eeec143fd@app.fas=
tmail.com/
>=20
>    I still think the trade-off is reasonable, although it relies on
>    firmware behavior that I have verified on a single machine. My
>    reasoning is that the firmware seems to own the backlight already,
>    as Fn+Space works without the driver; with thinkpad_acpi unloaded
>    it turned the backlight off for both s2idle and hibernation on my
>    machine; and when the support was added in 2015, its author
>    reported that the BIOS turns the keyboard backlight off by itself
>    on resume from suspend and hibernation (I can't tell from his
>    wording whether the firmware turns it off on the way into sleep, or
>    just doesn't restore it on the way out):
>=20
>    https://lore.kernel.org/r/201512281548.14411@pali/
>=20
>    I was able to test s2idle and S4, as the commit message says.
>    Should an older model turn up whose EC keeps the backlight on in
>    sleep, a quirk for that model or series seems more reasonable to me
>    than keeping the suspend path for the machines that don't need it.
>=20
>    The above is about keeping the turn-off itself. On my machine a
>    software write that changes the level comes back as the same 0x1012
>    event as Fn+Space, so a suspend callback that writes 0 and still
>    wants the pre-sleep level back would need a second copy of the
>    level and a flag to keep the live one from following that event.
>    That is the bookkeeping I tried to remove.
>=20
> 2. set_brightness_work not flushed.
>=20
>    A write left pending on leds_wq can run after the EC transactions
>    are blocked for S3 and S4, fail, and be lost; resume then restores
>    the previous cached level. s2idle doesn't block EC transactions, as
>    far as I can tell. That alone didn't seem to me a reason to keep a
>    suspend callback.
>=20
>    As for an LED_SUSPENDED gate: a check on the flag would have no
>    effect in v6, since I don't see anything that sets it for this LED
>    once kbdlight_suspend() is gone. Using that gate would mean keeping
>    a small suspend/resume callback, and my understanding of Rong's
>    reply was that such a gate may not be needed.
>=20
> 3. Stale cached level written back.
>=20
>    The cache is updated by every driver write path and by each 0x1012
>    event that reaches its handler, so a change the firmware makes
>    without such an event would leave it behind. I haven't tried the
>    hotkey_source_mask configuration. From the code it looks like the
>    NVRAM poll thread reports the key through the same
>    tpacpi_driver_event() path, so the cache should follow Fn+Space
>    there too; if a change went through neither path, the old read-back
>    at suspend would indeed have kept the level restored at resume in
>    step with the EC.
>=20
> 4. HKEY notification during sleep.
>=20
>    On my machine 0x1012 seems to come from Fn+Space and from software
>    writes through MLCS; the firmware's own turn-off and restore at
>    sleep doesn't appear to raise it, since after S4 the pre-sleep
>    level is still restored. So I haven't seen this happen. If some EC
>    does report its sleep transitions this way, a separate pre-sleep
>    copy could protect the level used for resume.
>
> By the way, the functional behavior of the series is unchanged since
> v4, and Sashiko's reviews of v4 and v5 came back without findings, so
> its results seem to vary from one run to the next.

It's LLM, so the results wary from run to another...

=2E..And I do not assume sashiko is always right which is one of the=20
reasons why it's not sending all its review to pdx86 contributors.
I also do know it can write entirely bogus claims with convincing
words so one really has to know the stuff well to discern where it goes=20
off the rails (e.g., it often states things about HW it doesn't know, but=
=20
just extrapolates wildly and talks as if such thing exists like everyday=20
things).

If you think its findings were not useful(?), it's fine as a conclusion.

> If I've misunderstood anything above, corrections are very welcome,
> as would be test results from other models, since my own machine is
> all I could test on. And if any of it should be changed before
> merging, I'd be glad to do a v7. Thank you all for your time and the
> reviews so far.

--=20
 i.

--8323328-932587720-1797008445=:1256--
