Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854698;
	b=jggF4DYhB87w9dMzmWuWjW185+jVgiwj5NWXbjn1Vrx1q2Y+4TMt/gbofU+SI6AwG6lR
	 C4t+o27isup/J2Wy0Zsvo5UIxdIUOrqDTnDYg3kllbiVEyJBqz2LjTSrEfBicur9crGDm
	 zxpNMSx2xFBPNPS/5ZWFkXCU4n5xfK7Z3E7fIwCnniagPW0SJ4UOdCyX9AaihyoS0fq9/
	 okLFa2N6Fai9PSBtRc0D7f+usmQ6dBEawNL6i8xsY/Rmc2vfHFE9+wuh2KmsFBD7Wau5D
	 NE7E4T52ejjuYd7rVntCPzfF4WGsbzJMgR6CU3b3n8M9l6+GEjHkVrfzCtTcWc7OaTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=SjrITBw9K5HMsEED2iCjCM49w31ZiQixyQShjQlOKM8=;
	b=MqJkT9IyTC+kT7FX17JOhGsRd1G5RPT7PS5fQn0wAZYXEweP0hxUKS9ZHP0kqrUuOJOy
	 JR8jrGdAt6yBztUIzMrqogxKlX1i4vgYx3YYkl6/hvx9jujt1Zs7Q2lYA0XXwLlBFaOfA
	 E/WzOW5BBmSRzdx9oItStYFro+SJXyYX2fUwcGwL7nf2Pbp7biQTGvzypetsn/ewS2/7K
	 CTzChs9tec8+3JVqzDOethhJTL8qcSy1xj8YeM1xZTy7Ayi4eea9QmBnXjxgbZ4FGN/df
	 mqa2n/8dR7RLFeJ0wzdWKEtPxOp6tzCGEMZhL9djbrSrcgTvjrW39mC0lzbGH0zkRrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=N1ydBwG+;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02F7606A325;
	Wed,  9 Dec 2026 22:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D02F7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=N1ydBwG+
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 132BBE831AD;
	Wed, 09 Dec 2026 23:18:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1796854696;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SjrITBw9K5HMsEED2iCjCM49w31ZiQixyQShjQlOKM8=;
	b=N1ydBwG+SPm+++eyHwWcKM276CmuuhmaKBxd1SHNmzsdm0IVv1kH9v/7wGeSBMSGfgxZ/A
	3oEi/W6/2Q0SyTLCbzQYvhHyoVQUeYoOvCl0nFTl9u1QfOacokAQX9MU82oTqaX27vTXOY
	OtVcVoefG8XxX8quEjpCJohFdfIvNqfbEzRGd1toxQ7+jmCBG2ExCR6igx8ALXOmQYxlPT
	R/Se5RwbnA+zGZV8BB3CBsw7CJOvemJ+IuwUQqrR+wYmVOfjoyVQrpR2XWH/qO46gTTHrJ
	SxIw9IlHY6KqjdlS1qoEOnzUkRG/n9a/2xc5cwwSl/rW17GnoktrlIqRPsqsVQ==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id 92Tn2oSqZJeX; Wed,  9 Dec 2026 23:18:16 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Wed, 09 Dec 2026 23:18:15 +0100 (CET)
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
Subject: Re: [PATCH net-next v7 1/2] net: pse-pd: add devm_pse_poll_helper()
Date: Wed,  9 Dec 2026 23:18:11 +0100
Message-ID: <20261209221812.2048269-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-252452@kernel.org>
References: <sashiko-outbox-252452@kernel.org>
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
> Should devm_pse_poll_helper() be callable after
> devm_pse_controller_register(), matching devm_pse_irq_helper()?

Both orders can work. With yours, the helper needs its own devm action
to stop the poll. I keep this order: register starts the poll when all
is set up, and unregister stops the IRQ, the poll and the LED work in
one place, before it frees anything. Both drivers I will post use it
this way.

> Starting pse_poll_worker() inside pse_controller_register() also runs
> before the driver can finish post-registration event configuration or
> clear stale latches.

A polled driver can set up its events and read the start state before
register, or in setup_pi_matrix(). Both run before the first poll. It
can also clear old events in its first map_event() call.

Carlo
