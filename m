Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261740;
	b=h2LVGBHG9e6daVXJXgNLPsOWEEkoUKZx/M9ze6wWkc4CiSt9cIurOlbzCgsOtvkViE+B
	 TG6Es1mI5bKI4vk7DatD3ftBQ2lbtQxKdTV1FX7gBop+LxTaIBFcOaIma5AccyXM6fE2g
	 QXgE5zrQocxjlyPQOzt1EzLnNmOhREKLsc5fXtyrdxofB1zwXR4/sOq/K22CZ6juByOS+
	 qbFcHAq4N8TS7xW25860Onhb49BIXHv8oG+P7s21BVGzym5LtO4uvPrBy9ZWoP5ZvfJpk
	 nVRf9h1Kwmm3mJe77pPymeYyzJCDnPdvVnrBA362F4vu2CLCJkRVRk1W7X8aPJMkQtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261740;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/x8cp9z49PZdnskWphrD8U5UZYqxHnWZ0vtvngYjTuI=;
	b=YGN+6aMwy0YFf8+vo7mCfoSXytBSbSw/BC5yQD9dSeoIrgFWUSQ7FObrPNLs1jiWsJzr
	 SIKI9qA6FcxcH7lCGk59co5WXDXShaFgfDxhqlDhdPgMk5ziU266XrpqVboUNpg7sMjOj
	 8Rvd4qMx34RIL2CxL//WdQM0J0mbFl7toVU9CROVEJKpAUMBcAYs5DLYPX1Rl/hMy8IVS
	 cFK5WMa6xbYWku+ifo7RgwQ25DNDvtkmz3sAUTrntbsnKc9MWRgW5N56RMP89mOHqwEKo
	 W+5M/rKL6GoGeNC7g7iUD+U3JcQB/XMosEAyoI/QGHH/pWLVQfFcWxZ7duhuxerWVyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZGpe4ez;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D19D606A31D
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 15:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZGpe4ez
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE57F1F01566;
	Mon, 14 Dec 2026 15:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261739;
	bh=/x8cp9z49PZdnskWphrD8U5UZYqxHnWZ0vtvngYjTuI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GZGpe4ez+JpheZQ1hu07QOPkguJXqnnwr0BGqaAvafTDGtCfYDrVkRwOXQLWU79La
	 SXCfbILiJluiLIfM0uyor/4U4wXlQ5mNR6ilaCFixMlV79EPF99q68VfseDz8KvhR9
	 ldxHfZN+ksoECIHKD99wnDSNSQK2vhemaXXTc1q1yLiSqNzS1qCfaA2cY0iN+PKOoa
	 kbsmXHOInN2ROqtY6K8hgfsuX/wz7a9t0nKPBe1M199duiaCDS9GCPuQlFi12PCyex
	 aXUj6qvfPIE9fkiCcn+PlG+moXUGR1e9GlvpNsQTtohBlCPX6yV6HYeD8H4f/wCJ5b
	 fAyMPzbytC1ew==
Message-ID: <sashiko-outbox-268851@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] leds: lm3533: cleanups and support getting LED
 sources from DT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261214151432.57753-1-clamor95@gmail.com>
References: <20261214151432.57753-1-clamor95@gmail.com>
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
Date: Mon, 14 Dec 2026 15:22:19 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("leds: lm3533: Clean up probe and use managed helpers"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214151432.5775=
3-1-clamor95@gmail.com
