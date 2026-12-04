Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372094;
	b=uSpMnEJV8833xrGA0J1PzUHxnRe1Cqa3KImcpl4wA7WdhcQYBOPmgeJsr2MNK2J9DXIS
	 Kjq8Epq8EzKjt3HHr3njBofT1P/r6pTwnLePZVLt7okvHJcMWprhKu7mkX+hitisN8Lql
	 Z5M6PsjIDuAfNNu9+OGfu4DIzWJx7+3CAJK6gfTarwoJBD9jUwyw6gHhkiA4LrjlHI/EG
	 5cYcwjwKwSmQoX5W0y7g3xEF6r+CBG5oc7Z6FeT4BkOJjJse4EIh0X2IhWoZegmGKXM7g
	 3kL+1RCic5hVxBx9uaPc3Puq3JpH5YSjr/nPu0q6ZHTTVjOC4A6LZqt2bdz6U/43Tzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=03QCVBBawApWsLp4hH5oRKQgDnrHYZZHWAIay4QFDaY=;
	b=HWF/m9cOQEA0D+VmWPgo3So4ZYbtNNKMgKiDV2gl73yTqRm0aBcEQI7ry08IKcSSPsMn
	 /jzG9fNptElgiPzti7hD5JC1QcHwWpqaCq2XdzpJjKfkXGPEm0d3EhH8hGfkkXTyloKIi
	 l3x5LoaBAp7zWD/UGwvQ/F0tgGjue2igI2m7k6P5GFOscLs2K2IvQ1rYzfhr96hwug/D8
	 hBeVr9VPYUTJEw/UYj3D+PA5ZNc72kUv+P0+nXP2cfCOEOb5StsGlhNBAZH2m5KNBI/jF
	 ka0NmV/2l9L2aSKr1+RJSh1uwRDjlvsx96z84SgmYi6KeKd/Gd0l6aybhfm1bN6W2aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivQB034k;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8667D606A32F
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 08:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8667D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivQB034k
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so5744231fa.2
        for <linux-leds@vger.kernel.org>; Fri, 04 Dec 2026 00:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796372093; x=1796976893; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=03QCVBBawApWsLp4hH5oRKQgDnrHYZZHWAIay4QFDaY=;
        b=ivQB034kEn1siD7kdOpGtlal6GvycxPtxk7XWKRZPI6ONly3v0NIGpY3Pf9LgrIwyT
         2U4jXu0cALnJFVA2ysVwa0haWUxjzMOPZ2fpN8r6mcT62mtjzwMHZCpq8HURrm4k5G77
         fhr0yn7wSb0XIgzwMzBNC84fJ8PUQ4x0XHrX3+9QvfoI+GnvjTj6zu56qUq49fkm5N/j
         RtMXbGCyHCdodI8X/c7o9vGoGvgzktpqAwuaE8HUq2lBq6od0AgHRMsB2MD/xlp1N8nL
         qir85tPbU/C8rzxH35Sfq2h239M/mJzb8Q0jPxrLcnMuTOHSbHIbJaDYsjBPAy1DR2N2
         HhaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372093; x=1796976893;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=03QCVBBawApWsLp4hH5oRKQgDnrHYZZHWAIay4QFDaY=;
        b=QTaZmgWr6osqbWsXF6DslvlsvpDzzRqCx6n15uJHJEle0w65KcMBErcHcAwA3aJDM6
         /VWw0isCHyPJXutVnZTsfQA86O91c2U+O6T7HmF8nevF1y9t30YZX0Flu+jglX6bxjLc
         6oDfdOMDXRk7Guo5OM38st12+xfMo3EBdPyYbFUmh7eddDYQOVCevY0fn8C6eggNUVHw
         nuONj3WQziNIS95XT9BWpMMJcwP5H2qbthixgRq99AObBSG8pSaaGRs2n1KdGXEnvIPn
         s1Xpag7vwLElV/EagIRSHTBYyRagUev7bK0Rb/z/QITTMb8JLaRcGARfj8sAoqrhLDly
         7bBw==
