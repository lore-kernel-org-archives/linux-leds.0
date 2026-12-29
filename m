Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585744;
	b=Uk29n8nzpG4XgpV/QETUiiskE1F1khr4hHmfqojzSM6axNclnoaVRSYTW22pp69DP4g9
	 +tuRHrZowLVApQswtavUJql1LANGyugzQcBtmTXkKgG91Y2iZZnupM21YHbPReGwy43EB
	 cfjDct06VYLsDTebEb3Z5QBBLrD7BHfeiSItP+vjW4g8nYKg53q8Lbpm2CpN6hjsP6djX
	 wpj/rY5xewOuW9D29ZzL7I+VL72EjQv/3M/A3UdPZ3jhoqkFuedIsPqb4tNIwNNCI3Gdn
	 QXfLcaF7Fv0y+6jq2eVWb5JJEt4DYdNZZ8CFLLV7mdtgS/MGSF2AkmsOSVWFmBIzy0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=ifhQgW624zL+DiKM4DC8HACCiEvWryjCUHDFuhSzHrQ=;
	b=4pC6zkAn/J21/wjzWDwQemMw9y5hGP31M2//HOoidCDbH+4RUBM1CeDVJkpqNot2NH66
	 iWgEZBm9WA6LNoycxa6pOcAnrx8H6hsXJa88WiT2DNjawenzMN7gvxIwdsn1RzWTTiFdM
	 LPxEu5S5aubIpaXogjOB7GumVncRak5h5Wq89wySYpG6eHpMzccRT+J0NjmUZSpU2BE6L
	 9GfFACieXT7fKqZ8DE9RnPsgTGi7Pj6XsarnGeaywv3n73NBHX95BgFhJE2KvvZ20/r24
	 fjXo+kbEupB0kL6lRK90kJzGSyC3PZsm3uLp44i7zKdkE03MNx+npgXr+egUf/xXDsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=k11+YtKa;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2588606A335;
	Tue, 29 Dec 2026 23:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2588606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=k11+YtKa
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 7194AE83411;
	Wed, 30 Dec 2026 00:08:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798585735;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ifhQgW624zL+DiKM4DC8HACCiEvWryjCUHDFuhSzHrQ=;
	b=k11+YtKaddF4dYJuIKV/j15cqWvizSLpHfKXjiwmVoXNLeZjOQpz3/S6cF+wzKWT4kZ1eF
	0NRaiLcpO8xMhyftLkEVBbTH/qm2xGw62PrOyQmsotmke5H11CVGcAA+KOJD7Aa15v4J5T
	AqXUNWuNUaFGsjQuEKqGWg7plll/Z8pbcDXmTKII8e5zM6giCqtvTj0Tf2sEIp4QGmpqDs
	3cF8GnTEBcVwarbDA/CyQBOzCUYL7X84ooDxI70oOXsgjYZP8Ygera4WeoodIhuzAgamoD
	mq7QJG0oztyVLU01sQ9jmcQaIkAo9dAQCTnVYkSisV+KwtZf5p2HdRwy1Pu18Q==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id hFCijeUlvVEn; Wed, 30 Dec 2026 00:08:55 +0100 (CET)
Received: from p14sgen5.netbird.selfhosted (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Wed, 30 Dec 2026 00:08:54 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: sashiko-reviews@lists.linux.dev
Cc: Oleksij Rempel <o.rempel@pengutronix.de>,
	Kory Maincent <kory.maincent@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonas Jelonek <jelonek.jonas@gmail.com>,
	Ross Cawston <ross@r-sc.ca>,
	netdev@vger.kernel.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH net-next v8 1/4] net: pse-pd: add devm_pse_poll_helper()
Date: Wed, 30 Dec 2026 00:08:38 +0100
Message-ID: <20261229230838.962143-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-290965@kernel.org>
References: <sashiko-outbox-290965@kernel.org>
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

On Mon, 28 Dec 2026 22:57:06 +0000, sashiko-bot@kernel.org wrote:
> - [Medium] net: pse-pd: coalesced polled events fail in
>   pse_set_config_isr()

Not new, the IRQ path has the same check. Polled drivers use hardware
power control, so this code does not run.

> - [Medium] net: pse-pd: pse_set_config_isr() double-allocates budget on
>   Tpon retry

Not new either. No polled driver uses the static strategy. I will look
at a separate fix.

> - [Low] net: pse-pd: inverted registration order in
>   devm_pse_poll_helper()

On purpose. A driver knows at probe if it has an IRQ.

> - [Low] net: pse-pd: unused exported devm_pse_poll_helper() with no
>   in-tree caller

Right. The IP804AR and HS104 drivers use it. I will post them later.

Carlo
