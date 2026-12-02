Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222613;
	b=vDv7GtBIfXu8MB37npcEaCJqDBddWqiKhnL3OWdna4IpnqMy8IlyXbUInyyyT3S+PvQw
	 I3tfXrKX2TJ575lLkhsT/JEYAWGJjEVD6Eotb2J+gpni5+f7mA26CYUIg6+W9Pu2aCTDc
	 nNeXMg/VwCGLXSnmTCpNz1Ew9rOZKkg98VHLrbmmPy95fuJEboBlIYQfFU595LkDrhaGb
	 aL3YD20IH9EfPcVDpOp/r4r65p3iD9MhDUbnIR6gVtYpfceED641Rj4B4kbRjS3/+sQtI
	 iY0qOKhbIoetCjRrPsuHeOrBzGPQXeT2U8bs+1IVmwY40oIQl172JLtdI9+hkrMM5tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kcFTVbBqMDCtqyA/UyXiRoJgagMSvKfHd/GcD0vSICY=;
	b=vXEvAMBSuoYQwMWQJamc7eAJkKjUYSJVtQApPEwjB9v2X0jLeHvnUsDt7cnLJ+Wj+Kza
	 1qRUmXvSY/w4AOks2ValmrQ2gwUX4sJcE3CR8qKIwkOuJd4veUlNIhAGeuUrRjx7Yi8TG
	 wTZ1sYRmoWiTUOc4wPstLQ/VVlpbKan30yOEnpvTRXWnvbKSglXuMg8GUzMTODtgSjNK4
	 VFZpq8dO1nH0hAUw+EHVC/X5U5O2b1IUB4das51VS4ANkczjrWM3ReOXVUjPvOfq6WDXu
	 b5FCBIFUJQLMdUS03EsT/8BHqGG7Hq95p+NoCHPh+OJ/dcJCcEq7Pe6MmJ5fgSxghAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MpDl3Xey;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6788D606A322
	for <linux-leds@vger.kernel.org>; Wed,  2 Dec 2026 14:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6788D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MpDl3Xey
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3ab3b29a1d4so105324381fa.1
        for <linux-leds@vger.kernel.org>; Wed, 02 Dec 2026 06:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796222612; x=1796827412; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kcFTVbBqMDCtqyA/UyXiRoJgagMSvKfHd/GcD0vSICY=;
        b=MpDl3XeycEJhlZJLkFjOFuJdzgTIOQVWAxbKKPEHejYW+CLbllAfOAWgWH9VZNFdo0
         isFPmZ/rwCvs3FC+VbRLKJZiMw2EevPHHvc8cC0PGsXrZI9uRS92r8h7AGjy75qtNzQX
         IW7UQPYIMWgYmhrckwt+hJ6hdk4cyiRn3e0vjA+Rxh9IElBG59TOR9E/37RdZCcX7oQq
         3A3Ht5wHxYIrXdRm3NriCRCiWc9uxC2QBVcKvpatSNyJniZmIqWOn3fYdARLk65rU9Cr
         lHFcGnTPq1U5b2Y6Bim3bdCP/0w5AbK3nWqqyuwy07EIm+XYjaiNtV9aqgzWOAltiwYh
         0KfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222612; x=1796827412;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kcFTVbBqMDCtqyA/UyXiRoJgagMSvKfHd/GcD0vSICY=;
        b=A8XfkubRNhnPLW3IJJYAx6YSDuPhj6IyGIZNj6Fel/skPcrX36CWl4C/2es10Iy6W+
         OXx7nyxQQQfW7/iGlSgzefa/lfbziyYxJlcTJ75Q4tPOz89KwXijigr34Z8jzqFoJfKw
         +nmvv51hgoK5jbYBgS/SCaD4e1LLmNz6N9l8iGQz6Pv9CJiSb0l/yG7Vnuh1XexRCNdq
         UBxh8jtYbsVH6rSFfiTG0M9TBOjbub5i5oxUI4a02S0G9Sk7cQmZUMUqcmyNmfD8A0te
         NrlPJLMS/sD5Fzd1OH1liCip7DEw/iaNNE4mnuVK9yEKOfn4edeq4Ahu2LK8i3hxzhEu
         GVTA==
X-Forwarded-Encrypted: i=1; AL+hErFGJ92fTMFrw0Y79wUhiIlxpMGfPb8OEkK4/Gdo27ls8QNOdzRVe/p973fGil4TD+WpLIO74BBLuBXs@vger.kernel.org
X-Gm-Message-State: APuU4Z9EwAbdUykfB/0VVun6mzLWU9dN/rRI/aNdxf2LqdpPZm+iPwim
	0MKgWRoj4i3eXlZ1fl3eQGEwiizUIxcjPQSKjRIH2Idm1BWwwmGuk1TU
