Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798311296;
	b=aOKlWLp1dshoSc1keHrNKx0NjhrCNh/r+Lm7OwNkhWmGb9EstdfpuqBTACLuQtASbcNM
	 vZUyVxd7zqCGaLUCkjGREqzCFFW5mZwnLlg2Xmlt/L4rLWif/OIO2uDL3yMU8onPlXRgZ
	 7f5vJ1Pnzp8iqj9+F8AtlH8KAZLnvfEELdCNB00igvrAKlJC0Tf3OZOu+dIC0NyriOjlN
	 qn6xA8iR8+cuidkWp710aya4KasUI0W19vj6HGyOEQgSaao7QBWDPQGG0dGpNeN/qPPT8
	 hpnbi33Jj6ybUVWrIY0NL9gfVUupFaU1voacQH5Dmi/Il6djgZXGrmELF0hgoDbJetw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798311296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=KwXYuuXETPdsQXQ7qvkhf8Xd+pVn2K2aFBgVD+WgkEk=;
	b=OeHk0mubJx93aBlGYWUsLVqwuirLFcJDFCPIDZPnM8oqZWVUt6oLc5HBU621UUZ+uPls
	 deNvvQUVBNPcTPy2PLuahszHE15mnXQvignVIpS598tGgs5MnuEHThcBx9vMc+qmqnXja
	 d8rFwzpVqD+Td1QXd0S1YLEbMRMTI1g0mTk1Ilh6sVJ450n3yi+zUybAchDFn29BVBe1C
	 tKU/n5hZ8GRGFo4rXJX6A15QE1yjo02litcqSTbO9TQTY1jmVeKSd60l9lo0I2h+rrf5R
	 o2QziOg7rEFmNCNpNJoUO+gXLbly5zbAPOwSPoB+AKMftPT5tt/iCo63A4/dg1GM/KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=CLnWXQjJ;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF59606A31A;
	Sat, 26 Dec 2026 18:54:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEF59606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=CLnWXQjJ
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 1EC69E8337A;
	Sat, 26 Dec 2026 19:54:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798311293;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KwXYuuXETPdsQXQ7qvkhf8Xd+pVn2K2aFBgVD+WgkEk=;
	b=CLnWXQjJzYuSCX4vuUxNfXJPmSGtd9olf5tUc8flElu8eHgDzdEkyWMxzel+6GKyoxSNLj
	xIQsoazjnBKK5ZzzeU1K7fK34qydOv4f+4pDtlaD/r9XBZkil/B34/F6zRR37us9qMQso9
	AT4b5B8hTjAtWnxEuxpH/bt3o+jYr7/wwrF3fmQHsNSRExrf/Ih94B4Vh6NuMlIS4fJIDC
	nbm2b3kLrPWzoKqguWVwTTJtb/Imm5jYNkmSfjRYxnJqjN848Nm8Fra70ZpOcmGFJbfpmq
	OqUxGjhGpCYqeHXu+qVFFm8rNUJs3H5auRmeucGaUY3CO6X5yDK/7YG5wXJoXQ==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id ZrC0RtPgaMuE; Sat, 26 Dec 2026 19:54:53 +0100 (CET)
Received: from p14sgen5.. (tmo-102-70.customers.d1-online.com [80.187.102.70])
	by szelinsky.de (Postfix) with ESMTPSA;
	Sat, 26 Dec 2026 19:54:52 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>,
	Kory Maincent <kory.maincent@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Jonas Jelonek <jelonek.jonas@gmail.com>,
	Ross Cawston <ross@r-sc.ca>,
	netdev@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v7 2/2] net: pse-pd: add LED triggers for each PI
Date: Sat, 26 Dec 2026 19:54:41 +0100
Message-ID: <20261226185441.4061746-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209221805.2048235-1-github@szelinsky.de>
References: <20261209221805.2048235-1-github@szelinsky.de>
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

On Wed,  9 Dec 2026 23:18:05 +0100, Carlo Szelinsky wrote:
> Which one do you prefer? If option 2, I will rework the patch for v8.

I did not get an answer yet, so v8 uses option 2. There is one "pse"
trigger, and each LED sets its PI and mode in sysfs, like the netdev
trigger. In DT, an LED points to its PI with trigger-sources, like
usbport. Pavel suggested this design for the blkdev trigger:
https://lore.kernel.org/all/20210729085413.GA16945@amd/

If you prefer option 1, please tell me before I post v8 in January.

Carlo
