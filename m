Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233021;
	b=Gp2CkbTWejOB2/XFb/0fBMjmxwXtSnInWjkJNJzUIPC0P3Jp4nB2nOdKyVVdVozpgSLM
	 DAB6/ebcyIGzuyspv7R17Plw0wO07rCyatnChiaIdY6I04F0Z3CFMqW4iaeMLHAxOOPEq
	 pKlmZKQm6l+NaOPf3cAvYQUqf3koDngYVFd1EZ0S2PJ3ApKqmck7UHPNHSI5VOF6fePTG
	 OdMLLAQubcOkF5EfLGLTxKqkgRCn2NqwVeiKUJ/d58Gc7QYIQj4eksr0upEvUVlA0l7D1
	 Iym6xurivGaEHc0y1P5fMgI+f+fa0igJ72K+vz6Yt0G0bZirpiBU4J3Zqv3BM8Eaxag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=/JDK9p64WnxWWDLmrmNrH6bCKkcxEn2Ua/CneNHI46s=;
	b=T4nOa6DStIehfV5rdd6sLzuWCKqVDFkNPEJlVvBnpZ6nlfaRR0ODuNjBnnjW9ngZZhkw
	 oRMhovCy6hPDijnq6sKI8Qa2sRr0dlQmOhwhjxsivT7fbvSjAK+/h++BeydDEgg+SaBEJ
	 2q+imrPSKRq9UxiEnXBvPMikc34CFI622V5Cwr1sgoeTTGFEBqbwNISNHkLrY92kZdSwn
	 zTunFpwfX//zG0K/lWrjucoPeRD8qnSPgQ0DbBeOerwYfiMBHrNu/yNoZ2++zVY72BAUJ
	 hpLgk22CF9pJdhdGyvm56lWkJ3Waab0i71IaOOaWirsWBFFY1M8O85e60YN08RGBxBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=JTXW77ur;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0701A606A322;
	Wed,  2 Dec 2026 17:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0701A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=JTXW77ur
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 07D4FE83854;
	Wed, 02 Dec 2026 18:36:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1796233019;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/JDK9p64WnxWWDLmrmNrH6bCKkcxEn2Ua/CneNHI46s=;
	b=JTXW77urpqgwEt0cySpRvMU3Z/OC3THsEpdqonCQSZKupLjK4t/OJqrrf4DVr3ZymsHnUi
	fQcpOKjb5G24aO2bzYMtpFbXhtp26zcBIy3vylBx/Idmerv+mcsrmC+loyEyQMQges6Ed8
	uhxSM9x3rZ9c4oBC0dPNwGdOSmJl9JZFkjPBuTMkg+voGdveu6YgOovwFE7ZIxO4noj7C/
	O3MLb2JVHXiVLGue4Da/j952b8YiqVQiWJfG7hi7HMz1Qc5u0FIGmjzX1u0cI+2aJUbdg8
	2E+wdFr9prhYd5XOHQ+XC7S8bmm9BmhRpTPIuCMr8G9e4Q+JtSMq07lPL6HPIA==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id CVNW6v7Qo2YV; Wed,  2 Dec 2026 18:36:58 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Wed, 02 Dec 2026 18:36:58 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: sashiko-reviews@lists.linux.dev
Cc: Kory Maincent <kory.maincent@bootlin.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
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
Date: Wed,  2 Dec 2026 18:36:52 +0100
Message-ID: <20261202173652.207763-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-239581@kernel.org>
References: <sashiko-outbox-239581@kernel.org>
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

On Sun, 29 Nov 2026 12:15, sashiko-bot@kernel.org wrote:
> In pse_controller_register(), pse_led_triggers_register() runs before
> pse_register_pw_ds() populates pcdev->pi[id].pw_d.  If an LED with a
> matching default_trigger activates during trigger registration,
> pse_pw_d_is_sw_pw_control() sees pw_d == NULL and queries
> ops->pi_get_admin_state() instead of admin_state_enabled.

This is fine. pcdev->pi is zeroed, so pw_d is NULL, and then the core
reads the admin state from the hardware. That is the right state at
this point, as no PHY can get the PI yet.

> Even after pse_register_pw_ds() runs, pcdev->pi[id].admin_state_enabled
> remains zero-initialized until a consumer calls of_pse_control_get() ->
> pse_control_get_internal(), which then initializes admin_state_enabled
> without holding pcdev->lock or calling pse_led_update():

This one is right. If a port is already on when its PHY gets the PI,
the "enabled" LED can stay off until the next event. I'll fix it in
v7: pse_control_get_internal() will set admin_state_enabled under
pcdev->lock and call pse_led_update(). That lock order already exists
through __pse_control_release().

Carlo
