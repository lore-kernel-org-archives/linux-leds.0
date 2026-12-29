Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585747;
	b=N/k641ynwfxG+6bHfsnq8uc5V2Y5ew1S41/C3CO9lC50v6JRC567/O5Y4gLJ75ovWH0m
	 xplJWACiTJJfxRn562rgW1N3D0tOT1fG5SAyjrfX2CqUc0W9M/MjyWNyEck6xLJlnzL2g
	 ZqL7sz7FK5bkN5VkafizY6Ggmpou2cvyiF9iVc9KgO0pF0qIIXvryaj9ckwkjlVLdNfR+
	 LOjnXyTjn4hDLdNwxKyQV6158qLHkTxzkQSUlZFwIb+8ZGbFzwnswxot6KlXziqkIObrf
	 XYOTeBMrzTy2W2862VVoO+jX0XHButRpdsajZsbm701VtVDgpAGMyCz3eB03MRz2frA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=yZbhHCmF3vOOIoOF2BsphiREpYjQt4nv5z1FQI67U9Q=;
	b=IA/oUfON39bOZdyqVaiOyGv7oSXm7rtcF5C63AhyrXQjEaarL+QPN/IDsTgPuvAuRzM+
	 f5JjmJSKmVx8IUb1mywYX4tn0UzLNoVcjFzHwJV0T4Nh9zUPA5CX2ST3NwsV3YyJFKFwH
	 VPLYQak347GyQZiUq389Ogz+6XoELGu5QfqEv7DHQ7VZfFplzJAe8qDTpR3erKMqm9f48
	 NBrwlFDl9UBWYURRCTNRseSXYjJWHGQXxZItOeV6XvckEYGP4viTfm/PiATGon9Hml2jd
	 DK60wXODrkxIlcD0WbSsjEG+arBaVjGbf9NLZXzoZl1gAQQH3XGr46YzxMPIRxTVjOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=EDX8WcZo;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2620D606A69F;
	Tue, 29 Dec 2026 23:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2620D606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=EDX8WcZo
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 0198FE83681;
	Wed, 30 Dec 2026 00:09:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798585740;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yZbhHCmF3vOOIoOF2BsphiREpYjQt4nv5z1FQI67U9Q=;
	b=EDX8WcZoVFbnkykFnV31x1CCJCu+6nsv4jJq6j9sOnTR23OFt8mepSrLdC0cce+vTXdyxL
	BKDQlIkgQU/MYkRbVAlhkR7mMNW0NRqUh3D0OVHrChh4SGv1FD2q4Py1QJte3JqvrIFDrJ
	KUYyggQjaFRibyarKjzLTFvY+OV4+vP7jyKinBp93zsGGw/iGxX99eXpt5Fi/iOryByKzk
	uYi2Vtsb7CcBlWejQWwX7wR5Lr6xi8WLbfOI9qetRx+62Zh74J2guf0Qq9fWukQNTQ4sUM
	lAK4myJlE7EmSJwuzk9304LS/9AODKLqQ1IEPWPMJx/d2O5xG41T5nNgV57DvA==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id 2kTgZ0y-CCBX; Wed, 30 Dec 2026 00:08:59 +0100 (CET)
Received: from p14sgen5.netbird.selfhosted (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Wed, 30 Dec 2026 00:08:59 +0100 (CET)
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
Subject: Re: [RFC PATCH net-next v8 4/4] net: pse-pd: add an LED trigger for PIs
Date: Wed, 30 Dec 2026 00:08:55 +0100
Message-ID: <20261229230856.962206-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-290968@kernel.org>
References: <sashiko-outbox-290968@kernel.org>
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

On Mon, 28 Dec 2026 22:57:07 +0000, sashiko-bot@kernel.org wrote:
> - [Medium] net: pse-pd: pse_led_activate() leaves LED on when no PI is
>   bound

Right. Will fix in v9, the LED turns off until it has a PI.

> - [Medium] net: pse-pd: synchronous bus reads in pse_led_bind() stall
>   probe and locks

On purpose, so the LED shows the right state at once. It is one read
per LED, like one refresh round.

> - [Low] net: pse-pd: pse_led_bind() links LED before refreshing PI
>   states

Right. Will fix in v9, the LED joins the list after the reads.

> - [Low] net: pse-pd: pse_led_mode_store() clears unchanged mode on read
>   error

Will fix in v9, a write that changes nothing returns early.

> - [Low] net: pse-pd: pse_led_sync_sw_pw_control() does redundant
>   delivering bus reads

Right. Will fix in v9, it only updates "enabled".

> - [Low] net: pse-pd: pse_led_refresh_worker() repeats pd692x0 dev_err()
>   every 10s

This is the driver. It logs on every read while its firmware is broken.
That is a fix for pd692x0, not for the core.

Carlo
