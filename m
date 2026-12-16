Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411237;
	b=4nS8lFP71pNOuWMq7+gN8e/WfnJ02ylIzp8HXjrlqWswYBaJca22Z4RGXhzvXv1D+lJv
	 cwhP+eHT2XI+oGY5dF9KKjbAVu5vUaDHEZ82hy1JFip/tPtjVXT0TErlycmi9PcuTrNoR
	 D5jP/xOzmrJo5oL2PRcu/E0Da9U9Kpy2phMEwfew/vteG2zlu/3vFILnu5wfmc8gP+Bmd
	 +5z2z6ZxV2hoXJeB+ucQHYIRNXFa6DbXCmvJrxP8myV6VOokTSKTDC26ytsI3LHbiyXvA
	 itpn1OM0BT0fuwROI6ftvx/ACakbMJqelDgoGpJrQGU7ULanbEV0ZM0xOz7h0ZKhiLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411237;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p1IykGjMrR4d7j0+n3ShJ4CuCQT0FlfE6y88BsI3kKk=;
	b=Ne1TuKLS/yhv7B6V76BGEIgLiVGeS42CChXO3v2uF3xbxirNJqc2bcWSsi2d9iM5PUL1
	 FKfEPcYSDPeb+HgYQAjoDQ9Y+fuhsUoU+7n8IUtHGjnlH5MY/vzXbpaojhSDxWgRyHhwT
	 OWpt0EpTTCyUvQTrhPEZHKkFUJya/zQkSXm06KLh+ozonPVl5SLAlFolomIdasjTG2bcy
	 qBUUqbspDVAikIHE/D37E5qYofz+qPmgK24V4q1uUuf8KjbRVyb1Z8sZzxgt4C/S4OLXG
	 gfSrjNeUfLwmd0b3bAVmhk/QcB47YMwowJIu/wSW16XEOkIfeuzOlD5ZYEqj7e879KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=naTfVi3o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF0D606A31F
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 08:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=naTfVi3o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC1A41F00936;
	Wed, 16 Dec 2026 08:53:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411237;
	bh=p1IykGjMrR4d7j0+n3ShJ4CuCQT0FlfE6y88BsI3kKk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=naTfVi3oiFWy8mO7XQSHQ93R1JkqRCvyARxqEoBbeSbhK38ODdW1dcTYbeUZXO0/a
	 bYaxIo9Yscx4RnfYBgS3fCc+1uzecYw3u8CauK+z4RTo+iJLzgK93eBtSOoQk/Txy/
	 h8f2ogcotjV7N245nM6x4zg9Ul6j1k8GL/z6hjDaQ7+DTFiY8lUViBZ2dRiPLvRPfT
	 T8w9rmGf5N7/oNWa07RPBbwO0HR5itvCYSeFeRWpzCb6JEja7j5a8ShHOauATg7Fdf
	 q2JpQ+EebeCTxkfZYE2mjf/m5r6prggpL4OZWIuJBM0koG0kA3j19WwLagmlUk/eDH
	 zIu4cQAbSWBag==
Message-ID: <sashiko-outbox-272575@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 0/6] Add VIEWE 7" JD9365TX MIPI-DSI panel support
Reply-To: sashiko-reviews@lists.linux.dev
To: Hefei <3066883572@qq.com>, linux-leds@vger.kernel.org
Cc: lee@kernel.org
In-Reply-To: <tencent_9D9FD0E629EBB713B56F5CE163C12AFFDB05@qq.com>
References: <tencent_9D9FD0E629EBB713B56F5CE163C12AFFDB05@qq.com>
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
Date: Wed, 16 Dec 2026 08:53:56 +0000

Sashiko has finished reviewing this 6-patch series:

- Patch 1: no issues found.
- Patch 2 ("dt-bindings: input: add Jadard JD9365TX touchscreen"): 2
  potential issues (2 Low)
- Patch 3 ("dt-bindings: backlight: add VIEWE 7KF82 I2C backlight"): 1
  potential issue (1 Low)
- Patch 4 ("drm/panel: add VIEWE JD9365TX 7 inch DSI panel"): 1
  potential issue (1 Low)
- Patch 5 ("Input: add Jadard JD9365TX in-cell touchscreen driver"): 12
  potential issues (6 Medium, 6 Low)
- Patch 6 ("backlight: add VIEWE 7KF82 I2C backlight driver"): 3
  potential issues (1 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 2-6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_9D9FD0E629E=
BB713B56F5CE163C12AFFDB05@qq.com
