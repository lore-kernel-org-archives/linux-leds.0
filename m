Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.128
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955789;
	b=kCiA+/Z2uISgJyDptFLgDu59vt7LpQcl6+z9TcdblM9ZJ0zm6yvWafG7cVjzrPhVdgK3
	 a2FA3vFDL4uHkU69mhtS35h7xFuVmNZTUEQpvcVnGgk2sMxYE/Xv8R3ejY4ALcwyCV86m
	 u5PaDPqrgzZ2aTOGMeihi6OxEwbJc+2GaBagaK/hh+1avkbht46Rju2q4Gpkvf4oE8tyv
	 NEmrLH6sl6+84lPvWgJFgO/x620ufqLU8GSn/HRZlu3lVBmt+0XpbIR6OZRUgPEkUy6f0
	 DRtBKCbwsACBRt6ofqRG7RDK9waRDxSZcGWRSD9F9TrgIcB4CSPY1LZnFERW7AOWImQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GG7C/90SNzrgCraVXq4WH2pQA1NzO5OM+Fm8AtWeDqw=;
	b=23n1Qf+vyyS8v+YnjlEz+QRBERn5nmpy67oklIp37GZr/64g8T6zpk1pCwuGL16CJboO
	 dPoT21JdhaYosbgrP2NFKDVVQXNTVYfgCmGs2IxrozjaI63JjZZ16iI05E52k3CfeW+HJ
	 ivl7qA7+r4UR3Ya8wp1gTbjK/06Gguf508W3Wvn2JDg5iMN4WxnqbZgV4aVr96uTfk1EQ
	 Q+G6nj2xR4yvXU0bGqzV830hZBFmeMcLECV0Ux5UkMt1+2froTK7ywcKE9v2NzHaQeuPY
	 kpYlajE2B0gwCDOmj7UkrfYU5QAIRMG4Lba31hX3F/jRLUZDHnib8JTDWaojzY3vnlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VH4kHn/e";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.128
