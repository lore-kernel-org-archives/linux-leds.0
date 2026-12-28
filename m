Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479242;
	b=aLyYUtZhllwkIniL1/aUK3gP8mgzhQS2t42LYZjIccbNne6ePm4t/YgmLE8GZYOSGAPc
	 lEwxR+nSyZIhy7BgH99R3te8FGeDKJTlNSh3Bs/hlPT09xEAi1qpJveeMTc3pn02gSC7W
	 LzQyTXmXubnWz0ZsZkx10QZlLMS99EX4uhNMtVoKWjWOXZMzrJZZYKqeRJbflM1Z1IRfS
	 dFgR8+D5xBQi817hQQm8U9kYeF/n8krlLsrtMxUUudgz//OTA3WdLaAQABsJsPM7Q2moL
	 Vjy37L3FPEsOFvz28/lKyhL4xei/VZOZNcrKo+fD+V2ylG/DT13bXAYK+7z9W6MD/2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fK41tN3PDNzwT5DXPd43LC8J/F9QKOvgqF2OSGE1yfY=;
	b=Nq4EjP6yhYQLklhzQWmGMLsDQFbW4jrtEdfdY449yzqQ3s1GI2l8HnuW7pyT8RwPhukO
	 O9Pzpq6EsddA02DrIxQmb6JoAfs6UyZOe5uhomiBz8W3sQ92Dcx5Lk2CiWeDZfTYbqVwR
	 RRnUXVJdRuAyhxoQV6/O5Vt0iwGefE0EYWrOZw2khyqo4ctvajB2vIp/qrDH4alBC4OOl
	 0jP8mjToyJqkeMgQlCVhOEkOGZr00Q512Oi5hZY9fy/XNSY+lDC+2aurqeYv/eWQVn8/Y
	 r7yY2UjP/IBS227Rw2u8FJcGXJ5fMFBvaqzOpM4tpHgeORP+c18gI5FuDSbtYC0hGhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Il/r9SOt";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B322C606A682
	for <linux-leds@vger.kernel.org>; Mon, 28 Dec 2026 17:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B322C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Il/r9SOt
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so6315495e9.2
        for <linux-leds@vger.kernel.org>; Mon, 28 Dec 2026 09:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479240; x=1799084040; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fK41tN3PDNzwT5DXPd43LC8J/F9QKOvgqF2OSGE1yfY=;
        b=Il/r9SOtFEkPFGSlewQUdAK0yggQdgZu35L5HKU7gYZwBJvjsjjsbyAd/A4xG/mvIt
         jDWpgA6t4BHckZTutc+JlBFMnGAZHsxrj6+qbLItHC3Bj1wJvrp5pR3iQu1rTuBMU0et
         bOKBpVbir5QPMKjvDOOvVZSUXlt3Js9nmvGEQ09l3ZUuN0IUZO8wOcVOBmWQMh4XUdQr
         hLTPOJf5Awa/NIyBkR4xcmV0NfasARuPjmYMOrTw9xOzeyZkvCeA1JlW2poeAyUc6FM/
         xridKW9R96zt/Ea0kPnBsie8erbeavHM3DL3JfUy1W6cdPaMSo5qYAyqVJ0J6BUMMq+t
         aVfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479240; x=1799084040;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fK41tN3PDNzwT5DXPd43LC8J/F9QKOvgqF2OSGE1yfY=;
        b=XBUsNHTPv+fAiz+VQkHaTHbkjvIxZSToggYefDoLSeKmxecW/S4KzU9MlHyx/inj7j
         u0lp0O/rO5l0YeBp58smk5je7w3Fp897nXA3DVbH/wq74Rot6cmq5XC84qFY0mQtHkdn
         syWVj4uFlXIj4oOvcP0rUZK0aYHyHnGragwfNX26teKclgqqDs8gS1r72qmOQdEE4ckA
         94Kp4e9hitVPvHI53mMCx7STYLZ0wowlhJTS52577K8p1r0tkbIROp7YXXnGKP/2Jgz8
         d7RCPaPSLZPsKoZ9QN0vr9QwXcZgK7UICWEClk2r5CKGbhkdaUiWi/Y0MswmfudVBx3V
         fr1A==
X-Forwarded-Encrypted: i=1; AL+hErGyJeRAdz3ZslyGyy7mikfS3o/wj6qbj2Ss2/rFepoNp+VT+66ouvvvuCh5UYIDq/JrVTxacduyPgz1@vger.kernel.org
X-Gm-Message-State: AB4q+uGPMmhPxZNVUtU3kQjl3uwKTQ1Ux45zMH1+SijQ+u9D9auaXrzG
	fIxxi3duIYCp5CKuZEcaarvpVkkhQh1cLPRpZTN1t+TrrQoaRrKJC4U6
