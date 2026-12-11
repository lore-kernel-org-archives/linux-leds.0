Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003328;
	b=Uw4S7QzhYCAAAlU35O03ufQBiYnvbMLjHqTFoS48RbIBlx2JPwqyDFMDSeaav9HxQMhX
	 xpvJCgy2lPYDJDjvtcJuoVu0kSOFkjmBhVOD/JOCLk3AD2X2lZqQ3/Op69amOwG4m5/p4
	 QYBsXC7Dep2pcaQv74+yAMrTNlmOE4giGhtENOosUYRgjxE/QMIrP4csrt6OamptvgRcm
	 OuZgdvGTKxBfEx5A7eM3xaAKtfuUWg5PtuYdIznsWG7NXx9eeO5Tb5lfPk84oROaEanou
	 u/usGM53CHe/6yc+PoCkAXTEyvk2EaVObZ8lt2d3D81LN1EyAs1dL3jTeS711t/TCVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003328;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=a0fOnN7xHFfrbDwvlrrBVYeh6Fi2gjrg1ZpcDJN8Wjs=;
	b=HlasjQJN31GvwY7e7FwQ5qu1b55lwjF45EX1LVwYFYCMxnMsLZfPW01Nul7JplrqofJo
	 zrRBhHTDAnA00Od5Suio/0OpTB0ChZFmrCsecmT195RCvcAToy4+Sf/xtXUkB1kw7du/p
	 ueuEjYHVb3mfhjg2inMIPhLk+PcGdMw1evXV9+LlcW9EIaKOfNwKrI/8D2jwG86u9APff
	 sU/uVW1IcGwhiNLw2HaRrLYTAuoyk+r5YMqOGXhPN6867EPp6sE358ZULJCuN8h7YTCdb
	 tjuQylzNSJkKyo3PxWtRLR5A+K2dGhZzqV1x3Nm8DcOUQXxbZrxgYKjDTugzvzqH4Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="luDHri/4";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 789BD606A31D
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 15:35:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 789BD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=luDHri/4
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A1BF71A1A4E;
	Fri, 11 Dec 2026 15:35:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6D1DB60223;
	Fri, 11 Dec 2026 15:35:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6883111ED0B7D;
	Fri, 11 Dec 2026 16:35:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797003320; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=a0fOnN7xHFfrbDwvlrrBVYeh6Fi2gjrg1ZpcDJN8Wjs=;
	b=luDHri/4drYpEcd1No7GrVm/rQC6+jgdxWwq5ONwc32lnJsaK4oFvtuvnM7NRK+CPk4NXo
	VnDfA33YF4HZb+WWivaf0Tcct4/TSZTS73MF2zOe1pFJxufURQ5VqLx9xqqQseXPsoQoDS
	0pV97ne+LHC6DjdOGIUIVi2ysiDxpDwDw6v7iGLnKaJEgoU3tmo+aKdQcAWkQoVTl360gO
	fNACfuIx+rfFLu5/T3cwbn6sWuwbhYwT6+TJxAygHcjq+6Gb205MCN81W3Ww3jDOjrGPWG
	98m0IspxgLpeHZG/e+XxMjPITPZtitCM6HxgSLCmUZEF6OGevuJa0GYEi6MRww==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
To: andrew@lunn.ch,
	sebastian.hesselbarth@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org
Cc: conor+dt@kernel.org,
	lee@kernel.org,
	simon.guinot@sequanux.org,
	pavel@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gregory CLEMENT <gregory.clement@bootlin.com>
Subject: [PATCH] ARM: dts: kirkwood: fix netxbig regulators bus and net5big LEDs
Date: Fri, 11 Dec 2026 16:34:49 +0100
Message-ID: <20261211153450.2260429-1-gregory.clement@bootlin.com>
X-Mailer: git-send-email 2.53.0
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
X-Last-TLS-Session-Version: TLSv1.3

The regulators node was not a valid simple-bus: it had #size-cells = 0,
no ranges and a name not matching the bus pattern, and net5big put the
G762 clock and a second LED container inside it. The extra SATA LEDs
were then never part of the lacie,netxbig-leds device.

Turn regulators into a valid simple-bus, move the clocks to the root and
merge the net5big extra LEDs into the netxbig LEDs node. This fixes the
dtbs_check warnings on all netxbig boards and makes the 5Big SATA LEDs
usable.

Signed-off-by: Gregory CLEMENT <gregory.clement@bootlin.com>
---
 .../arm/boot/dts/marvell/kirkwood-nas2big.dts |  46 +++----
 .../arm/boot/dts/marvell/kirkwood-net2big.dts |   4 +-
 .../arm/boot/dts/marvell/kirkwood-net5big.dts | 127 +++++++++---------
 .../boot/dts/marvell/kirkwood-netxbig.dtsi    |  10 +-
 4 files changed, 95 insertions(+), 92 deletions(-)

