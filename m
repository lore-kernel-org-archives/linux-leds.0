Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597159;
	b=gg2zW3PjugQAU3Vhj637fgo318Td5YqzFzZvMr+WDfwjhCpqPxKexMgFNhIT2QH5Itr+
	 p2MkShFqs65C/fjwqQwtNvdplOAIHXgdqJoIfXVJ/YKLWtljmZkRC+z2W45lCDfbprXJ0
	 7kEEPLzZHEpSl/33B9bIimnd6kjSAGKpYeo8R9jm1lpk2FQBfTwdLp1fuvf626jCX4Y/b
	 BloS4Rv3ZK1ERB9Lsyp7vl22e3SFD0b/EwT9W8oKG2OUXHelGFZIk3DsL6rtzNtQlRF+m
	 Sw+14OoAya+q4u/tJtQ2qw0/z993WRb9PhC8xxzWW6QmL5irjKVgwlQCv6sB9vl87KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597159;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=BQ6Lex9nr9z8RrYfCBb4dgo9MhnzFthBb/7r4vnH8fk=;
	b=q38gZJbgxlor6vXJN4DqDCY1FS9NuLFm5IHhSybFz0tbBMzs96PDXqaye2bj4y4CoUC+
	 UPHhw/CQH+KqLsw+AQbEyeQKhwVHABlT+6nQjJsgPJDG8EWXnLddLQlZCwgEYJ0JeCD3k
	 afwcHrOUlEGUGlQkZAMzZEgPZmGC2I1gvkunzfl3arwO2nsrH2B9qM4twz9OxoflmAENl
	 4c1gk0RiiKEZOdOGtdS8DMBpaQOQJsB6q88xiOO6vgV4JWnWyBffQnuyYYf/AmV1IMIJc
	 5H9qZ5V7WcQwVIG0DFZueEyiQfOC2dJTVga88K5lnZ5TANQDbMKUMLAqHO7RRtQFwUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SZqMYl9S;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C984606AAF4;
	Fri, 18 Dec 2026 12:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C984606AAF4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SZqMYl9S
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id B4E0F4E41A06;
	Fri, 18 Dec 2026 12:32:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6E4A16054E;
	Fri, 18 Dec 2026 12:32:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 33725103C1255;
	Fri, 18 Dec 2026 13:32:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797597153; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=BQ6Lex9nr9z8RrYfCBb4dgo9MhnzFthBb/7r4vnH8fk=;
	b=SZqMYl9SLTSXvvVvNuJ64lt2vxK2cyPzMquq9AOmyLWjMpGOpeHsF/UbewfwIhLWpHQPLI
	wWSuWe/whS2IzuuK+Ln2KaGt6wvHar1od7GwpdH2kBYi6nkhuvI0EJMiIa/jKSWZsXTl1t
	u6HtYXNWCD3j1BrHKgi1g1wcfpuNAc+OP8EUbpvq11sauwPRUiAHdtyapAm/SGRAapHhay
	8xZ5explgtlvRtW8WrFYH3lfc/Ir8AoXnXXcX+suri9CNaJu23GMRhQ7m3UY6YPlJuiF7N
	tyng7b6h/zhXn2gD2yTXUbyIhmuYzg8sJitPDLIDBBBQci2kzXUE9o/027SCrA==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
To: andrew@lunn.ch,
	sebastian.hesselbarth@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org
Cc: Gregory CLEMENT <gregory.clement@bootlin.com>,
	conor+dt@kernel.org,
	lee@kernel.org,
	simon.guinot@sequanux.org,
	pavel@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] ARM: dts: kirkwood: fix netxbig regulators bus and net5big LEDs
Date: Fri, 18 Dec 2026 13:32:29 +0100
Message-ID: <20261218123229.2122981-1-gregory.clement@bootlin.com>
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

The netxbig fixed regulators are in an invalid simple-bus with no ranges
and a name that does not match the bus pattern. The regulator-fixed
binding also rejects their reg property. The net5big board also puts the
G762 clock and a second LED container in this bus. As a result, the
lacie,netxbig-leds driver ignores the SATA LEDs.

Fixed regulators have no address or size and belong under the root node.
The fix moves them and the G762 clock there, and merges the SATA LEDs
into the netxbig LED node.

Fixes: 767361fac0f7 ("ARM: Kirkwood: add LED DT entries for netxbig boards")
Signed-off-by: Gregory CLEMENT <gregory.clement@bootlin.com>
---
Changes in v2:
- Remove the fake simple-bus wrapper and the reg properties. Move the
  fixed regulators into the root node as regulator-hddNpower without
  unit addresses. This obeys the fixed-regulator schema and removes the
  bogus zero-length MMIO resources.
- Add the Fixes tag for the net5big SATA LEDs bug.

Link: https://lore.kernel.org/r/20261211153450.2260429-1-gregory.clement@bootlin.com
 .../arm/boot/dts/marvell/kirkwood-nas2big.dts |  40 +++---
 .../arm/boot/dts/marvell/kirkwood-net2big.dts |   5 +-
 .../arm/boot/dts/marvell/kirkwood-net5big.dts | 131 +++++++++---------
 .../boot/dts/marvell/kirkwood-netxbig.dtsi    |  29 ++--
 4 files changed, 89 insertions(+), 116 deletions(-)

