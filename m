Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151760;
	b=e5NZOtAz6X7Rq2se9QQRutExyo39XYZtC7h36NHvvbLk07CqJGWzzCnhYBH0hJbpvoZK
	 O2jfymYI3YMMXzibNrmmFTvZOeGEFQUhLgQ7nibClmAck+Dxgv+NSxKDQlsRMPbocKVNy
	 63TbHWJds6Bl1jxQ86FXCO7vSKDSHQwpM9952XL3UdJgwhaZGopSjE0B1XY8Tpju7LN3T
	 ZLKCbzr5Eg/Sn+PlmUYCV7rtfgIhrmmpusGWnn3ZTL4hY2FgRs6dNAj2SU0rbGBCcnQCy
	 w+sm85CwA0V2u9GEpV0x3f2yTJPGU/7TMzE9KcSvro+GWAYe6o/mjpOWm70K5lxkaMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151760;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6+K+TevhU5l3Vy4+mFuX+JH9bpcAZl7O4EFZqu/zHUk=;
	b=mRz3eQhd5h4OD5TkLffjDRYSvu3aGI8FOULLOO/6/0YGHmkpiyDvcfoPA49CiYqEQJe7
	 SNWdYqm+cqT3UejOGgNx5LJT4q4+VvMkAgM4nP/8VpXMs7lerSK0aC9ci/NtXT97M7IOp
	 HILRwqCaexud6I4mH4g80lF/igub8z+vhREOtihVJTXa6jvWDFY8I8+A7Y/rlULmnXS3F
	 0gI5ip9h9FtiYlmkoYkyYWPUUteUuh5ltSxm/bHYtFqMzl90GQ8Qrx3+SE2w12N6SNF+W
	 VH118L+m+H2bUHf+c4KvgRvfetTo5Mav/JMp1rt2wNwhg8vX8op93KwGJSb8uqXhabA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSyuAB1K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 463C0606A31D;
	Sun, 13 Dec 2026 08:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSyuAB1K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E05E1F00936;
	Sun, 13 Dec 2026 08:49:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797151759;
	bh=6+K+TevhU5l3Vy4+mFuX+JH9bpcAZl7O4EFZqu/zHUk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OSyuAB1K1MzQnPD2NGtCYa3KaN/O+c46jntTcT8NcVJ474hk4HEkOko9OyJAhwR2g
	 FM7+1hSXw6yqLGn/OZxc/3iyvtZPShdHeqdpT/lfHGyYMw6rEMI5BQOBgKt4JkWc8L
	 nVLcU8QNBnrumQz5joumJiKcmMNSodBfy6oTwTLvAQD9LPuScOZCGW0HD3Hil9a0jk
	 PXFq4My1wl3lrFU9XN0MJGraPq3pfFNPX6tsNHDm8+mguU67T7pKGy5f92QKSdCkpC
	 yAofOhjbZ3fhOPxPvOfOx9MAIclstW9NqtSvrBSYO33wI+m0eR3zYbmD48Sm2ZsyGW
	 qEZciGzu5k1PA==
Message-ID: <sashiko-outbox-266479@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/6] dt-bindings: leds: Add Awinic AW36515
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261213-aries-camera-v1-1-88d84cb310dc@yahoo.com>
References: <20261213-aries-camera-v1-0-88d84cb310dc@yahoo.com>
 <20261213-aries-camera-v1-1-88d84cb310dc@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:49:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: leds: awinic,aw36515.yaml omits expected examples
  section
--

commit 2edeef41af2e27b6379b0033e05a33ae5dcec671
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: leds: Add Awinic AW36515

This commit adds the devicetree binding schema for the Awinic AW36515
I2C dual flash and torch LED controller.

> diff --git a/Documentation/devicetree/bindings/leds/awinic,aw36515.yaml b=
/Documentation/devicetree/bindings/leds/awinic,aw36515.yaml
> new file mode 100644
> index 0000000000000..b795e82e1a9f2
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/leds/awinic,aw36515.yaml
> @@ -0,0 +1,72 @@

[ ... ]

> +anyOf:
> +  - required: [led@0]
> +  - required: [led@1]
> +
> +additionalProperties: false

[Severity: Low]
Should this binding include an examples section?

Documentation/devicetree/bindings/writing-schema.rst expects an examples
block for standalone device bindings.  Without one, make dt_binding_check
cannot compile and validate a sample DTS node against this schema, leaving
the child-node constraints and property ranges untested.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-came=
ra-v1-0-88d84cb310dc@yahoo.com?part=3D1
