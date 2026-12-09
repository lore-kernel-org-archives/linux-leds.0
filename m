Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854694;
	b=ZgisRLfYmVCXQmv4ANu2iEknHrzpqFU6nN9QCAOilpbPOpSMroCq4svShmxcHzoke4KN
	 778nuV/uUMlIglviL6ZR/mYmC8GLO7feQYhSE8jfQaEfhvYwNuacvcqVjiJX64ukTfQuC
	 j67BLUncNQIFycrPUcgLcmJypv1jr5gkeoyAzwk3hH8ay/u2wDUtYtrGlKADctbc3Sqnr
	 Ewbd+fjIJXV8x27T6kMpeFJZb/NudmHBJhSwuICSKOlngGjExUUdlv4hPmLyXcXFByGTx
	 A/K7EdCXiSEY4sgCKb3Ft8c0BpqdC0j9CyZbrXnB+FRkKAs+IzkewufU6yZ0tsSLGpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=STi49fDHaLs1IpOKAuZkMNSD+scYvj1Lqvn1b8b0njw=;
	b=s8tvZVOxq8Js/HN8eVIYsaNtKoNzPQOc6f8QtGk4nPgJ14dAQqWnNV1joqluUx4yo7Sh
	 le6AgL+TgvmhFHv5t2v3FaLfa+hbjaop7uZ2yKA9xlTBsucxgu33NUW0rf06XxXy0+sDN
	 ap0gKkknUyjGmp0TZNHmL2rbjlAvmQiG9e0K5EvBvIEKPFFbGh2CG0CciCvxqvuYLzaAL
	 oG4G8/Tqx4nWFHmZ6+MV390dpWZvL4bgNmfx8iGYNlkORWrHsNFBmjT++lhJdB6z2yMnv
	 9R08CpKhDqzh2Kijhcf39vfzWizpKDXsC36LK5Kir4ihXL9O67pTZK0tZ43QSsjvBZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=gtMkqkmR;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 242C6606A31D;
	Wed,  9 Dec 2026 22:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 242C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=gtMkqkmR
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 8CC6BE83178;
	Wed, 09 Dec 2026 23:18:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1796854691;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=STi49fDHaLs1IpOKAuZkMNSD+scYvj1Lqvn1b8b0njw=;
	b=gtMkqkmRq7w0RoUUxzNNvrpalRRYzQiH9BsS68yIYyrLuwaOKgpSYzKZfuX/fXXvB99u98
	L2xKa0IvtKLGe4k1LHfHhJH+a3HqGLnpHBRQ+u0MlO4O5LaY9DMAMs/ZTPvZYB6VaWGU3z
	RrBgKk3HFbBvBIvWsC8jHqsPOLAL5hWrmk865VZ5ArDrqG4qHKwl1mM3iqQIi67IrrABTy
	yc0GSrgHq20lA6N9jTYROWmvkYYUZYH4fBhG2WMa/uzTv30Tzcy07YD9U9aDvkmd9zBJzx
	7GCye2L6Y8/kGUDlx450DWe0f/GlGgLW5qYxw3ExddqWiH9BmZmpuMmdx45kHQ==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id 0WTVcVPEUL1E; Wed,  9 Dec 2026 23:18:11 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Wed, 09 Dec 2026 23:18:11 +0100 (CET)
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
Subject: Re: [PATCH net-next v7 2/2] net: pse-pd: add LED triggers for each PI
Date: Wed,  9 Dec 2026 23:18:05 +0100
Message-ID: <20261209221805.2048235-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179677684920.3148.12008346487296489577@kernel.org>
References: <179677684920.3148.12008346487296489577@kernel.org>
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

On Wed, 09 Dec 2026 00:40:49 +0000, netdev-bot+sashiko@kernel.org wrote:
> Can a board actually use linux,default-trigger for these triggers without
> failing dtbs_check?

No, you are right. v8 drops that claim from the commit message.

Lee, Pavel, I would like your view before v8, as it changes the design.

A PoE switch chip powers up to 48 ports (PIs). Each port can show two
things on an LED: "delivering" (power is on) and "enabled" (admin on).

Option 1, as in this patch: two triggers per port, named
"pse-<dev_name>:pi<N>:delivering" and "...:enabled". Simple, works like
the PHY LED triggers. But a 48-port chip adds 96 entries to the trigger
list of every LED, the names contain the I2C bus number, and DT cannot
use them (common.yaml does not allow these names).

Option 2, like the netdev trigger: one "pse" trigger. Each LED picks the
port and the mode in sysfs attributes, for example "pi" and
"delivering"/"enabled". In DT a board could use trigger-sources with a
phandle to the PI node. This adds one entry, and the names do not
depend on the bus.

Which one do you prefer? If option 2, I will rework the patch for v8.

> This isn't a bug, but does "as ethtool reports it" hold for PIs without a
> power domain?

No, you are right. v8 changes the comment to say what the code does:
the state the core keeps under software power control, else the
hardware state.

> Could this periodic read collide with a pd692x0 firmware upload?

Yes, but the race is older: "ethtool --show-pse" during an upload can
hit it today. pd692x0_fw_prepare() changes fw_state without
pcdev->lock. I will send a small pd692x0 fix that sets it under the
lock. Then a read either ends before the upload starts, or sees it and
stops.

Kory, can you test that fix? I don't have pd692x0 hardware.

> What happens when the read keeps failing, for example on a pd692x0 with
> outdated or broken firmware?

Yes, this floods the log. In v8 a round stops at the first failed read,
and the next round waits 10 s. I will also change pd692x0 to log a
firmware problem only once, in the same fix series as the lock.

Kory, can you test this one too?

Carlo
