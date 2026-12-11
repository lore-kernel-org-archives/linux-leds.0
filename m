Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995793;
	b=ZcMCC0xQbxsOHEtLmnE+jO2YAQ0Nd1TQd+af3Uwa2fKcd5VPTCwYheIhCCpT5Gd4YxCg
	 7pTd22ATsz0o8DRULXT4vuE/60nNZOVWn6xvbW+RrUMXVivlIHKBAOgaV6q00fwUcXzRu
	 cYzNaerqMEFrMb/rnx+GJhi5oXjia1QRSlniji1jhEqI3+yuu1rgKKMc3KldBW0JY6I1k
	 RCc8pWFPyLo1MwDWAQw0cB9WFTzKNc/q5DpM+DFGu50Rm4hcC9WXI5WB94iMP/vE/5QPq
	 i1t7tMc0l4GXdyPHx+lkmAY0UNzRGsqi6nlNBMI6SJ+q2CRAwQTczv/4k3WJ1J6OHmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995793;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bMX6X5x+EK0ovyDdy330INH3uw/YjXbfxQ2jj5v45bM=;
	b=qSjE4GNSSqV0JLq7U2/iCM0Q1tMdiZyJXZdglYyn4lTUDWbXH22q4Sd+S+bAoC/liXVZ
	 ba0ZVXb283ASha1WUoI0T8HPLE6jYT80kbmEfrGmBIvBAQyVvfVj5axBGff9Fp0Ts1Y3Y
	 KtjoFhiE3UO3fWwwGjp5XJcmi5ZABLsZrdzEn2jMPObDM2iX/6dvWaLkoUWryBTABC7Dr
	 DY0WNQCt0V2C30HoEdH5nJHXWt/tl4lGPYHi3hTWh8y3JBxQYACUkHzendWSQkMyXpGGq
	 57FDO6aAtKz426QwX2w0ZBOAFEiqsCJIIU0sbaccW25ZCigX0EWIyEmt7rCZ7m1BJtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MkvjcMqH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDACE606A336
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 13:29:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MkvjcMqH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 535E71F0092B
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 13:29:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796995793;
	bh=bMX6X5x+EK0ovyDdy330INH3uw/YjXbfxQ2jj5v45bM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MkvjcMqH/Q87kLYRxVQW2T4VZd4pX5PuSSwBPXb/eowHKSAQEnRNHUcYDEOOJsilQ
	 5S/0PmEJf6SNDHrJGEVvC6MsrJ7TstehNzuy9TcZzSkkhnUp78GGgVO/cXZTFMKB5M
	 IW8A6kt6uuMiA6VoLgGlDBfNKQ8UlMgVljWuOxfib34JuLjzVSYf+XFU2EASHsc5Sb
	 SujkKOafsHlYUfRIgz3EM+hnkafdwClM3zBObaV6nXkaF2Fk/AHIffrPzdHa4QhaRR
	 Zi/tPh2n62+3amYc2YS4qvPa4tCv8EXS16/s31ZMt+lDxe1zxPmO09n1WXc1f3hUlU
	 3zYXJADl5QGeA==
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b03e9a2e78so7837261fa.1
        for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 05:29:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH02z0lI/1N0FuEFR7Bup/D2cdkl0Q5J72n8iNp1/4nwyieBlhBC7kzgW4kA3pgYPF/Xn/9ziNGGf6W@vger.kernel.org
X-Gm-Message-State: AB4q+uEE9nlF4FFpOI5oEDzIU0zWSl7sygQv2FR437jJJp+c7cKlSApL
	Gp2Q4JI0ZcLk6pcBi6c61isswoJepI6RGDWGpiY54JqgEsqAYkGR+RhLeFEhNS/l3gbzybXG3VT
	ex6hMSLAmRo3L1AOSFChaoRtX/tiWjfY=
X-Received: by 2002:a05:6512:6d5:b0:5c3:9f96:93b5 with SMTP id
 2adb3069b0e04-5c505525756mr662185e87.49.1796995792124; Fri, 11 Dec 2026
 05:29:52 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-lan9303-leds-feature-v1-0-9919377d2b93@bootlin.com> <20261210-lan9303-leds-feature-v1-3-9919377d2b93@bootlin.com>
In-Reply-To: <20261210-lan9303-leds-feature-v1-3-9919377d2b93@bootlin.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 14:29:39 +0100
X-Gmail-Original-Message-ID: <CAD++jLn7SW3LkAnn1_QdQz-hO+zU+OtGKKKUnzLLdAL8=fh_kQ@mail.gmail.com>
X-Gm-Features: Aa3M54o1fIdRk3Wx4vsE7g1ZHbaPTMWtl1DsSoIZ6tqEkqkcsgJ9xmSf5_csPCE
Message-ID: <CAD++jLn7SW3LkAnn1_QdQz-hO+zU+OtGKKKUnzLLdAL8=fh_kQ@mail.gmail.com>
Subject: Re: [PATCH net-next 3/4] net: dsa: lan9303: add LED support
To: Paul Louvel <paul.louvel@bootlin.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	Woojung Huh <woojung.huh@microchip.com>, UNGLinuxDriver@microchip.com, 
	Maxime Chevalier <maxime.chevallier@bootlin.com>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Pascal Eberhard <pascal.eberhard@se.com>, 
	netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paul,

thanks for your patch!

On Thu, Dec 10, 2026 at 5:55=E2=80=AFPM Paul Louvel <paul.louvel@bootlin.co=
m> wrote:

>  struct lan9303;
> +struct lan9303_led;
> +struct lan9303_led_variant;
> +
> +enum lan9303_chip_kind {
> +       LAN9303_KIND_UNKNOWN,
> +       LAN9303_KIND_9303,
> +       LAN9303_KIND_9354,
> +};

This naming is really a big confusion for my head, can you use
the infix _TYPE_ or _VARIANT_ instead of _KIND_? I think
"kind" in anglo-saxon denotes something non-technical.

The word "kind" in german also means "child" and while I'm not even
german this still confuses me, like "was it someones germlish
version of child chip?"

Yours,
Linus Walleij
