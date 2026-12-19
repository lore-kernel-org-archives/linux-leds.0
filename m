Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676516;
	b=jz8GwSSZghbf0Mu8Tjq9xuw0vgB7vjbbwIw7Bv66fV91OdTQXxZWsO9escizgIaYGvCV
	 /EuCFqpVmxvrvi2dn6Ecz5rPDqpXMEz87IZkIa0p4dtiWtvdU7rgO+vcV2xXF70ae2e2I
	 18b84UTOJKbuGgpngriYyuDDQJ7kpQywTOp0Z2WbzaBfFHHyDEklnahcSr29WESYeQNsL
	 Nmbu7SONokWLxtcuYYY9jKmPV6D3bUktv43ZNeWccYtHDVC7YW/hji6MHhE1jA7kWqE9U
	 kI3+Tvl56Mz2bZqJ0X5qiM5vs6g7hOoubfBmYohkkEVm1dCHR40vd2T+BTRuItzk6LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676516;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fJCl6Le1FX9vpOv22tGvLRJksgAlIXELUMJXc5zUpeA=;
	b=gwAy7JOVHDSfttnT5X/+fPrqrSpoIs6hPFsasjIyCCpFh0OGKmGieWbbdVkV76ydffl4
	 ZSfnbmdtH9AcvbmS+SxiPEq8kBvHrIQdI6Qv0Pi3Wrj4oW+kRm7Kw+5Vp5Z29i725FcSz
	 NNI9IYuEj3xzd/5I5BG44hIxEnzFXylja8DBuPWUWxtnupjSR4R85g8tNvnjxpfhYDVmG
	 s4KvSFNyaoLjmRq5sCANRoEKaubK0WvyA/3Rv70gqxXtCkNI+TfQEqI44UxVLulC9QbcO
	 Dfnp932vmzhl+fiB01IqrHhLcpxCO29TEkO8P6GfS2coU/ETF/rJetjCSxDtazDXhWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=my0+iMoz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6117A606A32F
	for <linux-leds@vger.kernel.org>; Sat, 19 Dec 2026 10:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=my0+iMoz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E8BF1F000D9;
	Sat, 19 Dec 2026 10:35:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797676516;
	bh=fJCl6Le1FX9vpOv22tGvLRJksgAlIXELUMJXc5zUpeA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=my0+iMozGQiBmGeluM+xownHoYva3ybUSBp70nMZNJ8BZiI4JiQXekrw3Tbv0LiC0
	 t2M0uFsdEaLylTWlBfJePGyxNcCg+98Yqkb0EaEuTXBYna2WV6WQW2fMu93cib4hUg
	 lstwP0v/lfgKP5GuvjlQoOVxdh6/+JVjJULJAq6n3jYc19qJkEH54BfljqaT1kDUgQ
	 KIJMrT6QZC5MbR9kXToSXTr9I6d8hh0soAOfFqHidXI3BilX73lC5sBot3tVPITetH
	 Fjc7DIJbe/DudIEu6sCiBNmlw9UV0Qw5+zaVHmRYUoCErQVCfBxQn3Jk7oBTCzclXu
	 hG9uPzn/diBAw==
Message-ID: <sashiko-outbox-279347@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] leds: is31fl32xx: Fix chip definitions and
 initialization ordering
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jun Yan" <jerrysteve1101@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261219102632.120327-1-jerrysteve1101@gmail.com>
References: <20261219102632.120327-1-jerrysteve1101@gmail.com>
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
Date: Sat, 19 Dec 2026 10:35:15 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1-3: no issues found.
- Patch 4 ("leds: is31fl32xx: Register LED devices after hardwar..."): 3
  potential issues (2 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219102632.1203=
27-1-jerrysteve1101@gmail.com
