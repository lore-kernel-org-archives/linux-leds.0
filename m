Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045336;
	b=ATxSPZPzZsvVTnNvuss2ZknNjj9n2DNTT2rX13dLvAHe4R8gTIhSkhAgl3KPcIzJqeDI
	 7Hzc8p2PVZ0/ixYmKLl+iMwdv4/9VEw6nSiWsQYh1kCso40cFdSna4gCVcFUOR/dLkLjx
	 qjXdOYIflSgUgN2zVTsChxNKReVxuq4kb8CnJdfiEXthE/69wyuji/Vn/BYSaO21fn+CZ
	 3tMFYPO6HOyFEsgnlWKg43mhC1SNnv07pcW0CB/kWZdZq75mcQYlmc5KlB5FZxJNNMBko
	 DZ5Iw66LZPy/R8BMjVyC7oi2AcHSzNWL8FSJMTtRQGWfDh41OxC7oy9fy8MG8JTPrmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045336;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ZU07dAghPjaNGAgDyvNGrHgFllgUM+AWlgV6fKbB854=;
	b=W3cNujW1kz8wkjOipUj7gu/bIlYrcIZ7Pn9s7Pcly4OWie9gNQHtPw+rQqHW8r6pkicA
	 pwFECvrPLOIUtjpH7tMPgfmLYj4mPwsRGKqj5hielRWZW3GeNplHapK5m9DGFGLdVrwFh
	 3B/D7u/dispxO9rzYsyLieAMfQNlgIiGgJDr97xTyBki3Uyf5EUwV4lNqWIcTwbXskWru
	 Uf5ZjhUVETbTPKznqat4NkkhrWLx03znHEfyeOAlPNMG8zBs1m95nyn1cY0pRTqGdhDCh
	 7sUz92ybvrgQ0Uk5ur0xgliNhDa8ETcycEVd/0XzdQkKQqXG1diyLUlvqbRKrfSioWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhB4HnoZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A45D606A335
	for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 13:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhB4HnoZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F35F91F00898;
	Mon, 30 Nov 2026 13:28:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796045336;
	bh=ZU07dAghPjaNGAgDyvNGrHgFllgUM+AWlgV6fKbB854=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZhB4HnoZaemxrgFAY7s9Men0dB4ATEEBdbvjDSyaRO3HoKmdYdUtB/UGpogseiQtD
	 BmEtm6vcGhNITTR8qbzvySRFxEb88IKO1Rmd2IwnlQPoEDK+9g3folM9EPnYR0p8As
	 tBRk8n2aHK8K3XQT6nFmmT75GZxMXUJhsHr/t6Zo7B3HPc1R+mn85psIHri5bJET2j
	 Mctm2jhDHSSqlR3wLKRcPOn2ZZJT0zdMczJh3+pYVyDpNOhf8zeOevLFhrmBmmvImv
	 WZIpkXt4l+x/Ashcl/STEBPoiM6BbQwu+bo8YwgR+/2U/4tVdpaCiCO+xrcT9P/cdW
	 mANyi9zM93QFg==
Message-ID: <sashiko-outbox-241239@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/6] platform/x86: thinkpad_acpi: Add a keyboard
 backlight auto-mode trigger
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiling Zhu" <kmatzkaczor244@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261130131252.80436-1-kmatzkaczor244@gmail.com>
References: <20261130131252.80436-1-kmatzkaczor244@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 13:28:55 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 6-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130131252.8043=
6-1-kmatzkaczor244@gmail.com
