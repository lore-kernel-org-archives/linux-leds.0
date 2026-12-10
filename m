Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897372;
	b=2QfpQ6HPweMAjVoa/CzjcR6RiCDtA19CCfiPXxEGD1tQlebGpi0CWH4icC6oyYVhGJVl
	 0cP6XttHsWfoUV3RmVijwlz4dhcVyqH+xrCcS36LQN+QXmavrXovjeLqoUz0j3ad30NoQ
	 vc7T38WcGAQS1+pUkwQIstd/kt9jSkOl2tgq/OXPWcLWle1oDzmIlpiphomLEU5BxeQDV
	 kkGWmHiA2g9LQYopHA9aOZ5q68melVMxSRCnetJBkACvLhkj7yCewQO3+q2eQyAp3SBik
	 O+O2CfN+cdLg5+HI1FSXhw8pF4D98Z3v4RKRDC6RVtxiWOrSSeuzMEFOY38OGHl06hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897372;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=WTAj+Yp3oF3nL2InBA0CnDhhbZT+qPzGDpMSb2wo8E4=;
	b=TLZsC10d0WuVwji1Q1EVbxzOe/yGkVqChRUOVclqyEmJXt2RlAR/LdfOlJa26zVFRYKD
	 PON97StTgyyrtkRQF7PDUC4E9UMu8hJ0xfVm9+qCoP3x9mYqk/CyL+xrCUNWEI0eqZSS9
	 65jf4YIzO2b7BG6vRf3O//CnqAQHAn4cCYuftLBHdFJooFLtokqBQZWHP8MBe7338iddZ
	 sAKVLgSKBWURcEGhJKKZnWx7Nty2LvLRjkN/fq5BknBUwLGMy8Fs73cHF9kpi4xd9e2WJ
	 JEFEAvwNC+Yc7Bfe38pS6zp53aej9owSHRR4CYurT/tetLgGkHyBgEc6CY3MCPFN2Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=x5mpGUtF;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB6E606A686
	for <linux-leds@vger.kernel.org>; Thu, 10 Dec 2026 10:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCB6E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=x5mpGUtF
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 3E614C026DB;
	Thu, 10 Dec 2026 10:09:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C24C8604ED;
	Thu, 10 Dec 2026 10:09:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 61B2111ED1CBD;
	Thu, 10 Dec 2026 11:09:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796897368; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=WTAj+Yp3oF3nL2InBA0CnDhhbZT+qPzGDpMSb2wo8E4=;
	b=x5mpGUtFADoK8v5ejGLgcmv5yjsBc1koQZIvC4rOLbBC/7YbAiXP2pETB8Wcmp+k7DqKzk
	9zdhVqKebwgt0r5rGzh9VzKqZs13t+Ye54KtnSFdMn8dPeI9UYjIzzU92cUcu6xYmyPNC9
	FqK6V0yVcjux/bpgd9c1U857idUtb/mDfYxoNFuFDpttfSqRb97ELoFQueISXH5cGgWAja
	6LHu38ncnmpEMWvN8D6Pjof09TGh9Xg+9VgK4bwcrS9L5/Y0e+1n47OLVNW1TOTLD6jLqh
	jG3p0V2iM6C1WKApOODCmnA4IxCN/JFm0Pf+cUjbvABvp4gA34J8LHq78Rp+jA==
Message-ID: <1a13f9df-8bef-45c5-8d46-bb5f7ec3d7a4@bootlin.com>
Date: Thu, 10 Dec 2026 11:09:22 +0100
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH net-next v7 2/2] net: pse-pd: add LED triggers for each PI
To: Carlo Szelinsky <github@szelinsky.de>, netdev-bot+sashiko@kernel.org
Cc: Oleksij Rempel <o.rempel@pengutronix.de>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
 Jonas Jelonek <jelonek.jonas@gmail.com>, Ross Cawston <ross@r-sc.ca>,
 netdev@vger.kernel.org, linux-leds@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <179677684920.3148.12008346487296489577@kernel.org>
 <20261209221805.2048235-1-github@szelinsky.de>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261209221805.2048235-1-github@szelinsky.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/9/26 23:18, Carlo Szelinsky wrote:
> On Wed, 09 Dec 2026 00:40:49 +0000, netdev-bot+sashiko@kernel.org wrote:

...

>> Could this periodic read collide with a pd692x0 firmware upload?
> 
> Yes, but the race is older: "ethtool --show-pse" during an upload can
> hit it today. pd692x0_fw_prepare() changes fw_state without
> pcdev->lock. I will send a small pd692x0 fix that sets it under the
> lock. Then a read either ends before the upload starts, or sees it and
> stops.
> 
> Kory, can you test that fix? I don't have pd692x0 hardware.
> 
>> What happens when the read keeps failing, for example on a pd692x0 with
>> outdated or broken firmware?
> 
> Yes, this floods the log. In v8 a round stops at the first failed read,
> and the next round waits 10 s. I will also change pd692x0 to log a
> firmware problem only once, in the same fix series as the lock.
> 
> Kory, can you test this one too?

Ok, I will try to find time to test these both fixes when they land.
Regards,
-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

