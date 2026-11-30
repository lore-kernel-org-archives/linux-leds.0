Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043157;
	b=nQz9nIQetEaimdkP96/MyfgV5RPCaN21o+DJnQvCuHOLh/2tN4r1K6sIkCLl6hLhF7EM
	 DEUBr1GycFGyrQnB25aP7WXv47LVvC9hEyGeqm+7zXbymYotdgqXlOyosxj4+oT5gYhw/
	 8DnOpu9dm4HAWk3Dtlh3Q7Xbuz+ShiYEUeGqknqurQeJ+JXbfpYLZnxT/g2xRXRfjUlwV
	 J5JJfzlJ8L3yTkW+b0j5jzOeLS6C0RV4gO38DIx0f13Np5EFvOkMcvWv0q4x0N/Djv/cp
	 HRj6DRnWX5Ea7bv2BUl7DPsx+I/OK4r8+arDKfNqbyBXaUsTw+avrD0da+3r9n3W0xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043157;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=JSmVmXlELViqvWW5H0HDTwNWxLHWyCinKZry6OUbb6M=;
	b=EoDdmB7T66aUTKPR1PILKOuBWNyB2ZGVCJByej8K9B7P1GoJrSWex9RAuUQUcT2Co9Yy
	 0Z+tkiVogT93VBpyMZkjV8lvN4R6mLcKed9TOXVfW0tZdNvqzHBmY//0XqFEIJ6ADgJXv
	 qteJOGSx78ukV419nLvhS++knBuJZxJfNPSMhRA9U48FRPCD5bapUDvoHsgQ9olW66D7i
	 H9Gw6cToICg+C5py2JLlrrKymD3sinbSGdX1mKd2EEdT/xmM3bL7xybVM3ICMqdwx0Eri
	 Hex/6MjU2T626HK1Tef8NLtJLlkFsBhTpCYKz159WEFXjNWHNan2Y8A7HYo58V17Ftg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XeUDz5CC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B59606A31C
	for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 12:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XeUDz5CC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 044821F0089F;
	Mon, 30 Nov 2026 12:52:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043156;
	bh=JSmVmXlELViqvWW5H0HDTwNWxLHWyCinKZry6OUbb6M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XeUDz5CCXYDPCeQOMwscygbLA3yDe0wv4ZbP3wjaYxm2d3w4pXnlMSyz2A8BuaFuP
	 LELK1DJgEmMAvTR2tMJRdhqCQnOrOAA69FJtqzIEX4U3hws0esgKwiOROeE2mGwInr
	 FZCqH+lPt0Z2ouJ7vuWnHGnS9PYNOxZ96hcfsIcik52affAW/saCxsY8A03NSyNXcG
	 9hgH8wUddjalllLPEpsAwkhGnzDx6D9YgjuOyZsg6EBI6FbQYBIf4K+VWQCjqym9gD
	 6dslRsxk82gf9K8t1ZJ0VGVmIkMt9p07kfPgM9J8GTjnA3KGz3sWVPsJrg1XZS9Re3
	 yug25SlIPZsKQ==
Message-ID: <sashiko-outbox-241100@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: an30259a: select REGMAP_I2C
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengpeng Hou" <hppiscas@163.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261130124923.75621-1-hppiscas@163.com>
References: <20261130124923.75621-1-hppiscas@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 12:52:35 +0000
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
- [Low] leds: an30259a: commit subject description after prefix is not
  capitalized
--

commit f40b70daca67b2c0f3319dd6549e4c0e5c8e6ab5
Author: Pengpeng Hou <hppiscas@163.com>

leds: an30259a: select REGMAP_I2C

This commit adds a select REGMAP_I2C statement to config LEDS_AN30259A in
drivers/leds/Kconfig because the driver calls devm_regmap_init_i2c().

> leds: an30259a: select REGMAP_I2C

[Severity: Low]
This isn't a bug, but LEDs subsystem commit subjects capitalize the
description after the prefix ("leds: an30259a: Select REGMAP_I2C").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130124923.7562=
1-1-hppiscas@163.com?part=3D1
