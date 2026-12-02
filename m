Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233225;
	b=jdjVkQatU2t6FN5THfa+bvdEXO8yHRysUXv+IOjG0n4VtOhzpDxGbZFWCBNnLlEpevmH
	 4zeuba20xivRg3/CDjsMznNGQ/OP1uWmzqjd9iH2OmiTC8kmkkRKx3RgXP2nAaL6B3wuO
	 2Sq4IoIPJqJmqWSC9BQamDQadBZL70eOB+86gi9QAbbih3c50hcy9DRYIMuVnIEkGSSHS
	 lJ525LjSawtSWfmEPcQEtl6Qxv5iQoxZkdPW0scARxBHRVcMAMa+q3bMZBBNZoM4mTVQ9
	 /rFVxGYm4mHDbn05KyxiAeZjFJXLhmmShahU6F0U6aU9cQaa9xpZvSkv3JeRC6m2InA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233225;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ZglgnGbjfXCzMFEfVOrmHZHicu6tedCgjfGAtqQG8P0=;
	b=1tFehyhRxfLLdRPw3/CFYtIlWFg8paXrizFAfJrpJdS/ic+BDOm+XvExgeF3bincTJ4D
	 xAmFAMrAPtOnCSON8hnZyeoTL+xTRH6s6IKehxELU1Wla79r908Z33uQ9yNZXuNCHhUYK
	 MRQ0w3Mv76hqrHvEsuUBlzYV0fCrvY8Muav1W75LO8IL/7sjcKOQlOsKLGJJ9kXdKANfZ
	 Jv53qL6O+clhHsqKwYvS4dSexQ3Taht7sIIoESyzUTEFLAQ0z1T8o9oIzNmHrgxkCituq
	 fc+vJauCW7+56BhBHWeZB6kssfTiK0zKWQBqrCsnmYQCoO5jMwchP1h5rFCtTtbvqtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxOSpNDt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B8E2606A322
	for <linux-leds@vger.kernel.org>; Wed,  2 Dec 2026 17:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxOSpNDt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22A871F0092A;
	Wed,  2 Dec 2026 17:40:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796233225;
	bh=ZglgnGbjfXCzMFEfVOrmHZHicu6tedCgjfGAtqQG8P0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lxOSpNDtI6whk8HWcvrjPXyFjVKtgSF4wRChYhOkQcg+bG8p1X0sCq1izTL/toBN9
	 vfPrcTmOFm/yKg+BCSQhWJlkWUNACwov9oGdQAYgS+OiZi75vEZUlYYr//vyQKpDhP
	 xFTt5ZhLHKglXIUmqmNKZH8i9fwv0YvNjl5/doX/dxpgzkrzcWkIM5ShMVnbTzGf7+
	 NrVqilaKJPaupulxgicKtaPtZkc4bWNxBVJVFz9iOBoNY2PZMymFGNPKJ61HOObCgA
	 yrxDGqzniHipCfsj1Gn4SmAkr2LtBmRWrtvFgUW0xoxh9iwV2mqp99a5N4K5S6e8GM
	 8RXw9tlJmcweA==
Message-ID: <sashiko-outbox-246354@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] leds: Fix IS31FL3293 reset and
 leds-group-multicolor overflow
Reply-To: sashiko-reviews@lists.linux.dev
To: "Matt Moeller" <matthew.moeller@kinze.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261202-for-upstream-v1-0-709b6da8706b@kinze.com>
References: <20261202-for-upstream-v1-0-709b6da8706b@kinze.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 17:40:24 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-for-upstre=
am-v1-0-709b6da8706b@kinze.com
