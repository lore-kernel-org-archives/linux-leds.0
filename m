Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273288;
	b=UUS5XhevcyQAc9Oj54Mi7t8787+ByXNwl2foa5HAcF2aMB9M7ihqlZoLbucOs8Ti6qHE
	 uD4ivEIbVA+B83RXrKMz6Rua8OQgqWHTZs/OEIjFkO1q8300g0w34NtWlxkCmrZQjUuiK
	 Vjmg5WZVp/W+6AXiKAJ3t9vVKckTKIvdBGNWxOXOPd73ko0DsGr2HRzwm7Tj24GhtDJ/w
	 SYB3E4g8W8bf1r3zoAZWwWpvqf7EbLCuxRb0R/Z8s6rLOjVyp7Mts8jeQes75nkBpG5aq
	 NT3XmXwdw8VvYmvaD6HB053HkI+cfRMeM3n55UeGUp5GAEBoDi6W1ehAt+MFSTRIG3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273288;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0NpXLamCRslPn7v3NTFpX3kfHCChQngm46KIrFLXeMA=;
	b=r9r10Boy0AuHjipG0bOMQJ0BT6gZO163PYBj07EC/jrbHG4DsUIVIoPfhsboYhiuMoXb
	 9rTsnfuGQj1wFfGpK+2pqtSLk9bC2aYrHlYMpUwlmVw7sI/HgX9V4wBoVOLhvENDxUV5Z
	 C89vOrPOkUspgkTYk0kJTI7pg2z5AgAwCIewdye4wnCVurH+50REdqvJEzoRK85wwe6s5
	 fj8bUgEzCCt6uSzCeqDuPEngyiCZy+Y9Xp2JqFeywGeDF0xkDnSlRuc77xcnjuUiyzJsK
	 3DcgwWv6ktwFmBzFU09g7+GbtsvyW1f7EF+xELTcYricL90nAZPRTp7yChJB0tt6x8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GK+TsWik;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C50606A31A
	for <linux-leds@vger.kernel.org>; Sat, 26 Dec 2026 08:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GK+TsWik
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 069E81F000D9;
	Sat, 26 Dec 2026 08:21:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798273288;
	bh=0NpXLamCRslPn7v3NTFpX3kfHCChQngm46KIrFLXeMA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GK+TsWikzgL2tYBR4b66TANqSI03GsohJoCbFICDOl5g/8slq0BhRHPSPaatsSfxs
	 w/PG+48CaLgFF76Uj5t+jXkL2qFnBL0dhm+kRMRhBZ53THlkwiqiMFxBnWzshyajv8
	 MZGgNStlSzOGsRebU7dy3phumGMuTWoeoslKTys/DZ06Jbgx8F5wPvZ37RIIUmBgpv
	 8NQfcsuHQV7ze1h5Wy0ppknoWqQ+90lgm9COAFADvOFU8xSER9B4WOcR3Ltx88Prc8
	 4UXBSojf3KE4PQKw9x6X1BLMokz6Ff8FmZo8HKNB7Z1sEe90SBdAiEiPmNygj2jUED
	 /o3SqFA7PoTzA==
Message-ID: <sashiko-outbox-288730@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: TODO: Remove completed RGB identifier proposal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pramod Maurya" <pramod.nexgen@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261226081851.1896067-1-pramod.nexgen@gmail.com>
References: <20261226081851.1896067-1-pramod.nexgen@gmail.com>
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
Date: Sat, 26 Dec 2026 08:21:27 +0000

> Commit 54212f5a1ba3 ("leds: add RGB color option, as that is different
> from multicolor.") added the RGB color identifier and its name mapping.
>=20
> Remove the completed proposal and its urgency note, while retaining the
> broader RGB color-control and full-color trigger goals.
>=20
> Signed-off-by: Pramod Maurya <pramod.nexgen@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226081851.1896=
067-1-pramod.nexgen@gmail.com?part=3D1
