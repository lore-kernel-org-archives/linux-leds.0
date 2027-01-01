Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823624;
	b=PhNSGkswvxK9hp6t+NI7lQFZBPlWsXIX1BNjsf8y/7pJ/trNiESY3uPIaVUF6z9w8L01
	 Kw0W/4MYrknRzGTg1ZL6bp8ktVtksNbNTLtllmjgZJhxWAMZVL+fUTZOlFx90wrgNpHHz
	 BfZd7Okfkamz6LpAoT3rX+fAs9EEn7fQUWhL+jfRcTf0gH73Cbrxk+tyqW9CmhXMitJFq
	 F58i5DHIDQcOFM95YkYVsaEa+YjjB+85BWvu7NVb+pkKUTAJygilvGg2iHFdjewInjcw4
	 D4CG//AP7juiHuTlyUEXSJ/7y0Nv3PuooIrub4wAfCoiculIb3RwJ5d/ErcjVNSgWyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:From:To:Cc:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sZk4AFx2UOH1nSr733yvGIA7BUjWGi1MP1Rxq6pLkYs=;
	b=5M0O99P5wVZhb20o00RknEg0EuO4HFygQfjXifgx+wiyXV3tiOc5RAN6Kg5KFzK/ecw6
	 Kt1u+LqVcWYUIYdv6TeuOlpvIdypRF4j42vvj/AtVn6HXJOvQqgI4As2XOwRmspcQLfgk
	 sxS9wdpI3i+O3mX9Vj3u56X44comBsWQDyLM10sdhIacWaESsE5+G+2jTE9pWLrXrzFhS
	 G8RURnw8/xkxw/m1sxPlDpu+/cRohOLzWvWlQslJrCWeygPXEuGR9AKXpgOqX0i4lmvVf
	 2hzDl0W0QWUFvRzsG4dddKl+4ESDoqo9twFtKtWxrFsudmA3+7GywXsUMxrewP/B2PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kCFdn39J;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A8F606A31F
	for <linux-leds@vger.kernel.org>; Fri,  1 Jan 2027 17:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86A8F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kCFdn39J
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-952c36154ceso851669485a.0
        for <linux-leds@vger.kernel.org>; Fri, 01 Jan 2027 09:13:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798823623; x=1799428423; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject:date:cc
         :to:from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sZk4AFx2UOH1nSr733yvGIA7BUjWGi1MP1Rxq6pLkYs=;
        b=kCFdn39JqZA5HDTjf9Q2CM0pek6dbCaxxtoQv0Lb6ZZcsAi3s7iCYhwRbyQF2TaE6G
         iB6ZQL8Yd3KOxS0xlX6c6WJSNr3kCFl8Ip4gJwDT9iG8ef8igoPXMj8UWO6Dek2zqmFs
         9JPXZAapzeMU/YdWpGotIDzkH7/jt8QE3K4HTl7SZ4DPMyfD5fGM1hHSXSxOa3MGyW8T
         RURy58ut0A+WvRqdoADV5/E49F8C+d2B2rcXQP7ef9staUwCHnefTG4TbrbkSZ9WLz4+
         i4WApwS69qwovwuLFmriXyomS9ou4yJIPWRZp0u6XqxaQIs45j/zEH9bjAJuutupvjbS
         jd7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798823623; x=1799428423;
        h=content-transfer-encoding:content-type:mime-version:subject:date:cc
         :to:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sZk4AFx2UOH1nSr733yvGIA7BUjWGi1MP1Rxq6pLkYs=;
        b=0Rr9JxB5XdfxsT1Xyh+kgp3k7gW0lBxw/EhIB7OphCeglqKPDybSrOfm5A82n6NBHO
         OG7D/zKdGi+TXm1tTXQpohavjsIJu9QFfPktHBNd5NSkuE26TOuYQrxJ+3OMLmT6RBT0
         zFLF6xzlI6f3qAlcFMxojTLdu682oFOavCbk+tRsnOSNUuk3kGu4yknVFzYed8Tgh0Wg
         yxG3P73PssxfGdAt+r+X6VDD3XylbdZL/6LbeNPHbht9VPJL2MsMVmXbvhFSDARtn8gt
         MSJoX8awcEaJ7sij8BHt3dTd+ygNugIIuX1VTi2XohWsmatlvjYjQ2B6/ZC/i+dmMaCj
         azsg==
X-Forwarded-Encrypted: i=1; AL+hErEpBGR8p6papbAsWedp+kQWMLBG+HUZ5D62lWxA+kljGn5Qaw8ZvMcEwX5a6QzGPXkcWE+yDkVQkIRe@vger.kernel.org
X-Gm-Message-State: AB4q+uGZINvcjwQm57N7T2j4XuP4YXcgVWTCCsRnM5rnOvWKVeW4qhHJ
	Av9H/YDnZrFl++pw1pBXa2szJc9WwRg6rODKnw3JV+W+l9aA0KXc0/Bn
