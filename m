Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230817;
	b=Vt5Tbdufuqc+AL4ljzpA3oH6cQ/EGn/FN2iuPbb2POudrkHXJTGqMLaRvPQyMbEhB41w
	 3mZEaFsuy4ZqJGMyEe2vb4vV2bD1RpaPVQN3+UjtqoMyNexJOKyyc7oJ+pUkdyzSyW/3e
	 uVOsxTB1sFwy0FUq3fqQGkCtond/R5pZh19OMVxrJtqJzPS7nZAu2uHht+bzBYxEPGhyl
	 dipU+/z1U2tkp9007KLGj6xOmwSmegReCsiK88COJTUqnVZ7JDlkXs1UZc5nJfNpfYJsq
	 i1/FH3L/Zl7wCeMYQ5u7t94TCe7Lm38+x0zL1alCdhw5W8SzTGsx3K3AMR//SMoOZlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230817;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qZBWkxF7WPntnDOZR8WSWuEjfRWk1/IIQfECgTSwB50=;
	b=Sedl/f5DKsPeFfL0/IvHoCvDVovU4cJoK9AOnRrHhIxzYMFVZV2o+lLu1gD1uBHlpRP0
	 uowkau7qH0jAdpVzPbDOkSuuAPo1XiI5XKIdqliMXrx3FQvWLcr1upcOwMFnH95afMZFy
	 VWSA2zfc/c67q4n1ZehmOZINrPrfHLJYdTR86c3O1Tas06/Wt+zqpkooDkH+a4fqN5Pea
	 JN+CX+BRAd4HC8BDn+u37iqF8zlhJjW2iapYacNb5TKkC+cPiUCVlt7Oi4JrVyf0MMtJl
	 DDnGWtMgIo3YQsLTmmivQfqa8a+BLBmyi8EkW05c/YPLkIqG/I9UZBunY/qUn6DKV4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=llmNbQPI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0EAC606A336;
	Wed,  2 Dec 2026 17:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=llmNbQPI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 311751F0089A;
	Wed,  2 Dec 2026 17:00:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230816;
	bh=qZBWkxF7WPntnDOZR8WSWuEjfRWk1/IIQfECgTSwB50=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=llmNbQPIMgUcL0frxiZFLWswGUivJO+pXRBN5JS1I6O4ij7YVzCFgNyC8PHRqUfLp
	 PQCQMO1qX0H34nIF0Aadu23FTV8K6w/cVvf5ff4MnetxjfOI/05YotZmFmbUUrCh/F
	 eiYqiWlIf7OM8c1Z0hRG2WHNzpQvpFPahyBs/ovw/YPP8b11ZSK6P6w29aT7OKw/Dh
	 HnEmdNC21O+VYv8Toagc5gqIXm83UOYVPNDCcEirMWTubhH/WZFH8W3IzCVsqSP0uY
	 keXrsKBpwxVoqf4agud3hjra9bIPttXBl4ZH7iRztS4kV9Jzz8pen3o1UswZ9hLfWq
	 3jlzwQ6SLvx6g==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Wed, 02 Dec 2026 18:00:03 +0100
Subject: [PATCH 1/3] dt-bindings: leds: qcom,spmi-flash-led: add PMI632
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-topic-pmi632_flash-v1-1-b4a092729377@oss.qualcomm.com>
References: <20261202-topic-pmi632_flash-v1-0-b4a092729377@oss.qualcomm.com>
In-Reply-To: <20261202-topic-pmi632_flash-v1-0-b4a092729377@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fenglin Wu <quic_fenglinw@quicinc.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796230808; l=1114;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=ZcTfs7bv9OxVXDPLqhA/LiLfB2+nP+noeEUl1XoqmWA=;
 b=q+z8Qk+PqkULtJOhF7/Tl080pNfj7UOiOUqWxs9QgjwJ9XFVU+kSlisFQokc4lJg5hZ3PfGPU
 fIJ5quhXavHC74km0aIzG0Dcb00J/C6zCW5vJ1eWOW7X+vjuGXd7z8F
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

The PMI632 flash block is a two-channel variant of the PMI8998 layout.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
NOTE: there seems to be some connection to the charger in downstream,
seemingly throttling both the charger and the flash under high load.
Implementing this may impact bindings in the future, but doesn't seem
necessary for the immediate functioning of the hw.
---
 Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml b/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
index 3bfa24ff58cd..fe72588e0d24 100644
--- a/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
+++ b/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
@@ -30,6 +30,7 @@ properties:
           - qcom,pm8350c-flash-led
           - qcom,pm8550-flash-led
           - qcom,pmh0101-flash-led
+          - qcom,pmi632-flash-led
           - qcom,pmi8998-flash-led
       - const: qcom,spmi-flash-led
 

-- 
2.56.1

