Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431891;
	b=ww+XSHOaSC+wmEHOyPl6RQ4AiJIIE1b+WrdZMzsjH5t8IEfl0gnPnXRfFYXaPU3aZI0P
	 YlcAS8CVMAxj4YuTLhZRbP45tK2NeiBQVwh93+JBAg1gag6eKldgZqWVlB2c/fbFBWRSe
	 O+8a6CnEoVFypldqfzJJgizbTXt0fvYfjaDxlNt7hNl9ct+sCWCadRZAR9EXSvAP1L5dc
	 RzGnP9vnCjN/2yyRuoPK3f7YrRgzNsiDnYH300P3fRYf6rRMsEQkPi4TI9dVt3tfBCqfB
	 5KZPai+c5wpTSHsi26YfFH3ofpkNm1TZ2HHysSGnIBpycP2vcD/UQtqTKxrErH//4TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0buDACAwFKs1enLXmCk6BOLtqHzil033Ys3VHq/xbU0=;
	b=PBzkcKYArsp1q5qf3uhCXj/0x0kYOt4bFOvY7afs6uWVqHY8se6l2TXfygbmx2JO50XF
	 k80SfHNLK7uYtoWZuCM1BAE93XXU+0m6f6xpWliVp/6E98uzT0u+p9fa5xUtH3EdIxm+Z
	 /8PwtY2pLZKRFwaR82OHWhsZsu0vvSTMDMmwSGS2nD28WFYhw8SG1cXkv/+RD5saRiXrW
	 sPb55J9DvBEKJCzVTv42nJ4zhwgR5Y/B4kXJvLLZcslLqRJZaldI9vG6kyxsazgnwkz6f
	 +XKyooTnuT+v1JM4bFGZZXMH8OXVYM848+hCirfLP3KO08QsevKxiwi0ydIpkDRtNpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bRPsJPuD;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA6F7606A330
	for <linux-leds@vger.kernel.org>; Sat,  5 Dec 2026 00:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA6F7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bRPsJPuD
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so11441525e9.0
        for <linux-leds@vger.kernel.org>; Fri, 04 Dec 2026 16:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796431889; x=1797036689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0buDACAwFKs1enLXmCk6BOLtqHzil033Ys3VHq/xbU0=;
        b=bRPsJPuDy5jVTFJjMp+KNTUsVq5SNe40TTi8e+NOukaRAHGrc/iKW+odskH6Tu27ZB
         6kw6aqY5G3zaZkC4Sd57SIqjN5SQoQWp1MUxtPwWRCGct1W+/4gpnrRBx5b5V64m1RtW
         RQdOZrvS5ipjHBmhHZxqXUvuhOekg/1LA7V94A9VU43vnQ7u2Gu7yXs2xvo1wzuAnAf7
         43ibSe0YIeRaQ563CXNXHw6244BGG+nKXmtQRvQvGAIvzJ4TkvTlOFiINCrZdYpsybjo
         ZOpSId5mqslfGB3zINiMPOazczrASp4yVh2rTD5MYe2n1VD65VxNXALdMg3//4nSuHgA
         ZBQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431889; x=1797036689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0buDACAwFKs1enLXmCk6BOLtqHzil033Ys3VHq/xbU0=;
        b=J8BRpGACOJaW1p4gJHCv8g+FCgbNTm8sMSITbUh0/oHrpCdEqcL2zjl+58c/72da6l
         7EYitAV9dmBA/K5DomPbBU5Ag3WL7Dexyc8AJsMd/MvLvN8tW6ebQJq46qzWUyGNIylf
         dyG2TF8SFsgqvEg344ui9NLORHZNqEIlU5nzB1gHHYPD8dsvB4HC1C32EembrLN6xMQh
         qz7oWfkMJ5OvfGyM02wHKAbH3sHCK8SHSTg6KRRnB86mMb+b0Lk72U1NuxCsleNkL06x
         FyMRkpiAA0aPVK183EAVgr7agimb47a4Yu++i/QbSye2pXvE/aV7WPptqgX735jSR27H
         ViVg==
