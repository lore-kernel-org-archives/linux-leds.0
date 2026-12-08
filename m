Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733314;
	b=medfr1f1zRp9RqLNF7cDf1CpmyhqE65mHV3HCJfENGZqS4urg0MsRIVyEovDsEMVJ5Nq
	 Kqf1v/srunavcd5NJd68yh5yVMMaZwvwLCPuTlKf+7/ADjEqcS8GSBuueAee8Dj8/2gXu
	 5TlggUWQsqrrYc7CrzyHn6/HwSV4x240eUfVZlQOGOYa9FFeoyWIwKRdUO2nghBpsmLDI
	 WIhejESpvpwKRTR9vyIAjOPg6ocJKdj542co4Zp/n5EQ5p2CAoH2gguT1lZtHoXw6ABc5
	 fIeZTfpK8H8xhXxhvDwzsM6Q+TaRXv6ZxQFrhIOVok0If4kJcCySiThchgFp6xem0Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733314;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Pi8URikl7Lf12b2Y5cQMvGmBUwSKdb9J5y20ZOj3ePI=;
	b=VDFdWNpKaEO5/aH8k+SzQRaxboQZZZ/eVUqzU8KiQZn5NxOe1S/kAoT6lbZvM7manNlN
	 +Da8bo5gKKP3fGYJ1lJO4+s1BQa1U72Tf0fYKG5t/+hFHydztmZTJvlrtfuvCl6qJ4GkK
	 jnOE9qAU6AVTO0+xgwu6lFPa+eMFTInm3n7B2Heb0Q5Qy2jeG6O6N8KjT33bC2XKN4bpV
	 unIiZkz4TECq2pvixVAvExS2n7p2TnCelq3PTMpo2AwBWIsuJOq81kXHW0J4faM0OwqcN
	 GpNuCKj7UCH3MtUevNsT8JydMBx1JDD64IMG5hZbg+JLt9FDytbckh69XNgtNLsAXcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wavf7Njc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 776D7606A682
	for <linux-leds@vger.kernel.org>; Tue,  8 Dec 2026 12:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wavf7Njc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 267981F00A04;
	Tue,  8 Dec 2026 12:35:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733314;
	bh=Pi8URikl7Lf12b2Y5cQMvGmBUwSKdb9J5y20ZOj3ePI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wavf7Njclsd10RO2sbwPP5Qb+7A0wTea7nkEaiwXfKE0lj23veiEnudNuX6S9EqZB
	 rJ2fKqec9gBuH7TGe//EklXEELsD0YyOye0ONHLjZcbt/RqamMiYWVaIcE5/H1LMzT
	 X0I4F9UQ5AnK66/nZxF5vde4jn+SBFLATOLeqKCNFg2JEk0lm9aLQJzWENe++HoQnS
	 cv/BfEQFP//rzfp2PEKqRTREX3LlM9rYqf/EZaBZdoy/+/HiZWKJspf0/WA17Tx0bk
	 ReJlIvG3ZYK9wlD0JO9PzEDciLXuaeeTMVhLd/hveIWQUXr46UJkBpb1zbjcwziwDT
	 hhtrRLGNOyphA==
Message-ID: <sashiko-outbox-256473@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: lp55xx: set each->chip before registering the LED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-leds@vger.kernel.org
Cc: lee@kernel.org
In-Reply-To: <166FC529-0056-4D52-9A1E-F3ABA9E70561@stu.pku.edu.cn>
References: <166FC529-0056-4D52-9A1E-F3ABA9E70561@stu.pku.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 12:35:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] leds: lp55xx: commit subject description is not capitalized
- [Low] leds: lp55xx: commit message misstates multicolor led_current
  attribute
--

commit a9471613b5c62c40e991cc8bdd47556d1495f380
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

leds: lp55xx: set each->chip before registering the LED

This commit moves the each->chip assignment in lp55xx_register_leds()
before lp55xx_init_led() so that led->chip is initialized before the LED
class device is registered.

> leds: lp55xx: set each->chip before registering the LED

[Severity: Low]
In the LED subsystem, commit subjects capitalize the description after the
prefix ("leds: lp55xx: Set each->chip before registering the LED").

> lp55xx_register_leds() registers each LED before it stores the chip
> pointer in it: the loop calls lp55xx_init_led(each, chip, i) at
> drivers/leds/leds-lp55xx-common.c:1070, and lp55xx_init_led() registers
> the LED class device (devm_led_classdev_multicolor_register() at :521 or
> devm_led_classdev_register() at :523), which publishes
> /sys/class/leds/<name>/ with the led_current attribute before it returns
> (drivers/leds/led-class.c:537).  The assignment each->chip =3D chip only
> runs at drivers/leds/leds-lp55xx-common.c:1075 (master 292ac9b693fa).

[Severity: Low]
Is this description accurate for multicolor LEDs?

lp55xx_init_led() attaches lp55xx_led_groups only to led->cdev, and
led_classdev_multicolor_register_ext() overwrites
mcled_cdev->led_cdev.groups with led_multicolor_groups, so multicolor LEDs
never expose led_current.

Setting each->chip before registration still matters for multicolor LEDs
because publishing brightness and multi_intensity allows
lp55xx_set_mc_brightness() to dereference led->chip->cfg.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/166FC529-0056-4D52-=
9A1E-F3ABA9E70561@stu.pku.edu.cn?part=3D1