X-Gm-Gg: AZFdTZfmjkasOY53YrGAyYDVa7zjS7ISzajJkFEGDKuLntkTNUJ1a9bvLJYFfI5Cjj2
	6AmtuNpMeQ+yKqyqfTz/k5x9l7Xxlfv+1gSeB84Fd9FxGSGXFfoKtGJ254IHtrWSznot0UgmlmD
	mgp3OjtWFNuKSOwmTEsP46MWhw5Da2AhOJZyy57H4fxkcgPaPI05VEJ/z7IO7oq5xBwQBsPo+61
	Pt7wArCP52Buuzp2OdOF9JnbKuTUuF/N/5+/PiHzR5QdxdOAzu30u+nLNUIdjTrV1R/qQpIphql
	XVsC+W3c/LD5v0sEEx10lG0Ul3j6feLieuaoL9B/7pZyTYOtru+7YD/bEMNsfYPLKapO1UnvC0g
	IPss8OQAormWEqxw2JIDqirMxp1w24k+lvuWDe6kLCJwSG1V9LaMLdq48pt9fLHp1MP0XPLdvXP
	R+shPm/jpz0kgfZ2P+Kw8lJY7hBrCNtBWogZSQXa+G8wb/QVbHhZJoYp26lT6UvvP9dNXvEbHxt
	ZGW9e2LanuoGuIxWnZJAkn/Tv/PSh9B4Tptbvh3GIfEsh2nV6bqoILSysqyHoTe+tku47igQ359
	okLrNIWXY1fSV2tqPt7x5iZgMGIa1WcGJCEI7cUki7wYHJtJYBfkfwTXsempb8KIpyXVC2A9G/n
	4BX76MuVqSFwkIuB+JzcSCJUCL9fgpk+6BDN596c9cyJ1Y4YyLnkhtx4+CYFgQM47EQrldsaUfz
	HqqgfyhQkryR2Iwi6hwZAb06Ff
X-Received: by 2002:a05:600c:6287:b0:4bd:9759:e14 with SMTP id 5b1f17b1804b1-4bdcf85c5cdmr328887835e9.4.1798479239928;
        Mon, 28 Dec 2026 09:33:59 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::1031])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm524457655e9.10.2026.12.28.09.33.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:33:59 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: andreas@kemnade.info,
	Lee Jones <lee@kernel.org>
Cc: Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Helge Deller <deller@gmx.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	junjie.cao@linux.dev,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 2/4] video: backlight: Add Awinic AW99703
Date: Mon, 28 Dec 2026 18:33:55 +0100
Message-ID: <20261228173355.56119-1-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216153239.4107a2ef@kemnade.info>
References: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info> <20261202-bl-aw99703-upstr-v2-2-cc41570c0404@kemnade.info> <179681574315.43862.5332645907446183833@kernel.org> <20261216153239.4107a2ef@kemnade.info>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, 16 Dec 2026 15:32:39 +0100, Andreas Kemnade wrote:
> hmm, it is defined in patch 1. I cannot reproduce it. Did something on your
> end mess up with the parallel submission of two drivers for the same chip?
>
> In general before doing anything else, do your review comments indicate that
> you are fine with having two separate drivers for AW99703/6? Looking at the
> diffstat for adding AW99703 support to the AW99706 deos not look like much
> similarity.

Some context for Lee, since the two series were never linked on this
thread: I posted a separate AW99703 driver in October [1], and Daniel
asked for it to be folded into aw99706 instead [2]. The result is v2 of
"backlight: aw99706: Add Awinic AW99703 support" [3], which Andreas
tested on the Kobo Clara 2e and gave his Tested-by for. Both series add
the same compatible and the same awinic,aw99703.yaml.

Andreas is right that the register maps indeed have little in common, which is
why most of the AW99703 part is per-chip data. What the two chips share
is the rest: probe, HWEN and supply handling, DT parsing, the brightness
write and the enable logic, and the fixes that go with them (the chip ID
read before HWEN, the initial state fix Andreas sent).

Lee, Daniel: please tell which way  you want it, and Andreas and I will settle on one series.

[1] https://lore.kernel.org/all/20261016162912.64581-1-lukapanio@gmail.com/
[2] https://lore.kernel.org/all/atX2Sf4GJNFYq2ZY@aspen.lan/
[3] https://lore.kernel.org/all/20261205005118.884885-1-lukapanio@gmail.com/

Thanks,
Luka
