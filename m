Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795902767;
	b=0EpkBI0baBN7/R7eV3Zn/DhbQGsjrk4LdPCCaboh9JEtpZmQXo273XtQmgpd7/6ubbsI
	 WVJZEyKFCYhPlfEztEu3yV/giHFcLGSvkyRtIK5FFaBr9fMeiC4mxMsAbGYmwrN9aJz8d
	 AodyJGTdKlNYO/r8sCqosdzkLLqXO6K9HMB8rO9kN6d1DQLYI4T0yDIVefbtcIsM+Ph4Y
	 oO9GHBu/ifb7CNzSz4ORUTeWUc5gOrAY0UyRXI2xWt1q4bfR8LEWdGB/BHCwbXlQ8ANLv
	 +4YqUCB/Pi1jpZk004VXSeJGMo612akemjEC/T9LUTfwBLtqF2gZFOZw+PX0vf9stnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795902767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MzQjKzxtOaXqCmGbLE/MAOrueCSzSgiXolXr4xW+pog=;
	b=Uy5E7VJQ8JLREoC5Cmef/gF9nPR5UpNO4unzLWKpJUjHDv/mdL9a+RTI00LDThsBs8qe
	 v9f4zMyz7qGkA6AFXNhoXwp0e+E17IJeopcmKNXX1lKOwAOpbKWYkpXj4nGiXnFprtQw7
	 m1tYgeDuMCjkazqey9y7GRknmO5T9xvjp9y/rdnxR+rUGS2skB7xXDruzfTETBNNbEGX1
	 z066L/WI5qwpbPFMACjR553Xun4cTGN+2dMCBLznpfl0mgrszXLh0MVVis1tN7JiEvCmf
	 BKJDTIIQuEy91cLtpmc2QL0gcQByMlxHdW+mvFJe35DLovdxSjxbS3jcXDkxbuFb8Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=KOdVr9yR;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9394606A323;
	Sat, 28 Nov 2026 21:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9394606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=KOdVr9yR
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 5C7B9E8387D;
	Sat, 28 Nov 2026 22:52:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1795902762;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=MzQjKzxtOaXqCmGbLE/MAOrueCSzSgiXolXr4xW+pog=;
	b=KOdVr9yRZP2deNSLvQxrSGN/oGKgz4U+xnEthxALrOzk8kKe6Sa91LkguhtlRrj2S06Czj
	hTif5jcfCpoay8pLBhcU5vVHjPkxuILaCymyIRxwq+NMP6i59Q3B9pLayCPYjlWn4v8y9M
	TOgWRB2mOzYd5i1zAN0JSQyfFSca5BEWqBf7g0OAhNNyClY4Afx6Uev8jcNbniaUnv6HKN
	4VCCIrrJePkfIIAJIZ/Wxl1r/Ic6Dwfrf2+3nNHAcQ2AsYkMW/7IkvX0p6nluOslAcBeNH
	kWYDNupF2xJ6oDZyprGG5D+JXFt1hTFhnEBzUvIvnDPjvNEzgsEu8k7l+xTRjg==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id NJx-c6VHojRg; Sat, 28 Nov 2026 22:52:42 +0100 (CET)
Received: from p14sgen5.netbird.selfhosted (tmo-125-100.customers.d1-online.com [80.187.125.100])
	by szelinsky.de (Postfix) with ESMTPSA;
	Sat, 28 Nov 2026 22:52:41 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	=?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
	=?UTF-8?q?=C3=81lvaro=20Fern=C3=A1ndez=20Rojas?= <noltari@gmail.com>,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] leds: Fix "(null)" LED names after registering
Date: Sat, 28 Nov 2026 22:52:27 +0100
Message-ID: <20261128215230.66205-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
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

Drivers that register with init_data usually leave cdev.name unset,
because the LED core builds the name itself. Four places still print
cdev.name after registering, so they say "(null)":

- the debug message in led_classdev_register_ext()
- the probe message in leds-syscon (dev_info, so it is in every boot log)
- the debug messages in leds-bcm6328 and leds-bcm6358

Patch 1 fixes the core message to print the name of the LED device.
Patches 2 and 3 remove the driver messages, as the core message now
covers them.

I saw it with leds-syscon on an OpenWrt switch (6.18). The patches are
build-tested on mainline only.

Carlo Szelinsky (3):
  leds: class: Fix the LED name in the debug message after registering
  leds: syscon: Remove the probe message
  leds: bcm6328, bcm6358: Remove the registration debug message

 drivers/leds/led-class.c    | 2 +-
 drivers/leds/leds-bcm6328.c | 2 --
 drivers/leds/leds-bcm6358.c | 2 --
 drivers/leds/leds-syscon.c  | 1 -
 4 files changed, 1 insertion(+), 6 deletions(-)


base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

