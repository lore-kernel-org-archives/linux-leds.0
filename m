Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951152;
	b=QxheG4vUZMBoYMUzqmUAZPypNKEG+AA9krtwt8pfzqFUvicg1nN/jF5xTUJr4NinmoH/
	 BenTtmxbkbek/WBV/VWLo6AwBzqkN97BzQoa4hcVBkIG+HFFTY9gwdEih8Nb2SGubH6dN
	 CrFOcJVqgAxzCdWRghhdh6ezvZigMsvcuUxeiVmhD6kqCmViC+4wWtULgLbJXqEzemICF
	 UmDzb0P31iH2LcSVDeOUoPwhjjjKezcQo7B/V0I3Fhcp7kfvJrMCL7O7xitLl64oBoux+
	 0NI5Dx+oUXmONlCN2qOh3VNKSaRp61rXjSMe0wMY9FSm00oyyMOMhait2PBpnAQNbMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=5wZP75OwDhVPjMgBPC22Ixw9p+NfOryijhHPdGXVnNk=;
	b=CKVRHIeTWKU5HMV+EJ1tQCq78Vq/wBu/4fFaSJv3QaoZcU3+nPrQ018Bd4UJWCw9IZqs
	 zQjHHBt859z4GQb/swoYp6Mdl3tD9uIyf0+liphwegnGV+X6BMBfvCfkBes3qEGN2GN+Q
	 3mMywB3maGgi81XwMJdiL3r0l9iLo64R78OsL4BIUF1CfOnpdZF127XDVNyn/aczt/u2k
	 GQskTg1JPDAF4PJD+T8M9Z3LltTrmsdpC4EOLrIeryEaCSaEPR4c78prisM6+yxHl2ioe
	 Ee30exST4GvJ1cK0a0eNelV/LneKTfBY5DgSPt1+sU7r7xr0Ll32Plu64N4iyz8GATQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wkvh4e0n;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8FD606A327
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 01:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD8FD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wkvh4e0n
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38753d0732aso96584eec.1
        for <linux-leds@vger.kernel.org>; Thu, 10 Dec 2026 17:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951151; x=1797555951; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5wZP75OwDhVPjMgBPC22Ixw9p+NfOryijhHPdGXVnNk=;
        b=wkvh4e0nbWV7JuxKlOY4szpH0zHT3yeoDKlyi3otg8zXxsWyH2gd2GQ0bU1DPEqj4D
         mnwY99g/qAVN+KieejZKuszjzygmvWlfTRgXglFkeiXx/T7dZSVjWe9KcIMTyigqe8w1
         55RGwBRPMefuC1KGLGss4INgvS94PgOPTVnGHd7ClaLKq80rrvKWTmYKoF3xhxAWqrwf
         qgTzult5Jh98cnZlWBTl6M9c0FYL3yafpEM38/gNQ4HNDC4nL92Mnbbx03N0Qai4QkoU
         Qeruo+d18/2zHZTC3282lGgRJRT+mbb1G1zzFzEhKRTaYcjRMCDCQwL8a+gvI5AYNn8W
         Yedw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951151; x=1797555951;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5wZP75OwDhVPjMgBPC22Ixw9p+NfOryijhHPdGXVnNk=;
        b=lAvRAydWVv4K6PumhksUP1dQ7qZdiH/GwpU6bXOeYlSCXVVFais2oO6/QK4IVn6tSC
         2Kh3dqYE/+4E/sfp0eDssAHB6vCW5q4u3pmUBYP32nOsAVqPvfwqYD5VScyHqB5uUMlm
         HVw9VPIbf7pGGMh6r2rUanykGqcdwZ2tUP6xzUUB3uBIclfqO8WqgfDuU/Ok0kdcxSn4
         OSEgtrmt5zwLYqWH1JkhbhC3Bms1YieH9oK75FlSzLx4wwbn2xxEV7+MoxVWsBgyEuSH
         QMx+M2xI7Rp8pp8kra8Q+xyLMmHq5kjZKamMsZsfhdRrewEsF9j62WQ2Y6Wn3Rg//5ak
         A26A==
