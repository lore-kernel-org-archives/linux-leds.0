Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412214;
	b=iMCCz1vyp9DaEmt/y8EmcSfO3ywDqTE9+RwcV/98Kge3SiF9JhP83dOSfQGEekF84Ojg
	 wgthHDQm1UUVoBX5tE84jLYNJX3KcqWIErOxZM/6oaY31b8eC83bzFwLcrjECy3wWC2E/
	 mTY2E/WDMrMoHeiaAHXwMMAjxhFC8FKz0SpQLsLpLZPolPkf2aAD0D3EzRhGBDKcQtug7
	 6JgwBSZCVEgcR1wNfmULEwiboL5JlaqmHCbQQFQGSoBcKc5+Hpv7+Tqm+onVYq/2E/g5j
	 vOam2WGKbninjiZdB5bBrj52YpCPjGna3PJDqupvlVBZTnqw61J0ERKsPLTngGVo9Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b+lXHXcMn6QTXlRgGuXqlbYYYmJA77h+9ExpuGakmiY=;
	b=BQuYn1OApJavksIm3yOV4VEVhy3HdvE4P10jJsaDcHYrXjflnx2f1kNctfhidhstf//F
	 U692dDYotpePKdf7wZv4t5lquYa01GZPtjwR0O2mfrKCy3tpj/twcDwT1eojJoWy34bRW
	 CiPX4MM9+tPqIY/alzBwgXAzX9fRo3FeBxQSdGEKm/+JerzkjH248y/TqnOhykw3hhRWv
	 PBHt63toGb6LRVjLwAjbsbRMaMrcqrFcc0C8//Buw4m4zP1OYmNDa4BUpPNqB4hs8bYYi
	 5druRPZAbMJIgm/+BnyZdrUbIHK+vGvRU3ouscAlohRdKdwlaiG8H0o2IbadDZHgpFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=fn72970Q;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D01606A31F;
	Sun, 27 Dec 2026 22:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51D01606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=fn72970Q
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id D4129E836C3;
	Sun, 27 Dec 2026 23:56:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798412204;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=b+lXHXcMn6QTXlRgGuXqlbYYYmJA77h+9ExpuGakmiY=;
	b=fn72970Q92DEhU/yLPdZaGdHnKsC5+c+cRn1MtVkGNTROAsDPzUvRPU+GBxll9ujEb0Usf
	QXGQg1TNUQNXZXCiKDHet5jfeSE7IAthHBStN/fwX68qcGFfHxWnLvtAE2DVA7w2nW0xxh
	PZI7J5+Q75FuSZY64yIY/u7nm/Ul2wxEy8HZxAPI34cGNo5xK5CiN+fVSkTFVDolpolTFa
	ke9h4a9G4OutjHBKuPWXnVd47TplX0rjUaIt0zb5c9lG1UqT2biorxJRxqNqCJZZW0P7TN
	+BWEeZ9ZPQ4Ux70eKtImkU+Y8uwNo+OruZGHi8VSYHDpevVu33tUjTifFvwTyw==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id keak9S7OlgyX; Sun, 27 Dec 2026 23:56:44 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Sun, 27 Dec 2026 23:56:44 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: Oleksij Rempel <o.rempel@pengutronix.de>,
	Kory Maincent <kory.maincent@bootlin.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonas Jelonek <jelonek.jonas@gmail.com>,
	Ross Cawston <ross@r-sc.ca>,
	netdev@vger.kernel.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH net-next v8 0/4] net: pse-pd: add poll path and LED trigger support
Date: Sun, 27 Dec 2026 23:56:20 +0100
Message-ID: <20261227225624.445682-1-github@szelinsky.de>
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

This is an RFC, as net-next is closed. I post it now so that the new
LED trigger design and the two bindings can be reviewed during the
merge window. I will post it again as a normal patch when net-next
opens.

Some PSE controllers have no IRQ line, and boards want to show the PoE
state of each port on an LED. This series adds both.

Patch 1 adds devm_pse_poll_helper(). The core calls the driver's
map_event() about every 500 ms and handles the events like the IRQ
path does.

Patches 2 and 3 document the "pse" LED trigger, and let an LED point to
a PSE PI with trigger-sources.

