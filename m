Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661121;
	b=4LTD9fs2iok9LXLP4pMoUspoCfELin4whGblzypWmaceUR9MyTNH3TvwrAWc3qeZWXoD
	 o80n++5O/qASYKzQwH2gMAGIPPBL8tcyc9Ed+/NHeL7S1JUQ9qpQkjBG3Mj5LFiTfMsAW
	 WLxiijfRA+ZcUQszlL8Kyk+vr7oo49hsZB3t809MRkTClF47gm5hcuDTWA6kqyRSSFN5L
	 CzLRzHS+8OIlCZqvMyB/l/AtlNM4rY62I3UyOTTt/1mh8sA+teJJdh4cod66oL/dq0yeT
	 7QxTj/fj/76qudanYX23jWTbmUuMPN6AyXGOkUK3DomKg4+V9Qs9cFATNQEYf8/cO8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3xVhFy4FVrwqkxsjI5UFru8uPy7VNrWjW9ip1RbaX9k=;
	b=TwsLNn+aiGUzysAeA8IikpA7WqME7A0iNm2YVJ4xBlIUs3WIeMlhP+oUJ+G0UUSon01w
	 BTyI1537yKHcHhNC9HlajbPATYNCK9hfE4WE47CUVNhyNAEZQJd2cvLisiUvJ5gUNtnfM
	 EbUTKt43UabiV9Nngm5iWHDTOBqHGLaEITMBFnKR6uHMvW5gCtDE8gRAvE4miX+y845ok
	 M6p4Fa+aGNcqX081cJBw+QycDcsvr9HvJeURgmmj07WhZ9SSvXf3/izGlYIjaXxSpwOW5
	 ueEbrXgMZXPCZADJn9D0SNY/dm71dd0psq4qgEfEsoNZng282On6OgXDRUUl2MledOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=Z0XjmcED;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D972606A697;
	Wed, 30 Dec 2026 20:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D972606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=Z0XjmcED
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 97211E83343;
	Wed, 30 Dec 2026 21:05:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798661118;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=3xVhFy4FVrwqkxsjI5UFru8uPy7VNrWjW9ip1RbaX9k=;
	b=Z0XjmcED5LEnHTNz05raneBcF395uX/JBHiiSuVwJzqGjw3TNjEIVy1pXnlh0kyBVsH4Ni
	8lyppdRd5TNboMipPHPE+m9d3K7tfCN4zxIVKuS87GJY8RBFMobQvQI/0cCJsgQWijDNSa
	dg3Wd0LcTtZOZ1cLl2t6fiVMMm619S+59m2Z5PnYXHPBBZzYdLyYbE3LS6ojI+sz635svN
	Zql8uYI4J3ORJMbI/EH6lsex7ODvVZnxXWtyjBcQlTyv3DiW1Nl0YfEpcu5qzv6JExyglM
	VZMi91SIYOQWfY5NGahJIt9v10XBsMt5i02I6jG55LtoWr1lMGa2RE2Ofzj3Tw==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id GiQjx78Kywl2; Wed, 30 Dec 2026 21:05:18 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Wed, 30 Dec 2026 21:05:18 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	Bevan Weiss <bevan.weiss@gmail.com>,
	Markus Stockhausen <markus.stockhausen@gmx.de>,
	Jonas Jelonek <jelonek.jonas@gmail.com>,
	Manuel Stocker <mensi@mensi.ch>,
	Kory Maincent <kory.maincent@bootlin.com>,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/3] Add the Hasivo switch PoE LED MCU
Date: Wed, 30 Dec 2026 21:05:06 +0100
Message-ID: <20261230200509.1903881-1-github@szelinsky.de>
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

Many Hasivo Ethernet switches with PoE have a small STCmicro STC8
microcontroller on the I2C bus that drives the PoE LEDs of up to eight
ports. It is a separate MCU at I2C address 0x4d, not the management
MCU at 0x6f that is the watchdog. This series adds a binding and a
driver for it.

This is an RFC because it depends on the series "Add the Hasivo switch
management MCU", which I sent today. That series adds the hasivo vendor
prefix. I would like to hear early whether this approach is fine.

  1: an LED_FUNCTION_POE define, as no function fits PoE LEDs yet
  2: the DT binding
  3: the LED driver

The MCU has two registers with four LEDs each, and a write only takes
effect with bit 6 set. OpenWrt drives these LEDs with register-bit-led
nodes on top of a generic MFD, and the device tree tells the MFD to add
that bit. That puts the firmware protocol into the device tree, so this
series uses a small LED driver instead.

Some points for review:

- As for the management MCU, each board gets its own compatible. The
  other boards use the S1300WP-8XGT-4S+ compatible as fallback.

- Each LED node has the index of its PoE port as reg. The mapping to a
  register and a bit is fixed by the firmware and the same on all known
  boards, so it is left to the driver.

- The LEDs are meant to show the PoE state of each port, through the
  "pse" LED trigger that my PSE LED series adds:
  https://lore.kernel.org/r/20261227225624.445682-1-github@szelinsky.de

Bevan Weiss found the register layout and the extra bit, and wrote the
OpenWrt support this work started from.

Testing: tested on a Hasivo S1300WP-8XGT-4S+, where each PoE LED turns
on and off as set. I also compared the driver with the OpenWrt setup in
QEMU, using a fake I2C bus that logs every access. Both write the same
bytes for each LED change. The only difference is that this driver sets
each LED to its default-state at probe, which is off unless the device
tree says otherwise.

Carlo Szelinsky (3):
  dt-bindings: leds: Add LED_FUNCTION_POE
  dt-bindings: leds: Add Hasivo switch PoE LED MCU
  leds: hasivo-mcu: Add Hasivo switch PoE LED MCU driver

 .../hasivo,s1300wp-8xgt-4s-plus-led-mcu.yaml  |  97 +++++++++++
 MAINTAINERS                                   |   7 +
 drivers/leds/Kconfig                          |  14 ++
 drivers/leds/Makefile                         |   1 +
 drivers/leds/leds-hasivo-mcu.c                | 154 ++++++++++++++++++
 include/dt-bindings/leds/common.h             |   1 +
 6 files changed, 274 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/leds/hasivo,s1300wp-8xgt-4s-plus-led-mcu.yaml
 create mode 100644 drivers/leds/leds-hasivo-mcu.c


base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
prerequisite-patch-id: cc98f1c07b2fe943fa8031f507696bd34fc9623e
prerequisite-patch-id: bf495752cb3c000e54f4bd85530cf218cc07d616
prerequisite-patch-id: 905d0221025275898ef4217e7c948600e46e38e6
prerequisite-patch-id: 1af26dd49e3c2d02b9a79a5a5a8ebd25510b89b1
prerequisite-patch-id: 04d987be300f6e21a0e1996b6e4682508c628a39
-- 
2.43.0