diff --git a/arch/arm/boot/dts/marvell/kirkwood-nas2big.dts b/arch/arm/boot/dts/marvell/kirkwood-nas2big.dts
index 0b0a15093146..c610da1c668c 100644
--- a/arch/arm/boot/dts/marvell/kirkwood-nas2big.dts
+++ b/arch/arm/boot/dts/marvell/kirkwood-nas2big.dts
@@ -49,30 +49,28 @@ fan {
 		alarm-gpios = <&gpio0 25 GPIO_ACTIVE_LOW>;
 	};
 
-	regulators: regulators {
-		status = "okay";
-		compatible = "simple-bus";
-		#address-cells = <1>;
-		#size-cells = <0>;
-		pinctrl-names = "default";
-
-		regulator@2 {
-			compatible = "regulator-fixed";
-			reg = <2>;
-			regulator-name = "hdd1power";
-			regulator-min-microvolt = <5000000>;
-			regulator-max-microvolt = <5000000>;
-			enable-active-high;
-			regulator-always-on;
-			regulator-boot-on;
-			gpio = <&gpio0 17 GPIO_ACTIVE_HIGH>;
-		};
-		clocks {
-			g762_clk: g762-oscillator {
-				compatible = "fixed-clock";
-				#clock-cells = <0>;
-				clock-frequency = <32768>;
-			};
+};
+
+&regulators {
+	regulator@2 {
+		compatible = "regulator-fixed";
+		reg = <2 0>;
+		regulator-name = "hdd1power";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		enable-active-high;
+		regulator-always-on;
+		regulator-boot-on;
+		gpio = <&gpio0 17 GPIO_ACTIVE_HIGH>;
+	};
+};
+
+&{/} {
+	clocks {
+		g762_clk: g762-oscillator {
+			compatible = "fixed-clock";
+			#clock-cells = <0>;
+			clock-frequency = <32768>;
 		};
 	};
 };
diff --git a/arch/arm/boot/dts/marvell/kirkwood-net2big.dts b/arch/arm/boot/dts/marvell/kirkwood-net2big.dts
index d5f6bb50ba11..dc9ddafa3712 100644
--- a/arch/arm/boot/dts/marvell/kirkwood-net2big.dts
+++ b/arch/arm/boot/dts/marvell/kirkwood-net2big.dts
@@ -35,7 +35,7 @@ fan {
 &regulators {
 	regulator@2 {
 		compatible = "regulator-fixed";
-		reg = <2>;
+		reg = <2 0>;
 		regulator-name = "hdd1power";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
@@ -44,7 +44,9 @@ regulator@2 {
 		regulator-boot-on;
 		gpio = <&gpio0 17 GPIO_ACTIVE_HIGH>;
 	};
+};
 
+&{/} {
 	clocks {
 		g762_clk: g762-oscillator {
 			compatible = "fixed-clock";
diff --git a/arch/arm/boot/dts/marvell/kirkwood-net5big.dts b/arch/arm/boot/dts/marvell/kirkwood-net5big.dts
index 49deeb40f4e2..f809eb93ec6f 100644
--- a/arch/arm/boot/dts/marvell/kirkwood-net5big.dts
+++ b/arch/arm/boot/dts/marvell/kirkwood-net5big.dts
@@ -31,7 +31,7 @@ memory {
 &regulators {
 	regulator@2 {
 		compatible = "regulator-fixed";
-		reg = <2>;
+		reg = <2 0>;
 		regulator-name = "hdd1power";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
@@ -43,7 +43,7 @@ regulator@2 {
 
 	regulator@3 {
 		compatible = "regulator-fixed";
-		reg = <3>;
+		reg = <3 0>;
 		regulator-name = "hdd2power";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
@@ -55,7 +55,7 @@ regulator@3 {
 
 	regulator@4 {
 		compatible = "regulator-fixed";
-		reg = <4>;
+		reg = <4 0>;
 		regulator-name = "hdd3power";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
@@ -67,7 +67,7 @@ regulator@4 {
 
 	regulator@5 {
 		compatible = "regulator-fixed";
-		reg = <5>;
+		reg = <5 0>;
 		regulator-name = "hdd4power";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
@@ -77,6 +77,9 @@ regulator@5 {
 		gpio = <&gpio1 11 GPIO_ACTIVE_HIGH>;
 	};
 
+};
+
+&{/} {
 	clocks {
 		g762_clk: g762-oscillator {
 			compatible = "fixed-clock";
@@ -84,65 +87,65 @@ g762_clk: g762-oscillator {
 			clock-frequency = <32768>;
 		};
 	};
+};
 
-	leds {
-		led-0 {
-			label = "netxbig:blue:sata2";
-			mode-addr = <5>;
-			mode-val = <NETXBIG_LED_OFF 0
-				    NETXBIG_LED_ON 7
-				    NETXBIG_LED_SATA 1
-				    NETXBIG_LED_TIMER1 3>;
-			bright-addr = <2>;
-			max-brightness = <7>;
-		};
-		led-1 {
-			label = "netxbig:red:sata2";
-			mode-addr = <5>;
-			mode-val = <NETXBIG_LED_OFF 0
-				    NETXBIG_LED_ON 2
-				    NETXBIG_LED_TIMER1 4>;
-			bright-addr = <2>;
-			max-brightness = <7>;
-		};
-		led-2 {
-			label = "netxbig:blue:sata3";
-			mode-addr = <6>;
-			mode-val = <NETXBIG_LED_OFF 0
-				    NETXBIG_LED_ON 7
-				    NETXBIG_LED_SATA 1
-				    NETXBIG_LED_TIMER1 3>;
-			bright-addr = <2>;
-			max-brightness = <7>;
-		};
-		led-3 {
-			label = "netxbig:red:sata3";
-			mode-addr = <6>;
-			mode-val = <NETXBIG_LED_OFF 0
-				    NETXBIG_LED_ON 2
-				    NETXBIG_LED_TIMER1 4>;
-			bright-addr = <2>;
-			max-brightness = <7>;
-		};
-		led-4 {
-			label = "netxbig:blue:sata4";
-			mode-addr = <7>;
-			mode-val = <NETXBIG_LED_OFF 0
-				    NETXBIG_LED_ON 7
-				    NETXBIG_LED_SATA 1
-				    NETXBIG_LED_TIMER1 3>;
-			bright-addr = <2>;
-			max-brightness = <7>;
-		};
-		led-5 {
-			label = "netxbig:red:sata4";
-			mode-addr = <7>;
-			mode-val = <NETXBIG_LED_OFF 0
-				    NETXBIG_LED_ON 2
-				    NETXBIG_LED_TIMER1 4>;
-			bright-addr = <2>;
-			max-brightness = <7>;
-		};
+&netxbig_leds {
+	led-6 {
+		label = "netxbig:blue:sata2";
+		mode-addr = <5>;
+		mode-val = <NETXBIG_LED_OFF 0
+			    NETXBIG_LED_ON 7
+			    NETXBIG_LED_SATA 1
+			    NETXBIG_LED_TIMER1 3>;
+		bright-addr = <2>;
+		max-brightness = <7>;
+	};
+	led-7 {
+		label = "netxbig:red:sata2";
+		mode-addr = <5>;
+		mode-val = <NETXBIG_LED_OFF 0
+			    NETXBIG_LED_ON 2
+			    NETXBIG_LED_TIMER1 4>;
+		bright-addr = <2>;
+		max-brightness = <7>;
+	};
+	led-8 {
+		label = "netxbig:blue:sata3";
+		mode-addr = <6>;
+		mode-val = <NETXBIG_LED_OFF 0
+			    NETXBIG_LED_ON 7
+			    NETXBIG_LED_SATA 1
+			    NETXBIG_LED_TIMER1 3>;
+		bright-addr = <2>;
+		max-brightness = <7>;
+	};
+	led-9 {
+		label = "netxbig:red:sata3";
+		mode-addr = <6>;
+		mode-val = <NETXBIG_LED_OFF 0
+			    NETXBIG_LED_ON 2
+			    NETXBIG_LED_TIMER1 4>;
+		bright-addr = <2>;
+		max-brightness = <7>;
+	};
+	led-10 {
+		label = "netxbig:blue:sata4";
+		mode-addr = <7>;
+		mode-val = <NETXBIG_LED_OFF 0
+			    NETXBIG_LED_ON 7
+			    NETXBIG_LED_SATA 1
+			    NETXBIG_LED_TIMER1 3>;
+		bright-addr = <2>;
+		max-brightness = <7>;
+	};
+	led-11 {
+		label = "netxbig:red:sata4";
+		mode-addr = <7>;
+		mode-val = <NETXBIG_LED_OFF 0
+			    NETXBIG_LED_ON 2
+			    NETXBIG_LED_TIMER1 4>;
+		bright-addr = <2>;
+		max-brightness = <7>;
 	};
 };
 
diff --git a/arch/arm/boot/dts/marvell/kirkwood-netxbig.dtsi b/arch/arm/boot/dts/marvell/kirkwood-netxbig.dtsi
index 23e8e8b4597d..addbdc2c0d87 100644
--- a/arch/arm/boot/dts/marvell/kirkwood-netxbig.dtsi
+++ b/arch/arm/boot/dts/marvell/kirkwood-netxbig.dtsi
@@ -83,16 +83,16 @@ gpio-poweroff {
 		gpios = <&gpio0 7 GPIO_ACTIVE_HIGH>;
 	};
 
-	regulators: regulators {
+	regulators: regulators-bus {
 		status = "okay";
 		compatible = "simple-bus";
 		#address-cells = <1>;
-		#size-cells = <0>;
-		pinctrl-names = "default";
+		#size-cells = <1>;
+		ranges;
 
 		regulator@1 {
 			compatible = "regulator-fixed";
-			reg = <1>;
+			reg = <1 0>;
 			regulator-name = "hdd0power";
 			regulator-min-microvolt = <5000000>;
 			regulator-max-microvolt = <5000000>;
@@ -115,7 +115,7 @@ &gpio1 13 GPIO_ACTIVE_HIGH
 		enable-gpio = <&gpio0 29 GPIO_ACTIVE_HIGH>;
 	};
 
-	leds {
+	netxbig_leds: leds {
 		compatible = "lacie,netxbig-leds";
 
 		gpio-ext = <&netxbig_gpio_ext>;
-- 
2.53.0