Patch 4 adds the "pse" LED trigger. Each LED names the PI it shows, in
sysfs or with trigger-sources, and chooses "delivering", "enabled" or
both. As most drivers report no event when the power comes on, the
core reads "delivering" every second while an LED shows it.

Lee, Pavel: v7 had two triggers per PI, and I asked you which design
you prefer [1]. I did not get an answer, so v8 uses one trigger with
settings per LED, like netdev, and trigger-sources, like usbport. Pavel
suggested this design for the blkdev trigger [2]. It also lets device
tree use the trigger. The per-PI names did not allow that, as they
contained the bus number. If you prefer the per-PI triggers, please
tell me.

The poll helper has no in-tree user yet. Two out-of-tree drivers use
it. I wrote the IP804AR driver, and Bevan Weiss and I wrote the HS104
driver. I will post both as another series once this one is merged.

Testing: on an S600WP switch with the HS104 PSE chip, polled. LEDs were
set from device tree with trigger-sources and in sysfs, and showed
"delivering" and "enabled", while plugging and unplugging PDs, and
unbinding and binding the driver. Also in QEMU arm64 with fake PSE
controllers (polling every 1 ms in a test build, bind/unbind loops, fake
LEDs set in sysfs and from device tree, power changes without events),
with KASAN, kmemleak and lockdep. Lockdep reports one inversion between
pcdev->lock and the regulator supply lock. It is in net-next without
this series too.

Patch 4 has a small conflict with "net: pse-pd: hold the PSE lock when
a PHY gets a PI" in net [3]. Both take pcdev->lock in
pse_control_get_internal(). To fix it, keep the version from patch 4.

Changes in v8:
- Rebased on net-next.
- Poll helper:
  - The map_event() doc says that the core drops the events of a call
    that fails (sashiko).
  - The commit message gives the real reason why a polled controller
    keeps the power control in hardware, and what happens with the
    static strategy (sashiko).
  - The pse_pw_d_is_sw_pw_control() doc says that polling does not
    count as an IRQ (sashiko).
- LED trigger:
  - One "pse" trigger with settings per LED, instead of two triggers
    per PI. New dt-bindings patches and an ABI doc for it.
  - Device tree can now use the trigger, with linux,default-trigger =
    "pse" and trigger-sources. In v7 the per-PI names failed the DT
    schema (sashiko).
  - An LED can only show a PI of a fully registered controller. So the
    LED state no longer needs care before the power domains exist
    (sashiko), and pi[].pw_d is set without the lock again, as in
    net-next.
  - The LEDs are only updated when an enable or disable worked
    (sashiko).
  - A refresh round stops at the first failed read, and the next one
    waits 10 s. It starts after the PI that failed (sashiko).
  - The refresh uses mod_delayed_work(), so its pause always applies
    (sashiko).
  - The "enabled" doc says what it shows under software power control
    (sashiko).

[1] https://lore.kernel.org/all/20261209221805.2048235-1-github@szelinsky.de/
[2] https://lore.kernel.org/all/20210729085413.GA16945@amd/
[3] https://lore.kernel.org/all/20261226122442.3990221-3-github@szelinsky.de/

v7: https://lore.kernel.org/all/20261205133742.905114-1-github@szelinsky.de/

Carlo Szelinsky (4):
  net: pse-pd: add devm_pse_poll_helper()
  dt-bindings: leds: Document the "pse" trigger
  dt-bindings: net: pse-pd: Allow a PI as LED trigger source
  net: pse-pd: add an LED trigger for PIs

 .../ABI/testing/sysfs-class-led-trigger-pse   |  37 +
 .../devicetree/bindings/leds/common.yaml      |   3 +
 .../bindings/net/pse-pd/pse-controller.yaml   |   3 +
 MAINTAINERS                                   |   1 +
 drivers/net/pse-pd/Kconfig                    |  10 +
 drivers/net/pse-pd/pse_core.c                 | 941 +++++++++++++++++-
 include/linux/pse-pd/pse.h                    |  31 +-
 7 files changed, 979 insertions(+), 47 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-class-led-trigger-pse


base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
-- 
2.43.0

