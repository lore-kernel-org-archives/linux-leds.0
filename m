Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898548;
	b=sZSzE/98Qp6EUZgsUd5+G/C+V6yVbFAwrCDYB12sUxq/ODaDq742X3sPj6k/K3BPlE+3
	 RPTcy27NA1/9FwyZ98HVpDCJ+ja7chzauuLf4q55dta3CTydkDCCIiju2oOuqRsEerhFB
	 JI/vKVEOccEKoY6XZBzeugLv4LMxJgSGwzTaZrUUaVJu1R0QSDd1FqWO06B3H9VQyXnfO
	 u+ZMpX7X34Dc7rzie0SGAYgU15up6nHBCfd4ub1AgCLtTCfxYE3busanQivAuScIW1+px
	 9iw0P/GJAUYbvsx1WkmvpZvIMdf7nJEvm1dRsULJjtThJR45E0d+41aTbOoiNNUejSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KPtYJ693Lm6n5A5jr0bXYAuVI2U7EWBuGKgLx1vl7Z0=;
	b=UglV2RXLUd+bEWNoNPBfbh4eaTOYhNNN/ufC4oyuACNV1b3bQcUXs0n6NM9UqEXTI6vb
	 K9/RHaIQ9IMJICIVAwiZD5k72IpsN+fyG8TMGw4AEs7C7UQqg/TjjN0l61utYD/p+OlCy
	 23X6DdBYqj7Gysp+0Rgv6/awszULNDpIj3kCmIWq0g/HIqfak3IZ195x00H3fdJNn0LuX
	 x6J7lxqvmFDyQS7QbktQhbvVqa7eYqBD/FnTaeqjluqXht6GWsc3VEPnCmj14v7XimsRv
	 wLEKT4TZ1/W2sXOGfwRO+F6Q1IIMh4yNWZlr2dgE96kpdibbldD0tGWuZzzZUzMSH6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HflrHl4c;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB1F606A683
	for <linux-leds@vger.kernel.org>; Sat,  2 Jan 2027 14:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAB1F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HflrHl4c
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso17902748eec.0
        for <linux-leds@vger.kernel.org>; Sat, 02 Jan 2027 06:02:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898547; x=1799503347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KPtYJ693Lm6n5A5jr0bXYAuVI2U7EWBuGKgLx1vl7Z0=;
        b=HflrHl4cqegKW6U+rgA8xwQhrkWdjbIfQ6et9BRd6cE8p79fyWTaBsSVoFCIx+ceiE
         93AM8kRqE6vwaMepf1B+43AHIBa/hruQg6Af6YeJpTG9jQY4XhLAvUdPjeZWmRnZTehN
         I3v/+HDtMEw5dY2TPosw+ZsKywKzWMXzs507YvqDktWg+lttjYaUQpuf/ZcwZIV+XIrm
         A+ikwWS5segaKMXRrGvnLlCSr/X+IXgHOd6Mhn5kD9xtfgcrVxYcoJRasoj4JUneN2WW
         8lj3HxM4CK8nbVUJ4npz+MuDYcaPd9B7kE5pWLClu++1Z0VeYYpeUr5bafNH+f5Hj//p
         wbCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898547; x=1799503347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KPtYJ693Lm6n5A5jr0bXYAuVI2U7EWBuGKgLx1vl7Z0=;
        b=xUHgesJcM54LsvrFWEq84c9HWOkM9TgbbWb15328CXFgrr9vVRRcf3phYuITjhIYhC
         m+qW+z86hibkCM+UBptK/YwjX+TTfKvqPxZYXnNaOZkxSrtBjkNhqActh+BBeTO6anHF
         ey6KFyn1xZjKpQsV33KxMky+NihImQeGaIZUhRgEPAFugxXC7b03cPoY5Hw8DzKl6Zyx
         T9VE9CyRi5fWxl7OIHQdE0vzFChj6t7WrDKuklt0OWdz6IQ+mGf1bnOg8JbANMW/JXkF
         J31PSS0Tgm1J2WlOOG2FrkD0+wtrAyz4pBBKMpty7IRObLP4CMLmTXykb+zV99uMd8ym
         uMAQ==
