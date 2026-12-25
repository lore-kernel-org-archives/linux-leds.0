Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798199788;
	b=I45cmTe8Bo4OLoaiqmejECT/hgDL+a3AcxrLaEqMKnnqyBSE6GxXwqxpnFUHkElGVp6r
	 /UNP1Z/+qp9bzEYQklZ85xuA1ToV3u1+AVHP+f8w9shd6mlZVt+6E2Zv0LqIPlDUCYvPx
	 XFBbPAU+81viMXdK6+O5FGniAqH2S8C0S95e9gkVympNvtkcvV5pgDZstPKnPk/fBACYc
	 S9t+7XO6K6JzYkzQXrlv8dqYtBcOC0wYowol2JSd7u2TcsaChteQ1HBrhaxhpiNy2/on9
	 NSz6kXmyjWBmVZpUCKk48/WyOSQC1Ex6xH1CGl6+Oem3JF05q8MlSw5QER3O3i8ob3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798199788;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=60wuXH3xG0u87viOiah4/wOX4LY74cFZ0KBqewO5S9c=;
	b=RpbWS4gu6bLB9vGOwhz1wiRrKXH47EgD0+WfxM4A4dlM1PaI2Tvleyet9sK7Qk6jppDS
	 CnvHTPxVPWMXEAPLhKgxiHKkHRmHOJyscCXsqkzePNP7NqHhINpQ2hX/XuMKuoQpUnUkD
	 g/myCc8yWJn6YHdZK2kBVp+0iXufSq9R6FrEczg3KGImh/Hp10oawTxk48MWswhtlIlPn
	 wOqFtoQGlZKIrXDLgfZ5r8UzCis3znVxJ200aFkymAoBo6Bvv8GwXHb45v8fStFx1HauX
	 eQM+uDFIFk512mHLjJOM5yxF3B4V/opO7O4cq4bHXzgMejE/NNsSSt51X5TUEMKSoXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ErIpDYMH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E82C606A31A
	for <linux-leds@vger.kernel.org>; Fri, 25 Dec 2026 11:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ErIpDYMH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE5A51F000DC;
	Fri, 25 Dec 2026 11:56:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798199788;
	bh=60wuXH3xG0u87viOiah4/wOX4LY74cFZ0KBqewO5S9c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ErIpDYMH9n23T5DYAHvLp0IOWxIMiOp/pasWTFvZei8PUYwYTT2HQxrTpsESMC+e+
	 2TlYw9uBViDwQSVKl3oNmz+18YmJD4tnsgFwF/bbwn5woWC4MxSljPjxW1Qfulx/dO
	 +9K7efECCJLI+sgKxWbq1vP3yzLUMudIZNppqaFLMaARqcOKZuR49Icndn5XT+nqCW
	 M5wLl4XN7rnLYI7hQrDbwyOa8XYXND6WmDFeW2mUKRvKT43ORIFpMmP0+uISVdRMEt
	 cAGuONrv7WslPK4J10yKa5caLnJa7uaiPdjHlmXhNzIyRcRuEHpgIjRjXZ7/US5DUB
	 t5Kab2wfssmCQ==
Message-ID: <sashiko-outbox-288200@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: trigger: pattern: Reject zero-duration step
 tuples
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261225114651.400-1-luob87709@gmail.com>
References: <20261225114651.400-1-luob87709@gmail.com>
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
Date: Fri, 25 Dec 2026 11:56:27 +0000

> From: Bin Luo <luob87709@gmail.com>
>=20
> When pattern_trig_timer_common_function() processes a step change
> (curr->brightness =3D=3D next->brightness), it restarts the timer with
> curr->delta_t. Commit aa172ba73948 ("leds: trigger: pattern: Add support
> for hrtimer") added PATTERN_TYPE_HR using a hardirq hrtimer that calls
> hrtimer_forward_now(&data->hrtimer, ms_to_ktime(interval)) and returns
> HRTIMER_RESTART.
>=20
> Because pattern_trig_store_patterns_string() accepts delta_t =3D=3D 0 for
> every tuple, writing a zero-duration step pattern such as "0 0 0 0" to
> hr_pattern causes hrtimer_forward_now() to clamp the 0 interval to
> hrtimer_resolution (1 ns) and re-arm continuously in hardirq context,
> locking up the CPU (e.g., triggering "clocksource: Watchdog remote CPU
> read timed out").
>=20
> Validate software patterns before starting the timer by walking the
> reachable tuple sequence from index 0 and returning -EINVAL if any
> reachable step-change tuple has delta_t =3D=3D 0. Valid step-change pairs
> like "0 100 0 0 255 100 255 0" (where the zero-duration second tuple is
> skipped) and gradual dimming patterns like "0 100 255 0" remain accepted.
>=20
> Fixes: aa172ba73948 ("leds: trigger: pattern: Add support for hrtimer")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225114651.400-=
1-luob87709@gmail.com?part=3D1
