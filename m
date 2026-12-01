Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126651;
	b=RzmFPkMvN2BiLiP9vT0cPl8pnyUW+elLm34KGoriK1kTaFzSMH5mJaYaV1XedjUCbR1s
	 lbHBhgl5Gb1IDDMBtDE3XV8ZAu85coXVFGWaQQA8K0NIWdsTYaUgkp/1meBK148umYowk
	 mFmmZFt4S/qgDW+IDRjJKvYgsay8KYBTEAb/0juy9B8XN5Qxe5DodSxnR+BnQrMAzQpHL
	 MJ/tXfycGHpyfKgniM726cKAtGiPSLM13aoJluQ4j3MarEbrmyRtQgHQUg/AegzFiJ2qB
	 e90u5ewAPfzty69EORSkkOxLFXGXeQ4uPfaVrqpaloOTcjbctgj8q7Bit2LZq7Hv0gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126651;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Nvycj9eXtaBF7DrtR5aJQxeIUkBzvXmbqQnPbV9M1g8=;
	b=Tog1Xm0W8CwRs9ioQrB2wkta86hXae+RdpGxofhQ8MjY97wgfCMAXSj1A/kw769606wJ
	 GgZ8qWgDLNDys7A4AWefi7WqKL/2zn10XQoGIIet3PZ9vm55xHSKPdrh+MBCge1Aj0Txx
	 d2ghCxx2+9cguBpB+bnX02y+0gtSoNN5ZZntimQ9G7HyB4HVLzBIFjkfSVOqkKREokPVL
	 eLdF+77yS2VIXctfIWOI82oVcmCLK17XwbKIRnwO6kAUMG1BtzHb3xWqVLmktqWgS3EcX
	 C9mdbvivcCxWPMYnVH0i01n1+ZmEoqF3e9XBcO+Nag2ouMCQIswqJxMNtOHisY1BySg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=bJoguD3+;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6823F606A32D;
	Tue,  1 Dec 2026 12:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6823F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=bJoguD3+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=Nvycj9eXta
	BF7DrtR5aJQxeIUkBzvXmbqQnPbV9M1g8=; b=bJoguD3+3Sd0xcKgM9Wz5pIdKg
	XUSMV3IjE9rleSebv69qlR76Bfb922YhZ6HJkwRmznaGRFAcoYcCIuu6eTH3xSJS
	iar+W/sTGt0+Di0gr+xDbcuGm4pwdAH7Ah39H1OPpFk1wQTWbg7NNdxecSn1966S
	+fkeiLd3+RGTIrEgk=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBHvzOztw5rQhcXAQ--.1164S2;
	Tue, 01 Dec 2026 20:04:03 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: lee@kernel.org,
	pavel@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	quic_fenglinw@quicinc.com,
	linux-arm-msm@vger.kernel.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] dt-bindings: leds: qcom,spmi-flash-led: document battery supply properties
Date: Tue,  1 Dec 2026 20:04:03 +0800
Message-ID: <20261201120403.2467722-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:3pYKCgBHvzOztw5rQhcXAQ--.1164S2
X-Coremail-Antispam: 1UD129KBjvJXoWxury5uw17JF15uF45Zr17GFg_yoW5GF1rpF
	Z5Ars0krn8tFy3A39FqF18Cry8uFZFyFy5KFykZ34j9ayav3W7KrWakwnxuF47Aws7Zw1x
	tF92q3s8Ar1UCrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvKb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z280aVAFwI0_Gr0_Cr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY
	04v7MxkF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r
	1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CE
	b7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0x
	vE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAI
	cVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxh
	VjvjDU0xZFpf9x07j0HqcUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2sOByIAjwA9si

The driver (drivers/leds/flash/leds-qcom-flash.c) already consumes three
DT properties that the binding does not declare:

  - "power-supplies" (qcom_flash_get_battery(): fwnode reference used to
    locate the battery power supply that backs flash operation),
  - "qcom,battery-current-limit-microamp" (read at
    leds-qcom-flash.c:248, clamped by FLASH_BATTERY_CURRENT_MAX_UA),
  - "qcom,battery-voltage-min-microvolt" (read at
    leds-qcom-flash.c:256).

DT nodes that wire these properties therefore fail dtbs_check with
"do not match any of the regexes".  Document them, require the two
qcom,battery-* limits whenever "power-supplies" is present, and forbid
the limits on their own.  No DT or driver change.

Found while auditing a board that enables qcom,pm8550-flash-led with a
battery-backed flash.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates recorded in the send report; the design decisions and
any errors are the author's.

diff --git a/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml b/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
index 3bfa24ff5..e65630d8d 100644
--- a/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
+++ b/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
@@ -36,6 +36,35 @@ properties:
   reg:
     maxItems: 1
 
+  power-supplies:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Provider of the battery supplying the flash controller. If the provider
+      exposes multiple power supplies, exactly one must be of battery type.
+      The battery must supply open-circuit voltage, current and internal resistance.
+
+  qcom,battery-current-limit-microamp:
+    description: Maximum battery discharge current allowed during a flash.
+    minimum: 1
+    maximum: 4500000
+
+  qcom,battery-voltage-min-microvolt:
+    description: Minimum loaded battery voltage, including the required droop margin.
+    minimum: 1
+
+allOf:
+  - if:
+      required:
+        - power-supplies
+    then:
+      required:
+        - qcom,battery-current-limit-microamp
+        - qcom,battery-voltage-min-microvolt
+
+dependentRequired:
+  qcom,battery-current-limit-microamp: [power-supplies]
+  qcom,battery-voltage-min-microvolt: [power-supplies]
+
 patternProperties:
   "^led-[0-3]$":
     type: object
-- 
2.43.0

