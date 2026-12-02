Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233006;
	b=i6BDW+EeumCB+/bVcbmA2e9vIoLT8xnRW22UlNubow52bAylM3gpqLA52sZITUt5uDev
	 Fl7dml/iklOYsF/s2NgSPNpUlPaXECHaLVc/xpslKNKVQoxNhIHoSWhoSqu36Oq47rc6p
	 QeZIgHt+/YQo7tiQhuNK1o8Aqx5HwBzYHCJkiliMFk32MM5TD2JlAjgW32hDxHpBmmDtL
	 JQQ4URIiMO10NZQ/dwmKU5qi2p+Vk/keQIsSimq4pWJ0Q5pekenAsGvG/ifs5/3LOIYS6
	 xaIZ1VYlsQWcJNgF/Inf6cet+nWHk6sHPnkOwDkqjewFVExqVuvj8TTegYkBaofuNSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=JvPzB8xYCZ1ZH4eBDplm+QIYudPjA6EUOEL9sga+OtU=;
	b=thk4hqVWWD1PLPVqrfjb7ydWZc92/2rFas8fAJxm6y3H9V0pD2TKAa612P/GXQzAlZw6
	 zZCL+zNTkqY7snsXkbTJuTVl/bvEoc9mTy5fJ306D/m+de27VAR9DMgswiBUgmdwZK/yk
	 1oiY/cK7zIekNMdQ94jCPH8eme1eydsXkDntydFYvb3qbua7m9AFzjAnM0No0q4iLwbtg
	 dGWdKjveNyhuaXfAxN5SzA05xQF4+NwlRJGvdNwTNZ/I0Ri5IE8pJdUuxPgMSiaxJCpC/
	 Qa+5APfvrLDdhxNTcvmuVFXr6kXPlQay+9UnXQVUwd0FpN6ZKW3bzbGrvKfGm4oKNDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b="Cza/GgjR";
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 513E2606A322;
	Wed,  2 Dec 2026 17:36:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 513E2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=Cza/GgjR
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 5DC5CE837CF;
	Wed, 02 Dec 2026 18:36:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1796233004;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JvPzB8xYCZ1ZH4eBDplm+QIYudPjA6EUOEL9sga+OtU=;
	b=Cza/GgjRMKGQFdB2QwPgAvk5xUsTXDgcsVz9jsJWuQGNjIpss91x8TaHT08JcaEi+jOs6i
	Jq4nwnEBHKqIpeT1taJXlvRw7/7+Htkg0fscZy1+oZE5TnUi5gXWU+OgTXz74V2iqtILAa
	IwCO12HYlwz8DGnxbBKWfs43EaabqVQQF9btoQIr/cg2oGUbPDuEx2NG2VQt0lCrsxZkP0
	VTGuR794U0lJGM5fG/hwO50JDK92J5ZqAUCaWifBeIE5AHLddApHrgTJbvVHvV/WgxeoOj
	vDMFQ3ByS3iw9nrywN0/3AvR0jhepfDtWYEeYJoq47C9jYE+fR3x8f0+LUO32A==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id Ir57Wj_Aa5kf; Wed,  2 Dec 2026 18:36:44 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Wed, 02 Dec 2026 18:36:43 +0100 (CET)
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
Subject: Re: [PATCH net-next v6 2/2] net: pse-pd: add LED trigger support via notification path
Date: Wed,  2 Dec 2026 18:36:35 +0100
Message-ID: <20261202173635.207646-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <b362e981-01ed-4b1b-b561-76306fde3094@bootlin.com>
References: <b362e981-01ed-4b1b-b561-76306fde3094@bootlin.com>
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

On Mon, 30 Nov 2026 17:31, Kory Maincent wrote:
> Human readable commit message please.

Acknowledged.

> I don't get why you separate the registration of the two led triggers.
> What is the reason for that?

"delivering" changes when a PD is plugged in or removed. The core only
sees that through the IRQ or the poll helper. Without one of them the
LED would miss it, so I only register "delivering" when there is an
event source. "enabled" only changes through the core, so it always
works.

The second place is for drivers like tps23881, which call
devm_pse_irq_helper() after devm_pse_controller_register(). At
registration pcdev->irq is still 0.

If you prefer, I can register both triggers in one place for every
controller, and document that "delivering" needs an IRQ or polling to
follow plug and unplug. What do you think?

> Please no inline in C files. Let the compiler decide.

Right, will fix.

> There is one led trigger per PI isn't it? So why do you put it here
> instead of in the pse_pi structure?

Right, I'll move it into struct pse_pi. As a pointer to a struct only
pse_core.c knows, like the poll fields. OK?

Carlo
