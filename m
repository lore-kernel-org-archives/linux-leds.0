Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932706;
	b=Gvx/q+hL2L0UJ8V/HlAdUXKoEpQdwZv49geuGBVw6E/P540elHHDqUDqgwdD43AML3Tv
	 emlM3XN9hrEOMPvXZnhVAar4E8t/W7zA5olG6lgfBfQ0gNfOfYtLSW0haFhoWld/+QDoK
	 KjOgN709IlfEMoqHYAVZqMnBKYuSO15viGqG8A5k2EbpzwLm39Pmk/D4jsBsuOR501XIH
	 AjLdBHI6zH2c8ZZIsJgNLDfBdH/P4NXzgo6xaVHGss2GlQ0b/tO4aciPx2CpVL4mjsEUF
	 NJXOcjscXaDwHvcCYbzWd97xFXh1D57gLLcwqCTjflXuUq7sxBB2qdjf6JnfyDExiVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932706;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YtHWXr82KM15Bj46+9zcSbebAVCOofgSWQVoVshd3A0=;
	b=BspINs9QdS7eMpbbDR1pzsop3QeIaxIoXXHIC+vBBAH2cDhMX+Sh/k9ImzRA3VJCMeNq
	 zOBPNzUkwKcSLVnSBTExut6IHGhn9vqTV1Gyyfe9IHeXFkKP1xAKDRvJmyQDXuVSRJsVW
	 IyvPBp9KghicDsbHhQBHjf6KKNQmpOJSg3tKyi+IMsef+Dz+SA6UuQbNgJ5jUqqrjV97D
	 4d3KZ7Sw2+bV20EMkjUzfTFe+yiBhFEVinCuGh5gee/si1m9Q403gEYgO6NkYnKk+tpO7
	 uJayzwNpbaWmUZsNPCc/REBt6Uzwj3vEhaBexAfiUzaoi6aZBAnY/c/j9g8vJrVFykQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOKDtYwM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7806D606A337
	for <linux-leds@vger.kernel.org>; Tue, 22 Dec 2026 09:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOKDtYwM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF0441F000DB;
	Tue, 22 Dec 2026 09:45:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797932706;
	bh=YtHWXr82KM15Bj46+9zcSbebAVCOofgSWQVoVshd3A0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JOKDtYwMgKvWpxjILBY5R57n6vXW2y29Lsj2DUEYE6X8EQaopTHyN3U5s5hqpn0WZ
	 aYku5XExtmqVdqpicaFp05MZmjG7O/IeqSv6y39e6N3qQpvE0Mymy62MdUBkiY3EVc
	 OYbemoILCWD48pwM8Z3eMczS9esrLKRfPNHnLvDB3UcCiR/e9q08SntTxw9GSx/J54
	 nLdddc+z7GtLHSeaUYA80gese1KFsh6ejxDspVaHbC1IahrtLNLDVKitVN3Th4ntd2
	 xkIABO0U3AkT8V1MN/BlO95NDnz8AuSnsUs0N4XFE0vTyPCxeZFWPs0ul6b8zKFubs
	 BJnfJba1oVf+A==
Message-ID: <sashiko-outbox-284090@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/2] leds: Add StarFive JHB100 heartbeat LED driver
Reply-To: sashiko-reviews@lists.linux.dev
To: lianfeng.ouyang <lianfeng.ouyang@starfivetech.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261222093704.2513-1-lianfeng.ouyang@starfivetech.com>
References: <20261222093704.2513-1-lianfeng.ouyang@starfivetech.com>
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
Date: Tue, 22 Dec 2026 09:45:05 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222093704.2513=
-1-lianfeng.ouyang@starfivetech.com