X-Gm-Gg: AZFdTZe9QSHalnzQ0ytaMxBDJ0hM8Tf1xJzSLVnrAyD7a/rewn85AnhaRNQ/NPTsO38
	y7PBt02lX+rHkBj2Ms0qApxmhxsGxyw56dsinb7/f9ZT5C/Ca6aXuJG2v6mYFaCiDio/yygYB20
	/H9m2C41bnq4q+aSbUluX6MQL+Vzq1G40DpGwrEXFMvszVJ5IKoxOEk9bWeIYjruUL9KC2KVu9r
	GVkg4E8issrXKCpj/IYuV88gLJ3X5fPArANIXwUIYmlX1Pj0sTu6kqnPHLUvGrIX7O+aGhDakJx
	3P5Jb76fmjFSjJnfDkaX0tVXnGLehmIeoBCUx/OLulC4X1mKmceAc4D9EvmU2c6vPZ08kbcvZ4o
	mkfU29Ve3r3wz1PJHUF8RizhZkLGHHCJknSxPNJtxE6BlfzyfWn48LQnsz8OTwYSD6Rh0DsfZCa
	nYabpEFdkqHmPLnz3ZEWrWFhS1srn+OfhiaekUuM8cRORjmlYxlwIUhvEs0XqHtoqi+UFqxvZmV
	pEvqFv0GY67Szsm+/VandikbYePbdupTHgMps9wXu1AOKFyvl84iE5SgqT02h05+qDzvdYBqpXl
	LyQ7Xo9PGWEXgYVtZOPZz04k8/3qLUHhJtr9JcZtQz/S/CPFjwr4jTndtgKumlZCw6Lb
X-Received: by 2002:a05:6512:401d:b0:5c3:38ba:937b with SMTP id 2adb3069b0e04-5c338ba94bamr6746625e87.36.1796222611408;
        Wed, 02 Dec 2026 06:43:31 -0800 (PST)
Received: from NB-6746.corp.yadro.com ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd017708sm9585066e87.35.2026.12.02.06.43.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:43:31 -0800 (PST)
From: Artem Shimko <a.shimko.dev@gmail.com>
To: andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	maxime.chevallier@bootlin.com,
	pavel@ucw.cz
Cc: Artem Shimko <a.shimko.dev@gmail.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net-next v8 0/3] net: phy: dap8211r: add LED control support
Date: Wed,  2 Dec 2026 17:43:23 +0300
Message-ID: <20261202144329.3167956-1-a.shimko.dev@gmail.com>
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

Hello,

This series adds support for LEDs on the DAP8211R
Gigabit Ethernet PHY.

The first patch fixes mistakes in function comments about locking mdio.
The second patch documents the optional "leds" node in the Device Tree
binding. 
The third patch introduces a small helper to write extended
registers, since the LED registers are accessed indirectly via
EXT_ADD/EXT_DATA and implements the three LED callbacks
required by the PHY library.

$ make dt_binding_check DT_SCHEMA_FILES=Documentation/devicetree/bindings/net/dptel,dap8211r.yaml 
  SCHEMA  Documentation/devicetree/bindings/processed-schema.json
  CHKDT   ./Documentation/devicetree/bindings
  LINT    ./Documentation/devicetree/bindings
  STYLE   ./Documentation/devicetree/bindings
  DTEX    Documentation/devicetree/bindings/net/dptel,dap8211r.example.dts
  DTC [C] Documentation/devicetree/bindings/net/dptel,dap8211r.example.dtb