Received: from mail-oo2-f0.google.com (mail-oo2-f0.google.com [74.125.231.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE0DD606A680
	for <linux-leds@vger.kernel.org>; Tue, 22 Dec 2026 16:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE0DD606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VH4kHn/e
Received: by mail-oo2-f0.google.com with SMTP id 006d021491bc7-71b2862dbeeso246594eaf.1
        for <linux-leds@vger.kernel.org>; Tue, 22 Dec 2026 08:09:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955788; cv=none;
        d=google.com; s=arc-20260327;
        b=Ad09krbTmjIaiUq3F0r0XSE9pU9R17fZQIc0tKsWgg/jER5SYnsaLIbhIebi7sSYAi
         HhRdiOTeLjXRpE2qDTAzFqU1pnipIUSbn7Rd5k40sCMpLAwBvkHwgAg78dHZyFwK+L3i
         3uDHwTXk1IymjdnfPy+/1poHfFOG7XgMygwq+5sLszHiCldd6T25R3F7IBPdTue3Hjah
         QVUconok/Jnv3hsk/nY5jUBv7jdVABx9HEiMO3IW1EGH0pnYBOq7iNwA3M3B+6gdA8jE
         Sg4fC8sxcFaI68i5QCcaUjDmFmtVTU0sR6SEQZ1TdSDZyTLN1bdKPsDaU3RGyW+bnOjm
         z3UA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=GG7C/90SNzrgCraVXq4WH2pQA1NzO5OM+Fm8AtWeDqw=;
        fh=dmC+Igd2/s+Knwuw/w6nJu690dhZ3LTXSKaS4x/5+Tw=;
        b=dQaSAbiLoZUHdASO5xO+ZgJfz+WTh2dEBgDT80C7wXGp1nfHmCr1BW+rDubEdTjJGF
         eTyyRKCQW4ENu1Ud5LQhc5ivpEoioP/DOWkXpeI9mXeUXhBWzsb5nmHiVh7Y3FZ+5ufX
         wXUgeJXnwqZ5sesH/z+9Z3IlT8LAU9a6yTOQHp/fhNjI11GujswDygxBGVMZcQtyhfgs
         P/55BmBvX+xz71+OZEbv7oO2PexGzSZmFUDrX/CuAy3Xp6q0LueINLCHv+xOMotLCDgw
         cWr3f737WkmGbOVgjsYsbCdvpTxHzbmp4Zvz0PoVCag9/nR4WDJ7JGWJz/FEPAEMpr09
         GGng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955788; x=1798560588; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GG7C/90SNzrgCraVXq4WH2pQA1NzO5OM+Fm8AtWeDqw=;
        b=VH4kHn/exWryd0dCh/iMghGHMShcWDtiZDHbTdOAZ3tT1A5nj4QuScKSCknTG9pP32
         tRACO+iSnbxkWfK72UGqn6GxalBqFtSoh3FT6AE/30disksIrqgg0Mhk90rAMZJJKyVy
         KETBiqW/Y4zNUFneEcFHuHqn8514L9Wjz4a10TcUqRcH5ogEzoIIi6S4w+ELosRKiIrQ
         jFg0KVEMe3fkz8PHvlL6j4MWZtXeJ765GGUWNZVtCLNQr0KoHDLj+bLS9R2+LYT7r9Jy
         /Z1ojWnvmkQcaRweeYOrCfaRWEHxw/QLybE3uVMMQ3FH68ViCeImi7vPTvBedKZ/hI27
         ijvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955788; x=1798560588;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GG7C/90SNzrgCraVXq4WH2pQA1NzO5OM+Fm8AtWeDqw=;
        b=iFwmF0arZzvN03oCVbBczF9VSTcLfE+nuOMhW6uEMTDiK5qjKJs19hPmlJqgxP3EVd
         FbW+Vcl2UgAhHdmQOqb+Xz0mwVZk1jjrjb1AJ95GHDyhgJoCpLYCv/UN2aJ6O1saAvfH
         xPhshjOBHpYXb8pqtfsF0WtauSSzPY2MPPbO/DNgaE3oB04peyuwfv56nuOcdSfNlFKs
         7lIfzrqvJ7th2MIcZWkDCmXDhLKqx222p8YjXY6/FO8VqlUxNta3E8ZTSYpPEoZ1pWoi
         J4b7P6M20JNR4MSQpesxsEVqs/91U2cUaPj4xQ5Z+TkSYFXjnQLZab8sDlOLs1Ept+5L
         EWJw==
X-Forwarded-Encrypted: i=1; AL+hErHL091KwjRkO+ExF74+leEy7ZDnOaNWnQo93ZLV39b3RP4QjKuQzcz8/Pcy5/9F5jM1AN3tY8ara5w2@vger.kernel.org
X-Gm-Message-State: AB4q+uG+6TTHQEuFfoxhpbdp9DmhvYEB4zHM5eWt8qgq31fcJ8PJN2GG
	60Taiv7AUTuwW8ZKCkuZOBW4xRYt0fd7/8UDmCQ6iSDPxCB4WTchXpJHwOzEDIAFmd+iw7N+D8N
	8w6zlbuZsuN1G0iQXCWABTC9iinVtTNM=
X-Gm-Gg: AZFdTZd/mILon9LNeQRjfN45JUT9TlVhqep3C18cNoWGBvbLWAdBsTGJfY2wgoT/Z9C
	NLEx0g0+BqCOGYTd0kChhdejO2C8LZKo28u846ABw3Ltg9pGOCdsrSVDJwcv5t5+vfixSDZBYo6
	wQA993sE7AcVFpOZdMgZGkFGbcVvIOHIT5vkiE0QokOmNnNOcRcycHaR8pLg8q6ZLH0I+kYgnye
	pHT0MlDFQ7+SZucs71cg4bpL0fExUUMzg25eTZu8SWycktaTv7iL3QoDuboKH7EpWkax2yeLVAD
	vOrjhu7A6RomQ+VTYVA1ZxPy98HQtFsmgyk4RLyE5qyJ7v4xbS/9XM5/WC/8Lb7sRDKR2N9MeMC
	y28Ml+Ak1UnMjCGsuXs41bnByO5jY8p5a+6Z9KBJ4kol67kTdP1z1R5Th
X-Received: by 2002:a05:6820:2916:b0:71b:b200:2697 with SMTP id
 006d021491bc7-73ac49a28ebmr1875102eaf.24.1797955787254; Tue, 22 Dec 2026
 08:09:47 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:09:45 -0800
In-Reply-To: <20261221-passionate-gifted-beluga-4eeac0@quoll>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
 <20261221-regulator-s2mpb02-v3-4-98160fd7eabf@gmail.com> <20261221-passionate-gifted-beluga-4eeac0@quoll>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:09:45 -0800
X-Gm-Features: Aa3M54rD2SEO9EMWVMD5ZIw_xSOvFTMnUil5N9ojiehIIZlypP4Z_8A2ujzWdlI
Message-ID: <CANiBRxcKrZ0qFSCTeJdinhi5MvExDLMHxkrRSVuhEiZ3h60Myg@mail.gmail.com>
Subject: Re: [PATCH v3 4/4] regulator: Add support for Samsung S2MPB02
To: krzk@kernel.org
Cc: krzk+dt@kernel.org, andre.draszik@linaro.org, conor+dt@kernel.org, 
	lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> You should explain WHY. I think none of the existing drivers did that
> way...

On S2MPB02, both bucks and BB1 (B1CTRL1, B2CTRL1 and BB1CTRL1) use a
two-bit enable field in bits [7:6]. A nonzero value can select
external control by PWREN. Disabling the regulator clears both bits,
so reading the field at the next enable would lose that selection.
The generic enable operation with both mask bits set would force the
rail on, even when PWREN is deasserted during sleep.

That's why I save the initial nonzero setting and restore it on
enable. If the field is zero at probe, there is no previous selection
to restore, so that case uses the software-on value. One known
limitation is that unbinding and re-probing after disabling a rail
loses the cached boot mode and falls back to software-on. This is
based on the register programming model; I haven't verified the sleep
transition on hardware yet.

Best regards,
Jiang Tianyou