X-Forwarded-Encrypted: i=1; AL+hErHuHQTy+05PuBTq1JoludX6fq3/z9/EW8l/plvvqIHJ65HXL8qyNezxxgAJq/4WX1vP4n6X3wnnlC8j@vger.kernel.org
X-Gm-Message-State: AB4q+uEMu5omMYPjzwD2Vr6L8vPzVni5WjgScIacKfb48uplXm982BHA
	d9injBAmRwh1Z9BUd0JcWN3au5RzjcFJepDR9fXxLuqvuAD00s85izNq
X-Gm-Gg: AZFdTZfa3yLLODfKGbJCi1mgqAato+5lyGuw+NRI6BSUBJBgAj9ix7HsAKrTFTSe9Mt
	6kc0YcrfTMccJLu1ct5HkkeODC1lKl+SV8sBR7/WTZx2cFzmhZu99lEVKzSsG+yk28MHneCQPcX
	oJ+/WEX/Bggw+bZsLIQRzFz3JoL93Bn6tWhlItUbd6Awj9jxrKK5qseRztN4tVqyjcqNz2bqzTI
	hKRE0jXLTxWNOmaixsNvLKoqtR+csxs5o/mn5nWY3BAITPZt3dHRG1czpNAjgiVrI5jvzZrag+4
	CgOsaMMFJZb/r4/iX+NDGMUPtgjI46MAUEl+3BxPZCFPx2/nILfvERW5AdJDL/jkMJ+/JEVKQxS
	C5lkQuS/S63zHY5FzWL9bpWAaI1bb5XpGOHpL6flQxKwQotB0vGxuvUNB4Q4HkjFUBMl59b3+Oh
	qKwbAjWLQZ/Dralc46Z6a198cxClfT0UotRPxKJNkHtI4pT4yg+XHP4rIHODnJOkBO1m6S2J2if
	hUNGqfFvKpxylWu/VHOFyCdz9VMP6W+GysscKWsu6l/73m6mUFNIgPEijXukY1ZHucGt5dFSUT5
	ksEbEU9S78nY7D293hp4CXgBivwrog==
X-Received: by 2002:a05:7301:e2b:b0:386:b0f2:fb1a with SMTP id 5a478bee46e88-389e36212fbmr971052eec.18.1796951150724;
        Thu, 10 Dec 2026 17:05:50 -0800 (PST)
Received: from ThinkPad ([192.220.23.71])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e776d434sm199144eec.13.2026.12.10.17.05.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:05:50 -0800 (PST)
Date: Fri, 11 Dec 2026 09:05:36 +0800
From: Qiling Zhu <kmatzkaczor244@gmail.com>
To: Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>, 
	"Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, Hans de Goede <hansg@kernel.org>, 
	Henrique de Moraes Holschuh <hmh@hmh.eng.br>, platform-driver-x86@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>, ibm-acpi-devel@lists.sourceforge.net, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	linux-leds@vger.kernel.org, vishnuocv@gmail.com, vsankar@lenovo.com, 
	Andrea Rabbaglietti <rabbagliettiandrea@gmail.com>
Subject: Re: [PATCH v6 0/6] platform/x86: thinkpad_acpi: Add a keyboard
 backlight auto-mode trigger
Message-ID: <axtLDAoUSROyFOeF@ThinkPad>
References: <20261203120704.41431-1-kmatzkaczor244@gmail.com>
 <3ece8cf6-46d1-0edf-e10f-f9b11e81d39b@linux.intel.com>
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
In-Reply-To: <3ece8cf6-46d1-0edf-e10f-f9b11e81d39b@linux.intel.com>

Hi Ilpo,

On Thu, Dec 10, 2026 at 12:12:04PM +0200, Ilpo Järvinen wrote: 
> Please check what sashiko has to say about this series.
> 
> --
>  i. 

Thanks for the pointer. I went through all six findings and have not
changed the code for now. The two on 6/6 look like the deferred trigger
transition that Rong and I discussed earlier. The four on 4/6 are a mix
of the intended trade-offs and cases I can't verify on my machine; my
current understanding is below.

6/6:

Both findings are about the deferred transition in the trigger core:
the worker reads the state flag before taking trigger_lock, and
->activate() runs after a synchronize_rcu(), so a second key press or
a sysfs write inside that window can be overtaken by the stale
transition. Sashiko raised similar races for v1 and v2. Rong and I
discussed them in the v2 thread, and my understanding of his reply
was that he would look into a workaround in the trigger core's worker,
and that this series need not wait for it:

https://lore.kernel.org/r/c1bfa5151bbe73977725305613842f94616a8dbb.camel@rong.moe/

I also don't see a good way to close the window from the driver alone,
since as far as I can tell the activate callback can't distinguish a
stale hardware-initiated activation from a user's own trigger write.
The ideapad-laptop wiring uses the same deferred activation pattern,
so a fix in the trigger core would cover both drivers.

4/6:

1. Backlight left on in sleep where the firmware doesn't turn it off.

   This one is a behavior change: the driver no longer writes 0 at
   suspend. It follows the v3 discussion, as I understood it: v3
   already left the turn-off to the firmware on machines with the auto
   mode (Mark reviewed that); Rong then suggested removing
   led_classdev_{suspend,resume}() on all models, with the driver
   restoring the level itself, and Mark's reply went along with that:

   https://lore.kernel.org/r/8184c823-eb90-4b71-9892-4e8eeec143fd@app.fastmail.com/

   I still think the trade-off is reasonable, although it relies on
   firmware behavior that I have verified on a single machine. My
   reasoning is that the firmware seems to own the backlight already,
   as Fn+Space works without the driver; with thinkpad_acpi unloaded
   it turned the backlight off for both s2idle and hibernation on my
   machine; and when the support was added in 2015, its author
   reported that the BIOS turns the keyboard backlight off by itself
   on resume from suspend and hibernation (I can't tell from his
   wording whether the firmware turns it off on the way into sleep, or
   just doesn't restore it on the way out):

   https://lore.kernel.org/r/201512281548.14411@pali/

   I was able to test s2idle and S4, as the commit message says.
   Should an older model turn up whose EC keeps the backlight on in
   sleep, a quirk for that model or series seems more reasonable to me
   than keeping the suspend path for the machines that don't need it.

   The above is about keeping the turn-off itself. On my machine a
   software write that changes the level comes back as the same 0x1012
   event as Fn+Space, so a suspend callback that writes 0 and still
   wants the pre-sleep level back would need a second copy of the
   level and a flag to keep the live one from following that event.
   That is the bookkeeping I tried to remove.

2. set_brightness_work not flushed.

   A write left pending on leds_wq can run after the EC transactions
   are blocked for S3 and S4, fail, and be lost; resume then restores
   the previous cached level. s2idle doesn't block EC transactions, as
   far as I can tell. That alone didn't seem to me a reason to keep a
   suspend callback.

   As for an LED_SUSPENDED gate: a check on the flag would have no
   effect in v6, since I don't see anything that sets it for this LED
   once kbdlight_suspend() is gone. Using that gate would mean keeping
   a small suspend/resume callback, and my understanding of Rong's
   reply was that such a gate may not be needed.

3. Stale cached level written back.

   The cache is updated by every driver write path and by each 0x1012
   event that reaches its handler, so a change the firmware makes
   without such an event would leave it behind. I haven't tried the
   hotkey_source_mask configuration. From the code it looks like the
   NVRAM poll thread reports the key through the same
   tpacpi_driver_event() path, so the cache should follow Fn+Space
   there too; if a change went through neither path, the old read-back
   at suspend would indeed have kept the level restored at resume in
   step with the EC.

4. HKEY notification during sleep.

   On my machine 0x1012 seems to come from Fn+Space and from software
   writes through MLCS; the firmware's own turn-off and restore at
   sleep doesn't appear to raise it, since after S4 the pre-sleep
   level is still restored. So I haven't seen this happen. If some EC
   does report its sleep transitions this way, a separate pre-sleep
   copy could protect the level used for resume.

By the way, the functional behavior of the series is unchanged since
v4, and Sashiko's reviews of v4 and v5 came back without findings, so
its results seem to vary from one run to the next.

If I've misunderstood anything above, corrections are very welcome,
as would be test results from other models, since my own machine is
all I could test on. And if any of it should be changed before
merging, I'd be glad to do a v7. Thank you all for your time and the
reviews so far.

Regards,
Qiling
