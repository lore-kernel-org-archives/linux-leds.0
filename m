Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222618;
	b=ZHFAN/DQkicaZoKvrkw5X42berKke2/vgd+1CTsKjrIA0Tq1qBsK4ZnZGAVaHi3qovJv
	 wNYtmL7dxN1r775F3tHdM29me0uF2+vNPNqcqar1thFBgFFv9tnL1GYr0Iw13Nf2hmZ5F
	 RZ8mFVmvvNDKXZY17MrDxzYVJ8G9pvXV3H3vUDNAdHsHVLmspfn2nQzT4CFpt4Fi0Tz8i
	 /sw/Kzlo6vB6tSNrxfYryf1gLaV5sEzNaa23xx0G+sDVAutF/zFGKIuNR3lgMwpYb/8UW
	 t/a56dgBqh4vSJzpc1ZraP16AgnhhoWLX0dDf6PyZlbKGqJvU3Rs7ucRonZmh3/vPUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2q5rZ2pLb/h6wjidkLZuid95ttDVJZA6ShD+OLAarM8=;
	b=0Ai3a34s1ymaQHyhhiqb2c7jIHBa0TFGDzG3JCmTmRdZMba05QmDdm6d4T249onwpWo+
	 qXrW9TzELLwvv1ZIaOjHVwrv+jtIOCi3Ey924r2VYrcxpH7WME/nNIaTli0gOoN/b3ian
	 2OmoK+2ebAFc/WxTwPq0+hkW709of5Sh7xZ4IqQWJlbSWZVNVSAi8jYrYqA0MlBKyVQhR
	 IiGm+24l91cUBlX+Qkaqy1GIV+msEsmPg+s4xXGhffHVzR2UnACPQzc6ZgaJJTH1DNXkJ
	 na7lx9fCRgMuzbO8nzMmxrCFfG7VU24zrMGIzBy2uMGS50T6SPMUePQTdOEO3BT3wow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ESamB4DY;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D3B606A696
	for <linux-leds@vger.kernel.org>; Wed,  2 Dec 2026 14:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75D3B606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ESamB4DY
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso9058660e87.0
        for <linux-leds@vger.kernel.org>; Wed, 02 Dec 2026 06:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796222617; x=1796827417; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2q5rZ2pLb/h6wjidkLZuid95ttDVJZA6ShD+OLAarM8=;
        b=ESamB4DYfwUErwxoj3CsdR6/b+280C20yi4bgJlvuZjN8Dcxf+zT12KjHbMQV95oRI
         HckVvHrty4OjP8YlFHmcnJpAVAhFyxY9ub/C1Keka8OmhzR5OLVGC23+c2+nI0TTE90I
         2tGeoXzmPqohf1ST7ZU6+UEL/YJc5z/Y58tw9WhnzUsmvQAu7aQbrS7pmGwM4u6YBUT6
         m35cqMaybRQ+bP3a3KjToL0j5pgB9vccELlBIn4XSqiMdOAJrPu4sfPlO6/rgqeD3pBZ
         CZuvx4QzfCO4NcmC6ULRszj6N1t6l+n92Ub30eod2oiJ1dN7yKp7Q4oL2NpYgXeVjVDC
         fuWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222617; x=1796827417;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2q5rZ2pLb/h6wjidkLZuid95ttDVJZA6ShD+OLAarM8=;
        b=DpVg/x66t4bunqPgTGhNwcHYr+QtoewxhndLuzlLdJxW6l+g0IMeDLFn31RyeMOebY
         lmRmFbF8+q9txCDlk5anZ5JAbHHXZjqZQwk33gU/Gh/ceMBQ0bgbK9c9la+USEFfKDZo
         PiZ5d64wuxnGYmsym0NbZ5juGZnQHu3zWqAUtma1RMRrKZ9epne9xBdehPIj3LdzJGPq
         /H1G+PZlVz2NGhd5LKFUeifBXg7TJkrGiANXzqMgLc4w4W7RMBNABJKWxbgSI2kwl0Ax
         6aSmd3N8J7mOGCEeAWQvtLnYcxT0l1AQmpTZDMGSMqoUMJkBs4HiQ/+G+boQb+KXtjtX
         FLfA==
X-Forwarded-Encrypted: i=1; AL+hErFUiHonxXDSvPi93jDRwoK8Da5Ge7f7lM8cqzFIoN8mb3BkAjE77BpHzqTD2fgNUVMqD/w7jWdsOTSd@vger.kernel.org
X-Gm-Message-State: APuU4Z+tF7abDmYzoT+YczRMePSmlXC8bXHJSsFdlCg0Nv6EtCgM9RIF
	b2Fg6snZa49VCRsFaoz6W/gyU8XKSNzqxxHb4Yj/JQKp2ACAhPK/fObB
