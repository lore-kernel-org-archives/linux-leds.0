Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854694;
	b=s3LI0JDVbSZH22PXEbRHdShCACv+BLBPCCSWSHZohwbhtouJUKqCb3FyWb136Wd6Vitl
	 XalO/NgJBXji2bUBiAbcMAfNjFTgOwcjlALB2MMPw5bDhhMov/8LDafsmL9YF2rIcqmuy
	 ajAMLNqy8e/J31qcAg9IyjREoh2OSL9G9qugOo2b+zILmDG0OTZ5CuDgjYe9AXGHjlDYY
	 In4uVZtPhOrCAO3HqfPb9aD8/v0s24N65DMrXNHemJUGrtKIunK6KpZMtfl/xt4PiHunV
	 Je7BktkksUqLQ5jLTzjCt1PYfbEqaZt0GFCbp8Siu84SHxC7NFQb/py8gcTBliaGUXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=yABR8DcLWmUF1oilGgX8Fm42HkenXHEfAuvypBKkt6Q=;
	b=srFaufiDg3rElHOdA3IZRdm1tOemgX3uYEjmKv51uFpetaSb0mxZU+7PTG0MOZYmYz3I
	 zvOyeTZkB6xnyJ278piINH5Eqm9DH7Posz7EfHAHuuvUe+wtQmwn3TuyiBTZYG6O8GUja
	 5xwB6DABlgj+OCMXN8ZhsJn0ZsaTJZXDEaIh23nyAwtwM/nr4v4mwclwjjco1JNBh5mHA
	 8HcWPaJthPJn6QRCasMlKcIXcNPlXWyHhIzxpaYfiaWtd24KcUyZ10MUnUeRvnE6+FChW
	 2/yfYLcCZt04YywCJP+uv+lTK11CeM+Ba4Xkj3RZ8zrKlciPxAYQU8LOVGnXOs4yeJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=SucyXaXm;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2422A606A31A;
	Wed,  9 Dec 2026 22:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2422A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=SucyXaXm
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 19A6DE8316B;
	Wed, 09 Dec 2026 23:18:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1796854685;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yABR8DcLWmUF1oilGgX8Fm42HkenXHEfAuvypBKkt6Q=;
	b=SucyXaXm9C7xzlSPacmoV9vrWl65Q88nlYT0+tenW0LYune9G0WW2CCyvOx3IvAtJUHGXm
	LVlnuvIbL3HRyHVERZoO3S++gmkJEtGYNbMTb1UH31Ukp8PTHBzXQ6Rx19eWqC1SbFzQOC
	PDGs1A8Adp7Fbrq1c4rX60ekBxGODNTCJnTitPTe7ztIUViepo9kKqoG6df7YLyNODd5NX
	9THGWKQWwUCb1hkxHtEybnOTnG4KFVgmUx0eA8ar4k4o9NXeRC/cOlJPXLhLWPwwvzyM7g
	WPesvi7ZCoN7vIu47faGsIw97aZn2Mlw/SiN/9wGZOPC8sRUKzMHAvWu+tg1lQ==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id dEf_akM5judT; Wed,  9 Dec 2026 23:18:05 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Wed, 09 Dec 2026 23:18:04 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: netdev-bot+sashiko@kernel.org
Cc: Oleksij Rempel <o.rempel@pengutronix.de>,
	Kory Maincent <kory.maincent@bootlin.com>,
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
Subject: Re: [PATCH net-next v7 1/2] net: pse-pd: add devm_pse_poll_helper()
Date: Wed,  9 Dec 2026 23:17:46 +0100
Message-ID: <20261209221746.2048147-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179677684786.3148.11114577762734083179@kernel.org>
References: <179677684786.3148.11114577762734083179@kernel.org>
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

On Wed, 09 Dec 2026 00:40:47 +0000, netdev-bot+sashiko@kernel.org wrote:
> Is 500 ms short enough when software does the power-on?

On my boards 500 ms is fine: both drivers I will post keep the power-on
in hardware, so the poll only reports it and does not delay it. Both
work on real boards. With the static strategy, a polled controller
could power the port later than Tpon. If a driver needs a shorter
interval, we can add a field for it then. A DT property for it was
rejected in v3, as it is not hardware.

> Is the stated reason accurate?

No, my reason was not good. The real reason: if the core turned the
port on, it would wait for the next poll. That can take longer than
Tpon. The hardware turns it on at once. v8 will say this.

> Can events be lost here when map_event() fails partway through?

Yes, but pse_isr() does the same today. The core cannot use the events
after an error: a driver that keeps them would report them twice. In v8
the map_event() doc will say: on an error, keep the events, so the next
call reports them. tps23881 can lose events today when an I2C read
fails in its IRQ handler; that needs its own fix.

> Is there a user for this new export?

Not yet, you are right. Two drivers use it: IP804AR, which I wrote, and
HS104, which Bevan Weiss and I wrote. I will port both to this API and
post them as another series. Both chips have no usable IRQ line on
known boards, so they poll. I test them on a Cudy C200P
(IP804AR) and on a Realtek switch with an HS104.

Carlo

pw-bot: cr
