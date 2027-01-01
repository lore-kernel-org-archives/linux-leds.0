Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798770442;
	b=335iBKR7ftyRrjnhaUUlxj4iDc2l93z7KIrMhLz/Cf99ZCBfAAwlNYD/uWXPkkUZ4sdv
	 el4KFDXxh4CunXZ72CIE3MuwymOU/6XyP9Hv08Wgu5tq8bk2doQsATI45KZCn1ALoF8x8
	 wgQ/7Ipzy5cuO6CseayIhqZi4WetObw2A0kN8pE7iRFcmiAAYU3F3oD0dnEbA+Hhw/4HT
	 FNC6D26az5G+gVtcb5IZouXW9Rs/qAJJHgKBkrqr8k5zRSx2Bl50yw54gD0fIV9NUKdK8
	 ZCeje7cfE+2gOs/YFCWzXu5lIjG3zrUGj9xSNc9sxoLUigpQbNtNuKmUdvbCRcDe9kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798770442;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Hsh9QtXodHvBVIeHFKSlxBKhiX26QB5BIr6oisJqFEE=;
	b=XG4mK5reGZ+73RMRAf0olUw+0X9rp0Ndk2sE0jycmyUw4EyYWIGexqUTtyoIUKeM2Yi0
	 cABNrmKds2bDycB97xFZF44fkURXV1vMAEok6iQjSLnBtK1ffZ9YQmvDyw4yjBuocXEjP
	 0q9vrj1eKc+DVEqYeog+Fh4rb+UCaTvROZdXo3gpBbe7n2x+S+T62ZOIAFhzTCZS929Nr
	 LQDJ6p1hXXvusKDfTaiI/ZvNHPzhYn4KPqwcf8s+zPf3kDvgZ/e1tsVCrnTCjckN2IREu
	 T8kUqUr8B95+Cr/Ba8Juw1JR38EUpcKUd3htoYDPAnhzTA7NefOSmadOEO2fVd0t68Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GV2Hnqbx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78801606A68E
	for <linux-leds@vger.kernel.org>; Fri,  1 Jan 2027 02:27:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GV2Hnqbx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E83E61F000C4;
	Fri,  1 Jan 2027 02:27:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798770442;
	bh=Hsh9QtXodHvBVIeHFKSlxBKhiX26QB5BIr6oisJqFEE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GV2HnqbxI4o8BoC0XQavGORIYrt8z9hdP/HP1Q2643P+Fg1RLnr3cC+hcwqCA289p
	 gVh2/m613KxzycICt1G5zuQKwwfB2H43CdvLsfgwlv31roRaV2+JHV1WZ7J/r/KAYH
	 mlFQ839GgPXJ4H6qgpojFBErDGOS5bGyxJu9cpDzllun9GSG4hRp/s44WzjML85kCm
	 pkYU8j04sT6SKZIoYeO5VaYbsspiKVYo0SBhx84bZ2I4nnnNoNhDl8Wp7CEfobfzg/
	 rR7UVT9tzVidRb0KO5T/7Pk6uXtpYd2jbt6+6vTKxun+smjIbZbWh9xdMv9JPG/XNF
	 yZAt5Luk9eGfA==
Message-ID: <sashiko-outbox-294474@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Revert "leds: trigger: gpio: Use
 GPIOD_FLAGS_BIT_NONEXCLUSIVE"
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junzhe Yu" <junzheyu1@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20270101022138.1392-1-junzheyu1@gmail.com>
References: <20261229110708.623785608-1-junzheyu1@gmail.com>
 <b3b03e82-8081-4925-b645-7cf67bb26d4b@kubik.pl>
 <20270101022138.1392-1-junzheyu1@gmail.com>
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
Date: Fri, 01 Jan 2027 02:27:21 +0000

> This reverts commit 26e15f2558f66b6747ef981df8054d0d92d01b60.
>=20
> GPIOD_FLAGS_BIT_NONEXCLUSIVE is the deprecated "shared GPIO" path of
> gpiolib: when the line is already owned by another driver,
> gpiod_find_and_request() returns the descriptor as a borrowed pointer,
> without taking a gpio_device reference or a module reference of its own.
> gpio_trig_deactivate() and the request_threaded_irq() error path of
> gpio_trig_activate() still call gpiod_put() on that descriptor, which
> frees the line under its owner and drops references the trigger never
> took.
>=20
> With a line owned by another driver (gpio-sim plus a consumer holding
> the line through the chardev) and two LEDs wired to it, every
> "gpio" / "none" trigger round clobbers the owner's label, marks the
> line free, and drains the gpio_device refcount; the eighth round dies
> [ ... ]
> Link: https://lore.kernel.org/linux-leds/b3b03e82-8081-4925-b645-7cf67bb2=
6d4b@kubik.pl/
> Fixes: 26e15f2558f6 ("leds: trigger: gpio: Use GPIOD_FLAGS_BIT_NONEXCLUSI=
VE")
> Cc: stable@vger.kernel.org # 6.12.y, 6.18.y
> Acked-by: Piotr Kubik <piotr@kubik.pl>
> Signed-off-by: Junzhe Yu <junzheyu1@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101022138.1392=
-1-junzheyu1@gmail.com?part=3D1
