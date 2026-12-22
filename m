Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797947717;
	b=NB9ELbCrCgkfeQAU/ixZ4Ubsv8apqhvjCYswsoMHa0r0KTn7Yuloe7rOovcDnrnnHNMZ
	 aYXn4Y4M8qduil68aqbEn+ATUI8EWH/jHUtAE6t8hnIcXKnwT8nW9r1JKF6nSurYACqGR
	 3COz3JAjl0fa01XIPwslnVBHedmudRQcCFEdVY4vdQfAixTV22ckEdZ5UwZm9UoZnYmEI
	 dBhsL/BeylKn4VvijKydohBKD/O+5jZVEmQhS3ZB9P8kCGYgIbqU1S0HMw1xSTeEy154f
	 /3DZz11iQYZN2m7MH/SoO4TXnRx56dss0WhW2fPzijIrL1c7ivEzbQUzASJY7KDflCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947717;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2V7+RwErg9LUvn5paW3D+E+fqfdhdi41gtmcfUNixWc=;
	b=bw3gmHl9HFzsK4wxqO3gB++kMIZMO2TUk6rc8I2XhFTFGi4dF6TReK3AiJhquWfVxpxw
	 zIQNUrpEJ0kMeRB8Ha3Mzj4SQJtdeMiMXqG1RzsnYjzAri4QiuCHbwCNaOMOxjxGzv+Gp
	 cmCVwbPN5W/Fef4GbiNXsGPpVTFNOnUj0keD4J8WwinBFifJ5JEiE1i+1WneefFrAsKlh
	 43/oa0eWgRJxBezXFUpAKhoL7K68XjRCinvufTMFA9sS8i7wD7elVnGBtmd6Wmc1IIGcx
	 +19Ifr2LRBdHCjXSvoh7amzK7oVGm3CWaFQKckrrk/i6DLHB5o89pgNIz++BJcmD84g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oq4wGhd8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92200606A336;
	Tue, 22 Dec 2026 13:55:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oq4wGhd8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797947717;
	b=kbCkbQnlAxAhzFl/qfMHz6uWQOyF+QlCHf38g3RtWnaNRcuuue7bXLu6omfYCNXRNYCl
	 5Dh2Gp7wxkRbvBf3o6M2mkvyijdyznCbZDqNi0fL+BsYrw7cQ2beJIEr9hf3X935wNUzn
	 +6sdbToIpf/dfob+h3NVZJdrh5gOEF7164ziRxWdfa4vMeFqQkmWCK9nXdyRvtmGvp/MB
	 NkWQCG8/hZxz4NUbqOIWhaS356zn2II/oHo5Vgm2XBd50ef3dLtuXVxYGF7hSIKLFxuY3
	 HNm6qz+IuKG5paHs20a/d/DsM7jRJjTi53qT+bnjMd0mQg82wb70T/vuVwTfwzT5sMQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797947717;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2V7+RwErg9LUvn5paW3D+E+fqfdhdi41gtmcfUNixWc=;
	b=EKvsJH12taqhOORaQ2GO+T7shyb/+aIQ/K6zC0yYry3MGG6eS/8YRT2TOTSrzeRf6xsF
	 5UKMNF7nnyZum8xCmXvcG9in27J1m2sDALRj6h0bKBLh7Ewl/NL1KQc5TfML0wd3saQjg
	 pQ3wwSaWQP8Itulx7KGYyOU3RcDTPSljJhK1n7vyxPw0h5k5lCvLcxDPZiBglijoRhpv/
	 YYm8RWKFh2L+43hvNmpjnCmWTkRgrbUFzQUlZaZVNEaqkpu1vzszVp7Vkq3G35/kvjaBF
	 78gaO/ZIcwTu/yVKFGkBvo9F0n9JZdkPY15cdwsl0XletzsNBY1WX6SHTg7P97J91tw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 192ED1F000DB;
	Tue, 22 Dec 2026 13:55:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797947717;
	bh=2V7+RwErg9LUvn5paW3D+E+fqfdhdi41gtmcfUNixWc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oq4wGhd8UEy2OjpuOvqulGeiEu1nLQ+NsRMB+ZfRT85Un8P+xf5jZ1accmQxSam+7
	 5HaXcZE9/X4qVGoVrdElfzrB0qP/IXDfWdhiDJgTYlpKnnZnznh/92odH0YzC0KLQt
	 bLqjT9MAkzENPjQWKqrLqE4Opf5s7XIOyKZcN1Ma04zd6tSKfuZVz61z2zJSDrQ9ZW
	 bqYSoO6Io3GrY90xuNn5zc1ffCteKAvSRFBjBRp/PnpJ/lezGJnoYYZtLola4Hy6fr
	 pQO3YJCxtpWlWM8/EOOQUpy/AVQiv1rkruWhGU8S8RfjSHP7AA9Q7Gev4a81agSQGn
	 taY3Hm7P06DVg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9C5A25680F;
	Tue, 22 Dec 2026 13:55:15 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 14:54:54 +0100
