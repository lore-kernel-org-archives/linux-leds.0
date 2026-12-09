Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854702;
	b=rfAyv15q0Jk2kxKXMaCbl+j0HA/iRtD5UhNefVbJda+TK0JiFIQBERefC6xkZ2AJu/Qr
	 gkM+u3yuiXWaRynSHADKoPmNKf/h2sxxbCiyMY273MAlaGFXK+xRj65FiOxuYHNw7qKN0
	 4BzgpH2oquXSQhSLrAgctZc6e5oTAiIP+rKpYEEASZhils1U2UGmPzFSM9qVE6CXEZofe
	 MnjTiIA29HeWdmOOLSjmRfez2FgWLdmibnOq0nOzrfWPAsfGS0BRsdn/5usOyT3HdZc2U
	 912IrA7AZU2lXlz+iOYv9h6R7Z8b5x/Rn+2lH9zSDpBEg9r97z7HYIJh8i8WUftKgDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=bDLXmaQXGxP9+z16ZzHByfuUl+YZgmxktco+LDAmjt8=;
	b=dIa7obp4RGg2w3ss5p2fRnJnJMP08M5TqiFaz0/g5JCNmzJCLqMu0Porud8YhAOCjYId
	 ngCvcj5jWBRF7YeQwcTPad2/ju27VrUytf8rs/kmYx4+zm9GeLpGuz4wwv1ViAHhMVwYA
	 d41j9AQArNX8SgPz4sEt0+7oDD9Rtj6So8/IqlDiHS7/rzxAwAgqpaWUcPSFZjbUAs9rm
	 EDUj4C5+sbN2HEdBoVvIYrdkYgFWeU9o2eNOsAn7KcEmhtUBS5WmpV+sXrd2SelFJNnK1
	 5H1cW3zKAj50QltdVKie41dhiPQEJrmFbP7x2Dp0qRZHpC+2dha62fNHdOjrzAE7Rkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=hK2qVjy6;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 646D1606A33A;
	Wed,  9 Dec 2026 22:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 646D1606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=hK2qVjy6
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id CC4CAE83178;
	Wed, 09 Dec 2026 23:18:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1796854700;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bDLXmaQXGxP9+z16ZzHByfuUl+YZgmxktco+LDAmjt8=;
	b=hK2qVjy69kO+D1ZF9biWVehYMeafBK7jDEr7VkbRo82YLRyUs+Op9M0VQyiCLg+KaUthdJ
	qWV0LxToTwRsaqmxNslG4S3nLcSDuiJZKovlVir2nMARODlCQYNCAIwEvvk6GgwsXa5BA5
	ml0/KKJEI2K1U9QX7NBQlXZUDVFV9zITqyEqLQl0esI2yy7hIJO0xmrii9oaxY5Rxr5nPO
	+vwBPijPT/Gk35dsDxZ0wNCM6d3VZTmM+hgsW4iQEQD9gfiJV159to5qR2JJIwxxyLUBHM
	fQKO2ApMbgUc8hqgb9i2qw5qhBCJUWisQpNXfrHXq4fAOKUFqmp/SkgNhSbFQg==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id UXkAP1dntGSS; Wed,  9 Dec 2026 23:18:20 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Wed, 09 Dec 2026 23:18:19 +0100 (CET)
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
	Jonas Jelonek <jelonek.jonas@gmail.com>,
	Ross Cawston <ross@r-sc.ca>,
	netdev@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v7 2/2] net: pse-pd: add LED triggers for each PI
Date: Wed,  9 Dec 2026 23:18:16 +0100
Message-ID: <20261209221816.2048295-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-252453@kernel.org>
References: <sashiko-outbox-252453@kernel.org>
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

On Sun, 06 Dec 2026 13:38:21 +0000, sashiko-bot@kernel.org wrote:
> Can calling pse_led_update() unconditionally after failed hardware ops
> and ignoring errors between its two reads amplify rtnl_lock() stalls?

Yes for the failed ops. After a failed enable or disable, the state the
core keeps does not change, so v8 updates the LEDs only when it worked.

I keep the two reads apart. After that change, pse_led_update() runs
almost only right after a bus access that worked. Under software power
control, "enabled" needs no bus read at all.

> Can queue_delayed_work() in pse_led_activate() defeat the round-duration
> backoff in pse_led_refresh_worker()?

Yes. v8 uses mod_delayed_work() in the worker, so its own pause always
wins. pse_led_activate() keeps queue_delayed_work(), so binding many
LEDs cannot keep moving the refresh.

> As reported by Jakub Kicinski on v5 [1], shouldn't
> pse_led_triggers_register() propagate registration errors to fail probe
> instead of swallowing them with dev_warn()?

In v5 the triggers that were registered stayed in sysfs, but got no
more updates. v7 fixes that: they keep working until unbind. Only the
PI that failed can miss its triggers, the other PIs keep theirs. LEDs
are optional, so I do not want them to stop PoE. phy_probe() also does
not fail when the PHY LED triggers fail.

> Does registering LED triggers before PI regulators and power domains
> cause probe-deferral churn and an enabled LED boot glitch?

No churn: nothing after the triggers defers. The regulator core
registers the PI regulator even when its supply is missing.

The glitch is real for an LED that is bound before the power domains
exist. Your order also works, with a devm action that clears led_trigs
first. It avoids the glitch with the static strategy. v8 will do that.

The other points (the trigger names, the pd692x0 log, stopping after a
failed read) are the same as in the netdev bot review. I answered them
there. Stopping at the first failed read also limits the pd692x0 stall
to one failed read per round.

Carlo
