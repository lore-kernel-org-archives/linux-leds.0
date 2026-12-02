Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219990;
	b=nkEEUgWGhVH0PLStD6uLZcVWW6WH5n97yutK/mwZOhTQMRxeR6zv6qpWrB95mBzFNBFy
	 K2sBDxMMNVNIXlySZTY8ARoLLmjG+PJG6MOdu3ad5r7jrmdDzm9TjGJE5sz8HILxrguC1
	 o7JxJyZpVd78X73ZHCVhcvOJRmTHfpE3aENi4ZTqOjVNZwA2Bhidp1urGuCc3kj4idMT/
	 DWQ2ib2SYiwnAr/Qtcw33BGS2kh/lSO1hm4XVMsaQNAuwQkijz052jx5B+KvvJrIpn+1y
	 iY+OeOAR7ncAWmCm6RZcy9/atiJuuPUv3U4ELpAdJoa0ftrf+BWFn6u5YYbA0cWKEOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219990;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=nz+8RWq7IQTx1/BTKeBdwSVXc44j0yFPPd8irB62Y50=;
	b=aTFzq8wWKh9NAUNh8zojrUGiPAKuywnmZFkCLDvIym1BLZJ/xBNATf0bQlFNtCEgwDgF
	 90DBjdSD9787St+g09QrAfULTpgPkKhDU1eARrwNkpZUYh1ilIx3ivPJ63/SvsnPG9p27
	 aLHxq+76z7ZL4sk3/wCKsIqGD3SotTwTAT+e2k+iE6s2gfJ2CqDu8BQrSlWOOEuzgA/8N
	 Yg9fXSFGjBPH8fc2vGlllom83uBDncUXrDi7OtY2B5aS8CZzT4quzj8+LUdHGPjR2u2wg
	 0wZqcrnAGObhSuZopGN8W/7PXyh/oiFKrkve7D4Z+29IXgpmu27ulOYCnvjOrxZPBzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeVaFg5y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4130E606A32D
	for <linux-leds@vger.kernel.org>; Wed,  2 Dec 2026 13:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeVaFg5y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD2551F000C1;
	Wed,  2 Dec 2026 13:59:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219989;
	bh=nz+8RWq7IQTx1/BTKeBdwSVXc44j0yFPPd8irB62Y50=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WeVaFg5y51Iqjbitu6N2xtY2mRq0lPaGlijgWjU1KEfcPjEgxJF5NsMWHudprWRH0
	 8ZWIhTnlD4QPpiiWPtuDllpsyEU2MSbXV29z6HQVTJTIPGhLu7stS3fyDff9XvZzce
	 5y1c0VpgvtytqKC2umehSTL5Zda2EPyQtBGsIHiaP2RtBHpd8MnYnc1/fNyP7FzmaG
	 uupfPjHbWXKjdS5mWCXDy0ZDIqFWxpxP/6tA70T+nYM7bwYJ0GoB3uLdYJdHte6GjH
	 YHa6HQ1s10/bOowE4n3G2TrBjs+wwROugcqgFHt0XBgWUks+gw0YBkHnS2/n10LYQK
	 TazrKTaBybICQ==
Message-ID: <sashiko-outbox-245918@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] leds: lp50xx: Fix component bounds checks and
 read default-intensity
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tobias Johansson" <tobias.johansson@axis.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261202-b4-leds-lp50xx-default-intensity-v2-0-786f9b0e39e8@axis.com>
References: <20261202-b4-leds-lp50xx-default-intensity-v2-0-786f9b0e39e8@axis.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 13:59:49 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-b4-leds-lp=
50xx-default-intensity-v2-0-786f9b0e39e8@axis.com
