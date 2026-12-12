Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069475;
	b=bMJbplQb56zyU6O2gSB+Ux8h3DtovgFpMo0OhsOD5Qgq0PkXMMFfEFtoG/yHPBMbzoCG
	 hj6uEC2VrPnZsE4ZRbvaYEKoAOfpBsHj87omYQfLxbQw5GX08/AZmXDqoEafdXBUadE0x
	 IxVJiy0zzvkCpPmK8xflloRTzB1z6+0zaS3gI8tN0ipU8VLI2Gu1fgNW1++zcDixGFHRg
	 yZmQ63rO3hiV4spNBQi46OHUhWZPIGlJigxgeunLyMRnl57zWbbz2s7iuzKxbg6vPa74I
	 nkqctM/QCIilNC+82w8541JBBg51yS8G1ZyZFYtiLPGcOBEQqYFdmFuFdpxOTOBQTVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069475;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Nge+AycZPI0m9OZiyFM2C+kWPRpSZrFu6GPvuESrdM8=;
	b=nsn4Is1gCU46mYSdrBbvIM3e2RWWOcZL5Re94Y1AxdAodwzwBPv6Iba0+U33iwL3+gNx
	 nv1Pw++YUh/9qGyIZKWAf+tIUx/30K7Cu3SAbjICuYCE47Uvu2CjHQmDoQwutOPzB0Z4y
	 srp3eDthjwxYo34OJi4jbYq6jWcVrBXNtw6SzxHRb1eDJN6vB2aSEAIuPJRxqulF+eoXK
	 WFucNTjbg2aHSGeBQYIfGeOD76/XbynnwAyr+u+cd0iaeJUHDR+1Mqfcb/ici0JDhlUeB
	 jh16xFeE2fw+WLftkSpWRdWfCguTTxb4PDzd3a0hNku5iO3/YRBYpQYT5JOGn477H2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EcbH9bc9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71667606A31A
	for <linux-leds@vger.kernel.org>; Sat, 12 Dec 2026 09:57:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EcbH9bc9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14CD91F00936;
	Sat, 12 Dec 2026 09:57:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797069475;
	bh=Nge+AycZPI0m9OZiyFM2C+kWPRpSZrFu6GPvuESrdM8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EcbH9bc9FmfMXEnxs5a1CZzz0DOxrKdEWaQWPsy6tmSgbR26Jre7Ek71WG/CVStWp
	 phEBTG5ZiN1WFXInx1UK5MeFs4jMr37KsPrR86G0J/5VkDEHbva8hh6OnYlrWE40ki
	 2XBVvbLB0nnFzSL1sT7AmCKfGQ8PUTaXX5B7eqCX1ztTc6UdNvovMbgC7zFNqOJ+a7
	 WmwIaQyDSa9kIbx64YGPbVx1l8LHJDoGntYEGAgQMw8sXeEsgAMMXLkLxiGtANEvaw
	 /uCwBbZJrHYZmtP3nJRRy495heyFjqiFOPPIVhbUEAMlW8UnAVeNVTWFJAzzqxVvbo
	 s1CsBwjCXSukw==
Message-ID: <sashiko-outbox-265341@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] leds: sc27xx: Use managed mutex initialization
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingfei Cheng" <chenglingfei@foxmail.com>, linux-leds@vger.kernel.org
Cc: lee@kernel.org
In-Reply-To: <tencent_EAD1B8919F27480FB0721D58D1156C151E07@qq.com>
References: <sashiko-outbox-265222@kernel.org>
 <tencent_EAD1B8919F27480FB0721D58D1156C151E07@qq.com>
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
Date: Sat, 12 Dec 2026 09:57:54 +0000

> sc27xx_led_probe() initializes priv->lock with mutex_init(), but
> sc27xx_led_remove() destroys it before the managed LED class devices are
> unregistered.  LED unregister queues a blocking brightness update and
> waits for it, so the worker can lock the destroyed mutex.  The probe error
> path destroys the mutex after partial registration with the same ordering
> problem.
>=20
> Use devm_mutex_init() so devres destroys the mutex after the managed LED
> registrations have been released, including on partially completed probes.
> Remove both manual mutex_destroy() calls and the now-unnecessary remove
> callback.  Also remove platform_set_drvdata(), whose only reader was the
> deleted callback.  Resources are released in reverse order: LED unregiste=
r,
> mutex destroy, then private state free.
>=20
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Fixes: e081c49e30ec ("leds: Add Spreadtrum SC27xx breathing light control=
ler driver")
> Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_EAD1B8919F2=
7480FB0721D58D1156C151E07@qq.com?part=3D1
