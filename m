Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894227;
	b=MYjVhHGiybL23Kh64h2HSa2xYe1++/Cj4SgYXI9IauKXnB01TjfbVG+zfxEXGPQ00IU2
	 FadKj1Ne/AxT14TA1ME3KgeleoCrKlubqfVLbRKNeeAZaw031R0DmONnBw/ekTgovc7wI
	 GmwhuhGVD/9MLk4eSia8wZv3L5a3AdMhxwDhIBqbxiGyqX7Qcslp+fElfQZsjCJkf/hqe
	 z0rET+SQE1sLu2pTljK4KX4KAZgnuk50TJ0Oe0jtk3o5xVfIykJCDzeZVcxwudukAxXBq
	 DMIv/yOi6V2P3KyfgpufR+Y8mAWd4upLidiC5ePVcrkPixYNa7W2Jhp1gHAqr8VKWZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894227;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yYbniFQIlWIG7AWBJGgxHd15pLtLX6uNhdc96qil2EY=;
	b=aSs0oDnW/3VkTkfgOWWT79JFPFwvmjcnxAPT274WtmTvy0IptGZCUfxjOviedlsNWj40
	 pFGDhMrSEJnYtonB02QJhGv/23n0WlFW8zVchIQ6Sc5rfpCIl7kp2ph+gqB4JUibulL9A
	 kiKJ+MXsvWj2aphqhVDmTa8G6pzOsWpOFrhCv3tVo1II4Uf0bMvUyTf9jB++LAp5UJgs2
	 i2SG0TAuW/s/kUcGsaxyHJKM5+vBd1aClnxYiM2lxFB3tzvAG8nl5TQVyf4R6L3kxa3zh
	 sAFIRWdPJqJk0ASt2rZM+k7y9012s1xnc7vIgMNfuOaUta4K0Ur+WFXpC3fzpnP0hMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPFTTRtD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B937606A323
	for <linux-leds@vger.kernel.org>; Thu, 10 Dec 2026 09:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPFTTRtD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE08A1F0092B;
	Thu, 10 Dec 2026 09:17:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894227;
	bh=yYbniFQIlWIG7AWBJGgxHd15pLtLX6uNhdc96qil2EY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cPFTTRtDGZX1zou1O6aVqMJHgKrDwdZKoA7H6YAtuFLencjK2fRSv7pzH8NlO5vnY
	 ocuIt1PEOODkZU4UazWRiT7UHtPRTNZcJVqFmrhW0E3epf1TomafH+0HRIYivi5M6d
	 lfjq6Q37sAMHHVaY/JUd8T4yENgANhJsM8JTSonwEYbhLR5CnDGIRoSoFiNFzk4VP0
	 k4rULZgA1wgzDpMP/Gyr8ixBqSdwKHcgmbTi1EOCcAJEmsXuSDst7pj0qOPjDs+PqE
	 +E7X+g7+h2T2V5ttyc+kedmoHH/d3YgtRyVGz6J2fHnr0jVxCXNcQXNHn1Z0FyUx65
	 NqXG3mhUGXuXA==
Message-ID: <sashiko-outbox-260650@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] leds: Add StarFive JHB100 heartbeat LED driver
Reply-To: sashiko-reviews@lists.linux.dev
To: lianfeng.ouyang <lianfeng.ouyang@starfivetech.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261210090335.2656-1-lianfeng.ouyang@starfivetech.com>
References: <20261210090335.2656-1-lianfeng.ouyang@starfivetech.com>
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
Date: Thu, 10 Dec 2026 09:17:06 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210090335.2656=
-1-lianfeng.ouyang@starfivetech.com
