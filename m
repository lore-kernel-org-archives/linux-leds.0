Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043222;
	b=LyrNkN4sRmYbPaEo1SyU/JG7b/j2TutL0xC2MnfGU+9OgeAeAVSzCqHtSXXi+kUiDY+C
	 ARND8zct0gMaMaslyWkplqKu59G+ibxgDEJoLlg990PcldTYENhkYbqXQCHHWXmu1pCc2
	 GthdLtvzxS08T6BxJbxTjxl4vojfZoaswjFsFv99LGihVjLHC/+AQtL3qoJW1L9ovHhj6
	 yz0rYKCYr1zyNfb16Jqs2Sn9Y8tEKKo7IiHvCOT3p2/cb7Gq6AyOV0rwwmXmrpHOIStwR
	 fqfHEHNti3IhqWZGRipR4Uta6gGy1qO9KMZtFszpIrIcZvw/8K5QUFwzC6qeuKoJLQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043222;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=QuZQOpqKufETlCB5tZRBJsHUhcQetlNG4qjAlgmfF4w=;
	b=1PeHBYwmDpvKvfCtz5o9ytQztR0iQqvnZ/26yVBVJlgqGf66KGITh8PDW1gWyZ8zOxi4
	 XvkMa+PKnzZlXcG6z7E2OgN/VdUIC3JNcrtcBMXuSvBcXjHrYJadjIJZcMTL1delioFgw
	 BqGDXIBAbJdz1VLOE0tw977WWsD6yU/gOFzlvdPZVKaTgOSXXEProqhVCpTFcIJATdVn3
	 aeEVPJLLtigA6i6eEtFcvZeC09KMEGmJsFSWgIZwavTFbZ/oSH6ybWfKJKc1VqTLWhIqP
	 CB06YAttoBrFsq5AeZ5ZDj3KBNt6mYQkmVutyzZwK2S8r7LHWUcIM8X+lubqjwNPCNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GYIRGnt/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F98606A325
	for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 12:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYIRGnt/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 481231F00897;
	Mon, 30 Nov 2026 12:53:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043221;
	bh=QuZQOpqKufETlCB5tZRBJsHUhcQetlNG4qjAlgmfF4w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GYIRGnt/BeFw9Tnw9V4cI+vc99q9DYjaXIth3umpT3pzZo2KSOQVWR1cTrgcj6UR2
	 pWHfh2e/xrQt45xdtq4Vk85dz0UKGKh2lS+pM4lcLODzh010YAGZqN6sEbgnek8jhu
	 C60+jRr/UeBtsajsdVblduk8qsXmikzGQNwyZlXsVEKYayziRbycSuUNOkMhOv1EYv
	 xiPhncR3orJmjZHm4E/JTIpoZnQ6S3s8XdrdJOCbxqFfTR7ikPHRfMO3wRPhGXn2DN
	 lwVE9Snj7PCV2N9Q6YWwHwqDYVQBAKQ2mxlNP4Z0yJokn+as6nGaJynW30XbwSofPQ
	 ZhPZ/U8F4qE+g==
Message-ID: <sashiko-outbox-241104@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: aw200xx: select REGMAP_I2C
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengpeng Hou" <hppiscas@163.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261130125011.75788-1-hppiscas@163.com>
References: <20261130125011.75788-1-hppiscas@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 12:53:40 +0000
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
- [Low] leds: aw200xx: commit subject description not capitalized
--

commit 1a2dab358f6cc5164bb673e5e7ec8d1ba4f68c02
Author: Pengpeng Hou <hppiscas@163.com>

leds: aw200xx: select REGMAP_I2C

This commit selects REGMAP_I2C for LEDS_AW200XX in drivers/leds/Kconfig
so that the devm_regmap_init_i2c() backend required by leds-aw200xx.c is
always built.

> leds: aw200xx: select REGMAP_I2C

[Severity: Low]
This isn't a bug, but LEDs subsystem commit subjects capitalize the
description after the prefix ("leds: aw200xx: Select REGMAP_I2C").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130125011.7578=
8-1-hppiscas@163.com?part=3D1
