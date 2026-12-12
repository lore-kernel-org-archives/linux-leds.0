Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797063525;
	b=dTskk5bQAtOzonTwQ60F4JdN2IAjWiUGYMeMYvmkTve6k4pVxhac7VXfpINAjhzGfM15
	 SG0jVjzLpxd22DaNZMy9BZVMlGEWA9dG2LHEb/pWlj6eVcsIHRp0bUnxC38APyw2B9UIt
	 uu7jeClTr8VQN3Qi8tP65irJ5jxBkqS2O1Y30ITsU2u8G1yQCSyhARawqgFWK++REZSkf
	 +z8OOPUuR2hCbR3SLnZK9OL+GuluxQztirclUGC+acUjKW/B3QL/lO3zIsypGRRrVltMm
	 EVuu0G+VaaZQes8QcUQbapT81THjHKkairASAKDXjSqHiXu34/voPzNT92Z6acsITLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063525;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dKYhBRI6H+0Mkuq13gpdoQlm9jWQ2zeWYlubhJqI79Y=;
	b=rCF9YCQAofzX0qd75CjzsV5ZIlO0TUWiy2g1cBQOj7/kvK/P3UrTSwaweVdcGPFiUsWq
	 8CEti5iEDzd3Ci9yVb0HnIRq/xOOiwGNpM7FgqyZ7JzA9tsFMtlWtob3DeKRGs38zqHMP
	 ovPuivL5q5M1GQIpd6IGNCJfWqWVCPz7CCphzTTFEkb+8J7aEYfmPs/wY8eOiSJjSy7q1
	 pJUtnlyibyyCD5xoKQ6ZPrpXkgtAc41gE/wrK/JRk9+ewb5LQEDU+MBKZxRuJSFPNlqDx
	 /AgQz+I/nvc5yHy+rvR+0c66uZeCF/iXBjiIliPH56D4hqyF99+D3iT8d1H5TL6IjCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JpTOeuzZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EAB1606A31A
	for <linux-leds@vger.kernel.org>; Sat, 12 Dec 2026 08:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JpTOeuzZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC4A31F01562;
	Sat, 12 Dec 2026 08:18:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797063525;
	bh=dKYhBRI6H+0Mkuq13gpdoQlm9jWQ2zeWYlubhJqI79Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JpTOeuzZtco3juuVsBRwN980YsgWIf/VGBE9OlkV6/ILppD7Zh4El+gVUfiPX9r/N
	 I+E5XPyIC7RpRt2j48GJgMzwNiog0wh2EhovybhF8rkj1ONar/YVFvmDJwYqquBPAc
	 ybNqF1dBMQ6sM6YnnspiZnwIPjG9XgPI+rVAcNSZOElsjwtE7uirebBIk+Z5dTG9w7
	 PO6kFbHdZGjc5pkwrwBo9IrKyCfWoXjCbAXXAL6224BQ+mz6OIb7eNQsg4i98zaNz9
	 vlR+FPcwzzQL9zCPJ3CKIaiTyHJrm+LBn+t2ovG2Nzj1g0Lbj679dfov1h07QD0cbj
	 2/48SQl2IRLnQ==
Message-ID: <sashiko-outbox-265202@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: flash: leds-qcom-flash: Fix premature mutex
 destruction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingfei Cheng" <chenglingfei@foxmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <tencent_6A4B1CD78F1EA40E588ACEA06800B62D8F06@qq.com>
References: <tencent_6A4B1CD78F1EA40E588ACEA06800B62D8F06@qq.com>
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
Date: Sat, 12 Dec 2026 08:18:43 +0000

> qcom_flash_led_remove() destroys flash_data->lock before devres
> unregisters the LED class devices. During unregistration, the LED
> core can queue a brightness update to turn off the LED. This calls
> qcom_flash_led_brightness_set(), which acquires the destroyed mutex
> in set_flash_module_en(), triggering a warning with CONFIG_DEBUG_MUTEXES
> enabled.
>=20
> Use devm_mutex_init() before registering the LEDs so that the mutex
> remains valid until all LED class devices have been unregistered and
> their pending brightness work has been flushed.
>=20
> Fixes: 96a2e242a5dc ("leds: flash: Add driver to support flash LED module=
 in QCOM PMICs")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_6A4B1CD78F1=
EA40E588ACEA06800B62D8F06@qq.com?part=3D1
