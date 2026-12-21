Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860186;
	b=089fChJK94NN9T+alIOCrameDhNQiVGVFrMCjgxRQQrpiR65zpP+L2G7zpkRzTfkjtF1
	 IBV5YdXNEGfDqSS/RQhOtaYi2GPrJwXxcJUA4Ept9/CFXNVLnvd2+02ubTXBoVUnyyL91
	 Q9mFmcdSYgC60JhWlejgnS1BOGrqLGQ77xMpONenYuAXyN1lgphDSE90jlqI5jIQ0FjyJ
	 wdoZn4gmoyHmmPrwYtUwu0zQZDB5TBD0w/iExA6u6Efj9GKMgsFnCoPM42Gw+enHM0mo8
	 gJ4Ni5S13VmTNYY3cRCFhlAQw4O4c6OmZqG9aGgxquk1kJ9PMrr9ZYSjjkoCtfF8Gmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860186;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xlInuo89nJnP2xLytL3/CINy1m/dd+P2ooT345KWLBM=;
	b=pa/Btkl8CldXDgeWH+FO0/iyAESdpgTuNFOZ7jA4OgqJ53UJvVK66RKFuRNciXt5DmX5
	 r4r91hX7f2mh6n0tGOdl8qge4lFjtH9hRdPzUecgnAaf6xoPFouWDYIWFJuf+l1ECSXG6
	 IT8GJUcxYmtYm8g5EEh3w6ZFba90Ayj8rdMBFRhauIp2WBvw7NOyZFhaSt3akAk9UxPOf
	 w8PjtDj8sau6Mq1Ubwyapied0s0LrrGcZRfLmoPe3DcPztAv8RwlrJ1MV+vIAdBJghkcB
	 u1tDmKY097254KDM6xzu6LEs9hX8dJQkR38GftdXnRiKKWNBfK5s1xbUhSq3ohKYqmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6sJBguv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB8D8606A681;
	Mon, 21 Dec 2026 13:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6sJBguv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38C321F000DA;
	Mon, 21 Dec 2026 13:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860186;
	bh=xlInuo89nJnP2xLytL3/CINy1m/dd+P2ooT345KWLBM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l6sJBguvrpuiWzpYLeQI6Tz7gTyVp9mon9Wh1bP5ld3sLfO1ERXt3VV7uxvqgyP3H
	 gPPiAL5k0vf6Qwspwe9m/8JYQlZ1S1i2nEMMzz7WQgtHfF2Ttbj+muPzGtGiGoECKb
	 YT0yosZSFY25gVkpBMpMrx7LzZM1nYVtlp/X18QU9t53hfO9j8PJbqXnxZzShBr0/T
	 eKiQbM84pmoETR5DxuSOQf9BaLyXz08RviPRAWrlbdMnID4nzRMyCu9HFP5Xx8nFqC
	 J2+qm2fmwJsMvWaTM8cUN+u5rBC/nW6M649+k5Klsc27dqPzoA8Te0e/iCPp9ukFB7
	 m09UodNjFtLiw==
Message-ID: <sashiko-outbox-281712@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] mfd: sec: Skip IRQ handling during sleep without
 an IRQ chip
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261221-regulator-s2mpb02-v4-1-23b95da1b2c9@gmail.com>
References: <20261221-regulator-s2mpb02-v4-0-23b95da1b2c9@gmail.com>
 <20261221-regulator-s2mpb02-v4-1-23b95da1b2c9@gmail.com>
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
Date: Mon, 21 Dec 2026 13:36:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mfd: sec: inaccurate Fixes trailer and commit message
  explanation
--

commit 0e7462e8e336f36ad5eb45de6880e022515e0d74
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

> mfd: sec: Skip IRQ handling during sleep without an IRQ chip
>
> S2DOS05 was added without an IRQ chip. Its probe could succeed
> without an interrupt because the driver ignored the result of
> sec_irq_init(). The suspend and resume callbacks still operated on
> IRQ 0. Returning NULL explicitly for S2DOS05 later allowed the same
> callbacks to mask a supplied interrupt that the driver never owned.
>
> Clear the saved IRQ number when no IRQ chip was registered and skip
> both the wake and interrupt operations in that case.
>
> Fixes: bf231e5febcf ("mfd: sec-core: Add support for the Samsung s2dos05")
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>

[Severity: Low]
As reported by Krzysztof Kozlowski on v3 [1], does the Fixes tag point to
the right commit?  bf231e5febcf ("mfd: sec-core: Add support for the
Samsung s2dos05") did not touch sec_irq_init() or the sleep callbacks, and
citing it omits affected pre-2024 LTS kernels such as 6.1.y and 6.6.y.

Unguarded sleep IRQ calls on sec_pmic->irq were introduced by f6d6daaf9b52
("mfd: sec: Add PM ops and make it a wake up source"), while the explicit
early return for S2DOS05 in sec_irq_init() came in fcc7f3b675b2 ("mfd:
sec-irq: s2dos05 doesn't support interrupts").  Updating the Fixes tag to
the former (optionally alongside the latter) would fix stable tracking.

Also, probing S2DOS05 without an interrupt succeeded because sec_irq_init()
returned 0 when !sec_pmic->irq, not because sec_pmic_probe() ignored its
return value (that only hid -EINVAL when an IRQ was supplied).

[1] https://lore.kernel.org/r/20261221-debonair-voracious-guppy-3f323f@quoll

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-regulator-=
s2mpb02-v4-0-23b95da1b2c9@gmail.com?part=3D1
