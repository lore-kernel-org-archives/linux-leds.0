Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960213;
	b=LF7MwnKDzeTqT6m1Aw9fwom4P/XN9P0ZE5UgcKcgmQdHnXFqFM2QPNRK+C9JP56Nhu6R
	 nZ+kgyyAnDiwxiWY7TSzWFSrzyDAP1k9kUEndwJK4ImJ4LebxobEWj7rdS8PN96LRozrG
	 Frwhdfy+LtdwHQZbvNUSFRK2B4F5vfOqZGFB25sm23ZmU9xctqlUx7WOAGmyeVW13ufm7
	 h5J0PDHyoRjwZQRSXT2r7rqaXdSAZTIdxKy/xs6oqXO33u0mIRSi9BMrIpaY43x4eRt8Q
	 K8IZ+06JaJNA/ieXwGeOQHpLIeIojdlMWBC/22FVN1IuDS4BpOjqgHyWGRhthYZwQrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960213;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=YYnesbDw3xH71ZaocciEUJc/qxT8ThyUXM/zIfrhW94=;
	b=O7PxfrbM1wjvs2HDdb6CtGsTb7aY7Xt4iwfzC6OcYfC6/q2BYfvWqhMT5crbyngantbF
	 MVjYsOL9QvsFMq2ILDshVGnh+W9De9yi3yTU6jjqKc7Bh6Iv/j0wSrZ7l5AL2La7KQDTx
	 qrXR3NcDM/MPC0Yzlqs7RLqUlUhSjDXKE3w3kr+i65xl9vjZxGvBXuh22JBxvkchXErHv
	 TSaWU5ltzrGr7ilm2rlpO5j7eM9yApvjqlqTiIvUjgf7EYPUAGlB1Fd/9JYsWlQ7+f41V
	 XQIu+XNC875e95z/bgiPdBiFEbcfPaaSzkTPyQ+KvjMqyviiNFJ5aMeWXJNi56kAyfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjF3q3nC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD85C606A325
	for <linux-leds@vger.kernel.org>; Sun, 29 Nov 2026 13:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjF3q3nC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DC891F00896;
	Sun, 29 Nov 2026 13:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795960213;
	bh=YYnesbDw3xH71ZaocciEUJc/qxT8ThyUXM/zIfrhW94=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JjF3q3nCxDXAJeHT/Lwmen4MlOu0oCySJ/VZyhGVFGpvPUewh9NLbLyUTuVBmmeWx
	 cPIYvQLLZPSGz7dAhhlkjjXcRutRbn0skke7vxh4/xpfLgvXnzP9rjGLd4Av2y9XS1
	 YYZ83JK6G+0T7vLIVLXZMtSkj3b7lp+anaZvITxCyPT5Zu5UF4XlFz5lxzc79YLFc0
	 BC2fCDgQsy2/vLzRp73oyddq2JvRpIOrCXTfINrGaBBgf6CAsUBbBIuXHvKxrac90C
	 XAKFYrjvMOB8HbBXwzjCsUwVJlyrW6oEFb1NIfNZJTIUgVmon9I0HX7iY2vdn3rUUz
	 LbyXGGvO3oqhw==
Message-ID: <sashiko-outbox-239653@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: rgb: fail grouped LED probe if cleanup cannot be
 registered
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <1298662399@qq.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <tencent_492089751D9C72019D7FB92B87EAA98B5209@qq.com>
References: <tencent_492089751D9C72019D7FB92B87EAA98B5209@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 13:50:12 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

> The grouped multicolor LED driver disables sysfs write access for each
> member LED, then registers a devres action that restores access when the
> group is destroyed. If registering a restore action fails, the reset
> helper immediately re-enables writes for that member, but the probe
> ignores the error and successfully binds the group.
>=20
> Propagate the registration failure so the group cannot become available
> with a writable member LED.
>=20
> Fixes: 37d0849ed392 ("leds: rgb: Add a multicolor LED driver to group mon=
ochromatic LEDs")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_492089751D9=
C72019D7FB92B87EAA98B5209@qq.com?part=3D1
