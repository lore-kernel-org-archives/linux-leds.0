Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550388;
	b=XOM5woaLuIArog5xstq3rp+zGKF/Hb/4Wi9GgVPSbGvZOg9HR6rCBht9kJDixW2xnOeC
	 pyPgfiqMRmy49yg3JMdj7/t++gDWvsUhotuikbyDxk12vjkLjFU2sUmWUMdZRuXfVSp2i
	 UeuGzNtx49mn6GvWerw2MU+C0Kus6xyyLOtZ/TOkEDslV6w4FOTVAXiec6/OYlNHUUeHt
	 ZwmVHxEyN2kQaRGusKFYWH/F2i0oLC/7IldVyk5zjjZjc/5UxxTKAtVLWwhlTlbR9gjO6
	 SFMfP4sbxc7yhpQ0dx/OjYmnnL3tGShCHSP9WLybRz+mwH8ys6eumj3OReC2OF2J09g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2+0BWOfqM6e8KIf8miJkK170UKHSrAvqAb+E3r7XUas=;
	b=lqVrrU/pP1MaYrNiV8VQIDVdplj44cQrJzERgEHT/ZFaNmSHyoHCtQPiUEB49ppE7phk
	 9zsa9s1mbO7vZKH/N+SOwjWUMOGSpdOC/WG5qB8kwctYB+smxvGwUPvCbJGFRWtJD433W
	 r+Kn5OUwmjThWiUmQqkNobKFYPYPwfxmCYEqHv+gseT80XdzfiM4xT+YFkDbL+IAGhTDK
	 8X6FCBQAuz/t9NsiCODzlbP5opTuqMSdaeeQHorygzqWJ5paefHxLG5gq+j5HLgvEj1BN
	 bfBmxrGQoj8MDrOmGOaAdaTYfCfTEyp2pYT7miJCof1P1L4pq0oUP5K29p9fXzct0OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PuJBz7O9;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0FC8606A31F
	for <linux-leds@vger.kernel.org>; Tue, 29 Dec 2026 13:19:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0FC8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PuJBz7O9
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c526cd606f0so797688466b.3
        for <linux-leds@vger.kernel.org>; Tue, 29 Dec 2026 05:19:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798550381; x=1799155181; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2+0BWOfqM6e8KIf8miJkK170UKHSrAvqAb+E3r7XUas=;
        b=PuJBz7O9xgCvru5WHdpo+hoJm0VlDFxdrYtem9tuspMBppZi43Ph3JerdWqqCuDIlD
         Q9Ydv2SyR/4F5OVe5yB9dSot8UO/ENMo64WTRTeI19ldJq9Mno7Q9GLGZNPTvrAn98m7
         P+Co50JZXyUXU6OLvLeAL/Esdun4kMVrWuDgbE2jIl+zmg+oN9dUguAd6GgrWPJRNykG
         gZ4vXG1EqhNGbvHQAK5XTfc1dAe2LB8g05unXBfO/P9qgRF5ZMQPN/G4zzhUnooPU3x1
         4A93tuPKb8rGYNnB7h1Y1Dq9237pP9uBuhCzSfuW3F9sHSrgunHqgy4XF65ypzU2iGbO
         nVWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798550381; x=1799155181;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2+0BWOfqM6e8KIf8miJkK170UKHSrAvqAb+E3r7XUas=;
        b=vJk1MJRf2T3m6SrZBeEZkotjT0IQQdGBRr0MugeTh9GTQS36yYQWtUZ1nQH28gARhN
         mDtoudbHwujjlORUq9RMLppoSKOLCGpwPvWRvOKNImaF4V/+ai3ID/eNNBCPzLCBIgcM
         0BE66FXz/22MWtcIlcwLtpCPedimsU+RI16wx7zHcDA9ikEUHE/bRydR+HvJKE4oeqTb
         lcx9mH2t60lvRZU2fxCofsVJbmSlXwRHC4MUTCm50oPQMlvtuFp3rFBKnDWqCfep7yOi
         dp+uUlSluYnEhMjt0tgmn5iBNBKZ0bMo+MbDpt3SI5xcRRLLkV2XVnqfptMS+QdGAlSC
         fzkw==
