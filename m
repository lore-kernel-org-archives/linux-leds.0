Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536409;
	b=boTcWAucvLQPKsNkmNFXoDMh9VGhu9NRwoT+RiG5sreYT0u4UoEEK74eSUAOhm05vlk2
	 ZtiyS9Gpfb5q5s2vy+TDYDNksUgtDEc3ouFXjEIKM5fULyTLnSkCZqI5I/KYqrY5Eq6PJ
	 Nq504Z7RXQPQmDITLPkW+2OhKlz7T9z/GCnDrb/kVLBcuprBa8o5FaF5/O6wYzfW4q73m
	 f4HZst9/AVqXdxWuwzCyRgDLxpX1gcf9R5oPUAxlsoz1jpIXO/bJuP2th1tbD1evRbQLq
	 Lzv99id/AqIV+MxTmT6dbtqFtEYQ4C6G2JOkP/8YoAkgRU+pfzsi1zwasQYHjnRzJ0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536409;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rKFounYHRsw3DmqwIIrub3q3sXur7U4/bdq7tB5xO2o=;
	b=plpfmByfeRMWRz13lFzjhiXxvZ38Es/vOVGQ1jp1hQYBgt+l2YiXu/0FZRqT7N77ouhy
	 bu782TqZQE34Z589eurvRjKW18A2KMVpLKmGdYK2T9nXrEmussVfxNB+O11Z3+B9rRSr3
	 9C6x1XZur6VrAiAWti6Fm54cZfxFw3tjmz51Kf50ZXwCYQzwJNmQ49TU4UnZHVhKY3Ryo
	 IerykiH14yByFH/VtCBtUZytXkrd8Da6+elvVwObA+okzdqNcq8wN6ht/lq/LZph1D/JZ
	 sRv5wwG+Ko8zS30+OSiwWWJ4MGW7BIHjcPcM6dvfpZe1fdUsKWur2JEFiSo4XiT8+AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Zog+my/F";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B354D606A682
	for <linux-leds@vger.kernel.org>; Tue, 29 Dec 2026 09:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zog+my/F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A9141F000DA;
	Tue, 29 Dec 2026 09:26:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798536409;
	bh=rKFounYHRsw3DmqwIIrub3q3sXur7U4/bdq7tB5xO2o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zog+my/Fdd20t5/obeJO8P11G9XO6HhsOgi7wYE0gJXzE6AbB6ldjnXdIA6td54+a
	 JrJH8eulVYaR1ehsMBISv2nRsdG/w/ByLFy5rvCGvldh31qcbQ4YBiFBE3aYOAa8kk
	 pVe2m8mpizY4fsJhPgx6SAaTavNW6AbDLdboGls4vS78iTwj+jMoj4/k4+/OTfH1io
	 U6+YzhjU+o2JUBtU3YtEiT5G0X+QOUTkCcnEzBX0C9xrYOM2WT8w2PYGBcz+Hig5cB
	 1vK8n0hd3DcqsH6OMEOmbwjgs8JuOXaO8VHJNb0JjWEENpIl1fAlzTIb3lw8U5l+6/
	 UK+oSpVPSIPwQ==
Message-ID: <sashiko-outbox-291323@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] leds: mlxreg: Return LED_ON from brightness get
 callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Samuel Fritz" <samuel@sfritz.at>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261229-mlxreg-max-brightness-v2-1-aa88d3cb534b@sfritz.at>
References: <20261229-mlxreg-max-brightness-v2-1-aa88d3cb534b@sfritz.at>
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
Date: Tue, 29 Dec 2026 09:26:49 +0000

> From: Samuel Fritz <samuel@sfritz.at>
>=20
> The driver sets max_brightness to LED_ON, but mlxreg_led_get_hw()
> returns LED_FULL when the LED is lit. Reading the brightness therefore
> reports 255, which exceeds max_brightness.
>=20
> Return LED_ON instead.
>=20
> Fixes: 386570d76f2f ("leds: add driver for support Mellanox regmap LEDs f=
or BMC and x86 platform")
> Signed-off-by: Samuel Fritz <samuel@sfritz.at>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-mlxreg-max=
-brightness-v2-1-aa88d3cb534b@sfritz.at?part=3D1
