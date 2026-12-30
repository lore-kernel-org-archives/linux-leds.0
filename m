Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661621;
	b=YbqVC0n55HLEYMd8AHlNCv3LSLh3YMrRgxsoSOF4/cmYx8AcqNASZTB6P58OorLVJEAZ
	 1w8QccgNsb7f1bgWgwuUJIhdWwJ43aKRN+07md9QI6RjslJKRG04sAtGK6lqo9LQq3Vl1
	 thO0aweKKk1Y7x+5Ggr4OySAEuhh7eWwM4CX9mhaWM+8HYyyRBDQe7OVYU49N8Ybmp+0I
	 PS0mScOv9ilAqPsFHjQo4j1e1suRZKh/qPFUX28LMhKXE8cKSkVGu3CP/0qnYUn+l9zmd
	 Gjoib5Jv4DdDOgCBkBaxPform36M5GUEYFvZdCvBcn/xl/Kd4hQ0UZdzNgBl3NzwtwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661621;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TDYlNA6S3HhROQ9Dxbbl6tEra/JeKvnIA54fSnsL0PA=;
	b=AiW/ei//Q5ikSL2NX7jjyPxghh0w5+fekFxn8TeN6JYOsRiAXsmJtH4mwY0j37j9xhDI
	 5KukBlIOCrnz/UmzAUvs4khpXzZu5oLc1mC4qZTBtKOul6oH4Jgl+BaKSzLkzmWHV0dS3
	 BS2X8eOIS4tzqdEfrdph5eBwrNX70QGcQbO7RT0Wc4ywkQECnc10IDNncEk3j3N885W3X
	 KumuWzbovqV5+0G1n1k1ABcB/hSh2Mh97AQ8lorKXG+Zrhrf/GgdhhRmE350OuRlcr3wD
	 1WA1NMlsArTPJnX5Vo68nWuYbDHviauvg2f1ZRTQSit7sjsCBJXeEqk1KhlF8WnucEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltJoGNiP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DCF5606A69A
	for <linux-leds@vger.kernel.org>; Wed, 30 Dec 2026 20:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltJoGNiP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C5951F000DA;
	Wed, 30 Dec 2026 20:13:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798661621;
	bh=TDYlNA6S3HhROQ9Dxbbl6tEra/JeKvnIA54fSnsL0PA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ltJoGNiPvxjsBaMFxKrBSiGHX7X2kcl7LH9ZZyCW4SSFanOz9xq/WK9MTLAcSvhhL
	 HLUn7VS4tHmUPJEgOC3GOyYGv0PhKYLEf97cy41CGy98KhF9yqxZp/SPTBbRiElGu7
	 5WC8YPRphHqaaLHSLn8gRSRDzxCYBZZn7ukTzUy9CEpGNBKv7993I/yQKRcN+zI3Au
	 2qI10lsHPzm5Ot0gbiEdhZWLIr/OYs8EaEaD7jnDsjQntWXOnAXYa14NUHJIQT9h1u
	 ufAVe96a2C5Ku0ULpma4eA/PEIT+EC6pxouxZZA2JxiMKd0ivX+R81j+6nKYkC89XK
	 KzGPESx/SRzNA==
Message-ID: <sashiko-outbox-293282@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 0/3] Add the Hasivo switch PoE LED MCU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carlo Szelinsky" <github@szelinsky.de>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261230200509.1903881-1-github@szelinsky.de>
References: <20261230200509.1903881-1-github@szelinsky.de>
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
Date: Wed, 30 Dec 2026 20:13:40 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230200509.1903=
881-1-github@szelinsky.de
