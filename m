Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836276;
	b=poYbVEH0Spr2pv+739gmVNWzTqzL0kjGzJNRSOhR9qbUdUfo2wXzA4e0wgfoAHCbrE+g
	 slBzV0YjbKVra/S5z/a5RfxE++AIc9HnNMcafqBjDXHnGu0MX0K+eHVIwIdfjSyms9hKu
	 BXbQ/SUEhonyoxBY8zn6FJuMYP8a12x10pgCok5a5dMFXGXDHb/K5QQwvnSNDqRcyu/CQ
	 nJKHz1P3DBaZYYGb3LxMVODFpXuMNjiCA+RTNE8gGZVQYjEeddQH/jrqME2r8TWvBhvj5
	 yrHqUoCugdNVVuaJolZVgsaYy1I3pfl3tOiUKwPFOs62jyV89pnCnECdA7fNdkv0jqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836276;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=TTY/KKcfIuZegD8mdNMNQpSzEWHntJnhfS/msEGI5ek=;
	b=SKpH0FDDSpe+cDfPMM1QDDA3yfGYkeFZ4399vJqEPbVnSDYH2WZcp4qO2kBjAFxE8ZjU
	 0v23i9YvOkFj28GwllHD34mB2YTZ8mYMSOIsMt56MW0mVZYZIHNbV7wHN65f01KcFLbN9
	 vTY3053a2xQpekI33Ih2kyYNEUXFfRNQVZlTIjsNfawQfHM184ixeJe+PtxOUMeACb6LN
	 fbb8w56dlJzSoN3WQFVc/hcYwo9EZMs/yqdtHWPgVMC+cKuj5J2zqZFtB7gM4yA7r3njO
	 qy291yEVaBA2wInmTQYdRozh/eAkMKSF7hxv3v5UgoX2zcnwowkLyw2SoQ65iaPBqbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPOljzNi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 207F8606A31D;
	Wed,  9 Dec 2026 17:11:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPOljzNi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 947971F00936;
	Wed,  9 Dec 2026 17:11:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836276;
	bh=TTY/KKcfIuZegD8mdNMNQpSzEWHntJnhfS/msEGI5ek=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=nPOljzNiZ6ctFIX4UGwlHx+xIViTRfXAy8mg5WoOR5pkA/LVzBzwcROzucG40Dm1b
	 xkJUHfbdgCo5h5xHkfucsRUKtE8VHSY2gmdFCu9bUTIdiz3i4VzUO/VVl44NylDtIm
	 gRAuaEKb9OfKnPblbWnUrmdiGB1esEiBtD3N1n+VqFG8yoEdsDMIj1ZUr0Axqn6Ij7
	 m83fg2fagsxjS3X/I5Yis/OmLrC73lc9OD+mi/GocY2GGbmYoj4ANwSLTjtDO1b3ov
	 PEfmx8eWeNM+ZDM9lDRxvJLl5QdAD0MuKnnkVxAvtiMOKLbA7NyPpsRRG+lW9d/nbu
	 xZwXluv2aYI6A==
From: Lee Jones <lee@kernel.org>
To: trannamatk@gmail.com, Pengpeng Hou <hppiscas@163.com>
Cc: lee@kernel.org, pavel@kernel.org, griffin@kroah.com, 
 linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261130125221.76259-1-hppiscas@163.com>
References: <20261130125221.76259-1-hppiscas@163.com>
Subject: Re: (subset) [PATCH] leds: lp5860: select REGMAP_SPI for the SPI
 interface
Message-Id: <179683627269.2419.766788455746234678.b4-ty@b4>
Date: Wed, 09 Dec 2026 17:11:12 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Mon, 30 Nov 2026 20:52:21 +0800, Pengpeng Hou wrote:
> leds-lp5860-spi.c initializes an SPI regmap using
> devm_regmap_init_spi(), but LEDS_LP5860_SPI does not select
> REGMAP_SPI. The driver can therefore be enabled without the required
> register-transport implementation and fail to build.
> 
> Select REGMAP_SPI so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> [...]

Applied, thanks!

[1/1] leds: lp5860: select REGMAP_SPI for the SPI interface
      https://git.kernel.org/lee/leds/c/04bad081369a

--
Lee Jones [李琼斯]

