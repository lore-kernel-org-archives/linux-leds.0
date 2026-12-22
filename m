Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945945;
	b=qmEg1QBHokY0LonS40HKK11gzQpo31OzRTlvD88nFxZ7QbBy9jwZhFj7qqYEPCRDykrt
	 syULadRn+Z3H4AiMY5XaaXWHyXio3fc8m1PFCxM0dIaWux1lOj6sCsv9JWzrM8FBk0rcM
	 /1rgWJ5ypYWI6VcbE415ysbvOqH3AEdWO7QHzZA3tL+cp1XB0tPv2YHGkzWiVGJlUk2tw
	 S/J9HQKvBM3Z/C8wsVRXKSSc08cn/h4AN8RLPN7x1P9iS/ISkEbniLWfmL04UR3Q8W37J
	 SfvAqboog3w+3SnGEcoBejulc123aCvHlZfBbPydrhIFTD4ZS7BEmpkf+3caShGC+Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Jua+qmz62WOAN0XgatVWf5/flkiNka5f25XrZajvR/c=;
	b=oCvqcv+6cXyMr0ab3M6yDo0jFKnLrR+4TwirsfslknvP0OKCfkn9Iv8dGUm5IvzDAJ7D
	 haF46P1UIX8QQlggkSEPGPnYIJHqR04Oqb3zQkSXBku8D5MWjliMIv2jUe1gHInffb2/u
	 jjtLDsJaJOjsWnq4LTj0TeLYW4sikjHeK+H0oSOSLWunb5qd478IB8bStRz+scziPhrXx
	 ZEyf+bbOpC0GJSGghhK9sK3yQdglTfY6AeV6uU8wy+pjc7RULfwzFyESldDTOIAE62OFZ
	 uR2DWNOCGF67FL5huGpH2m2eheDqQbpJ+mrauXm+TeSwbc2j9giimrzKdtxNKieLhwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hpw9+c2v;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED4D606A336
	for <linux-leds@vger.kernel.org>; Tue, 22 Dec 2026 13:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BED4D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hpw9+c2v
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bbb040e424so390337a91.0
        for <linux-leds@vger.kernel.org>; Tue, 22 Dec 2026 05:25:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945944; x=1798550744; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jua+qmz62WOAN0XgatVWf5/flkiNka5f25XrZajvR/c=;
        b=hpw9+c2vjxy407+1pNtqxCGRoufmEZUQFfXkGgtbCE06tQkywimob8NWK+UoCFSype
         s/+tYFH06vW8coZruS8G2EogMdN9jK7PNF4+LmZFPxRyZloPQFZPqd02bxa62divL9Rn
         6YPuX3MB+CJJJxiO7Bk7JHCuQfyuq108H76+Mn8gOBlnrOCKnEWk8yLIyg8uJOGHVsTi
         rKpy/b6me/OKckG2quMj6Q52VifBjgIOc3Y43S3Z6H3Fmu5Kvi5+qyJcZPk7SakzyAIP
         n9JiT2rOYxq/6di86aHpY8I6TTAYg4yoCRBabhWNrcwbnbhzuYrrYLy14/aUpWyHRUBu
         4XXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945944; x=1798550744;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jua+qmz62WOAN0XgatVWf5/flkiNka5f25XrZajvR/c=;
        b=OdQP/dxq1u9Etvf6HXAwNnyvObEH0Pk4xeaMpt7MbegZQ9bj230v+JLvhzNVrbeLdg
         a7T/cBJrotMuXpSw3SQv9PhExM0lPcf4HEs7grvd/yU2adr2XX/tTXCnTQg2bLj5lrbS
         TP+e1R6XqgTf6QzQcqKVDkLtHEwsrr6iu+z5DPh/AxZsnCrvAKREjqSdTJedmlbN0Dgy
         lh2nyuCiFpJZ/DeNrhhzyWNs8nxbr1PC9OsWFJYxuVCV6Df6X+VG4Alldze/eCIoreP/
         CX1yeic1qZ/k5KUY3fV9CfCfc4MIwF0oJtBC2KCNejSSoX40SJBTURNL1aHyMr5kVj7e
         3nqw==
X-Gm-Message-State: AB4q+uH6Yg8YZSNhrR6OzLeMbYMoIWUCgBtM0Fu8AllHACfquCCwsUZC
	2OrOYyTPobTMMTSwrEWbahpoyL54kBTW52XsWkLBNbe6Wm99/YC8/BvW
