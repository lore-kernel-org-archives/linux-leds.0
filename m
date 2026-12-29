Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798514091;
	b=m6sGXheKWiCec0ma93DXVhAMVVNnEkQj8LxOIzurS5v5u+ROtH9zWmzQ/jRtncc+dcQ7
	 RAjkU1VoXJjLZEgwt9BlFqTNPlwZeLokNgo2OhxsHejtZ7rX0mBhL3Rqtrcby70lutAQZ
	 o/WoVh7iJSEFri59zLrGnM+6uQPMqJxQfZX+L/tC0N3CqkRVv7NBqWjdoGZoD9etAPNLr
	 akbhkftwRtQPzZhnOVaH9hwxIO3bfPeRkKDnfOmZpFXqj8hMpAo0QvRAxLSwQqsQsob29
	 QGPTa/3wLwEGdY+Tza6uEUMCgxjVu0lBA/dWHz0nxmVBo7XbOimmqq8hyMAa5m9QcFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798514091;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DQyvxV13PvQESvold61CI9PPhIsDs6fl7nGSAgrXOfk=;
	b=IQnMNEEkz3H0ZIgPgQcgYpiMPvODU06MXYXHp/sZ/LbxlUAiWcsANr7/MgMlon787DWD
	 RWOxNChjsPG/sm2kDnSivTujSEIZNr1NSw2fdeUyheVOjEav33UI9rMqImKj3IJX7g0iK
	 FykBa5xbBo5qSR5y14vz5gPJJxszo8UKP3Um7DSdPUlBX6zyGQWrxQACIfHfGcLu6Bihd
	 kxpQpOBcKhe2hKrs6lNBza3PC3XeQf+EBrTQSINekRUHqTu0IR+f9Oruf7tF9qlOiBKCk
	 cjkSBRbqC+UKJN7lzGj1ZS/h+jZdJWphVB89gBcebbp0FXgwvSFjbYjkJq65NsgclWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGlXUOpj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3717B606A31F;
	Tue, 29 Dec 2026 03:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGlXUOpj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B222C1F000D9;
	Tue, 29 Dec 2026 03:14:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798514090;
	bh=DQyvxV13PvQESvold61CI9PPhIsDs6fl7nGSAgrXOfk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QGlXUOpjQo57xvPG6cgin3y8m66cyqjis4VneGH0+HGAmvtLUyCLk0uxS4OIYpNkm
	 cIIAzzos3Mo7Ffuy6NCK+rGYW2o6i3PrOyeJRFZvyhX+UdXcfWA7mms1QX5aeK8MDg
	 5gC7bvnMqDdpc7JnGNR6BNQRssw6rcF+Y1zpsz1yRGCX5OXXMuSTX8C7o//NO1Q2IQ
	 IJ5smz+kGfpsJ3fp8UK5Gt2ZitOgxMo5VLGiMrpvoqBLloA+wGF7FrJh8ip3xkRpEx
	 u2kS3wBXwRTpSTNzorVhsIEJ/8ick5O5pPLAYOrCg9JVIM6TqTKzKUeVKa4tBYdy1I
	 LALZrpejpWiOQ==
Message-ID: <sashiko-outbox-291124@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [REGRESSION] leds: trigger: gpio: gpiod_put() on a borrowed
 (NONEXCLUSIVE) descriptor frees another driver's line
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junzhe Yu" <junzheyu1@gmail.com>
Cc: linux-leds@vger.kernel.org, linux-gpio@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261229110708.623785608-1-junzheyu1@gmail.com>
References: <20261229110708.623785608-1-junzheyu1@gmail.com>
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
Date: Tue, 29 Dec 2026 03:14:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] leds: missing mandatory Signed-off-by trailer in commit message
- [Low] leds: commit subject violates LEDs capitalization convention
--

commit 68d442bd803c5c0901b5e9999488642cfe5a5826
Author: Junzhe Yu <junzheyu1@gmail.com>

> leds: trigger: gpio: gpiod_put() on a borrowed (NONEXCLUSIVE) descriptor =
frees another driver's line
>
> Hello,

[Severity: Low]
The LED subsystem convention is to capitalize the description after the
subsystem prefix (for example, "leds: trigger: gpio: Revert ...").  The
commit message also retains email report artifacts such as the "Hello,"
greeting and the closing lines at the end.

[ ... ]

> I can send the fixture module, the PoC and the full log if you want them.
>
> Thanks,
> Junzhe Yu
> junzheyu1@gmail.com
>
> Fixes: 26e15f2558f6 ("leds: trigger: gpio: Use GPIOD_FLAGS_BIT_NONEXCLUSI=
VE")

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required for all
kernel contributions under Documentation/process/submitting-patches.rst.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229110708.6237=
85608-1-junzheyu1@gmail.com?part=3D1