$ yamllint Documentation/devicetree/bindings/net/dptel,dap8211r.yaml
$ grep -i "dap8211r" Documentation/devicetree/bindings/processed-schema.json
    "http://devicetree.org/schemas/net/dptel,dap8211r.yaml": {
        "$filename": "/home/a-shimko/patchwork/linux/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml",
        "$id": "http://devicetree.org/schemas/net/dptel,dap8211r.yaml#",
        "title": "DAPU Telecom DAP8211R(I) Gigabit Ethernet PHY",

Required:
CONFIG_NEW_LEDS=y
    CONFIG_LEDS_CLASS=y
    CONFIG_LEDS_TRIGGERS=y
        CONFIG_LEDS_TRIGGER_NETDEV=y

Testing:
$ ip link set eth1 up
$ ls /sys/class/leds/
stmmac-1:01:amber:lan  stmmac-1:01:green:lan
$ echo netdev > /sys/class/leds/stmmac-1:01:green:lan/trigger
$ echo eth1 > /sys/class/leds/stmmac-1:01:green:lan/device_name
$ echo 1 > /sys/class/leds/stmmac-1:01:green:lan/link_1000
$ cat /sys/class/leds/stmmac-1:01:green:lan/offloaded
$ ip addr add 192.168.5.100/24 dev eth1
$ ping -I eth1 192.168.5.1

$ echo netdev > /sys/class/leds/stmmac-1:01:amber:lan/trigger
$ echo eth1 > /sys/class/leds/stmmac-1:01:amber:lan/device_name
$ echo 1 > /sys/class/leds/stmmac-1:01:amber:lan/tx
$ echo 1 > /sys/class/leds/stmmac-1:01:amber:lan/rx
$ cat /sys/class/leds/stmmac-1:01:amber:lan/offloaded

$ echo none > /sys/class/leds/stmmac-1:01:amber:lan/trigger
$ echo 1 > /sys/class/leds/stmmac-1:01:amber:lan/brightness

$ echo netdev > /sys/class/leds/stmmac-1:01:amber:lan/trigger
$ echo 1 > /sys/class/leds/stmmac-1:01:amber:lan/tx
$ echo 1 > /sys/class/leds/stmmac-1:01:amber:lan/rx
$ ip addr add 192.168.5.100/24 dev eth1
$ ping -I eth1 192.168.5.1

--
Best regards,
artem

ChangeLog:
  v8:
    - Reference /schemas/leds/common.yaml#
    - Add unevaluatedProperties: false
    - Drop items under reg in the led@[0-2] subnode of dptel,dap8211r.yaml
    - Link: https://lore.kernel.org/all/20261127063708.3074433-1-a.shimko.dev@gmail.com/T/#t
  v7:
    - Add clear LED_x_CON in the dap8211r_led_brightness_set() function so
    that stale settings do not interfere with clearing the FORCE_EN bit in
    hw_control_set() when switching back to the `netdev` trigger.
  v6:
    - Return -EOPNOTSUPP in dap8211r_led_hw_control_get() if DAP8211R_LED_ACT_BLINK
    does not match the presence of DAP8211R_LED_RX or DAP8211R_LED_TX,
    preventing incomplete rule reporting and register clobbering.
    - Link: https://lore.kernel.org/all/CAOPX747OUSNbg2vqba3LL8r0chrTdpz6hOg1yf-n_wMX+fpQag@mail.gmail.com/T/#u
  v5:
    - Drop redundant $ref to common.yaml and inner unevaluatedProperties: false
    from the led@[0-2] subnode, as they are already inherited from
    ethernet-phy.yaml.
    - Move write of LED_x_CON first and clear FORCE_EN afterwards in
    dap8211r_led_hw_control_set().
    - Report TRIGGER_NETDEV_LINK instead of individual speed flags in
    dap8211r_led_hw_control_get() when all three link speed bits are set, as
    netdev trigger rejects reporting them together. Based on [1].
    - Add checking of DAP8211R_LED_ACT_BLINK alongside TX/RX bits in
    dap8211r_led_hw_control_get().
    - Add -EOPNOTSUPP in dap8211r_led_hw_control_get() if unsupported
    hardware bits are set in LED_x_CON.
    - Link: [1] https://lists.infradead.org/pipermail/linux-arm-kernel/2026-September/1172246.html
    - Link: https://lore.kernel.org/all/179560033613.3135.13122318439070700886@kernel.org/T/#u
  v4:
    - squash extended register write helper into the LED control patch to
    fix netdev/build_32bit, netdev/build_allmodconfig_warn, netdev/build_clang
    fails (patchwork.kernel.org)
    - add andrew+netdev@lunn.ch to Cc of dt-bindings patch to fix
    netdev/cc_maintainers warning (patchwork.kernel.org)
  v3:
    - fix kernel-doc comment for DAP8211R_LED_FORCE_MODE_ON and
    DAP8211R_LED_FORCE_MODE_MASK
    - use FIELD_PREP() for DAP8211R_LED_FORCE_MODE_ON 
    - Link: https://lore.kernel.org/all/20261120081106.2919010-1-a.shimko.dev@gmail.com/T/#t
  v2:
    - add a commit fixing kernel-doc comments for dap8211r_read_ext() and dap8211r_modify_ext()
    - move LED child node down below tx-internal-delay-ps in dptel,dap8211r.yaml
    - add blank lines in dptel,dap8211r.yaml
    - restrict LED reg index to 0..2 and fix schema properties in dptel,dap8211r.yaml
    - fix kernel-doc comment for dap8211r_write_ext()
    - add LED brightness (force mode) support to driver
    - remove rules == 0 statement
    - add TRIGGER_NETDEV_LINK to DAP8211R_LED_SUPPORTED_TRG for dap8211r_led_hw_is_supported()
    - clean up switch (index) statements
    - Link: https://lore.kernel.org/all/CAOPX74709XiLXLoioDJStTSzzhstC2sHpM4GieAO=3-37E18pw@mail.gmail.com/T/#u
  v1:
    - Link: https://lore.kernel.org/all/20261113110546.173624-1-a.shimko.dev@gmail.com/T/#t

Artem Shimko (3):
  net: phy: dap8211r: fix kernel-doc comments for extended register
    helpers
  dt-bindings: net: dptel,dap8211r: add LED nodes
  net: phy: dap8211r: add PHY LED control support

 .../bindings/net/dptel,dap8211r.yaml          |  44 +++
 drivers/net/phy/dap8211r.c                    | 272 +++++++++++++++++-
 2 files changed, 314 insertions(+), 2 deletions(-)

-- 
2.43.0

