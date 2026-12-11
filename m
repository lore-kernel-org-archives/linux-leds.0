Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013519;
	b=noirobz6DpiSOEXWd04oY9ub7nAxp6G/k/vM49lAKs5hUkqXl+eKwFtHuAR2EqpVrPbb
	 96qMx73tb+quKxVxIcyyaYJs8SaLz94ANgvZ6KvK2SLXPliDd8KT+wLSvEk8OHEv81+uq
	 mPgoNTEZdyqo7RDETxl5YMVWoYLYxAkjBbOOLM/Av9krab6WC8kf5jSSlwPk7Fd431eBK
	 6sAk8O0P4vWuGwYxdJXkRMuC+XNSSr6qm/DODSazzq/+TakUR583Hftt8y3zVOjj14Xzc
	 yGgqd2G5cuEiV+vzjGCdePsW2zTH4DTnLVw6P6DCUYkXg91uLph2apy0qC+ECHBCcMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013519;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=hwwaqngRKtpvwJWpbXIE8iK9CC3DdxpXcU2f/Fjtsvo=;
	b=C+H1jfCkg/mjzp2ZjLKGJsN9gl20B5C5JcnmVZdnITCuINkIj3SeN6V8d125sTh5Omro
	 49Qt9bLOeHZnXKJ8J9JRGY56Wi1wo8pi7Ct1WBRFxUjUv1gnTPoF0po3FOWfOv7RC7Tx1
	 ZHgnae0yNsmus6TfDwo+WTDxOjC5DXtvh/rBDrm6ieBRL0DU28ZJA18tSCndN/RvKKTkQ
	 Jk7SqAb09DMD9VJUkn+CMEdKVzF6qLHyG5SriKEpSVok1E12Fxc7y4iAUuObpKrzpnKQz
	 HcPeJWlV966GWmkVQ4xN45b0m849XLVZY7ag93MbcXJ6rKV/Dl4dCiX89mHThaVIpcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=EGSIfNXg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2019A606B529;
	Fri, 11 Dec 2026 18:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2019A606B529
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=EGSIfNXg
ARC-Seal: i=1; a=rsa-sha256; t=1797013490; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=VTnGFshSYQUgrHExuZGTNCuT5B5CS77SgzMxyMSHSmZ8gDzHNR2U2/u2LDaYaovi5+LaosHcAvPCj2QQyPO8I692lixpXlY9CPNcbeqeYcNmhIuFc+Z6Uu/ooybA0FSMRYsnxYL0qMyyX24b61x3727kmJFvf9bwmYwuALZQMJU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797013490; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=hwwaqngRKtpvwJWpbXIE8iK9CC3DdxpXcU2f/Fjtsvo=; 
	b=FIchkpzuFHLPyRoLNsCeRdFl1yra9xzdcNAS6HZ/W0PTZWFYGcULqIUSWLEYDSSpRiqDSYnHU2XQozMlsTT0JQBQDxFKXt+zL4lFf29GpNPzOLzJm6eB/QrsVw2Qz8Cpv8sfDce987RzZGFo0jZ+s2CU8qYdMLf6t927LNV4C/0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=EGSIfNXgdrVIoZBUQ36YnAPkIxE7KPpzPEWGi0lJVpvXGTr3hy9ABZH+kYv1o4x4UJjLDdQrOc644P8zYoUq30KN37eUFzvd4it0cNe66/KF5SEiUoOwhDY+yLxBwZGf13RuSoZ6zRte2aEp/dAZClRqyxRJ9ZDkoNWKBNJuBDyVZ0Jj5fgRHu2mS4gEDaGOy9uN3N2ZEpBqAhnycSrmAPdU7tmzTzeJ/xZ2q1iPQkFZNt0uRgphGvKHz8OQXy20Yq3+YRFSCENsCea/LP0WHXAyLvJAOu/4RxqPotSw7JnGJrfNAGjCS1VNaaIpSYlhYrrrpEayOLP8/B/xnzX/3Q==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=hwwaqngRKtpvwJWpbXIE8iK9CC3DdxpXcU2f/Fjtsvo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797013482250447.16864950899435;
	Fri, 11 Dec 2026 10:24:42 -0800 (PST)
Message-ID: <f65ff1526ca4f026ed28f7f5f5d4468a81f6d858.camel@rong.moe>
Subject: Re: [PATCH v6 0/6] platform/x86: thinkpad_acpi: Add a keyboard
 backlight auto-mode trigger
From: Rong Zhang <i@rong.moe>
To: Qiling Zhu <kmatzkaczor244@gmail.com>, Ilpo =?ISO-8859-1?Q?J=E4rvinen?=
	 <ilpo.jarvinen@linux.intel.com>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>, "Derek J. Clark"	
 <derekjohn.clark@gmail.com>, Hans de Goede <hansg@kernel.org>, Henrique de
 Moraes Holschuh	 <hmh@hmh.eng.br>, platform-driver-x86@vger.kernel.org,
 LKML	 <linux-kernel@vger.kernel.org>, ibm-acpi-devel@lists.sourceforge.net,
 Lee Jones	 <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, Griffin
 Kroah-Hartman	 <griffin@kroah.com>, linux-leds@vger.kernel.org,
 vishnuocv@gmail.com, 	vsankar@lenovo.com, Andrea Rabbaglietti
 <rabbagliettiandrea@gmail.com>
In-Reply-To: <axtLDAoUSROyFOeF@ThinkPad>
References: <20261203120704.41431-1-kmatzkaczor244@gmail.com>
		 <3ece8cf6-46d1-0edf-e10f-f9b11e81d39b@linux.intel.com>
		 <axtLDAoUSROyFOeF@ThinkPad>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Sat, 12 Dec 2026 02:18:36 +0800
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-ZohoMailClient: External

Hi Qiling, Ilpo,

On Fri, 2026-12-11 at 09:05 +0800, Qiling Zhu wrote:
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

Yeah, hardening the trigger core is on my todo list.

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
>    restoring the level itself,=C2=A0and Mark's reply went along with that=
:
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
>    event as Fn+Space,=C2=A0so a suspend callback that writes 0 and still
>    wants the pre-sleep level back would need a second copy of the
>    level and a flag to keep the live one from following that event.
>    That is the bookkeeping I tried to remove.

Ouch, the extra events really hurts.

If not disabling the keyboard backlight on suspend were an issue, we
could fix it afterward. For the time being I believe it'd be better to
focus on the hardware behavior we've met, or else Sashiko is really good
at pushing us down rabbit holes of various hypotheses.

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
>    once kbdlight_suspend() is gone.=C2=A0
>=20

IIUC, this situation can only occur if a (software) LED trigger is
currently active. In this case, the LED core brightness is anyway
volatile, so we lose nothing significant.

> Using that gate would mean keeping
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
>=20
> By the way, the functional behavior of the series is unchanged since
> v4, and Sashiko's reviews of v4 and v5 came back without findings, so
> its results seem to vary from one run to the next.

That's because sashiko.dev recent switched from Gemini 4 Argon to Gemini
4 Neon. The latter is really keen to push people down rabbit holes. It
has pushed me down several rabbit holes elsewhere and made me very tired,
sigh...

>=20
> If I've misunderstood anything above, corrections are very welcome,
> as would be test results from other models, since my own machine is
> all I could test on. And if any of it should be changed before
> merging, I'd be glad to do a v7. Thank you all for your time and the
> reviews so far.

In conclusion, I think the series is good to go. If some models turned
out to be fragile, we could work around them later.

Thanks,
Rong

>=20
> Regards,
> Qiling