Subject: [PATCH v3 1/4] dt-bindings: leds: qcom,spmi-flash-led: Document
 PMI8950 flash LED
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
Message-Id: <20261222-pmi8950-flash-led-v3-1-c7502f8772c5@proton.me>
References: <20261222-pmi8950-flash-led-v3-0-c7502f8772c5@proton.me>
In-Reply-To: <20261222-pmi8950-flash-led-v3-0-c7502f8772c5@proton.me>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fenglin Wu <quic_fenglinw@quicinc.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797947713; l=4547;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=KBtxrKrpJxErypxGS369R6VQwDNqY+YaeBqIMrWL1UY=;
 b=j7wKSJFfOvLPW+SzfsIuz+PHKEuo+9zyJuEmYwMZRea94PspPUfYOFBjCavRlGFF55zZEjJk5
 PLWSAzvuOhJBLJlvOOgjFT8MjbnXsQLxubBYJ6K5uZ6Tnh6+q83kkhs
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Document the Qualcomm PMI8950 2-channel SPMI flash LED controller
compatible string and scope its channel count, led-2/led-3 restriction,
and 12.5 mA step current limits (torch up to 200 mA/ch, flash up to
1 A/ch) in an allOf if/then/else block so existing 3- and 4-channel
controllers retain their original constraints.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 .../bindings/leds/qcom,spmi-flash-led.yaml         | 83 ++++++++++++++++------
 1 file changed, 61 insertions(+), 22 deletions(-)

diff --git a/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml b/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
index 3bfa24ff5..89ea5b0d5 100644
--- a/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
+++ b/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
@@ -12,11 +12,12 @@ maintainers:
 description: |
   Flash LED controller is present inside some Qualcomm Technologies, Inc. PMICs.
   The flash LED module can have different number of LED channels supported
-  e.g. 3 or 4. There are some different registers between them but they can
-  both support maximum current up to 1.5 A per channel and they can also support
-  ganging 2 channels together to supply maximum current up to 2 A. The current
-  will be split symmetrically on each channel and they will be enabled and
-  disabled at the same time.
+  e.g. 2, 3 or 4. There are some different registers between them. The 3- and
+  4-channel modules support maximum current up to 1.5 A per channel and can
+  gang 2 channels together to supply up to 2 A. The 2-channel PMI8950 module
+  supports up to 1 A flash current and 200 mA torch current per channel in
+  12.5 mA steps. When 2 channels are ganged, the current is split symmetrically
+  on each channel and they are enabled and disabled at the same time.
 
 properties:
   compatible:
@@ -30,6 +31,7 @@ properties:
           - qcom,pm8350c-flash-led
           - qcom,pm8550-flash-led
           - qcom,pmh0101-flash-led
+          - qcom,pmi8950-flash-led
           - qcom,pmi8998-flash-led
       - const: qcom,spmi-flash-led
 
@@ -56,23 +58,9 @@ patternProperties:
             items:
               enum: [1, 2, 3, 4]
 
-      led-max-microamp:
-        anyOf:
-          - minimum: 5000
-            maximum: 500000
-            multipleOf: 5000
-          - minimum: 10000
-            maximum: 1000000
-            multipleOf: 10000
-
-      flash-max-microamp:
-        anyOf:
-          - minimum: 12500
-            maximum: 1500000
-            multipleOf: 12500
-          - minimum: 25000
-            maximum: 2000000
-            multipleOf: 25000
+      led-max-microamp: true
+
+      flash-max-microamp: true
 
       flash-max-timeout-us:
         minimum: 10000
@@ -87,6 +75,57 @@ required:
   - compatible
   - reg
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,pmi8950-flash-led
+    then:
+      patternProperties:
+        "^led-[0-1]$":
+          properties:
+            led-sources:
+              items:
+                enum: [1, 2]
+            led-max-microamp:
+              anyOf:
+                - minimum: 12500
+                  maximum: 200000
+                  multipleOf: 12500
+                - minimum: 25000
+                  maximum: 400000
+                  multipleOf: 25000
+            flash-max-microamp:
+              anyOf:
+                - minimum: 12500
+                  maximum: 1000000
+                  multipleOf: 12500
+                - minimum: 25000
+                  maximum: 2000000
+                  multipleOf: 25000
+        "^led-[2-3]$": false
+    else:
+      patternProperties:
+        "^led-[0-3]$":
+          properties:
+            led-max-microamp:
+              anyOf:
+                - minimum: 5000
+                  maximum: 500000
+                  multipleOf: 5000
+                - minimum: 10000
+                  maximum: 1000000
+                  multipleOf: 10000
+            flash-max-microamp:
+              anyOf:
+                - minimum: 12500
+                  maximum: 1500000
+                  multipleOf: 12500
+                - minimum: 25000
+                  maximum: 2000000
+                  multipleOf: 25000
+
 additionalProperties: false
 
 examples:

-- 
2.56.1


