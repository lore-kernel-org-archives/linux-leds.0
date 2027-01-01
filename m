Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798791821;
	b=R92uy3xlrZPteQem5i3dTSsL8FBvm9xG3LK52RP1a2A7Mfkmau5+/xTT7JbG1eiOBm0W
	 0AvhMU9TsNlaxThc4s+vNX+uXAWN/gFtZbly/01+RBRGJeACtw+EqFnUQt4rBkRcuDber
	 Ux6RRQS9yjTFdVTZuPtzKMphpdY3hRFCilo87rzlQyQCDvz8c3TnFQnXpjOERnElupiDb
	 kVzFEPH1ygHdm49uaCzkHwkWMfCCkyXeTSE4Eu+JOtNTb6///MrB4+Mot74hoAKRps3Bw
	 Jv7Dfx/wg1TTOxhIERcJOgJ2AUtiGM3PUtBrahgsQSsGVMnapYa3UvAc94PfVol2fxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798791821;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/e5F12hiR9eU+8Y54vRaMqC/crDhyFLPU7yHhehmHwc=;
	b=lW1G8OqE1/Y2UPk3S216tmpqUns35mFRPVkL0wLhf65BF3jc8ia099ZadswoUueug6Pm
	 SqFphKp5n1d0Sn40rDCDyalQYwvlhVPGWQt4JknMipY0xQU+U1KVKgsQ4RJsQ8Yc8n0bR
	 DxcQP93KOjnFoEkA7OoNc2L6ygATK/kaYJUe+eFYmppawTZIeZE2XtisE9L5F1aaRe31m
	 KZY8Ba5kJr4+w1VwzLad1mtnsOR34SgCBE7qn5XFKsi2trPoVhFHnMPm4nNE8C0kD9Jhy
	 FuTgBDZVLyWnKHjyiads34pWrjk0r4afBwKT9AUQlH6u1DJISsAxV5p6RH2so3evvdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+DrPwTe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6ADD606A31F
	for <linux-leds@vger.kernel.org>; Fri,  1 Jan 2027 08:23:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+DrPwTe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11A831F000C4;
	Fri,  1 Jan 2027 08:23:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798791821;
	bh=/e5F12hiR9eU+8Y54vRaMqC/crDhyFLPU7yHhehmHwc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P+DrPwTeTQFp5ItodrsGnHVDjQXXGTUIrdJ4IbqC49241ecyMpljkzmYGNlUPUiTC
	 djh6QGzCz8l+nMI3P8eVjVPd4Tb3/o5d0aCqygmxx+WKyaXEfYBtorchh/qhz63ZI7
	 qq13jTsEVqJPqE4pjnBvpZePXWAvsm6v6VXbUflRdUc/rgWZSRFYhW9dDtHyLbB/xr
	 cIX5tc7Uu2nzjORmv6tX7fes9WwQuTvxZRRIHHXuv/BBZyFEBqoNH44y7YBATp8px1
	 bRnhihbvEbOeJhgGcmwdEZ3j3O0rqMEPpsqfE4CA4tVVkD8ES0UoWWbePc7LDH4hjF
	 TjIDaPb/K996g==
Message-ID: <sashiko-outbox-294572@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: rgb: leds-qcom-lpg: fail probe on subtype read
 error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20270101074557.338-1-liu1298662399@gmail.com>
References: <20270101074557.338-1-liu1298662399@gmail.com>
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
Date: Fri, 01 Jan 2027 08:23:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] leds: commit subject violates LEDs capitalization and prefix
  convention
--

commit 0e855569079b34b9df7a5e7d640f579f3b775289
Author: Jiawen Liu <liu1298662399@gmail.com>

leds: rgb: leds-qcom-lpg: fail probe on subtype read error

This commit checks the return value of regmap_read() when reading channel
subtypes in lpg_init_channels() and fails probe via dev_err_probe() on erro=
r.

> leds: rgb: leds-qcom-lpg: fail probe on subtype read error

[Severity: Low]
The LEDs subsystem uses the subject format "leds: <driver>: <Capitalized
description>" with a capitalized description after the prefix and without
repeating the "leds-" filename prefix.  Consider updating this to "leds:
qcom-lpg: Fail probe on subtype read error" or "leds: rgb: qcom-lpg: Fail
probe on subtype read error".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074557.338-=
1-liu1298662399@gmail.com?part=3D1
