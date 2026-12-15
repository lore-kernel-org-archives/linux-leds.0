Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329378;
	b=VnVkS0QJbZoWstBq87BXCElI320z/uGhYyBx2vMThSEpn2s60c3AoSxWiQo0PVroEgrv
	 ZrqyR8490lFw4wiXyJRPIKTimosX9/aK/3iRzsxTeYn/Bdo04hWIXOOac0bok89uaRXJS
	 QmvSZPbzJ1r0Okl68lTYDoiuL1SL1pxm/bZ31NCxyaBNfwziF9SLwYCMavMYTH9qP3nOb
	 +WMoQ4s9fVEVCLxp86RRZhNVjKCJEwH/Qs5N5KpW/Dc/7WEtRbSjp0MqsuYprpwnaMOsv
	 wyJOwkYQvv8ji1+sv4ufyw5lsMzE+ROOnhmx9H9aONIXdFuINvziu8ByWn3feT7YYLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329378;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vB2SpyISOQEmjxcOUHLg96vlXL7nbp4/Dma9l1TDgaU=;
	b=eMxkaJXfTzqU2Ed2nUmRZ3w4jVPOnrO2W/AX0fBzNcs0D1G17efi06zqfn4zhw4bnBBn
	 W2UjSO7HRlID73E+Gv+Ce3XEaiTy+XHtjIZBJCw6jSNAjv05+wsDPgCl77u/r/dfXx9Wp
	 H6JKg1j4E1Q5ojZyRtmLUIOmv4rnfIKTSgzBpZR5743gZkw/Dh07jZauI6M2epK8R5OJ1
	 VpXqfaKK3c84JVWAYiNJNKXK/zRjpjyG55LLGUEnjkDaDgnzD7vCfA/fwRCshvRdoRKgo
	 HMTHYFPOTJC2DU7qAEuUX1HASM7mcGpL/N3cITWh8mvHKoIrpTGytMerX/9iX6tTy4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SI93yeLC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137A9606A322
	for <linux-leds@vger.kernel.org>; Tue, 15 Dec 2026 10:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SI93yeLC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C51301F01564;
	Tue, 15 Dec 2026 10:09:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797329377;
	bh=vB2SpyISOQEmjxcOUHLg96vlXL7nbp4/Dma9l1TDgaU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SI93yeLCD4rwm9NuVvuB0nP8XKb7v/MWFcYT3qnhHyilp01+t8+luQVwq6SCBD27e
	 +TUXt77TT1cmFCgIg2ZsWQw070Nsv1Rc52OWDX4ePgIZ8vJtOfkNfDm+bB2rRRgSsZ
	 tbNQcjlt6W33+YnMEZeMSf6v20QE4Kyo99byqa8sFoRGshzEQKZS+cxRPcSkbyyEbK
	 5QBx4FM/hMT6hVFkqAL31spknbAXPBJ9X6jFwTtZPK4ZvKAFJcfg7CQ1TmHbgSQFAS
	 OjNJpO5X3XPpeZ0QvGBV/0781aqy3skU01IA/gJ45VCRodyuYddBy3fFJNS9VBqsl/
	 e0Gu1LZkmEE0w==
Message-ID: <sashiko-outbox-270361@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/5] leds: Refuse sysfs writes and trigger attach
 during LED unregistration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adrian Ambrozewicz" <aambrozewicz@nvidia.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261215-leds-unregister-v3-0-aambrozewicz@nvidia.com>
References: <20261215-leds-unregister-v3-0-aambrozewicz@nvidia.com>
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
Date: Tue, 15 Dec 2026 10:09:37 +0000

Sashiko has reviewed this 5-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-leds-unreg=
ister-v3-0-aambrozewicz@nvidia.com
