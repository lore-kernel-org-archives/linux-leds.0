Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325279;
	b=ZCDNaEFvLzqJI2jCiTkPZGXNBbAzg83ESyekmAyzI3zxQcBGAHci2RCU7m0xzq6ATgVN
	 +zriEW3IFKBnBBKbwhp+mzWm98olEfAZm6mV1Zo1xH9jW3sqK3Gt+tB4dfxP4G4/NkrU/
	 Fdzde1AbWzL4cJRQKdQmuQ1+KjC18S0tmsPdjJDXva4VZaxtmj9lkQQSsez67oQg3WQT4
	 ntPgh2cny7Ba5mWDSl7kZ5jYDOYJZMgns3lHBS+vn4bf7vPNS8s9eCBmtjlwtwvXXbqcO
	 l+gr1zQM7EdVg/tar0tumjahfnigyk4fJluCnXgBlZD88Dp2eB5uc0dY5P0JvqrdzcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325279;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Lnd7QN9Zj3RDSO6mbT+egxzU8QOdkAeG65Ic2mFO40Q=;
	b=MjI8RsIW5BI70wBw1MCKNsgM2ODsA+GZp24qkkIo9jpHh+e8I4mIYlTVPkcKeXZ52kqm
	 +iWn8K1Ied5Ehijdein6e37DhyZonHz2XWyW9wPMaFUMe9o2VJj35cXcZWWP/zpHAhJIS
	 q1mdk/Q1nOQjek42IcrjP8jat6XaUMMAuzDEZnrZ+AFoDaKTiiQkUPpfHQzhvZqYLQne/
	 ywN3Hq8AHo60r6hfl25KPbfL1IjoUJTcU9YDRe/vDjnh1YBpRqkqCbXFxGC1BMBeDCLtT
	 s4C9Itn1rp2Z4gZoUu7i1Bm5j+A0sSi9KMxD5Q4bEyBptLnBo+szb80nabp1BXZdHrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nura.eco;
	spf=pass smtp.mailfrom=nura.eco;
	dkim=pass header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=e5Ly6e8J;
	arc=none smtp.remote-ip=91.218.175.58
Received: from mta0.migadu.com (out-58.mta0.migadu.com [91.218.175.58])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B187606A32D
	for <linux-leds@vger.kernel.org>; Thu,  3 Dec 2026 19:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B187606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nura.eco
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nura.eco
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=e5Ly6e8J
X-Envelope-To: linux-leds@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Tzj2xtrnv28lfalKR5Hx4OCow1sObGbZO4/IXDJxyic=;
 c=simple/simple; d=nura.eco;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796325276; v=1; x=1796930076;
 b=e5Ly6e8JmiQEvQXy0FteeXZEDjeXq0dcTNHl+ZF1bgJORCqyO4VNL9bmM0McOSTzu7dQbceQ
 5klIEP/rDg1vl8a5KBSkrCpz/5cUGK4yoYGCFAELMl1lIm0HfoHRvXzmzjIgGxqOmbsitJie5nK
 sKIeGGXFLJvoh247ZAFCM9HpcgIoc/nE+T7KjXo7Clk4hz2YbTUvdBG+GEFNR1CUhTWvgKAUefJ
 +XtMAqCPA0nldYIRg6UV5knwnirDXQGgBRJfuMbU58VG85EJ+53PUiRkDEr0KY0q4gNoF1rz4vl
 kAWbQdaxIzraHsonp2b59rJ11K0lgQ256ieNc2blT8xog==
X-Envelope-To: linux-leds@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 94b73e415c8ae733;
	Thu, 03 Dec 2026 19:14:36 +0000
X-Mizu-Trace-ID: 94b73e415c8ae733
X-Migadu-Flow: FLOW_OUT
Message-ID: <5be5999b-5410-4713-a16e-d507a43d0297@nura.eco>
Date: Thu, 3 Dec 2026 12:14:33 -0700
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
Subject: Re: [PATCH v8 4/4] leds: aw2013: Add AW2027 support
To: Lee Jones <lee@kernel.org>, sajattack@postmarketos.org
Cc: Pavel Machek <pavel@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Nikita Travkin <nikitos.tr@gmail.com>,
 Alexey Min <alexeymin@minlexx.ru>, David Heidelberg <david@ixit.cz>,
 Griffin Kroah-Hartman <griffin@kroah.com>, Nikita Travkin <nikita@trvn.ru>,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org,
 ~postmarketos/upstreaming@lists.sr.ht
References: <20261126-aw2013-aw20xx-rename-v8-0-b6960baa102c@postmarketos.org>
 <20261126-aw2013-aw20xx-rename-v8-4-b6960baa102c@postmarketos.org>
 <179622740097.84330.8400831410006108725@kernel.org>
Content-Language: en-US
From: Paul Sajna <sajattack@nura.eco>
In-Reply-To: <179622740097.84330.8400831410006108725@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/2/26 9:50 AM, Lee Jones wrote:
> Why is this being written unconditionally when 'chip->enabled' is false?
> Since aw2013_probe() just reset the chip and leaves it disabled, won't
> the first aw2013_chip_enable() call (for instance when a default trigger
> activates during devm_led_classdev_register_ext()) reset the chip again
> and overwrite this register via aw2013_chip_init() anyway?

I'll put the if-statement back in the next rev, and make sure all is good. Thanks.
-- 
Hal: They're going for the kernel!
Margo: Colonel Who?

