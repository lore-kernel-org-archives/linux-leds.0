Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232953;
	b=yolGaG5HiCgKMyR4d32Ju6rkGyCK2UQ41JDAR5RbIwjKgciLhlpnGHu/rUgCKk0cptHt
	 57Jr7bU6mA+WUWxnJ8vtaKIGKSjl8e1uxyA/fuasAtSGQ8mPcISzTYPNWGagbdko54yGg
	 H1ByafYEs8nD4APAVUQUIuquwFj9WRYzLhDUCs01zh7K5zul3VILtqkWC8t/JysyKIgY0
	 BD4zv8et5yEuFXHln3e9aqH5ww7BQ5GKqFjYlBNOSmEpyxXtqwnVisGMLq+i+u7tr84NH
	 rO9ak05LRNWZ0Q3jX0XSe2lUentxaFJf1huS9TVhvg3vmqnQD1AGNHO1f4Zfvtkd42g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=dPixOXLO0BTp0ir1HX9cYxBFMGs0trCMLx4n4ElL9RA=;
	b=CEQdma1zbhzjnLtsVVFwy7R95rSL4QMhGC+9L3E8rwhr4+lwKWUg/Vs3TgsPBowWZEjX
	 vGFNuWEaxm15JVm5I6wjdr7Ymbj81RkCmQdYa3ouMKjI4uwOmTnFwVaCc2E0Jt5EXmdp5
	 mvgM6bbEqnwG33DcsZbZDVU3ExQI7dsyhTC4le5XjhHNrP3UvTVdF5NmaQbVs+uDvzXM2
	 HSx89sNJMOtnjndgdLezgCKVnw0AZvBeYNn+8y7ksMf5kbMMS4ytx8ksqHmAWoivKJwcw
	 LszuTMvUCS4fVq5aGqriVqNP3m1vQ29o2T+FAx/3eUQzMS4c6rvXRJO4XKPI9TD323g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=hFGAaVT1;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD7B606A323;
	Wed,  2 Dec 2026 17:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBD7B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=hFGAaVT1
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id A73B8E83854;
	Wed, 02 Dec 2026 18:35:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1796232944;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dPixOXLO0BTp0ir1HX9cYxBFMGs0trCMLx4n4ElL9RA=;
	b=hFGAaVT1Q90GeGYrRl+TeSsSdDt9yOrjMxZrIoGrnUO/Iydu7p0JBhMOhvkD09IcA0PyNC
	dT7IjCUhHBEBHy/rEKmAFMs/EJ1J+9SBZrQGzm9XonQxQ5+vwLxehnhsbfh4nxgR1PTTBm
	meVxXd/liNhpd2fRmY2ydb4nfzj5GiDdUlguffXosoJpPh6I4jWU3KrV293x7f7a+JKxKF
	YbfRlXke4ugmvWatQngdrfvUVBfTB438hpocF5eh3ZblUjTzaT1VR16jloQoISPDr3fwQs
	XnbOQJOXLiufVogY4XVX/EOf7eb1DjLZqgcvOUWqwYhOahqu/8sJ5OeE5UxksA==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id qtewQakSuoSi; Wed,  2 Dec 2026 18:35:44 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Wed, 02 Dec 2026 18:35:44 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: Kory Maincent <kory.maincent@bootlin.com>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Jonas Jelonek <jelonek.jonas@gmail.com>,
	Ross Cawston <ross@r-sc.ca>,
	netdev@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v6 1/2] net: pse-pd: add pse_poll_helper()
Date: Wed,  2 Dec 2026 18:35:27 +0100
Message-ID: <20261202173527.207388-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <c35babda-b225-49bf-a3d5-fb352b7fd26c@bootlin.com>
References: <c35babda-b225-49bf-a3d5-fb352b7fd26c@bootlin.com>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Kory,

On Mon, 30 Nov 2026 16:25, Kory Maincent wrote:
> Can you write the commit message manually and don't use LLM that only
> explain the code and not the why.

Acknowledged.

> This comment seems a bit useless.

Agreed, I'll drop it.

> Could you make this comment human readable with only a few words?

Will do.

> You can rather say that the irq value is not used in case of polling.

OK.

> I would prefer here to use an internal sub structure with its content
> not accessible from the drivers.

Makes sense. poll_interval_ms is the only field a driver sets, so I
would make it a pse_poll_helper() argument and hide the rest. Is that
ok for you?

> I am glad to see this development and have tested it on a new project
> that does not have the interruption line wired. So you have saved some
> of my time. Thank you!

Thanks for testing! Happy to add your Tested-by if you try v7.

Carlo