X-Gm-Gg: AZFdTZdtABDpX8fykn4f2YjZjmEbELYZqoETZPrnQ0+dGBo8ebDgIpqTFSoTyPW3anz
	KrSQnrPkvkCPKV+trqsyo/OM5Dnd4LPS6/KcRBYkzfLPPrSCaMsu3Tx6E704HHl00t4Iloyx/dr
	gXFnZ5pL3qFRBPrwFEh0mEVukFag9brz+VvTtgRkkod0N93Jc7aaHBCbbhEnA5Zmq5HlUvG0lju
	aq0nu8rylvoGFYBNQh7x8pUuz+8Owp2J4B4Aj7/nqrjiYpPPEu5t4X+7goitfuG/ZMN72hSzL++
	vMydVKA9pvkzuUONLLswIP649OuP/1SnUsRNP2OBD+XS0JbBh04Z5OBNGCJAWM0aXQOBtmOiaYD
	nyZ/ki7tNG0JySJGtY7xtkd4nlb5brtgkxwPmu+l5u5qQZSrXd+vS0hx1C6FKyRZV6VUUkBlZjG
	/PcukKoc/Dh2Zhl+bUy99Hc82w2udlUm2qDCrGu8fHlcacje3U/BIQZqpxVQJkVRs1ivkqWx4hl
	XMzEcVDFZtacCzA5Kv/dVdA888VibK8n4osfU3YpUkBZohKiWQz9yVXyNIUJoFSK4e/X3GA3Jfq
	lBI9BLdAyIymHl2dFXiYaF3WlHeNjxYtdBBSTYqyA+XAbBJG29bdTBBa4V3Yp7uWJyQ8wAbCYYN
	YbGzGujN0lg7//xMZdfPzQ+iIHk3ueWYFJDxqtEyFGUytYBfhcUtiPXbmFSNYSCx57B8QWmoX8N
	Ip
X-Received: by 2002:a17:90b:1a8b:b0:3bb:a838:3e3c with SMTP id 98e67ed59e1d1-3bbbae4f788mr1982337a91.0.1797945944073;
        Tue, 22 Dec 2026 05:25:44 -0800 (PST)
Received: from arch.localdomain (ec2-18-166-215-70.ap-east-1.compute.amazonaws.com. [18.166.215.70])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm9091501a91.3.2026.12.22.05.25.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:25:43 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v2 2/2] dt-bindings: leds: issi,is31fl32xx: add support for is31fl3236a
Date: Tue, 22 Dec 2026 21:25:06 +0800
Message-ID: <20261222132506.337248-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222132506.337248-1-jerrysteve1101@gmail.com>
References: <20261222132506.337248-1-jerrysteve1101@gmail.com>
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

Add the compatible string and datasheet link for the IS31FL3236A, along
with the optional issi,22khz-pwm property for setting the output PWM
frequency to 22kHz instead of the default 3kHz. The property is supported
only by the IS31FL3236A.

The driver already supports the chip and the property since commit
758e743362cd ("leds: leds-is31fl32xx: Add support for is31fl3236a").

Co-developed-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/leds/issi,is31fl32xx.yaml        | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml b/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
index 79b3f73c84e1..e02c284af7dc 100644
--- a/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
+++ b/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
@@ -24,6 +24,7 @@ description: |
     https://www.lumissil.com/assets/pdf/core/IS31FL3218_DS.pdf
     https://www.lumissil.com/assets/pdf/core/IS31FL3235_DS.pdf
     https://www.lumissil.com/assets/pdf/core/IS31FL3236_DS.pdf
+    https://www.lumissil.com/assets/pdf/core/IS31FL3236A_DS.pdf
     https://www.lumissil.com/assets/pdf/core/IS31FL3293_DS.pdf
 
 properties:
@@ -34,6 +35,7 @@ properties:
       - issi,is31fl3218
       - issi,is31fl3235
       - issi,is31fl3236
+      - issi,is31fl3236a
       - issi,is31fl3293
       - si-en,sn3216
       - si-en,sn3218
@@ -41,6 +43,12 @@ properties:
   reg:
     maxItems: 1
 
+  issi,22khz-pwm:
+    type: boolean
+    description:
+      When present, the chip's PWM will operate at ~22kHz as opposed
+      to ~3kHz to move the operating frequency out of the audible range.
+
   "#address-cells":
     const: 1
 
@@ -64,6 +72,17 @@ patternProperties:
       - reg
 
 allOf:
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              enum:
+                - issi,is31fl3236a
+    then:
+      properties:
+        issi,22khz-pwm: false
+
   - if:
       properties:
         compatible:
-- 
2.56.1

