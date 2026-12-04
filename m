Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350663;
	b=cEK8VfLlN6+v2TBwGcbK7vEMhxZszKUX9hgHJDRDRSfxSjqf7GO72letaiiad6Nm0IZ2
	 jS5MzfFaPWjza+KoKozb+X3LShB19IKmaGBpQ8LId0D5dMpLIBP1Da2noM+FwN42yPDDT
	 R5dMBlRi0j9jyJckDlhVuk66rzFj9kHtS7fx/Rm3eIgYnoqKEFeKoJ2vw922GrBzV84g1
	 jxAg1B8QOOG3gFwCDhaBTOBh0+W1MFSPoQ8GKR1q7X2Ni8CMKuI19MJ9H2AWRwRad3RH/
	 jLT7Zb4r0qj87QybzaAfwaI3qiJEPx9XFeVxXlBLy8nYEF+3DnjYiS4cyzPuieyr7Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350663;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=xhkVVNAOUe6ZdX2WAp8hGAcDllu2StN8IHlUtv36WRo=;
	b=QYxRrWyAz+ydQXNkU+AmmWbTssqhDt9M+rqjdlkECQncxV/Y4O/0qQFu/m85xKvmMvA/
	 5L3jaQ/tL4xt2yox/ee1kvaACX5DfF4jPaltrFkoaOBvso+4F4AvqsdDiRnQrLT5tjks8
	 ULZhdN+MBNZ5yQegGfxgMehITFfH4+gdE3jtka0xO4VpxgSBqxAOrrpJ/Pxwf7sm0HUhK
	 r+CwRqNt87jRxHjq2vuIiRIeFNSC+tB4TAxG329PotekKj+mD0J2XpGQGetqtA7yzVzEn
	 vGnpj2lNttsba12v5VpWaArqad/Zgs1rms8JSFXP8CmsXTBMrlWe+6x0vkKW1A07YPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=coWuQeO6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC197606A322
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 02:17:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=coWuQeO6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B8A51F0092C;
	Fri,  4 Dec 2026 02:17:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796350663;
	bh=xhkVVNAOUe6ZdX2WAp8hGAcDllu2StN8IHlUtv36WRo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=coWuQeO6aI5BjNQzNSfAmtF6WN0Y8N4MYqZOIYoMPw2ERxiUDcqoRc0jpsOR25ZBE
	 JmWNzskh6hYZBD5dnucz6vo6VyEAxnKF6XilS28ckmM3nUg87jHWTQhMa9YHML/7CL
	 OJllwPNiEAOj8Lk0rGm9U9WfWrbZ32dKWAYzgvzPuRGII7OIYahkaHA94ZZApPb8bq
	 4nzJFrNv0LqoQ8iwYbUK4TW8mTek4dnJu0yvwnAMTwHATre8CYr+MQQNSN/aTxwr6f
	 3N9LEWSinTIfq9vDfCJUF1CxE8/TOpGWh698wdA/FaXvYHmY7imyPork8r7AzoUzg3
	 l9/dTu5pPZ4aw==
Message-ID: <sashiko-outbox-248962@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] leds: Add StarFive JHB100 heartbeat LED driver
Reply-To: sashiko-reviews@lists.linux.dev
To: lianfeng.ouyang <lianfeng.ouyang@starfivetech.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261204020702.3787-1-lianfeng.ouyang@starfivetech.com>
References: <20261204020702.3787-1-lianfeng.ouyang@starfivetech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 02:17:42 +0000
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204020702.3787=
-1-lianfeng.ouyang@starfivetech.com
