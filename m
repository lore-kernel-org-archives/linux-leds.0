Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797853184;
	b=afO04H7R7FBAkHLpoldp3TOKVltRKec4QHVY3/pAKbTDJa6qLgMXMS7cLB7t8JdxxZzn
	 6Q/atERyWmZvzrhPZ5Zp5176qPDcl5vPnm0ibhu6uZ5FsIxFLrfiHeWXfNchzKeP2iPfx
	 1w8N+PHxaUD+WwIa8HPxzWGRXQ44f7CoR/RoDqzMd16rA2Zy5a8PaAFylxMms0XSKHQQM
	 cBxCd3gzAJhl57vifmAp7U6ujz1aMhQJfBeVCZ3Xw47k8rGYaJGafcEjuX8oAqakjwVj7
	 FaBCet7cwvqQ+jXd/W7cCiZcNl9y0QHV/Y7LBwy7okxnjlbU2VsK590aMwzm4qzLBTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853184;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PF718YIKbOBa2sbRuTvc4nhIBKOuHvGeSGNfPJbJtPg=;
	b=nh5HgZ/+IljZKYHTIqly9kqovDBFKJkHXTuRGmHQmU+RI0D8n/K7vbS0uV9wV94eXR06
	 Mph8MIhUFXrfaeoEZzmyUCqhq114GcuVHRTx4S8PVlnM1XAA3Gvfx/ae2n/NSgmT+y7jW
	 pYx54gL6bjmAFo2zTyBurEvwBjZ3+WuDQ58veWldeNCQanYL+vtaCLiyHyKgvJaN9yxno
	 HB+856b1FS+bO1Ve70YvSBNOjF3XaencjyG2OE6GfzsQQDdk4EhtI+SbVvfX6dsAW/Qy4
	 6WLXlo7SJpCy5JdN6Epo+SegZ1cydnyixitz1M39vSaqNcjlHnE6Kq5RNBG0auzsyTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmpWecgu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3AD2606A339;
	Mon, 21 Dec 2026 11:39:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmpWecgu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797853183;
	b=X4urZi9hUW6bNOokqO5cg02qxmwFZdfcY5/BNcQ6ja0Lic2gJbMP2oRg3n3QNs8cgs+Y
	 /S7ZUyqjI/elPZyCv7NOVECBJzdacWDZeEq8sqtco5Z/dR0WApNplPc+rIHb8d4nQmpsK
	 /yHAkmGTWYQnrGy9hA0kmfdaX0GbJ03YEa+5RCflRXfoXjh9gWR1DEYeNOq2di+wGsQSa
	 i1XmeTf5a1Xsm0OXJ7PzzJXkV3Thz6/Va8yOtQQDEoYnH2OPNYQB8QIkPwfM2t7Czig/9
	 udOn9eexzdnBcm6LDigMlVU4QK5nKzHc7+id3WtsDfmixTigSVs/+DBaPBLyDL5GWbQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797853183;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PF718YIKbOBa2sbRuTvc4nhIBKOuHvGeSGNfPJbJtPg=;
	b=Q/9B6xNe8UEy+tBo4c0P6O8RBNtnqUQCs8a9Xb8ZjttbCuYGkquBtlzpMb1eZzWFwF4Y
	 Sm5qs1Jtdgh2mZTNZUm4twKfGsHGutqPjsdv2S5oT2I/DyXWfRwe/2UsyD+1CMVhj6lqe
	 e/+eu08xRL/VTGD3yHa97mnizzgyju+E+9A/ABpbB5LI6Xd78+gRqY9v7WRoa0RHFph1l
	 kiJDIIXszsM4+of61IrIsXn0hhfGqE4PLgLGOkVDybl11lOYNf8ZAPLca+Fo6D7gZrd5k
	 Se+trM0ODpg3TVteXAu0wEOUCNr5Cu2a5Cporuc6pHe1p8Dib6y7qz9KLj6vuF3peOQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A8B661F000DA;
	Mon, 21 Dec 2026 11:39:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797853183;
	bh=PF718YIKbOBa2sbRuTvc4nhIBKOuHvGeSGNfPJbJtPg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fmpWecgu0OikuIgDgVpXHSRyKblq4ye2xHbwqVAZZv/MCD2J4vEUicS7x0zM2YY8o
	 vDlozlxn6XAO4HQY3Q/H0i1NI8NmCw8vVb88ZmDWN8EBmpiZEl5GQQDMRIH1h/Ra8k
	 MRDRwmovY3ZE1W13j3j3A6QytVrMG1gZPPJf7VKkR6A63qKvgsFxAVihEHCbEaudHj
	 rKVqMUZLnAGI3gWUb8f+LUOzTxVRH2JTJk89yVehXwMWYx7TyidZkZHHSzdgHzD4Jw
	 lGDDXteDsBvnrWbZDZ9P/r7E9DjqtA09JsvcSRln2QnNu5ISmGJ88KhNfqCbavgd7J
	 +irLx5a8IrkmQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3600D561F1;
	Mon, 21 Dec 2026 11:39:42 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 12:39:39 +0100
Subject: [PATCH v2 1/4] dt-bindings: leds: qcom,spmi-flash-led: Document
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
Message-Id: <20261221-pmi8950-flash-led-v2-1-03eea740e2b6@proton.me>
References: <20261221-pmi8950-flash-led-v2-0-03eea740e2b6@proton.me>
In-Reply-To: <20261221-pmi8950-flash-led-v2-0-03eea740e2b6@proton.me>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fenglin Wu <quic_fenglinw@quicinc.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797853179; l=4474;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=cIas/cHvAS4k9lZPFwGhiNfyvXlwMcr/uSDg064u35w=;
 b=A4swZyhRkUgiIOJbPArcqwc+s3h+gk8zfsXurJrwPM5e4tZJRvRMSf1nyeTWpKREcijPKnQTE
 jDn31LxkGejAUCExwVlhM0IUuJu7serENjfyRJzUPuERA5fPAfBgcpE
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