X-Gm-Gg: AZFdTZfWjy6AjlAphuZ2eXkTurLfgAvApDB+4OwzrsUqUIPBkUQ6p6M0yKsbEu3RNJQ
	EWHdXr1wJc+JlAKz2vy5qNOOyAdoCCOOYbBZq/oDifZTE2R8ZJjMImrKfz1b0Opepics0wMO6hJ
	1FMaDBBnDiDD/XOBExtWGeX37jt3GAnDNL36pOFqzNn95xyrWe1f2kAIKC5mZ5Hbh/1KA1mVFDq
	RP7wKcPJHLonElpTpRRvquQdBrnITs3M9eivu0/B9O+Id1Rw837iB9WUb4LTWZwToj9J1+w0yfK
	muopZ+CYfdzafbkguN9m2W5mhhbyprSvanxXPauJkX7PfkP4/Jo1EgRAIFISsZ2JToIxjhCrH1D
	0v8QkLfqLWDQ+zJp2PCe32er2Ni/jPUYKw3SoF0GfJG0Aru3k9HWZ5oPSdSQH7ZB3ENwasMIiLs
	BUtp1NaXJqJBaJf1KQ5PWmGg1v6wr6seX2RwXE9TPdvZWARXADNIs/ZEMCcLaxnXn81JfnOerOj
	uNEcTvFAQB7+ZLhJTWxo3pHrbq0edyztSdR32+ap/RLXF9TmGIuHgbWOJS+fLOC+jObH0SgDlAB
	+HZHBqlnsOgro4QDPshLPYUZ2H/L3XDu66E0kuYoNUWp8jAhhTt184A=
X-Received: by 2002:a05:620a:a7dc:10b0:95b:d226:2acc with SMTP id af79cd13be357-95bd2262b99mr2899110585a.13.1798823622622;
        Fri, 01 Jan 2027 09:13:42 -0800 (PST)
Received: from localhost ([2607:fea8:101f:bc00:53d5:10f7:36c5:3f3])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350376sm3015286385a.3.2027.01.01.09.13.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:13:42 -0800 (PST)
Message-ID: <78e28421f5739e623438884bf1df8311.leonardobrs285@gmail.com>
From: Leonardo Brstilo <leonardobrs285@gmail.com>
To: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com, pavel@kernel.org, griffin@kroah.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, deller@gmx.de
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-fbdev@vger.kernel.org, andersson@kernel.org, quic_kgunda@quicinc.com
Date: Fri, 1 Jan 2027 16:58:22 +0000
Subject: [PATCH v2 1/2] dt-bindings: backlight: qcom-wled: add PM7325B compatible
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

The PM7325B/PM8350B PMIC integrates a WLED backlight controller that
shares the WLED5 programming interface of the PM8150L (same register
layout, 15-bit brightness). Document the new qcom,pm7325b-wled
compatible and group it with qcom,pm8150l-wled in the WLED5 brightness
constraint block so dtbs_check applies the 0..32767 limits.

The compatible is intentionally not made a fallback of qcom,pm8150l-wled
even though the programming interface is shared: the WLED block sits at
a different offset within the PMIC peripheral space (control/sink bases
0xfb00/0xfc00 versus 0xd800/0xd900 for PM8150L) and uses a different
interrupt, so a device node describing the PM7325B block cannot be
correctly matched and operated by the qcom,pm8150l-wled compatible
alone. Per Documentation/devicetree/bindings/writing-bindings.rst, a
fallback compatible should not be added when software cannot use it to
match and bind to a device and still operate correctly.

Used by the Motorola Edge 2021 (berlna) panel backlight.

Signed-off-by: Leonardo Brstilo <leonardobrs285@gmail.com>
---
 Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml b/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml
index bca00b774bb0..18110766e292 100644
--- a/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml
+++ b/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml
@@ -25,6 +25,7 @@ properties:
       - qcom,pm660l-wled
       - qcom,pm6150l-wled
       - qcom,pm8150l-wled
+      - qcom,pm7325b-wled
 
   reg:
     minItems: 1
@@ -217,6 +218,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,pm7325b-wled
               - qcom,pm8150l-wled
 
     then:
--
v2: split the DT binding change into a separate patch ahead of the driver
change, per Documentation/devicetree/bindings/submitting-patches.rst.
Commit message now explains why qcom,pm7325b-wled is not a fallback of
qcom,pm8150l-wled (different peripheral offsets and interrupt).
v1: https://lore.kernel.org/linux-leds/c8633a6e18596f5bfa1f2e83e42a4539.leonardobrs285@gmail.com/

base-commit: 4282ca8931bba4e3ad7c7ff52be8daca1482aa15
-- 
2.47.3

