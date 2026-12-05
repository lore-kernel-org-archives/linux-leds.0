Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796462793;
	b=Seu9Mv9jzDQX9w8JJ6I93ij8eti/X0wlosCmrhY33hLw95PTt2oWp5m4BJpCmNZKaETU
	 qobkF3xxp2deY07vM/3h3szof6CRISq+Zc7bmhID9zG62asx8Cu0SgrbhqU86PvuVltK5
	 3XvGWTqeycstpCCOb7+USYnEabK3GS+F4yO3w/M3RzwmNaz7NAjlPNIFwe9RPwjt5p7UW
	 Tm+scV+zKKoQjLU/yv2Hf5KjIYsZXyjJSWq1XiQh9OUpkwkkSCV74Yve9dZ4FjxDhuqOZ
	 11fnDjrh8v5U/W7ssjJiJPmb9s9rk05w5gT/1Y3kU961XhYKtnjVOGhB4sOgdMSdYgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462793;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=g+SKjf3uTpuaPNC+mT3INgAlNxpy4G7ME5y3v2wcpDU=;
	b=4opcHhXSRyTkz7a4Sk2K3YYKpOiXqhrqg9gvyag2lZE7Oxtgr3YR4w+WiyspA/RvTbKX
	 3lsOIEZF9+jfV19r/dV1wgmdTPmVJ4S7JYYXrN9Ceee6Z+sHDUWWB7n5E/+l6nSQhxtwm
	 GcmQ7WeoKLAtXvKMRdrukpSX3jjjF3HqLmVMFC9pIqVPhfUMTxgVTVbrc4UCP11uqOs2c
	 J34Z0dYX2n86LpH7iq9QDBt4RQq4Q2PXAb9ra4C3N3ISHc+FuyVacJYWTg1vSg2G67ZUt
	 oReTwve195K6nXVw/b0gppIUcAhFVumTbGF8Kon4DiC+/eaRBkwhuv5o3+acuixUItg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=os6QRRNF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BACC3606A322
	for <linux-leds@vger.kernel.org>; Sat,  5 Dec 2026 09:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=os6QRRNF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EB7E1F0092B;
	Sat,  5 Dec 2026 09:26:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796462793;
	bh=g+SKjf3uTpuaPNC+mT3INgAlNxpy4G7ME5y3v2wcpDU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=os6QRRNFO6xjd8cL7F3vtC3O13Ytp0RtuXea7LF19xtzEUXEJwqTVBticH7JsPn7x
	 x9YzMVZaRxYoWpI55x5Jkte8YOkbRvRlAyFhL5bSlvN4sVs8sSHvADSMXBqx8bx9m1
	 eG/Vsk1Yp+Zrp3YY6aEP7GictV79jr01fIKbQjKgX9ASBQ9Y5IhDbgWmkvoUeQjIxc
	 PJPByolT8FSfBPBG4guRgAWpt9wyGGOASbrLFLVX8AMlbCGOcREHxK+2/KMoYA6w4h
	 h7JFRa2Myx6jY4SVGZKdCKD6KMUG83aoPeAZq7dOLi6DuzcANynhn/wFweGu5GL4LN
	 5yU+rdbeSV3mQ==
Message-ID: <sashiko-outbox-251343@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v10 0/2] net: phy: dap8211r: add LED control
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Artem Shimko" <a.shimko.dev@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261205091933.3244976-1-a.shimko.dev@gmail.com>
References: <20261205091933.3244976-1-a.shimko.dev@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 09:26:32 +0000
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205091933.3244=
976-1-a.shimko.dev@gmail.com
