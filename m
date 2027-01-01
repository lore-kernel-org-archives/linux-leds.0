Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812092;
	b=D/NLThC0BMErx23oeosdAdftXFlNdy7Yyi6dQKtaVT/0p+ZhucPXb5MIyxYRm0MKuPbn
	 MlwwOdMj11THx4GIoHn9d5SkuPxWXC+k8x6ZJc22KWNABWz5Iya3050J5p0U0z2QMCebu
	 nS0GGZlQvXz02+Lo0HNWRRyn+4WA5tfXN/k6OWQ/MtjFWrwQtTDhSv2DZv2y2c04DFHVD
	 zuJKDcvUHJnRrgpGdBFlTzXMF5IgUIUVikHe7o1qkwwJXHLmv85Us/RDTYeFmsZQBLxTp
	 DOqrwwApWVbHWW+lhvMaux3612y43nnvaVwpk02gL/Ecdt5oAkfPBNLK+KfhSknlQ1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812092;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=18/gQtYZD3rJ3lOdQKbWwpbdqiHJc7eTpQVrfdcFC/8=;
	b=AVFU19yOmPmfntmh/ZS9drn031ZRBkwYL/xqgBxROQNaqhFodR8fAkvvtYmk1twlqK62
	 tCGptCYtEiR8BDDvzkQ77R8YyzMNn1+rhgAdHYDu4CuvDhtGF3N1A529VCmJvm3XGdIst
	 CGra2efBYS21x0A7GDZkV/PpIga/8mBd6KqShEj5+qSQfth3z7+KIL9wf64AYsm3hkod9
	 SyPK+3hNZcYmAX0NIprFSEMRZSvb0QkeiBvl/PNPinkHegloz2GADGzEyCzcBRz95T/xO
	 HJq6eFqqk219W91aZSQTw3e20GU68PJlwDIyB12Krdcyiyn8YOYfIE9RNfEjNoLmsLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqG1OZTn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CAFD606A688
	for <linux-leds@vger.kernel.org>; Fri,  1 Jan 2027 14:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqG1OZTn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D69851F000D0;
	Fri,  1 Jan 2027 14:01:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798812092;
	bh=18/gQtYZD3rJ3lOdQKbWwpbdqiHJc7eTpQVrfdcFC/8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LqG1OZTnYYriCQMxUCIMx/u6J3tUi8BSz6Ttk0TGQxn+/ZaqGk96wov30tZD4LuxG
	 DpTgJSjnz43og+ENNiowWx5+49JFWJDbzduXKA7UcIaZU29tcDDiKKEsCmFSpvoeV0
	 iCoIYDqagbNuzmNCYzUU5WGFW8v2lWx2pddcdVPY+AEbtB+CI5aSW49jPOcO62haEs
	 CzSjMD/PPdu0P3Pzc6M5MZkbwcSdLstskRp9luZdIc/kHsytPmzXq5faFwSThDE0Sa
	 R21cY7y8GbD07lORe2GEe3KIM51G0YCIp6PnNeDD7NUEK4GAgUJnijLVCni60gPXen
	 e9QF8AdS3KPZA==
Message-ID: <sashiko-outbox-294749@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: bd2606mvv: fix fwnode reference leaks in
 bd2606mvv_probe()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20270101131929.3169430-1-zihengw03@163.com>
References: <20270101131929.3169430-1-zihengw03@163.com>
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
Date: Fri, 01 Jan 2027 14:01:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] leds: bd2606mvv: commit subject description is not capitalized
--

commit 0d3301c892ab5f5cea8744160646c3186baaeab4
Author: Ziheng Wei <zihengw03@163.com>

leds: bd2606mvv: fix fwnode reference leaks in bd2606mvv_probe()

This commit adds a shared cleanup path in bd2606mvv_probe() to release
stored child fwnode references on early errors and puts each reference
immediately after registering the corresponding LED.

> leds: bd2606mvv: fix fwnode reference leaks in bd2606mvv_probe()

[Severity: Low]
LED subsystem commit subjects capitalize the description after the prefix
("leds: bd2606mvv: Fix fwnode reference leaks in bd2606mvv_probe()").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101131929.3169=
430-1-zihengw03@163.com?part=3D1
