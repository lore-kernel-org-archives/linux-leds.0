Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.239.133.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627644;
	b=AdSBFCGbzKy6mjJmxupZ893QggsoYna0SF+vbTfi3rO1AI3Xy954rxO2+wnj/64kqJ67
	 jzq1FCntK5SJRjjnljapVpfcfmba9+qhe42LR01bAejuEMj3szYZNBN+YJs8dDdi9uwGF
	 yUGvJFBbQ0AH/esvlYix0mdjrbx9c3zWdsXs6dkOAmoXLHk2Qlj8OpIETv1cW9ozBqVjS
	 F8SVYsepILa9GQDsWpRDTydzJMouFvaIx5SFtuqjGx38WWYHBhgZ4NEWcbMe1O2skCwrW
	 nL6vcnx0SlrX/HPt7Aif1G7OpGnafqxWVW2h/cg1eXFvO87692PTTYkJFx55EScmzOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627644;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authenticated-Id;
	bh=hqrDdNOg2tQYOyiCnQkMufNuDrwCTp++3PIDLBfJnA4=;
	b=G7Mx8Vijpxm0gIntD4Ny5f7vsRC8TmHGqicBFdxXyTh9Dqx0IeXMpXfZTDEPH/m3wLJi
	 wibtIb7OjR4WdeeG3s2KPJnCEk6YipFNr+ErN4u3gtbRcVjvJkxxmOmKkjkKvbB+9JXal
	 kyw6MD8fEwBIW1UodDrwjojvkSw0r7ZRCUfamMZf3pfxvqMa206l/Wcum31oe1xeIEWbM
	 CXLcXaoX8JMrJIhn3LLDsyaL1qROPnzJ1buKjFqXXFpRl64kIYH8sQtyMv0yTrxIAbVIu
	 i5ywk9Q5bBB4bx3hrCmOghZRM5jA7X64YMRADqYY4YmawFCmWM7vWO6U+0qJon4r4NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kubik.pl;
	spf=pass smtp.mailfrom=kubik.pl;
	arc=none smtp.remote-ip=213.239.133.37
Received: from mail-e842.seohost-mail.eu (mail-e842.seohost-mail.eu [213.239.133.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E6E606A31F;
	Wed, 30 Dec 2026 10:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E6E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kubik.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kubik.pl
Received: from static-46-238-236-132.awacom.net ([46.238.236.132] helo=[10.86.52.3])
	by h84.seohost.pl with esmtpa (Exim 4.99.5)
	(envelope-from <piotr@kubik.pl>)
	id 1xirD8-00000001h8j-1ulI;
	Wed, 30 Dec 2026 11:47:14 +0100
Message-ID: <b3b03e82-8081-4925-b645-7cf67bb26d4b@kubik.pl>
Date: Wed, 30 Dec 2026 11:46:44 +0100
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] leds: trigger: gpio: gpiod_put() on a borrowed
 (NONEXCLUSIVE) descriptor frees another driver's line
To: Junzhe Yu <junzheyu1@gmail.com>, Lee Jones <lee@kernel.org>
Cc: linux-leds@vger.kernel.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org, Pavel Machek <pavel@kernel.org>,
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
 Kees Cook <kees@kernel.org>
References: <20261229110708.623785608-1-junzheyu1@gmail.com>
Content-Language: en-US
From: Piotr Kubik <piotr@kubik.pl>
In-Reply-To: <20261229110708.623785608-1-junzheyu1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authenticated-Id: piotr@kubik.pl

On Tue, 29 Dec 2026 03:07:09 +0000, Junzhe Yu wrote:
> gpio_trig_deactivate() and the request_threaded_irq() error path of
> gpio_trig_activate() still call gpiod_put() on that descriptor
> unconditionally.

Confirmed, my commit is wrong and should be reverted.

I reproduced it in QEMU on 7.4-rc3 with KASAN, gpio-sim
and a small module that owns the line. 
With two LEDs on the line, KASAN reports a use-after-free of the gpio_device, 
freed from gpio_trig_deactivate(). 
It also happens when the two LEDs are the only users of the line.
With the flag removed, the same runs are clean and the owner keeps its line.

The revert does not lose the SFP case from my commit message, because
that does not work in mainline. sfp_probe() requests the GPIO interrupts
without IRQF_SHARED, so when sfp owns the line, request_threaded_irq()
in the trigger fails with -EBUSY, and the error path frees the line that
sfp still uses. When the trigger comes first, sfp fails to probe with
-EBUSY.  I didn't notice because the tree I used had a local sfp patch
that also requests these GPIOs with GPIOD_FLAGS_BIT_NONEXCLUSIVE.
Mainline does not have that patch.

> if the SFP
> sharing is still wanted, the gpio-shared-proxy mechanism (CONFIG_GPIO_SHARED
> + CONFIG_GPIO_SHARED_PROXY) is the replacement gpiolib itself points to on
> the borrowed path.

That needs more work first. gpio_shared_of_traverse() only looks at
"gpio(s)" and "*-gpio(s)" properties, so it skips "trigger-sources" and
creates no proxy for the line. When I forced a proxy with a
"trigger-sources-gpios" property, the interrupt was still a problem: the
proxy returns the interrupt of the real line, so the trigger fails with
-EBUSY when sfp comes first, and sfp falls back to polling when the
trigger comes first. With IRQF_SHARED added to sfp, both work. None of
that should delay the revert.

> Commit 26e15f2558f6 ("leds: trigger: gpio: Use
> GPIOD_FLAGS_BIT_NONEXCLUSIVE", in v7.4)

It has been in mainline since v7.2-rc1, and 6.12.y and 6.18.y got it
through AUTOSEL in September, so the revert should have a Cc: stable.
Could you send it as a formal patch with your Signed-off-by? 
For the revert:

Acked-by: Piotr Kubik <piotr@kubik.pl>
