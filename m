Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849490;
	b=PC7rqErW5TTORHBu36yU7ATcqdjvLSq+yy5mxCa9bYuyYi++g3SmUndml88R6tF8GMBY
	 xHfLV00WzY2AOTcqzW25v0wpJv51E6httRSfWXQ//9r5XOSuV4gG+R7XI2c37aHP/7D6r
	 1naWgIJLpbyqwA63L6PIwDSdB72B1tkJmw+X8jf2TvFuqwc8Nfac+7mBANi7UAA8CdHRl
	 Mbfiq48p0HvkQW9kwM+Fd3Siaee6Vl/W5iugmcYBpeYWttgyx38JhZk2rnc3QKCPqnh5W
	 NXYICXhRAdesJyFOxWNKyjUicXxK84juCoJfbIpbGFn94j/ZIWOUFGSnMZ2GNMsbkyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849490;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zmPIvYf8rOhUW2rVEZOXRXSFWnLx0ZRKXQptgFJbaWM=;
	b=g7HmNtzb+nh7NEEmP4K3VHuiWyzglyQ/5ldovGBzzUeAx2DPDVmEbH8NwfZRGeIiKCyJ
	 1TPhr1+wQD1e9B5QjzLUh8RSMnMxxHAGBtae9tvOas62KFkdHJcKzLzW9+5CLtn8vVlOx
	 kLOsYH5Ce1mXx/eZvYUO7WueBhIGYleWdMq8bfSXUQA8SW7MY2uZshakeZd/gsUmXT2GP
	 NNfslCrM7ogY+EQX4oApLeaL+mWpsRjslS3IXqN5KmOvrkimkcXiSCZGqQ3Hbiq4bJ0ZS
	 GPXIxjx4MujsDqSBvsB6dJaoVY9cVL2+3G5M7OVayz2ExPSOPdbSU6ZrM1EVICuegFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyJqWD+l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA604606A31A
	for <linux-leds@vger.kernel.org>; Wed,  9 Dec 2026 20:51:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyJqWD+l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 742371F0092B;
	Wed,  9 Dec 2026 20:51:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849490;
	bh=zmPIvYf8rOhUW2rVEZOXRXSFWnLx0ZRKXQptgFJbaWM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PyJqWD+lODQvaC+K8UHY/InLVO4ChjqHdX+fpHom4nZYEJbPeu966XwX+QsnH3/0h
	 XdX5/ZrLuH2gUsuhPXvIR9Y/VCpkA/I6HiQSjifnADO/81SvFsb1FYye4173MCWXbk
	 bE8i9KiA3IKq/ia/9YcZVpYiJfiJBwDtvN+tFsn00JIKXukB33j3nwXXr+Fk0oQdJ5
	 sRJkNYKuWvTLlVkGsBNzRpGWTQiJreaNvkmm1VWdkQrMhVnmH40QOVcAOMHfG4nD84
	 VY0PBnkdaY6qbIJJ8JR4PVW+Boyig3LrBlP0c7nNOhXjDq8EL21/hCjQHmGjt1g0ky
	 PF+IS7pitlGkA==
Message-ID: <sashiko-outbox-259670@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: lp5812: fix NULL deref on early brightness write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <10746364-6322-4263-B8A8-CB1DD21CE184@stu.pku.edu.cn>
References: <10746364-6322-4263-B8A8-CB1DD21CE184@stu.pku.edu.cn>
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
Date: Wed, 09 Dec 2026 20:51:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] leds: lp5812: commit subject description after prefix is not
  capitalized
--

commit 0b438bad6c2eb3833651f9aa69669bc17ce761ee
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

leds: lp5812: fix NULL deref on early brightness write

This commit moves the led->chip assignment before lp5812_init_led() in
lp5812_register_leds() to prevent a NULL pointer dereference on early
brightness writes.

> leds: lp5812: fix NULL deref on early brightness write

[Severity: Low]
The LEDs subsystem convention capitalizes the first word of the subject
description after the prefix (leds: <driver>: <Capitalized description>),
so "fix" should be "Fix".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/10746364-6322-4263-=
B8A8-CB1DD21CE184@stu.pku.edu.cn?part=3D1