X-Forwarded-Encrypted: i=1; AL+hErHONIejERwI8NXGikTrw224WfHTDGezSWG/79LEfAQeqpV8n4sjldpBV/siXeYMhlhdBF7k2jTAzPV2@vger.kernel.org
X-Gm-Message-State: AB4q+uHfG4WSNGgspUiCoxwTcetSAbyA8yInaE6S2IVD2sWaj37wjHuq
	RLgJc7E15GXPXET8vwnCzJ3q0X8CxUYgowxUfTdmvXjlzIcn9AugGuUz
X-Gm-Gg: AZFdTZeAWOLvOzwhcpY02vxjNlhROCuP7frg0CGzFDSksQmYNjbIhPr2oYWPn0O3l01
	R94bNlKUgYU9phAdIE/xvv5HnMkRGvtHAx/nqGaBuqDuOT1cZ+k5E5ks5IbATJFvpTd81hMfl2m
	afD6gIz4I1wN/uAY6NLTM7M63jMNOkE77BfVNa76IMhiQQXvvPHpY2DTzSXh9DH7XtE+nY2t89O
	mLqO8FHOZJv3gXsnOA0WwxtdiF52lS7xEyUUrai9z6qwDa6i0WtYT0EnbXeeep/CjvdUMcerdFN
	q85xmKIdArRRtc0NbwKQ93Z3bl5knyyFmL9p1P7Y8guAsOk1vmDL3V31tE3VsSiiL+Tfp4DMBJN
	aGIGW09TN8sQVGHkXwH2GQk6otO0m2OgkLElI1M9nkI+eJ8zFgUnxA7QJzyYfvJHbVj8wrKTdVo
	Td3pl9PisBN1tKaQXBC4bJQB6oDij/1wG067SiKUIcmMR5fRSoeZ0ztxIvbBiXWlN9T8QLJ5Cx6
	3VLhmiAYnHj9Cq+3xhxMKYBYLHEW0j4lLy10wZImlAslz+RIsFoEPAJ4HPPamoxWKI8Yb7aiy/S
	nPLVocTH0S6b5v9U6SzUjJ+eu2sEj9362y8Bn327AZzVNtoCFRktVomk8VGhgJID6/eHXcBFfJz
	bodVDoedNwIVM6WA9
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61a with SMTP id 5a478bee46e88-38b180cde8fmr52341371eec.4.1798898546853;
        Sat, 02 Jan 2027 06:02:26 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm93678492eec.23.2027.01.02.06.02.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:02:26 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Chuanhong Guo <gch981213@gmail.com>,
	Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Nam Tran <trannamatk@gmail.com>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 1/4] dt-bindings: vendor-prefixes: add an entry for WorldSemi
Date: Sat,  2 Jan 2027 19:32:10 +0530
Message-ID: <20270102140204.ac2bee5a9f9f5f2a@lapis-mainline>
In-Reply-To: <20270102140204.027e74fabc082e1e@lapis-mainline>
References: <20270102140204.027e74fabc082e1e@lapis-mainline>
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

From: Chuanhong Guo <gch981213@gmail.com>

Add vendor prefix for WorldSemi that makes WS2812B
individually-addressable RGB LEDs.

Signed-off-by: Chuanhong Guo <gch981213@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
Link: https://lore.kernel.org/r/20221212045558.69602-2-gch981213@gmail.com
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2ade9..07a1fb35e1b4 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1969,6 +1969,8 @@ patternProperties:
     description: Wobo
   "^wolfvision,.*":
     description: WolfVision GmbH
+  "^worldsemi,.*":
+    description: WorldSemi Co., Limited
   "^x-powers,.*":
     description: X-Powers
   "^xen,.*":
-- 
2.98.0

