Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325193;
	b=tsAK+RRQVlsY5QORoVgtErqUXSBujTQ39B7lPP6dXnN0o/4alaIr5EeyEJlmXunPJHSV
	 CAW23sP/IBrlVmvsUz7VDEXqCmzVriSlejh8TeZIHX30jKCyVcD7yScz2EC1cqXCVVnx8
	 xAvbkjzA8SvRm68MXx2QkrKpBpDtsKPRaC3NRwajUheFxJ0cUPHfkNdaPIpPZSp0LIDqW
	 rvc+e89RDOAsg9j29RJ77Yz79Zo0HlEvSqFPiVzimp5M1YGIRGs8DZ9Ef72o55RP0WNCk
	 ol9jhHQ+ZNTbecLtJ29pAOSNmSBiZBzSWdZop4NYKTiG0NemZUkxH5mOQ855paw2qxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325193;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=42wTZ5fraF+lQQJX0i1wVd2x0DneMBQXw8tnuSci45I=;
	b=BxG/jeDItUWJSvPyGXZ9CiTX1tUR4cJKmcIy6qrTunwoXVUKy9R30bXWS7R5htI6b1kw
	 9d1+aD74Jz6bj6P6pc+ncvZ2qX8IeRTlLMokB+IxMW6/P1xCf3e1+a3VDrklZzvHr/2Qa
	 odA/Fmm1Q5CIJn0u5M0mZ8Yd66zmpuL9FGfgPvDtAOgUeODDKzk0vCvNl+bMLVQkXRdik
	 ipq6xW3zHvoEMvW7wMYyRRKL4eotXJQRb7x9cWcYGYHdfN1FvleqUogORKrfIJ0S9+1yH
	 jGL75+4ttHgOgUb6ic2CiH2UlRHTbhwGm2tI/Ovh+Tyqnx8Oo9yPtZtDUn4aBLpvxKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nura.eco;
	spf=pass smtp.mailfrom=nura.eco;
	dkim=pass header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=l8yfO9us;
	arc=none smtp.remote-ip=91.218.175.32
Received: from mta0.migadu.com (out-32.mta0.migadu.com [91.218.175.32])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D203C606A336
	for <linux-leds@vger.kernel.org>; Thu,  3 Dec 2026 19:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D203C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nura.eco
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nura.eco
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=l8yfO9us
X-Envelope-To: linux-leds@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/u95vgmYtqJAsWw49KWpMYHFY0dRLZ8JoyvtZjA3zIE=;
 c=simple/simple; d=nura.eco;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796325191; v=1; x=1796929991;
 b=l8yfO9usXgwkeUIyYt0/TkgvPAVzwSAAErwCp5Fg2cT+zu9wvzNNQwuxUq0frlKob5SIWept
 fj45ZWZhXc3yS9w7kQQJ3GCnaJxog9fUdv7i5d78GyjwigfsZZ8yIt/dxrPDWIFoq3OzaDrvBv+
 VvAkluo7YGqEpFAyAq2uUv8TrR7igsppV8WQIguOeP9dmtcjILQIbxNtt1mho61iibPXh+wIUHV
 wd3WtpEdhDLsFfJwD75mNIvjGXEkAOyXjR3lyxYe/oq6t8Xf4bUlLo2B7G35dQKDTCpkj/S5Xiz
 sskG4UG1Mn60HIjwUnvrlESdoA/DQx2UMjqGKAgDQnV7w==
X-Envelope-To: linux-leds@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9e1f8da651f0c695;
	Thu, 03 Dec 2026 19:13:10 +0000
X-Mizu-Trace-ID: 9e1f8da651f0c695
X-Migadu-Flow: FLOW_OUT
Message-ID: <63257343-2b13-4c16-8dbb-eb9850ada94f@nura.eco>
Date: Thu, 3 Dec 2026 12:13:07 -0700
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

> I very much dislike abstraction for the sake of it.
>
> Just use regmap_update_bits() directly from the call-site.

Sure, can do. An earlier rev of this that wasn't submitted was slightly more complex than the single call.
Now that I've reduced it I can eliminate it entirely if you prefer.

-- 
Hal: They're going for the kernel!
Margo: Colonel Who?