X-Forwarded-Encrypted: i=1; AL+hErF+4YUmQB0S4DeIRQlW73cnidMzy56hmZqDyCILtyPKiAO6PcQRBIVmQgJ1TlmNcmBcwfge+ybYe0xu@vger.kernel.org
X-Gm-Message-State: AB4q+uE/SHhchh7yjySePaPSZtqI/EgfeEznmxGhldLRhNsx7qNDEKD+
	CmLsSaPPgyh1JFr6+7ECHVKmQ0x+Ii47imZZkbjYawS9aQ55B0LqV4R67KSF1YO3PQ==
X-Gm-Gg: AZFdTZf7ht3ITJZjLDwiLR7QM+luoP+oeSaOb0bZOjzeYx2wiJQZhSkHnVhw6WJUphw
	ooKtqZQGG+nWODnl1stvfxec/wl+IjZ8w52aHvjY5v7NgmgIY9lzXYgF/arHBUlVeq3kkeEzGEL
	9wPmNvtOeE/WtsBZjeAz6UlLs3pxdjc3s+FsB3wYIq5GitP39k4Cha8UYGJhvpX7dDNxv4YBfec
	hvWEqg1X1hG+4lqQxGZuSAYpf5KM95RXx0GYq7QsYIyPIYIdqIgMNehC1xqfplIkdK+hvuCYd83
	xLuuGhg1MhTbw3OALaoACdnTz3bj/NvB2/QdtuVIC11IoABO+hQOK1UH/FbSxSZ+O4+zjSykMOl
	TeczCXtsHaPjWklG6byT8AntboF5y58T36AUfjqxTSRrfPNsT+2RHiu7XXxXqi3Wr3tuNY4heE/
	tFvxSzlD/7zj2WJ4WqBWJwdoXknusYKrraGZ6BcswyfPI7pu+6ijoMZQGVubyEUIa/vYCJKGMvh
	HlbqY95xhrMkNiQTpDVgb6yNm8+AhGh36OtFpqFypIQhr2GBB7iwWsXK5vyKGAchAz90jXUzCIu
	6FkWes7Jx0/elpJuzPeNwznJRTDK6HwpAbHGW4CTUsIvoBrRbgGPtST9GWyyTjozh3JVSALxA+D
	Qt9AeRiBIAed2ev/MI8I11NOntOqtxd6bwFdrCjwWVXCZdffYUW1E0atMLqsOVeu3ghjp9dslgM
	YLpxKnqpS0xc1XQo6TBAJiQaDHJtvTpZtch8GwnpNKosxlQz8jnDXUzoqVH8DsEZvORrkHi1iVA
	JT0RzWSDs9jDDfP7qku0oecv7U7/IJN7NHs/55tJcdOaasfuru6bJE800IHOd3vE66cqQYMlYOQ
	y41yOxgAxJc8D1HCIXzxGZvEVC/4/zRFFXrKRdlUZn2Pcz50TwmapoCSn7P9cj9V
X-Received: by 2002:a17:907:1611:b0:c59:9a63:a192 with SMTP id a640c23a62f3a-c59ea5e34edmr1269576366b.4.1798550381132;
        Tue, 29 Dec 2026 05:19:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513d76.dip0.t-ipconnect.de. [217.81.61.118])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a637508sm868157066b.57.2026.12.29.05.19.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:19:40 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: krzk@kernel.org
Cc: lee@kernel.org,
	pavel@kernel.org,
	griffin@kroah.com,
	robh@kernel.org,
	conor+dt@kernel.org,
	jacek.anaszewski@gmail.com,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: leds: lp55xx: allow chan-name in a multi-led
Date: Tue, 29 Dec 2026 14:19:38 +0100
Message-ID: <20261229131938.6731-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229-cooperative-competent-ibis-f03c09@quoll>
References: <183ee9a2e82c6dd35a7cab3fdfa045e6d636b143.1798035621.git.julius@bairaktaris.de> <20261229-accomplished-wine-clam-dc368c@quoll> <20261229-cooperative-competent-ibis-f03c09@quoll>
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
Content-Transfer-Encoding: 8bit

On Tue, 29 Dec 2026 09:51:34 +0100, Krzysztof Kozlowski wrote:
> That's a generic name, so where is it documented (in which common
> schema)?

In none, only in leds-lp55xx.yaml for the single LEDs.

On Tue, 29 Dec 2026 09:52:58 +0100, Krzysztof Kozlowski wrote:
> Where is any user of that? We do not add bindings where there are no
> users.

There is none in mainline. I drop this patch, please ignore it.

Julius
