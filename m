Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797849255;
	b=K0JaKEYJHPRFbKHP65R4ducFo3aZ6tCmRmZ08SVLBDGmYQrn23zgMslhOD93nx10qiRg
	 FsHXjFxMfI0hPbbvjORmBvhp58v/vI2icxh3ImTaiUrsxCZDxYF7co4Se5FxchfGzRfeT
	 z/YZF00Y0+zUmFZpHYsvWYAWlCENnH9hKswklb/ovOdkxM9QZVnw9gTRceahYAV0QiVf6
	 IEVKGSBkdT2NQyZyETMBqcL0t2eGQ2K+ZkRoxmdCZa55ZTBHKZup/uunkXy6IeCuNv1bc
	 7vEcFC55C8O4qE2IVE/rH5GoH+C7mH2uKTEGlxhFzVnphVJT4+5vkqC2/dK4PR16VTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849255;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6Dm2/wB4tmPluHYE2ciMzgyIR7or1XbyT4U0juaX3v8=;
	b=rBAug9ZzpQ059HUNbeXJs9lr/D37GIhLwkl+xEiml+ir5EnXmK1IvQoMhaNaZF7HN9/H
	 WsOu4R+d/kzzQyYD4Tw1f3QfPDplRnW9LGnDFTBrBolj3kokTjxR+KdPr47t5Zeruhcq/
	 JXuntY9FwPPuJQJP/MtLyHkOZsMQfXwqY93wpFZX1tcoKdDXrmy6R3RQm7A2+UbbQ6CWF
	 Sc2ceP+IUImAGkbJXxXV19aDI2bbXtpskx0/bC09gfEJmQVjBOOlyUhwU1A1Ax4eFLft2
	 NrkxpW4EodqVycu5xByeyGWwtWQmhl2zJ29PtOZ23xPRWT3ahv74nEaD1U/FVbyQLAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nh4U8Y8g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A93606A681;
	Mon, 21 Dec 2026 10:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nh4U8Y8g
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797849255;
	b=QecYiidUxjta/8Wz2vs4BxvbJXtbPz9VJ/d7wAtrkKzcL62ppsYZ3/1Lb4lRFLhkXxzi
	 hGPRxvbtbDgqh4MVRZpSFnmGIos9a1DTaPW2qkM9VotDeb/kKRNEn4CMm+nCiqLeH5bcs
	 1g4jcvvD9uoB/N+UAsswUgPD8yp7pQHbDKlpkeDHngSjImyJ+n9UjviQMhCTTDJWnVaQA
	 kz04B4iWc4ARpXPZzC9W7X6H36k05eTyT8aJJWGqBJwktWv+388qaFRI80Y/cheSBhoCk
	 zXRwM7YQXmwMl4rj0H9pRoJpMjikhJ1nWEQlzIC9p5mzPsDWbEBJt0aJ1xez0u73xVQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797849255;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6Dm2/wB4tmPluHYE2ciMzgyIR7or1XbyT4U0juaX3v8=;
	b=QF0eSYbe5FqmST1bTNImkRFpGPh3h+ju/Mu9P4wcrxaLR6rkXeQhmROd/VNDy6lhbDBJ
	 QSV8lymoO+1FNbY5QwRQQT/7BfREAoxHrkghCMvHpc7G0QePrIroohZbW/T0UwaGbpWl0
	 G+kiM+98qSIPP9TeT81sI7L23LmcM+tiojcGOpONRCKMCFgiIMwfbsWzXr4cazOvGazmx
	 +lF7xokAIKFPBDnVAq+eZdHjLBHwQt1SVvsFF0hmzpPSL3HNThA9cXmAysflvPKQ2grmP
	 u1WmG316KCKX4edjhlewQMQVieDz35+u0h8YdAEv3tVktrBAPETCMS6Hoh8MnMeIxxw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2C4841F000DA;
	Mon, 21 Dec 2026 10:34:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849255;
	bh=6Dm2/wB4tmPluHYE2ciMzgyIR7or1XbyT4U0juaX3v8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Nh4U8Y8gGoD/QVFWrHE120dL/QEalBE/gCuC2uG9GEMo5cBHZmpS9xJuVJjpcTFKH
	 j3ICrkkeVicFyOceEWlt/FzPnyCevibp4szxnjIR2x38pmJ5Ilq/V0jmTd7jdsf0oM
	 ek1ffKW+L4lXn1E6XYDywUJ4fu2c3qgr9dnwiOwqw3+wB29gPnHxHR3F5i83YQ5eAP
	 6wvaXkbmv87IjvC3Sb9EBJnjwBC18EUwAOUsMqFgFITMn4yUkZ8UTjJP43bUlVYfWg
	 lrxsy3DCTmEQDpkX5vUuHfvZ+m2nyB9fz8LVoftsXRBs+zQlrEpEmqScHTag/7lTkh
	 b/fZYQVvInTBQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AC4195619F;
	Mon, 21 Dec 2026 10:34:13 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 11:34:12 +0100
Subject: [PATCH 1/4] dt-bindings: leds: qcom,spmi-flash-led: Document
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
Message-Id: <20261221-pmi8950-flash-led-v1-1-47b6344ae892@proton.me>
References: <20261221-pmi8950-flash-led-v1-0-47b6344ae892@proton.me>
In-Reply-To: <20261221-pmi8950-flash-led-v1-0-47b6344ae892@proton.me>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fenglin Wu <quic_fenglinw@quicinc.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797849251; l=2308;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=syAjw0q5LPA13wylY8kAennKkech0a+QcYkk4tVKsXQ=;
 b=1vMjNbxk6beiGRJKIG3qq8Md30Ie4SmT3pzYqLePBJx82zIzci3KL7r8+WRF5fWheP5+s1w6e
 z5+PPj8IZ5zDTMo05kEnbVr7txLF0p9toge+UuDl/XYuR5ZjSWlLlhe
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Document the Qualcomm PMI8950 2-channel SPMI flash LED controller
compatible string and allow 12.5 mA step torch current limits in
led-max-microamp to match the PMI8950 hardware resolution.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 .../devicetree/bindings/leds/qcom,spmi-flash-led.yaml     | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml b/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
index 3bfa24ff5..cff116d17 100644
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
 
@@ -64,6 +66,9 @@ patternProperties:
           - minimum: 10000
             maximum: 1000000
             multipleOf: 10000
+          - minimum: 12500
+            maximum: 400000
+            multipleOf: 12500
 
       flash-max-microamp:
         anyOf:

-- 
2.56.1


