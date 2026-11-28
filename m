Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795874939;
	b=p5cFuPXj9qytnHes0fUUWeyT+GsH9YS3hrMRgqJD1SinnSSIQE24VoZQsKW3qJ1UwcGx
	 s+N1ArOa3vOLiGQGgeuh2OsrAphjNGp5kOVyIveFFzwviQUTmy6xD+lbw8zQCuY6mEaM2
	 xzU+qqbSN6RYqMqUfS+Owr2+RCP5Dxq+7apJ7bCtt0SCujPr/PQsLxwjAz6WI4IcVmnj7
	 GN4neLDZyKdmkOwDG16Y02Qlbe3PsB+EVqiDGNETlfNkF/sfU9YvXxolPdptILYuhRnon
	 PUd8ExA+wYSCA2U/JxnKjVOV5zE7YL+gUb4RX8zw3u47HbOZtSHonn87ImF/pEwni4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795874939;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=JNketTnLHnlnhOrkr3LVSuWzE0kxHqXwcab4PeXBqbU=;
	b=NNJ7GpvEoDoAOPfiEUSgLhlQzZf3QrrLGuGkXKZ4rBgEMXTBy1O/VOWhE5VTa9ZS+BoC
	 dWVsnK8oBWrku84vSqrWX9qZeIO1lYTOniUg6rRDFxRyXuo1h4D/BuNUhWQMfbSuewg3s
	 HWh3QU340VzreN5U3CacLhOvevVQodnuFl3nnmEMb/TK7h1aOlPNDpwhZGJUnOMZBCIA8
	 yXBACZWRPIyQYH0e7H+8nDRFYWmQmM/NyejVkmEYodlhwjBHSe/4XJa4W8mAptJ+sCQRX
	 H5U7sp7U7/1XDEGXq9b0r7F90UU130U+DwEs93ueNJ0pYygfKTI/Z56TlAs58B1zvqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KyX4Yihw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7459E606A31C
	for <linux-leds@vger.kernel.org>; Sat, 28 Nov 2026 14:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KyX4Yihw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ED961F00897;
	Sat, 28 Nov 2026 14:08:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795874939;
	bh=JNketTnLHnlnhOrkr3LVSuWzE0kxHqXwcab4PeXBqbU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KyX4YihwJHegg8Xbv/U1dLCsg8pe30RjHRQG9uwnn91GFN9Fo+MXhYOI6qU3eNtZV
	 fD0UC4b0NXzUuDPdU7Fos6/jE2dHjjRXvVJJT/bXB9qRA2fBCflOX44bjW7zYUJ8Sl
	 tw6vTO6nhzjGlpJYXR27NI2WENytR90kIsX0iEgvScMNSvrmybKIJkTgN2l/0zjtTr
	 Gd58VPWguFMiDsiln7QbepyAw9WHpxa8gW3c4cWHoRu2QM66CxqciFMEu6wM4E6txN
	 3uz3cSDZnn0HRE9KMnlRsZjLX62ECTD2nQu3N4B1QdnIlK2FTvOGnyOLyF3xVUMfx5
	 o3xfGCS0QaGAg==
Message-ID: <sashiko-outbox-238756@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 04/10] leds: class: Create "brightness_hw_changed"
 attribute atomically
Reply-To: sashiko-reviews@lists.linux.dev
To: "Armin Wolf" <W_Armin@gmx.de>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261128135954.186682-5-W_Armin@gmx.de>
References: <20261128135954.186682-1-W_Armin@gmx.de>
 <20261128135954.186682-5-W_Armin@gmx.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 14:08:58 +0000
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
- [Low] leds: class: missing Fixes trailer for brightness_hw_changed
  uevent race
--

commit fd767e19e935bd5ec83057573f0adba8e2d1715e
Author: Armin Wolf <W_Armin@gmx.de>

> leds: class: Create "brightness_hw_changed" attribute atomically
>
> Using device_create_file() might cause userspace applications
> listening for uevents to inspect a new LED device before the kernel
> has registered all sysfs attributes for it. This might cause those
> applications to incorrectly assume that the new LED device does not
> support the "brightness_hw_changed" attribute.
>
> Fix this by letting the device core create the sysfs attribute before
> the uevent is being send to userspace.
>
> Reviewed-by: Rong Zhang <i@rong.moe>
> Signed-off-by: Armin Wolf <W_Armin@gmx.de>

[Severity: Low]
This fixes a uevent race introduced when brightness_hw_changed was added
via device_create_file() after device registration.  Should this include:

  Fixes: 0cb8eb30d425 ("leds: class: Add new optional brightness_hw_changed=
 attribute")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128135954.1866=
82-1-W_Armin@gmx.de?part=3D4
