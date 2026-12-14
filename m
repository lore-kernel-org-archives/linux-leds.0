Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272442;
	b=SdT171zz8evkpAQOUCR77igychn44RrUYUp9aNADZE/dFFaP8R1Ne1MGxEtlx6QxgK3L
	 ldUd4DgNHwlfivG7encVrq1zOIVQyrqVkN+/bhTnKKilv9g9sqAOS3TIsxjL/uCNoE0+w
	 MKuOQNuwz7ofAvM8PfMEorO1kidIBSKXxRb7LTkRJuexky0PzIyjHw47zICpwPx/RZHI8
	 mmk8hk0Q6vzxUhyX6Maon2TNh87CxmQIVl4zwurKhjCPoyxpYjllc6ldIs04rBbwOZefI
	 qyVgVik3GEXsmpBNVeIhC7xCAhSNEmqQL/iBgNVjwsSQYp/VTEfGs0koXWLtPh8FL4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272442;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h2ch26ayR8cOF0O3iZccq/AnL60VWEMuYyuwSlLwMF8=;
	b=Y/s0mhiQssV8kSdtbKZLI9t8eiiSt3GVdfARQYr8U4VverrdEvLPaswP1q49/Y0Epl7H
	 KpSvyYDVCog6EiiVl3R9aKvYUK4Jw/0mxs6APe8UIUNlVIdeYFeYZ+Rrr4QdrjT0O+9bE
	 Td0m1GBICuj4RDjFDyUFKEo4gdvu72SttzAESROc2TH3m7LX3R2hnLI9hkrm0A3S+aphZ
	 hZPz4fLjyNVsybKxwdV9GFDBSEW6VLkiN4pyVddATpfdHj/KVxGdlO8AiXy5NoQBA79vs
	 LOzBkYaGAno8clZUNcnl8kZi1nv4XoWj9kAxMr8OASC29xENmN/tJOjeiaxj48MljUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDtyjTBf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B1D606A31D
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 18:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDtyjTBf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E45C1F01564;
	Mon, 14 Dec 2026 18:20:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797272442;
	bh=h2ch26ayR8cOF0O3iZccq/AnL60VWEMuYyuwSlLwMF8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UDtyjTBf/SLMxjzh6U/uN8ykcmiv2pMOgnycMmiGxP7f3/h/SWykPL3jepYswWQyX
	 0o0WZykWXZGxt9r5XnM4khY2ouW6DD8HrG1O3tMWqeYv3xrUe3AGyktaemzVowJ1az
	 L1tavpozS89aqdVYaAqWvyrG4vCSgcOS2eQS1sgFI2f+Q8HG4YNM4g/5iuzt3LwMOx
	 q51xpFSYe6kXVnT369NwpIJs/HY+QsfJ98md/H1XAmed9VgEsFEY05GRJvu0FWRMff
	 36RS67i2Wx37pSNUzk1BhwktS58ItKrYriDMdJyDNJikesWvgiBStVeXMVA9cJ/hl4
	 uCxU1HUjlpAQw==
Message-ID: <sashiko-outbox-269235@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: max77705: Fix wrong container_of() member on
 multicolor LED paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261214181231.526268-1-irogers@google.com>
References: <20261214181231.526268-1-irogers@google.com>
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
Date: Mon, 14 Dec 2026 18:20:41 +0000

> In `struct max77705_led`, `cdev` and `mcdev` are separate fields rather
> than a union, with `mcdev` placed after `cdev`. Two multicolor LED code
> paths mix them up and compute out-of-bounds `struct max77705_led`
> pointers:
>=20
> 1. In max77705_add_led(), the RGB branch calls
>    `max77705_led_brightness_set_multi(&led->cdev, LED_OFF)` instead of
>    passing `cdev` (`&led->mcdev.led_cdev`). Inside
>    max77705_led_brightness_set_multi(), `container_of(mcdev, struct
>    max77705_led, mcdev)` subtracts `offsetof(struct max77705_led,
>    mcdev)` from `&led->cdev`, underflowing before the allocated slab
>    object and reading garbage for `mcdev->num_colors` and `led->regmap`.
>=20
> 2. max77705_rgb_blink() is assigned as the `.blink_set` callback for
>    both single (`led->cdev`) and multicolor (`led->mcdev.led_cdev`)
>    LEDs, yet unconditionally uses `container_of(cdev, struct
>    max77705_led, cdev)`. When invoked for a multicolor LED, `led` is
>    shifted forward by `offsetof(struct max77705_led, mcdev)` and
>    `led->regmap` reads past the end of `struct max77705_led`.
>=20
> Pass `cdev` to max77705_led_brightness_set_multi(), remove the unused
> shallow copy `led->cdev =3D *cdev`, and split the blink callback into
> max77705_led_blink_set_single() and max77705_led_blink_set_multi()
> matching max77705_led_brightness_set_{single,multi}().
>=20
> Fixes: aebb5fc9a0d8 ("leds: max77705: Add LEDs support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Rogers <irogers@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214181231.5262=
68-1-irogers@google.com?part=3D1
