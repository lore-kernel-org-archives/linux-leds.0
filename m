Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402616;
	b=dS/vWkh4RvODJ+QL2fBeFriKDJ2JB129uJLeyqHp7WFNtFFuOjWeABX2oPbyLT6Xef+J
	 cq1btWZ2pnjQXT/+YLpdmrAG18yIz2/3NCekFk0OFyZgQ0pBUKXHNM5XDwPdWTF0heiMY
	 LUfVYpX2ZdI+iLMhLWSjxR2V9Cb0Gvr/qmaksb7NGOnWD1GxSb4BWuPMSKSgKXvP8QVSe
	 X2/ELmrR5TWuO0+2Ssoe8p44zvoEwhO29h1scPCIOdQOswTOOAogVqCUKCAISGVasVKT3
	 uJ0RREGzTVQNGpi3ZnHL0+gkNsl+HsQoRE/KGaMwZ9hgQSVNvfihYl7dygirJCS7sXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402616;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lFyf1ze6PnOHq3a7gX9fEyTEic4MfcR43juLHhBm7BA=;
	b=TpwJrUJHuwr5kAddeL/7uJ00sPeTM6yOzAXDzD+cr/aX6p+yjbc+6x3/NwzIX/CIUplc
	 DVDxvJP7uqb+VB5RNNiTS3qOnvUDh6avifjifuC9fACUxE+s+TBlN1Y0wBDrlJewXE0VB
	 tNVqEiK5cyCc89j9hqPv0qGh6yX2wAAdeH5kEwIcCJyE4pACQeSiGEKOPybRHsC8GJEW8
	 3zTmn/7Is2cT6CO8foF7ZLGpIbG+CG27jFEpAuwbUGq0QxgERe7uWDONmF4QSOKP4fi/E
	 PcUBzA4fGSkJOR5M3Rsb7R3BD9K0vK8gmOLzOotxSbDlUY0H4PCrUl8q/K3sLrvV5zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KtkwuTUL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5106B606A31F
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 06:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KtkwuTUL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11F781F00936;
	Wed, 16 Dec 2026 06:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797402616;
	bh=lFyf1ze6PnOHq3a7gX9fEyTEic4MfcR43juLHhBm7BA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KtkwuTULvv1dNlTnuKvMkT2fN+0C9qGmpimeJG0VSnp21mrkYjucTKgldScZkqCYC
	 JC9QhHO9BhtSfdD9xskFMhy/Cys0AN61a2DheStJUH3Lj4ALZJ0w7kPMnwFkgGG27H
	 kmsKBznxLwydLT48/r9RZ4rYi/p7FR1aWyG2TmeKTLLUlRJQDNZsQBJPL+G4uOs3+P
	 iuIIfMMrI1BdHh+PSHDCIm0Q0+Zf0JFKAoeGvNXlpCE03E3Fh3YY6YOg6yMZIUduIM
	 whxmuhnJDhWKPc3ccKgGP0l84ebAJwc7dl15VWxxXPUtDByzQcjIixiFgGt8OJwFTN
	 KwPgsGPQznwpQ==
Message-ID: <sashiko-outbox-272314@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/3] ASoC: rt712-sdca: register mute and mic mute
 LEDs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Chiu" <chris.chiu@canonical.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261216054712.178992-1-chris.chiu@canonical.com>
References: <20261216054712.178992-1-chris.chiu@canonical.com>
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
Date: Wed, 16 Dec 2026 06:30:15 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("ASoC: rt712-sdca: set the GPIO output level before t..."): 1
  potential issue (1 Medium)
- Patch 3 ("ASoC: rt712-sdca: register mute and mic mute LEDs"): 10
  potential issues (7 Medium, 3 Low)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054712.1789=
92-1-chris.chiu@canonical.com
