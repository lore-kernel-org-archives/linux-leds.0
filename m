Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320226;
	b=OmvwFscSkEB/8d94R7hDAudR08Ic/qu+We3WVaElCKELDm/F7N4HqC311Ex5lLKrS+qW
	 9TIiLYpD4qN5gkq+GAHXx2mYX2lAFUg7RG//EDWnVFTz+66IIbDQo+G7qIEniOfygUBCq
	 k9L/MNgarbtoibazNnMP//4o1DaBc/4HpnHvImf4SOk9K4My1K4Jd1hTxJ7bN0jPA86+c
	 tkr7ZQcmRvaA0SX/f8SU7SRv0hG1nKviKLVRHom2wjOLJXrJXQAFGCMQU/9Fh3DwTNDhV
	 0eVHYTdm9N9oERfZ7FNmKOvBMJ8VG1d5HHXJ9SMZn/g+yPLU0gT2nTQaZQJEwfKhFKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320226;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q0EEe2nge+/8VOI3H9joBeRe8REW6wKL3Mmjl0hTJuM=;
	b=XADuA8ewJe0K3Fg1UPblsb3Bl1xr2i9FG1sNrmfSiu4zLVNsgIxVUw+0tg5vSbMYQw1o
	 K9b6bnEPotTc/0JQTz0W5DnGdeuX8mIYZbjWVFeydW2mNzhGCtaP2ZKReOFbW4ZXuwqvo
	 n2nrnRc7a0wRdIRz8pUk8G1FYGpUYWeaJzsUsmAQBS9yHwSI0yowkuSiMoARxU/DeOQI5
	 /eNKNa/lhl052k0sVWJvWBdm6sAKGR1BfSW/ySTojsFFg/FJjnuiCLL19OupfGrdpaQYM
	 HaDyyRK8odzxJYiDl2laFeX7W0iEQhpT5SVfyk6j3mJAZs0o1ui5h6DQrAfLDLy8PKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I5lyTtm5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDFE6606A31D
	for <linux-leds@vger.kernel.org>; Tue, 15 Dec 2026 07:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I5lyTtm5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71BB01F0156E;
	Tue, 15 Dec 2026 07:37:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797320226;
	bh=Q0EEe2nge+/8VOI3H9joBeRe8REW6wKL3Mmjl0hTJuM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I5lyTtm5CcLMxRX1cRisv+0Zdc5HdEVg+kj1JWUoOgpe9mYSdZye7NguoBH0M9LDI
	 8O5/9syMXbdJjnfRdP2gl0OnENE6sRpMAaZZ+9gyKLX+58m44kmYAI+F7r1HvugH5N
	 jMZIww9h4h0MEyoLm3BExW2imZi6Bv1QKU5aisDTaj+tMNZcwM+LFTdi2Mlp4hGelO
	 AMcVEdYqNlRoUO0GpiYfv9UvJN+etajk+UXc18h8iEnNPoGJFuEfYcXJDaRl2VH+gI
	 Q2CO987dcgNqV76+CAcfC0GgtI8yd2p4pY+z+FE+J1or8Bm1EbBxVpBFCl1hkP7cOR
	 RaBlvAD7eqrQg==
Message-ID: <sashiko-outbox-270139@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] leds: is31fl32xx: Fix chipdef entries for
 is31fl3236 and is31fl3293
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jun Yan" <jerrysteve1101@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261215073121.565149-1-jerrysteve1101@gmail.com>
References: <20261215073121.565149-1-jerrysteve1101@gmail.com>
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
Date: Tue, 15 Dec 2026 07:37:06 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215073121.5651=
49-1-jerrysteve1101@gmail.com
