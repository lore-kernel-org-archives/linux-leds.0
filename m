Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412217;
	b=Q28vBEQ7PTTkEItMgIdHXskkXm25gW94QOEGM9NKfKmNnkMJNeUMne4iVmH3Dgnk+MNS
	 YnG/1/glvF80LmQZhExLaFq8d2G/twAtBXdsNvnRu3x6cr5MYPW7/fJPIEzSgZ74ySPhJ
	 dN8uh2l6Uocx3/JmiWWcEMS6y9XNKFWI+YA3RMR7eeloFGLAcWz2QoFoJjOIG/6Q8GRqa
	 eC9DSvp0OFXJfcoViFRYAMLGKfvKOZuKyRElgULColgBq0nPPDIyRMnfZnE4MVq8R1Cwf
	 LVD+z9QIFrSZuwHN9yEP2E74zdIliRImgSvpVIrboUD+c5TVzrotugNs1TbTiOJTQNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=N+XDeJvJo+LjjKSir7WuZ1P2FtIN/yROoulT7t55GQg=;
	b=3SzR8/R8di5nb10adkWHKN27PoXofKjFuv8saPn3lXamPIEGyax5IYy4I7SKKFqZa2w/
	 +cgpwmhq7Ge9SSnp6LYdb5rzJNyye/xrY6H6i+jp7SMknXyn1Db712d7TvkC0xe8/sATn
	 twJ3mUTLpjznpVaBAQXEUne57vLEIEVwFd6YHgpon5Xztufc1JGtVgQmYCllG6xCDKG36
	 H1e02l2DgmtmIjE+iFhVdhqX019q5MJa55X7wVwZG3aX/lLDqjjPwdY6JwXxkfCQpFKQw
	 xYkTZIfYM251ACxjTsU8X/Ro6w7k825SSZV6Jz7HF3OP0bcJ+JGZzYHw0XUQ1FsrgcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=NQLsCi65;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C4BC606A6A8;
	Sun, 27 Dec 2026 22:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C4BC606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=NQLsCi65
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id DAD4FE836C9;
	Sun, 27 Dec 2026 23:56:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798412209;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=N+XDeJvJo+LjjKSir7WuZ1P2FtIN/yROoulT7t55GQg=;
	b=NQLsCi65PrAQiF9ZQexTaQpVw+ACEaabuxvn/pAqLPi8N4TH3bsWvYsB6AxDY4jlY3M/pj
	7UO0Nl5pw5AZiXPYM3wqSjLOGwIW+JYEQ+Ev5HVqC1KKM8rmzptEti8yFeQPzfqgvtDLA5
	4rAXI7nr0zgM2JoSC3pb/3Xv/OtXK5rcLutxAcNimNp6Z8erCKnuIS66NISdg0LsuRRAG6
	21+zVrZ8ZsMH9cUhD7pRX+BjWs1oDrIGwHmItJbgRX71ehAvGzv98dk081NPp3qQqyHybv
	Oso+PrxosxbPqJ92frVK75qKT4AfrTAYSCQ3AZ1JKSMzFMXZGbHygT67z6rslQ==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id ovMf-4tJF1Sn; Sun, 27 Dec 2026 23:56:49 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Sun, 27 Dec 2026 23:56:48 +0100 (CET)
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
Subject: [RFC PATCH net-next v8 3/4] dt-bindings: net: pse-pd: Allow a PI as LED trigger source
Date: Sun, 27 Dec 2026 23:56:23 +0100
Message-ID: <20261227225624.445682-4-github@szelinsky.de>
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

PoE switches often have one LED per port. Allow #trigger-source-cells
in a PSE PI node, so the LED of a port can point to its PI with
trigger-sources. The "pse" LED trigger then shows the state of that PI.

Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
---
 .../devicetree/bindings/net/pse-pd/pse-controller.yaml         | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/pse-pd/pse-controller.yaml b/Documentation/devicetree/bindings/net/pse-pd/pse-controller.yaml
index cd09560e0aea..147212b61fdd 100644
--- a/Documentation/devicetree/bindings/net/pse-pd/pse-controller.yaml
+++ b/Documentation/devicetree/bindings/net/pse-pd/pse-controller.yaml
@@ -62,6 +62,9 @@ properties:
           "#pse-cells":
             const: 0
 
+          "#trigger-source-cells":
+            const: 0
+
           pairset-names:
             $ref: /schemas/types.yaml#/definitions/string-array
             description:
-- 
2.43.0

