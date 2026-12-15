Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341305;
	b=vUJ6Hd1TJPuiPFsR9+QAOmd2JcqBxGlL9GW6DphFe0rbA5hS5E9diFrIUukVBVFYX8TN
	 cEpR6IHx5FcjBFCnenBIT1T9YIweebhOXTsPpA1+a4j1zi4rXB6cSjoi6eh2garJTbYJd
	 hOSccxqW4obVc3odm82fgS5jgcPbG4Zg8vBbXNgA8RpL44FCvYrNE8EwFwLIYNHgKPPrm
	 ntONLRQnYCZVIjIpzWNKCDAxThHwDDDr8VRBQPr18cxn8V9eGBMlxEjBFszrBEjgJ1g5t
	 +hfKnf2YfwsecvowVKAL2AiGba/BylY/QeCW56Qjs6/bnXUQYdyf4Ev3LKF53K7GjiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341305;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J6ERQnnNAHehmS6xH9Rm3Kr5hpetOqLgvkT4r+p9fQ4=;
	b=m66X+wirArwamfMm0NcyydkjBV0fmVZ0mYUqZYyekmAG4lHeghTO1J72lcoO5K/iYL9t
	 UKG9iT9nDph8VcnELWPh/LJzR/U2OJ9fzNLczEWMYJ5bDQtdrZMKr/v8kZ1erudfugiVM
	 SFYyFoLv1Q9BMM8G1IcsrXUH8+G6bx4GInGDWNnCIs9TPrCARZsRas4qJg45qzwvEMh46
	 EJmTS6OMwNQZ1hNYiChw+twQNW02UQ911hAaJP/SHUc2Q4UrAXk5BIYU7wdIVqdly+OO4
	 WnpbV0f+Egm5iztqwfDk/GnF8xDn3re+SZGVOD0U3KD87i04uxOIUVVg31T+tlBvndQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGE7uG7z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C9060A3808
	for <linux-leds@vger.kernel.org>; Tue, 15 Dec 2026 13:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGE7uG7z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3B9F1F0157F;
	Tue, 15 Dec 2026 13:28:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341305;
	bh=J6ERQnnNAHehmS6xH9Rm3Kr5hpetOqLgvkT4r+p9fQ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XGE7uG7zqTT68iaUcDN1C5SJBwDEtcJIOXRfL8KDGEuQ3vmB6EllbJzzSW2ffn4Ce
	 1iu9m+kv4MBZXMZur6AWbYANhaQPIkSfZ71mbsziIQgdJyffflmuEAB+oaPoQgJLiO
	 iKlbrUF0kVTkJfICJYMn5vOxNFmcm2Ir/MP3dTlB6v2mcd4WDYCQFYNrDk9gWjw1Oa
	 KkALna/fcOO8Rh0wS3j8P46RvE7UC58AR2WApebhABlz9Um3XoHQ3XGDK4Kp3UrJSV
	 a1eku6G/MzZTpDyU9dZPrtrTzTveITtbGlpO43ggGbzN8vr2nlrETfcGRe4B+ClyDe
	 Fq6p2KohpuUhg==
Message-ID: <sashiko-outbox-270666@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/1] leds: mlxcpld: Unify the close of the comment
 block
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>, linux-leds@vger.kernel.org
Cc: lee@kernel.org
In-Reply-To: <20261215132458.3460928-1-andriy.shevchenko@linux.intel.com>
References: <20261215132458.3460928-1-andriy.shevchenko@linux.intel.com>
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
Date: Tue, 15 Dec 2026 13:28:24 +0000

> Unify the close of the comment block by indenting it as it's done
> in more than 5500 other cases in the kernel.
>=20
> Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215132458.3460=
928-1-andriy.shevchenko@linux.intel.com?part=3D1
