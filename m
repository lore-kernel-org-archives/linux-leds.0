Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944398;
	b=3BEujg/UZ1B5kumLEsSTlT44X/zC/0OnuQTzWg4wn8MYMmt6togK8O61w2ig7XtwmIZ8
	 U905R5lYhFHD8NBJ5WAVYZH8KgIofNRO7ch9kYPfPmPoGuZznEJoyPR0k94/cSXVEyZIU
	 WQw1YqCygCP2ut+A3QulucxUwZnaTMmSztj74cFZB8JY0wleVaeW9n4WpTexa4DOpKZEf
	 dZM+5PQxVGfml1KXyaVbwEIiGn6JL4bgOBVE/H7+RVKZaYhQR9+z2HcyqGkPcTn80bWmm
	 c4kibmFHai+yeT0rVoKI1oWf2l8MprpN8KfKUXikQ9N0ZDhuYuwwmbhRUM94NVdxTMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944398;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=lmXftHmahF8gwMTtG60KNr2Uc1+T9Wkh+JHy8yz/9rw=;
	b=U6HG7ZZrRnvDZymB2c+DY7jz1rZ7VUbtxwhtj+K/kF5PtmTCs++EH6pvl2uYXEd+EQ6o
	 jDPrnH0qFM/TMSJHznvRHeq7yehGe8cHEFE3UCnSjJnV+SYKmlwxGds+gf37FoU4l3zFR
	 YkwRE8Su612i30q406AZHhWnnJ/DK5IENLhjqdQh+D7TEewH2i13mT4Rpm6+NGYhO5/fl
	 a3jMd0q7qYYE99+vcRVCM/rc8jZvuyEzj2r+9+NvLZ7GGfQIj4xDs5OcTswvmXUQR+oPU
	 is951X2d102+jd9c7HsZoA/uxi2cD30KR42qZ0caC0/xC/XZIfnM0zAB3uI6KkYzmMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GG5SMIq3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53908606A31C
	for <linux-leds@vger.kernel.org>; Sun, 29 Nov 2026 09:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GG5SMIq3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC18E1F000C1;
	Sun, 29 Nov 2026 09:26:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795944397;
	bh=lmXftHmahF8gwMTtG60KNr2Uc1+T9Wkh+JHy8yz/9rw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GG5SMIq37VALMc0z6hTS7vt9YqBxNDjVvy8KGZty1+JLYjb6KWiGP2QMJ2UFXu1Rl
	 MhR8XTBXACbqMVFUApxqPqsrQ50R5pL/8Z+uXxPIFrrVe37Pys38oHirLAgsrZXYH4
	 rOq6CPT5jGV/6pPPpm0tLyIUKT+RqvD6Tnvm/utShpOaP2tNZ4oDo0W2GeB9uBfIQs
	 pZ9z0iG6mUbnIQtAIi6QLPYbq6HcF0+TXLtLybSw9MQAeBYh3dlaLw6pVv+v1mzws4
	 o4aXfyqGmD+AS9sWCkfTFjM+F25LMQcNStfU3ANINBkaFayu1EBOJ7GCeZtyv3qYZb
	 yrFJqZcFKmY/g==
Message-ID: <sashiko-outbox-239456@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: tps6105x: add brightness_get callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniil Demakov" <t3127430@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261129092017.41185-1-t3127430@gmail.com>
References: <20261129092017.41185-1-t3127430@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 09:26:37 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] leds: tps6105x: uncapitalized commit subject and double-spaced
  changelog
--

commit f9c9823d7ff88141c744c95d98b1a540cadc229f
Author: Daniil Demakov <t3127430@gmail.com>

> leds: tps6105x: add brightness_get callback
>
> Read the torch current setting from the hardware register when the LED
>
> core requests the current brightness. Keep the reported brightness in
>
> sync with the device state.
>
> Signed-off-by: Daniil Demakov <t3127430@gmail.com>

[Severity: Low]
In the LEDs subsystem, commit subjects capitalize the description after
the prefix ("leds: tps6105x: Add brightness_get callback").  Also, the
changelog body has blank lines inserted between every wrapped line of the
paragraph.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129092017.4118=
5-1-t3127430@gmail.com?part=3D1
