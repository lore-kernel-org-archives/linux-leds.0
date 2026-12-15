Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316753;
	b=1SUQr3Ex+EPuYSEN3JP1EUWXjcL5o8aOLiHrWWbJE5nEN32ZpwcSq5HZDoHnO5GNi0d/
	 2hE+zYLsYwm0fHikX7/FgyMtq98Drt04vJtfRoao3KXHzJ86HQDgNMpcufMbtv9WMSer7
	 pIeORXavXkPyWHZVgPEO9gaAKo03hQOQ7mcgJF0jz1aJKTSxD2N6lzYgbZ9RexBs4d+QJ
	 irK+pSXKMpBI/MWueNRHacKathrUtN9Fou53IUFdcwS2ePHREZy+q2Twf+KfYf1anv1JH
	 9K4b+S02RHjNhgdmiQmKkiBxVZg81Qfi5tNPWaUt6EovCIbDOEtLz1oQI5mpVNJ07UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316753;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5Hand8bUGOhupx6trgsDt91f3ZvZsEATft6++msv5lA=;
	b=gH75CvzMwCaPvtasMh4SYLlf2ORkxvfOqds0HVhjB2p5XZaLIXXa643m91LW3RZValzK
	 xWCTASJ1tLEO8e1DitjYVs6aZdjcuLx6K6JYC3u9vecVJlUC+Pxx8AQuLo2cWJetrlx0P
	 SsMEkT0k413tFYQEuYgfK1GMHs6Fj8S9L3tkplIRnWUA4d8CgpKTKcfd+iqyOv119QjzH
	 qo37zupsyYHZMeNc43WUg/xe/E3NGGexxvPkBFlB1XOu7C88uVukpbT5CBA6mbnlskwo3
	 XIsHRZ/s45KM13kiXDpBme+YOiSsjdVidOguskDWt8TImFgZMdxh6zc9380R1Qyi1ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Z/JTUmJI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7F0606A31F
	for <linux-leds@vger.kernel.org>; Tue, 15 Dec 2026 06:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z/JTUmJI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E449F1F01564;
	Tue, 15 Dec 2026 06:39:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797316753;
	bh=5Hand8bUGOhupx6trgsDt91f3ZvZsEATft6++msv5lA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z/JTUmJI1Nog18vASpPDvUbjaANVTNlgyKaI2p2nyC8mIK8kNAlBdhAscSzO4Whf6
	 S+TmQNdBkTSMYf1dGdNJRHBZ2Na7mI/Ii1VvDj6rCx155nXU7Hp5AY8bd2X/Bv7twf
	 YWQ9UMpdsiTm1XY/5zUQqp/1XFtC9/udsCl6IiMMU5Y8pmUUH8pg7GpxNSQvC8At05
	 8394Nurc9ASnVAJzB8iuqSjzMvz4s+dQFizA986/2/R6llo+HU4nl5ziz7VshFS/Sh
	 vifzHViLBPBGAC48m9BXg52YYtAd9TrVmw/HLlcekPW79PStc6uayqhKdF5UFRZBCU
	 hMomB3rOdZRpA==
Message-ID: <sashiko-outbox-270072@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: ledtrig-tty: Fix double free in ttyname_store()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yingjie Wang" <flashhhhha@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261215062835.3268931-1-flashhhhha@gmail.com>
References: <20261215062835.3268931-1-flashhhhha@gmail.com>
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
Date: Tue, 15 Dec 2026 06:39:12 +0000

> Since commit 76675f69bed5 ("leds: ledtrig-tty: Replace mutex with
> completion"), ttyname_show() and ttyname_store() take no lock. They
> reinitialize the sysfs completion, wait until the worker calls
> complete_all() at the end of its next pass, and then use
> trigger_data->ttyname and trigger_data->tty.
>=20
> This does not keep them apart from each other. complete_all() wakes
> every waiter, so two writers of ttyname can both kfree() the same old
> name and drop the same tty reference, and a reader can print the name
> while a writer frees it. Writing ttyname from two threads at once
> triggers:
>=20
>   BUG: KASAN: double-free in ttyname_store+0x1cc/0x310
>   Free of addr ffff888101738d80 by task ledtty_test-sta/303
>   Call Trace:
> [ ... ]
> -ETIMEDOUT.
>=20
> Fixes: 76675f69bed5 ("leds: ledtrig-tty: Replace mutex with completion")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215062835.3268=
931-1-flashhhhha@gmail.com?part=3D1
