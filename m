Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948553;
	b=KZ0RdXb9J6PZGV4iILzJFB7VgyatoJVlY0RYomglMFAOaPzjXTQpcHZvuFV1AMZ95t3X
	 OZoCpn7D3/2g1iG/TRCe7M4UzxS8om6viEeHKMVvCu3lpuP/FJBEwCmRtAHJNT/ZhUVej
	 8ksjvG2ZoHzjrwC+8twF9PZ91n8Z13MmRE9YdKlIitYQQrfCvVPevI1e2s2s9HwfBxWJU
	 ihAU0BdN5dXqT20Nz32sSrz+5o41pxZzFp8VsBMAE9NJIqaQ+W//U41DonOOkYZyomzKr
	 xLOg3Ol/WEOYASfTbh+LoI96QxTw8/4gw0fGgtHBNg89K8lM7eYs2GiIFNJ88vB27eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948553;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N8I91DKTr0UfhGeorm2SdBdq3xvFmAK+HaHKAVh1E4k=;
	b=BE68QSadOIcz66efI/sVad2hA/OJ0oTFNPdBW9YcsYGUOijywiLx/ZXxLgO3KE34f/4f
	 HsSPc1VHUK2f8EY2jkhguadBtf35A3vywyU9uxSXVsYZUG3a9+CJluHzt0kh+aTRiOrZ8
	 cZzdvBSVpBLGpDef3X+Z0GcSpEPHVdVnqTk6IYpoZiFNcVi4ShQROv2zOdSPBLxVbYxjH
	 EuYa1Va+Fds9kdDuGYN9x0NGZGjA//Aq51tx5bBRuroBEh1bQ7db+KNbP+XE3gcMn83It
	 1caGaZGu6HeIVlqZffuLAE6lD9LcH38TcRxJZwfmuEkyjcyXwn3hiwqm+S3iJD+gUJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DI1J0lCv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52327606A31A
	for <linux-leds@vger.kernel.org>; Tue, 22 Dec 2026 14:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DI1J0lCv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CF411F000DA;
	Tue, 22 Dec 2026 14:09:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797948553;
	bh=N8I91DKTr0UfhGeorm2SdBdq3xvFmAK+HaHKAVh1E4k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DI1J0lCvFNKfTTxFZu2x96AFasBgq55nXLycB5a2EVE5qTrDNvUsLdv3QO0GBrLRt
	 SW9GJUYSO1J5bu5RfVqp7AKOMGUq/4Jstvz3y1/EURuyDcvm27N3lC45/pvxcBcQ+A
	 n6kRs1Vtift6vtU2QWIfhQZljICxr52d62K+eYZ+NPl0/6HdQqz7m2CRemNcpONOe8
	 ktpZNsRczp0WDe0OhIRbO9U88Q4xx08PJGg1fzuzA7t2O9Ftvu7uQCJ7yiW9c1fP50
	 GdT8UskdOFAZaW2H+bRUTn0DHBBw1+1Nk0VtuufO7uflaarx9CCZX8UK6BZGtijKB+
	 zLb09bi324QjQ==
Message-ID: <sashiko-outbox-284446@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/4] Add support for PMI8950 2-channel SPMI flash LED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261222-pmi8950-flash-led-v3-0-c7502f8772c5@proton.me>
References: <20261222-pmi8950-flash-led-v3-0-c7502f8772c5@proton.me>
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
Date: Tue, 22 Dec 2026 14:09:12 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1, 2, and 4: no issues found.
- Patch 3 ("leds: flash: leds-qcom-flash: Add support for PMI895..."): 6
  potential issues (1 High, 5 Medium)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-pmi8950-fl=
ash-led-v3-0-c7502f8772c5@proton.me