diff --git a/arch/arm/boot/dts/marvell/kirkwood-nas2big.dts b/arch/arm/boot/dts/marvell/kirkwood-nas2big.dts
index 0b0a15093146..18685e45d2bf 100644
--- a/arch/arm/boot/dts/marvell/kirkwood-nas2big.dts
+++ b/arch/arm/boot/dts/marvell/kirkwood-nas2big.dts
@@ -49,30 +49,22 @@ fan {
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
+	regulator-hdd1power {
+		compatible = "regulator-fixed";
+		regulator-name = "hdd1power";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		enable-active-high;
+		regulator-always-on;
+		regulator-boot-on;
+		gpio = <&gpio0 17 GPIO_ACTIVE_HIGH>;
+	};
+
+	clocks {
+		g762_clk: g762-oscillator {
+			compatible = "fixed-clock";
+			#clock-cells = <0>;
+			clock-frequency = <32768>;
 		};
 	};
 };
diff --git a/arch/arm/boot/dts/marvell/kirkwood-net2big.dts b/arch/arm/boot/dts/marvell/kirkwood-net2big.dts
index d5f6bb50ba11..a91214e6f696 100644
--- a/arch/arm/boot/dts/marvell/kirkwood-net2big.dts
+++ b/arch/arm/boot/dts/marvell/kirkwood-net2big.dts
@@ -30,12 +30,9 @@ fan {
 		compatible = "gpio-fan";
 		alarm-gpios = <&gpio0 25 GPIO_ACTIVE_LOW>;
 	};
-};
 
-&regulators {
-	regulator@2 {
+	regulator-hdd1power {
 		compatible = "regulator-fixed";
-		reg = <2>;
 		regulator-name = "hdd1power";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
diff --git a/arch/arm/boot/dts/marvell/kirkwood-net5big.dts b/arch/arm/boot/dts/marvell/kirkwood-net5big.dts
index 49deeb40f4e2..cffea91aace6 100644
--- a/arch/arm/boot/dts/marvell/kirkwood-net5big.dts
+++ b/arch/arm/boot/dts/marvell/kirkwood-net5big.dts
@@ -26,12 +26,8 @@ memory {
 		reg = <0x00000000 0x20000000>;
 	};
 
-};
-
-&regulators {
-	regulator@2 {
+	regulator-hdd1power {
 		compatible = "regulator-fixed";
-		reg = <2>;
 		regulator-name = "hdd1power";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
@@ -41,9 +37,8 @@ regulator@2 {
 		gpio = <&gpio0 17 GPIO_ACTIVE_HIGH>;
 	};
 
-	regulator@3 {
+	regulator-hdd2power {
 		compatible = "regulator-fixed";
-		reg = <3>;
 		regulator-name = "hdd2power";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
@@ -53,9 +48,8 @@ regulator@3 {
 		gpio = <&gpio1 9 GPIO_ACTIVE_HIGH>;
 	};
 
-	regulator@4 {
+	regulator-hdd3power {
 		compatible = "regulator-fixed";
-		reg = <4>;
 		regulator-name = "hdd3power";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
@@ -65,9 +59,8 @@ regulator@4 {
 		gpio = <&gpio1 10 GPIO_ACTIVE_HIGH>;
 	};
 
-	regulator@5 {
+	regulator-hdd4power {
 		compatible = "regulator-fixed";
-		reg = <5>;
 		regulator-name = "hdd4power";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
@@ -84,65 +77,65 @@ g762_clk: g762-oscillator {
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
index 23e8e8b4597d..9312d472717d 100644
--- a/arch/arm/boot/dts/marvell/kirkwood-netxbig.dtsi
+++ b/arch/arm/boot/dts/marvell/kirkwood-netxbig.dtsi
@@ -83,24 +83,15 @@ gpio-poweroff {
 		gpios = <&gpio0 7 GPIO_ACTIVE_HIGH>;
 	};
 
-	regulators: regulators {
-		status = "okay";
-		compatible = "simple-bus";
-		#address-cells = <1>;
-		#size-cells = <0>;
-		pinctrl-names = "default";
-
-		regulator@1 {
-			compatible = "regulator-fixed";
-			reg = <1>;
-			regulator-name = "hdd0power";
-			regulator-min-microvolt = <5000000>;
-			regulator-max-microvolt = <5000000>;
-			enable-active-high;
-			regulator-always-on;
-			regulator-boot-on;
-			gpio = <&gpio0 16 GPIO_ACTIVE_HIGH>;
-		};
+	regulator-hdd0power {
+		compatible = "regulator-fixed";
+		regulator-name = "hdd0power";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		enable-active-high;
+		regulator-always-on;
+		regulator-boot-on;
+		gpio = <&gpio0 16 GPIO_ACTIVE_HIGH>;
 	};
 
 	netxbig_gpio_ext: netxbig-gpio-ext {
@@ -115,7 +106,7 @@ &gpio1 13 GPIO_ACTIVE_HIGH
 		enable-gpio = <&gpio0 29 GPIO_ACTIVE_HIGH>;
 	};
 
-	leds {
+	netxbig_leds: leds {
 		compatible = "lacie,netxbig-leds";
 
 		gpio-ext = <&netxbig_gpio_ext>;
-- 
2.53.0

