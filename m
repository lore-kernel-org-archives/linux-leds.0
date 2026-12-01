Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106361;
	b=oeMW5Y+ilBG658HnhDpFQh5fdpl4+vY+uP2odaO5RsCXnnFVGptVHxQCzFWrGLsNJzYM
	 9FVJcdm6MdqyvXsgAZ11Heaw3b40wgvdJQVRWyHCo02zCVGQCsxEtZOIfUC9V9oa8ypdg
	 zRuCI46wJSa09p9W0F686DSgD8Xkj+1dPyecX3G3rzDkBrz/yAvEtw+7A+O/+YJ82j6YX
	 pxHAyICOEXrqkiQHML/PrkQxvIoMxMmucMwVB1t2Si8lXRpsDYdBjVBqqIo2IGbJupJRP
	 yzdAjLtPBW1wZ2QieIsUBmKmUUKQqBY6zFAP+bxV/0pnOCtWBuDkuGsrgIyZ1q1G46w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106361;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=UR2reQwQbOrcDRtOcdiwf3KMwk83Rzqp2wYg0wVdr+I=;
	b=Lfj2a7czxsobsC17H+Q7W6r/cnlyCERrCUkcO6TDpdAWOs1mZPgBc/GmULGjikqe4rhH
	 K8RrfE6NYVhEaGqoCcB6rxuoVWmChf+Ruj1ZxLSQCUh4hBp7LMn7sqePKrQHomy3c4mtX
	 wPCIJ6ZCNLqhJtC7+9roxJPsWLWOCl86CkXtq475soF5Obk3va+ndHQXqLEaxPRFT0M3d
	 NLrHm2kOXrpPk0YEfeYLB0mNUvRtUgXKneAXh68FzxgJHdLYWRQjMaYnlicWe6jtE48L8
	 4b/cc0Eh4jnOUwCA/qh1LuXU6Si/NI60uXJqieqINYXb4R4oCFbZBPA6O9noCRe9UGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJXZ+wBE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9D2606A31A
	for <linux-leds@vger.kernel.org>; Tue,  1 Dec 2026 06:26:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJXZ+wBE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF6FD1F00893;
	Tue,  1 Dec 2026 06:26:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796106360;
	bh=UR2reQwQbOrcDRtOcdiwf3KMwk83Rzqp2wYg0wVdr+I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mJXZ+wBEzXGdB/KgPEWJa6GGGZKyYdCf1l2VMO2pe4xUiMXkqGQsfijzQ76/yuJ5J
	 j3oZliOwvbqLYBNO2fUHIl2Jjy+t68rm1X3OixWEwk4l8LBVglz3pkNo0Tebg59Uba
	 7ZCWHBbfCT0r/Kfb1IufsWpkEnaz5O3WDXuL3g1OZAoDwY/53dMuHKovVc93TFPorM
	 fCgFuNL7x1/fJbyGChR905JEH6gtxdUfSynt4/1CYS6yFdB6YeY1C547SZA4gp5Eu9
	 /uQe/A8eQaVJHvQNp+aqpxj2TuW+8dI/LxmZ1Ax2CH1m4JdHBKbSOIRmBB7kTbCcSz
	 FEZNoJXehgCeQ==
Message-ID: <sashiko-outbox-242696@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: trigger: tty: fix overflow in ttyname show
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lin Tzu Yang" <rongh7426@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261201062037.880601-1-rongh7426@gmail.com>
References: <20261201062037.880601-1-rongh7426@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 06:26:00 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

> ttyname_store() keeps whatever the user writes, without a length
> limit. sysfs passes up to PAGE_SIZE bytes to a store callback, so the
> stored name can be 4096 characters long.
>=20
> ttyname_show() prints it back with sprintf(buf, "%s\n", ...). With a
> 4095-byte name that is 4097 bytes, with 4096 bytes it is 4098, both
> past the PAGE_SIZE sysfs buffer. Reading the attribute after writing
> a 4095-byte name gives:
>=20
>   BUG: KASAN: slab-out-of-bounds in vsnprintf+0xdd8/0xdfc
>   Write of size 1 at addr ffff00001281f000 by task cat/114
>   ...
>    sprintf+0xb0/0xec
>    ttyname_show+0xec/0x140
>    dev_attr_show+0x48/0xbc
>    sysfs_kf_seq_show+0x160/0x314
>=20
> followed by the "OOB write or bad count" warning
> from sysfs_kf_seq_show().
>=20
> Use sysfs_emit(), which never writes past PAGE_SIZE. The other show
> callbacks in this file already use it.
>=20
> Fixes: fd4a641ac88f ("leds: trigger: implement a tty trigger")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201062037.8806=
01-1-rongh7426@gmail.com?part=3D1
