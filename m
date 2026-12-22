Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966441;
	b=K6BAov8Uapr8B8Bk4e9+B81BeU1DNwJk0eNZGBKME4WuyBdFEIn4s4sTvHVWKOXz3+Qc
	 pzYGiDGRmuAnhCxXihn94Og/b6JwzgNh5K7yfb4NkXjYxBgrvHbMvua2i1ll1N/q4ZSzQ
	 2FzeLIDJLTLT6ANNH8aaQ7yx0OiLLehKni8rku6bt5CvTmjNkfCAagkO+xCjW0i1U4iLN
	 dsQXhewTwmZY8UckygDChqgS+jk7UXOgK2Dm02mHb52dRRWv1xzmPYcO5SaWjXmv3zP70
	 PNvF0zdQqzuQHvYHYvot2TROegXozaF7pudfmYHHV4Z82ukOSITfVRQSe5z7RM05edw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966441;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xUP18ZvRU+MQ/qKX1J1QK+FEE9rpW92lJOCXhBV0jfI=;
	b=iPcsSIQ3v2FPmuBiFp+HhS4HpFz+CuCwz8MmT9+rsECp9YFmBOUY54GCNflfFUeeMy3z
	 30D1Ui3Lx4kUDmncpWt6XbA+0CSsUQIgsYA+D47d2R+BCiDXi/EK2MVxxiup5FAPbmj1G
	 SHDSDwHLog8vUyIrx2yGWUfTsWiFrBkwgWRbtjTf2suVkG0PTHJVpqR9/bwFz5TEvoNM9
	 FZtmqVffnym1xEr/2jEOnl/QnIDGuFLIDSYQhoeyQNBmGuUYxkD4aneNTwXYu+KWzQ4tf
	 tPL8wmKUYPg1t4/UUQkORoHmOaBbaavATLyP2KTpH9paPTKsLlWlJJnOP6uY9XZePog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsaM1p1L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DCD8606A684
	for <linux-leds@vger.kernel.org>; Tue, 22 Dec 2026 19:07:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsaM1p1L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 708711F000D9;
	Tue, 22 Dec 2026 19:07:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966440;
	bh=xUP18ZvRU+MQ/qKX1J1QK+FEE9rpW92lJOCXhBV0jfI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RsaM1p1LAi30aDWuoIu1vrDS9DQ4QnitwRhd0kBrI1Eb7c8T6UFDnIHQEL5GeZg/c
	 lahjR8td8c4eN86DKW4zYfgqg3rXStx1cm0pcNK9mWWMVTeYlDLQx34baYXgtj02tZ
	 0evR54u0qrwwJbqu2AjzL3B5R2BfF0IcsqFdFI9ObkpzcOkh0P/1tc+yTxayM9wJSq
	 OP/PYuMYsoHyCrEHUF42nYeZASvSr37jcN76lw1M42fNGDHH8p0VqBXYiBJ49qQjNR
	 QK3Y6LrV7a2qQDn6oX6fIjZfFOyc86Cj7UPIqgllbRd0cuFxKQb3Hq3tW7xvbUZyZO
	 wJmR5aXuqfDRQ==
Message-ID: <sashiko-outbox-284862@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: leds: Allow the mac80211 assoc, radio and
 tpt triggers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julius Bairaktaris" <julius@bairaktaris.de>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261222190352.3196531-1-julius@bairaktaris.de>
References: <20261222190352.3196531-1-julius@bairaktaris.de>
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
Date: Tue, 22 Dec 2026 19:07:20 +0000

> mac80211 registers an assoc, a radio and a tpt trigger for each PHY next
> to rx and tx, but the binding accepts only the last two. dtbs_check
> rejects phy0tpt and phy1tpt on the ALFA Network AP120C-AC, phy0tpt on
> the Check Point L-50 and phy0assoc on the BeagleBone Blue.
>=20
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222190352.3196=
531-1-julius@bairaktaris.de?part=3D1
