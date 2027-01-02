Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899236;
	b=tOuCeJnfbHMhvD/7RypNHKtQlK6V4o/F9VCUJnMA9ACc4UE5JNaSmkCtZMI/PUnnSVcF
	 cxmD2/klf+WSP0V+i2t/1NaaZo6hDTj329RcaeAmyKUMCUiigGJIIKMP5phk7n1Tyn/xd
	 48EtbRDgk0buFBjmUUMRFDuJCigmkGVC6kgL1iVVk3nZyXnCPuFfvQUKo7eNcJ/FiGe9+
	 0slaH3h89Ke3fcsVk62t8pw2LRe7LNQuvTfmYNiyx/Cmz0IfRL4GeKMNmb+eAU0Lwdn/J
	 AM9o+t9yaTK02boM0aUbS+sbQRZ6JHCsNJRrXsYcK8eSzLEXHlbDM7K1MiZPGSIYZEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899236;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ln1NmiBZE+epUhQ0E/9+EqlGUCe6olIIMghqPAIFrGs=;
	b=DeDCS6oXpv2zpYoW0807AZ6Ut9euwhSFeRKM2eAdofLjeesjFvXJBMgRk6zcPV0b4Q3x
	 1cN4DneGcps3nee4cHMwEMddPCO3mqyg8K0Wh6JAHBECIsI2m1JwgrvYxpxyf7TVvI/TI
	 ljACae2O5hxfvsNlfUNjMiBrAtbki46jSLynGp/n6Eoj7u+TEHj2nnI9E7njkQ48UB96K
	 93O52cAXrKLqrYigrOJGbTjiEjt8ZBUFUjrcgC01CQiAjLHTyioGNbtU375UGa2U1RpXN
	 Uyon+TQoWNCYh9JrapHVHE+N1CocZThjJ/2M0GxebRvAd/UUubJMgvK+hnH0sbAh2EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YbcYVVeJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6BC606A687
	for <linux-leds@vger.kernel.org>; Sat,  2 Jan 2027 14:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YbcYVVeJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B5841F000E0;
	Sat,  2 Jan 2027 14:13:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798899235;
	bh=Ln1NmiBZE+epUhQ0E/9+EqlGUCe6olIIMghqPAIFrGs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YbcYVVeJTSmnRCDydfVk5GiH22WpBtNB7Y/dBpXMO/dx+TqOoi59QlK4iIS+G5aQ1
	 LypooPZ7h3DoJq+ARo1qRSbwpPtQupwxQKgsAyTLMuDP+joTFet6y78Hl3iKFl2n2U
	 rrcq/bsrWq5PmN5y8452iIeSImpkhSRAXySUAaDgbrTBaXYEAlk9mMSW/ApUjnBYqt
	 q4XHVhQ4ItO0prD4DnzoX3E2yqyFo9uZDiNyxvl3KGPZnHMLSpyhYaQ19F/9fJR/Oi
	 LN7tlmq4k6rHjE6neAzng39A77E5UY8D2YlqQS/av9B4bbgtf6cXWB53MYMKJ/x0rv
	 Q1cXMksg15R0w==
Message-ID: <sashiko-outbox-295514@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/4] leds: add driver for SPI driven WorldSemi
 WS2812B RGB LEDs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Utsav Balar" <utsavbalar1231@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20270102140204.027e74fabc082e1e@lapis-mainline>
References: <20270102140204.027e74fabc082e1e@lapis-mainline>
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
Date: Sat, 02 Jan 2027 14:13:55 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("dt-bindings: leds: Add worldsemi,ws2812b"): 4 potential
  issues (3 Medium, 1 Low)
- Patch 4 ("leds: rgb: Add driver for SPI driven WorldSemi WS281..."): 5
  potential issues (4 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 3 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102140204.027e=
74fabc082e1e@lapis-mainline