X-Gm-Gg: AZFdTZdPyCdE76ByX7AV2zT7imxT3e4KbypuXmuSp05M4XijU61zvTe45ZWlPNc1ceM
	mTfeR9W1Kj88LAnw1akPs7ZG7LpheIUIxltL8rit/MMMHZttTajRl7VOX9yjOytUYjelAnpcQxJ
	tk8oUFLzCW28O/8fLA0c3yMj7z8/GJxGO1v23IwljuL9CVwuh3viGRWm7DFu5R+UswGC88NJ4DY
	Wl1oy13RA60liCNBCKEj5KciOcM1hgxfdKvvNk0/VXaOjnIidX3wrTBQBbdFSFBrlp/uQKwhrhT
	cmDhgdLTwmmv5KRmND75BFPj1NinMkEHi8vAZC5mCwBIi3Kfkxe5DPN74QGxf2/0owDnPZ2p077
	3GNf0mOeBxPmmQTpGmBEj78RwEEzpaSL/gnv1/DtxRBykqtl3yRjoE3R2RhkgaX27FEIqEclqUo
	Uwgsd5tApKyGhL0dt9111ZVrqBy8ct3pRgejgez3fg+6eqkoISbRF1GQWxq369RkYx8Oasa1LC6
	xEpfdlk2HL+xtRIgne73Jbxyzzb6IaX6y+F/0kDlnRXLXETKL4/zA4YaC3noF7NnFum48hWgMWL
	PbWPuN4NBzY8nMIJQEmuECLppPaCwsbU3tJyPH5m1oWoLH/KPmnodlPshhEj/hLfd2pp
X-Received: by 2002:a05:6512:1084:b0:5c1:ace0:73f6 with SMTP id 2adb3069b0e04-5c1bc7c1fcbmr15356056e87.12.1796222616661;
        Wed, 02 Dec 2026 06:43:36 -0800 (PST)
Received: from NB-6746.corp.yadro.com ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd017708sm9585066e87.35.2026.12.02.06.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:43:36 -0800 (PST)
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
	netdev@vger.kernel.org,
	andrew+netdev@lunn.ch
Subject: [PATCH net-next v8 2/3] dt-bindings: net: dptel,dap8211r: add LED nodes
Date: Wed,  2 Dec 2026 17:43:25 +0300
Message-ID: <20261202144329.3167956-3-a.shimko.dev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202144329.3167956-1-a.shimko.dev@gmail.com>
References: <20261202144329.3167956-1-a.shimko.dev@gmail.com>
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

Document the optional "leds" node supported by the DAP8211R PHY.

The PHY exposes three configurable LED outputs, each of which can be
assigned a color, a function and a default trigger.

Signed-off-by: Artem Shimko <a.shimko.dev@gmail.com>
---
 .../bindings/net/dptel,dap8211r.yaml          | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml b/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml
index 4cd0f9730d95..fa379a6c515b 100644
--- a/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml
+++ b/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml
@@ -20,6 +20,7 @@ description: |
     - IEEE 802.3az-2010 Energy Efficient Ethernet
     - IEEE 1588 SyncE support
     - Internal packet generator and checker for link diagnostics
+    - Three configurable LEDs (link, speed, duplex, TX/RX activity)
 
 allOf:
   - $ref: ethernet-phy.yaml#
@@ -45,10 +46,34 @@ properties:
     maximum: 2250
     default: 1950
 
+  leds:
+    type: object
+
+    properties:
+      '#address-cells':
+        const: 1
+      '#size-cells':
+        const: 0
+
+    patternProperties:
+      '^led@[0-2]$':
+        type: object
+        $ref: /schemas/leds/common.yaml#
+
+        properties:
+          reg:
+            maximum: 2
+
+        unevaluatedProperties: false
+
+    additionalProperties: false
+
 unevaluatedProperties: false
 
 examples:
   - |
+    #include <dt-bindings/leds/common.h>
+
     mdio {
         #address-cells = <1>;
         #size-cells = <0>;
@@ -58,5 +83,24 @@ examples:
             reg = <1>;
             rx-internal-delay-ps = <1950>;
             tx-internal-delay-ps = <1950>;
+
+            leds {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                led@0 {
+                    reg = <0>;
+                    color = <LED_COLOR_ID_GREEN>;
+                    function = LED_FUNCTION_LAN;
+                    linux,default-trigger = "netdev";
+                };
+
+                led@1 {
+                    reg = <1>;
+                    color = <LED_COLOR_ID_AMBER>;
+                    function = LED_FUNCTION_LAN;
+                    linux,default-trigger = "netdev";
+                };
+            };
         };
     };
-- 
2.43.0

