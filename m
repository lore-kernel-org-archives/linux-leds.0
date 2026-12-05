Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458507;
	b=v1N++Kox+tEF3jtjxo1YW9o+IS4WTxDSr96O6TzxZCoJV/He6ZmThvmz5CkdA2cYchK5
	 RRxK830xGPmBAWJMbnTvFeXF9Bdz3BMcxy/F0EdZnCj0YYMrA/e0sEnODCBvaiSgFgekv
	 RwqSsa+MtVkGHZS8bEniFpgXnPO/7jdYPkUeaHJAj+o1/OlbvN1JrSKmV4GieafeCBzce
	 FZJ/UHVf1xQjOtN9R5o/UAs1KQSkJdUbgdnVtSuemDBPyThl0LkR3HERPuYSK4jNnYEuB
	 rnlxmbaqRZu/ai727ASfo9/cIK7kkf/VVWL/d1ZevJCwWjXwMkwDXBfaLJyxvM5hb7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458507;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=clNZp57RaY+PBHyvZebd+FtZEURp8EcOukL5CeKRW2I=;
	b=W5sE0CIDTF67VykcmJ80rg0CIzPs7ah8iDGYMI2EcYc3hPbp0aadilzBRTy1KdoS+gFr
	 xOjFVWvBxiwL87VAD/Z+J2VkW+2gf13hilg7FV+KxERawH5aZc4ZWFsfrSlxVOGJAlclF
	 tLVK4WvFSjTjrKiYtFK1AoazjYdE2875ndn6Sij6HXNt3cVccmNTWaYKivlGEO3Q8Gj7q
	 XQFLzWj2BpTSHVbMWTBIcF+mMnN9+HC16pi7c7xd0K4bGJL0c5OU+tNgWtlbvFF0Bwl/A
	 d5+lNcCqbo8X1s6zgLijckuzwP1EjetQMhEx5K7JuE4XN5H/pYbJr17d6IQm8IygAdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m10Yr0n1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8233E606A333
	for <linux-leds@vger.kernel.org>; Sat,  5 Dec 2026 08:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m10Yr0n1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC0591F0092B;
	Sat,  5 Dec 2026 08:15:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796458507;
	bh=clNZp57RaY+PBHyvZebd+FtZEURp8EcOukL5CeKRW2I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m10Yr0n1rYq3ObjVb4pOyUGT9oGjBMhw5oYMeYNoFyf3Sn1eq5qfiCaFheGICJUCB
	 jSCmkXbwmVa//IIA6nm4umvyEk6PWoWeag5tXoBmPqGSVCTZldm++AVIZkKxdr7ZOW
	 RhkIMwvhbCenGaC4/sJG85cX4tbJjVDMCV6gR8BQk9ILmzA+0eVpVZ0rJcprxe8g5O
	 ddcvZ/DyfafcPNDw8zzhDy3mLRzHBOiqpWEXBYdzcfWfe7E9r1i32mTwZJaYgmVU5N
	 SIrRTdKEfwtP5gF5ERs2R9v3Pmlh8ctoFHS0fegiMnFfusE/fTa+ckv8c+viXDI+0J
	 rI8Dlbmqji24A==
Message-ID: <sashiko-outbox-251260@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v9 0/2] net: phy: dap8211r: add LED control
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Artem Shimko" <a.shimko.dev@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261204081448.3199171-1-a.shimko.dev@gmail.com>
References: <20261204081448.3199171-1-a.shimko.dev@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 08:15:06 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("net: phy: dap8211r: add PHY LED control support"): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204081448.3199=
171-1-a.shimko.dev@gmail.com
