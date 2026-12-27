Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412216;
	b=NIW54vj7befEPtMqMojfyDYRGt3asTspDCfa+5THEcOs25SJJSIWMOEOGmpzY+Pba00x
	 YWHCQgT1eSuD+ZAEnasY+4/Q2zuVr/kE96I5AAo1dLnAdVeW3shbioGCHVHa5C29x7DLC
	 nX8lP1/ysoU7WvcsPOl2nDN6zLZoa6RCFnv4I5NulJRFo9UCVceSNuOv7EmiXP1czknm0
	 E2S+yAiUrNG2Vo+tKYyXebYx/iLGUCX3AbsrccMc69Bg+lYRIaM2VGg3EAycnXwrzrcLV
	 YmPk7e+xjPrrkSuawq9/sPXQDGwIYc8sAKmxXXWk+3ueSerG0pNRMowE+3K+YbmYjfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=BKjD1ZfcLtHYuisHZBwPDaUrKbICXxEFURDcFfizvoQ=;
	b=5Cj6VTTio1qQbpw/+/ZuxTLU1xYphx9SeM5N0KwideYi3RNniakyayajtk+szvi3T/xS
	 OmwiGnZPJbWQFDV9dj2iBtupXTq3Gxj7MpDSzu/4wi7JCGkyCoi96cCawHRHW3xjG06bl
	 l7RG6mFQ9V+AR+eFp7mKN5aiGJwzXv+nyUzCoxtQsxQi5WuHoxEdnov4B0If+DSRIaBc8
	 O7df/s76LBeRzA0tAhNXe5gkRvC6TqKsmM8JoxOZG74xNoeF9bCPjMDmzppF2mqWIk9xJ
	 iKFYCH5qfk+rUnueWYhzTXsp4rcJbYlAqZKiYopGvpKOtq5z0ozLb9+2atEjnWbNSzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=QU2oC4JQ;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B78C5606A682;
	Sun, 27 Dec 2026 22:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B78C5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=QU2oC4JQ
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 7F449E836C8;
	Sun, 27 Dec 2026 23:56:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798412208;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BKjD1ZfcLtHYuisHZBwPDaUrKbICXxEFURDcFfizvoQ=;
	b=QU2oC4JQEIgWKpbZ9UnFlMqla1EuirxTTEnqBHl3jwVzXtHEma9MTDth4VCcSXuk5sd/el
	nErFD8ikIBW7TdfyEN2tiH8pfVmkDlpHGu5UfkQDjQqF9KdWGu6UarBmpEmmocEsqTYjwz
	+aneKxK1tEtGduo5dvPEO3lsBmAEZ4gbR0gkROts3ABZo+wKPfqn9EjGA1rcDljE2Be6wG
	qV8ugeNjjxjFRFx23GeZnObaCX7SJ6cOLwaLISqy8i0LvbtOtKEK1/Tec68qzGo2UvrRki
	LUvN5H8D+5Ug1axyN0uxZfRDP6tESJjwFdIY4DnGq8L1FKxrZozZ+TfNZytwmA==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id nWIKtvQFYCq7; Sun, 27 Dec 2026 23:56:48 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Sun, 27 Dec 2026 23:56:47 +0100 (CET)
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
Subject: [RFC PATCH net-next v8 2/4] dt-bindings: leds: Document the "pse" trigger
Date: Sun, 27 Dec 2026 23:56:22 +0100
Message-ID: <20261227225624.445682-3-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227225624.445682-1-github@szelinsky.de>
References: <20261227225624.445682-1-github@szelinsky.de>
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

The "pse" trigger shows the state of a PoE port (a PSE PI) on an LED.
A board names the PI with trigger-sources, like for the "gpio" and
"usbport" triggers. Document it so these device trees pass validation.

Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
---
 Documentation/devicetree/bindings/leds/common.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/leds/common.yaml b/Documentation/devicetree/bindings/leds/common.yaml
index 2502e6f221f8..f39a0526b173 100644
--- a/Documentation/devicetree/bindings/leds/common.yaml
+++ b/Documentation/devicetree/bindings/leds/common.yaml
@@ -130,6 +130,9 @@ properties:
             # No trigger assigned to the LED. This is the default mode
             # if trigger is absent
           - none
+            # LED indicates the state of a PSE PI referenced by
+            # trigger-sources
+          - pse
             # LED indicates remote control feedback
           - rc-feedback
             # LED indicates camera torch state
-- 
2.43.0

