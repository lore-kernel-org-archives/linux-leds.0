Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325490;
	b=sz33vqfa/FTJnSkrWiw9hLjqqkXLiyhpePVxhXuLDW6mOyqmr/y5fYx9Ud6omzrALsqq
	 y4lUbCvJjgeCHq/WZngJyEkriE6cPzMHIgutwNPw//pi55pOItZuo8aEu3Nub/NTd/wMm
	 lIIXqurRVuDsQ5PrfFkwFAgosTqTPJFczfD7NBjuGIgid2+EiAU3kaSU+QLx0TUE7XeDj
	 KqTNYk729TEOOEbh+FA37lRSFAGKqnX9VrqfYwEq7jaDwUyUemHBhrjHccBPAmqsLmpWh
	 wYhtxjx5JSTbt+/slBQsENFbWrcTItt/ZbAZnEo4AG2KdFMDGfpYyFQn7BltQaL/kkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325490;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZRUrO7wPY9r8Wbt7SJysMer6tIAzw/QvtHHah4OzOHU=;
	b=hV5sYMcXPkSzZ62tgwSS2S+cahEvCYGwrYwa+LMLpVcsnu9zFKXbM9+k+2Q6IKgYcDga
	 12eWFumlSWXw7Gy2yR0bxw6o9oEHWwqMk5IReE63vGQOOIzL7P4u1cNc3D/5jYxc8iCBR
	 MBj43oKLk+3e8X2x6MHYys83u8DjIrf/5fFQNf6PFAZ+5AFTU0Ury9CIyZqkqDm03SBdG
	 GTb5AzTIU1CjOvH8iCQ5lHAxQhicIiyFtNC2LLtXM5cn5EmIj0cXvxt5mXGPkqixdhjZB
	 LhCSPscE5wudX5OclIexfp9WWuTSue8VMnoOselWyAzoE22qXxE4SAnahZ/SRpqc6Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IpQ6/rid";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDA2D606A31D;
	Tue, 15 Dec 2026 09:04:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IpQ6/rid
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4510F1F00936;
	Tue, 15 Dec 2026 09:04:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797325489;
	bh=ZRUrO7wPY9r8Wbt7SJysMer6tIAzw/QvtHHah4OzOHU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IpQ6/ridL31/YYEWZtQoEDAAFLDK6mGXbb9FKumMmmsUC0teEhrZj7K3enVYOlsgc
	 j1eeh72JAnnW3UwPZv14GZwDSjKKaypghIpQ81B0ZlH/c84/eL+aoOGJbTs9xGWAYh
	 fGvnjkX4sHxnK9Ry1L0HFN3xsCUabV7IZFQKtCG7rBq/u3C2j7aR1k7zBTwfUMbzgm
	 V6eqIOwkmeqnCyEioem2iq7QW7GfBmXl/XoTbrib2U9nECiiJMK1wM7Dpv6itUoUjS
	 naH967fTsdBXcFTuiOp182pfODy/J+H7M2NaY66prF3YnHj8DMi+STZWOwVnmzxeAH
	 XNwWkj5iGH0Cw==
Message-ID: <sashiko-outbox-270270@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] leds: Add StarFive JHB100 heartbeat LED driver
Reply-To: sashiko-reviews@lists.linux.dev
To: lianfeng.ouyang <lianfeng.ouyang@starfivetech.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261215085612.4260-3-lianfeng.ouyang@starfivetech.com>
References: <20261215085612.4260-1-lianfeng.ouyang@starfivetech.com>
 <20261215085612.4260-3-lianfeng.ouyang@starfivetech.com>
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
Date: Tue, 15 Dec 2026 09:04:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] leds: commit subject omits required driver prefix
--

commit c32572687984ad24a86bb1dc9d00f50705eac63c
Author: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>

leds: Add StarFive JHB100 heartbeat LED driver

This commit adds a driver for the hardware heartbeat LED controller on
the StarFive JHB100 SoC, supporting hardware blink timing configuration,
default-state handling, and clock rate locking.

> leds: Add StarFive JHB100 heartbeat LED driver

[Severity: Low]
LED subsystem commit subjects use the form "leds: <driver>: <Capitalized
description>".  Should this include the driver prefix, such as
"leds: starfive-jhb100: Add StarFive JHB100 heartbeat LED driver"?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215085612.4260=
-1-lianfeng.ouyang@starfivetech.com?part=3D2