X-Forwarded-Encrypted: i=1; AL+hErE+5lxtU9UQZLJDLvSu5HefVTkspKpGstBPgL1aIv/Mtej/1+WXw/3ONThzMN2MgbAFUbBL6f5n29x0@vger.kernel.org
X-Gm-Message-State: APuU4Z80/v3TtrBVb/TIk77t4aggFkofX0kJN07M6MryAoOAimpejDMq
	djx3smKHq04RNdUY/nHpTlFI/HPOyXg7GognW3vShtRY8+oRogcv9t9Y
X-Gm-Gg: AZFdTZdjWoB+RZY7/ORtPghesbx2lnyIVztV3Dzu77miBUJvShKgnXrvJXcCJ/Aydx/
	+/wvpSJhOAf/dCFxakscpCD4cYkeWpEVUcfkNjzCj3+t/smkjsauO1DFBRqc9ZSR5rgwrmNOTES
	gHw4LaqeGJQYpird3QaScEXwRRCpyG+t3SEbXAFhwZ3r30+d4v0vPogz+W32sfeaJlLVAkU4DDu
	/rYQnf6Ko+qTOrkJeWd9YN6M0ym2w78b3rn1DVhViiZT4sZ9ixdyOleQNORzsudP5nY5RBcbPxi
	6R14dcgUwdLd/BRfpgvlnfWxAyIQFnEXBCpbvdY2/2y6mDm9FAeST4fEILRM0IGFzqF3Obu0lOQ
	PZzE9dsb1ZIfNbUHDJjAkfkhYJqFa3IVimYm72GWOTNJdRnnpYLFS4nDr92XxmBX/bBSgAXsRnT
	/cLm2ydKqLS/nY5Jsjm1nFoejWnhOdgBpBp4CIeIZ/dGa46o/Rt1opAm2G/vjLmOMW5Tou84BcB
	3/wgpHdfqxo8Sr1DRdkOX5/Q50WPXIuwHsdIul7CtgoRmNB+vNVey0i62S6z5MFwyNhb6KkkcAd
	A0PFL44mJar6Y+bsuPKHj13rxt/c5bAE4SLhHjYbpAJ1u0Ok8Ip4O7kiTOQGTIPNvEav9egc3EX
	5zJB9uMEBry42375aibPzyAwRPbp/5GyCRr28UsM0U4bAoy0e1N16HaurDxDfLLLmNTuJFvCKjP
	vZyOk=
X-Received: by 2002:a05:600c:4714:b0:4bb:d8fc:22f9 with SMTP id 5b1f17b1804b1-4bbeb877146mr68792755e9.8.1796431889328;
        Fri, 04 Dec 2026 16:51:29 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::100a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm8901839f8f.41.2026.12.04.16.51.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:51:28 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com
Cc: pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	andreas@kemnade.info,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luka Panio <lukapanio@gmail.com>
Subject: [PATCH v2 1/6] dt-bindings: leds: backlight: aw99706: Use standard led-max-microamp
Date: Sat,  5 Dec 2026 01:51:13 +0100
Message-ID: <20261205005118.884885-2-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205005118.884885-1-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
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

Replace awinic,iled-max-microamp with generic led-max-microamp.
awinic,iled-max-microamp is kep as deprecated for existing device trees.

Signed-off-by: Luka Panio <lukapanio@gmail.com>
---
 .../bindings/leds/backlight/awinic,aw99706.yaml        | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml
index 60eae50ff742..0690e0e0de65 100644
--- a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml
+++ b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml
@@ -45,12 +45,20 @@ properties:
     enum: [ 1500000, 2000000, 2500000, 3000000 ]
     default: 3000000
 
+  led-max-microamp:
+    description: Maximum LED current setting in uA.
+    minimum: 5000
+    maximum: 50000
+    multipleOf: 500
+    default: 20000
+
   awinic,iled-max-microamp:
     description: Maximum LED current setting in uA.
     minimum: 5000
     maximum: 50000
     multipleOf: 500
     default: 20000
+    deprecated: true
 
   awinic,uvlo-thres-microvolt:
     description: UVLO(Under Voltage Lock Out) in uV.
@@ -93,7 +101,7 @@ examples:
             awinic,sw-freq-hz = <750000>;
             awinic,sw-ilmt-microamp = <3000000>;
             awinic,uvlo-thres-microvolt = <2200000>;
-            awinic,iled-max-microamp = <20000>;
+            led-max-microamp = <20000>;
             awinic,ramp-ctl = <2>;
         };
     };
-- 
2.55.0