X-Forwarded-Encrypted: i=1; AL+hErFOs7KKXAeygQlaWdBWnxOke/AOzpc/xL+ANiJ6STnEdtgEWiGZmUg62nlO/EORAfj/Rp+SuS2dyV1o@vger.kernel.org
X-Gm-Message-State: APuU4Z/Kyj5zTQr3N1mkLU0HtPui/QmbrgB/SJHmUD/VdY+/NUkBu7qe
	RL2hoIzZYESZJYUX7x4Eh9qHfOSL3VXS1Eb6RZP5udcFuwybPDnNuQqG
X-Gm-Gg: AZFdTZeqtmT7xHuH4+IZRR8vB0EVDugD9zZbMAQ8yBUfDe8uV+hBa9MgaEKAEUhbwoh
	K14m/Oz6jaGM449qqZJ4TBcFzVKFu1W0DJCJQ1KJWKa4+HH7Wghwk9K+Wr34KJqjRwcsdDgzO9l
	kvjaXpQTt2QzP92pTxUwDBejvj/jSRQZ56FsZdSPq5hnaCO64ieg6tCg+5MdZdmcs0PrHxuhAPH
	GlY1SRjKq1plQoj0TRcRSIZYJK4t3j1/Jv0uridDzdWJp48E1LNCauVOt3yabVNtndAHjRiFlQv
	mxh6sc+NifAlqv9eYVc/YoVu7NZld1oyRf17pRfxqQkMGP3SgRPUb6zmBmLoIq1mc7x1LMIyW/B
	d1BIm80BpZgZSNImOtGS4TX7YsVr7fvTLYzhJ/+I1O4lJQRYHkgpN+dU4SvdWId0/elZ4+79yDv
	hqwyQVrQXzRn6MMbA6DIfWQmz/WOmbwAhR83q7gTK8nKQhSdQTU3Tmuy1NSGGlCm0fxT/6EWt/o
	gpp7qPsNTVT2k3A5+Wn9ew70mev4wHJ9kHkLv3kNewu8ZwaqL2wEfRGXuz9Kj87pOcJNuBMPzff
	hJqLEtCsMta3nmJ1kKLpWmR6tA5dvw==
X-Received: by 2002:a05:6512:124a:b0:5c3:7f98:6db8 with SMTP id 2adb3069b0e04-5c3861e7c86mr266421e87.66.1796372092424;
        Fri, 04 Dec 2026 00:14:52 -0800 (PST)
Received: from NB-6746.. ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3849a5f1csm434572e87.7.2026.12.04.00.14.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:14:51 -0800 (PST)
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
Subject: [PATCH net-next v9 0/2] net: phy: dap8211r: add LED control support
Date: Fri,  4 Dec 2026 11:14:44 +0300
Message-ID: <20261204081448.3199171-1-a.shimko.dev@gmail.com>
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
The second one introduces a small helper to write extended
registers, since the LED registers are accessed indirectly via
EXT_ADD/EXT_DATA and implements the three LED callbacks
required by the PHY library.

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
  v9:
    - Drop the dt-bindings patch, as ethernet-phy.yaml already covers it.
  v8:
    - Reference /schemas/leds/common.yaml#
    - Add unevaluatedProperties: false
    - Drop items under reg in the led@[0-2] subnode of dptel,dap8211r.yaml
    - Link: https://lore.kernel.org/all/CAOPX744wYc7JLrjcePWWpAyU_Uzbd37hsxBfjwAmUYRwu1nWow@mail.gmail.com/T/#u
  v7:
    - Add clear LED_x_CON in the dap8211r_led_brightness_set() function so
    that stale settings do not interfere with clearing the FORCE_EN bit in
    hw_control_set() when switching back to the `netdev` trigger.
    - Link: https://lore.kernel.org/all/20261127063708.3074433-1-a.shimko.dev@gmail.com/T/#t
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

Artem Shimko (2):
  net: phy: dap8211r: fix kernel-doc comments for extended register
    helpers
  net: phy: dap8211r: add PHY LED control support

 drivers/net/phy/dap8211r.c | 272 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 270 insertions(+), 2 deletions(-)

-- 
2.43.0

