Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661121;
	b=wU67TxuDEMXOHgfR1twky6RpOu7TpcgVEmputCAlQgeItlUTKm+iGJSI2CgVePvB8zUT
	 KsR/jHOFIlKj2OmXt+3/NKvvP+jHZYpMczJOyYfKoiW4nvVXwc1Yoe3ASHSODPlySACnl
	 cqv5YXKIYif3uLA/x70cIvIsM+EhyJi3RUSehb2P/rIO3bluUSo88k2TsQUGLTSsAQQJt
	 SJUrPre6Nd5sBVstK7SEkXSU1Hav25kCckTcpQpx4jtYQoz0wbu8A4wavh/YJU0jFVeuE
	 K1jr0jX8NcNE3XByH7QcUydkP1k2hauxGhIR01smaoX9WbfZjVvnqvrlkCSiWF8A3kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=T/ZTuDOPM7S9IgDcgfPHi4n77q2jSOwpI0D0zWPTFEA=;
	b=s+hZnmyf9rSkAwNgT1APifIfoHRJHAcw5hBzFdiYX2IiSzGZCgzedfIOxtJ94b9QEwKh
	 bGsx5x4Ja7OnChGjcNC4fyCqx16BG1ikkxt1EkO90nfZ6ouJPNzst2JuqgCDDL/49c81o
	 X97x6VDUhP08iElAs5Jw2fkJvOdCNGB30e/EX0q9dR/vO15q7Z+WrrOR6pAyRSq6ayyOf
	 5yTr6mSg69ldB9eJMO8+cHBI0hFjshWvlo5Wo8Ny6/b6IKDLVsq2qa9B5JsqObz7us888
	 CRzLOkuMZUmNAtM4FrH58wgmBVf2np4d2G/UbLsAXsqQing5WjFqLAZ+nCkePEzRNPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=a76VjS5K;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A179606A69C;
	Wed, 30 Dec 2026 20:05:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A179606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=a76VjS5K
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 9D55FE8351A;
	Wed, 30 Dec 2026 21:05:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798661119;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=T/ZTuDOPM7S9IgDcgfPHi4n77q2jSOwpI0D0zWPTFEA=;
	b=a76VjS5KblpvDg5D1EovIEcAG8kqAyOFkL5QjpgwBQwJuIEadV3vj8DeaXgxuT8WCWzKu/
	yxFevaM7VZ9yW74jqzo4TEbaf7W2lNSrqWFEQq4LrS08o2gOl/TE1934XRWXbA8cNEIwoD
	ocBrETzduVuk//H4HkcCjlyIofqlUhEla8C+PqsuZ4n/tIVSNYoWvNpXXa49TibJXjdeB1
	1xqamZxjrr2eSnSA4+jz1Fvv4GuYNLk5TfQTIfEmrvcwnP5N5v9FP1vKI5reluVazvLj6q
	Q5szvcABX6dAdql4l23muaDC8aRO1NfPGMcD2FzLCAx7poEUTvRgse3A2uOBUg==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id dJGohwja9nsX; Wed, 30 Dec 2026 21:05:19 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Wed, 30 Dec 2026 21:05:19 +0100 (CET)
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
Subject: [RFC PATCH 1/3] dt-bindings: leds: Add LED_FUNCTION_POE
Date: Wed, 30 Dec 2026 21:05:07 +0100
Message-ID: <20261230200509.1903881-2-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230200509.1903881-1-github@szelinsky.de>
References: <20261230200509.1903881-1-github@szelinsky.de>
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

Ethernet switches often have one LED per port that shows whether the
port delivers power over Ethernet (PoE). Add a function for such LEDs,
so that device trees name them all the same way.

Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
---
 include/dt-bindings/leds/common.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/dt-bindings/leds/common.h b/include/dt-bindings/leds/common.h
index b7bafbaf7df3..be98e2227611 100644
--- a/include/dt-bindings/leds/common.h
+++ b/include/dt-bindings/leds/common.h
@@ -94,6 +94,7 @@
 #define LED_FUNCTION_MOBILE "mobile"
 #define LED_FUNCTION_MTD "mtd"
 #define LED_FUNCTION_PANIC "panic"
+#define LED_FUNCTION_POE "poe"
 #define LED_FUNCTION_PROGRAMMING "programming"
 #define LED_FUNCTION_RX "rx"
 #define LED_FUNCTION_SD "sd"
-- 
2.43.0

