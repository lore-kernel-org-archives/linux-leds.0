Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674201;
	b=eGjfD79lhIuNbjLibBSBv7GgceDsdJAHiVT1QKpaN0YCJz6xFsbZhTxPxof4fooSUAim
	 cc+fdsD6mvlNtXkpSGLuOJ9f07Wq798cu1/cp+Eou576B7zCpYPn3a1JBZshrZPfPjLWh
	 O1vC0enwlHuuxwYCPBWcuALZjrSE6Q1ayE76LpPQDR8TX/K/iwc1ohArjNWhH/29KhfOV
	 u/bTyPrZWUjfqN+QqkO+Pr7lsYL2G/MMjLZys/B4Sd8/7M2xs6pQRmq46zcuoOHMuJyCK
	 3lwqO/KNpVlF+8+V2gHTzvqgyDZrjad4JKonX/1HzmAYPXnzXXDXicFMxKHZRzw/s7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YPWB/dLhfQBR2mdb0mK4z+K0+2/lCTUmakc7p39cE6Y=;
	b=fTz2e2Auh7o/19qW/EjuDSrmeogsGMy7nCAiBKrleSWpuRX+GjqHdopkIGfolH88JPXj
	 wki8ePrm+g6rASspcvLtq5xQhoS0cE5oazqQQ8E0UHCkvY15OU0zJ40noHrrdNvd9q9u3
	 bizV3YM7gx+APYZ4FYLe84weChVpUysMDW1B7holKG3p3+AaYrIN3kE6plChaLufXNQRv
	 yh2ugObd+lYWpiF+295iN5RARHxSNtj/qZ/2jWV+HqIc1RqIEp34nTs1XuYUypKnBiVEQ
	 206ylPtytoRWRFApgxxobdS+cNDL/CarFS/zSj7n5rqkjqRS+ommpEIzt6XiBhZzAAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cKwsgPU3;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB83D606A336
	for <linux-leds@vger.kernel.org>; Sat, 19 Dec 2026 09:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB83D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cKwsgPU3
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f5298ef30cso24498905ad.1
        for <linux-leds@vger.kernel.org>; Sat, 19 Dec 2026 01:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797674200; x=1798279000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YPWB/dLhfQBR2mdb0mK4z+K0+2/lCTUmakc7p39cE6Y=;
        b=cKwsgPU3+icTz1LV3tdamMUEEnQufs3X2U86efPLM1nhDT/b3s74K9AHZ1unEEoBDe
         W5NkmJ47xDlmM0wUt9Vb2NdaWLJsMA0is0HRYJhBLVieltJvfVWbdQDtLblyU9GPPQt1
         CClkpwWfG3Io8rdll8cRA6E+IEsGaHvw8+VdyKCLfo0SOFbn0OQwnhPekbn9lqZENk9f
         buBJLEKpkgawHsPm6ibIBHHXEVDpY57BUdp337NrG3rFflcVJ/NOnoWpuR/MHf1txL/3
         wg9/AMYenBUfXhx3sL0ddsHAK+I6GYoudm7IPJVhCToHa0WloRE8xfeopdEC8GqH0OBa
         eQNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797674200; x=1798279000;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YPWB/dLhfQBR2mdb0mK4z+K0+2/lCTUmakc7p39cE6Y=;
        b=PyJJ0KYCOlAe+8jzQsh2s3306Wm7SQ1FJnzw7a4ilzoIfPaORVpIao5XNR8OFNZktB
         q1SC1sQ7ZQa9k+AdEmTKcOyoeWr6ddfn2as/IOWzx4xKtwxpkh5n0rqf4ARXt5moZS6Q
         j19JM7fUdMvAo5G8FsDwxoLxE/swd1Q3T9vcg/vci+xu7IjISKpM6cxRRbLdtV4UbeCj
         DGLGXQsSSmQkcQhevDan7OB/mVCMuHuJxpSsO0RV/dCdCtwxuR7P5RaOH7wnGrDWPx4K
         GG24sHoGKpniww1fXbzpssdHDIqqTrzeQH0vXZ5mHujBdKMTprV94cBXDh2xqQVZHPf8
         f6Rw==
X-Gm-Message-State: AB4q+uGWh43L6yVQNaBFKvWmxaYoyJ2v7RNdiOB4XNgRy2hHuV8mYBRQ
	c7/SYaqUw8if1fwjbwXrQhNCCiFMK9rKaVnsGH6YH4Ipa932o+sbBPgh
X-Gm-Gg: AZFdTZdN7ONB0yNPz0EzlVyv+Y1nlZPKr2awIMjQYFhtDhsoDuDq2T0ytshuY9ppHO2
	0F+H+ouOkEZY1QEXMVI3xGEcTVzmRiIJV7gtKLNGRVgyfmujCalQUo+hIxcGKmKaKZ7yeMkD2fZ
	vpygg53aHfrE+O5ykarwpvLZGXhuxKQfap3UpNYNVVQ+UR+E11l8wf6gReJkRPvpi8Y2Pbzt4hh
	t6HkQw6yM7wNyJrumqkAkIhuFzYHTqKTA8DxHnpuuZmXJKRAV/YCMLfwEO8n9WTEhjC6L6VQCyC
	GVFBUSeiRQH5dIm+qQU0uuXex20LNzdS9+O2BbOQk9a9x6daq52HDV3Z26plRZFYU3zRqd6o5tt
	gKg5s8haPXsNEy2itK6KMjYYibuXKmRlB93r3hVfqWLzKoScpblfYjD4GgVGb8ZC+CoxTxISrSF
	JbazcYY6MFFYEHovU8CjWFqoumEOXTIMuDPDwoaj2BIv7kajRf1kl3pncCwTOOZJO0FJ/D5ey64
	0JEDC0VGl7Zdx/19MRYIHDiVCEiv6UnD9vYsfUIfXq4WJKX5ZJPfoALFKC0S9AAIOaHbm7rP17G
	wv2RkU3D9AoLIraZNMVMUCnnb1kiM1YzlGAlnY93IUSYIK31Ge/pW15IGB4s+VkwlrIrRHqbKR0
	SnAdE+FcQmjnAOLCaybmH1Ll/q7OHYMfekQy9Inn/z17LkwgKSuISa4rwMbcVvFBawsWhabgcMg
	k=
X-Received: by 2002:a17:902:d511:b0:2f5:3ada:3bab with SMTP id d9443c01a7336-2f58d001dd6mr10308795ad.40.1797674199948;
        Sat, 19 Dec 2026 01:56:39 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21245fsm8357745ad.26.2026.12.19.01.56.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:56:39 -0800 (PST)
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
	Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Subject: [PATCH 2/2] dt-bindings: leds: issi,is31fl32xx: add support for is31fl3236a
Date: Sat, 19 Dec 2026 17:56:22 +0800
Message-ID: <20261219095622.112833-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219095622.112833-1-jerrysteve1101@gmail.com>
References: <20261219095622.112833-1-jerrysteve1101@gmail.com>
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

